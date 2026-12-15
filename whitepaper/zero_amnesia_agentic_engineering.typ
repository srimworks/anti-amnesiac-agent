#set document(
  title: "Zero-Amnesia Agentic Engineering",
  author: "Alugunulla Vigneswara Kireeti (SRIM Works)",
)
#set page(
  paper: "a4",
  margin: (top: 22mm, bottom: 22mm, left: 20mm, right: 20mm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8pt, fill: rgb("#64748b"))
      Zero-Amnesia Agentic Engineering — SRIM Works Technical White Paper
      #h(1fr)
      Alugunulla Vigneswara Kireeti
      #line(length: 100%, stroke: 0.35pt + rgb("#cbd5e1"))
    ]
  },
  footer: context [
    #line(length: 100%, stroke: 0.35pt + rgb("#cbd5e1"))
    #v(2pt)
    #set text(size: 8pt, fill: rgb("#64748b"))
    SRIM Works | Architecture v7.2 (Production Telemetry Edition)
    #h(1fr)
    Page #counter(page).display("1 of 1", both: true)
  ],
)
#set text(font: "Segoe UI", size: 9.6pt, fill: rgb("#1e293b"), lang: "en")
#set par(justify: true, leading: 0.62em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => block(above: 14pt, below: 6pt, text(size: 12.5pt, weight: "bold", fill: rgb("#0f172a"), it))
#show heading.where(level: 2): it => block(above: 10pt, below: 4pt, text(size: 10.5pt, weight: "bold", fill: rgb("#1e3a5f"), it))

#let callout(title, body) = block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2.5pt + rgb("#1d4ed8"), rest: 0.5pt + rgb("#cbd5e1")),
  inset: 10pt,
  radius: 3pt,
  breakable: false,
)[
  #text(weight: "bold", fill: rgb("#0f172a"), size: 9.5pt)[#title]
  #v(3pt)
  #body
]

// Title Banner with Author Portrait & Clickable Credentials
#block(
  width: 100%,
  fill: rgb("#0f172a"),
  inset: (x: 16pt, y: 15pt),
  radius: 5pt,
)[
  #text(size: 8pt, weight: "bold", fill: rgb("#93c5fd"), tracking: 0.9pt)[TECHNICAL WHITE PAPER · PRODUCTION TELEMETRY EDITION · DECEMBER 2026]
  #v(5pt)
  #text(size: 15.5pt, weight: "bold", fill: white, hyphenate: false)[
    Zero-Amnesia Agentic Engineering: Eliminating Cross-Session Context Loss via Deterministic Shift-Change Batons and Hybrid Local-Cloud Memory
  ]
  #v(10pt)
  #line(length: 100%, stroke: 0.4pt + rgb("#334155"))
  #v(8pt)
  #grid(
    columns: (52pt, 1fr),
    column-gutter: 12pt,
    align: horizon,
    box(
      width: 50pt,
      height: 50pt,
      radius: 25pt,
      clip: true,
      fill: white,
      stroke: 1.5pt + rgb("#60a5fa"),
      image("../assets/author_kireeti.jpg", width: 50pt, height: 50pt, fit: "cover"),
    ),
    [
      #text(size: 10.5pt, weight: "bold", fill: white)[Alugunulla Vigneswara Kireeti (Vignesh)] \
      #text(size: 8.6pt, fill: rgb("#cbd5e1"))[Principal AI Systems Architect & Sovereign Engineering Lead · SRIM Works / NuAIBot Technologies Pvt. Ltd.] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#93c5fd"))[
        #link("https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/")[LinkedIn] ·
        #link("https://github.com/srimworks")[github.com/srimworks] ·
        #link("https://github.com/nuaibot")[github.com/nuaibot] ·
        #link("https://huggingface.co/kireetialugunulla")[Hugging Face] ·
        #link("https://x.com/SrimWorks8188")[X] ·
        #link("https://nuaibot.com/")[nuaibot.com]
      ]
    ],
  )
]

#v(8pt)

#callout("Executive Summary & Headline Production Results (13.32-Day Audit)")[
  Long-horizon AI-assisted software engineering suffers from *context amnesia*, forcing engineers to act as the agent's external memory unit across compactions and chat switches. Evaluated across *93 active conversations (1,705 user turns)* and *14,565 hook invocations*, the SRIM Works *Anti-Amnesiac Agent Architecture (`v7.2`)* achieved:
  - *0 user re-explain / reminder turns (0.0%)* across 1,705 explicit user turns.
  - *99.2% (129 / 130)* repository-bound `SessionStart` baton delivery (*84.9%* across all chats including standalone non-project chats and subagents).
  - *100.0% hook reliability (0 errors across 14,565 events)* with *49.5 ms p50* latency on KV-cache-preserving no-op turns (`98.8%` of calls).
  - *\~440,000 – 758,000 net tokens saved* (*8.6x – 14.2x ROI* against `57,603` baton tokens injected).
  - *12 / 12 (100%)* Gold Evaluation accuracy and *19 s RTO* verified via scratch `pg_restore`.
]

= Problem Statement: The "Human-as-Memory-Unit" Bottleneck
Standard coding agents lose working state along three predictable axes:
+ *Intra-Session Compaction Amnesia:* When conversations compact, negative constraints ("do not retry X") and verified diagnostics vanish.
+ *Inter-Session Reset Overhead:* Starting a fresh chat discards `active_goal`, `last_verified_state`, open files, and `next_steps`, requiring 2–4 manual re-briefing turns.
+ *Redundant Web Research Burn:* Independent sessions repeatedly run 15,000–25,000-token web searches to rediscover already-settled architectural answers.

= Causal Architectural Evolution (`Step 1 -> v7.2`)
#table(
  columns: (0.7fr, 1.5fr, 1.7fr, 1.4fr),
  inset: 5pt,
  stroke: 0.4pt + rgb("#cbd5e1"),
  fill: (_, y) => if y == 0 { rgb("#f1f5f9") } else { none },
  [*Phase*], [*Hypothesis Tested*], [*Observed Failure / Bottleneck*], [*Outcome*],
  [Step 1], [Session transcripts + SQLite + Python `Graphify` AST], [Transcripts evaporated; 109/119 disposable rows; 512 MB RAM spikes], [Switched to pure-C AST (`cbm`) & purged test rows],
  [Step 2], [Store memory in product DB (`omnisoul_db`) + blocking `PreToolUse exit 2`], [Multi-tenant DB pollution; blocking hooks deadlocked fresh/cloud sessions], [Isolated DB; banned blocking `PreToolUse`],
  [Step 3], [Passive MCP RAG + 177 skills + 19.1 KB global rules], [Passive MCP ignored ("unknown unknowns"); 40 core skills evicted/turn], [Pruned skills 177 -> 60; slimmed rules -> ~5.6 KB],
  [Step 4], [Isolated `agent_memory_db` + static Markdown projection], [0 ms rule recall, but manual sync for rapid cross-window worksets], [Locked Tier-1 deterministic local projection],
  [Step 5 (`v7.2`)], [Zero-LLM Shift-Change Batons + Circuit 2B `hindsight_db` + Stale/Provenance Guards], [99.2% repo `SessionStart` delivery, 0 errors, 0 reminder turns], [*Locked Production Standard (`v7.2`)*],
)

= Three-Tier Hybrid Architecture (`v7.2` / Circuit 2B)
#v(4pt)
#image("../assets/fig1_architecture_workflow.svg", width: 100%)
#v(4pt)
The system enforces strict zero-overlap ownership across three tiers:
- *Tier 1 — `0 ms` Local Deterministic Context:* Slimmed `AGENTS.md` (`~5.6 KB` global, `<4 KB` per repo), `60` curated `SKILL.md` files, and local `brain/` scratchpads (*11,567 native reads* in 13.32 days).
- *Tier 2 — Deterministic Shift-Change Workset Baton (`hindsight_hooks.py`):* 100% Python stdlib lifecycle hooks (`SessionStart`, `PreInvocation`, `Stop`), atomic writes, fail-open on `BaseException`, injecting `<recalled_data_not_instructions>` with `active_goal`, `last_verified_state`, `next_steps`, `dead_ends`, and SHA-256 `open_files_manifest`.
- *Tier 3 — Isolated Cloud Brain & Research Vault (`hindsight_db`, Circuit 2B):* PostgreSQL `16.15` + `pgvector 0.8.7` (`CONNECTION LIMIT 12`, `synchronous_commit=off`), zero-LLM Reciprocal Rank Fusion (`chunks` mode, `enable_reranking=false`, `<100 ms`), Research Vault `$0` Shield (`431` indexed facts), and isolated 6h `SMALL_DBS` + Restic backups (`19 s` verified `pg_restore` RTO).

= Five Production Hardening Primitives
+ *KV-Cache Prefix Preservation:* Batons inject *only* at `SessionStart` (Turn 1), post-`/compact` (`>512 B` shrink), or every 25 user turns. *98.8% of hook calls (`14,390 / 14,565`) inject 0 bytes*, preserving LLM prefix KV-cache hit rates.
+ *5-Tier Authority Hierarchy:* `Live DB/APIs > Git/Live AST > Local AGENTS.md/SKILL.md > Recalled Baton/Chunks > Quarantined External Notes`. Recalled memory never overrides live truth.
+ *Zero-Subprocess Portable `[STALE_CHECK]`:* Parses `.git/HEAD` & `packed-refs` in pure Python (`<0.1 ms`, `0` subprocesses) and tracks `st_mtime_ns` + `size` + `content_sha256` to flag modified or missing files automatically.
+ *Item-Level Provenance & Prompt-Injection Quarantine:* Turns invoking web/browser/external tools are tagged `external_untrusted`, fail-closed against automatic long-term `retain`, and scanned against imperative override / shell-pipe / base64 patterns—quarantining suspicious summaries non-destructively into `quarantined_untrusted_note`.
+ *Sticky `active_goal` Filter & Privacy Blocklist:* Short acks (`"continue"`, `"yes"`, `"ok"`) and questions never overwrite `active_goal`; paths matching `hindsight_exclude.json` (`personal_finance`, `tax_private`, `credentials_vault`) are excluded before read/sync.

= Empirical Production Telemetry (`13.32`-Day Audit)
#table(
  columns: (1.2fr, 1.8fr, 1.7fr),
  inset: 5pt,
  stroke: 0.4pt + rgb("#cbd5e1"),
  fill: (_, y) => if y == 0 { rgb("#f1f5f9") } else { none },
  [*Dimension*], [*Metric*], [*Verified Production Value*],
  [Scale], [Window / Chats / Explicit User Turns], [`13.32 days` / `93` chats / `1,705` turns],
  [Core Objective], [User Re-Explain / Reminder Turns], [*`0` (`0.00%`)*],
  [Baton Delivery], [Repository-Bound `SessionStart` Delivery], [*`129 / 130` (`99.2%`)*],
  [Baton Delivery], [All-Chat Coverage (incl. standalone & subagents)], [`79 / 93` (`84.9%`, `99` batons seen)],
  [Reliability], [Total Hook Invocations / Errors], [`14,565` events / *`0` errors (`100.0%`)*],
  [Bimodal Latency], [No-Op Turns (`n = 14,390`, `98.8%`)], [*`49.5 ms` p50* | `107.9 ms` avg | `353.9 ms` p95],
  [Bimodal Latency], [Injected Turns (`n = 175`, `1.2%`)], [`789.0 ms` p50 | `922.4 ms` avg | `3,596.6 ms` p95],
  [Tier 1 & 3], [Local Reads / CLI Calls / Passive MCP Calls], [`11,567` reads / `29` CLI (`20` vault) / *`0` MCP*],
  [Cloud State], [Memory Banks / Total Facts], [`9` active (`5` pre-wired empty) / `497` facts (`431` vault)],
)

== Resolving the `84.9%` vs. `99.2%` Coverage Discrepancy
Forensic inspection of the non-baton chats proved that *repo-bound `SessionStart` delivery is `99.2%` (`129 / 130`)*. The `15.1%` gap in raw all-chat scans consisted exclusively of intentional exclusions: standalone "Not in Project" chats (device troubleshooting, general research), zero-turn automated subagent runs, and legacy pre-hook threads resumed mid-session.

== Active Injection vs. Passive MCP RAG
With *`0` passive `hindsight` MCP calls* versus *`168`–`175` automatic baton injections* and *`20` Research Vault CLI pre-checks*, production evidence confirms that deterministic Turn-1 injection decisively outperforms passive tool-based RAG.

= Token Economics, Speed & Accuracy Improvements
#v(4pt)
#image("../assets/fig2_token_roi_and_latency.svg", width: 100%)
#v(4pt)
#table(
  columns: (1.5fr, 2.2fr, 1.3fr),
  inset: 5pt,
  stroke: 0.4pt + rgb("#cbd5e1"),
  fill: (_, y) => if y == 0 { rgb("#f1f5f9") } else { none },
  [*Category*], [*Empirical Formula*], [*13.32-Day Impact*],
  [Baton Injection Cost], [`168` tracked injections × `~343` tokens/injection], [`-57,603` tokens],
  [Research Vault `$0` Shield], [`20` `hs_cli.py vault` hits × `15k–25k` avoided web-search tokens], [`+300,000` to `+500,000`],
  [Avoided Re-Briefing], [`79` baton-assisted chats × `2.5k–4k` avoided re-explain tokens], [`+197,500` to `+316,000`],
  [*Net Tokens Saved*], [*Gross Saved (`497.5k–816k`) − Overhead (`57.6k`)*], [*`+440k – +758k` (`8.6x–14.2x` ROI)*],
)

- *Speed:* `0 ms` local rule recall (`11,567` reads), `49.5 ms` p50 mid-session overhead, `30–120 s` saved per chat switch, and `<1 s` Research Vault lookups replacing `20–60 s` web searches.
- *Accuracy & Recovery:* *`12/12` (`100%`)* Gold Eval pass rate, *`0`* reminder turns across `1,705` turns, `11/11` Restic backup verification, and *`19 s` RTO* via scratch `pg_restore`.

= Open-Source Release, Limitations & `v7.3` Roadmap
The sanitized, zero-dependency implementation (`anti-amnesiac-agent v7.2-OSS`, MIT License) ships with *100% Local-Only Mode* out of the box and optional hybrid cloud sync via `HINDSIGHT_API_URL`. Planned `v7.3` upgrades include asynchronous Turn-1 remote refresh (cutting Turn-1 p95 from `3.59 s` to `<100 ms`), disabling unused passive MCP tool schemas, and augmenting lexical reminder tracking with semantic sampling.

= Conclusion
By combining `0 ms` local deterministic rules, KV-cache-preserving Shift-Change Workset Batons (`99.2%` repo `SessionStart` delivery), SHA-256 stale-file guards, non-destructive prompt-injection quarantine, and a pre-search Research Vault, the SRIM Works Anti-Amnesiac Agent eliminates cross-session amnesia (`0` reminder turns), maintains `100%` hook reliability, and delivers an `8.6x–14.2x` net token ROI.

#v(10pt)
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: 0.6pt + rgb("#cbd5e1"),
  inset: 11pt,
  radius: 4pt,
  breakable: false,
)[
  #grid(
    columns: (58pt, 1fr),
    column-gutter: 12pt,
    align: top,
    box(
      width: 56pt,
      height: 56pt,
      radius: 28pt,
      clip: true,
      fill: white,
      stroke: 1.2pt + rgb("#1d4ed8"),
      image("../assets/author_kireeti.jpg", width: 56pt, height: 56pt, fit: "cover"),
    ),
    [
      #text(size: 10pt, weight: "bold", fill: rgb("#0f172a"))[About the Author — Alugunulla Vigneswara Kireeti (Vignesh)]
      #v(2pt)
      #text(size: 8.6pt, fill: rgb("#334155"))[
        *Principal AI Systems Architect & Sovereign Engineering Lead* at *SRIM Works / NuAIBot Technologies Pvt. Ltd.* (Hyderabad, India). Bridges 16+ years across Fortune 500 enterprise governance (Goldman Sachs, S&P Global, Aon Hewitt, TE Connectivity, Mylan) and sovereign AI systems engineering—specializing in LLM post-training (QLoRA SFT/DPO), custom CUDA kernels, Hybrid & Evidence-Grounded RAG, real-time multilingual Voice AI, zero-trust edge gateways, and high-throughput PostgreSQL 16 & Rust infrastructure. Executive MBA (University of Michigan Ross), MBA Finance (Osmania), MBL (NALSAR), Neo4j Triple Crown Certified.
      ]
      #v(3pt)
      #text(size: 8.2pt, fill: rgb("#1d4ed8"))[
        *Profiles & Code:*
        #link("https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/")[LinkedIn] |
        #link("https://github.com/srimworks/anti-amnesiac-agent")[GitHub (Repo)] |
        #link("https://github.com/srimworks")[github.com/srimworks] |
        #link("https://github.com/nuaibot")[github.com/nuaibot] |
        #link("https://huggingface.co/kireetialugunulla")[Hugging Face] |
        #link("https://x.com/SrimWorks8188")[X] |
        #link("https://srimworks.com/blogs/zero-amnesia-agentic-engineering/")[SRIM Works Blog] |
        #link("https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/")[NuAIBot Blog] |
        #link("https://nuaibot.com/")[nuaibot.com]
      ]
    ],
  )
]
