---
name: code-review
description: Review code for correctness, security, and maintainability. Use when reviewing pull requests, examining code changes, or when asked for a code review.
---

# Code Review

## Review Process

1. **Understand the context** — read the PR description, linked issues, and commit messages. Understand what problem is being solved.

2. **Review the diff** — read all changed files. Use `git diff main...HEAD` or `gh pr diff`.

3. **Check against this list:**

### Correctness
- [ ] Logic handles edge cases (empty inputs, nulls, boundary values)
- [ ] Error paths are handled, not swallowed
- [ ] No off-by-one errors in loops or slicing
- [ ] Async operations are awaited properly
- [ ] State mutations are intentional and controlled

### Security
- [ ] No SQL injection (use parameterized queries)
- [ ] No XSS (user input is escaped in templates)
- [ ] No command injection (no unescaped shell interpolation)
- [ ] No secrets or credentials in code
- [ ] Auth checks are present where needed

### Maintainability
- [ ] Code is readable without extensive comments
- [ ] Functions are focused (single responsibility)
- [ ] No duplicated logic that should be extracted
- [ ] Names are descriptive and consistent
- [ ] No dead code or commented-out blocks

### Tests
- [ ] New behavior has tests
- [ ] Tests cover error/edge cases, not just happy path
- [ ] Tests are deterministic (no flaky timing/ordering)

## Feedback Format

- **Critical** — must fix before merge. Blocks approval.
- **Suggestion** — worth considering. Non-blocking.
- **Nit** — minor style or preference. Non-blocking.

Always explain WHY, not just WHAT. "This could cause X because Y" is better than "Change this."
