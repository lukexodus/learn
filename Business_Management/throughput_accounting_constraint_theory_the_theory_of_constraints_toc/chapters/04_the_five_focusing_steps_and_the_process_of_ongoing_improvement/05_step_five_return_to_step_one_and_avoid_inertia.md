## Step Five: Return to Step One and Avoid Inertia

### Definition and Position in the POOGI Cycle

The fifth step closes the loop of the Five Focusing Steps (5FS), the core improvement algorithm of the Theory of Constraints (TOC). Its formal statement, as codified by Eliyahu Goldratt, is: **"If, in a previous step, a constraint has been broken, go back to step one. But do not allow inertia to become the system's constraint."**

This step has two distinct clauses that are often treated as one but function differently:

1. **The recursive clause** — mandates restarting the five-step cycle once the current constraint is broken, since breaking it will almost always elevate a different resource, policy, or market factor to the role of constraint.
2. **The anti-inertia clause** — a standalone warning that policies, work rules, batch sizes, or mental models built around the *old* constraint will persist as artifacts even after that constraint is gone, and these artifacts can themselves become the new, unintended constraint.

Step five is therefore best understood not as a single action but as a **governance mechanism** that prevents the Process of Ongoing Improvement (POOGI) from stalling after a single successful cycle.

### Refresher: The Five Focusing Steps

Since step five refers back to the full cycle, a concise refresher of steps one through four is necessary:

1. **Identify** the system's constraint — the one resource, policy, or market limitation that caps the throughput of the entire system.
2. **Exploit** the constraint — extract maximum output from it using existing capacity, without capital investment.
3. **Subordinate** everything else — align all non-constraint resources and policies to support the constraint's schedule, even if this creates deliberate idleness elsewhere.
4. **Elevate** the constraint — if exploitation and subordination are insufficient, invest capital or resources to increase the constraint's capacity.
5. **Return to step one, avoiding inertia** — the subject of this section.

### Why the Recursive Clause Exists

Throughput Accounting models system output using three core measures: **Throughput ($T$)**, defined as the rate at which the system generates money through sales; **Inventory/Investment ($I$)**, the money tied up in things the system intends to sell; and **Operating Expense ($OE$)**, the money spent turning $I$ into $T$.

$$T = \text{Sales Revenue} - \text{Totally Variable Cost}$$

A system's constraint dictates the ceiling on $T$. When steps two through four successfully exploit, subordinate to, and elevate that constraint, the ceiling rises. But because a system is a chain of dependent, interlinked resources, raising one link's capacity does not raise the whole chain's capacity indefinitely — it merely shifts the binding limitation to whichever link is now weakest. This is a direct consequence of the chain analogy central to TOC: **a chain's strength is determined by its weakest link, and strengthening a non-weakest link does not change the chain's overall strength.**

Consequently, once elevation succeeds, the constraint physically or logically moves. Continuing to apply exploitation and subordination logic to the *former* constraint location — rather than searching for the new one — produces zero throughput benefit and can actively misallocate management attention.

### The Anti-Inertia Clause in Detail

**Key Points**

- Inertia in TOC refers to the persistence of policies, procedures, performance metrics, or physical arrangements that were rational under the *previous* constraint configuration but become irrational or actively harmful afterward.
- Inertia is classified as a special case of a **policy constraint** — the system is no longer limited by physical capacity but by an outdated rule nobody has revisited.
- Goldratt considered this clause important enough to state separately, because organizations rarely revisit foundational policies once they are embedded in job descriptions, incentive structures, or software workflows.

**Common sources of inertia:**

- **Local performance metrics** built to maximize output at the old constraint (e.g., cost-per-unit efficiency targets on a machine that is no longer the bottleneck), which now incentivize local optimization that harms global throughput.
- **Batch sizing rules** set to minimize setup time loss at the old constraint, which introduce excess Inventory ($I$) and longer lead times once applied to a non-constraint resource.
- **Buffer sizing and buffer locations** (see Drum-Buffer-Rope scheduling) calibrated to protect the old constraint, left unchanged after the constraint moves, causing either excess $I$ or unprotected exposure to disruption at the new constraint.
- **Organizational structure and reporting lines** built around supervising the old bottleneck, which may no longer reflect where managerial attention is most valuable.
- **Capital expenditure sunk into elevating the old constraint**, which creates psychological and political resistance to acknowledging that the investment's marginal value has now plateaued, since decision-makers are reluctant to shift focus away from a recently justified investment.

### Illustrating the Constraint Shift

```mermaid
flowchart LR
    A[Identify Constraint A] --> B[Exploit Constraint A]
    B --> C[Subordinate System to A]
    C --> D[Elevate Constraint A]
    D --> E{Constraint A Broken?}
    E -->|Yes| F[New Constraint B Emerges]
    F --> G[Return to Step One for B]
    E -->|No further elevation needed| H[Continue Exploiting A]
    G --> I[Check for Inertia:
Old policies for A still active?]
    I -->|Policies Removed| A2[Restart Cycle Cleanly on B]
    I -->|Policies Retained| J[Inertia Becomes New Constraint]
    J -.->|Corrective Action Required| A2
```

### Worked Example

**Example**

Consider a furniture manufacturer where the constraint is initially identified at the finishing/painting station, which processes 100 units per day against a downstream assembly demand of 140 units per day.

- **Step 1 (Identify):** The paint booth is the constraint at 100 units/day.
- **Step 2 (Exploit):** The paint booth is exploited by ensuring it never idles — pre-staged parts, no operator breaks unsynchronized with the booth, and a dedicated quality inspector at the booth so no reworked units consume its capacity twice.
- **Step 3 (Subordinate):** Upstream cutting and assembly stations are deliberately slowed to the paint booth's 100-unit pace (via Drum-Buffer-Rope scheduling), preventing excess work-in-process inventory from piling up in front of the booth.
- **Step 4 (Elevate):** Management purchases a second paint booth, raising capacity to 150 units/day.
- **Step 5 (Return, checking inertia):** The paint booth is no longer the constraint since 150 > 140. The team returns to step one and identifies that final assembly, at 130 units/day, is now the binding constraint.

The inertia risk here: if the batch-size policy and buffer placement designed to protect the paint booth are left in place — for example, holding a large buffer of pre-painted inventory in front of the (now faster) paint stage — that inventory buffer becomes unnecessary $I$ and may starve attention away from the new assembly constraint. The corrective action is to relocate the time buffer to protect final assembly and dismantle the now-obsolete paint booth buffer.

### Types of Constraint Shift Following Step Five

- **Internal shift**: The constraint moves to another internal resource (as in the example above) — most common immediately after successful elevation.
- **Shift to a policy constraint**: Physical capacity is now sufficient everywhere, but an outdated rule (batch sizes, approval workflows, incentive metrics) throttles throughput. This is the scenario the anti-inertia clause most directly targets.
- **Shift to the market**: If internal capacity now exceeds market demand at every stage, the constraint becomes the market itself, and the focus of the Five Focusing Steps shifts to demand-generation and the **Throughput-based decision-making** framework rather than internal scheduling.

### Relationship to Continuous Improvement Philosophy

Step five formalizes TOC's rejection of one-time improvement projects in favor of **POOGI**, an ongoing cyclical discipline. This structurally distinguishes TOC from improvement methodologies that treat an optimization initiative as having a defined endpoint. [Inference] The explicit codification of an "avoid inertia" clause suggests Goldratt anticipated that organizations would treat a single successful pass through the five steps as a completed project rather than the start of a recurring cycle, a behavioral tendency observed broadly in organizational change management.

### Practical Diagnostic for Detecting Inertia

**Key Points**

To operationalize the anti-inertia clause, practitioners typically audit the following after every elevation:

- Are local efficiency metrics still targeting the former constraint's resource?
- Do buffer sizes and buffer locations (per Drum-Buffer-Rope) still reference the old constraint's position in the routing?
- Are batch-size policies still calibrated to the old constraint's changeover economics?
- Has the new constraint been formally re-identified, or is management still reporting on the old one out of habit?
- Are capital allocation decisions still being justified by reference to the old constraint's ROI case?

[Unverified] The specific audit cadence (e.g., quarterly versus after every elevation event) is not standardized in the original TOC literature and varies by organizational implementation.

### Conclusion

Step five is not merely a loop-back instruction; it is the mechanism that prevents the Five Focusing Steps from degrading into a single improvement event. Its recursive clause ensures the constraint-management cycle tracks the constraint as it moves through the system, consistent with the chain-strength logic underlying Throughput Accounting. Its anti-inertia clause separately guards against the more insidious failure mode in which the constraint has physically moved but organizational policy, metrics, and mental models have not, causing yesterday's rational rule to become today's hidden policy constraint.

**Related Topics**

- Drum-Buffer-Rope (DBR) scheduling and buffer relocation after constraint shifts
- Policy constraints versus physical constraints
- Throughput, Inventory, and Operating Expense (T-I-OE) as decision-making metrics
- The Thinking Processes (Current Reality Tree, Future Reality Tree) for diagnosing policy-based inertia
- Market constraints and Throughput-based pricing decisions
- Local optimization versus global optimization in cost accounting versus throughput accounting