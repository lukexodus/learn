## Cause-Effect Reversal Detection

### Overview

**Cause-Effect Reversal** is a Categories of Legitimate Reservation (CLR) check used to test whether the claimed direction of a causal arrow in a Theory of Constraints logic tree is actually correct — that is, whether the entity labeled as the "cause" genuinely produces the entity labeled as the "effect," rather than the relationship running the other way, or in both directions simultaneously. This check is applied after Clarity, Entity Existence, and Causality Existence have already confirmed that both entities are real, clearly stated, and connected by some genuine mechanism; Cause-Effect Reversal specifically interrogates whether that mechanism has been correctly assigned a direction, since two genuinely connected entities can easily be mislabeled if directionality is assumed rather than tested.

### Key Points

- **Cause-Effect Reversal is distinct from Causality Existence.** Causality Existence asks whether a mechanism connects the two entities at all; Cause-Effect Reversal asks whether, given that a mechanism exists, it has been correctly assigned a direction rather than accidentally or carelessly reversed.
- **Reversed causal claims often "feel" just as plausible as the correctly directed version**, which is precisely why the error is easy to make and hard to catch without deliberately testing the opposite direction.
- **Some relationships are genuinely bidirectional or mutually reinforcing**, and treating them as strictly one-directional — in either direction — is itself a form of error the check should catch; a correctly resolved Cause-Effect Reversal check sometimes results in representing a relationship as a reinforcing loop rather than a single arrow.
- **The check is especially important for correlated pairs of entities where the underlying mechanism has not been carefully traced**, since correlation alone provides no information about which direction (if either) is causal.
- **Getting directionality wrong has direct consequences for intervention design**: if an organization intervenes on what it believes is the cause, but the relationship is actually reversed, the intervention will not produce the expected effect, and the true driver remains unaddressed.

### The Cause-Effect Reversal Test: A Practical Procedure

1. **State the causal claim as currently proposed**: "A causes B."
2. **Explicitly construct and consider the reversed claim**: "B causes A." Do not dismiss this alternative without deliberately examining it — the reversal test requires actively entertaining the opposite direction, not merely confirming the original direction feels right.
3. **Search for a plausible mechanism for the reversed claim.** Could B, as described, plausibly produce A through some identifiable process?
4. **Check the timeline.** Which entity was observed to occur or change first? A change in B that reliably precedes a change in A is evidence against "A causes B" and toward "B causes A," or at minimum suggests the relationship needs closer examination.
5. **Consider whether both directions hold simultaneously (a reinforcing loop).** Some pairs of entities genuinely influence each other in both directions — A intensifies B, and B in turn intensifies A — in which case the correct representation is not a single directional arrow but an explicit bidirectional or cyclical relationship.
6. **Select the direction (or bidirectional structure) supported by the strongest evidence and clearest mechanism**, and revise the tree accordingly.

### Common Patterns That Signal a Reversal Risk

- **Morale and performance pairs.** "Low morale causes poor performance" is a common but frequently reversed claim; in many documented organizational situations, a structural cause (an unreasonable workload, an unresolved policy constraint, chronic firefighting) produces poor performance, and the resulting frustration or repeated failure produces low morale — the reverse of the commonly assumed direction.
- **Trust and communication pairs.** "Poor communication causes low trust" and "low trust causes poor communication" are both plausible mechanisms; without examining which came first or what underlying condition might drive both, either direction risks being asserted without support.
- **Symptom and behavior pairs.** "Careless work causes defects" risks reversing a situation where a policy or measurement (e.g., a throughput-per-hour standard with no allowance for a newly added inspection step) causes workers to skip steps that look like carelessness but are actually a rational response to the measurement — the behavior is the effect of a policy, not an independent cause of the defect.
- **Financial and operational pairs.** "High inventory causes cash flow problems" and "cash flow problems cause reliance on high inventory buffers to avoid stockouts" can both be argued; the actual direction (or presence of a reinforcing loop) depends on the specific sequence of events in the system being examined.

### Illustrative Diagram: Testing for Reversal

```mermaid
flowchart TD
    CLAIM["Proposed claim:<br/>A causes B"]
    REV["Construct reversed claim:<br/>B causes A"]
    MECH{Does a plausible<br/>mechanism exist<br/>for the reversed claim?}
    TIME{Which entity's change<br/>reliably precedes<br/>the other's?}
    BOTH{Do both directions<br/>hold simultaneously?}
    KEEP[Keep original direction:<br/>A causes B]
    FLIP[Reverse the arrow:<br/>B causes A]
    LOOP[Represent as a<br/>reinforcing loop:<br/>A and B influence<br/>each other]

    CLAIM --> REV --> MECH
    MECH -- No plausible<br/>reversed mechanism --> KEEP
    MECH -- Yes, plausible --> TIME
    TIME -- A precedes B --> BOTH
    TIME -- B precedes A --> FLIP
    BOTH -- Yes, mutual<br/>reinforcement --> LOOP
    BOTH -- No, only<br/>one direction holds --> KEEP
    style FLIP fill:#f96,stroke:#333
    style LOOP fill:#ffd,stroke:#333
    style KEEP fill:#9cf,stroke:#333
```

### Example 1: Detecting and Correcting a Reversal

**Original claim in a Current Reality Tree**: "Employees are disengaged" → "Project deadlines are frequently missed."

**Reversal test applied**: the reversed claim, "project deadlines are frequently missed" → "employees are disengaged," is constructed and examined for a plausible mechanism. Investigation reveals that missed deadlines have historically stemmed from a scheduling policy that does not account for cross-team dependencies, causing repeated last-minute scrambles and unacknowledged overtime; over time, employees who experience this cycle repeatedly report feeling disengaged and unable to influence outcomes.

**Timeline check**: records show the scheduling policy and its associated pattern of missed deadlines predates the documented rise in disengagement survey scores by roughly a year, supporting the reversed direction.

**Corrected chain**: "Scheduling policy does not account for cross-team dependencies" → "deadlines are frequently missed despite individual effort" → "employees become disengaged after repeated cycles of unacknowledged strain and missed goals."

**Consequence of the correction**: an intervention aimed at "improving engagement" directly (e.g., recognition programs, team-building activities) would not address the actual driver under the corrected chain; the scheduling policy itself becomes the correct target for a Current Reality Tree's continued "why" analysis.

### Example 2: Identifying a Genuine Reinforcing Loop

**Original claim**: "Poor on-time delivery performance causes customers to place smaller, more frequent orders as a hedge."

**Reversal test applied**: the reversed claim, "customers placing smaller, more frequent orders causes poor on-time delivery performance," is also examined. A mechanism is found: smaller, more frequent orders increase the number of discrete setups and changeovers required at the constraint resource, consuming more constraint time per unit of Throughput and directly degrading schedule adherence.

**Timeline and mechanism check**: both directions show a plausible, currently active mechanism — poor delivery performance history drove initial order-splitting behavior, and the resulting increase in small, frequent orders now independently degrades constraint schedule performance further.

**Resolution**: rather than selecting one direction, the relationship is represented as a reinforcing loop: poor delivery performance → customers hedge with smaller, more frequent orders → increased constraint setup burden → further degraded delivery performance → reinforcing the customer hedging behavior. Recognizing this as a loop, rather than a single directional cause, correctly indicates that breaking the cycle likely requires an intervention that addresses both ends simultaneously (e.g., a reliability guarantee that gives customers confidence to consolidate orders, paired with a batch-sizing policy that reduces the constraint burden of smaller orders) rather than a single-point fix.

```mermaid
flowchart LR
    A[Poor on-time<br/>delivery performance]
    B[Customers place smaller,<br/>more frequent orders]
    C[Increased setup/changeover<br/>burden at constraint]

    A --> B --> C --> A
    style A fill:#f96,stroke:#333
    style B fill:#f96,stroke:#333
    style C fill:#f96,stroke:#333
```

### Relationship to Other Categories of Legitimate Reservation

| Category | Relationship to Cause-Effect Reversal |
| --- | --- |
| Clarity | Both entities must be unambiguous before directionality can be meaningfully tested |
| Entity Existence | Both entities must be independently verified real before testing which one causes the other |
| Causality Existence | A genuine mechanism must connect the two entities before asking whether that mechanism runs in the claimed direction |
| Cause Insufficiency / Additional Cause | Address completeness of the causal explanation; Cause-Effect Reversal addresses directionality specifically, and both types of check can apply to the same causal pair independently |
| Predicted Effect Existence | Once directionality is correctly established, this check derives further testable predictions consistent with the confirmed direction |

### Common Pitfalls in Applying the Cause-Effect Reversal Check

- **Skipping the check for relationships that feel intuitively obvious.** The most commonly reversed claims are exactly the ones that seem self-evidently directional (morale/performance, trust/communication), precisely because the assumed direction aligns with common intuition rather than because it has been tested against the alternative.
- **Constructing the reversed claim only superficially, without genuinely searching for its mechanism.** A cursory reversal test that quickly dismisses the opposite direction without real consideration provides false confidence rather than genuine validation.
- **Failing to consider a reinforcing-loop structure when both directions show genuine support.** Forcing a bidirectional relationship into a single directional arrow, in either direction, produces an incomplete model and can lead to an intervention that addresses only half of an actively reinforcing cycle.
- **Relying on correlation or co-occurrence alone to establish either direction.** As with Causality Existence generally, observing that two entities move together does not by itself indicate which one, if either, is driving the other — a specific mechanism and timeline examination are required for both the original and reversed claims.

### Next Steps

- Causality Existence: establishing that a genuine mechanism exists before testing its direction
- Cause Insufficiency and Additional Cause: completeness checks that can accompany a Cause-Effect Reversal review
- Predicted Effect Existence: generating further tests once directionality is confirmed
- Common diagnostic pitfalls in root cause analysis: how reversed causal claims distort a Current Reality Tree
- Building a Current Reality Tree: applying the full Categories of Legitimate Reservation in sequence
- Recognizing outdated policy constraints: cases where a policy is mistaken for a symptom rather than a driving cause, or vice versa