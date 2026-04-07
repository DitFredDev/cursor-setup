---
name: refactor-safe
description: Safely refactor code with test coverage verification. Use when restructuring, renaming, extracting, or reorganizing code.
---

# Safe Refactoring

## Golden Rule

Never mix behavior changes with refactors. A refactoring commit should produce identical behavior with better structure.

## Process

1. **Run tests first** — confirm all tests pass before you start. This is your safety net.

2. **Plan the refactor** — identify what you're changing and why. Common refactors:
   - Extract function/method (reduce duplication or complexity)
   - Rename for clarity
   - Move to better location (colocate related code)
   - Simplify conditionals (reduce nesting)
   - Replace inheritance with composition

3. **Make incremental changes** — one refactoring step at a time. After each step:
   - Run tests
   - Verify they pass
   - Commit if they do

4. **Verify no behavior change** — after all refactoring:
   - All original tests still pass
   - No new behavior was introduced
   - No removed behavior unless intentional and documented

## Guidelines

- If tests don't exist for the code being refactored, write them first (in a separate commit).
- If you discover a bug during refactoring, fix it in a separate commit with its own test.
- Use IDE/tool rename features when available for cross-file renames.
- Update imports and re-exports. Don't leave broken references.
- If the refactor is large, break it into reviewable chunks.
