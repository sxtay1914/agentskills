---
name: grilling
description: Stress-test a proposed engineering plan through an interview. Use when the user asks to be grilled, challenged on a design, or questioned about unresolved trade-offs.
---

# Challenge a proposal

Start with a one-sentence account of the intended outcome and the decision under discussion. Read relevant code, constraints and prior decisions to settle factual questions yourself.

Map which decisions depend on others. Ask first about the unresolved choice that would change the most downstream work. Group only questions that can be answered independently. For each, give a recommended answer, its cost and a concrete failure it would prevent. Wait for the user's answers before exploring dependent choices.

Test the design against a realistic counterexample. Pick a case that distinguishes the alternatives, such as a worker crashing after a write but before acknowledging a message. Ask who owns recovery and what the caller observes. Revisit an earlier choice if the answer contradicts it.

Stop when the important trade-offs are resolved or the user ends the interview. Summarize decisions, remaining assumptions and any experiment needed to settle them. Keep implementation separate unless it was requested.
