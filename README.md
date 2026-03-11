# Claude Code Skills

A collection of my most effective [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skills, shared publicly.

## What are skills?

Skills are reusable instruction sets that extend Claude Code's capabilities. They live in `~/.claude/skills/` and Claude automatically invokes them based on context. Think of them as specialized muscle memory — when you say "wrap up", Claude knows exactly what to do.

For more on skills, see the [Claude Code docs](https://docs.anthropic.com/en/docs/claude-code/skills).

## Available Skills

| Skill | Description |
|-------|-------------|
| **[wrap-up](skills/wrap-up/)** | End a Claude Code session cleanly: improve skills from session learnings, log work to a daily to-do, capture noteworthy ideas, and handle git changes |

## Installation

```bash
git clone https://github.com/kaushalvivek/public-skills.git
cd public-skills

./install.sh list              # Show available skills
./install.sh add wrap-up       # Install a specific skill
./install.sh status            # Check what's installed
./install.sh all               # Install everything
```

This creates symlinks from this repo into `~/.claude/skills/`, so pulling updates is all you need to stay current.

### Uninstalling

```bash
./install.sh remove wrap-up    # Remove a specific skill
```

## Skill Details

### wrap-up

Structured session closure that captures value before you move on. When you say "wrap up" or "done for now", it runs four steps:

1. **Improve Skills** — Reviews the session for moments where a skill was wrong, incomplete, or unclear, and proposes surgical edits
2. **Log Done** — Writes a one-liner to your daily to-do file (e.g., `wisdom-api: added retry logic for failed KG queries`)
3. **Noteworthy Ideas** — Captures ideas with falsifiable theses that emerged from real work, not theorizing
4. **Git Operations** — Offers commit, push, or PR creation with your confirmation

**Setup:** Create `~/.claude/wrap-up-config.md` to tell it where your to-do file and ideas directory live:

```markdown
# Wrap Up Config

## To-Do File
Path: ~/path/to/your/to-do/YYYY-MM-DD.md

## Ideas File
Path: ~/path/to/your/ideas/
```

## License

MIT
