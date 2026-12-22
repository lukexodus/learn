## Madoff Investment Securities Ponzi Scheme


### Overview

Bernard L. Madoff Investment Securities LLC (BLMIS) was a New York broker-dealer and investment adviser. Its investment advisory (IA) business operated the largest Ponzi scheme in history. The fraud became public in December 2008 and defrauded customers of approximately $20 billion, according to the court-appointed trustee. The paper balances shown on customer statements were far larger: estimates of the fictitious total run as high as $64.8 billion. The principal customers actually deposited and lost was estimated by the trustee at $17.5 billion. [A MESSAGE FROM SIPA TRUSTEE IRVING H. PICARD +2](https://www.madofftrustee.com/trustee-message-02.html)

The case is a reference point for several topics in financial forensics: fabricated trading records, self-custody and self-clearing risks, implausibly smooth returns, auditor independence and competence, feeder-fund due diligence, regulatory examination failures, and the "net equity" method used to allocate losses among victims.

**Key Points**

- The firm claimed to run a "split-strike conversion" options strategy that produced steady returns of roughly 10–12% a year. No evidence has been found that the securities were actually bought or sold for customers.
- Madoff controlled the broker-dealer, the custody, the trade confirmations and the account statements. No independent party verified holdings.
- The scheme paid redemptions out of new deposits. It collapsed when redemption requests in late 2008 outran new money.
- The SEC received credible warnings over about 16 years and did not verify trading with independent third parties such as clearing and depository records.
- The auditor was a tiny firm that did not perform a real audit, which defeated a control that investors and feeder funds relied on.
- The trustee has recovered or reached agreements to recover approximately $15.369 billion, and customers with allowed claims have received about $15.377 billion including SIPC advances. [madofftrustee](https://www.madofftrustee.com/trustee-message-02.html)

### The Firm and the Principal Actors

- **Structure.** BLMIS had three businesses: a legitimate market-making operation, a proprietary trading operation, and the IA business. The IA business was run by a small group on a separate floor of the firm's Manhattan office building, with its own records and computer system. Bernard Madoff was a former chairman of the NASDAQ stock market, which gave the firm credibility.
- **Self-custody and self-clearing.** BLMIS acted as adviser, executing broker, clearing broker and custodian for IA customers. Customers received paper statements and confirmations from the firm itself.
- **Fee model.** Madoff charged commissions per trade and no performance fee. Feeder funds that gathered investor money charged the management and performance fees (see below). Madoff's low-fee, secretive posture was part of the mystique.
- **Key individuals** (facts as widely reported; verify details against court records):

| Person | Role | Outcome |
| --- | --- | --- |
| Bernard Madoff | Founder and principal | Pleaded guilty March 2009 to 11 felony counts; sentenced June 2009 to 150 years; died April 2021 |
| Frank DiPascali | Senior IA executive | Pleaded guilty 2009; died 2015 before sentencing |
| Peter Madoff | Brother; chief compliance officer | Pleaded guilty 2012; sentenced to 10 years |
| Five back-office staff | IA operations and bookkeeping | Convicted at trial in 2014 |
| David Friehling | Sole active CPA at Friehling & Horowitz | Pleaded guilty 2009 |

### Chronology

| Date | Event |
| --- | --- |
| 1960 | BLMIS founded |
| 1992 | SEC action against Avellino & Bienes, accounting firm partners who had raised money for Madoff; no probe of Madoff's role |
| Early 1990s (disputed) | Madoff's stated start of the fraud; prosecutors and the trustee's work point to earlier dates [disputed] |
| 2000 | Harry Markopolos first submits concerns to the SEC |
| 2001 | Industry press questions how Madoff's returns are produced |
| 2005 | Markopolos submits a detailed memorandum asserting the fund is a fraud |
| 2006–2007 | SEC examination and inquiry fail to uncover the fraud |
| Late 2008 | Financial crisis; investors request about $7 billion of redemptions [as widely reported] |
| 10–11 Dec 2008 | Madoff tells his sons the business is "a giant Ponzi scheme"; they report him; he is arrested |
| 15 Dec 2008 | SIPC liquidation begins; Irving Picard appointed trustee |
| Mar 2009 | Guilty plea |
| 29 Jun 2009 | Sentence of 150 years |
| 31 Aug 2009 | SEC Inspector General report on the agency's failures |
| Dec 2009 | Settlement with the estate of Jeffry Picower for about $7.2 billion [verify] |
| 2011 | Second Circuit endorses the net investment (net equity) method; claims against some banks dismissed on standing grounds |
| 2014 | JPMorgan resolutions of about $2.6 billion with US authorities [verify components] |
| 2021 | Madoff dies in prison |
| 2026 | As of 31 January 2026 the trustee had amassed approximately $15.366 billion. [sipc](https://www.sipc.org/news-and-media/news-releases/20260227) |

### Mechanics of the Scheme

**The claimed strategy: split-strike conversion.** Customers were told that BLMIS bought a basket of 30–35 large-cap stocks tracking the S&P 100 index, then hedged with index options on that index:

- Buy out-of-the-money index put options (downside protection).
- Sell out-of-the-money index call options (finance the puts, cap the upside).
- Periodically exit to Treasury bills.

The profile is a "collar": limited upside, limited downside, and returns that should still move with the market.

**What actually happened.** The firm reported trades that were not executed. [As widely reported from the trustee's investigation and the criminal record; verify.] The IA business generated trade confirmations and statements that showed gains, often backdated, using an internal system. Customer deposits went into a bank account for the IA business, not into a securities portfolio. Withdrawals were paid from that account.

**Ponzi arithmetic.** Let $C_t$ be new deposits, $R_t$ redemptions and $L_t$ leakage (payments to insiders and operating costs). Actual cash evolves as:

$$\text{Cash}_{t+1} = \text{Cash}_t + C_t - R_t - L_t$$

Reported customer liabilities grow with the fictitious return $g$:

$$\text{Reported}_{t+1} = \text{Reported}_t\,(1+g) + C_t - R_t$$

The scheme survives while cash stays non-negative. The gap widens over time:

$$\text{Gap}_t = \text{Reported}_t - \text{Cash}_t$$

**Example (hypothetical numbers).** One investor deposits 100 and reports 12% a year for 10 years without withdrawals.

$$\text{Reported balance} = 100 \times 1.12^{10} \approx 310.6$$

Actual cash is at most 100. If investors collectively ask to withdraw 20% of reported balances (62.1 in this one account), the scheme needs new money or cash it does not have. A market-wide liquidity shock makes this condition fail.

**Role of intermediaries.**

- **Feeder funds.** Large pools run by third parties gathered investor money and placed it with BLMIS. Examples include Fairfield Sentry (Fairfield Greenwich Group), the Kingate funds, the Tremont funds, Ascot Partners and Access International's funds. They took fees and relied on BLMIS's records. The trustee has sued Madoff's biggest customers, banks and offshore feeder funds. [wealthmanagement](https://www.wealthmanagement.com/regulation-compliance/madoff-victims-dealt-blow-in-effort-to-keep-875-million)
- **Bank.** The IA business's money moved through accounts at a single large bank. That bank later settled with US authorities over anti-money-laundering failures [verify amounts].
- **Auditor.** Friehling & Horowitz signed audit reports for BLMIS. The firm was a tiny office with one active CPA, and no real audit work was performed. [As widely reported; verify.]

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="100%" role="img" aria-label="Madoff Ponzi cash flow and reported versus actual balances (svg_diagram)">
<title>Madoff Ponzi Cash Flow and Reported Versus Actual Balances (svg_diagram)</title>
<rect width="800" height="450" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Madoff Ponzi Cash Flow and Reported Versus Actual Balances (svg_diagram)</text>
<rect x="20" y="70" width="190" height="90" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="115" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">New investors</text>
<text x="115" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">direct accounts and</text>
<text x="115" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">feeder funds</text>
<rect x="305" y="70" width="190" height="90" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="400" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">BLMIS advisory business</text>
<text x="400" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">pooled bank account,</text>
<text x="400" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">no real securities portfolio</text>
<rect x="590" y="70" width="190" height="90" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="685" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Redeeming investors</text>
<text x="685" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">plus insiders and</text>
<text x="685" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">operating costs</text>
<line x1="210" y1="115" x2="302" y2="115" stroke="#374151" stroke-width="2" marker-end="url(#m1)" />
<line x1="495" y1="115" x2="587" y2="115" stroke="#374151" stroke-width="2" marker-end="url(#m1)" />
<text x="256" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#374151">deposits</text>
<text x="541" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#374151">withdrawals</text>
<rect x="305" y="190" width="190" height="60" rx="8" fill="#fef2f2" stroke="#b91c1c" stroke-dasharray="6,4" />
<text x="400" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7f1d1d">Fabricated records</text>
<text x="400" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">trade confirmations and statements</text>
<line x1="400" y1="162" x2="400" y2="188" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#m1)" />
<text x="40" y="290" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Reported versus actual (billions of USD, approximate)</text>
<text x="40" y="322" font-family="Arial, sans-serif" font-size="11" fill="#374151">Reported balances</text>
<rect x="160" y="308" width="389" height="22" fill="#fca5a5" stroke="#b91c1c" />
<text x="556" y="324" font-family="Arial, sans-serif" font-size="11" fill="#111827">about 64.8</text>
<text x="40" y="362" font-family="Arial, sans-serif" font-size="11" fill="#374151">Principal lost</text>
<rect x="160" y="348" width="105" height="22" fill="#93c5fd" stroke="#1d4ed8" />
<text x="272" y="364" font-family="Arial, sans-serif" font-size="11" fill="#111827">about 17.5</text>
<text x="400" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Bar lengths are proportional; the gap is fictitious profit that never existed</text>
</svg>

### Why the Strategy Could Not Have Produced the Reported Results

The scheme was detectable on arithmetic alone. Two checks illustrate the logic.

**Return smoothness (risk-adjusted performance).**

$$\text{Sharpe}_{\text{annual}} = \sqrt{12}\times\frac{\bar{r}_{\text{month}} - r_f}{\sigma_{\text{month}}}$$

Very high Sharpe ratios that persist for many years are rare in public markets. A collar on a long equity basket should still lose in sharp market declines.

**Options capacity.** To hedge a portfolio of assets $A$ with index puts, the number of contracts is approximately:

$$N_{\text{contracts}} = \frac{A\,h}{I\,m}$$

where $h$ is the hedge ratio, $I$ the index level and $m$ the contract multiplier (100 for equity index options).

**Example (hypothetical numbers).** If the strategy ran $20bn with an index level of 500 and multiplier 100, it would require:

$$N = \frac{20{,}000{,}000{,}000}{500\times100} = 400{,}000\ \text{put contracts (and similar calls)}$$

If total open interest in the relevant index options were about 250,000 contracts (a hypothetical figure), the strategy would need 1.6 times the whole market, and its trades would have moved prices. Independent analysts raised exactly this kind of scale argument, and records at the options clearing house and the stock depository could have confirmed or refuted it directly.

**Example (synthetic data, not actual BLMIS figures):**

```python
import numpy as np

# Synthetic monthly returns in percent. Illustrative only.
market = np.array([2.1, -3.5, 1.2, -5.8, 3.0, 0.8, -1.9, 2.5, -4.2, 1.4, -6.7, 2.2])
fund   = np.array([1.2,  0.4, 1.0,  0.3, 1.5, 0.6,  1.1, 0.5,  0.9, 1.0,  0.2, 1.3])
rf = 0.30  # assumed monthly risk-free return, percent

sharpe = np.sqrt(12) * (fund.mean() - rf) / fund.std(ddof=1)
corr = np.corrcoef(fund, market)[0, 1]
beta = np.cov(fund, market, ddof=1)[0, 1] / market.var(ddof=1)
down = market < 0

print(f"annualized Sharpe={sharpe:.2f}")
print(f"correlation={corr:.2f}, beta={beta:.2f}")
print(f"fund down months={int((fund < 0).sum())}")
print(f"avg fund return in market-down months={fund[down].mean():.2f}% vs market {market[down].mean():.2f}%")
```

**Output** (hypothetical)

```text
annualized Sharpe=4.37
correlation=0.69, beta=0.08
fund down months=0
avg fund return in market-down months=0.58% vs market -4.42%
```

The pattern to notice is a very high Sharpe ratio, a near-zero beta despite a moderate correlation, and positive returns in months when the market fell sharply. Thresholds depend on the strategy being claimed and should be set before testing.

### Red Flags

| Category | Indicator | Why it matters |
| --- | --- | --- |
| Returns | Steady, double-digit returns with almost no losing months | Inconsistent with the claimed hedged equity strategy |
| Correlation | Weak link to the market in down months | A collar should still track the market |
| Capacity | Option volumes required exceed market size | Strategy as described is infeasible |
| Custody | Adviser, broker, clearer and custodian are the same entity | No independent record of holdings |
| Statements | Paper statements and confirmations produced by the adviser | Easy to fabricate |
| Auditor | Tiny firm with no relevant capacity for a large audit | Control illusion |
| Secrecy | Refusal to explain strategy or allow due diligence | Information asymmetry |
| Fees | No performance fee; income only from commissions | Economics unusual for a "hedge fund" |
| Feeder structure | Funds that delegated investment and custody entirely to the manager | Due diligence outsourced to the fraudster's records |
| Verification | No independent trade records at clearing and depository institutions | Trades could not be traced |
| Operations | Manual or odd back-office processes for a large business | Records may be constructed |

### Regulatory and Oversight Failures

- **Repeated warnings.** The SEC received substantive complaints over about 16 years, including Markopolos's detailed submissions in 2000, 2001 and 2005, and an earlier 1992 matter involving accounting firm partners who had solicited money for Madoff. [As summarised in the SEC Inspector General's 2009 report; verify.]
- **Examinations without verification.** The SEC conducted several examinations and investigations of BLMIS and did not obtain trading records from independent third parties, for example the options clearing house and the securities depository. [Per the Inspector General's report; verify.]
- **Examiner focus and skills.** The report described difficulty examining a complex strategy, reliance on management representations, and failure to follow the evidence when answers were inconsistent.
- **Broker-dealer audit oversight.** At the time there was no federal inspection regime for auditors of broker-dealers. The Dodd-Frank Act later brought broker-dealer auditors under the PCAOB.
- **Gatekeepers.** Feeder funds and some banks and counterparties that handled the money did not insist on independent verification.

### Forensic Methodology

```mermaid
flowchart TD
    A["Claimed strategy and reported performance"] --> B["Test plausibility: returns, volatility, correlation, capacity"]
    A --> C["Obtain independent third-party records: clearing, depository, options clearing, custodian"]
    B --> D{"Consistent with strategy?"}
    C --> E{"Trades and holdings found?"}
    D -->|"No"| F["Escalate: possible fabricated performance"]
    E -->|"No"| F
    D -->|"Yes"| G["Continue testing counterparties"]
    E -->|"Yes"| G
    F --> H["Reconstruct cash: deposits, withdrawals, bank account activity"]
    H --> I["Compute net equity per account: deposits less withdrawals"]
    I --> J["Identify net winners and net losers"]
    H --> K["Trace transfers to insiders, feeder funds and related parties"]
    K --> L["Test avoidance claims: lookback periods, good faith, safe harbors"]
    J --> M["Allocate recoveries and prepare claims determinations"]
    L --> M
```

**Steps in detail:**

1. **Establish the claimed model** from offering documents, statements and interviews, then test it for feasibility using market data (volumes, option open interest, daily price ranges).
2. **Seek independent confirmation.** Ask the depository, the options clearing house, exchanges and custodians whether any positions or trades exist for the account or entity. Absence of any record is decisive.
3. **Reconstruct cash.** Use bank records to build deposits and withdrawals by customer and date. This is the evidence base for claims.
4. **Test trade records for impossibilities.** Trades on days markets were closed, prices outside the day's range, quantities exceeding what traded, and securities that did not exist on the stated date.
5. **Examine the information trail.** How statements were produced, backdating, who had access, whether the system could produce records for past dates.
6. **Trace leakage.** Transfers to family, employees, related entities and feeder funds, including fees and commissions.
7. **Address third-party liability.** Banks, feeder-fund managers and auditors. Identify what they knew or ignored.

**Net equity.** For each account $i$:

$$\text{Net Equity}_i = \sum \text{Deposits}_i - \sum \text{Withdrawals}_i$$

A positive value is a net loss (a claim); a negative value indicates a net winner who received more than was deposited and may be exposed to avoidance claims, subject to lookback periods and defences.

**Example (synthetic data):**

```python
import pandas as pd

tx = pd.DataFrame({
    "account": ["A", "A", "B", "B", "C", "C", "C"],
    "type": ["deposit", "withdrawal", "deposit", "withdrawal", "deposit", "deposit", "withdrawal"],
    "amount": [100, 60, 100, 180, 500, 50, 100],
})
tx["signed"] = tx["amount"].where(tx["type"] == "deposit", -tx["amount"])
ne = tx.groupby("account")["signed"].sum().rename("net_equity").to_frame()
ne["status"] = ne["net_equity"].apply(
    lambda x: "net loser (claim)" if x > 0 else "net winner (clawback exposure)"
)
for acct, row in ne.iterrows():
    print(f"{acct}: net_equity={int(row['net_equity']):+d}  {row['status']}")
```

**Output** (hypothetical)

```text
A: net_equity=+40  net loser (claim)
B: net_equity=-80  net winner (clawback exposure)
C: net_equity=+450  net loser (claim)
```

Account A's final statement might show 300, but the claim is 40, because the statement value is fictitious profit.

### Legal and Recovery Outcomes

**Criminal.** Madoff pleaded guilty to 11 felony counts in March 2009 and was sentenced to 150 years in June 2009. Several associates and employees were convicted or pleaded guilty (see table above).

**SIPA liquidation.** The trustee runs a liquidation under the Securities Investor Protection Act. One hundred percent of the trustee's recoveries are allocated to the Customer Fund for distribution to customers with allowed claims, and none of the money recovered is used to pay administrative costs. Admitted claims amount to $20.3 billion, and the trustee had recovered $15.3 billion by March 2026 through legal action against Madoff associates and others. A seventeenth pro rata interim distribution of more than $253 million began in February 2026, bringing the aggregate customer payout to nearly $15.38 billion. The trustee has estimated customer principal losses at $17.5 billion and payouts go to 2,656 customers with valid claims. SIPC advances support customers' claims up to its statutory limit ($500,000 per customer at the time of the collapse) [verify current limits]. [www.businesswire.com +3](https://www.businesswire.com/news/home/20260227862149/en)

**Department of Justice victim fund.** The Department of Justice recovered an additional $4.3 billion. That fund originally held $4.05 billion and grew as the Justice Department recovered additional assets. [Wikipedia](https://en.wikipedia.org/wiki/Recovery_of_funds_from_the_Madoff_investment_scandal)[insurancejournal](https://www.insurancejournal.com/news/national/2025/01/02/806703.htm)

**Net equity ruling.** The bankruptcy court and the Second Circuit (2011) approved the net investment method, rejecting the alternative of allowing claims at the final statement amounts. Certiorari was later denied [verify citations].

**Avoidance litigation.** The trustee brought many actions to recover transfers from net winners, feeder funds and others. Courts limited claims in several ways:

- Two-year lookback for fraudulent-transfer claims under the Bankruptcy Code, with longer state-law lookbacks available for actual-intent claims in some circumstances.
- A securities "safe harbor" that, per the Second Circuit, generally protects transfers to customers except those made with actual intent within the two-year period [verify scope and later decisions].
- Good-faith, inquiry notice and willful blindness standards for transferees.
- Standing: federal judges dismissed about $20 billion of common-law claims against JPMorgan and UBS and about $9 billion against HSBC, because the trustee could assert only claims belonging to the estate. [ponzitracker](https://ponzitracker.com/home/tag/Picard)

**Settlements and forfeitures.** Large recoveries came from the Picower estate (about $7.2 billion) and from bank and fund resolutions. A June 2025 settlement with Luxembourg funds returned $498.3 million, representing all transfers the funds had received from the firm. [insurancejournal](https://amp.insurancejournal.com/news/national/2025/06/05/826419.htm)

### Reforms and Responses

- **Custody Rule amendments (2009).** Investment advisers with custody of client assets face surprise examinations by an independent public accountant, and clearer requirements for qualified custodians and account statements [verify details].
- **Whistleblower program (2010).** Dodd-Frank created monetary awards for original information that leads to successful enforcement actions.
- **SEC internal changes.** Improvements to handling of tips, complaints and referrals, and a stronger focus on examiner expertise and verification of third-party records.
- **Broker-dealer audit oversight.** PCAOB oversight of auditors of broker-dealers.
- **Investor-protection debates.** Increased attention to custody structure, SIPC limits and the role of feeder-fund due diligence.

### Lessons for Practitioners

- **Verify existence independently.** Obtain records from independent depositories, clearing houses and custodians. Do not rely on statements from the party being tested.
- **Test feasibility before trusting.** Return smoothness, strategy capacity and correlation can be tested with public data.
- **Treat concentrated control as a risk.** One entity acting as adviser, broker, clearer and custodian removes independent checks.
- **Assess the auditor's capacity.** The size, experience and independence of an auditor relative to the assets matters.
- **Do not outsource due diligence entirely.** Feeder funds that accept the manager's statements inherit the risk.
- **Follow whistleblowers and anomalies to primary evidence.** The SEC lacked the step of checking independent third-party records.
- **Use net cash flows for loss allocation.** Statement balances in a Ponzi scheme are fictitious.

**Conclusion**

The Madoff scheme succeeded for decades because customers, feeder funds, a tiny auditor and regulators accepted records produced by the same person who controlled the money. The strategy was implausible on its face, and independent records at clearing and depository institutions could have exposed it. The recovery process, driven by net equity, avoidance litigation and settlements, has returned most of the principal lost, and the case reshaped custody, whistleblower and auditor-oversight practices.

**Related Topics**

- Ponzi and pyramid scheme forensic analysis
- Net equity, net winners and clawback law
- SIPA liquidations and SIPC protection limits
- Custody rule and surprise examinations
- Feeder-fund due diligence and operational due diligence
- Option-strategy feasibility and capacity analysis
- Return smoothing and performance-statistics red flags
- Broker-dealer auditor oversight (PCAOB)
- SEC examination and whistleblower program design
- Parallel cases: Stanford Financial, Allen Stanford, Petters Group, Bayou Hedge Fund, Mavrodi's MMM, and OneCoin