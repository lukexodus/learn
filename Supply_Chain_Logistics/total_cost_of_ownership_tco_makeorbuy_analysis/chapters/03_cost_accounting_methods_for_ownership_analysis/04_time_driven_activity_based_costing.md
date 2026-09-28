## Time Driven Activity Based Costing

### Overview

Time-Driven Activity-Based Costing (TDABC) is a streamlined variant of traditional ABC (Item "Activity Based Costing") that replaces the multi-step activity-rate survey process with two directly estimated parameters: the cost per unit of time for a resource, and the time required per activity. TDABC was developed specifically to address the implementation-cost limitation identified in ABC's "when it is worth the effort" analysis — the extensive activity-mapping and driver-tracking overhead that makes traditional ABC costly to build and maintain.

### Definition

**Time-Driven Activity-Based Costing (TDABC)**: A costing methodology that assigns resource costs to cost objects using two estimates per resource group: the cost per time unit of supplying resource capacity, and the time required to perform each activity, avoiding the need to survey staff on time allocation across numerous separately defined activity pools as traditional ABC requires.

### Core Formula

$$\text{Capacity Cost Rate} = \frac{\text{Total Cost of Resources Supplied}}{\text{Total Practical Capacity of Resources Supplied (in time units)}}$$



$$\text{Cost Assigned to Object} = \text{Capacity Cost Rate} \times \text{Time Required for Object's Activities}$$

Unlike traditional ABC, which requires estimating the *percentage of time* spent on each activity across potentially dozens of activity pools, TDABC requires only:

1. The total cost of a resource group (e.g., a support team's total compensation and overhead)
2. The **practical capacity** of that resource group, in time units (not theoretical capacity — practical capacity accounts for realistic non-productive time such as breaks, training, and administrative tasks)
3. A **time estimate** (often via a simple time equation) for how long each type of transaction or activity actually takes

### Practical Capacity vs. Theoretical Capacity

A key TDABC-specific concept: practical capacity is deliberately set below the theoretical maximum available time, to reflect realistic productive output rather than an idealized 100%-utilization assumption.

$$\text{Practical Capacity} = \text{Theoretical Capacity} \times \text{Practical Capacity Percentage (commonly cited in the 80-85\% range)}$$

[Unverified] The specific practical capacity percentage used varies by organization and resource type and should be calibrated to the organization's own observed utilization patterns rather than assumed from a general benchmark.

### Time Equations

TDABC often uses **time equations** — formulas that estimate the time required for an activity as a function of its specific characteristics, allowing a single equation to capture variation across many transaction types rather than requiring a separate activity pool for each variant.

$$\text{Time for Transaction} = \beta_0 + \beta_1 X_1 + \beta_2 X_2 + \ldots + \beta_n X_n$$

Where $\beta_0$ is the base time for a standard transaction and each $\beta_i X_i$ term adds incremental time for specific complicating characteristics (e.g., additional time if the request involves a new user, additional time if escalation is required).

### TDABC vs. Traditional ABC: Structural Comparison

| Dimension | Traditional ABC | TDABC |
| --- | --- | --- |
| Data collection method | Staff surveys on percentage of time per activity | Direct time estimates or time equations per transaction type |
| Number of activity pools required | Many, one per distinct activity | Fewer; consolidated via time equations across activity variants |
| Update effort when processes change | Requires re-surveying staff | Requires only updating the time equation or capacity rate |
| Capacity utilization visibility | Not explicitly modeled | Explicitly models unused capacity, since practical capacity may exceed actual time consumed |
| Implementation cost | Higher | Lower, by design |

### Unused Capacity: A TDABC-Specific Insight

Because TDABC calculates cost objects' assigned cost based on actual time consumed (via time equations) against a resource group's *total supplied capacity*, it explicitly surfaces the difference between supplied capacity and consumed capacity:

$$\text{Cost of Unused Capacity} = \text{Capacity Cost Rate} \times (\text{Practical Capacity} - \text{Total Time Actually Consumed by All Cost Objects})$$

This is a distinctive advantage over traditional ABC, which typically allocates 100% of a cost pool across cost objects by construction, obscuring idle or underutilized capacity that management could otherwise act on (e.g., by reallocating staff or reducing shared resource capacity).

### Worked Example

A technical support team's total annual cost is $400,000, with a practical capacity of 8,000 hours/year (after adjusting theoretical capacity downward for non-productive time).

$$\text{Capacity Cost Rate} = \frac{\$400{,}000}{8{,}000 \text{ hours}} = \$50/\text{hour}$$

Using a time equation, a standard password reset takes 0.1 hours (6 minutes), while a bug-troubleshooting ticket takes a base of 0.5 hours plus an additional 0.3 hours if escalation to a senior engineer is required:

$$\text{Time for Troubleshooting Ticket} = 0.5 + 0.3 \times (\text{Escalated? } 1 : 0)$$

If, across the year, all cost objects consumed a total of 7,200 hours of actual support time (based on applying these time equations to actual transaction counts):

$$\text{Cost of Unused Capacity} = \$50 \times (8{,}000 - 7{,}200) = \$40{,}000$$

This $40,000 of unused capacity cost is explicitly visible under TDABC — a signal to management that either capacity could be reduced (reducing future fixed cost, relevant to the step-cost dynamics in Item "Step Costs and Capacity Thresholds") or that more cost objects could be served without additional capacity investment.

### Illustrative Diagram: TDABC Cost Flow with Unused Capacity (svg_diagram)

```mermaid
flowchart TD
    A[Resource Group Total Cost] --> B[Calculate Capacity Cost Rate: Cost / Practical Capacity]
    B --> C[Apply Time Equations to Each Transaction Type]
    C --> D[Sum Time Consumed by All Cost Objects]
    D --> E{Time Consumed vs Practical Capacity}
    E -->|Consumed less than capacity| F[Cost of Unused Capacity: visible and actionable]
    E -->|Consumed equals or exceeds capacity| G[Capacity Constraint: signal to add resources]
    D --> H[Cost Assigned to Each Cost Object via Time Equation Result]
```

### Relevance to TCO and Make-or-Buy Analysis

TDABC's explicit unused-capacity calculation directly informs the incremental cost analysis central to make-or-buy decisions (Item "Incremental and Marginal Costs"): if a shared internal resource has substantial unused capacity, the true incremental cost of adding a new system's support burden to that resource may be near zero (since idle capacity absorbs it), whereas a traditional fully-loaded or ABC-allocated cost might overstate the incremental cost by spreading the resource's full cost across all consumers as if capacity were fully utilized.

**Key Points**

- TDABC estimates cost objects' cost using two parameters: a capacity cost rate (cost per unit of resource time) and a time estimate per activity, avoiding traditional ABC's percentage-of-time staff surveys
- Practical capacity is deliberately set below theoretical capacity to reflect realistic productive time, and TDABC explicitly calculates the cost of any unused capacity
- Time equations allow a single formula to estimate time across many transaction variants, reducing the number of distinct activity pools needed compared to traditional ABC
- TDABC's unused-capacity visibility is directly useful for make-or-buy incremental cost analysis, since idle shared capacity can absorb new demand at near-zero incremental cost

**Related Topics**

- Activity Based Costing
- Step Costs and Capacity Thresholds
- Incremental and Marginal Costs
- Overhead, Cost Pools, and Allocation Bases
- Capacity Planning and Utilization Forecasting
- Resource Capacity Planning in Make-or-Buy Decisions