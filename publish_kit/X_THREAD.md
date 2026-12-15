# X / Twitter Technical Thread (7 Posts — Copy-Paste Ready)

### Post 1 (Hook)
I got tired of acting as my AI coding agent's human memory unit.

Every chat compaction or new tab wiped out our verified decisions, dead-ends, and research.

So we built an **Anti-Amnesiac Agent (`v7.2`)** at SRIM Works—and audited it across **93 chats, 1,705 user turns & 14,565 hook calls**.

Result: **0 "you forgot" turns** & **~440k–758k net tokens saved** in 13 days.

White paper + MIT open-source code below 🧵👇

---

### Post 2 (The Surprising Empirical Finding)
Our biggest surprise from 13.32 days of ground-truth telemetry:

Passive memory MCP servers don't work on their own.

Across 93 real chats, our agents called the passive memory MCP tool **0 times**.

Why? The "unknown unknowns" problem. An agent won't search a memory DB when it doesn't realize a prior decision exists.

---

### Post 3 (The 3-Tier Solution)
What actually eliminated amnesia was a **3-tier zero-overlap architecture**:

1. **Tier 1 (`0 ms` local):** Slimmed `AGENTS.md` + 60 curated `SKILL.md` files (`11,567` native reads)
2. **Tier 2 (Turn-1 Baton):** Non-blocking stdlib hooks (`SessionStart` / `PreInvocation` / `Stop`) injecting `Active Goal`, `Verified State`, `Next Steps`, `Dead-Ends`, and file fingerprints
3. **Tier 3 (Research Vault `$0` Shield):** Pre-checked dossier index before running web searches

---

### Post 4 (How We Protected KV-Cache & Security)
Naive memory injection ruins prompt KV-caching and creates persistent prompt-injection backdoors.

We engineered 5 stdlib-only hardening guards:
- **KV-Cache Cadence:** `0` bytes injected on Turns `2..24` (`98.8%` of calls are `49.5 ms` p50 no-ops)
- **Zero-Subprocess `[STALE_CHECK]`:** Pure-Python `.git/HEAD` + `SHA-256` flags edited files automatically
- **Prompt-Injection Quarantine:** External web/browser outputs are fail-closed and non-destructively quarantined
- **5-Tier Authority Rule:** Recalled text is wrapped in `<recalled_data_not_instructions>` so it never overrides live DB/Git truth
- **Sticky Goals:** `"continue"` / `"yes"` never wipe your active goal

---

### Post 5 (The Raw Numbers)
13.32-day audited telemetry (`memory_scorecard.py`):

- Repo-bound `SessionStart` delivery: **99.2% (`129/130`)**
- Hook reliability: **100.0% (`0` errors / `14,565` events)**
- User re-explain / reminder turns: **0 / 1,705**
- Baton token cost: **57,603 tokens**
- Gross tokens saved (Research Vault + avoided re-briefing): **497k–816k tokens**
- **Net ROI: 8.6x – 14.2x**

---

### Post 6 (What We Kept Honest)
No cherry-picking. Our scorecard initially showed `84.9%` coverage across all 93 chats—until forensic inspection revealed the other 15% were standalone "Not in Project" chats & zero-turn subagents.

True repo `SessionStart` delivery was **99.2%**.

And we're open about our `v7.3` bottleneck too: Turn-1 remote timestamp checks hit `3.59s` p95 when local cache is stale, so async refresh is next.

---

### Post 7 (CTA — Repo + White Paper)
Everything is now open-source (MIT License, 100% Python stdlib, runs in **Local-Only Mode** with zero cloud server required—just drop in the skill & hooks):

- **GitHub Repo + Skill:** `https://github.com/srimworks/anti-amnesiac-agent`
- **SRIM Works Blog:** `https://srimworks.com/blogs/zero-amnesia-agentic-engineering/`
- **NuAIBot Blog:** `https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/`
- **Full White Paper (PDF):** Included in `/whitepaper/` & Releases
- **Hugging Face & Site:** `https://huggingface.co/kireetialugunulla` · `https://nuaibot.com/`

Built by Alugunulla Vigneswara Kireeti (Vignesh) — SRIM Works / NuAIBot Technologies. Run `memory_scorecard.py` on your own chats and share your numbers!
