## Danske Bank and HSBC Money Laundering Failures


### Scope and Purpose

This reference compares two landmark anti-money laundering (AML) enforcement cases. Both are used to study how control failures at a single business line or branch can expose a global financial institution to criminal liability, regulatory penalties, and investor claims.

- **Danske Bank (Denmark)**: a non-resident customer portfolio at its small Estonian branch, which cleared very large suspicious flows.
- **HSBC (UK/US/Mexico)**: weak controls at HSBC Mexico and the bank's US correspondent-banking hub, which let drug-trafficking proceeds and sanctioned-country payments reach the US financial system.

The material is written for forensic accountants, AML investigators, auditors, and compliance professionals.

**Key Points**

- Both cases involved **group-level governance failures**, not only local misconduct. Known risks were rated too low, escalations were ignored, and compliance was under-resourced relative to revenue.
- Both institutions earned fees from high-risk flows. Revenue concentration in the risky business line weakened the incentive to challenge it.
- Both ended in US criminal resolutions: a guilty plea for Danske and a deferred prosecution agreement (DPA) for HSBC. US dollar clearing gave the US jurisdiction over foreign institutions.
- Detection is a "needle in a haystack" problem. Forensic work depends on funds-flow reconstruction, beneficial-ownership analysis, and calibrated transaction monitoring.
- Accounting consequences include provisions, contingent liability disclosure, disgorgement, and securities-fraud exposure for misleading investor disclosures.

**Accuracy note**: Figures below come from public enforcement documents and press reporting. Amounts, flow estimates, and currency conversions differ across sources, so verify against primary documents before relying on them in formal work.

---

### Foundational Concepts (Refresher)

| Term | Concise meaning |
| --- | --- |
| Money laundering stages | **Placement** (introducing illicit cash or funds into the system), **layering** (obscuring origin through transfers and structures), **integration** (returning funds as apparently legitimate wealth) |
| Know Your Customer (KYC) / Customer Due Diligence (CDD) | Identifying customers and beneficial owners and understanding the expected nature of their activity |
| Enhanced Due Diligence (EDD) | Deeper verification for high-risk customers, such as politically exposed persons (PEPs), high-risk jurisdictions, or opaque structures |
| Correspondent banking | A bank (the correspondent) providing services such as USD clearing to another bank (the respondent). The correspondent often cannot see the respondent's end customers. |
| Transaction monitoring | Rule-based or model-based detection of unusual activity, producing alerts that investigators review |
| Suspicious Activity Report (SAR) / Suspicious Transaction Report (STR) | The regulatory filing when suspicion of laundering arises |
| Bank Secrecy Act (BSA) | The primary US AML statute, requiring an effective AML program and due diligence on foreign correspondent accounts |
| Deferred Prosecution Agreement (DPA) | An agreement under which prosecutors defer or dismiss charges if the company pays penalties, reforms, and often accepts a monitor |
| Three lines of defense | Business line controls, compliance and risk oversight, and independent internal audit |
| Risk-based approach | Allocating controls in proportion to assessed customer, product, geography, and channel risk |

---

### Case Study 1: Danske Bank Estonia

#### Background and Business Model

Danske Bank, Denmark's largest bank, acquired Finland's Sampo Bank in 2007. The acquisition included Sampo's Estonian operations, which became the Danske Bank Estonia branch. The branch ran a **non-resident portfolio (NRP)** of customers, many of them companies, from Russia, the Baltics, and other former Soviet states. NRP customers paid high fees for USD clearing and cross-border payment services.

An investigation commissioned by Danske concluded that a major portion of roughly USD 200 billion that flowed through the Estonian unit in 2007–2015 was of suspicious origin. That investigation found a major portion of the roughly $200 billion flowing through the Estonian division in 2007–2015 was suspicious. Other reporting puts the suspicious EUR figure at about 200 billion over 2007–2016. Reuters described the suspicious transactions as roughly 200 billion euros between 2007 and 2016. [occrp](https://www.occrp.org/en/daily/17161-danske-bank-agrees-to-pay-2b-in-money-laundering-fines)[insurancejournal](https://www.insurancejournal.com/news/international/2018/11/29/510435.htm)

**Key figures (as reported)**

- Danske Bank Estonia processed about $160 billion through US banks on behalf of its non-resident customers. [gtlaw](https://www.gtlaw.com/ar/insights/2022/12/danske-bank-pleads-guilty-2-billion-fraud-anti-money-laundering-controls)
- Between 2008 and 2016, branch employees conspired with non-resident customers to hide the true nature of their transactions, including through shell companies. [gtlaw](https://www.gtlaw.com/zh/insights/2022/12/danske-bank-pleads-guilty-2-billion-fraud-anti-money-laundering-controls)
- Because "flows" count money in and out repeatedly, gross flow figures are not equivalent to the amount of illicit proceeds. Treat them as exposure measures, not laundered-asset totals.

#### Timeline

```mermaid
timeline
    title Danske Bank Estonia Case
    2007 : Danske acquires Sampo Bank including Estonian operations
    2013 : Internal warnings escalated : JPMorgan halts services to the branch
    2014 : Estonian FSA finds systemic AML violations
    2015 : Estonian FSA orders NRP closure
    2018 : Internal investigation report published : CEO resigns : Danish prosecutors file preliminary charges against the bank
    2019 : Former CEO and other managers charged in Denmark
    2021 : Charges against individual managers dropped
    2022 : Shareholder suit against former CEO fails : Guilty plea in US
    2023 : Sentencing in US District Court SDNY
```

| Date | Event |
| --- | --- |
| 2013 | JPMorgan Chase halted services to the Estonian branch, suspecting it was handling large amounts of Russian money, while other banks continued services into 2015. |
| 2014 | The Estonian Financial Supervision Authority found large-scale, long-lasting systemic violations of AML rules at the branch. |
| Feb 2014 onward | Court documents say Danske knew since at least February 2014 that the branch's AML program fell short of group and international standards. |
| 2015 | The Estonian regulator ordered the Tallinn branch to close its non-resident business in 2015. |
| Sep 2018 | CEO Thomas Borgen resigned in September 2018 when Danske published its internal report on the suspicious flows. |
| Nov 2018 | Danish prosecutors (SØIK) brought preliminary charges against the bank for money-laundering violations between February 2007 and January 2016. |
| May 2019 | Borgen was among ten people charged in Denmark. |
| Apr 2021 | Danish prosecutors dropped charges against nine former managers. Individuals had to be shown to have acted with gross negligence to be convicted under the Danish act. |
| Nov 2022 | A group of 155 institutional investors had sought DKK 2.4 billion from Borgen over alleged failures to disclose the suspicious payments. A Danish court cleared him of liability for shareholder losses. |
| Dec 2022 | Danske pleaded guilty to one count of conspiracy to commit bank fraud and agreed to forfeit more than $2 billion. |
| Jan 2023 | Danske was sentenced on January 5, 2023 to three years' probation and forfeiture of just over $2 billion. [Danske Bank money laundering scandal +11](https://en.wikipedia.com/wiki/Danske_Bank_money_laundering_scandal) |

#### Funds Flow Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Danske Bank Estonia Non-Resident Flow Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Danske Bank Estonia Non-Resident Flow Model (svg_diagram)</text>
<rect x="20" y="60" width="190" height="100" rx="8" fill="#e8f0fe" stroke="#335599" />
<text x="115" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Non-resident customers</text>
<text x="115" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Shell companies, nominees</text>
<text x="115" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Russia, Baltics, other CIS</text>
<rect x="285" y="60" width="190" height="100" rx="8" fill="#fff4e0" stroke="#aa6600" />
<text x="380" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Estonia branch (NRP)</text>
<text x="380" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">About EUR 200bn flows</text>
<text x="380" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2007 to 2015 (reported)</text>
<rect x="550" y="60" width="190" height="100" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="645" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">USD correspondent banks</text>
<text x="645" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">About USD 160bn cleared</text>
<text x="645" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2008 to 2016 (per DOJ)</text>
<line x1="210" y1="110" x2="283" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="475" y1="110" x2="548" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="250" y="210" width="260" height="130" rx="8" fill="#fdecea" stroke="#b71c1c" />
<text x="380" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Control gaps</text>
<text x="380" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Weak KYC and ownership checks</text>
<text x="380" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Monitoring not group-integrated</text>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Escalations not acted on</text>
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fee income reliance</text>
<line x1="380" y1="210" x2="380" y2="163" stroke="#b71c1c" stroke-width="2" marker-end="url(#arr)" />
<rect x="550" y="210" width="190" height="80" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="645" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">US outcome</text>
<text x="645" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Guilty plea Dec 2022</text>
<text x="645" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">About USD 2.06bn forfeiture</text>
<line x1="645" y1="163" x2="645" y2="208" stroke="#6a1b9a" stroke-width="2" marker-end="url(#arr)" />
</svg>

#### Control Failures

1. **Customer due diligence and beneficial ownership.** NRP customers were often shell companies with opaque ownership. The DOJ alleged, and the bank admitted, that it gave US banks false information about its AML controls and the risks posed by its Estonian customers. The bank admitted defrauding US financial institutions with false information about its AML controls and customer risks to keep its USD accounts open. [gtlaw](https://www.gtlaw.com/ar/insights/2022/12/danske-bank-pleads-guilty-2-billion-fraud-anti-money-laundering-controls)
2. **Transaction monitoring and systems integration.** The branch was not adequately integrated into the group's risk systems. Danish prosecutors' preliminary charges included insufficient knowledge of non-resident customers, failure to train local staff, and failure to integrate the branch into group risk-management and control systems. The charges cited inadequate knowledge of the branch's non-resident customers, inadequate staff training, and lack of integration into group risk-management systems. [insurancejournal](https://www.insurancejournal.com/news/international/2018/11/29/510435.htm)
3. **Whistleblowing and escalation.** A former trader at the Estonian unit alerted the executive board in Copenhagen. The scandal was triggered by a former trader at the Estonian division who told the executive board about suspicious activity. [occrp](https://www.occrp.org/en/daily/17161-danske-bank-agrees-to-pay-2b-in-money-laundering-fines)
4. **Insider complicity.** Estonian authorities described bankers in the branch's foreign banking division helping clients launder funds in return for fees and commissions. Estonian authorities detailed how bankers helped clients launder illegal proceeds in exchange for fees and commissions. [occrp](https://www.occrp.org/en/daily/17161-danske-bank-agrees-to-pay-2b-in-money-laundering-fines)
5. **Correspondent bank response.** One USD correspondent exited in 2013, but others continued to clear until 2015, so the exposure continued after a clear external warning signal.
6. **Supervisory fragmentation.** [Inference] A branch structure split AML supervision (host authority) from group oversight (home authority), which probably made it easier for responsibility to fall between the two.

#### Penalties and Resolution (Arithmetic)

The US SEC settlement parts were: $178.6 million disgorgement, $55.8 million prejudgment interest, and a $178.6 million civil penalty. [gtlaw](https://www.gtlaw.com/zh/insights/2022/12/danske-bank-pleads-guilty-2-billion-fraud-anti-money-laundering-controls)

$$\text{SEC total} = 178.6 + 55.8 + 178.6 = 413.0 \text{ (USD millions)}$$

The DOJ forfeiture was "just over $2 billion" (about $2.06 billion), with the bank receiving credits for the SEC and Danish payments. The sentence imposed forfeiture of more than $2 billion, but credits of $178 million for the SEC payment and more than $672 million for the Danish payment left the DOJ with about $1.2 billion. One secondary source gives the Danish portion as $612.4 million. That source splits the total as $1.2 billion to the DOJ, $178.6 million to the SEC, and $612.4 million to the Danish Special Crime Unit. The Danish figure therefore varies by source [Unverified exact split; check the DOJ and Danske press releases]. [willkie](https://complianceconcourse.willkie.com/articles/news-alerts-2023-01-january-20230106-danske-bank-sentenced-to-three/)[occrp](https://www.occrp.org/en/daily/17161-danske-bank-agrees-to-pay-2b-in-money-laundering-fines)

$$\text{DOJ net} \approx 2{,}059 - 178.6 - 672 \approx 1{,}208 \text{ (USD millions)}$$

Other consequences:

- The Danish individual prosecutions failed: Danish prosecutors dropped charges against nine former executives, including Borgen, citing lack of evidence of the gross negligence the law requires. [insurancejournal](https://www.insurancejournal.com/news/international/2022/11/08/694190.htm)
- The Danish Parliament increased money-laundering penalties eightfold. [Wikipedia](https://www.wikipedia.org/wiki/Danske_Bank_money_laundering_scandal)
- Facilitators were later convicted in Denmark. In February 2024 a Danish court sentenced two facilitators, including nine years for Irene Ellert for laundering DKK 26 billion. [Wikipedia](https://www.wikipedia.org/wiki/Danske_Bank_money_laundering_scandal)

---

### Case Study 2: HSBC

#### Background

HSBC's AML failures spanned multiple years and jurisdictions. The core structure was:

- **HSBC Bank USA (HBUS)** served as a USD clearing and correspondent hub for HSBC affiliates worldwide.
- **HSBC Mexico (HBMX)**, inherited through the 2002 acquisition of the Mexican bank Bital, repatriated large volumes of USD cash and wires to HBUS.
- A Senate Permanent Subcommittee on Investigations (PSI) report in July 2012 documented the weaknesses and prompted the DOJ resolution.

#### Failure Mapping

```mermaid
flowchart LR
    A[Drug traffickers and other criminal clients] --> B[HSBC Mexico branches and Cayman branch]
    B --> C[Bulk USD cash and wire transfers]
    C --> D[HSBC Bank USA correspondent hub]
    D --> E[US financial system]
    F[Mexico risk-rated lowest category] -.-> D
    G[Understaffed compliance and alert backlogs] -.-> D
    H[Sanctioned-country payments with stripped information] --> D
```

**1. Mexico and bulk cash.** The DOJ accused HSBC of failing to monitor $670 billion in wire transfers and $9.4 billion in cash moved from Mexico to US affiliates between 2006 and 2009. The bank rated Mexico in its lowest risk category, which excluded $670 billion in transactions from monitoring. [prisonlegalnews](https://www.prisonlegalnews.org/news/2015/aug/31/british-banking-giant-fined-laundering-mexican-drug-money-through-us-banks)[stabroeknews](https://www.stabroeknews.com/2012/12/12/news/world/hsbc-to-pay-1-9b-us-fine-in-money-laundering-case/)

**2. Known warning signs ignored.**

- In February 2008, Mexican authorities told HSBC Mexico's CEO that a drug lord called the bank the place to launder money. [foxbusiness](https://www.foxbusiness.com/markets/hsbc-became-bank-to-drug-cartels-pays-big-for-lapses)
- Traffickers used boxes sized to fit HSBC Mexico teller windows to deposit cash daily. This is a classic placement typology. [stabroeknews](https://www.stabroeknews.com/2012/12/12/news/world/hsbc-to-pay-1-9b-us-fine-in-money-laundering-case/)

**3. Cayman branch.** The Cayman branch of HSBC Mexico had no local staff or customers and was operated from Mexico. The Cayman regulator revoked its banking license in 2013. [caymancompass](https://www.caymancompass.com/?p=377129)

**4. Sanctions evasion.** In addition to narcotics proceeds, the bank processed payments for sanctioned jurisdictions. The PSI report described HSBC affiliates removing or omitting identifying information so US sanctions filters would not stop payments. The Senate report put this at roughly 25,000 transactions worth about USD 19 billion for Iranian counterparties between 2001 and 2007 [Unverified exact count; confirm against the PSI report]. Resolution documents cite over $660 million in transactions for sanctioned countries.

**5. Compliance function.** The agreement described a vastly understaffed compliance department. [stabroeknews](https://www.stabroeknews.com/2012/12/12/news/world/hsbc-to-pay-1-9b-us-fine-in-money-laundering-case/)

#### Resolution

HSBC agreed to pay a record $1.92 billion: forfeiting $1.256 billion and paying $665 million in civil penalties, and agreed to retain a compliance monitor. The civil penalties included $500 million to the OCC, and the bank's $375 million OFAC settlement was satisfied by the DOJ forfeiture. [stabroeknews](https://www.stabroeknews.com/2012/12/12/news/world/hsbc-to-pay-1-9b-us-fine-in-money-laundering-case/)[justice](https://www.justice.gov/archive/usao/nye/pr/2012/2012dec11.html)

$$\text{Total} = 1{,}256 + 665 = 1{,}921 \text{ (USD millions)}$$

| Element | Detail |
| --- | --- |
| Legal vehicle | Five-year DPA with the DOJ, so HSBC avoided being criminally charged |
| Core statutory failures | Failure to maintain an effective AML program and to conduct due diligence on foreign correspondent accounts (BSA), plus sanctions violations (IEEPA and TWEA) |
| Laundered proceeds | At least $881 million in drug trafficking proceeds, including from the Sinaloa Cartel and Norte del Valle Cartel, was laundered through HSBC Bank USA. |
| Monitor and remediation | An independent monitor evaluated progress for five years, and HSBC launched a global KYC file review estimated at $700 million over five years. |
| Compensation consequences | HSBC clawed back deferred bonuses from some senior US AML and compliance officers and partially deferred bonus pay for its most senior officials. |
| Individual liability | Prosecutors decided against charging individuals. |
| Expiry | The DPA expired in December 2017 without prosecution. [News and Press Releases +4](https://www.justice.gov/archive/usao/nye/pr/2012/2012dec11.html) |

The decision not to prosecute fueled the "too big to jail" debate. The Attorney General told a Senate committee in 2013 that the size of some institutions made them difficult to prosecute because of potential systemic effects. [caymancompass](https://www.caymancompass.com/?p=377129)

**Later developments**: HSBC faced further AML-related scrutiny after the DPA period. For example, the UK Financial Conduct Authority fined HSBC Bank plc about GBP 63.9 million in December 2021 for transaction monitoring failures [Unverified details; confirm against the FCA final notice].

#### Why the Haystack Problem Matters

The laundered amount was small relative to unmonitored volume:

$$\text{Share} = \frac{881}{670{,}000} \approx 0.13\%$$

This ratio (USD 881 million of illicit proceeds versus USD 670 billion of unmonitored wires) shows why risk-rating errors that exclude whole corridors from monitoring are so damaging. Detection depends on corridor, customer, and behavior-based risk, not volume alone. The two figures measure different things (proceeds versus unmonitored flow), so the ratio is illustrative, not a statistical estimate of laundering prevalence.

---

### Comparative Analysis

| Dimension | Danske Bank | HSBC |
| --- | --- | --- |
| Locus of failure | Estonian branch, non-resident portfolio | Mexican affiliate, Cayman branch, US correspondent hub |
| Primary predicate risk | Russia-linked and CIS-linked suspicious funds (mixed, often layered through shell companies) | Narcotics proceeds (placement via bulk cash) and sanctions evasion |
| US jurisdictional hook | USD clearing through US banks; bank fraud for false statements about controls | USD clearing and notes through HBUS; BSA and sanctions statutes |
| Resolution type | Guilty plea, forfeiture, SEC settlement, Danish resolution | DPA with monitor, forfeiture, civil penalties |
| Headline amount | About $2.06 billion forfeiture (with credits), plus $413 million SEC | $1.921 billion total |
| Investor-disclosure dimension | SEC securities antifraud charges for misleading investors on Estonian AML compliance | Investor warning of a larger penalty ahead of settlement (in November, the bank told investors the penalty could exceed $1.5 billion) |
| Individual accountability | Danish prosecutions dropped; shareholder suit failed | No individuals charged by US prosecutors; compensation clawbacks |
| Common root causes | Inadequate risk rating, weak KYC, ignored escalations, under-resourced compliance, revenue incentives | Same [foxbusiness](https://www.foxbusiness.com/markets/hsbc-became-bank-to-drug-cartels-pays-big-for-lapses) |

---

### Laundering Typologies Observed

| Typology | Danske | HSBC | Red flag for investigators |
| --- | --- | --- | --- |
| Shell or nominee companies | Core feature of NRP | Present in Cayman and related structures | Ownership chain ends at nominees or secrecy jurisdictions |
| High-volume pass-through accounts | Transit of large flows with little retained balance | Wire volumes from Mexico unrelated to economic profile | Turnover far above declared income or business scale |
| Bulk cash placement | Not central | Central: boxes of cash at teller windows | Repeated large cash deposits sized to a teller window or reporting threshold |
| Correspondent banking exploitation | Cleared through US banks without visibility of end customers | HBUS accepted flows from an affiliate it classified as low-risk | Respondent with unusual client mix, high-risk corridors |
| Sanctions stripping | Not central | Removal of identifying data from messages | Payment messages with missing originator or beneficiary information |
| Regulatory arbitrage | Branch of a foreign bank in a smaller market | Booking through low-supervision branch | Business booked where scrutiny is lowest |

---

### Forensic Accounting and Analytics

#### Engagement Approach

1. **Define scope and typology hypotheses**: customers, corridors, time frame, and likely predicates.
2. **Preserve and reconcile data**: general ledger, payment messages (SWIFT MT103/MT202 or ISO 20022 equivalents), KYC files, alerts, and case-management records.
3. **Reconstruct funds flows**: trace in, through, and out using counterparties, intermediaries, and dates.
4. **Profile customers against expected activity**: compare declared business and income with actual turnover.
5. **Network analysis**: link accounts by shared addresses, directors, IP addresses, phone numbers, and counterparties.
6. **Assess control effectiveness**: review the alert-to-case-to-SAR pipeline, staffing, backlogs, and escalation records.
7. **Quantify exposure**: separate suspicious flows, confirmed illicit proceeds, and bank profits earned.
8. **Report and preserve chain of custody** for potential legal proceedings.

#### Risk Scoring Example

A simple composite customer risk score can be written as:

$$S_c = w_1 \cdot \min\left(\frac{T_c}{I_c \cdot 100}, 1\right) + w_2 \cdot \min\left(\frac{N_c}{10}, 1\right) + w_3 \cdot O_c$$

where $T_c$ is annual turnover, $I_c$ is declared annual income, $N_c$ is the number of distinct counterparty countries, and $O_c$ is 1 if ownership is opaque (shell or nominee) and 0 otherwise. The weights are $w_1 = 0.5$, $w_2 = 0.3$, $w_3 = 0.2$. Weights and caps are illustrative and must be calibrated and validated for any real program.

**Example**

```python
import pandas as pd

df = pd.DataFrame({
    "acct": ["A1", "A2", "A3", "A4"],
    "declared_income": [50_000, 1_000_000, 10_000, 5_000],
    "turnover": [400_000, 1_000_000, 12_000_000, 3_500_000],
    "countries": [3, 2, 11, 8],
    "opaque_owner": [0, 0, 1, 0],
})

df["ratio"] = df["turnover"] / df["declared_income"]
df["score"] = (
    0.5 * (df["ratio"] / 100).clip(upper=1)
    + 0.3 * (df["countries"] / 10).clip(upper=1)
    + 0.2 * df["opaque_owner"]
).round(3)
df["flag"] = df["score"] >= 0.5

print(df[["acct", "ratio", "score", "flag"]])
```

**Output** (illustrative formatting; exact spacing may vary by pandas version)



```
  acct    ratio  score   flag
0   A1      8.0   0.13  False
1   A2      1.0   0.065 False
2   A3   1200.0   1.00   True
3   A4    700.0   0.74   True
```

Interpretation: A3 and A4 would be escalated. A3 combines extreme turnover, wide counterparty spread, and opaque ownership, the combination typical of a pass-through non-resident account.

#### Alert Quality Metrics

Detection tuning balances sensitivity against analyst capacity:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

Excluding a country from monitoring (as with the Mexico risk rating) sets recall to zero for that corridor regardless of precision elsewhere. Alert backlogs have the same effect over time, because an unreviewed alert is functionally a missed detection.

---

### Accounting, Reporting, and Disclosure Implications

**Provisions and contingent liabilities (IFRS context)**

Under IAS 37, an entity recognizes a provision when it has a present obligation from a past event, an outflow is probable, and the amount can be estimated reliably. If the outflow is only possible, the entity discloses a contingent liability instead.

- For a single obligation, the **best estimate** (most likely outcome) is generally used.
- For a large population of items, the **expected value** method applies:

$$\text{Provision} = \sum_{i=1}^{n} p_i \cdot L_i$$

where $p_i$ is the probability of outcome $i$ and $L_i$ is the associated loss.

Both institutions signaled the exposure to markets before settlement: HSBC warned investors of a penalty above $1.5 billion, and Danske booked a DKK 14 billion provision over the Estonia case in October 2022, ahead of its US settlement. The size and timing of recognition are judgment-heavy, so auditors typically test management's assumptions against the status of regulator discussions and legal advice. [insurancejournal](https://www.insurancejournal.com/news/international/2022/11/08/694190.htm)

**Securities-law disclosure risk**

The SEC's case against Danske alleged misleading investors about the Estonian AML program and failure to disclose its risks. Disclosure controls should therefore capture AML deficiencies that are qualitatively material (reputational, licensing, and legal consequences) even when quantitative impact is uncertain.

**Disgorgement and remediation costs**

Disgorgement removes profits tied to misconduct. [Inference] The SEC disgorgement figure for Danske approximates the benefit attributed to the conduct. Remediation costs, such as HSBC's estimated $700 million KYC file review, are typically expensed as incurred and can be material over multi-year programs.

**Audit considerations**

- Evaluate whether AML program deficiencies indicate weaknesses in entity-level controls.
- Consider the effect of regulatory findings on going concern, licensing, and goodwill impairment assumptions for the affected business line.
- Assess subsequent events (IAS 10) when settlements are reached after the reporting date.

---

### Lessons and Control Design

**Governance**

- Group-level ownership of AML risk, including acquired and remote units, with direct reporting lines to the board.
- Board-level reporting that includes whistleblower matters, regulator correspondence, and correspondent bank exits.
- Compensation structures that do not reward revenue from unassessed high-risk flows.

**Risk assessment**

- Enterprise-wide risk assessment at the customer, product, geography, and channel levels, with no default "standard" rating for high-risk corridors.
- Specific attention to non-resident business, cash-intensive corridors, and affiliate correspondent relationships.

**Detection and investigation**

- Monitoring coverage for all booked flows with no exclusions, plus periodic completeness testing.
- Alert backlog metrics with escalation thresholds and staffing models tied to alert volumes.
- Beneficial-ownership verification beyond the first corporate layer.

**Correspondent banking**

- Treat an exit by another correspondent bank as a risk event requiring investigation.
- Do not give US correspondents inaccurate or incomplete information about controls, as this is what turned Danske's failures into a bank fraud charge.

**Independence and testing**

- Internal audit and second-line testing independent of the business line.
- Prompt, documented remediation of audit findings, with tracking to closure.

---

### Common Misconceptions

- **Gross flows equal laundered money.** Reported flow totals measure transaction volume and exposure, not confirmed criminal proceeds.
- **Only local staff are responsible.** Both resolutions rested on group-level control failures.
- **No individual charges means no accountability.** Accountability occurred through penalties, compensation clawbacks, resignations, and legal reform, although the lack of individual prosecution remains contested.
- **A small branch poses small risk.** A small branch with a high-risk business model can have outsized exposure.

---

### Discussion Questions

1. Why did US authorities have jurisdiction over a Danish bank's Estonian branch? *(Answer: the branch's USD clearing through US banks and the alleged deception of those banks.)*
2. How does excluding a corridor from monitoring affect recall for that corridor? *(Answer: recall for that corridor falls to zero, because no alerts are generated.)*
3. When should a provision be recognized rather than a contingent liability disclosed? *(Answer: when an outflow is probable and reliably estimable under IAS 37.)*

**Conclusion**

The Danske Bank and HSBC cases show that AML failures arise from governance, incentives, and data coverage gaps as much as from technical weaknesses. Both institutions identified risks but did not act on them proportionately, and both ultimately paid billions in penalties and suffered lasting reputational damage. Forensic accountants should combine funds-flow reconstruction, customer profiling, control testing, and disclosure analysis when reviewing similar matters.

**Related Topics**

- Swedbank Baltic AML investigation and settlement
- Standard Chartered and BNP Paribas sanctions violations
- Wachovia and the Mexican cartel laundering case
- FinCEN Files (2020) and suspicious activity reporting leaks
- The Russian and Troika Laundromat schemes
- Correspondent banking de-risking and the FATF risk-based approach
- Deferred prosecution agreements, monitorships, and corporate criminal liability
- EU AML framework and the establishment of the Anti-Money Laundering Authority (AMLA)
- IAS 37 provisioning for regulatory fines and litigation
- Network analytics and machine learning in transaction monitoring