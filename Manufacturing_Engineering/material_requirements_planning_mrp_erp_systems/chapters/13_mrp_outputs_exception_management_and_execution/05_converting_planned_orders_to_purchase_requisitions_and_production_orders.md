## Converting Planned Orders to Purchase Requisitions and Production Orders

### Overview

Conversion is the execution-side transaction that formally transitions a planned order from a tentative, system-recalculable recommendation into a firm, tracked document within procurement (Purchase Requisition) or manufacturing (Production/Work Order) systems. This is the concrete mechanical implementation of the "Release" action introduced under Primary Reports and Action Messages — this item focuses specifically on the transactional and data-mapping details of *how* that conversion occurs, what data carries forward, and what changes in system behavior result once conversion is complete.

### Key Points

- **Conversion is a one-way transition in planning terms**: once a planned order is converted, it exits the "planned" pool entirely and exists only as its target document type. If circumstances change afterward, the resulting PR/PO or production order must be modified or cancelled directly — it is no longer freely recalculated by MRP the way an unconverted planned order is.
- **Data carried forward during conversion** typically includes: item/part number, quantity (post-lot-sizing), required due date, source location, and pegging linkage to originating demand. Systems differ in whether the *calculated order start date* also carries forward as a hard document date or is recalculated at conversion time based on current lead time master data — a source of subtle discrepancy if lead times have changed since the planned order was originally generated.
- **Buy items → Purchase Requisition (PR)**:
  - The PR is an internal request-to-buy, not yet a binding commitment to a supplier — it typically requires an approval workflow (based on dollar value, category, or buyer authority limits) before being converted a second time into an actual Purchase Order (PO).
  - Default vendor, price, and terms are often pre-populated from the item's sourcing master data (approved vendor list, existing pricing agreements) at conversion time, though the buyer can override these before PR approval.
  - Some systems support **auto-conversion of PR to PO** for pre-approved, low-risk categories (e.g., below a dollar threshold, single approved source, standard contract pricing), bypassing manual buyer intervention entirely for high-volume, low-complexity purchases.
- **Make items → Production/Work Order**:
  - Conversion triggers **BOM explosion at execution level**: the production order inherits a full component list (with required quantities based on the order's quantity and the BOM's usage ratios) and, where routing/operations are maintained, a sequence of scheduled operations with associated work centers and standard times.
  - **Component reservation** is commonly triggered automatically at conversion (or at release/scheduling, depending on system configuration) — reserving the required raw materials/sub-assemblies against this specific production order, reducing what's available for other demands (see Phantom Handling and Reservations).
  - **Routing-based scheduling**: if the system supports detailed operation scheduling, conversion may also generate operation-level start/finish dates by scheduling backward (or forward) through the routing's sequence of operations and standard/setup times from the overall order due date, rather than treating the entire production order as a single monolithic date block.
  - Phantom-level BOM components are typically passed through transparently during this explosion (per Phantom Handling), never generating their own separate production order.
- **Transfer items → Stock Transport Order / Transfer Order** (multi-plant/multi-warehouse context): Conversion generates a document instructing movement of material from a supplying location to the requesting location, which itself may trigger a corresponding planned order or reservation logic at the supplying location if that location doesn't have sufficient available stock.
- **Post-conversion status change**: the item's underlying supply record shifts classification from "planned order" to "scheduled receipt" in all subsequent MRP netting runs — meaning it is now treated as firm, committed supply rather than a recommendation subject to full automatic recalculation (though it can still generate Reschedule/Cancel *action messages* if conditions change, per the firm-order behavior described earlier).
- **Partial conversion**: Many systems allow converting only part of a planned order's quantity (e.g., converting 300 of a 500-unit planned order to a PR now, leaving 200 still planned) — useful when a buyer wants to place an initial smaller order pending supplier confirmation or price negotiation.

### Conversion Data Flow by Order Type

| Step | Buy Item (→ PR) | Make Item (→ Production Order) |
| --- | --- | --- |
| 1 | Planner/buyer selects planned order for conversion | Planner selects planned order for conversion |
| 2 | System pre-populates vendor, price, terms from sourcing master data | System explodes BOM into required components at order quantity |
| 3 | PR routed through approval workflow (if required) | Routing operations scheduled (if maintained) |
| 4 | Approved PR converted to PO, sent to supplier | Components reserved against the production order |
| 5 | PO becomes scheduled receipt in MRP | Production order released to shop floor / becomes scheduled receipt |

### Example

A planned order for 150 units of a "Bracket Assembly" (Make item, due Day 40) is selected for conversion:

1. **BOM explosion at conversion**: The BOM shows 2 units of "Steel Plate" and 4 units of "Fastener Kit" per Bracket Assembly. The production order generates component requirements of 300 units of Steel Plate and 600 units of Fastener Kit.
2. **Reservation**: Available on-hand Steel Plate (currently 500 units) is checked; 300 units are reserved against this new production order, leaving 200 available for other demands.
3. **Routing scheduling**: If a 3-operation routing exists (Cut → Weld → Finish, standard times 1/2/1 days respectively, no queue time modeled), the system schedules backward from Day 40: Finish operation Days 39–40, Weld Days 37–39, Cut Days 36–37 — giving an overall production order start date of Day 36.
4. **Resulting document**: A firm Production Order #8842, 150 units of Bracket Assembly, start Day 36, due Day 40, with component reservations and operation schedule attached — now visible to shop floor scheduling and no longer subject to automatic quantity/date recalculation by the next MRP run (though it can still generate a Reschedule or Cancel action message if conditions change further).

### Diagram: Planned Order Conversion Flow (svg_diagram)

```mermaid
flowchart TD
    A[Planned Order Selected for Conversion] --> B{Source Type}
    B -->|Buy| C[Pre-populate Vendor, Price, Terms]
    B -->|Make| D[Explode BOM at Order Quantity]
    B -->|Transfer| E[Generate Stock Transport Order]
    C --> F[Create Purchase Requisition]
    F --> G{Approval Required?}
    G -->|Yes| H[Route Through Approval Workflow]
    G -->|No / Auto-Approved| I[Convert to Purchase Order]
    H --> I
    D --> J[Reserve Components Against Order]
    J --> K{Routing Maintained?}
    K -->|Yes| L[Schedule Operations Backward from Due Date]
    K -->|No| M[Single Block Date: Start to Due]
    L --> N[Release Production Order to Shop Floor]
    M --> N
    I --> O[Firm Supply: Scheduled Receipt]
    N --> O
    E --> O
    O --> P[Visible to Next MRP Run as Committed Supply]
```

### Common Pitfalls

- **Stale sourcing/lead-time data carried into conversion**: If vendor pricing, minimum order quantities, or lead times in master data are outdated, the converted PR/PO can inherit incorrect terms, requiring manual correction after the fact — undermining the efficiency conversion is meant to provide.
- **Insufficient reservation validation before production order release**: Converting a make-item planned order without checking actual component availability (versus merely projected/planned availability) can release a production order to the shop floor that immediately stalls for lack of physical material.
- **Ignoring routing/capacity feasibility at conversion time**: Standard MRP conversion typically does not perform finite-capacity feasibility checks — a converted production order may be scheduled into an already-overloaded work center period unless cross-validated against a separate Capacity Requirements Planning (CRP) or finite-scheduling step. [Inference — the presence of integrated finite-capacity checking at conversion time varies significantly between standard MRP and more advanced APS-class systems]
- **Over-relying on auto-conversion thresholds without periodic review**: Dollar-value or category-based auto-PR-to-PO conversion rules, if not periodically revisited, can auto-approve purchases whose vendor pricing or terms have since become non-competitive, bypassing the buyer judgment the manual approval step was designed to provide.
- **Partial conversion tracking confusion**: When only part of a planned order's quantity is converted, planners must track that the remaining unconverted quantity is still subject to full automatic recalculation — failing to note this can lead to assuming the entire original quantity is already firmly committed when only a portion actually is.

### Related Topics

- Primary Reports: Planned Orders and Order Releases
- Action Messages: Release, Reschedule In, Reschedule Out, and Cancel
- Phantom Handling and Reservations in MRP
- Capacity Requirements Planning (CRP) and Finite Scheduling
- Approved Vendor Lists and Sourcing Master Data Management
- Routing and Operation Scheduling Fundamentals
- Purchase Order Approval Workflow Design