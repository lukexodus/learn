## Step Four: Elevating the Constraint

### Conceptual Foundation

Elevate is the fourth of the Theory of Constraints' Five Focusing Steps. It is invoked only after the constraint has been identified (Step One), exploited to its maximum output using existing capacity (Step Two), and the rest of the system has been subordinated to support that exploited output (Step Three). Elevation means increasing the constraint's capacity through investment — capital expenditure, additional headcount, new equipment, outsourcing, or structural policy change — and is deliberately positioned last among the capacity-increasing options precisely because it typically requires spending money, whereas Exploitation and Subordination do not.

**Key Points**

- Elevation should never be the first response to a capacity shortfall; TOC explicitly sequences it after Exploit and Subordinate to avoid spending capital on capacity that a properly exploited and subordinated system might not have actually needed.
- Elevating the constraint means adding capacity specifically at the constraint — not distributing investment evenly across the system, since capacity added anywhere else does not increase system Throughput.
- Once elevation succeeds in sufficiently increasing the constraint's capacity, the constraint may move elsewhere in the system, triggering Step Five (Repeat) and a fresh identification cycle.

### Why Elevation Is Sequenced Last

The economic logic behind placing Elevation fourth, rather than first, rests on the principle that capital should be spent only after cost-free or low-cost capacity gains (Exploitation) have been captured. A constraint that appears to require additional capacity may, in fact, already have substantial hidden capacity available through:

- Eliminating idle time caused by scheduling gaps, changeovers, or staffing misalignment (Exploitation)
- Removing non-essential work from the constraint that could be offloaded to non-constraint resources (Exploitation)
- Preventing defective or unnecessary units from consuming constraint time (Exploitation)
- Ensuring the rest of the system feeds the constraint reliably via buffering, so no constraint time is lost to starvation (Subordination)

Only once these no-capital or low-capital measures have been exhausted, and the constraint's exploited-and-subordinated capacity still falls short of what the system's goal requires, does Elevation become the economically justified next step. Skipping directly to Elevation risks spending capital to add capacity that proper Exploitation would have revealed was unnecessary — effectively paying to solve a problem that management practices, not physical capacity, had actually caused.

$$\text{Elevate only if: } \text{Required Capacity} > \text{Exploited-and-Subordinated Capacity}$$

### Elevation Tactics

| Tactic | Mechanism | Typical Consideration |
| --- | --- | --- |
| Add equipment/machine capacity | Purchase or lease additional units of the constraining equipment | High capital cost; requires ROI justification via increased $T$ |
| Add labor/headcount at the constraint | Hire additional operators, add shifts, or extend working hours at the constrained resource | Lower capital cost than equipment; may have faster implementation timeline |
| Outsource constraint work | Subcontract a portion of the constraint's workload to an external supplier | Adds Operating Expense (or Totally Variable Cost) but can rapidly relieve capacity pressure without capital investment in owned equipment |
| Invest in faster/higher-throughput technology | Replace or upgrade the constraint's equipment with higher-capacity technology | May combine elevation with exploitation gains (faster cycle time also reduces per-unit constraint time consumption) |
| Change the constraining policy | Revise or eliminate a policy constraint identified in Step One (batch-size rules, approval workflows, measurement systems) | Often the lowest-cost elevation option when the constraint is non-physical; may require organizational change management rather than capital |
| Cross-train and reallocate skilled labor | Increase the pool of workers qualified to operate the constraining resource, enabling more flexible staffing | Addresses labor-specific constraints without necessarily requiring new equipment |

### Financial Justification for Elevation Investment

Because Elevation typically requires capital expenditure, TOC evaluates elevation decisions using Throughput Accounting rather than traditional payback-period or cost-reduction logic. An elevation investment is justified when the increase in system Throughput it enables exceeds the increase in Operating Expense (and any Investment) it requires, over a relevant time horizon.

$$\Delta \text{Net Profit} = \Delta T - \Delta OE$$



$$\Delta \text{ROI} = \frac{\Delta T - \Delta OE}{\Delta I}$$

**Example**

A bottling line's capping station is the identified constraint, exploited and subordinated but still unable to meet market demand. Adding a second capping machine costs $180,000 (increasing $I$ and generating additional depreciation-related $OE$), but the added constraint capacity allows the system to fulfill an additional $40,000/month of previously unmet market demand at a Throughput margin of 60% ($24,000/month of additional $T$). Assuming the added $OE$ from operating the second machine (labor, maintenance, utilities) is $6,000/month, the net monthly profit gain is $18,000/month — recovering the $180,000 investment in approximately 10 months, and continuing to generate Net Profit and ROI improvement thereafter as long as the new capacity remains needed and utilized. [Inference: this calculation assumes stable demand and constraint conditions over the relevant period; actual payback would vary with real demand fluctuation and whether the constraint subsequently shifts elsewhere.]

### Elevation of Policy Constraints

When the constraint identified in Step One is a policy rather than a physical resource, Elevation typically means directly changing or eliminating the constraining rule, procedure, or measurement system — an action that often requires organizational and behavioral change management rather than capital investment.

**Example**

A services firm's approval workflow requires every proposal above a low dollar threshold to be reviewed by a single senior partner, creating delays that limit the firm's ability to close new business (the true system constraint is the approval policy, not any physical resource). Elevation in this case consists of raising the approval threshold, delegating approval authority to additional qualified staff, or restructuring the review process — none of which require capital expenditure, but all of which require organizational buy-in and, frequently, addressing underlying risk-aversion or governance concerns that motivated the original policy.

Because policy-constraint elevation frequently involves changing entrenched norms, incentive systems, or governance structures, it is often described in TOC literature as facing greater organizational resistance than physical-capacity elevation, even though it may require less financial investment. [Inference: the relative difficulty of policy-constraint versus physical-constraint elevation varies by organizational culture and is not a fixed, universally quantifiable comparison.]

### Diagram: Elevation Decision Sequence

```mermaid
flowchart TD
    A[Constraint fully exploited - Step Two complete] --> B[System fully subordinated to constraint - Step Three complete]
    B --> C{Does exploited-and-subordinated capacity meet required demand?}
    C -->|Yes| D[No elevation needed - constraint capacity sufficient]
    C -->|No| E{Is the constraint physical or policy-based?}
    E -->|Physical| F[Evaluate elevation options: add equipment, labor, outsourcing]
    E -->|Policy| G[Evaluate policy change: revise rule, delegate authority, change measurement]
    F --> H[Justify via Throughput Accounting: Delta T minus Delta OE, ROI on Delta I]
    G --> H
    H --> I{Investment justified and approved?}
    I -->|Yes| J[Implement elevation]
    I -->|No| K[Constraint capacity remains limited - market constraint may effectively apply]
    J --> L[Proceed to Step Five: Repeat - re-identify constraint]
```

### The Risk of Over-Elevation

**Key Points**

- Elevating a constraint beyond what is needed to meet current and reasonably anticipated future market demand converts the internal capacity constraint into a market constraint, potentially leaving expensive new capacity underutilized.
- Because elevation typically involves durable capital investment, over-elevation is harder to reverse than an exploitation or subordination misstep, making accurate demand forecasting and capacity sizing particularly important before committing to elevation investment.
- Elevating too aggressively can also shift the constraint to an unexpected location in the system faster than management systems (metrics, scheduling, subordination practices) are prepared to adapt, temporarily degrading system performance until the new constraint is properly identified and managed. [Inference: the specific risk and adjustment period following a constraint shift depends on organizational agility and monitoring practices, which vary by context.]

### Common Errors in Elevation

**Key Points**

- **Elevating before fully exploiting**: Investing capital in additional capacity when idle time, quality losses, or misallocated work at the current constraint had not yet been addressed, resulting in unnecessary expenditure.
- **Elevating the wrong resource**: Adding capacity to a resource that appeared constrained locally but was not, in fact, the true system constraint (often due to inadequate Step One diagnosis), producing no system Throughput improvement despite the investment.
- **Failing to anticipate the next constraint**: Successfully elevating the current constraint without any plan for identifying and managing the new constraint that will emerge, allowing management attention to lapse into inertia (the specific risk addressed by Step Five, Repeat).
- **Using traditional cost-based justification instead of Throughput Accounting**: Evaluating elevation investment using local cost/efficiency metrics or standard payback-period analysis that ignores system-wide Throughput impact, potentially approving investments that don't move system-level Net Profit or rejecting investments that would.

### Boundary Conditions

- Elevation decisions in capital-intensive industries (heavy manufacturing, infrastructure) typically involve longer lead times and larger, less reversible investments than in labor-intensive or service-oriented environments, meaning the exploitation-before-elevation sequencing carries proportionally higher financial stakes in such contexts. [Unverified: the specific magnitude of this difference across industries is not quantified within TOC theory itself.]
- When multiple Capacity-Constrained Resources (CCRs) exist near the primary constraint's capacity level, elevating the primary constraint alone may quickly reveal a CCR as the new constraint, requiring elevation planning to consider the broader capacity profile of the system rather than the single most limiting resource in isolation.

### Related Topics

- Step Three: Subordinating everything else to the constraint
- Step Five: Repeat the process without letting inertia become the constraint
- Throughput Accounting: T, I, OE, and investment justification
- Policy constraints versus physical constraints
- Capacity-Constrained Resources (CCRs) and multi-constraint environments
- Capital budgeting and ROI analysis under Throughput Accounting