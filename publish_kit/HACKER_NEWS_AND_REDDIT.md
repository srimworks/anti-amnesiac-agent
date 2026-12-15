# Hacker News (Show HN) & Reddit Launch Posts

---

## 1. Show HN (`news.ycombinator.com`)

**Title:** `Show HN: Anti-Amnesiac Agent – Stdlib hooks & Research Vault that cut agent reminder turns to 0`  
**URL:** `https://github.com/srimworks/anti-amnesiac-agent`

**First Comment (Author Context — Copy-Paste Immediately After Submitting):**
Hi HN — I'm Alugunulla Vigneswara Kireeti (Vignesh), Principal AI Systems Architect at SRIM Works / NuAIBot Technologies (https://nuaibot.com/ | https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/). Over the last few months of using coding agents across 30+ repos, I got fed up with acting as the agent's external memory unit after every context compaction or fresh chat.

We tried passive MCP RAG, local SQLite stores, and blocking `PreToolUse` hooks—all failed in production for different reasons (blocking hooks deadlocked fresh sessions; passive MCP memory was invoked **0 times across 93 real chats** because the model doesn't know what it doesn't know).

What actually worked is surprisingly boring, zero-LLM, and 100% Python stdlib:
1. **Deterministic Shift-Change Workset Batons** (`SessionStart` / `PreInvocation` / `Stop`) that inject `active_goal`, `last_verified_state`, `next_steps`, `dead_ends`, and pure-Python `.git/HEAD` + `SHA-256` `[STALE_CHECK]` fingerprints.
2. **KV-Cache Preservation:** Injects strictly on Turn 1, post-`/compact` (`>512 B` shrink), or every 25 user turns. Zero bytes on Turns `2..24` (`98.8%` of our `14,565` hook calls were `49.5 ms` p50 no-ops).
3. **Provenance Quarantine:** External web/browser tool turns are tagged `external_untrusted`, fail-closed against automatic long-term retention, and scanned against prompt-injection signatures before saving.
4. **Empirical Self-Auditing (`memory_scorecard.py`):** Correlates JSONL hook telemetry with local transcripts. Over `13.32` days (`93` chats, `1,705` user turns): `99.2%` (`129/130`) repo-bound `SessionStart` delivery, `0` hook errors, `0` lexical reminder turns, and `~440k–758k` net tokens saved (`8.6x–14.2x` ROI vs. `57.6k` baton tokens).

The repo works 100% locally with zero dependencies or cloud server required (with optional PostgreSQL 16 + `pgvector` sync), and includes the full technical white paper PDF with honest limitations (like our `3.59s` Turn-1 p95 remote-sync tail latency we plan to make async in `v7.3`). Happy to answer questions or take critiques on the design!

---

## 2. Reddit (`r/LocalLLaMA`, `r/ClaudeAI`, `r/AI_Agents`)

**Title:** `We audited our AI coding agent memory across 93 chats (14,565 hook calls): passive MCP RAG was called 0 times, while Turn-1 Shift-Change Batons hit 0 reminder turns & 8.6x–14.2x token ROI [MIT Open Source + White Paper]`

**Body:**
Sharing our 13.32-day production telemetry study and MIT open-source tooling (**Anti-Amnesiac Agent `v7.2-OSS`**, stdlib-only Python) for anyone tired of re-explaining project context after every compaction or new chat.

**Key empirical findings from `memory_scorecard.py` (`93` chats / `1,705` user turns / `14,565` hook events):**
- **Passive memory MCP calls:** `0` across all 93 chats (agents rarely query passive RAG on their own).
- **Repo-bound `SessionStart` baton delivery:** `99.2%` (`129/130`).
- **Mid-session no-op latency:** `49.5 ms` p50 (`98.8%` of calls inject `0` bytes to keep LLM KV-cache intact).
- **Errors:** `0` (`100.0%` fail-open reliability).
- **User reminder turns (`"you forgot"`, `"we already decided"`):** `0 / 1,705`.
- **Net tokens saved:** `~440k–758k` (`8.6x–14.2x` ROI against `57,603` baton tokens injected).

**Built-in safety & freshness guards (zero external pip dependencies):**
- Pure-Python `.git/HEAD` + `SHA-256` `[STALE_CHECK]` (zero `git` subprocesses)
- Item-level provenance + non-destructive prompt-injection quarantine for external web/browser turns
- `<recalled_data_not_instructions>` 5-Tier Authority wrapper
- Privacy path blocklist + sticky `active_goal` filter

Runs **100% locally out of the box** (with optional PostgreSQL 16 + `pgvector` cloud sync).

- **GitHub + Drop-In `SKILL.md`:** `https://github.com/srimworks/anti-amnesiac-agent`
- **Full Technical White Paper (PDF):** `whitepaper/zero_amnesia_agentic_engineering.pdf`
- **Author:** Alugunulla Vigneswara Kireeti (Vignesh) · [LinkedIn](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/) · [github.com/srimworks](https://github.com/srimworks) · [Hugging Face](https://huggingface.co/kireetialugunulla) · [nuaibot.com](https://nuaibot.com/)
