## Business Plan, Sales Plan, and Production Plan Linkages

### Definition and Purpose

This topic addresses the hierarchical planning linkage connecting three progressively more detailed planning levels within MRP II: the **Business Plan** (top-level strategic/financial objectives), the **Sales Plan** (demand-side forecast in units and revenue), and the **Production Plan** (supply-side aggregate manufacturing plan in units). The linkage mechanism ensures these three plans remain mutually consistent — each level constrains and validates the one below it, and performance feedback flows back up — rather than existing as disconnected documents produced by different functions.

### The Planning Hierarchy

```mermaid
flowchart TD
    BP[Business Plan] -->|Revenue/Profit Targets, Resource Constraints| SP[Sales Plan]
    BP -->|Financial Constraints| PP[Production Plan]
    SP <-->|Reconciliation via S&OP| PP
    PP -->|Feasibility Feedback| BP
    SP -->|Actual Sales Performance Feedback| BP
    PP --> MPS[Master Production Schedule]
    MPS -->|Detailed Feasibility Feedback| PP
```

### The Business Plan

The Business Plan is the top-level statement of company direction, expressed primarily in financial and strategic terms: target revenue, profit margins, market share objectives, capital investment plans, and overall growth trajectory, typically covering a 1-3+ year horizon.

**Key Points**

- Set by executive/senior management, informed by market analysis, competitive positioning, and financial strategy
- Does not specify individual products or detailed unit volumes — it establishes the financial envelope and strategic direction within which the Sales Plan and Production Plan must operate
- Serves as the ultimate constraint and validation point: if the Sales Plan and Production Plan, reconciled together, cannot deliver the Business Plan's financial targets, the Business Plan itself (or the underlying strategy) must be revisited

### The Sales Plan

The Sales Plan translates the Business Plan's financial targets into a demand-side operational statement: forecasted unit and revenue volumes by product family, by period, reflecting expected market demand.

**Key Points**

- Derived from statistical demand forecasting, sales force input, market intelligence, and existing order backlog
- Expressed at the product family or product group level (not yet individual SKU/item level — that level of detail belongs to the Master Production Schedule)
- Must reconcile with the Business Plan's revenue targets: if aggregate forecasted sales fall short of the Business Plan's revenue target, this is a feedback signal requiring either revised sales strategy, new product introduction, pricing action, or revision of the Business Plan target itself

$$\text{Sales Plan Revenue}_t = \sum_{f} (\text{Forecasted Units}_{f,t} \times \text{Average Selling Price}_f)$$

Where $f$ indexes product families and $t$ indexes planning periods.

### The Production Plan

The Production Plan is the aggregate, supply-side statement of how much the company intends to manufacture, by product family, by period, to satisfy the Sales Plan while managing inventory investment and resource utilization objectives.

**Key Points**

- Produced through the Sales & Operations Planning (S&OP) process, which reconciles the Sales Plan (demand) against manufacturing/resource capability (supply)
- Expressed in aggregate units (or standard hours/dollars) by product family, not yet exploded to individual end-item configurations — that disaggregation happens at the Master Production Schedule level
- Must account for beginning inventory, desired ending inventory position, and production capacity constraints

**Production Plan Balance Equation**

$$\text{Production}_t = \text{Sales Plan}_t + \text{Ending Inventory}_t - \text{Beginning Inventory}_t$$

Rearranged to solve for required production in a given period:

$$P_t = S_t + EI_t - BI_t$$

Where:

- $P_t$ = production plan quantity for period $t$
- $S_t$ = sales plan (forecasted demand) for period $t$
- $EI_t$ = desired ending inventory at end of period $t$
- $BI_t$ = beginning inventory (= ending inventory of period $t-1$)

### Three Production Planning Strategies

The Production Plan must choose a strategy for how to respond to Sales Plan fluctuations, which directly affects the linkage back to the Business Plan's cost/inventory investment objectives.

| Strategy | Description | Business Plan Impact |
| --- | --- | --- |
| Level Production | Constant production rate regardless of demand fluctuation; inventory absorbs variability | Higher inventory carrying cost, stable labor cost, predictable cash outflow for production |
| Chase Demand | Production rate matches sales plan each period; inventory stays minimal | Lower inventory cost, but variable labor/capacity cost (overtime, hiring/layoff), impacts Business Plan labor budget line |
| Hybrid | Combination — some inventory buffering plus some production rate flexibility | Balances inventory cost against capacity cost fluctuation, most common in practice |

[Inference] The choice among these strategies is a business policy decision made in the S&OP process reflecting the Business Plan's risk tolerance and cost priorities; no strategy is universally superior, and the optimal choice depends on relative holding cost, capacity flexibility cost, and demand volatility specific to each business.

### Resource Requirements Planning as the Linkage Validator

**Resource Requirements Planning (RRP)** is the specific feedback mechanism that validates whether the Production Plan is achievable given available aggregate resources (total plant capacity, critical equipment, overall workforce level), before the Production Plan is finalized and passed down to the Master Production Schedule.

$$\text{Aggregate Resource Load}_t = \sum_{f} (\text{Production Plan Qty}_{f,t} \times \text{Resource Hours per Unit}_f)$$

If $\text{Aggregate Resource Load}_t > \text{Available Resource Capacity}_t$ for any critical resource, RRP generates feedback forcing revision: either the Production Plan is adjusted (different level/chase mix, added capacity, extended horizon), or — if no feasible Production Plan can satisfy the Sales Plan within resource limits — the Sales Plan or Business Plan targets themselves must be reconsidered.

### The Reconciliation Loop (S&OP Process)

```mermaid
flowchart LR
    A[Demand Review: Update Sales Plan] --> B[Supply Review: Draft Production Plan]
    B --> C[RRP Feasibility Check]
    C -->|Feasible| D[Pre-S&OP: Reconcile Gaps/Scenarios]
    C -->|Infeasible| B
    D --> E[Executive S&OP: Approve Final Plans]
    E -->|Approved Production Plan| F[Master Production Schedule]
    E -->|Financial Confirmation| G[Business Plan Update/Confirmation]
```

This cyclical reconciliation (typically monthly) is the operational mechanism by which the Business Plan, Sales Plan, and Production Plan linkage is maintained on an ongoing basis, rather than being a one-time annual alignment exercise.

### Feedback Flows Back Up the Hierarchy

**Key Points**

- **Sales performance feedback**: actual sales vs. Sales Plan forecast is continuously measured; systematic forecast bias or error feeds back to improve future Sales Plan accuracy and may trigger Business Plan revenue target reassessment
- **Production feasibility feedback**: if RRP or downstream RCCP/CRP repeatedly identifies infeasibility, this signals that the current Business Plan's growth assumptions may exceed the company's realistic manufacturing capability without capital investment — a strategic feedback signal, not just an operational one
- **Financial performance feedback**: actual cost accounting results (from executing the Production Plan) feed back to validate or challenge the financial assumptions embedded in the original Business Plan

### Example

**Scenario**: A furniture manufacturer's Business Plan targets $50M annual revenue with 12% gross margin for the coming year.

1. **Sales Plan development**: Sales forecasts 100,000 units across 3 product families at an average selling price of $500, yielding $50M — matching the Business Plan revenue target
2. **Production Plan development**: S&OP develops a production plan to supply 100,000 units; given seasonal demand concentration (60% of demand in Q3-Q4), a hybrid strategy is chosen: moderate inventory build in Q1-Q2 combined with overtime capacity in Q3
3. **RRP feasibility check**: Resource Requirements Planning checks this against the single constrained resource — the finishing/paint line, which has fixed capacity. The hybrid plan requires 15% overtime capacity in Q3, which RRP confirms is within the plant's authorized overtime policy (feasible)
4. **Financial reconciliation**: Cost Accounting calculates that the overtime premium required by this Production Plan increases production cost by $1.2M compared to a level plan, reducing projected gross margin to 10.5% — below the Business Plan's 12% target
5. **Feedback triggers revision**: This margin shortfall feedback flows back to the Business Plan/S&OP executive review; management options include: revising the Production Plan (e.g., adding a second shift instead of overtime, at different cost), adjusting the Sales Plan (revised pricing to offset margin), or accepting a revised Business Plan margin target with justification
6. Once reconciled, the approved aggregate Production Plan is disaggregated into the Master Production Schedule at the individual product/SKU level

[Inference] The specific numeric outcome of this reconciliation (which lever management chooses) is a business policy decision; the example illustrates the mechanism of feedback and linkage, not a universally correct resolution.

### Common Pitfalls

**Key Points**

- Developing the Sales Plan and Production Plan independently without a formal S&OP reconciliation process, leading to disconnected plans that both claim to support the Business Plan but are mutually infeasible
- Setting the Business Plan's financial targets without validating them against RRP-level resource feasibility, creating a plan that is aspirational but operationally unachievable from the outset
- Treating the linkage as a one-time annual planning exercise rather than a recurring (typically monthly) reconciliation cycle, causing plans to drift out of alignment as actual conditions change
- Failing to feed actual sales and production performance back up to validate or revise Business Plan assumptions, so the same unrealistic targets persist cycle after cycle
- Conducting the reconciliation only in units without translating to financial terms, obscuring margin/cost implications that only surface at month-end financial close

**Next Steps**

- Sales & Operations Planning (S&OP) process design
- Resource Requirements Planning (RRP) mechanics
- Master Production Scheduling (MPS) disaggregation logic
- Production planning strategies: level, chase, and hybrid
- MRP II Modules and Scope
- Demand forecasting and forecast error measurement
- Rough-Cut Capacity Planning (RCCP)