## Project Manufacturing Concepts


### Overview

Project Manufacturing is a production strategy oriented around delivering unique, typically large-scale or complex deliverables managed as discrete projects rather than repetitive production runs. It underpins Engineer-to-Order (ETO) environments — shipbuilding, aerospace assembly, heavy equipment, construction, custom capital equipment — where MRP/ERP logic must integrate project management disciplines (WBS, milestones, budgets) with traditional materials and capacity planning.

### Core Concepts

**Project Manufacturing**

A production approach where output is planned, executed, and costed against a specific customer project or contract rather than against a standard, repeatable production schedule.

**Work Breakdown Structure (WBS)**

A hierarchical decomposition of project scope into manageable work packages, forming the organizing backbone against which costs, schedules, and materials are planned and tracked.

**Project BOM**

A bill of materials specific to a single project instance, often derived from an engineering BOM but configured, modified, or extended for the unique requirements of that project — distinct from a standard, reusable production BOM.

**Milestone Billing**

A contract billing method tied to the completion of defined project milestones rather than unit shipment, common in long-duration ETO projects.

**Percentage of Completion (POC) Accounting**

A revenue recognition method allocating project revenue and cost across the project timeline based on measured progress, rather than recognizing all revenue at final delivery.

### Project Manufacturing vs. Repetitive/Discrete Manufacturing

| Dimension | Repetitive/Discrete | Project Manufacturing (ETO) |
| --- | --- | --- |
| Demand Trigger | Forecast/stock replenishment | Specific customer contract |
| BOM Structure | Standard, reusable | Project-specific, often engineered per contract |
| Planning Horizon | Rolling schedule | Fixed project timeline with milestones |
| Costing Method | Standard cost per unit | Project/job costing against WBS elements |
| Revenue Recognition | At shipment/delivery | Often percentage-of-completion over project life |
| Organizational Structure | Production line/work center | Cross-functional project team with a project manager |
| Capacity Planning | Standard routing/work center capacity | Project-specific resource allocation across multiple concurrent projects |

### Integration Architecture

```mermaid
flowchart TB
    A[Customer Contract] --> B[Project Definition / WBS Created]
    B --> C[Project BOM & Routing Engineered]
    C --> D[Project-Specific MRP Run]
    D --> E[Material Requirements by WBS Element]
    D --> F[Capacity Requirements by WBS Element]
    E --> G[Procurement - Project-Specific POs]
    F --> H[Resource/Labor Scheduling]
    G --> I[Project Cost Collector]
    H --> I
    I --> J[Percentage of Completion Calculation]
    J --> K[Revenue Recognition / Billing]
    I --> L[Project Budget vs. Actual Reporting]
    B --> M[Milestone Schedule]
    M --> J
```

### Project-Based MRP Mechanics

Unlike standard MRP, which nets demand against a shared, non-project-specific inventory pool, project manufacturing typically requires:

- **Project Segregation** — Materials procured or produced for a specific project are often hard-pegged (reserved exclusively) to that project's WBS element, preventing consumption by unrelated demand even if generic stock exists
- **WBS-Level Netting** — MRP explosion and net requirements calculations run at the WBS element level rather than a plant-wide aggregate, since each project may have distinct engineering specifications for otherwise similar components
- **Project-Specific Lead Time Overrides** — Long-lead engineered components may require project-specific procurement lead times that differ from standard catalog lead times

$$Net\ Requirement_{WBS} = Gross\ Requirement_{WBS} - (On\text{-}Hand_{pegged\ to\ WBS} + Scheduled\ Receipts_{pegged\ to\ WBS})$$

### Engineering Change Integration

Because ETO projects frequently undergo design evolution during execution, project manufacturing environments require tight integration between Engineering Change Management and the project BOM:

- Engineering Change Orders (ECOs) issued mid-project must be evaluated for impact on already-procured or already-fabricated components
- Configuration management tracks which BOM revision applies to which physical unit/serial number when multiple units of a project (e.g., multiple identical vessels in a shipbuilding contract) are at different completion stages

### Cost Collection and Percentage of Completion

Project manufacturing costing accumulates actual costs (labor, material, subcontract, overhead) against WBS elements, compared against budgeted cost to calculate progress:

$$POC = \frac{Actual\ Cost\ Incurred}{Estimated\ Total\ Cost\ at\ Completion} \quad \text{(cost-to-cost method)}$$

Alternative POC measurement methods include units-of-delivery (physical milestones completed) and effort-expended (labor hours consumed vs. total estimated), selected based on which best reflects actual progress for the project type. [Inference] Method selection is governed by applicable accounting standards (e.g., ASC 606 / IFRS 15 considerations) and contract terms, which vary by jurisdiction and are outside standard ERP configuration alone.

### Example: Multi-Unit ETO Project

A contract for three custom industrial compressors, each with minor customer-specific configuration differences, is structured as:

1. Project header created with WBS: `PROJ-4471` → `WBS-ENG` (engineering), `WBS-PROC` (procurement), `WBS-FAB-01/02/03` (fabrication per unit), `WBS-TEST` (commissioning)
2. Each unit's fabrication WBS element carries its own project BOM variant reflecting unit-specific configuration
3. MRP nets requirements separately per unit WBS, generating distinct purchase requisitions even for common long-lead components (e.g., compressor housings) because each is pegged to its specific unit
4. As Unit 1 completes fabrication and moves to `WBS-TEST`, actual costs roll up against that WBS element, updating the project's overall POC calculation
5. Milestone billing triggers an invoice to the customer upon Unit 1 reaching "Factory Acceptance Test Complete" status

### Key Points

- Project manufacturing requires MRP logic to operate at a finer granularity (WBS element/project) than standard plant-wide netting, which increases planning complexity but preserves project cost and material integrity
- Hard pegging (project-specific material reservation) is a defining mechanical difference from repetitive manufacturing's shared-pool netting logic
- Engineering change management integration is more critical in ETO than in repetitive manufacturing, since design evolution during active production is common and must be reconciled against already-committed procurement
- Percentage-of-completion accounting ties financial reporting directly to project execution progress, making accurate WBS-level cost collection a financial reporting requirement, not just an operational convenience
- Multiple concurrent projects compete for shared resource pools (engineering staff, specialized fabrication capacity), requiring portfolio-level resource leveling beyond single-project scheduling

### Related Topics

- Engineer-to-Order (ETO) Configuration and Variant Management
- Work Breakdown Structure (WBS) Design and Cost Collection
- Engineering Change Management Integration
- Percentage-of-Completion Revenue Recognition (ASC 606/IFRS 15)
- Multi-Project Resource Leveling and Portfolio Scheduling
- Hard Pegging vs. Soft Pegging in Project MRP