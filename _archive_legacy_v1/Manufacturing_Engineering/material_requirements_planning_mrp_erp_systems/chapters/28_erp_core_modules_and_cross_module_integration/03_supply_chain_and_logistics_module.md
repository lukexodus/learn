## Supply Chain and Logistics Module


### Overview

The Supply Chain and Logistics module governs the physical and informational flow of goods from suppliers through internal operations to customers — procurement, inventory management, and distribution/transportation. It sits adjacent to, but distinct from, the specialized SCM systems discussed in Enterprise Systems Landscape: this module represents the native, execution-level supply chain functionality embedded within ERP itself, which may operate standalone in simpler deployments or work in tandem with a dedicated best-of-breed SCM platform for more sophisticated multi-echelon planning.

### Procurement

**Key Points**

- **Requisition-to-purchase-order flow**: A purchase requisition (an internal request to buy) is created, potentially routed through an approval workflow (as illustrated in Low Code and No Code Platforms and Presentation, Application, and Database Layers) based on dollar thresholds or category, then converted into a purchase order (PO) sent to the selected vendor.
- **Vendor master data and sourcing**: Procurement references vendor master records (analogous to the customer master discussed in Integrated Database and Single Source of Truth), and may support formal sourcing processes — requests for quotation (RFQ) comparing multiple vendor bids before PO issuance.
- **Three-way matching**: As discussed in the Finance and Accounting Module, the procurement module's PO and goods receipt records are matched against the vendor's invoice before payment authorization — a control mechanism spanning procurement and finance jointly.
- **Procurement-driven MRP linkage**: As discussed in the Manufacturing and Production Module, MRP-generated planned purchase orders for components/materials flow directly into this module's procurement process, meaning procurement often executes at a volume and cadence largely driven by planning calculations rather than purely ad hoc purchasing requests.

```mermaid
flowchart LR
    Req[Purchase Requisition (svg_diagram)] --> Approval{Approval Workflow}
    Approval -->|Approved| PO[Purchase Order Issued]
    PO --> Receipt[Goods Receipt]
    Receipt --> Invoice[Vendor Invoice]
    Invoice --> Match[Three-Way Match: PO/Receipt/Invoice]
    Match --> Payment[Payment Authorized]
```

### Inventory Management

**Key Points**

- **Inventory transaction types**: Receipts (incoming goods), issues (outgoing consumption for production or sales), transfers (movement between warehouses/locations), and adjustments (corrections for cycle counts or discrepancies) — each a transactional record that immediately updates on-hand quantity in the integrated database, as discussed in Integrated Database and Single Source of Truth.
- **Valuation methods**: Inventory value on the balance sheet depends on the costing method applied — **FIFO** (First-In-First-Out, assumes oldest inventory is consumed first), **LIFO** (Last-In-First-Out, less common internationally and disallowed under IFRS), **weighted average cost**, or **standard cost** (as discussed in the Finance and Accounting Module) — the chosen method affects both reported inventory value and cost of goods sold, particularly during periods of price volatility.
- **Safety stock and reorder point logic**: For items not directly planned via MRP's dependent-demand logic (or as a supplementary control), safety stock levels and reorder points provide a buffer against demand and lead-time variability — conceptually related to the pre-MRP reorder-point systems discussed in Evolution from MRP and MRP II to ERP, but now typically used as a deliberate safety buffer within an MRP-driven planning environment rather than as the sole planning mechanism.
- **Cycle counting and physical inventory**: Periodic (cycle counting, small samples counted on a rotating schedule) or full (physical inventory, complete count typically at fiscal year-end) reconciliation between system-recorded quantities and actual physical stock, with discrepancies posted as inventory adjustments.
- **Lot and serial tracking**: For traceability requirements (discussed in the Manufacturing and Production Module's quality management context), inventory can be tracked at the lot (batch) or individual serial number level rather than only aggregate quantity, enabling genealogy tracing back to specific production runs or receipts.

### Warehouse Operations (Native vs. WMS Boundary)

**Key Points**

- As established in Enterprise Systems Landscape, this module typically owns inventory at an aggregate level (on-hand quantity by item and location), while detailed physical warehouse operations — bin-level location tracking, pick-path optimization, wave planning — may be handled either by this module's native (often simpler) warehouse functionality or delegated to a dedicated best-of-breed WMS for organizations with more complex warehouse operations.
- **Native warehouse functionality typically includes**: Basic bin/location assignment, simple pick list generation, and receiving/putaway transactions — adequate for organizations without highly complex distribution center operations, consistent with the best-of-breed vs. suite trade-off discussed in Best of Breed vs Suite Strategy.

### Order Management and Fulfillment

**Key Points**

- **Sales order to fulfillment flow**: A sales order (originating either directly in ERP or handed off from a CRM system, as discussed in Enterprise Systems Landscape) triggers **available-to-promise (ATP)** inventory checking, allocation of inventory (or, if insufficient, triggering the MRP process discussed in the Manufacturing and Production Module), pick/pack/ship execution, and shipment confirmation — which, as illustrated in Definition, Scope, and Objectives of ERP, automatically triggers invoicing in the Finance module.
- **Available-to-Promise (ATP) vs. Capable-to-Promise (CTP)**: ATP checks currently available and scheduled-to-arrive inventory to determine what can be promised to a customer by a given date; CTP extends this further by also considering production capacity constraints (connecting to the CRP logic discussed in the Manufacturing and Production Module) for make-to-order scenarios where the item doesn't yet exist in inventory and must be produced to fulfill the order.
- **Backorder management**: When demand exceeds available supply, the system must determine allocation logic (e.g., first-come-first-served by order date, or priority-based allocation for strategic customers) and track backordered quantities until supply becomes available.

```mermaid
flowchart TD
    SO[Sales Order Received (svg_diagram)] --> ATP{ATP Check}
    ATP -->|Available| Allocate[Allocate Inventory]
    ATP -->|Insufficient| MRPTrigger[Trigger MRP / Production]
    Allocate --> Pick[Pick/Pack]
    Pick --> Ship[Ship Confirmation]
    Ship --> Invoice[Auto-generate Invoice - Finance Module]
```

### Transportation and Distribution

**Key Points**

- **Shipment planning and carrier selection**: Determining how outbound (and sometimes inbound) shipments are routed and which carrier/mode (truck, rail, ocean, air) is used, often factoring cost, transit time, and service level requirements.
- **Freight cost management**: Tracking and often allocating freight costs back to specific orders/shipments for accurate landed-cost calculation, feeding into the cost accounting discussion in the Finance and Accounting Module.
- **Distribution network planning**: [Inference] For organizations with multiple distribution centers or warehouses, decisions about which location fulfills a given order (balancing proximity to the customer, inventory availability, and shipping cost) increasingly involve the kind of multi-echelon optimization logic more commonly associated with dedicated SCM platforms (as discussed in Enterprise Systems Landscape) rather than native ERP module functionality, particularly at higher volumes and network complexity.

### Multi-Echelon and Extended Supply Chain Visibility

**Key Points**

- **Supplier collaboration**: Some ERP supply chain modules extend visibility to suppliers — supplier portals allowing vendors to view open POs, confirm delivery dates, or view forecasted future demand — directly connecting to the ERP II extension-outward-to-trading-partners pattern discussed in Evolution from MRP and MRP II to ERP.
- **Vendor-Managed Inventory (VMI)**: An arrangement where the supplier takes responsibility for monitoring and replenishing the customer's inventory of their product, based on shared visibility into consumption data — a specific instance of the ERP II collaborative supply chain pattern.
- **Boundary with dedicated SCM platforms**: As discussed in Enterprise Systems Landscape, native ERP supply chain functionality generally handles single-entity, execution-level planning well, but multi-echelon network optimization, sophisticated demand sensing, and cross-enterprise collaborative planning (CPFR) more often require a dedicated SCM platform (Blue Yonder, Kinaxis, SAP IBP) working alongside — rather than replacing — the ERP's native module.

### Comparative Summary: Sub-Functions of the Supply Chain and Logistics Module

| Sub-Function | Primary Responsibility | Key Cross-Module Connection |
| --- | --- | --- |
| Procurement | Requisition-to-PO-to-payment flow | Finance (three-way match), MRP (planned purchase orders) |
| Inventory Management | Transaction recording, valuation, safety stock | Finance (inventory valuation), Manufacturing (BOM consumption) |
| Warehouse Operations | Basic bin/location tracking, pick/pack | WMS boundary (Enterprise Systems Landscape) for complex operations |
| Order Management/Fulfillment | ATP/CTP checking, allocation, shipment | Finance (auto-invoicing), Manufacturing (CTP/production trigger) |
| Transportation/Distribution | Carrier selection, freight cost tracking | Finance (landed cost), potentially dedicated SCM/TMS systems |

**Example**

A distributor receives a customer order for 1,000 units of a product. The order management function performs an ATP check: 600 units are available in the primary warehouse, and 500 more are on an inbound purchase order arriving in three days — sufficient to promise the full quantity by the customer's requested date. Inventory is allocated, a pick list generated (using the module's native warehouse functionality, since this distributor's operation isn't complex enough to warrant a dedicated WMS, per the boundary discussion in Enterprise Systems Landscape), and the order ships in two partial shipments as inventory becomes available, with each shipment automatically triggering a partial invoice in the Finance module. Meanwhile, the procurement function has already generated a replenishment purchase order for the item based on falling below its reorder point, continuing the supply chain cycle.

**Conclusion**

The Supply Chain and Logistics module functions as the operational bridge between external suppliers and external customers, executing procurement, inventory management, and order fulfillment as tightly integrated transactional flows rather than the disconnected functions they represented in pre-ERP siloed architectures (as discussed in Definition, Scope, and Objectives of ERP). Its native functionality is generally sufficient for single-entity, moderate-complexity supply chains, while organizations with more sophisticated multi-echelon, multi-warehouse, or collaborative supply chain requirements typically extend it with dedicated best-of-breed SCM and WMS systems, consistent with the best-of-breed vs. suite trade-offs discussed throughout this course.

**Related Topics**

- Available-to-Promise vs. Capable-to-Promise Logic in Make-to-Order Environments
- Vendor-Managed Inventory (VMI) and Collaborative Planning, Forecasting and Replenishment (CPFR)
- Inventory Valuation Methods: FIFO, LIFO, and Weighted Average Comparison
- Multi-Echelon Distribution Network Optimization
- Three-Way Matching Controls and Procurement Fraud Prevention