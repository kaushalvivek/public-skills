# Improve Skills

Review the session for learnings that should be fed back into skill definitions.

## When to Run

**Run** if: a skill was invoked during this session (either via `/skill-name` or because the skill's instructions guided behavior)

**Skip** if: no skills were used, or the session was pure Q&A / exploration

## What to Look For

Scan the conversation for moments where a skill's instructions were:

- **Wrong** — a step produced an error or incorrect result
- **Incomplete** — a step was missing, an edge case wasn't covered, a tool name was outdated
- **Unclear** — you had to interpret ambiguous instructions, or the user had to clarify
- **Inefficient** — steps could be reordered, parallelized, or consolidated
- **Missing context** — a workflow assumption that doesn't hold (e.g., a file path changed, a tool was renamed)

Also look for:

- **New patterns** — a workflow that worked well but isn't captured in any skill
- **Trigger gaps** — the skill should have fired but didn't because the description lacks the right trigger words

## How to Propose

### 1. Identify Changes

For each skill that could be improved, prepare:
- **Skill name**
- **What happened** — one sentence describing the session moment
- **Proposed change** — the specific edit (added step, corrected path, clarified wording, etc.)

### 2. Present to User

Use `AskUserQuestion` with a summary:

> **Skill improvements from this session:**
>
> 1. **skill-name** — [what happened] → [proposed change]
> 2. **skill-name** — [what happened] → [proposed change]
>
> Apply these improvements?

Options:
- "Apply all"
- "Let me pick" — then present each individually for yes/no
- "Skip"

### 3. Apply

For each approved change:
1. Read the current skill file
2. Make the edit
3. Report: "Updated `skill-name/SKILL.md`: [one-line summary of change]"

## Rules

- Only propose changes grounded in something that actually happened in the session
- Prefer minimal, surgical edits over rewrites
- Never change a skill's `name` field in frontmatter
- If a skill file doesn't exist at the expected path, report it and move on
- If no improvements are identified, say nothing
- Cap at 5 improvements per session to keep wrap-up concise
