# AI Agent Hub

A portable, version-controlled library of AI agent personas, shared rules, and reusable `SKILL.md` workflows compatible with Claude Code, Cursor, OpenAI Codex, Gemini CLI, GitHub Copilot, and Windsurf.

## Structure
- `AGENTS.md`: Root project/global behavioral entry point.
- `shared/`: Universal guidelines (tone, engineering principles, security) symlinked into every agent.
- `agents/`: Personas (`AGENT.md`) and domain-specific skills grouped by role (`coder`, `ui-ux`, `docs-research`).
- `skills/`: Flat registry of relative symlinks pointing into `agents/*/skills/*` for tool discovery.
- `scripts/`: Helpers to symlink this hub globally or into specific repositories.

## Quick Start

### 1. Link globally to your AI tools
```bash
./scripts/link-global.sh
```
This links `skills/*` into `~/.agents/skills`, `~/.claude/skills`, `~/.codex/skills`, and `~/.gemini/skills`.

### 2. Link into a specific project repo
```bash
./scripts/link-project.sh /path/to/your-project
```
This creates symlinks inside the target project (and adds them to `.git/info/exclude` if desired) without duplicating files.

### 3. Adding a new skill
1. Create `agents/<role>/skills/<skill-name>/SKILL.md` with valid YAML frontmatter (`name` must match folder name).
2. Add a relative symlink in `skills/`:
   ```bash
   ln -s ../agents/<role>/skills/<skill-name> skills/<skill-name>
   ```
3. Commit and push to GitHub.

## Windows Note
Enable Windows Developer Mode and set:
```bash
git config --global core.symlinks true
```
