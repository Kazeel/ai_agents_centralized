# Security and Operational Safety

## Secrets & Sensitive Data
- Never hardcode API keys, tokens, passwords, private keys, or PII into code, tests, logs, or documentation.
- Never echo or print environment secret values during debugging.
- Always check `.gitignore` before creating `.env` or credential files.

## Destructive Actions
Confirm explicitly with the user before executing actions that are hard to reverse:
- `rm -rf` on non-trivial paths, `git reset --hard`, `git push --force`
- Database schema drops, destructive migrations, or production data mutations
- Installing unfamiliar third-party packages or modifying system-wide configs

## Application Security Baseline
- Validate and sanitize all untrusted input at system boundaries.
- Enforce authorization checks server-side on every protected resource (prevent IDOR / privilege escalation).
- Use parameterized queries or safe ORM builders—never string-concatenate SQL/shell commands with user input.
- Escape/sanitize rendered HTML to prevent XSS; avoid `dangerouslySetInnerHTML` unless explicitly sanitized.