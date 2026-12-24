## Step Five: Returning to Step One and Avoiding Inertia

### Conceptual Foundation

Repeat is the fifth and final step of the Theory of Constraints' Five Focusing Steps, and it distinguishes TOC from a one-time improvement project by explicitly framing constraint management as a continuous, cyclical discipline — the Process of Ongoing Improvement (POOGI). After a constraint has been identified, exploited, subordinated to, and elevated, Step Five directs the organization to return to Step One and re-identify the system's constraint, since successful elevation frequently shifts the constraint to a different resource, policy, or the market itself. The step carries an explicit warning embedded in its formal statement: "if in the previous steps a constraint has been broken, go back to step one, but do not allow inertia to become the constraint."

**Key Points**

- Elevating a constraint sufficiently almost always causes the constraint to move elsewhere in the system; Step Five ensures this shift is detected and managed rather than left unaddressed.
- "Inertia" in this context refers to policies, metrics, mindsets, and organizational habits that were correctly established to manage the *previous* constraint but are never revisited after that constraint moves, becoming an unrecognized new constraint in their own right.
- The Five Focusing Steps are therefore not a linear, one-time project methodology but a cyclical management discipline intended to operate continuously (POOGI), with each cycle beginning again at Step One.

### Why Constraints Shift After Elevation

Per chain logic, once a constraint's capacity is elevated sufficiently to exceed the demand or requirement previously limiting the system, that resource is no longer the weakest link — some other resource, by definition, now holds that position. This is a direct mathematical consequence of the minimum-capacity relationship governing chain/system throughput:

$$\text{Constraint} = \arg\min_i(\text{Capacity}_i \text{ relative to demand})$$

When $\text{Capacity}_{\text{constraint}}$ is increased through elevation, the resource with the next-lowest relative capacity becomes the new $\arg\min$ — the new constraint. This is not a possibility to be anticipated cautiously; it is the expected and normal outcome of successful elevation, and Step Five exists specifically to ensure the organization does not continue operating as though the old constraint were still governing the system.

**Example**

A bottling line's capping station was identified as the constraint, exploited, subordinated to, and finally elevated by adding a second capping machine. Once the second machine is operational, capping capacity now exceeds the line's labeling station capacity. The labeling station — previously a non-constraint with ample spare capacity — is now the system's new constraint. If management continues to treat capping as the priority resource (continuing to buffer and schedule around it, while leaving labeling unmanaged), the system fails to capture the full benefit of the capping investment, since overall Throughput is now capped by labeling, not capping.

### The Specific Danger of Inertia

TOC's formal caution against "inertia becoming the constraint" refers to a distinct and commonly observed failure mode: even after a physical or policy constraint has genuinely shifted, the organizational structures built to manage the *previous* constraint — metrics, buffers, scheduling priorities, staffing assignments, approval workflows, cultural habits — often persist unchanged, because they were never designed to be revisited, or because revisiting them requires overcoming the same organizational resistance that made the original constraint difficult to elevate in the first place.

Inertia can manifest the new limiting factor in the system even when no physical or policy constraint would otherwise exist, making inertia itself a form of self-created constraint:

| Manifestation of Inertia | Effect |
| --- | --- |
| Buffers still sized and positioned for the old constraint | Excess buffer at a resource that is no longer the true bottleneck ties up WIP and lead time unnecessarily |
| Performance metrics still oriented around the old constraint's throughput | Management attention and incentives remain misdirected away from the new actual constraint |
| Scheduling and subordination rules unchanged | Non-constraint resources continue pacing to the old Drum, which is no longer the correct pacing resource |
| Organizational habits and communication patterns built around the old bottleneck | Escalation paths, staffing priorities, and cross-functional coordination remain misaligned with where the system now actually needs focus |
| Continued investment or attention directed at the (already-resolved) old constraint | Diminishing returns on further investment in a resource that is no longer limiting the system |

### Diagram: The Cyclical Nature of the Five Focusing Steps

```mermaid
flowchart TD
    S1["Step One: Identify the constraint"] --> S2["Step Two: Exploit the constraint"]
    S2 --> S3["Step Three: Subordinate everything else"]
    S3 --> S4["Step Four: Elevate the constraint"]
    S4 --> Q{"Has the constraint been broken - i.e., is it no longer the limiting factor?"}
    Q -->|Yes| I{"Are old metrics, buffers, and habits still in place from the prior constraint?"}
    I -->|Yes - INERTIA RISK| W["Warning: Inertia may become the new de facto constraint"]
    W --> S1
    I -->|No - structures updated| S1
    Q -->|No - constraint persists, needs further exploitation/elevation| S2
```

### Operationalizing Step Five: What "Repeat" Requires in Practice

**Key Points**

- **Scheduled re-diagnosis, not just reactive re-diagnosis**: Organizations practicing mature POOGI typically build periodic constraint re-identification into their management cycle (e.g., quarterly capacity-versus-demand review) rather than waiting for visible symptoms of a new bottleneck to force the issue.
- **Deliberate review of prior-constraint-era structures**: Following any successful elevation, a structured review of buffers, metrics, scheduling rules, and subordination policies tied to the old constraint should be conducted, explicitly asking whether each structure still serves the system's current constraint or was left in place purely out of habit.
- **Communicating the shift organizationally**: Because subordination (Step Three) required the whole organization to align behavior around the old constraint, Step Five's re-identification must be communicated clearly enough that departments understand *why* their previously correct priorities and metrics are now changing — otherwise, the very alignment achieved in Step Three becomes a source of resistance to the necessary re-alignment in the new cycle.
- **Avoiding premature declaration of "no constraint"**: Since every system has at least one constraint by logical necessity (a system with unlimited capacity everywhere would have unlimited output, which does not occur in practice), Step Five's re-diagnosis should never conclude that no constraint exists — only that the *location* of the constraint requires re-identification.

### Inertia as a Category of Constraint in Its Own Right

Some TOC literature and practitioners treat inertia itself as functionally equivalent to a policy constraint — a self-imposed limitation arising not from physical capacity or an explicit rule, but from the simple failure to revisit prior decisions once their original justification (the old constraint) no longer applies. Under this framing, "avoiding inertia" is not merely a caution appended to Step Five, but a recognition that organizational habit and structural persistence are themselves a recurring, generic source of constraints that the Five Focusing Steps' identification phase must specifically watch for, in addition to genuinely new physical or market limitations. [Inference: the degree to which inertia is treated as a distinct constraint category, versus simply a risk to be managed within existing categories, varies somewhat across TOC literature and training traditions.]

### Common Errors in Applying Step Five

**Key Points**

- **Treating the Five Focusing Steps as a one-time project**: Applying Identify through Elevate once, achieving a measurable Throughput gain, and then considering the initiative "complete" without returning to Step One abandons the continuous-improvement discipline that POOGI is designed to sustain.
- **Failing to detect a shifted constraint until performance visibly degrades**: Without proactive re-diagnosis, organizations often only recognize the constraint has moved after Throughput growth stalls or new symptoms (queues, expediting, missed due dates) emerge at the new bottleneck — a reactive posture that sacrifices the head start proactive re-identification would have provided.
- **Updating the constraint identification but not the supporting structures**: Correctly identifying that the constraint has shifted, but failing to also revise the buffers, metrics, and subordination rules built around the old constraint, produces a partial and internally inconsistent management system.
- **Allowing the *same* individuals or functions who resisted the previous elevation to also govern the re-identification process without structural safeguards**: Since inertia is often reinforced by the incentives and habits of those closest to the prior constraint's management, re-identification processes benefit from structured, criteria-based review rather than relying solely on the judgment of those most invested in the prior configuration. [Inference: the specific safeguards appropriate to prevent this are organization-specific and not prescribed as a fixed procedure by TOC theory itself.]

### Boundary Conditions

- The rate at which Step Five's re-diagnosis cycle should be repeated is not fixed by TOC theory and depends on the volatility of demand, product mix, and capacity in the specific system; highly dynamic environments may warrant near-continuous monitoring, while more stable systems may reasonably operate on a longer periodic review cycle. [Unverified: no universal cadence for re-diagnosis frequency is specified in core TOC literature; this is treated as a context-dependent management judgment.]
- In systems with multiple Capacity-Constrained Resources operating close to the primary constraint's capacity, Step Five's re-identification may reveal that more than one candidate constraint has emerged simultaneously, requiring the organization to apply judgment (or more advanced multi-constraint analysis) in selecting which to treat as the primary focus of the next cycle, rather than assuming a single clear successor constraint will always be evident.

### Related Topics

- Step One: Identifying the system constraint
- Step Four: Elevating the constraint
- The Process of Ongoing Improvement (POOGI) as a management discipline
- Capacity-Constrained Resources (CCRs) and multi-constraint environments
- Local versus global performance metrics
- Change management and resistance layers in TOC (the Six Layers of Resistance)