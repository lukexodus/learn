## Physical or Internal Capacity Constraints

### Overview

A physical (or internal capacity) constraint is a tangible resource inside an organization's own operation — a machine, a workstation, a piece of equipment, or a specific labor skill — whose available capacity is less than the demand placed on it over a given planning period. It is one of two broad constraint categories in Theory of Constraints (the other being the market constraint, where demand itself is the limiting factor rather than any internal resource). Physical constraints are the classic, most intuitive form of the "bottleneck" and are typically the first type students of Throughput Accounting learn to diagnose because they are directly observable on the shop floor.

---

### Formal Definition

A resource $R_i$ is a physical/internal capacity constraint over planning horizon $T$ if:

$$\text{Required Load}(R_i) > \text{Available Capacity}(R_i)$$

while for all other resources $R_j \neq R_i$ in the routing network:

$$\text{Required Load}(R_j) \leq \text{Available Capacity}(R_j)$$

Available capacity is typically expressed net of planned maintenance, changeover/setup time, and a deliberate protective capacity allowance (a buffer against minor disruption, not scheduled as productive time). Required load is the sum, across all products and orders competing for the resource, of processing time plus applicable setup time.

---

### Distinguishing Physical Constraints from Other Constraint Types

| Constraint Type | Locus | Example |
| --- | --- | --- |
| Physical/Internal Capacity | A specific machine, workstation, or skilled labor pool | Single heat-treatment oven; one CNC center |
| Market | External demand ceiling, no internal resource is binding | Plant can produce 10,000 units/month; market absorbs only 6,000 |
| Policy | A rule, procedure, or measurement system that restricts flow, even though physical capacity exists | Batch-size policy requiring full-pallet transfers; approval chains |
| Material | Shortage or unreliable supply of a specific input | Single-source raw material with erratic lead time |

Physical constraints are distinguished from policy constraints in particular because the limitation is a genuine capacity shortfall (the resource physically cannot process more units in the time available), not a self-imposed rule that could be changed at no capital cost. This distinction matters for the Five Focusing Steps: exploiting and elevating a physical constraint typically involves capacity-oriented actions (better scheduling, reduced setup, added shifts, capital investment), whereas a policy constraint is resolved by changing the rule itself.

---

### Diagnostic Signals of a Physical Capacity Constraint

- WIP inventory accumulates persistently in front of one resource while resources downstream sit idle waiting for work.
- The resource is the frequent subject of overtime authorization, expediting, or "hot list" escalation.
- Load calculations (sum of required processing + setup time across the full order backlog) show this resource's required load exceeding available time, while other resources' loads remain below capacity.
- Output of the entire routing — regardless of which resource is examined upstream or downstream — tracks the throughput rate of this one resource.

A useful diagnostic discipline is comparing **Capacity-Constrained Resource (CCR)** candidates: a CCR is a resource whose utilization is close enough to capacity that, absent careful scheduling, it can become the actual constraint even if it is not always the tightest resource under every product mix. Not every CCR is the binding constraint at every point in time, but the true physical constraint is always drawn from the set of CCRs.

```mermaid
flowchart LR
    A[Process Step 1 - Idle time present] --> B[Process Step 2 - Idle time present]
    B --> C[Process Step 3 - Physical Constraint / CCR - WIP queue builds here]
    C --> D[Process Step 4 - Starved, waiting on C]
    D --> E[Process Step 5 - Idle time present]
```

---

### Quantifying Required Load vs. Available Capacity

**Available capacity** for a resource over a period:

$$\text{Available Capacity} = (\text{Calendar Time}) - (\text{Planned Downtime}) - (\text{Protective Capacity Reserve})$$

**Required load** for a resource, summed across all competing products $i = 1 \dots n$:

$$\text{Required Load} = \sum_{i=1}^{n} \left( Q_i \times (\text{Setup Time}_i + \text{Run Time}_i) \right)$$

where $Q_i$ is the quantity of product $i$ demanded in the period. When Required Load exceeds Available Capacity for a given resource, and only for that resource, it is confirmed as the physical constraint.

**Worked example**: A plant runs four process steps to complete an order backlog for the period. Calculated loads:

| Resource | Available Minutes | Required Minutes | Utilization |
| --- | --- | --- | --- |
| Cutting | 2,400 | 1,800 | 75% |
| Welding | 2,400 | 2,150 | 89.6% |
| Machining | 2,400 | 2,640 | 110% |
| Finishing | 2,400 | 1,950 | 81.3% |

Machining is the only resource whose required load exceeds available capacity; it is confirmed as the physical constraint. Welding, though tightly loaded at 89.6%, is not itself the binding constraint under this product mix, but is a CCR worth monitoring — a shift in product mix could push its required load past 100% and make it the new constraint.

---

### Exploiting a Physical Capacity Constraint

Once identified, Step 2 of the Five Focusing Steps (**Exploit**) applies actions that extract the maximum Throughput from the existing capacity of the constraint, without capital investment:

- **Eliminate idle time at the constraint**: no waiting for material, tooling, or operators; staggered breaks/lunches so the resource never stops.
- **Move quality inspection upstream** of the constraint, so defective units are caught and scrapped before consuming scarce constraint time.
- **Reduce or eliminate setup/changeover time at the constraint specifically** (SMED-style techniques), since every minute of setup at the constraint is a minute of lost system Throughput.
- **Sequence work at the constraint by $T/CU$ ranking** (Throughput per unit of constraint time) rather than by due date alone or FIFO, subject to genuine due-date commitments.
- **Batch larger at the constraint** to amortize unavoidable setup time over more units, even if this runs counter to small-batch flow principles applied elsewhere in the plant.
- **Offload any work from the constraint that does not require its unique capability** (e.g., routing simple rework to another machine, even a less efficient one, rather than consuming constraint time on it).

---

### Subordinating to a Physical Capacity Constraint

Step 3 (**Subordinate**) requires every non-constraint resource, scheduling policy, and performance metric in the plant to align to the pace set by the Drum (the constraint's schedule), as established in Drum-Buffer-Rope scheduling. Concretely for physical constraints:

- Non-constraint resources are deliberately allowed to run below 100% utilization; local efficiency metrics at non-constraints are de-emphasized because maximizing them only builds unusable WIP (see local efficiency fallacy in throughput-based decision making).
- Material release at the front of the routing is paced to the constraint's actual consumption rate (the Rope), not released as fast as the first operation can process it.
- A time buffer (Constraint Buffer) of inventory is maintained just ahead of the physical constraint to protect it from being starved by upstream variability.

---

### Elevating a Physical Capacity Constraint

Step 4 (**Elevate**) is invoked only after exploitation and subordination are exhausted and the resource remains the binding constraint. Elevation increases the resource's actual capacity, typically requiring capital or organizational investment:

- Adding a shift or overtime specifically at the constraint (not plant-wide).
- Purchasing additional equipment of the same type, or outsourcing a portion of the constraint's workload to a qualified external supplier.
- Investing in a faster or higher-capacity version of the machine.
- Cross-training additional staff qualified to operate the constraint resource, if labor skill (not machine capacity) is the binding factor.

Elevation should be evaluated using the same Throughput-based investment logic used elsewhere in TA — comparing the incremental $T$ enabled against the incremental $OE$ and $I$ required — rather than by a standalone payback or unit-cost calculation (see cost-based decision cognitive traps, particularly the allocated cost illusion and unit-cost-as-decision-variable traps, both of which commonly distort elevation investment decisions).

---

### After Elevation: The Constraint May Move

Elevating a physical constraint sufficiently can shift the binding constraint elsewhere in the system — potentially to another internal resource, or out of the plant entirely to the market. Step 5 (**Return to Step 1; do not let inertia become the new constraint**) requires re-running the identification process rather than assuming the previously exploited/subordinated schedule remains valid. A common failure mode is leaving Drum-Buffer-Rope scheduling, sequencing rules, and buffer placements fixed on the old constraint location after the true constraint has already moved — a classic case of policy inertia becoming the de facto new constraint.

---

### Physical Constraint vs. Capital Investment Decisions

Because elevating a physical constraint often requires capital expenditure, this constraint type intersects directly with investment appraisal. The relevant TA-based test for an elevation investment is whether it increases system Throughput by more than the additional Operating Expense and Investment it requires:

$$\Delta \text{Net Profit} = \Delta T - \Delta OE$$



$$\Delta \text{ROI} = \frac{\Delta T - \Delta OE}{\Delta I}$$

Traditional payback-period or unit-cost-reduction justifications for capital equipment at a non-constraint resource are, by TOC logic, largely irrelevant to system profitability — capacity added at a non-constraint does not raise the system's throughput ceiling, however favorable its standalone payback appears [Inference: the magnitude of irrelevance depends on whether the non-constraint has genuine slack; a resource close to becoming a CCR may still warrant investment as a preventive measure].

**Related Topics**

- Market constraints vs. physical constraints and the shift in Five Focusing Steps emphasis
- Policy constraints: identifying and removing self-imposed rules that mimic physical capacity limits
- Capacity-Constrained Resources (CCRs) and multi-resource load analysis
- SMED and setup-time reduction techniques specifically applied at the constraint
- Drum-Buffer-Rope scheduling built around a physical constraint
- Capital investment appraisal using Throughput, Operating Expense, and Investment (T, OE, I)