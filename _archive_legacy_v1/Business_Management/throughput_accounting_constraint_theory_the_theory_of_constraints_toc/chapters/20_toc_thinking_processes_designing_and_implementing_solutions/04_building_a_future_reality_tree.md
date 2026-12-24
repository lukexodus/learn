## Building a Future Reality Tree


### Overview

A **Future Reality Tree (FRT)** is the Theory of Constraints Thinking Process tool used to validate that a proposed injection (a specific action generated from an Evaporating Cloud or other diagnostic work) actually produces the intended positive outcomes, and to check for unintended negative consequences before implementation. Where a Current Reality Tree works backward from observed Undesirable Effects (UDEs) to their root cause, the Future Reality Tree works forward: starting from one or more injections, it traces the projected causal chain into the future using the same sufficient-cause logic and Categories of Legitimate Reservation used throughout the Thinking Processes, ending in a corresponding set of **Desirable Effects (DEs)** that replace the original UDEs. The FRT is the primary tool addressing **Layer 3 of the Six Layers of Resistance to Change** — doubt that a proposed solution will fully solve the stated problem.

### Key Points

- **The FRT is built forward from injections, mirroring the CRT's backward construction from UDEs.** The same "if-then" sufficient-cause logic and the same Categories of Legitimate Reservation checks apply, but the direction of reasoning is reversed.
- **Every original UDE from the Current Reality Tree should have a corresponding Desirable Effect in the Future Reality Tree.** If an FRT does not explicitly show how a specific original UDE is eliminated or converted into its positive counterpart, the injection's sufficiency for that UDE has not been demonstrated.
- **The FRT is also where Negative Branches are first identified and addressed**, since tracing consequences forward inevitably surfaces some effects that are undesirable even though the injection is net positive; these are trimmed using Negative Branch Reservation logic before the FRT is considered complete.
- **An FRT can incorporate multiple injections simultaneously**, particularly when a single Evaporating Cloud assumption requires more than one supporting action to be genuinely invalidated.
- **The FRT is a hypothesis-testing tool, not a guarantee.** It increases confidence that an injection is sufficient by making the causal claim explicit and checkable, but it does not eliminate all forecasting uncertainty about a real-world implementation. [Inference: the degree of residual uncertainty after a well-constructed FRT depends on how well the underlying causal mechanisms are actually understood in the specific system, which varies by case.]

### Structural Elements of a Future Reality Tree

| Element | Description |
| --- | --- |
| Injection(s) | The starting entity or entities — the specific actions being proposed, taken as given at the base of the tree |
| Intermediate effects | Entities produced by the injection(s) via sufficient-cause logic, forming the chain between injection and final outcome |
| Desirable Effects (DEs) | The positive outcomes at the top of the tree, ideally mapped one-to-one against the original UDEs from the Current Reality Tree |
| Negative branches | Undesirable side-effect entities that appear during construction, requiring trimming before the tree is finalized |

### Step-by-Step Method for Building a Future Reality Tree

#### Step 1: Restate the Original UDEs as a Checklist

Before building forward, list the specific UDEs the injection is meant to resolve, drawn from the Current Reality Tree. This checklist becomes the acceptance criteria for the finished FRT: each UDE should map to an identifiable Desirable Effect once the tree is complete.

#### Step 2: State the Injection(s) at the Base of the Tree

Write the injection precisely, exactly as it would be implemented (see the specificity standard used when generating injections), since vague injections produce vague, unverifiable downstream logic.

#### Step 3: Trace Forward Using Sufficient-Cause Logic

For each entity, ask: "If this injection (or intermediate effect) exists, what does it cause?" State each link as an "if-then" sentence, exactly as in Current Reality Tree construction, and apply the same Categories of Legitimate Reservation checks (clarity, entity existence, causality existence, cause insufficiency, additional cause, cause-effect reversal) to each arrow.

#### Step 4: Continue Until Reaching the Desirable Effects

Keep tracing forward until the chain reaches an entity that is the direct positive counterpart of an original UDE (e.g., "on-time delivery performance improves" as the DE corresponding to the UDE "late deliveries occur frequently"). Confirm every UDE on the Step 1 checklist has a corresponding DE reached through the tree.

#### Step 5: Actively Search for Negative Branches During Construction

At each intermediate effect, deliberately ask: "Could this also cause something undesirable?" — rather than only tracing the positive path. This proactive search is what distinguishes a rigorous FRT from an overly optimistic one; negative branches found here are addressed with Negative Branch Reservation logic (trimming: either showing the branch does not actually hold, or adding a supplementary injection that prevents it) before the tree is considered complete.

#### Step 6: Validate the Whole Tree Against the Categories of Legitimate Reservation

Once built, the complete tree is reviewed end-to-end: does each arrow hold up under scrutiny, is the chain free of solution-jumping or premature convergence in reverse (asserting an effect without a genuine mechanism), and does the tree, taken as a whole, plausibly predict the desired end state without unaddressed negative branches?

### Illustrative Diagram: Future Reality Tree Structure

```mermaid
flowchart BT
    INJ[Injection: Apply large-batch<br/>scheduling only at the<br/>constraint; small batches<br/>elsewhere; report T per<br/>constraint-unit]
    E1[WIP inventory ahead of<br/>constraint decreases]
    E2[Flow time through<br/>non-constraints becomes<br/>more predictable]
    E3[Constraint schedule<br/>adherence improves]
    NEG[Negative Branch: Non-constraint<br/>supervisors report lower<br/>personal utilization scores]
    TRIM[Supplementary Injection:<br/>Remove standalone utilization<br/>reporting for non-constraints]
    DE1[DE: On-time delivery<br/>performance improves]
    DE2[DE: Expediting costs decrease]

    INJ --> E1
    INJ --> E2
    E1 --> E3
    E2 --> E3
    E3 --> DE1
    E3 --> DE2
    INJ -.also produces.-> NEG
    TRIM -.prevents.-> NEG
    style DE1 fill:#9cf,stroke:#333
    style DE2 fill:#9cf,stroke:#333
    style NEG fill:#f96,stroke:#333
    style TRIM fill:#ffd,stroke:#333
```

### Example: Future Reality Tree for a Batch-Sizing Injection

**Original UDEs (from a prior Current Reality Tree)**:

1. Chronic overtime in the machining department
2. High finished-goods inventory alongside frequent stockouts of specific SKUs
3. Frequent expediting and schedule changes
4. Declining on-time delivery performance

**Injection**: "Apply large-batch scheduling only at the plant's identified constraint resource; reduce batch sizes at all non-constraint resources to match the constraint's actual consumption rate; replace unit-cost-per-resource reporting with Throughput-per-constraint-unit reporting."

**Forward trace (abbreviated)**:

- If batch sizes at non-constraints are reduced to match constraint consumption, **then** WIP inventory ahead of the constraint decreases (less overproduction sitting in queue).
- If WIP ahead of the constraint decreases, **then** flow time through the plant becomes more predictable (less congestion obscuring the true constraint schedule).
- If flow becomes more predictable, **then** the constraint's schedule adherence improves (fewer disruptions from upstream variability).
- If constraint schedule adherence improves, **then** on-time delivery performance improves — addressing UDE 4.
- If on-time delivery improves and flow is more predictable, **then** expediting is needed less often — addressing UDE 3.
- If non-constraint batch sizes are reduced and matched to actual demand pull rather than efficiency-driven overproduction, **then** finished-goods inventory of low-demand SKUs decreases while stockouts of high-demand SKUs decrease (better mix alignment) — addressing UDE 2.
- If flow is more predictable and expediting decreases, **then** unplanned overtime driven by last-minute schedule changes decreases — addressing UDE 1.

**Negative branch identified during construction**: reducing non-constraint batch sizes will lower those resources' local utilization percentage, and supervisors are still evaluated on that metric — a plausible new UDE if left unaddressed.

**Trim**: a supplementary injection is added — removing standalone non-constraint utilization as a supervisor performance metric and replacing it with adherence to the constraint's schedule — preventing the negative branch from materializing.

**Result**: all four original UDEs map to explicit Desirable Effects in the tree, and the one identified negative branch has been trimmed with a supplementary injection, making the FRT ready to move to Prerequisite Tree planning for implementation sequencing.

### Common Pitfalls in Building a Future Reality Tree

- **Tracing only the positive path and skipping the deliberate negative-branch search.** An FRT that only shows desirable outcomes, without evidence that negative possibilities were actively sought out, is less credible to stakeholders at Layer 4 of the resistance framework and more likely to encounter unaddressed side effects during implementation.
- **Leaving one or more original UDEs unmapped to a Desirable Effect.** If the tree does not explicitly show how a specific original UDE is resolved, sufficiency for that UDE remains unproven, and Layer 3 resistance regarding that specific problem is not actually addressed.
- **Using vague intermediate effects that cannot be tested.** As in Current Reality Tree construction, statements like "collaboration improves" are not verifiable; effects should be stated in observable, specific terms.
- **Treating the FRT as complete once negative branches are found, without actually trimming them.** Identifying a negative branch is only half the work; a trimming injection (or a demonstration that the branch does not actually hold) must be added before the tree is presented as validated.
- **Building the FRT without stakeholder involvement**, forfeiting the buy-in benefit of stakeholders independently testing the sufficiency logic themselves rather than being asked to accept a finished tree.

### Next Steps

- Negative Branch Reservation: formal trimming techniques and worked examples
- Categories of Legitimate Reservation applied to forward causal chains
- Prerequisite Tree: sequencing implementation once an FRT is validated
- Generating injections: full method for producing FRT starting points
- Layers of Resistance to Change: using the FRT specifically to address Layer 3
- Facilitation techniques for collaborative FRT construction with stakeholders