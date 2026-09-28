## Regulatory Product Compliance


### Overview

Regulatory Product Compliance, within the PLM–ERP/MRP integration context, refers to the systematic capture, tracking, and enforcement of legal, safety, and environmental requirements against product structures (BOMs), materials, and substances throughout the product lifecycle. It ensures that engineering designs, sourced materials, and manufactured/sold products conform to jurisdictional regulations (e.g., RoHS, REACH, Conflict Minerals, WEEE) before they reach procurement, production, or market release. This domain bridges PLM (where compliance data is authored and evaluated at the design stage) with ERP/MRP (where compliance status gates procurement, production release, and shipping).

### Key Points

- **Substance-level tracking**: Compliance is evaluated at the raw substance/material level, then rolled up through BOM levels (component → assembly → finished product).
- **Full Material Declarations (FMD)**: Suppliers provide substance composition data (typically via IPC-1752A/IEC 62474 XML formats) that populate the compliance data model.
- **Compliance as a BOM attribute**: Each BOM node carries a computed compliance status (Compliant / Non-Compliant / Unknown / Exempted) that propagates upward.
- **Regulatory gate in workflow**: PLM release processes typically include a compliance check gate before a design can transfer (via ECM/ECO) to the ERP material master for production release.
- **Cross-functional ownership**: Compliance data is jointly owned by Engineering (substance specification), Procurement (supplier declarations), Quality/Regulatory Affairs (rule interpretation), and Legal.

### Core Regulatory Frameworks

| Regulation | Scope | Key Mechanism |
| --- | --- | --- |
| RoHS (EU Directive 2011/65/EU) | Restricts hazardous substances (lead, mercury, cadmium, etc.) in electrical/electronic equipment | Homogeneous material-level substance thresholds |
| REACH (EU Regulation 1907/2006) | Registration, Evaluation, Authorisation of Chemicals | SVHC (Substances of Very High Concern) candidate list, updated biannually |
| Conflict Minerals (Dodd-Frank Section 1502) | Sourcing of tin, tantalum, tungsten, gold (3TG) | CMRT (Conflict Minerals Reporting Template) declarations |
| WEEE (EU Directive 2012/19/EU) | End-of-life electronics take-back and recycling | Product category classification and recycling symbol marking |
| California Prop 65 | Consumer warning for carcinogens/reproductive toxins | Substance list with warning label triggers |
| Persistent Organic Pollutants (POPs) | Restricts specific persistent chemicals | Substance-level ban lists |

### Data Model

**Substance → Material → BOM Node → Product** is the standard compliance data hierarchy:

1. **Substance Master**: Chemical identity (CAS number), regulatory list memberships, threshold values.
2. **Material Composition Record**: Declared percentage/mass of each substance within a homogeneous material.
3. **Part/Material Compliance Record**: Aggregated compliance result for a purchased or manufactured part, typically sourced from supplier FMD or calculated from composition.
4. **BOM Rollup Compliance**: Recursive aggregation — a parent assembly is non-compliant if any child component is non-compliant (unless declared exempt).

```mermaid
erDiagram
    SUBSTANCE ||--o{ MATERIAL_COMPOSITION : "declared in"
    MATERIAL_COMPOSITION }o--|| MATERIAL : "composes"
    MATERIAL ||--o{ BOM_NODE : "used at"
    BOM_NODE ||--o{ BOM_NODE : "parent of"
    SUPPLIER ||--o{ FMD_DECLARATION : "submits"
    FMD_DECLARATION ||--o{ MATERIAL_COMPOSITION : "provides"
    REGULATION ||--o{ SUBSTANCE : "restricts"
```

### Process Flow: Design-to-Release Compliance Gate

```mermaid
flowchart TD
    A[Engineering creates/revises BOM in PLM] --> B{Supplier FMD on file?}
    B -- No --> C[Request FMD from Supplier via Portal]
    C --> B
    B -- Yes --> D[Run Compliance Rollup Calculation]
    D --> E{All nodes compliant?}
    E -- No --> F[Flag Non-Compliant Components]
    F --> G[Engineering Substitutes Material or Requests Exemption]
    G --> D
    E -- Yes --> H[Compliance Status = PASS attached to ECO]
    H --> I[ECO Released, Material Master Synced to ERP]
    I --> J[Procurement/MRP Allowed to Order Part]
```

### Integration Points with MRP/ERP

- **Material Master extension**: Compliance status and applicable regulation flags are stored as classification characteristics or custom fields on the Material Master, visible to MRP planners.
- **Procurement blocking**: A non-compliant or "Unknown" status material can be configured to block Purchase Order creation or trigger a warning/approval workflow.
- **Sales order/shipping gate**: Finished goods compliance status can block delivery creation for specific destination countries with differing regulatory requirements (e.g., a product compliant for the US market but not the EU).
- **Engineering Change Management (ECM) synchronization**: When PLM issues an Engineering Change Order (ECO) affecting a substance-restricted component, the ERP Material Master and any open Production Orders must be evaluated for impact.
- **Batch/Lot traceability**: For substance-restricted industries, lot-level genealogy in the ERP allows compliance status to be traced to specific supplier shipments, supporting recall and audit scenarios.

### Example

A contract electronics manufacturer designs a new PCB assembly:

1. Engineering specifies a capacitor (Material `CAP-104-X`) in the EBOM.
2. The supplier's IPC-1752A Full Material Declaration shows the capacitor contains 0.15% lead by homogeneous material weight — exceeding the RoHS threshold of 0.1% for lead.
3. The PLM compliance engine flags `CAP-104-X` as **Non-Compliant (RoHS)** and propagates the flag up to the PCB assembly and finished product BOM nodes.
4. The ECO cannot be released to "Production" status in PLM; the ERP Material Master for the finished good remains blocked from MRP-driven procurement release.
5. Engineering substitutes a RoHS-compliant capacitor (`CAP-104-Y`); the compliance rollup re-runs, returns PASS, and the ECO transfers to ERP, unblocking the material for planning and purchasing.

### Common Pitfalls

- **Stale supplier declarations**: FMDs not re-collected when a supplier changes their sub-tier sourcing, creating false compliance confidence.
- **Missing PLM-ERP field mapping**: Compliance status computed in PLM never syncs to a field ERP's MRP logic actually reads, so blocking never technically occurs.
- **Homogeneous material misclassification**: Treating a multi-material assembly as one homogeneous unit for RoHS threshold calculation, producing incorrect pass/fail results.
- **Regulatory list drift**: REACH SVHC list updates biannually; static/cached substance lists in the PLM system become outdated without a scheduled refresh process.
- **Exemption sprawl**: Overuse of manual compliance exemptions to unblock urgent orders, eroding the integrity of the compliance gate over time.

### Governance Considerations

Regulatory Product Compliance functionality is commonly delivered via dedicated PLM compliance modules (e.g., SAP Environment, Health & Safety / Product Compliance, or third-party platforms like Assent, Sphera, or IHS Markit compliance tools) rather than built natively into core ERP. [Inference — the specific vendor/tool landscape referenced here reflects common industry practice as of the knowledge cutoff and may not reflect the reader's specific ERP landscape or newer market entrants.] Organizations should establish a documented **compliance data governance policy** defining refresh cadence for regulatory lists, supplier declaration renewal frequency, and audit trail retention requirements to support regulatory inspection.

### Related Topics

- Full Material Declaration (FMD) formats: IPC-1752A vs. IEC 62474
- Engineering Change Management (ECM) and ECO-driven ERP synchronization
- Substance of Very High Concern (SVHC) list management and REACH candidate tracking
- Supplier Quality Management and declaration portals
- Batch/lot genealogy and traceability for recall management
- Design to Operate as an adjacent end-to-end lifecycle framework