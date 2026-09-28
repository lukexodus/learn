## MPS Stability, Freezing, and Rescheduling Policies


### Definition and Purpose

MPS stability refers to the degree to which a Master Production Schedule remains consistent over successive planning cycles, avoiding disruptive, frequent changes that cascade instability through MRP to component orders, supplier commitments, and shop floor execution. Freezing and rescheduling policies are the formal mechanisms — building directly on the Demand Time Fence and Planning Time Fence concepts — by which organizations deliberately constrain how and when the MPS can change, trading some responsiveness to new information for the operational predictability that Purchasing, Production, and Suppliers depend on to execute reliably.

This topic extends the time fence framework into the broader phenomenon of **system nervousness**: the tendency of planning systems to generate frequent, often disproportionate changes to schedules and orders in response to relatively minor input changes, and the policies designed specifically to manage and dampen that tendency.

### System Nervousness: The Core Problem

```mermaid
flowchart TD
    A[Small Change in Forecast or Order] --> B[MPS Regenerated]
    B --> C[MRP Re-Explodes Through BOM]
    C --> D[Component Planned Orders Change]
    D --> E[Supplier Orders Rescheduled/Changed]
    E --> F[Shop Floor Priorities Disrupted]
    F --> G[Amplified Disruption Relative to Original Small Change]
```

**Key Points**

- System nervousness occurs because the MPS sits at the top of a cascading planning structure — a small change at the top can trigger disproportionately large downstream changes as it explodes through multiple BOM levels, each with its own lead time and lot sizing effects that can amplify rather than dampen the original change.
- Nervousness is particularly problematic for items with **long cumulative lead times** and **complex, multi-level Bills of Material**, since more downstream orders and commitments exist to be disrupted by a single upstream change.
- Left unmanaged, nervousness erodes trust in the planning system itself — planners and suppliers begin to discount or ignore schedule signals they've learned are unreliable, undermining the entire premise of a formal planning system providing a single source of scheduling truth.

### Freezing Policies

**Key Points**

- **Frozen zone (inside the Demand Time Fence)**: As established in the time fence framework, the MPS within this near-term zone is treated as firm/frozen — changes require formal exception approval rather than being permitted through normal system regeneration logic.
- **Freeze horizon length**: Typically set based on cumulative lead time considerations, but the specific length involves a genuine trade-off: a longer freeze horizon provides more execution stability but reduces the ability to respond to legitimate demand changes; a shorter freeze horizon is more responsive but risks more frequent disruptive changes.
- **Partial freezing / firming individual orders**: Rather than freezing an entire time bucket uniformly, some systems support firming individual MPS order lines (a "firm planned order" designation) that resist automatic system regeneration even if it falls technically within an otherwise flexible zone — giving master schedulers more granular control than a single company-wide freeze fence.
- **Freeze policy differentiation by item**: Since different items have different cumulative lead times, BOM complexity, and demand volatility, applying a uniform freeze horizon across all items (rather than differentiating by item characteristics) can either unnecessarily freeze fast-moving, low-complexity items or leave complex, long-lead-time items dangerously exposed to late changes. [Inference: the degree to which organizations actually differentiate freeze policy by item varies with system capability and planning maturity]

### Rescheduling Policies

**Key Points**

- **Rescheduling messages**: Standard MRP/MPS logic generates exception messages ("reschedule in," "reschedule out," "cancel") when the timing of an existing order no longer aligns with the current net requirement pattern — rescheduling *policy* governs how these system-generated messages are handled, particularly for orders inside sensitive time zones.
- **Reschedule-in vs. reschedule-out asymmetry**: Rescheduling an order to an *earlier* date ("reschedule in") is generally more disruptive and often less feasible than rescheduling to a *later* date ("reschedule out"), since pulling in a date may require material or capacity that isn't actually available sooner — policies often apply stricter review to reschedule-in messages than reschedule-out messages.
- **Automatic vs. manual reschedule execution**: Systems can be configured to automatically execute rescheduling suggestions beyond the Planning Time Fence (consistent with the liquid zone's general policy of allowing automatic changes) while requiring manual planner review and approval for any rescheduling suggestion falling within or near the frozen/trading zones.
- **Batch vs. continuous regeneration**: Some planning approaches regenerate the full MRP/MPS plan only periodically (e.g., weekly, aligned to a "regenerative" MRP run) rather than continuously reacting to every transaction ("net change" MRP), which itself is a stability-oriented policy choice — regenerative approaches trade some responsiveness for more predictable, batch-controlled schedule changes. [Inference: the choice between regenerative and net-change MRP approaches is largely a legacy architectural distinction, and most modern ERP/APS systems support configurable regeneration triggers rather than being strictly one or the other]

### Illustrative Comparison: Reschedule Message Handling by Zone

| Time Fence Zone | Reschedule-Out Message | Reschedule-In Message | Cancel Message |
| --- | --- | --- | --- |
| Frozen (inside DTF) | Requires exception approval | Requires exception approval (higher scrutiny) | Requires exception approval |
| Trading (DTF to PTF) | Master scheduler review | Master scheduler review (higher scrutiny) | Master scheduler review |
| Liquid (beyond PTF) | Generally automatic | Generally automatic | Generally automatic |

### Techniques for Managing Nervousness Beyond Time Fences

**Key Points**

- **Firm planned orders**: As noted above, designating specific orders as firm (immune to automatic system rescheduling) regardless of their position relative to time fences, giving planners a targeted stability tool for specific critical items or orders.
- **Planning at a higher level (aggregation)**: Since aggregated forecasts are inherently more stable than individual item forecasts (a direct consequence of the statistical smoothing principle discussed in Product Family Definition and Aggregation), Two-Level Master Scheduling itself functions as a nervousness-reduction technique by shifting forecast volatility to a level (options/modules) where it is naturally dampened.
- **Safety stock and safety time**: Carrying a buffer of either extra inventory (safety stock) or extra planned lead time (safety time) can absorb minor demand fluctuations without triggering a schedule change, functioning as a shock absorber against small-scale nervousness triggers.
- **Lot sizing policy choice**: As discussed in Order Policies and Lot Sizing in the MPS, lot sizing techniques that aggregate requirements over a longer interval (POQ, FOQ) inherently produce fewer, less frequent order changes compared to lot-for-lot, which regenerates a new order with every net requirement shift.

```mermaid
flowchart TD
    A[Nervousness Management Toolkit] --> B[Time Fences: Frozen/Trading/Liquid Zones]
    A --> C[Firm Planned Orders: Order-Specific Stability]
    A --> D[Two-Level Scheduling: Plan at More Stable Aggregation Level]
    A --> E[Safety Stock/Safety Time: Absorb Minor Fluctuations]
    A --> F[Lot Sizing Policy: Reduce Order Change Frequency]
```

### Balancing Stability and Responsiveness: A Governance Question

**Key Points**

- Excessive freezing/stability-seeking carries its own cost: an organization that never adapts its schedule to genuine, significant demand shifts will experience service failures or excess inventory just as surely as one with excessive nervousness — stability policy is fundamentally a trade-off, not a one-directional goal to maximize.
- Decisions about freeze horizon length, exception approval authority, and rescheduling automation thresholds are properly governance decisions (see Executive Decision Making and Governance), since they involve trading off Sales' desire for responsiveness against Operations' and Purchasing's need for execution stability — a classic cross-functional tension that benefits from explicit policy rather than ad hoc case-by-case negotiation.
- Monitoring **schedule change frequency and magnitude** as a process health metric (analogous to the process health metrics discussed for S&OP) provides an objective basis for periodically reassessing whether current freeze/rescheduling policies are appropriately calibrated, rather than relying on anecdotal complaints from Purchasing or Sales.

### Common Pitfalls

- **No formal freeze policy at all**: Allowing the MPS to regenerate freely in response to every forecast or order change, without any frozen or trading zone concept, is a primary root cause of severe system nervousness and unreliable supplier/production commitments.
- **Freeze horizon disconnected from actual lead times**: Setting freeze/time-fence boundaries arbitrarily (e.g., a fixed calendar period applied company-wide) rather than grounding them in actual cumulative lead time data undermines the logical basis for the policy and can freeze the schedule either too long or too short relative to genuine commitment points.
- **Excessive firm planned order usage as a workaround**: Overusing firm planned order designations to manually stabilize a schedule that is otherwise poorly time-fenced can mask an underlying, unaddressed nervousness problem rather than solving it structurally.
- **Ignoring the reschedule-in/reschedule-out asymmetry**: Treating both types of rescheduling messages with equal scrutiny (or equal automation) fails to reflect that pulling a date in is generally far riskier and less feasible than pushing a date out, potentially leading planners to accept infeasible reschedule-in suggestions without adequate review.

**Conclusion**

MPS stability, freezing, and rescheduling policies together form the practical governance layer that manages the inherent tension between responsiveness to new demand information and the execution predictability that Purchasing, Production, and Suppliers require. Effective policy — grounded in actual lead time data, differentiated appropriately by item and time zone, and periodically reassessed against schedule change metrics — prevents the schedule from becoming either dangerously rigid or destructively nervous.

### Related Topics

- Demand Time Fence and Planning Time Fence
- Order Policies and Lot Sizing in the MPS
- Purpose and Role of the Master Production Schedule
- Planning Bills and Two Level Master Scheduling
- S&OP Metrics and Performance Reviews
- Executive Decision Making and Governance