## Failure to Sustain the Process of Ongoing Improvement


### Definition and Core Problem

The Process of Ongoing Improvement (POOGI) is the Theory of Constraints' term for the continuous, cyclical application of the Five Focusing Steps to a system's constraint. Failure to sustain POOGI refers to the well-documented pattern in which organizations successfully identify and exploit a constraint once, achieve a measurable performance gain, and then fail to repeat the cycle — allowing the improvement to stagnate or regress. This is distinct from failing to start improvement; it is a failure of institutional persistence after initial success.

**Key Points**

- POOGI is inherently cyclical, not a one-time project with a defined end date.
- The failure mode occurs specifically after Step 4 (Elevate) or a successful Step 2 (Exploit), when organizations treat the resulting gain as a permanent, final state.
- The underlying cause is almost always organizational and behavioral, not technical — the analytical method (TOC) is rarely the point of failure.

### The Five Focusing Steps as a Refresher

A concise refresher on the cycle whose repetition is being neglected: (1) Identify the constraint — the resource or policy limiting system Throughput; (2) Exploit the constraint — extract maximum output from it without capital investment; (3) Subordinate everything else — align all non-constraint resources to support the constraint's schedule; (4) Elevate the constraint — invest capital to increase its capacity if exploitation and subordination are insufficient; (5) Return to Step 1, because elevating or exploiting a constraint typically causes the constraint to shift elsewhere in the system.

```mermaid
flowchart TD
    A[1. Identify Constraint] --> B[2. Exploit Constraint]
    B --> C[3. Subordinate Non-Constraints]
    C --> D[4. Elevate Constraint]
    D --> E{Constraint Broken?}
    E -->|Yes| F[Return to Step 1: Identify New Constraint]
    E -->|No| B
    F -.->|Failure Point: Organization stops here| G[Inertia sets in — improvement halted]
```

**Key Points**

- The diagram's failure point (dashed line) is where most organizations disengage from the cycle.
- Goldratt explicitly warned against "inertia" as the sixth and most dangerous constraint — the tendency of policies, measurements, and mindsets to persist after the physical or policy constraint that justified them has moved.

### Root Causes of Failure to Sustain

**Key Points**

- **Complacency after early wins**: A single successful pass through Exploit and Subordinate often produces a dramatic, highly visible Throughput increase. Management frequently interprets this as "the problem is solved" rather than "the constraint has moved."
- **Policy constraints replacing physical constraints**: Once a physical bottleneck (a machine, a workstation) is elevated, the new constraint is frequently a policy — a batch-sizing rule, an approval process, a measurement system — that is harder to see and diagnose than a physical resource, so organizations fail to recognize Step 1 needs to restart.
- **Reversion of subordination decisions**: Departments that were asked to run below their local efficiency during Step 3 often resume the misapplied local efficiency behaviors once management attention moves elsewhere, because underlying incentive structures were never changed.
- **Absence of a formal review cadence**: Without a scheduled recurrence of Step 1 (e.g., quarterly constraint reassessment), there is no organizational trigger to restart the cycle.
- **Loss of the improvement champion**: TOC implementations are frequently driven by a single internal champion or external consultant; when that person leaves or is reassigned, the cycle loses its institutional driver.
- **Measurement systems reverting to cost-world metrics**: If Throughput, Inventory, and Operating Expense (T, I, OE) reporting was introduced temporarily for the initiative but standard cost-accounting reports remain the primary management tool, attention naturally drifts back to the old metrics once the initiative's visibility fades.

### Mechanism: How Sustained Gains Erode

$$\Delta T_{t} = \Delta T_{initial} \times e^{-\lambda t}$$

[Speculation] This decay is not a formally derived TOC equation but a simplified illustrative model: it captures the commonly observed pattern in which an initial Throughput gain $\Delta T_{initial}$ erodes over time $t$ at some organizational "decay rate" $\lambda$ driven by policy reversion and inertia, rather than a validated empirical constant from TOC literature.

The mechanism typically unfolds as:

1. Constraint is identified and exploited; Throughput rises measurably.
2. Success is reported; management attention and formal review cadence taper off.
3. The constraint moves (per TOC theory, it always moves once addressed) to a new physical resource or, more often, a policy.
4. Because Step 1 is not repeated, the new constraint goes unmanaged.
5. Non-constraint resources — no longer subject to subordination discipline — drift back to locally optimizing behavior.
6. System Throughput plateaus or declines toward the pre-initiative baseline, while Inventory and Operating Expense creep upward.

### Illustrative Example

A distribution company identifies its warehouse picking station as the constraint, exploits it (staggered shifts, priority picking rules), and subordinates inbound receiving to feed it at the correct pace. Throughput rises 22% in the first quarter.

| Quarter | Constraint Status | Throughput Trend | Organizational Action |
| --- | --- | --- | --- |
| Q1 | Picking station identified, exploited | +22% | Formal TOC review weekly |
| Q2 | Constraint shifts to outbound loading dock (unrecognized) | +3% | Review cadence reduced to monthly |
| Q3 | Loading dock constraint unmanaged; receiving reverts to batch-optimizing for its own efficiency | -5% | No formal constraint review held |
| Q4 | System Throughput near pre-initiative baseline | -9% | Initiative considered "complete" and closed out |

**Output**

- Peak Throughput gain achieved: +22% (Q1)
- Throughput at Q4: near baseline, a net erosion of the entire initial gain
- Root cause: failure to repeat Step 1 (Identify) after the constraint moved, compounded by discontinued review cadence

### Distinguishing Failure to Sustain from Related Pitfalls

| Pitfall | Point of Failure in the Cycle | Primary Symptom |
| --- | --- | --- |
| Failure to sustain ongoing improvement | After a successful cycle, at the return to Step 1 | Initial gains erode over subsequent quarters |
| Misapplied local efficiency KPIs | During Step 3 (Subordinate) | Non-constraints overproduce from the start, constraint never fully exploited |
| Failure to identify the true constraint | At Step 1, initial pass | No improvement observed even before any sustainment question arises |
| Resistance to change / "six layers of resistance" | Throughout, especially before Step 2 | Initiative stalls before any measurable gain occurs |

### Organizational Countermeasures

**Key Points**

- Institutionalize a recurring, calendared constraint-identification review (e.g., monthly or quarterly), independent of any single champion's presence.
- Convert Throughput, Inventory, and Operating Expense reporting into the standing management dashboard rather than a temporary initiative artifact, so attention does not require special reinforcement to persist.
- Explicitly communicate, at the close of each successful cycle, that the constraint has moved rather than been eliminated — reframing "success" as "the next constraint is now findable" rather than "the project is done."
- Redesign local performance incentives (the same incentives driving misapplied local efficiency KPIs) concurrently with subordination decisions, so that reverting to old behavior is not the path of least resistance once attention fades.
- Document policy constraints explicitly when they are identified, since they are less visually obvious than physical bottlenecks and more easily forgotten once the review cadence lapses.

[Inference] Organizations with a designated, ongoing role (rather than a project-based team) responsible for constraint management appear more likely to sustain POOGI over multiple cycles, though the degree of this effect is context-dependent and not quantified by a standardized cross-industry benchmark.

### Conclusion

Failure to sustain the process of ongoing improvement is fundamentally a failure to treat the Five Focusing Steps as a permanent operating discipline rather than a discrete project with a completion date. Because TOC theory holds that removing one constraint necessarily reveals another, any organization that stops cycling back to Step 1 after an initial win is guaranteed — not merely likely — to see its constraint go unmanaged again, with the attendant risk that earlier Throughput gains erode as subordination discipline and measurement focus lapse.

**Related Topics**

- The Five Focusing Steps in depth (Identify, Exploit, Subordinate, Elevate, Repeat)
- Policy constraints versus physical constraints
- The six layers of resistance to change (Goldratt)
- Throughput, Inventory, and Operating Expense as a standing management dashboard
- Building organizational constraint-review cadences and governance structures