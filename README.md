# AI Skills Library

A portable library of reusable, project-neutral Agent Skills.

## Structure

- `AGENTS.md`: Workspace guidance for agents that support it.
- `skills/`: Canonical skill files, organized by category.

Keep this library generic because it may be shared. Do not add personal data,
credentials, or work-confidential information; use synthetic examples and
placeholders instead.

Each skill lives at `skills/<category>/<skill-name>/SKILL.md`. Kilo recursively
scans its configured `skills.paths`, so it can use the top-level `skills/`
folder as one root. Claude Code and GitHub Copilot use individual skill links
because their personal skill directories are not configured as recursive
search roots.

## Use across projects

Clone or sync this library on each computer. The links and settings below are
machine-local and should be created once per computer.

### Claude Code and GitHub Copilot

On Linux or macOS, run this from the library root:

```bash
mkdir -p "$HOME/.claude/skills" "$HOME/.copilot/skills"
for skill in "$PWD"/skills/*/*; do
  [ -d "$skill" ] || continue
  name=${skill##*/}
  ln -s "$skill" "$HOME/.claude/skills/$name"
  ln -s "$skill" "$HOME/.copilot/skills/$name"
done
```

If a destination skill already exists, preserve it and link the new skill
manually rather than replacing it.

### Kilo

Add the top-level `skills/` folder to `skills.paths` in your user-level
`~/.config/kilo/kilo.jsonc`, using the local library path. New skill categories
will be found without changing this setting:

```json
{
  "skills": {
    "paths": [
      "/path/to/ai_agents_rules/skills"
    ]
  }
}
```

Merge this into the existing configuration instead of replacing other
settings. Kilo discovers skill metadata from these roots and loads skill
instructions when relevant.

## Add a skill

1. Create `skills/<category>/<skill-name>/SKILL.md`.
2. Use the standard `name` and `description` frontmatter fields. The `name`
   must match the skill folder; the description should say what it does and
   when to use it.
3. Link the new skill into the Claude and Copilot personal skill folders.
   Kilo finds it under its configured top-level `skills/` root.

## Windows

Enable Windows Developer Mode and set:

```bash
git config --global core.symlinks true
```
