---
title: "Zero-Amnesia Agentic Engineering: How We Cut Cross-Session Agent Reminder Turns to Zero"
author: "Alugunulla Vigneswara Kireeti (Vignesh)"
author_title: "Principal AI Systems Architect & Sovereign Engineering Lead"
author_photo: "/assets/author_kireeti.jpg"
author_linkedin: "https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/"
organization: "SRIM Works / NuAIBot Technologies Pvt. Ltd."
date: "2026-12-15"
slug: "zero-amnesia-agentic-engineering"
description: "Production telemetry from 93 chats and 14,565 hook invocations showing how deterministic Shift-Change Workset Batons and a Research Vault $0 Shield beat passive MCP RAG with 8.6x–14.2x net token ROI."
tags: ["AI Agents", "Agent Memory", "KV-Cache", "PostgreSQL", "Open Source", "SRIM Works", "NuAIBot"]
whitepaper_pdf: "/downloads/zero_amnesia_agentic_engineering.pdf"
github_repo: "https://github.com/srimworks/anti-amnesiac-agent"
---

# Zero-Amnesia Agentic Engineering: How We Cut Cross-Session Agent Reminder Turns to Zero

*By **Alugunulla Vigneswara Kireeti**, SRIM Works · December 15, 2026*

Every engineer building production software with AI coding agents eventually hits the same wall: **you become the agent's external memory unit**. Conversations compact, new tabs start blank, resolved dead-ends get retried, and the exact same web searches run again and again.

At **SRIM Works**, we treated agent amnesia as a systems-engineering problem rather than a prompting problem. After five documented iterations—including retiring passive SQLite stores, blocking `PreToolUse` hooks, and overloaded skill sets—we locked in the **Anti-Amnesiac Agent Architecture (`v7.2`)** and instrumented it continuously across **13.32 days of live engineering work**.

## The Headline Discovery: Passive Memory MCPs Sit Idle

Across **93 active conversations (`1,705` explicit user turns)**, our agents invoked the passive cloud memory MCP server **exactly 0 times**.

Meanwhile, three deterministic mechanisms handled 100% of real cross-session continuity:
1. **`11,567` native `0 ms` local context reads** (`AGENTS.md`, curated `SKILL.md` files, and local artifacts).
2. **`129 / 130` (`99.2%`) repository-bound `SessionStart` Shift-Change Workset Baton injections** carrying forward `Active Goal`, `Last Verified State`, `Next Steps`, `Dead-Ends`, and pure-Python `SHA-256` `[STALE_CHECK]` file fingerprints.
3. **`20` explicit `hs_cli.py vault` pre-search hits** against our `431`-fact Research Vault (`$0` Shield).

## Verified Impact in Numbers

- **0 human reminder / re-explain turns** across `1,705` real user turns.
- **100.0% hook reliability** (`0` errors across `14,565` lifecycle hook invocations).
- **49.5 ms median latency** on KV-cache-preserving no-op turns (`98.8%` of all hook calls inject `0` bytes).
- **~440,000 – 758,000 net tokens saved** in `13.32` days (**`8.6x – 14.2x` ROI** over the `57,603`-token baton investment).
- **12 / 12 (`100%`) Gold Eval accuracy** and **19 s verified `pg_restore` RTO**.

## Download the White Paper & Open-Source Release

We have released the complete technical white paper and the MIT-licensed, zero-dependency implementation (supporting **100% Local-Only Mode** out of the box):

- **[Download the Technical White Paper (PDF)](../whitepaper/zero_amnesia_agentic_engineering.pdf)**
- **[Explore the GitHub Repository & Drop-In Agent Skill](https://github.com/srimworks/anti-amnesiac-agent)**

---

### About the Author

![Alugunulla Vigneswara Kireeti (Vignesh)](../assets/author_kireeti.jpg)

**Alugunulla Vigneswara Kireeti (Vignesh)** is the **Principal AI Systems Architect & Sovereign Engineering Lead** at **SRIM Works / NuAIBot Technologies Pvt. Ltd.** Connect on [LinkedIn](https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/), [GitHub (`srimworks`)](https://github.com/srimworks), [GitHub (`nuaibot`)](https://github.com/nuaibot), [Hugging Face](https://huggingface.co/kireetialugunulla), or [nuaibot.com](https://nuaibot.com/).
