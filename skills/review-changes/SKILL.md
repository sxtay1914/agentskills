---
name: review-changes
description: Review a working tree, branch, commit range or pull request against requirements and repository conventions. Use to find regressions and actionable issues in a diff.
---

# Review changes

## Establish the scope

Honor the requested base and head. Verify refs before diffing. For a branch review, use `git diff <base>...<head>` and inspect the corresponding commits. For local changes, check `git status --short`, `git diff`, `git diff --cached` and relevant untracked source files. For an initial commit, inspect added files directly. Keep unrelated local edits out of a committed PR review.

Read the changed code in context. Locate affected callers, tests, documented rules and any supplied spec. If the target is ambiguous, resolve it before reviewing. If no spec is available, identify the behaviors you can check and state the limitation.

## Make two passes

1. **Behavior and requirements.** Trace a realistic input through the change and compare it with the previous contract. Check the important failure path, such as concurrent writers, partial failure, a stale client or a missing configuration value. Look for unfulfilled requirements and unintended changes.
2. **Repository conventions and maintainability.** Check documented standards and existing patterns. Look for duplicated policy, hidden dependencies and missing regression coverage. Distinguish a demonstrable risk from a stylistic preference. Cite the applicable project rule for standards findings.

Verify suspected problems against surrounding code or a focused test. Drop a finding if the caller enforces the missing invariant. Avoid repeating automated style warnings.

Lead with findings ordered by impact. For each, give a path and line, the triggering condition, the consequence and a focused remedy or test. Label the relevant pass. If no actionable issues remain, say so and identify any unverified behavior. Keep a review read-only unless fixes or publication were requested.
