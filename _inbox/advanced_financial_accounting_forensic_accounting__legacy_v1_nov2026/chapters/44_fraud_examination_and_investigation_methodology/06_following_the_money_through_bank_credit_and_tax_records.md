## Following the Money through Bank, Credit, and Tax Records


### Scope and Purpose

Following the money is the core investigative technique of forensic accounting. Every fraud has to move, hide, spend, or report funds, and each of those actions leaves a trace in third-party records. Three record families give the strongest independent evidence:

| Record family | Question it answers | Typical custodian |
| --- | --- | --- |
| Bank records | Where did the money actually go? | Banks, credit unions, payment processors |
| Credit records | What did the subject owe, borrow, and represent to lenders? | Credit bureaus, lenders, courts, public registries |
| Tax records | What did the subject tell the government they earned and owned? | Taxpayer, IRS (under statutory restrictions), payers of information returns |

The legal discussion below reflects U.S. federal law. State law and other jurisdictions vary, so confirm the current rules with counsel before acting.

**Key Points**

- Third-party records (bank, lender, government) are more reliable than records the subject controls, because the subject cannot easily alter them.
- No single record family is sufficient. The value comes from reconciling the three and examining the variances.
- Method and admissibility matter as much as analysis. Records obtained improperly can be excluded or can expose the examiner to liability.

---

### Foundations: Sources and Applications of Funds

A person's financial footprint balances. Funds received (sources) must equal funds used (applications) plus any change in cash on hand:

$$\text{Sources of Funds} = \text{Applications of Funds} + \Delta\,\text{Cash}$$

- **Sources:** wages, business receipts, loan proceeds, asset sales, gifts, inheritances, drawdown of savings.
- **Applications:** living expenses, purchases of assets, loan repayments, investments, increases in cash.

Fraud examiners exploit this identity in two ways:

1. **Unexplained applications.** If a subject's documented applications exceed their documented sources, an undisclosed source of funds exists.
2. **Unexplained sources.** If funds entered an account and cannot be tied to a legitimate source, they may be proceeds of fraud, concealed income, or laundered money.

---

### Legal and Procedural Framework for Obtaining Records

The method of acquiring records determines whether they can be used. The main mechanisms in U.S. practice:

| Mechanism | Who can use it | Key notes |
| --- | --- | --- |
| Voluntary consent or authorization | Employer, client, account holder, examiner with written consent | Fastest route. Consent must be informed and documented. |
| Civil subpoena or discovery request | Parties in civil litigation | Bank records usually require notice to the account holder. |
| Grand jury or administrative subpoena | Prosecutors, regulators | The Right to Financial Privacy Act (RFPA) exempts grand jury subpoenas from its notice and challenge procedures. |
| RFPA process | Federal government authorities | Generally requires customer notice and an opportunity to challenge. It has statutory exceptions. |
| Search warrant | Law enforcement | Requires probable cause. |
| Fair Credit Reporting Act (FCRA) permissible purpose | Anyone obtaining consumer reports | Access requires a statutory permissible purpose, such as a court order or the consumer's written instruction. |
| Internal Revenue Code (IRC) § 6103 and taxpayer consent | IRS, taxpayer, authorized representatives | Returns are confidential. Third parties generally obtain them through the taxpayer or through court process. |

**Foundational legal concepts**

- **Bank Secrecy Act (BSA).** The BSA requires financial institutions to keep records and file reports that have a high degree of usefulness in criminal, tax, and regulatory matters. Banks generally retain relevant records for five years under 31 CFR 1010.430.
- ***United States v. Miller*, 425 U.S. 435 (1976).** The Supreme Court held that a depositor has no Fourth Amendment reasonable expectation of privacy in bank records held by the bank. Congress responded with the RFPA in 1978.
- **SAR confidentiality.** Suspicious Activity Reports are confidential under 31 U.S.C. § 5318(g)(2). A bank cannot disclose that a SAR exists, and examiners should not expect to obtain one through discovery.
- **Authentication and admissibility.** Business records are commonly admitted under the business-records hearsay exception (Federal Rule of Evidence 803(6)), authenticated by a custodian certification under Rule 902(11). Obtain a custodian certification with every records production.
- **Chain of custody.** Log the receipt date, source, method, hash value of electronic files, and every transfer. Work from copies and keep originals sealed.

**Example: records request specification**

A well-drafted request to a bank names the following:

1. Account numbers and signers, with the date range.
2. Account-opening documents (signature cards, identification, resolutions, beneficial ownership certification).
3. Monthly statements.
4. Deposit tickets and deposited items, front and back.
5. Paid checks, front and back.
6. Wire and ACH detail, including originator and beneficiary data.
7. Cashier's check and money order purchase records.
8. Loan files.
9. Safe-deposit box entry logs.
10. Online-banking access logs.

---

### Bank Records

#### Record Types and What Each Reveals

| Record | Investigative value |
| --- | --- |
| Signature card and account-opening file | Authorized signers, stated business purpose, identification, addresses, tax ID, expected activity |
| Monthly statements | Running balance, deposit and withdrawal patterns, account velocity |
| Deposit tickets and deposited items | Source of each deposit: whose check, whether cash, and any cash-back |
| Paid checks, front and back | Payee, memo, endorsements, second endorsers, depositing institution |
| Wire transfer records | Originator, beneficiary, intermediary banks, free-text instructions, jurisdictions |
| Cashier's checks and money orders | Purchaser and remitter, funding source, payee, which often conceals the purchaser's identity |
| Loan and credit files | Financial statements submitted, collateral, stated source of repayment |
| Safe-deposit box records | Access dates and times, frequency, and correlation with large cash events |
| Debit, ATM, and card records | Location, spending, and travel evidence |
| Online-banking logs | IP addresses, device identifiers, and timestamps that can tie an account to a person |

#### Regulatory Reports That Create Additional Trails

- **Currency Transaction Report (CTR).** Financial institutions file a CTR for cash transactions exceeding $10,000 in one business day, aggregated across the same person or account holder (31 CFR 1010.311 and 1010.313).
- **Suspicious Activity Report (SAR).** Banks must file when a transaction involves at least $5,000 and the institution suspects illegal activity, evasion of the BSA, or no apparent lawful purpose (31 CFR 1020.320). Money services businesses have a $2,000 threshold. Details are confidential.
- **Structuring.** Breaking cash transactions up to avoid a CTR is a federal crime under 31 U.S.C. § 5324, even when the underlying funds are legal.
- **Form 8300.** Businesses receiving more than $10,000 in cash in a trade or business report it (IRC § 6050I and 31 U.S.C. § 5331). It is a useful trail for large cash purchases such as vehicles, boats, and jewelry.
- **FBAR (FinCEN Form 114).** U.S. persons report foreign financial accounts when the aggregate maximum value exceeds $10,000 at any time in the year. A non-filed FBAR is itself a red flag for offshore concealment.
- **Report of International Transportation of Currency or Monetary Instruments (CMIR, FinCEN Form 105).** Required when physically moving more than $10,000 across the U.S. border.
- **Recordkeeping for funds transfers and instruments.** Institutions keep transfer information for transmittals of $3,000 or more (the "travel rule," 31 CFR 1010.410) and records of cash purchases of monetary instruments from $3,000 to $10,000 (31 CFR 1010.415).

#### Core Analytical Techniques

**1. Deposit analysis.** Classify every deposit as payroll, customer receipts, transfers between the subject's own accounts, loan proceeds, cash, refunds, or unknown. The "unknown" and "cash" buckets receive the most attention.

**2. Check and endorsement analysis.** Review the back of deposited items for third-party endorsements and for checks payable to one party but deposited into an account of another. Altered payees, split deposits, and checks cashed through an intermediary point to diversion.

**3. Transfer and layering analysis.** Build a transaction graph in which nodes are accounts and edges are transfers. Look for:

- Pass-through accounts where inflows are quickly followed by near-equal outflows.
- Circular flows that return to the origin.
- Rapid movement through multiple entities and jurisdictions.
- Transfers to related parties without business purpose.

**4. Proof of cash.** Reconcile beginning cash, receipts, disbursements, and ending cash across the books and the bank for a period. Variances reveal unrecorded receipts, unrecorded disbursements, or altered records.

**5. Tracing commingled funds.** When misappropriated money is mixed with legitimate funds in one account, courts use tracing conventions. The **lowest intermediate balance rule** limits the traceable amount of tainted funds to the lowest balance in the account after the tainted funds were deposited.

**Example: lowest intermediate balance rule**

| Event | Account balance |
| --- | --- |
| Opening balance (own funds) | $10,000 |
| Deposit of $50,000 misappropriated funds | $60,000 |
| Personal withdrawals of $45,000 | $15,000 |
| Deposit of $30,000 legitimate funds | $45,000 |

The lowest balance after the tainted deposit was $15,000. Under this rule, at most $15,000 of the remaining balance is traceable to the misappropriated funds. The later $30,000 legitimate deposit does not restore the amount lost. Rules for tracing (this rule, first-in-first-out, or pro rata) differ by jurisdiction and claim type, so confirm with counsel which applies.

#### Red Flags in Bank Records

| Red flag | Possible meaning |
| --- | --- |
| Repeated cash deposits just below $10,000 | Structuring [Inference: a heuristic band such as $8,000 to $9,999 is an investigative convention, not a legal test] |
| Deposits and withdrawals of round amounts | Fabricated or accommodation transactions |
| Rapid in-and-out movement | Pass-through account or layering |
| Activity inconsistent with stated business | Shell company or nominee account |
| Checks payable to the subject's own related entities | Diverted funds |
| Frequent transfers between accounts with matching amounts and a float lag | Check kiting |
| Dormant account suddenly active | Account reactivated for a scheme |
| Payee names similar to genuine vendors | Fictitious vendor schemes |
| Funds routed to high-risk jurisdictions | Concealment or laundering |

#### Python Example: Flagging Structuring Patterns

```python
import pandas as pd

tx = pd.read_csv("bank_transactions.csv", parse_dates=["date"])

# Keep cash deposits only
cash = tx[(tx["type"] == "CASH_DEPOSIT") & (tx["amount"] > 0)].copy()

# CTR aggregation is per business day, so sum per account per day
daily = (
    cash.groupby(["account_id", cash["date"].dt.normalize()])["amount"]
    .sum()
    .reset_index(name="daily_cash")
    .rename(columns={"date": "day"})
    .sort_values("day")
)

# Flag days in the heuristic band just under the reporting threshold
daily["near_threshold"] = daily["daily_cash"].between(8000, 9999.99).astype(int)

# Count near-threshold days in a rolling 30-day window per account
flags = (
    daily.set_index("day")
    .groupby("account_id")["near_threshold"]
    .rolling("30D")
    .sum()
    .reset_index(name="near_threshold_days_30d")
)

suspects = flags[flags["near_threshold_days_30d"] >= 3]
print(suspects.sort_values("near_threshold_days_30d", ascending=False).head())
```

**Output**

```text
   account_id        day  near_threshold_days_30d
17      AC-204 2026-03-14                      5.0
16      AC-204 2026-03-12                      4.0
15      AC-204 2026-03-09                      3.0
```

This output is illustrative. Rolling-window grouping behavior may vary across pandas versions, and flagged accounts are leads for human review, not conclusions.

---

### Credit Records

#### Record Types

- **Consumer credit reports.** Tradelines (open and closed accounts), balances, payment history, inquiries, collections, public records, and address and employer history.
- **Business credit reports.** Vendor payment performance, public filings, liens, and judgments.
- **Loan applications and supporting files.** Mortgage applications (the Uniform Residential Loan Application), small business loan applications, and personal financial statements such as SBA Form 413.
- **Public registries.** Uniform Commercial Code (UCC) filings that identify collateral, recorded mortgages and deeds, federal and state tax liens, judgments, and bankruptcy filings.
- **Credit card and merchant statements.** Spending patterns, cash advances, balance transfers, and merchant-processing volumes.

#### Access Under the Fair Credit Reporting Act (FCRA)

The FCRA (15 U.S.C. § 1681 et seq.) limits who can obtain a consumer report. A person must have a permissible purpose, which includes a court order, written instructions from the consumer, or certain legitimate business needs (§ 1681b). An examiner without a permissible purpose should not pull a credit report, and doing so can create liability. Common compliant routes are the subject's written authorization, counsel-issued process, or law enforcement process. Business credit and public records are not subject to the same consumer limits, but confirm applicable state rules.

#### Analytical Uses

1. **Representation versus reality.** Compare what the subject represented on a loan application (income, assets, employment, debts) against bank statements, tax returns, and the credit file. Overstated income or omitted liabilities can support charges such as false statements to a financial institution (18 U.S.C. § 1014) or bank fraud (18 U.S.C. § 1344).
2. **Hidden liabilities and hidden assets.** Debts on a credit report that do not appear on a personal financial statement suggest omission. Loans and liens can also point to assets the subject owns but has not disclosed, such as secured vehicles, equipment, and real estate.
3. **Lifestyle versus declared income.** Large monthly payments with a declared income too low to support them indicate unreported income.
4. **Inquiry and new-account patterns.** Many hard inquiries and new accounts in a short window can indicate bust-out fraud or identity misuse. A bust-out is a scheme in which the borrower builds credit, then maxes out credit lines with no intent to repay.
5. **Identity inconsistencies.** Multiple Social Security numbers, mismatched dates of birth, many addresses, and a thin file with high limits can indicate synthetic identity fraud.
6. **Bankruptcy filings.** Schedules and the Statement of Financial Affairs are filed under penalty of perjury. Comparing them to bank and tax records can expose concealed assets, preferential transfers, and false oaths.

**Example: loan application versus tax return**

A borrower stated $420,000 of annual business income on a loan application. The same year's tax return reports net business income of $130,000, and bank deposits support roughly $140,000 of receipts. The variance between the stated and documented income is:

$$\text{Variance} = \frac{420{,}000 - 130{,}000}{130{,}000} \approx 223\%$$

A variance this large between the two representations is a strong lead, but it requires inquiry into the borrower's explanation before any conclusion.

---

### Tax Records

#### Record Types

| Record | Purpose in an investigation |
| --- | --- |
| Form 1040 with schedules (C, E, D, SE) | Individual income, business and rental activity, gains |
| Forms 1120, 1120-S, 1065 and Schedule K-1 | Entity income and flow-through to owners |
| Schedule M-1 or M-3 | Reconciliation of book income to taxable income |
| W-2, 1099-NEC, 1099-MISC, 1099-K, 1099-INT, 1099-DIV, 1099-B | Third-party reports of income paid to the subject |
| Form 8300 | Cash received in a trade or business |
| Form 8938 and FBAR | Foreign assets and accounts |
| Form 4506 (copy of return) and Form 4506-T (transcript request) | Taxpayer-authorized access to returns and transcripts |
| Form 8821 and Form 2848 | Authority for a third party to inspect or represent |

IRS transcript types include the return transcript (as filed), account transcript (assessments, payments, adjustments), wage and income transcript (information returns reported by payers), and record of account. The wage and income transcript is valuable because it shows what third parties reported to the IRS, independent of what the taxpayer reported.

#### Information Return Thresholds (Current Rules)

Reporting thresholds matter because a payment below the threshold will not generate an information return, which limits the usefulness of that record for detecting unreported income. Under the One Big Beautiful Bill Act, the Form 1099-K threshold returns to $20,000 and 200 transactions, and the Form 1099-MISC and 1099-NEC thresholds rise to $2,000. The $2,000 threshold takes effect for tax year 2026 and is adjusted for inflation starting in 2027. Income remains taxable whether or not a form is issued, so an absent 1099 never proves that income was reported or that it was not owed. [avalara](https://www.avalara.com/us/en/blog/one-big-beautiful-bill-act-1099-reporting-threshold.html)[avalara](https://www.avalara.com/us/en/blog/one-big-beautiful-bill-act-1099-reporting-threshold.html)

#### Access and Confidentiality

- Federal tax returns and return information are confidential under IRC § 6103, and unauthorized disclosure is criminally punishable under IRC § 7213.
- The practical routes for an examiner are the taxpayer's written consent (Forms 4506, 4506-T, 8821), production by the client in the engagement, or court process or discovery in litigation.
- Obtain returns for several years, including years before and after the period of interest, so that trends and transitions are visible.

#### Analytical Techniques

1. **Schedule C versus bank deposits.** Compare reported gross receipts to total deposits after removing nonincome items.
2. **Entity-to-owner flow.** Trace Schedule K-1 income to the owner's return, and distributions to bank deposits, to identify income that stopped at the entity or was never reported by the owner.
3. **Schedule M-1 or M-3 anomalies.** Large unexplained book-tax differences can mean aggressive accounting or concealed items.
4. **Expense plausibility.** Compare deducted expenses to industry norms, to bank disbursements, and to the subject's lifestyle. Personal expenses run through a business are a common scheme.
5. **Cross-year consistency.** Assets that appear and disappear across returns, or losses claimed on assets that were not owned, indicate manipulation.

#### Badges of Fraud

Courts identify circumstantial indicators of fraudulent intent, often cited from *Bradford v. Commissioner*, 796 F.2d 303 (9th Cir. 1986). They include:

- Understating income.
- Keeping inadequate records.
- Giving implausible or inconsistent explanations.
- Concealing assets.
- Failing to cooperate with tax authorities.
- Engaging in illegal activity.
- Dealing in cash.
- Failing to file returns.

A single badge is rarely sufficient. Patterns of several badges are persuasive.

**Related legal exposure.** Civil fraud penalties apply under IRC § 6663 (75% of the fraud-related underpayment). The civil limitations period does not run on a fraudulent return (IRC § 6501(c)(1)). Criminal exposure includes tax evasion (IRC § 7201) and false returns (IRC § 7206(1)), with a generally applicable six-year limitations period for tax crimes (IRC § 6531). Confirm current statutes and penalties with counsel.

---

### Indirect Methods of Proving Income

When the subject's books are missing, unreliable, or falsified, examiners reconstruct income from third-party records. The U.S. courts have accepted these methods when the proof is carefully built, notably in *Holland v. United States*, 348 U.S. 121 (1954) (net worth), and *United States v. Johnson*, 319 U.S. 503 (1943) (expenditures).

#### Method Selection

| Method | Best when | Core idea |
| --- | --- | --- |
| Specific items | Particular unreported items are identifiable | Prove the specific omitted receipts or disallowed deductions |
| Net worth | The subject accumulates assets | Increase in net worth plus spending shows income |
| Expenditures | The subject spends rather than accumulates | Spending beyond known sources shows income |
| Bank deposits | The subject uses bank accounts heavily | Deposits plus cash spending less nonincome items equals receipts |

#### Net Worth Method

$$NW_t = \text{Assets (at cost)} - \text{Liabilities}$$



$$\text{Corrected Income} = (NW_t - NW_{t-1}) + \text{Living Expenses} + \text{Nondeductible Losses} - \text{Nontaxable Receipts}$$

The method requires establishing a credible **opening net worth** (a defensible baseline), valuing assets at cost rather than market value, and investigating leads the subject offers (such as a "cash hoard" or inheritance).

**Example**

| Item | Prior year-end | Current year-end |
| --- | --- | --- |
| Cash | $20,000 | $35,000 |
| Real estate (cost) | $300,000 | $480,000 |
| Vehicles | $40,000 | $40,000 |
| Investments | $50,000 | $65,000 |
| **Total assets** | **$410,000** | **$620,000** |
| Mortgage | $220,000 | $340,000 |
| Credit cards | $15,000 | $22,000 |
| **Total liabilities** | **$235,000** | **$362,000** |
| **Net worth** | **$175,000** | **$258,000** |

Increase in net worth is $258,000 − $175,000 = $83,000.

| Adjustment | Amount |
| --- | --- |
| Increase in net worth | $83,000 |
| Add: living expenses | $60,000 |
| Add: nondeductible losses | $1,000 |
| Less: nontaxable receipts (documented inheritance) | ($10,000) |
| **Corrected income** | **$134,000** |
| Reported income | $95,000 |
| **Indicated understatement** | **$39,000** |

#### Expenditures Method

$$\text{Corrected Income} = \text{Applications of Funds} - \text{Nontaxable Sources of Funds}$$

Applications include asset purchases, debt repayment, and living expenses. Nontaxable sources include loan proceeds, asset sales, savings drawdown, gifts, and inheritances.

#### Bank Deposits Method

$$R = D - N + C_{exp} + (C_{end} - C_{beg})$$

Where $R$ is corrected gross receipts, $D$ is total deposits, $N$ is nonincome deposits (transfers between own accounts, loan proceeds, refunds, gifts), $C_{exp}$ is cash expenditures paid out of undeposited receipts, and $C_{end} - C_{beg}$ is the change in cash on hand.

**Example**

| Item | Amount |
| --- | --- |
| Total deposits ($D$) | $412,000 |
| Less: transfers between own accounts | ($38,000) |
| Less: redeposited items and refunds | ($4,000) |
| Less: loan proceeds | ($50,000) |
| Less: documented gift | ($10,000) |
| Net deposits | $310,000 |
| Add: cash expenditures ($C_{exp}$) | $27,000 |
| Add: change in cash on hand (assumed none) | $0 |
| **Corrected gross receipts ($R$)** | **$337,000** |
| Reported gross receipts (Schedule C) | $290,000 |
| **Unreported gross receipts** | **$47,000** |

The result is gross receipts. The tax effect depends on deductible expenses that offset the omitted receipts.

**Key Points**

- Every deposit must be examined and classified. Unexamined deposits cannot be assumed to be income.
- The subject's plausible explanations (loans, gifts, cash hoards) must be investigated and either supported or rebutted.
- Indirect methods are circumstantial. They prove a variance, and intent requires additional evidence.

---

### Integrated Workflow

Each record family is incomplete alone. The strongest findings come from triangulation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" role="img" aria-label="Triangulation of financial records">
<rect x="0" y="0" width="760" height="390" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Triangulation of Financial Records (svg_diagram)</text>
<rect x="30" y="60" width="200" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="130" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Bank Records</text>
<text x="130" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Where money moved</text>
<rect x="280" y="60" width="200" height="90" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Credit Records</text>
<text x="380" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">What was owed and represented</text>
<rect x="530" y="60" width="200" height="90" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="630" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Tax Records</text>
<text x="630" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">What was reported</text>
<line x1="130" y1="150" x2="250" y2="210" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="380" y1="150" x2="380" y2="210" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="630" y1="150" x2="510" y2="210" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<rect x="180" y="215" width="400" height="65" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="380" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Reconciliation and Variance Analysis</text>
<text x="380" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Compare sources, applications, and representations</text>
<line x1="380" y1="280" x2="380" y2="315" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<rect x="110" y="320" width="540" height="55" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Findings: unexplained funds, concealed assets,</text>
<text x="380" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">false representations, and corroborated leads</text>
</svg>

```mermaid
flowchart TD
    A[Define scope, subject, period] --> B[Secure legal authority and consent]
    B --> C[Collect bank records]
    B --> D[Collect credit and public records]
    B --> E[Collect tax records and transcripts]
    C --> F[Classify deposits and withdrawals]
    D --> G[Extract liabilities, collateral, representations]
    E --> H[Extract reported income, entities, information returns]
    F --> I{Variance across sources?}
    G --> I
    H --> I
    I -->|No material variance| J[Document and close or monitor]
    I -->|Material variance| K[Investigate explanations and trace funds]
    K --> L{Direct records adequate?}
    L -->|Yes| M[Specific items analysis]
    L -->|No| N[Indirect method: net worth, expenditures, or bank deposits]
    M --> O[Working papers, report, testimony]
    N --> O
```

**Step-by-step practice**

1. **Define the scope.** Identify the subject, related persons and entities, the time period, and the allegations.
2. **Secure authority.** Confirm the engagement terms, consent, or subpoena before collecting anything.
3. **Collect and preserve.** Gather records with a documented chain of custody.
4. **Normalize data.** Load statements into a common schema (date, account, amount, counterparty, type, source document).
5. **Classify and reconcile.** Categorize every item and reconcile totals to statements.
6. **Cross-reference.** Match deposits to books and returns, loan representations to bank activity, and tax entries to information returns.
7. **Test explanations.** Run down every explanation the subject provides.
8. **Select a method.** Use direct tracing where records permit and indirect methods where they do not.
9. **Report.** Present findings with source citations, assumptions, and limitations.

---

### Beneficial Ownership and Entity Records

Following money often leads to entities that conceal the real owner. Two sets of records help identify who is behind an account or company:

- **Customer due diligence (CDD) at the bank.** Under 31 CFR 1010.230, covered financial institutions collect the identity of each natural person who owns 25% or more of a legal entity customer and of one person with significant control. These certifications are in the account-opening file and are obtainable through proper process.
- **Federal beneficial ownership reporting.** The Corporate Transparency Act reporting regime has narrowed. FinCEN's August 2026 final rule permanently removes the requirement for U.S. companies and U.S. persons to report beneficial ownership information, though foreign-formed entities registered in the U.S. may still have obligations, and some states impose their own disclosure requirements. Examiners should therefore not assume a federal beneficial ownership filing exists for a domestic entity, and should rely on bank CDD files, state filings, tax records, and other sources. Verify current status before relying on any filing. [troutman](https://www.troutman.com/insights/relief-is-real-but-not-universal-fincen-permanently-ends-boi-reporting-for-us-companies/)

---

### Data Analytics Supporting the Review

#### Benford's Law (First-Digit Test)

For many naturally occurring datasets spanning several orders of magnitude, the expected frequency of leading digit $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d = 1,2,\dots,9$$

Digit 1 is expected about 30.1% of the time and digit 9 about 4.6%. Deviations flag populations for review. The test is unreliable for assigned numbers (check numbers), data with imposed minimums or maximums, or small samples, and a deviation is a lead rather than proof of fraud.

#### Other Routine Tests

- Duplicate payments (same amount, payee, and date, or same invoice number).
- Gaps in check or invoice sequences.
- Round-dollar and just-below-approval-limit transactions.
- Weekend and holiday postings.
- Counterparty matching between vendor master files, employee records, and bank payees (shared addresses, bank accounts, or phone numbers).

---

### Documentation, Reporting, and Testimony

- **Working papers.** Every schedule should cite the source document, page, and extraction method so that another professional can reproduce it.
- **Assumptions and limitations.** State exactly which records were and were not available, and which assumptions underlie each calculation.
- **Neutral presentation.** Present facts and variances. Leave legal conclusions such as intent to counsel and the trier of fact.
- **Demonstratives.** Use clear summaries (tracing charts, timelines, source and application tables) that can be tied back to underlying exhibits.
- **Professional standards.** Engagements typically follow relevant professional guidance such as AICPA Statement on Standards for Forensic Services (SSFS) No. 1 and the ACFE Code of Professional Standards. Confirm which apply to your engagement.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating all deposits as income | Overstated receipts and a discredited analysis | Classify and substantiate every deposit |
| Using market value in a net worth analysis | Inflated or unsupportable results | Value assets at cost |
| Ignoring a plausible cash-hoard or loan explanation | Analysis is rebutted at trial | Investigate and document the subject's explanations |
| Obtaining records without legal authority | Exclusion of evidence, civil or criminal liability | Confirm authority with counsel before collection |
| Tipping off the subject or a bank employee | Destruction of evidence, flight of funds | Control communications and observe confidentiality rules |
| Assuming a missing 1099 means no income | Missed income (thresholds exclude small payments) | Understand current thresholds and use bank records |
| Overreliance on a single record family | Missed contradictions | Triangulate bank, credit, and tax evidence |
| Poor chain of custody | Authentication challenges | Log and hash files, retain originals |

**Conclusion**

Bank, credit, and tax records are complementary lenses on the same financial reality. Bank records show actual money movement, credit records show obligations and the representations made to lenders, and tax records show what was reported to the government. Disciplined collection within the law, careful classification, triangulated reconciliation, and, when direct records fail, defensible indirect methods let a forensic accountant convert scattered documents into reliable, testifiable findings.

**Related Topics**

- Currency Transaction Reporting, Suspicious Activity Reporting, and Anti-Money Laundering Compliance
- Money Laundering Stages: Placement, Layering, and Integration
- Asset Tracing and Recovery (Including Constructive Trusts and Tracing Rules)
- Indirect Methods of Proving Income (Detailed Net Worth and Expenditures Computations)
- Cryptocurrency Tracing and Blockchain Forensics
- Shell Companies, Nominee Structures, and Beneficial Ownership Analysis
- Offshore Accounts, FBAR, and FATCA Reporting
- Digital Forensics and Data Analytics for Transaction Testing (Benford's Law, Link Analysis)
- Evidence Handling, Chain of Custody, and Expert Witness Testimony
- Tax Fraud Schemes and the Badges of Fraud