---
name: git-pr
description: Create well-structured pull requests with summary, changes, and test plan. Use when asked to create, prepare, or submit a pull request or PR.
---

# Git PR Workflow

## Steps

1. **Review changes** — run `git diff main...HEAD` (or appropriate base branch) to see all changes. Run `git log main..HEAD --oneline` for commit history.

2. **Analyze scope** — look at ALL commits, not just the latest. Understand the full picture of what changed and why.

3. **Draft PR title** — concise, descriptive. Follow conventional format if the project uses it: `type(scope): description`.

4. **Draft PR body** using this structure:

```markdown
## Summary
1-3 bullet points explaining WHAT changed and WHY.

## Changes
- List of specific changes grouped by area
- Include file paths for significant changes

## Test Plan
- [ ] How to verify this works
- [ ] Edge cases considered
- [ ] What was manually tested
```

5. **Create the PR** — use `gh pr create --title "..." --body "$(cat <<'EOF' ... EOF)"` with HEREDOC for proper formatting.

6. **Verify** — run `gh pr view` to confirm the PR was created correctly.

## Guidelines

- Never create a PR with uncommitted changes. Commit first.
- If the diff is large, call out the most important changes in the summary.
- Link related issues using `Fixes #123` or `Relates to #456` in the body.
- Request reviewers if the user specifies them: `gh pr create --reviewer user1,user2`.
