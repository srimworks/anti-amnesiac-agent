# Hacker News (`Show HN`) Launch Post

**Title:** `Show HN: Anti-Amnesiac Agent – Stdlib hooks & Research Vault that cut agent reminder turns to 0`  
**URL:** `https://github.com/srimworks/anti-amnesiac-agent`

---

## First Comment (Author Context — Copy-Paste Immediately After Submitting)

Hi HN — I'm Alugunulla Vigneswara Kireeti (Vignesh), Principal AI Systems Architect at SRIM Works / NuAIBot Technologies (https://nuaibot.com/). Over the last few months of using coding agents across 30+ repos, I got tired of acting as the agent's external memory unit after every context compaction or fresh chat.

We tried passive MCP RAG, local SQLite stores, and blocking `PreToolUse` hooks—all failed in production for different reasons (blocking hooks deadlocked fresh sessions; passive MCP memory was invoked **0 times across 93 real chats** because the model doesn't know what it doesn't know).

What actually worked is surprisingly boring, zero-LLM, and 100% Python stdlib:
1. **Deterministic Shift-Change Workset Batons** (`SessionStart` / `PreInvocation` / `Stop`) that inject `active_goal`, `last_verified_state`, `next_steps`, `dead_ends`, and pure-Python `.git/HEAD` + `SHA-256` `[STALE_CHECK]` fingerprints.
2. **KV-Cache Preservation:** Injects strictly on Turn 1, post-`/compact` (`>512 B` shrink), or every 25 user turns. Zero bytes on Turns `2..24` (`98.8%` of our `14,565` hook calls were `49.5 ms` p50 no-ops).
3. **Provenance Quarantine:** External web/browser tool turns are tagged `external_untrusted`, fail-closed against automatic long-term retention, and scanned against prompt-injection signatures before saving.
4. **Empirical Self-Auditing (`memory_scorecard.py`):** Correlates JSONL hook telemetry with local transcripts. Over `13.32` days (`93` chats, `1,705` user turns): `99.23%` (`129/130`, 95% Wilson CI `[95.77%, 99.86%]`) repo-bound `SessionStart` delivery, `0/14,565` hook errors (`CI [0.000%, 0.026%]`), `0/1,705` lexical reminder turns (`CI [0.000%, 0.225%]`), and `~440k–758k` net tokens saved (`8.6x–14.2x` ROI vs. `57.6k` baton tokens).
5. **Compared Against 2026 Frontier Frameworks:** Independent benchmarks (`VibeMemBench` `arXiv:2609.23570`, `MemoryAgentBench`, `DolphinBench`, `jimmytoan.com`, `agent-memory-eval`) show `11/12` coding-agent × framework pairings failing Memory-Off and `40%` instruction-pollution failures—validating why our `~343`-token zero-LLM baton (`7.8x–78.7x` smaller than Zep/Mem0/Letta/default-Hindsight; `$0` write path vs. `33.8x–320x` LLM-on-write amplification) intentionally skips bi-temporal graphs (`git log` handles history) and autonomous LLM "dreaming" (prevents silent rule drift).

- **SRIM Works Blog:** https://srimworks.com/blogs/zero-amnesia-agentic-engineering/
- **NuAIBot Blog:** https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/
- **Technical White Paper (PDF):** Included in `/whitepaper/` & GitHub Releases

The repo works 100% locally with zero dependencies or cloud server required (with optional PostgreSQL 16 + `pgvector` sync), and the white paper is transparent about current limitations (like our `3.59s` Turn-1 p95 remote-sync tail latency we plan to make async in `v7.3`). Happy to answer questions or take critiques on the design!
