## Invoice Receipt and Three Way Match

### Overview

The three-way match is a procurement control that verifies alignment across three source documents before an invoice is approved for payment: the **Purchase Order (PO)**, the **Goods Receipt (GR)**, and the **Vendor Invoice**. This control prevents overpayment, duplicate payment, and payment for goods never received, forming the final validation gate in the Procure-to-Pay (P2P) cycle.

### Key Points

- The three documents compared are: PO (what was ordered — quantity, price, terms), GR (what was actually received — quantity, condition, date), and Invoice (what the vendor is billing for).
- A match is achieved when quantities and prices across all three documents fall within predefined tolerance thresholds.
- Discrepancies trigger a "block" or "hold" status on the invoice, routing it into an exception-handling workflow rather than blocking the entire AP process.
- Two-way match (PO + Invoice only) is a lighter-weight variant used for services or low-risk purchases where goods receipt confirmation is impractical or waived.
- Four-way match adds a **quality inspection/acceptance** document as a fourth checkpoint, common in regulated manufacturing or government procurement.

### Process Flow

```mermaid
flowchart TD
    A[Purchase Order Issued] --> B[Goods/Services Delivered]
    B --> C[Goods Receipt Recorded in ERP]
    D[Vendor Sends Invoice] --> E[Invoice Captured in AP System]
    E --> F{Three-Way Match Engine}
    A -.PO Data.-> F
    C -.GR Data.-> F
    E -.Invoice Data.-> F
    F -->|Match within Tolerance| G[Invoice Approved for Payment]
    F -->|Quantity Mismatch| H[Quantity Exception Queue]
    F -->|Price Mismatch| I[Price Exception Queue]
    F -->|Missing GR| J[Receipt Not Found Queue]
    H --> K[Buyer/Vendor Resolution]
    I --> K
    J --> K
    K -->|Resolved| F
    G --> L[Scheduled for Payment Run]
```

### Match Components in Detail

**PO Line Data**

- Item/material number, ordered quantity, unit price, currency, delivery terms (Incoterms), and PO line status (open, partially received, closed).

**Goods Receipt Data**

- Received quantity, receipt date, receiving location, quality status (accepted/rejected), and reference back to the originating PO line.
- In ERP systems, this typically posts an accounting entry: a debit to a GR/IR (Goods Received/Invoice Received) clearing account and a credit to inventory or expense, depending on whether the item is stocked or consumed directly.

**Invoice Data**

- Vendor-billed quantity, unit price, tax lines, invoice date, invoice number, and PO/line reference supplied by the vendor (or matched via OCR/data extraction if not supplied).

### Tolerance Configuration

Most ERP systems (SAP MM, Oracle Fusion Procurement, Microsoft Dynamics 365) allow tolerance keys to be configured per organization, vendor, or item category:

| Tolerance Type | Typical Setting | Effect |
| --- | --- | --- |
| Price variance (%) | 2–5% | Small overbilling auto-accepted |
| Price variance (absolute) | Fixed currency ceiling | Caps tolerance regardless of % |
| Quantity variance (%) | 5–10% | Accounts for shrinkage, partial shipments |
| Date tolerance | N days | Flags invoices received far outside expected delivery window |

Tolerances below the configured threshold post automatically; anything above routes to a blocked-invoice queue for manual review.

### Example

A PO is issued for 100 units at $10.00/unit ($1,000 total). The warehouse records a Goods Receipt for 98 units (partial short-shipment). The vendor invoice arrives billing for 100 units at $10.00/unit.

- **Quantity check**: Invoiced (100) vs. Received (98) → 2-unit variance.
- If the quantity tolerance is set at 5%, this variance (2%) is within tolerance and the invoice may auto-post for the full $1,000, or the system may adjust payable amount to the received quantity (98 × $10.00 = $980), depending on configuration — behavior here is [Inference: varies by ERP and dependent on whether the tolerance key controls auto-acceptance versus auto-adjustment to received quantity].
- **Price check**: Invoiced price ($10.00) matches PO price ($10.00) exactly → no variance.
- Result: invoice clears the match and is released to the payment run.

If instead the invoice billed $10.50/unit against a PO price of $10.00/unit (5% variance) and the configured price tolerance is 2%, the invoice would be blocked pending buyer or AP review, typically requiring a debit memo, PO price amendment, or vendor credit note to resolve.

### Common Exception Types

- **Quantity mismatch**: Invoice quantity exceeds received quantity (over-billing) or is less than received (under-billing).
- **Price mismatch**: Invoice unit price differs from PO unit price beyond tolerance.
- **Missing goods receipt**: Invoice arrives before goods receipt is posted — common cause of "GR/IR not found" blocks.
- **Duplicate invoice**: Same invoice number or matching amount/vendor/date combination already posted; most AP automation tools run duplicate-detection before the match engine executes.
- **Tax/currency mismatch**: Tax code or exchange rate applied differs from PO-configured values.
- **No PO reference**: Invoice lacks a PO number (common with non-PO or "maverick" spend), which typically routes to a separate non-PO approval workflow rather than the three-way match engine entirely.

### GR/IR Clearing Account Mechanics

The GR/IR account is a suspense/clearing account used specifically to bridge the timing gap between goods receipt posting and invoice posting:

$$\text{GR/IR Balance} = \sum(\text{Goods Received, not yet Invoiced}) - \sum(\text{Invoiced, not yet Received})$$

At period-end, an open GR/IR balance indicates either goods received awaiting vendor invoices, or invoices received for goods not yet logged as received — both are audit-relevant reconciling items and are typically reviewed during month-end close.

### System Implementation Notes

- **SAP MM/FI**: Three-way match is executed via `MIRO` (invoice verification transaction), referencing the PO number; blocked invoices appear with a payment block flag until resolved.
- **Oracle Fusion**: Match is configured through "Matching Options" on the PO schedule, with match approval levels (2-way, 3-way, 4-way) set per supplier or item.
- **AP Automation platforms** (e.g., Coupa, SAP Ariba, Tipalti): Often add OCR-based invoice capture plus AI-assisted line-item matching to reduce manual data entry before the match engine runs; matching accuracy at the OCR stage directly affects downstream exception volume [Inference: exception rates depend heavily on OCR/vendor data quality, which varies by implementation].

### Conclusion

The three-way match is the primary financial control preventing payment errors in procurement, balancing automation (via tolerance-based auto-matching) against manual oversight (via exception queues) to keep AP processing efficient without sacrificing accuracy. Its effectiveness depends heavily on upstream data quality — accurate PO line references, timely goods receipt posting, and vendor invoice accuracy — making it a natural point where P2P process breakdowns become visible.

### Related Topics

- Two-Way vs. Four-Way Match Configurations
- GR/IR Clearing Account Reconciliation
- Invoice Exception Handling and Dispute Resolution Workflows
- OCR and AI-Based Invoice Data Capture
- Payment Terms and Discount Capture (e.g., 2/10 Net 30)
- Non-PO Invoice Processing and Approval Routing
- Vendor Master Data Governance and Its Impact on Matching Accuracy
- Accruals and Period-End Close Impact of Open GR/IR Balances