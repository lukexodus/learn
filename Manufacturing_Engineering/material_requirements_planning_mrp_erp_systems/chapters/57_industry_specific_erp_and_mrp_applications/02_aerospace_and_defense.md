## Aerospace and Defense


### Conceptual Foundations

Aerospace and Defense (A&D) manufacturing presents a distinct ERP/MRP profile compared to high-volume discrete manufacturing sectors like automotive: extremely long product lifecycles (decades of production and field support), low-volume/high-complexity production, exceptionally stringent regulatory and configuration control requirements, and program-based contracting structures (often government contracts with specific cost-accounting and compliance obligations) that shape how the ERP must model cost, schedule, and configuration. Where automotive MRP optimizes for high-volume repetitive flow, A&D MRP must optimize for **configuration precision, full lifecycle traceability, and contract compliance** across production runs that may span single-digit to low-hundreds of units per year for a given program.

### Configuration Management and As-Built Traceability

Configuration management (CM) is the most architecturally distinctive requirement in A&D ERP, driven by the safety-critical nature of the product, long service life, and regulatory oversight (civil aviation authorities for commercial aerospace, defense procurement regulations for military programs).

**Effectivity-Based BOM Management**

Unlike a single "current" BOM, A&D BOMs are managed with **effectivity** — a BOM configuration applies to a specific range of serial numbers, date ranges, or engineering change states, because different units of the same program may be built to different configurations over the product's long production run as engineering changes are incorporated. An ERP must track, for any given serial number, the exact BOM, routing, and engineering revision that applied at build time — not merely the current BOM.

**As-Designed vs. As-Built vs. As-Maintained**

Three distinct configuration states must be tracked and reconciled:

- **As-designed**: The engineering-approved baseline configuration (the "should be" state)
- **As-built**: The actual configuration of a specific serial-numbered unit as manufactured, which may deviate from as-designed through approved engineering changes, waivers, or authorized substitutions
- **As-maintained**: The current configuration of a fielded unit after in-service modifications, repairs, and part replacements over its operational life — which can diverge further from as-built over years or decades of service

```mermaid
flowchart TB
    DESIGN[As-Designed Configuration - Engineering Baseline] --> BUILD[As-Built Configuration - Serial Number Specific]
    BUILD --> MAINT[As-Maintained Configuration - Current Fielded State]
    ECN[Engineering Change Notice] -.->|Effectivity Applied| DESIGN
    WAIVER[Deviation/Waiver] -.->|Documented Exception| BUILD
    REPAIR[Field Repair/Modification] -.->|Logged Update| MAINT
    BUILD --> TRACE[Full Traceability Record per Serial Number]
    MAINT --> TRACE
```

This three-state model, and the requirement to maintain reconcilable records across all three for the entire service life of the product (which for military aircraft or infrastructure can span 30+ years), is significantly more demanding than the configuration tracking typical of most other manufacturing sectors, and directly shapes A&D-specific ERP functionality around engineering change management, deviation/waiver workflows, and long-term records retention.

### Long Lead Time and Low-Volume Production Planning

A&D components frequently involve extremely long procurement lead times — specialized forgings, castings, and certified materials can have lead times measured in many months to over a year — combined with low annual production volumes. This combination breaks several assumptions common in high-volume MRP tuning:

- **Long-range MRP horizons**: Planning horizons must extend far beyond typical discrete manufacturing MRP runs to accommodate multi-month/multi-year procurement lead times, requiring robust long-term demand/program forecast integration rather than short-term order-driven netting alone
- **Economic order quantity logic often inverted**: With low annual volumes and high per-unit component costs (certified aerospace-grade materials, precision-machined parts), lot-for-lot ordering aligned precisely to program requirements is typically more appropriate than standard EOQ-style batch sizing logic tuned for high-volume repetitive production
- **Program-driven, not purely demand-driven, planning**: Production is frequently tied to specific contract deliverable schedules (a defined number of units against a government or commercial program contract) rather than continuous demand forecasting — MRP must plan against firm program schedules with less reliance on statistical forecast smoothing than typical make-to-stock environments

### Contract-Based Cost Accounting

Many A&D programs, particularly government/defense contracts, impose specific **cost accounting standards** (in the US context, governed by Cost Accounting Standards / CAS, and Federal Acquisition Regulation / FAR requirements) that constrain how costs must be tracked, allocated, and reported — requirements distinct from standard commercial cost accounting practice embedded in typical ERP financial modules.

- **Contract-level cost segregation**: Costs must often be tracked and reported at the individual contract/program level with auditable traceability, rather than aggregated at a plant or product-line level as is typical commercial practice
- **Earned Value Management (EVM)**: Many government contracts require **Earned Value Management** reporting — a project-cost-control methodology comparing planned value, earned value, and actual cost to assess program schedule and cost performance — which requires the ERP's project/program cost tracking to integrate tightly with scheduling and production data, not merely standard job costing
- **Allowable/unallowable cost classification**: Government cost-reimbursement contracts require costs to be classified according to specific allowability rules (certain categories of cost are contractually unallowable for reimbursement), a classification and audit-trail requirement typically absent from standard commercial ERP cost accounting configuration

```mermaid
flowchart LR
    subgraph Program["Program/Contract Cost Structure"]
        WBS[Work Breakdown Structure]
        PV[Planned Value]
        EV[Earned Value]
        AC[Actual Cost]
    end
    WBS --> PV
    PRODUCTION[Production/Schedule Data] --> EV
    FINANCE[Financial Transactions] --> AC
    PV & EV & AC --> VARIANCE[Cost/Schedule Variance Analysis]
    VARIANCE --> REPORT[Contractual EVM Reporting]
```

### Regulatory and Compliance Frameworks

A&D ERP configuration must support compliance with multiple overlapping regulatory regimes, which shape master data structures, access controls, and process design:

- **Quality management standards**: AS9100 (the aerospace-specific extension of ISO 9001 quality management standards) imposes quality process and documentation requirements more stringent than general manufacturing quality standards, directly shaping ERP quality module configuration
- **Export control compliance**: Defense and certain dual-use aerospace technologies are subject to export control regulation (in the US context, International Traffic in Arms Regulations / ITAR and Export Administration Regulations / EAR) that restrict what technical data can be shared with foreign nationals or exported to certain countries — this has direct ERP implications for access control (restricting system access to technical data based on user citizenship/nationality attributes) and for supply chain sourcing decisions
- **Counterfeit parts prevention**: Given the safety-critical and often long-service-life nature of A&D components, robust supplier qualification and parts authentication processes (particularly for electronic components subject to counterfeit risk in secondary markets) are typically embedded in procurement workflows with more rigor than standard commercial procurement
- **First Article Inspection (FAI)**: Formal, documented inspection of the first production unit of a new or changed part configuration against engineering requirements, a quality gate less commonly formalized to this degree in other manufacturing sectors

### Maintenance, Repair, and Overhaul (MRO) Integration

A&D products, particularly aircraft and defense platforms, typically have operational lifecycles requiring extensive **Maintenance, Repair, and Overhaul (MRO)** support long after initial production — creating an ERP requirement to support not just manufacturing but the full in-service lifecycle:

- **Time-and-cycle-based maintenance scheduling**: Aircraft components often have maintenance intervals defined by flight hours or cycles (takeoff/landing cycles) rather than calendar time alone, requiring MRP/maintenance planning logic that tracks and forecasts against usage-based, not purely time-based, triggers — connecting to the predictive maintenance patterns
- **Spares provisioning across a fielded fleet**: Planning spare parts inventory to support a geographically distributed fleet over decades of service, often requiring probabilistic sparing models (balancing spares stocking cost against the operational cost of aircraft-on-ground/mission-critical-equipment-down situations) distinct from standard MRP safety stock formulas tuned for production continuity rather than fleet availability
- **Reverse logistics for repairable components**: Many A&D components are repaired/overhauled and returned to service rather than consumed and replaced, requiring the ERP to track repairable-item inventory pools, repair turnaround planning, and exchange/loaner part logistics alongside conventional consumable-parts MRP logic

### Key Points

- A&D ERP is distinguished by configuration management rigor — effectivity-based BOMs and the as-designed/as-built/as-maintained triad — driven by decades-long service lives and safety-critical regulatory oversight, exceeding configuration control requirements typical of other manufacturing sectors.
- Long procurement lead times combined with low production volumes invert typical MRP tuning assumptions: lot-for-lot, program-driven planning is generally more appropriate than EOQ-based batch sizing tuned for high-volume flow.
- Government contract cost accounting (CAS/FAR compliance, Earned Value Management, allowable/unallowable cost classification) requires ERP financial/project cost tracking capability well beyond standard commercial cost accounting configuration.
- Export control regulation (ITAR/EAR) directly shapes ERP access control architecture, restricting technical data visibility based on user nationality/citizenship attributes — a requirement largely unique to this sector.
- MRO lifecycle support extends A&D ERP requirements well beyond production into usage-based maintenance scheduling, fleet-wide spares provisioning, and repairable-item reverse logistics.
- AS9100 quality standards and First Article Inspection formalize quality gates more rigorously than typical general manufacturing quality processes.

### Sector-Specific Challenges

- **Long-term data retention and system longevity**: Given multi-decade product service lives, A&D organizations face the challenge of maintaining accessible, auditable configuration and traceability records across ERP system migrations and upgrades that may span the product's entire operational life — a records-continuity challenge more severe than in sectors with shorter product lifecycles.
- **Balancing commercial and defense program requirements**: Organizations serving both commercial aerospace and defense customers within a single ERP instance must accommodate differing regulatory regimes (commercial aviation authority requirements vs. defense procurement regulations) without compromising the segregation export control compliance requires.
- **Supply chain fragility for specialized materials**: [Inference] Reliance on a limited number of qualified suppliers for certified aerospace-grade materials and specialized processes creates supply chain concentration risk that standard multi-sourcing MRP strategies common in other sectors are less able to mitigate, given the extensive qualification burden required to bring a new supplier online for safety-critical components.
- **Program cost overrun visibility**: Given EVM reporting obligations and contractual cost accountability, timely and accurate program cost/schedule variance visibility is both a contractual requirement and a significant system integration challenge, particularly reconciling production execution data with project-level financial cost tracking.

### Related Topics

- Engineering change management and effectivity-based BOM design
- Earned Value Management (EVM) system integration with ERP
- Export control compliance architecture (ITAR/EAR) in enterprise systems
- Usage-based (flight-hour/cycle) maintenance planning for fleet operations
- Repairable item and reverse logistics inventory management
- AS9100 quality management system configuration in ERP