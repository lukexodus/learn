## Product Lifecycle Management Module


### Overview

Product Lifecycle Management (PLM) is the ERP module responsible for managing a product's data and processes from initial concept through design, engineering, sourcing, manufacturing handoff, service, and eventual retirement. Unlike transactional modules (MM, PP) that manage the flow of goods and orders, PLM manages the **master data backbone and engineering change governance** that those transactional modules consume. In MRP-centric ERP architectures, PLM is the upstream authority for Bills of Material (BOM), engineering change management, and document control.

### Core Functional Areas

- **Document Management System (DMS)**: Central repository for CAD files, drawings, specifications, and unstructured documents, version-controlled and linked to material masters.
- **Engineering Change Management (ECM)**: Formal workflow for proposing, evaluating, approving, and implementing changes to product design or BOM structure.
- **Bill of Material (BOM) Authoring**: Engineering BOM (EBOM) creation, which is later converted or synchronized into a Manufacturing BOM (MBOM) used by MRP.
- **Product Structure & Variant Management**: Configurable products, super BOMs, and variant configuration rules.
- **Recipe/Formula Management**: For process industries, manages recipes, specifications, and formulation versioning (analogous to BOM for discrete manufacturing).
- **Project System Integration**: Links PLM change requests and development milestones to project structures (WBS elements) for R&D initiatives.
- **Quality/Compliance Linkage**: Ties design specifications to inspection characteristics defined in QM.

### Engineering Change Management (ECM) Workflow

Engineering changes are the primary mechanism by which PLM data flows downstream and impacts MRP. An uncontrolled or poorly timed change can invalidate open production orders, purchase requisitions, or planned orders.

```mermaid
flowchart TD
    A[Engineering Change Request - ECR] --> B[Impact Analysis]
    B --> C{Approved by Change Board?}
    C -->|No| D[Reject / Return for Revision]
    C -->|Yes| E[Engineering Change Order - ECO Created]
    E --> F[Define Validity: Date-based or Lot-based]
    F --> G[Update BOM / Routing / Material Master]
    G --> H[Effectivity Applied to MRP-Relevant Objects]
    H --> I[Change Released to Manufacturing - MBOM Sync]
```

#### Change Effectivity Types

| Effectivity Type | Mechanism | MRP Impact |
| --- | --- | --- |
| Date-effective | Change becomes valid as of a specific calendar date | Planned orders created before the date use the old BOM; after, the new BOM |
| Lot-effective (serial/batch) | Change tied to a specific serial number or lot range | Requires lot-level BOM explosion tracking |
| Engineering Change Number (ECN)-driven | Explicit change number referenced on affected objects | Used where regulatory traceability of exact change history is mandatory (aerospace, medical devices) |

The BOM component's valid-from and valid-to dates are evaluated during MRP's BOM explosion:

$$BOM_{active}(t) = \{ c \in BOM \mid ValidFrom_c \leq t \leq ValidTo_c \}$$

Where $t$ is the requirement date of the planned or production order, and $c$ represents individual BOM components. Only components satisfying this window are exploded into dependent requirements for a given order.

### EBOM-to-MBOM Transformation

A critical PLM-to-MRP integration concept is the distinction between the **Engineering BOM (EBOM)** authored by design engineers and the **Manufacturing BOM (MBOM)** consumed by MRP and shop floor execution.

| Aspect | EBOM | MBOM |
| --- | --- | --- |
| Owner | Engineering | Manufacturing/Production Planning |
| Structure | Reflects functional/design hierarchy | Reflects assembly sequence and work center routing |
| Contains | Design specifications, tolerances, CAD references | Procured/manufactured part numbers, phantom assemblies, routing operation links |
| Consumed by | PLM change processes, DMS | MRP, Production Orders, Costing |

The transformation process (sometimes automated via BOM comparison/synchronization tools, sometimes manual re-authoring) must reconcile:

- Phantom assemblies (EBOM sub-structures that don't physically exist as stocked items, exploded through in MRP)
- Alternate/substitute parts introduced for manufacturability
- Reference designators consolidated into procurement-relevant quantities

**Key Points**

- MRP always explodes against the MBOM, never directly against the EBOM — an unsynchronized EBOM change will not affect material planning until MBOM conversion occurs.
- Effectivity dates on BOM components are the primary lever controlling when an engineering change becomes visible to MRP's planning run.
- Uncontrolled parallel EBOM and MBOM versions are a common root cause of phantom shortages or excess inventory of superseded parts.

### Variant and Configurable Product Management

For make-to-order or highly configurable products, PLM/PP jointly maintain:

- **Super BOM**: A superset BOM containing all possible components across variants, with **selection conditions** (dependent on characteristic values) determining which lines apply to a specific sales order configuration.
- **Variant configuration rules**: Constraint logic (e.g., IF engine_type = "diesel" THEN require fuel_filter_diesel) evaluated at sales order entry, which then determines the exact BOM subset exploded by MRP for that specific order.

This is essential for **make-to-order (MTO)** and **assemble-to-order (ATO)** strategies, where MRP must plan at the level of the configured (order-specific) BOM rather than a generic material.

### Document Management and Traceability

```mermaid
flowchart LR
    A[CAD Design File] --> B[Document Info Record]
    B --> C[Linked to Material Master]
    B --> D[Linked to BOM Item]
    B --> E[Version Control / Check-in-Check-out]
    C --> F[Referenced in Inspection Plan - QM]
    D --> G[Referenced in Routing - PP]
```

Document Info Records (DIRs) act as the metadata wrapper around unstructured files, carrying:

- Version/revision number and status (In Work, Released, Under Change)
- Originating application (CAD system link, often via CAD integration middleware)
- Distribution and access control lists

**Example**

A design change to a bracket component (reducing material thickness for cost reduction):

1. Engineer creates ECR referencing the material master and current EBOM.
2. Impact analysis flags 3 open production orders and 12 units of on-hand raw material affected.
3. Change board approves with lot-effectivity starting at the next production lot.
4. ECO updates EBOM; manufacturing engineer synchronizes the change into MBOM, adjusting the routing operation for the modified forming step.
5. MRP explodes the new MBOM version for planned orders with start dates after the effectivity point; existing open orders retain the prior BOM version unless manually converted.
6. Document Info Record for the revised drawing is released, superseding the prior CAD version, and QM's inspection plan characteristic (thickness tolerance) is updated to match.

### Cross-Module Integration Architecture

```mermaid
flowchart TB
    subgraph PLM["Product Lifecycle Management"]
        EBOM[Engineering BOM]
        ECM[Engineering Change Mgmt]
        DMS[Document Management]
    end
    subgraph PP["Production Planning"]
        MBOM[Manufacturing BOM]
        ROUTE[Routing]
        MRPRUN[MRP Run]
    end
    subgraph MM["Materials Management"]
        MATMASTER[Material Master]
        PROC[Procurement]
    end
    subgraph QM["Quality Management"]
        INSPPLAN[Inspection Plan]
    end
    subgraph PS["Project System"]
        WBS[WBS Elements - R&D Projects]
    end

    EBOM -->|Sync/Convert| MBOM
    ECM -->|Effectivity Dates| MBOM
    ECM -->|Effectivity Dates| ROUTE
    MBOM --> MRPRUN
    ROUTE --> MRPRUN
    DMS --> MATMASTER
    DMS --> INSPPLAN
    ECM --> WBS
    MRPRUN --> PROC
```

#### Integration Points Summary

| Source Module | Target Module | Data/Trigger Exchanged |
| --- | --- | --- |
| PLM (ECM) | PP (MRP) | BOM/routing effectivity changes governing explosion logic |
| PLM (EBOM) | PP (MBOM) | Structural conversion for manufacturing consumption |
| PLM (DMS) | MM (Material Master) | Linked drawings, specifications |
| PLM (DMS) | QM (Inspection Plan) | Design tolerance and characteristic updates |
| PLM (ECM) | PS (Project System) | R&D milestone and WBS linkage |
| PLM (Variant Config) | SD/PP (Order BOM) | Order-specific configured BOM for MTO/ATO |

**Key Points**

- PLM's engineering change process is the governance layer controlling when and how BOM/routing changes propagate into MRP-relevant planning data.
- The EBOM-to-MBOM boundary is the critical translation point between design intent and plannable, procurable structure.
- Variant configuration extends PLM's structural authority into order-specific BOM determination for configurable products.

[Inference] Specific terminology (Document Info Record, ECM/ECO nomenclature, super BOM selection conditions) follows conventions common to SAP PLM and similar enterprise-grade PLM suites (Siemens Teamcenter, PTC Windchill integrated with ERP); exact transaction and object names vary by platform, though the underlying EBOM/MBOM/effectivity concepts are industry-standard.

### Next Steps

- **Related Topics**:
  - Bill of Material (BOM) Structures and Explosion Logic
  - Variant Configuration and Order-Specific BOMs
  - Engineering Change Management and Effectivity Control
  - Routing and Work Center Master Data
  - Make-to-Order vs. Make-to-Stock Planning Strategies
  - CAD Integration Middleware and Document Control
  - Project System (WBS) Integration with R&D Change Processes