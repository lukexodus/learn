## Treasury Fraud including Check Kiting


### Overview and Scope

**Treasury fraud** is the intentional misuse, manipulation, or misreporting of an organization's cash, bank accounts, payment channels, liquidity, investments, debt, or derivative positions. The motive is personal gain, concealment of losses, or a misstatement of financial position. The treasury function is attractive to fraudsters because it combines three things:

- High-value, fast, and often irrevocable transactions (wires, same-day ACH, real-time payments).
- Concentrated authority, such as bank signatory rights, payment release, and system administration.
- Complex flows across many accounts, banks, entities, and currencies.

**Check kiting** is a cash-manipulation scheme in which a person or entity exploits the time gap (float) between depositing a check and the bank discovering that the drawee account lacks the funds to pay it. Using two or more accounts, each check is deposited to cover a check drawn on the other account, creating balances that exist only on paper.

**Key Points**

- Treasury fraud has an internal dimension (insiders with signatory or system access) and an external dimension (impersonation, account takeover, forged instruments).
- Check kiting harms the banks involved, and it also misstates the kiter's own financial statements when reported cash is inflated.
- Kiting depends on float, so it is a timing scheme. It is mathematically unsustainable unless check amounts keep growing or the kiter injects real funds.
- Detection relies on cross-account transaction analysis, proof of cash, and cutoff testing of interbank transfers.
- Dollar thresholds, hold rules, and legal outcomes vary by bank policy and jurisdiction. This material is educational and not legal advice.

### Position in the Fraud Taxonomy

The ACFE Fraud Tree places asset misappropriation under three branches: theft of cash on hand, theft of cash receipts (skimming and larceny), and fraudulent disbursements (billing, payroll, expense reimbursement, check and payment tampering, register disbursements). Treasury schemes cross several branches. Kiting is often treated in the financial institution fraud literature. It can also be a financial statement fraud when it inflates reported cash, so classification varies by author and engagement.

| Scheme | Typical classification | Primary victim | Typical financial statement effect |
| --- | --- | --- | --- |
| Check kiting | Cash manipulation; bank fraud; potentially asset overstatement | Banks; users of misstated statements | Cash overstated; liabilities understated or hidden |
| Unauthorized wire or ACH | Fraudulent disbursement (payment tampering) | The entity | Unrecorded loss or misclassified expense |
| Check tampering (forgery, alteration, washing) | Fraudulent disbursement | The entity or its bank | Misstated expense or unrecorded disbursement |
| Business email compromise (BEC) | External payment fraud | The entity | Loss; sometimes capitalized or misposted |
| Bank reconciliation manipulation | Concealment technique | The entity | Cash misstated; theft hidden |
| Fictitious cash and forged confirmations | Financial statement fraud | Investors; lenders | Assets overstated |
| Rogue trading and hidden derivatives | Unauthorized transactions; concealment | The entity; counterparties | Losses hidden; valuation misstated |
| Covenant window dressing, borrowing-base fraud | Financial statement or financing fraud | Lenders | Liquidity and collateral overstated |

**Fraud triangle applied to treasury**

- **Pressure:** liquidity shortfall, covenant breach risk, trading losses, personal financial stress, gambling.
- **Opportunity:** signatory authority, custody plus recording duties, weak reconciliation review, unmonitored bank accounts.
- **Rationalization:** "I am only borrowing against float," "I will cover it before anyone notices," "the company owes me."

### Treasury Function Attack Surface

| Treasury activity | Typical fraud | Typical perpetrator | Primary red flag |
| --- | --- | --- | --- |
| Cash positioning and concentration | Kiting; cash window dressing | Treasurer; controller | Large interbank transfers near period-end |
| Disbursements and payments | Unauthorized wires; BEC; check tampering | Insider; external actor | Urgent, off-cycle, or changed-bank-detail payments |
| Bank account management | Undisclosed accounts; unauthorized signers | Insider | Accounts not in the account inventory |
| Bank reconciliation | False reconciling items; delayed reconciliations | Reconciler with disbursement access | Aged or round-dollar reconciling items |
| Investments and derivatives | Unauthorized trades; hidden losses | Trader; back-office collusion | Unusual P&L smoothness; unconfirmed trades |
| Debt and covenants | Borrowing-base inflation; window dressing | Management | Cash or ratios improving only at test dates |
| Intercompany funding and cash pooling | Round-tripping; misreported balances | Entity treasury staff | Intercompany balances that do not eliminate |
| Digital assets and custody | Wallet compromise; misuse of customer funds | Insider; external actor | Lack of independent proof of reserves |

### Banking Mechanics Underlying Kiting

**Balance concepts.** Banks report several distinct balances:

- **Ledger balance** $L$: all posted credits and debits, including deposits not yet collected.
- **Collected balance** $K$: ledger balance excluding uncollected items.
- **Uncollected funds** $U = L - K$.
- **Available balance** $V$: what the customer may actually draw, equal to collected funds plus whatever portion of uncollected funds the bank makes available, minus holds.

Kiting operates in the gap between $L$ (or $V$) and the customer's true economic position:

$$T = \sum_i K_i - \sum_i O_i$$

where $K_i$ is the collected balance of account $i$ and $O_i$ is the total of checks issued from account $i$ and not yet presented. A kite exists when perceived balances persistently exceed $T$.

**Float types.** Mail float, processing float, and availability float (the period between deposit and the bank allowing withdrawal) can all lengthen the window.

**Settlement and availability rules (general, U.S.-oriented, version-dependent):**

- **Regulation CC** (Expedited Funds Availability Act) sets maximum hold periods but allows exception holds. Recognized exceptions include new accounts, large deposits, redeposited checks, repeated overdrafts, and reasonable cause to doubt collectibility. Dollar thresholds are periodically adjusted, so verify current figures.
- **UCC Article 4** (state law) establishes the payor bank's "midnight deadline" to settle or return an item. Failure can make the payor bank accountable for the item, which is why banks pay close attention to suspected kites.
- **Check 21 and remote deposit capture** accelerate presentment through images and can introduce duplicate-presentment and mobile-deposit kiting variants.
- **Wires** settle in real time with finality. **ACH** is batch-based with return windows (commonly two banking days for NSF returns). Both change the timing of kites.

### Check Kiting

#### Definition and Legitimate Float versus Fraud

Managing disbursement float using funds the company actually has is a legitimate cash-management technique. Kiting becomes fraudulent when the person intends to obtain credit, funds, or the appearance of balances from a bank by issuing instruments they know will not be covered by real funds. In the U.S., prosecutions typically rely on bank fraud (18 U.S.C. § 1344), wire fraud (§ 1343), mail fraud (§ 1341), and false statements to financial institutions (§ 1014). Intent is the critical element. [Inference] The line between aggressive float management and kiting is usually proven through pattern, scale, absence of funding, and concealment.

#### Variants

| Variant | Mechanics | Speed | Detection note |
| --- | --- | --- | --- |
| Classic two-account kite | Checks alternate between two accounts at two banks | Days | Reciprocal check deposits of similar amounts |
| Multi-bank (chain or "windmill") kite | Three or more accounts, with checks passed in a circle | Days | Harder to see from any single bank |
| Related-party kite | Two affiliated entities swap checks | Days | Common signers, addresses, or owners |
| Wire-assisted kite | Wire out against uncollected deposit | Hours | Wire against large uncollected balance |
| ACH-assisted kite | Debit pulls and credit pushes, exploiting return windows | 1 to 2 days | Returned ACH items; reciprocal ACH pairs |
| Remote and mobile deposit kite | Deposit images against other accounts | Days | Duplicate images; deposit and withdrawal timing |
| Period-end (cutoff) kite | One side of a transfer recorded in the wrong period | Across period-end | Bank transfer schedule exceptions |
| Insider-facilitated kite | A bank officer waives holds or overdraft limits | Variable | Override logs; relationship anomalies |

#### Step-by-Step Mechanics

1. The kiter opens or controls Account A at Bank 1 and Account B at Bank 2, with insufficient real funds.
2. A check drawn on A is deposited into B. Bank 2 posts a provisional credit and, through policy, discretion, or error, makes some or all of the funds available.
3. The kiter spends or withdraws the available funds from B.
4. Before the first check reaches Bank 1 (typically one to three business days), the kiter deposits a larger check drawn on B into A, so A appears funded when the first check arrives.
5. The cycle repeats, and amounts must grow to cover each cycle's withdrawals, fees, and interest.
6. The kite ends when a bank imposes holds, the kiter stops, or a presentment arrives against insufficient funds. The last uncovered check becomes the loss.

#### Exposure Mathematics

Let $C_t$ be the amount of the check deposited in cycle $t$, $w_t$ the cash extracted in cycle $t$, and $C_0 = 0$. Each new check must cover the previous check plus the new withdrawal:

$$C_t = C_{t-1} + w_t$$

Telescoping gives the aggregate net exposure after $n$ cycles, before fees and interest:

$$E_n = C_n = \sum_{t=1}^{n} w_t$$

If $w_t = 0$ after the initial cycle, check amounts stay constant and the kite acts as a standing interest-free loan from the banks. If the kiter keeps withdrawing, amounts grow like a Ponzi-style obligation. The dollar benefit to the kiter from float, using an annual rate $r$ and daily uncollected float $F_d$, is approximately:

$$B = \sum_{d=1}^{D} \frac{F_d \cdot r}{365}$$

**Example**

Assume Meridian Supply Co. needs $40,000 for payroll and has no real funds. It controls Account A (Bank 1) and Account B (Bank 2). Each check presents to the drawee bank two business days after deposit. Assume Bank 2 makes the Day 1 deposit available, through relationship discretion or an oversight. Real-world availability depends on bank policy.

| Cycle | Day | Check drawn on | Deposited into | Amount $C_t$ | Covers (presents at) | Cash extracted $w_t$ | Cumulative exposure $E_t$ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 | A | B | $40,000 | None (uncovered) | $40,000 | $40,000 |
| 2 | 2 | B | A | $45,000 | $C_1$ at A on Day 3 | $5,000 | $45,000 |
| 3 | 3 | A | B | $50,000 | $C_2$ at B on Day 4 | $5,000 | $50,000 |
| 4 | 4 | B | A | $55,000 | $C_3$ at A on Day 5 | $5,000 | $55,000 |
| 5 | 5 | A | B | $60,000 | $C_4$ at B on Day 6 | $5,000 | $60,000 |

Suppose the kiter stops after Cycle 5. Across both banks, deposits and check debits net to zero and withdrawals total $60,000, so the aggregate net loss is $60,000. Gross balances show the distribution. If Bank 1 pays and Bank 2 absorbs the overdraft, the position is approximately Account A +$10,000 and Account B −$70,000, which nets to −$60,000. Where the loss lands depends on which presentment is dishonored, which is why each bank's gross exposure can exceed the aggregate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-label="Two-account check kite cycle (svg_diagram)">
<title>Two-Account Check Kite Cycle (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Two-Account Check Kite Cycle (svg_diagram)</text>
<rect x="40" y="120" width="200" height="100" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="140" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0c4a6e">Account A</text>
<text x="140" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0c4a6e">Bank 1</text>
<text x="140" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0c4a6e">Credits: C2, C4 (provisional)</text>
<rect x="520" y="120" width="200" height="100" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="620" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#78350f">Account B</text>
<text x="620" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#78350f">Bank 2</text>
<text x="620" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Credits: C1, C3, C5 (provisional)</text>
<path d="M240,140 C320,70 440,70 520,140" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Odd cycles: check drawn on A, deposited into B</text>
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">C1 USD 40,000 (Day 1), C3 USD 50,000 (Day 3), C5 USD 60,000 (Day 5)</text>
<path d="M520,200 C440,270 320,270 240,200" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Even cycles: check drawn on B, deposited into A</text>
<text x="380" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">C2 USD 45,000 (Day 2), C4 USD 55,000 (Day 4)</text>
<text x="380" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#4b5563">Each new check covers the prior check plus new withdrawals, so amounts must keep growing.</text>
</svg>

```mermaid
sequenceDiagram
    participant K as Account Holder
    participant BA as Bank 1 (Account A)
    participant BB as Bank 2 (Account B)
    Note over K,BB: Day 1
    K->>BB: Deposit C1 drawn on A (USD 40,000)
    BB-->>K: Provisional credit made available
    K->>BB: Withdraw or pay USD 40,000
    Note over K,BA: Day 2
    K->>BA: Deposit C2 drawn on B (USD 45,000)
    BA-->>K: Provisional credit made available
    Note over BA: Day 3
    BB->>BA: Present C1 for payment
    BA-->>BB: C1 paid using provisional credit from C2
    K->>BB: Deposit C3 drawn on A (USD 50,000)
    Note over BB: Day 4
    BA->>BB: Present C2 for payment
    BB-->>BA: C2 paid using provisional credit from C3
    Note over K,BB: Cycle repeats with growing amounts until a bank holds funds or the kiter stops
```

#### Financial Statement Manifestation (Period-End Kite)

A common accounting variant occurs around a reporting date. A transfer check is recorded as a receipt in the receiving account in the old period, while the matching disbursement from the paying account is recorded in the next period. The result is that cash is double-counted at the balance sheet date.

**Example**

Meridian writes a $250,000 check from Account A to Account B on December 30. The cash ledger records:

- Dec 30: Dr Cash – Account B $250,000 / Cr Cash Transfer Clearing $250,000
- Jan 3: Dr Cash Transfer Clearing $250,000 / Cr Cash – Account A $250,000

A legitimate transfer would record both sides in the same period (Dr Cash – B / Cr Cash – A). In the concealed version, the clearing account carries a credit balance at December 31. It is then hidden, netted against cash, or reclassified to a liability line where it will not be noticed. Some variants credit a fictitious customer receipt (Accounts Receivable) or a suspense account instead.

| Item | As reported | Corrected |
| --- | --- | --- |
| Current assets | $1,200,000 | $950,000 |
| Current liabilities | $1,000,000 | $1,000,000 |
| Current ratio | 1.20 | 0.95 |

If a loan covenant requires a current ratio of at least 1.10, the reported ratio passes and the corrected ratio breaches. This is the typical motive for a period-end kite.

**Reporting standards.** Under U.S. GAAP, book overdrafts generally cannot be netted against positive cash in other accounts unless the offsetting criteria of ASC 210-20 are met (a right of setoff, typically at the same bank). IAS 32 contains similar offsetting conditions under IFRS. Kiting often hides what should be a liability presented gross.

#### Reported Cases (Publicly Documented)

- **E.F. Hutton (1985):** pleaded guilty to approximately 2,000 counts of mail and wire fraud after a program of systematically overdrawing accounts across many banks to obtain interest-free use of funds. This shows kiting is not limited to small-business actors.
- Smaller cases are routinely reported in bank enforcement actions and in ACFE case studies. Details vary and should be verified from primary sources.

### Detection of Check Kiting

#### Red Flags

| Indicator | Why it matters | Where observed |
| --- | --- | --- |
| Frequent reciprocal checks between the same accounts | Core kiting pattern | Bank transaction data |
| Amounts that are similar or rising across cycles | Each check covers the prior plus new draws | Check images and ledger |
| High ledger balance with low collected balance | Balances are mostly provisional credit | Bank analytics |
| Deposits large relative to average collected balance | Flow is not supported by real funds | Bank analytics |
| Round-dollar checks | Often lacks business purpose | Check images |
| Many deposits just before presentment or cutoff times | Timing to beat presentment | Deposit logs |
| Returned items and overdrafts clustered near withdrawals | Cover failures | Returned-item reports |
| Unusual or growing deposits in transit near period-end | Period-end kiting | Bank reconciliation |
| Transfers with no corresponding business purpose or invoice | Not trade-related | GL, AP, and AR |
| Accounts opened at multiple banks without a business explanation | Distribution of risk | Account inventory |
| Reluctance to take leave or share bank access | Concealment | Behavioral |

#### Analytical Metrics

The following metrics help rank accounts for review. Thresholds are context-specific.

- **Uncollected ratio:** the share of average ledger balance that is not yet collected.

$$UR = \frac{\bar{L} - \bar{K}}{\bar{L}}$$

- **Deposit turnover against collected funds:** high values mean large flows over a small base of real money.

$$DT = \frac{\sum D}{\bar{K}}$$

- **Cross-deposit concentration** from account $A$ into account $B$:

$$CDC_{A \to B} = \frac{\sum \text{deposits into } B \text{ drawn on } A}{\sum \text{all deposits into } B}$$

- **Average float days:** average uncollected balance divided by average daily deposits.

$$FD = \frac{\bar{U}}{\bar{D}_{daily}}$$

[Inference] Banks commonly build "kite suspect" reports around combinations of these ratios plus counts of reciprocal checks within a rolling window. The specific cutoffs are institution-specific and are not standardized.

#### SQL Screening Example

The following query identifies account pairs with reciprocal check deposits in a 30-day window. Table and column names are assumptions and must be adapted to the actual schema.

```sql
WITH cross_deposits AS (
  SELECT
    t.account_id        AS deposit_account,
    t.drawee_account_id AS drawn_on_account,
    COUNT(*)            AS n_checks,
    SUM(t.amount)       AS total_amount,
    MIN(t.txn_date)     AS first_dt,
    MAX(t.txn_date)     AS last_dt
  FROM bank_txn t
  WHERE t.txn_type = 'CHECK_DEPOSIT'
    AND t.drawee_account_id IS NOT NULL
    AND t.txn_date BETWEEN DATE '2026-10-01' AND DATE '2026-10-31'
  GROUP BY t.account_id, t.drawee_account_id
)
SELECT a.deposit_account,
       a.drawn_on_account,
       a.n_checks      AS forward_n,
       a.total_amount  AS forward_total,
       b.n_checks      AS reverse_n,
       b.total_amount  AS reverse_total
FROM cross_deposits a
JOIN cross_deposits b
  ON  a.deposit_account  = b.drawn_on_account
  AND a.drawn_on_account = b.deposit_account
WHERE a.deposit_account < a.drawn_on_account
  AND a.n_checks >= 5
  AND b.n_checks >= 5
ORDER BY a.total_amount + b.total_amount DESC;
```

#### Python Chain-Pattern Example

```python
import pandas as pd

def kite_chain_score(df):
    """df columns: txn_date, from_acct, to_acct, amount (checks between two accounts)"""
    df = df.sort_values("txn_date").reset_index(drop=True)
    changes = (df["from_acct"] != df["from_acct"].shift()).sum() - 1
    alternation_rate = changes / max(len(df) - 1, 1)
    pct_non_decreasing = (df["amount"].diff().dropna() >= 0).mean()
    return {"n": len(df),
            "alternation_rate": round(alternation_rate, 2),
            "pct_non_decreasing": round(float(pct_non_decreasing), 2)}

data = pd.DataFrame({
    "txn_date": pd.date_range("2026-10-05", periods=5),
    "from_acct": ["A", "B", "A", "B", "A"],
    "to_acct":   ["B", "A", "B", "A", "B"],
    "amount":    [40000, 45000, 50000, 55000, 60000],
})
print(kite_chain_score(data))
```

**Output**

```text
{'n': 5, 'alternation_rate': 1.0, 'pct_non_decreasing': 1.0}
```

[Inference] High alternation and a high share of non-decreasing amounts are consistent with a growing kite. Neither is proof, since legitimate sweep or funding patterns can also alternate. Review check images, business purpose, and funding sources before drawing conclusions.

#### Proof of Cash

A **proof of cash** reconciles beginning balance, receipts, disbursements, and ending balance between bank and books, which exposes cutoff manipulation that a one-column reconciliation can miss.

**Example** (Account B, December)

| Line | Balance 11/30 | Receipts | Disbursements | Balance 12/31 |
| --- | --- | --- | --- | --- |
| Per bank statement | $120,000 | $640,000 | $610,000 | $150,000 |
| Deposits in transit, 11/30 | +$30,000 | −$30,000 | — | — |
| Deposits in transit, 12/31 | — | +$280,000 | — | +$280,000 |
| Outstanding checks, 11/30 | −$45,000 | — | −$45,000 | — |
| Outstanding checks, 12/31 | — | — | +$40,000 | −$40,000 |
| **Adjusted** | $105,000 | $890,000 | $605,000 | $390,000 |

The columns tie: $105{,}000 + 890{,}000 - 605{,}000 = 390{,}000$. The red flag is the December 31 deposit in transit of $280,000 against $30,000 a month earlier. It includes a $250,000 check dated December 30 and drawn on Account A. The test is to trace that check to Account A's January bank statement and to Account A's disbursement records, which shows whether it was recorded as a disbursement before year-end.

#### Bank Transfer Schedule

Auditors and forensic examiners prepare a **bank transfer schedule** listing all transfers between the entity's accounts around period-end. Each row compares the date the transfer left the paying account with the date it was recorded as received.

| Transfer | From → To | Amount | Disbursed per books | Bank cleared (from) | Received per books | Bank credited (to) | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T1 | A → B | $250,000 | Jan 3 | Jan 4 | Dec 30 | Dec 30 | Cutoff exception; cash overstated at Dec 31 by $250,000 |
| T2 | B → A | $75,000 | Dec 29 | Dec 30 | Dec 29 | Dec 30 | No exception |

### Other Treasury Frauds

#### Payment Fraud and Business Email Compromise

In BEC and vendor impersonation, an attacker poses as an executive or supplier and requests a payment or a change in bank details. Payments are often wired or sent by same-day ACH and are difficult to recall. Controls include call-back verification to a known number, dual authorization, a vendor-master change workflow that independently verifies bank detail changes, and payment limits.

#### Check Tampering and Counterfeiting

Forgery, payee alteration, check washing (chemically removing ink), and counterfeit checks target the disbursement account. Controls include Positive Pay (checks matched to an issued-check file), Payee Positive Pay (adds payee verification), check stock security, and prompt reconciliation. Industry surveys such as the AFP Payments Fraud and Control Survey have repeatedly identified checks as a heavily targeted payment method. Check the current edition for figures.

#### ACH and Wire Fraud, Account Takeover

Credential compromise, malware, and social engineering enable unauthorized initiation of ACH or wire payments. Controls include ACH debit blocks and filters, dual approval, out-of-band confirmation, restricted token and user management, and IP and device controls. The 2016 Bangladesh Bank incident is a publicly documented example in which compromised SWIFT credentials were used to send fraudulent payment instructions. Approximately $951 million was attempted and roughly $81 million was lost.

#### Bank Reconciliation Manipulation and Lapping

When one person controls both cash handling and reconciliation, theft can be hidden through false reconciling items, delayed reconciliations, or unrecorded checks. **Lapping** conceals a theft of customer receipts by applying later customers' payments to earlier customers' accounts. Controls include independent reconciliation, review of aged reconciling items, mandatory vacations, and direct bank statement access for an independent reviewer.

#### Fictitious Cash and Confirmation Fraud

Financial statement fraud can involve reporting cash that does not exist. Two publicly reported examples are:

- **Parmalat (2003):** a bank confirmation purporting to show approximately €3.95 billion at a Bank of America account was found to be forged.
- **Wirecard (2020):** approximately €1.9 billion of reported cash balances, supposedly held in escrow or trust accounts at banks in the Philippines, could not be verified. The company subsequently filed for insolvency.

Auditors counter this with direct, auditor-controlled external confirmations (under standards such as PCAOB AS 2310 and ISA 505), direct electronic bank access where possible, and independent verification of the existence of bank relationships.

#### Rogue Trading and Hidden Derivative Positions

Unauthorized or concealed positions, combined with back-office weaknesses, can accumulate large losses. Publicly reported examples (figures approximate):

| Case | Year | Reported loss |
| --- | --- | --- |
| Barings Bank (Nick Leeson) | 1995 | £827 million |
| Allied Irish Banks (John Rusnak) | 2002 | $691 million |
| Société Générale (Jérôme Kerviel) | 2008 | €4.9 billion |
| UBS (Kweku Adoboli) | 2011 | $2.3 billion |

Common concealment methods include fictitious offsetting trades, falsified confirmations, and manipulated valuations. Controls include front, middle, and back-office segregation, independent confirmation matching, independent price verification, limit monitoring, and mandatory leave.

#### Debt Covenant and Borrowing-Base Fraud

Management may manipulate cash or ratios around covenant test dates, using period-end kites, short-term borrowings repaid right after the test date, or deferred payables. In asset-based lending, the borrowing base can be inflated with fictitious or ineligible receivables and inventory, or with collateral pledged twice.

#### Cash Flow Statement Manipulation

Operating cash flow can be inflated by classifying operating outflows as investing, by reclassifying restricted cash, or by using supplier-finance and factoring arrangements without adequate disclosure. Relevant standards include ASC 230 (including ASU 2016-18 on restricted cash), ASU 2022-04 on supplier finance program disclosures, and the IAS 7 and IFRS 7 amendments on supplier finance arrangements.

#### Intercompany Funding and Cash Pooling

Misreporting of intercompany balances, notional pooling abuse, and round-tripping can create apparent cash or hide diversions. Intercompany balances that do not eliminate on consolidation are a key red flag.

#### Digital Asset Treasury

Custody, wallet key compromise, and misuse of customer or entity assets introduce additional treasury risks. Independent proof of reserves and segregated custody are principal controls. [Inference] Standards and audit approaches in this area are still evolving.

### Financial Reporting and Audit Implications

- **Cash definition:** cash and cash equivalents must be available and unrestricted in substance. Restricted or uncollected amounts require disclosure or reclassification.
- **Book overdrafts:** generally presented as liabilities and not offset against positive cash held elsewhere unless offsetting criteria are met.
- **Audit standards:** AS 2401 and ISA 240 require fraud risk consideration, including presumed risk of management override. Year-end bank transfer testing and confirmations are standard responses to cash-related risks.
- **Going concern and liquidity:** a kite can mask a liquidity crisis, so discovery often triggers going-concern, debt classification, and covenant-compliance reassessment.
- **Disclosure of fraud:** discovery can raise restatement, internal control (SOX 302 and 404 for U.S. issuers), and regulatory reporting considerations.

### Legal and Regulatory Framework

- **Criminal statutes (U.S.):** bank fraud, wire fraud, mail fraud, and false statements to financial institutions, as listed above. State bad-check and theft statutes may also apply.
- **Civil and commercial law:** UCC Articles 3 and 4 govern negotiable instruments and bank collections, including presentment warranties and the midnight deadline.
- **Regulatory reporting:** banks file Suspicious Activity Reports under the Bank Secrecy Act when kiting patterns are detected. Verify current SAR form categories.
- **Evidence and testimony:** business records (FRE 803(6)), summaries (FRE 1006), and expert testimony (FRE 702) frequently apply in U.S. proceedings.

Jurisdictional rules differ, and counsel should be consulted.

### Prevention and Internal Controls

| Risk | Preventive control | Detective control | Forensic test |
| --- | --- | --- | --- |
| Check kiting | Limits on interbank transfers; treasury policy requiring approval | Daily cash position review; transfer log reconciliation | Interbank transfer matrix; proof of cash; cutoff testing |
| Unauthorized wires or ACH | Dual authorization; call-back; payment templates locked | Exception reports; bank alerts | Payment initiation logs and IP review |
| Check tampering | Positive Pay and Payee Positive Pay | Daily exception review | Check image comparison |
| Bank reconciliation manipulation | Independent reconciler without disbursement access | Review of aged reconciling items | Re-perform reconciliations from bank-direct data |
| Fictitious cash | Auditor-controlled confirmations | Bank-direct electronic access | Existence testing and bank relationship verification |
| Rogue trading | Segregation of front, middle, and back office; limits | Independent valuation; confirmation matching | Trade lifecycle reconstruction |
| Undisclosed accounts | Account inventory with approval for opening and closing | Periodic bank confirmations of all relationships | Search of GL and bank-fee entries for unknown accounts |
| Vendor bank change fraud | Verified change workflow | Post-change payment review | Compare vendor master history to payments |

**Key governance elements**

- A written treasury policy covering authority, limits, account opening, and signatory changes.
- Segregation of authorization, custody, recording, and reconciliation.
- Direct, read-only bank statement feeds to an independent reviewer.
- Mandatory vacations and job rotation for treasury and reconciliation staff.
- Periodic user-access and signatory reviews, and a whistleblower channel.
- Framework alignment, for example COSO 2013 and the SWIFT Customer Security Programme where applicable.

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Trigger: audit exception, bank alert, or tip"] --> B["Preserve evidence and engage counsel"]
    B --> C["Inventory all bank accounts and signers"]
    C --> D["Collect statements, check images, wire and ACH logs"]
    D --> E["Build interbank transfer matrix"]
    E --> F{"Reciprocal transfers with rising amounts?"}
    F -- Yes --> G["Reconstruct float timeline and exposure"]
    F -- No --> H["Test other treasury schemes"]
    G --> I["Compare to general ledger and cutoff"]
    H --> I
    I --> J["Quantify loss and benefit"]
    J --> K["Interview, report, and testify"]
```

**Phase 1: Planning and preservation.** Define scope with counsel, using a counsel-directed engagement (often called a Kovel arrangement in U.S. practice) where privilege matters. Preserve ERP logs, email, bank portal access logs, and backups.

**Phase 2: Data collection.** Obtain statements for all accounts, including closed ones, from the banks directly where possible. Collect check images (front and back, endorsements, deposit stamps), deposit slips, wire and ACH records, the general ledger, and user-activity logs.

**Phase 3: Analysis.**

- Build an interbank transfer matrix and identify reciprocal flows.
- Reconstruct each day's ledger, collected, and available balances by account.
- Perform proof of cash and bank transfer schedules for each period-end.
- Test business purpose of transfers against invoices, contracts, and payroll.
- Use link analysis for shared signers, addresses, and devices.

**Phase 4: Quantification.**

- **Bank loss:** overdraft balances at charge-off less recoveries.
- **Peak and ending exposure:** from the daily timeline.
- **Float benefit:** using the interest formula above.
- **Misstatement:** effect on cash, liabilities, and ratios at each reporting date.

**Phase 5: Interviews and reporting.** Interview process owners first, then the suspect, in a planned sequence and with counsel guidance. Document chain of custody and assumptions. Distinguish facts from inferences in the report.

**Practical Tips**

- Do not rely on bank "available" balances alone, since banks may extend credit at their discretion.
- Test dates around period-end, covenant tests, and audit fieldwork.
- Trace both sides of every large interbank transfer.
- Expect gaps. Clearing dates and posting rules vary by bank, so confirm timing with bank records.

### Limitations and Caveats

- Bank hold, availability, and overdraft practices vary by institution, product, and jurisdiction, and may change over time.
- Thresholds and ratios in this material are screening heuristics, [Inference], and not regulatory standards.
- Case figures are drawn from public reporting and are approximate.
- Legal references are illustrative and not legal advice.

**Conclusion**

Treasury fraud exploits the concentration of authority and speed in cash management, and check kiting is its classic timing scheme: borrowing from banks through float with no real funds behind the checks. The identity $E_n = \sum w_t$ shows why kites must grow and why they eventually collapse. Effective defense combines segregation of duties, independent bank access, Positive Pay and payment controls, and analytics focused on reciprocal flows and period-end transfers. Forensic work centers on reconstructing daily balances, proof of cash, bank transfer schedules, and quantifying both bank loss and financial statement misstatement.

**Related Topics**

- Bank reconciliation fraud and lapping schemes
- Check tampering and Positive Pay controls
- Business email compromise and payment diversion
- ACH, wire, and real-time payment fraud
- Proof of cash and cutoff testing
- External confirmations and confirmation fraud
- Rogue trading and derivative valuation fraud
- Covenant manipulation and borrowing-base fraud
- Cash flow statement manipulation and supplier finance disclosures
- Financial institution fraud and Bank Secrecy Act reporting
- Digital forensics for treasury systems
- Fraud interviewing and evidence handling