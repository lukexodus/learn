## Expense Reimbursement and Corporate Card Schemes


### Overview and Classification

**Expense reimbursement schemes** are fraudulent disbursement schemes in which an employee makes a claim for reimbursement of business expenses that are fictitious, inflated, personal, or already paid. The employer pays the claim through its normal reimbursement channel.

**Corporate card schemes** are related schemes in which an employee uses an employer-issued payment card (a travel and entertainment card, a purchasing card or P-card, a fleet card, or a virtual card) to buy goods or services for personal benefit. The charges are then described as business costs or left unchallenged.

In the Association of Certified Fraud Examiners (ACFE) Occupational Fraud and Abuse Classification System (the "Fraud Tree"), the reimbursement variants sit here:

- Occupational Fraud
  - Asset Misappropriation
    - Cash
      - Fraudulent Disbursements
        - **Expense Reimbursement Schemes**
          - Mischaracterized Expenses
          - Overstated Expenses
          - Fictitious Expenses
          - Multiple Reimbursements

Corporate card misuse is not a separate Fraud Tree branch. Depending on the facts, it is classified as a personal-purchases billing scheme, an expense scheme, or a cash scheme (when the card is used for cash advances). Fraud examiners should classify by mechanism and beneficiary rather than by instrument.

Four neighboring concepts need a quick definition:

- **Accountable plan** is a reimbursement arrangement, defined in United States tax rules, under which an employee must show a business connection, substantiate the expense within a reasonable time, and return any excess. Reimbursements that do not meet these conditions are generally treated as taxable compensation. Other jurisdictions have different rules.
- **Company-liability card** is a card whose balance is the employer's obligation. Fraudulent charges are paid by the employer directly to the card issuer.
- **Individual-liability card** is a card whose balance is the employee's obligation. The employer reimburses the employee, so the scheme behaves like an expense reimbursement claim.
- **Merchant category code (MCC)** is a four-digit code that classifies the merchant's line of business. Card issuers can use it to allow or block categories of spending.

Expense schemes are usually small per incident and are often committed by many employees at modest amounts. They are among the most common asset misappropriation schemes, and their median loss per case is typically lower than for billing or payroll schemes. Exact percentages vary by edition of the ACFE *Report to the Nations*. Their aggregate cost can still be large because they are frequent, often tolerated, and rarely reviewed in depth.

### Process and Fraud Entry Points

| Stage | Legitimate Activity | Fraud Exposure |
| --- | --- | --- |
| Policy and pre-approval | Defines allowable expenses, limits, and trip approvals | Vague policy; no pre-trip approval; weak definitions of "business purpose" |
| Card issuance | Employer issues cards with limits and MCC restrictions | Excessive limits; cards for non-travelers; shared or unreturned cards |
| Spending | Employee incurs cost or uses card | Personal purchase; split purchase; cash advance |
| Documentation | Employee captures receipts and business purpose | Altered, duplicated, borrowed, or fabricated receipts |
| Submission | Employee submits expense report | Inflated amounts; mischaracterized categories; resubmission |
| Review and approval | Manager approves; finance audits sample | Rubber-stamping; approver collusion; self-approval by executives |
| Reimbursement or card payment | Employer pays employee or card issuer | Payment without matching to card data; duplicate payment |
| Reconciliation and coding | Card statement matched to reports; expense coded to ledger | Unreconciled card charges; miscoding to avoid scrutiny |
| Separation | Cards cancelled; balances settled | Cards left active; open advances not recovered |

### Scheme Taxonomy

#### Mischaracterized Expenses

The employee submits a **real expense** that is not reimbursable, describing it as a business expense.

- Personal meals, groceries, or entertainment claimed as client meals
- Personal travel, vacation extensions, or companion costs claimed as business travel
- Personal use of a rental car, mileage during commuting, or personal fuel
- Business-class or first-class upgrades booked as lower fare classes
- Alcohol or non-reimbursable items recoded as meals
- Personal subscriptions, gym memberships, or home internet charged as business services

The receipt is genuine, and the fraud is in the description of the business purpose. This is why it is hard to detect from documents alone.

#### Overstated Expenses

The employee submits a **real business expense** at an **inflated amount**.

- Altering a receipt amount (by hand, scanner, or editing software)
- Claiming mileage above the actual distance, or claiming mileage for a trip made in a company vehicle
- Claiming per diem for days not traveled, or the full per diem when meals were provided
- Adding a tip, tax, or fee that was not paid
- Claiming a higher exchange rate for foreign expenses
- Claiming a more expensive hotel or fare than actually purchased

#### Fictitious Expenses

The employee claims an expense that **never occurred**.

- Receipts produced from fabricated templates, blank receipt books, or digitally generated images
- Receipts obtained from other people, discarded by other customers, or collected at no cost
- Claims for trips that were canceled, meetings that did not happen, or attendees who did not exist
- Reimbursement for items returned or refunded to the employee's personal payment method

Digitally generated or edited receipt images are an emerging concern. Detection techniques include image metadata analysis, duplicate-image hashing, and confirming transactions against merchant or card-network data. [Inference] Prevalence and tool effectiveness are not well benchmarked and vary by organization.

#### Multiple Reimbursements

The employee obtains **repeat payment** for one expense.

- Submitting the same receipt in two reports, or on two dates
- Claiming out of pocket an expense that was already paid on the corporate card ("double dipping")
- Submitting the original and the duplicate or copy of the receipt
- Claiming the same expense through the expense system and through a separate channel, such as petty cash or accounts payable
- Claiming an item for which the employee also received a refund, credit, or voucher
- Presenting the same expense to the employer and to a client for billing

#### Corporate Card Schemes

| Variant | Description | Typical Concealment |
| --- | --- | --- |
| Personal purchases | Card used for goods or services for the employee | Miscoded to business categories; statement reviews are cursory |
| Split transactions | A large purchase is divided into several smaller charges below the single-transaction limit or approval threshold | Same merchant, same day, adjacent amounts |
| Cash advances and ATM withdrawals | Card used to withdraw cash for personal use | Described as travel cash or petty cash |
| Gift card and cash-equivalent purchases | Card used to buy gift cards, prepaid cards, or money orders | Claimed as client gifts or incentives |
| Merchant collusion | Merchant records fictitious or inflated sales and shares proceeds with the cardholder | Merchant is real but controlled by or friendly to the cardholder; overlaps with billing and corruption schemes |
| Card sharing | Cardholder lends the card to relatives or colleagues | Charges follow no travel or work pattern |
| Retained or unreturned card | Card remains active after termination or role change | No cancellation process |
| Virtual or one-time card abuse | Virtual card numbers requested for personal purchases or reused beyond intended merchant | Weak merchant lock or limit controls |
| Ticket exchange and refund diversion | Airline or hotel booking cancelled, credit or refund directed to the employee's personal account | Booking agent refunds not matched to card |
| Rewards and rebate capture | Employee keeps loyalty points, miles, or card rebates earned from employer spend | Points accrue to personal loyalty accounts |
| Fleet card misuse | Fuel card used for personal vehicles or resale of fuel | Fuel volume exceeds tank capacity or mileage |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" role="img" aria-label="Expense reimbursement and corporate card scheme flows (svg_diagram)">
<title>Expense Reimbursement and Corporate Card Scheme Flows (svg_diagram)</title>
<rect x="0" y="0" width="800" height="370" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Expense Reimbursement and Corporate Card Scheme Flows (svg_diagram)</text>
<text x="30" y="52" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Lane 1: Reimbursement claim</text>
<rect x="30" y="60" width="150" height="66" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="105" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Employee Claim</text>
<text x="105" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Inflated or fictitious</text>
<rect x="230" y="60" width="150" height="66" rx="8" fill="#fff8e1" stroke="#b7791f" stroke-width="2" />
<text x="305" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Support Documents</text>
<text x="305" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Altered or reused receipt</text>
<rect x="430" y="60" width="150" height="66" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="505" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Approver</text>
<text x="505" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Weak or no real review</text>
<rect x="630" y="60" width="140" height="66" rx="8" fill="#eef7ee" stroke="#2f855a" stroke-width="2" />
<text x="700" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Reimbursement</text>
<text x="700" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Paid to employee</text>
<line x1="180" y1="93" x2="228" y2="93" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="380" y1="93" x2="428" y2="93" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="580" y1="93" x2="628" y2="93" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<text x="30" y="156" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Lane 2: Corporate card</text>
<rect x="30" y="164" width="150" height="66" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="105" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Personal Purchase</text>
<text x="105" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">On company card</text>
<rect x="230" y="164" width="150" height="66" rx="8" fill="#fff8e1" stroke="#b7791f" stroke-width="2" />
<text x="305" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Coding and Memo</text>
<text x="305" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Described as business</text>
<rect x="430" y="164" width="150" height="66" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="505" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Statement Review</text>
<text x="505" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cursory or skipped</text>
<rect x="630" y="164" width="140" height="66" rx="8" fill="#eef7ee" stroke="#2f855a" stroke-width="2" />
<text x="700" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Card Issuer Paid</text>
<text x="700" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">By employer</text>
<line x1="180" y1="197" x2="228" y2="197" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="380" y1="197" x2="428" y2="197" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="580" y1="197" x2="628" y2="197" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<rect x="30" y="256" width="740" height="94" rx="8" fill="#f5f5f5" stroke="#888888" stroke-width="2" />
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ledger Effect</text>
<text x="400" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dr Travel, Meals, or Supplies Expense / Cr Employee Payable or Card Payable, then Cr Cash on settlement.</text>
<text x="400" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">The cost looks like ordinary operating expense. Detection depends on testing business purpose and amount.</text>
</svg>

### Accounting Mechanics and Financial Statement Effects

**Reimbursement of an employee claim:**

- Dr Travel, Meals, and Entertainment Expense; Cr Employee Reimbursements Payable
- On payment: Dr Employee Reimbursements Payable; Cr Cash

**Company-liability corporate card charge:**

- Dr Expense (by category); Cr Corporate Card Payable
- On settlement: Dr Corporate Card Payable; Cr Cash

**Individual-liability card.** The employee pays the issuer, and the employer later reimburses the employee through an expense report, so the entries match the reimbursement case.

**Recovery of an identified personal charge** (where the employee must repay):

- Dr Due from Employee (receivable); Cr Expense (reversing the original coding)
- On collection: Dr Cash (or Payroll Withholding); Cr Due from Employee

Where the employer cannot or will not recover the amount, it may be treated as compensation, which can carry payroll tax and reporting consequences in some jurisdictions. [Inference] Treatment depends on jurisdiction, plan design, and facts, and should be confirmed with tax counsel.

**Financial statement effects:**

| Scheme | Cash | Expense | Observable Signal |
| --- | --- | --- | --- |
| Mischaracterized expense | Reduced by reimbursement or card payment | Overstated; wrong category | Meals or entertainment above peers; unusual merchants |
| Overstated expense | Reduced by excess | Overstated | Amounts above benchmarks; mileage above route distance |
| Fictitious expense | Reduced by claim | Overstated | No third-party evidence; unmatched card data |
| Multiple reimbursement | Reduced by duplicate | Overstated | Same amount and date in card and claim data |
| Personal card purchase | Reduced by card settlement | Overstated; often miscoded | Merchants with no business purpose; weekends |
| Capitalized or inventory-coded purchase | Reduced by card settlement | Cost shifted into assets (PP&E, inventory, prepaids) | Items that cannot be located |

Misappropriation through expense channels normally reduces reported net income because the cost is expensed. If a personal purchase is coded to inventory, supplies, or fixed assets, the asset may be overstated until a count or inspection occurs.

**Example**

A sales manager submits three items in one month:

1. A personal dinner of $180, claimed as a client meal (mischaracterized)
2. A hotel stay of $420 already charged to the corporate card, also claimed on the expense report (multiple reimbursement)
3. Mileage of 800 miles claimed for the month, against 520 miles verified from calendar and mapping data, at an illustrative rate of $0.70 per mile (overstated)

- Entry 1: Dr Meals and Entertainment $180; Cr Employee Reimbursements Payable $180
- Entry 2: Dr Travel Expense $420; Cr Employee Reimbursements Payable $420 (the hotel was already expensed through the card payable)
- Entry 3: Dr Mileage Expense $560; Cr Employee Reimbursements Payable $560, of which $196 is excess
- Month's loss: $180 + $420 + (280 × $0.70) = $180 + $420 + $196 = $796
- If the pattern repeats for 12 months, the annualized loss is 12 × $796 = $9,552

For a set of claims indexed by $t$, the loss from overstated and mischaracterized claims is:

$$L = \sum_{t=1}^{n} (c_t - v_t)$$

where $c_t$ is the amount claimed and $v_t$ is the validated reimbursable business amount. For fictitious and duplicate claims, $v_t = 0$. For personal charges on a company-liability card, the loss is:

$$L = \sum_{t=1}^{n} p_t - R$$

where $p_t$ is the personal charge amount and $R$ is any amount the employee repaid. [Inference] The validated amount $v_t$ often rests on judgment about business purpose and reasonableness, so the overstated component of the loss can be challenged. Document how each item was classified.

### Process Flow with Fraud Points and Controls

```mermaid
flowchart TD
    A["Expense incurred or card charge posted"] --> B{"Pre-approved business purpose and allowed merchant category?"}
    B -- "No" --> C["FRAUD POINT: personal spend or restricted category passes"]
    B -- "Yes" --> D["Receipt captured with business purpose"]
    C --> D
    D --> E{"Receipt authenticated and matched to card or merchant data?"}
    E -- "No" --> F["FRAUD POINT: altered, fictitious, or reused receipt"]
    E -- "Yes" --> G["Report submitted"]
    F --> G
    G --> H{"Approver independent and reviewing substance?"}
    H -- "No" --> I["FRAUD POINT: rubber-stamp or self-approval"]
    H -- "Yes" --> J{"Duplicate and policy checks run on every claim?"}
    I --> J
    J -- "No" --> K["FRAUD POINT: duplicate payment or split purchase"]
    J -- "Yes" --> L["Payment released"]
    K --> L
    L --> M{"Periodic analytics and audit of high-risk users?"}
    M -- "No" --> N["Scheme continues undetected"]
    M -- "Yes" --> O["Investigate flagged claims and cardholders"]
```

### Red Flags

**Claim and receipt red flags**

- Receipts that are missing, photocopied, handwritten, or heavily worn, or present only for amounts below the receipt threshold
- Receipt amounts, fonts, or alignment inconsistent with the merchant's usual format
- Sequential receipt numbers across different dates, or identical receipt numbers submitted by different employees
- Round-dollar claims, or repeated identical amounts
- Claim amounts clustered just under the receipt-required limit or the approval threshold
- Expenses submitted long after incurrence, or in bulk at period end
- Mileage claims that exceed route distance, or that overlap with company vehicle use or leave
- Per diem claimed while on leave, on a weekend with no work purpose, or when meals were provided
- Meals claimed for multiple attendees without names, or with the claimant's own calendar showing no meeting
- Foreign currency amounts with exchange rates that favor the claimant

**Corporate card red flags**

- Purchases at merchants with no plausible business connection, such as retail, grocery, jewelry, entertainment, or online marketplaces
- Charges on weekends, holidays, or during personal leave
- Several charges at one merchant on one day, each just under the single-transaction limit
- Frequent cash advances, ATM withdrawals, or purchases of gift cards or money orders
- Charges from the same city as the cardholder's home on days the cardholder was not working
- Charges after termination, or after a change in role
- Merchant name that resembles a personal business of an employee, or a merchant that appears only for one cardholder
- Frequent declined transactions or attempts to exceed limits
- Statements with unreconciled items, or items with no business-purpose note

**Behavioral and organizational red flags**

- An employee with unusually high expenses compared to peers in the same role and region
- A manager who approves a subordinate's claims without questions, or whose own claims are approved by a subordinate
- Executives whose expenses are exempt from normal review
- Reluctance to submit receipts, to use the corporate travel tool, or to follow approval procedures
- Lifestyle that exceeds pay, or known financial pressure
- A culture that tolerates "padding" small claims, which tends to normalize larger ones

### Detection: Data Analytics

| Test | Logic | Indicator |
| --- | --- | --- |
| Duplicate claim detection | Match on employee, amount, date, merchant, and receipt number or image hash | Multiple reimbursement |
| Card-versus-claim double dip | Join card transactions to out-of-pocket claims by employee, amount, and date window | Same expense paid twice |
| Split transaction detection | Group card charges by cardholder, merchant, and day; compare total to limit | Threshold avoidance |
| Threshold clustering | Distribution of claims just below receipt or approval limits | Approval avoidance |
| Round-number test | Share of round-dollar claims by employee | Fabricated or estimated amounts |
| Weekend and holiday spending | Claims and charges on non-working days | Personal spend |
| MCC and merchant review | Spend in restricted or high-risk merchant categories | Personal purchases |
| Employee-merchant match | Compare merchant records (name, address, phone, bank) to employee data | Related-party or collusive merchant |
| Mileage reasonableness | Compare claimed distance to mapping data and calendar locations | Overstated mileage |
| Calendar and location reconciliation | Compare expenses to meeting invites, travel itineraries, and badge or VPN data | Fictitious or personal expense |
| Per diem and meal analysis | Meal cost per attendee and per day by employee and peer group | Padding |
| Approver concentration and reciprocity | Share of a claimant's claims approved by one approver; mutual approvals | Collusion |
| Post-termination activity | Card activity or claims after separation | Unreturned card |
| Cash advance and gift card analysis | Volume and frequency of cash-like transactions | Cash diversion |
| Benford's Law analysis | First-digit distribution of claim amounts | Possible fabrication |
| Peer outlier scoring | Spend and claim counts versus peers | Statistical outlier |
| Refund diversion check | Cancelled travel bookings versus refunds routed to non-corporate cards | Ticket exchange schemes |
| Image forensics | Receipt image hashing, metadata, and font checks | Reused or edited receipts |

**Outlier scoring.** Peer groups for expense data are often small, and a single outlier distorts the mean and standard deviation. A robust alternative is the modified z-score based on the median and the median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\mathrm{MAD}}$$

where $\mathrm{MAD} = \mathrm{median}(|x_i - \tilde{x}|)$ and $\tilde{x}$ is the peer median. A common screening convention flags $|M_i| > 3.5$. [Inference] That cutoff is a convention, not statistical proof. It behaves poorly with very small peer groups or when MAD is near zero. Compare employees with similar roles, regions, and travel profiles, because legitimate travel intensity differs widely.

**Split-purchase rule.** For cardholder $c$, merchant $m$, and day $d$, with transaction amounts $a_1,\dots,a_k$ and single-transaction limit $T$, flag the group when:

$$k > 1,\quad \max_j a_j \le T,\quad \sum_{j=1}^{k} a_j > T$$

**Example**

Python (pandas) to detect split card purchases (data are illustrative):

```python
import pandas as pd

LIMIT = 2500

df = pd.DataFrame({
    "cardholder": ["C1", "C1", "C1", "C2", "C3", "C3", "C3"],
    "merchant":   ["TechMart", "TechMart", "OfficeCo", "TechMart",
                   "TechMart", "TechMart", "TechMart"],
    "date":       ["2026-03-02", "2026-03-02", "2026-03-05", "2026-03-02",
                   "2026-03-09", "2026-03-09", "2026-03-09"],
    "amount":     [1800, 1750, 420, 900, 2400, 2300, 2200],
})
df["date"] = pd.to_datetime(df["date"])

g = (
    df.groupby(["cardholder", "merchant", "date"])
      .agg(txn_cnt=("amount", "size"),
           total=("amount", "sum"),
           max_single=("amount", "max"))
      .reset_index()
)

flags = g[(g["txn_cnt"] > 1) &
          (g["max_single"] <= LIMIT) &
          (g["total"] > LIMIT)]

print(flags)
```

**Output**

| cardholder | merchant | date | txn_cnt | total | max_single |
| --- | --- | --- | --- | --- | --- |
| C1 | TechMart | 2026-03-02 | 2 | 3550 | 1800 |
| C3 | TechMart | 2026-03-09 | 3 | 6900 | 2400 |

Cardholder C1 split a $3,550 purchase into two charges, and C3 split a $6,900 purchase into three. Each individual charge is below the $2,500 limit. [Inference] These are leads. A legitimate explanation could be separate items ordered in separate transactions, so the underlying invoices and requisitions need review.

SQL to find double-dipping between card transactions and out-of-pocket claims (PostgreSQL syntax; table and column names are illustrative):

```sql
SELECT
    c.employee_id,
    c.txn_id,
    c.merchant_name,
    c.txn_date        AS card_date,
    c.amount          AS card_amount,
    x.claim_id,
    x.claim_date,
    x.amount          AS claim_amount
FROM card_transactions c
JOIN expense_claim_lines x
  ON x.employee_id = c.employee_id
 AND x.amount      = c.amount
 AND x.expense_date BETWEEN c.txn_date - INTERVAL '3 days'
                        AND c.txn_date + INTERVAL '3 days'
 AND x.payment_method = 'OUT_OF_POCKET'
WHERE c.txn_date >= DATE '2026-01-01'
ORDER BY c.employee_id, c.txn_date;
```

A match is a candidate duplicate. Confirm by comparing receipts and merchant data, because two legitimate purchases of the same amount in a short window are possible.

### Investigation Procedures

1. **Preserve evidence.** Secure expense system logs, receipts and images, card issuer data (including merchant-level data), travel booking records, approval workflows, and email. Hash exports and document chain of custody. Consult counsel before approaching the employee.
2. **Define scope and hypotheses.** Identify the suspect employees, approvers, cards, and period, and state which scheme variant is suspected.
3. **Run population-level analytics** (see the test table above) to build a prioritized list of claims and cardholders.
4. **Verify individual items against independent evidence.**
   - Obtain hotel folios, airline and rail records, and rental car contracts directly from the provider, where the entity has the right to request them.
   - Match meals and events to calendars, attendee lists, and client contacts.
   - Compare receipt images to merchant records, card-network data, and receipt format.
   - Compare mileage claims to mapping data, vehicle logs, and calendar locations.
5. **Test merchants and counterparties.** For suspect merchants, confirm existence, ownership, and any link to employees. Compare merchant details to the employee and vendor master files.
6. **Trace refunds and credits.** Identify cancelled bookings or returned goods and where the credit was sent.
7. **Quantify the loss.** Classify each item as fictitious, duplicate, overstated (with the excess), or personal. Separate verified items from estimates, and document the benchmark or method.
8. **Interview.** Interview witnesses, approvers, and travel or finance staff first, and the subject last. Use open questions and document statements. Counsel should review labor, privacy, and union constraints, which vary by jurisdiction.
9. **Report and remediate.** Prepare a findings report that separates facts from inferences. Consider recovery through repayment or payroll deduction (subject to law), disciplinary action, law enforcement referral, insurance or fidelity-bond notice within policy time limits, tax treatment of unrecovered amounts, and disclosure to auditors or regulators.

### Controls

| Control | Type | Addresses |
| --- | --- | --- |
| Clear written policy with defined limits, prohibited items, and consequences | Preventive | Ambiguity that enables mischaracterization |
| Pre-trip approval and use of an approved travel booking channel | Preventive | Fictitious trips; ticket exchange abuse |
| Card controls: MCC blocks, per-transaction and monthly limits, merchant-locked virtual cards | Preventive | Personal purchases, split purchases |
| Receipt required above a low threshold, with business purpose and attendees recorded | Preventive | Fictitious and mischaracterized claims |
| Direct card feed and merchant-level data (including itemized "Level 3" data where available) rather than employee-entered amounts | Preventive / Detective | Altered amounts |
| Approval by an independent manager who reviews substance, with no self-approval, and with executive expenses reviewed by a higher level or audit committee | Preventive | Rubber-stamping, executive abuse |
| Automated 100% screening of claims for duplicates, policy violations, and splits | Detective | Multiple reimbursement, splits |
| Periodic audit of high-risk users, with random sampling for all users | Detective | Concealed patterns |
| Reconciliation of card statements to claims and to the ledger by someone outside the cardholder's reporting line | Detective | Unreviewed personal charges |
| Prompt card cancellation and advance recovery at termination | Preventive | Post-termination use |
| Cardholder agreement requiring repayment of personal charges | Preventive | Weak recovery rights |
| Image authenticity checks on receipts | Detective | Edited or reused receipts |
| Analytics linking merchant data to employee and vendor master files | Detective | Collusive merchants |
| Mandatory vacation and rotation for finance and approvers | Detective | Schemes needing continuous concealment |
| Anonymous reporting hotline | Detective | Tips, historically the most common detection method for occupational fraud |

Controls change behavior. When receipts are enforced, perpetrators shift toward fabricated receipts, split purchases, or personal purchases on cards. When cards are tightly controlled, they may turn to reimbursement claims, so controls should be reviewed as patterns shift.

### Sector Variations

| Setting | Typical Variant |
| --- | --- |
| Sales and professional services | Inflated client entertainment; personal meals as client meals |
| Government and public sector | Per diem padding; P-card split purchases to avoid bid thresholds; fuel card misuse |
| Healthcare | Conference travel extensions; vendor-funded meals not disclosed |
| Executive suite | Personal travel, aircraft, club, and household costs charged as business |
| Logistics and fleet operations | Fuel card fraud; fuel resale; mileage inflation |
| Retail and hospitality | Petty cash and expense claims for supplies never bought |
| Nonprofit and education | Grant-funded travel with weak review; personal costs charged to grants |
| Field services and construction | Fictitious site expenses; materials bought on P-cards for personal use |

### Accounting and Audit Considerations

- **Fraud risk assessment.** Auditing standards such as AS 2110 / ISA 315 and AS 2401 / ISA 240 require consideration of fraud risk factors, including management override and weak controls over disbursements. Expense schemes are often below materiality individually, but executive-level or pervasive abuse can indicate control environment problems. Specific requirements vary by standard and jurisdiction.
- **Substantive procedures.** Auditors may test samples of expense reports and card statements against supporting documents, perform analytical procedures on expense categories by department and executive, and examine unusual or manual entries to expense accounts.
- **Internal control over financial reporting.** Weaknesses in approval, review, and reconciliation of expense and card activity may be control deficiencies, and, depending on magnitude and likelihood, a significant deficiency or material weakness.
- **Tax implications.** Under accountable plan rules in the United States, reimbursements that fail substantiation or business-connection requirements are generally treated as taxable wages. Deductibility of meals and entertainment is limited by law, and misclassified personal items can create tax exposure. Rules differ by jurisdiction.
- **Executive perquisites and related parties.** Personal benefits provided to executives may trigger disclosure obligations for public companies, and abuse by senior management may signal ethics concerns beyond the dollar amount. Requirements vary by jurisdiction and reporting regime.
- **Misappropriation versus other categories.** When a merchant knowingly shares proceeds with an employee, the scheme overlaps with corruption and billing fraud. When an expense scheme is used to fund bribes or hide improper payments, it also raises anti-corruption (for example, books-and-records) concerns.

### Distinguishing Related Schemes

| Feature | Expense Reimbursement | Corporate Card (Personal Use) | Billing Scheme | Check Tampering |
| --- | --- | --- | --- | --- |
| Channel | Employee expense system | Card issuer statement | Accounts payable vendor channel | Payment instrument |
| Payee | Employee | Merchant (benefit to employee) | Vendor (often related) | Employee or accomplice |
| Typical documentation | Receipts, reports | Statement, receipts | Invoices, purchase orders | Cheques, endorsements |
| Principal evidence | Receipt authenticity, calendar mismatch, duplicates | Merchant category, timing, personal-use pattern | Vendor-employee links, price tests | Altered or forged instruments, bank images |
| Loss measure | Claimed minus valid amount | Personal charges minus repayments | Payments to fictitious or inflated vendors | Value of tampered instruments |

**Key Points**

- Expense reimbursement schemes cause the employer to pay for costs that are personal, inflated, fictitious, or already paid. The ACFE Fraud Tree divides them into mischaracterized, overstated, fictitious, and multiple reimbursement schemes.
- Corporate card schemes use an employer-issued card for personal benefit. They cross categories, so classify them by mechanism and beneficiary.
- The central weakness is review quality. Many schemes succeed because the approver does not check business purpose, amounts, or supporting evidence.
- Detection depends on matching claims to independent data: card feeds, merchant records, calendars, mapping data, and travel records.
- Split purchases, double dipping, and duplicate receipts are best caught by automated tests run on every claim, not by sampling alone.
- Statistical outliers and Benford's Law deviations are leads that require documentary and third-party confirmation. Peer groups must reflect comparable roles and travel patterns.
- Loss quantification needs a documented method, and recovery and tax treatment depend on jurisdiction and facts.
- System behavior and legal requirements vary by expense platform, card program, and jurisdiction, so verify how a specific system records claims and what local law permits.

**Conclusion**

Expense reimbursement and corporate card schemes exploit trust, volume, and thin review. Individual claims are small and plausible, so they blend into routine operating costs while the totals can be large. Effective defense combines clear policy, card controls, authenticated receipts, independent and substantive approval, and analytics that screen every claim against card, merchant, and calendar data. Investigators should corroborate analytic leads with third-party records and document the business-purpose determination for each item before drawing conclusions.

**Related Topics**

- Purchasing card (P-card) fraud and procurement card controls
- Billing schemes and shell companies
- Payroll schemes including ghost employees
- Check tampering and forged endorsement schemes
- Cash larceny and skimming schemes
- Executive perquisite abuse and tone at the top
- Merchant collusion and kickback schemes
- Travel booking, ticket refund, and rewards program fraud
- Receipt forgery and digital image forensics
- Benford's Law and digital analysis in forensic accounting
- Accountable plan rules and the tax treatment of reimbursements
- Interviewing techniques and evidence handling in fraud examinations