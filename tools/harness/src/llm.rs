//! Minimal OpenAI-compatible chat client with bounded concurrency and backoff.

use anyhow::{anyhow, bail, Result};
use serde_json::{json, Value};
use std::{sync::atomic::{AtomicU64, Ordering::Relaxed}, time::Duration};
use tokio::sync::Semaphore;

/// Tokens spent by every request so far, as reported by the server.
#[derive(Default)]
pub struct Usage { pub prompt: AtomicU64, pub completion: AtomicU64, pub total: AtomicU64 }

pub struct Llm { http: reqwest::Client, url: String, key: String, model: String, permits: Semaphore, pub usage: Usage }

impl Llm {
    pub fn new(base_url: &str, key: String, model: String, concurrency: usize) -> Result<Self> {
        Ok(Self {
            http: reqwest::Client::builder().timeout(Duration::from_secs(600)).build()?,
            url: format!("{}/chat/completions", base_url.trim_end_matches('/')),
            key, model, permits: Semaphore::new(concurrency), usage: Usage::default(),
        })
    }

    /// Returns (assistant message, total tokens). The message is replayed verbatim in history.
    pub async fn chat(&self, messages: &[Value], tools: &Value) -> Result<(Value, u64)> {
        let body = json!({"model": self.model, "messages": messages, "tools": tools, "tool_choice": "auto"});
        let mut last = anyhow!("no attempts");
        for attempt in 0..6 {
            if attempt > 0 { tokio::time::sleep(Duration::from_secs(1 << attempt)).await; }
            let _permit = self.permits.acquire().await?;
            let sent = self.http.post(&self.url).bearer_auth(&self.key).json(&body).send().await;
            let resp = match sent { Ok(r) => r, Err(e) => { last = e.into(); continue } };
            let status = resp.status();
            if status.as_u16() == 429 || status.is_server_error() { last = anyhow!("HTTP {status}"); continue; }
            if !status.is_success() { bail!("HTTP {status}: {}", resp.text().await.unwrap_or_default()); }
            let v: Value = match resp.json().await { Ok(v) => v, Err(e) => { last = e.into(); continue } };
            let msg = v["choices"][0]["message"].clone();
            if !msg.is_object() { last = anyhow!("malformed response: {v}"); continue; }
            let count = |k: &str| v["usage"][k].as_u64().unwrap_or(0);
            let total = count("total_tokens");
            self.usage.prompt.fetch_add(count("prompt_tokens"), Relaxed);
            self.usage.completion.fetch_add(count("completion_tokens"), Relaxed);
            self.usage.total.fetch_add(total, Relaxed);
            return Ok((msg, total));
        }
        Err(last)
    }
}
