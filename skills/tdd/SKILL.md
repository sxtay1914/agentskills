---
name: tdd
description: Implement features or fixes with test-driven development. Use for test-first coding, red-green-refactor cycles, or integration tests for a new behavior.
---

# Test-driven development

Identify the caller-visible behavior and the smallest public interface that exercises it. Read nearby tests for setup conventions and the actual test command. When multiple layers are plausible, explain what the chosen layer covers and what it misses. Resolve ambiguity in the expected behavior before encoding it.

## One behavior per cycle

1. **Red.** Write a focused example with an expected result derived from a requirement or independently worked example. Run it. Confirm it fails for the intended reason. Fix unrelated setup errors first. If the test already passes, check whether the behavior exists or the assertion misses it.
2. **Green.** Make the smallest change that satisfies this example. Rerun the same test and check nearby behavior. Keep additional scenarios for their own cycles.
3. **Refactor.** While the relevant tests pass, simplify duplication or clarify the interface if useful. Rerun those tests after the change.

Add the next example based on the remaining risk. For a retryable write, test the first successful request, then a repeated request with the same key, then a conflicting payload if the contract covers it.

## Keep the signal meaningful

Prefer outcomes a caller can observe. For examples of tests that survive refactors, see [tests.md](tests.md). Choose test doubles at external boundaries using [mocking.md](mocking.md). Check their responses against a real contract, including failures. Run a real local dependency when its semantics matter, such as transaction isolation.

Finish with the relevant wider suite. Report the observed failure, the passing check and any scenario still untested.
