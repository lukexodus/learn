## Running the Dice Game to Demonstrate Dependent Variation


### Purpose and Conceptual Foundation

The dice game (also widely known as the "matchstick game" or a variant of Goldratt's classroom exercise from *The Goal*) is a hands-on simulation used to demonstrate two interacting statistical phenomena central to TOC: dependent events and statistical fluctuation. A concise refresher on the underlying principle: when a sequence of process steps depends on the output of the prior step (dependent events), and each step's actual output varies randomly around some average (statistical fluctuation), the combination of the two does not average out across the line — instead, delays accumulate and propagate downstream, while gains generally do not, producing system output well below what the average capacity of each individual step would suggest.

**Key Points**

- The exercise is designed to be experienced, not merely explained — participants running the simulation typically discover the counterintuitive output-degradation effect themselves, rather than being told about it in advance, which is part of its pedagogical value.
- The core lesson directly refutes a natural but incorrect intuition: that a line of resources each averaging, say, five units of output per turn will itself average five units of output — dependent variation causes the line's actual average throughput to fall below the average of its slowest individual station.

### Standard Setup

```mermaid
flowchart LR
    A[Station 1] --> B[Station 2]
    B --> C[Station 3]
    C --> D[Station 4]
    D --> E[Station 5]
    E --> F[Finished Output]
```

| Setup Element | Typical Configuration |
| --- | --- |
| Number of stations | Commonly 4–6, arranged in a strict sequential line, each representing a dependent process step |
| Random-variation mechanism | One six-sided die per station (or a shared die rolled once per station per round), representing that station's random capacity for the round |
| Physical flow unit | Matchsticks, tokens, beads, or poker chips, representing units of work-in-process moving from station to station |
| Inventory buffer per station | A bowl or designated space in front of each station holding WIP waiting to be processed |
| Facilitator role | Tracks and records each station's actual output per round and the finished-goods output at the end of the line |

**Key Points**

- Each round (turn), every station rolls its die, and that station may move up to that many units of work from its own input buffer to the next station's input buffer — but only if that many units are actually available to move (a station cannot process units it does not yet have, directly modeling the "dependent" part of dependent events).
- Because the very first station has no preceding buffer constraint (it draws from an assumed infinite input), its output in early rounds reflects its die roll directly, while every downstream station's actual output is capped by the minimum of its own die roll and the units available from the station before it.

### Why the Effect Occurs: Asymmetric Propagation

**Key Points**

- When an upstream station rolls low (produces less than average), the shortfall passes downstream immediately — the next station has nothing extra to process even if it rolls high that same round, so the "lost" output cannot be made up in that round.
- When an upstream station rolls high (produces more than average), the extra units simply accumulate as excess WIP in the buffer ahead of the next station — they are not lost, but they do not translate into extra finished-goods output unless a downstream station also happens to roll high in a subsequent round and has the accumulated buffer available to draw from.
- This asymmetry — shortfalls propagate immediately and permanently reduce that round's output, while surpluses merely convert into inventory rather than immediate extra output — is the specific mechanism by which dependent, variable steps in series produce a line average below the average of any individual station in isolation.

### Expected Observable Outcomes

| Observation | Explanation |
| --- | --- |
| Finished-goods output per round is consistently lower than the theoretical average of a single die (3.5 for a standard six-sided die) | Downstream stations are frequently capped by insufficient input from upstream, even when their own die roll is high |
| WIP accumulates progressively at stations partway down the line, particularly just before the line's weakest-performing station in that run | The station experiencing the lowest average rolls (or simply an unlucky run of low rolls) becomes a de facto constraint, backing up inventory behind it |
| Total finished output after a fixed number of rounds falls well short of (rounds × average die value) | Demonstrates cumulative loss from the propagation asymmetry described above, rather than the losses and gains canceling out as naive intuition would suggest |
| Variance in output increases as more stations are added to the line | More dependent steps means more opportunities for a shortfall to occur somewhere in the chain and propagate forward |

### Facilitation Guidance for Running the Exercise

**Key Points**

- Run the simulation for a fixed number of rounds (commonly 15–20) to generate enough data for participants to observe the pattern rather than dismiss early results as random noise.
- Have the facilitator record and display, after each round, both the finished-goods output for that round and the current WIP level at each station, making the buildup pattern visible in real time rather than only calculable after the fact.
- Following the simulation, guide participants to calculate what the naive expected output would have been (rounds × average die value) versus the actual observed output, quantifying the gap directly rather than leaving the lesson purely qualitative.
- Introduce a variant round partway through by artificially inflating one station's capacity (e.g., allowing that station to move double its die roll) to demonstrate that adding capacity anywhere except the actual constraint does not proportionally increase finished output — a direct experiential bridge to the Five Focusing Steps' emphasis on identifying and exploiting the true constraint rather than adding capacity indiscriminately.

### Extension: Introducing a Buffer

A common follow-on variant introduces a deliberately sized buffer of pre-existing WIP in front of one station (commonly the last station, representing a shipping buffer, or a station identified as the likely constraint) at the start of the simulation, then re-runs the exercise to observe the effect on finished-goods output variability.

| Variant Condition | Typical Observed Effect |
| --- | --- |
| No buffer (baseline run) | Finished output highly variable round-to-round; frequent zero-output rounds when upstream shortfalls reach the final station |
| Buffer introduced before the last station | Finished output variability reduced, since the buffer absorbs upstream shortfalls before they reach the final station, though the buffer itself can eventually be depleted if shortfalls persist |

**Key Points**

- This extension provides a direct, hands-on illustration of the purpose of a Shipping Buffer or Constraint Buffer in Drum-Buffer-Rope scheduling: absorbing upstream statistical fluctuation so it does not translate directly into output variability at the point that matters most (the constraint, or the customer-facing shipping date).

### Relationship to Core TOC Concepts

| Dice Game Observation | Corresponding TOC Concept |
| --- | --- |
| Line output falls below average of any single station | Dependent events combined with statistical fluctuation, the core mechanism underlying the need for buffers in any multi-step flow system |
| Adding capacity to a non-bottleneck station does not raise total output | Direct experiential demonstration of why only the constraint needs to be elevated (Five Focusing Steps, Step 4) |
| A buffer reduces output variability at the line's end | Experiential foundation for Constraint Buffers and Shipping Buffers in Drum-Buffer-Rope scheduling |
| WIP accumulates before the weakest-performing station | Direct illustration of how an unmanaged bottleneck generates excess inventory upstream of itself |

### Conclusion

The dice game provides an experiential, quantifiable demonstration that dependent process steps subject to random variation do not average out across a production line — shortfalls propagate downstream and permanently reduce that round's output, while surpluses merely accumulate as unused inventory — producing total system output measurably below the naive expectation based on each station's average capacity, and providing hands-on grounding for why buffers, the Five Focusing Steps, and constraint-focused capacity investment are structurally necessary rather than optional refinements to intuitive scheduling.

**Related Topics**

- Drum-Buffer-Rope scheduling mechanics and buffer types
- Common scheduling and buffer sizing mistakes
- The Five Focusing Steps: Identify, Exploit, Subordinate, Elevate, Repeat
- Statistical fluctuation and buffer management (green/yellow/red zones)
- The Goal and the Alex Rogo plant turnaround