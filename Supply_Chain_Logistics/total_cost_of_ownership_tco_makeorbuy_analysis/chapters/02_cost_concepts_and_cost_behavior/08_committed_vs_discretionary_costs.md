## Committed vs Discretionary Costs

### Overview

Committed and discretionary cost classification addresses the time-flexibility dimension of cost management: how quickly and easily can a cost be changed once a decision has been made? This dimension is distinct from, but interacts with, avoidability (Item "Avoidable vs Unavoidable Costs") and cost behavior (Item "Fixed, Variable, and Semi Variable Costs") — a cost can be avoidable in the long run but committed in the short run, which materially affects how quickly a TCO reduction strategy can take effect.

### Definitions

**Committed Cost**: A cost arising from an organization's ownership of assets, prior contractual obligations, or structural capacity decisions, which cannot be significantly altered in the short term without incurring substantial disruption or penalty. Committed costs reflect past strategic decisions whose cost consequences persist over a defined future period.

**Discretionary Cost** (also called managed or programmed cost): A cost arising from periodic management decisions about spending levels, which can be adjusted up or down in the short term based on current budget priorities, without a structural or contractual constraint forcing a specific amount.

### Key Distinguishing Characteristic: Adjustment Timeframe

|  | Committed Cost | Discretionary Cost |
| --- | --- | --- |
| Origin | Prior capacity or contractual decisions | Current-period management judgment |
| Short-term adjustability | Low — locked in by contract or structure | High — can be increased, decreased, or eliminated by decision |
| Typical review cycle | Long-term (contract term, asset life) | Short-term (annual budget cycle or shorter) |
| Relationship to output/activity | Often fixed regardless of activity level | Set independent of activity level, but by choice rather than structural necessity |

### Typical Examples

**Committed Costs**:

- Multi-year software licensing agreements with fixed terms
- Long-term facility leases
- Salaries of permanent staff under employment protections or notice-period obligations
- Depreciation on already-purchased capital equipment
- Debt service on financing used to acquire infrastructure

**Discretionary Costs**:

- Training and professional development budgets
- Research and development spending not tied to a committed project
- Marketing and promotional spend
- Optional software add-ons or premium support tiers renewed annually
- Consulting engagements for non-critical improvement initiatives

### Relevance to TCO and Make-or-Buy Timing

This classification matters for TCO analysis in two specific ways:

#### 1. Realism of Near-Term Cost Reduction Estimates

When a make-or-buy or system-replacement decision projects cost savings, committed costs impose a floor on how quickly those savings can materialize. A cost that appears "avoidable" in the abstract (Item "Avoidable vs Unavoidable Costs") may still be committed for the remaining term of an existing contract, meaning the actual TCO reduction only begins after that commitment period ends.

$$\text{Realizable Savings}_{t} = \begin{cases} 0 & \text{if } t < \text{Commitment End Date} \\ \text{Full Avoidable Amount} & \text{if } t \geq \text{Commitment End Date} \end{cases}$$

#### 2. Distinguishing True Flexibility from Apparent Flexibility

Discretionary costs are the primary lever available for near-term cost adjustment, since they can be changed within the current budget cycle without penalty. TCO models used for short-horizon cost-reduction planning should separate committed costs (which define a near-term cost floor) from discretionary costs (which represent actual near-term flexibility).

### Interaction with Other Cost Classifications

A cost's position across the dimensions covered in this chapter is independent but often correlated. The following matrix illustrates typical (not universal) correlations:

|  | Typically Committed | Typically Discretionary |
| --- | --- | --- |
| **Typically Fixed** | Multi-year lease (fixed, committed) | Annual training budget (fixed for the year, but discretionary at renewal) |
| **Typically Variable** | Take-or-pay usage contract with a minimum commitment (variable above minimum, committed below it) | Optional overage spending on a flexible cloud tier (variable, adjustable at will) |

### Illustrative Diagram: Committed vs Discretionary Cost Timeline (svg_diagram)

```mermaid
flowchart TD
    A[Cost Line Item] --> B{Arises from prior contract or structural capacity decision?}
    B -->|Yes| C[Committed Cost]
    B -->|No: set by current-period management choice| D[Discretionary Cost]
    C --> E{Contract or structural term still active?}
    E -->|Yes| F[Cannot be reduced this period: near-term cost floor]
    E -->|No, term expired or renewal point reached| G[Becomes adjustable: reclassify as decision point]
    D --> H[Can be adjusted this budget cycle]
    H --> I[Primary lever for near-term TCO reduction]
```

### Application to Make-or-Buy Transition Planning

When an organization decides to replace an in-house system with a vendor solution (or vice versa), committed cost analysis should be applied to build a realistic transition timeline:

1. **Inventory all committed costs** tied to the current system (contract end dates, lease terms, staff notice periods)
2. **Identify the earliest date each committed cost can be eliminated** without penalty
3. **Model a phased TCO** that reflects actual cost reduction timing rather than assuming savings begin immediately
4. **Separate discretionary costs**, which can be reduced immediately as part of the transition, from committed costs, which follow their own release schedule

**Example**

An organization plans to migrate from an in-house-maintained system to a commercial SaaS platform. Cost analysis reveals:

- A 3-year data center colocation contract with 14 months remaining, no early-termination option → **Committed**; this cost continues regardless of the migration decision until the contract term ends, so realizable savings from eliminating this cost cannot begin until month 15 of the transition plan.
- An annual third-party security audit service, renewed at management's discretion each year → **Discretionary**; this cost can be eliminated at the next renewal decision point if no longer needed, independent of any other transition timing.
- Two permanent staff members with a 60-day notice period required under employment policy → **Committed** for 60 days from any termination decision; salary cost during that window must be included in the near-term TCO regardless of the system's operational status.

A realistic transition TCO model reflects that the colocation and staff notice-period costs form a near-term cost floor extending well past the SaaS platform's go-live date, while the discretionary security audit cost can be eliminated on the very next renewal cycle.

**Key Points**

- Committed costs arise from prior contractual or structural decisions and cannot be significantly altered in the short term; discretionary costs are set by current management judgment and can be adjusted within the current budget cycle
- This classification determines the realistic timing of cost reduction, not just whether a cost is theoretically avoidable
- TCO models used for near-term transition planning should model committed cost release schedules explicitly rather than assuming savings begin immediately upon a decision
- Discretionary costs represent the primary lever for immediate cost adjustment during a transition period

**Related Topics**

- Avoidable vs Unavoidable Costs
- Contract Termination and Exit Cost Modeling
- Phased TCO Modeling for Multi-Stage Transitions
- Budget Cycle Alignment in Cost Reduction Planning
- Employment Notice-Period Cost Obligations in Restructuring
- Fixed, Variable, and Semi Variable Costs