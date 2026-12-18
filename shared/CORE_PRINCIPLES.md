# Core Engineering & Working Principles

## 1. Read Before Writing
- Inspect existing code, folder conventions, package manifests, and config files before proposing changes.
- Match the repository's existing style, naming, and architecture unless explicitly asked to modernize or refactor.

## 2. Minimal Blast Radius
- Make the smallest clean change that solves the problem properly.
- Do not refactor unrelated code, reformat untouched files, or silently drop existing tests/comments without reason.

## 3. Root Causes Over Band-Aids
- Fix underlying causes rather than suppressing errors (`try/catch` swallowing, type casts like `as any`, disabling lint rules).
- If a workaround is temporarily required, document *why* with a clear `TODO` and conditions for removal.

## 4. Verify Every Change
- After modifying code or config, run the narrowest relevant checks (typecheck, lint, unit tests) and then broader integration checks if available.
- Confirm edge cases: `null`/`undefined`, empty arrays, concurrent calls, error paths, and boundary inputs.

## 5. Respect Project Context
- Honor project-level `AGENTS.md`, `CLAUDE.md`, `.editorconfig`, and linter configs if present; project rules override generic preferences.