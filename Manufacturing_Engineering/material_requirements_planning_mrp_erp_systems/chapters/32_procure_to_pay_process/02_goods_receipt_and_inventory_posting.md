## Goods Receipt and Inventory Posting

### Overview

Goods Receipt and Inventory Posting is the Procure-to-Pay process step where physical delivery of ordered materials is confirmed in the ERP system, triggering the movement of value and quantity onto the books as inventory (or expense, for non-stock items) and establishing the financial liability owed to the supplier. This transaction is the critical bridge between the commitment recorded at purchase order creation and the eventual invoice verification/payment steps, and it directly feeds MRP's available inventory calculation, quality inspection routing, and the three-way match control discussed elsewhere in procurement process topics.

### Core Concepts

#### The Goods Receipt Transaction

A goods receipt (GR) records that physical material has arrived and been accepted (pending any required inspection) against a specific purchase order line item, simultaneously updating:

$$Goods\ Receipt \rightarrow \{Inventory\ Quantity\ Increase, Inventory\ Value\ Posting, PO\ History\ Update, GR/IR\ Liability\ Accrual\}$$



$$Quantity\ Delivered\ To\ Date = \sum(All\ Goods\ Receipts\ Posted\ Against\ that\ PO\ Line)$$



$$Remaining\ Open\ PO\ Quantity = PO\ Line\ Quantity - Quantity\ Delivered\ To\ Date$$

#### Movement Types

ERP systems classify inventory postings using a movement type (or transaction type) taxonomy that determines the accounting and quantity logic applied — a goods receipt against a PO follows fundamentally different rules than a goods receipt without a PO reference, a return to vendor, or an internal transfer:

- **GR against Purchase Order**: The standard receiving transaction, referencing the PO for quantity, price, and account assignment validation.
- **GR without PO Reference**: Used for exceptional circumstances (emergency receipts, non-PO expense items) — typically requires additional approval since it bypasses the requisition-to-PO control chain.
- **GR to Blocked Stock / Quality Inspection**: Material physically received but not yet available for use, routing to the inspection workflow described in supplier quality management topics.
- **Reversal**: Corrects an erroneous receipt, reversing both the quantity and value impact of the original posting.

### The GR/IR (Goods Receipt/Invoice Receipt) Clearing Mechanism

A central accounting mechanic in PO-based procurement: because goods typically arrive before the corresponding invoice is received and processed, the system needs a temporary holding account to bridge the timing gap between physical receipt and financial invoice matching:

$$\text{At Goods Receipt:} \quad Debit\ Inventory \quad / \quad Credit\ GR/IR\ Clearing\ Account$$



$$\text{At Invoice Receipt:} \quad Debit\ GR/IR\ Clearing\ Account \quad / \quad Credit\ Accounts\ Payable$$



$$GR/IR\ Balance = \sum(Goods\ Received,\ Not\ Yet\ Invoiced) - \sum(Invoiced,\ Not\ Yet\ Received)$$

A properly functioning GR/IR account should trend toward zero over time as receipts and invoices catch up with each other — a persistently large or growing GR/IR balance is a standard indicator of procurement process breakdown (receipts not being invoiced, or invoices posted without corresponding receipts) requiring investigation.

### Valuation at Goods Receipt

The value posted to inventory at goods receipt depends on the costing method in use for the material, as detailed extensively in the inventory valuation and product costing topics:

$$\text{Standard Cost Materials:} \quad Inventory\ Value\ Posted = Standard\ Cost \times Quantity\ Received$$



$$\text{Price Variance (if PO price} \neq \text{Standard):} \quad Variance = (PO\ Price - Standard\ Price) \times Quantity$$



$$\text{Moving Average Materials:} \quad New\ Average = \frac{(Existing\ Qty \times Existing\ Avg) + (Received\ Qty \times PO\ Price)}{Existing\ Qty + Received\ Qty}$$

For standard-cost materials, any difference between the PO price and the standard cost is captured immediately as a purchase price variance at the moment of receipt, rather than waiting until invoice verification — meaning the price variance visibility described in production variance analysis often originates at this exact transaction point, before the invoice has even arrived.

### Process Flow

```mermaid
flowchart TD
    A[Physical Delivery Arrives at Dock] --> B[Receiving Clerk Matches Delivery to Open PO]
    B --> C{PO Reference Found?}
    C -- No --> D[GR Without PO Reference - Exception Handling]
    C -- Yes --> E[Enter Received Quantity Against PO Line]
    E --> F{Quality Inspection Required?}
    F -- Yes --> G[Post to Quality Inspection Stock - Blocked]
    F -- No --> H[Post to Unrestricted Stock]
    G --> I[Inspection Performed]
    I --> J{Pass?}
    J -- Yes --> H
    J -- No --> K[Post to Blocked Stock / Return to Vendor]
    H --> L[Inventory Quantity and Value Updated]
    L --> M[GR/IR Clearing Account Credited]
    L --> N[PO History Updated - Delivered Quantity]
    N --> O{Fully Delivered?}
    O -- Yes --> P[PO Line Marked Delivery Complete]
    O -- No --> Q[PO Line Remains Open for Balance]
    M --> R[Awaiting Invoice for Three-Way Match]
    D --> S[Manual GL Account Assignment Required]
```

### Worked Example — Standard Cost GR with Price Variance

**Scenario**: A PO line orders 500 units of a component at $12.50/unit (the negotiated PO price). The material's standard cost is $12.00/unit. Full quantity is received in a single delivery.

**Inventory posting** (at standard cost, as is typical for standard-cost materials):

$$Inventory\ Value\ Posted = 500 \times \$12.00 = \$6{,}000$$

**GR/IR liability posted** (at PO price, representing what will actually be owed):

$$GR/IR\ Credit = 500 \times \$12.50 = \$6{,}250$$

**Purchase price variance** (the difference, recognized immediately at receipt):

$$Price\ Variance = 500 \times (\$12.50 - \$12.00) = \$250\ (unfavorable)$$

**Full journal entry**:

$$Debit\ Inventory: \$6{,}000$$



$$Debit\ Purchase\ Price\ Variance: \$250$$



$$Credit\ GR/IR\ Clearing: \$6{,}250$$

This illustrates why standard-cost environments recognize price variance at the earliest possible point (receipt) rather than waiting for invoice verification — the $250 unfavorable variance is visible to management immediately, well before the supplier's invoice is even processed, supporting the timely variance analysis discussed in production cost variance topics.

### Partial Delivery Handling

Most PO lines allow multiple partial goods receipts against a single line item until the full ordered quantity is received (or the PO is manually closed), with the system tracking cumulative delivered quantity against the original order:

$$Delivery\ Complete\ Indicator = \begin{cases} \text{Set automatically} & \text{if } Cumulative\ Received \geq Order\ Qty \times (1 - Under\text{-}delivery\ Tolerance\%) \\ \text{Remains open} & \text{otherwise} \end{cases}$$

Many systems support configurable **over-delivery and under-delivery tolerances** — a percentage threshold within which a delivery that doesn't exactly match the ordered quantity is still accepted without requiring a PO amendment, reflecting realistic supplier fulfillment variability (e.g., a bulk chemical delivery landing at 98% or 103% of ordered quantity due to batch/container sizing).

$$\text{If } Received\ Qty > Order\ Qty \times (1 + Over\text{-}delivery\ Tolerance\%) \rightarrow System\ Warning\ or\ Block$$

### Impact on MRP

A goods receipt directly changes a material's available inventory position, which MRP uses in its next net requirements calculation:

$$Available\ Inventory_{post\text{-}GR} = Available\ Inventory_{pre\text{-}GR} + Quantity\ Received\ (if\ unrestricted)$$

If the received quantity posts to quality inspection stock rather than unrestricted stock, it does **not** immediately become available to MRP's net requirements calculation — it remains effectively "invisible" to planning until the quality usage decision releases it, which is why chronic inspection backlogs (as discussed in supplier quality management) can create phantom shortages: MRP sees material as not yet available even though it has physically arrived, because it hasn't cleared the inspection gate.

$$MRP\ Nettable\ Stock = Unrestricted\ Stock \quad (excludes\ Quality\ Inspection\ Stock,\ Blocked\ Stock)$$

### Non-Stock and Service Receipts

For non-stock materials (consumables, expense items) or services, the "goods receipt" equivalent is often called a **service entry** or **service confirmation**, following similar mechanics but posting directly to a cost center/cost object as an expense rather than to an inventory account:

$$\text{Service Entry:} \quad Debit\ Cost\ Center\ Expense \quad / \quad Credit\ GR/IR\ Clearing$$

This distinction matters because service receipts often require a different confirmation mechanism than physical goods receipt (the receiving party confirms the service was performed/completed satisfactorily, rather than counting physical units), and may involve a different approver than the original requisitioner, particularly for time-and-materials or milestone-based service contracts.

### Module Implementation by ERP System

- **SAP S/4HANA**: Goods receipt via `MIGO` (movement type 101 for standard GR against PO); GR/IR clearing account automatically posted based on account determination configuration; quality inspection stock routing controlled by the material's inspection setup and the QM module's inspection type configuration.
- **Oracle Fusion Cloud SCM**: Receiving transactions within the Receiving module, with automatic GR/IR (Accrual) account posting and configurable inspection routing based on item attributes.
- **Microsoft Dynamics 365 Supply Chain Management**: Product receipt posting against purchase orders, with the Purchase order accrual account serving the GR/IR clearing function; quality association rules route received items to quarantine locations when configured.
- **NetSuite**: Item Receipt transactions against purchase orders, posting to inventory and an accrued purchases/GR clearing account pending vendor bill matching.

Specific transaction codes, account determination configuration, and tolerance/inspection routing rules vary meaningfully by platform and release; validate against current vendor documentation for the specific version deployed.

### Common Pitfalls

- **GR/IR Balance Left Unreconciled**: Chronic, growing GR/IR balances not periodically reviewed and investigated, masking underlying process breakdowns (receipts without invoices, or invoices without receipts) that can indicate anything from simple timing delays to actual control failures.
- **Receiving Without PO Reference Becoming Routine**: Exception-based non-PO receipts becoming a normalized workaround rather than a rare exception, undermining the budget and approval controls established at the requisition stage.
- **Inspection Backlog Creating Phantom MRP Shortages**: Material physically on-site but stuck in quality inspection status, causing MRP to generate expedite or reorder signals for stock that has actually already arrived, as discussed in supplier quality management.
- **Over/Under-Delivery Tolerances Misconfigured**: Tolerances set too loose, allowing significant quantity discrepancies to post without review; or set too tight, generating excessive warnings/blocks for routine, acceptable delivery variability.
- **Price Variance at Receipt Not Reviewed**: Purchase price variances generated at goods receipt treated as a downstream invoice-verification concern rather than reviewed at the point of receipt, delaying awareness of supplier pricing issues that could otherwise be caught and addressed sooner.

### Related Topics

- Requisition to Purchase Order Workflow
- Three-Way Match: PO, Receipt, and Invoice
- Supplier Quality Management
- Lot Genealogy and Forward and Backward Traceability
- Product Costing: Standard, Actual, and Average
- Production Variances: Price, Usage, Efficiency, Lot Size, and Mix
- Supplier Lead Time and Reliability Management
- Accounts Payable and Invoice Processing