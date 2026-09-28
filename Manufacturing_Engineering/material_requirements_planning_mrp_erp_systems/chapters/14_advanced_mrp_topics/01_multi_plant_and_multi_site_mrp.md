## Multi Plant and Multi Site MRP


### Overview

Multi-plant (or multi-site) MRP extends classical single-facility Material Requirements Planning to coordinate material and capacity planning across two or more manufacturing or distribution locations that share a common product structure, supply base, or customer demand pool. Instead of running MRP independently at each plant with no visibility into sister-plant inventory, capacity, or transfers, multi-site MRP treats the network as an interconnected planning domain, propagating demand, supply, and constraints across organizational boundaries.

This topic sits at the intersection of MRP logic, distribution requirements planning (DRP), and supply chain network design. It is foundational to how modern ERP systems (SAP S/4HANA, Oracle Fusion Cloud SCM, Microsoft Dynamics 365 SCM, Infor CloudSuite) model global manufacturing footprints.

### Key Points

- **Plant vs. Site terminology**: In most ERP systems, a "plant" (SAP: *Werk*) or "site" (Oracle: *Organization*) is the basic organizational unit for material planning, inventory valuation, and production. A company code or legal entity can own multiple plants.
- **Independent vs. centralized planning**: Multi-plant MRP can run as (a) fully decentralized — each plant plans independently with manual transfer requests, (b) centrally coordinated — one MRP run considers all plants' net requirements simultaneously, or (c) hybrid — central planning for common/critical materials, decentralized for local ones.
- **Special procurement types** drive most of the cross-plant logic: stock transfer, subcontracting at another plant, and production in one plant with components supplied from another.
- **Sourcing and network structure** must be defined before MRP can resolve where a requirement should be satisfied from — this is typically modeled via a supply network hierarchy (source plant, distribution center, sales plant).

### Core Concepts

#### 1. Plant as the Planning Unit

Each plant typically has its own:

- Master data extensions (material master plant-specific views: MRP, storage, costing)
- Inventory ledger (stock is plant-owned, sometimes storage-location or subinventory owned within it)
- BOM and routing versions (a component may be sourced or manufactured differently per plant)
- MRP controller assignments and planning parameters (lot sizing, safety stock, lead times)

A single finished good can have **different BOMs at different plants** because of local sourcing, tooling, or regulatory variation — this is a major complexity driver in multi-site MRP.

#### 2. Special Procurement Key: Stock Transfer

The most common cross-plant mechanism is the **stock transfer special procurement type**. When Plant B has a net requirement for a material that is produced or stocked at Plant A:

1. MRP at Plant B generates a **planned order** or **stock transport requisition** instead of a production or purchase order.
2. This transfer requirement is passed as a **dependent demand** into Plant A's MRP run (in a centralized or sequenced MRP execution).
3. Plant A nets this demand against its own stock/production and generates its own planned orders if needed.
4. Once converted, a **Stock Transport Order (STO)** governs the physical movement, often with its own delivery and goods-receipt documents distinct from a standard purchase order.

$$\text{NetRequirement}_{B} = \text{GrossRequirement}_{B} - \text{OnHand}_{B} - \text{ScheduledReceipts}_{B} + \text{SafetyStock}_{B}$$

This net requirement, if sourced from Plant A, becomes part of Plant A's gross requirement in the next planning level:

$$\text{GrossRequirement}_{A} = \sum_{\text{local demand}} + \text{TransferDemand}_{B \to A}
</br>$$

#### 3. Planning Sequence and Low-Level Codes Across Plants

In a networked BOM (e.g., Plant A makes a subassembly consumed by Plant B), the **low-level code** concept from classical MRP must be extended across the plant network, not just within one plant's BOM. MRP must process:

1. All independent/forecast demand plants first (typically sales/distribution plants)
2. Then intermediate plants (subassembly, DC consolidation)
3. Then raw-material/component source plants

Failing to sequence this correctly causes **phantom shortages or excess** because a downstream plant's transfer demand hasn't yet been passed upstream when the upstream plant's MRP executes.

```mermaid
flowchart LR
    subgraph PlantC["Plant C - Sales/Assembly"]
        C1[Independent Demand]
    end
    subgraph PlantB["Plant B - Subassembly"]
        B1[Transfer Demand from C]
    end
    subgraph PlantA["Plant A - Component Source"]
        A1[Transfer Demand from B]
    end
    C1 --> B1
    B1 --> A1
    A1 --> RM[Raw Material Purchase]
```

#### 4. Distribution Requirements Planning (DRP) Integration

For distribution networks (as opposed to production networks), **DRP** governs replenishment between a central Distribution Center (DC) and regional warehouses/plants. DRP uses the same time-phased netting logic as MRP but for finished-goods redistribution:

- Forecasted/actual demand at each regional node rolls up to become dependent demand at the supplying DC.
- Time-phased order point or lot-for-lot logic at the DC generates replenishment orders back to the source plant.
- This is frequently termed **DRP/MRP integration** and is a standard module in Oracle SCM and SAP APO/IBP (Integrated Business Planning).

#### 5. Capacity Constraints Across Plants

Multi-plant MRP without capacity awareness is pure **infinite-capacity netting**; real systems layer **finite scheduling** or **rough-cut capacity planning (RCCP)** on top:

- Each plant has its own work center/resource calendars.
- A central planning engine (e.g., SAP APO PP/DS, Oracle Advanced Supply Chain Planning) can consider alternate plants as **alternative resources**, shifting orders to a plant with available capacity when the primary plant is overloaded.
- This is materially different from basic MRP (which assumes infinite capacity) — capacity-aware multi-site planning is [Inference] more accurately categorized as Advanced Planning and Scheduling (APS) territory than pure MRP, though ERP vendors often market it as an MRP extension.

#### 6. Centralized vs. Decentralized MRP Execution Models

| Model | Description | Trade-offs |
| --- | --- | --- |
| Fully Decentralized | Each plant runs MRP independently; transfers are manual or via fixed replenishment rules | Simple, fast, but no network-wide optimization; risk of local optima |
| Sequential Centralized | Single MRP run processes plants in low-level-code order across the network | Requires accurate sourcing rules and network BOM/routing; most common in SAP multi-plant MRP |
| Fully Centralized (APS-based) | A planning engine outside classical MRP (e.g., APO, IBP, o9, Kinaxis) optimizes the entire network simultaneously, considering capacity, cost, and service level | Highest sophistication; requires separate planning system and master data synchronization |

### Master Data Considerations

- **Material Master Extension**: A material must be "extended" to every plant where it is stocked, purchased, or produced — plant-specific MRP views (lot size, reorder point, planning strategy) are maintained independently per plant.
- **Source List / Sourcing Rules**: Defines, per plant and per material, which supplying plant(s) or vendor(s) are valid, often with percentage splits or priority ranking (quota arrangements).
- **Special Procurement Key** (SAP) or **Sourcing Rule / Assignment Set** (Oracle) is the master-data object that tells MRP "this plant does not make this item — it transfers from Plant X."
- **Transportation Lead Time**: Distinct from production or purchasing lead time; must be maintained per plant-pair, since it directly affects when a transfer order must be released to meet downstream demand.

### Example

**Scenario**: A consumer electronics company has:

- Plant SG (Singapore) — final assembly, faces customer demand
- Plant CN (Shenzhen) — produces the PCB subassembly, transfers to SG
- Plant Vendor — external supplier of raw electronic components to CN

MRP run sequence:

1. **Plant SG** nets a 10,000-unit independent demand for the finished product against on-hand stock, generating a net requirement of 6,000 units. Special procurement key indicates in-house production, generating a planned order for 6,000 units, consuming 6,000 PCB subassemblies as dependent demand.
2. Since the PCB subassembly's plant-specific material master in SG shows **special procurement = stock transfer from CN**, this 6,000-unit dependent demand becomes a **transfer requirement** rather than a purchase/production requirement at SG.
3. **Plant CN's** MRP run receives this 6,000-unit transfer demand as gross requirement, nets against CN's on-hand PCB stock (say, 1,000 units), and generates a planned order for 5,000 units of PCB production at CN.
4. CN's PCB production explodes into component-level dependent demand, netting against CN's raw material inventory and generating purchase requisitions to the external vendor, offset by the vendor's lead time.
5. The transfer requirement between CN and SG is offset by the **intra-company transportation lead time** (e.g., 14 days sea freight), so the Stock Transport Order at CN must be released 14 days before SG needs the material.

### Common Pitfalls

- **Uncoordinated safety stock**: Setting safety stock independently at every plant in a multi-echelon network causes excessive total inventory (the "bullwhip" effect is exacerbated). Multi-echelon inventory optimization (MEIO) is the standard remedy, though it is typically a separate module from core MRP.
- **Inconsistent lead times**: If transportation lead time between plants isn't kept current, transfer orders are released too late, causing chronic stockouts at the receiving plant despite adequate supply at the source.
- **BOM/routing divergence**: When the same product has different BOMs at different plants (common with regional sourcing), a single global forecast cannot be exploded uniformly — planning must occur at the plant-BOM level, not the item level alone.
- **MRP run sequencing errors**: Running centralized MRP in the wrong plant order (e.g., component plant before consuming plant) produces incomplete or missed dependent demand for that cycle, requiring a re-run.
- **Batch/lot traceability across borders**: Multi-plant transfers, especially across international boundaries, often trigger regulatory (customs, FDA, RoHS) documentation requirements that are outside MRP's core scope but must integrate with the transfer transaction. [Unverified] Exact regulatory touchpoints vary significantly by industry and jurisdiction.

### System-Specific Notes

- **SAP S/4HANA**: Uses `MRP Area` as a further sub-plant planning granularity (e.g., separate MRP areas for a storage location or subcontractor within one plant), in addition to cross-plant Special Procurement Keys and Stock Transport Orders (STOs). SAP's `Advanced Planning and Scheduling (PP/DS)` or `Integrated Business Planning (IBP)` handle capacity-constrained, network-optimized multi-site planning beyond classical MRP.
- **Oracle Fusion Cloud SCM**: Uses `Assignment Sets` and `Sourcing Rules` at the organization (plant) level, with `Global Order Promising (GOP)` and `Supply Chain Planning (SCP)` modules handling network-wide constraint-based planning.
- **Microsoft Dynamics 365 SCM**: Uses `Intercompany` and `Master Planning` with multi-site legal entity configuration; transfer orders link site-level netting results.

### Related Topics

- Distribution Requirements Planning (DRP)
- Multi-Echelon Inventory Optimization (MEIO)
- Stock Transport Orders and Intercompany Stock Transfers
- Special Procurement Keys / Sourcing Rules configuration
- Advanced Planning and Scheduling (APS) vs. classical MRP
- MRP Areas and Sub-Plant Planning Segmentation
- Quota Arrangements and Sourcing Splits
- Global Available-to-Promise (Global ATP)
- Capacity Requirements Planning (CRP) in Multi-Plant Networks
- Network Bill of Materials (Networked BOM) Design