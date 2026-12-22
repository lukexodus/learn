## Procure to Pay and Order to Cash System Data


### Scope and Context

**Procure to Pay (P2P)** is the end-to-end business process that begins when an organization identifies a need for goods or services and ends when the supplier has been paid and the transaction has been recorded in the ledger. **Order to Cash (O2C)** is the mirror process on the revenue side: it begins when a customer places an order and ends when cash is collected, applied and recorded. Each process is a chain of linked business documents, and each document leaves data in an ERP system: a transaction record, a status, a user stamp, a timestamp, and an accounting effect.

For forensic accountants, P2P and O2C data are the richest evidence sources in an ERP. P2P is the main domain for disbursement fraud (shell vendors, duplicate payments, kickbacks, split purchases, payment redirection). O2C is the main domain for revenue manipulation and receipts misappropriation (fictitious or premature revenue, bill-and-hold abuse, credit memo abuse, lapping, skimming). Because each step produces a linked document, the **document flow** (the chain connecting request, order, receipt, invoice and payment, or order, delivery, billing and receipt) is itself a control: a missing or out-of-sequence link is an analytic signal.

**Key Points**

- P2P and O2C are chains of linked documents. Forensic testing relies on joining those documents and checking that each expected link exists, occurs in the right order, and agrees in quantity, price and party.
- The **three-way match** (purchase order, goods receipt, vendor invoice) is the core P2P control. Its O2C counterpart is the agreement of sales order, delivery or shipment evidence, and billing document.
- Each document has a header and line items, status fields, and user and timestamp fields. Many tests compare timestamps across documents (for example, invoice entered before goods receipt).
- Subledger postings from both processes flow to the general ledger through control accounts, so every document carries an accounting consequence that can be reconciled.
- Table names, field names and behaviors cited for specific ERP products are representative and **version- and configuration-dependent**. Verify them against the system's data dictionary before building queries.
- Anomalies are leads, not conclusions. Legitimate business reasons exist for most red flags, and corroborating evidence is required.

---

### Process Overview

#### Procure to Pay Document Flow

```mermaid
flowchart LR
    A["Purchase requisition"] --> B["Request for quotation or sourcing"]
    B --> C["Purchase order (PO)"]
    C --> D["Goods receipt or service entry"]
    D --> E["Vendor invoice entry"]
    E --> F{"Three-way match: PO, receipt, invoice"}
    F -- Match --> G["Approved for payment"]
    F -- Mismatch --> H["Block, exception queue, resolution"]
    H --> G
    G --> I["Payment run or manual payment"]
    I --> J["Bank clearing and reconciliation"]
    J --> K["General ledger posting"]
```

#### Order to Cash Document Flow

```mermaid
flowchart LR
    A["Quotation or inquiry"] --> B["Sales order"]
    B --> C["Credit check and availability check"]
    C --> D["Delivery or shipment"]
    D --> E["Billing document or customer invoice"]
    E --> F["Revenue and receivable posting"]
    F --> G["Dunning and collections"]
    G --> H["Customer payment receipt"]
    H --> I["Cash application and clearing"]
    I --> J["Credit memo, returns or write-off (as needed)"]
```

#### Accounting Effect at Each Step

| Process | Step | Typical Debit | Typical Credit |
| --- | --- | --- | --- |
| P2P | Requisition, PO | None (commitment only, off-ledger) | None |
| P2P | Goods receipt (stock item) | Inventory | Goods received / invoice received (GR/IR) clearing |
| P2P | Invoice (matched to receipt) | GR/IR clearing; input tax | Accounts payable (control) |
| P2P | Invoice (non-PO expense) | Expense; input tax | Accounts payable (control) |
| P2P | Payment | Accounts payable (control) | Cash / bank |
| P2P | Prepayment or advance | Vendor advance (asset) | Cash / bank |
| O2C | Sales order, quotation | None (commitment only, off-ledger) | None |
| O2C | Delivery (goods issue) | Cost of goods sold | Inventory |
| O2C | Billing | Accounts receivable (control) | Revenue; output tax payable |
| O2C | Customer receipt | Cash / bank | Accounts receivable (control) |
| O2C | Credit memo | Revenue (or sales returns) | Accounts receivable (control) |
| O2C | Write-off | Allowance for credit losses (or bad debt expense) | Accounts receivable (control) |

Recognition timing depends on the entity's revenue policy. Under ASC 606 and IFRS 15, revenue is recognized when (or as) performance obligations are satisfied, which may differ from the billing date. Systems often tie accounting to goods issue or billing events, so the configured trigger should be confirmed against policy.

---

### Procure to Pay Data

#### Master Data Used in P2P

| Master Data | Role in P2P | Forensic Relevance |
| --- | --- | --- |
| Vendor master | Identity, address, tax ID, bank account, payment terms, payment block | Shell vendors, related parties, redirected payments |
| Material or service master | Description, valuation, unit of measure | Price and quantity anomalies |
| Purchasing info record or contract | Agreed prices and terms | Price variance versus contract |
| Cost center and GL account | Charge destination for non-inventory spend | Misclassification and concealment |
| Tolerance groups | Allowed variances in the three-way match | Tolerance abuse |
| Approval limits and release strategy | Who may approve at which value | Threshold avoidance |

#### Transaction Documents and Key Attributes

| Document | Purpose | Key Attributes for Analysis |
| --- | --- | --- |
| Purchase requisition | Internal request to buy | Requester, requisition date, approver, quantity, estimated price |
| Purchase order (PO) | Binding order to a vendor | PO number, vendor, date, line items, price, quantity, creator, release status, change history |
| Goods receipt or service entry | Evidence goods or services were received | Receipt date, quantity, receiver, reference to PO line |
| Vendor invoice | Vendor's claim for payment | Invoice number, invoice date, entry date, amount, tax, entering user, PO reference, payment terms, bank details |
| Payment document | Disbursement | Payment date, amount, method, payee, bank account paid, releasing user, cleared invoices |
| Bank statement | External evidence of cleared payment | Value date, amount, counterparty account, reference |

#### P2P Control Points

| Control Point | Control | Failure Indicator |
| --- | --- | --- |
| Requisition | Approval by budget owner | Requisition approved after PO date |
| PO creation and release | Authorization limits; vendor approved | PO created after invoice date ("after-the-fact" PO) |
| Goods receipt | Receiving independent of purchasing and payables | Same user creates PO and records receipt |
| Invoice verification | Three-way match within tolerance | Invoice posted with no receipt; price above PO |
| Payment release | Independent approver; payment run checks | Manual payment bypassing the run |
| Vendor master | Four-eyes creation; call-back verification for bank changes | Bank change followed by payment |

#### ERP Table Mapping for P2P (Reference)

Names are representative and **version-dependent**.

| Concept | SAP (ECC / S/4HANA) | Oracle (EBS / Fusion) | Microsoft Dynamics 365 Finance |
| --- | --- | --- | --- |
| Purchase requisition | `EBAN` | `POR_REQUISITION_HEADERS_ALL` / lines (EBS); `POR_REQUISITION_HEADERS` (Fusion) | `PurchReqTable`, `PurchReqLine` |
| PO header | `EKKO` | `PO_HEADERS_ALL` | `PurchTable` |
| PO line | `EKPO` | `PO_LINES_ALL`, `PO_LINE_LOCATIONS_ALL` | `PurchLine` |
| PO change history | `CDHDR` / `CDPOS` (object `EINKBELEG`) | `PO_HEADERS_ARCHIVE_ALL` (revision history) | Purchase order version history |
| Goods receipt | `MKPF`/`MSEG` (ECC); `MATDOC` (S/4HANA); PO history `EKBE` | `RCV_TRANSACTIONS`, `RCV_SHIPMENT_HEADERS` | `VendPackingSlipJour`, `VendPackingSlipTrans` |
| Vendor invoice (MM) | `RBKP` (header), `RSEG` (items) | `AP_INVOICES_ALL`, `AP_INVOICE_LINES_ALL` | `VendInvoiceInfoTable`, `VendInvoiceJour` |
| Vendor open items | `BSIK` / `BSAK` | `AP_PAYMENT_SCHEDULES_ALL` | `VendTrans` |
| Payment | `PAYR` (check), `REGUH`/`REGUP` (payment proposal) | `AP_CHECKS_ALL`, `AP_INVOICE_PAYMENTS_ALL` | `CustVendPaymProposalLine`, `VendTrans` |
| Vendor master | `LFA1`, `LFB1`, `LFBK` | `AP_SUPPLIERS`, `AP_SUPPLIER_SITES_ALL` | `VendTable`, `VendBankAccount` |

**Selected SAP P2P field references (ECC naming):**

| Field | Meaning |
| --- | --- |
| `EBELN` / `EBELP` | Purchasing document number / item |
| `BSART` | PO document type |
| `LIFNR` | Vendor account |
| `AEDAT` / `ERNAM` | Created on / created by (PO) |
| `MENGE` / `NETPR` / `NETWR` | Quantity / net price / net order value |
| `BELNR` / `GJAHR` / `BUKRS` | Accounting document number / fiscal year / company code |
| `BEWTP` / `VGABE` | PO history category / transaction event type (in `EKBE`) |
| `BLDAT` / `BUDAT` / `CPUDT` | Invoice document date / posting date / entry date |
| `XBLNR` | Vendor's invoice reference |
| `ZLSCH` / `ZTERM` | Payment method / payment terms |
| `ZAHLS` / `ZLSPR` | Payment block / payment block key |

In SAP, the PO history table `EKBE` links a PO line to its goods receipts and invoice receipts, which is the natural join point for a three-way match analysis. In S/4HANA, material document data resides in `MATDOC` [version-dependent].

---

### Order to Cash Data

#### Master Data Used in O2C

| Master Data | Role in O2C | Forensic Relevance |
| --- | --- | --- |
| Customer master | Identity, bill-to and ship-to, credit limit, payment terms, control account | Fictitious or related-party customers |
| Material or product master | Price, valuation, revenue account determination | Price and cost manipulation |
| Pricing conditions and discounts | Price lists, discount schedules | Unauthorized discounts |
| Credit control area and limits | Controls order release | Limit raised before large sales |
| Revenue recognition rules | Timing of recognition, contract terms | Premature recognition |

#### Transaction Documents and Key Attributes

| Document | Purpose | Key Attributes for Analysis |
| --- | --- | --- |
| Quotation | Price offer | Customer, validity period, quoted price |
| Sales order | Customer's commitment to buy | Order number, customer, date, items, quantity, price, discounts, order creator, credit status |
| Delivery or shipment | Goods leave the entity | Delivery date, ship-to address, carrier, goods issue date, quantity |
| Billing document or invoice | Customer's claim | Billing date, amount, tax, revenue account, reference to delivery and order |
| Customer receipt | Cash received | Receipt date, amount, payer, bank account, deposit date |
| Cash application or clearing | Matching receipt to open items | Cleared items, application date, applying user |
| Credit memo and return | Reduces receivable | Reason code, approver, reference to original invoice |
| Write-off | Removes uncollectible balance | Approver, aging at write-off, customer |

#### O2C Control Points

| Control Point | Control | Failure Indicator |
| --- | --- | --- |
| Order entry | Credit check; price and discount authorization | Orders released despite credit block; discounts outside policy |
| Delivery | Shipping independent of sales and billing; proof of delivery | Billing without delivery; delivery date after billing date |
| Billing | Billing only against delivery or contract milestone | Manual billing, large billing near period-end |
| Revenue posting | Revenue account determination controlled | Manual journals to revenue |
| Cash receipt | Deposits independent of cash application | Delay between receipt and application |
| Credit memos and write-offs | Independent approval; reason codes | Credit memos concentrated on a user or customer; write-offs approved by cash handler |

#### ERP Table Mapping for O2C (Reference)

Names are representative and **version-dependent**.

| Concept | SAP (ECC / S/4HANA) | Oracle (EBS / Fusion) | Microsoft Dynamics 365 Finance |
| --- | --- | --- | --- |
| Sales order header | `VBAK` | `OE_ORDER_HEADERS_ALL` (EBS); `DOO_HEADERS_ALL` (Fusion) | `SalesTable` |
| Sales order item | `VBAP` | `OE_ORDER_LINES_ALL`; `DOO_LINES_ALL` | `SalesLine` |
| Delivery header / item | `LIKP` / `LIPS` | `WSH_NEW_DELIVERIES`, `WSH_DELIVERY_DETAILS` | `CustPackingSlipJour`, `CustPackingSlipTrans` |
| Billing document | `VBRK` / `VBRP` | `RA_CUSTOMER_TRX_ALL`, `RA_CUSTOMER_TRX_LINES_ALL` | `CustInvoiceJour`, `CustInvoiceTrans` |
| Document flow | `VBFA` (preceding and subsequent documents) | `OE_ORDER_LINES_ALL` references; `RA_CUSTOMER_TRX_LINES_ALL` interface context | Document links via source document references |
| Customer open items | `BSID` / `BSAD` | `AR_PAYMENT_SCHEDULES_ALL` | `CustTrans` |
| Receipt | Posted as accounting documents (`BKPF`/`BSEG`) | `AR_CASH_RECEIPTS_ALL` | `CustTrans`, journal lines |
| Receipt application | Clearing fields in open-item tables | `AR_RECEIVABLE_APPLICATIONS_ALL` | `CustSettlement` |
| Customer master | `KNA1`, `KNB1`, `KNVV` | `HZ_PARTIES`, `HZ_CUST_ACCOUNTS` | `CustTable` |
| Credit management | `KNKK` (ECC); credit management tables differ in S/4HANA | Credit management tables | Credit limit fields on customer |

**Selected SAP O2C field references (ECC naming):**

| Field | Meaning |
| --- | --- |
| `VBELN` | Sales or billing or delivery document number (by table) |
| `AUART` / `FKART` / `LFART` | Order type / billing type / delivery type |
| `KUNNR` / `KUNAG` / `KUNWE` | Customer / sold-to / ship-to |
| `ERDAT` / `ERNAM` | Created on / created by |
| `FKDAT` | Billing date |
| `WADAT_IST` | Actual goods issue date (delivery header) |
| `NETWR` / `KZWI1` | Net value / subtotal |
| `VBELV` / `VBELN` / `VBTYP_N` (in `VBFA`) | Preceding document / subsequent document / document category |
| `AUGDT` / `AUGBL` | Clearing date / clearing document (open items) |

The SAP document flow table `VBFA` records each link (for example, order to delivery, delivery to invoice), so it supports tests for billing without delivery and for orders with no subsequent documents [version-dependent].

---

### Document Flow Data Model

#### Relationship View

```mermaid
erDiagram
    VENDOR ||--o{ PURCHASE_ORDER : receives
    PURCHASE_ORDER ||--|{ PO_LINE : contains
    PO_LINE ||--o{ GOODS_RECEIPT : fulfilled_by
    PO_LINE ||--o{ AP_INVOICE_LINE : billed_by
    VENDOR ||--o{ AP_INVOICE : issues
    AP_INVOICE ||--|{ AP_INVOICE_LINE : contains
    AP_INVOICE ||--o{ AP_PAYMENT : settled_by
    CUSTOMER ||--o{ SALES_ORDER : places
    SALES_ORDER ||--|{ SO_LINE : contains
    SO_LINE ||--o{ DELIVERY : shipped_by
    SO_LINE ||--o{ AR_INVOICE_LINE : billed_by
    CUSTOMER ||--o{ AR_INVOICE : owes
    AR_INVOICE ||--|{ AR_INVOICE_LINE : contains
    AR_INVOICE ||--o{ AR_RECEIPT_APPLICATION : cleared_by
    CUSTOMER ||--o{ AR_RECEIPT : pays
    AR_RECEIPT ||--o{ AR_RECEIPT_APPLICATION : applied_through
```

#### Simplified Reference Schema

The following PostgreSQL-style schema is a teaching and test-data model. Production ERPs contain many more attributes, organizational levels and controls. It assumes the existence of simplified `vendor` and `customer` master tables keyed by `vendor_id` and `customer_id`, with attributes such as name, tax ID, address and bank account.

```sql
-- ======================== P2P ========================
CREATE TABLE po_header (
    po_id          BIGINT PRIMARY KEY,
    po_number      VARCHAR(20) NOT NULL UNIQUE,
    vendor_id      BIGINT NOT NULL,
    po_date        DATE NOT NULL,
    created_by     VARCHAR(50) NOT NULL,
    approved_by    VARCHAR(50),
    status         VARCHAR(12) NOT NULL DEFAULT 'OPEN'
        CHECK (status IN ('DRAFT','RELEASED','OPEN','CLOSED','CANCELLED')),
    currency       CHAR(3) NOT NULL
);

CREATE TABLE po_line (
    po_id          BIGINT NOT NULL REFERENCES po_header(po_id),
    line_no        INT    NOT NULL,
    item_code      VARCHAR(30),
    description    VARCHAR(200),
    ordered_qty    NUMERIC(18,4) NOT NULL,
    unit_price     NUMERIC(18,4) NOT NULL,
    PRIMARY KEY (po_id, line_no)
);

CREATE TABLE goods_receipt (
    gr_id          BIGINT PRIMARY KEY,
    po_id          BIGINT NOT NULL,
    po_line_no     INT    NOT NULL,
    receipt_date   DATE   NOT NULL,
    received_qty   NUMERIC(18,4) NOT NULL,
    received_by    VARCHAR(50) NOT NULL,
    FOREIGN KEY (po_id, po_line_no) REFERENCES po_line(po_id, line_no)
);

CREATE TABLE ap_invoice (
    invoice_id     BIGINT PRIMARY KEY,
    vendor_id      BIGINT NOT NULL,
    invoice_number VARCHAR(50) NOT NULL,
    invoice_date   DATE NOT NULL,
    entry_ts       TIMESTAMP NOT NULL,
    posting_date   DATE NOT NULL,
    gross_amount   NUMERIC(20,2) NOT NULL,
    currency       CHAR(3) NOT NULL,
    po_id          BIGINT REFERENCES po_header(po_id),
    entered_by     VARCHAR(50) NOT NULL,
    approved_by    VARCHAR(50),
    status         VARCHAR(10) NOT NULL DEFAULT 'OPEN'
        CHECK (status IN ('OPEN','PAID','CANCELLED'))
);

CREATE TABLE ap_invoice_line (
    invoice_id     BIGINT NOT NULL REFERENCES ap_invoice(invoice_id),
    line_no        INT    NOT NULL,
    po_id          BIGINT,
    po_line_no     INT,
    invoiced_qty   NUMERIC(18,4) NOT NULL,
    unit_price     NUMERIC(18,4) NOT NULL,
    PRIMARY KEY (invoice_id, line_no)
);

CREATE TABLE ap_payment (
    payment_id        BIGINT PRIMARY KEY,
    vendor_id         BIGINT NOT NULL,
    invoice_id        BIGINT REFERENCES ap_invoice(invoice_id),
    payment_date      DATE NOT NULL,
    amount            NUMERIC(20,2) NOT NULL,
    bank_account_paid VARCHAR(40),
    method            VARCHAR(10),          -- 'RUN','MANUAL','WIRE'
    released_by       VARCHAR(50)
);

-- ======================== O2C ========================
CREATE TABLE so_header (
    so_id          BIGINT PRIMARY KEY,
    customer_id    BIGINT NOT NULL,
    order_date     DATE NOT NULL,
    created_by     VARCHAR(50) NOT NULL,
    credit_status  VARCHAR(10),
    status         VARCHAR(12) NOT NULL DEFAULT 'OPEN'
);

CREATE TABLE so_line (
    so_id          BIGINT NOT NULL REFERENCES so_header(so_id),
    line_no        INT    NOT NULL,
    item_code      VARCHAR(30),
    ordered_qty    NUMERIC(18,4) NOT NULL,
    unit_price     NUMERIC(18,4) NOT NULL,
    discount_pct   NUMERIC(5,2) DEFAULT 0,
    PRIMARY KEY (so_id, line_no)
);

CREATE TABLE delivery (
    delivery_id      BIGINT PRIMARY KEY,
    so_id            BIGINT NOT NULL,
    so_line_no       INT    NOT NULL,
    goods_issue_date DATE   NOT NULL,
    delivered_qty    NUMERIC(18,4) NOT NULL,
    shipped_by       VARCHAR(50),
    FOREIGN KEY (so_id, so_line_no) REFERENCES so_line(so_id, line_no)
);

CREATE TABLE ar_invoice (
    ar_invoice_id  BIGINT PRIMARY KEY,
    customer_id    BIGINT NOT NULL,
    billing_date   DATE NOT NULL,
    entry_ts       TIMESTAMP NOT NULL,
    amount         NUMERIC(20,2) NOT NULL,
    so_id          BIGINT REFERENCES so_header(so_id),
    source         VARCHAR(10) NOT NULL DEFAULT 'AUTO',   -- 'AUTO','MANUAL'
    entered_by     VARCHAR(50),
    reversed_by_id BIGINT                                 -- credit memo or cancellation link
);

CREATE TABLE ar_receipt (
    receipt_id     BIGINT PRIMARY KEY,
    customer_id    BIGINT NOT NULL,
    receipt_date   DATE NOT NULL,
    deposit_date   DATE,
    amount         NUMERIC(20,2) NOT NULL,
    payer_account  VARCHAR(40),
    applied_by     VARCHAR(50)
);

CREATE TABLE ar_receipt_application (
    receipt_id     BIGINT NOT NULL REFERENCES ar_receipt(receipt_id),
    ar_invoice_id  BIGINT NOT NULL REFERENCES ar_invoice(ar_invoice_id),
    applied_amount NUMERIC(20,2) NOT NULL,
    applied_date   DATE NOT NULL,
    PRIMARY KEY (receipt_id, ar_invoice_id, applied_date)
);

CREATE TABLE ar_credit_memo (
    memo_id        BIGINT PRIMARY KEY,
    ar_invoice_id  BIGINT REFERENCES ar_invoice(ar_invoice_id),
    customer_id    BIGINT NOT NULL,
    memo_date      DATE NOT NULL,
    amount         NUMERIC(20,2) NOT NULL,
    reason_code    VARCHAR(20),
    created_by     VARCHAR(50),
    approved_by    VARCHAR(50)
);
```

---

### Matching Logic and Tolerances

#### Three-Way Match

For each PO line $i$, the invoice is considered consistent when quantity and price agree within tolerance:

$$Q_{invoiced,i} \le Q_{received,i} \cdot (1 + t_q) \qquad |P_{invoice,i} - P_{PO,i}| \le t_p \cdot P_{PO,i}$$

where $t_q$ and $t_p$ are the quantity and price tolerance fractions configured in the system. The invoice amount for a line is $Amount_i = Q_{invoiced,i} \times P_{invoice,i}$, and the quantity and price variances are:

$$QtyVariance_i = Q_{invoiced,i} - Q_{received,i} \qquad PriceVariance_i = (P_{invoice,i} - P_{PO,i}) \times Q_{invoiced,i}$$

Variants include **two-way match** (PO and invoice only, common for services and low-value items) and **four-way match** (adding an inspection or acceptance step). Evaluated-receipt settlement and invoice-plan or contract-based billing change which documents exist, so analytics should be tailored to the configured procurement variant.

**Example**

A PO line is for 100 units at $50.00. Ninety units are received. The vendor invoices 100 units at $52.00, with tolerances of 5% on quantity and 3% on price.

| Check | Calculation | Result |
| --- | --- | --- |
| Quantity | Invoiced 100 vs received 90 × 1.05 = 94.5 | Exceeds tolerance; blocked |
| Price | (52 − 50) / 50 = 4% vs 3% tolerance | Exceeds tolerance; blocked |
| Price variance amount | (52 − 50) × 100 | $200 |
| Quantity variance (units) | 100 − 90 | 10 units |
| Overbilled value if both paid | 100 × 52 − 90 × 50 = 5,200 − 4,500 | $700 |

An invoice blocked by the system should appear in the exception queue. A forensic question is who released the block and whether the release was supported.

#### Document Flow Integrity Expression

Let $D_1, D_2, \dots, D_k$ be the expected ordered chain of documents for a transaction. A flow is **complete and ordered** when every document exists and:

$$t(D_1) \le t(D_2) \le \dots \le t(D_k)$$

where $t(\cdot)$ is the relevant timestamp (creation or posting). Departures (an invoice dated before its PO, billing before delivery) are tested directly.

---

### Worked Examples

#### Example: P2P Flow and Reconciliation

**Example**

| Step | Document | Date | Amount | Accounting Entry |
| --- | --- | --- | --- | --- |
| 1 | PO-4501 for 200 units at $25 | Mar 01 | $5,000 | None (commitment) |
| 2 | Goods receipt of 200 units | Mar 10 | $5,000 | Dr Inventory 5,000 / Cr GR/IR 5,000 |
| 3 | Vendor invoice INV-77 | Mar 14 | $5,000 | Dr GR/IR 5,000 / Cr AP 5,000 |
| 4 | Payment | Apr 13 | $5,000 | Dr AP 5,000 / Cr Cash 5,000 |

If the payment terms are "2/10 net 30" and the entity pays on day 30, the entity forgoes the discount. The annualized cost of forgoing a cash discount is approximated by:

$$Cost = \frac{d}{1 - d} \times \frac{365}{N - D}$$

with $d = 0.02$, $N = 30$, $D = 10$:

$$Cost = \frac{0.02}{0.98} \times \frac{365}{20} \approx 0.3724$$

An unusually frequent pattern of forgone discounts or of early payment against terms may deserve review. Early payment without a discount can indicate improper acceleration of cash to a favored vendor.

**Output (GR/IR clearing check)**

| Account | Debits | Credits | Balance |
| --- | --- | --- | --- |
| GR/IR clearing | 5,000 (invoice) | 5,000 (receipt) | $0 |

A persistent balance in GR/IR indicates goods received not invoiced (a potential unrecorded liability) or invoices posted without receipts.

#### Example: O2C Flow and Revenue Timing

**Example**

| Step | Document | Date | Amount | Accounting Entry |
| --- | --- | --- | --- | --- |
| 1 | Sales order SO-9001 for 500 units at $40 | Dec 20 | $20,000 | None |
| 2 | Delivery | Jan 03 | Cost $12,000 | Dr COGS 12,000 / Cr Inventory 12,000 |
| 3 | Billing INV-310 | Jan 03 | $20,000 | Dr AR 20,000 / Cr Revenue 20,000 |
| 4 | Receipt | Feb 02 | $20,000 | Dr Cash 20,000 / Cr AR 20,000 |

If the entity's fiscal year ends December 31 and billing was dated December 28 although goods issue occurred on January 3, then revenue of $20,000 and gross margin of $8,000 were recognized one period early:

$$Gross\ Margin = 20{,}000 - 12{,}000 = 8{,}000$$

The pattern "billing date earlier than actual goods issue date" near fiscal year-end is a core cut-off test. Legitimate exceptions exist (for example, bill-and-hold arrangements that meet ASC 606 criteria, or services billed in advance), so the contract terms must be examined.

#### Example: Fictitious Vendor Billing Scheme (P2P)

**Example**

| Date | Event | Control Gap |
| --- | --- | --- |
| Mar 03 | A procurement clerk creates vendor V-88017 with a PO box address and no tax ID | No independent approval of vendor creation |
| Mar 05 | The same clerk creates PO-7712 for $9,800, below the $10,000 release threshold | Same user creates vendor and PO |
| Mar 08 | The clerk posts a goods receipt for services | Receiving not independent of purchasing |
| Mar 12 | Invoice posted; three-way match passes because the clerk created both receipt and PO | Match depends on trustworthy upstream documents |
| Mar 28 | Payment issued to a bank account later found to belong to an employee relative | Payment run does not flag new vendors |

A three-way match is only as reliable as the independence of the people creating its documents. This pattern repeated six times totals $6 \times 9{,}800 = 58{,}800$. The detection path combines vendor master tests, segregation-of-duties tests (same user across PO, receipt and invoice) and threshold clustering.

#### Example: Lapping (O2C)

**Example**

An employee who both receives customer payments and applies cash steals a $5,000 payment from Customer A on Day 1. To prevent Customer A's account from showing as overdue, the employee applies a later $5,000 payment from Customer B to Customer A's invoice on Day 20, then a payment from Customer C to Customer B's invoice on Day 40, and so on.

| Day | Receipt From | Applied To | Effect |
| --- | --- | --- | --- |
| 1 | Customer A ($5,000) | Not deposited; diverted | Customer A's invoice appears open |
| 20 | Customer B ($5,000) | Customer A's invoice | Customer B's invoice appears open |
| 40 | Customer C ($5,000) | Customer B's invoice | Customer C's invoice appears open |

The detection signals are payer-to-applied-customer mismatches (the payer account on the receipt differs from the customer on the invoice it clears), an increasing lag between receipt date and application date, and customer complaints about statements. The scheme must keep growing or be repaid, which is why it tends to be discovered when the employee is absent for an extended period.

---

### Internal Controls

#### Segregation of Duties Across the Cycles

An "X" marks a combination that one person should not hold.

**Procure to Pay**

| Function | Maintain Vendor Master | Create or Approve PO | Receive Goods | Enter or Approve Invoice | Release Payment |
| --- | --- | --- | --- | --- | --- |
| Maintain vendor master | n/a | X | X | X | X |
| Create or approve PO | X | n/a | X | X | X |
| Receive goods | X | X | n/a | X | X |
| Enter or approve invoice | X | X | X | n/a | X |
| Release payment | X | X | X | X | n/a |

**Order to Cash**

| Function | Maintain Customer Master and Credit | Enter Sales Order | Ship Goods | Bill | Handle Cash | Apply Cash and Approve Credit Memos |
| --- | --- | --- | --- | --- | --- | --- |
| Maintain customer master and credit | n/a | X |  |  | X | X |
| Enter sales order | X | n/a | X | X | X | X |
| Ship goods |  | X | n/a | X |  |  |
| Bill |  | X | X | n/a | X | X |
| Handle cash | X | X |  | X | n/a | X |
| Apply cash and approve credit memos | X | X |  | X | X | n/a |

#### Control Framework

| Control Objective | Typical Preventive Controls | Typical Detective Controls |
| --- | --- | --- |
| Authorized purchasing | Release strategy by value; approved vendor list | PO-after-invoice report; review of PO changes |
| Valid receipt | Receiving independent of purchasing; receipt quantity checks | Receipt-to-invoice timing analysis; physical verification |
| Accurate invoice processing | Three-way match; tolerance limits; duplicate-invoice check at entry | Fuzzy duplicate analysis; price variance review |
| Authorized disbursement | Independent payment approval; payment run controls; positive pay | Payment-to-master bank account comparison; manual payment reports |
| Valid revenue | Billing only against delivery or contract milestone; credit checks | Cut-off testing; manual revenue journal review; customer confirmations |
| Complete and accurate cash application | Separation of cash receipt and application; lockbox | Receipt-to-deposit lag analysis; payer-versus-applied-customer comparison |
| Controlled credit memos and write-offs | Reason codes; independent approval | Credit memo concentration by user and customer; write-off review |
| Master data integrity | Four-eyes creation; call-back verification for bank changes | Change-log review of sensitive fields |
| Audit trail | Change logging on PO, price, terms, bank and credit fields | Log completeness and integrity checks |

**Business email compromise and vendor impersonation.** An outside party posing as a vendor requests a change of bank details, causing legitimate payments to be redirected. Preventive control is call-back verification using independently sourced contact data. The detection pattern (a bank change followed shortly by a payment) is the same as for internal fraud.

---

### Forensic Analysis of P2P and O2C Data

#### Why These Cycles Are Fraud Focus Points

In the ACFE occupational fraud classification, billing schemes, check and payment tampering, payroll and expense schemes, skimming and cash larceny are asset misappropriation categories that run through the P2P and O2C cycles. Financial statement schemes such as fictitious revenue, premature revenue recognition and concealed liabilities depend on O2C and P2P documents or on bypassing them. These schemes leave footprints in document flow gaps, timing inconsistencies, master data attributes and accounting entries.

#### Step 1: Obtain and Validate the Populations

1. **Scope and extract.** Identify every table in the document chain (requisition through payment, and order through receipt), plus master data, change logs and the GL. Record the extraction query, date, user and a hash of each file (for example, `sha256sum po_header.csv`). Work on read-only copies.
2. **Reconcile completeness.** Invoice and payment totals from the extracted tables must agree to the AP and AR subledger and to the GL control accounts for the period.
3. **Check referential integrity.** Count orphan lines, documents with null user or date fields, and documents whose status contradicts their children (a "closed" PO with open receipts).
4. **Understand semantics.** Which date is document date, posting date and entry date; how cancellations and reversals are represented; how credit memos are signed; whether service entries replace goods receipts.
5. **Identify special populations.** One-time vendors or customers (payee data held on the document), blanket POs, intercompany documents, consignment, migration batches and interface-created documents.

#### Step 2: Document Flow and Three-Way Match Tests (SQL)

**Invoices with a PO reference but no goods receipt (two-way or no-receipt processing):**

```sql
SELECT i.invoice_id, i.vendor_id, i.invoice_number, i.gross_amount, i.entered_by
FROM ap_invoice i
WHERE i.po_id IS NOT NULL
  AND i.status <> 'CANCELLED'
  AND NOT EXISTS (SELECT 1 FROM goods_receipt g WHERE g.po_id = i.po_id);
```

**Invoices with no PO reference (non-PO spend), summarized by vendor:**

```sql
SELECT vendor_id, COUNT(*) AS invoice_count, SUM(gross_amount) AS total_amount
FROM ap_invoice
WHERE po_id IS NULL AND status <> 'CANCELLED'
GROUP BY vendor_id
ORDER BY total_amount DESC;
```

**After-the-fact POs (PO dated after the invoice date):**

```sql
SELECT i.invoice_id, i.invoice_date, p.po_number, p.po_date, p.created_by
FROM ap_invoice i
JOIN po_header p ON p.po_id = i.po_id
WHERE p.po_date > i.invoice_date;
```

**Invoiced quantity exceeding received quantity per PO line (aggregate each side first to avoid join multiplication):**

```sql
WITH rec AS (
    SELECT po_id, po_line_no, SUM(received_qty) AS received_qty
    FROM goods_receipt GROUP BY po_id, po_line_no
),
inv AS (
    SELECT l.po_id, l.po_line_no,
           SUM(l.invoiced_qty) AS invoiced_qty,
           MAX(l.unit_price)   AS max_invoice_price
    FROM ap_invoice_line l
    JOIN ap_invoice i ON i.invoice_id = l.invoice_id AND i.status <> 'CANCELLED'
    WHERE l.po_id IS NOT NULL
    GROUP BY l.po_id, l.po_line_no
)
SELECT inv.po_id, inv.po_line_no, pl.ordered_qty, rec.received_qty,
       inv.invoiced_qty, pl.unit_price AS po_price, inv.max_invoice_price
FROM inv
JOIN po_line pl ON pl.po_id = inv.po_id AND pl.line_no = inv.po_line_no
LEFT JOIN rec   ON rec.po_id = inv.po_id AND rec.po_line_no = inv.po_line_no
WHERE inv.invoiced_qty > COALESCE(rec.received_qty, 0)
   OR inv.max_invoice_price > pl.unit_price * 1.03;
```

**Same user creates the PO and records the receipt:**

```sql
SELECT p.po_number, p.created_by, g.gr_id, g.receipt_date
FROM po_header p
JOIN goods_receipt g ON g.po_id = p.po_id
WHERE g.received_by = p.created_by;
```

**Segregation of duties across PO, receipt and invoice for the same transaction:**

```sql
SELECT p.po_number, p.created_by AS po_user, g.received_by, i.entered_by
FROM po_header p
JOIN goods_receipt g ON g.po_id = p.po_id
JOIN ap_invoice   i ON i.po_id = p.po_id
WHERE p.created_by = g.received_by
   OR p.created_by = i.entered_by
   OR g.received_by = i.entered_by;
```

**Invoice entered before the goods receipt date:**

```sql
SELECT i.invoice_id, CAST(i.entry_ts AS DATE) AS invoice_entry_date,
       MIN(g.receipt_date) AS first_receipt_date
FROM ap_invoice i
JOIN goods_receipt g ON g.po_id = i.po_id
GROUP BY i.invoice_id, CAST(i.entry_ts AS DATE)
HAVING CAST(i.entry_ts AS DATE) < MIN(g.receipt_date);
```

#### Step 3: Payment and Vendor Tests (SQL)

**Duplicate invoices (same vendor, normalized number, amount):**

```sql
SELECT vendor_id,
       REGEXP_REPLACE(UPPER(invoice_number), '[^A-Z0-9]', '', 'g') AS invoice_norm,
       gross_amount,
       COUNT(*)              AS occurrences,
       ARRAY_AGG(invoice_id) AS invoice_ids
FROM ap_invoice
WHERE status <> 'CANCELLED'
GROUP BY vendor_id, invoice_norm, gross_amount
HAVING COUNT(*) > 1;
```

Variants include the same vendor, amount and date with a different invoice number, and the same invoice number with a slightly altered amount.

**Same-day split invoices below an approval limit (example limit of $10,000):**

```sql
SELECT vendor_id, invoice_date,
       COUNT(*) AS invoice_count, SUM(gross_amount) AS total_amount
FROM ap_invoice
WHERE gross_amount < 10000 AND status <> 'CANCELLED'
GROUP BY vendor_id, invoice_date
HAVING COUNT(*) >= 2 AND SUM(gross_amount) >= 10000;
```

**Payment to a bank account different from the vendor master (assumes a `vendor_bank` table with `vendor_id` and `account_number`):**

```sql
SELECT p.payment_id, p.vendor_id, p.bank_account_paid, p.amount, p.payment_date
FROM ap_payment p
WHERE p.bank_account_paid IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM vendor_bank vb
                   WHERE vb.vendor_id = p.vendor_id
                     AND vb.account_number = p.bank_account_paid);
```

**Manual or wire payments outside the payment run:**

```sql
SELECT payment_id, vendor_id, amount, payment_date, method, released_by
FROM ap_payment
WHERE method IN ('MANUAL','WIRE')
ORDER BY amount DESC;
```

**Vendors with debit balances (payments exceed invoices):**

```sql
WITH inv AS (
    SELECT vendor_id, SUM(gross_amount) AS invoiced
    FROM ap_invoice WHERE status <> 'CANCELLED' GROUP BY vendor_id
),
pay AS (
    SELECT vendor_id, SUM(amount) AS paid FROM ap_payment GROUP BY vendor_id
)
SELECT COALESCE(inv.vendor_id, pay.vendor_id) AS vendor_id,
       COALESCE(inv.invoiced, 0) AS invoiced,
       COALESCE(pay.paid, 0)     AS paid,
       COALESCE(pay.paid, 0) - COALESCE(inv.invoiced, 0) AS debit_balance
FROM inv FULL OUTER JOIN pay ON pay.vendor_id = inv.vendor_id
WHERE COALESCE(pay.paid, 0) > COALESCE(inv.invoiced, 0);
```

**Vendor concentration (top vendors by spend share):**

```sql
SELECT vendor_id, SUM(gross_amount) AS spend,
       ROUND(100.0 * SUM(gross_amount) / SUM(SUM(gross_amount)) OVER (), 2) AS pct_of_total
FROM ap_invoice
WHERE status <> 'CANCELLED'
GROUP BY vendor_id
ORDER BY spend DESC
LIMIT 20;
```

#### Step 4: O2C Tests (SQL)

**Billing without a delivery (for goods-based billing):**

```sql
SELECT a.ar_invoice_id, a.customer_id, a.billing_date, a.amount, a.source, a.entered_by
FROM ar_invoice a
WHERE a.reversed_by_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM delivery d WHERE d.so_id = a.so_id);
```

**Billing dated before the goods issue date (cut-off):**

```sql
SELECT a.ar_invoice_id, a.billing_date, MIN(d.goods_issue_date) AS first_goods_issue
FROM ar_invoice a
JOIN delivery d ON d.so_id = a.so_id
WHERE a.reversed_by_id IS NULL
GROUP BY a.ar_invoice_id, a.billing_date
HAVING a.billing_date < MIN(d.goods_issue_date);
```

**Manual billing documents in the last five days of a period (assumes a fiscal period end of December 31, 2025 for illustration):**

```sql
SELECT ar_invoice_id, customer_id, billing_date, amount, entered_by
FROM ar_invoice
WHERE source = 'MANUAL'
  AND billing_date BETWEEN DATE '2025-12-27' AND DATE '2025-12-31';
```

**Period-end invoices reversed or credited shortly after the period:**

```sql
SELECT a.ar_invoice_id, a.billing_date, a.amount, c.memo_date, c.reason_code, c.created_by
FROM ar_invoice a
JOIN ar_credit_memo c ON c.ar_invoice_id = a.ar_invoice_id
WHERE a.billing_date BETWEEN DATE '2025-12-20' AND DATE '2025-12-31'
  AND c.memo_date BETWEEN DATE '2026-01-01' AND DATE '2026-01-31';
```

**Lapping indicators: receipts applied to invoices of customers other than the payer:**

```sql
SELECT r.receipt_id, r.customer_id AS payer_customer,
       ai.customer_id AS applied_to_customer,
       a.applied_amount, a.applied_date, r.receipt_date,
       a.applied_date - r.receipt_date AS lag_days, r.applied_by
FROM ar_receipt r
JOIN ar_receipt_application a ON a.receipt_id = r.receipt_id
JOIN ar_invoice ai            ON ai.ar_invoice_id = a.ar_invoice_id
WHERE r.customer_id <> ai.customer_id;
```

**Receipt-to-deposit and receipt-to-application lag by user:**

```sql
SELECT r.applied_by,
       AVG(r.deposit_date - r.receipt_date)                 AS avg_deposit_lag_days,
       MAX(r.deposit_date - r.receipt_date)                 AS max_deposit_lag_days,
       COUNT(*)                                             AS receipts
FROM ar_receipt r
WHERE r.deposit_date IS NOT NULL
GROUP BY r.applied_by
ORDER BY avg_deposit_lag_days DESC;
```

**Customers with credit balances (unapplied or overpaid):**

```sql
WITH bill AS (
    SELECT customer_id, SUM(amount) AS billed
    FROM ar_invoice WHERE reversed_by_id IS NULL GROUP BY customer_id
),
cred AS (
    SELECT customer_id, SUM(amount) AS credits FROM ar_credit_memo GROUP BY customer_id
),
rec AS (
    SELECT customer_id, SUM(amount) AS received FROM ar_receipt GROUP BY customer_id
)
SELECT COALESCE(b.customer_id, r.customer_id) AS customer_id,
       COALESCE(b.billed, 0) - COALESCE(c.credits, 0) - COALESCE(r.received, 0) AS net_balance
FROM bill b
FULL OUTER JOIN rec r  ON r.customer_id = b.customer_id
LEFT JOIN cred c       ON c.customer_id = COALESCE(b.customer_id, r.customer_id)
WHERE COALESCE(b.billed, 0) - COALESCE(c.credits, 0) - COALESCE(r.received, 0) < 0;
```

**Credit memo concentration by creator and customer:**

```sql
SELECT created_by, customer_id, COUNT(*) AS memo_count, SUM(amount) AS total_credits
FROM ar_credit_memo
GROUP BY created_by, customer_id
HAVING COUNT(*) >= 5
ORDER BY total_credits DESC;
```

**Large discounts at order entry:**

```sql
SELECT h.so_id, h.created_by, l.line_no, l.discount_pct,
       l.ordered_qty * l.unit_price AS list_value
FROM so_header h
JOIN so_line l ON l.so_id = h.so_id
WHERE l.discount_pct >= 25
ORDER BY l.discount_pct DESC;
```

#### Step 5: Analytics and Ratios

Ratios derived from the cycles show where to look. They do not prove misstatement.

$$DSO = \frac{AR_{average}}{Revenue} \times Days \qquad DPO = \frac{AP_{average}}{COGS} \times Days$$



$$Allowance = \sum_{b} Balance_b \times Rate_b$$

where $b$ indexes the aging buckets.

| Analytic | What a Shift May Indicate |
| --- | --- |
| DSO rising faster than sales | Fictitious or premature revenue; collectability problems; delayed write-offs |
| Revenue concentration in the last days of the quarter | Cut-off manipulation or channel stuffing |
| Returns and credit memos rising immediately after period-end | Reversal of premature revenue |
| DPO falling sharply, or invoices processed in bursts at period-end | Cut-off manipulation, unrecorded liabilities |
| Rising GR/IR balance | Receipts not invoiced, unrecorded liabilities |
| Unit price dispersion for the same item across vendors or customers | Overpricing, kickbacks, unauthorized discounts |
| Vendor concentration | Dependence on a single, possibly related, supplier |

A time-ordered view of the share of annual invoicing by week can expose back-loading. Prices can be examined with a z-score within item:

$$z = \frac{P_{observed} - \mu_{item}}{\sigma_{item}}$$

where $\mu_{item}$ and $\sigma_{item}$ are the mean and standard deviation of unit price for the item. Values with large absolute $z$ are candidates for review, subject to quantity breaks and contract terms.

#### Step 6: Python Workflow for Cross-Document Tests

```python
import numpy as np
import pandas as pd

inv = pd.read_csv("ap_invoice.csv", parse_dates=["invoice_date", "entry_ts", "posting_date"])
po  = pd.read_csv("po_header.csv",  parse_dates=["po_date"])
gr  = pd.read_csv("goods_receipt.csv", parse_dates=["receipt_date"])
pay = pd.read_csv("ap_payment.csv", parse_dates=["payment_date"])

# Aggregate each side before joining to avoid row multiplication
first_gr = gr.groupby("po_id", as_index=False)["receipt_date"].min().rename(
    columns={"receipt_date": "first_receipt"})
paid = pay.groupby("invoice_id", as_index=False)["amount"].sum().rename(
    columns={"amount": "paid_amount"})

df = (inv.merge(po[["po_id", "po_date", "created_by"]], on="po_id", how="left")
         .merge(first_gr, on="po_id", how="left")
         .merge(paid, on="invoice_id", how="left"))

df["entry_date"] = df["entry_ts"].dt.normalize()

# Flags
df["f_no_po"]            = df["po_id"].isna()
df["f_po_after_invoice"] = df["po_date"].notna() & (df["po_date"] > df["invoice_date"])
df["f_no_receipt"]       = df["po_id"].notna() & df["first_receipt"].isna()
df["f_inv_before_gr"]    = df["first_receipt"].notna() & (df["entry_date"] < df["first_receipt"])
df["f_same_user"]        = df["po_id"].notna() & (df["created_by"] == df["entered_by"])
df["f_overpaid"]         = df["paid_amount"].fillna(0) > df["gross_amount"]
df["f_just_below_limit"] = df["gross_amount"].between(9_500, 9_999.99)   # example limit of 10,000
df["f_weekend_entry"]    = df["entry_ts"].dt.dayofweek >= 5

weights = {"f_no_po": 1, "f_po_after_invoice": 2, "f_no_receipt": 2, "f_inv_before_gr": 2,
           "f_same_user": 3, "f_overpaid": 3, "f_just_below_limit": 1, "f_weekend_entry": 1}
df["risk_score"] = sum(df[c].astype(int) * w for c, w in weights.items())

# Price outliers within item using a robust z-score (requires an invoice-line file)
lines = pd.read_csv("ap_invoice_line.csv")
med = lines.groupby("item_code")["unit_price"].transform("median")
mad = lines.groupby("item_code")["unit_price"].transform(
    lambda s: np.median(np.abs(s - np.median(s))))
lines["robust_z"] = 0.6745 * (lines["unit_price"] - med) / mad.replace(0, np.nan)
price_outliers = lines[lines["robust_z"].abs() > 3.5]

print(df.sort_values("risk_score", ascending=False)
        .loc[:, ["invoice_id", "vendor_id", "gross_amount", "risk_score"]].head(25))
print(price_outliers.head(25))
```

The composite score takes the form

$$R_j = \sum_{k} w_k \, f_{jk}, \quad f_{jk} \in \{0, 1\}$$

and its weights are professional-judgment parameters that should be calibrated to the entity's risk profile and documented. The robust z-score $z_{robust} = 0.6745 \cdot (x - \text{median}) / \text{MAD}$ is a common outlier measure that resists distortion by the very outliers being sought; the 3.5 cutoff is a conventional rule of thumb [Inference: appropriate cutoffs vary by dataset].

**Output (illustrative console result)**

```plaintext
 invoice_id  vendor_id  gross_amount  risk_score
      90412      88017        9800.0           9
      90418      88017        9800.0           9
      88231      40115       12450.5           6
      ...
```

In this hypothetical output the leading rows share a vendor and a sub-threshold amount, which would direct review toward that vendor's creation record, bank account and approver pattern.

#### Step 7: Recognizing Common Schemes

| Scheme | Data Footprint | Detection Approach |
| --- | --- | --- |
| Shell company billing | New vendor with minimal identifying data; creator also enters or approves invoices; round or sub-threshold amounts; no goods receipt | Vendor master tests, SoD tests, threshold clustering, vendor-to-employee matching |
| Kickbacks and bid rigging | Price above market or contract; single-source awards; consistent vendor selection by one buyer; split purchases | Price dispersion analysis, vendor concentration by buyer, PO split detection |
| Duplicate or altered-invoice payment | Same invoice paid twice with a modified number or amount | Fuzzy duplicate tests, payment-to-invoice reconciliation |
| Payment redirection | Bank account change then payment; payment account differs from master | Change-log analysis, payment-versus-master bank comparison |
| Unrecorded liabilities | Receipts without invoices (rising GR/IR); invoices dated after period-end for prior-period services | Search for unrecorded liabilities, subsequent disbursement testing |
| Fictitious or premature revenue | Manual billing near period-end, billing before goods issue, credit memos or returns after period-end | Cut-off tests, manual billing review, subsequent credit memo analysis, confirmations |
| Channel stuffing | Spike in shipments to distributors near period-end, followed by returns | Shipment timing analysis, returns after period-end, terms side-agreement review |
| Credit memo abuse | Credit memos approved by the preparer, concentrated on a customer or user, tied to cash diversion | Credit memo concentration and approval tests |
| Lapping and skimming | Payer-to-applied-customer mismatches, growing receipt-to-application lag, unrecorded sales | Application analysis, deposit lag, statement confirmations |
| Fictitious customers | Customer with no credit history, address matching an employee, orders just under credit limits | Customer master tests, credit limit change log, confirmation |

**Historical illustration.** Premature and fictitious revenue recognition has appeared in many public enforcement actions, in which shipments or billings were recorded in the wrong period or without shipment. The practical lesson is to examine the document chain behind period-end revenue rather than the summary balance alone. Consult primary regulatory records for specific case details.

#### Step 8: Investigating a Flagged Transaction

1. Obtain the full document chain (requisition through payment, or order through receipt) with headers, lines, status history, attachments and the audit-log record of every create, change and approval.
2. Establish the user, timestamp and workstation or session for each document, and look for the same user across steps that should be independent.
3. Trace to external evidence: contract, signed receipt or proof of delivery, carrier records, bank statements, customer or vendor confirmations.
4. Verify existence of the counterparty independently: registry, tax authority records, physical address, telephone confirmation using independently sourced contact data.
5. Compare counterparty attributes (address, phone, tax ID, bank account, email domain) against employees, officers and other vendors and customers.
6. Trace payments through the bank statement to the beneficiary account and identify the account holder.
7. Quantify exposure (total invoiced, total paid, period and accounts affected, effect on each financial statement line).
8. Preserve evidence under a documented chain of custody and consider legal and privacy constraints before interviews or further collection.

#### Limitations and False Positives

- Emergency purchases, blanket orders, framework contracts and service procurement legitimately generate invoices without receipts or POs.
- Small entities may have limited staff, so same-user activity across steps may reflect resource constraints with compensating controls elsewhere.
- Repeated identical invoices are normal for rent, retainers and subscriptions.
- Bill-and-hold, consignment, multiple-element arrangements and services billed in advance can produce billing that does not match delivery timing.
- Period-end spikes can result from legitimate seasonality, sales incentives or quarter-end customer buying patterns.
- Fuzzy and exact matching produce false positives for similarly named but distinct counterparties.
- Missing or incomplete change logs can hide manipulation. The absence of a log entry is not evidence that no change occurred.
- Analytic output supports professional judgment and requires corroboration with independent evidence.

---

### Common Pitfalls and Edge Cases

- **Header versus line level.** Amounts, quantities and prices live on lines. Joining headers to multiple lines multiplies rows, so aggregate each side before joining.
- **Partial deliveries and partial invoices.** One PO line can have several receipts and several invoices. Compare cumulative quantities, not single documents.
- **Credit memos and cancellations.** Reversed documents appear twice (original and reversal) and credit memos may be stored with positive or negative signs. Confirm sign conventions before aggregating.
- **Multi-currency documents.** Documents carry transaction and local currency amounts. Mixing the two in one analysis distorts totals, thresholds and Benford tests.
- **Service procurement.** Services often use service entry sheets or no receipt at all, so no-receipt tests will flag them. Classify by purchasing document type.
- **One-time vendors and customers.** Payee or customer details held on the document rather than in master data escape ordinary master data analytics and need separate extraction.
- **Document dates.** Document date, posting date and entry date serve different purposes. Cut-off and back-dating tests need all three.
- **Document chain breaks by design.** Intercompany orders, consignment, third-party drop shipments, returns and subscription billing do not follow the standard chain.
- **Status fields versus history.** Current status can hide earlier states. Rely on change documents or history tables for the sequence of events.
- **Archiving and migration.** Older documents may be archived off live tables, and data conversion creates bulk documents that resemble anomalies. Confirm retention structure and identify migration batches.
- **Interface-created documents.** Documents created by EDI, e-commerce, procurement portals and e-invoicing channels carry interface IDs rather than individual users, so attribution needs interface and job context.
- **Subledger and GL cut-off.** The subledger and GL can have different open periods, so reconciliations require the same cut-off date.

---

**Conclusion**

Procure to Pay and Order to Cash are chains of linked documents that connect operational events to accounting entries. In both cycles, integrity depends on four things working together: clean master data (vendors, customers, items, prices, credit limits), independent execution of each step (requesting, ordering, receiving, invoicing, paying, shipping, billing, applying cash), system matching and tolerance controls, and reconciliation of subledgers to the general ledger. For the forensic accountant, the document chain defines both what normal looks like and where abnormal activity concentrates: missing or out-of-order documents, same-user activity across incompatible steps, new or changed counterparties followed by payments, period-end billing and reversals, and receipts that do not match the customer they clear. Reliable conclusions require validating the completeness of the extracted data first, then applying targeted tests, then corroborating flagged transactions with independent external evidence.

**Related Topics**

- Vendor master data fraud and shell company detection
- Procurement fraud: kickbacks, bid rigging and split purchasing analytics
- Duplicate payment detection and recovery auditing
- Revenue recognition (ASC 606, IFRS 15) and cut-off testing
- Channel stuffing, bill-and-hold and side-agreement analysis
- Lapping, skimming and cash application analytics
- Credit management, allowance for credit losses (ASC 326, IFRS 9) and aging analysis
- Segregation of duties analysis and access-conflict matrices in ERP systems
- Subledgers and control account reconciliation
- ERP change-log (change document) analysis
- Business email compromise and payment fraud controls
- Data extraction, chain of custody and evidence preservation for digital forensics