## Accruals for Goods Received Not Invoiced

### Overview

Goods Received Not Invoiced (GRNI), also called Received Not Invoiced (RNI) or Accrued Purchases, is an accrual accounting mechanism that recognizes a liability for goods or services physically received before the corresponding vendor invoice has arrived and been processed. This ensures expenses and liabilities are recorded in the correct accounting period, in compliance with the matching principle under accrual-basis accounting.

### Key Points

- GRNI exists to bridge the timing gap between physical receipt (recorded in the warehouse/receiving function) and invoice arrival (recorded in Accounts Payable), which can span days to months.
- The GR/IR (Goods Received/Invoice Received) clearing account is the ERP mechanism used to track this timing difference until it's resolved by invoice matching.
- GRNI accruals are especially critical at period-end (month-end/year-end close) to ensure financial statements reflect all economic obligations incurred, not just those with a matched invoice.
- Persistent or aging GRNI balances typically indicate process breakdowns — missing invoices, unposted goods receipts, or mismatched quantities/prices blocking automatic clearing.
- Under accrual accounting standards (US GAAP, IFRS), the expense/asset and corresponding liability must be recognized when the obligating event (receipt of goods/services) occurs, regardless of invoice timing.

### The Matching Principle Rationale

$$\text{Expense Recognition Period} = \text{Period of Goods/Service Receipt} \neq \text{Period of Invoice Arrival (necessarily)}$$

If a company receives $50,000 of inventory on the last day of the fiscal month but the vendor invoice doesn't arrive until the following month, omitting the accrual would understate the current period's liabilities and either understate expenses or misstate inventory value — both violating the matching principle.

### GR/IR Account Mechanics

The GR/IR account functions as a temporary clearing/suspense account, not a permanent balance sheet line:

**At Goods Receipt:**



```
Dr. Inventory (or Expense)         $X
    Cr. GR/IR Clearing Account         $X
```

**At Invoice Receipt (matched, no variance):**



```
Dr. GR/IR Clearing Account         $X
    Cr. Accounts Payable               $X
```

Once both entries post and match, the GR/IR account nets to zero for that PO line. An outstanding GR/IR balance at any point in time represents:

$$\text{GR/IR Balance} = \sum(\text{Goods Received, Invoice Pending}) - \sum(\text{Invoiced, Receipt Pending})$$

### Process Flow

```mermaid
flowchart TD
    A[Goods Physically Received] --> B[Goods Receipt Posted in ERP]
    B --> C[Dr. Inventory/Expense - Cr. GR/IR Clearing]
    C --> D{Invoice Received Before Period Close?}
    D -->|Yes, and Matches| E[Three-Way Match Clears GR/IR]
    D -->|No| F[Period-End Close Approaching]
    F --> G[Run GR/IR Aging Report]
    G --> H[Identify Uninvoiced Receipts]
    H --> I[Post Manual/Automated Accrual Entry]
    I --> J[Dr. Expense/Inventory Adjustment - Cr. Accrued Liability]
    J --> K[Financial Statements Reflect Full Liability]
    K --> L[Following Period: Invoice Arrives]
    L --> M[Reverse Prior Accrual]
    M --> N[Post Actual Invoice via Normal Match]
    E --> O[GR/IR Balance = 0 for that line]
```

### Accrual Entry Mechanics

At month-end, if a GR/IR balance remains open for goods received but not yet invoiced, an accrual is posted (often automatically via ERP period-end close routines, or manually by the controller/accounting team):

**Accrual Entry (Period N):**



```
Dr. Expense or Inventory            $X
    Cr. Accrued Liabilities (GRNI)      $X
```

**Reversal Entry (Period N+1, typically automatic reversing journal):**



```
Dr. Accrued Liabilities (GRNI)      $X
    Cr. Expense or Inventory            $X
```

The reversal prevents double-counting once the actual invoice posts through the normal three-way match process in the following period.

### Example

A manufacturing company receives a shipment of raw materials worth $120,000 on March 28. The vendor's invoice does not arrive until April 5, after the March books close.

- **At receipt (March 28)**: `Dr. Inventory \$120,000 / Cr. GR/IR Clearing \$120,000`
- **At March month-end close**: The GR/IR aging report shows this $120,000 as received-not-invoiced. Since it's within the current period and already reflected via the GR/IR clearing entry, no *additional* accrual entry is needed in this case — [Note: this illustrates the key distinction below].
- **If instead the goods receipt itself had not yet been posted** (e.g., warehouse logged receipt late, or a manual accrual is required for goods received off-system), accounting would post a manual accrual: `Dr. Inventory Adjustment \$120,000 / Cr. Accrued Liabilities \$120,000`, then reverse it in April once the invoice is matched normally.

This distinction matters: **many ERP systems consider the GR/IR clearing account itself to already function as the accrual** — a properly posted goods receipt against a PO already creates the liability recognition, meaning no separate manual journal entry is required unless the goods receipt itself hasn't been posted in the system yet. [Inference: whether a separate manual accrual is needed depends on the specific ERP's period-end close configuration and whether GR/IR is treated as accrual-equivalent by the organization's accounting policy.]

### GR/IR Aging and Reconciliation

Period-end close procedures typically include a GR/IR aging analysis to identify:

| Aging Bucket | Typical Root Cause | Action Required |
| --- | --- | --- |
| 0–30 days | Normal invoice processing lag | Monitor; usually self-clears |
| 31–60 days | Invoice not yet received from vendor, or minor blocking exception | Follow up with vendor/buyer |
| 61–90 days | Price/quantity mismatch unresolved, or invoice lost | Escalate to AP exception resolution |
| 90+ days | Likely data error (wrong PO reference, duplicate GR, cancelled order not reversed) | Requires investigation and manual write-off/correction |

Long-aged GR/IR balances are a common audit finding, since they may indicate either understated liabilities (if receipts were never invoiced and should have been written off) or process control weaknesses (if invoices are simply not being matched correctly).

### Common Causes of GRNI Discrepancies

- **Vendor invoice delay**: normal business lag between shipment and billing.
- **Partial receipts**: goods received in multiple shipments against one PO line, each requiring separate GR postings, creating multiple open GR/IR sub-balances.
- **Price variance blocking auto-clear**: invoice price differs from PO price beyond tolerance, leaving the GR/IR balance open even though an invoice exists.
- **Receipt reversal without corresponding action**: goods returned to vendor (return-to-vendor) without reversing the original GR posting.
- **Service entry sheets** (for services rather than goods): often processed differently from physical goods receipts and can create distinct aging patterns in GR/IR reporting.

### System Implementation Notes

- **SAP MM/FI**: GR/IR clearing is a standard account type; the `MR11` transaction is used for GR/IR account maintenance and automatic clearing of matched or expired balances.
- **Oracle Fusion**: Accrual accounting for uninvoiced receipts is handled through the "Accrue at Receipt" or "Accrue at Period End" options at the item/PO level. "Accrue at Receipt" is common for inventory items (perpetual accrual), while "Accrue at Period End" defers this to month-end batch processing, more common for expense items.
- **Microsoft Dynamics 365**: Uses a similar "Product Receipt" posting mechanism, with reconciliation reports available to identify outstanding product-receipt-to-invoice gaps.

### Conclusion

Accruals for Goods Received Not Invoiced ensure that financial statements reflect the true economic obligations of the business at any point in time, independent of vendor invoicing lag. The GR/IR clearing account is the primary technical mechanism for tracking this timing gap, and its aging and reconciliation form a standard, audit-relevant component of the period-end close process across ERP platforms.

### Related Topics

- GR/IR Account Reconciliation and Aging Analysis
- Accrue at Receipt vs. Accrue at Period End (Oracle Fusion)
- Period-End Close Checklists in Procure-to-Pay
- Three-Way Match and Invoice Exception Handling
- Service Entry Sheets vs. Goods Receipts
- Reversing Journal Entries and Automated Accrual Reversal
- Audit Considerations for Aged Suspense/Clearing Accounts
- Return-to-Vendor (RTV) Processing and GR/IR Impact