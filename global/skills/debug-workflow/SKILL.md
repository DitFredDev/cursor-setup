---
name: debug-workflow
description: Systematic debugging workflow for finding and fixing bugs. Use when encountering errors, unexpected behavior, test failures, or when asked to debug.
---

# Systematic Debugging

## Process

1. **Reproduce** — get the exact error. Run the failing command, test, or scenario. Capture the full error message and stack trace.

2. **Read the error** — don't skip this. Read the actual error message carefully. It often points directly to the problem (file, line, type mismatch, missing import).

3. **Locate the source** — read the relevant source files. Follow the stack trace from top to bottom. Identify which layer the bug lives in.

4. **Form a hypothesis** — based on the error and code, hypothesize what's wrong. State it clearly before making changes.

5. **Verify the hypothesis** — read upstream and downstream code to confirm. Check: is the data what you expect at each step? Are types correct? Are arguments in the right order?

6. **Fix the root cause** — fix the underlying issue, not the symptom. If a function returns `null` unexpectedly, fix why it returns `null`, don't just add a null check at the call site.

7. **Verify the fix** — run the originally failing test/command. Confirm it passes. Run related tests to check for regressions.

## Anti-patterns to Avoid

- Don't guess-and-check by making random changes.
- Don't add defensive code (try/catch, null checks) without understanding why it's needed.
- Don't fix the error message without fixing the cause.
- Don't skip step 7 — always verify.
- Don't change multiple things at once. One change, one test cycle.
