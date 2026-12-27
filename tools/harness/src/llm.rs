//! Minimal OpenAI-compatible chat client with bounded concurrency and backoff. Replies are
//! streamed: servers and proxies cut off long requests that send nothing until the end.

use crate::ui::{self, log};
use anyhow::{anyhow, bail, Result};
use serde_json::{json, Value};
use std::{sync::atomic::{AtomicU64, Ordering::Relaxed}, time::{Duration, Instant}};
use tokio::sync::Semaphore;

/// Failures a request is allowed while the server answers others: past that, the request is the problem.
const TRIES: u32 = 10;
/// How long a request waits out an exhausted quota or an unreachable server: long enough for a daily reset.
const PATIENCE: Duration = Duration::from_secs(24 * 3600);

/// Tokens spent by every request so far, as reported by the server.
#[derive(Default)]
pub struct Usage { pub prompt: AtomicU64, pub completion: AtomicU64, pub total: AtomicU64 }

pub struct Llm {
    http: reqwest::Client, url: String, key: String, model: String, effort: String, permits: Semaphore, pub usage: Usage,
    /// Replies received so far, which tells a failing request from a failing server.
    served: AtomicU64,
    /// The unit of the backoff.
    tick: Duration,
}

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
            served: AtomicU64::new(0), tick: Duration::from_secs(1),
        })
    }

    /// Returns (assistant message, total tokens). The message is replayed verbatim in history.
    pub async fn chat(&self, messages: &[Value], tools: &Value) -> Result<(Value, u64)> {
        let body = json!({"model": self.model, "messages": messages, "tools": tools, "tool_choice": "auto",
            "reasoning_effort": self.effort, "stream": true, "stream_options": {"include_usage": true}});
        let began = Instant::now();
        // `failures` counts toward giving up; `unanswered` is the run of them with no reply to anyone.
        let (mut attempts, mut failures, mut unanswered) = (0u32, 0, 0);
        let mut seen = self.served.load(Relaxed);
        loop {
            let sent = Instant::now();
            let error = match self.request(&body).await? {
                Ok((msg, usage)) => {
                    self.served.fetch_add(1, Relaxed);
                    if ui::COUNT.paused.swap(false, Relaxed) { log!("[model] resumed"); }
                    let count = |k: &str| usage[k].as_u64().unwrap_or(0);
                    let total = count("total_tokens");
                    self.usage.prompt.fetch_add(count("prompt_tokens"), Relaxed);
                    self.usage.completion.fetch_add(count("completion_tokens"), Relaxed);
                    self.usage.total.fetch_add(total, Relaxed);
                    return Ok((msg, total));
                }
                Err(e) => e,
            };
            let text = format!("{error:#}");
            let quota = text.contains("quota");
            let served = self.served.load(Relaxed);
            if served == seen {
                unanswered += 1;
            } else {
                unanswered = 0;
                if !quota { failures += 1; }
                seen = served;
            }
            if failures >= TRIES || began.elapsed() >= PATIENCE { return Err(error); }
            attempts += 1;
            ui::COUNT.retries.fetch_add(1, Relaxed);
            if quota || unanswered >= 3 {
                // One line for the whole outage: every request in flight runs into it.
                if !ui::COUNT.paused.swap(true, Relaxed) { log!("[model] paused until the server answers: {text:.300}"); }
            } else if !ui::COUNT.paused.load(Relaxed) {
                log!("[model] retry {attempts}: failed after {:.0?}: {text:.300}", sent.elapsed());
            }
            tokio::time::sleep(self.tick * (1u32 << attempts.min(9)).min(if quota { 300 } else { 60 })).await;
        }
    }

    /// One attempt. The outer error is final; the inner one is worth another attempt.
    async fn request(&self, body: &Value) -> Result<Result<(Value, Value)>> {
        let waiting = ui::Held::new(&ui::COUNT.model_waiting);
        let _permit = self.permits.acquire().await?;
        drop(waiting);
        let _request = ui::Request::start();
        let resp = match self.http.post(&self.url).bearer_auth(&self.key).json(body).send().await {
            Ok(r) => r,
            Err(e) => return Ok(Err(e.into())),
        };
        let status = resp.status();
        if !status.is_success() {
            let text = resp.text().await.unwrap_or_default();
            // An exhausted quota arrives as a 400, though nothing is wrong with the request.
            let transient = status.as_u16() == 429 || status.is_server_error() || text.contains("quota");
            let error = anyhow!("HTTP {status}: {text}");
            return if transient { Ok(Err(error)) } else { Err(error) };
        }
        Ok(receive(resp).await)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::sync::{atomic::AtomicUsize, Arc};
    use tokio::{io::{AsyncReadExt, AsyncWriteExt}, net::TcpListener};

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

    /// A client of a server that answers its nth request (from 0) with `reply(n)`: status and body.
    async fn client(reply: impl Fn(usize, &Llm) -> (u16, &'static str) + Send + 'static) -> (Arc<Llm>, Arc<AtomicUsize>) {
        let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
        let url = format!("http://{}", listener.local_addr().unwrap());
        let mut llm = Llm::new(&url, "k".into(), "m".into(), "max".into(), 1).unwrap();
        llm.tick = Duration::from_micros(10);
        let (llm, requests) = (Arc::new(llm), Arc::new(AtomicUsize::new(0)));
        let (server, seen) = (llm.clone(), requests.clone());
        tokio::spawn(async move {
            loop {
                let (mut socket, _) = listener.accept().await.unwrap();
                let mut request = Vec::new();
                // The body is JSON, so the request is whole once it ends by closing the object.
                while !request.ends_with(b"}") {
                    let mut buf = [0; 4096];
                    let n = socket.read(&mut buf).await.unwrap();
                    request.extend_from_slice(&buf[..n]);
                }
                let (status, body) = reply(seen.fetch_add(1, Relaxed), &server);
                let head = format!("HTTP/1.1 {status} X\r\nContent-Length: {}\r\nConnection: close\r\n\r\n", body.len());
                socket.write_all(format!("{head}{body}").as_bytes()).await.unwrap();
            }
        });
        (llm, requests)
    }

    const DONE: &str = "data: {\"choices\":[{\"delta\":{\"content\":\"ok\"},\"finish_reason\":\"stop\"}]}\n\ndata: [DONE]\n\n";
    const QUOTA: &str = "{\"error\":{\"message\":\"Your daily usage quota has been exhausted.\"}}";

    #[tokio::test]
    async fn quota_and_outages_are_waited_out() {
        for failure in [(400, QUOTA), (500, "down")] {
            let (llm, requests) = client(move |n, _| if n < 3 * TRIES as usize { failure } else { (200, DONE) }).await;
            let (msg, _) = llm.chat(&[], &json!([])).await.unwrap();
            assert_eq!(msg["content"], "ok");
            assert_eq!(requests.load(Relaxed), 3 * TRIES as usize + 1);
        }
    }

    #[tokio::test]
    async fn a_rejected_request_is_not_retried() {
        let (llm, requests) = client(|_, _| (400, "context too long")).await;
        assert!(llm.chat(&[], &json!([])).await.is_err());
        assert_eq!(requests.load(Relaxed), 1);
    }

    #[tokio::test]
    async fn a_request_failing_while_others_succeed_is_given_up() {
        let (llm, requests) = client(|_, llm| {
            llm.served.fetch_add(1, Relaxed);
            (500, "poisoned")
        })
        .await;
        assert!(llm.chat(&[], &json!([])).await.is_err());
        assert_eq!(requests.load(Relaxed), TRIES as usize);
    }

    #[test]
    fn a_cut_off_stream_is_an_error() {
        let mut r = Reply::default();
        r.event(br#"{"choices":[{"delta":{"content":"half"}}]}"#).unwrap();
        assert!(r.message().is_err());
    }
}
