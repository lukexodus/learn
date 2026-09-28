## PLM and PDM Fundamentals


### Overview

**Key Points**

- **Product Data Management (PDM)** is the discipline and system for managing engineering data — CAD files, part drawings, bills of materials, revision history — primarily within the engineering department
- **Product Lifecycle Management (PLM)** is the broader discipline and system that extends PDM's data management across the entire product lifecycle (concept, design, manufacturing, service, retirement) and across departments (engineering, manufacturing, quality, procurement, service)
- The relationship between PLM/PDM and MRP/ERP is one of the most consequential integrations in a manufacturing enterprise: PLM/PDM governs the **engineering definition** of a product (what it should be), while MRP/ERP governs the **execution definition** (what is planned, procured, and built), and the two must remain synchronized or planning and production run on wrong data
- PDM is often described as a subset or precursor of PLM; many organizations start with PDM (CAD data vaulting/version control) and grow into full PLM scope

### PDM: Core Concepts

#### What PDM Manages

- **CAD file vaulting and version control** — check-in/check-out workflows preventing concurrent-edit conflicts, full revision history for every design file
- **Part numbering and metadata** — structured part numbers, descriptions, classification, and attributes attached to each design object
- **Engineering Bill of Materials (EBOM)** — the as-designed product structure, expressing how a product is composed from the engineering perspective (functional/design grouping, not necessarily how it will be built)
- **Relationships and associativity** — links between drawings, models, and their referenced sub-components, maintained automatically as designs change
- **Access control** — role-based permissions restricting who can view, edit, or release specific design data

#### Typical PDM Workflow

```mermaid
flowchart LR
    A[Design Created - WIP] --> B[Check-in to Vault]
    B --> C{Review Required?}
    C -- Yes --> D[Engineering Review]
    D -- Approved --> E[Released Status]
    D -- Rejected --> A
    C -- No --> E
    E --> F[Available for Downstream Use]
    F --> G[Revision Change Triggered]
    G --> A
```

### PLM: Core Concepts

PLM extends PDM's file/version management into full lifecycle governance, adding structured processes around how product data changes and who is accountable at each stage.

#### Core PLM Capabilities

- **Change Management** — formal, auditable processes for proposing, evaluating, approving, and implementing product changes:
  - **ECR (Engineering Change Request)** — a proposal to change a design, often originating from a quality issue, cost reduction opportunity, or customer requirement
  - **ECO (Engineering Change Order)** — the approved, authorized instruction to implement a specific change, including effectivity (when the change takes effect) and disposition of existing inventory/WIP
  - **ECN (Engineering Change Notice)** — the notification distributed to affected departments (manufacturing, procurement, quality, service) once a change is implemented
- **Configuration Management** — tracking which specific combination of components, revisions, and options constitutes a particular product configuration, especially for products with variants or options (see also: BOM configuration management as a related MRP topic)
- **Requirements Management** — linking design decisions back to originating customer or regulatory requirements, supporting traceability audits
- **Quality and Compliance Integration** — linking design data to quality processes (FMEA, control plans) and regulatory documentation (especially in regulated industries: medical device, aerospace, automotive)
- **Program/Project Management** — coordinating cross-functional product development timelines, often integrated with or feeding project management tools

### PDM vs. PLM: Scope Comparison

| Dimension | PDM | PLM |
| --- | --- | --- |
| Primary users | Engineering/design | Engineering, manufacturing, quality, procurement, service, sometimes sales |
| Core data | CAD files, EBOM, drawings | EBOM, change orders, requirements, quality records, service data |
| Lifecycle stage | Design phase | Full lifecycle: concept through retirement |
| Change control | Basic versioning | Formal ECR/ECO/ECN workflows with approval routing |
| Typical scope | Single department | Cross-enterprise, cross-department |

### The EBOM-to-MBOM Relationship

This is the single most important conceptual bridge between PLM and MRP/ERP.

- **EBOM (Engineering BOM)** — resides in PLM/PDM; structured by design logic (how the product is functionally composed — e.g., grouped by subassembly function, may include reference/virtual parts not physically procured)
- **MBOM (Manufacturing BOM)** — resides in ERP/MRP; structured by production logic (how the product is actually built and planned — sequenced by manufacturing/assembly steps, includes routing-relevant groupings, phantom assemblies structured for shop floor use, and only physically procured/manufactured items)
- The transformation from EBOM to MBOM is rarely a 1:1 copy; it typically involves reorganizing structure, adding manufacturing-specific components (packaging, consumables not in the engineering design), and removing reference-only design elements

```mermaid
flowchart TB
    subgraph PLM["PLM / PDM Domain"]
        A[CAD Design Data]
        B[EBOM - As-Designed Structure]
        C[ECR/ECO Change Records]
    end
    subgraph Bridge["Transformation Layer"]
        D[EBOM-to-MBOM Conversion Logic]
    end
    subgraph ERP["ERP / MRP Domain"]
        E[MBOM - As-Planned/Built Structure]
        F[Routings]
        G[MRP Planning Engine]
        H[Item Master - Manufacturing Attributes]
    end
    A --> B
    B --> D
    C --> D
    D --> E
    E --> F
    E --> G
    E --> H
```

### Integration Architecture: PLM to ERP

#### Integration Approaches

- **Batch/scheduled synchronization** — released EBOM changes and new/revised part data are exported from PLM on a scheduled or triggered basis and imported into ERP via file transfer or API; simplest to implement but introduces latency between engineering release and ERP availability
- **Real-time/event-driven integration** — an ECO approval event in PLM immediately triggers an API call to ERP creating/updating the corresponding item master records and MBOM structure; reduces latency but requires more integration engineering and robust error handling (partial failures mid-transaction are a significant risk)
- **Middleware-mediated (iPaaS/ESB)** — a dedicated integration layer handles transformation logic (EBOM-to-MBOM restructuring rules, part attribute mapping) between PLM and ERP, keeping business transformation logic out of both source systems

#### Typical Data Synchronized

- **Item/part master creation and attribute sync** — new part numbers created in PLM must be created (or mirrored) in ERP with manufacturing-relevant attributes (lead time, make/buy flag, unit of measure, costing data) that PLM does not typically manage natively
- **BOM structure changes** — released EBOM revisions triggering corresponding MBOM updates in ERP, which in turn affects open MRP planning runs, purchase requisitions, and work orders
- **Change order effectivity dates** — ECO effectivity (date-based or serial-number-based) must translate into ERP's own effectivity handling so that MRP plans production using the correct BOM revision for a given time period or lot
- **Document/drawing references** — ERP work orders and quality records often need reference links back to the authoritative released drawing in PLM, without duplicating the file itself

### Change Management's Impact on MRP

**Example**

An ECO is approved in PLM changing a component from `Part-A` (rev 3) to `Part-B` (rev 1) effective for all units built after a specific date, with existing `Part-A` inventory authorized for use-up first.

1. PLM integration pushes the MBOM revision change to ERP with the specified effectivity date
2. MRP must now handle a **mixed-BOM planning scenario**: open orders and inventory positions dated before the effectivity continue to plan against the old BOM revision, while new demand plans against the new revision
3. Existing open purchase orders for `Part-A`, WIP already committed to the old revision, and on-hand `Part-A` inventory must be evaluated against the ECO's disposition instructions (use up existing stock, scrap, or rework)
4. This is a common source of planning complexity and requires ERP's engineering change/revision control functionality (not just BOM maintenance) to handle correctly rather than treating it as a simple BOM edit [Inference: the specific mixed-BOM handling capability and its robustness vary significantly by ERP system — some handle effective-dated and lot-based BOM revisions natively, others require workarounds]

### Configuration Management and Variant Products

- **Configurable/variant products** (products with customer-selectable options) require configuration rules that often originate in PLM (which combinations of components are engineering-valid) but must be executable in ERP/CPQ (Configure-Price-Quote) systems at order-entry time
- This typically requires a **configuration rules engine** synchronized between PLM (source of engineering truth for valid configurations) and the order-entry/CPQ layer, so that a sales-configured order automatically resolves to a valid, buildable MBOM

### Common Integration Standards

| Standard/Method | Typical Use |
| --- | --- |
| REST/SOAP APIs | Native connectors between major PLM (Teamcenter, Windchill, ENOVIA) and ERP (SAP, Oracle, Dynamics) platforms |
| STEP/PLM XML | Neutral CAD/PLM data exchange formats for cross-vendor interoperability |
| Middleware connectors | Vendor-specific or third-party (e.g., SAP's PLM-ERP integration, Oracle Agile PLM connectors) |
| Flat file/batch (CSV, IDoc) | Legacy or simpler integrations, especially for smaller manufacturers |

### Implementation Considerations

- **Single source of truth discipline**: the most common implementation failure is allowing both PLM and ERP to be independently editable sources of BOM truth, leading to drift; standard practice is EBOM authored and released exclusively in PLM, with MBOM in ERP treated as a derived (though independently structured) artifact synchronized from released PLM data, not manually re-authored from scratch
- **Effectivity handling alignment**: PLM and ERP must use compatible effectivity models (date-effective, serial-effective, or lot-effective); mismatched effectivity paradigms between the two systems are a frequent source of integration complexity
- **Attribute ownership mapping**: a clear RACI-style mapping of which system owns which part attribute (PLM: design specifications, material, tolerances; ERP: cost, lead time, sourcing, planning parameters) prevents conflicting updates
- **Phased rollout common practice**: many organizations implement PDM (CAD vaulting) before full PLM (formal ECO workflows) before deep ERP integration, given the organizational change management required at each stage [Inference: this phased approach is commonly recommended in PLM implementation literature, though specific sequencing depends on organizational readiness and existing tooling]

### Related Topics

- Engineering Change Order (ECO) Workflow Design
- EBOM-to-MBOM Transformation Rules
- Configuration Management for Variant Products
- Bill of Materials Structures in MRP
- Configure-Price-Quote (CPQ) Integration
- Effectivity-Based Planning in MRP
- Document Management and Drawing Control