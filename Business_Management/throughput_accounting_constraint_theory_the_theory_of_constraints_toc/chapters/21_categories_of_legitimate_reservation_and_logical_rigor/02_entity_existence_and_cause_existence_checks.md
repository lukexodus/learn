## Entity Existence and Cause Existence Checks

### Overview

**Entity Existence** and **Causality Existence** are two closely related but distinct Categories of Legitimate Reservation (CLR) used to validate the logic diagrams built throughout the Theory of Constraints Thinking Processes — the Current Reality Tree, Evaporating Cloud, and Future Reality Tree. Entity Existence asks whether a claimed fact, condition, or statement is actually true and real, independent of any causal relationship it may be part of. Causality Existence asks a separate question: granting that a claimed cause and a claimed effect both exist, does the cause actually produce the effect through a genuine, identifiable mechanism? Together, these two checks form the second and third layers of scrutiny applied to any logic tree, immediately following the **Clarity** check that ensures the statement is unambiguous enough to evaluate in the first place.

### Key Points

- **Entity Existence tests the entity in isolation; Causality Existence tests the connection between two entities.** A single arrow in a tree can fail on either check independently — the individual entities can both be real and true, while the claimed causal link between them is spurious, or an entity itself can be false regardless of what it is claimed to cause.
- **Entity Existence failures are often the easiest to detect but the most consequential when missed**, since building extensive causal reasoning on top of a false foundational fact wastes the entire branch of the tree.
- **Causality Existence requires an articulable mechanism, not merely plausibility or correlation.** A causal claim passes this check only when the reviewer can state, in concrete terms, how the cause produces the effect — not simply that the two tend to occur together or that the connection "makes sense" intuitively.
- **Both checks depend on Clarity being satisfied first.** An ambiguous entity cannot be meaningfully tested for existence, and an ambiguous causal claim cannot be meaningfully tested for a genuine mechanism.
- **These checks are applied by people close to the system being analyzed**, not by the tree's author in isolation, since verifying whether something actually exists or actually causes something else typically requires direct familiarity with the operational reality being described.

### Entity Existence: Definition and Application

**Entity Existence** asks: is the stated condition, fact, or claim actually true, as described? This check applies to any node in a logic tree — a UDE, an intermediate cause, a Desirable Effect, an obstacle in a Prerequisite Tree — testing it purely on its own merits, without reference to what it is connected to.

#### Common Entity Existence Failures

- **The stated condition does not actually hold under current examination.** A UDE such as "customer complaints about delivery have increased" fails Entity Existence if the actual data shows complaints have been flat or declining — the statement, however clearly worded, is simply false.
- **The entity was true in the past but is stated as a current condition.** An outdated fact carried forward into a current diagnosis (e.g., referencing a staffing shortage that has since been resolved) fails Entity Existence for the present-tense claim, even if it was once accurate.
- **The entity conflates a belief or assumption with an observed fact.** "Customers prefer competitor products" stated as an entity, without underlying evidence, may actually be an assumption rather than a verified condition — Entity Existence asks specifically whether this has been confirmed as real, not merely believed.
- **The entity is true only for a narrow, unrepresentative subset of cases**, and is being generalized as if it applied broadly — a form of existence failure at the stated scope, even though a narrower version of the same statement might pass.

#### The Entity Existence Test: A Practical Procedure

1. State the entity as a specific, clear claim (Clarity must already be satisfied).
2. Ask: can this be verified against actual data, observation, or a credible, current source?
3. Check the timeframe: is this claimed to be true now, and is the evidence current?
4. Check the scope: is the claim generalized beyond what the evidence actually supports?
5. If verification is not possible or the claim fails any of these checks, the entity does not pass and should be revised, narrowed, or removed from the tree.

### Causality Existence: Definition and Application

**Causality Existence** asks: granting that both the cause and the effect are real (having passed their own Entity Existence checks), does the cause actually produce the effect through a genuine mechanism? This check is specifically about the arrow connecting two entities, not about either entity individually.

#### Common Causality Existence Failures

- **Correlation mistaken for causation.** Two conditions that tend to occur together are connected with a causal arrow without any stated mechanism explaining why one would produce the other — they may instead share a common upstream cause (a confound) neither of which causes the other directly.
- **An intuitively plausible but mechanistically unspecified connection.** "Low morale" → "poor quality" sounds reasonable but, without a stated mechanism (e.g., specifically how morale translates into a specific quality-affecting behavior), the causal claim cannot be tested or falsified.
- **A connection that held under past conditions but no longer applies.** A mechanism that was once valid — a specific process step, technology limitation, or market condition that has since changed — may no longer produce the claimed effect, even though the historical association is well documented.
- **Overgeneralized mechanism.** A cause that produces an effect only under specific conditions is stated as if it produces the effect universally, without qualifying the conditions under which the mechanism actually operates.

#### The Causality Existence Test: A Practical Procedure

1. State the causal claim as an explicit "if-then" sentence (Clarity must already be satisfied, and both entities must independently pass Entity Existence).
2. Ask: can a specific mechanism be articulated — a concrete, step-by-step explanation of how the cause produces the effect?
3. Ask: is this mechanism currently operating, or could it have applied in the past but no longer holds under current conditions?
4. Check for confounding: could a separate, unstated factor be producing both the "cause" and the "effect" independently, without one actually causing the other?
5. If no specific mechanism can be stated, or if a plausible confound is identified, the causal claim does not pass and should be revised or the arrow removed.

### Illustrative Diagram: Sequencing Entity Existence and Causality Existence

```mermaid
flowchart TD
    ARROW["Proposed causal claim:<br/>Cause A leads to Effect B"]
    CLARITY{Passes Clarity<br/>check?}
    EE_A{Entity A<br/>passes Existence<br/>check?}
    EE_B{Entity B<br/>passes Existence<br/>check?}
    CE{Passes Causality<br/>Existence check:<br/>genuine mechanism<br/>articulated?}
    VALID[Causal link accepted;<br/>proceed to further<br/>CLR checks]
    INVALID[Revise or remove<br/>the entity/arrow]

    ARROW --> CLARITY
    CLARITY -- No --> INVALID
    CLARITY -- Yes --> EE_A
    EE_A -- No --> INVALID
    EE_A -- Yes --> EE_B
    EE_B -- No --> INVALID
    EE_B -- Yes --> CE
    CE -- No --> INVALID
    CE -- Yes --> VALID
    style VALID fill:#9cf,stroke:#333
    style INVALID fill:#f96,stroke:#333
```

### Example: Applying Both Checks to a Proposed Causal Chain

**Proposed chain**: "The new inventory software was implemented" → "Warehouse pick errors have decreased."

**Entity Existence check on "the new inventory software was implemented"**: verified — implementation records confirm rollout completed on a specific date. Passes.

**Entity Existence check on "warehouse pick errors have decreased"**: verified against error-tracking data showing a measurable decline over the relevant period. Passes.

**Causality Existence check on the connecting arrow**: at this point, both entities are independently confirmed real, but the causal claim itself requires a mechanism. Investigation reveals the software rollout coincided with a separately implemented staff training program launched the same month. Without isolating these two changes, the claim that the software specifically (rather than the training, or both together) caused the error reduction cannot be confirmed — a plausible confound exists.

**Resolution**: the arrow does not pass Causality Existence as stated. The chain must either be revised to reflect both contributing factors explicitly ("the combination of the new software and the concurrent training program reduced pick errors, though their individual contributions have not been isolated"), or further investigation (e.g., comparing error rates at a location that received only one of the two changes) is needed before a single-cause claim can be accepted.

### Example: An Entity Existence Failure Caught Early

**Proposed UDE**: "Our top customers are switching to competitors due to slow delivery."

**Entity Existence check**: sales records are reviewed and show that the company's top ten customers by revenue have maintained or increased order volume over the past year; only a smaller group of mid-tier customers has shown reduced ordering, and exit interviews cite pricing, not delivery speed, as the primary factor for those who did leave.

**Result**: the entity fails Entity Existence as stated — it is not true that top customers are switching, and the stated reason (slow delivery) is not supported by the available evidence for the customers who did leave. Catching this early prevents an entire branch of a Current Reality Tree from being built on a foundation that does not hold, which would have misdirected the diagnostic effort toward a delivery-speed problem rather than the actual pricing-related issue.

### Relationship to Other Categories of Legitimate Reservation

| Category | Relationship to Entity/Causality Existence |
| --- | --- |
| Clarity | Must be satisfied first — an unclear statement cannot be tested for existence or causal mechanism |
| Cause Insufficiency | Assumes the causal link has already passed Causality Existence; then asks whether the cause alone is enough, or an additional condition is also required |
| Additional Cause | Assumes the effect is real (Entity Existence passed); then asks whether other causes, beyond the one stated, could independently produce it |
| Cause-Effect Reversal | Assumes both entities pass Entity Existence; then asks whether the claimed direction of the causal arrow is correct |
| Predicted Effect Existence | Uses a causal claim that has passed Causality Existence to derive further testable predictions, which are then themselves checked for Entity Existence |

### Common Pitfalls in Applying These Checks

- **Confirming Causality Existence based on plausibility alone, without demanding a stated mechanism.** A causal claim that "sounds right" to reviewers familiar with the domain can still fail this check if no one can actually articulate the specific process by which the cause produces the effect.
- **Skipping Entity Existence for statements that "everyone knows" are true.** Widely assumed facts within an organization sometimes turn out, on actual verification, to be outdated or only partially true — the check exists specifically to catch cases where consensus has outpaced evidence.
- **Treating correlation identified in data as sufficient for Causality Existence.** Statistical association between two variables does not, by itself, establish a mechanism; the check requires an articulated causal pathway, not merely co-occurrence.
- **Applying these checks only to contested entities while assuming uncontested ones are automatically valid.** An entity that no one in the room objects to can still fail Entity Existence if it has simply gone unexamined rather than genuinely verified — silence is not the same as confirmation.

### Next Steps

- Clarity as a logic checking category: the prerequisite check to Entity and Causality Existence
- Cause Insufficiency and Additional Cause: detecting incomplete causal claims
- Cause-Effect Reversal: testing directionality once causality is established
- Predicted Effect Existence: generating and testing further consequences of a validated cause
- Common diagnostic pitfalls in root cause analysis: how existence failures propagate through a tree
- Building a Current Reality Tree: applying the full Categories of Legitimate Reservation in sequence