# Noteworthy Ideas

Evaluate the conversation for ideas worth spending more time on later.

## What to Look For

- Novel frameworks or mental models that emerged
- Counterintuitive findings that challenge common assumptions
- Hard-won lessons from debugging or problem-solving
- Reframes that changed how a problem was approached
- Technical insights that would help others facing similar problems

## Criteria

An idea qualifies if:

1. **Falsifiable thesis** — reasonable people could disagree
2. **Specific enough** — actionable, not abstract platitudes
3. **Earned through experience** — came from real work in this session, not theorizing

Bias toward not logging. Only capture genuinely noteworthy ideas.

## How to Capture

### 1. Confirm with User

Use `AskUserQuestion`:
- "I noticed a potentially noteworthy idea: **[one-sentence summary]**. Should I log it?"
- Options: "Yes, log it", "No, skip"

### 2. Create a Seed File

Read the user's config from `~/.claude/wrap-up-config.md` to find the ideas directory. If no config exists, ask the user where to save ideas.

Create a file at `{ideas-path}/{slug}/draft.md` (kebab-case, descriptive slug) with:

```markdown
# [Title as Falsifiable Thesis]

**Status:** Idea

---

## Core Insight

[2-3 sentences capturing the key idea]

---

## Source Material

[Quote or describe the specific moment/evidence from the session that sparked this]

---

## Why This Matters

[Stakes — what's the cost of getting this wrong?]

---

## Potential Angles

[2-4 possible directions for developing this idea]

---

## References

- [Link to related files from this session if any]
```

### 3. Inform User

"Logged idea: [title] → `{file-path}`"

## Rules

- If no ideas qualify, say nothing
- One idea per session is typical; multiple is rare
- The file is a seed, not a commitment — the user decides whether to develop it
