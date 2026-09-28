## Simulation and What If Analysis

### Definition and Purpose

Simulation and What-If Analysis in MRP II refers to the capability to model the impact of proposed changes to plans, demand, capacity, or resources — running these hypothetical scenarios through the same planning logic (MRP explosion, capacity checks, financial translation) used for actual operational plans — without committing the changes to the live production database. This allows planners and management to evaluate alternatives, test contingencies, and answer "what happens if..." questions before making decisions that would otherwise require costly trial-and-error in actual execution.

### Why Simulation Is a Defining MRP II Capability

Basic (open-loop) MRP produces a single deterministic plan based on current inputs. Closed Loop MRP adds feedback but still generally operates on one live plan at a time. MRP II's simulation capability is distinct: it requires the ability to create a **parallel, non-committed version** of the planning database (or a subset of it), run the full planning logic against that copy, evaluate results, and then either discard the simulation or promote it to become the live plan.

```mermaid
flowchart TD
    LIVE[Live Production Plan Database] -->|Copy/Snapshot| SIM[Simulation Environment]
    PROPOSAL[Proposed Change: Demand, Capacity, Supply] --> SIM
    SIM --> RUN[Run MPS/MRP/CRP/Financial Logic]
    RUN --> RESULTS[Simulated Results: Feasibility, Cost, Service Level]
    RESULTS -->|Rejected| DISCARD[Discard Simulation]
    RESULTS -->|Accepted| PROMOTE[Promote to Live Plan]
    PROMOTE --> LIVE
```

### Types of What-If Scenarios

#### 1. Demand-Side Simulations

- **New/large customer order acceptance**: can the order be accommodated within current capacity and material availability, and by what date?
- **Demand forecast revision**: what happens to the production plan, material requirements, and capacity load if the sales forecast for a product family increases or decreases by X%?
- **Product mix shift**: what is the capacity and material impact if the proportion of high-configuration vs. low-configuration products shifts?

#### 2. Supply-Side Simulations

- **Capacity addition/reduction**: what is the impact of adding a second shift, an additional machine, or losing a work center to maintenance downtime?
- **Supplier lead time change**: what happens to the plan if a key supplier's lead time extends from 4 weeks to 8 weeks?
- **Alternate sourcing/routing**: what is the cost and feasibility difference between two alternate manufacturing routings or supplier sources for the same item?

#### 3. Master Data / Policy Simulations

- **Lot sizing policy change**: what is the inventory and setup cost impact of switching from lot-for-lot to a fixed order quantity or period order quantity rule?
- **Safety stock policy change**: what is the service-level and inventory investment tradeoff of raising or lowering safety stock targets?
- **BOM/engineering change**: what is the material and cost impact of a proposed component substitution or design change, before it is formally released?

#### 4. Financial Simulations

- Given the financial integration mechanisms of MRP II (standard costing, budget derivation), any of the above operational simulations can simultaneously produce a projected financial impact (cost, margin, inventory investment) using the same standard cost engine applied to actual plans.

### Simulation at Each Planning Level

| Planning Level | Simulation Question | Feasibility Check Applied |
| --- | --- | --- |
| Sales & Operations Plan | Can we support a revised aggregate demand plan? | Resource Requirements Planning (RRP) |
| Master Production Schedule | Can we build this specific item mix and quantity by this date? | Rough-Cut Capacity Planning (RCCP) |
| Material Requirements Planning | What are the component/purchased-item implications? | Inventory netting, supplier lead time |
| Capacity Requirements Planning | Can detailed work centers absorb this load? | Detailed routing-based capacity check |
| Financial/Cost | What is the dollarized impact? | Standard cost engine, budget derivation |

### Simulation Mechanics: Net Change vs. Regenerative Approaches

Because simulation requires running planning logic repeatedly against hypothetical inputs, the underlying MRP processing approach affects simulation practicality:

**Key Points**

- **Regenerative MRP**: recalculates the entire plan from scratch for all items; more computationally expensive, which historically limited how frequently full-scale simulations could be run
- **Net Change MRP**: recalculates only the records affected by a specific change; enables faster, more targeted simulation of localized what-if questions (e.g., "what if this one order changes") without a full system-wide recalculation
- Modern in-memory computing architectures (common in contemporary APS/ERP systems) have substantially reduced this historical distinction's practical significance, enabling near-real-time full simulation in many implementations [Inference: the degree of speed improvement is implementation-specific and depends on database architecture, data volume, and network complexity]

### Simulation Output and Decision Metrics

A well-structured what-if analysis produces comparable output across scenarios so decision-makers can evaluate tradeoffs side by side:

| Metric | What It Reveals |
| --- | --- |
| Capacity Utilization by Work Center | Whether the scenario creates new bottlenecks or relieves existing ones |
| Material Availability / Shortage List | Which components would be short and by how much, under this scenario |
| Projected Customer Service Level | Whether promised delivery dates would be met |
| Total Cost Impact | Material, labor, overhead cost delta vs. baseline plan |
| Inventory Investment Impact | Change in projected inventory dollars tied up |
| Margin/Profitability Impact | Net effect on projected gross margin |

### Example

**Scenario**: A manufacturer is evaluating whether to accept a new distributor's request for a 20% volume increase starting in Q3, requiring a decision within one week.

1. **Simulation setup**: Planners create a simulation copy of the current Sales Plan, increasing the relevant product family's forecast by 20% starting in the target quarter, without altering the live plan
2. **S&OP-level check**: The simulated aggregate Production Plan is run through Resource Requirements Planning, revealing that the increase can be absorbed within existing plant capacity in Q3 but would require the Q2 plan to also increase (to pre-build inventory) since Q3 alone cannot support the full increase through chase production
3. **MPS-level check**: Rough-Cut Capacity Planning against the revised MPS confirms the critical heat-treat resource remains within 95% utilization — feasible with a small margin
4. **MRP-level check**: The simulated MRP explosion reveals two purchased components would go short in Q2 given current supplier lead times, requiring either expedited purchase orders (at premium cost) or an alternate qualified supplier
5. **Financial simulation**: Using the standard cost engine, the simulated scenario projects: incremental revenue of $2.1M, incremental material cost including expediting premiums of $650K, incremental labor (minor overtime) of $85K, yielding a projected margin impact that is favorable but 2 percentage points below the standard product margin due to the expediting premium
6. **Decision**: Management reviews the simulated feasibility and financial results side-by-side with the baseline (reject) scenario and decides to accept the order, authorizing the expedited component purchases identified by the simulation
7. Only at this point is the simulation promoted — the Sales Plan, Production Plan, MPS, and MRP planned orders are formally updated in the live system, and the expedite purchase orders identified during simulation are actually released to suppliers

[Inference] The specific feasibility outcomes and cost figures in this example are illustrative; actual simulation results depend entirely on the real capacity, supplier, and cost data specific to each implementation, and no generic simulation scenario guarantees a particular outcome.

### Common Pitfalls

**Key Points**

- Running what-if simulations without including the financial translation layer, leaving decision-makers with only unit/capacity feasibility and no cost/margin visibility for comparison
- Simulating only at one planning level (e.g., S&OP aggregate) without cascading the check down to MPS/MRP/CRP detail, missing infeasibilities that only appear at the detailed level (e.g., a single critical component shortage)
- Allowing simulation environments to drift out of sync with the live database (stale master data), producing misleading results that don't reflect current reality
- Treating simulation output as a final decision rather than a decision-support input, bypassing the executive/management review step the S&OP process is designed to provide
- Failing to promote or properly close out a simulation once a decision is made, causing confusion between simulated and live plan data

**Next Steps**

- MRP II Modules and Scope
- Business Plan, Sales Plan, and Production Plan Linkages
- Financial Integration in MRP II
- Regenerative vs. Net Change MRP processing logic
- Resource Requirements Planning (RRP) and Rough-Cut Capacity Planning (RCCP)
- Advanced Planning Systems (APS) and scenario planning tools
- Sales & Operations Planning (S&OP) process design