## Accounts Payable


### Overview

Accounts Payable (AP) is the subledger responsible for recording and settling an organization's obligations to vendors, forming the financial execution endpoint of the procurement cycle that MRP initiates. Every purchase requisition MRP generates, once converted through a purchase order and fulfilled by a goods receipt, ultimately produces a vendor invoice that AP must verify, post, and pay. AP is thus the module where the physical/logistics side of MRP-driven procurement (quantities, dates, receipts) and the financial side (amounts, terms, payment) converge and are reconciled.

### The Procure-to-Pay Cycle and AP's Position Within It

```mermaid
flowchart TD
    A[MRP: Net Requirement Identified] --> B[Purchase Requisition]
    B --> C[Purchase Order]
    C --> D[Goods Receipt]
    D --> E[Vendor Invoice Received]
    E --> F[Invoice Verification /<br/>Three-Way Match]
    F --> G{Match Successful?}
    G -->|Yes| H[Invoice Posted to<br/>Accounts Payable]
    G -->|No| I[Invoice Blocked:<br/>Price/Quantity Variance]
    H --> J[Payment Run]
    J --> K[Vendor Paid]
    I --> L[Manual Review and<br/>Resolution]
    L --> F
```

### Three-Way Match: The Core AP Control

The **three-way match** is the foundational control process in AP, comparing three independently created documents to verify that an invoice should be paid, and it directly reflects the accuracy of MRP-driven procurement decisions all the way through to payment.

| Document | Origin | What It Confirms |
| --- | --- | --- |
| Purchase Order | Converted from MRP-generated purchase requisition | Agreed price, quantity, and delivery terms |
| Goods Receipt | Posted upon physical/logical receipt of material | Actual quantity received, matched against the PO |
| Vendor Invoice | Received from the vendor | Amount the vendor is billing, matched against both PO price and GR quantity |

$$MatchTolerance: \; |Invoice_{price} - PO_{price}| \leq Tolerance_{price} \; \text{AND} \; |Invoice_{qty} - GR_{qty}| \leq Tolerance_{qty}$$

**Key Points**

- Because the purchase order price and quantity trace back to an MRP-generated requisition, a three-way match failure is often the first point at which a downstream user (AP clerk) surfaces an upstream data quality issue — an incorrect info record price or an inaccurate MRP-driven order quantity — even though AP itself has no direct role in the planning calculation.
- Tolerance groups (configurable percentage or absolute-value thresholds for acceptable price and quantity variance) determine whether a mismatch blocks the invoice automatically or is auto-approved within an acceptable range; overly tight tolerances create excessive manual review workload, while overly loose tolerances risk systematically overpaying vendors.
- A blocked invoice does not retroactively affect MRP's already-completed netting calculation for that purchase order — the material has typically already been received and is available for consumption — but it does create a financial exposure (an unresolved AP block) that must be managed independently of the operational planning cycle.

### Invoice Verification Process

```mermaid
flowchart LR
    A[Invoice Received] --> B{Reference PO<br/>Available?}
    B -->|Yes| C[PO-Based Invoice Verification]
    B -->|No| D[Non-PO Invoice:<br/>Manual Coding Required]
    C --> E[System Proposes Quantity<br/>and Value from GR/PO]
    E --> F{Variance Within<br/>Tolerance?}
    F -->|Yes| G[Auto-Post to AP]
    F -->|No| H[Blocked for Payment]
    H --> I[Release After<br/>Manual Review]
```

| Invoice Type | Characteristic | AP Processing Path |
| --- | --- | --- |
| PO-Based Invoice | References a purchase order (the common case for MRP-driven procurement) | System pre-populates expected quantity/price from the PO and goods receipt, minimizing manual data entry |
| Non-PO Invoice | No purchase order reference (e.g., utility bills, one-off services) | Requires manual GL account and cost object coding; not connected to MRP-driven procurement flows |
| Evaluated Receipt Settlement (ERS) | Self-billing arrangement where the buyer generates the settlement based on the goods receipt, without waiting for a vendor invoice | Fully automates the AP posting step for high-trust, high-volume vendor relationships, common for recurring MRP-driven procurement of standard components |

**Key Points**

- Evaluated Receipt Settlement (ERS) is particularly relevant to MRP-driven procurement because it eliminates invoice-matching delay entirely for materials with stable, pre-agreed pricing — the goods receipt itself becomes the trigger for AP posting and payment scheduling, closing the loop between MRP's scheduled receipt and financial settlement without waiting on vendor invoice timing.
- PO-based invoice verification's reliance on an accurate goods receipt quantity means that receiving process discipline (posting GR promptly and accurately) directly affects AP's ability to auto-match invoices, linking warehouse execution quality to financial process efficiency.

### GR/IR Clearing Account: The AP-Logistics Reconciliation Bridge

As introduced in the general ledger discussion, the **Goods Receipt/Invoice Receipt (GR/IR) clearing account** is the temporary holding account bridging the timing gap between a goods receipt (a logistics posting) and the corresponding invoice (an AP posting).

```mermaid
flowchart TD
    A[Goods Receipt Posted] --> B[Dr Inventory<br/>Cr GR/IR Clearing]
    C[Invoice Posted] --> D[Dr GR/IR Clearing<br/>Cr Accounts Payable]
    B --> E{GR/IR Balance}
    D --> E
    E -->|Zero| F[Fully Reconciled]
    E -->|Non-Zero| G[Open Item:<br/>GR without Invoice, or<br/>Invoice without GR]
```

**Key Points**

- A persistent non-zero GR/IR balance for a given purchase order line item indicates either goods received but not yet invoiced (a normal, temporary state for recently received MRP-driven orders) or an invoice posted without a matching goods receipt (which may indicate a receiving process gap or a duplicate/erroneous invoice).
- Aging analysis of open GR/IR items is a standard AP housekeeping process, and long-aged open items sourced from MRP-driven purchase orders often indicate either a vendor billing delay worth escalating or a goods receipt that was posted incorrectly and requires reversal.

### Payment Terms and Their Interaction with Procurement Lead Time Decisions

| Payment Term Element | Definition | Relevance |
| --- | --- | --- |
| Payment Terms Code | Defines due date calculation and available early-payment discount (e.g., "2/10 net 30": 2% discount if paid within 10 days, full amount due in 30 days) | Maintained on vendor master and/or purchase order; does not affect MRP's netting logic |
| Cash Discount | Percentage discount for early payment | A treasury/working-capital optimization lever, independent of material planning decisions |
| Payment Due Date | Calculated from invoice posting date and payment terms | Managed by AP's payment run scheduling, not by MRP |

$$DueDate = InvoicePostingDate + PaymentTermDays$$

**Key Points**

- Payment terms negotiated by purchasing (often as part of the same sourcing decision that establishes the vendor relationship MRP's source determination logic relies on) directly affect the organization's cash conversion cycle, even though the terms themselves have no bearing on MRP's quantity and timing calculations.
- Vendor selection criteria evaluated during source list maintenance (referenced in earlier quality and procurement discussions) frequently weigh payment terms alongside price and lead time — meaning a vendor chosen partly for favorable payment terms will still be planned by MRP using only its lead time and price master data, with the payment terms benefit realized purely in AP/treasury.

### Payment Processing

```mermaid
flowchart LR
    A[Open AP Items] --> B[Payment Proposal Run]
    B --> C{Due Date Reached<br/>or Discount Window Optimal?}
    C -->|Yes| D[Include in Payment Run]
    C -->|No| E[Defer to Later Run]
    D --> F[Payment Method:<br/>Wire, Check, ACH]
    F --> G[Payment Posted:<br/>Dr Accounts Payable<br/>Cr Bank]
```

| Payment Method | Characteristic |
| --- | --- |
| Electronic Funds Transfer (ACH/Wire) | Most common for B2B vendor payments; requires bank master data and often a payment file format specific to the receiving bank's country |
| Check | Declining but still used, particularly for smaller or non-electronic-capable vendors |
| Payment Card | Used for low-value, high-frequency purchases, often outside the formal MRP-driven procurement flow (e.g., maintenance MRO purchases) |

**Key Points**

- Payment run scheduling is optimized to balance early-payment discount capture against cash flow timing preferences, an entirely treasury-driven decision that operates on the population of open AP items regardless of whether they originated from MRP-driven or non-MRP procurement.
- Vendor master bank details and payment method configuration must be complete and accurate before a payment run can process a given vendor's invoices, making vendor master data quality (parallel to the material master data quality theme recurring throughout this curriculum) a prerequisite for smooth AP execution even when the underlying MRP-driven purchase order and goods receipt were processed without issue.

### Integrated Example

**Example**

A manufacturing plant's MRP run generates a purchase requisition for 5,000 units of a fastener component, converted to a purchase order at $0.42/unit with payment terms "2/10 net 30."

1. Goods receipt posts for 5,000 units upon delivery, debiting Raw Materials Inventory and crediting GR/IR Clearing for $2,100.
2. The vendor's invoice arrives three days later at $0.42/unit for 5,000 units — an exact match to the purchase order and goods receipt — so the three-way match passes automatically, and the invoice posts to Accounts Payable without manual intervention, debiting GR/IR Clearing (clearing it to zero) and crediting Accounts Payable for $2,100.
3. AP's payment proposal run identifies this invoice is eligible for the 2% early-payment discount if paid within 10 days of the invoice date, and treasury's cash position supports early payment, so the invoice is included in the next payment run, generating a payment of $2,058 (net of the $42 discount) via ACH.
4. Because the goods receipt quantity exactly matched both the purchase order and the invoice, no exception or block occurred at any stage — illustrating the ideal-case flow that three-way match tolerances and ERS arrangements aim to make the norm rather than the exception for high-volume, stable MRP-driven procurement relationships.

### Cross-Structure Integration Summary

| AP Element | Owning Process | MRP-Related Interaction |
| --- | --- | --- |
| Three-Way Match | Invoice Verification | Validates that MRP-driven purchase order price/quantity, goods receipt, and invoice are mutually consistent |
| GR/IR Clearing Account | GL / AP Reconciliation | Exposes timing and matching discrepancies in the MRP-driven procurement cycle |
| Evaluated Receipt Settlement (ERS) | AP Automation | Directly triggered by goods receipt for MRP-sourced materials, bypassing invoice-wait delay |
| Payment Terms | Vendor Master / Purchase Order | No effect on MRP netting; affects working capital and treasury optimization independently |
| Vendor Master Data Quality | Vendor Master | Prerequisite for smooth downstream execution of MRP-driven procurement through to payment |

[Inference] The specific terminology (three-way match, GR/IR clearing account, Evaluated Receipt Settlement, tolerance groups) follows conventions common to SAP ERP/S4HANA and general procure-to-pay industry practice as a widely referenced implementation pattern; other platforms (Oracle Cloud's "matching" and "pay on receipt," Microsoft Dynamics 365's "invoice matching") implement functionally equivalent controls under different terminology, while the underlying three-way verification principle is a standard financial control across ERP systems.

### Next Steps

- **Related Topics**:
  - Three-Way Match Tolerance Configuration and Exception Handling
  - Evaluated Receipt Settlement (ERS) Setup and Vendor Onboarding
  - Vendor Master Data Management and Bank Detail Maintenance
  - Cash Discount Optimization and Payment Run Scheduling
  - GR/IR Clearing Account Aging Analysis and Period-End Cleanup
  - Accounts Receivable and the Order-to-Cash Cycle