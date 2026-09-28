## Common Implementation Errors at Each Focusing Step


### Overview

The Five Focusing Steps (5FS) form the operational algorithm of the Theory of Constraints (TOC), used to systematically improve system Throughput ($T$) by managing the constraint that limits it. Despite the algorithm's apparent simplicity, field implementations fail regularly due to predictable, well-documented errors at each step. This reference catalogs the most common failure modes step-by-step, their root causes, their Throughput Accounting consequences, and standard corrective patterns.

**Refresher on the Five Focusing Steps:** (1) Identify the constraint; (2) Exploit the constraint; (3) Subordinate everything else to the constraint; (4) Elevate the constraint; (5) Return to step one, avoiding inertia. Each step depends on the prior step being executed correctly, so an error early in the sequence propagates and compounds through later steps.

### Errors at Step One: Identify

**Key Points**

- **Misidentifying a symptom as the constraint.** Teams frequently point to the resource with the largest visible queue, the loudest complaints, or the highest utilization report as "the constraint," when queue buildup can also result from batching policy, poor sequencing, or a genuinely unconstrained resource being fed erratically. A large queue is a symptom that must be traced to its cause, not treated as proof of constraint location.
- **Confusing a resource constraint with a market constraint.** If no internal resource is running at full capacity relative to demand, the constraint may be external (insufficient sales orders), and internal exploitation efforts will show zero throughput benefit. [Inference] This is one of the most consequential misidentifications because all downstream effort under steps two through four is wasted on internal resources when the real leverage point is demand generation or market strategy.
- **Assuming the constraint is stationary without verification.** Constraints often shift seasonally, or with product mix changes, since different products consume different ratios of resource time. A single-point-in-time identification, taken as permanent, misses these shifts.
- **Failing to distinguish physical constraints from policy constraints.** A resource may appear capacity-constrained when the actual limiting factor is a rule — for example, a shift-scheduling policy, an approval workflow, or a batch-size rule — governing how that resource is used. Elevating (adding capacity to) a resource whose real constraint is policy-based produces no throughput gain.

**Corrective pattern:** Constraint identification should be based on **capacity-versus-demand analysis** across every resource in the routing, ideally validated by observing where work-in-process inventory persistently accumulates *and* confirming that accumulation is not an artifact of batch or transfer policy.

### Errors at Step Two: Exploit

**Key Points**

- **Allowing the constraint to idle for non-constraint reasons.** Common causes include scheduling the constraint's breaks or shift changes without a dedicated relief plan, permitting upstream stock-outs to starve the constraint, or allowing changeovers to be sequenced without minimizing setup time. Every hour of constraint idle time is unrecoverable throughput loss for the entire system, since $T$ for the whole system is bounded by the constraint's output.
- **Running low-priority or defective work through the constraint.** If quality inspection occurs *after* the constraint rather than before it, defective units that are later scrapped have consumed irreplaceable constraint time — this is why TOC implementations typically insist on inspecting for quality **before** the constraint, not after.
- **Failing to prioritize product mix through the constraint.** Exploitation is not only about keeping the constraint busy — it is about ensuring the highest-$T$-per-constraint-minute products get priority when constraint capacity is scarce. Treating all work as equal priority sacrifices available throughput.
- **Conflating "keeping busy" with "exploiting."** Assigning the constraint additional low-value tasks to avoid visible idleness (rather than analyzing true bottleneck scheduling) can crowd out higher-throughput work.

**Corrective pattern:** Exploitation should combine (a) elimination of avoidable idle time, (b) pre-constraint quality gating, and (c) a Throughput-per-constraint-unit prioritization rule for scheduling mix through the resource.

### Errors at Step Three: Subordinate

This is the step where implementation failures are most frequently reported, because subordination requires non-constraint departments to accept **deliberate local inefficiency** in service of global throughput — a concept that runs counter to most traditional cost-accounting incentive structures.

- **Retaining local efficiency metrics on non-constraint resources.** If a non-constraint department is still measured and rewarded on machine utilization or units-per-hour, its managers will rationally keep producing even when subordination calls for controlled idleness. This is the single most cited implementation failure in TOC literature, since it directly pits the incentive structure against the required behavior.
- **Failure to implement a buffer mechanism (e.g., Drum-Buffer-Rope).** Without a formal buffer sized and placed in front of the constraint, subordination has no operational mechanism — non-constraint resources continue releasing material based on their own local schedule rather than the constraint's pace ("the drum").
- **Over-producing at non-constraint resources "to be safe."** This creates excess Inventory ($I$) without raising system $T$, directly increasing carrying costs and cluttering the shop floor with work-in-process that cannot be sold faster than the constraint allows.
- **Under-protecting the constraint with insufficient buffer.** The opposite error: buffers sized too small leave the constraint vulnerable to statistical fluctuation and dependent-event variability in upstream resources, causing exactly the idle time step two sought to eliminate.
- **Failing to communicate the "why" to non-constraint teams.** Subordination instructions issued without explaining the systemic logic are frequently reversed by well-intentioned local managers optimizing their own area.

**Corrective pattern:** Implement Drum-Buffer-Rope scheduling formally, replace local efficiency KPIs on non-constraints with throughput-oriented or buffer-status metrics, and explicitly communicate that idle non-constraint capacity is an intended design outcome, not a failure.

### Errors at Step Four: Elevate

**Key Points**

- **Elevating before exhausting exploitation and subordination.** Because elevation typically requires capital expenditure (new equipment, additional headcount, overtime, outsourcing), jumping to elevation before fully exploiting existing capacity wastes capital on a problem that could have been solved for free.
- **Elevating the wrong resource.** If identification (step one) was flawed, elevation investment lands on a non-constraint, producing zero throughput improvement despite real spending — an outcome directly visible in the Throughput Accounting equation, since Operating Expense ($OE$) rises without a corresponding rise in $T$.
- **Over-elevating.** Investing enough capacity that the constraint moves to a different resource, without recognizing the shift is imminent, leading to a rapid, unplanned second constraint transition.
- **Ignoring the capital cost against Throughput gain.** Elevation decisions should be evaluated using $\Delta T$ against $\Delta I$ and $\Delta OE$, i.e., net profit and return on investment implications, not simply "more capacity is better." A poorly evaluated elevation can increase $OE$ faster than it increases $T$, reducing Net Profit ($NP = T - OE$) despite raising nominal capacity.

**Corrective pattern:** Elevation should only proceed after confirming steps two and three have been fully executed, should be evaluated financially using $\Delta T$, $\Delta I$, $\Delta OE$, and should include a plan for what to monitor as capacity increases, in anticipation of the constraint shifting elsewhere.

### Errors at Step Five: Return to Step One, Avoid Inertia

- **Treating the 5FS as a one-time project rather than a cycle.** Organizations that successfully complete one pass often stop, declaring the improvement initiative "done," rather than re-triggering step one to find the newly emerged constraint.
- **Leaving old-constraint policies in place (the inertia failure).** Buffer locations, batch sizes, and performance metrics calibrated to the former constraint remain active after the constraint moves, becoming a policy constraint that limits the *new* configuration.
- **Failing to re-identify quickly, causing a leadership vacuum at the new constraint.** If nobody explicitly re-runs step one, the new constraint may go unmanaged, unexploited, and unsubordinated — reverting the system to pre-TOC, locally-optimized behavior.
- **Sunk-cost resistance to abandoning focus on the old constraint.** Because elevation of the prior constraint often involved a capital investment, decision-makers may resist redirecting management attention to a new constraint location.

**Corrective pattern:** Institutionalize a formal review checkpoint after every elevation event that explicitly re-runs constraint identification and audits all policies, buffers, and metrics tied to the prior constraint for removal or adjustment.

### Cross-Cutting / Systemic Errors

Certain errors are not confined to a single step but undermine the entire 5FS cycle:

- **Using cost-accounting logic instead of throughput-accounting logic to evaluate decisions.** Cost accounting allocates fixed overhead per unit and encourages local cost minimization, which frequently conflicts with global throughput maximization — the central conceptual conflict TOC is designed to resolve.
- **Applying the 5FS to multiple "constraints" simultaneously.** TOC's core premise is that a system has exactly one true constraint at a time (in a single, non-network-flow system); attempting to manage several "constraints" in parallel dilutes exploitation and subordination efforts and typically indicates a misidentification error in step one.
- **Lack of executive sponsorship for subordination decisions.** Because step three routinely requires cross-departmental cooperation and reversal of local incentive structures, implementations lacking senior authority to enforce subordination tend to revert to local optimization within a few cycles.

### Diagram: Error Propagation Through the Cycle

```mermaid
flowchart TD
    S1[Step 1: Identify] -->|Error: Symptom mistaken for constraint| E1[Wrong resource targeted]
    E1 --> S2[Step 2: Exploit]
    S2 -->|Error: Constraint allowed to idle| E2[Throughput loss, unrecoverable]
    E2 --> S3[Step 3: Subordinate]
    S3 -->|Error: Local efficiency metrics retained| E3[Non-constraints overproduce, Inventory rises]
    E3 --> S4[Step 4: Elevate]
    S4 -->|Error: Elevate before exploiting| E4[Capital spent, no Throughput gain]
    E4 --> S5[Step 5: Return, Avoid Inertia]
    S5 -->|Error: Old policies retained| E5[Inertia becomes new constraint]
    E5 -.->|Cycle fails to restart cleanly| S1
```

### Diagnostic Reference Table (Textual)

**Example**

A condensed diagnostic mapping of step to failure mode to detection signal:

- Step 1 failure detection signal: constraint identified does not match the resource with sustained 100% capacity utilization against demand.
- Step 2 failure detection signal: constraint resource shows idle time in production logs not attributable to planned maintenance.
- Step 3 failure detection signal: non-constraint work-in-process inventory levels rising despite stable or declining constraint throughput.
- Step 4 failure detection signal: capital expenditure approved without a documented $\Delta T$, $\Delta I$, $\Delta OE$ analysis.
- Step 5 failure detection signal: performance metrics or buffer locations unchanged for more than one full elevation cycle.

### Conclusion

Most reported TOC implementation failures do not stem from misunderstanding the Five Focusing Steps conceptually, but from organizational and incentive-structure resistance at the point where the steps require counter-intuitive behavior — most acutely at step three (subordination), where deliberate local idleness conflicts with traditional efficiency metrics, and step five (avoiding inertia), where organizational habit resists re-triggering the cycle. [Inference] Because these failures are behavioral and structural rather than technical, corrective patterns generally require accompanying changes to performance metrics and management sponsorship, not merely procedural retraining on the 5FS algorithm itself.

**Related Topics**

- Drum-Buffer-Rope (DBR) scheduling mechanics and buffer management
- Throughput Accounting metrics: $T$, $I$, $OE$, and Net Profit ($NP = T - OE$)
- Policy constraints versus physical constraints
- Local optimization versus global optimization and its incentive-metric roots
- The Thinking Processes (Current Reality Tree) for root-causing implementation resistance
- Change management and executive sponsorship in constraint-based improvement programs