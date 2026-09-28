## Full Procure to Pay and Order to Cash Walkthrough


### Overview

Procure-to-Pay (P2P) and Order-to-Cash (O2C) are the two mirror-image financial process chains that run through every ERP system built around Material Requirements Planning (MRP). P2P governs how a company acquires materials and services from suppliers and pays for them; O2C governs how a company sells goods and services to customers and collects payment. Both chains integrate tightly with MRP: P2P consumes MRP's purchase requisitions/planned orders, and O2C consumes MRP's available-to-promise (ATP) and finished-goods inventory outputs.

### Key Points

- P2P and O2C are end-to-end business processes, not single modules — they span Purchasing, Inventory, Accounts Payable, Sales, and Accounts Receivable
- MRP planned orders are the primary trigger for the P2P cycle in a make-to-stock or make-to-order environment
- The "three-way match" (Purchase Order, Goods Receipt, Invoice) is the central control point in P2P
- The "order-to-cash" cycle mirrors P2P from the customer-facing side: Quote → Sales Order → Delivery → Invoice → Payment
- Both cycles generate the journal entries that ultimately populate the General Ledger (GL), closing the loop between operational execution and financial statements

### Procure-to-Pay (P2P) Walkthrough

#### Step 1: Demand Signal Generation

MRP runs a planning cycle (typically an MRP II or DRP II regeneration) and identifies a material shortage against forecasted or actual demand. The system generates a **Planned Order**. For purchased (non-manufactured) items, the planner or an automated MRP-to-PR conversion rule converts this into a **Purchase Requisition (PR)**.

$$\text{Net Requirement} = \text{Gross Requirement} + \text{Safety Stock} - \text{On-Hand Inventory} - \text{Scheduled Receipts}$$

#### Step 2: Purchase Requisition Approval

The PR routes through a workflow engine based on delegation-of-authority (DoA) rules — typically threshold-based (e.g., PRs under $5,000 auto-approve; above that, they route to a cost-center manager, then to Procurement).

**Example** DoA table:

| Amount Threshold | Approver Level |
| --- | --- |
| $0 – $4,999 | Auto-approved |
| $5,000 – $24,999 | Department Manager |
| $25,000 – $99,999 | Procurement Director |
| $100,000+ | CFO / Executive Committee |

#### Step 3: Supplier Selection and Purchase Order Creation

Procurement converts the approved PR into a **Purchase Order (PO)**, either by direct assignment to a preferred/contracted supplier or via a Request for Quotation (RFQ) process. The PO is a legally binding commitment and becomes an **open commitment** in the general ledger (encumbrance accounting), reducing available budget before cash is spent.

Key PO fields: supplier ID, ship-to location, line items (material, quantity, unit price, UoM), requested delivery date, payment terms (e.g., Net 30), Incoterms.

#### Step 4: Goods Receipt (GR)

When materials arrive at the receiving dock, warehouse staff perform a **Goods Receipt** transaction against the PO. This:

- Increases on-hand inventory quantity
- Creates a GR/IR (Goods Receipt/Invoice Receipt) clearing account entry
- Triggers quality inspection workflows if the material is flagged for QA

Journal entry at goods receipt (perpetual inventory, standard cost):

$$\text{Dr. Inventory} \quad \text{Cr. GR/IR Clearing}$$

#### Step 5: Invoice Receipt and Three-Way Match

Accounts Payable (AP) receives the supplier invoice (often via EDI, PDF/OCR capture, or supplier portal). The system performs the **three-way match**:

1. **PO** — what was ordered (price, quantity)
2. **GR** — what was received (quantity, date)
3. **Invoice** — what the supplier is billing

If all three align within tolerance (typically ±2–5% on price/quantity), the invoice is auto-approved for payment. Mismatches trigger an exception workflow (price variance, quantity variance, or "invoice without GR").

```mermaid
flowchart LR
    PR[Purchase Requisition] --> PO[Purchase Order]
    PO --> GR[Goods Receipt]
    PO --> INV[Supplier Invoice]
    GR --> MATCH{Three-Way Match}
    INV --> MATCH
    PO --> MATCH
    MATCH -->|Match| APPROVE[Invoice Approved]
    MATCH -->|Mismatch| EXCEPTION[Exception Workflow]
    APPROVE --> PAY[Payment Run]
    PAY --> GL[General Ledger Posting]
```

#### Step 6: Payment Processing

AP schedules payment according to payment terms, often optimizing for early-payment discounts (e.g., "2/10 net 30" — 2% discount if paid within 10 days).

$$\text{Discount Savings} = \text{Invoice Amount} \times \text{Discount Rate}$$

**Example**: An invoice of $50,000 with 2/10 net 30 terms, paid on day 8:

$$\$50{,}000 \times 0.02 = \$1{,}000 \text{ savings}$$

Final journal entry:

$$\text{Dr. Accounts Payable} \quad \text{Cr. Cash} \quad \text{Cr. Purchase Discounts}$$

### Order-to-Cash (O2C) Walkthrough

#### Step 1: Demand Capture (Quote/Sales Order)

A customer inquiry generates a **Quotation**. Upon customer acceptance, it converts to a **Sales Order (SO)**. The SO triggers an **Available-to-Promise (ATP)** check against MRP's projected inventory:

$$\text{ATP} = \text{On-Hand} + \text{Scheduled Production} - \text{Committed Sales Orders}$$

If ATP is insufficient, the SO can trigger a new MRP planned order (make-to-order) or backorder logic.

#### Step 2: Order Fulfillment / Credit Check

Before release to the warehouse, the system runs a **credit check** against the customer's credit limit and outstanding AR balance.

$$\text{Available Credit} = \text{Credit Limit} - \text{Open AR} - \text{Open SO Value}$$

Orders exceeding available credit are blocked pending Finance approval.

#### Step 3: Picking, Packing, and Shipping (Delivery)

Warehouse Management generates a pick list, often optimized by wave-picking logic tied to MRP-driven inventory allocation rules. Upon shipment, a **Delivery/Goods Issue** transaction:

- Decreases on-hand inventory
- Recognizes Cost of Goods Sold (COGS) in perpetual inventory systems

$$\text{Dr. Cost of Goods Sold} \quad \text{Cr. Inventory}$$

#### Step 4: Customer Invoicing

Billing generates the customer invoice from the delivery document, referencing agreed pricing conditions, tax jurisdiction rules, and any contract-specific discounts.

$$\text{Dr. Accounts Receivable} \quad \text{Cr. Sales Revenue} \quad \text{Cr. Tax Payable}$$

#### Step 5: Cash Application

Customer payment arrives (check, wire, ACH, card). Cash application — often automated via remittance-matching algorithms — applies the payment against open invoices.

$$\text{Dr. Cash} \quad \text{Cr. Accounts Receivable}$$

Unmatched or partial payments route to a **Cash Application Exception** queue for manual research.

```mermaid
flowchart LR
    QUOTE[Quotation] --> SO[Sales Order]
    SO --> ATP{ATP Check}
    ATP -->|Available| CREDIT{Credit Check}
    ATP -->|Insufficient| MRP[Trigger MRP Planned Order]
    MRP --> ATP
    CREDIT -->|Pass| PICK[Pick / Pack]
    CREDIT -->|Fail| HOLD[Order Hold]
    PICK --> SHIP[Ship / Goods Issue]
    SHIP --> INVOICE[Customer Invoice]
    INVOICE --> CASH[Cash Application]
    CASH --> GL[General Ledger Posting]
```

### Integrated End-to-End Diagram

The full cross-functional flow, showing how a single MRP planning run can simultaneously drive both chains (e.g., a distributor buying finished goods to resell):

```mermaid
flowchart TD
    subgraph MRP["MRP Engine"]
        DEMAND[Demand Forecast + Sales Orders] --> NETREQ[Net Requirements Calculation]
        NETREQ --> PLANORDER[Planned Orders]
    end
    subgraph P2P["Procure-to-Pay"]
        PLANORDER --> PR[Purchase Requisition]
        PR --> PO[Purchase Order]
        PO --> GR[Goods Receipt]
        GR --> INVMATCH[3-Way Match]
        INVMATCH --> PAYMENT[Supplier Payment]
    end
    subgraph INV["Shared Inventory Ledger"]
        GR --> STOCK[(On-Hand Inventory)]
        STOCK --> ISSUE[Goods Issue]
    end
    subgraph O2C["Order-to-Cash"]
        SO2[Sales Order] --> ATPCHECK[ATP Check]
        STOCK --> ATPCHECK
        ATPCHECK --> ISSUE
        ISSUE --> CINVOICE[Customer Invoice]
        CINVOICE --> COLLECT[Cash Collection]
    end
    PAYMENT --> GLFINAL[(General Ledger)]
    COLLECT --> GLFINAL
```

### Common KPIs Across Both Cycles

| Metric | Formula | Cycle |
| --- | --- | --- |
| Days Payable Outstanding (DPO) | $\frac{\text{Accounts Payable}}{\text{COGS}} \times 365$ | P2P |
| Days Sales Outstanding (DSO) | $\frac{\text{Accounts Receivable}}{\text{Revenue}} \times 365$ | O2C |
| Purchase Order Cycle Time | Time from PR approval to PO issuance | P2P |
| Order Fulfillment Cycle Time | Time from SO creation to shipment | O2C |
| Cash Conversion Cycle (CCC) | $\text{DIO} + \text{DSO} - \text{DPO}$ | Both |

$\text{DIO}$ (Days Inventory Outstanding) is the number of days inventory sits before sale or consumption, calculated as $\frac{\text{Average Inventory}}{\text{COGS}} \times 365$.

### Hands-On Lab Exercise

**Lab Objective**: Simulate a full P2P and O2C cycle in a sandbox ERP instance (SAP S/4HANA, Oracle Fusion Cloud, Microsoft Dynamics 365, or an open-source system such as Odoo or ERPNext are all suitable).

**Lab Steps**:

1. Configure a finished-good item with a Bill of Materials (BOM) and a purchased raw-material component
2. Run MRP; verify a Planned Order for the raw material and confirm it converts to a Purchase Requisition
3. Convert the PR to a PO, post a Goods Receipt, and simulate a supplier invoice with a small intentional price variance (e.g., 3%) to trigger the three-way match exception workflow; resolve the exception
4. Create a Sales Order for the finished good exceeding available stock; observe the ATP check triggering a new MRP planned order
5. Complete the delivery, post the Goods Issue, generate the customer invoice, and apply a simulated payment
6. Pull a GL trial balance report and trace each transaction's journal entries back to its originating P2P or O2C document

**Expected Output**: A fully reconciled document flow chain (PR → PO → GR → Invoice → Payment) and (SO → Delivery → Invoice → Cash) visible in the system's document flow / genealogy trace, with all journal entries tying out to zero variance in the GL.

[Inference] Exact screen navigation paths, transaction codes (e.g., SAP's ME21N, VA01), and tolerance-group configuration will vary by ERP vendor and version; consult the specific platform's implementation guide for exact steps.

### Common Pitfalls

- **Skipping the three-way match** for "trusted" suppliers, which removes a key fraud/error control
- **Not tying MRP lot-sizing rules to O2C ATP logic**, causing phantom availability promises to customers
- **Manual GR/IR clearing account reconciliation neglect**, which causes the account to balloon over time and obscures real payables exposure
- **Credit check bypass** under sales pressure, increasing bad-debt exposure and DSO

**Related Topics**:

- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Logic
- Three-Way Match Exception Handling and Tolerance Groups
- GR/IR Clearing Account Reconciliation
- Encumbrance Accounting and Budgetary Control
- Cash Conversion Cycle Optimization
- EDI Integration for Purchase Orders and Invoices (EDIFACT/X12)
- Vendor-Managed Inventory (VMI) as a P2P Variant
- Intercompany Order-to-Cash Flows