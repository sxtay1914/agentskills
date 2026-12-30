# LeetCode interview practice

Start from the learner's own problem, attempt or target topic. Use their preferred language when code matters. For a mock interview, let them drive. Keep hints on request and save feedback until the debrief unless the learner gets stuck and wants coaching.

## Skill map

Pick a few relevant rows for the session. Use the shared 0–5 scale. A learner can write correct code with a hint and still need practice finding the approach independently.

| Subskill | Evidence to look for |
| --- | --- |
| Problem framing | Restates the contract, clarifies duplicates, ordering and empty inputs, and works a tiny case |
| Baseline and complexity | Describes a correct exhaustive approach and pinpoints repeated work |
| Arrays, strings and hashing | Chooses what to store and explains when to update it |
| Two pointers and windows | States when moving a boundary preserves all possible answers |
| Stacks, queues and heaps | Gives the ordering rule and explains which entries can be discarded |
| Search and intervals | Justifies a monotone predicate or a merge rule, including equality at endpoints |
| Trees and graphs | Defines traversal state, cycle handling and when a node is finished |
| Recursion and dynamic programming | Defines a state, transition and base case, then checks the evaluation order |
| Implementation and communication | Explains the invariant, implements it, dry-runs an adversarial case and accounts for time and space |

## Coach a problem

1. If the learner has an attempt, use it. Ask for a prediction on the smallest input that separates their logic from the contract. Find the first line where observed state diverges from the prediction.
2. Otherwise start with an example and a correct baseline. Ask what part repeats. Let the learner propose a representation before naming the pattern.
3. Probe why an optimization is safe. A passing example alone cannot justify discarding a candidate. Ask for the invariant or a counterexample to a plausible alternative.
4. Have the learner implement the approach. Check the requested function signature and mutation rules. Trace a normal input and one edge case chosen to break the proposed invariant. Ask about time and auxiliary space separately.
5. Debrief with one demonstrated strength, the first breakdown, the largest hint used and a variation that changes one condition. Record whether the learner identified the approach independently.

## Original starter drill

For an open-ended diagnostic with no specified topic, problem or difficulty, label this as an original practice example, pose the question and wait.

> A status feed contains A, B, A, C, C, C. What is the length of the longest contiguous segment containing at most two distinct statuses?

Tutor notes, reveal progressively. The final four entries qualify. A segment of five contains three statuses. If the learner gets stuck, ask them to trace what happens at the first C. A useful counterexample to dropping the entire prefix is A, B, A, C, C. Later ask what information must survive when the leftmost A leaves but another A remains. For transfer, vary the number of allowed statuses or ask for the indices.

When the user wants a curated problem, select an appropriate entry from [LeetCode 75](https://leetcode.com/studyplan/leetcode-75/) or [Top Interview 150](https://leetcode.com/studyplan/top-interview-150/). Verify the problem and give a direct link without revealing the category during blind practice.
