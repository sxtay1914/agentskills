---
name: prototype
description: Build a small disposable demonstration to test a design question about behavior, state transitions, an API or a user interface. Use for an explicitly requested prototype, spike or proof of concept.
---

# Prototype a decision

State the question and the observation that would distinguish the options. Pick a single representative scenario plus the edge case most likely to disprove the design.

## Choose the smallest useful demonstration

- **Logic or API.** Isolate the transition or operation from the driver. Provide repeatable inputs, show the before and after state and make reset easy. A small command-line harness works for a developer. A self-contained page with labeled actions works when someone needs to explore the state by hand.
- **Interface.** Hold the sample data and task constant. When comparing alternatives, vary the layout or interaction that matters and make it easy to switch while preserving the input. Include the awkward state, such as a partly failed batch.

Use synthetic data and in-memory state by default. If persistence is the question, use an isolated disposable store. Keep the prototype easy to locate and out of production paths. Stub live writes.

Run the demonstration from a clean state. Give the exact launch command or file, what to try, what you observed and what the demo cannot prove. Record the design decision separately from the temporary code. Promoting it, publishing it or changing production behavior requires a corresponding request.
