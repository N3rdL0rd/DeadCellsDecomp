//! Minimal OpenAI-compatible chat client with bounded concurrency and backoff. Replies are
//! streamed: servers and proxies cut off long requests that send nothing until the end.

use crate::ui::{self, log};
use anyhow::{anyhow, bail, Result};
use serde_json::{json, Value};
use std::{sync::atomic::{AtomicU64, Ordering::Relaxed}, time::{Duration, Instant}};
use tokio::sync::Semaphore;

/// Tokens spent by every request so far, as reported by the server.
#[derive(Default)]
pub struct Usage { pub prompt: AtomicU64, pub completion: AtomicU64, pub total: AtomicU64 }

pub struct Llm { http: reqwest::Client, url: String, key: String, model: String, effort: String, permits: Semaphore, pub usage: Usage }

/// An assistant message being assembled from the events of a stream.
#[derive(Default)]
struct Reply { content: String, reasoning: String, calls: Vec<Value>, finished: bool, usage: Value }

impl Reply {
    fn event(&mut self, data: &[u8]) -> Result<()> {
        let mut v: Value = serde_json::from_slice(data)?;
        if !v["error"].is_null() { bail!("server error: {}", v["error"]); }
        if !v["usage"].is_null() { self.usage = v["usage"].take(); }
        let choice = &v["choices"][0];
        self.finished |= !choice["finish_reason"].is_null();
        let delta = &choice["delta"];
        self.content.push_str(delta["content"].as_str().unwrap_or_default());
        self.reasoning.push_str(delta["reasoning_content"].as_str().unwrap_or_default());
        for part in delta["tool_calls"].as_array().into_iter().flatten() {
            let index = part["index"].as_u64().unwrap_or(0) as usize;
            while self.calls.len() <= index {
                self.calls.push(json!({"id": "", "type": "function", "function": {"name": "", "arguments": ""}}));
            }
            let call = &mut self.calls[index];
            if let Some(id) = part["id"].as_str().filter(|s| !s.is_empty()) { call["id"] = id.into(); }
            for key in ["name", "arguments"] {
                let Some(more) = part["function"][key].as_str() else { continue };
                if let Value::String(s) = &mut call["function"][key] { s.push_str(more); }
            }
        }
        Ok(())
    }

    /// The finished message, in the shape a non-streamed reply has.
    fn message(self) -> Result<(Value, Value)> {
        if !self.finished { bail!("stream ended before the reply was complete"); }
        let mut msg = json!({"role": "assistant", "content": self.content});
        if !self.reasoning.is_empty() { msg["reasoning_content"] = self.reasoning.into(); }
        if !self.calls.is_empty() { msg["tool_calls"] = self.calls.into(); }
        Ok((msg, self.usage))
    }
}

async fn receive(mut resp: reqwest::Response) -> Result<(Value, Value)> {
    let (mut reply, mut buf) = (Reply::default(), Vec::new());
    while let Some(chunk) = resp.chunk().await? {
        buf.extend_from_slice(&chunk);
        while let Some(end) = buf.iter().position(|&b| b == b'\n') {
            if let Some(data) = buf[..end].strip_prefix(b"data:") {
                let data = data.trim_ascii();
                if data == b"[DONE]" { return reply.message(); }
                reply.event(data)?;
            }
            buf.drain(..=end);
        }
    }
    reply.message()
}

impl Llm {
    pub fn new(base_url: &str, key: String, model: String, effort: String, concurrency: usize) -> Result<Self> {
        Ok(Self {
            // No total timeout: a long reply is fine as long as it keeps arriving.
            http: reqwest::Client::builder().connect_timeout(Duration::from_secs(30)).read_timeout(Duration::from_secs(180)).build()?,
            url: format!("{}/chat/completions", base_url.trim_end_matches('/')),
            key, model, effort, permits: Semaphore::new(concurrency), usage: Usage::default(),
        })
    }

    /// Returns (assistant message, total tokens). The message is replayed verbatim in history.
    pub async fn chat(&self, messages: &[Value], tools: &Value) -> Result<(Value, u64)> {
        let body = json!({"model": self.model, "messages": messages, "tools": tools, "tool_choice": "auto",
            "reasoning_effort": self.effort, "stream": true, "stream_options": {"include_usage": true}});
        let mut last = anyhow!("no attempts");
        let mut lasted = Duration::ZERO;
        // Ten attempts with waits of up to a minute ride out about five minutes of server trouble.
        for attempt in 0..10 {
            if attempt > 0 {
                log!("[model] retry {attempt}: failed after {lasted:.0?}: {last:#}");
                ui::COUNT.retries.fetch_add(1, Relaxed);
                tokio::time::sleep(Duration::from_secs((1 << attempt).min(60))).await;
            }
            let waiting = ui::Held::new(&ui::COUNT.model_waiting);
            let _permit = self.permits.acquire().await?;
            drop(waiting);
            let _request = ui::Request::start();
            let started = Instant::now();
            let sent = self.http.post(&self.url).bearer_auth(&self.key).json(&body).send().await;
            let resp = match sent { Ok(r) => r, Err(e) => { (last, lasted) = (e.into(), started.elapsed()); continue } };
            let status = resp.status();
            if status.as_u16() == 429 || status.is_server_error() { (last, lasted) = (anyhow!("HTTP {status}"), started.elapsed()); continue; }
            if !status.is_success() { bail!("HTTP {status}: {}", resp.text().await.unwrap_or_default()); }
            let (msg, usage) = match receive(resp).await { Ok(r) => r, Err(e) => { (last, lasted) = (e, started.elapsed()); continue } };
            let count = |k: &str| usage[k].as_u64().unwrap_or(0);
            let total = count("total_tokens");
            self.usage.prompt.fetch_add(count("prompt_tokens"), Relaxed);
            self.usage.completion.fetch_add(count("completion_tokens"), Relaxed);
            self.usage.total.fetch_add(total, Relaxed);
            return Ok((msg, total));
        }
        Err(last)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tool_calls_split_across_events() {
        let mut r = Reply::default();
        for e in [
            r#"{"choices":[{"delta":{"reasoning_content":"hm"}}]}"#,
            r#"{"choices":[{"delta":{"tool_calls":[{"index":0,"id":"a","function":{"name":"give_up","arguments":"{\"rea"}}]}}]}"#,
            r#"{"choices":[{"delta":{"tool_calls":[{"index":0,"function":{"arguments":"son\":\"x\"}"}}]},"finish_reason":"tool_calls"}]}"#,
            r#"{"choices":[],"usage":{"total_tokens":7}}"#,
        ] {
            r.event(e.as_bytes()).unwrap();
        }
        let (msg, usage) = r.message().unwrap();
        assert_eq!(msg["tool_calls"][0]["id"], "a");
        assert_eq!(msg["tool_calls"][0]["function"]["name"], "give_up");
        assert_eq!(msg["tool_calls"][0]["function"]["arguments"], r#"{"reason":"x"}"#);
        assert_eq!((msg["reasoning_content"].as_str(), usage["total_tokens"].as_u64()), (Some("hm"), Some(7)));
    }

    #[test]
    fn a_cut_off_stream_is_an_error() {
        let mut r = Reply::default();
        r.event(br#"{"choices":[{"delta":{"content":"half"}}]}"#).unwrap();
        assert!(r.message().is_err());
    }
}
