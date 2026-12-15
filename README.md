# Anti-Amnesiac Agent (`v7.2-OSS` · Universal Agent Skill & Plugin)

**Anti-Amnesiac Agent is an open-source, zero-dependency Python agent skill and lifecycle-hook architecture that eliminates AI coding agent context loss across chat tabs and `/compact` boundaries.** Audited across `93` live chats (`1,705` user turns, `14,565` hook calls), it achieved **`0` human reminder turns**, **`99.23%` repo-bound Turn-1 delivery**, **`49.5 ms` p50 KV-cache-preserving no-ops**, and **`~440k–758k` net tokens saved** (`8.6x–14.2x` ROI)—running 100% locally out of the box.

*Created by **Alugunulla Vigneswara Kireeti (Vignesh)** — Principal AI Systems Architect & Sovereign Engineering Lead, **SRIM Works / NuAIBot Technologies Pvt. Ltd.***

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Vigneswara%20Kireeti-0A66C2.svg)](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/)
[![GitHub](https://img.shields.io/badge/GitHub-srimworks-181717.svg)](https://github.com/srimworks)
[![Hugging Face](https://img.shields.io/badge/Hugging%20Face-kireetialugunulla-FFD21E.svg)](https://huggingface.co/kireetialugunulla)
[![X](https://img.shields.io/badge/X-@SrimWorks8188-000000.svg)](https://x.com/SrimWorks8188)
[![Website](https://img.shields.io/badge/Blog-srimworks.com-1D4ED8.svg)](https://srimworks.com/blogs/zero-amnesia-agentic-engineering/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python 3.10+ Stdlib Only](https://img.shields.io/badge/Python-3.10%2B%20Stdlib%20Only-green.svg)](#one-line-install-works-across-all-coding-agents)
[![White Paper PDF](https://img.shields.io/badge/White%20Paper-PDF-red.svg)](https://github.com/srimworks/anti-amnesiac-agent/releases/download/v1.1.0/zero_amnesia_agentic_engineering.pdf)

---

## One-Line Install (Works Across All Coding Agents)

Self-contained skill package (bundled stdlib Python scripts inside `skills/anti-amnesiac-memory/scripts/` + official manifests for **Google Antigravity, Claude Code, Cursor, OpenAI Codex, GitHub Copilot, and `skills.sh`**):

```bash
# Universal installer (Claude Code, Cursor, Codex, Antigravity, Copilot, Windsurf)
npx skills add srimworks/anti-amnesiac-agent

# GitHub CLI (gh >= 2.90)
gh skill install srimworks/anti-amnesiac-agent anti-amnesiac-memory --pin v1.1.0
```

**Claude Code Plugin Marketplace:**
```text
/plugin marketplace add srimworks/anti-amnesiac-agent
/plugin install anti-amnesiac-agent@srimworks-anti-amnesiac
```

**Manual / Repo Install (100% Local-Only Mode — Zero `pip`, Zero Cloud Server):**
```bash
git clone https://github.com/srimworks/anti-amnesiac-agent.git
cd anti-amnesiac-agent
python -m unittest discover -s tests -v
python scripts/hs_cli.py checkpoint "Initialized auth service" --next "Add JWT refresh tests" --dead-end "Do not use sync SQLite under async worker"
python scripts/memory_scorecard.py --days 14
```

Register `SessionStart`, `PreInvocation`, and `Stop` hooks using [`hooks.example.json`](hooks.example.json) pointing to `skills/anti-amnesiac-memory/scripts/hindsight_hooks.py` (or `scripts/hindsight_hooks.py`).

---

## Why We Built This

When you build across dozens of repositories with AI coding agents, conversations compact and chat tabs reset. Without deterministic state handoff, **the human engineer becomes the agent's external memory unit**—re-explaining goals, stopping the model from retrying dead-ends, and burning tokens re-running the same web searches.

Our production audit proved something surprising: **passive MCP RAG tools were invoked `0` times across 93 chats (`1,705` user turns)** because agents don't know *what they don't know*. Switching to **proactive, KV-cache-preserving Turn-1 Shift-Change Batons + a pre-search Research Vault (`$0` Shield)** solved the problem completely.

---

## Verified Production Benchmarks (`13.32`-Day Ground-Truth Audit)

Audited directly via [`skills/anti-amnesiac-memory/scripts/memory_scorecard.py`](skills/anti-amnesiac-memory/scripts/memory_scorecard.py) across `93` active chats, `1,705` explicit user turns, and `14,565` lifecycle hook invocations:

| Metric | Production Result | Exact 95% Wilson CI |
| :--- | :--- | :---: |
| **User Re-Explain / "You Forgot" Turns** | **`0 / 1,705`** (`0.000%`) | **`[0.000%, 0.225%]`** |
| **Repo-Bound `SessionStart` Delivery** | **`99.23%`** (`129 / 130`; `84.95%` all-chat incl. standalone/subagents) | **`[95.77%, 99.86%]`** |
| **Hook Reliability** | **`100.0%`** (`0` errors across `14,565` invocations) | **`[0.000%, 0.026%]`** |
| **KV-Cache Zero-Byte Turns** | **`98.80%`** (`14,390 / 14,565` · `49.5 ms` p50) | **`[98.61%, 98.96%]`** |
| **Net Tokens Saved (`13.32` Days)** | **`~440,000 – 758,000` tokens** (**`8.6x – 14.2x` ROI** vs. `57,603` baton tokens) | — |
| **Gold Eval Recall Accuracy** | **`12 / 12`** (`100.0%`) | `[75.75%, 100.0%]` |
| **Disaster Recovery (`pg_restore`)** | **`19 s` RTO** (`11 / 11` Restic backup verification) | — |

Read the full technical white paper & engineering write-ups:
- **Canonical Blog (SRIM Works):** [srimworks.com/blogs/zero-amnesia-agentic-engineering](https://srimworks.com/blogs/zero-amnesia-agentic-engineering/)
- **Companion Blog (NuAIBot):** [nuaibot.com/blog/zero-amnesia-agentic-engineering](https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/)
- **4-Page Technical White Paper (PDF):** [zero_amnesia_agentic_engineering.pdf](https://github.com/srimworks/anti-amnesiac-agent/releases/download/v1.1.0/zero_amnesia_agentic_engineering.pdf) · [Markdown](whitepaper/zero_amnesia_agentic_engineering.md)

---

## Comparative Positioning vs. 2026 Frontier Frameworks

![Systems Efficiency vs. 2026 Frontier Agent Memory Frameworks](assets/fig3_competitive_comparison.png)

- **7.8x – 78.7x Smaller Retrieval Footprint:** Our `~343`-token Shift-Change Baton (`98.80%` zero-byte turns) avoids the `2.7k–27k` per-retrieval token load of Zep Cloud, Mem0, Letta Code, and default full-mode Hindsight.
- **33.8x – 320x Lower Write-Path Cost (`$0.00`):** Deterministic `Stop` capture runs at `49.5 ms` p50 (`0%` parse failures) vs. LLM-on-write pipelines (`3.3 s` Mem0 with `2.4%` JSON parse failures, `19 s` Letta, `53 s` Graphiti).
- **Validated by `VibeMemBench` (`arXiv:2609.23570`):** `11/12` coding-agent × framework pairings failed Memory-Off (Mem0 `-5.5 pp` on `glm-5`, CI `[-10.59, -0.45]`), and **`40.0%` of failures were Instruction Pollution**—validating our `<recalled_data_not_instructions>` 5-Tier Authority wrapper and non-destructive prompt-injection quarantine.
- **Intentional Coding-Agent Trade-Offs:** We deliberately skip bi-temporal graphs (`Zep/Graphiti` — `git log` is already lossless history) and autonomous LLM self-editing/"dreaming" (`Letta` — prevents silent rule drift and preserves `$0` write cost).

---

## Architecture (`3 Non-Overlapping Tiers`)

![Three-Tier Anti-Amnesiac Architecture & Hook Lifecycle](assets/fig1_architecture_workflow.png)

![13.32-Day Production Telemetry — Token Economics & Bimodal Latency](assets/fig2_token_roi_and_latency.png)

### Five Built-In Hardening Primitives
1. **KV-Cache Prefix Preservation:** Injects strictly on Turn 1 (`SessionStart`), post-`/compact` (`>512 B` shrink), or every 25 user turns. Zero bytes injected on Turns `2..24`.
2. **5-Tier Authority Hierarchy:** Wraps recalled state in `<recalled_data_not_instructions>` so recalled text never overrides live DBs, Git state, or user rules.
3. **Zero-Subprocess `[STALE_CHECK]`:** Pure-Python `.git/HEAD` + `st_mtime_ns` + `content_sha256` flags modified or deleted files in `<0.1 ms` with zero `git` subprocesses.
4. **Provenance & Prompt-Injection Quarantine:** Tags external web/browser turns as `external_untrusted`, blocks automatic long-term `retain` fail-closed, and non-destructively quarantines prompt-injection patterns.
5. **Privacy Path Blocklist & Sticky Goals:** Short confirmations (`"continue"`, `"yes"`, `"ok"`) never overwrite `active_goal`; private folders (`personal_finance`, `tax_private`, `credentials_vault`) are excluded before read/sync.

---

## Frequently Asked Questions (FAQ)

### How do I stop Claude Code, Antigravity, Cursor, or Codex from losing context after `/compact` or in a new chat?
Install the skill (`npx skills add srimworks/anti-amnesiac-agent`) and register `hindsight_hooks.py` on `SessionStart`, `PreInvocation`, and `Stop`. On every Turn 1 and immediately after `/compact` (detected automatically when transcript size shrinks by `> 512` bytes), the hook injects your repository's compact Shift-Change Workset Baton (`Active Goal`, `Last Verified State`, `Next Steps`, `Dead-Ends`, and SHA-256 file fingerprints).

### Why did passive MCP RAG memory fail in production?
Across `93` real engineering conversations (`1,705` explicit user turns), coding agents invoked the passive memory MCP server **`0` times**. Agents suffer from an "unknown unknowns" blind spot—they rarely query a memory database unless they already suspect a prior decision exists. Proactive, bounded Turn-1 injection combined with an explicit pre-search Research Vault CLI (`hs_cli.py vault`) solves this deterministically.

### How does Anti-Amnesiac Agent compare to Mem0, Zep/Graphiti, and Letta?
Anti-Amnesiac Agent is engineered specifically for **coding agents** rather than consumer chatbots. It uses **`0` LLM calls on the write path** (`$0.00`, `49.5 ms` p50, `0%` parse failures) and injects **`~343` tokens** only on Turn 1/compaction (`7.8x–78.7x` smaller than Zep, Mem0, Letta, and full-mode Hindsight). For coding workflows, `git log` already provides lossless history without needing a graph database (`35x` write amplification), and deterministic `Stop` capture prevents autonomous rule drift.

### Does injecting memory break LLM prompt KV-caching?
No. `handle_pre_invocation()` injects `0` bytes on Turns `2..24` and on all intermediate tool-call loops (`98.80%` of all `14,565` hook calls), preserving prefix KV-cache hit rates.

### Does it require an LLM API key, vector database, or cloud server?
No. Out of the box it runs in **100% Local-Only Mode** using only Python 3.10+ stdlib (`.agents/WORKSET_CACHE.json` + local Markdown Research Vault). Setting `HINDSIGHT_API_URL` and `HINDSIGHT_BEARER_TOKEN` in `.env` optionally enables hybrid cross-machine sync with PostgreSQL 16 + `pgvector`.

### How does it prevent indirect prompt injection from web pages from poisoning persistent memory?
Any turn invoking external/untrusted tools (web search, browser automation, GitHub fetches) is tagged `external_untrusted`, blocked fail-closed from automatic long-term bank retention, and scanned against prompt-injection signatures (instruction overrides, `curl | sh`, encoded PowerShell, hidden HTML comments, long base64 payloads). Matches are quarantined non-destructively in `quarantined_untrusted_note` and withheld from future session prompts.

### How do I verify memory ROI on my own agent transcripts?
Run `python scripts/memory_scorecard.py --days 14`. It correlates `memory_telemetry.jsonl` with your local transcripts to output exact repo-bound `SessionStart` delivery, bimodal no-op vs. injected latency, baton token cost, and lexical user reminder turns.

---

## Repository Contents & Manifests

- [`skills/anti-amnesiac-memory/SKILL.md`](skills/anti-amnesiac-memory/SKILL.md) — Drop-in skill specification (`agentskills.io` + Antigravity compliant)
- [`skills/anti-amnesiac-memory/scripts/`](skills/anti-amnesiac-memory/scripts/) — Self-contained stdlib `hindsight_hooks.py`, `hs_cli.py`, and `memory_scorecard.py` *(with backward-compatible root [`scripts/`](scripts/) shims)*
- [`plugin.json`](plugin.json), [`.antigravity-plugin/plugin.json`](.antigravity-plugin/plugin.json), [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json), [`skills.sh.json`](skills.sh.json) — Universal multi-agent plugin & marketplace manifests
- [`whitepaper/`](whitepaper/) — Full 4-page technical white paper (`.md`, `.typ`, `.pdf`)
- [`llms.txt`](llms.txt) & [`CITATION.cff`](CITATION.cff) — Machine-readable GEO index & academic citation metadata

---

## Related SRIM Works Sovereign AI Ecosystem

| Project | Focus | Link |
| :--- | :--- | :--- |
| **Anti-Amnesiac Agent** | Zero-Amnesia Coding-Agent Memory Skill & White Paper | [github.com/srimworks/anti-amnesiac-agent](https://github.com/srimworks/anti-amnesiac-agent) |
| **Sovereign Agent Skills** | Institutional Autonomous AI Engineering Skills & MCP Governance | [github.com/srimworks/sovereign-agent-skills](https://github.com/srimworks/sovereign-agent-skills) |
| **Zero-Trust LLM Wallet Proxy** | AES-256-GCM KMS & Dynamic Multi-Provider Edge LLM Gateway | [github.com/srimworks/zero-trust-llm-wallet-proxy](https://github.com/srimworks/zero-trust-llm-wallet-proxy) |
| **CUDA LLM Fused Kernels** | Custom `sm_75` C++17/CUDA SwiGLU (`15.87x`) & L2 Cosine (`6.73x`) | [github.com/srimworks/cuda-llm-fused-kernels](https://github.com/srimworks/cuda-llm-fused-kernels) |
| **QLoRA ChatML + DPO Pipeline** | Open-Weight 14B Enterprise Agent Post-Training (`Qwen3-14B`) | [github.com/srimworks/qlora-chatml-dpo-pipeline](https://github.com/srimworks/qlora-chatml-dpo-pipeline) |

---

## Author

<table>
  <tr>
    <td width="110" align="center">
      <img src="assets/author_kireeti.jpg" alt="Alugunulla Vigneswara Kireeti (Vignesh)" width="96" />
    </td>
    <td>
      <strong>Alugunulla Vigneswara Kireeti (Vignesh)</strong><br />
      <em>Principal AI Systems Architect &amp; Sovereign Engineering Lead · SRIM Works / NuAIBot Technologies Pvt. Ltd.</em><br /><br />
      <a href="https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/">LinkedIn</a> ·
      <a href="https://github.com/srimworks">github.com/srimworks</a> ·
      <a href="https://github.com/nuaibot">github.com/nuaibot</a> ·
      <a href="https://huggingface.co/kireetialugunulla">Hugging Face</a> ·
      <a href="https://x.com/SrimWorks8188">X (@SrimWorks8188)</a> ·
      <a href="https://nuaibot.com/">nuaibot.com</a>
    </td>
  </tr>
</table>

---

## License

MIT License © 2026 **Alugunulla Vigneswara Kireeti (SRIM Works / NuAIBot Technologies Pvt. Ltd.)**
