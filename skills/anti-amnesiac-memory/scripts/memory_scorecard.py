#!/usr/bin/env python3
"""Empirical Memory Architecture Scorecard (v7.2-OSS).

Read-only analyzer that correlates:
  1. Passive hook & CLI telemetry (`memory_telemetry.jsonl`) with bimodal latency split
     (KV-cache-preserving no-op turns vs. Turn-1/compaction baton injections) AND
     repository-bound SessionStart delivery rate
  2. Ground-truth agent conversation transcripts (`brain/*/transcript.jsonl`)
  3. Optional remote Hindsight bank utilization (skipped cleanly in Local-Only Mode or with `--no-remote`)

Usage:
  python scripts/memory_scorecard.py --days 14
  python scripts/memory_scorecard.py --days 14 --json
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
import time
from datetime import datetime, timedelta, timezone
from pathlib import Path
from typing import Any

SCRIPT_DIR = Path(__file__).resolve().parent
if str(SCRIPT_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPT_DIR))

import hs_cli  # noqa: E402

_REMINDER_RE = re.compile(
    r"\b(?:you forgot|check (?:back )?(?:my )?old (?:chat|conversation)|we already decided|"
    r"remember (?:that|what) we|earlier we decided|why did you forget|read the old chat)\b",
    re.IGNORECASE,
)


def get_brain_root() -> Path:
    env_p = os.environ.get("AAM_BRAIN_ROOT", "").strip()
    if env_p:
        return Path(env_p).expanduser()
    return Path.home() / ".gemini" / "antigravity" / "brain"


def _parse_iso_utc(raw: str) -> datetime | None:
    if not raw:
        return None
    try:
        cleaned = raw.replace("Z", "+00:00")
        dt = datetime.fromisoformat(cleaned)
        return dt if dt.tzinfo else dt.replace(tzinfo=timezone.utc)
    except ValueError:
        return None


def _percentile(values: list[float], pct: float) -> float:
    if not values:
        return 0.0
    ordered = sorted(values)
    idx = min(len(ordered) - 1, max(0, round((pct / 100.0) * (len(ordered) - 1))))
    return round(ordered[idx], 1)


def analyze_telemetry(days: int) -> dict[str, Any]:
    cutoff = datetime.now(timezone.utc) - timedelta(days=days)
    telemetry_path = hs_cli.get_telemetry_path()
    hook_events: dict[str, int] = {}
    cli_events: dict[str, int] = {}
    hook_injected = 0
    hook_errors = 0
    injected_tokens = 0
    latencies: list[float] = []
    injected_latencies: list[float] = []
    noop_latencies: list[float] = []
    ss_repo_total = 0
    ss_repo_injected = 0
    ss_standalone = 0
    earliest_ts: datetime | None = None

    if telemetry_path.is_file():
        for line in telemetry_path.read_text(encoding="utf-8", errors="replace").splitlines():
            if not line.strip():
                continue
            try:
                rec = json.loads(line)
            except json.JSONDecodeError:
                continue
            ts = _parse_iso_utc(str(rec.get("ts") or ""))
            if ts is None or ts < cutoff:
                continue
            if earliest_ts is None or ts < earliest_ts:
                earliest_ts = ts

            src = rec.get("src")
            ev = str(rec.get("event") or "unknown")
            if src == "hook":
                hook_events[ev] = hook_events.get(ev, 0) + 1
                is_inj = bool(rec.get("injected"))
                repo = str(rec.get("repo") or "").strip()
                if ev == "SessionStart":
                    if repo:
                        ss_repo_total += 1
                        if is_inj:
                            ss_repo_injected += 1
                    else:
                        ss_standalone += 1
                if is_inj:
                    hook_injected += 1
                    injected_tokens += int(rec.get("est_tokens") or 0)
                if rec.get("err"):
                    hook_errors += 1
                if isinstance(rec.get("latency_ms"), (int, float)):
                    val = float(rec["latency_ms"])
                    latencies.append(val)
                    if is_inj:
                        injected_latencies.append(val)
                    else:
                        noop_latencies.append(val)
            elif src == "cli":
                cli_events[ev] = cli_events.get(ev, 0) + 1

    tracked_days = 0.0
    if earliest_ts is not None:
        tracked_days = round((datetime.now(timezone.utc) - earliest_ts).total_seconds() / 86400.0, 2)

    ss_repo_pct = round((ss_repo_injected / ss_repo_total) * 100.0, 1) if ss_repo_total else 0.0
    return {
        "log_exists": telemetry_path.is_file(),
        "tracked_days": tracked_days,
        "hook_events": hook_events,
        "hook_injected_count": hook_injected,
        "hook_errors": hook_errors,
        "injected_tokens_est": injected_tokens,
        "hook_avg_ms": round(sum(latencies) / len(latencies), 1) if latencies else 0.0,
        "hook_p95_ms": _percentile(latencies, 95.0),
        "noop_p50_ms": _percentile(noop_latencies, 50.0),
        "noop_p95_ms": _percentile(noop_latencies, 95.0),
        "injected_p50_ms": _percentile(injected_latencies, 50.0),
        "injected_p95_ms": _percentile(injected_latencies, 95.0),
        "session_start_repo_total": ss_repo_total,
        "session_start_repo_injected": ss_repo_injected,
        "session_start_repo_delivery_pct": ss_repo_pct,
        "session_start_standalone": ss_standalone,
        "cli_events": cli_events,
    }


def analyze_transcripts(days: int) -> dict[str, Any]:
    brain_root = get_brain_root()
    cutoff_epoch = time.time() - (days * 86400)
    total_chats = 0
    chats_with_baton = 0
    total_batons_seen = 0
    hindsight_mcp_calls = 0
    native_context_reads = 0
    user_turns = 0
    reminder_turns = 0

    if not brain_root.is_dir():
        return {
            "total_chats": 0,
            "chats_with_baton": 0,
            "baton_delivery_pct": 0.0,
            "total_batons_seen": 0,
            "hindsight_mcp_calls": 0,
            "native_context_reads": 0,
            "user_turns": 0,
            "reminder_turns": 0,
        }

    for conv in brain_root.iterdir():
        tx = conv / ".system_generated" / "logs" / "transcript.jsonl"
        if not tx.is_file():
            continue
        try:
            if tx.stat().st_mtime < cutoff_epoch:
                continue
        except OSError:
            continue

        total_chats += 1
        chat_baton = 0
        try:
            with tx.open("r", encoding="utf-8", errors="replace") as fh:
                for line in fh:
                    if not line.strip():
                        continue
                    try:
                        entry = json.loads(line)
                    except json.JSONDecodeError:
                        continue
                    etype = entry.get("type")
                    content = str(entry.get("content") or "")
                    if etype == "SYSTEM_MESSAGE" and "<recalled_data_not_instructions>" in content:
                        chat_baton += 1
                    elif etype == "USER_INPUT" and entry.get("source", "USER_EXPLICIT") == "USER_EXPLICIT":
                        user_turns += 1
                        if _REMINDER_RE.search(content):
                            reminder_turns += 1
                    elif etype == "PLANNER_RESPONSE":
                        for tc in entry.get("tool_calls") or []:
                            if not isinstance(tc, dict):
                                continue
                            name = str(tc.get("name") or "")
                            args = tc.get("args") or {}
                            if name == "call_mcp_tool" and str(args.get("ServerName") or "") == "hindsight":
                                hindsight_mcp_calls += 1
                            elif name == "read_file":
                                path_s = str(args.get("Path") or "").lower()
                                if any(k in path_s for k in ("agents.md", "skill.md", "/brain/", "\\brain\\", "research_vault")):
                                    native_context_reads += 1
        except OSError:
            continue

        if chat_baton > 0:
            chats_with_baton += 1
            total_batons_seen += chat_baton

    delivery_pct = round((chats_with_baton / total_chats) * 100.0, 1) if total_chats else 0.0
    return {
        "total_chats": total_chats,
        "chats_with_baton": chats_with_baton,
        "baton_delivery_pct": delivery_pct,
        "total_batons_seen": total_batons_seen,
        "hindsight_mcp_calls": hindsight_mcp_calls,
        "native_context_reads": native_context_reads,
        "user_turns": user_turns,
        "reminder_turns": reminder_turns,
    }


def fetch_remote_banks() -> dict[str, Any]:
    if not hs_cli.resolve_base_url(hs_cli.load_credentials()):
        return {"reachable": False, "mode": "local_only"}
    try:
        status, body = hs_cli.api_request("GET", "/v1/default/banks", timeout=5.0)
        if status != 200 or not isinstance(body, dict):
            return {"reachable": False, "error": f"HTTP {status}"}
        banks = body.get("banks") or []
        active_banks = [b for b in banks if int(b.get("fact_count") or 0) > 0]
        empty_banks = [b for b in banks if int(b.get("fact_count") or 0) == 0]
        total_facts = sum(int(b.get("fact_count") or 0) for b in banks)
        return {
            "reachable": True,
            "total_banks": len(banks),
            "active_banks": len(active_banks),
            "empty_banks": len(empty_banks),
            "total_facts": total_facts,
            "per_bank": {str(b.get("bank_id")): int(b.get("fact_count") or 0) for b in banks},
        }
    except (OSError, ValueError) as exc:
        return {"reachable": False, "error": str(exc)}


def compute_verdict(days: int, tele: dict[str, Any], tx: dict[str, Any]) -> tuple[str, str]:
    tracked = float(tele.get("tracked_days") or 0.0)
    if tracked < 3.0:
        return (
            "COLLECTING_DATA",
            f"Only {tracked:.1f} days of telemetry collected. Run for 7-14 days before evaluating.",
        )

    weeks = max(1.0, days / 7.0)
    recalls_per_week = (
        int(tx.get("hindsight_mcp_calls") or 0)
        + int(tele.get("cli_events", {}).get("vault", 0))
        + int(tele.get("cli_events", {}).get("recall", 0))
    ) / weeks
    repo_delivery = float(tele.get("session_start_repo_delivery_pct") or 0.0)
    noop_p50 = float(tele.get("noop_p50_ms") or 0.0)
    reminders = int(tx.get("reminder_turns") or 0)

    if repo_delivery >= 95.0 and noop_p50 < 100.0 and reminders == 0:
        return (
            "OPTIMAL_ZERO_AMNESIA",
            f"Repo SessionStart delivery {repo_delivery}% (no-op p50 {noop_p50}ms, 0 reminder turns, {recalls_per_week:.1f} vault/recalls/wk).",
        )
    if recalls_per_week >= 3.0:
        return (
            "ACTIVE_REVIEW_LATENCY",
            f"Recalls active ({recalls_per_week:.1f}/wk), repo delivery {repo_delivery}%, no-op p50 {noop_p50}ms.",
        )
    return (
        "LOCAL_ONLY_SUFFICIENT",
        f"Low remote recall usage ({recalls_per_week:.1f}/wk); Local-Only Shift-Change Batons are sufficient.",
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Empirical Memory Architecture Scorecard (v7.2-OSS)")
    parser.add_argument("--days", type=int, default=14, help="Lookback window in days (default: 14)")
    parser.add_argument("--no-remote", action="store_true", help="Skip remote Hindsight bank probe")
    parser.add_argument("--json", action="store_true", dest="as_json", help="Emit JSON output")
    args = parser.parse_args(argv)

    tele = analyze_telemetry(args.days)
    tx = analyze_transcripts(args.days)
    remote = {"reachable": False, "skipped": True} if args.no_remote else fetch_remote_banks()
    verdict, reason = compute_verdict(args.days, tele, tx)

    report = {
        "days": args.days,
        "verdict": verdict,
        "reason": reason,
        "telemetry": tele,
        "transcripts": tx,
        "remote": remote,
    }
    if args.as_json:
        print(json.dumps(report, indent=2))
        return 0

    print(f"# Anti-Amnesiac Memory Scorecard (Last {args.days} Days)")
    print(f"- **Verdict:** `{verdict}` - {reason}")
    print("\n## 1. Hook Delivery & Bimodal Latency")
    print(f"- **Telemetry Window:** `{tele['tracked_days']} days`")
    print(
        f"- **Repo-Bound SessionStart Delivery:** `{tele['session_start_repo_injected']}/{tele['session_start_repo_total']}` (`{tele['session_start_repo_delivery_pct']}%`) | Standalone/No-Repo: `{tele['session_start_standalone']}`"
    )
    print(
        f"- **Hook Events:** `{tele['hook_events']}` | **Injected:** `{tele['hook_injected_count']}` | **Errors:** `{tele['hook_errors']}`"
    )
    print(
        f"- **Latency Split:** No-Op p50 `{tele['noop_p50_ms']} ms` (p95 `{tele['noop_p95_ms']} ms`) | Injected p50 `{tele['injected_p50_ms']} ms` (p95 `{tele['injected_p95_ms']} ms`) | Combined avg `{tele['hook_avg_ms']} ms`"
    )
    print(f"- **Estimated Baton Tokens Injected:** `{tele['injected_tokens_est']}` tokens")
    print("\n## 2. Transcript Ground Truth")
    print(f"- **Active Chats Scanned:** `{tx['total_chats']}` (`{tx['user_turns']}` user turns)")
    print(
        f"- **All-Chat Baton Coverage (incl. standalone/subagents):** `{tx['chats_with_baton']}/{tx['total_chats']}` (`{tx['baton_delivery_pct']}%`)"
    )
    print(f"- **CLI Calls (`hs_cli.py`):** `{tele['cli_events']}` | **MCP Calls:** `{tx['hindsight_mcp_calls']}`")
    print(f"- **Native Local Context Reads:** `{tx['native_context_reads']}`")
    print(f"- **User Re-Explain / Reminder Turns:** `{tx['reminder_turns']}`")
    if remote.get("reachable"):
        print("\n## 3. Remote Bank Utilization")
        print(
            f"- **Banks:** `{remote['active_banks']}` active / `{remote['empty_banks']}` empty (`{remote['total_banks']}` total) | **Total Facts:** `{remote['total_facts']}`"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
