## Engineer to Order

### Definition and Core Concept

Engineer to Order (ETO) is a production strategy in which product design and engineering work occur *after* a customer order is received, because no standard, pre-existing Bill of Materials (BOM) or routing exists for the ordered item. Each order (or each project) requires some degree of new or substantially modified engineering before a BOM and routing can even be defined, let alone procured against or produced.

The **customer order decoupling point (CODP)** in ETO sits at the very front of the value chain — before design/engineering itself. Nothing downstream of the customer order is forecast-driven in the conventional MRP sense: engineering, procurement, fabrication, assembly, and test are all sequenced from the specific order or project.

### Position in the Manufacturing Strategy Spectrum

| Strategy | CODP Location | What Exists Before the Order |
| --- | --- | --- |
| Make to Stock (MTS) | After finished goods | Finished goods inventory |
| Assemble to Order (ATO) | Before final assembly | Components/subassemblies, planning BOM |
| Configure to Order (CTO) | Before final assembly (rule-resolved) | Super BOM, configuration rules |
| Make to Order (MTO) | Before fabrication | Standard BOM and routing |
| **Engineer to Order (ETO)** | **Before design** | **Nothing — no standard BOM/routing exists** |

ETO is the extreme upstream end of the CODP spectrum. Unlike MTO, where the product design is fixed and only production timing is order-triggered, ETO's defining characteristic is that **the engineering deliverable itself (BOM, drawings, routing) is part of what the customer is ordering and paying for**.

### Distinguishing ETO from MTO and CTO

- **MTO**: Standard BOM/routing pre-exists; the order triggers production of an already-designed item.
- **CTO**: A super BOM and dependency rules pre-exist; the order selects among pre-engineered valid combinations, resolved automatically.
- **ETO**: No usable BOM/routing pre-exists for the specific order; engineers must perform calculation, design, drafting, and specification work — often against unique customer requirements — before a BOM can be released to production.

**[Inference]** In practice, many ETO businesses maintain a library of prior designs, modules, or "engineering templates" that are reused and adapted rather than designed from a blank sheet each time; the boundary between "heavy CTO" and "light ETO" is therefore often a matter of degree rather than a hard line, and industry usage of the term varies by sector.

### Structural Characteristics of ETO Environments

- **Project-based execution**: ETO orders are frequently managed as discrete **projects** (often using Project Systems / WBS structures within the ERP) rather than as simple sales-order-to-production-order flows, because engineering, procurement, and production must be sequenced and tracked as project phases/milestones.
- **Engineering Bill of Materials (EBOM) vs. Manufacturing Bill of Materials (MBOM)**:
  - The **EBOM** is created by engineering during the design phase, structured around functional/design logic.
  - The **MBOM** is derived from the EBOM, restructured around how the product is actually manufactured and assembled (sequencing, make/buy decisions, routing alignment).
  - The EBOM-to-MBOM translation is itself a significant process step in ETO that does not exist in MTS/MTO/ATO/CTO, where a single production-ready BOM already exists.
- **Engineering Change Management**: Because the design is being created fresh (or heavily modified) per order, engineering changes during the order lifecycle are common and must be tightly controlled (ECN/ECR processes) to prevent procurement or production from proceeding against superseded design data.
- **Long, variable lead times**: cumulative lead time includes design/engineering time, which is itself variable and harder to estimate than fabrication/procurement lead times.

```mermaid
flowchart TD
    A[Customer Inquiry / RFQ] --> B[Feasibility & Preliminary Design Estimate]
    B --> C[Contract / Order Confirmation]
    C --> D[Detailed Engineering & Design]
    D --> E[Engineering BOM - EBOM Released]
    E --> F[EBOM to MBOM Translation]
    F --> G[MRP Explosion on MBOM]
    G --> H[Procurement: Long-Lead Items First]
    G --> I[Production/Fabrication Orders]
    H --> J[Final Assembly & Test]
    I --> J
    J --> K[Delivery / Site Installation, if applicable]
```

### MRP and Project Systems Mechanics Under ETO

1. **Pre-sales estimating**: Because no BOM exists yet, initial costing/quoting relies on **parametric estimating**, historical project analogs, or preliminary "should-cost" models rather than an exploded BOM cost roll-up.
2. **Project/WBS structure**: The order is represented as a project with a Work Breakdown Structure (WBS), often with phases such as Engineering, Procurement, Fabrication, Assembly, Test, and Commissioning — each phase carrying its own budget, schedule, and resource assignments.
3. **Engineering release milestone**: MRP-relevant planning typically cannot begin in earnest until the EBOM (or at least long-lead-item specifications) is released; some long-lead-time raw materials or components may be provisionally ordered against preliminary specifications to compress overall project duration (a risk/lead-time tradeoff).
4. **MRP explosion on the MBOM**, once released, proceeds conceptually like MTO — net requirements calculated against project-specific (often segregated/project stock) on-hand and on-order quantities:

$$\text{Net Requirement}_{i,\text{project}} = \text{Gross Requirement}_{i,\text{project}} - \text{Project Stock}_{i} - \text{Scheduled Receipts}_{i,\text{project}}$$

5. **Project-based costing and revenue recognition**: Because ETO projects can span long durations, percentage-of-completion accounting and milestone billing are common, tightly coupling the ERP's project/costing module to the MRP/production execution modules.
6. **Configuration/engineering reuse**: Where feasible, standard modules or subassemblies from prior projects (sometimes captured in a partial CTO-style super BOM for the reusable portions) are incorporated to reduce the scope of net-new engineering per order.

### Item Master and System Configuration

- **WBS elements and network activities**: The core planning objects in ETO are frequently the project's WBS elements and network activities (in Project System / Project Portfolio Management modules) rather than a simple MPS line.
- **Project stock / individual project segregation**: Materials procured or produced for a specific project are segregated similarly to sales-order stock in MTO, preventing cross-project consumption.
- **Engineering/design data integration**: ETO environments frequently require integration between the ERP and **PLM (Product Lifecycle Management)** or CAD systems, since the EBOM is typically generated in engineering design tools and must be transferred (often via a formal EBOM-to-MBOM handoff process) into the ERP for production planning.
- **Milestone/progress billing configuration**: Sales order or project billing plans tied to WBS milestone completion rather than simple order-ship-invoice logic.

**[Inference]** The specific module names (e.g., "Project System," "PPM") and integration patterns described are most directly associated with SAP-style ERP architecture; other platforms (Oracle Projects, Microsoft Dynamics 365 Project Operations, Infor) implement functionally similar project-based planning and EBOM/MBOM handling under different module names, and dedicated PLM systems (Siemens Teamcenter, PTC Windchill) are commonly used alongside the ERP specifically to manage the EBOM and engineering change process.

### When ETO Is the Appropriate Strategy

ETO is typically selected — or rather, is unavoidable — when:

- **Each customer's requirements are sufficiently unique** that no standard design can satisfy them (custom industrial plants, ships, large capital equipment, bespoke construction/fabrication projects).
- **Regulatory, site-specific, or performance-specific constraints** require unique engineering calculations per project (structural steel, pressure vessels, custom power/process equipment).
- **The product is effectively one-of-a-kind or produced in very low volume** (large machinery, specialized tooling, custom vessels/aircraft components).

Typical industries: shipbuilding, heavy industrial equipment, construction and infrastructure projects, custom automation/tooling, aerospace/defense (project-specific systems), power generation equipment, process plant construction.

### Advantages

- **Maximum customization capability** — the only strategy able to fully satisfy unique, non-standardizable customer requirements.
- **No speculative inventory or design investment** — engineering and material commitment occur only against confirmed, funded orders.
- **Premium pricing potential** — customers requiring true customization typically accept (and are billed for) the engineering effort as part of project value.

### Disadvantages and Risks

- **Longest lead times of any strategy** — design/engineering time adds substantially to the cumulative lead time before any procurement or fabrication can even begin.
- **High estimating and quoting risk** — pre-sales cost/schedule estimates are made before detailed design exists, creating significant exposure to cost overrun or schedule slippage if the actual engineered solution differs from the estimate.
- **Engineering change risk** — changes discovered mid-project (design errors, customer-requested changes, site condition discoveries) can cascade through procurement and production commitments already made.
- **Resource and capacity planning difficulty** — engineering, not just shop-floor capacity, becomes a planning constraint; skilled engineering headcount availability can be as limiting as machine capacity.
- **Complex cost control** — percentage-of-completion accounting, milestone billing, and project cost variance tracking require tighter integration between project management, costing, and MRP/execution than simpler strategies.

### Key Performance Indicators

- **Engineering cycle time**: time from order confirmation to EBOM/MBOM release.
- **Estimate accuracy**: variance between pre-sales cost/schedule estimate and actual project cost/schedule at completion.
- **Engineering change order (ECO) volume and impact**: number and cost/schedule impact of changes after initial release.
- **Project milestone adherence**: percentage of WBS milestones met on schedule.
- **Project gross margin**: actual margin realized versus quoted margin, a key measure of estimating and execution discipline.

### Worked Example (Simplified Project Timeline)

A custom industrial conveyor system project has the following planned WBS phase durations: engineering 6 weeks, long-lead procurement (motors, drives) 8 weeks (started in parallel after preliminary specs, week 2 of engineering), fabrication 5 weeks (starts after EBOM/MBOM release at week 6), assembly and test 3 weeks, site installation 2 weeks.

$$\text{Project Duration} \approx \max(6 + 5, 2 + 8) + 3 + 2$$

Engineering-to-fabrication path: $6 + 5 = 11$ weeks to end of fabrication. Long-lead procurement path (started at week 2, running 8 weeks): completes at week 10, before fabrication needs it (week 11) — not the constraining path here.

$$\text{Total Project Duration} \approx 11 + 3 + 2 = 16 \text{ weeks}$$

This kind of **critical path analysis** across engineering, procurement, and production phases is a standard planning technique in ETO project scheduling, distinct from the simpler backward-scheduling logic sufficient for MTO.

### Hybrid Strategies

- **ETO with modular reuse ("Engineer to Order with standard modules")**: Many ETO businesses maintain a partial CTO-style library of standardized subassemblies or modules, engineering only the project-unique interfaces and integration — reducing net-new design scope per order while retaining full customization at the system level.
- **ETO transitioning to MTO over a product's lifecycle**: A product initially delivered as ETO may, after several similar projects, have its design standardized into a repeatable MTO or CTO offering as the market and internal design converge on a common configuration.

### Common Pitfalls

- Committing to firm delivery dates and fixed pricing before engineering scope is sufficiently understood, exposing the business to margin erosion from estimating error.
- Allowing procurement or fabrication to proceed against a pre-EBOM-release specification without formal change control, causing rework when the released EBOM differs.
- Treating engineering capacity as unconstrained in project scheduling, causing systematic delay when multiple concurrent projects compete for the same design resources.
- Failing to formally translate the EBOM into a production-ready MBOM, leading to inefficient or infeasible manufacturing sequences being used directly from design-oriented BOM structure.

**Next Steps**

- Make to Order (MTO)
- Configure to Order (CTO)
- Engineering BOM (EBOM) vs. Manufacturing BOM (MBOM)
- Project Systems and Work Breakdown Structures (WBS) in ERP
- Engineering Change Management (ECN/ECR Processes)
- PLM–ERP Integration
- Percentage-of-Completion Project Costing and Milestone Billing
- Critical Path Scheduling for Multi-Phase Projects