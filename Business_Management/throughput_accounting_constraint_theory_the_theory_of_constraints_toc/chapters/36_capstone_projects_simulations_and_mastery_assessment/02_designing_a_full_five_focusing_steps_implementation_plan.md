## Designing a Full Five Focusing Steps Implementation Plan


### Purpose and Scope

This capstone deliverable requires synthesizing the full body of TOC concepts covered across this curriculum into a coherent, end-to-end implementation plan for a chosen organizational context, applying the Five Focusing Steps as the plan's structural backbone while explicitly incorporating the failure modes, financial framing, and change-management considerations addressed elsewhere in this material. Unlike an isolated case study, a capstone implementation plan requires the learner to make and justify concrete design decisions rather than analyze decisions already made by others.

**Key Points**

- A complete plan must address all five steps in sequence (Identify, Exploit, Subordinate, Elevate, Repeat), explicitly plan for organizational resistance and buffer/scheduling design, and specify the financial metrics (Throughput, Inventory, Operating Expense) that will be used to evaluate success.
- The plan should be scoped to a specific, concrete system — a single plant, a specific project portfolio, a defined patient-flow pathway, or a bounded software delivery pipeline — rather than an entire organization in the abstract, since constraint analysis requires a defined system boundary to be meaningful.

### Plan Structure Overview

```mermaid
flowchart TD
    A[1. Define system scope and goal] --> B[2. Identify: diagnostic data collection and constraint analysis]
    B --> C[3. Exploit: no-cost/low-cost constraint maximization plan]
    C --> D[4. Subordinate: cross-department scheduling and measurement changes]
    D --> E[5. Elevate: capital investment plan, contingent on Exploit/Subordinate results]
    E --> F[6. Repeat: recurring constraint-review cadence and sustainment mechanism]
    F --> G[7. Change management: six layers of resistance addressed explicitly for each step]
    G --> H[8. Financial evaluation plan: T, I, OE targets and measurement cadence]
```

### Component 1: System Scope and Goal Definition

**Key Points**

- Explicitly state the system's goal in Throughput Accounting terms (e.g., "increase Throughput while holding Operating Expense flat" or "reduce Inventory without reducing Throughput"), since a vague goal statement ("improve efficiency") cannot be evaluated against T, I, OE metrics later in the plan.
- Define the system boundary precisely — which resources, departments, or process steps are included in the analysis — since a constraint can only be correctly identified relative to a defined and bounded flow of work.
- Identify the relevant stakeholders whose buy-in will be required at each stage, anticipating that different stakeholders will engage with different layers of resistance depending on their role (a department head affected by Subordinate decisions faces different concerns than an executive approving Elevate-stage capital spending).

### Component 2: The Identify Step — Diagnostic Plan

| Diagnostic Activity | Purpose |
| --- | --- |
| Review due-date performance, WIP levels, and overtime/expediting patterns across the system | Surfaces the classic diagnostic signals of an unmanaged constraint — the same signals seen in manufacturing turnaround and healthcare constraint case patterns |
| Map the full process flow, noting dependencies between steps | Establishes which steps are genuinely sequential/dependent, a prerequisite for correctly attributing a bottleneck to a specific resource rather than a symptom elsewhere |
| Distinguish candidate physical constraints from candidate policy constraints | Avoids the common failure of treating a policy-driven limitation (e.g., a fixed batch-size rule) as if it were a fixed physical capacity limit |
| Validate the candidate constraint against demand data | Confirms the identified resource's capacity is genuinely below system-wide demand, rather than merely appearing busy due to poor scheduling elsewhere |

**Key Points**

- The plan should explicitly state the criteria that will be used to confirm a candidate constraint (e.g., sustained queue buildup before the resource, confirmed capacity below demand) rather than relying on anecdotal impressions of which resource "seems" busiest.
- Where a Current Reality Tree is feasible given available time and stakeholder access, the plan should specify its use to trace surface symptoms back to the underlying constraint or core conflict, consistent with the inherent-simplicity principle.

### Component 3: The Exploit Step — No-Cost Maximization Plan

**Key Points**

- List specific, concrete actions that increase the identified constraint's effective output without capital investment — examples include eliminating idle time at the constraint, reducing changeover/setup frequency, ensuring the constraint is never left waiting for upstream input, and prioritizing constraint-bound work over other work.
- Specify how constraint idle time will be measured before and after the Exploit actions are implemented, providing a concrete before/after comparison for the plan's evaluation phase.
- Address quality control specifically at the constraint: any defective unit that reaches the constraint and is later scrapped represents unrecoverable lost capacity, so the plan should specify whether inspection steps are relocated ahead of the constraint to prevent this loss.

### Component 4: The Subordinate Step — Cross-Department Scheduling and Measurement Plan

**Key Points**

- Specify exactly which non-constraint resources or departments must adjust their scheduling, batch sizes, or output pace to match the constraint's rate, and identify which existing local performance metrics (a direct check against misapplied local efficiency KPIs) must be revised or removed to avoid working against this subordination.
- Design the Drum-Buffer-Rope (or Simplified DBR) scheduling mechanism appropriate to the system: specify buffer placement (Constraint Buffer, Assembly Buffer, Shipping Buffer as applicable), initial buffer sizing rationale, and the Rope mechanism that will pace material or work release to the constraint's actual consumption rate.
- Explicitly flag which subordination decisions are likely to generate legitimate Layer 4 objections (real negative side effects, such as reduced apparent efficiency in a subordinated department) versus Layer 1–3 disagreement about the underlying diagnosis, since these require different resolution approaches (Negative Branch Reservation for the former, further Current-Reality-Tree dialogue for the latter).

### Component 5: The Elevate Step — Contingent Capital Investment Plan

| Elevate Planning Element | Requirement |
| --- | --- |
| Trigger condition | Explicitly state that Elevate actions are only pursued if Exploit and Subordinate results, measured against the plan's own success criteria, prove insufficient to meet the stated Throughput goal |
| Investment options | List candidate capacity-expansion options at the confirmed constraint specifically — not general capacity additions elsewhere in the system |
| Financial justification | Express expected return using $\Delta T - \Delta OE$ relative to the investment $I$ required, consistent with Throughput Accounting's ROI framing, rather than a traditional unit-cost-reduction justification |

**Key Points**

- Explicitly sequencing Elevate after Exploit and Subordinate, and making it conditional on their results, guards against the common pitfall of premature capital investment that increases Operating Expense before available no-cost capacity has been captured.

### Component 6: The Repeat Step — Sustainment Plan

**Key Points**

- Specify a recurring, calendared cadence (e.g., quarterly) for re-running the Identify step, independent of any single champion's continued presence, directly addressing the failure-to-sustain pattern documented elsewhere in this curriculum.
- State explicitly, as a planned communication point, that a successful Elevate action is expected to cause the constraint to shift elsewhere in the system — framing this as an anticipated next step rather than a sign of the initiative's failure.
- Identify which measurement systems (T, I, OE dashboards, buffer-penetration reports) will remain in standing use after the initial implementation phase closes, rather than being retired once visible attention moves elsewhere.

### Component 7: Change Management Plan Mapped to the Six Layers of Resistance

| Layer | Plan Element Addressing It |
| --- | --- |
| 1. No agreement on the problem | Diagnostic data (Component 2) presented and discussed with affected stakeholders before any solution is proposed |
| 2. No agreement on direction | Explicit walkthrough of why constraint-focused subordination, rather than uniform capacity increases, is the chosen direction |
| 3. Solution doesn't solve the problem fully | Explicit statement of the plan's known limitations or edge cases not addressed by the initial Exploit/Subordinate actions |
| 4. Negative side effects | A Negative-Branch-Reservation-style review of each Subordinate decision's likely objections, conducted before rollout |
| 5. Implementation obstacles | A resourced, scheduled rollout timeline addressing staffing, training, and scheduling-system changes required |
| 6. Unverbalized fear | Planned one-on-one or small-group check-ins with affected staff, distinct from the general rollout communication, to surface concerns not raised in open forums |

### Component 8: Financial Evaluation Plan

$$\Delta \text{Net Profit} = \Delta T - \Delta OE$$



$$\Delta \text{ROI} = \frac{\Delta T - \Delta OE}{I}$$

**Key Points**

- Define the specific baseline measurement period and metrics for Throughput, Inventory, and Operating Expense before implementation begins, so that post-implementation comparisons are measured against a documented starting point rather than an informal impression of "how things used to be."
- Specify the buffer-management reporting cadence (green/yellow/red zone tracking) that will provide ongoing, leading-indicator evidence of the plan's effectiveness between formal T/I/OE evaluation periods.

### Illustrative Capstone Outline (Generic Template)

| Section | Content Required |
| --- | --- |
| Executive Summary | System scope, stated goal in T/I/OE terms |
| Identify | Diagnostic data, candidate constraint, validation criteria and evidence |
| Exploit | No-cost action list, before/after idle-time measurement plan |
| Subordinate | Scheduling changes, buffer design, revised local metrics, anticipated Layer 4 objections |
| Elevate | Contingent investment options, ROI justification framework |
| Repeat | Review cadence, sustainment ownership, expected constraint migration |
| Change Management | Six-layer resistance plan, stakeholder-specific engagement approach |
| Financial Evaluation | Baseline metrics, target metrics, measurement cadence |

### Conclusion

A complete Five Focusing Steps implementation plan is not merely a sequential checklist but an integrated document that simultaneously specifies the technical constraint-management actions (Identify through Elevate), the recurring discipline required to sustain gains (Repeat), an explicit change-management strategy addressing all six layers of resistance rather than only the most visible objections, and a Throughput-Accounting-based financial evaluation framework — with each component designed to preempt the specific failure patterns (misapplied local efficiency KPIs, premature capital investment, unsustained improvement, underestimated resistance, and flawed buffer design) documented throughout this curriculum's pitfalls chapter.

**Related Topics**

- The Five Focusing Steps and Drum-Buffer-Rope scheduling mechanics
- Misapplied local efficiency KPIs
- Failure to sustain the process of ongoing improvement
- Underestimating organizational resistance to change
- Throughput Accounting formulas: Net Profit and Return on Investment via T, I, OE