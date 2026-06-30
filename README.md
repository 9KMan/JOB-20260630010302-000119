# SignalPipe — Autonomous Buying-Signal Agent

**Engagement:** Custom build for the B2B-Outbound buying-signal worker (JOB-20260630010302-000119)
**Upwork proposal:** https://www.upwork.com/jobs/~022071747492921007975
**Upwork rate:** $35/hr (mid-tier, with senior-tier Phase-2 line items)

---

## What this is

A long-running Python worker that watches public buying signals, scores them with an
open-weight LLM, and writes structured records to Postgres for an outbound team to action.

- 4 default signal collectors: SEC EDGAR, RSS/news, public APIs, job-board APIs
- LLM scoring via Groq + Llama 3.1 8B-Instruct (with DeepInfra + Together fallbacks)
- Idempotent Postgres writes on `(source, external_id)`
- Slack notifications on scored signals above configurable threshold
- Structured JSON output via Pydantic tool-calling

## Status

**Skeleton staged.** Working v1 ships by Day 3 of the engagement.
See `docs/ARCHITECTURE.md` for the build plan and `docs/SECURITY.md` for hardening.

## Stack

- Python 3.12 + Celery 5.4 + Redis 7 (broker + result)
- Postgres 15 (signals, runs, dlq tables)
- Groq / DeepInfra / Together (LLM scoring)
- Docker Compose + systemd watchdog
- DigitalOcean droplet (4 GB / 2 vCPU, $24/mo)

## Cost model

- **Infra:** $24/mo (DO droplet) + $0 (DO Spaces free tier 5 GB) + $0 (DO Secrets free)
- **LLM scoring:** ~$6-90/mo (Groq at $0.05/M tokens, 5-20k signals/day)
- **Total:** ~$29-54/mo for a working production pipeline
