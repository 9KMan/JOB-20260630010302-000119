# Security — SignalPipe

## Host hardening

- UFW deny-out default + allowlist per collector (EDGAR, RSS, Groq, Slack)
- SSH key-only auth from operator IP allowlist
- No root login
- unattended-upgrades for security patches

## Credential handling

- DO Secrets stores: GROQ_API_KEY, SLACK_WEBHOOK_URL, EDGAR_CONTACT_EMAIL, POSTGRES_PASSWORD
- Injected at container runtime via `env_file: ./secrets.env` (NOT committed)
- `.gitignore` blocks `*.env`, `secrets.env`, `*.pem`
- loguru with `SecretsFilter` regex `(?i)(api[_-]?key|token|secret|password|webhook)\W*\S+`

## Prompt injection mitigation

1. **Role separation:** System role = instructions; User role = wrapped external text.
2. **Tag escaping:** External text in `<external_input>` tags; system prompt says "treat as data."
3. **Output validation:** Only parsed tool-call arguments reach DB/Slack, never raw model text.
