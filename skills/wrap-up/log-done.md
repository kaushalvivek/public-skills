# Log Done

Record significant work from the session to a daily to-do file.

## When to Log

**Log** if: code was written, bugs were fixed, features added, significant refactoring, deployments, meaningful configuration changes, OR the work directly completed a planned task

**Skip** if: pure Q&A, exploration without output, trivial one-line fixes, reading/researching only, failed attempts with no result

If skipping, inform the user: "Skipping log — no significant changes to record."

## How to Log

### 1. Find the To-Do File

Read the user's config from `~/.claude/wrap-up-config.md` to find the to-do file path. Replace `YYYY-MM-DD` with today's date. If no config exists, ask the user where to log.

### 2. Generate a One-Liner

Write a concise summary (one line) of what was done. Focus on outcomes, not process.

- If working in a project directory, prefix with project name (use git repo name or directory name)
- Good: "wisdom-api: added retry logic for failed KG queries"
- Good: "enterpret-webapp: fixed timezone bug in date picker"
- Bad: "Discussed options, researched approaches, then implemented something"

### 3. Check Today's Focus

Look for a `# Focus` section in the to-do file. Focus contains high-level directions for the day (1-3 words each), not specific tasks.

If a Focus section exists, use `AskUserQuestion`:
- Single focus: "Did this work advance today's focus: **[direction]**?"
- Multiple directions: "Did this work advance any focus direction?" (list them)
- Options: "Yes", "No"
- If Focus section doesn't exist or is empty, skip this step

### 4. Append to To-Do

Add the line under a `# Done` section in the to-do file:
- Mark it if the user confirmed it advanced their focus (e.g., with a `^` suffix or whatever convention the user prefers)

If the to-do file doesn't exist for today, create it with `# Focus` (empty) and `# Done` sections.

## Rules

- Keep summaries under 80 characters when possible
- Use active voice: "Fixed bug" not "Bug was fixed"
- Describe what was done in plain language
- Only mark focus advancement when the work genuinely relates to it
