# GitHub Release Notes — `v1.0.0` (`Anti-Amnesiac Agent v7.2-OSS`)

**Canonical Repository:** `https://github.com/srimworks/anti-amnesiac-agent`  
**Author:** Alugunulla Vigneswara Kireeti (Vignesh) — Principal AI Systems Architect & Sovereign Engineering Lead, SRIM Works / NuAIBot Technologies Pvt. Ltd. ([LinkedIn](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/) · [github.com/srimworks](https://github.com/srimworks) · [github.com/nuaibot](https://github.com/nuaibot) · [Hugging Face](https://huggingface.co/kireetialugunulla) · [nuaibot.com](https://nuaibot.com/))  
**Suggested GitHub Topics:** `ai-agents`, `agent-memory`, `coding-agents`, `mcp`, `kv-cache`, `prompt-injection-defense`, `antigravity`, `developer-tools`, `whitepaper`  
**Release Tag:** `v1.0.0`  
**Release Title:** `v1.0.0 — Zero-Amnesia Agentic Engineering (Skill + Hooks + White Paper)`

---

## Release Body (Copy-Paste into GitHub Releases)

We are open-sourcing **Anti-Amnesiac Agent (`v7.2-OSS`)** alongside our technical white paper, ***Zero-Amnesia Agentic Engineering*** by **Alugunulla Vigneswara Kireeti (Vignesh)** (*SRIM Works / NuAIBot Technologies Pvt. Ltd.*).

### What's Included
- **SRIM Works Engineering Blog:** [https://srimworks.com/blogs/zero-amnesia-agentic-engineering/](https://srimworks.com/blogs/zero-amnesia-agentic-engineering/)
- **NuAIBot Engineering Blog:** [https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/](https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/)
- **Consolidated Drop-In Skill (`skills/anti-amnesiac-memory/SKILL.md`):** Ready for Antigravity, Claude Code, Cursor, and Codex.
- **Zero-Dependency Lifecycle Hooks (`scripts/hindsight_hooks.py`):** Stdlib-only Python `SessionStart`, `PreInvocation`, and `Stop` hooks with KV-cache preservation (`0` bytes on Turns `2..24`), pure-Python SHA-256 `[STALE_CHECK]`, item-level provenance, and non-destructive prompt-injection quarantine.
- **Local-First & Hybrid CLI (`scripts/hs_cli.py`):** Works 100% locally out of the box (`WORKSET_CACHE.json` + local Markdown Research Vault) and upgrades seamlessly to PostgreSQL 16 + `pgvector` sync via `HINDSIGHT_API_URL`.
- **Empirical Self-Auditing Scorecard (`scripts/memory_scorecard.py`):** Measures repository-bound `SessionStart` delivery, bimodal latency split, and user reminder turns directly from local logs.
- **Technical White Paper (`whitepaper/zero_amnesia_agentic_engineering.pdf`):** Full `13.32`-day production telemetry across `93` chats (`1,705` user turns, `14,565` hook invocations).

### Verified Headline Results (with 95% Wilson CIs)
- **0 / 1,705 user re-explain / reminder turns** (95% CI `[0.000%, 0.225%]`)
- **99.23% (`129 / 130`)** repository-bound `SessionStart` baton delivery (95% CI `[95.77%, 99.86%]`)
- **100.0% reliability** (`0 / 14,565` hook errors, 95% CI `[0.000%, 0.026%]`) & **98.80%** zero-byte KV-cache turns (`49.5 ms` p50)
- **~440k – 758k net tokens saved** (`8.6x – 14.2x` ROI) — **7.8x–78.7x smaller retrieval footprint** and **33.8x–320x lower write-path cost** vs. LLM-on-write frameworks (`Zep/Graphiti`, `Mem0`, `Letta`)
- **3 Vector Diagrams Included:** Architecture Lifecycle, Token Economics/Latency, and 2026 Frontier Framework Comparison (`VibeMemBench`, `MemoryAgentBench`, `DolphinBench`)

### Assets to Attach to GitHub Release
1. `whitepaper/zero_amnesia_agentic_engineering.pdf`
2. Source code (auto-attached `.zip` / `.tar.gz` by GitHub)
