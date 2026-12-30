---
name: domain-modeling
description: Clarify business concepts, define domain vocabulary and document consequential design decisions. Use for ambiguous domain terms, bounded contexts, a project glossary or an architecture decision record (ADR).
---

# Domain modeling

Locate the relevant glossary, decision records and code. If the project has a `GLOSSARY-MAP.md`, use it to find the context that owns each term. The same word can legitimately mean different things to billing and fulfillment.

## Test the meaning

- Find a concrete scenario where two plausible definitions lead to different behavior. Can one order have several shipments? Can a refund cover part of a payment? Use the answer to distinguish entities, states and invariants.
- Compare the model with the project's types, examples and tests. Separate current behavior from the proposed rule. Surface contradictions before treating the rule as settled.
- Give each concept one preferred name within its context. Qualify an overloaded noun with its owner when useful, such as payment status and shipment status.

## Capture the result

For a discussion, return the proposed definitions and any open question. For a documentation task, follow the project's existing structure. If no format exists, use [GLOSSARY-FORMAT.md](GLOSSARY-FORMAT.md) for domain terms and [ADR-FORMAT.md](ADR-FORMAT.md) for decisions.

Keep implementation details out of glossary entries. Suggest an ADR when reversing the choice would be costly, the rationale would surprise a future reader and there was a real alternative. Preserve earlier decisions when a new one supersedes them.
