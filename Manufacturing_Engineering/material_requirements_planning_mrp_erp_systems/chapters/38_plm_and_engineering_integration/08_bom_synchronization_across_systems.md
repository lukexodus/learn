## BOM Synchronization Across Systems

### Overview

BOM synchronization is the set of processes, data models, and integration mechanisms that keep Bill of Materials data consistent across Product Lifecycle Management (PLM), Enterprise Resource Planning (ERP), and Manufacturing Execution Systems (MES). Each system typically owns a different "view" of the product structure — engineering, manufacturing, and shop-floor — and synchronization ensures these views remain reconciled as the product evolves.

**Key Points**

- PLM is normally the system of record for the Engineering BOM (EBOM); ERP is the system of record for the Manufacturing BOM (MBOM)
- Synchronization is rarely a 1:1 mirror — it involves *transformation* (EBOM-to-MBOM conversion), not just data movement
- Poor synchronization is a leading cause of "phantom" inventory shortages, incorrect costing, and shop-floor build errors

### The Multi-BOM Landscape

#### EBOM vs. MBOM vs. SBOM

| BOM Type | Owning System | Structured By | Primary Purpose |
| --- | --- | --- | --- |
| EBOM (Engineering) | PLM | Function/form | Design intent, how the product is designed |
| MBOM (Manufacturing) | ERP | Assembly sequence | How the product is built and procured |
| SBOM (Service) | Service Management | Serviceable units | Field maintenance and spares |

The EBOM often groups components by functional subsystem (e.g., "Optical Assembly"), while the MBOM restructures the same components by manufacturing/assembly steps (e.g., "Sub-assembly Station 3"). This restructuring is why naive database replication fails — the MBOM is a *derived*, re-sequenced artifact, not a copy.

#### Diagram: BOM Transformation Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">BOM Transformation Flow (svg_diagram)</text>
<rect x="30" y="60" width="180" height="70" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="120" y="90" text-anchor="middle" font-size="13" font-weight="bold">PLM</text>
<text x="120" y="110" text-anchor="middle" font-size="12">EBOM (design view)</text>
<rect x="310" y="60" width="180" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="400" y="90" text-anchor="middle" font-size="13" font-weight="bold">Transformation Layer</text>
<text x="400" y="110" text-anchor="middle" font-size="12">Restructure / re-sequence</text>
<rect x="590" y="60" width="180" height="70" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="680" y="90" text-anchor="middle" font-size="13" font-weight="bold">ERP</text>
<text x="680" y="110" text-anchor="middle" font-size="12">MBOM (build view)</text>
<line x1="210" y1="95" x2="305" y2="95" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="490" y1="95" x2="585" y2="95" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="30" y="180" width="740" height="130" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="400" y="205" text-anchor="middle" font-size="13" font-weight="bold">Typical Transformation Operations</text>
<text x="60" y="230" font-size="12">• Phantom/planning items collapsed into procurable parts</text>
<text x="60" y="250" font-size="12">• Reference/non-physical items (documents, tolerances) stripped</text>
<text x="60" y="270" font-size="12">• Make/buy substitutions and alternate parts applied</text>
<text x="60" y="290" font-size="12">• Routing-aligned resequencing (grouped by assembly operation)</text>
</svg>

### Synchronization Architecture Patterns

#### 1. Point-to-Point Integration

Direct API or database-level connection between PLM and ERP, usually via vendor-specific connectors (e.g., SAP PLM-ERP integration, Siemens Teamcenter's ERP connector, PTC Windchill's ERP/MES Connector).

**Key Points**

- Low latency, tightly coupled
- Becomes unmaintainable as the number of connected systems grows ($O(n^2)$ connections)
- Common in smaller organizations with a single PLM/ERP pair

#### 2. Middleware / Integration Platform (iPaaS or ESB)

An integration broker (MuleSoft, Boomi, SAP Process Orchestration, Azure Integration Services) sits between systems, translating and routing BOM change events.

**Key Points**

- Decouples systems — each connects only to the middleware, not to each other ($O(n)$ connections)
- Enables transformation logic, validation, and error queuing at the integration layer
- Introduces an additional system to maintain and monitor

#### 3. Master Data Management (MDM) Hub

A centralized MDM platform governs the canonical part master and BOM structure, with PLM and ERP treated as subscribers/publishers to this hub.

**Key Points**

- Best for multi-plant, multi-ERP-instance enterprises
- Requires strong governance processes and data stewardship roles
- Higher upfront implementation cost, lower long-term integration sprawl

#### 4. Event-Driven Synchronization

BOM changes trigger asynchronous events (e.g., via Kafka, webhooks, or an Enterprise Service Bus) rather than being polled on a schedule.

```mermaid
sequenceDiagram
    participant Eng as PLM (Engineering)
    participant Bus as Event Bus
    participant Val as Validation Service
    participant ERP as ERP (MBOM)
    Eng->>Bus: ECO Released Event (part rev change)
    Bus->>Val: Route change payload
    Val->>Val: Check part master, UoM, effectivity
    alt Validation Passed
        Val->>ERP: Push MBOM delta
        ERP->>ERP: Recalculate cost, MRP requirements
        ERP->>Bus: Ack + sync confirmation
    else Validation Failed
        Val->>Bus: Reject with error code
        Bus->>Eng: Notify engineer of failure
    end
```

### Core Data Elements That Must Stay Synchronized

- **Part Master Attributes**: part number, revision, description, unit of measure (UoM), lifecycle status
- **Structure Relationships**: parent-child linkage, quantity-per, find number/reference designator
- **Effectivity**: date-effective or serial-effective ranges indicating when a BOM change applies
- **Engineering Change Orders (ECOs/ECNs)**: the change record that triggers a BOM revision
- **Alternates/Substitutes**: approved substitute parts and their ranking
- **Where-Used Data**: which parent assemblies reference a given component

### Handling Engineering Change Orders (ECOs)

ECOs are the primary trigger for BOM synchronization events. The typical lifecycle:

1. Engineer creates a change request in PLM
2. Change is reviewed by a Change Control Board (CCB)
3. Upon approval, the ECO is released with an **effectivity date** or **effectivity serial number**
4. PLM publishes the released EBOM revision
5. Integration layer transforms EBOM → MBOM delta
6. ERP applies the change, respecting effectivity so in-flight work orders aren't disrupted
7. MRP recalculates net requirements based on the new structure

**Example**

```mermaid
flowchart LR
    A[ECO Created] --> B[CCB Review]
    B -->|Approved| C[ECO Released in PLM]
    B -->|Rejected| A
    C --> D[EBOM Revision Published]
    D --> E[Transformation: EBOM to MBOM]
    E --> F[ERP MBOM Updated]
    F --> G[MRP Regeneration Triggered]
```

### Effectivity Management

Effectivity prevents a released engineering change from retroactively invalidating open work orders or purchase orders already committed against the prior revision.

- **Date Effectivity**: change applies to all orders created/released on or after a specific date
- **Serial/Lot Effectivity**: change applies starting at a specific unit serial number or lot
- **Unit Effectivity (aerospace/defense-heavy use)**: change tracked per physical unit, common in Teamcenter and Windchill implementations

$$\text{Applicable BOM Revision}(t) = \max \{ R_i \mid \text{EffectiveDate}(R_i) \leq t \}$$

Where $R_i$ represents each released BOM revision and $t$ is the order creation or build date.

### Common Synchronization Failure Modes

**Key Points**

- **Orphaned Components**: a part removed from the EBOM is not correspondingly removed from the MBOM, leaving stranded procurement/inventory
- **Race Conditions**: near-simultaneous ECOs on interdependent parts cause conflicting MBOM deltas
- **Precision Loss**: unit-of-measure conversions (e.g., PLM stores length in mm, ERP expects inches) introduce rounding errors compounding across the BOM tree
- **Phantom Assembly Confusion**: PLM phantom/virtual items not properly filtered before MBOM load, generating erroneous planning records
- **Silent Failures**: integration middleware fails to sync a change but does not alert either system's users [Inference — likelihood varies heavily by monitoring maturity, but this is a frequently cited root cause in ERP implementation post-mortems]

### Reconciliation and Auditing

Because sync failures are often silent, periodic reconciliation jobs are standard practice:

- **Where-Used Cross-Check**: compare PLM where-used reports against ERP where-used reports for discrepancies
- **Checksum/Hash Comparison**: compute a structural hash of BOM trees in both systems and flag mismatches
- **Delta Reports**: scheduled batch jobs (nightly/weekly) that diff EBOM vs. MBOM structures and route exceptions to a data steward queue
- **Cost Rollup Validation**: since MBOM changes affect standard costing, cost variance thresholds can be used as an indirect sync-health signal

### Integration Standards and Protocols

| Standard/Protocol | Use Case |
| --- | --- |
| PLM XML | Vendor-neutral exchange of BOM/CAD structure data |
| STEP (ISO 10303) | CAD/PDM structure and geometry interchange |
| OAGIS (Open Applications Group) | B2B/enterprise BOM and order messaging |
| REST/OData APIs | Modern point-to-point or middleware-based sync (SAP, Oracle Fusion) |
| IDoc (SAP-specific) | Legacy SAP ERP inbound/outbound BOM messages |

### Vendor-Specific Notes

- **SAP**: PLM-integrated BOMs sync to ERP via CS/PP module BOM tables (STKO/STPO); Engineering Change Management (ECM) module governs effectivity
- **Oracle Fusion**: Product Model module maintains item structures; Product Development Cloud syncs to Fusion SCM via REST APIs
- **PTC Windchill + SAP/Oracle Connector**: pre-built connectors handle EBOM-to-MBOM transformation with configurable mapping rules
- **Siemens Teamcenter**: Multi-BOM Manager & Manufacturing Process Planner (MPP) module explicitly manages the EBOM-to-MBOM transformation as a first-class object

[Unverified] — exact table/module names may vary by ERP version and configured module bundle; verify against the specific implementation's technical documentation before relying on these for configuration work.

### Best Practices

- Establish a single, unambiguous **system of record** for each BOM type (never let both PLM and ERP be independently editable for the same BOM)
- Automate reconciliation reporting rather than relying on manual periodic audits
- Enforce **effectivity-aware** synchronization to protect in-flight production orders
- Version and log every synchronized transaction for audit traceability (critical in regulated industries — aerospace, medical devices, automotive/IATF 16949)
- Define clear ownership for **transformation rules** (who decides how phantoms are collapsed, how alternates are ranked) — this is a governance decision, not just a technical mapping

**Next Steps**

- Engineering Change Management (ECM) Workflows
- Master Data Governance for Multi-Plant Manufacturing
- MRP Net Requirements Calculation Logic
- Effectivity-Based Work Order Scheduling
- Integration Middleware Selection Criteria (iPaaS vs. ESB vs. Point-to-Point)
- Phantom and Planning BOM Item Handling in MRP