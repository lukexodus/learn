## MRP II Modules and Scope


### Definition and Purpose

Manufacturing Resource Planning (MRP II) is the evolution of Closed Loop MRP into a comprehensive, integrated framework that extends beyond materials and capacity planning to encompass the full set of resources required to run a manufacturing business — including finance, sales, engineering, and human resources — all sharing a single, consistent set of numbers ("one set of numbers" principle). Where Closed Loop MRP closes feedback loops around materials and capacity, MRP II adds the business planning and financial translation layer on top, and formally integrates cross-functional simulation ("what-if" planning) capability.

### The "One Set of Numbers" Principle

**Key Points**

- All functional areas (sales, production, finance, engineering) plan against the same underlying database and the same unit-based operating plan, rather than maintaining separate, potentially conflicting plans
- Financial plans (budgets, cash flow projections, standard cost variance) are derived directly from the same production plan and MRP output used to drive the shop floor and purchasing — not built as a separate parallel exercise
- This integration is what distinguishes MRP II from simply running MRP alongside a separate, unconnected accounting system

### MRP II Module Architecture

```mermaid
flowchart TD
    BP[Business Planning] --> SOP[Sales & Operations Planning]
    SOP --> DM[Demand Management/Forecasting]
    SOP --> RRP[Resource Requirements Planning]
    SOP --> MPS[Master Production Scheduling]
    MPS --> RCCP[Rough-Cut Capacity Planning]
    MPS --> MRP[Material Requirements Planning]
    MRP --> CRP[Capacity Requirements Planning]
    MRP --> PUR[Purchasing]
    MRP --> BOM[Bill of Materials Management]
    CRP --> PAC[Production Activity Control / Shop Floor Control]
    PUR --> PAC
    PAC --> COST[Cost Accounting/Financial Reporting]
    PAC --> QM[Quality Management]
    COST --> BP
    HR[Human Resources/Labor Planning] --> RRP
    ENG[Engineering Data Management] --> BOM
```

### Core Modules and Their Scope

#### 1. Business Planning

Top-level strategic plan expressing company objectives in aggregate financial and unit terms (revenue targets, market share goals, overall production volume by product family). Serves as the top input constraint to Sales & Operations Planning.

#### 2. Sales & Operations Planning (S&OP)

Reconciles the demand plan (sales/marketing forecast) with the supply plan (production capability) at an aggregate, product-family level, balancing revenue objectives against manufacturing and supply chain capability. Produces the aggregate **Production Plan** that constrains the Master Production Schedule.

#### 3. Demand Management

Encompasses forecasting, order entry, order promising (Available-to-Promise / Capable-to-Promise), and demand consolidation across all demand channels (direct sales, distribution, service parts). Feeds both S&OP (aggregate level) and the MPS (item level).

#### 4. Resource Requirements Planning (RRP)

A coarse-cut capacity check performed at the S&OP level, validating that the aggregate production plan is achievable given major resource constraints (overall plant capacity, key equipment, workforce levels) before detailed scheduling begins.

#### 5. Master Production Scheduling (MPS)

Disaggregates the S&OP production plan into a time-phased schedule of specific end items/configurations to be produced, item by item, period by period. The MPS is the primary driver input to MRP.

#### 6. Rough-Cut Capacity Planning (RCCP)

Validates the MPS against critical/bottleneck resource capacity using simplified load profiles (time per unit at key resources), before the MPS is released to detailed MRP explosion.

#### 7. Bill of Materials (BOM) / Engineering Data Management

Maintains the structured, hierarchical record of components, sub-assemblies, and quantities required to build each end item, including engineering change control, revision levels, and effectivity dates. The BOM is the structural backbone MRP uses to explode end-item demand into component-level requirements.

$$\text{Component Requirement}_c = \sum_{p} (\text{Parent Requirement}_p \times \text{Quantity per}_{c,p})$$

#### 8. Material Requirements Planning (MRP)

Time-phases gross-to-net requirements calculations for every dependent-demand item, generating planned order releases for both manufactured and purchased items, based on the MPS, BOM, inventory records, and lead times.

#### 9. Capacity Requirements Planning (CRP)

Performs detailed, work-center-level capacity validation of all MRP planned and open orders using full routing data (setup time, run time per operation, queue/move time), identifying overloads/underloads that require order rescheduling, alternate routing, or capacity adjustment.

#### 10. Purchasing

Manages the procurement cycle for externally sourced items: converting MRP planned orders into purchase requisitions/orders, supplier selection and management, purchase order tracking, receiving, and supplier performance/lead-time feedback into the closed loop.

#### 11. Production Activity Control (PAC) / Shop Floor Control

Executes and tracks manufacturing orders on the shop floor: dispatching, sequencing, operation completion reporting, and input/output control, generating the execution feedback that closes the loop back into CRP and MRP.

#### 12. Inventory Management

Maintains accurate on-hand balances, location tracking, lot/serial control, and cycle counting across raw materials, WIP, and finished goods — providing the foundational data accuracy MRP's net requirements calculation depends on.

#### 13. Quality Management

Tracks inspection results, non-conformance, and corrective action, integrated with both incoming material inspection (feeding purchasing/supplier feedback) and in-process/final inspection (feeding shop floor control and potentially triggering engineering change or supplier corrective action).

#### 14. Cost Accounting and Financial Interface

Translates unit-based production and inventory transactions into financial terms: standard costing, variance analysis (material, labor, overhead variances), work-in-process valuation, and cost-of-goods-sold calculation — all derived from the same transactional data driving the operational modules, fulfilling the "one set of numbers" principle.

**Standard Cost Variance Example**

$$\text{Material Usage Variance} = (\text{Actual Quantity Used} - \text{Standard Quantity}) \times \text{Standard Cost}$$

#### 15. Human Resources / Labor Planning

Provides labor capacity and skill availability data feeding into Resource Requirements Planning and Capacity Requirements Planning, and may integrate shop floor labor reporting (hours charged to orders) into cost accounting.

#### 16. Distribution Requirements Planning (DRP) Interface

Where multi-site or multi-echelon distribution exists, MRP II typically interfaces with (or, in more advanced ERP evolutions, incorporates) DRP to extend the same time-phased planning logic to finished goods distribution across the network.

### Module Interdependency Table

| Module | Primary Input From | Primary Output To |
| --- | --- | --- |
| Business Planning | Market/financial strategy | Sales & Operations Planning |
| S&OP | Demand forecast, Business Plan | Master Production Schedule |
| Demand Management | Sales orders, market forecast | S&OP, MPS |
| RRP | S&OP production plan | Feasibility feedback to S&OP |
| MPS | S&OP, Demand Management | RCCP, MRP |
| RCCP | MPS, resource profiles | Feasibility feedback to MPS |
| BOM Management | Engineering | MRP explosion logic |
| MRP | MPS, BOM, Inventory | Planned orders to CRP, Purchasing |
| CRP | MRP planned orders, routings | Feasibility feedback to MRP |
| Purchasing | MRP planned orders (buy items) | Supplier POs, receiving feedback |
| PAC | MRP planned orders (make items), CRP | Shop floor feedback to CRP/MRP |
| Inventory Management | Receiving, PAC completions | On-hand data to MRP netting |
| Quality Management | Inspection results | Purchasing, PAC, Engineering feedback |
| Cost Accounting | All transactional modules | Financial statements, Business Planning feedback |
| HR/Labor Planning | Workforce data | RRP, CRP capacity data |

### Scope Boundary: What MRP II Does NOT Typically Cover

**Key Points**

- Cross-enterprise integration with external trading partners' systems beyond basic EDI (this became the domain of ERP and later SCM/e-commerce integration layers)
- Customer Relationship Management (CRM) functions such as marketing campaign management or sales pipeline tracking (added later as ERP suites expanded)
- Advanced multi-echelon inventory optimization and stochastic planning (addressed by later Advanced Planning Systems, APS, layered on top of or replacing parts of MRP II)
- Detailed project-based planning (covered by separate Project Management modules/systems in many implementations)

MRP II is generally understood as the direct predecessor to modern **ERP (Enterprise Resource Planning)** systems: ERP retained essentially all MRP II modules and scope while extending integration further into finance (general ledger, accounts payable/receivable at full detail), human capital management, and eventually customer-facing functions.

### Example

**Scenario**: A discrete manufacturer using an MRP II system needs to evaluate whether it can accept a large new customer order for Q3.

1. **Demand Management** logs the new order as a demand signal and checks Available-to-Promise against current MPS
2. **S&OP** simulation ("what-if" run) tests whether absorbing this volume into the aggregate production plan is feasible against overall plant capacity — **Resource Requirements Planning** confirms no major bottleneck (e.g., total press-shop hours) is violated
3. **MPS** is tentatively updated to reflect the new end-item build quantities and dates
4. **RCCP** checks the revised MPS against critical work centers (e.g., the single heat-treat furnace) using rough load profiles — confirms feasibility with minor schedule shifts
5. **MRP** explodes the revised MPS through the BOM, generating updated planned orders for all component and sub-assembly levels
6. **CRP** performs detailed work-center validation across all affected routings, identifying two work centers requiring overtime authorization
7. **Purchasing** receives updated planned orders for purchased components, checking supplier capacity/lead time feasibility
8. **Cost Accounting** simultaneously calculates the financial impact (added material cost, labor cost, overtime premium) against the same order quantities used in the operational plan — because of the "one set of numbers" principle, the financial impact estimate matches exactly what operations is planning to execute, with no separate reconciliation needed
9. Sales receives a confirmed, capacity-validated delivery date, and finance receives a cost/margin projection derived from the identical planning data

[Inference] The degree of real-time integration and "what-if" simulation speed described here reflects the MRP II design intent; actual responsiveness varies significantly by specific software implementation, database architecture, and whether the system performs full or partial re-explosion during simulation.

### Common Pitfalls

**Key Points**

- Implementing only the materials/capacity modules (effectively Closed Loop MRP) while marketing or planning the system as "MRP II," without the financial and business planning integration that defines true MRP II scope
- Maintaining a separate, disconnected financial planning process alongside MRP II, violating the "one set of numbers" principle and reintroducing plan/actual reconciliation overhead
- Underinvesting in BOM and routing data accuracy, which undermines every downstream module since nearly all MRP II modules depend on this foundational engineering data
- Treating RCCP and CRP as optional reporting tools rather than mandatory feasibility gates before order release
- Failing to maintain HR/labor capacity data current, causing RRP and CRP capacity checks to run against stale workforce assumptions

**Next Steps**

- Closed Loop MRP Feedback Mechanisms
- Sales & Operations Planning (S&OP) process design
- Bill of Materials (BOM) structures and engineering change control
- Capacity Requirements Planning (CRP) and Rough-Cut Capacity Planning (RCCP)
- Standard costing and variance analysis in manufacturing
- Evolution from MRP II to Enterprise Resource Planning (ERP)
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) logic