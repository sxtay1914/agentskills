---
name: writing-plans
description: Turn agreed requirements or a specification into a sequenced implementation plan with file paths, dependencies and verification steps. Use when the requested deliverable is a plan or task breakdown.
---

# Write an implementation plan

Read the requirements alongside the current implementation, nearby tests and build configuration. State the outcome, scope and constraints. Distinguish settled decisions from assumptions. Mark a missing decision as blocking only the tasks that depend on it.

## Sequence the work

Identify which files own the behavior and where callers depend on it. Fit the plan to that structure. Start with a small end-to-end result someone can demonstrate. Each subsequent task should deliver a distinct, independently checkable change. Fold setup into the first task that needs it.

For each task include the following.

- **Outcome and prerequisites.** State what will work and which earlier tasks genuinely block it.
- **Files and contracts.** Give actual paths or clearly label proposed paths. Name the interfaces, data shapes, units and errors the next task relies on.
- **Check.** Describe a failing example, the smallest implementation step and the test command with its expected result. Use commands from this repository. Mark anything inferred.

For breaking changes, plan how old and new versions coexist. For example, add the compatible schema first, migrate consumers in batches, verify old usage has stopped and remove the old field last. Include a rollback point before irreversible work.

## Review the plan

Map every acceptance criterion to a check. Look for failure cases that cross task boundaries such as a partial migration or a retry after a timeout. Resolve inconsistent names and circular dependencies. Specify the final integration check.

Deliver the plan in the requested format, using the conversation by default. A planning request ends with the plan. If implementation was also requested, continue with the first unblocked task.
