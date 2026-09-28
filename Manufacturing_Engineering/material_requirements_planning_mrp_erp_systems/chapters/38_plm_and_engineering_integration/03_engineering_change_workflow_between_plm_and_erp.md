## Engineering Change Workflow Between PLM and ERP

### Overview

**Key Points**

- This module details the operational, step-by-step workflow mechanics of how an engineering change moves from initiation in PLM through to execution in ERP/MRP — building directly on the ECR/ECO/ECN concepts and EBOM-to-MBOM transformation introduced in the PLM/PDM fundamentals module
- The workflow's central challenge is **disposition of in-flight ERP transactions** — open purchase orders, active work orders, and on-hand inventory — against a design change that occurred after those transactions were already committed
- Poorly governed engineering change workflows are a well-documented source of manufacturing disruption: building to obsolete revisions, planning shortages against a BOM that no longer reflects the approved design, or scrapping usable inventory unnecessarily

### The End-to-End Workflow

```mermaid
flowchart TD
    A[ECR Submitted in PLM] --> B[Impact Analysis]
    B --> C{Cross-Functional Review}
    C -- Engineering --> C1[Design Feasibility]
    C -- Manufacturing --> C2[Production Impact]
    C -- Quality --> C3[Compliance Impact]
    C -- Procurement --> C4[Supplier/Cost Impact]
    C -- Finance --> C5[Inventory Write-off Exposure]
    C1 --> D{Approved?}
    C2 --> D
    C3 --> D
    C4 --> D
    C5 --> D
    D -- No --> E[ECR Rejected/Returned]
    D -- Yes --> F[ECO Created - Effectivity Defined]
    F --> G[ECO Approved]
    G --> H[PLM: EBOM Revision Released]
    H --> I[Integration: EBOM-to-MBOM Sync]
    I --> J[ERP: Item Master + MBOM Updated]
    J --> K[ERP: Disposition of Open Transactions]
    K --> L[ECN Distributed to Stakeholders]
    L --> M[MRP Replan with New BOM]
```

### Stage 1: Change Initiation and Impact Analysis (PLM-Side)

- **ECR submission** — a change is proposed, typically originating from a quality nonconformance, cost-reduction initiative, customer-driven requirement, or supplier component obsolescence
- **Impact analysis** — before approval, the change must be evaluated for its footprint: which assemblies, products, and active orders reference the affected part; this requires the PLM system to query **where-used data**, ideally cross-referenced against ERP's own where-used and open-order data, since a part's engineering usage and its current ERP transactional exposure are not always identical (a part may be engineering-obsolete but still have significant on-hand inventory or open POs in ERP)
- **Cross-functional review** — formal routing to affected functions:
  - **Manufacturing** assesses production line/tooling impact and disruption cost
  - **Quality** assesses compliance and validation/requalification requirements
  - **Procurement** assesses supplier impact, lead time for the new part, and cost delta
  - **Finance** assesses inventory write-off/scrap exposure for the change

### Stage 2: ECO Authorization and Effectivity Definition

Once approved, the ECR becomes an ECO — an authorized instruction to implement the change. The ECO must define **effectivity**, which determines exactly how the change interacts with ERP's ongoing planning and execution.

#### Effectivity Types

- **Date effectivity** — the change applies to all production/orders from a specified date forward; simplest to administer, most common for low-complexity changes
- **Serial number effectivity** — the change applies starting at a specific unit serial number, common in aerospace, defense, and complex discrete manufacturing where traceability by unit is required
- **Lot/batch effectivity** — the change applies starting with a specific production lot, common in process/batch manufacturing
- **Immediate/emergency effectivity** — used for safety or critical quality issues, often bypassing standard lead-time buffers and triggering immediate disposition action rather than waiting for natural inventory depletion

#### Disposition Instructions

The ECO must also specify what happens to existing material affected by the change:

- **Use up existing stock** — continue consuming on-hand inventory of the old revision until depleted, then transition to the new revision
- **Immediate scrap/rework** — old-revision inventory is scrapped or reworked to the new revision immediately, regardless of remaining stock (typically for safety/compliance-driven changes)
- **Selective disposition** — different treatment for different inventory states (e.g., use up raw material, but scrap any WIP already in process)

### Stage 3: PLM-to-ERP Synchronization

This stage executes the EBOM-to-MBOM transformation (detailed in the PLM/PDM fundamentals module) as a triggered event tied specifically to ECO approval, not to any earlier design activity:

```mermaid
sequenceDiagram
    participant P as PLM
    participant M as Middleware/Integration Layer
    participant E as ERP Item Master
    participant B as ERP BOM/MBOM
    participant R as MRP Engine
    P->>M: ECO Approved event (with effectivity + disposition)
    M->>M: Apply EBOM-to-MBOM transformation rules
    M->>E: Create/update item master (new rev)
    M->>B: Update MBOM structure with effectivity date
    M->>R: Trigger MRP replan
    R-->>M: New requirements/exceptions generated
    M-->>P: Sync confirmation
```

- **What triggers the sync**: exclusively the ECO approval/release event — not draft ECRs, not in-work CAD changes — ensuring ERP only ever reflects authorized, released engineering data
- **What is transformed**: revised EBOM structure is restructured into MBOM form (manufacturing sequence, phantom assembly handling, exclusion of reference-only design elements) as described previously, with the ECO's effectivity and disposition instructions carried through as structured data, not just free-text notes
- **Failure handling**: because this sync touches transactional ERP data with live planning consequences, partial-failure scenarios (e.g., item master updates successfully but MBOM update fails) require transactional integrity handling or a clear reconciliation/retry process — an inconsistent partial sync is more dangerous than a delayed one

### Stage 4: Disposition of In-Flight ERP Transactions

This is the operationally hardest stage and the one most frequently underserved by loosely coupled PLM-ERP integrations.

#### What Must Be Evaluated

- **Open purchase orders** for the old-revision part — does the ECO's effectivity mean these should be cancelled, allowed to complete, or renegotiated with the supplier?
- **Work orders in progress** — units already released to the shop floor building against the old BOM revision; per the disposition instruction, these may complete as-is, be held, or require rework
- **On-hand inventory** — raw material, component, or subassembly stock of the affected part; disposition instruction determines use-up, scrap, or rework treatment
- **Open sales orders/customer commitments** — if the change affects a customer-facing specification, open sales orders may need customer notification or renegotiation of ship dates

#### Example Disposition Logic

**Example**

An ECO changes a fastener from `Part-A` to `Part-B`, effective for all units with serial number ≥ `SN-5000`, with instruction "use up existing `Part-A` stock in non-critical applications, scrap in safety-critical applications."

1. ERP's MRP engine, upon receiving the new MBOM with serial effectivity, must plan `Part-A` consumption only against open orders below `SN-5000` and `Part-B` requirements for orders at or above that threshold
2. Inventory transactions for on-hand `Part-A` are evaluated against the "safety-critical application" flag (an attribute that must exist on the relevant BOM line or item classification) to determine whether existing stock is available for use-up or must be quarantined/scrapped
3. Open work orders below `SN-5000` continue unaffected; those at or above are checked for component availability against the new `Part-B` requirement, potentially generating new MRP exception messages (shortage, expedite) if `Part-B` lead time was not yet accounted for in the planning horizon

### Stage 5: Notification and MRP Replan

- **ECN distribution** — once ERP-side changes are committed, notification is distributed to all affected stakeholders (manufacturing supervisors, buyers, quality, service/field organizations); in integrated environments this is often an automated notification generated from the ECO record rather than a manually circulated document
- **MRP replan** — the MRP engine must be triggered to recalculate net requirements against the new BOM/effectivity; this can generate new exception messages (component shortages for the new part, excess inventory alerts for the discontinued part) that planners must action
- **Cascading impact on related BOMs** — if the changed part is used in multiple parent assemblies (common where a component is shared across product lines), the where-used analysis from Stage 1 should have already identified all affected MBOMs, but the ERP-side replan must actually execute across all of them, not just the originating product

### Governance Roles and Responsibilities

| Role | Responsibility in the Workflow |
| --- | --- |
| Design Engineer | Initiates ECR, authors revised design in PLM |
| Change Control Board (CCB) | Cross-functional approval body for ECR/ECO |
| Manufacturing Engineer | Validates MBOM transformation, production feasibility |
| Material Planner/Buyer | Executes disposition of open POs, manages new-part sourcing |
| Production Supervisor | Manages in-flight work order disposition |
| Quality | Validates compliance, may require requalification before effectivity |

### Common Failure Modes

- **Effectivity mismatch between PLM and ERP**: if PLM's effectivity model (e.g., serial-based) is not natively supported by the ERP system's BOM/routing structures, organizations resort to manual workarounds (creating entirely separate item numbers per effectivity break) that fragment part history and complicate reporting
- **Silent MRP replan failures**: if the MRP engine does not automatically trigger a full replan after an ECO-driven MBOM change, planners may continue working against stale requirements until the next scheduled MRP run, delaying the effective change further than the ECO intended
- **Disposition instructions lost in translation**: when disposition logic (use-up vs. scrap vs. rework) exists only as free text in the PLM ECO record rather than as structured data consumable by ERP inventory transactions, the actual execution depends on a planner manually reading and interpreting the ECO — a manual step prone to delay and error [Inference: this is a commonly cited practical friction point in ECO-to-ERP workflows, though the degree of structured-data support varies significantly across PLM/ERP platform combinations]
- **Orphaned open orders**: purchase or work orders that predate the ECO and are not explicitly evaluated during disposition can be missed entirely, resulting in production or receipt of obsolete-revision material after the change was believed to be fully implemented

### Implementation Considerations

- **Structured, not free-text, disposition data**: for the workflow to be reliably automatable, effectivity and disposition instructions must be captured in PLM as structured fields (effectivity type, effectivity value, disposition code) rather than narrative text, so the ERP-side integration can act on them programmatically
- **Bidirectional where-used visibility**: effective impact analysis in Stage 1 requires PLM to see ERP's live transactional exposure (open orders, on-hand quantities), not just its own engineering where-used data; this typically requires either a real-time query capability from PLM into ERP or a regularly synchronized exposure snapshot
- **Defined ownership of the replan trigger**: someone (a role or an automated rule) must own confirming that MRP has actually replanned after each ECO-driven change; treating this as automatically implied by the data sync, without verification, is a common source of the "silent replan failure" issue above
- **Change velocity vs. governance overhead trade-off**: highly formal, multi-stage CCB review is appropriate for regulated or high-complexity products, but can become a bottleneck for high-change-velocity environments (e.g., early-stage product development); many organizations implement tiered change processes (fast-track for low-risk changes, full CCB for high-risk) rather than a single uniform workflow

### Related Topics

- PLM and PDM Fundamentals
- EBOM-to-MBOM Transformation Rules
- Effectivity-Based Planning in MRP
- CAD to ERP Integration
- MRP Exception Message Handling
- Inventory Disposition and Scrap Management
- Configuration Management for Variant Products