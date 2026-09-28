## Payment Processing and Payment Terms


### Overview

Payment processing is the final stage of the Procure-to-Pay (P2P) cycle, covering how approved invoices are scheduled, batched, and disbursed to vendors, while payment terms define the negotiated timing, discount, and method conditions under which those payments occur. Together they determine cash flow timing, working capital position, and vendor relationship health.

### Key Points

- Payment terms are negotiated at the vendor/contract level and stored in vendor master data, driving automatic due-date and discount calculations on every invoice.
- Payment runs (batch payment proposals) aggregate approved, unblocked invoices and execute disbursement on a scheduled cadence rather than per-invoice.
- Early payment discounts trade a small percentage reduction for accelerated cash outflow; missing the discount window is a common source of avoidable cost leakage.
- Payment method (check, ACH/wire, virtual card, RTP) affects settlement time, transaction cost, and fraud exposure differently.
- Cash discount capture and days payable outstanding (DPO) optimization are often in tension — paying early captures discounts but reduces cash-on-hand duration.

### Payment Terms Notation

Standard shorthand notation expresses discount percentage, discount period, and net due period:

**Example: 2/10 Net 30**

- 2% discount if paid within 10 days of invoice date
- Full amount (no discount) due within 30 days
- After day 30, invoice is considered overdue

Common variants include:

| Notation | Meaning |
| --- | --- |
| Net 30 | Full payment due in 30 days, no discount |
| 2/10 Net 30 | 2% discount within 10 days, else net 30 |
| 1/15 Net 45 | 1% discount within 15 days, else net 45 |
| EOM | Due at end of month, regardless of invoice date |
| COD | Cash on delivery — payment due at receipt |
| Net 60/90 | Extended terms common in large enterprise or seasonal industries |

### Effective Cost of Forgoing a Discount

The annualized opportunity cost of not taking an early payment discount can be calculated to compare against the cost of capital:

$$\text{Annualized \% Cost} = \frac{\text{Discount \%}}{100 - \text{Discount \%}} \times \frac{365}{\text{Net Days} - \text{Discount Days}}$$

For 2/10 Net 30:

$$\frac{2}{98} \times \frac{365}{30 - 10} = \frac{2}{98} \times 18.25 \approx 37.2\%$$

This means forgoing a 2/10 Net 30 discount is equivalent to borrowing at roughly a 37% annualized rate — in most cases, taking the discount (or securing short-term financing to do so) is financially favorable, unless the buyer's cost of capital or liquidity constraints say otherwise. [Inference: this framing assumes the buyer has access to capital cheaper than the implied discount rate, which will not hold for every organization.]

### Payment Processing Flow

```mermaid
flowchart TD
    A[Invoice Approved / Three-Way Match Cleared] --> B[Payment Due Date Calculated from Terms]
    B --> C{Discount Window Open?}
    C -->|Yes| D[Flag for Early Payment Run]
    C -->|No| E[Flag for Standard Payment Run]
    D --> F[Payment Proposal Run]
    E --> F
    F --> G[Proposal Review / Exception Removal]
    G --> H{Approved?}
    H -->|No| I[Return to AP for Correction]
    H -->|Yes| J[Payment Method Selected]
    J --> K[Check Printing]
    J --> L[ACH/EFT Batch File]
    J --> M[Wire Transfer]
    J --> N[Virtual Card Issuance]
    K --> O[Bank Reconciliation]
    L --> O
    M --> O
    N --> O
    O --> P[GL Posting: Clear AP, Credit Cash]
```

### Payment Run Mechanics

**Payment Proposal Generation**

- The system selects all open, unblocked invoices whose due date (or discount date, if optimizing for discounts) falls within the run's payment horizon.
- Proposals typically group by payment method, currency, and bank account to minimize transaction fees and simplify reconciliation.

**Proposal Review**

- Exceptions (blocked invoices, disputed amounts, missing banking details) are pulled from the batch before execution; this is a manual control point in most ERP configurations.

**Execution**

- ACH/EFT: batch file generated in a standard format (e.g., NACHA in the U.S.) and transmitted to the bank.
- Wire: used for time-sensitive, high-value, or international payments; typically carries higher per-transaction fees.
- Check: legacy method, still common for vendors without electronic payment setup; introduces float and reconciliation lag.
- Virtual card: single-use card number issued per payment, often paired with rebate/rewards programs for the buyer.

**Posting**

- Successful payment clears the vendor liability in Accounts Payable and reduces the cash/bank GL account, with the bank statement providing the reconciliation source document.

### Payment Method Comparison

| Method | Settlement Speed | Relative Cost | Typical Use Case |
| --- | --- | --- | --- |
| Check | Slow (days) | Low direct cost, high processing overhead | Vendors without EFT setup |
| ACH/EFT | 1–3 business days | Low | Standard domestic recurring payments |
| Wire Transfer | Same day | High | Urgent, high-value, cross-border |
| Virtual Card | Immediate authorization | Moderate (interchange fees), often net-positive via rebates | Long-tail/low-dollar vendors |
| Real-Time Payments (RTP) | Seconds | Moderate | Time-critical B2B disbursement, growing adoption |

### Example

A company holds $500,000 in invoices eligible for 2/10 Net 30 terms this week. Paying within the 10-day window captures a $10,000 discount (2% of $500,000). The treasury team compares this against its short-term cost of capital, e.g., a revolving credit line at 8% APR. Since the discount's annualized equivalent (~37.2%, per the formula above) far exceeds the 8% borrowing cost, the company draws on the credit line if needed to fund the early payment run and captures the $10,000 saving — a net benefit even after financing cost.

### Dynamic Discounting and Supply Chain Finance

- **Dynamic discounting**: buyer offers a sliding discount scale tied to how early the vendor is paid (e.g., larger discount for day-3 payment than day-15), often facilitated through AP automation platforms rather than fixed contractual terms.
- **Supply chain finance (reverse factoring)**: a third-party financial institution pays the vendor early (at a discount) based on the buyer's approved invoice, while the buyer pays the financial institution on the original due date — this decouples the vendor's early-payment need from the buyer's cash flow timing.

### Common Controls and Exceptions

- **Duplicate payment prevention**: pre-payment duplicate check against invoice number, amount, and vendor combination.
- **Positive pay**: bank-side control matching issued check numbers/amounts against the company's authorized payment file to prevent check fraud.
- **Payment blocks**: manually or system-applied holds (e.g., disputed invoice, vendor on credit hold, missing tax documentation) that exclude an invoice from the proposal run until cleared.
- **Segregation of duties**: the person approving an invoice for payment is typically restricted from also being able to execute or release the payment, as a fraud-prevention control.

### Conclusion

Payment processing translates approved payables into actual cash disbursement, while payment terms set the negotiated framework governing when and how favorably that disbursement can occur. Organizations that actively manage the interplay between discount capture, payment method cost, and working capital timing can meaningfully improve both vendor relationships and the effective cost of the P2P cycle.

### Related Topics

- Days Payable Outstanding (DPO) and Working Capital Management
- Dynamic Discounting Platforms and Supply Chain Finance
- ACH/NACHA File Formats and Bank Integration
- Positive Pay and Payment Fraud Controls
- Vendor Master Data Setup (Banking Details, Tax Documentation)
- Cash Application and Bank Reconciliation
- Segregation of Duties in Treasury and AP Functions
- Cross-Border Payments and Foreign Exchange Exposure