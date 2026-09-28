## Industrial Machinery and Equipment


### Conceptual Foundations

Industrial Machinery and Equipment (often termed "heavy equipment" or "capital equipment" manufacturing) ERP/MRP is shaped by **engineer-to-order (ETO) and configure-to-order production models** operating alongside standard make-to-stock components, **long-horizon, project-structured production** for complex, expensive units built in low volumes, **extensive after-sales service and spare parts business** that in many organizations generates comparable or greater revenue than original equipment sales, and **heavy reliance on project-based costing and scheduling** integrated with, rather than separate from, core MRP logic. Where electronics manufacturing manages high-volume, short-lifecycle production, industrial machinery typically manufactures low-volume, high-value, long-service-life equipment where a single order may represent a multi-month or multi-year project rather than a standard production run.

### Engineer-to-Order (ETO) vs. Configure-to-Order vs. Make-to-Stock

Industrial machinery manufacturers frequently operate multiple production strategies simultaneously within a single ERP instance, applied differently across their product/component portfolio:

| Strategy | Characteristics | MRP/Planning Approach |
| --- | --- | --- |
| **Engineer-to-Order (ETO)** | Each order requires substantial new engineering design work specific to that customer's requirements; the BOM does not exist until engineering completes it | MRP planning cannot begin in earnest until engineering releases a BOM; project-based scheduling integrated with engineering milestones is often more central than standard MRP netting for these orders |
| **Configure-to-Order (CTO)** | A defined range of engineered options/modules can be configured per order, similar in spirit to automotive variant configuration but typically with more extensive engineering-level customization per configuration | Variant configuration logic generates the specific BOM/routing from selected options, similar to the automotive configurable-BOM pattern, but often at a level of individual component/module engineering choice with more schedule impact per option |
| **Make-to-Stock (MTS)** | Standard replacement/spare parts and common sub-components produced to forecast/stock | Standard MRP netting and replenishment logic, similar to conventional discrete manufacturing |

A single industrial machinery manufacturer commonly runs all three simultaneously — the main equipment unit produced ETO or CTO, while common spare parts and standard sub-assemblies are planned MTS — requiring the ERP to support materially different planning logic per item within the same system, and requiring clear master data flags governing which planning strategy applies to which item.

```mermaid
flowchart TB
    ORDER[Customer Order] --> TYPE{Order Type}
    TYPE -- Fully Custom --> ETO[Engineer-to-Order]
    TYPE -- Configured from Options --> CTO[Configure-to-Order]
    ETO --> ENG[Engineering Design Phase]
    ENG --> BOMGEN[BOM Released]
    CTO --> CONFIG[Variant Configuration Engine]
    CONFIG --> BOMGEN
    BOMGEN --> MRP[MRP Planning Begins]
    STOCK[Common Spares/Sub-Assemblies] --> MTS[Make-to-Stock MRP]
```

### Project-Based Production Planning

For ETO and often CTO orders, a single customer order functions more like a **project** than a standard production order, requiring integration between MRP and project management disciplines not typically central to higher-volume discrete manufacturing:

- **Engineering milestone dependency**: Production scheduling for an ETO order is gated by engineering completion milestones (design release, drawing approval, customer design sign-off), meaning the MRP-relevant "start date" for procurement and production planning is itself a project schedule output, not a fixed known date at order entry — requiring tight integration between project scheduling tools and MRP trigger logic
- **Long-lead, high-value component procurement**: Major components (large castings, specialized motors, custom-fabricated structural elements) often carry long procurement lead times and high individual value, making project-level procurement tracking and expediting a significant planning focus distinct from the higher-frequency, lower-per-transaction-value procurement typical of high-volume manufacturing
- **Progress billing and percentage-of-completion accounting**: Given long project durations and high individual order value, many industrial machinery contracts use **percentage-of-completion** revenue recognition and **progress billing** (invoicing tied to defined project milestones rather than final delivery), requiring the ERP's project/financial module to track completion percentage against production and engineering progress data, not merely standard sales-order-to-invoice financial flow

```mermaid
sequenceDiagram
    participant Sales as Sales/Contract
    participant Eng as Engineering
    participant MRP as MRP/Procurement
    participant Prod as Production
    participant Fin as Finance
    Sales->>Eng: Order Received - Engineering Required
    Eng->>Eng: Design Phase - Milestone Tracking
    Eng->>MRP: BOM Released at Milestone
    MRP->>Prod: Long-Lead Procurement Triggered
    Prod->>Fin: Production Progress Data
    Fin->>Fin: Percentage-of-Completion Calculation
    Fin->>Sales: Progress Billing to Customer
```

### After-Sales Service and Spare Parts Business

For many industrial machinery manufacturers, the **installed base** of previously sold equipment generates an ongoing, often highly profitable, spare parts and service revenue stream that requires ERP capabilities distinct from, though connected to, original equipment production planning:

- **Long-tail spare parts demand**: Spare parts demand for a large installed base spanning many equipment generations and configurations typically exhibits classic long-tail characteristics — many parts with low, sporadic demand — requiring specialized forecasting approaches (e.g., intermittent demand forecasting methods such as Croston's method, distinct from standard time-series forecasting tuned for regular demand patterns) rather than standard MRP forecast logic tuned for higher-frequency demand
- **As-built configuration linkage for parts identification**: Correctly identifying the right spare part for a specific piece of fielded equipment requires linkage back to that unit's as-built configuration (which may differ from current standard configuration due to running engineering changes over the equipment's production life) — structurally similar to the aerospace as-built/as-maintained traceability challenge, applied here primarily to support accurate spare parts ordering rather than regulatory compliance
- **Service level agreements and equipment uptime commitments**: Many industrial equipment manufacturers offer service contracts with defined uptime or response-time commitments, requiring spare parts inventory positioning (often at strategically distributed service locations) planned against service-level risk rather than pure inventory carrying cost minimization — connecting to the predictive maintenance patterns for anticipating parts demand ahead of failure where sensor data is available

```mermaid
flowchart LR
    INSTALL[Installed Equipment Base] --> ASBUILT[As-Built Configuration Record]
    ASBUILT --> IDPART[Correct Spare Part Identification]
    SERVICE[Service Contract SLA] --> POSITION[Strategic Spares Positioning]
    IDPART --> ORDER[Spare Parts Order]
    POSITION --> ORDER
    DEMAND[Intermittent Demand Pattern] --> FORECAST[Specialized Forecasting - Croston's Method etc.]
    FORECAST --> POSITION
```

### Capacity Planning for Low-Volume, High-Complexity Production

Standard MRP capacity requirements planning, tuned for repetitive production with well-established standard times, requires adaptation for industrial machinery's low-volume, often first-of-a-kind (for a given configuration) production:

- **Estimated vs. standard routing times**: Because many ETO configurations are produced infrequently or uniquely, routing time estimates are often based on engineering estimation or analogous-product history rather than established standard times refined through repetitive production experience — introducing more capacity planning uncertainty than high-volume repetitive manufacturing
- **Resource/skill-constrained scheduling**: Complex equipment assembly often requires specialized skilled labor (certified welders, specific technical certifications) that may represent a tighter capacity constraint than machine capacity itself, requiring capacity planning to model skilled-labor availability as a distinct constraint dimension alongside equipment/work-center capacity
- **Large physical footprint and assembly-space constraints**: Large equipment under assembly can occupy significant floor space for extended periods, meaning physical assembly-bay/floor-space availability can itself function as a capacity constraint requiring explicit planning, distinct from the machine-hour or labor-hour capacity units typical of standard CRP

### Key Points

- Industrial machinery manufacturers typically run engineer-to-order, configure-to-order, and make-to-stock planning strategies simultaneously within one ERP instance, requiring item-level planning-strategy master data flags and materially different logic per strategy.
- Project-based production planning — engineering milestone-gated procurement/production triggers, percentage-of-completion billing — integrates project management discipline into MRP more deeply than standard discrete manufacturing planning.
- Long-lead, high-value component procurement makes project-level procurement tracking and expediting a central planning focus, distinct from the higher-frequency, lower-value transaction patterns of high-volume manufacturing.
- After-sales spare parts business, often highly profitable, requires intermittent-demand forecasting methods and as-built configuration linkage distinct from original equipment production planning logic.
- Service-level-agreement-driven spare parts positioning prioritizes equipment uptime risk mitigation over pure inventory cost minimization at strategically distributed service locations.
- Capacity planning must often account for skilled-labor constraints and physical assembly-space availability as distinct, sometimes binding, constraint dimensions beyond standard machine-hour capacity.

### Sector-Specific Challenges

- **Engineering-to-production handoff risk**: The dependency of MRP/procurement triggering on engineering milestone completion creates schedule risk concentrated at the engineering-to-production handoff — engineering delays cascade directly into production schedule risk in a way that's less pronounced when BOMs are stable and known well in advance of production start.
- **Capacity planning uncertainty for unique/infrequent configurations**: [Inference] Because many ETO/CTO configurations are produced rarely or uniquely, routing time estimates carry inherently more uncertainty than the well-validated standard times available in repetitive manufacturing, making capacity planning accuracy for this sector generally more challenging than for high-volume discrete manufacturing, though the degree varies with how standardized a given manufacturer's configuration options are.
- **Long product service life spare parts support obligations**: Given industrial equipment's often multi-decade service life, manufacturers face long-tail obsolescence management challenges for spare parts components (similar in structure to the aerospace and electronics obsolescence challenges) that must be balanced against the economics of supporting low-demand parts for equipment sold many years prior.
- **Balancing new-equipment and service business resource allocation**: When production capacity or skilled labor is constrained, allocating resources between new-equipment production (often lower margin, higher strategic/relationship value) and service/spare-parts fulfillment (often higher margin, contractually obligated under SLAs) requires cross-functional prioritization decisions beyond standard MRP order sequencing logic.

### Related Topics

- Engineer-to-order project scheduling and MRP integration patterns
- Percentage-of-completion revenue recognition and progress billing in ERP
- Intermittent demand forecasting methods (Croston's method and variants) for spare parts
- As-built configuration tracking for installed-base spare parts identification
- Skilled-labor and physical-space constrained capacity planning
- Service level agreement-driven spare parts inventory positioning strategy