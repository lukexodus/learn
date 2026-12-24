## Returns to Vendors and Credit Memos

### Overview

Returns to Vendors (RTV) and Credit Memos are the correction mechanisms in the Procure-to-Pay cycle that reverse or adjust a prior purchase transaction — whether due to damaged goods, quantity errors, quality rejection, or pricing disputes. RTV handles the physical/logistical reversal of goods movement, while the credit memo handles the corresponding financial reversal of the payable or receivable.

### Key Points

- A **Return to Vendor** reverses a goods receipt, sending physical inventory back to the supplier and creating a corresponding negative stock movement in the ERP.
- A **Credit Memo** is a financial document issued by the vendor (or requested by the buyer) that reduces the amount owed, correcting for returned goods, overbilling, or agreed price adjustments.
- RTV and credit memos can occur independently: goods may be returned before any invoice exists, or a credit memo may be issued for a pricing error with no physical return involved.
- The credit memo must be matched against the correct originating PO/invoice/GR combination, mirroring the same three-way match logic used for original invoices, to prevent incorrect or duplicate liability reduction.
- Timing mismatches between the physical return and the vendor's credit memo issuance recreate a GR/IR-style reconciliation gap, requiring similar aging and monitoring discipline.

### Return to Vendor: Process Flow

```mermaid
flowchart TD
    A[Goods Received and Inspected] --> B{Quality/Quantity Issue Found?}
    B -->|No| C[Standard Three-Way Match Flow]
    B -->|Yes| D[Return Reason Documented]
    D --> E[Return to Vendor Initiated in ERP]
    E --> F[Reverse Goods Receipt Posting]
    F --> G[Dr. GR/IR or Payable - Cr. Inventory]
    G --> H[Physical Shipment Back to Vendor]
    H --> I[RTV Reference Document Sent to Vendor]
    I --> J{Invoice Already Posted?}
    J -->|No| K[Adjust Open PO / Await Reduced Invoice]
    J -->|Yes| L[Request Credit Memo from Vendor]
    L --> M[Vendor Issues Credit Memo]
    M --> N[Credit Memo Matched to Original Invoice/PO/RTV]
    N --> O[AP Liability Reduced]
    O --> P[Applied Against Future Payment or Refunded]
```

### RTV Accounting Entries

**At original Goods Receipt:**



```
Dr. Inventory                    $X
    Cr. GR/IR Clearing               $X
```

**At Return to Vendor (before invoice posted):**



```
Dr. GR/IR Clearing                $X
    Cr. Inventory                     $X
```

This entry is the exact reversal of the original receipt, effectively zeroing out the transaction as if the goods were never received, before any invoice liability is created.

**If the original invoice was already posted before the return is processed:**



```
Dr. Accounts Payable              $X
    Cr. Inventory                     $X
```

This creates a receivable-like position against the vendor (a debit balance in AP) until a credit memo or refund is received to settle it.

### Credit Memo: Process Flow

```mermaid
flowchart TD
    A[Trigger Event] --> B{Type of Trigger}
    B -->|Physical Return| C[RTV Processed]
    B -->|Overbilling/Price Error| D[Pricing Dispute Raised]
    B -->|Damaged Goods, No Return| E[Allowance Negotiated]
    C --> F[Credit Memo Request Sent to Vendor]
    D --> F
    E --> F
    F --> G[Vendor Issues Credit Memo Document]
    G --> H[AP Receives and Records Credit Memo]
    H --> I[Match Credit Memo to Original PO/Invoice Reference]
    I --> J{Matches Within Tolerance?}
    J -->|Yes| K[Auto-Apply: Reduce AP Liability]
    J -->|No| L[Exception Queue for Review]
    K --> M[Apply to Open Invoice or Net Against Future Payment]
    L --> N[Buyer/AP Resolves Discrepancy with Vendor]
    N --> K
```

### Credit Memo Accounting Entries

**Standard credit memo application (invoice already paid or open):**



```
Dr. Accounts Payable              $X
    Cr. Inventory or Expense          $X
```

**If a tax component was included in the original invoice, the credit memo typically reverses proportional tax as well:**



```
Dr. Accounts Payable              $(X + Tax)
    Cr. Inventory or Expense          $X
    Cr. Tax Payable/Recoverable       $Tax
```

The credit memo reduces the vendor's outstanding balance, either applied against the next payment run automatically or, if the vendor is not owed further amounts, resulting in a cash refund request.

### Example

A company orders 500 units of a component at $40.00/unit ($20,000 total). Upon receipt, quality inspection rejects 50 units due to a manufacturing defect.

**Step 1 — RTV for the rejected units:**



```
Dr. GR/IR Clearing (50 × $40.00)   $2,000
    Cr. Inventory (50 × $40.00)         $2,000
```

**Step 2 — Vendor invoice arrives for the full 500 units (invoice not yet adjusted):**

The invoice is either short-paid pending credit memo, or the full invoice is entered and later offset:



```
Dr. GR/IR Clearing                 $18,000
    Cr. Accounts Payable                $18,000
```

(reflecting the net 450 units after RTV clears against the remaining GR/IR balance)

**Step 3 — Vendor issues a credit memo for the 50 rejected units:**

$$\text{Credit Memo Amount} = 50 \times \$40.00 = \$2,000$$



```
Dr. Accounts Payable               $2,000
    Cr. Inventory (adjustment)          $2,000
```

Net result: the company pays for and retains only the 450 acceptable units, with the $2,000 discrepancy fully reconciled through the RTV and credit memo pairing.

### Types of Credit Memos

| Type | Trigger | Typical Match Requirement |
| --- | --- | --- |
| Return-based credit memo | Physical goods returned to vendor | Matched against RTV document + original PO/invoice |
| Price correction credit memo | Invoice price exceeded PO or contract price | Matched against PO price and original invoice |
| Quantity correction credit memo | Invoice billed more units than received | Matched against goods receipt quantity |
| Rebate/volume credit memo | Contractual rebate earned after reaching purchase volume threshold | Matched against rebate agreement terms, often period-based rather than transaction-based |
| Damage allowance credit memo | Goods kept despite minor defect, in lieu of full return | Negotiated amount, no RTV document required |

### Common Exceptions and Controls

- **Credit memo without matching debit**: a credit memo referencing a PO/invoice combination that doesn't reconcile in quantity or amount, requiring manual investigation before it can auto-apply.
- **Duplicate credit application**: risk of applying the same credit memo twice against different invoices if reference data is ambiguous; most AP systems enforce uniqueness on vendor credit memo number.
- **Unapplied credit balances**: credit memos that sit unapplied because the referenced invoice was already paid in full and no future invoice exists to net against — these typically require a manual refund request or reclassification.
- **RTV without financial follow-through**: goods physically returned but no credit memo ever requested/received, leaving an overstated AP liability that requires write-off correction at audit or period-end review.
- **Restocking fees**: some vendors deduct a restocking fee from the credit memo amount, which must be posted as a separate expense line rather than assumed to be a 1:1 reversal of the original transaction.

### Reconciliation and Reporting

Similar to GR/IR aging, organizations typically monitor:

- **Open RTV report**: goods physically returned but not yet reflected in a credit memo, aged by days outstanding.
- **Unapplied credit memo report**: credit memos received but not yet matched/applied to an invoice or payment run.
- **Vendor debit balance report**: AP accounts showing a net debit position (vendor owes the company), which is unusual under normal AP conventions and warrants monitoring to ensure timely resolution.

### System Implementation Notes

- **SAP MM**: Returns are processed via movement type `122` (return delivery to vendor) against the original PO, automatically reversing the GR/IR posting; the corresponding credit memo is entered via the same invoice verification transaction (`MIRO`) using a credit memo document type.
- **Oracle Fusion**: Return material authorizations (RMAs) for purchasing are handled through "Return to Supplier" transactions in Receiving, feeding directly into Payables for credit memo matching.
- **Microsoft Dynamics 365**: Purchase order return lines generate a negative product receipt, with credit memos processed as a distinct vendor invoice document subtype linked to the original purchase order.

### Conclusion

Returns to Vendors and Credit Memos together form the correction layer of the P2P cycle, ensuring that inventory records, vendor liabilities, and financial statements accurately reflect what was actually kept and owed after quality issues, pricing errors, or quantity discrepancies are resolved. Because these transactions reverse or adjust earlier postings, they carry the same matching discipline as the original three-way match process, and unmonitored RTV or credit memo backlogs create the same audit and reconciliation risk as aged GR/IR balances.

### Related Topics

- Three-Way Match and Invoice Exception Handling
- GR/IR Clearing Account Reconciliation
- Quality Inspection and Goods Receipt Rejection Workflows
- Vendor Rebate and Volume Discount Agreements
- Debit Memo Processing (Buyer-Initiated Deductions)
- Accounts Payable Aging and Vendor Statement Reconciliation
- Tax Treatment of Returns and Credit Adjustments
- Vendor Master Data and Return Authorization Policies