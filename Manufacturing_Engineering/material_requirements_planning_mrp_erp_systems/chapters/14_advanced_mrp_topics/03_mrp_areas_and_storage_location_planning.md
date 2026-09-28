## MRP Areas and Storage Location Planning

### Overview

An **MRP Area** is a planning segmentation concept that subdivides a single plant into smaller, independently plannable units — typically one or more storage locations, or an external subcontractor's stock — so that net requirements calculation, lot sizing, and procurement proposals can be generated at a finer granularity than the plant level. This addresses a structural limitation of classical plant-level MRP: not all stock within a plant should be planned together, because different storage locations often have fundamentally different replenishment logic, ownership, or physical characteristics.

### Key Points

- Without MRP areas, all stock within a plant (across all storage locations) is netted together into a single plant-level requirement, which is inappropriate when a storage location represents consignment stock, a subcontractor's premises, or a physically/organizationally distinct area with its own replenishment rules.
- MRP areas allow **separate MRP runs, separate planning parameters (lot size, safety stock, reorder point), and separate MRP controllers** per segment of a plant.
- Every plant has one implicit "plant MRP area" by default; additional storage-location or subcontractor MRP areas are created explicitly.
- MRP area planning is distinct from (but complementary to) multi-plant MRP: multi-plant MRP coordinates across plants, whereas MRP areas coordinate within a plant.

### Core Concepts

#### 1. Types of MRP Areas

| Type | Scope | Typical Use Case |
| --- | --- | --- |
| Plant MRP Area | Default; covers entire plant minus any storage locations split into their own MRP area | Standard plant-level planning |
| Storage Location MRP Area | One or more specific storage locations grouped and planned independently | Project stock, quality inspection buffer, a physically remote warehouse fed by different suppliers |
| Subcontractor MRP Area | Stock provided to and consumed at a subcontractor's premises | Components sent to an external manufacturer for a subcontracted operation |

#### 2. Why Segment Planning Within a Plant

A single plant frequently contains storage locations that should **not** be netted together:

- A **consignment storage location** holds vendor-owned stock that shouldn't trigger the same reorder logic as company-owned stock.
- A **project or sales-order-specific storage location** may need its own dedicated requirement, decoupled from general plant stock, so it isn't consumed by unrelated demand.
- A **remote distribution point** physically located far from the main plant may have a materially different lead time and reorder point even though it's organizationally the same plant.
- **Subcontracting stock** (components sitting at a vendor's site awaiting a subcontracted operation) needs isolated visibility so planners can distinguish "stock we own but is offsite" from "stock in our own warehouse."

Without MRP areas, all of these get lumped into one plant-wide net requirement, which can mask real shortages in one location while showing false sufficiency at the plant level (or vice versa).

```mermaid
flowchart TD
    subgraph Plant["Plant 1000"]
        subgraph MRPArea1["MRP Area: Plant-Level (Default)"]
            SL1[Storage Loc 0001 - Main Warehouse]
        end
        subgraph MRPArea2["MRP Area: Consignment"]
            SL2[Storage Loc 0002 - Vendor Consignment]
        end
        subgraph MRPArea3["MRP Area: Subcontracting"]
            SL3[Stock at Subcontractor Site]
        end
    end
    MRPArea1 -->|Independent MRP Run| Net1[Net Requirement Calc 1]
    MRPArea2 -->|Independent MRP Run| Net2[Net Requirement Calc 2]
    MRPArea3 -->|Independent MRP Run| Net3[Net Requirement Calc 3]
```

#### 3. Material Master and MRP Area Assignment

For a material to be planned at the MRP area level, it must be explicitly extended to that MRP area, with its own set of plant-specific-equivalent MRP parameters:

- **Lot sizing procedure** (lot-for-lot, fixed order quantity, period lot sizing) can differ per MRP area — e.g., the main warehouse might use lot-for-lot while a remote location uses a fixed weekly replenishment quantity.
- **Reorder point and safety stock** are maintained independently per MRP area, allowing a buffer stock location to carry higher safety stock than the main plant.
- **MRP type** (e.g., reorder-point planning vs. forecast-based planning) can differ — a fast-moving item at the main location might use deterministic MRP, while a slow-moving item at a remote storage location uses simple reorder-point planning.
- If a material is not extended to a given MRP area, it is simply not planned there — its stock, if any, remains outside the netting logic (a common source of "phantom" unplanned stock if setup is incomplete).

#### 4. Net Requirements Calculation at the MRP Area Level

Each MRP area performs its own independent netting:

$$\text{NetRequirement}_{\text{MRPArea}} = \text{GrossRequirement}_{\text{MRPArea}} - \text{AvailableStock}_{\text{MRPArea}} - \text{ScheduledReceipts}_{\text{MRPArea}} + \text{SafetyStock}_{\text{MRPArea}}$$

Crucially, $\text{AvailableStock}_{\text{MRPArea}}$ only includes stock physically or organizationally assigned to that specific storage location grouping — not the plant's total stock. If the storage-location MRP area runs short, the shortfall generates its own planned order or purchase requisition, independent of whether the plant-level MRP area happens to have surplus stock elsewhere.

#### 5. Interaction with Special Procurement and Stock Transfer

MRP areas commonly use **special procurement keys** internally, similar to multi-plant transfers but at a sub-plant level:

- A storage-location MRP area can be configured to **receive stock via transfer from the plant MRP area** (an intra-plant, inter-storage-location movement) rather than from an external vendor or in-house production.
- This allows a two-tier planning hierarchy: the plant-level MRP area procures/produces the material in bulk, and the storage-location MRP area (e.g., a shop-floor supermarket or line-side buffer) simply pulls replenishment from the plant stock via internal transfer.

#### 6. Subcontracting MRP Areas in Detail

When components are sent to a subcontractor to perform an operation (e.g., plating, assembly), a dedicated MRP area tracks:

- Components currently **at the subcontractor's site** as a distinct stock category (neither fully "our warehouse" nor "consumed").
- The **subcontract order** itself, which drives dependent demand for the component to be sent to the subcontractor and links to the expected receipt of the finished/processed item back at the plant.
- Reorder logic for maintaining a buffer of components at the subcontractor's site so that the subcontracting operation doesn't stall for lack of input material — this buffer can have its own safety stock parameter distinct from the main plant's.

### Example

**Scenario**: A furniture manufacturer's Plant 3000 has:

- Storage Location A (main warehouse, receives all raw lumber purchases)
- Storage Location B (a line-side buffer for a specific assembly cell, replenished from Storage Location A)
- A subcontractor performing upholstery work, holding fabric components sent from the plant

Configuration:

1. **Plant MRP Area (default)** covers Storage Location A. Raw lumber is planned here with lot-for-lot sizing based on aggregated production orders.
2. **MRP Area "Line-Side Buffer"** covers Storage Location B, extended for the specific hardware components consumed at that assembly cell. It uses a fixed replenishment quantity (e.g., always maintain 200 units) with special procurement key "transfer from Plant MRP Area," so shortfalls generate an internal stock transfer reservation from Storage Location A rather than a purchase requisition.
3. **MRP Area "Subcontractor - Upholstery Vendor"** tracks the fabric sent to the subcontractor. It carries a safety stock of 50 units of fabric so that if the plant's subcontract order schedule shifts, the subcontractor doesn't run out mid-operation. Net requirements here generate a "provide components to subcontractor" transfer, separate from any plant-level component planning.

Each of these three MRP areas is planned in its own segment; a shortage in the line-side buffer does not get masked by surplus lumber sitting in the main warehouse, and vice versa.

### Common Pitfalls

- **Incomplete material extension**: Forgetting to extend a material to a newly created MRP area means that material's stock at that location is invisible to MRP — a common cause of unplanned excess or unexplained shortages after MRP area setup.
- **Over-segmentation**: Creating too many MRP areas increases planning complexity and MRP runtime without proportional benefit; MRP areas should be created only where genuinely distinct planning logic is needed, not simply to mirror every storage location in the system.
- **Confusing MRP areas with plants**: MRP areas are a sub-plant concept; they cannot span multiple plants. Cross-plant coordination requires the multi-plant/stock-transfer mechanisms covered separately, not MRP areas.
- **Inconsistent safety stock philosophy**: Setting independent, uncoordinated safety stock at every MRP area (main warehouse, buffer, subcontractor) can compound into significant total in-plant inventory if not periodically reviewed holistically.
- **Storage location reassignment without MRP area cleanup**: Moving a storage location's business purpose (e.g., converting a buffer location to general storage) without updating its MRP area assignment leaves stale planning parameters in place.

### System-Specific Notes

- **SAP S/4HANA**: MRP Areas (`T-code MD62`/config in `OMIZ`/master data via `MM01`/`MM02` MRP area segment) are a long-standing, well-developed feature; each MRP area can independently trigger `MRP Live` (`MD01N`) or classical MRP (`MD01`/`MD02`) runs.
- **Oracle Fusion Cloud SCM**: The closest analog is **Subinventory-level planning** combined with **ATP rules** and **planning parameters at the organization/subinventory level**, though the concept is less formally named than SAP's MRP Area.
- **Microsoft Dynamics 365 SCM**: Uses **Warehouse-level or location-level coverage groups** within a site to achieve similar segmented reorder logic, though again without an exact "MRP Area" terminology.

### Related Topics

- Multi-Plant and Multi-Site MRP
- Interplant Transfers and Stock Transport Orders
- Reorder Point Planning vs. Deterministic MRP
- Subcontracting Process in MRP (Components Provided to Vendor)
- Consignment Stock Planning
- Lot-Sizing Procedures in MRP
- Safety Stock Strategy Across Multi-Echelon Networks
- Storage Location and Warehouse Management Integration with MRP