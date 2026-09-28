## Delivery, Picking, Packing, and Shipping


### Overview

Delivery, Picking, Packing, and Shipping comprise the physical fulfillment execution stage of the Order-to-Cash cycle, converting a confirmed sales order into goods actually moving out of the warehouse and into the customer's hands. This stage bridges the transactional sales order world with warehouse execution, and its output — the goods issue posting — is typically the trigger event for billing.

### Key Points

- The **delivery document** is the ERP object that formally represents the outbound shipment of specific quantities against specific sales order lines, serving as the operational and legal record of what is being shipped.
- **Picking** is the warehouse activity of physically retrieving items from storage locations, guided by pick lists that can be optimized by route, zone, or wave to minimize travel time and maximize labor efficiency.
- **Packing** consolidates picked items into shippable units (cartons, pallets, containers), generating handling unit records that track contents and dimensions for carrier and customer visibility.
- **Goods issue** is the accounting/inventory event that formally removes stock from inventory and transfers economic ownership (or risk, depending on Incoterms) to the customer — this posting is what typically makes a delivery billing-relevant.
- **Wave and batch picking** strategies group multiple deliveries together for combined picking, improving warehouse labor efficiency at the cost of some scheduling complexity versus picking each delivery independently.

### Delivery Process Flow

```mermaid
flowchart TD
    A[Sales Order Confirmed - ATP Passed] --> B[Delivery Due List Generated]
    B --> C[Delivery Document Created]
    C --> D{Delivery Scheduling}
    D --> E[Route Determination]
    D --> F[Shipping Point Determination]
    E --> G[Picking Wave Assignment]
    F --> G
    G --> H[Pick List Generated]
    H --> I[Warehouse Picker Retrieves Items]
    I --> J{Pick Confirmation}
    J -->|Full Quantity Picked| K[Picking Complete]
    J -->|Shortage Found| L[Picking Discrepancy - Adjust Delivery Qty]
    L --> K
    K --> M[Packing - Items Consolidated into Handling Units]
    M --> N[Packing List / Carton Labels Generated]
    N --> O[Carrier Assignment and Booking]
    O --> P[Shipping Documents Generated]
    P --> Q[Bill of Lading]
    P --> R[Packing Slip]
    P --> S[Customs Documentation - if international]
    Q --> T[Goods Loaded onto Carrier Vehicle]
    R --> T
    S --> T
    T --> U[Goods Issue Posted]
    U --> V[Inventory Reduced - Stock Ownership/Risk Transferred]
    V --> W[Delivery Now Billing-Relevant]
    W --> X[Billing Document Creation Triggered]
```

### Delivery Document Structure

| Element | Purpose |
| --- | --- |
| Header data | Ship-to party, shipping point, planned goods issue date, route, carrier |
| Item data | Material, delivery quantity (may differ from order quantity if partial), batch/serial number references |
| Picking status | Tracks whether items are not yet picked, partially picked, or fully picked |
| Packing status | Tracks whether items have been assigned to handling units |
| Goods movement status | Tracks whether goods issue has been posted |

### Picking Strategies

**Discrete (Order-Based) Picking**

- Each delivery is picked individually, one order at a time, by a single picker.
- Simple to manage and track, but less labor-efficient for high-volume, small-line-count orders since pickers travel the warehouse multiple times for similar items across different orders.

**Wave Picking**

- Multiple deliveries are grouped into a "wave" (often by shipping deadline, carrier cutoff time, or warehouse zone) and released for picking together, with pickers still working order-by-order but coordinated for efficient timing.

**Batch Picking**

- A single picker retrieves items for multiple orders simultaneously in one warehouse pass, sorting into individual orders either during picking (pick-to-tote) or afterward at a consolidation station.
- Significantly reduces travel time for high-volume operations with many small orders sharing common SKUs, common in e-commerce/distribution fulfillment centers.

**Zone Picking**

- The warehouse is divided into zones, with pickers assigned permanently to a zone rather than traveling the full facility; items for a single order are picked in parallel across zones and consolidated afterward.

| Strategy | Best Fit | Tradeoff |

<br>

| Discrete | Low volume, high-value/high-care items | Simple but least labor-efficient at scale |

| Wave | Moderate-to-high volume with distinct shipping cutoffs | Requires wave-planning logic and cutoff coordination |

| Batch | High volume, many small orders, shared SKUs | Highest efficiency, but requires sortation/consolidation infrastructure |

| Zone | Large facilities, diverse product categories/handling needs | Parallel picking speed, but requires consolidation step |

### Packing Mechanics

- **Handling units (HUs)**: a packing structure representing a physical container (carton, pallet, tote) and its contents, allowing an entire multi-item shipment to be tracked, scanned, and moved as a single unit rather than tracking every individual item separately downstream.
- **Nested handling units**: cartons packed onto a pallet, where the pallet itself becomes a parent handling unit containing multiple carton-level child handling units — useful for large shipments needing hierarchical tracking (e.g., a pallet scan at the dock automatically accounts for all cartons within it).
- **Cartonization logic**: automated determination of which items can be combined into a single carton based on dimensional/weight constraints, sometimes system-calculated to minimize the number of cartons (and therefore shipping cost) for a given order.
- **Packing list/slip generation**: a customer-facing document itemizing exactly what was included in the shipment, typically included physically in the package or transmitted electronically alongside an Advance Ship Notice (ASN).

### Shipping and Carrier Coordination

**Route Determination**

- Automated assignment of a shipping route (and often carrier) based on ship-to location, weight/volume, requested service level, and shipping point — reducing manual carrier selection for standard/routine shipments.

**Carrier Booking and Rating**

- Real-time or batch-based carrier rate shopping compares cost and transit time across available carrier options, particularly relevant for parcel shipments where multiple carrier accounts may be available.

**Key Shipping Documents**

- **Bill of Lading (BOL)**: the legal shipping contract between shipper and carrier, documenting quantity, description, and condition of goods at hand-off.
- **Packing Slip**: itemized contents list, typically included with the shipment for the customer's/receiver's reference.
- **Advance Ship Notice (ASN)**: an electronic notification sent to the customer (often via EDI) in advance of physical delivery, detailing exact contents and expected arrival, enabling the customer's own receiving process to prepare in advance.
- **Customs/Export Documentation**: for international shipments, commercial invoices, certificates of origin, and export declarations required for customs clearance.

### Goods Issue and Its Downstream Impact

$$\text{Post-Goods-Issue Inventory} = \text{Pre-Goods-Issue Inventory} - \text{Delivered Quantity}$$

**Goods Issue accounting entry (standard sale):**



```
Dr. Cost of Goods Sold             $X
    Cr. Inventory                       $X
```

Goods issue is the pivot point where:

- Inventory is formally reduced and the corresponding COGS is recognized.
- The delivery document becomes eligible for billing document creation (assuming the sales document type is billing-relevant on goods issue rather than on order, which varies by scenario).
- Depending on Incoterms (e.g., FOB shipping point vs. FOB destination), risk of loss may transfer to the customer at this exact point rather than at final delivery receipt.

### Example

A distribution center receives a delivery due list containing 40 deliveries scheduled for a 3 PM carrier pickup. The warehouse management system groups these into a single picking wave based on the shared cutoff time. Using batch picking, two pickers are assigned to retrieve all common SKUs across the 40 orders in a single consolidated warehouse pass, sorting items into individual order totes at pick time. Once picking confirms complete for all 40 deliveries, packing stations consolidate each order's items into appropriately sized cartons based on automated cartonization logic, generating a carton label and packing slip per shipment. The system's route determination assigns 25 of the deliveries to a parcel carrier and 15 larger/palletized orders to a regional LTL (less-than-truckload) freight carrier, generating a Bill of Lading for the LTL shipments. As each shipment is physically loaded and scanned at the dock, goods issue posts automatically per delivery, immediately reducing inventory and flagging all 40 deliveries as billing-relevant — triggering that evening's automated billing run to generate the corresponding invoices.

### Common Exceptions and Process Considerations

- **Picking shortages**: warehouse physical stock doesn't match system-recorded quantity at pick time, requiring either an inventory adjustment, a delivery quantity reduction (partial shipment), or a cycle count investigation.
- **Split deliveries**: a single sales order fulfilled across multiple delivery documents (and shipments) due to inventory location splits, partial availability, or customer-requested staggered delivery — each split delivery typically generates its own goods issue and billing document.
- **Serial/batch number tracking**: regulated or high-value items requiring specific serial or batch number capture at picking/packing, adding a data-capture step that basic non-tracked items don't require.
- **Dock scheduling and carrier appointment conflicts**: high-volume shipping operations often require dock appointment scheduling to prevent carrier trucks queuing or missing pickup windows, an operational constraint layered on top of the core delivery/pick/pack/ship sequence.
- **Damaged goods discovered at packing**: quality issues found after picking but before shipment require the item to be pulled and replaced, potentially triggering a fresh pick for the replacement unit and delaying the delivery's ship date.

### System Implementation Notes

- **SAP SD/EWM**: Deliveries are created via `VL01N` (or automated via delivery due list `VL10`), with more sophisticated picking/packing/wave logic available through SAP Extended Warehouse Management (EWM) for high-volume operations, versus simpler picking functionality in standard SAP WM/SD for lower-complexity warehouses.
- **Oracle Fusion**: Shipping is managed through Oracle Warehouse Management Cloud or the simpler Shipping module within Order Management, with pick wave release and ASN generation as standard capabilities.
- **Microsoft Dynamics 365**: Warehouse management module supports wave templates, work templates for picking/packing sequencing, and load planning for outbound shipments.
- **Dedicated Warehouse Management Systems (WMS)** (e.g., Manhattan Associates, Blue Yonder, HighJump): Often deployed alongside a core ERP for high-volume distribution/fulfillment operations requiring more sophisticated slotting, labor management, and automation (conveyor/robotics) integration than native ERP warehouse modules typically provide. [Inference: this comparative capability framing reflects common industry positioning of dedicated WMS platforms versus native ERP modules, rather than a formally benchmarked comparison across every specific implementation.]

### Conclusion

Delivery, Picking, Packing, and Shipping translate a confirmed sales commitment into physical fulfillment, with the goods issue posting serving as the critical handoff point between warehouse operations and financial/billing processes. The specific picking and packing strategy chosen — discrete, wave, batch, or zone — should align with an organization's order volume profile and SKU commonality, since the wrong strategy for a given operational scale creates either unnecessary complexity or unrealized labor efficiency.

### Related Topics

- Warehouse Management System (WMS) Integration and Slotting
- Incoterms and Risk/Ownership Transfer Points
- Advance Ship Notice (ASN) and EDI 856 Transactions
- Cartonization and Dimensional Weight Optimization
- Carrier Rate Shopping and Freight Cost Management
- Serial and Batch Number Traceability
- Split Delivery and Partial Shipment Handling
- Dock Scheduling and Yard Management