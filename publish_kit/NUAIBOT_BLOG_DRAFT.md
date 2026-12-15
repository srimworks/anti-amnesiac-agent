---
title: "Zero-Amnesia Agentic Engineering: Eliminating Cross-Session Context Loss via Deterministic Shift-Change Batons"
author: "Alugunulla Vigneswara Kireeti (Vignesh)"
author_title: "Principal AI Systems Architect & Sovereign Engineering Lead"
author_photo: "https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/author_kireeti.jpg"
author_linkedin: "https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/"
organization: "SRIM Works / NuAIBot Technologies Pvt. Ltd."
date: "2026-12-15"
slug: "zero-amnesia-agentic-engineering"
description: "13.32-day production telemetry across 93 chats and 14,565 hook calls showing how deterministic Shift-Change Workset Batons and a Research Vault $0 Shield beat passive MCP RAG and LLM-on-write frameworks with 0 reminder turns and 8.6x–14.2x net token ROI."
tags: ["AI Agents", "Agent Memory", "KV-Cache", "PostgreSQL", "Open Source", "SRIM Works", "NuAIBot"]
whitepaper_pdf: "https://github.com/srimworks/anti-amnesiac-agent/releases/download/v1.0.0/zero_amnesia_agentic_engineering.pdf"
github_repo: "https://github.com/srimworks/anti-amnesiac-agent"
---

# Zero-Amnesia Agentic Engineering: Eliminating Cross-Session Context Loss via Deterministic Shift-Change Batons

*By **Alugunulla Vigneswara Kireeti (Vignesh)** — Principal AI Systems Architect & Sovereign Engineering Lead, SRIM Works / NuAIBot Technologies Pvt. Ltd. · December 15, 2026*

Every engineer building production software with AI coding agents eventually hits the same wall: **the "Human-as-Memory-Unit" bottleneck**. Conversations compact, fresh tabs start blank, resolved dead-ends get retried, and the exact same 20,000-token web searches run again and again.

At **SRIM Works**, we treated agent amnesia as a systems-engineering problem rather than a prompting problem. After five documented production iterations—retiring local SQLite caches, blocking `PreToolUse` hooks, overloaded skill sets (`177 -> 60`), and passive memory MCPs—we locked in the **Anti-Amnesiac Agent Architecture (`v7.2-OSS`)** and audited it continuously across **13.32 days of live engineering work** (`93` active chats, `1,705` explicit user turns, and `14,565` lifecycle hook invocations).

---

## The Headline Discovery: Passive Memory MCPs Sit Idle

Across **93 active conversations (`1,705` explicit user turns)**, our agents invoked the passive cloud memory MCP server **exactly `0` times**. Passive memory tools suffer from the *"unknown unknowns"* failure mode—an agent rarely queries a memory database when it does not realize a prior architectural decision exists.

Instead, three non-overlapping deterministic layers handled `100%` of cross-session continuity:

1. **Tier 1 (`0 ms` Local Deterministic Rules):** Slimmed `AGENTS.md` (`~5.6 KB` global + `<4 KB`/repo), `60` curated `SKILL.md` playbooks, and local session scratchpads (`11,567` native reads in `13.32` days).
2. **Tier 2 (Deterministic Shift-Change Workset Batons):** 100% Python stdlib, non-blocking lifecycle hooks (`SessionStart`, `PreInvocation`, `Stop`) that inject `Active Goal`, `Last Verified State`, `Next Steps`, `Dead-Ends`, and pure-Python `.git/HEAD` + `SHA-256` `[STALE_CHECK]` file fingerprints strictly on Turn 1, post-`/compact`, or every `25` user turns.
3. **Tier 3 (Isolated PostgreSQL 16 + `pgvector` Research Vault `$0` Shield):** An isolated Circuit 2B `hindsight_db` running zero-LLM Reciprocal Rank Fusion (`chunks` mode, `<100 ms`), pre-checked via `hs_cli.py vault` before external web searches (`431` indexed facts, `20` hits in `13.32` days).

![Figure 1: Three-Tier Anti-Amnesiac Architecture & KV-Cache-Preserving Hook Lifecycle (v7.2)](https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/fig1_architecture_workflow.png)

---

## Five Production Hardening Primitives (Zero External Dependencies)

Naive memory injection breaks LLM prompt KV-caches, injects stale file assumptions, and creates persistent prompt-injection backdoors. `v7.2-OSS` eliminates all five failure modes deterministically in pure Python stdlib:

- **KV-Cache Prefix Preservation:** `98.80%` of hook calls (`14,390 / 14,565`) inject **`0` bytes** (`49.5 ms` p50), preserving LLM prompt prefix caching across Turns `2..24` and intermediate tool loops.
- **5-Tier Authority Hierarchy (`<recalled_data_not_instructions>`):** `Live DB/APIs > Git Repo & Live AST > Local AGENTS.md/SKILL.md > Recalled Baton > Quarantined External Notes`. Recalled memory never overrides live truth.
- **Zero-Subprocess `[STALE_CHECK]`:** Reads `.git/HEAD` and `packed-refs` in pure Python (`<0.1 ms`, `0` subprocesses) and tracks `st_mtime_ns` + `size` + `content_sha256` to flag modified or missing files automatically.
- **Provenance & Prompt-Injection Quarantine:** External web/browser turns are tagged `external_untrusted`, fail-closed against automatic long-term retention, and scanned against prompt-injection signatures—quarantining suspicious output non-destructively into `quarantined_untrusted_note`.
- **Sticky `active_goal` Filter & Privacy Path Blocklist:** Short confirmations (`"continue"`, `"yes"`, `"ok"`) never overwrite an active engineering goal, and private paths (`personal_finance`, `tax_private`, `credentials_vault`) are excluded before read/sync.

---

## Verified 13.32-Day Telemetry, Token Economics & 95% Wilson Confidence Intervals

![Figure 2: 13.32-Day Production Telemetry — Token Economics (8.6x–14.2x ROI) & Bimodal Latency](https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/fig2_token_roi_and_latency.png)

| Production Metric (`13.32` Days) | Observed Value | Exact 95% Wilson CI |
| :--- | :---: | :---: |
| **User Re-Explain / "You Forgot" Turns** | **`0 / 1,705`** (`0.000%`) | **`[0.000%, 0.225%]`** |
| **Repository-Bound `SessionStart` Delivery** | **`129 / 130`** (`99.23%`) | **`[95.77%, 99.86%]`** |
| **All-Chat Coverage** *(incl. standalone & subagents)* | `79 / 93` (`84.95%`) | `[76.30%, 90.82%]` |
| **Lifecycle Hook Failure Rate** | **`0 / 14,565`** (`0.000%`) | **`[0.000%, 0.026%]`** |
| **KV-Cache Zero-Byte No-Op Turns** | **`14,390 / 14,565`** (`98.80%` · `49.5 ms` p50) | **`[98.61%, 98.96%]`** |
| **Net Tokens Saved (`8.6x – 14.2x` ROI)** | **`~440,000 – 758,000` tokens** (`57,603` baton cost) | — |
| **Gold Eval Recall & Disaster Recovery** | **`12 / 12`** (`100.0%`) · **`19 s` RTO** (`pg_restore`) | `[75.75%, 100.0%]` |

---

## Comparative Positioning vs. 2026 Frontier Agent Memory Frameworks

![Figure 3: Systems Efficiency vs. 2026 Frontier Agent Memory Frameworks](https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/fig3_competitive_comparison.png)

*Methodological note: Independent benchmarks (`VibeMemBench`, `MemoryAgentBench`, `DolphinBench`, matched cost studies) evaluate offline SWE or synthetic QA suites, whereas our telemetry measures live production engineering continuity.*

| System | Context Tokens / Retrieval | Write-Path LLM Calls | Write / Session Latency | Relative Write Cost | Parse / Hook Fail Rate |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **SRIM Works `v7.2-OSS`** | **`~343` tok (`1.0x`)** | **`0` (`$0.00`)** | **`49.5 ms` p50** | **`1.0x` (`$0.00`)** | **`0.000%` (`0 / 14,565`)** |
| **Zep / Graphiti (`v0.31`)** | `2,680 – 5,760` (`7.8x–16.8x`) | `~3` / msg | `53.0 s` / session | `195.8x – 320.0x` (`35x` amp) | Timed out on LoCoMo |
| **Mem0 (`v2.2.1`, `infer=True`)** | `6,956` (`20.3x`) | `1` / write | `3.3 s` / `16.5 s` | `19.5x – 33.8x` | `2.4%` (`2 / 85` fails) |
| **Letta Code (`v0.15–v0.34`)** | `24,076` (`70.2x`) | Multi-step turn | `19.0 s` / session | `66.0x – 83.3x` | Tool-compliance bound |
| **Hindsight Default (Full)** | `~27,000` (`78.7x`) | Full reflection | High prompt load | Constrained to RRF in `v7.2` | — |

### Why Independent 2026 Benchmarks Validate This Design
- **`VibeMemBench` (`arXiv:2609.23570`, Sep 2026):** `11 of 12` coding-agent × memory-framework pairings failed to beat the Memory-Off baseline (Mem0 degraded `glm-5` by **`-5.5 pp`**, 95% CI `[-10.59, -0.45]`). Crucially, **`40.0%` (`64` cases)** of analyzed failures were **Instruction Pollution**—directly validating our `<recalled_data_not_instructions>` 5-Tier Authority wrapper and non-destructive quarantine.
- **`MemoryAgentBench` (`arXiv:2507.05257v4`, UC San Diego, `2,071` questions):** Plain zero-LLM BM25 (`41.5%`) outperformed MemGPT/Letta (`28.3%`), Zep/Graphiti (`24.0%`), Mem0 (`21.1%`), and Cognee (`20.6%`).
- **`DolphinBench` (`arXiv:2609.24971`, Dec 2026):** Our Tier-3 engine (**Hindsight**) reduced downstream agent cost below the no-memory baseline (`$57.99` vs. `$61.48`) while achieving `69.50%` task accuracy.
- **Intentional Coding-Agent Trade-Offs:** We deliberately skip **bi-temporal graphs (`Zep/Graphiti`)** because `git log` is already a lossless bi-temporal history for code, and we skip **autonomous LLM self-editing / "dreaming" (`Letta`)** because letting an LLM silently rewrite permanent rules adds `19 s` latency, `~24k` tok/answer, and silent rule-drift risk.

---

## Download the White Paper & Open-Source Release (`MIT License`)

The complete implementation runs in **100% Local-Only Mode** out of the box (zero `pip` dependencies, zero cloud server required) and includes `memory_scorecard.py` so you can benchmark your own transcripts in 10 seconds:

- **Download Full 4-Page Technical White Paper (PDF):** [Zero-Amnesia Agentic Engineering (`v7.2`)](https://github.com/srimworks/anti-amnesiac-agent/releases/download/v1.0.0/zero_amnesia_agentic_engineering.pdf)
- **GitHub Repository & Drop-In Skill (`Antigravity` / `Claude Code` / `Cursor` / `Codex`):** [github.com/srimworks/anti-amnesiac-agent](https://github.com/srimworks/anti-amnesiac-agent)
- **Follow Launch Updates on X:** [@SrimWorks8188](https://x.com/SrimWorks8188)

---

### About the Author

<p align="left">
  <img src="https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/author_kireeti.jpg" alt="Alugunulla Vigneswara Kireeti (Vignesh)" width="96" />
</p>

**Alugunulla Vigneswara Kireeti (Vignesh)** is the **Principal AI Systems Architect & Sovereign Engineering Lead** at **SRIM Works / NuAIBot Technologies Pvt. Ltd.** (Hyderabad, India). Bridging 16+ years across Fortune 500 enterprise systems governance (Goldman Sachs, S&P Global, Aon Hewitt, TE Connectivity, Mylan) and sovereign AI engineering, he specializes in LLM post-training (QLoRA SFT/DPO), custom CUDA kernels, Hybrid & Evidence-Grounded RAG, real-time multilingual Voice AI, zero-trust edge gateways, and high-throughput PostgreSQL 16 & Rust infrastructure.

Connect on [LinkedIn](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/) · [GitHub (`srimworks`)](https://github.com/srimworks) · [GitHub (`nuaibot`)](https://github.com/nuaibot) · [Hugging Face](https://huggingface.co/kireetialugunulla) · [X (`@SrimWorks8188`)](https://x.com/SrimWorks8188) · [nuaibot.com](https://nuaibot.com/)
