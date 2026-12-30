---
name: technical-research
description: Investigate an engineering decision using source code, official specifications, and versioned documentation. Use when comparing technologies, checking compatibility, or gathering evidence for a technical choice.
---

# Technical research

Identify the decision, the alternatives and what evidence would change the recommendation. Check manifests, lockfiles, deployment targets and configuration for constraints before looking up external material.

1. Turn each disputed assumption into a question that a primary source or a small experiment can resolve. For example, does the installed client retry a timed-out write by default?
2. Match sources to the relevant version. Prefer an implementation or executable test for actual behavior, a specification for guarantees and release notes for changes. Open each source you cite. Keep private project details out of external searches.
3. Compare alternatives under the same conditions. Record the version, workload and units for measurements. Separate measured results from vendor claims. If evidence conflicts, narrow the claim or demonstrate the difference with a reproducible local check.
4. Lead with the recommendation and the condition that would reverse it. Link evidence beside each major claim, including local paths for repository facts. Name unresolved risks and the cheapest next check.

For a requested research note, use the project's documentation conventions. Otherwise return the findings in the conversation. If a source is inaccessible, identify the specific conclusion that remains unverified.
