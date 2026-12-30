---
name: verification-before-completion
description: Check whether a software change meets its acceptance criteria before reporting completion, preparing a pull request or assessing release readiness. Use when verification of completed work is needed.
---

# Verify the result

List the claims the final report needs to make. For each, pick the check that would fail if the claim were false. Match the strength of the claim to what the check can demonstrate.

| Claim | Useful evidence | Possible blind spot |
| --- | --- | --- |
| A regression is fixed | The original failing scenario now succeeds, and a regression test covers the symptom | The test bypasses the faulty path |
| The application builds | The project's build finishes successfully for the intended target | A type check alone omits packaging |
| The suite passes | The relevant suite completes with the expected tests and zero failures | Filters, skips or an empty test selection |
| A migration is compatible | Old and new readers work against a representative disposable database | An empty database misses real data shapes |
| A deployment change is ready for review | Rendered configuration, validation and a reviewed preview for the intended environment | A preview cannot prove live behavior |

Run checks against the final changes. Read exit codes, totals, warnings and skipped cases. If an expected failure never appeared, investigate the test's sensitivity. Use an isolated baseline when comparison is needed. Preserve the user's working tree.

Inspect the final diff for accidental changes and temporary artifacts. After any correction rerun the affected checks. List what ran, what passed or failed, and the exact gap if an environment or dependency was unavailable. Leave deployment and publication to a separate explicit request.
