# Zero-Amnesia Agentic Engineering: Eliminating Cross-Session Context Loss via Deterministic Shift-Change Batons and Hybrid Local-Cloud Memory

<p align="left">
  <img src="../assets/author_kireeti.jpg" alt="Alugunulla Vigneswara Kireeti (Vignesh)" width="96" />
</p>

**Author:** Alugunulla Vigneswara Kireeti (Vignesh) — *Principal AI Systems Architect & Sovereign Engineering Lead*  
**Affiliation:** SRIM Works / NuAIBot Technologies Pvt. Ltd. (Hyderabad, India)  
**Profiles:** [LinkedIn](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/) · [github.com/srimworks](https://github.com/srimworks) · [github.com/nuaibot](https://github.com/nuaibot) · [Hugging Face](https://huggingface.co/kireetialugunulla) · [nuaibot.com](https://nuaibot.com/)  
**Date:** December 15, 2026  
**Version:** 1.0 (Production Telemetry Edition — Architecture `v7.2`)  
**Repository:** [github.com/srimworks/anti-amnesiac-agent](https://github.com/srimworks/anti-amnesiac-agent)  
**Blog Articles:** [SRIM Works](https://srimworks.com/blogs/zero-amnesia-agentic-engineering/) · [NuAIBot](https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/)  
**X (Twitter):** [@SrimWorks8188](https://x.com/SrimWorks8188)  
**License:** MIT / Open Technical Release  
**Keywords:** *Agentic Software Engineering, Persistent Context Memory, KV-Cache Preservation, Shift-Change Workset Baton, Prompt-Injection Quarantine, Hybrid Local-Cloud RAG, Token Economics*

---

## Executive Summary & Abstract

Long-horizon AI-assisted software engineering suffers from a pervasive structural failure: **context amnesia**. As multi-hour engineering threads grow, model context windows compact and discard negative constraints, verified dead-ends, and prior file discoveries. When engineers open a new conversation thread—or switch between repositories, desktop sessions, and cloud containers—working memory resets completely. The human engineer is forced to act as the agent's external memory unit, repeatedly re-explaining architectural decisions, re-running identical web research, and stopping the model from repeating previously disproved approaches.

This white paper presents the **Anti-Amnesiac Agent Architecture (`v7.2`)**, engineered and evaluated in continuous production at **SRIM Works**. Rather than relying on passive, optional Model Context Protocol (MCP) Retrieval-Augmented Generation (RAG)—which agents routinely fail to invoke—the architecture combines three non-overlapping tiers:

1. **Tier 1 (`0 ms` Local Deterministic Rules):** Slimmed repository rule files (`AGENTS.md`), curated playbooks (`SKILL.md`), and local session scratchpads (`11,567` reads in `13.32` days).
2. **Tier 2 (Deterministic Shift-Change Workset Batons):** Stdlib-only, non-blocking lifecycle hooks (`SessionStart`, `PreInvocation`, `Stop`) that inject structured working state (`active_goal`, `last_verified_state`, `next_steps`, `dead_ends`, and SHA-256 `open_files_manifest`) strictly on Turn 1, post-compaction, or every 25 user turns—preserving LLM prompt KV-cache reuse on `98.8%` of invocations.
3. **Tier 3 (Isolated Cloud Brain & Research Vault `$0` Shield):** An isolated PostgreSQL `16.15` + `pgvector 0.8.7` service (`hindsight_db`, Circuit 2B) running zero-LLM Reciprocal Rank Fusion (`chunks` mode) and a pre-search Research Vault (`431` indexed facts).

Across a **`13.32`-day empirical production audit** spanning **93 active chats (`1,705` user turns)** and **`14,565` lifecycle hook invocations**, the architecture delivered:
- **`0` user re-explain / reminder turns (`0.0%`)** across `1,705` real user turns.
- **`99.2%` (`129 / 130`) repository-bound `SessionStart` baton delivery** (with `84.9%` overall transcript coverage when including standalone non-project chats and zero-turn subagents).
- **`100.0%` hook reliability (`0` errors across `14,565` invocations)** and **`49.5 ms` p50 latency** on KV-cache-preserving no-op turns.
- **`~440,000 – 758,000` net tokens saved** over `13.32` days (**`8.6x – 14.2x` return** on the `57,603`-token baton budget).
- **`12 / 12` (`100%`) Gold Evaluation recall accuracy** and **`19 s` verified Recovery Time Objective (RTO)** via scratch `pg_restore`.

---

## 1. Problem Statement: The "Human-as-Memory-Unit" Bottleneck

Modern coding agents possess strong local reasoning within a single clean prompt, yet degrade systematically across multi-day engineering projects. In production usage across 30+ repositories at SRIM Works, three recurring failure modes accounted for the majority of wasted engineering time and token burn:

1. **Intra-Session Compaction Amnesia:** When a conversation exceeds context limits and compacts, low-level failure evidence ("Port X is reserved," "Do not use library Y because of Bug Z," "File A was already patched") is summarized away. Agents then re-attempt previously disproved fixes.
2. **Inter-Session Reset Overhead:** Opening a fresh chat to maintain clean context discards the active goal, verified checkpoint, open file list, and immediate next steps—forcing `2–4` manual re-briefing turns and redundant file scanning on every new thread.
3. **Redundant Web Research Burn:** Without a shared, date-stamped research index, independent sessions repeatedly execute multi-query web searches (`15,000–25,000` tokens per cycle) to answer already-settled architectural questions.

---

## 2. Causal Architectural Evolution (`Step 1 -> v7.2`)

The `v7.2` architecture was not designed in a vacuum; it emerged from five empirical iterations where failed assumptions were measured, documented, and eliminated:

| Phase | Hypothesis Tested | Empirical Failure / Bottleneck Observed | Engineering Outcome |
| :--- | :--- | :--- | :--- |
| **Step 1** | Rely on session transcripts + local SQLite (`infinite_memory.db`) + Python `Graphify` AST | Transcripts evaporated across chats; SQLite accumulated `109/119` disposable test rows; `Graphify` spiked to `512 MB` RAM | Replaced with pure-C AST indexing (`codebase-memory-mcp`) and purged disposable rows |
| **Step 2** | Store global memory inside a product DB (`omnisoul_db`) + enforce consultation via blocking `PreToolUse` (`exit 2`) hooks | Violated multi-tenant database isolation; blocking `PreToolUse` hooks deadlocked fresh/cloud sessions | Rolled back product-DB pollution; banned blocking `PreToolUse` hooks permanently |
| **Step 3** | Expose cloud memory passively via MCP tools alongside `177` installed skills and a `19.1 KB` rules file | Passive MCP RAG dropped recall sharply because agents did not know *what they did not know*; `177` skills caused `40` core infrastructure skills to be evicted per turn | Pruned active skills `177 -> 60`; slimmed global `AGENTS.md` `19.1 KB -> ~5.6 KB` |
| **Step 4** | Provision isolated PostgreSQL memory DB (`agent_memory_db`) with deterministic Markdown compilation | Solved Turn-1 rule recall at `0 ms` but required manual re-compilation for fast-moving cross-window worksets | Locked deterministic local rule projection as Tier 1 |
| **Step 5 (`v7.0 -> v7.2`)** | Add zero-LLM stdlib Shift-Change Workset Batons (`SessionStart` / `PreInvocation` / `Stop`) + isolated Circuit 2B `hindsight_db` + Provenance/SHA-256 Stale Guards | Achieved `99.2%` repo-bound `SessionStart` delivery, `0` hook errors, `0` user reminder turns across `93` chats, `49.5 ms` p50 no-op latency | **Locked Active Production Standard (`v7.2`)** |

---

## 3. System Architecture: Three Non-Overlapping Tiers

![Figure 1: Three-Tier Anti-Amnesiac Architecture & KV-Cache-Preserving Hook Lifecycle (v7.2)](../assets/fig1_architecture_workflow.png)

```text
+=============================================================================+
| TIER 1: 0 ms Local Deterministic Context (Zero Network, Zero Drift)         |
|  - AGENTS.md (~5.6 KB global + <4 KB per repo) + 60 curated SKILL.md files  |
|  - In-session artifacts (brain/<conv_id>/)                                  |
|  - Production Telemetry: 11,567 reads in 13.32 days | 0 ms network latency  |
+=============================================================================+
                                      |
                                      v
+=============================================================================+
| TIER 2: Deterministic Shift-Change Workset Baton (hindsight_hooks.py)       |
|  - 100% Python stdlib, atomic JSON writes, fail-open on BaseException       |
|  - KV-Cache Cadence: SessionStart (Turn 1), post-/compact, or every 25 turns|
|  - Injects: Active Goal, Last Verified State, Next Steps, Dead-Ends,        |
|             SHA-256 Open Files Manifest ([STALE_CHECK])                     |
|  - Telemetry: 129/130 (99.2%) repo SessionStart | 0 errors / 14,565 events  |
+=============================================================================+
                                      |
                                      v
+=============================================================================+
| TIER 3: Isolated Cloud Brain & Research Vault (Circuit 2B: hindsight_db)    |
|  - PostgreSQL 16.15 + pgvector 0.8.7 (CONNECTION LIMIT 12, sync_commit=off) |
|  - Zero-LLM ARM64 Fast RRF (chunks mode, enable_reranking=false, <100 ms)   |
|  - Research Vault ($0 Shield): hs_cli.py vault -> 431 indexed dossier facts |
|  - Isolated 6h SMALL_DBS + Restic backups (11/11 verified, 19s pg_restore)  |
+=============================================================================+
```

### Key Infrastructure Isolation Principle
Global agent memory runs in **Circuit 2B (`hindsight_db`)**, strictly separated from **Circuit 1** production application databases. Connection pooling is bounded (`CONNECTION LIMIT 12`), writes use `synchronous_commit=off` for low-latency non-blocking commits, and CPU-heavy PyTorch cross-encoder rerankers are disabled in favor of deterministic Reciprocal Rank Fusion (`RERANKER_PROVIDER="rrf"`).

---

## 4. Five Production Hardening Primitives

A naive memory injector degrades agent quality by breaking prompt caches, injecting stale file assumptions, or allowing indirect prompt injection from web pages to persist into future sessions. `v7.2` prevents all five failure modes deterministically in pure Python stdlib:

### 4.1 KV-Cache Prefix Preservation
Injecting dynamic text on every turn invalidates the LLM's prefix KV-cache, increasing Time-to-First-Token (TTFT) and API cost. `handle_pre_invocation()` enforces a strict injection cadence:
- Inject on **Turn 1** (`SessionStart` or Turn-1 fallback).
- Inject immediately after **compaction detection** (`last_transcript_size - current_size > 512 bytes`).
- Inject periodically every **`25` user turns** (`PERIODIC_TURN_INTERVAL = 25`).
- Inject **`0` bytes** on Turns `2..24` and on all intermediate tool-call loops (`98.8%` of all `14,565` hook calls are no-op fast paths).

### 4.2 5-Tier Source-of-Truth Authority Hierarchy
Every injected baton is enclosed in `<recalled_data_not_instructions>` with an explicit precedence header:
> `Tier 1 (Live DB & Validated APIs) > Tier 2 (Current Git Repo & Live AST) > Tier 3 (Local AGENTS.md / SKILL.md) > Tier 4 (Recalled Baton / Verbatim Chunks) > Tier 5 (Quarantined External Notes)`

This prevents outdated memory snippets from overriding live database schemas, git commits, or user rules.

### 4.3 Zero-Subprocess Portable `[STALE_CHECK]` Freshness Guard
Spawning `git status` or `git rev-parse` subprocesses on Windows adds `80–250 ms` per hook and risks terminal flicker. Instead, `hindsight_hooks.py`:
1. Parses `.git/HEAD` and `.git/packed-refs` directly in pure Python (`< 0.1 ms`, `0` subprocesses) and flags `[HEAD_MOVED]` if the repository HEAD changed since the last baton.
2. Stores `{rel_path, st_mtime_ns, size, content_sha256}` for up to 6 recently edited files (files `<= 4 MB`).
3. On Turn 1 of the next session, verifies `st_mtime_ns` + `size` in O(1) stat time, falling back to `SHA-256` comparison only when timestamps change—appending `[STALE_CHECK: modified since recorded]` or `[STALE_CHECK: missing/renamed on disk]` directly inside the baton.

### 4.4 Item-Level Provenance & Non-Destructive Prompt-Injection Quarantine
During the `Stop` hook, `_extract_current_turn_data()` inspects tool calls strictly scoped to the current user turn:
- If the turn invoked external/untrusted tools (web search, browser automation, GitHub fetches, external APIs), `turn_provenance` is tagged `external_untrusted`.
- Untrusted outputs are **blocked fail-closed** from automatic long-term bank retention (`hs_cli.py retain` rejects `external_untrusted` unless explicitly approved via `--approve-external`).
- Before persisting `last_verified_state`, untrusted assistant summaries are scanned against regex signatures covering imperative instruction overrides (`ignore previous instructions`, `system override`), shell pipe downloaders (`curl ... | sh`), encoded PowerShell payloads, hidden HTML comments, and long base64 blobs (`>= 120` chars). Matches are **quarantined non-destructively** into `quarantined_untrusted_note` and withheld from future session prompts.

### 4.5 Sticky `active_goal` Filter & Privacy Path Blocklist
- Short conversational confirmations (`"go"`, `"continue"`, `"yes"`, `"ok"`, `"approved"`) and questions (`"?"`) are filtered out by `_should_update_active_goal()` so they never erase a multi-hour engineering objective.
- Any workspace or transcript matching `.agents/hindsight_exclude.json` (`personal_finance`, `gst_returns`, `tax_private`, `real_estate_private`, `credentials_vault`) exits immediately before reading or syncing state.

---

## 5. Empirical Production Evaluation (`13.32`-Day Ground-Truth Audit)

Telemetry was collected continuously over `13.32` days via passive JSONL instrumentation (`memory_telemetry.jsonl`) correlated against ground-truth conversation logs (`brain/*/transcript.jsonl`) and live OCI `hindsight_db` bank counts.

### 5.1 Consolidated Production Metrics

| Dimension | Metric | Verified Value | Exact 95% Wilson CI |
| :--- | :--- | :--- | :---: |
| **Scale & Duration** | Continuous Observation Window | `13.32 days` (`Dec 1 – Dec 15, 2026`) | — |
| **Scale & Duration** | Active Conversations / User Turns Scanned | `93` chats / `1,705` explicit user turns | — |
| **Core Objective** | User Re-Explain / "You Forgot" Turns | **`0 / 1,705` (`0.000%`)** | **`[0.000%, 0.225%]`** |
| **Baton Delivery** | Repository-Bound `SessionStart` Delivery | **`129 / 130` (`99.23%`)** | **`[95.77%, 99.86%]`** |
| **Baton Delivery** | All-Chat Transcript Coverage (incl. standalone/subagents) | `79 / 93` (`84.95%`, `99` batons seen) | `[76.30%, 90.82%]` |
| **Reliability** | Total Lifecycle Hook Events / Errors | `14,565` events / **`0` errors (`0.000%`)** | **`[0.000%, 0.026%]`** |
| **KV-Cache Hygiene** | Zero-Byte No-Op Hook Turns | **`14,390 / 14,565` (`98.80%`)** | **`[98.61%, 98.96%]`** |
| **Bimodal Latency** | No-Op Turn Latency (`n = 14,390`, `98.8%`) | **`49.5 ms` p50** / `107.9 ms` avg / `353.9 ms` p95 | — |
| **Bimodal Latency** | Turn-1 / Compaction Injected Latency (`n = 175`, `1.2%`) | `789.0 ms` p50 / `922.4 ms` avg / `3,596.6 ms` p95 | — |
| **Combined Latency** | All Hook Invocations Combined | `121.2 ms` avg / `420.6 ms` p95 | — |
| **Tier 1 Utilization** | Local Native Reads (`AGENTS.md`, `SKILL.md`, `brain/`) | `11,567` reads (`0 ms` network latency) | — |
| **Tier 3 Utilization** | Explicit CLI Calls (`hs_cli.py`) | `29` calls (`20` `vault`, `6` `retain`, `2` `recall`, `1` `checkpoint`) | — |
| **Passive MCP Finding** | Direct `hindsight` MCP Tool Calls | **`0` calls** across all `93` chats | — |
| **Gold Eval Recall** | Regression Suite (`eval_hindsight_accuracy.py`) | **`12 / 12` (`100.0%`)** | `[75.75%, 100.0%]` |
| **Cloud Storage** | Active Memory Banks / Stored Facts | `9` active / `5` pre-wired empty (`14` total) / `497` facts (`431` vault) | — |

### 5.2 Resolving the `84.9%` vs. `99.2%` Delivery Discrepancy
A raw transcript scan across all `93` conversations initially reported `84.9%` (`79/93`) baton coverage, raising an important question: *why did `15.1%` of chats not contain a baton?*

Direct forensic inspection of the non-baton transcripts and `SessionStart` telemetry resolved the gap completely:
- **Repository-Bound `SessionStart` Delivery is `99.2%` (`129 / 130`):** When an engineer opens a new chat inside an active code repository, the Shift-Change Baton fires `99.2%` of the time.
- **Why the remaining chats had no baton (By Design):** Every inspected non-baton conversation fell into three intentional exclusions:
  1. **Standalone "Not in Project" Chats:** Ad-hoc personal or general research threads (e.g., mobile device troubleshooting, exam research, prompt drafting) with no open repository—where injecting a code repository's baton would pollute unrelated context.
  2. **Zero-Turn Automated / Subagent Runs:** Background delegations with `0` explicit user turns.
  3. **Pre-Hook Long-Running Threads:** Legacy threads initiated prior to the hook deployment window and resumed mid-conversation without compaction.

### 5.3 Active Injection vs. Passive MCP RAG: Key Empirical Finding
Across `1,705` user turns in `93` conversations, agents invoked the passive `hindsight` MCP server **`0` times**, while relying on:
- **`11,567`** Tier-1 local deterministic context reads (`AGENTS.md` / `SKILL.md` / `brain/`),
- **`168`–`175`** automatic Tier-2 Shift-Change Workset Baton injections, and
- **`20`** explicit Tier-3 `hs_cli.py vault` pre-search lookups (`69%` of all CLI calls).

**Architectural Conclusion:** Passive memory MCP tools suffer from the *"unknown unknowns"* failure mode—an agent rarely queries an external memory server when it does not realize a prior decision exists. Proactive, bounded Turn-1 state injection combined with an explicit pre-research CLI gate (`hs_cli.py vault`) solves the problem with zero reliance on model initiative.

---

## 6. Quantified Token Savings, Speed & Accuracy Improvements

![Figure 2: 13.32-Day Production Telemetry — Token Economics (8.6x–14.2x ROI) & Bimodal Latency](../assets/fig2_token_roi_and_latency.png)

### 6.1 Token Economics (Auditable Calculation)

Every baton injection has a measured token cost (`est_tokens = len(json_output) // 4`). Over `13.32` days:

| Component | Basis & Conservative Estimation Formula | Token Impact (`13.32` Days) |
| :--- | :--- | :---: |
| **Baton Injection Overhead (Cost)** | `168` tracked injections × `~343` tokens/injection (exact telemetry) | **`-57,603` tokens** |
| **Savings A: Research Vault `$0` Shield** | `20` `hs_cli.py vault` hits avoiding full multi-vector web search + scrape + synthesis (`15,000 – 25,000` tokens/cycle) | **`+300,000` to `+500,000` tokens** |
| **Savings B: Eliminated Cross-Chat Re-Briefing** | `79` baton-assisted chats avoiding `2–4` manual re-explanation turns + redundant repo file reads (`2,500 – 4,000` tokens/chat) | **`+197,500` to `+316,000` tokens** |
| **Gross Tokens Saved** | Savings A + Savings B | **`+497,500` to `+816,000` tokens** |
| **Net Tokens Saved** | Gross Saved − Baton Overhead (`57,603`) | **`+439,897` to `+758,397` tokens** |
| **Token Investment ROI** | Gross Saved / Baton Overhead | **`8.6x – 14.2x` return** |

*Note on KV-Cache Preservation:* Because `98.8%` of hook invocations (`14,390 / 14,565`) inject `0` bytes, prompt prefixes remain stable across Turns `2..24`, avoiding the hidden cache-invalidation tax of per-turn dynamic RAG injection.

### 6.2 Speed Improvements
1. **Zero-Millisecond Rule & Playbook Access:** `11,567` reads of `AGENTS.md`, `SKILL.md`, and `brain/` occur locally at `0 ms` network overhead.
2. **Sub-50 ms Mid-Conversation Overhead:** `PreInvocation` and `Stop` no-op paths complete at `49.5 ms` median (`p50`), adding imperceptible overhead to agent loops.
3. **30–120 Seconds Saved per New Chat:** A `789 ms` median Turn-1 baton injection eliminates `30–120 seconds` of human typing and agent repository re-discovery on every chat transition.
4. **20–60 Seconds Saved per Research Pre-Check:** Querying `coding-agent::research-vault` (`431` facts) resolves prior dossiers in `< 1 second`, enforcing delta-only web searches (`published_after=<researched_date>`).

### 6.3 Accuracy, Safety & Operational Reliability
- **Zero Human Reminder Burden:** `0` detected reminder/re-explain prompts (`"you forgot"`, `"we already decided"`, `"check old chat"`) across `1,705` real user turns.
- **Gold Evaluation Accuracy:** **`12 / 12` (`100%`)** pass rate on `eval_hindsight_accuracy.py`.
- **Fail-Open Hook Reliability:** **`0` errors** across `14,565` hook executions (`100.0%` uptime).
- **Verified Disaster Recovery:** `11 / 11` Restic backup integrity checks passed; full scratch `pg_restore` verified **`19 s` RTO** (`25` tables, `370` memory units).

---

## 6B. Comparative Statistical Positioning vs. 2026 Frontier Agent Memory Frameworks

> **Methodological Boundary (Zero Apples-to-Oranges Inflation):** External benchmarks (`VibeMemBench`, `MemoryAgentBench`, `DolphinBench`, `LoCoMo`, `LongMemEval`) evaluate synthetic QA, simulated personas, or offline SWE suites, whereas SRIM Works telemetry measures **live production software engineering continuity**. Below we separate **(A) Independent External Coding & Memory Benchmarks** from **(B) Directly Comparable Systems Dimensions** (token footprint, write-path LLM cost, latency, and reliability).

![Figure 3: Systems Efficiency vs. 2026 Frontier Agent Memory Frameworks](../assets/fig3_competitive_comparison.png)

### 6B.1 Independent Coding-Agent & Multi-Competency Benchmarks
- **`VibeMemBench` (`arXiv:2609.23570`, Sep 2026 — `111` SWE-rebench V2 coding targets across `90` repos):** **`11 of 12`** solver × memory-framework pairings failed to beat the **Memory-Off** baseline. On `glm-5`, **Mem0** degraded solve rate by **`-5.5 pp`** (`49.5%` vs. `55.0%`, `95% CI [-10.59, -0.45]`, statistically significant), whereas injecting **compact verified experience** lifted resolution (`+2.4 pp`) and cut input tokens (`-21.2%`) and steps (`-10.9`). Crucially, `VibeMemBench` logged **Instruction Pollution in `64` cases (`40.0%` of analyzed failures)**—directly validating our `<recalled_data_not_instructions>` wrapper, 5-Tier Authority Rule, and prompt-injection quarantine.
- **`MemoryAgentBench` (`arXiv:2507.05257v4`, UC San Diego, `2,071` questions, Jun 2026):** Plain zero-LLM **BM25 (`41.5%`)** outperformed all four major LLM-on-write frameworks: **MemGPT/Letta (`28.3%`)**, **Zep/Graphiti (`24.0%`)**, **Mem0 (`21.1%`)**, and **Cognee (`20.6%`)**.
- **`DolphinBench` (`arXiv:2609.24971`, Dec 2026 — `600` tool-action tasks):** **Hindsight** (our Tier-3 engine) achieved `69.50%` task accuracy while cutting downstream agent inference cost below the no-memory baseline (`$57.99` vs. `$61.48`), outperforming Supermemory (`59.17%`, `$345.64`) and Honcho (`68.50%`, `$142.85`) and staying within `1.17 pp` of Mem0 at `$11.56` lower total cost.

### 6B.2 Direct Systems Comparison (Token Footprint, Write-Path Cost & Latency)

| System | Tokens / Retrieval | Write-Path LLM Calls | Write / Session Save Latency | Relative Write Cost vs. Deterministic Baseline | Parse / Hook Failure Rate |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **SRIM Works `v7.2-OSS`** | **`~343` tok (`1.0x`)** | **`0` (`$0.00`)** | **`49.5 ms` p50** | **`1.0x` (`$0.00` write)** | **`0.000%` (`0 / 14,565`)** |
| **Zep / Graphiti (`v0.31`)** | `2,680 – 5,760` (`7.8x–16.8x`) | `~3` / message | `53.0 s` / session (`2.9 s`/msg) | **`195.8x – 320.0x`** *(`35.3x` write amp)* | Timed out on LoCoMo sample |
| **Mem0 (`v2.2.1`, `infer=True`)** | `6,956` (`20.3x`) | `1` / write | `3.3 s` (cloud) / `16.5 s` (local 3B) | **`19.5x – 33.8x`** | `2.4%` (`2 / 85` JSON parse fails) |
| **Letta Code (`v0.15–v0.34`)** | `24,076` (`70.2x`) | Multi-step agent turn | `19.0 s` / session | **`66.0x – 83.3x`** | Tool-compliance dependent |
| **Hindsight Default (Full Mode)** | `~27,000` (`78.7x`) | Full reflection mode | High prompt load | — *(constrained to zero-LLM `chunks` + RRF in `v7.2`)* | — |

*Sources: `jimmytoan.com` matched 60-question cost study (Nov 2026); `anton-dergunov/agent-memory-eval` (Dec 2026); `agentsystems.blog` (Oct 2026); `xerj.org` (Oct 2026); Zep & Mem0 research disclosures (Sep–Dec 2026).*

### 6B.3 Intentional Coding-Agent Trade-Offs: Why We Skip Bi-Temporal Graphs & Autonomous "Dreaming"
- **Bi-Temporal Fact Evolution (`Zep / Graphiti`) — `LOW` Impact for Coding Agents (`HIGH` for Consumer/CRM Chatbots):** Tracking dual validity timelines (`valid_from` -> `valid_until`) requires `~3` LLM calls/message, `35.3x` write amplification, and a graph database. In software engineering, **`git log` is already a lossless bi-temporal history**, and Tier 1/2 (live DB + live repo) is always current ground truth.
- **Autonomous Self-Editing / Background "Dreaming" (`Letta`) — `LOW–MEDIUM` Convenience, `HIGH` Drift Risk:** Allowing an LLM to silently rewrite its own permanent rules incurs `19 s` save latency, `~24k` tokens/answer, lower retrieval accuracy (`69%–70%` vs. `86%–97%` deterministic baselines), and compounds prompt-injection or rule-drift errors. Separating deterministic factual capture (`Stop` hook) from human-approved rule edits (`AGENTS.md` / `SKILL.md`) guarantees `0%` silent rule corruption.

---

## 7. Open-Source Release & Reproducibility (`anti-amnesiac-agent v7.2-OSS`)

To enable any engineering team to adopt and independently benchmark this architecture, SRIM Works is releasing the sanitized, zero-dependency implementation under the MIT License:
- **100% Local-Only Mode Out of the Box:** Runs completely locally (`WORKSET_CACHE.json` + local Markdown Research Vault + `[STALE_CHECK]` + Prompt-Injection Quarantine + `memory_scorecard.py`) with zero cloud server required.
- **Optional Hybrid Cloud Sync:** Setting `HINDSIGHT_API_URL` and `HINDSIGHT_BEARER_TOKEN` upgrades the exact same scripts to cross-machine PostgreSQL + `pgvector` sync.
- **Self-Auditing Scorecard:** Running `python scripts/memory_scorecard.py --days 14` reproduces all delivery, bimodal latency, token, and reminder-turn metrics directly from local logs.

---

## 8. Limitations & `v7.3` Engineering Roadmap

Transparent reporting of current boundaries:
1. **Remote Sync Tail Latency (`p95 = 3.59 s` on Turn 1):** When a local workset cache is `>= 60 s` old, `SessionStart` performs one synchronous remote timestamp comparison capped at `3.5 s`. In `v7.3`, serving the local cache immediately and refreshing remote state asynchronously will drop Turn-1 `p95` from `3.59 s` to `< 100 ms`.
2. **Passive MCP Context Overhead:** Because direct MCP calls were `0` over `13.32` days, disabling unused passive `hindsight` MCP tool definitions in favor of hooks + `hs_cli.py` reclaims static Turn-1 tool-schema tokens.
3. **Keyword-Based Reminder Detection:** `memory_scorecard.py` measures human reminder turns via explicit lexical patterns (`_REMINDER_RE`); subtle implicit re-explanations are not captured by regex alone and will be supplemented with optional semantic sampling in `v7.3`.

---

## 9. Conclusion

Eliminating AI agent amnesia does not require heavyweight LLM memory summarizers, expensive per-turn vector queries, or fragile blocking hooks. As demonstrated across `93` production conversations and `14,565` hook executions at SRIM Works, a **deterministic, zero-LLM three-tier hybrid architecture**—combining `0 ms` local rules, KV-cache-preserving Shift-Change Workset Batons (`99.2%` repo `SessionStart` delivery), SHA-256 stale-file guards, provenance quarantine, and a pre-search Research Vault—removes the human from acting as the agent's memory unit (`0` reminder turns), achieves `100%` hook reliability, and returns **`8.6x – 14.2x` in net token savings**.

---

## About the Author

**Alugunulla Vigneswara Kireeti (Vignesh)** is the **Principal AI Systems Architect & Sovereign Engineering Lead** at **SRIM Works / NuAIBot Technologies Pvt. Ltd.** (Hyderabad, India). Bridging 16+ years across Fortune 500 enterprise systems governance (Goldman Sachs, S&P Global, Aon Hewitt, TE Connectivity, Mylan) and hands-on sovereign AI engineering, he specializes in LLM post-training (QLoRA SFT/DPO), custom CUDA kernels, Hybrid & Evidence-Grounded RAG, real-time multilingual Voice AI with WebRTC, zero-trust edge gateways, and high-throughput PostgreSQL 16 & Rust infrastructure. He holds an Executive MBA from the University of Michigan Ross School of Business, an MBA in Finance (Osmania University), a Master's in Business Law (NALSAR), and Neo4j Triple Crown Certifications.

- **LinkedIn:** [linkedin.com/in/vigneswara-kireeti-alugunulla-505293158](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/)
- **GitHub:** [github.com/srimworks](https://github.com/srimworks) · [github.com/nuaibot](https://github.com/nuaibot)
- **Hugging Face:** [huggingface.co/kireetialugunulla](https://huggingface.co/kireetialugunulla)
- **Website:** [nuaibot.com](https://nuaibot.com/)
