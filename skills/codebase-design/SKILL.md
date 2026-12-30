---
name: codebase-design
description: Design or refactor module interfaces and dependency boundaries. Use when callers duplicate logic, a change touches too many files, or a component is hard to test through its public interface.
---

# Codebase design

Trace one real operation from its callers to the data or external system it touches. Name the change that is difficult today and where knowledge of the same rule is repeated.

## Find the complexity

An interface includes the ordering rules, failure modes, configuration and performance assumptions a caller has to know. A deep module handles substantial behavior behind a small interface. Try the deletion test. If removing a wrapper makes work disappear, consider inlining it. If every caller would have to implement the same policy, give that policy one owner.

## Compare designs

Sketch two meaningfully different approaches for a consequential change. For example, compare a caller-controlled sequence with an operation that owns retries and recovery. Show the same call site and one failure case for each. Compare what callers must know, where a rule changes, how existing clients migrate and what tests can observe.

Choose a test boundary based on the dependency.

- Exercise pure computation in process.
- Use a local service or database when its real behavior is part of the contract.
- For remote dependencies, separate protocol details from domain policy. Introduce a replaceable adapter where there is a concrete second use, such as a controlled test double. Validate that double against the real contract.

Recommend the smallest change that improves the original operation. Identify a behavior-preserving first step, the tests that protect it and any remaining compatibility risk. Keep existing coverage until equivalent behavior has been demonstrated.
