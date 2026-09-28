## Item Master Data Structure and Views


### Overview

The Item Master (also called Material Master, Part Master, or Product Master depending on the ERP system) is the central repository of all data describing every item an organization purchases, manufactures, stores, sells, or otherwise transacts. Every module in an ERP system — MRP, purchasing, inventory, sales, costing, quality, and manufacturing — reads from and writes to the item master. Because a single item master record must serve so many disparate business functions, mature ERP systems organize its attributes into **views** (also called "segments" or "data screens"), each owned by a specific functional department, rather than presenting one monolithic record.

### Why the Item Master Is Foundational

- **Single source of truth**: Every transaction (purchase order, work order, sales order, inventory movement) references the item master; inconsistent or incomplete item data breaks downstream processes across every module.
- **MRP dependency**: Planning parameters (lead time, lot sizing, safety stock, order policy) that live on the item master directly determine how MRP calculates planned orders.
- **Cross-functional governance**: Because different departments own different views, item master maintenance is inherently cross-functional and requires clear data governance and change control.
- **Basis for BOM and routing**: An item cannot appear on a BOM or routing until it exists in the item master; item master creation is upstream of all BOM/routing/costing activity.

### Core Identification Attributes (Common to All Views)

| Attribute | Description |
| --- | --- |
| Item Number / Part Number | Unique identifier; may be intelligent (embeds meaning) or non-intelligent (sequential, meaningless) |
| Item Description | Short and long text description |
| Item Type/Category | Classification: raw material, purchased part, manufactured part, sub-assembly, finished good, phantom, service item |
| Base Unit of Measure (UOM) | The primary stocking/transaction unit (each, kg, liter, meter) |
| Status | Lifecycle status: active, pending, obsolete, engineering-only, discontinued |
| Revision Level | Current engineering revision (ties to Engineering Change Management) |

### Major Item Master Views

```mermaid
flowchart TB
    IM[Item Master Record] --> V1[General/Basic Data View]
    IM --> V2[Purchasing View]
    IM --> V3[MRP/Planning View]
    IM --> V4[Inventory/Warehouse View]
    IM --> V5[Costing View]
    IM --> V6[Sales View]
    IM --> V7[Quality Management View]
    IM --> V8[Engineering/Design View]
    IM --> V9[Work Scheduling/Routing View]
    IM --> V10[Plant/Org-Level View]
```

#### 1. General/Basic Data View

**Key Points**

- Owned by: Master data management / cross-functional data steward.
- Contains: item number, descriptions (short/long, multi-language), base UOM, item family/product group, gross weight, net weight, dimensions, hazardous material classification, country of origin.
- Serves as the anchor record that all other views attach to.

#### 2. Purchasing View

**Key Points**

- Owned by: Procurement/Purchasing department.
- Contains: default/preferred vendor(s), purchasing UOM (may differ from base UOM, requiring a conversion factor), standard purchase price, minimum order quantity (MOQ), purchasing lead time, source list (approved vendor list), tax classification, incoterms.
- Only populated/relevant for items with **purchased** or **buy** sourcing classification.
- Purchasing UOM conversion is a common source of BOM/costing errors if not maintained correctly (see BOM Accuracy Auditing — UOM discrepancies).

#### 3. MRP/Planning View

**Key Points**

- Owned by: Materials/Production Planning.
- This is the view most directly consumed by the MRP calculation engine. Contains:

| Parameter | Function |
| --- | --- |
| MRP Type | Determines planning method: MRP-planned, reorder point, manual, no planning |
| Lot Sizing Rule | Lot-for-lot, fixed order quantity, EOQ, period order quantity, min/max |
| Safety Stock | Buffer quantity maintained against demand/supply variability |
| Lead Time (Planned) | Time from order release to availability; drives order launch date backward scheduling |
| Reorder Point | Trigger quantity for reorder-point-planned items |
| Order Policy/Minimum-Maximum | Constraints on order quantity (min order qty, max order qty, order multiple) |
| Planning Strategy | Make-to-stock, make-to-order, assemble-to-order, engineer-to-order |
| Sourcing Rule | Make vs. buy designation; primary supply source |
| Planner Code/Buyer Code | Assigns responsibility for planning exceptions on this item |

- Planning parameters here are the direct inputs to the net requirements calculation:

$$\text{Net Requirement} = \text{Gross Requirement} - \text{On-Hand} - \text{Scheduled Receipts} + \text{Safety Stock}$$

#### 4. Inventory/Warehouse Management View

**Key Points**

- Owned by: Warehouse/Inventory Control.
- Contains: storage location(s), bin/slot assignment, cycle count classification (ABC class), lot/serial control flags, shelf-life/expiration tracking parameters, putaway/picking strategy, stocking UOM.
- Interacts closely with the MRP view since on-hand and location data feed directly into availability checks.

#### 5. Costing View

**Key Points**

- Owned by: Cost Accounting/Finance.
- Contains: costing method (standard, actual, moving average, FIFO), standard cost elements (material, labor, overhead — see Standard Cost Roll-Up from the BOM), cost center assignment, overhead absorption rate/group, price control indicator, last cost/moving average price.
- Directly consumed by the cost roll-up process and inventory valuation reporting.

#### 6. Sales View

**Key Points**

- Owned by: Sales/Customer Service.
- Contains: sales UOM, list price, price groups/discount schedules, item availability check rules (ATP — Available to Promise), delivery plant assignment, sales tax classification, minimum order quantity for customers.
- Only relevant for items with sellable status (finished goods, service parts).

#### 7. Quality Management View

**Key Points**

- Owned by: Quality Assurance.
- Contains: inspection type (incoming, in-process, final), quality control flags requiring inspection lot creation on receipt, certificate of analysis/conformance requirements, sampling procedures, AQL (Acceptable Quality Level) parameters.
- Ties to inspection plans that may reference the item's current engineering revision.

#### 8. Engineering/Design View

**Key Points**

- Owned by: Engineering.
- Contains: current revision level, engineering drawing reference/CAD file link, effectivity dates for the current revision, engineering change history reference, form/fit/function classification.
- This is the view most tightly coupled to Engineering Change Management (ECR/ECO/ECN); a change here typically cascades updates into BOM, costing, and quality views.

#### 9. Work Scheduling/Routing View

**Key Points**

- Owned by: Manufacturing/Industrial Engineering.
- Contains: default production/work scheduling profile, in-house production time components (setup, queue, run, move time), production storage location, backflush indicator (whether components are automatically deducted from inventory upon operation/order completion rather than manually issued).
- Links the item to its routing/operations sequence used in capacity planning.

#### 10. Plant/Organizational-Level View

**Key Points**

- Many ERP systems (notably SAP) separate item data into **client-level** (global, shared across the entire organization) and **plant/org-level** (specific to a manufacturing site, warehouse, or sales organization) segments.
- Plant-specific data includes: plant-specific MRP parameters, plant-specific lead times, plant-specific storage locations, and plant-specific costing (since the same item may have different suppliers or production processes at different sites).
- This structure allows a single global item number to have differing operational parameters across multiple facilities without duplicating the item identity itself.

### Item Master Data Governance Model

```mermaid
flowchart LR
    A[New Item Request] --> B[Data Steward Reviews Request]
    B --> C[General View Created]
    C --> D[Purchasing Populates View]
    C --> E[Planning Populates View]
    C --> F[Costing Populates View]
    C --> G[Quality Populates View]
    C --> H[Engineering Populates View]
    D --> I[Item Released to Active Status]
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J[Available for BOM/Routing/Transactions]
```

**Key Points**

- Because each view is owned by a different department, most organizations implement a **workflow-driven item creation process**: a request initiates the record, and each responsible department populates its view before the item is released to "Active" status.
- Incomplete views are a common cause of transactional errors (e.g., an item usable on a BOM but missing purchasing data, blocking the generation of a purchase requisition).
- Item status flags (e.g., "Blocked for Purchasing," "Blocked for Sales," "Marked for Deletion") allow granular control over which functional areas can transact against the item at any point in its lifecycle.

### Item Master and BOM/Routing Relationship

**Key Points**

- An item must exist in the item master before it can be referenced as a component on any BOM or as the subject of any routing.
- The item master's MRP view parameters (lead time, lot sizing) apply independently at each BOM level during MRP explosion — this is why accurate item master maintenance is as critical as accurate BOM structure itself.
- Item type classification (purchased vs. manufactured) determines whether MRP generates a planned purchase order or a planned production order when net requirements are calculated for that item.

### Common Item Numbering Schemes

| Scheme | Description | Trade-off |
| --- | --- | --- |
| Non-intelligent/Sequential | Meaningless sequential numbers (e.g., 100234) | Simplifies maintenance; requires description field for identification |
| Intelligent/Significant | Number embeds classification info (e.g., material-size-type coding) | Easier human recognition; brittle if classification rules change |
| Hybrid | Prefix indicates category, remainder is sequential | Balances some recognizability with maintainability |

[Inference: most modern ERP implementations favor non-intelligent numbering with robust search/classification attributes, since intelligent numbering schemes tend to break down as product lines evolve; this is a widely observed practice pattern rather than a universal rule enforced by any single standard.]

### Common Pitfalls

- **Incomplete view population**: Item released to active status with missing purchasing or costing data, causing transaction failures downstream.
- **Inconsistent UOM conversions across views**: Base UOM, purchasing UOM, and sales UOM conversion factors not reconciled, causing quantity errors that compound through MRP and costing.
- **No formal item creation workflow**: Ad hoc item creation without cross-functional review leads to duplicate items, inconsistent classification, and orphaned records.
- **Stale planning parameters**: Lead times and lot sizing rules set once at item creation and never revisited despite changing supplier performance or demand patterns.
- **Plant-level data neglected in multi-site environments**: Global item data maintained but plant-specific views left with default/blank values, causing planning errors at secondary sites.
- **Status flag mismanagement**: Items left in "Active" status long after they should be marked obsolete, cluttering MRP exception reports and planner workload.

### Related Topics

- BOM Accuracy Auditing
- Engineering Change Management: ECR, ECO, and ECN
- Standard Cost Roll-Up from the BOM
- Lot Sizing Techniques in MRP
- Reorder Point vs. MRP-Planned Items
- Routing Structures and Work Center Definitions
- Master Data Governance in ERP Systems
- ABC Classification and Cycle Counting
- Multi-Plant/Multi-Site ERP Configuration