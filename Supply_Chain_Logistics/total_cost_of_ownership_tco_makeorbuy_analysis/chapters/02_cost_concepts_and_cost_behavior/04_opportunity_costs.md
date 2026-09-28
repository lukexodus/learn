## Opportunity Costs

### Overview

Opportunity cost represents the value of the best forgone alternative when a resource — capital, time, personnel, or infrastructure — is committed to one option instead of another. Unlike direct or indirect costs, opportunity cost does not appear as a cash outflow on any invoice or ledger; it is an economic cost that must be explicitly estimated and included for a TCO or make-or-buy analysis to reflect true decision impact.

### Definition

**Opportunity Cost**: The value of the next-best alternative use of a resource that is forgone when that resource is allocated to the option actually chosen.

$$\text{Opportunity Cost} = \text{Value of Best Forgone Alternative}$$

Opportunity cost is not an additional cash cost — it is a comparative economic measure representing what was given up, and is used to evaluate whether the chosen option was the best use of the resource relative to its alternatives.

### Why Opportunity Cost Matters in TCO and Make-or-Buy Analysis

Standard TCO models capture direct and indirect *cash* costs but often omit the economic cost of resource allocation itself. Two options with identical cash TCO can differ substantially once opportunity cost is considered — for example, an in-house "make" option may tie up engineering capacity that could otherwise generate revenue or reduce cost elsewhere.

Omitting opportunity cost systematically biases decisions toward "make" (in-house build) options, because internal resource usage often appears free in a pure cash-cost model when it is not economically free.

### Common Sources of Opportunity Cost in Make-or-Buy Decisions

#### 1. Engineering / Technical Capacity

Time spent by internal developers building or maintaining a system is time not spent on other projects with their own value (new features, other systems, revenue-generating work).

#### 2. Capital Allocation

Capital committed to one project cannot simultaneously be invested elsewhere; the opportunity cost of capital is often approximated using the organization's cost of capital or expected return on alternative investments — closely related to the discount rate used in present-value calculations (see Item "Core Terminology and Glossary").

#### 3. Infrastructure Capacity

Server, storage, or data center capacity allocated to one system is capacity unavailable for other systems, potentially requiring earlier-than-planned infrastructure expansion elsewhere.

#### 4. Management Attention

Organizational leadership time and decision-making bandwidth spent overseeing one initiative is bandwidth not available for other initiatives — difficult to quantify but frequently cited qualitatively in build-vs-buy discussions.

### Estimating Opportunity Cost

Opportunity cost is inherently an estimate, since it requires valuing a hypothetical alternative that was not actually pursued. Common estimation approaches:

| Approach | Method |
| --- | --- |
| Cost of capital proxy | Apply the organization's weighted average cost of capital (WACC) or hurdle rate to capital tied up in the option |
| Billable/market rate proxy | Value internal staff time at an external market rate (contractor rate, billable rate) to estimate the cost of diverting that time |
| Forgone project value | Estimate the expected value (revenue, cost savings) of the next-best project that would have used the same resources |
| Capacity utilization proxy | Estimate the cost of the earliest capacity expansion triggered by allocating shared infrastructure to this option |

### Opportunity Cost vs. Sunk Cost

These two concepts are frequently confused but are conceptually opposite in their treatment:

|  | Sunk Cost | Opportunity Cost |
| --- | --- | --- |
| Timing | Already incurred, in the past | Forward-looking, forgone future value |
| Cash flow | Represents actual cash already spent | No cash flow — a comparative valuation |
| Treatment in TCO models | Excluded entirely from forward-looking comparison | Included as an economic cost of the chosen option |
| Common error | Including it when it should be excluded | Omitting it when it should be included |

### Illustrative Diagram: Opportunity Cost in a Make-or-Buy Decision (svg_diagram)

```mermaid
flowchart TD
    A[Internal Engineering Capacity: fixed pool] --> B{Allocation Decision}
    B -->|Assign to In-House Build| C[System built in-house]
    B -->|Do not assign: Buy instead| D[Capacity available for other work]
    D --> E[Next-best alternative project]
    E --> F[Estimated value of forgone alternative]
    F --> G[Opportunity Cost of choosing Build]
    C --> H[Make Option TCO = Direct plus Indirect plus Opportunity Cost]
    G --> H
    H --> I[Compare against Buy Option TCO]
```

**Example**

An organization is deciding whether to build a document management system in-house (make) or license a commercial platform (buy). The in-house build requires 3 senior developers for 12 months.

A cash-only TCO model might show the in-house build as cheaper, since the developers are already salaried and their time appears to cost the organization nothing incremental. However, those 3 developers could otherwise have been assigned to a revenue-generating product feature estimated to be worth $400,000 in value over the same period. [Inference] Including this $400,000 as an opportunity cost of the "make" option — a standard approach in economic cost analysis — could reverse the apparent cost advantage of building in-house, since the buy option does not consume the same internal engineering capacity and therefore carries no equivalent opportunity cost.

**Key Points**

- Opportunity cost is the value of the best forgone alternative use of a resource, not a cash expenditure itself
- Omitting opportunity cost from a cash-only TCO model systematically biases decisions toward "make" options that appear to use "free" internal resources
- Opportunity cost is estimated via proxies: cost of capital, market/billable rate, forgone project value, or capacity expansion cost
- Opportunity cost and sunk cost are conceptually opposite: one is a forward-looking forgone value to include, the other is a past cost to exclude

**Related Topics**

- Sunk Costs and the Sunk Cost Fallacy
- Cost of Capital and Weighted Average Cost of Capital (WACC)
- Differential (Relevant) Cost Analysis Techniques
- Resource Capacity Planning in Make-or-Buy Decisions
- Make-or-Buy Decision Frameworks
- Discount Rate Selection Methodology