## Predicted Effect Existence Verification

### Overview

**Predicted Effect Existence** is a Categories of Legitimate Reservation (CLR) check used to validate a causal claim by deriving additional, previously unlisted effects that the claimed cause should also produce if it is genuinely correct — and then checking whether those additional effects are actually observed. Where the other CLR checks test a causal claim by scrutinizing its internal structure (Clarity, Entity Existence, Causality Existence, Cause Insufficiency, Additional Cause, Cause-Effect Reversal), Predicted Effect Existence tests it from the outside: if this cause really operates the way the tree claims, what else, beyond the single effect already listed, would we expect to see happening in the system? Finding those predicted effects present in reality substantially strengthens confidence in the causal claim; failing to find them — or finding evidence that directly contradicts them — is a strong signal that the claim is incomplete, wrong, or only partially correct.

### Key Points

- **Predicted Effect Existence is a confirmatory and falsification check, not merely a plausibility check.** It asks the tree-builder to generate a specific, checkable prediction and then go verify it against real evidence, rather than accepting a causal claim because it seems internally consistent.
- **This check is often the most powerful tool for catching a plausible-sounding but incorrect core problem identification**, because a true core cause typically radiates effects across multiple parts of the system, and if a candidate cause does not predict any effects beyond the single narrow one originally observed, this is meaningful evidence against it being the true, encompassing root cause.
- **The check works in both directions: it can strengthen a currently accepted claim, or it can falsify it.** A well-run Predicted Effect Existence check treats a failed prediction as genuine, disqualifying information about the causal claim, not as an inconvenience to explain away.
- **Predicted effects should be specific and independently verifiable**, not restatements of the effect already in the tree — a prediction that is too similar to the original effect provides little additional confirmatory value.
- **This check is particularly valuable for validating a candidate core problem in a Current Reality Tree**, since a genuine root cause is expected to be sufficient to explain multiple Undesirable Effects (UDEs) beyond the one branch through which it was originally discovered.

### The Predicted Effect Existence Test: A Practical Procedure

1. **Take a causal claim that has already passed Clarity, Entity Existence, Causality Existence, and the completeness checks (Cause Insufficiency, Additional Cause).**
2. **Ask: if this cause is genuinely operating as described, what other effects — beyond the one already stated — would it plausibly also produce elsewhere in the system?**
3. **State each predicted effect as a specific, checkable claim**, following the same Clarity standard used elsewhere (observable, unambiguous, not a restatement of the original effect).
4. **Investigate whether each predicted effect is actually observed**, using available data, direct observation, or input from people close to the system.
5. **Evaluate the result**:
   - If predicted effects are found to be present, this strengthens confidence that the causal claim is correct and sufficiently broad.
   - If predicted effects are absent, or if evidence directly contradicts them, treat this as a signal that the causal claim may be incomplete, incorrectly scoped, or wrong — and revisit the claim using the other Categories of Legitimate Reservation as needed.

### Illustrative Diagram: The Predicted Effect Existence Loop

```mermaid
flowchart TD
    CLAIM["Validated causal claim:<br/>Cause A leads to Effect B<br/>(passed Clarity, Existence,<br/>Sufficiency checks)"]
    PREDICT["Derive additional predicted<br/>effects: If A is true,<br/>what else should we see?"]
    CHECK{Are predicted<br/>effects C, D, E<br/>actually observed?}
    CONFIRM[Confidence in causal<br/>claim strengthened;<br/>claim likely correct<br/>and sufficiently broad]
    REVISIT[Treat as disqualifying<br/>information; revisit claim<br/>via other CLR checks]

    CLAIM --> PREDICT --> CHECK
    CHECK -- Yes, observed --> CONFIRM
    CHECK -- No, absent or<br/>contradicted --> REVISIT
    style CONFIRM fill:#9cf,stroke:#333
    style REVISIT fill:#f96,stroke:#333
```

### Example 1: Predicted Effect Existence Confirming a Core Problem

**Candidate core problem (from a Current Reality Tree)**: "Performance measures evaluate every resource on local efficiency/utilization, without distinguishing the constraint from non-constraints."

**Originally observed effect used to derive this cause**: chronic overtime in the machining department.

**Applying Predicted Effect Existence**: if this measurement policy is genuinely the core problem, it should also predict effects beyond machining overtime, since a measurement policy applied uniformly across the plant should generate similar symptoms wherever non-constraint resources exist.

**Predicted effects derived**:

- Non-constraint resources elsewhere in the plant (not just machining) should also show a pattern of large-batch overproduction.
- Finished-goods inventory should show excess stock concentrated in products produced on non-constraint equipment, rather than evenly distributed.
- Supervisors across multiple departments, not just machining, should report tension between "looking efficient" on reports and actual schedule needs.

**Verification**: investigation confirms all three predicted effects are present — the packaging department (a separate non-constraint resource) shows the same large-batch overproduction pattern; inventory analysis confirms excess stock is concentrated in non-constraint-produced SKUs; and supervisor interviews in two additional departments independently describe the same efficiency-versus-schedule tension.

**Result**: the presence of these independently predicted and verified effects substantially strengthens confidence that the measurement policy is genuinely the core problem, rather than a narrower, machining-specific issue that happened to correlate with the original UDE.

### Example 2: Predicted Effect Existence Falsifying a Candidate Cause

**Candidate cause**: "A recent price increase on Product Line X caused a general decline in overall customer order volume."

**Applying Predicted Effect Existence**: if a general price sensitivity is genuinely driving the decline, several predictions follow.

**Predicted effects derived**:

- Order volume decline should be concentrated among customers who purchase primarily Product Line X, not spread evenly across the customer base.
- Customers who complained or reduced orders should cite price specifically when asked, rather than other factors.
- Competing products at similar or higher price points should not be gaining the customers who left.

**Verification**: investigation finds the order volume decline is actually spread fairly evenly across customers regardless of whether they purchase Product Line X; exit interviews with departing customers cite delivery reliability far more often than price; and data shows customers who left are moving to a competitor whose prices are comparable or higher.

**Result**: the predicted effects are not observed, and available evidence actively contradicts the price-sensitivity explanation. The candidate cause is treated as disqualified by this check, redirecting the investigation toward delivery reliability as a more likely core problem — a conclusion the Predicted Effect Existence check surfaced specifically because the original causal claim failed to predict patterns that should have followed if it were true.

### Using Predicted Effect Existence to Strengthen Buy-In

Because this check produces specific, independently verifiable predictions, it is also a useful tool during the buy-in process (Layer 1 of the Six Layers of Resistance to Change — establishing that the problem is real and correctly diagnosed). Presenting a candidate core problem alongside several independently confirmed predicted effects gives stakeholders concrete, checkable evidence beyond the single original UDE, often making the diagnostic case considerably more persuasive than the original causal chain alone, since stakeholders can verify the predictions against their own direct experience in different parts of the system.

### Relationship to Other Categories of Legitimate Reservation

| Category | Relationship to Predicted Effect Existence |
| --- | --- |
| Clarity | Predicted effects must themselves be stated clearly enough to be checked, following the same standard as any other entity |
| Entity Existence | Verifying a predicted effect is, in essence, applying an Entity Existence check to a new, derived entity |
| Causality Existence | The original causal claim must already have an established mechanism before predictions can be meaningfully derived from it |
| Cause Insufficiency / Additional Cause | A predicted effect that fails to appear can sometimes indicate an unaccounted-for co-requirement or an independent alternative cause, prompting a return to these checks |
| Cause-Effect Reversal | A predicted effect that instead supports the reversed direction of causality is a strong signal to revisit directionality |

### Common Pitfalls in Applying Predicted Effect Existence

- **Deriving predictions that are too similar to the original effect**, providing little independent confirmatory value; a genuinely useful predicted effect should be checkable through a different data source or observation than the one that produced the original claim.
- **Only searching for confirming evidence and stopping once one predicted effect is found**, rather than checking multiple predictions and giving genuine weight to any that are absent or contradicted.
- **Treating a failed prediction as an anomaly to be explained away rather than as disqualifying information.** The check's diagnostic value depends on genuinely being willing to revise or abandon a causal claim when its predictions do not hold up.
- **Deriving predictions too vaguely to actually check.** A predicted effect must pass its own Clarity test — "things should generally get better elsewhere too" is not a usable prediction; it must be specific enough to verify against real data or observation.
- **Skipping this check for causal claims that already seem well-supported by the other CLR checks.** Predicted Effect Existence provides an independent form of validation (external consistency across the system) that the other checks, which focus on the internal structure of a single causal link, do not provide on their own.

### Next Steps

- Clarity, Entity Existence, and Causality Existence: the foundational checks that precede Predicted Effect Existence
- Cause Insufficiency and Additional Cause: checks that may be revisited when a predicted effect fails to appear
- Cause-Effect Reversal: testing directionality when predicted effects instead support the opposite claim
- Common diagnostic pitfalls in root cause analysis: how confirmation bias undermines rigorous prediction testing
- Building a Current Reality Tree: applying the full Categories of Legitimate Reservation, including Predicted Effect Existence, in sequence
- Gaining buy-in through the Thinking Processes: using verified predictions to strengthen Layer 1 agreement