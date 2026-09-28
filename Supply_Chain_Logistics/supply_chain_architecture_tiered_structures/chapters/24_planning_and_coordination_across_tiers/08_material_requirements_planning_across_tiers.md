## Material Requirements Planning Across Tiers


### Definition

Material Requirements Planning (MRP) is a computational planning methodology that calculates the quantity and timing of material and component requirements needed to satisfy a production schedule, working backward from a Master Production Schedule (MPS) through the Bill of Materials (BOM) to derive dependent demand at each component level. Extending MRP across tiers refers to propagating these calculated requirements — and the constraints that affect them — through successive external supply chain tiers (Tier 1, Tier 2, Tier 3 suppliers), rather than confining the MRP calculation to a single enterprise's internal component hierarchy.

A concise refresher: this is architecturally distinct from kanban/pull systems, which trigger replenishment from actual consumption events, whereas MRP is a forecast/schedule-driven (push-based) calculation that determines requirements in advance of consumption.

### Core MRP Logic

MRP performs a time-phased explosion of the Bill of Materials against the Master Production Schedule, netting against existing inventory and scheduled receipts, and offsetting by lead time to determine when replenishment orders must be released.

$$NR_t = \max\left(0,\ GR_t - OH_{t-1} - SR_t\right)$$

Where $NR_t$ is net requirements in period $t$, $GR_t$ is gross requirements (dependent demand derived from the BOM explosion), $OH_{t-1}$ is on-hand inventory carried from the prior period, and $SR_t$ is scheduled receipts already on order for period $t$. The order release date is then calculated by offsetting the net requirement date by the item's lead time:

$$\text{Order Release Date} = \text{Requirement Date} - \text{Lead Time}$$

This standard MRP logic (net requirements calculation and lead-time offsetting) is a well-established, documented technique in production planning systems.

### The MRP Explosion Process

```mermaid
flowchart TB
    MPS[Master Production Schedule] --> BOM[Bill of Materials Explosion]
    BOM --> GR[Gross Requirements by Component/Period]
    GR --> Netting[Netting Against On-Hand + Scheduled Receipts]
    Netting --> NR[Net Requirements]
    NR --> LeadTime[Lead Time Offset]
    LeadTime --> PlannedOrders[Planned Order Releases]
    PlannedOrders -->|Feeds Next BOM Level| BOM
```

### Single-Enterprise MRP vs. Cross-Tier MRP

| Dimension | Single-Enterprise MRP | Cross-Tier MRP |
| --- | --- | --- |
| **BOM scope** | Internal components and subassemblies only | Extends conceptually through supplier-owned sub-BOMs |
| **Lead time assumption** | Fixed, often static planning parameter | Dynamically informed by actual upstream supplier capacity/constraints |
| **Constraint visibility** | Assumes unconstrained supplier capacity (infinite capacity planning) | Incorporates supplier capacity constraints from Supply Review-type data |
| **Data source for supplier lead time** | Static master data field | Potentially real-time or periodically updated from supplier systems |

### Cross-Tier BOM Explosion Architecture

In a tiered supply chain, a single finished product's BOM explosion at the OEM level generates planned orders that become the *gross requirements input* to the next tier's own MRP run, cascading the explosion process across organizational boundaries.

```mermaid
flowchart TB
    subgraph OEM[OEM / Manufacturer (svg_diagram)]
        OEMMPS[Master Production Schedule]
        OEMBOM[BOM Explosion Level 0-1]
        OEMPO[Planned Orders for Tier 1 Components]
    end

    subgraph Tier1[Tier 1 Supplier]
        T1GR[Gross Requirements - from OEM Planned Orders]
        T1BOM[Tier 1 BOM Explosion]
        T1PO[Planned Orders for Tier 2 Materials]
    end

    subgraph Tier2[Tier 2 Supplier]
        T2GR[Gross Requirements - from Tier 1 Planned Orders]
        T2BOM[Tier 2 BOM Explosion]
        T2PO[Planned Orders for Raw Materials]
    end

    OEMMPS --> OEMBOM --> OEMPO
    OEMPO -->|Becomes Gross Requirement| T1GR
    T1GR --> T1BOM --> T1PO
    T1PO -->|Becomes Gross Requirement| T2GR
    T2GR --> T2BOM --> T2PO
```

This cascading structure is precisely where the bullwhip effect's demand signal processing distortion originates architecturally: each tier's MRP run treats the prior tier's planned order as its own independent gross requirement input, and if each tier separately adjusts its own forecast, lead time, and lot-sizing assumptions on top of this input, variance compounds at each level.

### Key Technical Parameters Affecting Cross-Tier Amplification

- **Lot sizing rules**: Fixed order quantity, lot-for-lot, or economic order quantity (EOQ) policies applied independently at each tier introduce batching effects that distort the requirement signal passed to the next tier upstream.
- **Safety stock and safety lead time**: Buffers added independently at each tier compound uncertainty hedging across the chain, similar to the lead-time-driven safety stock growth relevant to bullwhip amplification.
- **Lead time accuracy**: Static or outdated lead time assumptions at any tier introduce timing errors that propagate through the explosion, either causing premature order releases (excess inventory) or late releases (stockouts).
- **Planning frequency/cadence**: Where MRP runs are batch-based (e.g., nightly or weekly) rather than continuously updated, tier-to-tier propagation delay adds latency to the overall signal.

### Distributed Requirements Planning (DRP) as the Cross-Tier Extension

Distribution Requirements Planning (DRP) applies MRP-like logic to multi-echelon distribution and supply networks, treating each node's planned outbound shipments as the gross requirement input for the next upstream node — the standard technique for extending MRP-style logic explicitly across organizational or facility tiers rather than only within a single BOM hierarchy.

```mermaid
flowchart LR
    RDC[Regional Distribution Center] -->|Planned Shipments = Gross Requirement| CDC[Central Distribution Center]
    CDC -->|Planned Shipments = Gross Requirement| Plant[Manufacturing Plant]
    Plant -->|Planned Orders = Gross Requirement| Supplier[Tier 1 Supplier]
```

### Technology Architecture for Multi-Tier MRP Visibility

```mermaid
flowchart TB
    subgraph DataSources[Data Sources]
        MPSData[Master Production Schedule Data]
        BOMData[Multi-Level BOM Data]
        InvData[Inventory Positions - All Tiers]
        LeadTimeData[Supplier Lead Time / Capacity Data]
    end

    DataSources --> MRPEngine[MRP/DRP Calculation Engine]
    MRPEngine --> PlannedOrders[Planned Order Output]
    PlannedOrders --> InternalExec[Internal Procurement/Production Execution]
    PlannedOrders --> SupplierAPI[Supplier-Facing API / EDI 830 Transmission]
    SupplierAPI --> SupplierMRP[Supplier's Own MRP System]

    LeadTimeData -.->|Feedback: Actual Capacity/Lead Time| MRPEngine
```

**Key integration points**:

- **EDI 830 (Planning Schedule with Release Capability)**: The standard transaction set for transmitting MRP-derived planned orders/forecasts to an external supplier tier.
- **API-based real-time requirement sharing**: Increasingly used in place of batch EDI to reduce propagation latency between tiers.
- **Supplier capacity feedback loops**: Mechanisms by which the upstream tier communicates capacity constraints back to the requesting tier's MRP engine, allowing constrained (rather than infinite-capacity) planning.

### Example: Cross-Tier MRP in an Industrial Equipment Manufacturer

**Scenario**: An industrial equipment OEM's MRP run generates planned orders for a hydraulic component sourced from a Tier 1 supplier, which itself sources a specialized alloy from a Tier 2 supplier.

1. The OEM's MRP engine explodes the Master Production Schedule through its internal BOM, generating a net requirement and planned order release date for the hydraulic component.
2. This planned order is transmitted to the Tier 1 supplier via EDI 830, becoming the gross requirement input to the Tier 1 supplier's own MRP run.
3. The Tier 1 supplier's MRP explosion determines the alloy quantity and timing needed, generating its own planned order for the Tier 2 alloy supplier.
4. The Tier 2 supplier identifies a capacity constraint during its own planning cycle that would delay fulfillment beyond the requested date, and communicates this constraint back through the chain (a feedback mechanism absent from simple unconstrained MRP explosion).
5. The OEM's planning system receives the updated lead time and adjusts its own Master Production Schedule or seeks an alternate Tier 1 sourcing path, rather than discovering the shortfall only at the scheduled delivery date.

[Unverified] The specific latency and effectiveness of such feedback loops depend heavily on the degree of system integration between tiers; many real-world multi-tier MRP implementations still rely on manual escalation or periodic email/phone communication for constraint feedback rather than automated system-to-system signals, particularly with smaller Tier 2/3 suppliers using legacy or non-integrated systems.

### Limitations of Traditional Cross-Tier MRP

- **Infinite capacity assumption**: Standard MRP logic does not natively account for supplier capacity constraints unless explicitly extended (typically via Advanced Planning Systems or manual capacity checks), risking infeasible plans when propagated across tiers with real capacity limits.
- **Batch propagation delay**: Where each tier's MRP runs on a periodic batch cycle (e.g., weekly), and results are transmitted via batch EDI rather than real-time API, several days to weeks of latency can accumulate across three or more tiers before a change at the OEM level is reflected in Tier 2/3 planning.
- **Compounding lot-sizing distortion**: Independent lot-sizing policies at each tier are a recognized structural contributor to bullwhip-style variance amplification as requirements cascade upstream.
- **Static lead time risk**: Lead times used in the explosion are often planning parameters updated periodically rather than continuously, creating a lag between actual supplier performance and the assumptions driving upstream requirement calculations.

### Relationship to Advanced Planning Systems (APS)

Advanced Planning Systems extend traditional MRP logic by incorporating finite capacity constraints, optimization-based order sequencing, and multi-tier simulation capability, addressing several of the infinite-capacity and static-lead-time limitations inherent in classical MRP when applied across a multi-tier network. [Inference] The degree to which a given APS implementation genuinely models true multi-tier external supplier capacity (versus only internal capacity) varies significantly by vendor and implementation scope.

**Related Topics**

- Demand Signal Propagation Through Tiers
- Bullwhip Effect Causes, Measurement, and Mitigation
- Kanban, Pull Systems, and Replenishment Signals
- Distribution Requirements Planning (DRP) for multi-echelon networks
- Advanced Planning Systems (APS) and finite capacity scheduling
- Bill of Materials (BOM) management across supplier tiers
- EDI 830 Planning Schedule transaction set implementation