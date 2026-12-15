# Website SEO & GEO Patch Pack (`srimworks.com` + `nuaibot.com`)

Based on live HTTP/HTML inspection (`2026-12-15`), apply these **4 surgical fixes** to eliminate duplicate-content suppression, enable AI answer-engine indexing (`GPTBot`, `ClaudeBot`, `PerplexityBot`, `Google-Extended`), and maximize Google Search + GEO citations.

---

## Fix 1 — `srimworks.com/llms.txt` (Add Missing White Paper & Skill Entry)
Append this section to `https://srimworks.com/llms.txt`:

```markdown
## Flagship Open-Source Research & Agent Skills
- [Zero-Amnesia Agentic Engineering (Technical White Paper & Production Study)](https://srimworks.com/blogs/zero-amnesia-agentic-engineering/): 13.32-day telemetry across 93 active chats (1,705 turns, 14,565 hook calls) demonstrating 0 human reminder turns (95% CI [0.000%, 0.225%]), 99.23% repo-bound SessionStart delivery, 49.5 ms p50 KV-cache-preserving no-ops, and 8.6x–14.2x net token ROI vs. Mem0, Zep/Graphiti, and Letta.
- [Anti-Amnesiac Agent Skill (`srimworks/anti-amnesiac-agent`, MIT)](https://github.com/srimworks/anti-amnesiac-agent): 1-line install (`npx skills add srimworks/anti-amnesiac-agent`) for Google Antigravity, Claude Code, Cursor, OpenAI Codex, and GitHub Copilot.
- [Download 4-Page Technical White Paper (PDF)](https://github.com/srimworks/anti-amnesiac-agent/releases/download/v1.1.0/zero_amnesia_agentic_engineering.pdf)
```

---

## Fix 2 — `srimworks.com/sitemap.xml` (Add Blog URL)
Add this `<url>` entry inside `<urlset>` in `https://srimworks.com/sitemap.xml`:

```xml
  <url>
    <loc>https://srimworks.com/blogs/zero-amnesia-agentic-engineering/</loc>
    <lastmod>2026-12-15</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.9</priority>
  </url>
```

---

## Fix 3 — `srimworks.com/blogs/zero-amnesia-agentic-engineering/` (Add Linked `FAQPage` + `SoftwareSourceCode` + `Person` JSON-LD)
Add this `<script type="application/ld+json">` block inside `<head>` on `https://srimworks.com/blogs/zero-amnesia-agentic-engineering/`:

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "Person",
      "@id": "https://srimworks.com/#author-kireeti",
      "name": "Alugunulla Vigneswara Kireeti",
      "alternateName": "Vignesh",
      "jobTitle": "Principal AI Systems Architect & Sovereign Engineering Lead",
      "image": "https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/author_kireeti.jpg",
      "worksFor": { "@type": "Organization", "name": "SRIM Works" },
      "sameAs": [
        "https://www.linkedin.com/in/vigneswara-kireeti-alugunulla-505293158/",
        "https://github.com/srimworks",
        "https://github.com/nuaibot",
        "https://huggingface.co/kireetialugunulla",
        "https://x.com/SrimWorks8188",
        "https://nuaibot.com/"
      ]
    },
    {
      "@type": "SoftwareSourceCode",
      "@id": "https://github.com/srimworks/anti-amnesiac-agent#software",
      "name": "Anti-Amnesiac Agent (v7.2-OSS)",
      "description": "Zero-dependency Python agent skill and lifecycle-hook architecture eliminating cross-session AI coding agent amnesia via Shift-Change Workset Batons, KV-cache preservation, SHA-256 stale guards, and Research Vault $0 Shield.",
      "codeRepository": "https://github.com/srimworks/anti-amnesiac-agent",
      "programmingLanguage": "Python",
      "license": "https://opensource.org/licenses/MIT",
      "version": "1.1.0",
      "author": { "@id": "https://srimworks.com/#author-kireeti" }
    },
    {
      "@type": "FAQPage",
      "mainEntity": [
        {
          "@type": "Question",
          "name": "How do I stop Claude Code, Antigravity, Cursor, or Codex from losing context after /compact?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Install srimworks/anti-amnesiac-agent (npx skills add srimworks/anti-amnesiac-agent) and wire hindsight_hooks.py to SessionStart, PreInvocation, and Stop. It detects compaction (>512 B transcript shrink) and re-injects your compact Shift-Change Workset Baton automatically."
          }
        },
        {
          "@type": "Question",
          "name": "Why did passive MCP RAG memory fail in coding-agent production?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Across 93 active engineering conversations (1,705 user turns), agents invoked the passive memory MCP server 0 times due to the unknown-unknowns blind spot. Proactive Turn-1 Shift-Change Batons achieved 99.23% repo SessionStart delivery and 0 human reminder turns."
          }
        },
        {
          "@type": "Question",
          "name": "How does Anti-Amnesiac Agent compare to Mem0, Zep/Graphiti, and Letta?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Anti-Amnesiac Agent uses 0 LLM calls on the write path ($0.00, 49.5 ms p50, 0% parse failures) and injects ~343 tokens strictly on Turn 1/compaction (7.8x–78.7x smaller than Zep, Mem0, Letta, and full-mode Hindsight), avoiding the 33.8x–320x write cost amplification of LLM-on-write pipelines."
          }
        }
      ]
    }
  ]
}
</script>
```

---

## Fix 4 — `nuaibot.com` (Resolve Duplicate Content Canonical + Fix Broken `/sitemap.xml` + Upgrade `og:image`)
1. **Point `<link rel="canonical">` on `https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/`** to the SRIM Works pillar (prevents Google duplicate-content suppression and consolidates 100% of ranking authority):
   ```html
   <link rel="canonical" href="https://srimworks.com/blogs/zero-amnesia-agentic-engineering/" />
   ```
2. **Update `og:image` on `https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/`** from generic `cover-1920.png` to:
   ```html
   <meta property="og:image" content="https://raw.githubusercontent.com/srimworks/anti-amnesiac-agent/main/assets/fig1_architecture_workflow.png" />
   ```
3. **Fix `https://www.nuaibot.com/sitemap.xml`:** Currently returns a `95 KB` SPA `index.html` fallback instead of XML. Add a static `public/sitemap.xml` (or route exclusion before the SPA catch-all rewrite) serving `Content-Type: application/xml` with `https://www.nuaibot.com/blog/zero-amnesia-agentic-engineering/` listed cleanly.
