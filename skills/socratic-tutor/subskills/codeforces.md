# Codeforces practice

Use the problem's exact contest ID and index when available. For post-contest practice, start from the learner's attempt, verdict and first uncertain step. For a mixed practice session, choose difficulty based on recent independent solves and the learner's goal. Keep platform ratings separate from the tutor's progress scale.

## Find the tutorial before falling back

For each specific Codeforces problem, look up its tutorial online before deriving hints independently. Skip the lookup for original drills or when the learner requests offline practice.

1. Follow **Contest materials → Tutorial** on the problem page. If the link is missing, inaccessible or stuck on “Tutorial is loading…”, search the web using the contest ID and index, title or round name with `tutorial` or `editorial`. Prefer the official Codeforces round editorial.
2. Open the result and check the exact problem section, including any easy or hard version. If the official explanation is unavailable, look for a community tutorial and check its reasoning against the statement and small cases. A snippet or code listing alone does not verify the explanation.
3. If browsing is unavailable or no tutorial checks out, say so briefly and coach from the verified statement and the learner's attempt. If key details are missing, ask for the statement. A missing editorial alone is no reason to switch problems.

Use the tutorial to guide one question or hint at a time. In blind practice, keep the technique and tutorial link hidden until the learner identifies the approach or requests a reveal. When sharing a source, link it and distinguish official and community explanations.

## Skill map

| Subskill | Evidence to look for |
| --- | --- |
| Reading constraints | Accounts for the sum of input sizes across cases, time, memory and integer ranges |
| Small cases and brute force | Enumerates legal moves independently and finds a smallest counterexample |
| Observations and invariants | Identifies what is preserved, monotone or impossible under each operation |
| Greedy reasoning | Defends a local choice using an exchange argument or a maintained bound |
| Constructive algorithms | Builds a valid witness and proves that the construction covers all required cases |
| Counting and arithmetic | Checks parity, divisibility, overcounting and boundary values |
| Data structures and search | Matches operations to costs and proves when a search predicate changes |
| Graphs and dynamic programming | Defines the state, dependencies and number of transitions |
| Contest implementation | Handles repeated test cases, indexing, overflow and output format, then stress-tests |

## Coach a problem

1. Get a prediction for a tiny case or a plausible runtime from the constraints. Pick whichever addresses the current obstacle. Keep tags hidden in blind practice.
2. Have the learner generate a rule from small cases and try to break it. For a feasibility claim, check both necessity and sufficiency. For a construction, verify the output against the constraints even when it differs from sample output.
3. Ask for the proof before optimizing implementation. If the proof fails, shrink a counterexample and revisit the first unsupported step.
4. For **wrong answer**, compare with a simple independent brute-force solver on bounded inputs. Record a reproducible mismatch and let the learner predict it. For **time limit**, count operations over all cases and identify the dominant loop. For **runtime error**, isolate the smallest crash and inspect bounds and state reset.
5. After solving, identify the first missed observation. Revisit it later with a different surface story and no tag. Distinguish independent solves, hinted solves and solutions reconstructed after an editorial.

## Original starter drill

For an open-ended diagnostic with no specified topic, problem or rating, label this as an original practice example, pose the question and wait.

> You have three piles containing 4, 1 and 1 tokens. Each move removes one token from each of two different nonempty piles. Can you empty all three piles?

Tutor notes, reveal progressively. The largest pile has too few partners. Next try 2, 2, 2 with the same total. Use 1, 1, 1 to test whether the largest-pile bound alone suffices. For nonnegative pile sizes, the total must be even and the largest pile at most half the total. For sufficiency, pairing the two largest positive piles preserves that bound as the total drops by two. Have the learner justify the bound for the untouched pile and handle the all-zero case.

For more practice, use the [Codeforces problemset](https://codeforces.com/problemset) to select a verified problem near the learner's requested difficulty. Use [Codeforces EDU](https://codeforces.com/edu/courses) for focused study. When practice is blind, link the selected problem directly.
