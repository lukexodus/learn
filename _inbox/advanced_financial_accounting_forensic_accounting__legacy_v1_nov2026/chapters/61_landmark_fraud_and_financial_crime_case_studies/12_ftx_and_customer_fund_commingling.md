## FTX and Customer Fund Commingling


**Currency note:** This reference reflects sources retrieved as of 14 November 2026. Litigation and bankruptcy-distribution facts are still moving (see the status section), so verify them against court dockets and the FTX Recovery Trust's releases. Claims resting on a single secondary source, or that I could not confirm, are tagged [Unverified], [Inference] or [Speculation]. Fact patterns below come from sworn trial testimony, court opinions and the bankruptcy estate's reports. They are not my own findings.

---

### Prerequisites

| Term | Working definition |
| --- | --- |
| **Crypto exchange (custodial)** | A platform where customers deposit fiat money or crypto-assets and trade against an internal ledger. Customers usually do not control the private keys, so the exchange holds the assets. |
| **Customer asset segregation** | Keeping customers' assets legally and operationally separate from the firm's own, so the firm's creditors cannot reach them and the firm cannot spend them. |
| **Commingling** | Mixing customer assets with the firm's or affiliates' assets so ownership can no longer be cleanly identified. Commingling alone is a control failure. *Misappropriation* is the use of those assets for something other than what the customer was told. |
| **Omnibus account** | One bank or wallet account holding many customers' funds, with individual entitlements tracked on a separate internal ledger. |
| **Internal ledger vs. real assets** | The exchange's database says what each customer is owed. Bank and blockchain balances show what the exchange actually holds. Fraud and insolvency show up as a gap between the two. |
| **Proprietary trading / market-making arm** | An affiliate that trades the firm's own money and quotes prices on the exchange. Giving it special access to customer assets creates a conflict of interest. |
| **Margin and liquidation engine** | Software that lets customers borrow against collateral and automatically closes positions when collateral is insufficient. |
| **Related-party transaction** | A transaction between entities under common control, which requires heightened scrutiny because it may not be at arm's length. |
| **Tracing** | Following specific assets through accounts and transactions to establish who owns what, using rules such as "lowest intermediate balance." |
| **Chapter 11 / petition date** | A US bankruptcy reorganization procedure. The petition date is the filing date, which can fix the dollar value of customers' claims. |
| **Wire fraud conspiracy** | A criminal charge for agreeing to use interstate wires to defraud. The theory here was that customers were induced to hand over money by false assurances. |

**Why this order matters:** To judge whether an exchange's reported solvency is real, you first need the difference between a ledger entry and an owned asset. The case then reduces to a simple question: where did the customers' money actually go, and who recorded it?

---

### Case Overview

FTX was a crypto exchange founded in 2019 by Sam Bankman-Fried (SBF) and Gary Wang. Alameda Research was a quantitative crypto trading firm founded in 2017 and owned mostly by SBF and Wang. The case matters for forensic accountants because the core fraud was a *structural accounting and systems failure*. Customer money was routed into the affiliate's accounts, the internal ledger masked the result, and no independent reconciliation existed to catch it.

#### Timeline

```mermaid
timeline
    title FTX and Alameda key events
    2017 : Alameda Research founded
    2019 : FTX exchange launched
    July 2019 : Code flags give Alameda negative balance and trading privileges
    2021 : Large transfers from FTX bank accounts to Alameda
    June 2022 : Engineer reports missing customer fiat in internal database
    November 2022 : Customer withdrawals surge and FTX files Chapter 11 on 11 November
    December 2022 : Wang, Singh and Ellison plead guilty and agree to cooperate
    April and June 2023 : Ray interim reports on control failures and commingling
    November 2023 : Jury convicts Bankman-Fried on seven counts
    March 2024 : 25-year sentence and forfeiture order
    2025 : Plan effective and creditor distributions begin
    June 2026 : Second Circuit affirms conviction
    September 2026 : Supreme Court certiorari petition filed
```

Plan confirmation (October 2024) and effectiveness (January 2025) dates are from memory. Verify them in the docket.

---

### How the Commingling Worked

#### 1. The fiat pathway: customer wires into affiliate bank accounts

The estate's reports describe customer fiat deposits flowing through bank accounts held by Alameda and other affiliates. The second interim report by John J. Ray III, the restructuring executive appointed after the filing, says commingling of customer deposits occurred from the exchange's inception, and that deposit instructions to customers were printed on Alameda letterhead. It also describes the group funnelling deposits and withdrawals through Alameda and affiliate bank accounts and misrepresenting to banks what those accounts were used for, with a company called North Dimension Inc. set up to open accounts through which the exchange could operate. [cch](https://business.cch.com/srd/20230626_FTX_Ray_report.pdf)[bitsofblocks](https://www.bitsofblocks.io/post/ftx-reports-new-details-of-collapse-sets-bar-date-for-claims)

The bankruptcy examiner's report adds a specific example. In August 2021, FTX.com transferred about $786 million to Alameda through a North Dimension bank account. This fragment is from a document in which the examiner was addressing a separate transaction, so verify the context in the original report. [website-files](https://cdn.prod.website-files.com/6242c8052e086c7f1c64a2b6/66f564829ed2f243fa6fc270_35db84e9-5f99-427a-b048-d9e0674714e0.pdf)

**Forensic significance:** When customer cash lands in an account titled to an affiliate, bank records alone will not show it is customer money. Only the internal ledger can, and that ledger was controlled by the same people.

#### 2. The software pathway: special privileges coded into the exchange

At trial, Gary Wang, a co-founder who pleaded guilty and cooperated, explained how the exchange's code gave Alameda special treatment.

- A code change on 31 July 2019 added an "allow_negative" setting, and Alameda was placed in it that same day. It stayed the only client set that way. [Slate](https://slate.com/technology/2023/10/gary-wang-sam-bankman-fried-trial-testimony-ftx-alameda-backdoor.html)
- Alameda's credit line grew from $1 million to $1 billion and eventually to $65 billion, without real-world collateral. [Slate](https://slate.com/technology/2023/10/gary-wang-sam-bankman-fried-trial-testimony-ftx-alameda-backdoor.html)
- A week before that change, the code was also altered to exempt Alameda from auto-liquidation, according to the Ray first interim report. [kitco](https://www.kitco.com/news/article/2023-04-10/ftxs-first-interim-report-bankruptcy-reveals-massive-failures-management)
- Wang testified: "When customers deposited USD, it went to Alameda," and that Alameda could have negative balances and unlimited withdrawals in the code. [CNBC](https://www.cnbc.com/2023/10/06/sex-signal-messages-and-sabotaging-ftxs-code-sbf-criminal-trial.html)
- He testified that in late 2021 he discovered Alameda had withdrawn $3 billion from its $65 billion line of credit. [CNBC](https://www.cnbc.com/2023/10/06/sex-signal-messages-and-sabotaging-ftxs-code-sbf-criminal-trial.html)

**Forensic significance:** A "line of credit" in a trading system is not a loan unless there is a documented lender, borrower, collateral and repayment terms. Here the credit line was effectively permission to take customers' assets.

#### 3. The ledger pathway: the "[fiat@ftx.com](mailto:fiat@ftx.com)" account

Testimony described an internal database account tracking cash wired to Alameda, called "[fiat@ftx.com](mailto:fiat@ftx.com)," and an engineer's June 2022 report to Bankman-Fried showing $8 billion of customer money missing from it. Those privileges ultimately left Alameda owing FTX $8 billion of customer deposits. Wang testified that Alameda had withdrawn $8 billion by the time FTX declared bankruptcy in November 2022. [Sex, Signal messages and sabotage: SBF's top execs and Bahamas roommates tell all in court +2](https://www.nbcnews.com/business/business-news/sex-signal-messages-sabotage-sbfs-top-execs-bahamas-roommates-tell-cou-rcna119342)

#### 4. How the money was used

- Ray told Congress that FTX.com customer assets were commingled with assets of the Alameda trading platform, and that Alameda used client funds for margin trading that exposed them to massive losses. [washingtonexaminer](https://www.washingtonexaminer.com/news/1263522/ftx-used-quickbooks-and-slack-for-finances-new-ceo-says/)
- The Second Circuit's summary of the trial evidence says funds were spent on real estate and political contributions, among other things. [supremecourt](https://www.supremecourt.gov/DocketPDF/26/26-349/423863/20260910190222788_Appendix.pdf)
- One witness testified that FTX customer deposits were used to repay loans owed to Alameda's creditors. [CNBC](https://www.cnbc.com/2023/10/06/sex-signal-messages-and-sabotaging-ftxs-code-sbf-criminal-trial.html)
- Ellison testified that she and others used customer-funded balances to keep Alameda solvent after crypto prices fell in 2022. [Unverified in detail here] Review the trial transcript for the exact testimony.

#### 5. Concealment

- **Public statements.** The Second Circuit said the evidence showed Bankman-Fried reassured FTX customers while transferring billions of dollars for his own use and falsifying business records. [CNBC](https://www.cnbc.com/2026/06/12/appeals-court-upholds-ftx-cofounder-sam-bankman-fried-conviction.html)
- **No reconciliation.** Ray's report says there is no evidence the group performed any meaningful reconciliation of customer assets. [bitsofblocks](https://www.bitsofblocks.io/post/ftx-reports-new-details-of-collapse-sets-bar-date-for-claims)
- **Auditor management.** Caroline Ellison, Alameda's former CEO, testified that when she asked whether Alameda's line of credit would show up in an audit, Bankman-Fried told her auditors would not look at that. [Inference] This testimony illustrates scope risk: an audit of one entity's statements will not detect a related-party credit exposure that sits in another entity's systems or is not recorded at all. [theblock](https://theblock.co/post/255798/inside-the-trial-caroline-ellison-dishes-on-sbfs-unyielding-hunger-for-capital)
- **Missing books.** The first interim report says 56 entities within the group did not produce financial statements of any kind. [kitco](https://www.kitco.com/news/article/2023-04-10/ftxs-first-interim-report-bankruptcy-reveals-massive-failures-management)

#### Funds-flow diagram

```mermaid
flowchart TD
    A["Customer deposits fiat or crypto"] --> B{"Where do funds land?"}
    B -->|Fiat| C["Bank accounts held by Alameda or affiliates"]
    B -->|Crypto| D["Exchange-controlled wallets"]
    C --> E["Internal ledger credits customer on FTX.com"]
    D --> E
    C --> F["Alameda uses funds: trading, investments, loans, expenses"]
    D --> G["Alameda draws on customer balances via allow_negative and credit line"]
    G --> F
    F --> H["Alameda losses and illiquid holdings"]
    H --> I["Customer ledger shows balances that assets cannot cover"]
    I --> J["Withdrawal surge in November 2022 exposes the gap"]
    J --> K["Chapter 11 filing on 11 November 2022"]
```

---

### Control Failures

The estate's first interim report (April 2023) documented a broad collapse of basic controls. Use it as a checklist for what to test at any exchange or custodian.

| Control area | Failure documented or testified | Why it matters |
| --- | --- | --- |
| **Governance and oversight** | Small, closely connected group; no independent board oversight. Ray's report accuses control persons of stifling dissent and commingling funds. | No one with authority to question related-party treatment |
| **Accounting records** | QuickBooks was used for a multi-billion-dollar group, and 56 entities produced no financial statements. Employees communicated invoices and expenses over Slack. | No reliable books to reconcile against |
| **Segregation of customer funds** | Fiat deposited into affiliate accounts; no meaningful distinction between customer and Alameda funds | Customer entitlement and firm ownership cannot be separated |
| **Reconciliation** | No evidence of meaningful reconciliation of customer assets (cite above) | The gap could grow unseen |
| **Privileged access and system rules** | Code exemptions and an unlimited credit line for one client | A system-level backdoor bypassed risk management |
| **Related-party transactions** | Transfers between FTX.com and Alameda not treated as arm's-length | No disclosure, collateral or repayment discipline |
| **Independent verification** | Audit scope did not reach the exposure | Reliance on audited statements gave false comfort [kitco](https://www.kitco.com/news/article/2023-04-10/ftxs-first-interim-report-bankruptcy-reveals-massive-failures-management)[washingtonexaminer](https://www.washingtonexaminer.com/news/1263522/ftx-used-quickbooks-and-slack-for-finances-new-ceo-says/) |

**Management's account.** Ray testified that Alameda's use of customer funds was intentional rather than accidental, and said he did not find Bankman-Fried's suggestions of accident credible. At trial, Ellison, Wang and Singh all testified that Bankman-Fried directed the changes that let Alameda run a negative balance and a $65 billion credit line. Bankman-Fried portrayed himself as a hands-off CEO who did not want to be "distracting." The jury rejected that defense. [ntd](https://www.ntd.com/new-ftx-ceo-john-ray-commingling-client-funds-not-an-accident_888292.html)[Fortune](https://fortune.com/crypto/2023/10/31/sam-bankman-fried-fraud-trial-ftx-cross-examination/)

---

### Quantifying and Reconstructing the Shortfall

#### Headline numbers and their provenance

| Figure | Source type | Note |
| --- | --- | --- |
| About $8 billion Alameda liability to FTX customers | Trial testimony (Wang, Ellison, engineer) | A "hole" figure used at trial; not an audited balance |
| $65 billion Alameda credit limit | Trial testimony and Second Circuit summary | A ceiling in the code, not an amount drawn |
| $9.24 billion FTX.com shortfall; $141 million FTX.US shortfall | One secondary source reports these as the customer shortfalls defined in the confirmed plan. | [Unverified] Confirm in the plan documents. Plan-defined shortfalls rest on petition-date valuations |
| $11.02 billion forfeiture | Judgment at sentencing | A court-ordered amount, not a loss audit [maxavery](https://www.maxavery.org/blog/ftx-what-happens-to-your-coins-when-the-exchange-holding-them-files-chapter-11/) |

#### Why the "shortfall" depends on valuation date

Customers' claims were denominated in US dollars at November 2022 prices. Headline recoveries above 100% reflect 2022 dollar claims, and some creditors still face unresolved claims or distribution requirements. A forensic quantification therefore needs to state explicitly: [finlazo](https://finlazo.com/blog/ftx-repayments-2026-105-percent-creditors-claims)

1. The valuation date (petition date vs. date of misappropriation vs. today).
2. The price source and any discount for illiquid or self-issued tokens.
3. Whether the measure is the customers' *claim*, the estate's *recovery* or the *economic loss*.

**Why this matters legally.** The Second Circuit confirmed that the government did not need to prove Bankman-Fried intended to cause economic loss to customers. It also held that whether assets Bankman-Fried bought later appreciated is irrelevant to whether he committed fraud. Customer repayment after the fact does not erase the fraud, but it does affect restitution and loss arguments. [citationneeded](https://www.citationneeded.news/second-circuit-rejects-sam-bankman-frieds-appeal/)[citationneeded](https://www.citationneeded.news/second-circuit-rejects-sam-bankman-frieds-appeal/)

#### Reconstruction approach (as used in complex exchange failures)

1. **Rebuild the customer ledger.** Extract account balances by customer and asset as of the key date, and document any database anomalies (such as the internal "bug" that overstated the Alameda hole).
2. **Rebuild the asset side.** Reconcile bank statements, wallet balances (confirmed on-chain), exchange balances at third parties and receivables from affiliates.
3. **Map ownership of every account.** Identify the legal title holder, signatories and stated purpose for each bank and wallet account.
4. **Classify every large transfer** between group entities as customer-related, operating or investment, and test the supporting documents.
5. **Trace outflows** to end use (investments, real estate, donations, loans) and test recoverability.
6. **Value assets with haircuts** that reflect liquidity, concentration and related-party exposure.

#### Worked example 1: adjusted asset coverage (hypothetical)

An exchange reports the following (numbers are illustrative, not FTX's).

| Asset | Reported ($B) | Haircut | Adjusted ($B) |
| --- | --- | --- | --- |
| Cash and equivalents | 2.0 | 0% | 2.00 |
| Liquid crypto (e.g., major tokens) | 1.5 | 10% | 1.35 |
| Receivable from affiliated trading firm | 6.0 | 90% | 0.60 |
| Self-issued exchange token | 3.0 | 100% | 0.00 |
| Illiquid venture investments | 1.5 | 70% | 0.45 |
| **Total** | **14.0** |  | **4.40** |

$$\text{Adjusted coverage}=\frac{\sum_i A_i\,(1-h_i)}{L_{\text{customer}}}$$

With customer liabilities $L_{\text{customer}}=10.0$ billion dollars:

- **Reported coverage:** $14.0/10.0 = 140\%$
- **Adjusted coverage:** $4.40/10.0 = 44\%$

The same balance sheet looks solvent or deeply insolvent depending on whether affiliate receivables and self-issued tokens are credited at face value. A custodian's own token or an affiliate's IOU is not a customer-protective asset.

#### Worked example 2: tracing in a commingled account (hypothetical)

An omnibus bank account has this history (all amounts in millions of dollars).

| Day | Event | Balance |
| --- | --- | --- |
| 1 | Customers deposit 10.0 | 10.0 |
| 2 | Firm deposits own funds 4.0 | 14.0 |
| 3 | Wire of 12.0 out to an affiliate | 2.0 |
| 4 | Firm deposits own funds 3.0 | 5.0 |

**Rule A: lowest intermediate balance (LIBR) with "own money spent first."** The wrongdoer is presumed to spend its own funds first. Of the 12.0 withdrawal, 4.0 is the firm's and 8.0 is customers'. Customers' traceable share of the account falls to 2.0, which is also the lowest balance after the withdrawal. The later firm deposit of 3.0 does not restore it. Customers have a claim of 8.0 to trace into whatever the affiliate bought with the wire.

**Rule B: pro rata sharing.** Before the wire, customers held $10/14 = 71.4\%$ of the pool. Their share of the 12.0 withdrawal is $12\times 0.714=8.57$, leaving customers 1.43 in the account.

|  | Customers' remaining in account | Customers' outflow to trace |
| --- | --- | --- |
| Rule A (LIBR) | 2.00 | 8.00 |
| Rule B (pro rata) | 1.43 | 8.57 |

Which rule applies depends on the jurisdiction, the type of claim and the court. Counsel decides, but the accountant's job is to produce the balance-by-day schedule that either rule needs. In the actual FTX case, the estate's finding that no meaningful distinction existed between customer and Alameda funds meant account-by-account tracing was not workable, so claims were handled through the customer ledger and plan classes.

---

### Legal Outcomes and Current Status

#### Criminal case

- **Cooperators.** Wang, Singh and Ellison pleaded guilty in late December 2022 under deals to cooperate and testify. Ellison served 14 months in federal custody and was released in January 2026, according to one reference source. [Unverified] Verify her status with the Bureau of Prisons. [TechCrunch](https://techcrunch.com/?p=2610951)[Wikipedia](https://en.wikipedia.org/wiki/Caroline_Ellison)
- **Conviction and sentence.** A jury convicted Bankman-Fried in November 2023 on seven counts of fraud, conspiracy and money laundering conspiracy. Judge Lewis Kaplan sentenced him on 28 March 2024 and ordered $11.02 billion in forfeiture. The sentence was 25 years. [cryptobriefing](https://cryptobriefing.com/sam-bankman-fried-supreme-court-fraud-case/)
- **Appeal.** The Second Circuit decided his appeal on 12 June 2026, rejecting challenges to evidentiary rulings, jury instructions, discovery decisions and the forfeiture order. The panel described the government's evidence as "conservatively stated, robust." The court's mandate has issued, and the court rejected the argument that the forfeiture violated the Excessive Fines Clause. [U.S. v. Bankman-Fried, No. 24-961 (2d Cir. 2026) :: Justia +2](https://law.justia.com/cases/federal/appellate-courts/ca2/24-961/24-961-2026-06-12.html)
- **Supreme Court.** His lawyers filed a certiorari petition on 10 September 2026. The government's response was due 16 November 2026, and review had not been granted at the time of that source. [Unverified] A pardon application is reported as filed on 8 June 2026 and unresolved (a secondary source reports no public indication of review). Check the docket (No. 26-349) for the latest. [Sam Bankman-Fried awaits final legal decisions in fraud case +2](https://cryptobriefing.com/sam-bankman-fried-supreme-court-fraud-case/)

#### Bankruptcy and recoveries

- The FTX Recovery Trust reported $454 million distributed on 18 February 2025 to convenience-class creditors in the first distribution, and one secondary source cites $10,312 million distributed through 30 June 2026. [qredax](https://qredax.com/en/blog/ftx-payout-schedule-2026)
- The fourth distribution, about $2.2 billion on 31 March 2026, brought many customer claim classes to 100% cumulative recovery. [CoinDesk](https://www.coindesk.com/business/2026/03/18/sam-bankman-fried-s-bankrupt-exchange-ftx-set-to-repay-creditors-usd2-2-billion-this-month)
- The fifth distribution, about $900 million on 31 July 2026, brought Dotcom and U.S. customer claims to 105% cumulative recovery under the plan. [bitcoin](https://news.bitcoin.com/ftx-plans-to-pay-creditors-900-million-as-fifth-distribution-starts-on-july-31/)
- The Trust continues to litigate settlements and claim objections and to expunge unverified customer entitlement claims. [maxavery](https://www.maxavery.org/blog/ftx-what-happens-to-your-coins-when-the-exchange-holding-them-files-chapter-11/)

[Inference] Customers being made whole in petition-date dollars does not mean they were made whole in economic terms, since crypto prices rose after 2022. It also does not bear on whether the commingling was fraudulent.

---

### Forensic Accounting Lessons: Detecting Commingling

#### Red flags

| Red flag | What it looks like at an exchange or custodian |
| --- | --- |
| **Affiliate-titled deposit accounts** | Customers instructed to wire to a trading affiliate or to an entity whose name does not match the exchange |
| **Privileged internal accounts** | One account (often the house trading arm) with negative-balance permission, no auto-liquidation or very large credit limits |
| **Unexplained internal "plug" accounts** | Ledger accounts that absorb differences between customer deposits and bank/wallet balances |
| **Missing or stale reconciliations** | No daily ledger-to-custody reconciliation, or reconciliations done only for fiat or only for some assets |
| **Reliance on self-issued tokens as collateral or capital** | Large balance sheet values in the exchange's own token or an affiliate's token |
| **Opaque related-party receivables** | Large "loans" or "investments" with affiliates and no repayment terms |
| **Proof-of-reserves without liabilities** | An asset snapshot that does not include customer liabilities or encumbrances |
| **Scope-limited audits** | Auditors engaged for one entity only, or excluded from customer-balance and related-party testing |
| **Weak records culture** | Core finance run on spreadsheets, chat tools or small-business software |
| **Withdrawal stress** | Delays, sudden limits on withdrawals, or special handling for favored customers |

#### Test procedures

1. **Ledger-to-chain and ledger-to-bank reconciliation by asset.** For each asset, compare total customer liabilities on the ledger to custody balances (wallets, banks, third-party exchanges) at the same timestamp.
2. **Account ownership map.** For every bank and wallet account, document title holder, signatories, stated purpose and the business justification for any affiliate-titled account.
3. **Privileged account review.** List every account with special settings and test each against policy and approvals.
4. **Related-party flow analysis.** Total flows between exchange entities and affiliates by month, and compare them to documented loan agreements and collateral.
5. **Haircut analysis.** Recompute coverage after haircuts for illiquid, concentrated and related-party assets (see Worked example 1).
6. **Withdrawal testing.** Check whether large and small customers receive equal treatment during stress periods.
7. **Management interviews and message review.** Review business messaging for discussions of balance gaps, reconciliations and special accounts (with a documented chain of custody).

#### Illustrative screening queries

Behavior varies by platform and schema, so adapt field names and validate on known cases.

```sql
-- 1. Accounts with negative-balance privileges or credit lines, and their worst balance
SELECT s.account_id,
       s.account_owner,
       s.allow_negative,
       s.credit_limit_usd,
       MIN(h.balance_usd) AS min_balance_usd
FROM account_settings s
JOIN account_balance_history h ON h.account_id = s.account_id
WHERE s.allow_negative = TRUE
   OR s.credit_limit_usd > 0
GROUP BY s.account_id, s.account_owner, s.allow_negative, s.credit_limit_usd
ORDER BY min_balance_usd ASC;
```

```sql
-- 2. Customer deposits landing in accounts titled to affiliates
SELECT d.deposit_id, d.customer_id, d.amount_usd, d.received_at,
       b.account_holder_entity, b.is_affiliate
FROM customer_deposits d
JOIN bank_accounts b ON b.account_id = d.receiving_account_id
WHERE b.is_affiliate = TRUE
   OR b.account_holder_entity <> 'EXCHANGE_OPERATING_ENTITY'
ORDER BY d.amount_usd DESC;
```

#### Proof of reserves: limits

A proof-of-reserves report is a snapshot of selected assets (often with a cryptographic commitment to customer balances). Alone it does not show:

- **Liabilities** beyond the included customers (for example, loans from affiliates or lenders).
- **Encumbrances** (assets pledged elsewhere or borrowed against).
- **Continuity** (assets can be borrowed for the snapshot and returned).
- **Ownership of the entire customer base** (omitted customers or products).

Treat it as one data point, tied to an independent audit of both sides of the ledger.

#### Regulatory touchpoints

- **EU (MiCA).** Authorised crypto-asset service providers must segregate clients' crypto-assets and funds from their own, hold a safekeeping policy, and have a wind-down plan. These are direct responses to the failure mode illustrated here. See the MiCA regime for details and current application dates.
- **United States.** [Inference] There is no single federal rule requiring segregation at all crypto exchanges equivalent to broker-dealer customer-protection rules. Enforcement has relied on fraud theories (wire fraud, securities and commodities fraud) plus state regulation. Verify the current status of any market-structure legislation.
- **Accounting.** [Unverified] The SEC staff's earlier guidance on recognizing safeguarding obligations for crypto held for customers was rescinded in early 2025. Confirm how it applies to the entity under review.

---

**Key Points**

- The core failure was **commingling enabled by system design and absent controls**. Customer fiat flowed into affiliate-controlled bank accounts, code let one trading affiliate run unlimited negative balances, and an internal ledger masked the result.
- Trial witnesses put the customer-funded liability at about $8 billion, and a $65 billion credit ceiling existed in the code. These are trial-evidence figures, not audited balances.
- The estate found no meaningful reconciliation of customer assets, missing financial statements for 56 entities and QuickBooks as the main accounting system.
- The Second Circuit held that intent to cause economic loss was not required for the fraud conviction and that later appreciation of purchased assets was irrelevant. [citationneeded](https://www.citationneeded.news/second-circuit-rejects-sam-bankman-frieds-appeal/)
- Recoveries above 100% reflect petition-date dollar claims and say little about economic loss or the fraud.
- Quantification depends on **valuation date, price source, haircuts and tracing rule**, so each must be stated and justified.
- Status as of mid-November 2026: conviction affirmed, certiorari pending, creditor distributions ongoing.

**Conclusion**

FTX shows how a single related party with privileged access can convert a customer-protection promise into an unsecured loan to an affiliate, without any visible transaction that a standard audit would catch. For investigators, the lessons are practical. Start from the legal owner of every account, reconcile the customer ledger to independently confirmed assets, treat privileged and related-party accounts as the primary risk, and haircut self-referential assets. Always state the valuation date and tracing rule behind any shortfall number.

**Next Steps**

- Pull the Ray interim reports, the examiner's report and the Second Circuit opinion (No. 24-961) for primary-source citations.
- Check the Supreme Court docket (No. 26-349) and the FTX Recovery Trust releases for updates before finalizing any written work.
- Build a reusable ledger-to-asset reconciliation template and an account-ownership map for exchange and custodian reviews.
- Practice the LIBR and pro rata tracing schedules on a real omnibus-account extract.

**Related Topics**

- Crypto custody segregation and safeguarding requirements (MiCA and national regimes)
- Proof of reserves and proof of liabilities methodologies
- Related-party transaction fraud and disclosure
- Alameda-style market-maker conflicts of interest
- Exchange token (FTT-type) collateral and circular balance sheets
- Bankruptcy claims valuation of crypto assets (petition-date pricing)
- Tracing rules in commingled accounts (LIBR, FIFO, pro rata)
- Auditing scope limitations and reliance on specialists
- Other exchange collapses (Mt. Gox, QuadrigaCX, Celsius, Terra/Luna ecosystem)
- Restitution and forfeiture in white-collar crime