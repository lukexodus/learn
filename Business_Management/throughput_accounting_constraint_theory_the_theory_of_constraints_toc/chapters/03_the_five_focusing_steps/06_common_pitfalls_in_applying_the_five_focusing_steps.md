## Common Pitfalls in Applying the Five Focusing Steps


### Conceptual Foundation

While the Five Focusing Steps (Identify, Exploit, Subordinate, Elevate, Repeat) form a logically coherent and sequential methodology, practical application in real organizations is prone to a recurring set of errors that undermine their effectiveness. These pitfalls typically arise not from flaws in the methodology itself, but from the difficulty of overriding conventional (Cost World) management instincts, incomplete or premature analysis at any given step, and organizational resistance to the behavioral changes each step requires. Understanding these pitfalls is essential because a Five Focusing Steps implementation that fails at any single step tends to undermine the value of correctly executed subsequent steps.

**Key Points**

- Each of the Five Focusing Steps has characteristic failure modes, and errors at an earlier step propagate forward, degrading or nullifying the benefit of later steps even when those later steps are executed correctly.
- Many pitfalls stem from applying Cost World intuitions (local efficiency maximization, cost-based prioritization) within a methodology explicitly designed to replace that paradigm with Throughput World logic.
- Sustained, correct application of the Five Focusing Steps requires not just technical/analytical correctness but also managing organizational behavior, incentives, and metrics that were built for a different management paradigm.

### Pitfalls in Step One (Identify)

| Pitfall | Description | Consequence |
| --- | --- | --- |
| Confusing a symptom with the constraint | Treating a department with visible backlogs, expediting, or complaints as the constraint without verifying it against actual capacity-versus-demand data | Effort misdirected toward a resource that is merely reacting to a constraint located elsewhere |
| Using local utilization metrics to locate the constraint | Assuming the resource with the highest reported utilization % is automatically the constraint | Utilization can be inflated by overproduction rather than genuine capacity shortfall, leading to misidentification |
| Treating multiple near-constraints as equally important | Failing to distinguish the single true constraint from Capacity-Constrained Resources (CCRs) operating close to capacity | Dilutes exploitation and subordination focus across too many points, reducing the clarity and impact of the methodology |
| Assuming the constraint is permanently fixed | Failing to recognize that the constraint can and does shift over time (due to demand changes, product mix shifts, or successful elevation) | Continued management attention directed at a resource that is no longer the actual limiting factor |

### Pitfalls in Step Two (Exploit)

**Key Points**

- **Jumping directly to Elevation without exhausting Exploitation**: Committing capital to additional capacity before eliminating idle time, defects, or misallocated work at the constraint wastes investment that proper exploitation might have made unnecessary — this is among the most commonly cited and costly pitfalls in Five Focusing Steps application.
- **Optimizing non-constraint resources instead**: Directing improvement effort (process redesign, efficiency initiatives, cost reduction) toward resources that are not the constraint produces no system Throughput gain and diverts limited management attention away from the resource where improvement actually matters.
- **Ignoring market demand ceilings when ranking product mix by Throughput per Constraint Unit (T/CU)**: Maximizing production of the single highest-T/CU product without regard to its demand limit results in unsellable overproduction while starving other profitable, demand-backed products of constraint time.
- **Failing to protect exploitation gains with a buffer**: Improving the constraint's own processing efficiency while leaving it exposed to upstream statistical fluctuation (with no buffer in place) allows dependent-event delays to starve the constraint, eroding the exploitation gains achieved through other means.

### Pitfalls in Step Three (Subordinate)

Subordination is frequently identified as the step most prone to failure in practice, because it requires the most direct reversal of conventional management instinct.

**Key Points**

- **Retaining local efficiency metrics at non-constraint resources**: Continuing to measure and reward machine utilization %, labor efficiency %, or cost-per-unit at non-constraint resources directly incentivizes the overproduction behavior subordination is designed to prevent, undermining the step even when scheduling policy nominally supports subordination.
- **Treating planned idle time as a management failure**: Reacting to deliberately idle non-constraint resources (a correct outcome of subordination) as though it represents poor management or wasted labor, leading to pressure to "keep everyone busy" that reintroduces overproduction and excess WIP.
- **Sales and order acceptance remaining unaligned with constraint priorities**: Allowing sales to accept orders based on customer seniority, order size, or commission structure without regard to constraint schedule alignment or T/CU ranking, undermining the product-mix discipline established in Exploitation.
- **Underestimating the organizational resistance subordination provokes**: Departments and individuals whose performance metrics conflict with subordination requirements often resist the behavioral change required, particularly when their compensation or evaluation has not been correspondingly updated to reflect system-level rather than local goals.

### Pitfalls in Step Four (Elevate)

**Key Points**

- **Elevating the wrong resource**: Investing capital in additional capacity at a resource that appeared locally constrained but was not, in fact, the true system constraint — typically the direct downstream consequence of a Step One misdiagnosis — produces no system Throughput improvement despite the expenditure.
- **Using traditional cost-based or payback-period justification instead of Throughput Accounting**: Evaluating elevation investment using local cost/efficiency metrics that ignore system-wide Throughput impact can lead to approving investments that do not move system-level Net Profit, or rejecting investments that would.
- **Over-elevating beyond market demand**: Adding more constraint capacity than current and reasonably anticipated future demand requires converts the internal capacity constraint into a market constraint, potentially leaving expensive new capacity underutilized and difficult to reverse given the durable nature of most capital investment.
- **Failing to anticipate the organizational disruption of a constraint shift**: Successfully elevating the constraint without preparing the organization for the fact that a new resource will become the limiting factor, resulting in confusion and delayed response once the shift occurs.

### Pitfalls in Step Five (Repeat)

**Key Points**

- **Treating the Five Focusing Steps as a one-time project rather than a continuous cycle**: Achieving a measurable Throughput gain through one pass of Identify–Exploit–Subordinate–Elevate and then considering the initiative complete abandons the ongoing-improvement discipline (POOGI) the methodology is designed to sustain.
- **Allowing inertia to become the de facto new constraint**: Leaving buffers, metrics, scheduling rules, and subordination policies unchanged after the constraint has genuinely shifted, so that the *organizational structures* built for the prior constraint become a new, self-imposed limitation even though no physical or policy constraint independently requires it.
- **Reactive rather than proactive re-diagnosis**: Waiting until visible performance degradation (missed due dates, new queues, expediting) forces recognition that the constraint has moved, rather than building periodic re-identification into the standard management cycle.
- **Failing to update supporting structures even after correctly re-identifying the new constraint**: Recognizing that the constraint has shifted but not revising the associated buffers, metrics, and subordination rules produces an internally inconsistent management system that undermines the value of the re-diagnosis itself.

### Cross-Cutting Pitfalls Affecting Multiple Steps

Certain failure modes are not confined to a single step but recur across the entire Five Focusing Steps cycle:

1. **Persistence of Cost World metrics throughout the organization**: If overall performance measurement systems (departmental budgets, individual KPIs, executive compensation) remain rooted in local cost and efficiency logic while the Five Focusing Steps are applied only at the operational/scheduling level, the two paradigms conflict, and the underlying incentive structure tends to erode the methodology's behavioral requirements over time.
2. **Insufficient organizational buy-in and change management**: Because several steps (particularly Subordinate) require counterintuitive behavior that appears locally inefficient, implementations that do not invest in explaining the underlying logic to affected managers and staff face persistent resistance regardless of the technical correctness of the analysis.
3. **Incomplete or inaccurate capacity-versus-demand data**: Since Steps One, Two, and Four all depend on accurate data about resource capacity, actual demand, and processing times, poor data quality undermines the entire cycle's reliability, regardless of how correctly the analytical framework itself is applied.
4. **Applying the methodology to only part of the system**: Implementing the Five Focusing Steps within a single department or function while leaving upstream or downstream functions outside the scope of analysis can produce local improvement without corresponding system-level Throughput gain, since the true constraint may lie outside the analyzed boundary.

### Diagram: How Pitfalls at Each Step Propagate Forward

```mermaid
flowchart TD
    P1["Step One pitfall: wrong constraint identified"] --> E1["Step Two effort wasted on non-constraint resource"]
    E1 --> S1["Step Three subordinates the system to the WRONG resource"]
    S1 --> EL1["Step Four elevates capacity that does not relieve the true constraint"]
    EL1 --> R1["Step Five re-diagnosis still fails if Step One methodology itself remains flawed"]

    P2["Step Three pitfall: local efficiency metrics retained"] --> S2["Non-constraint resources continue overproducing despite correct Drum-Buffer-Rope design"]
    S2 --> E2["Excess WIP accumulates, obscuring true constraint schedule needs"]
    E2 --> EL2["Step Four elevation decisions based on distorted capacity signals"]

    P3["Step Five pitfall: inertia retained after constraint shift"] --> R2["Old buffers/metrics misdirect attention away from new actual constraint"]
    R2 --> P1
```

### Diagnostic Questions to Detect These Pitfalls

**Key Points**

- "Was the constraint identified using actual capacity-versus-demand data, or inferred from visible symptoms like backlogs and complaints?" — tests for Step One symptom-confusion pitfalls.
- "Have local efficiency and utilization metrics at non-constraint resources been removed or de-emphasized?" — tests for Step Three metric-persistence pitfalls.
- "Was the elevation investment justified using Throughput Accounting (ΔT − ΔOE), or using traditional cost/payback analysis?" — tests for Step Four justification pitfalls.
- "When was the constraint last re-identified, and were buffers/metrics updated accordingly?" — tests for Step Five inertia pitfalls.

### Boundary Conditions

- The relative frequency and severity of these pitfalls vary substantially by organizational maturity with TOC methodology, industry context, and the degree to which existing performance-measurement systems were designed under Cost World assumptions; the pitfalls presented here reflect commonly cited patterns in TOC literature and practitioner accounts rather than a rigorously quantified ranking of failure-mode prevalence. [Unverified: no standardized empirical study establishing relative pitfall frequency across industries is referenced here; this reflects qualitative practitioner consensus in TOC literature.]
- In organizations with multiple simultaneous near-constraints (CCRs) or complex network-structured production flows, some pitfalls (particularly around Step One identification and Step Three subordination) become more difficult to avoid even with careful application, since the simple single-constraint model underlying the basic Five Focusing Steps requires greater adaptation in such environments.

### Related Topics

- Step One: Identifying the system constraint
- Step Three: Subordinating everything else to the constraint
- Step Five: Returning to Step One and avoiding inertia
- Local versus global performance metrics
- Change management and resistance layers in TOC (the Six Layers of Resistance)
- The Cost World versus the Throughput World