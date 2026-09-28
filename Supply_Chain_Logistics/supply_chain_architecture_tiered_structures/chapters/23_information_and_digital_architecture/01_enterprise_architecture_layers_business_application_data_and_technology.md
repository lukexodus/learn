## Enterprise Architecture Layers: Business, Application, Data, and Technology


### Definition and Scope

Enterprise architecture layering decomposes an organization's overall architectural description into distinct, interrelated domains — commonly Business, Application, Data, and Technology — each addressing a different level of abstraction from strategic intent down to physical infrastructure. In a supply chain context, this layering provides the structural framework for describing how supply chain processes, the software systems that execute them, the data those systems produce and consume, and the underlying infrastructure they run on, relate to one another across a multi-tier network. This framework is most extensively formalized in TOGAF (The Open Group Architecture Framework), which explicitly defines these four layers as its Architecture Development Method domains.

### The Four Core Layers

**Business Architecture Layer**

Defines the organization's strategy, governance, processes, and organizational structure — in supply chain terms, this includes the tier structure itself, process flows (order-to-cash, procure-to-pay, plan-source-make-deliver), organizational roles and responsibilities across tiers, and the business capabilities (demand planning, inventory management, supplier qualification) the enterprise must perform.

**Application Architecture Layer**

Defines the individual software systems and applications, their functions, and their interactions — in supply chain terms, this includes ERP systems, warehouse management systems (WMS), transportation management systems (TMS), supply chain planning platforms, and the interfaces connecting them across tier boundaries.

**Data Architecture Layer**

Defines the structure of an organization's logical and physical data assets and the associated data management resources — in supply chain terms, this includes master data structures (item master, supplier master, bill of materials), transactional data models (orders, shipments, inventory transactions), and the data governance policies determining how data is defined, owned, and synchronized across tiers.

**Technology Architecture Layer**

Defines the hardware, software infrastructure, networks, and platforms required to support the deployment of the application and data layers — in supply chain terms, this includes cloud/on-premise infrastructure, network connectivity (including cross-tier EDI/API infrastructure), and the technical platforms hosting the applications defined above.

### Layer Relationship and Dependency Structure

```mermaid
flowchart TD
    A[Business Architecture] -->|"defines requirements for"| B[Application Architecture]
    B -->|"defines requirements for"| C[Data Architecture]
    B -->|"requires"| D[Technology Architecture]
    C -->|"requires"| D
    A -.->|"strategy and process drive"| C
```

The layers are typically described as loosely hierarchical — business architecture drives application requirements, application architecture drives data structure requirements and technology infrastructure requirements — but in practice the relationship is iterative rather than strictly top-down, since technology and data constraints frequently shape what business processes and application capabilities are practically achievable.

### Layer Detail: Business Architecture in Supply Chain Context

**Core Components**

- Process models (e.g., SCOR — Supply Chain Operations Reference model — plan, source, make, deliver, return processes)
- Organizational structure mapping (which tier/entity owns which process step)
- Business capability models (demand forecasting capability, supplier collaboration capability, reverse logistics capability)
- Governance structures (decision rights, policy ownership across tiers)

**Supply Chain-Specific Considerations**

Business architecture at the multi-tier level must explicitly model where process ownership crosses organizational boundaries (e.g., a VMI arrangement, as addressed in vendor managed inventory structures, represents a business architecture decision to relocate a process capability — replenishment decision-making — from the buyer's organization to the supplier's organization).

### Layer Detail: Application Architecture in Supply Chain Context

**Core Components**

- Enterprise Resource Planning (ERP) systems, typically the system of record for financial, order, and inventory transactions
- Advanced Planning and Scheduling (APS) / Supply Chain Planning (SCP) systems, handling demand forecasting, multi-echelon inventory optimization, and production scheduling
- Warehouse Management Systems (WMS) and Transportation Management Systems (TMS), handling execution-layer logistics
- Supplier/customer-facing portals and EDI/API integration layers connecting cross-tier applications

**Application Landscape Diagram**

```mermaid
flowchart LR
    A[ERP - System of Record] --> B[Supply Chain Planning]
    A --> C[Warehouse Management]
    A --> D[Transportation Management]
    B -->|"forecast/plan data"| E[Cross-Tier Integration Layer]
    E -->|"EDI/API"| F[Supplier Systems]
    E -->|"EDI/API"| G[Customer Systems]
    C --> A
    D --> A
```

### Layer Detail: Data Architecture in Supply Chain Context

**Master Data Domains**

- Item/material master — the authoritative definition of each SKU, component, or raw material, including specifications, unit of measure, and classification
- Supplier/vendor master — authoritative supplier identity, qualification status, and relationship terms
- Bill of materials (BOM) — the structural relationship between finished goods and their constituent components, critical for the cumulative lead time and cross-tier visibility concepts addressed elsewhere in this domain
- Location/facility master — the definition of every physical node in the network topology

**Transactional Data Domains**

- Order data (purchase orders, sales orders)
- Inventory transaction data (receipts, issues, transfers, adjustments)
- Shipment and logistics event data

**Data Governance Considerations**

Multi-tier data architecture must address master data synchronization across organizational boundaries — for example, ensuring a shared component's item master data (specifications, unit of measure) remains consistent between a Tier 1 supplier's system and the OEM's system, since a data architecture with unsynchronized or conflicting master data directly undermines the inventory visibility mechanisms addressed elsewhere in this domain.

### Layer Detail: Technology Architecture in Supply Chain Context

**Core Components**

- Infrastructure hosting model (on-premise, cloud, hybrid)
- Network architecture, including the connectivity mechanisms (VPN, dedicated EDI network (VAN), API gateway infrastructure) enabling cross-tier data exchange
- Integration middleware and platforms
- Security and access control infrastructure governing which parties can access which systems and data

**Cross-Tier Technology Considerations**

Technology architecture decisions at the network level must accommodate significant heterogeneity across tiers, since Tier 1, Tier 2, and Tier 3 organizations frequently operate different technology maturity levels, ERP platforms, and infrastructure investments — a factor directly shaping the feasible visibility architecture (control tower versus pairwise integration) addressed in inventory visibility across tiers.

### Illustrative Four-Layer Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" font-family="Arial, sans-serif">
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold">Enterprise Architecture Layer Stack (svg_diagram)</text>
<rect x="150" y="60" width="500" height="70" fill="#f4d9df" stroke="#a12c4a" stroke-width="2" />
<text x="400" y="90" text-anchor="middle" font-size="13" font-weight="bold">Business Architecture</text>
<text x="400" y="110" text-anchor="middle" font-size="10">Processes, capabilities, organizational structure, governance</text>
<rect x="150" y="140" width="500" height="70" fill="#f4d9a0" stroke="#a1731e" stroke-width="2" />
<text x="400" y="170" text-anchor="middle" font-size="13" font-weight="bold">Application Architecture</text>
<text x="400" y="190" text-anchor="middle" font-size="10">ERP, SCP, WMS, TMS, integration layers</text>
<rect x="150" y="220" width="500" height="70" fill="#d9f0dd" stroke="#2c8a4a" stroke-width="2" />
<text x="400" y="250" text-anchor="middle" font-size="13" font-weight="bold">Data Architecture</text>
<text x="400" y="270" text-anchor="middle" font-size="10">Master data, transactional data, data governance</text>
<rect x="150" y="300" width="500" height="70" fill="#dbe9f4" stroke="#2c6e91" stroke-width="2" />
<text x="400" y="330" text-anchor="middle" font-size="13" font-weight="bold">Technology Architecture</text>
<text x="400" y="350" text-anchor="middle" font-size="10">Infrastructure, network, integration middleware, security</text>
</svg>

### TOGAF Architecture Development Method (ADM) Context

TOGAF's ADM applies the four-layer model iteratively through phases including Business Architecture (Phase B), Information Systems Architecture — split into Data Architecture and Application Architecture (Phase C), and Technology Architecture (Phase D), each phase building on the outputs of the prior phase while iterating back as needed. This phased approach is the most widely referenced formal methodology for applying the four-layer model systematically, though organizations frequently adapt or simplify the full ADM cycle for supply chain-specific architecture initiatives rather than applying every TOGAF artifact and governance step in full.

[Inference] The degree to which organizations apply the complete, formal TOGAF ADM methodology (versus using the four-layer conceptual model informally, without the full governance and artifact apparatus) varies considerably across organizations and is not something that can be characterized as a single dominant industry practice.

### Application to Multi-Tier Supply Chain Architecture Decisions

**Decoupling Point and Buffer Placement Decisions**

Business architecture decisions about where to position the decoupling point (as addressed in decoupling points and buffer placement) directly drive application architecture requirements — for example, an ATO strategy requires application capability supporting configure-to-order logic, which in turn drives data architecture requirements for modular BOM structures and technology architecture requirements for real-time configuration processing.

**Multi-Echelon Inventory Optimization**

The MEIO capability addressed in multi-echelon inventory structures is fundamentally an application-layer capability, but its effectiveness is directly gated by data architecture quality (availability of stage-level lead time and variability data across tiers) and technology architecture (integration infrastructure enabling the cross-tier data flow that populates the MEIO application).

**Cross-Tier Visibility**

The visibility levels addressed in inventory visibility across tiers map directly onto this four-layer framework: business architecture defines what data-sharing relationship is desired (the governance and process agreement), application architecture defines what systems will exchange the data, data architecture defines the shared data model and semantics, and technology architecture defines the actual integration mechanism (EDI, API, control tower platform).

### Common Architecture Misalignment Patterns

**Business-Application Gap**

A business architecture decision (e.g., adopting VMI with a key supplier) that outpaces the application architecture's actual capability to support it, resulting in manual workarounds that undermine the intended process efficiency.

**Application-Data Gap**

Application systems deployed without a corresponding data architecture investment, resulting in inconsistent master data definitions across systems (a classic driver of the master data synchronization problems noted above) that undermine cross-tier visibility and reporting accuracy.

**Data-Technology Gap**

A data architecture design (e.g., requiring real-time consumption data sharing for VMI) that exceeds the actual technology architecture's integration capability (e.g., only batch nightly EDI feeds are technically available), resulting in a functional gap between designed and achievable data currency.

### Key Points

- Enterprise architecture is commonly decomposed into four interrelated layers — Business, Application, Data, and Technology — each addressing a different level of abstraction, most extensively formalized through frameworks such as TOGAF's Architecture Development Method.
- Business architecture drives application requirements, which in turn drive data structure and technology infrastructure requirements, though the relationship is iterative rather than strictly top-down in practice.
- In a multi-tier supply chain context, each layer has distinct manifestations: business architecture as process/capability/governance models, application architecture as the ERP/SCP/WMS/TMS system landscape, data architecture as master and transactional data models, and technology architecture as the infrastructure and integration mechanisms connecting tiers.
- Several concepts addressed elsewhere in this domain — decoupling point placement, multi-echelon inventory optimization, and cross-tier visibility — can each be mapped across all four layers, illustrating how a single supply chain design decision cascades through the full architecture stack.
- Common misalignment patterns occur at each layer boundary (business-application, application-data, data-technology gaps), typically arising when one layer's design ambition outpaces the actual capability or investment present in an adjacent layer.

**Related Topics**

- Inventory Visibility Across Tiers
- Multi Echelon Inventory Structures
- TOGAF Architecture Development Method (ADM) Phase Detail
- SCOR Model (Supply Chain Operations Reference) Process Framework
- Master Data Management Governance Across Supply Chain Tiers
- Master Data Management Governance Across Supply Chain Tiers