# Architecture — SignalPipe Worker

See Upwork proposal Section 1 for the runtime diagram.

## Components

- `signalpipe/worker.py` — Celery entrypoint
- `signalpipe/collectors/{edgar,rss,jobboards,apis}.py` — 4 default collectors
- `signalpipe/llm/groq_client.py` — Groq + Llama 3.1 8B-Instruct
- `signalpipe/schemas.py` — Pydantic schemas for tool-calling
- `signalpipe/db/{models,upsert}.py` — Postgres models + idempotent upserts
- `signalpipe/outputs/{slack,dlq}.py` — notification + DLQ
- `config/{watchlist,feeds,scoring}.yaml` — operator-tunable config

## Durability

- `task_acks_late=True` so a worker crash doesn't lose in-flight signals
- Redis append-only file for broker persistence
- `pg_dump` daily at 03:00 UTC → DO Spaces

## Security

- DO Secrets for all credentials (env-var injection only)
- UFW deny-out default + per-collector egress allowlist
- Prompt-injection mitigation: 3 layers (role separation, tag escaping, output validation)
- Loguru with SecretsFilter to redact `api_key=` patterns
