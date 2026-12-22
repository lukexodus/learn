## Lapping and Receivables Schemes


### Introduction and Scope

**Receivables schemes** are asset misappropriation schemes in which an employee steals customer payments on account and then conceals the theft inside the accounts receivable (AR) records. **Lapping**, also called "teeming and lading," is the signature concealment technique. The thief diverts one customer's payment and then applies later customers' payments to the earlier customer's account, so the earlier customer never complains. The scheme survives only while the thief keeps feeding it new receipts.

These schemes differ from fictitious receivables used to inflate revenue or collateral in financial statement fraud. In lapping and its cousins the receivables are real. The *cash collected on them* is what disappears, and the AR ledger is manipulated to hide that.

This reference covers the order-to-cash control environment, a scheme taxonomy, the mechanics and mathematics of lapping, other receivables schemes (fraudulent write-offs, credit memos, redirected remittances), accounting effects, detection and analytics, investigation and loss quantification, remediation, and prevention.

**Key Points**

- Lapping requires **both custody of remittances and the ability to post to the AR ledger** (or collusion between people who hold each function).
- Because the thief deposits what is recorded, **cash-level reconciliations such as bank reconciliations and proof of cash generally tie out under lapping**. Detection depends on customer-level evidence and on analyzing *how* payments are applied.
- At any point in a pure lapping scheme, stolen cash equals the overstatement of receivables. Under simplifying assumptions the scheme is bounded by the receipts the thief controls within the customers' detection interval.
- Lapping is fragile. It collapses when the perpetrator is absent, when customers receive independent statements, or when someone else posts cash.
- Fraudulent write-offs and credit memos clear the stolen balance from the books, so the theft can end without a trace in the aging.
- The most effective controls are segregation of duties, independent statement mailing and confirmation, lockbox or electronic collection, mandatory leave and rotation, and independent approval of write-offs and credits.
- Analytics that work: posting lag by user, remitter-versus-account mismatches, cross-customer applications, exact-amount matching between consecutive payments and prior balances, and DSO by portfolio.

### Foundational Concepts

#### The Fraud Tree and Where These Schemes Sit

*Refresher:* The Association of Certified Fraud Examiners (ACFE) classifies occupational fraud into **asset misappropriation**, **corruption**, and **financial statement fraud**. Under asset misappropriation, the cash branch includes **theft of cash receipts**, which has two schemes: *skimming* (theft before the receipt is recorded) and *cash larceny* (theft after it is recorded). Receivables schemes sit under skimming. The cash is taken off-book, and lapping is a technique to keep the resulting receivable looking normal.

#### The Order-to-Cash Cycle and Its Control Points

| Stage | Activity | Fraud-Relevant Control Point |
| --- | --- | --- |
| Customer set-up | Customer master data, credit terms, remit-to details | Unauthorized changes to addresses or bank details |
| Billing | Invoices issued, statements prepared | Independent statement generation and mailing |
| Remittance receipt | Mail, lockbox, remote deposit, ACH, wire, in-person | Custody; dual control; initial listing |
| Cash application | Matching receipts to invoices | Discretion to apply to any account |
| Deposit | Preparation and delivery of the bank deposit | Intact, daily, independent verification |
| Reconciliation | Bank reconciliation, subledger-to-GL tie-out, aging review | Independence from custody and posting |
| Collections | Dunning, calls, field collections | Cash accepted outside the normal channel |
| Adjustments | Credit memos, discounts, write-offs, reinstatements | Approval by someone without cash access |

#### Duties That Must Be Separated

Four functions are incompatible when combined: **authorization** (approving credits, write-offs, discounts), **custody** (handling cash and checks), **recording** (posting cash application and adjustments), and **reconciliation** (bank and subledger reconciliation). A fifth, **statement and dispute handling**, matters because a customer's complaint is the natural tripwire for diverted payments. When one person controls custody and recording, and also controls statements or reconciliations, lapping becomes feasible.

#### The Fraud Triangle and Fraud Diamond

*Refresher:* Donald Cressey's **fraud triangle** says fraud requires perceived non-shareable financial pressure, perceived opportunity, and rationalization. The **fraud diamond** adds *capability*: the position, knowledge, and temperament to commit and conceal the fraud.

Lapping perpetrators frequently rationalize the first diversion as a temporary "loan" ("I will repay it before anyone notices"). The treadmill then makes repayment harder. Long-tenured, trusted employees who "know the system" are overrepresented, and their capability comes from familiarity with customers, due dates, and posting practices [Inference, consistent with common casework patterns].

### Scheme Taxonomy

```mermaid
flowchart TD
    A[Receivables Schemes] --> B[Theft of customer payments]
    A --> C[Redirection of remittances]
    A --> D[Manipulation of balances]
    B --> B1[Unconcealed skimming]
    B --> B2[Lapping]
    B --> B3[Field collections kept]
    B2 --> B2a[Simple chain]
    B2 --> B2b[Partial-payment chain]
    B2 --> B2c[Chain reset with write-off or credit]
    B2 --> B2d[Related-customer or intercompany]
    C --> C1[Altered remit-to address]
    C --> C2[Lookalike bank account]
    C --> C3[Lockbox or ACH detail changes]
    D --> D1[Fraudulent write-offs]
    D --> D2[Fraudulent credit memos and discounts]
    D --> D3[Unapplied cash or suspense abuse]
    D --> D4[Credit-balance and dormant-account theft]
```

| Scheme | What Is Stolen | How It Is Hidden | What Is Misstated |
| --- | --- | --- | --- |
| Unconcealed skimming | Customer payment | Not hidden; relies on customers not noticing | AR overstated (open balance) |
| Lapping | Customer payment | Later payments applied to earlier accounts | AR overstated; equity overstated |
| Fraudulent write-off | Customer payment | Account cleared via bad debt or allowance | Bad debt expense overstated; cash lower than it should be |
| Fraudulent credit memo or discount | Customer payment | Account cleared via contra-revenue | Sales returns or discounts overstated |
| Redirected remittance | Customer payment | Customer pays elsewhere; account may be cleared by a false application | Cash lower than it should be |
| Credit-balance theft | Overpayment or refund due to the customer | Refund diverted or credit balance cleared | Liabilities misstated |

### Lapping in Detail

#### Mechanics

1. **First diversion.** The perpetrator removes Customer A's payment and does not deposit it. A's account still shows the open invoice.
2. **Cover.** When Customer B's payment arrives, the perpetrator applies it to A's account. A's balance clears. B's account now shows an open balance although B has paid.
3. **Chain extension.** Customer C's payment is applied to B's account, D's to C's, and so on. At each step the "open but paid" balance moves forward to the latest payer.
4. **Growth.** Whenever the perpetrator also diverts part of a new payment, the amount hidden grows. The overstated balance spreads across more accounts and needs more receipts to cover.
5. **Endgame.** The chain ends when the perpetrator is caught, repays the amount, leaves (often when the chain is about to fail), resets the chain with a write-off or credit memo, or runs out of receipts to apply.

```mermaid
sequenceDiagram
    participant A as Customer A
    participant B as Customer B
    participant C as Clerk
    participant L as AR Ledger
    participant K as Bank
    A->>C: Pays 4,000 in cash
    C->>C: Pockets cash, nothing deposited
    Note over L: A's invoice still shows open
    B->>C: Pays 6,500 by check
    C->>K: Deposits 6,500
    C->>L: Applies 4,000 to A and 2,500 to B
    Note over L: A cleared, B overstated by 4,000
    Note over K,L: Deposits equal postings, so cash reconciliations tie
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" role="img" aria-labelledby="lapTitle">
<title id="lapTitle">Lapping Chain: Payment Application Shift (svg_diagram)</title>
<rect x="0" y="0" width="860" height="380" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Lapping Chain: Payment Application Shift (svg_diagram)</text>
<text x="65" y="44" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Payments received</text>
<rect x="65" y="52" width="130" height="48" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="130" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">A pays</text>
<rect x="215" y="52" width="130" height="48" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="280" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">B pays</text>
<rect x="365" y="52" width="130" height="48" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="430" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">C pays</text>
<rect x="515" y="52" width="130" height="48" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="580" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">D pays</text>
<rect x="665" y="52" width="130" height="48" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="730" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">E pays</text>
<rect x="65" y="128" width="130" height="38" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<text x="130" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Pocketed</text>
<line x1="130" y1="100" x2="130" y2="126" stroke="#c0392b" stroke-width="1.8" marker-end="url(#lapArrowRed)" />
<text x="65" y="228" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Accounts credited</text>
<rect x="65" y="236" width="130" height="54" rx="6" fill="#e9f7ef" stroke="#1e8449" stroke-width="1.5" />
<text x="130" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">A account</text>
<text x="130" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">cleared by B's cash</text>
<rect x="215" y="236" width="130" height="54" rx="6" fill="#e9f7ef" stroke="#1e8449" stroke-width="1.5" />
<text x="280" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">B account</text>
<text x="280" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">cleared by C's cash</text>
<rect x="365" y="236" width="130" height="54" rx="6" fill="#e9f7ef" stroke="#1e8449" stroke-width="1.5" />
<text x="430" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">C account</text>
<text x="430" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">cleared by D's cash</text>
<rect x="515" y="236" width="130" height="54" rx="6" fill="#e9f7ef" stroke="#1e8449" stroke-width="1.5" />
<text x="580" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">D account</text>
<text x="580" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">cleared by E's cash</text>
<rect x="665" y="236" width="130" height="54" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<text x="730" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">E account</text>
<text x="730" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">still open (hidden loss)</text>
<line x1="280" y1="100" x2="132" y2="234" stroke="#333333" stroke-width="1.5" marker-end="url(#lapArrow)" />
<line x1="430" y1="100" x2="282" y2="234" stroke="#333333" stroke-width="1.5" marker-end="url(#lapArrow)" />
<line x1="580" y1="100" x2="432" y2="234" stroke="#333333" stroke-width="1.5" marker-end="url(#lapArrow)" />
<line x1="730" y1="100" x2="582" y2="234" stroke="#333333" stroke-width="1.5" marker-end="url(#lapArrow)" />
<text x="430" y="326" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Each payment is applied to the previous customer's account, so the open balance moves forward along the chain.</text>
<text x="430" y="346" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Cumulative stolen cash equals the overstated receivable at every point.</text>
</svg>

#### Variants

| Variant | Description | Why It Is Used |
| --- | --- | --- |
| Simple chain | Each payment applied wholly to the prior customer's account | Easiest to execute |
| Partial-payment chain | A payment is split across several earlier accounts | Fits unequal balances; allows new skimming |
| Chain reset | Write-off, credit memo, or discount clears the remaining overstated balance | Ends the chain without repayment |
| Related-customer lapping | Payments shift among affiliates or accounts of one parent | Makes mismatched remitters look legitimate |
| Check-to-cash conversion | Cash is removed from a deposit and checks substituted | Preserves deposit totals |
| Statement control | Perpetrator intercepts or alters customer statements | Allows longer cover lags |
| Delayed-deposit "float" | Receipts deposited late and used as short-term funds | Often the first stage, before true theft |
| Unapplied-cash parking | Payments held in suspense before eventual application | Buys time to build cover |
| Electronic variant | Altered remittance detail, refunds to personal cards, redirected bank details | Used where cash and checks are scarce |

#### A Mathematical Model of Lapping

*Notation:* let $R_t$ be cumulative cash actually received from customers by date $t$, $Dep_t$ cumulative deposits, $A_t$ cumulative credits posted to receivables for cash, and $O_t$ the overstatement of the receivables ledger. If the perpetrator posts credits equal to deposits and uses no write-offs or credit memos:

$$T_t = R_t - Dep_t$$



$$A_t = Dep_t$$



$$O_t = R_t - A_t = T_t$$

So **stolen cash equals the receivable overstatement** at every date. If the perpetrator also uses fraudulent write-offs ($W_t$) and fraudulent credit memos ($C_t$) to clear overstated balances:

$$O_t = T_t - W_t - C_t \qquad\Longleftrightarrow\qquad T_t = O_t + W_t + C_t$$

**Sustainability (simplified).** Suppose each customer would likely notice an open balance after an interval $\tau$, for example the statement cycle or dunning cycle. To avoid detection without intercepting statements, the perpetrator must apply later receipts to cover each diverted payment before $\tau$ elapses. If the average receipt rate the perpetrator controls is $\bar{r}$ per unit time, coverage requires approximately

$$\bar{r}\,\tau \;\ge\; O_t$$

That is, the overstatement cannot persistently exceed the receipts handled within one detection interval. This bound is a model under simplifying assumptions (uniform timing, no statement interception, no write-offs) and is not a guarantee. When $O_t$ approaches the limit, perpetrators often escalate by intercepting statements, adding write-offs or credits, or taking additional steps that raise the chance of detection [Inference].

**Example: Five-Customer Lapping Schedule**

A clerk at Delta Supply Co. opens mail, prepares deposits, and posts cash application. Five customers each owe at least the amount they pay. Day 1 is the first diversion.

| Day | Payer | Amount Received | Amount Deposited | Applied To (amounts) | New Theft | Cumulative Theft | Overstated Accounts After Posting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | A | $4,000 (cash) | $0 | none | $4,000 | $4,000 | A $4,000 |
| 8 | B | $6,500 (check) | $6,500 | A $4,000; B $2,500 | $0 | $4,000 | B $4,000 |
| 15 | C | $3,200 (check) | $2,000 | B $2,000 | $1,200 | $5,200 | B $2,000; C $3,200 |
| 22 | D | $5,000 (check) | $5,000 | B $2,000; C $3,000 | $0 | $5,200 | C $200; D $5,000 |
| 29 | E | $7,200 (check) | $5,400 | C $200; D $5,000; E $200 | $1,800 | $7,000 | E $7,000 |

**Checks on the numbers:**

- Total received: $4,000 + $6,500 + $3,200 + $5,000 + $7,200 = $25,900.
- Total deposited: $0 + $6,500 + $2,000 + $5,000 + $5,400 = $18,900.
- Cumulative theft: $25,900 − $18,900 = $7,000.
- Overstated receivable on Day 29: E $7,000, which equals the cumulative theft.
- At every date, deposits equal posted credits, so a bank reconciliation of receipts matches.

**Output (interpretation):** The cash trail looks clean in aggregate. The anomalies are at the customer level. Customers B, C, D, and E paid but show balances. Payments are applied to accounts of other customers. Posting lags for Customer A's invoice and for Customers B, C, and D are seven, seven, and 14 days. A customer-side comparison of what each customer paid and when, against the ledger, exposes it.

**Why lapping is easy to miss in aggregate.** An overstatement $O$ moves days sales outstanding (DSO) by

$$\Delta\text{DSO} = \frac{O}{\text{Credit sales}} \times 365$$

With $52,000 overstated against $6.0 million of annual credit sales, DSO rises by about 3.2 days. That is easy to dismiss as noise. If the same $52,000 sits in a clerk's portfolio of $600,000 of annual credit sales, the effect is about 31.6 days. Portfolio-level analysis therefore matters more than company-wide ratios.

### Other Receivables Schemes

#### Unconcealed Skimming of Receivables

In weak environments the perpetrator simply pockets payments and does not hide them. The account remains open, aging deteriorates, and the scheme usually ends when a customer complains or collections effort reaches the customer. This occurs where one person handles mail and posting, statements are infrequent, and no one reconciles customer-side evidence.

#### Fraudulent Write-Offs

The perpetrator keeps the payment and then writes off the receivable as uncollectible.

*Refresher:* Under the **allowance method**, estimated uncollectible accounts are expensed in advance (Dr Bad debt expense, Cr Allowance for doubtful accounts), and an actual write-off is recorded Dr Allowance, Cr Accounts receivable. Under the **direct write-off method**, the expense is recorded when the account is written off (Dr Bad debt expense, Cr AR).

**Mechanics and indicators:**

- Write-offs of customers who actually paid, often shortly after payment.
- Write-offs approved by the same person who handles cash, or approved with little review.
- Accounts written off, then re-opened ("reinstated") and paid again, creating a second round of theft.
- Write-offs concentrated by user, customer, or branch.
- Write-offs without collection agency referrals or normal dunning history.

Because write-offs under the allowance method do not hit expense when posted, they can be hidden inside normal allowance usage, which makes them harder to spot at the income statement level.

#### Fraudulent Credit Memos, Discounts, and Returns

The perpetrator clears the account with a credit memo, a discount, or a return, all recorded as contra-revenue. Indicators include credit memos with no matching return receipt, discounts outside terms, sequential gaps, round-amount credits, and credits issued to customers with recent payments.

#### Redirected Remittances

- **Altered remit-to or statement address:** payments go to a mailbox or address the perpetrator controls.
- **Lookalike bank account:** the perpetrator opens an account in a name similar to the company's (for example, a DBA) and deposits checks there, using forged or stamped endorsements.
- **Bank-detail changes:** for electronic receipts, changes to receiving account details in customer instructions or master data.
- **Intercepted lockbox or remote-deposit images:** misuse of remote deposit capture by endorsing and depositing customer checks to a personal account.

Where the checks never reach the company's account, the corresponding AR is often cleared through a false application, a write-off, or a credit memo.

#### Credit Balances and Dormant Accounts

Accounts with customer overpayments (credit balances) or dormant balances are attractive. The perpetrator can issue a refund to themselves, to a lookalike payee, or clear the credit through false transfers. Such balances may also be reportable as unclaimed property in many jurisdictions, creating a compliance issue in addition to the loss [verify jurisdictional rules].

#### Field and Counter Collections

Collectors and counter staff who accept cash from customers and fail to remit or record it commit a form of skimming. Where the AR entry is later cleared through write-off or credit, the pattern merges with the schemes above.

#### Customer Collusion

A customer may receive unauthorized discounts, false credits, or extended terms in exchange for kickbacks. This also falls under corruption schemes. In a lapping context, a customer who agrees not to complain, or who pays another party's balance, can extend the chain.

### Accounting Effects and Journal Entries

**Example: Where Each Scheme Shows Up**

Assume a customer owes and pays $1,000 in cash, which the perpetrator keeps. Tax effects are ignored.

| Scenario | Entries on Concealment | Effect on Assets and Income | Where It Shows |
| --- | --- | --- | --- |
| Correct receipt | Dr Cash 1,000; Cr AR 1,000 | None | n/a |
| Unconcealed skimming | None | AR overstated 1,000; equity overstated 1,000 | Aging; customer complaints |
| Lapping (while chain is live) | Later receipts applied to the customer's account | AR overstated by the chain's open balance; equity overstated by the same amount | Customer-level mismatches; posting lag |
| Fraudulent write-off (allowance method) | Dr Allowance 1,000; Cr AR 1,000 | AR correct; cash lower than it should be; allowance depleted | Allowance rollforward; write-off pattern |
| Fraudulent write-off (direct method) | Dr Bad debt expense 1,000; Cr AR 1,000 | Expense overstated 1,000; cash lower than it should be | Bad debt expense |
| Fraudulent credit memo | Dr Sales returns and allowances 1,000; Cr AR 1,000 | Contra-revenue overstated 1,000 | Return and credit trends |

**Discovery entries (reclassification of concealed theft as a loss).**

Assume that at discovery the ledger is overstated by $52,000, fraudulent write-offs charged to the allowance total $18,000, and fraudulent credit memos total $6,500.

| Component | Entry |
| --- | --- |
| Overstated receivables | Dr Loss from employee theft 52,000; Cr Accounts receivable 52,000 |
| Fraudulent write-offs | Dr Loss from employee theft 18,000; Cr Allowance for doubtful accounts 18,000 |
| Fraudulent credit memos | Dr Loss from employee theft 6,500; Cr Sales returns and allowances 6,500 |
| Total loss recognized | Dr Loss 76,500 |

The total loss equals the cash stolen:

$$L = O_T + W_f + C_f = 52{,}000 + 18{,}000 + 6{,}500 = 76{,}500$$

where $W_f$ and $C_f$ are the *fraudulent* portions of write-offs and credit memos. A separate entry may recognize an insurance recovery when it meets the recognition criteria (see Financial Reporting below).

**Allowance and aging distortions.** Overstated balances age along with the chain, and their misleading payment history distorts collectibility estimates. Expected credit loss models, such as CECL, rely on historical loss experience and aging, so manipulated balances can bias reserve calculations.

### Detection Framework

#### Behavioral and Environmental Red Flags

ACFE research consistently identifies the following behavioral indicators across occupational fraud:

- Living beyond apparent means.
- Financial difficulties, addiction, or family problems.
- Close relationships with customers.
- Control issues: refusing to take vacation, share duties, or accept rotation, and insisting on handling mail or posting personally.
- Working unusual hours.
- Defensiveness or irritability when questioned.

Environmental red flags include one person controlling custody, posting, and statements, no mandatory leave, no independent reconciliation, infrequent or internally mailed statements, and a pattern of unexplained customer complaints about balances.

#### Transactional and Documentary Red Flags

- **Posting lag:** long gaps between the date a payment was received and the date it was applied.
- **Remitter-account mismatch:** the payer named on the check differs from the account credited. Legitimate causes include affiliates, factoring, and payments on behalf of others.
- **Cross-customer or split applications:** one receipt applied across several accounts without remittance support.
- **Exact-amount matching:** a payment equal to the prior customer's open balance.
- **Aging anomalies:** old balances that disappear on unusual dates, or paid customers with open balances.
- **Unapplied-cash growth or long-aged suspense items.**
- **Write-offs and credit memos** initiated and approved by the same person, or concentrated by user.
- **Deposit composition changes:** checks replacing cash, or changes in deposit timing.
- **Customer complaints and dispute logs** that cite payments the company shows as unpaid.
- **Check endorsement irregularities** and checks deposited to unfamiliar accounts.

#### Analytical Procedures

- DSO and aging trends by clerk, collector, branch, and customer group.
- Days-to-deposit statistics (receipt date to bank credit date).
- Comparison of lockbox, bank, and remittance advice data with applications.
- Rollforward of the allowance and write-off patterns by user.
- Customer-level payment history compared with the invoice-level application.

*Refresher:* A **proof of cash** reconciles opening balance, receipts, disbursements, and closing balance for a period between bank and book records. It tests receipts and disbursements separately. In a pure lapping scheme the receipts recorded equal receipts deposited, so a proof of cash does not detect the scheme. It would detect unconcealed larceny in which the thief posts the full receipt but deposits less.

#### Confirmations and Customer-Side Evidence

*Refresher:* A **positive confirmation** asks the customer to respond with the balance or to state disagreement. A **negative confirmation** asks for a response only if the customer disagrees. For detecting lapping, positive confirmations are far stronger.

- Confirmations must be sent and received under the control of someone independent of cash and posting. Mailing through the suspected employee, or with addresses that employee supplied, defeats the procedure.
- Select customers using analytics: recent payers with open balances, accounts cleared shortly after another customer's payment, and customers in the suspected portfolio.
- Add **cash-received-after-confirmation-date** testing.
- Ask for remittance proof (cancelled check images or bank advice) when customers dispute balances.

#### Data Analytics

**Example: Posting Lag by User**

```sql
-- Illustrative query; date arithmetic and function names vary by database
SELECT posted_by,
       COUNT(*) AS payments,
       AVG(posted_date - received_date) AS avg_posting_lag_days,
       MAX(posted_date - received_date) AS max_posting_lag_days
FROM cash_receipts
GROUP BY posted_by
ORDER BY avg_posting_lag_days DESC;
```

**Example: Remitter-Account Mismatch**

```sql
-- Mismatches can be legitimate (affiliates, parents, factoring); treat as leads
SELECT r.receipt_id, r.remitter_name, c.customer_name, a.applied_amount, r.posted_date
FROM cash_receipts r
JOIN cash_applications a ON a.receipt_id = r.receipt_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE UPPER(TRIM(r.remitter_name)) <> UPPER(TRIM(c.customer_name));
```

**Example: Receipts Applied Across Multiple Customers**

```sql
SELECT a.receipt_id,
       COUNT(DISTINCT a.customer_id) AS customers_credited,
       SUM(a.applied_amount) AS total_applied
FROM cash_applications a
GROUP BY a.receipt_id
HAVING COUNT(DISTINCT a.customer_id) > 1
ORDER BY customers_credited DESC;
```

**Example: Python Cross-Application and Shortfall Analysis**

This applies to the Delta Supply schedule. It compares what customers sent with what was deposited and measures how much of each receipt was applied to other customers' accounts.

```python
# Illustrative only; behavior and formatting may vary by pandas version.
import pandas as pd

payments = pd.DataFrame({
    "pay_id":    ["P1", "P2", "P3", "P4", "P5"],
    "day":       [1, 8, 15, 22, 29],
    "payer":     ["A", "B", "C", "D", "E"],
    "received":  [4000, 6500, 3200, 5000, 7200],
    "deposited": [0, 6500, 2000, 5000, 5400],
})

apps = pd.DataFrame({
    "pay_id":     ["P2", "P2", "P3", "P4", "P4", "P5", "P5", "P5"],
    "applied_to": ["A",  "B",  "B",  "B",  "C",  "C",  "D",  "E"],
    "amount":     [4000, 2500, 2000, 2000, 3000, 200,  5000, 200],
})

apps = apps.merge(payments[["pay_id", "payer"]], on="pay_id")
cross = (apps[apps["applied_to"] != apps["payer"]]
         .groupby("pay_id")["amount"].sum().rename("cross_applied"))

out = payments.merge(cross, on="pay_id", how="left")
out["cross_applied"] = out["cross_applied"].fillna(0).astype(int)
out["shortfall"] = out["received"] - out["deposited"]
out["cross_share"] = (out["cross_applied"] / out["received"]).round(3)

cols = ["pay_id", "payer", "received", "deposited",
        "shortfall", "cross_applied", "cross_share"]
print(out[cols].to_string(index=False))
print("Total shortfall:", out["shortfall"].sum())
```

**Output (illustrative):**



```
pay_id payer  received  deposited  shortfall  cross_applied  cross_share
    P1     A      4000          0       4000              0        0.000
    P2     B      6500       6500          0           4000        0.615
    P3     C      3200       2000       1200           2000        0.625
    P4     D      5000       5000          0           5000        1.000
    P5     E      7200       5400       1800           5200        0.722
Total shortfall: 7000
```

A high and persistent cross-application share for one user, combined with receipts that exceed deposits, is a strong lead. The total shortfall ties to the $7,000 cumulative theft in the schedule. In a real dataset, "received" is rarely available internally, so it must be reconstructed from customer remittance evidence, lockbox images, or bank data. Queries and code are illustrative, and behavior varies by system and version.

### Investigation and Loss Quantification

#### Workflow

*Refresher:* **Predication** is the totality of circumstances that would lead a reasonable, professionally trained, and prudent individual to believe a fraud has occurred, is occurring, or will occur. Investigations should not begin without it.

```mermaid
flowchart TD
    A[Red flag or tip] --> B{Predication established?}
    B -- No --> C[Document and monitor]
    B -- Yes --> D[Engage counsel and define scope]
    D --> E[Preserve AR, deposit, mail, email, and CCTV records]
    E --> F[Covert analytics: lag, mismatch, cross-application, DSO by portfolio]
    F --> G[Obtain independent evidence: bank images, lockbox data, customer remittances]
    G --> H[Build payment-tracing matrix]
    H --> I{Pattern consistent with lapping or related scheme?}
    I -- No --> J[Revise hypothesis or close with documentation]
    I -- Yes --> K[Interview witnesses, then suspect]
    K --> L[Quantify loss]
    L --> M[Report, recover, remediate controls]
```

#### The Payment-Tracing Matrix

The core analytic is a matrix with one row per payment, built from *independent* sources:

| Column | Source |
| --- | --- |
| Payer and amount actually paid | Customer cancelled checks, bank advices, or remittance copies |
| Date paid | Customer records |
| Deposit date and amount | Bank deposit images and statements |
| Account(s) credited and dates | AR subledger audit trail |
| Posting user | System log |
| Difference (paid minus deposited) | Calculated |
| Other adjustments (write-offs, credit memos) | Adjustment registers |

The reconstruction proceeds by selecting accounts that show the symptoms (late postings, mismatched payers, cleared-then-reopened balances), tracing each payment through to the bank, and building the chain forward and backward in time until the first uncovered diversion is identified.

#### Loss Quantification

**Direct method.**

$$L = \sum_{t}(R_t - Dep_t)$$

**Reconciliation check.**

$$L = O_T + W_f + C_f$$

Both approaches should reconcile. If the direct method produces a larger loss than the ledger overstatement plus fraudulent write-offs and credits, there may be additional diversions through other channels (redirected remittances, unrecorded sales). If it produces a smaller number, some overstatement may reflect error or legitimate disputes.

| Method | Basis | Typical Use |
| --- | --- | --- |
| Direct tracing | Customer and bank evidence versus applications | Primary method for lapping |
| Ledger-based reconstruction | AR overstatement plus fraudulent adjustments | Cross-check on the direct method |
| Comparison with peer portfolios or prior periods | Collections ratios, DSO, write-off rates | When direct evidence is incomplete |
| Net worth or expenditure methods | Unexplained increase in the suspect's wealth | Corroboration only |

The net worth method estimates unexplained income:

$$\text{Unexplained income} = \Delta\text{Net worth} + \text{Living expenses} - \text{Known legitimate income}$$

It is circumstantial and generally used to corroborate, not to stand alone.

#### Interviews and Procedure

- Interview neutral third parties and corroborating witnesses first (customer service staff, credit managers, affected customers), then possible accomplices, and the primary suspect last.
- Seek an admission-seeking interview only after the evidence is analyzed and the loss estimate is stable.
- Engage legal counsel early. In some jurisdictions, corporate counsel gives an **Upjohn warning** to clarify that counsel represents the company and the privilege belongs to the company.
- In unionized settings, employees may have representation rights in investigatory interviews (for example, *Weingarten* rights in the United States).
- Privacy law, including GDPR and equivalents, may restrict monitoring and data review. Requirements vary by jurisdiction.
- Preserve evidence promptly: system audit logs, CCTV, email, and mail logs are often overwritten on schedules.
- Avoid statements that create defamation or wrongful termination exposure.

### Financial Reporting, Legal, and Remediation Considerations

- **Error correction:** If prior-period statements are materially misstated because of the concealed overstatement, US GAAP (ASC 250) and IFRS (IAS 8) require correction of errors. Immaterial errors are corrected in the current period. SEC Staff Accounting Bulletin 99 notes that qualitative factors such as concealment and management involvement can make small misstatements material.
- **Loss recognition and recovery:** Record the loss when identified. Under US GAAP an insurance recovery is generally recognized when realization is probable, limited to the loss recognized. IFRS (IAS 37) requires reimbursement to be virtually certain. Policy terms and facts matter.
- **Internal control reporting:** For public companies, Sarbanes-Oxley Section 302 requires certifying officers to disclose to the auditors and audit committee any fraud, material or not, that involves management or employees with a significant role in internal control over financial reporting. Section 404 addresses management's assessment of internal control. Control deficiencies that allowed lapping should be evaluated for severity.
- **Customers:** Correct statements and communicate with affected customers in a coordinated, legally reviewed way. Customers may have been dunned or credit-restricted improperly.
- **Insurance:** Crime or fidelity coverage typically requires timely notice and a documented proof of loss. Terms vary.
- **Tax:** Theft losses are generally deductible in the period discovered, reduced by any reasonable prospect of recovery. Rules vary by jurisdiction, so tax advice is needed.
- **Referral and recovery:** Decisions on criminal referral, civil recovery, restitution, and employment action should involve counsel.

### Prevention and Control Design

#### Control Matrix

| Control | Primary Scheme Addressed | Type |
| --- | --- | --- |
| Lockbox or electronic collection so staff never handle payments | Skimming, lapping | Preventive |
| Dual control when opening mail, with an independent initial remittance list | Skimming, lapping | Preventive |
| Separate cash application from custody, deposit, and reconciliation | Lapping | Preventive |
| Independent preparation and mailing of customer statements showing recent payments | Lapping | Preventive and detective |
| Periodic independent positive confirmations, including recent payers | Lapping, write-off theft | Detective |
| Mandatory leave (consecutive days) and rotation, with duties performed by others and no remote access | Lapping | Detective |
| Independent approval of credit memos, discounts, and write-offs | Write-off and credit schemes | Preventive |
| Review of post-write-off activity and reinstated accounts | Write-off schemes | Detective |
| Daily intact deposits matched to remittance lists | Skimming, larceny | Preventive and detective |
| Review of unapplied-cash and suspense aging | Lapping, parking schemes | Detective |
| Restriction and dual approval for changes to remit-to addresses and bank details | Redirection | Preventive |
| Restrictive endorsement ("for deposit only") on receipt | Check diversion | Preventive |
| Independent bank reconciliation, with additional customer-level matching | All receipts schemes | Detective |
| Continuous analytics: lag, mismatch, cross-application, DSO by portfolio | All schemes | Detective |
| Hotline and tip management | All schemes | Detective |
| Fidelity bond or crime insurance | All schemes | Risk transfer |

*Refresher:* The **COSO Internal Control, Integrated Framework (2013)** has five components (control environment, risk assessment, control activities, information and communication, monitoring) and 17 principles, including a principle on assessing fraud risk. Receivable controls fall primarily under control activities, while the perception of detection and consistent consequences reinforce the control environment.

#### Duties That Should Not Be Combined

| Combination | Risk |
| --- | --- |
| Opening mail and posting cash application | Lapping and skimming |
| Cash application and approving credits or write-offs | Clearing diverted balances |
| Cash application and statement mailing | Intercepting customer notices |
| Collections and cash application | Accepting payments and hiding them |
| Cash application and bank reconciliation | Reconciling one's own work |
| Customer master changes and cash application | Redirecting or masking payments |

#### Small-Organization Compensating Controls

When one or two people hold all duties, compensating controls include owner review of bank statements and deposit images, owner opening of mail at random intervals, independent mailing of statements, direct customer contact on a sample basis, and mandatory leave with owner review of the books during absence.

#### Technology Considerations

Automated cash application and AI-assisted matching reduce manual discretion, but they introduce new risks: rule tables that can be edited, exception queues that a single user can clear, and override permissions. Controls should cover change management over matching rules, review of exception queues by an independent person, and logging of manual overrides. The overall effect of automation on lapping risk is context-dependent [Inference].

### Industry Patterns

- **Wholesale, distribution, and manufacturing:** Long-standing trade accounts, check payments by mail, and clerks who know customers well.
- **Healthcare:** Patient payments, insurance remittances, and credit balances.
- **Utilities and local government:** Counter payments, fee collections, and legacy cash handling.
- **Professional services and property management:** Client trust or rent receipts and a small back office.
- **Nonprofits and membership organizations:** Pledge and dues receivables with limited oversight.
- **Small businesses:** Single bookkeeper with all duties.

### Common Pitfalls and Misconceptions

- **"The bank reconciliation ties, so cash is safe."** Lapping preserves deposit totals. Only customer-level evidence exposes it.
- **"Statements and confirmations protect us."** Only if prepared, mailed, and received independently of the person who handles cash and posting.
- **"Lapping can run forever."** The scheme is fragile, but long-running lapping has occurred when statements were intercepted, customers rarely checked balances, or the scheme was periodically reset.
- **"A write-off is a normal business event."** Write-offs of customers who paid are a standard concealment technique and should be tested by independent review.
- **"Mismatched remitters always mean fraud."** Affiliates, parents, factors, and agents legitimately pay other parties' invoices. Treat mismatches as leads that need documentary support.
- **"Large losses come from large receipts."** Small repeated diversions in a long-tenured clerk's portfolio can accumulate to significant amounts.
- **"Company-wide DSO will show it."** Aggregate ratios may mask overstatements concentrated in one portfolio.
- **Interviewing too early.** An early interview can alert the suspect and lead to destruction of evidence.
- **Ignoring non-sales receipts and credit balances.** Overpayments, refunds, and dormant accounts often have weaker oversight.

**Conclusion**

Lapping and related receivables schemes convert a simple theft of customer payments into a long-running concealment problem. The thief hides the missing cash in the AR ledger by shifting later receipts across accounts, or by clearing balances with write-offs and credit memos. Because deposits and postings agree, traditional cash reconciliations often pass, and detection depends on customer-level evidence, how payments are applied, posting timing, and independent statements and confirmations. The theft equals the receivable overstatement, plus any amounts hidden through fraudulent adjustments. That identity supports both investigation and quantification. Prevention rests on separating custody, posting, authorization, and reconciliation, collecting through lockboxes or electronic channels, mailing statements independently, requiring leave and rotation, independently approving credits and write-offs, and running analytics that target the signatures of lapping.

**Related Topics**

- Skimming and unrecorded sales
- Cash larceny from deposits and registers
- Check tampering, forged endorsements, and lookalike accounts
- Fraudulent disbursement schemes (billing, payroll, expense reimbursement)
- Fictitious receivables and revenue recognition fraud
- Accounts receivable confirmation and audit procedures
- Proof of cash and bank reconciliation techniques
- Customer credit balances, refunds, and unclaimed property
- Digital analysis and continuous monitoring of AR and cash application
- Segregation of duties design and compensating controls
- Fraud risk assessment and the COSO framework
- Fraud interview and admission-seeking techniques
- Loss quantification and litigation support
- Fidelity bonds, crime insurance, and recovery
- Whistleblower programs and hotlines