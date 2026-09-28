## MRP for Subcontracting and Outsourced Operations

### Overview

Subcontracting (also called outsourced manufacturing or external processing) occurs when a company sends components — either raw materials or partially finished goods — to an external vendor who performs one or more operations (machining, plating, assembly, heat treatment) and returns the processed item. MRP must plan not only the end item's overall requirement but also the **timely provision of components to the vendor**, the **vendor's processing lead time**, and the **receipt of the finished/processed material back into the plant**, all while maintaining accurate ownership and valuation of stock that is physically located outside the company's own facilities.

### Key Points

- Subcontracting differs from a standard purchase order because the **company retains material ownership** of the components throughout the vendor's processing; only the labor/processing service is purchased, not the underlying material.
- MRP for subcontracted items must generate **two linked supply signals**: the subcontract purchase order (for the processing service) and the **component provision** to the vendor (ensuring the vendor has the input materials by the required date).
- The **BOM for a subcontracted item** typically includes a special item category or procurement type marking specific components as "provided to vendor," distinguishing them from components sourced/consumed internally.
- Vendor stock at the subcontractor's premises is tracked as **special stock** (company-owned, vendor-located) rather than being commingled with the vendor's own inventory in the ERP system's records.

### Core Concepts

#### 1. Subcontracting Process Flow

```mermaid
flowchart TD
    A[MRP Generates Planned Order for Subcontracted Item] --> B[Convert to Subcontract Purchase Order]
    B --> C[Component Requirement Identified from BOM]
    C --> D[Transfer Posting: Component Stock Moved to Vendor-Owned Special Stock]
    D --> E[Vendor Performs Processing Operation]
    E --> F[Goods Receipt: Finished/Processed Item Received at Plant]
    F --> G[Component Consumption Automatically Posted]
    G --> H[Invoice Verification for Vendor Processing Fee]
```

#### 2. Special Procurement Key and Item Category for Subcontracting

A material planned for subcontracted production carries a **special procurement key = subcontracting** in its material master, which tells MRP to:

- Generate a **subcontract purchase requisition/order** instead of a standard in-house production order or a simple purchase order.
- Explode the material's BOM to determine **which components must be provided to the vendor**, distinct from any components the vendor is expected to source itself.
- Components on the subcontracting BOM are flagged (often via a specific item category, e.g., "component provided to vendor") so that MRP knows to plan their timely transfer to the vendor's stock location, not their consumption in an internal production order.

#### 3. Net Requirements Calculation for the Subcontracted Item

The subcontracted item itself is netted like any other material, but the resulting supply element is a subcontract order rather than a standard planned order:

$$\text{NetRequirement}_{\text{subcontracted item}} = \text{GrossRequirement} - \text{OnHand} - \text{ScheduledReceipts} + \text{SafetyStock}$$

Once this net requirement generates a planned order, conversion to a firm subcontract purchase order triggers a **secondary, dependent netting** at the component level: the components required per the subcontracting BOM are calculated and checked against available stock (either at the plant or already at the vendor).

$$\text{ComponentRequirement} = \text{SubcontractOrderQty} \times \text{ComponentBOMQuantity}$$

#### 4. Component Provision Planning

MRP must ensure components arrive at the vendor's site in time to support the vendor's processing lead time, not just the plant's own production schedule:

$$\text{ComponentProvisionDate} = \text{SubcontractOrderStartDate} - \text{TransportationLeadTimeToVendor}$$

Two common approaches are used to plan and track this:

- **Push (Provided Components)**: The plant proactively ships components to the vendor ahead of need, based on the subcontract order schedule, using a transfer posting that moves stock from the plant's own inventory into a "vendor-owned special stock" category, still valued and reported as company assets.
- **Consumption-Based Replenishment at Vendor**: For high-volume, steady subcontracting relationships, a **kanban** or **min/max replenishment** signal may trigger automatic component shipments to the vendor whenever vendor-held stock falls below a threshold, reducing the need for order-by-order component provision planning.

#### 5. Special Stock Category: Vendor-Owned Stock

Components sent to a subcontractor are tracked under a **special stock indicator** (distinct from standard unrestricted-use, quality-inspection, or blocked stock), reflecting that:

- The company retains legal ownership and inventory valuation of the components.
- The stock is physically located off-premises, at a specific vendor.
- This stock must be visible in **available-to-promise** and MRP net requirement calculations so that components already at the vendor aren't mistakenly re-ordered or double-counted.
- Periodic **physical inventory / stock reconciliation** with the vendor (often via a vendor-provided consumption report) is required, since the company cannot directly observe vendor-site inventory movements in real time without an integration.

#### 6. Cost and Valuation Treatment

The subcontract purchase order typically carries **two cost elements**:

1. The **material cost** of the components (already owned, transferred at existing valuation, not re-purchased).
2. The **subcontracting service/processing fee** charged by the vendor, which is a true purchase cost captured via invoice verification against the subcontract PO.

$$\text{TotalReceiptValue} = \text{ComponentCost}_{\text{transferred}} + \text{ProcessingFee}_{\text{vendor invoice}}$$

Upon goods receipt of the finished/processed item, the system automatically backflushes (consumes) the provided components from the vendor special stock and capitalizes the processing fee into the received item's cost.

#### 7. Multi-Tier and Multi-Component Subcontracting

More complex scenarios include:

- **Multi-level subcontracting**: A component itself provided to a subcontractor might, in turn, have been produced through a *separate* subcontracting operation at a different vendor — requiring MRP to correctly sequence low-level codes across a subcontracting chain, similar to multi-plant BOM explosion.
- **Multiple components to one subcontract order**: A single subcontract order (e.g., an assembly operation) may require several distinct components to be provided simultaneously; MRP must ensure all are available and shipped together, since a shortage of any single component can stall the entire subcontracted operation.
- **Subcontractor self-sourced components**: Some subcontract arrangements have the vendor source certain components themselves (not provided by the company) while the company provides others — the BOM must distinguish these clearly so MRP only plans provision for company-provided items.

### Example

**Scenario**: An electronics manufacturer subcontracts a plating operation for a metal bracket component. The bracket, once plated, becomes part of a larger assembly.

1. MRP nets the assembly's demand and explodes the BOM, generating a net requirement for 2,000 plated brackets.
2. The plated bracket's material master has special procurement key "subcontracting," so MRP generates a **subcontract purchase requisition** for 2,000 units rather than a standard production or purchase order.
3. Converting to a **subcontract purchase order**, the system explodes the bracket's subcontracting BOM, identifying that 2,000 raw (unplated) brackets must be provided to the vendor.
4. MRP checks plant stock of raw brackets: 1,500 on hand, requiring 500 more to be produced in-house (via a separate planned order for the raw bracket) before they can be shipped to the vendor.
5. Once 2,000 raw brackets are available, a **transfer posting** moves them from the plant's unrestricted stock into **vendor-owned special stock** for the plating subcontractor, timed to arrive ahead of the vendor's plating lead time (7 days).
6. Upon completion, the vendor ships back 2,000 plated brackets; the plant posts **goods receipt** against the subcontract PO, which automatically consumes 2,000 raw brackets from vendor special stock and adds the vendor's plating fee to the received item's cost.
7. Invoice verification later matches the vendor's invoice for the plating service against the subcontract PO's service cost component.

### Common Pitfalls

- **Failing to plan component provision timing**: If MRP or the planner doesn't account for the lead time to ship components to the vendor, the subcontract order can be delayed even though the vendor has capacity, because the components simply aren't there yet.
- **Confusing subcontracting with standard outsourced purchasing**: Treating a subcontracted item as if it were purchased complete from an external vendor (rather than processed from company-owned components) leads to incorrect BOM structure, valuation, and component consumption logic.
- **Losing visibility of vendor-held stock**: Without proper special stock tracking and periodic reconciliation, discrepancies between what the ERP believes is at the vendor and what physically exists can accumulate, causing phantom shortages or overstatements.
- **Ignoring multi-tier subcontracting sequencing**: In chains where one subcontracted component feeds into another subcontracting operation, incorrect low-level code sequencing in the MRP run can cause missed or delayed dependent demand propagation.
- **Not separating vendor-sourced vs. company-provided components on the BOM**: Misclassifying which components the company must provide versus which the vendor sources independently leads to either unnecessary provision planning or, worse, missing provision entirely for a component the vendor actually expects from the company.

### System-Specific Notes

- **SAP S/4HANA**: Subcontracting uses **item category "L"** on the purchase order, **special procurement key "30" (subcontracting)** in the material master, and **special stock indicator "O"** for vendor-owned stock; the **subcontracting BOM** explodes automatically upon PO creation or via `ME2O` (stock monitoring for vendor) and `MB1B`/`ME2O` for component provision postings.
- **Oracle Fusion Cloud SCM**: Uses **Outside Processing (OSP)** functionality within work orders, with dedicated **OSP operations** on the routing, **PO for services**, and **interface transactions** to send/receive components at the supplier's site, tracked via **supplier-owned inventory** organizations or subinventories.
- **Microsoft Dynamics 365 SCM**: Uses **Subcontracting work order type** with a **subcontracting BOM/formula** and **vendor-provided item tracking**, integrated with **Production Control** for component issue and finished item receipt.

### Related Topics

- Multi-Plant and Multi-Site MRP
- Interplant Transfers and Stock Transport Orders
- MRP Areas and Storage Location Planning (Subcontractor MRP Areas)
- Special Stock Types and Vendor Consignment Inventory
- Purchase Order Item Categories and Service Procurement
- Multi-Tier Supply Chain Visibility and Low-Level Code Sequencing
- Kanban and Consumption-Based Replenishment at External Vendors