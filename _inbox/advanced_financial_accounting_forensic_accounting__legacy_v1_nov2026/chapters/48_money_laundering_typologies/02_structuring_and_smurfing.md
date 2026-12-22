## Structuring and Smurfing


### Overview

**Structuring** is the practice of dividing a transaction, or a series of transactions, into smaller amounts so that no single transaction triggers a regulatory reporting, recordkeeping, or due diligence requirement. **Smurfing** is a variant in which the work is spread across multiple people (called *smurfs*, *runners*, *couriers*, or *money mules*) and often across multiple accounts, branches, or institutions.

Both are classic **placement-stage** techniques. Placement is the first stage of the money laundering cycle, in which illicit cash is introduced into the financial system. The aim is to convert bulky, traceable currency into bank balances, monetary instruments, or electronic value without creating reports that would draw attention.

For forensic accountants, these typologies matter in three ways:

1. **Detection:** recognizing patterns in bank records, ledgers, and transaction data that are consistent with threshold avoidance.
2. **Reconstruction:** quantifying the volume and probable source of laundered funds using indirect methods.
3. **Testimony and reporting:** documenting facts, methods, and calculations in a way that supports attorneys, regulators, or prosecutors without opining on intent.

**Scope note:** This material is written for detection, investigation, compliance, and education. It describes the typology and its indicators so practitioners can recognize and analyze it. It is general educational content, not legal advice. Thresholds, statutes, and agency guidance change, so values marked **[verify]** should be confirmed against current law and the relevant jurisdiction before use.

**Key Points**

- Structuring is a crime in its own right in the U.S. (and in several other jurisdictions), even when the underlying funds are entirely legitimate.
- Smurfing is a method of structuring that uses multiple people or accounts; "structuring" is the broader term.
- Detection relies on aggregation, behavioral baselines, and network analysis rather than on any single transaction.
- Patterns are indicators, not proof of intent. Intent must be established with corroborating evidence.

### Core Definitions

| Term | Definition |
| --- | --- |
| **Structuring** | Conducting or arranging transactions in amounts or patterns designed to evade a reporting or recordkeeping requirement |
| **Smurfing** | Structuring performed through multiple individuals, each conducting small transactions on behalf of a controller |
| **Smurf / runner / courier** | A person who conducts transactions for another, knowingly or unknowingly |
| **Money mule** | A person who transfers or receives illicit funds for others, sometimes recruited through false job offers or romance scams |
| **Funnel account** | An account into which many deposits from different locations or depositors are collected and then moved onward quickly |
| **Reporting threshold** | The amount at or above which a report, record, or enhanced procedure is required (for example, a currency transaction report) |
| **Aggregation** | Combining multiple transactions by or on behalf of the same person within a defined period to test against a threshold |
| **Cuckoo smurfing** | A FATF-described typology in which criminal cash deposits are made into the account of an unwitting beneficiary who is expecting a legitimate overseas remittance |
| **Placement** | The stage at which illicit cash first enters the financial system |

### Threshold Avoidance Concept

Structuring only makes sense relative to a threshold. Let $T$ be the reporting threshold and $x_i$ be an individual transaction amount. A single transaction triggers a report when $x_i > T$ (for U.S. currency transaction reports, "more than" 10,000 USD). Structuring seeks to keep every $x_i \le T$ while the aggregate over a business day or window is much larger:

$$A_i(t, w) = \sum_{k=t-w+1}^{t} x_{i,k}$$

where $A_i(t,w)$ is the aggregate for customer or account $i$ over a window of $w$ days ending on day $t$. A classic structuring signature is $\max_k x_{i,k} \le T$ while $A_i(t,w) \gg T$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 370" width="720" height="370" role="img" aria-labelledby="bunchTitle">
<title id="bunchTitle">Bunching Below the Reporting Threshold (svg_diagram)</title>
<rect x="0" y="0" width="720" height="370" fill="#ffffff" />
<text x="360" y="26" font-family="Arial, sans-serif" font-size="17" font-weight="bold" text-anchor="middle" fill="#111111">Bunching Below the Reporting Threshold (svg_diagram)</text>
<text x="360" y="46" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Illustrative fictitious distribution of cash deposit amounts</text>
<line x1="70" y1="300" x2="680" y2="300" stroke="#111111" stroke-width="1.5" />
<line x1="70" y1="70" x2="70" y2="300" stroke="#111111" stroke-width="1.5" />
<rect x="90" y="240" width="70" height="60" fill="#90a4ae" stroke="#37474f" />
<rect x="180" y="249" width="70" height="51" fill="#90a4ae" stroke="#37474f" />
<rect x="270" y="258" width="70" height="42" fill="#90a4ae" stroke="#37474f" />
<rect x="360" y="150" width="70" height="150" fill="#ef6c00" stroke="#bf360c" />
<rect x="450" y="288" width="70" height="12" fill="#90a4ae" stroke="#37474f" />
<rect x="540" y="291" width="70" height="9" fill="#90a4ae" stroke="#37474f" />
<text x="125" y="234" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">40</text>
<text x="215" y="243" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">34</text>
<text x="305" y="252" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">28</text>
<text x="395" y="144" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">100</text>
<text x="485" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">8</text>
<text x="575" y="285" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">6</text>
<line x1="440" y1="72" x2="440" y2="300" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="440" y="66" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#c62828">Threshold: 10,000 USD</text>
<text x="125" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">6.0-7.0</text>
<text x="215" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">7.0-8.0</text>
<text x="305" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">8.0-9.0</text>
<text x="395" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">9.0-10.0</text>
<text x="485" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">10.0-11.0</text>
<text x="575" y="320" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">11.0-12.0</text>
<text x="375" y="345" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Deposit amount band (thousands of USD)</text>
<text x="22" y="190" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111" transform="rotate(-90 22 190)">Number of deposits</text>
</svg>

A smooth, declining distribution would be expected for ordinary cash deposits. A sharp spike immediately below the threshold with a sudden drop above it (a **bunching** pattern) is a statistical anomaly worth investigating.

### Legal and Regulatory Framework

#### United States

The U.S. framework centers on the **Bank Secrecy Act (BSA)** and its implementing regulations. Thresholds and citations below reflect common baseline values **[verify current]**.

| Requirement | Typical threshold | Authority (illustrative) |
| --- | --- | --- |
| Currency Transaction Report (CTR) | More than $10,000 in currency in one business day, aggregated by or on behalf of one person | 31 U.S.C. § 5313; 31 CFR §§ 1010.311, 1010.313 |
| Form 8300 (cash received in a trade or business) | More than $10,000 | 26 U.S.C. § 6050I; 31 U.S.C. § 5331 |
| Report of International Transportation of Currency or Monetary Instruments (CMIR) | More than $10,000 across the border | 31 U.S.C. § 5316 |
| Records for cash purchases of monetary instruments | $3,000 to $10,000 | 31 CFR § 1010.415 |
| Funds transfer recordkeeping and travel rule | $3,000 or more | 31 CFR § 1010.410 |
| Suspicious Activity Report (SAR), banks | Generally $5,000 or more where potential money laundering or BSA violations are involved, with other triggers at different amounts | 31 CFR § 1020.320 |
| SAR, money services businesses | $2,000 or more | 31 CFR § 1022.320 |
| SAR, casinos | $5,000 or more | 31 CFR § 1021.320 |

FinCEN may also issue **Geographic Targeting Orders (GTOs)** that temporarily lower reporting thresholds for specified businesses in specified areas. These are time-limited and change frequently **[verify current orders]**.

#### The Structuring Offense

**31 U.S.C. § 5324** prohibits, in substance:

1. Causing or attempting to cause a domestic financial institution to fail to file a required report.
2. Causing or attempting to cause an institution to file a report containing a material omission or misstatement.
3. Structuring or assisting in structuring (or attempting to do so) one or more transactions with one or more financial institutions, for the purpose of evading a reporting requirement.

**Elements commonly analyzed:**

- A reporting requirement exists and applies.
- The person knew of the requirement (after the 1994 amendments, the government generally does not need to prove the person knew structuring itself is illegal **[verify]**).
- The person acted *for the purpose of evading* the requirement.
- A transaction or transactions with a domestic financial institution were conducted, arranged, or attempted.

**Penalties:** Violations are punishable by fines and imprisonment of up to five years, increasing to up to ten years where the offense occurs while violating another law or as part of a pattern of illegal activity involving more than $100,000 in a twelve-month period **[verify]**. Forfeiture of property involved in the offense is also available through civil and criminal mechanisms (for example, 31 U.S.C. § 5317 and 18 U.S.C. § 982).

**Related provisions:**

- **18 U.S.C. § 1956(a)(1)(B)(ii):** laundering of proceeds of specified unlawful activity with knowledge that the transaction is designed to avoid a federal or state reporting requirement.
- **18 U.S.C. § 371:** conspiracy.
- **18 U.S.C. § 1960:** unlicensed money transmitting business.

**Notable case law:**

| Case | Relevance |
| --- | --- |
| *Ratzlaf v. United States* (1994) | The Supreme Court held that the then-existing statute required proof the defendant knew the structuring was unlawful; Congress subsequently amended the statute **[verify details]** |
| *United States v. Bajakajian* (1998) | Established that forfeiture of funds in a currency reporting violation can violate the Excessive Fines Clause if grossly disproportional to the offense |

**Enforcement policy note:** In the past, civil forfeiture actions against legitimate small businesses that structured deposits without any other crime drew criticism, and agency policies on pursuing such cases have been revised over time **[verify current DOJ and IRS policy]**.

#### International Context

| Jurisdiction / body | Approach (high level) **[verify]** |
| --- | --- |
| **FATF** | Treats structuring and smurfing as recognized placement typologies and requires customer due diligence and suspicious transaction reporting |
| **Canada** | Large cash transaction reports for amounts of CAD 10,000 or more, with a 24-hour aggregation rule; suspicious transaction reporting to FINTRAC |
| **Australia** | Threshold transaction reports for AUD 10,000 or more in cash; structuring is a standalone offense under the AML/CTF Act |
| **United Kingdom** | No routine currency transaction report regime; relies on suspicious activity reporting and money laundering offenses under the Proceeds of Crime Act 2002 |
| **European Union** | AML directives and regulations require due diligence on occasional transactions above set thresholds and are moving toward a harmonized cash payment cap; member-state rules vary |

**Key Points**

- Structuring is defined by *purpose*, not by amount alone. Depositing 9,500 USD is lawful if made without intent to evade.
- A transaction of exactly 10,000 USD does not trigger a U.S. CTR, because the threshold is "more than" 10,000 USD.
- Forfeiture exposure can exist even when the funds are from a legal source.
- Institutions that fail to detect and report patterns face their own regulatory and criminal exposure.

### Structuring and Smurfing in the Money Laundering Cycle

```mermaid
flowchart LR
    A["Illicit cash proceeds"] --> B["Controller divides cash into smaller sums"]
    B --> C1["Courier 1: deposit at Branch A"]
    B --> C2["Courier 2: deposit at Branch B"]
    B --> C3["Courier 3: ATM or other institution"]
    C1 --> D["Recipient or funnel account"]
    C2 --> D
    C3 --> D
    D --> E["Rapid onward movement: wires, checks, purchases"]
    E --> F["Layering and integration"]
    G["Control point: CTR aggregation and monitoring"] -.-> C1
    G -.-> C2
    H["Control point: network and flow-through analytics"] -.-> D
    I["Control point: SAR filing and law enforcement referral"] -.-> E
```

The flow shows where the typology is vulnerable. Individual deposits are small, but the common recipient, the shared timing, and the rapid onward movement leave a recognizable footprint.

### Typology Variations and Channels

| Variation | Description | Where it leaves evidence |
| --- | --- | --- |
| **Single-actor, multi-day structuring** | One person makes repeated sub-threshold cash deposits over days or weeks | Account statements, teller logs, deposit slips, CCTV |
| **Single-actor, multi-branch or multi-bank** | One person visits several branches or institutions on the same day | Branch identifiers, timestamps, interbank records, subpoenaed records from multiple institutions |
| **Classic smurfing** | Multiple couriers deposit into one or several accounts | Depositor identification, shared addresses or phones, common beneficiary |
| **Monetary instrument purchases** | Cash used to purchase money orders, cashier's checks, or traveler's checks in sub-threshold amounts, often sequentially numbered | Instrument logs, sequential serial numbers, deposit patterns of the instruments |
| **ATM and remote deposit channels** | Cash deposited through ATMs, deposit-taking kiosks, or depository networks | ATM transaction logs, device IDs, location data |
| **Money services business (MSB) transfers** | Multiple sub-threshold remittances by multiple senders to the same beneficiary | MSB agent records, sender and beneficiary data |
| **Casino and gaming activity** | Chip purchases and cash-outs below reporting levels, often with little play | Casino cage and player-tracking records |
| **Prepaid and stored value cards** | Cash loaded onto multiple cards in small amounts | Issuer load logs, device and card identifiers |
| **Virtual currency kiosks and exchanges** | Cash converted to virtual assets in sub-threshold amounts, or fiat-to-crypto transfers split among multiple accounts | Kiosk logs, wallet addresses, exchange KYC records, blockchain analytics |
| **Cuckoo smurfing** | Criminal cash deposited into an unwitting beneficiary's account, mirroring an expected remittance | Remittance records, mismatch between the sender's and depositor's identity, funds-flow reconciliation |
| **Cross-border carrying below declaration limits** | Couriers carry cash across borders in amounts below declaration thresholds | Customs records, travel records, subsequent deposits |
| **Business-cover structuring** | Illicit cash blended into deposits of a cash-intensive business | Revenue-to-deposit mismatch, inventory and sales tax discrepancies |

### Red Flags and Behavioral Indicators

No single indicator proves structuring. Weight them in combination and in context.

| Category | Indicators |
| --- | --- |
| **Transaction amount patterns** | Repeated cash deposits just below a threshold; amounts clustered in a narrow band (for example, 80% to 99% of the threshold); multiple deposits whose daily total exceeds the threshold while each is below it |
| **Timing and frequency** | Deposits on consecutive days or multiple times per day; deposits at several branches in a short period; activity timed around holidays or weekends to exploit processing gaps |
| **Customer behavior** | Reluctance to provide identification or information about the source of cash; reducing a deposit after being told about reporting requirements; asking about reporting thresholds; splitting a deposit between accounts or tellers after a CTR is mentioned |
| **Profile mismatch** | Cash volume inconsistent with stated occupation, business type, or historical activity; sudden increase in cash activity |
| **Third-party indicators** | Multiple unrelated individuals depositing into one account; depositors with shared addresses, phone numbers, or devices; depositors who travel between locations and appear to be coordinated |
| **Account activity** | Rapid movement of funds out after deposits (high flow-through); account opened recently with immediate high activity; many small cash-ins followed by one large wire or check |
| **Monetary instruments** | Purchases of multiple instruments at different locations on the same day; consecutive serial numbers; instruments payable to the same party |
| **Employee or insider red flags** | Staff encouraging customers to split transactions, waiving or failing to file reports, or developing unusual relationships with high-volume cash customers |
| **Cash-intensive business indicators** | Deposits that exceed POS records, sales tax filings, or purchase volume; uniformly "round" sub-threshold deposits regardless of actual daily sales |

### Detection Analytics

#### 1. Rolling-Window Aggregation

The aggregation rule from earlier is implemented by summing cash transactions per customer over daily and multi-day windows and flagging cases where individual items stay under the threshold while the sum does not.

**Example**

Illustrative PostgreSQL query (syntax and window-frame support may vary by database engine and version):

```sql
WITH daily AS (
    SELECT
        customer_id,
        CAST(txn_ts AS date)  AS txn_date,
        SUM(amount)           AS cash_total,
        COUNT(*)              AS n_txn,
        MAX(amount)           AS max_single,
        COUNT(DISTINCT branch_id) AS n_branches
    FROM cash_transactions
    WHERE txn_type = 'CASH_IN'
    GROUP BY customer_id, CAST(txn_ts AS date)
),
rolling AS (
    SELECT
        d.*,
        SUM(cash_total) OVER (
            PARTITION BY customer_id
            ORDER BY txn_date
            RANGE BETWEEN INTERVAL '6 days' PRECEDING AND CURRENT ROW
        ) AS cash_7d
    FROM daily d
)
SELECT *
FROM rolling
WHERE max_single <= 10000
  AND (cash_total > 10000 OR cash_7d > 25000)
ORDER BY cash_7d DESC;
```

**Output**

A result set listing customer-days where no single deposit exceeded the threshold, but the daily total or the seven-day total was high. The 25,000 USD seven-day cutoff above is an arbitrary tuning parameter for illustration, not a regulatory value.

#### 2. Threshold Bunching (Distribution) Analysis

Define a band just below the threshold, $[\beta T, T]$ with $0.5 < \beta < 1$ (for example, $\beta = 0.9$), and a comparison band of equal width just above it, $(T, (2-\beta)T]$. The **bunching ratio** is

$$B = \frac{n_{[\beta T,\,T]}}{n_{(T,\,(2-\beta)T]}}$$

where $n$ counts transactions in each band. For a population without threshold avoidance, $B$ should be near 1 (allowing for the natural downward slope of amounts). A large $B$ indicates excess mass below the line.

A proportion test compares a customer's share of deposits falling in the near-threshold band against a peer or historical baseline $p_0$:

$$z = \frac{\hat{p} - p_0}{\sqrt{\dfrac{p_0 (1 - p_0)}{n}}}$$

where $\hat{p}$ is the observed share and $n$ is the number of deposits. For small $n$, an exact binomial test is more appropriate. These tests assume independent transactions, which may not hold for habitual behavior, so results are screening indicators *[Inference]*.

**Example**

Illustrative Python (library function names and behavior can vary by version):

```python
import pandas as pd
from scipy.stats import binomtest

T = 10_000
beta = 0.90

df = pd.read_csv("cash_in.csv", parse_dates=["txn_ts"])
df["in_band"] = (df["amount"] >= beta * T) & (df["amount"] <= T)

# Population baseline share of deposits in the near-threshold band
p0 = df["in_band"].mean()

results = []
for cust, g in df.groupby("customer_id"):
    n = len(g)
    k = int(g["in_band"].sum())
    if n >= 8:  # minimum activity for a meaningful test
        pval = binomtest(k, n, p0, alternative="greater").pvalue
        results.append((cust, n, k, k / n, pval))

out = (pd.DataFrame(results, columns=["customer_id", "n", "k_in_band", "share", "p_value"])
         .sort_values("p_value"))
print(out.head(20))
```

**Output**

A ranked table of customers with the highest statistical concentration of deposits in the near-threshold band. Because many customers are tested, apply a multiple-comparison adjustment (for example, a false discovery rate procedure) or treat p-values as ranking scores, not as proof.

#### 3. Network and Smurf Ring Analytics

Smurfing leaves a graph signature. Represent depositors, accounts, beneficiaries, addresses, phones, and devices as nodes, and transactions or shared attributes as edges. Useful measures include:

- **Fan-in:** number of distinct depositors to one account within a window.
- **Fan-out:** number of distinct recipients of funds from one account.
- **Shared-attribute clusters:** depositors who share addresses, phone numbers, IP addresses, or device identifiers.
- **Flow-through ratio:**

$$FTR_{i}(w) = \frac{\text{Outflows}_i(w)}{\text{Inflows}_i(w)}$$

An $FTR$ close to 1 within a short window, combined with high fan-in, is consistent with a funnel account.

#### 4. Behavioral Baselines and Peer Comparison

Compare each customer's cash activity to:

- Its own history (change-point detection on volume, frequency, and amount distribution).
- Peers of the same business type and size.
- Expected activity from independent business data (sales tax filings, POS data, inventory purchases).

#### 5. Sequencing and Instrument Analysis

For monetary instruments, sort by serial number and purchase date. Runs of sequential instruments bought at different locations or by different purchasers on the same day are a classic indicator.

**Key Points**

- Aggregation catches same-day and rolling structuring; bunching catches amount avoidance; network analytics catches smurfing; baselines catch profile mismatch.
- Rules should be periodically tested "below the line" (testing near threshold values) so monitoring does not only alert on the exact patterns it was designed around.
- Model parameters (bands, windows, minimum counts) must be documented, validated, and tuned using feedback on alert outcomes.

### Investigation Workflow

```mermaid
flowchart TD
    A["Alert or referral received"] --> B["Scope and preserve records"]
    B --> C["Aggregate transactions by person, account, and day"]
    C --> D["Profile test: bunching, frequency, branches"]
    D --> E{"Pattern consistent with threshold avoidance?"}
    E -- "No" --> F["Document alternative explanations and close or monitor"]
    E -- "Yes" --> G["Identify all participants and accounts"]
    G --> H["Trace source and application of funds"]
    H --> I["Compare deposits to legitimate sources: sales, payroll, loans"]
    I --> J["Quantify unexplained funds"]
    J --> K["Corroborate intent evidence: statements, communications, behavior"]
    K --> L["Report facts and calculations to counsel"]
    L --> M["Compliance escalation: SAR consideration or referral"]
```

### Forensic Reconstruction Techniques

Once structured activity is identified, the forensic accountant quantifies its scale and compares it with legitimate explanations.

#### Bank Deposits Method

Used when the subject's funds flow primarily through bank accounts. Unexplained deposits are estimated by removing deposits with identifiable non-income origins and adding cash spent outside the banking system.

$$U = (D - T_r - N) + E_c - R$$

where:

- $U$ is unexplained or potentially unreported funds.
- $D$ is total deposits across all accounts.
- $T_r$ is transfers between the subject's own accounts.
- $N$ is deposits with documented non-income sources (loan proceeds, documented gifts, redeposited refunds).
- $E_c$ is cash expenditures made outside the banking system.
- $R$ is known legitimate income for the period.

#### Revenue Reasonableness Test (Cash-Intensive Businesses)

$$\text{Excess cash deposits} = \text{Cash deposits} - \text{Documented cash sales}$$

Documented cash sales come from register tapes, POS reports, and sales tax returns. A persistent positive difference, together with sub-threshold deposit patterns, warrants deeper analysis.

#### Source and Application of Funds

Trace where the structured funds go: onward wires, purchase of assets, loan repayments, payments to related parties. This links the placement activity to layering and integration behavior.

#### Evidence Sources

| Source | Use |
| --- | --- |
| Bank statements, deposit slips, teller records | Amounts, timing, depositor identity, branch |
| Branch and ATM CCTV and ATM logs | Identify who conducted each transaction |
| Account opening and KYC files | Declared occupation, expected activity, beneficial owners |
| Monetary instrument logs | Purchaser identity and serial number sequences |
| POS data, sales tax returns, inventory and purchase records | Legitimate revenue benchmark |
| Communications and device records (obtained lawfully, usually through counsel or legal process) | Evidence of coordination and purpose |
| Public records and corporate registries | Link couriers, addresses, and entities |

**Confidentiality note:** In the U.S., SARs and information that would reveal their existence are generally confidential and may not be disclosed to the subject or outside permitted channels (31 U.S.C. § 5318(g)(2); 31 CFR § 1020.320(e)) **[verify]**. Forensic accountants outside a financial institution should not expect access to SARs, and anyone who has access must not disclose them.

### Worked Example

**Scenario (fictitious):** Northgate Convenience LLC is a single-store business whose bank profile lists expected cash deposits of roughly 4,000 to 5,000 USD per day. The bank's monitoring flags the account. Over five consecutive business days, the following cash deposits were made at three branches by the owner and one employee.

| Date | Branch | Depositor | Amount (USD) |
| --- | --- | --- | --- |
| Mar 3 | A | Owner | 9,500 |
| Mar 3 | B | Owner | 9,200 |
| Mar 3 | C | Employee | 9,400 |
| Mar 4 | A | Owner | 9,800 |
| Mar 4 | B | Owner | 9,100 |
| Mar 5 | A | Owner | 9,700 |
| Mar 6 | A | Employee | 9,900 |
| Mar 6 | C | Employee | 9,400 |
| Mar 7 | B | Owner | 9,600 |

**Step 1: Per-transaction test.** All nine deposits are at or below 10,000 USD, so none individually triggers a CTR.

**Step 2: Daily aggregation.**

| Date | Deposits | Daily aggregate (USD) | Exceeds 10,000 USD? |
| --- | --- | --- | --- |
| Mar 3 | 3 | 28,100 | Yes |
| Mar 4 | 2 | 18,900 | Yes |
| Mar 5 | 1 | 9,700 | No |
| Mar 6 | 2 | 19,300 | Yes |
| Mar 7 | 1 | 9,600 | No |
| **Total** | **9** | **85,600** |  |

Three of five days exceed the threshold in aggregate when deposits made by or on behalf of the same business are combined.

**Step 3: Proximity measure.** The mean deposit is $85{,}600 / 9 \approx 9{,}511$ USD, or $\bar{\rho} = 9{,}511 / 10{,}000 \approx 0.951$ of the threshold.

**Step 4: Statistical screening.** Suppose the business's own historical share of cash deposits in the 9,000 to 10,000 USD band is $p_0 = 0.05$. The probability that all nine of nine deposits fall in that band under that baseline is

$$0.05^{9} \approx 1.95 \times 10^{-12}$$

This calculation assumes independence between deposits and a correct baseline, so it is a screening indicator and not a probability of guilt *[Inference]*.

**Step 5: Revenue reasonableness.** Register tapes and sales tax data show documented cash sales of about 4,300 USD per day, or 21,500 USD over five days.

$$\text{Excess cash deposits} = 85{,}600 - 21{,}500 = 64{,}100 \text{ USD}$$

**Step 6: Alternative explanations tested.**

| Alternative explanation | Test |
| --- | --- |
| Seasonal or one-time sales surge | Compare to prior-year periods, inventory purchases, and sales tax filings |
| Deposit-limit constraints (ATM or armored-car caps) | Review whether deposits were made at ATMs or through a service with a cap, and whether over-the-counter deposits were available |
| Prior accumulated cash being banked | Review earlier deposit history and cash-on-hand records |
| Legitimate non-sales cash (for example, owner contribution) | Request documentation of source |
| Coincidental clustering | Examine a longer history to see if the pattern persists |

**Step 7: Onward flow.** Within 48 hours of each deposit, the account sends wires to a third-party entity. The flow-through ratio for the period is 0.92, consistent with a pass-through pattern.

**Output**

- A chronology of deposits and daily aggregates.
- Quantified excess cash deposits of 64,100 USD relative to documented sales.
- A flow-through analysis showing rapid onward movement.
- A list of alternative explanations tested, with results.
- A recommendation to counsel and the compliance function for further steps, including regulatory reporting considerations.

**Conclusion:** The data show a pattern consistent with threshold avoidance and a revenue mismatch. Intent to evade reporting requirements, and the illicit source of any funds, require further evidence beyond the transaction analysis.

### Common Pitfalls and False Positives

| Pitfall | Explanation | Mitigation |
| --- | --- | --- |
| **Treating clustering as intent** | Habitual deposits, ATM caps, or armored-car limits can create sub-threshold clustering | Test alternative explanations and report patterns, not conclusions about intent |
| **Ignoring aggregation rules** | Failing to combine multi-branch or multi-account deposits understates activity | Aggregate by person and by "on behalf of" relationships across channels |
| **Over-reliance on a fixed threshold** | Sophisticated actors may use varying amounts, so rules tuned only to 9,000 to 9,999 USD can miss activity | Use behavioral baselines, network analytics, and periodic below-the-line testing |
| **Small-sample statistics** | Few observations make tests unreliable | Set minimum activity counts and use exact tests |
| **Misidentification of couriers** | Unwitting individuals (for example, mules recruited online) may appear as principals | Corroborate identity, relationships, and knowledge before drawing conclusions |
| **Confirmation bias** | Looking only for evidence of structuring | Document exculpatory and neutral findings |
| **Breach of SAR confidentiality** | Disclosing SAR existence to subjects or unauthorized parties | Follow legal restrictions and institutional protocols |
| **Tipping off** | Alerting the subject during an inquiry | Restrict communications to need-to-know and consult counsel |

### Institutional Controls and Reporting

Financial institutions and covered businesses reduce exposure through layered controls:

1. **Customer due diligence (CDD) and know-your-customer (KYC):** document expected activity, source of funds, and beneficial ownership so deviations are measurable.
2. **Transaction monitoring scenarios:** aggregation, bunching, velocity, multi-branch, and network scenarios, with documented thresholds and periodic validation.
3. **CTR aggregation processes:** systems that combine multiple transactions across branches and channels by person.
4. **Staff training and escalation:** frontline staff must know that they cannot advise customers how to avoid reports and must escalate attempts to evade.
5. **Investigations and SAR decisioning:** documented review of alerts and timely filing. SAR deadlines in the U.S. are generally 30 calendar days from initial detection of facts that may constitute a basis for filing, extended up to 60 days when no suspect is identified **[verify]**. Continuing-activity reviews are usually performed on a recurring cycle **[verify current guidance]**.
6. **Independent testing and model governance:** audit and validation of monitoring logic and data quality.
7. **Record retention:** the BSA generally requires retaining many records for five years **[verify]**.
8. **Insider-risk controls:** monitoring for employee collusion and conflicts of interest.

**Enforcement theme:** Regulators and prosecutors have repeatedly emphasized that institutions must monitor and act on cash patterns. For example, in 2024 a large U.S. bank entered criminal and regulatory resolutions that cited, among other failures, gaps in transaction monitoring that allowed laundering networks to move funds through its branches **[verify details and amounts]**. The general lesson is that systemic monitoring weaknesses can carry penalties far larger than those facing individual smurfs.

### Emerging Challenges

- **Virtual currency kiosks and exchanges:** Cash-to-crypto conversion at kiosks, and splitting of fiat or virtual asset transfers across many accounts, extends structuring patterns to new rails. Blockchain analytics supplements traditional bank analysis.
- **Peer-to-peer payment apps and prepaid cards:** Many small transfers among linked accounts can reproduce smurfing behavior at digital speed.
- **Recruitment of mules through social media and fake job offers:** Many couriers are unwitting or only partially aware, complicating attribution of intent.
- **Real-time payments:** Faster settlement reduces the window for interdiction and increases the importance of pre-event monitoring.
- **Cross-institution blind spots:** A single institution sees only its slice of the activity. Information-sharing mechanisms (such as U.S. section 314(b) voluntary sharing among institutions **[verify]**) and public-private partnerships help close the gap.
- **Data-driven detection:** Machine learning and graph analytics improve detection but require explainability, bias testing, and governance.

### Best-Practice Checklist

- Confirm which reporting thresholds and aggregation rules apply in the jurisdiction and time period of the activity
- Aggregate by person, account, branch, channel, and "on behalf of" relationships before testing against thresholds
- Use both rule-based screens and statistical or network analytics
- Establish a baseline from the customer's history, peers, and independent business data
- Test and document alternative explanations for every flagged pattern
- Quantify using indirect methods (bank deposits, revenue reasonableness, source and application of funds)
- Preserve original records and maintain a chain of custody
- Report observed facts, methods, and calculations without asserting guilt or intent
- Respect SAR confidentiality and avoid tipping off
- Escalate suspected insider involvement and consult counsel on privilege and reporting obligations
- Reassess monitoring parameters periodically, including testing just below current thresholds

**Conclusion**

Structuring and smurfing are fundamentally about the relationship between transaction size and regulatory visibility. Their defining feature is not the amount of any one transaction but the pattern: amounts avoiding a line, activity spread across time, places, and people, and funds that move onward quickly. Effective forensic work combines aggregation, distributional and network analytics, and indirect financial reconstruction, while carefully testing legitimate explanations and keeping findings factual. Because intent is an element of the offense, the forensic accountant's role is to document the pattern, quantify the flows, and supply the corroborating context that counsel and regulators need to evaluate purpose.

**Related Topics**

- Money laundering stages: placement, layering, and integration
- Bank Secrecy Act reporting: CTRs, SARs, Form 8300, and CMIRs
- Customer due diligence, enhanced due diligence, and beneficial ownership
- Transaction monitoring design, tuning, and model validation
- Funnel accounts, money mules, and payable-through account risk
- Cash-intensive businesses and revenue reasonableness testing
- Indirect methods of proving income: net worth, expenditures, and bank deposits
- Trade-based money laundering and cross-border cash movement
- Virtual asset laundering and blockchain analytics
- Asset forfeiture and recovery
- Link analysis and graph analytics in financial investigations
- Expert reporting and testimony in money laundering cases