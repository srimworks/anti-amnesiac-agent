# Anti-Amnesiac Agent (`v7.2-OSS`)

**Zero-Amnesia Agentic Engineering: Deterministic Shift-Change Workset Batons, KV-Cache Preservation, SHA-256 Stale Guards, and Hybrid Local-Cloud Memory for AI Coding Agents.**

*Created by **Alugunulla Vigneswara Kireeti (Vignesh)** — Principal AI Systems Architect & Sovereign Engineering Lead, **SRIM Works / NuAIBot Technologies Pvt. Ltd.***

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Vigneswara%20Kireeti-0A66C2.svg)](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/)
[![GitHub](https://img.shields.io/badge/GitHub-srimworks-181717.svg)](https://github.com/srimworks)
[![Hugging Face](https://img.shields.io/badge/Hugging%20Face-kireetialugunulla-FFD21E.svg)](https://huggingface.co/kireetialugunulla)
[![Website](https://img.shields.io/badge/Website-nuaibot.com-1D4ED8.svg)](https://nuaibot.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python 3.10+ Stdlib Only](https://img.shields.io/badge/Python-3.10%2B%20Stdlib%20Only-green.svg)](#quick-start-local-only-mode)
[![White Paper PDF](https://img.shields.io/badge/White%20Paper-PDF-red.svg)](whitepaper/zero_amnesia_agentic_engineering.pdf)

---

## Why We Built This

When you build across dozens of repositories with AI coding agents, conversations compact and chat tabs reset. Without deterministic state handoff, **the human engineer becomes the agent's external memory unit**—re-explaining goals, stopping the model from retrying dead-ends, and burning tokens re-running the same web searches.

Our production audit proved something surprising: **passive MCP RAG tools were invoked `0` times across 93 chats (`1,705` user turns)** because agents don't know *what they don't know*. Switching to **proactive, KV-cache-preserving Turn-1 Shift-Change Batons + a pre-search Research Vault (`$0` Shield)** solved the problem completely.

---

## Verified Production Benchmarks (`13.32`-Day Ground-Truth Audit)

Audited directly via [`scripts/memory_scorecard.py`](scripts/memory_scorecard.py) across `93` active chats, `1,705` explicit user turns, and `14,565` lifecycle hook invocations:

| Metric | Production Result | Exact 95% Wilson CI |
| :--- | :--- | :---: |
| **User Re-Explain / "You Forgot" Turns** | **`0 / 1,705`** (`0.000%`) | **`[0.000%, 0.225%]`** |
| **Repo-Bound `SessionStart` Delivery** | **`99.23%`** (`129 / 130`; `84.95%` all-chat incl. standalone/subagents) | **`[95.77%, 99.86%]`** |
| **Hook Reliability** | **`100.0%`** (`0` errors across `14,565` invocations) | **`[0.000%, 0.026%]`** |
| **KV-Cache Zero-Byte Turns** | **`98.80%`** (`14,390 / 14,565` · `49.5 ms` p50) | **`[98.61%, 98.96%]`** |
| **Net Tokens Saved (`13.32` Days)** | **`~440,000 – 758,000` tokens** (**`8.6x – 14.2x` ROI** vs. `57,603` baton tokens) | — |
| **Gold Eval Recall Accuracy** | **`12 / 12`** (`100.0%`) | `[75.75%, 100.0%]` |
| **Disaster Recovery (`pg_restore`)** | **`19 s` RTO** (`11 / 11` Restic backup verification) | — |

---

## Comparative Positioning vs. 2026 Frontier Frameworks

![Systems Efficiency vs. 2026 Frontier Agent Memory Frameworks](assets/fig3_competitive_comparison.png)

- **7.8x – 78.7x Smaller Retrieval Footprint:** Our `~343`-token Shift-Change Baton (`98.8%` zero-byte turns) avoids the `2.7k–27k` per-retrieval token load of Zep Cloud, Mem0, Letta Code, and default full-mode Hindsight.
- **33.8x – 320x Lower Write-Path Cost (`$0.00`):** Deterministic `Stop` capture runs at `49.5 ms` p50 (`0%` parse failures) vs. LLM-on-write pipelines (`3.3 s` Mem0, `19 s` Letta, `53 s` Graphiti).
- **Validated by `VibeMemBench` (`arXiv:2609.23570`):** `11/12` coding-agent × framework pairings failed Memory-Off (Mem0 `-5.5 pp` on `glm-5`, CI `[-10.59, -0.45]`), and **`40.0%` of failures were Instruction Pollution**—validating our `<recalled_data_not_instructions>` 5-Tier Authority wrapper and non-destructive prompt-injection quarantine.
- **Intentional Coding-Agent Trade-Offs:** We deliberately skip bi-temporal graphs (`Zep/Graphiti` — `git log` is already lossless history) and autonomous LLM self-editing/"dreaming" (`Letta` — prevents silent rule drift and `$0` write cost).

Read the full technical white paper & blog posts:
- **SRIM Works Engineering Blog:** [srimworks.com/blogs/zero-amnesia-agentic-engineering](https://srimworks.com/blogs/zero-amnesia-agentic-engineering/)
- **NuAIBot Engineering Blog:** [nuaibot.com/blog/zero-amnesia-agentic-engineering](https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/)
- **PDF:** [whitepaper/zero_amnesia_agentic_engineering.pdf](whitepaper/zero_amnesia_agentic_engineering.pdf)
- **Markdown:** [whitepaper/zero_amnesia_agentic_engineering.md](whitepaper/zero_amnesia_agentic_engineering.md)

---

## Architecture (`3 Non-Overlapping Tiers`)

![Three-Tier Anti-Amnesiac Architecture & Hook Lifecycle](assets/fig1_architecture_workflow.png)

![13.32-Day Production Telemetry — Token Economics & Bimodal Latency](assets/fig2_token_roi_and_latency.png)

```text
Tier 1 (0 ms Local)   -> AGENTS.md (<6 KB) + curated SKILL.md + brain/
Tier 2 (Turn-1 Baton) -> scripts/hindsight_hooks.py (SessionStart / PreInvocation / Stop)
                         Injects: Active Goal, Last Verified State, Next Steps, Dead-Ends,
                                  SHA-256 Open Files Manifest ([STALE_CHECK])
Tier 3 (Optional Sync)-> scripts/hs_cli.py + PostgreSQL 16 / pgvector Research Vault ($0 Shield)
```

### Five Built-In Hardening Primitives
1. **KV-Cache Prefix Preservation:** Injects strictly on Turn 1 (`SessionStart`), post-`/compact` (`>512 B` shrink), or every 25 user turns. Zero bytes injected on Turns `2..24`.
2. **5-Tier Authority Hierarchy:** Wraps recalled state in `<recalled_data_not_instructions>` so recalled text never overrides live DBs, Git state, or user rules.
3. **Zero-Subprocess `[STALE_CHECK]`:** Pure-Python `.git/HEAD` + `st_mtime_ns` + `content_sha256` flags modified or deleted files in `<0.1 ms` with zero `git` subprocesses.
4. **Provenance & Prompt-Injection Quarantine:** Tags external web/browser turns as `external_untrusted`, blocks automatic long-term `retain` fail-closed, and non-destructively quarantines prompt-injection patterns.
5. **Privacy Path Blocklist & Sticky Goals:** Short confirmations (`"continue"`, `"yes"`, `"ok"`) never overwrite `active_goal`; private folders (`personal_finance`, `tax_private`, `credentials_vault`) are excluded before read/sync.

---

## Quick Start (100% Local-Only Mode — Zero Dependencies)

Requires only **Python 3.10+** (zero `pip` packages, zero cloud server required):

```bash
# 1. Clone the repository
git clone https://github.com/srimworks/anti-amnesiac-agent.git
cd anti-amnesiac-agent

# 2. Run the automated verification suite
python -m unittest discover -s tests -v

# 3. Install the agent skill into Antigravity / Claude Code / Cursor / Codex
cp -r skills/anti-amnesiac-memory ~/.gemini/config/skills/

# 4. Register SessionStart, PreInvocation, and Stop hooks using hooks.example.json
#    (Update the absolute path to scripts/hindsight_hooks.py)

# 5. Create your first Shift-Change Workset checkpoint
python scripts/hs_cli.py checkpoint "Initialized auth service" --next "Add JWT refresh tests" --dead-end "Do not use sync SQLite under async worker"

# 6. Benchmark your own setup after 7-14 days
python scripts/memory_scorecard.py --days 14
```

### Optional: Hybrid Cloud Sync (`PostgreSQL 16 + pgvector`)
Copy `.env.example` to `.env` and set `HINDSIGHT_API_URL` and `HINDSIGHT_BEARER_TOKEN` to sync worksets across desktop machines, Linux cloud containers, and your shared `coding-agent::research-vault`.

---

## Repository Contents

- [`skills/anti-amnesiac-memory/SKILL.md`](skills/anti-amnesiac-memory/SKILL.md) — Drop-in agent skill specification
- [`scripts/hindsight_hooks.py`](scripts/hindsight_hooks.py) — Stdlib-only `SessionStart` / `PreInvocation` / `Stop` lifecycle hooks
- [`scripts/hs_cli.py`](scripts/hs_cli.py) — CLI for Workset Batons, Research Vault `$0` Shield, and Checkpoints
- [`scripts/memory_scorecard.py`](scripts/memory_scorecard.py) — Empirical 14-day delivery, bimodal latency, and reminder-turn scorecard
- [`whitepaper/`](whitepaper/) — Full technical white paper (`.md`, `.typ`, `.pdf`)
- [`publish_kit/`](publish_kit/) — Launch materials for GitHub Releases, X, Hacker News (`Show HN`), and NuAIBot Blog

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
