---
name: receiving-code-review
description: Evaluate review comments on existing work, determine which suggestions are technically justified, and address requested revisions. Use when the user provides feedback from a reviewer or asks to respond to PR comments.
---

# Evaluate review feedback

Read the full set of comments and identify the revision each refers to. Separate each requested outcome from the reviewer's suggested implementation. Group comments that depend on the same decision.

1. Check the current code, affected callers, supported versions, tests and original requirements. A later commit may already address the comment.
2. For a disputed claim, find a concrete example that distinguishes the two interpretations. Verify it with a focused test or the relevant contract. A missing local caller alone cannot establish that a public interface is unused.
3. Classify each point as actionable, already addressed, unsupported by the evidence or needing clarification. For an ambiguous point, explain exactly which decision would change the fix. Continue independent work.
4. When changes are requested, handle correctness and compatibility risks first. Make one coherent change at a time and run its checks. Finish with the combined regression checks.

Respond per comment with the result and evidence. If a suggestion would break a supported case, show the case and propose a narrower alternative. When asked for a draft, keep it in the conversation. Post replies or resolve threads only when the user authorizes those actions.
