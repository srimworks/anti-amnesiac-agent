# LinkedIn Launch Post — Alugunulla Vigneswara Kireeti (SRIM Works)

## Main Post (Copy-Paste Ready)

If you use AI coding agents across real multi-week projects, you already know the biggest hidden tax:

**You end up becoming the AI's memory unit.**

Every time a chat compacts or you open a fresh thread, the agent forgets what was already verified, retries dead-ends you ruled out yesterday, and burns 20,000 tokens re-running the exact same web research.

So at **SRIM Works**, we engineered an **Anti-Amnesiac Agent Architecture (`v7.2`)**—and instead of guessing whether it worked, we instrumented it across **13.32 days of real production work (`93` active chats, `1,705` user turns, `14,565` hook calls)**.

Here is what the empirical telemetry actually showed:

1. **Passive MCP RAG failed in practice:** Our agents called the passive memory MCP server **0 times** across 93 chats. Agents don't query a memory database when they don't know *what they don't know*.
2. **Deterministic Turn-1 Shift-Change Batons solved it:** Injecting a compact, structured baton (`Active Goal`, `Last Verified State`, `Next Steps`, `Dead-Ends`, and SHA-256 file fingerprints) strictly on Turn 1, post-compaction, or every 25 turns delivered **99.2% (`129/130`) repository `SessionStart` coverage** with **0 errors across 14,565 hook invocations**.
3. **Zero "you forgot" turns:** Across `1,705` real user turns, human re-explain / reminder turns dropped to **0**.
4. **KV-cache stays intact:** `98.8%` of hook calls inject **0 bytes** (`49.5 ms` median latency), preserving LLM prompt prefix caching.
5. **8.6x – 14.2x net token ROI:** Combining Turn-1 batons (`57,603` tokens cost) with a pre-search Research Vault (`$0` Shield) saved **~440,000 – 758,000 net tokens** in under two weeks.

Today I am publishing both the full technical white paper (**Zero-Amnesia Agentic Engineering**) and the **MIT open-source implementation** (100% Python stdlib, works in Local-Only Mode with zero server required, plus built-in prompt-injection quarantine and a 14-day self-auditing scorecard).

- **GitHub Repo & Drop-In Skill:** `https://github.com/srimworks/anti-amnesiac-agent`
- **White Paper (PDF):** Attached directly below / in GitHub Releases
- **More Open-Source AI Systems:** `https://github.com/srimworks` · `https://huggingface.co/kireetialugunulla` · `https://nuaibot.com/`

If your team builds with Antigravity, Claude Code, Cursor, or Codex, run `memory_scorecard.py` on your own transcripts and see how much memory amnesia is quietly costing you.

#AIEngineering #CodingAgents #LLMArchitecture #AgentMemory #DeveloperTools #OpenSource #SRIMWorks #NuAIBot

---

## Optional LinkedIn Document Carousel (Attach `zero_amnesia_agentic_engineering.pdf` directly as a LinkedIn Document Post!)
Uploading the compiled `whitepaper/zero_amnesia_agentic_engineering.pdf` natively as a **LinkedIn PDF Document Post** typically earns **2x–3x higher organic dwell time and saves** than posting an external link in the main body (put the GitHub URL in the first comment!).
