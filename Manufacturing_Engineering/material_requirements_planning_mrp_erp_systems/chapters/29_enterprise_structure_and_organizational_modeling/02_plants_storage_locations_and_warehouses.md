## Plants, Storage Locations, and Warehouses


### Overview

Plants, storage locations, and warehouses form the logistics execution layer of the enterprise structure — the organizational objects that determine where physical inventory exists, how it is valuated, and at what granularity it is planned and moved. While the company code (covered previously) governs financial reporting, the **plant** is the pivotal object for MRP, inventory management, and production execution. This section details the plant/storage location/warehouse hierarchy and its direct implications for MRP scope, stock valuation, and physical inventory control.

### Organizational Hierarchy

```mermaid
flowchart TD
    A[Company Code] --> B[Plant 1000]
    A --> C[Plant 2000]
    B --> D[Storage Location 0001]
    B --> E[Storage Location 0002]
    C --> F[Storage Location 0003]
    D --> G[Warehouse Number 001]
    G --> H[Storage Type: High Rack]
    G --> I[Storage Type: Bulk Storage]
    G --> J[Storage Type: Picking Area]
```

#### Layer Definitions

| Layer | Definition | Governs |
| --- | --- | --- |
| Plant | An operational unit for production, procurement, planning, and inventory management; the primary MRP execution scope | Material valuation, MRP run scope, production capacity |
| Storage Location | A subdivision within a plant where quantities of a material are managed | Stock segregation at a coarse quantity level (no bin-level detail) |
| Warehouse Number | A logistics execution unit assigned beneath one or more storage locations, enabling detailed warehouse management | Bin-level stock tracking, putaway/picking strategy |
| Storage Type / Storage Bin | The most granular level within a warehouse (e.g., high-rack, bulk, picking zone; individual bin) | Physical slotting, task-level warehouse operations |

### The Plant as Valuation and Planning Boundary

The plant is simultaneously:

- The **valuation area** in most standard configurations, meaning inventory value (standard cost or moving average price) is calculated and maintained per plant, per material.
- The **MRP execution scope** — a single MRP run processes all MRP-relevant materials within a plant (or MRP area, a finer subdivision).
- The **production scope** — work centers, routings, and production orders are all plant-specific.

$$StockValue_{plant,material} = Quantity_{plant,material} \times Price_{plant,material}$$

This plant-level valuation independence means the same material can carry different standard costs in different plants, reflecting differing local labor rates, freight-in costs, or overhead allocations — a critical consideration when consolidating multi-plant MRP output into group-level financial reporting.

**Key Points**

- MRP never plans "across plants" implicitly; a shortage in Plant B is invisible to Plant A's MRP run unless an explicit special procurement key (stock transfer) models the cross-plant supply relationship.
- Plant-specific material master views (MRP, Purchasing, Work Scheduling, Accounting) allow the identical material number to be planned, sourced, and valuated completely differently depending on the operational context of each plant.
- Because valuation is plant-level, physical stock transfers between plants are typically modeled as a purchase-and-sale-like transaction internally (stock transport order) even though no external customer/vendor relationship exists.

### Storage Location: Quantity Segregation Without Value Differentiation

Storage locations subdivide a plant's stock for management purposes but, in most standard configurations, do **not** carry independent valuation — all storage locations within a plant share the plant's valuation price for a given material.

Typical storage location use cases:

- Segregating raw materials, semi-finished goods, and finished goods physically within one plant.
- Isolating quality inspection stock, blocked stock, or consignment stock (vendor-owned stock held at the plant) from unrestricted-use stock.
- Representing different physical buildings, dock areas, or production line buffers within a single plant site.

```mermaid
flowchart LR
    A[Plant 1000] --> B[Storage Loc 0001:<br/>Raw Materials]
    A --> C[Storage Loc 0002:<br/>WIP Buffer]
    A --> D[Storage Loc 0003:<br/>Finished Goods]
    A --> E[Storage Loc 0004:<br/>Consignment - Vendor Owned]
    B -->|Goods Issue to Production| C
    C -->|Goods Receipt from Production| D
```

#### MRP Relevance of Storage Locations

By default, MRP plans at the **plant level**, aggregating stock across all storage locations within that plant. However, individual storage locations can be:

| Configuration | Effect on MRP |
| --- | --- |
| Included in plant-level MRP (default) | Stock in this location counts toward plant's total available stock |
| Excluded from MRP ("MRP-relevant" flag off) | Stock is invisible to the planning run entirely (common for consignment or blocked-use locations) |
| Defined as a separate MRP area | Stock is planned independently with its own requirements and receipts, distinct from the rest of the plant |

**Key Points**

- Excluding a storage location from MRP is a common technique for consignment stock, since that inventory is vendor-owned and should not be double-counted as available company stock until consumption is posted.
- Defining a storage location as its own MRP area is the mechanism for planning a specific production line's point-of-use buffer independently from the plant's general warehouse stock.

### Warehouse Management: Bin-Level Execution

A **warehouse number** is a logistics execution layer that can be assigned to one or more storage locations when bin-level tracking is required — going beyond the storage location's simple quantity bucket to physical slotting.

```mermaid
flowchart TD
    A[Storage Location 0001] --> B[Warehouse Number 001]
    B --> C[Storage Type 001: Goods Receipt Area]
    B --> D[Storage Type 002: High Rack Storage]
    B --> E[Storage Type 003: Picking Area]
    C -->|Putaway Strategy| D
    D -->|Picking Strategy| E
    E -->|Goods Issue| F[Production / Shipping]
```

#### Warehouse Structure Elements

| Element | Definition |
| --- | --- |
| Storage Type | A physical or organizational grouping of storage bins with shared characteristics (e.g., high-rack, bulk, hazardous materials) |
| Storage Section | A further subdivision within a storage type, grouping bins by similar handling requirements |
| Storage Bin | The most granular physical location — a single addressable slot |
| Quant | The system's representation of a specific quantity of a specific material in a specific bin at a specific point in time |

Putaway and picking strategies (fixed bin, random/chaotic storage, FIFO, nearest-bin) determine how the warehouse management layer assigns incoming stock to bins and selects bins for outbound picks — operationally important but generally transparent to MRP, which continues to see aggregated storage-location-level (or plant-level) quantities rather than bin-level detail.

**Key Points**

- Warehouse management is largely an execution-layer concern beneath MRP's planning granularity; MRP does not typically plan at the bin level.
- The exception is where slotting constraints (e.g., limited high-value storage capacity) feed back into procurement lot-sizing decisions — an operational rather than a standard system-automated linkage.
- Extended/advanced warehouse management modules can introduce additional complexity (wave picking, cross-docking, yard management) that remains downstream of, and does not alter, the MRP netting calculation itself.

### Special Stock Types and Their Plant/Storage Location Interaction

| Stock Type | Typical Storage Location Treatment | MRP Visibility |
| --- | --- | --- |
| Unrestricted-use | Standard storage location | Fully visible, included in net requirements |
| Quality inspection | Often a dedicated storage location | Configurable — commonly excluded until usage decision (see QM integration) |
| Blocked stock | Dedicated storage location | Excluded from availability |
| Consignment (vendor-owned) | Dedicated storage location, special stock indicator | Excluded from company-owned MRP planning by default |
| In-transit (stock transport order) | Represented as a virtual/transit stock, not a physical storage location | Included as a scheduled receipt at the receiving plant |

**Example**

A consumer goods manufacturer operates Plant 3000 with three storage locations: 0001 (raw materials), 0002 (production buffer), and 0003 (finished goods), plus a bin-managed high-bay warehouse (Warehouse Number 030) attached to storage location 0003 for finished goods.

1. Raw material is received into storage location 0001; MRP treats it as available plant stock immediately (no QM inspection required for this material group).
2. Production consumes from 0001 and issues finished goods into 0002, then a final goods receipt posts into 0003.
3. Storage location 0003, being warehouse-managed, triggers a transfer order directing the warehouse management layer to putaway the finished goods into a specific high-bay bin based on a chaotic storage strategy.
4. MRP, evaluating plant 3000's total finished goods stock (from storage location 0003, aggregated across all bins) against open sales orders, determines whether replenishment production is needed — entirely unaware of which specific bin holds the physical stock.

### Cross-Module Integration Summary

| Object | Assigned To | Primary Downstream Consumer |
| --- | --- | --- |
| Plant | Company Code | MRP, Production, Costing (valuation) |
| Storage Location | Plant | Inventory Management, optional MRP area scoping |
| Warehouse Number | One or more Storage Locations | Warehouse Management execution (putaway, picking) |
| Storage Type/Bin | Warehouse Number | Physical slotting, task management |

[Inference] The specific object names (storage location, warehouse number, storage type, quant) follow SAP ERP/S4HANA and SAP EWM conventions as a widely referenced implementation pattern; other platforms (Oracle Cloud SCM's "subinventory" and "locator," Microsoft Dynamics 365's "warehouse" and "location") use analogous but differently named constructs, while the underlying plant-as-planning-scope and storage-location-as-quantity-segregation principles are common across ERP architectures.

### Next Steps

- **Related Topics**:
  - MRP Areas and Multi-Plant Planning Scenarios
  - Special Stock Types: Consignment, Subcontracting, and Stock Transport Orders
  - Warehouse Management: Putaway and Picking Strategies
  - Physical Inventory and Cycle Counting Processes
  - Material Master Plant-Specific Views (MRP, Accounting, Work Scheduling)
  - Quality Inspection Stock and MRP Availability Configuration