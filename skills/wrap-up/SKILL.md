---
name: wrap-up
description: >
  End a Claude Code session cleanly: improve skills based on session learnings, log significant work,
  capture noteworthy ideas, handle git changes, and clear session. Use when finishing work, ending a
  session, or user says 'wrap up', 'done for now', 'end session'.
---

# Wrap Up

End a Claude Code session cleanly. Runs four steps in order, each conditional on whether there's anything worth doing.

## Setup

Before first use, configure where wrap-up writes to. Create a file at `~/.claude/wrap-up-config.md` with:

```markdown
# Wrap Up Config

## To-Do File
Path: ~/path/to/your/to-do/YYYY-MM-DD.md

## Ideas File
Path: ~/path/to/your/ideas/
```

If no config file exists, ask the user where they want to-do items and ideas logged. Remember their answer for the session and remind them to create the config file.

## Workflow

Execute in order:

1. **[Improve Skills](improve-skills.md)** (conditional)
2. **[Log Done](log-done.md)** (conditional)
3. **[Noteworthy Ideas](noteworthy-ideas.md)** (conditional)
4. **Git Operations + Clear Session** (see below)

## Git Operations

Check `git status` for uncommitted changes.

**If no changes:** Skip and inform the user.

**If changes exist:** Use `AskUserQuestion`:
- **Question:** "How should I handle the git changes?"
- **Options:**
  1. "Commit and push"
  2. "Commit and create PR"
  3. "Commit only"
  4. "Skip"

Execute the chosen action. Show results (commit hash, PR URL, etc.).

## Clear Session

Inform the user: "Session wrapped up. Run `/clear` to start fresh."

Do NOT automatically run /clear.

## Rules

- Never skip user confirmation for git operations, ideas, or skill improvements
- If any step fails, report the error and continue to the next step
- Keep all output concise
