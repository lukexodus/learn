## Central Master Data Hubs


### Overview

A central master data hub is a dedicated software layer that consolidates the authoring, validation, and distribution of master data across an organization's system landscape, rather than allowing each connected system (ERP, APS, CRM, e-commerce platform) to independently maintain its own copy. Hubs formalize the governance processes, workflows, and quality dimensions covered earlier into a running technical platform, and become increasingly necessary as the number of consuming systems grows — a single ERP can govern master data adequately on its own, but a landscape with an ERP, an APS, a CRM, and an e-commerce front end cannot maintain consistency without a central authority.

### Why Hubs Emerge

**Key Points**

- In a point-to-point (non-hub) integration landscape, each system pair requires its own interface, and master data changes must be manually or programmatically propagated to every consuming system independently — this becomes unmanageable as system count grows.
- A hub centralizes the "single point of truth" question raised in the governance framework discussion: rather than each system claiming authority over a field, the hub is the definitive authoring point, and all other systems become consumers of a synchronized copy.
- Hubs also centralize the technical enforcement of data quality rules (validation, deduplication matching, survivorship logic) so these rules exist once rather than being re-implemented inconsistently in every connected system.

### The N-to-N Problem

```mermaid
flowchart TD
    subgraph Without["Without a Hub: Point-to-Point (svg_diagram)"]
        ERP1[ERP] <--> CRM1[CRM]
        ERP1 <--> APS1[APS]
        ERP1 <--> ECOM1[E-commerce]
        CRM1 <--> APS1
        CRM1 <--> ECOM1
        APS1 <--> ECOM1
    end
```
```

```mermaid
flowchart TD
    subgraph With["With a Hub: Hub-and-Spoke (svg_diagram)"]
        HUB[Master Data Hub]
        ERP2[ERP] <--> HUB
        CRM2[CRM] <--> HUB
        APS2[APS] <--> HUB
        ECOM2[E-commerce] <--> HUB
    end
```
```

**Key Points**

- Point-to-point integration complexity grows combinatorially with the number of systems ($\binom{n}{2}$ potential interfaces), while hub-and-spoke grows linearly ($n$ interfaces, one per system to the hub).

$$\text{Point-to-point interfaces} = \binom{n}{2} = \frac{n(n-1)}{2}, \quad \text{Hub-and-spoke interfaces} = n$$

- For $n = 5$ systems, point-to-point requires 10 potential interfaces; hub-and-spoke requires only 5 — the gap widens sharply as systems are added.

### Master Data Hub Architectural Patterns

There are three widely recognized MDM implementation styles, differing in how much authority and data the hub actually holds versus how much remains in source systems.

#### 1. Registry Style

```mermaid
flowchart LR
    ERP[ERP] -->|key + minimal attributes| HUB[Registry Hub]
    CRM[CRM] -->|key + minimal attributes| HUB
    HUB -->|cross-reference index| CONSUMERS[Consuming Systems: query for 'which system has the full record?']
```



```
- The hub holds only identifying keys and cross-references (which system holds the authoritative full record for a given entity), not the full attribute set.
- Lightweight to implement; useful primarily for deduplication and identity resolution across systems without centralizing full data authorship.
- **Trade-off**: consuming systems must still query the source system for full attribute data, so the hub does not reduce runtime dependency on source systems.

#### 2. Consolidation Style

```mermaid
flowchart LR
    ERP[ERP] -->|full extract| HUB[Consolidation Hub]
    CRM[CRM] -->|full extract| HUB
    HUB -->|golden record for reporting| BI[Analytics / Reporting]
```
```

- The hub aggregates full data from source systems into a consolidated "golden record," primarily for reporting and analytics purposes.
- Source systems remain the systems of record for transactional use; the hub's golden record is read-only for downstream consumption, not authored directly.
- **Trade-off**: does not solve the authoring problem — source systems can still diverge, since changes aren't made in the hub and pushed back out.

#### 3. Coexistence Style

```mermaid
flowchart LR
    HUB[Coexistence Hub] -->|authoritative record| ERP[ERP]
    HUB -->|authoritative record| CRM[CRM]
    HUB -->|authoritative record| APS[APS]
    ERP -->|local changes sync back| HUB
    CRM -->|local changes sync back| HUB
```



```
- The hub is a genuine system of record for governed attributes, with bidirectional synchronization — changes made in the hub propagate outward, and permitted local changes in source systems sync back to the hub.
- Most common pattern for master data domains requiring strict governance (Material, Vendor, Customer) in mature ERP/MRP landscapes.
- **Trade-off**: highest implementation complexity, requiring careful definition of which fields are hub-authored versus locally-authored per system.

#### 4. Transaction/Operational Style (Full Authorship)

The hub becomes the sole point of data entry for governed domains; source systems have no local creation/edit capability for hub-governed fields at all, only distributed copies.

- Provides the strongest consistency guarantee but requires the most organizational change management, since users accustomed to editing directly in the ERP must adopt a new entry point.

### Hub Architecture Components

```mermaid
flowchart TD
    A[Data Entry / Workflow Layer (svg_diagram)] --> B[Validation & Business Rule Engine]
    B --> C[Matching & Deduplication Engine]
    C --> D[Golden Record Repository]
    D --> E[Survivorship & Merge Logic]
    E --> F[Distribution / Syndication Layer]
    F --> G[Downstream System Adapters]
```
```

| Component | Function |
| --- | --- |
| Data Entry/Workflow Layer | The creation/approval workflow interface covered previously — structured forms, routing |
| Validation & Business Rule Engine | Enforces field-level and cross-field validity rules |
| Matching & Deduplication Engine | Fuzzy-matching logic to detect and prevent duplicate creation |
| Golden Record Repository | The authoritative, consolidated version of each entity |
| Survivorship & Merge Logic | Determines which source's values win when consolidating conflicting attributes |
| Distribution/Syndication Layer | Propagates approved records to downstream consuming systems |
| System Adapters | Protocol-specific connectors (IDoc, OData, REST, flat file) per consuming system |

### Data Model Considerations

**Key Points**

- A hub must maintain a **cross-reference table** mapping the hub's golden-record key to each source system's local key for the same entity (e.g., hub Vendor ID 00045 maps to SAP Vendor 100234 and to the APS's internal vendor code VN-9981).
- Hub schemas are typically a superset harmonization of the attributes required across all consuming systems, which requires reconciling differing field definitions, lengths, and code value sets between systems during implementation.
- Attribute-level ownership must be explicitly modeled: some fields are hub-authored and pushed to every system (e.g., legal name, tax ID); others remain locally authored per system (e.g., plant-specific MRP parameters that only make sense in the ERP's operational context) and are never centralized.

### Synchronization Patterns

#### Batch Distribution

- The hub periodically pushes changed records (delta since last run) to each consuming system on a scheduled cadence.
- Simpler to implement and monitor; introduces latency between hub approval and downstream system availability.

#### Real-Time/Event-Driven Distribution

```mermaid
sequenceDiagram
    participant Hub as Master Data Hub (svg_diagram)
    participant Bus as Event Bus / Message Queue
    participant ERP as ERP
    participant APS as APS

    Hub->>Hub: Record approved
    Hub->>Bus: Publish "MaterialCreated" event
    Bus->>ERP: Deliver event
    Bus->>APS: Deliver event
    ERP-->>Hub: Acknowledge receipt
    APS-->>Hub: Acknowledge receipt
```



```
- The hub publishes change events to a message bus (e.g., Kafka, SAP Event Mesh) immediately upon approval; consuming systems subscribe and update near-instantaneously.
- Consistent with the real-time ERP-APS integration patterns discussed in advanced planning integration — a hub is frequently the upstream source feeding that real-time pipe rather than the ERP being the sole origin point.

### Hub Placement Relative to ERP and APS

```mermaid
flowchart TD
    HUB[Master Data Hub: Material, Vendor, Customer (svg_diagram)] --> ERP[Transactional ERP]
    HUB --> APS[Advanced Planning System]
    HUB --> CRM[CRM]
    ERP -->|transactional data: orders, inventory| APS
```
```

**Key Points**

- The hub governs *master* data (what a material/vendor/customer *is*), while the ERP-APS integration layer (covered separately) governs *transactional* data flow (orders, inventory, planned orders) between systems that already agree on master data identity via the hub.
- Without a shared master data hub upstream, ERP-APS integration architectures must build their own reconciliation logic to resolve master data mismatches, which duplicates effort the hub is meant to centralize.

### Governance and Hub Operations

- The hub is the technical enforcement point for the creation/approval workflows and RACI-based governance roles established earlier — the Data Steward and Data Owner roles operate primarily *through* the hub's workflow engine in a mature implementation.
- Hub-level data quality dashboards typically report the completeness/accuracy/consistency/uniqueness metrics (as defined in the quality dimensions discussion) at the golden-record level, since that is the single measurable "truth" the organization now shares.

### Vendor Landscape

| Category | Examples | Positioning |
| --- | --- | --- |
| Enterprise MDM Suites | Informatica MDM, SAP Master Data Governance (MDG), Reltio, IBM InfoSphere MDM | Full-featured hub platforms covering workflow, matching, golden record, distribution |
| ERP-Native Hub Modules | SAP MDG (embedded in S/4HANA), Oracle Product Hub | Tightly coupled to a specific ERP, often the pragmatic choice when the ERP is the dominant system |
| Cloud-Native/Composable | Reltio, Profisee, Semarchy | API-first, designed for heterogeneous cloud landscapes rather than a single dominant ERP |

### Implementation Considerations

**Key Points**

- Hub implementations are typically domain-phased rather than "big bang" — a common sequencing starts with the domain carrying the highest cross-system inconsistency risk (often Material or Customer) before extending to others.
- Migrating an established, direct-entry ERP landscape to a hub-governed model is an organizational change management exercise as much as a technical one, since users must adopt a new entry point and accept added workflow latency in exchange for consistency.
- [Inference] The choice between Registry, Consolidation, and Coexistence styles is generally driven by how strict a consistency guarantee the organization actually needs versus how much implementation and change-management cost it can absorb — exact adoption patterns vary too widely across organizations and industries to generalize a single "typical" choice.

### Common Pitfalls

**Key Points**

- Selecting a Registry-style hub when the organization actually needs authoritative single-sourcing (Coexistence/Transaction style), resulting in continued downstream inconsistency despite having "implemented MDM."
- Underestimating the schema harmonization effort — reconciling attribute definitions across source systems is frequently a larger undertaking than the hub software configuration itself.
- Failing to define attribute-level ownership clearly, leaving ambiguity about whether a given field should be edited in the hub or locally in a source system, which reintroduces the drift the hub was meant to prevent.
- Treating hub implementation as a purely technical IT project without embedding the governance roles, workflows, and RACI structure already established — a technically correct hub with no enforced process still allows bad data through.
- Neglecting the cross-reference/key-mapping layer, making it difficult to trace which source-system record corresponds to a given golden record during troubleshooting or audit.

### Related Topics

- MDM implementation styles: Registry, Consolidation, Coexistence, and Transaction/Operational patterns in depth
- Golden record survivorship rule design (covered under deduplication)
- Event-driven architecture and message bus patterns for master data distribution
- SAP Master Data Governance (MDG) configuration and workflow design
- Schema harmonization methodology for multi-system master data consolidation
- Change management strategies for migrating from direct-entry to hub-governed data models