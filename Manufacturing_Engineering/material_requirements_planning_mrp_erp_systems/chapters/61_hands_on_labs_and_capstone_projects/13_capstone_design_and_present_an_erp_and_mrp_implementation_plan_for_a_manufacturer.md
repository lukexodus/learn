## Capstone: Design and Present an ERP and MRP Implementation Plan for a Manufacturer


### Capstone Overview

This capstone requires synthesizing prior curriculum concepts (MRP logic, ERP module architecture, BOM structures, master scheduling, change management) into a single deliverable: a comprehensive ERP/MRP implementation plan for a hypothetical or real manufacturing organization, culminating in a formal presentation to stakeholders (simulated executives, instructors, or peer review panels).

### Learning Objectives

**Key Points**

- Demonstrate ability to translate business requirements into a phased ERP/MRP implementation roadmap
- Apply MRP theory (BOM explosion, lead time offsetting, lot sizing) to a realistic manufacturing scenario
- Justify module selection, vendor/architecture tradeoffs, and data migration strategy with defensible reasoning
- Communicate technical implementation plans to a non-technical stakeholder audience
- Identify and mitigate common ERP implementation risks (scope creep, data quality, change resistance, go-live cutover failure)

### Capstone Deliverable Structure

A complete implementation plan typically contains the following sections. Each is detailed below with content expectations.

#### 1. Company and Manufacturing Profile

Define the fictional or real manufacturer's baseline:

- Industry vertical (discrete manufacturing, process manufacturing, mixed-mode)
- Product complexity (number of SKUs, BOM depth/levels, number of variants)
- Current systems landscape (legacy MRP, spreadsheets, disconnected point solutions)
- Production strategy: Make-to-Stock (MTS), Make-to-Order (MTO), Engineer-to-Order (ETO), or Assemble-to-Order (ATO)
- Facility/plant count and whether multi-site coordination is required

[Inference] The choice of production strategy materially changes which MRP parameters (safety stock vs. order-based planning, planning time fence settings) will dominate the design, so this should be established before module scoping begins.

#### 2. Current-State (As-Is) Assessment

Document existing pain points using a structured gap analysis:

| Process Area | Current State | Pain Point | Impact |
| --- | --- | --- | --- |
| Demand Planning | Manual spreadsheet forecast | No statistical forecasting, high forecast error | Excess/obsolete inventory |
| Production Scheduling | Whiteboard/paper scheduling | No visibility into capacity constraints | Missed due dates |
| Procurement | Manual PO creation | No MRP-driven net requirements calculation | Stockouts or overordering |
| Inventory Accuracy | Periodic manual counts | Inventory records diverge from physical stock | Planning errors cascade downstream |

#### 3. Future-State (To-Be) Process Design

Define target-state processes mapped to ERP modules:

```mermaid
flowchart TD
    A[Sales Order Entry] --> B[Demand Forecast/Consumption]
    B --> C[Master Production Schedule - MPS]
    C --> D[MRP Run: BOM Explosion and Netting]
    D --> E[Planned Orders]
    E --> F{Make or Buy?}
    F -->|Make| G[Production Order Release]
    F -->|Buy| H[Purchase Order Release]
    G --> I[Shop Floor Execution]
    H --> J[Receiving/Inspection]
    I --> K[Finished Goods Inventory]
    J --> L[Raw Material Inventory]
    L --> G
    K --> M[Shipping/Fulfillment]
```

#### 4. Module Selection and Scope

Justify which ERP modules are in scope for the implementation, typically including:

- Financials (GL, AP, AR)
- Materials Management / Inventory
- Production Planning (PP/MRP)
- Sales & Distribution
- Quality Management (if regulated industry)
- Plant Maintenance (if asset-intensive)

State explicit **out-of-scope** items for phase 1 to control scope creep — this is a common evaluation criterion in capstone rubrics.

#### 5. MRP Configuration Design

This section should specify concrete MRP parameters, not just conceptual descriptions:

- **Planning strategy** per material type (e.g., strategy 40 net requirements planning for MTS finished goods vs. strategy 20 make-to-order for ETO components)
- **Lot-sizing rules**: lot-for-lot, fixed order quantity, period order quantity, or economic order quantity
- **Safety stock methodology**: static safety stock vs. dynamic (service-level-driven) safety stock
- **Planning time fence** and firming logic to prevent MRP from proposing changes inside the frozen production window
- **BOM and routing maintenance ownership** (engineering vs. planning department)

$$Q^* = \sqrt{\frac{2DS}{H}}$$

Where $Q^*$ is the economic order quantity, $D$ is annual demand, $S$ is fixed ordering cost, and $H$ is annual holding cost per unit — included here as a justified lot-sizing parameter choice where applicable, not a universal default.

[Inference] EOQ-based lot sizing is most defensible for stable, continuous-demand components; lot-for-lot is typically more appropriate for lumpy or intermittent demand, so the capstone plan should justify lot-sizing choice per material category rather than applying one rule system-wide.

#### 6. Data Migration Strategy

- Identify master data objects requiring migration/cleansing: material master, BOM, routing, vendor master, customer master, open transactional data (open POs, open sales orders, on-hand inventory)
- Define data quality validation approach (e.g., reconciliation counts, dual-entry verification during parallel run)
- Specify migration method: manual re-entry, LSMW/data migration tooling, ETL scripts, or middleware

#### 7. Implementation Methodology and Phasing

Present a phased rollout plan, commonly structured as:

```mermaid
gantt
    title Implementation Timeline (svg_diagram)
    dateFormat  YYYY-MM-DD
    section Phase 1
    Discovery and Requirements     :a1, 2027-01-05, 30d
    System Design and Configuration:a2, after a1, 45d
    section Phase 2
    Data Migration and Testing     :a3, after a2, 30d
    User Training                  :a4, after a2, 20d
    section Phase 3
    Parallel Run                   :a5, after a3, 30d
    Go-Live and Hypercare          :a6, after a5, 20d
```

Common methodology choices to justify: Big Bang vs. Phased Rollout vs. Parallel Adoption, each with tradeoffs in risk exposure, cost, and organizational disruption.

#### 8. Risk Assessment and Mitigation

| Risk | Likelihood | Impact | Mitigation |
| --- | --- | --- | --- |
| Inaccurate BOM/master data at go-live | High | High | Data audit sprint prior to migration cutover |
| User resistance to new processes | Medium | High | Change management program, super-user network |
| Underestimated customization scope | Medium | High | Fit-gap analysis before contract signing |
| Go-live cutover failure | Low | Critical | Parallel run period, rollback plan defined in advance |

#### 9. Change Management and Training Plan

- Stakeholder mapping and communication cadence
- Super-user identification and training-the-trainer approach
- Role-based training curriculum aligned to new process responsibilities

#### 10. Success Metrics / KPIs

Define measurable post-implementation targets:

- Inventory record accuracy (target: e.g., >98%)
- On-time delivery performance
- Forecast accuracy (MAPE reduction target)
- Planner productivity (planned orders processed per planner)
- Inventory turns improvement

### Presentation Requirements

**Key Points**

- Presentation should be structured for a mixed audience (executive sponsors + operational stakeholders), meaning heavy MRP parameter detail belongs in an appendix, not the main narrative
- Lead with business case and ROI framing before technical architecture
- Include a visual current-state vs. future-state comparison
- Anticipate stakeholder objections (cost, disruption risk, timeline) and address them proactively within the plan narrative
- Close with a clear "ask" — budget approval, resource commitment, or go/no-go decision point

### Evaluation Rubric (Representative)

| Criterion | Weight | Evaluation Focus |
| --- | --- | --- |
| MRP technical accuracy | 25% | Correctness of lot-sizing, safety stock, planning strategy choices |
| Business justification | 20% | Clear linkage between pain points and proposed solution |
| Risk and change management | 20% | Realistic identification of implementation risks |
| Phasing and feasibility | 15% | Realistic timeline and resource sequencing |
| Presentation clarity | 20% | Audience-appropriate communication, visual clarity |

### Common Capstone Pitfalls

- Treating ERP selection as a purely technical decision without addressing organizational change management
- Overly aggressive "Big Bang" timelines that ignore data migration and training realities
- Applying a single lot-sizing rule uniformly across all materials without justification
- Omitting a rollback/contingency plan for go-live
- Failing to define measurable post-go-live success criteria, making the plan unfalsifiable

**Next Steps**

- Fit-Gap Analysis Methodology for ERP Selection
- Change Management Frameworks for ERP Rollouts (ADKAR, Kotter's 8-Step)
- Data Migration Techniques: ETL vs. Direct Input vs. Middleware
- Parallel Run vs. Big Bang vs. Phased Go-Live: Comparative Risk Analysis
- Post-Implementation Support Models and Hypercare Planning
- Calculating ROI and TCO for ERP Implementation Projects