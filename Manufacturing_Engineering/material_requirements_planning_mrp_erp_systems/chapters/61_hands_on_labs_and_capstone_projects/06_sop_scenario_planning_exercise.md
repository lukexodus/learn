## S&OP Scenario Planning Exercise


### Purpose and Scope

This capstone-style exercise builds and compares multiple demand-and-supply scenarios within a Sales & Operations Planning (S&OP) framework, then traces each scenario's downstream impact through the Master Production Schedule (MPS) into MRP-driven material and capacity implications. Where prior labs isolate individual MRP mechanics (BOM explosion, lot sizing, safety stock), this exercise operates one level above execution detail — at the aggregate, cross-functional planning horizon where sales, operations, and finance reconcile competing views of future demand and the supply plan's ability to meet it. The exercise culminates in a scenario comparison and a recommended consensus plan, mirroring the actual output of a monthly S&OP cycle.

### Prerequisite Concepts (Brief Refresher)

**S&OP** is a monthly (or similar cadence) cross-functional planning process that reconciles demand plans, supply plans, and financial plans into a single, agreed-upon operating plan, typically spanning a 12–24 month rolling horizon at an aggregate (product family or category) level rather than individual SKU/item level. The **Master Production Schedule (MPS)** is the disaggregated, item-level output that translates the S&OP-approved aggregate plan into specific end-item build quantities by period — this is the object that directly seeds MRP's Level 0 Gross Requirements, as established in the end-to-end MRP cycle lab.

### The S&OP Process Cycle

| Step | Activity | Typical Owner |
| --- | --- | --- |
| Data Gathering | Collect actuals, forecast accuracy, inventory positions | Demand Planning / Supply Chain |
| Demand Review | Statistical forecast reviewed and adjusted with market intelligence, promotions, new product launches | Sales / Marketing |
| Supply Review | Capacity, material availability, and supplier constraints assessed against the demand review's output | Operations / Procurement |
| Pre-S&OP / Reconciliation | Gaps between demand and supply identified; scenario options developed | Cross-functional planning team |
| Executive S&OP | Leadership reviews scenarios, resolves trade-offs, approves the consensus plan | Executive/Leadership team |

**Key Points**

- The Reconciliation step is where this exercise concentrates its effort: it is the point at which multiple candidate plans (scenarios) are built and compared before a single plan is escalated to leadership for approval.

### Lab Setup: Baseline Aggregate Plan

**Product family**: a single aggregate family (e.g., "Mid-Range Widgets") spanning three end-items sharing common capacity constraints.

**Baseline statistical forecast** (units, aggregate family, 6-month rolling horizon):

| Month | M1 | M2 | M3 | M4 | M5 | M6 |
| --- | --- | --- | --- | --- | --- | --- |
| Statistical Forecast | 1,200 | 1,250 | 1,400 | 1,600 | 1,550 | 1,500 |

**Current supply capacity constraint**: a single bottleneck work center with a fixed capacity of 1,350 units/month at standard shift levels, expandable to 1,700 units/month with overtime (at a cost premium), established in the Building a BOM and Routing lab's work center capacity data.

**Current finished goods inventory**: 300 units on hand at the start of M1.

### Step 1: Identify the Demand-Supply Gap

Comparing baseline forecast to standard capacity surfaces a clear gap beginning in M3:

| Month | M1 | M2 | M3 | M4 | M5 | M6 |
| --- | --- | --- | --- | --- | --- | --- |
| Forecast | 1,200 | 1,250 | 1,400 | 1,600 | 1,550 | 1,500 |
| Standard Capacity | 1,350 | 1,350 | 1,350 | 1,350 | 1,350 | 1,350 |
| Gap (Forecast − Capacity) | -150 | -100 | +50 | +250 | +200 | +150 |

Negative values indicate capacity slack; positive values indicate a shortfall requiring either inventory drawdown, overtime capacity, or demand shaping.

### Step 2: Build Alternative Scenarios

**Scenario A — Level Production (Chase Inventory Build)**: run production at a constant rate slightly above average forecast, building inventory in early months to cover the M3–M6 shortfall without overtime.

| Month | M1 | M2 | M3 | M4 | M5 | M6 |
| --- | --- | --- | --- | --- | --- | --- |
| Production | 1,420 | 1,420 | 1,420 | 1,420 | 1,420 | 1,420 |
| Ending Inventory | 520 | 690 | 710 | 530 | 400 | 320 |

**Scenario B — Chase Demand (Overtime-Enabled)**: produce to exact forecast each month, using overtime capacity whenever the forecast exceeds standard capacity.

| Month | M1 | M2 | M3 | M4 | M5 | M6 |
| --- | --- | --- | --- | --- | --- | --- |
| Production | 1,200 | 1,250 | 1,400 | 1,600 | 1,550 | 1,500 |
| Overtime Required? | No | No | Yes (+50) | Yes (+250) | Yes (+200) | Yes (+150) |
| Ending Inventory | 300 | 300 | 300 | 300 | 300 | 300 |

**Scenario C — Hybrid (Moderate Build + Selective Overtime)**: a middle path building modest inventory early and using overtime only for the largest peak (M4), smoothing overtime cost against inventory carrying cost.

| Month | M1 | M2 | M3 | M4 | M5 | M6 |
| --- | --- | --- | --- | --- | --- | --- |
| Production | 1,350 | 1,350 | 1,400 | 1,500 | 1,550 | 1,500 |
| Overtime Required? | No | No | Minimal (+50) | Yes (+150) | Yes (+200) | Yes (+150) |
| Ending Inventory | 450 | 550 | 550 | 450 | 450 | 450 |

### Step 3: Cost Each Scenario

Using illustrative cost parameters — Holding Cost = $4/unit/month, Overtime Premium = $8/unit above standard cost:

| Scenario | Total Overtime Units | Overtime Cost | Avg. Ending Inventory | Approx. Holding Cost (6 mo.) | Total Approx. Cost |
| --- | --- | --- | --- | --- | --- |
| A — Level | 0 | $0 | ~528 | ~$12,672 | **~$12,672** |
| B — Chase | 600 | $4,800 | 300 | ~$7,200 | **~$12,000** |
| C — Hybrid | 550 | $4,400 | ~483 | ~$11,600 | **~$16,000** |

**Key Points**

- This scenario cost table is the central deliverable of the lab: it makes explicit that the "obvious" hybrid compromise (Scenario C) is not automatically the lowest-cost option once both overtime premium and holding cost are quantified — Scenario B's leaner inventory posture can offset its overtime premium entirely, depending on the specific relative cost parameters chosen for the exercise.
- [Inference] Real S&OP decisions are rarely made on cost alone — service-level risk (a level-production plan risks depleting the inventory buffer if actual demand exceeds forecast, particularly in M3–M4), workforce morale and turnover risk from sustained overtime, and customer commitment/contractual constraints typically factor into the final executive decision alongside the cost figures this lab produces; the exercise should surface these qualitative trade-offs explicitly rather than resolve the scenario purely by lowest total cost.

### Scenario Comparison Flow

```mermaid
flowchart TD
    Forecast["Baseline Statistical Forecast (svg_diagram)"] --> Gap["Demand-Supply Gap Analysis"]
    Gap --> ScenA["Scenario A: Level Production"]
    Gap --> ScenB["Scenario B: Chase Demand"]
    Gap --> ScenC["Scenario C: Hybrid"]
    ScenA --> CostA["Cost: Holding-Dominant"]
    ScenB --> CostB["Cost: Overtime-Dominant"]
    ScenC --> CostC["Cost: Blended"]
    CostA --> Reconcile["Reconciliation Meeting"]
    CostB --> Reconcile
    CostC --> Reconcile
    Reconcile --> Consensus["Consensus Plan Selected"]
    Consensus --> MPS["Disaggregated into Master Production Schedule"]
    MPS --> MRPFeed["Feeds MRP Level 0 Gross Requirements"]
```

### Step 4: Disaggregate the Selected Scenario into MPS

**4a.** Once a scenario is selected (for this exercise, assume Scenario C is chosen for its balance of risk exposure), disaggregate the aggregate family-level production plan down to individual end-items using each item's historical mix percentage (e.g., 50% / 30% / 20% split across the three end-items in the family).

**4b.** Load the disaggregated item-level quantities into the MPS by period — this is the direct handoff point into the MRP cycle covered in this chapter's end-to-end MRP lab: the MPS quantities become Level 0 Gross Requirements, triggering BOM explosion and component-level netting exactly as in that exercise.

**4c.** Validate that the disaggregated MPS does not exceed item-level capacity constraints that may exist below the aggregate family bottleneck (e.g., a secondary work center used only by one of the three end-items) — aggregate-level feasibility does not guarantee item-level feasibility, and this check is a common omission in first-pass S&OP disaggregation.

### Common Lab Errors and Diagnostics

**Key Points**

- **Confusing S&OP's aggregate horizon with MRP's item-level horizon**: S&OP scenarios are built and compared at the product-family level; attempting to run full BOM explosion and lot-sizing logic during scenario comparison is both computationally unnecessary and conceptually premature — that detail belongs downstream, after a scenario is selected and disaggregated into the MPS.
- **Omitting the item-level capacity check after disaggregation** (Step 4c above): an aggregate plan that is feasible at the family level can still be infeasible at the item level if resource usage is uneven across the family's constituent items.
- **Treating the statistical forecast as fixed rather than as an input to be challenged**: a core purpose of the Demand Review step is deliberately adjusting the statistical baseline with market intelligence (promotions, competitive actions, new product cannibalization) before scenario planning begins; skipping this and building scenarios directly on an unadjusted statistical forecast undermines the exercise's realism.
- [Inference] Because this exercise sits at the intersection of demand planning, operations, and finance, courses commonly run it as a role-play or team exercise with participants assigned to advocate for different functional perspectives (Sales favoring higher inventory buffers to protect service levels, Finance favoring lower carrying costs, Operations favoring level production to minimize overtime disruption) — this format varies by course but is a widely used technique for making the cross-functional trade-off tangible rather than purely arithmetic.

### Related Topics

**Related Topics**

- Demand Planning and Statistical Forecasting Methods
- Rough-Cut Capacity Planning (RCCP) vs. Detailed CRP
- Master Production Schedule (MPS) Disaggregation Techniques
- Integrated Business Planning (IBP) as S&OP's Extended Framework
- Capacity Requirements Planning (CRP) and Work Center Capacity Calendars
- Capstone: Full Demand-to-Supply Planning Cycle from S&OP through MRP Execution