## Informal Value Transfer Systems


> **Currency and scope note:** Informal value transfer regulation and typology guidance are changing quickly. Status statements reflect sources reviewed as of 14 November 2026. Verify them against primary sources before relying on them. This is technical reference material for detection, investigation, and compliance, not legal advice. Informal value transfer is not inherently criminal, and every indicator below is a screening prompt, not proof of wrongdoing.

### Overview

An **informal value transfer system (IVTS)** is a network that moves money or value from one place to another outside, alongside, or through the regulated banking system. The best-known example is **hawala**, but the family includes many regional and community-based systems.

IVTS matter for forensic accountants because they break the assumption that value moved equals money moved. A customer pays in one country and a recipient is paid in another, but no funds cross the border at that moment. The operators settle their mutual obligations later, often by netting, trade, or other offsets. The bank records of any one participant therefore show only fragments of the value actually transferred.

Typical forensic questions include:

- Is a customer or account acting as an informal transfer operator?
- What value moved through the network, and between whom?
- How were operators' positions settled?
- Were the services used to disguise criminal proceeds, evade sanctions or taxes, or fund terrorism?
- Was the operator licensed, complicit, or an unwitting intermediary?

### Terminology and Taxonomy

Terminology varies across regulators and reports.

| Term | Meaning | Notes |
| --- | --- | --- |
| **Informal value transfer system (IVTS)** | Umbrella term for networks transferring value outside conventional channels | Used in many US and international sources |
| **Hawala and other similar service providers (HOSSPs)** | A subset of money or value transfer services that transfer or receive funds and generally settle balances on a net basis without physically moving money across borders | Current FATF terminology |
| **Underground banking** | Informal arrangements operating outside, alongside, or through the regulated financial system to transfer, settle, or store value through intermediary networks | Broader than HOSSPs |
| **Licensed vs. unlicensed HOSSPs** | Licensed HOSSPs operate in the formal sector under FATF Recommendation 14, while unlicensed HOSSPs form part of underground banking | Legal status drives the supervisory and criminal-law analysis |
| **Hawala / hundi** | Trust-based transfer systems with roots in South Asia and the Middle East | Operators are often called hawaladars |
| **Fei ch'ien ("flying money"), chop, and similar** | Community-based systems associated with East Asian diaspora networks | Vary by place and period |
| **Xawilaad and similar regional systems** | Remittance networks serving particular communities, for example in the Horn of Africa | Often critical for places with limited banking |
| **Padala and other local remittance practices** | Informal courier or agent-based family remittances | Range from legitimate to unregulated |
| **Black market peso exchange (BMPE)** | A trade-linked mechanism where criminal proceeds are sold to importers who use them to pay for goods | Overlaps with trade-based laundering |
| **Digital hawala** | The use of digital technologies to facilitate coordination, execution, settlement, or concealment of a funds transfer through hawala or other informal mechanisms, including digital communication tools and digital payment systems such as cryptocurrencies | Rapidly evolving [FATF Report on Underground Banking and Digital Hawala | 09 Sep 2026 +3](https://www.drishtiias.com/daily-updates/daily-news-analysis/fatf-report-on-underground-banking-and-digital-hawala/print_manually) |

These systems often serve specific communities or corridors. Analysts should avoid treating community membership as a risk indicator in itself. Conduct and transaction patterns are the relevant evidence.

### How an IVTS Transaction Works

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="100%" role="img" aria-label="Informal value transfer flow (svg_diagram)" style="color:#555;font-family:sans-serif;font-size:13px">
<title>Informal value transfer flow (svg_diagram)</title>
<text x="10" y="18" fill="currentColor" font-weight="bold">Informal value transfer flow (svg_diagram)</text>
<rect x="10" y="60" width="320" height="120" rx="8" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<text x="20" y="78" fill="currentColor" font-size="12">Country X</text>
<rect x="390" y="60" width="320" height="120" rx="8" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<text x="400" y="78" fill="currentColor" font-size="12">Country Y</text>
<rect x="24" y="100" width="110" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="79" y="130" text-anchor="middle" fill="currentColor">Sender</text>
<rect x="196" y="100" width="120" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="256" y="130" text-anchor="middle" fill="currentColor">Operator X</text>
<rect x="404" y="100" width="120" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="464" y="130" text-anchor="middle" fill="currentColor">Operator Y</text>
<rect x="586" y="100" width="110" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="641" y="130" text-anchor="middle" fill="currentColor">Recipient</text>
<line x1="134" y1="125" x2="194" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr5)" />
<line x1="316" y1="115" x2="402" y2="115" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr5)" />
<text x="359" y="108" text-anchor="middle" fill="currentColor" font-size="11">instruction</text>
<line x1="402" y1="142" x2="318" y2="142" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr5)" />
<line x1="524" y1="125" x2="584" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr5)" />
<line x1="360" y1="146" x2="360" y2="203" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr5)" />
<rect x="150" y="205" width="420" height="72" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="360" y="228" text-anchor="middle" fill="currentColor" font-weight="bold">No funds cross the border at transaction time</text>
<text x="360" y="248" text-anchor="middle" fill="currentColor">Operators later settle net positions through cash,</text>
<text x="360" y="266" text-anchor="middle" fill="currentColor">trade, offsetting flows, or digital assets</text>
</svg>

#### The "Two Pots" Model

Traditionally, hawala is a trust-based service operating on what Germany's regulator describes as a "system of two pots": a customer hands cash or other value to an operator in one country, who instructs a counterpart in the destination country to pay the equivalent to the beneficiary, with no actual cross-border movement of funds. The operators later settle their mutual positions on a net basis through cash, trade, or other compensation mechanisms. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)

Steps in a typical transaction:

1. The sender gives value (usually cash) to Operator X and states the recipient.
2. Operator X contacts Operator Y by phone, message, or app and passes a code, reference, or amount.
3. The recipient identifies themselves (often through a code or reference) and receives local currency from Operator Y.
4. Operator X now owes Operator Y. These obligations accumulate across many customers and in both directions.
5. The operators periodically settle the **net** balance, not each transaction.

Fees and exchange margins are usually the operator's revenue. Trust and reputation, often within a community or family network, replace formal contracts.

#### Settlement Mechanisms

| Mechanism | How it works | Forensic footprint |
| --- | --- | --- |
| **Offsetting flows** | Opposite-direction customer flows cancel out, leaving a small net balance | Operators show many customers each way and small settlement transfers relative to gross volume |
| **Cash settlement** | Physical cash is moved or handed over between operators or agents | Cash courier activity, cash-intensive front businesses, cash deposits and withdrawals |
| **Trade-based settlement** | Goods are over- or under-invoiced, or shipped without fair payment, to transfer value | Invoices out of line with market prices, unusual trading counterparties, unsupported shipments |
| **Third-party or "brokered" settlement** | A third operator or business pays or receives on behalf of a party | Payments between unrelated parties with no commercial link |
| **Commodity settlement** | Gold, jewellery, or other portable valuables settle balances | Purchases and sales of precious metals, dealer records |
| **Digital assets** | Stablecoins or other crypto-assets settle positions, or coordinate transfers | Wallet transfers aligned in time and amount with fiat payouts |
| **Regulated rails** | Bank accounts, payment institutions, prepaid cards, or virtual IBANs carry the settlement payments | The FATF reports that hawala increasingly interacts with banks, payment institutions, and fintechs through instruments such as virtual IBANs, prepaid cards, and payment-agent arrangements [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad) |

### Legitimate Role and Risk Profile

**Legitimate role.** Underground banking and HOSSPs are not inherently criminal. They can meet legitimate remittance and value-transfer needs, particularly where access to formal financial services is limited. Many migrant workers, families, and small traders rely on them for speed, low cost, reach into remote areas, and cultural trust. In conflict zones and de-risked corridors they may be the only practical channel. [moonstone](https://www.moonstone.co.za/?p=61649)

**Why launderers use them.** The FATF attributes the appeal to four intrinsic features: anonymity and lack of transparency, speed and convenience, low cost, and reliability built on trust within operator networks. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)

**Scale and recent findings.** In September 2026 the FATF published *Investigating Professional Money Laundering, Underground Banking, and the Use of Hawala and Other Similar Service Providers*. It draws on questionnaire responses from 46 jurisdictions and a dedicated Joint Experts Meeting. Its main findings, as reported: [freshfields](https://www.freshfields.com/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)

- Nearly 90% of responding jurisdictions reported underground banking systems and HOSSPs in their territory, and more than 80% identified them among the principal channels for professional money laundering. [moonstone](https://www.moonstone.co.za/?p=61649)
- The networks increasingly resemble businesses, with specialised roles, standardised processes, corporate-style record-keeping, and logistical and technical support. [moonstone](https://www.moonstone.co.za/?p=61649)
- The predicate-offence base has widened beyond cash-intensive crime to include drug trafficking, fraud, smuggling, tax evasion, cybercrime, corruption, human and migrant trafficking, and sanctions evasion. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)
- About 80% of jurisdictions reported that underground banking schemes are combined with other methods, including trade-based laundering, shell and front companies, virtual assets, real estate, and luxury goods. [moonstone](https://www.moonstone.co.za/underground-banking-becomes-money-laundering-as-a-service/)
- Nearly 70% of respondents had identified new technologies being incorporated into underground banking and hawala. [fintech](https://fintech.global/?p=260939)
- In the FATF's fourth round of mutual evaluations (2014–2024), half of FATF member jurisdictions and nearly 30% of the wider Global Network rated hawala as high-risk for money laundering and terrorist financing. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)
- In some cases, criminal networks have infiltrated or effectively controlled payment service providers, which underlines the importance of licensing and qualifying-holding checks. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)

**Enforcement context.** Reporting indicates that on 20 August 2026 the US Treasury designated 10 individuals tied to a Hizballah cash-smuggling network that moved money through Lebanon, Türkiye, the UAE, and Iran using hawala channels, and that penalties have been imposed on individuals who used unlicensed hawala networks to circumvent Iran sanctions. Treat press summaries of enforcement actions as leads and confirm details against Treasury and court records. [cryptobriefing](https://cryptobriefing.com/washington-sanctions-hawala-informal-banking/)

**Proportionality.** The FATF cautions against treating all users as criminals. It calls for targeted enforcement alongside financial-inclusion measures, noting that indiscriminate enforcement could deepen financial exclusion and push legitimate users toward less transparent, less traceable unregulated channels. [moonstone](https://www.moonstone.co.za/underground-banking-becomes-money-laundering-as-a-service/)

### Regulatory and Legal Framework

#### International Standards

| FATF Recommendation | Relevance |
| --- | --- |
| **R.14** (money or value transfer services) | Countries should license or register providers, identify unlicensed operators, and apply sanctions. The Standards recommend that countries require money or value transfer providers to be licensed or registered. |
| **R.10, R.11, R.20** | Customer due diligence, record-keeping, and suspicious transaction reporting for regulated providers and their banks |
| **R.15** | Virtual assets and virtual asset service providers |
| **R.16** | Payment transparency (formerly wire transfers). The FATF agreed revisions in June 2025. After implementation, peer-to-peer cross-border payments above USD or EUR 1,000 carry name, address, and date of birth, and the changes are due to take effect by the end of 2030. The revised standard reflects the principle that obligations follow the activity, not the type of entity performing it. |
| **R.26, R.27, R.35** | Supervision of providers and proportionate, dissuasive sanctions |
| **R.6, R.7** | Targeted financial sanctions relevant to evasion through informal channels [Underground banking becomes 'money laundering as a service' +2](https://www.moonstone.co.za/?p=61649) |

#### United States

- **Money transmitter status.** Under Bank Secrecy Act regulations, a person who transmits funds for others, including through informal arrangements, can be a money transmitter and therefore an MSB. MSBs must register with FinCEN (31 U.S.C. §5330), maintain an AML programme, keep records, and file reports. State licensing also generally applies [verify state-specific rules].
- **Unlicensed money transmitting.** 18 U.S.C. §1960 criminalises operating an unlicensed or unregistered money transmitting business, and also covers transmitting funds known to be derived from crime or intended for unlawful use.
- **Guidance.** FinCEN's guidance on informal value transfer systems asks institutions to explain, in SAR narratives, the basis for suspecting that such an arrangement is operating. [fintech](https://fintech.global/?p=260939)
- **Sanctions.** OFAC sanctions apply to US persons regardless of the channel used, and the use of informal networks does not create a defence.

#### European Union and United Kingdom

- **EU.** Providing payment services without authorisation or registration is generally an offence under national payment services law. The AMLR (Regulation (EU) 2024/1624) applies from 10 July 2027. According to a law-firm analysis, Article 22(3) AMLR requires obliged entities issuing or relying on virtual IBANs to identify and verify the person actually using each vIBAN, and Article 13 requires assessment of agents' and distributors' skills, repute, and integrity. The same analysis notes that supervisors such as Germany's BaFin have warned about sanctions-evasion transactions flowing through informal hawala networks across the Middle East. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)[freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)
- **UK.** Providers of money transmission generally need registration or authorisation under payment services and money laundering regulations, with HMRC or the FCA supervising depending on the firm. Money laundering offences and cash seizure powers under the Proceeds of Crime Act 2002 apply [verify current supervisory arrangements].

#### Other Jurisdictions

Approaches range from registration schemes for hawala providers (as in several Gulf and South Asian jurisdictions) to outright prohibition. In some countries the practice is unlawful under foreign exchange and anti-money laundering statutes. Confirm local law early in any cross-border engagement.

### Typologies and Red Flags

The following descriptions are conceptual and are intended to support detection.

#### Typologies

| Typology | High-level pattern |
| --- | --- |
| **Pass-through business account** | An ordinary-looking business account receives many deposits and sends payments abroad or to suppliers, with little commercial substance |
| **Offsetting flows between unrelated parties** | Payments and receipts between accounts that cancel out without a commercial reason |
| **Trade-based settlement** | Invoices, shipments, or prices are used to move value between operators or their agents |
| **Cash courier and consolidation** | Cash is gathered, carried, or deposited to settle positions |
| **Fusion with regulated rails** | Underground banking acts as a hidden settlement layer, while banks, payment providers, fintechs, and digital wallets are misused for the surrounding stages, often through legitimate-looking corporate façades, nominee or shell-entity accounts, and vIBANs |
| **Digital hawala** | Messaging apps, dedicated apps, crypto-asset or stablecoin settlement, and other tools coordinate or settle transfers. In some observed cases, the payer initiated the transaction through legal channels such as bank transfers, mobile wallets, or fintech apps |
| **Sanctions evasion** | Payments or trade with sanctioned jurisdictions or persons routed through informal operators |
| **Professional laundering service** | Operators provide laundering as a service to multiple criminal clients, often with specialised enablers [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)[theprint](https://theprint.in/world/hawala-gets-a-tech-upgrade-telegram-crypto-ai-emerging-trend-in-money-laundering-toolkit-says-fatf/3033524/) |

#### Red Flags for Financial Institutions and Investigators

- Accounts with high turnover but low balance retention, where inflows are quickly matched by outflows.
- Many unrelated individuals paying into one account, followed by a small number of large outward transfers (fan-in then fan-out).
- Frequent round-sum deposits or transfers, or amounts that closely track recent counterpart flows.
- Payments to and from jurisdictions with no apparent commercial link to the account holder's stated business.
- Offsetting payments between a group of accounts that net to small residual balances.
- Business activity inconsistent with transaction patterns (for example, a grocery or travel agency with large outward transfers to many countries).
- Settlement payments to trading or logistics companies without supporting shipping or customs documents.
- Cash deposits followed by wire transfers in similar amounts shortly after.
- Frequent use of vIBANs, nested accounts, or alias accounts feeding a master account. Nested structures and fragmented cross-border transfers are described as recurring red flags warranting tailored monitoring. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)
- Customers or counterparties using messaging applications or codes to coordinate payments, or ledgers in non-standard formats.
- Links to sanctioned persons, jurisdictions, or high-risk corridors.
- Unlicensed or unregistered provision of transfer services by an individual or business.

### Forensic Analysis Methods

#### 1. Reconstructing the Operator's Ledger

Where law enforcement or legal process yields books, phones, or devices, reconstruct:

- Customer-level records: dates, amounts, currencies, codes or reference numbers, and counterparties.
- Operator-to-operator obligations and settlements.
- Fees and exchange margins.

Records may be handwritten, coded, in spreadsheets, in chat messages, or in apps. Translation, authentication, and chain of custody need early planning. Reconcile the ledger to bank, cash, and trade records so that ledger entries are not accepted on their own.

#### 2. Net Position Analysis

*Refresher: netting reduces many bilateral obligations into a small set of net positions. If $r_{ij}$ is the amount operator $i$ owes operator $j$, the net position of operator $i$ is the sum of what it is owed minus what it owes.*

$$N_i = \sum_j r_{ji} - \sum_j r_{ij}$$

Net positions sum to zero across the network. The gross obligations $G$ are the sum of all $r_{ij}$, and the settlement that actually moves is the sum of positive net positions. The **netting efficiency** is:

$$\eta = 1 - \frac{\sum_{i:N_i>0} N_i}{G}$$

A high $\eta$ means that bank-visible settlement flows are a small fraction of the value transferred, so bank data alone understates the activity.

**Example (computational):** four operators A, B, C, and D owe each other the following amounts (in thousands). Each entry reads "debtor, creditor".

```python
from collections import defaultdict

owes = {
    ("A", "B"): 200, ("A", "C"): 150, ("B", "C"): 300, ("B", "D"): 100,
    ("C", "A"): 80,  ("C", "D"): 120, ("D", "A"): 90,  ("D", "B"): 60,
}

net = defaultdict(int)
for (debtor, creditor), amt in owes.items():
    net[debtor] -= amt
    net[creditor] += amt

gross = sum(owes.values())
payers = sorted([[k, -v] for k, v in net.items() if v < 0], key=lambda x: -x[1])
receivers = sorted([[k, v] for k, v in net.items() if v > 0], key=lambda x: -x[1])
net_total = sum(v for _, v in receivers)

print("Net positions:", {k: net[k] for k in sorted(net)})
print("Gross obligations:", gross)
print("Net settlement required:", net_total)
print("Netting efficiency:", f"{1 - net_total / gross:.2%}")

i = j = 0
print("Settlement payments:")
while i < len(payers) and j < len(receivers):
    pay = min(payers[i][1], receivers[j][1])
    print(f"  {payers[i][0]} -> {receivers[j][0]}: {pay}")
    payers[i][1] -= pay
    receivers[j][1] -= pay
    if payers[i][1] == 0:
        i += 1
    if receivers[j][1] == 0:
        j += 1
```

**Output:**



```
Net positions: {'A': -180, 'B': -140, 'C': 250, 'D': 70}
Gross obligations: 1100
Net settlement required: 320
Netting efficiency: 70.91%
Settlement payments:
  A -> C: 180
  B -> C: 70
  B -> D: 70
```

**Interpretation.** The four operators owe each other 1,100 in total across eight obligations, but only three settlement payments totalling 320 are needed. An investigator looking at bank data would see roughly 29% of the value and none of the underlying customer transfers. This is why ledger reconstruction and deposit-to-payout matching are essential.

#### 3. Deposit-to-Payout Matching

Match customer deposits in one jurisdiction with payouts in another using amount, time, and any codes or references. A simple candidate-match condition is:

$$\left| a_p - a_d(1-\phi) \right| \le \epsilon \quad \text{and} \quad 0 \le t_p - t_d \le \Delta$$

where $a_d$ and $a_p$ are the deposit and payout amounts, $\phi$ is the fee or exchange margin, $\epsilon$ is a tolerance, $t_d$ and $t_p$ are the times, and $\Delta$ is the maximum plausible lag. Score candidates by closeness of amounts and timing, then corroborate with codes, messages, device data, or witness evidence. Matching is probabilistic, so report match quality, false-match risk, and sensitivity to $\phi$, $\epsilon$, and $\Delta$.

#### 4. Account-Level Behavioural Metrics

Useful screening metrics for an account suspected of acting as a transfer node:

$$\text{Pass-through ratio} = \frac{\text{Outflows}}{\text{Inflows}} \qquad \text{Retention rate} = 1 - \text{Pass-through ratio}$$

Combine with:

- Fan-in and fan-out degree (number of distinct counterparties sending and receiving).
- Share of round-sum transactions.
- Bidirectional flows with the same counterparties.
- Counterparty-country concentration relative to the stated business.
- Time between inflow and corresponding outflow.

A pass-through ratio close to 1 with high turnover and many unrelated counterparties is a prompt for review, not a conclusion.

#### 5. Trade-Based Settlement Analysis

When value is moved through goods, a simple estimate of hidden transfer is:

$$\text{Hidden transfer} = (P_{\text{invoiced}} - P_{\text{fair}}) \times Q$$

where $P_{\text{invoiced}}$ is the invoiced unit price, $P_{\text{fair}}$ is a defensible market price, and $Q$ is the quantity. For example, 5,000 units invoiced at 24 against a fair price of 16 implies a hidden transfer of 40,000. A positive value indicates value flowing to the seller. The result depends heavily on the chosen fair price, so document the benchmark source, product comparability, and quality or timing adjustments, and test benign explanations (price volatility, product mix, freight terms).

#### 6. Digital and Crypto Evidence

- Preserve messaging metadata, app logs, and device images through proper legal process.
- Cluster wallets, trace stablecoin or crypto settlement, and align on-chain transfers with fiat payout timing.
- Look for exchange or on-ramp records that identify controllers.
- Treat cross-platform linkage (same device, same phone number, same IP range) as supporting evidence that still needs corroboration.

#### 7. Cross-Border Cooperation

IVTS evidence sits in at least two jurisdictions. Plan early for mutual legal assistance requests, financial intelligence unit exchange, tax information exchange, and joint investigation arrangements. Compare records from both ends to reconcile obligations and payouts.

### Investigative Workflow

```mermaid
flowchart TD
    A[Indicators from bank alert, tip, seizure, or customs] --> B[Profile account and operator - activity, counterparties, ownership]
    B --> C[Map flows - fan-in, fan-out, pass-through, bidirectional]
    C --> D[Identify candidate settlement channels - cash, trade, offset, digital]
    D --> E[Obtain ledgers, devices, messages, invoices through legal process]
    E --> F[Reconstruct customer positions and operator net positions]
    F --> G[Match deposits to payouts across jurisdictions]
    G --> H{Licensed or registered operator?}
    H -- Yes --> I[Assess compliance failures and complicity indicators]
    H -- No --> J[Assess unlicensed operation and criminal exposure]
    I --> K[Trace underlying predicate proceeds and beneficiaries]
    J --> K
    K --> L[Report - findings, assumptions, limits, proportionality]
```

### Evidence, Reporting, and Legal Considerations

- **Distinguish roles.** An operator may be a complicit professional launderer, a licensed provider with weak controls, an unlicensed but otherwise legitimate community remitter, or an unwitting intermediary. Evidence of knowledge and intent should be documented separately from financial patterns.
- **Licensing offences vs. laundering offences.** Operating without a licence may be an offence on its own, even without proof that funds were criminal. Money laundering or terrorist financing offences require additional proof about the source or purpose of funds.
- **SAR narratives.** Describe the specific observed behaviour, the basis for suspecting an informal transfer arrangement, the accounts and counterparties involved, and the time period. Avoid stereotyping based on nationality or ethnicity, and keep reasoning tied to conduct.
- **Evidence quality.** Handwritten or coded ledgers, translated chat messages, and device extractions need authentication, translation certification, and documented chain of custody. State all assumptions behind matching and netting calculations and show sensitivity.
- **Privacy and proportionality.** Data protection rules and proportionality requirements apply to the collection and sharing of customer data, particularly across borders.
- **Recovery.** Seizure and forfeiture of funds, substitute assets, and balances held by operators depend on local law, tracing methods, and the ability to link funds to specific crimes. [Inference: remedies vary significantly by jurisdiction and facts.]

### Common Pitfalls

- Treating all informal remittance users or operators as criminals, contrary to FATF cautions about financial exclusion.
- Looking only at bank-visible settlement flows and missing the larger customer-level value moved.
- Assuming a single operator rather than a network with specialised roles and enablers.
- Equating high turnover with wrongdoing without testing legitimate explanations such as payroll, remittance businesses, or trading.
- Relying on weak matches between deposits and payouts without reporting match quality and error rates.
- Using an unsupported "fair price" in trade-based settlement analysis.
- Ignoring regulated rails such as vIBANs, prepaid cards, and nested accounts, where informal settlement may be hidden.
- Overlooking digital coordination and settlement in app, chat, and crypto-asset data.
- Treating "informal" and "formal" as clean categories. The FATF-related analysis notes that controls must look beyond the informal versus formal classification, since hawala networks are now integrated into the financial sector. [freshfields](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/hawala-how-it-impacts-the-financial-services-sector-and-what-it-means-under-the-102o1ad)
- Using outdated regulatory references, particularly with the revised R.16 timeline, the EU AMLR application date of 10 July 2027, and new FATF reporting.

**Key Points:**

- IVTS move value without moving money at the time of transfer, and later settle net positions through cash, trade, offsetting flows, or other means, so bank data alone shows only fragments.
- Hawala and similar systems serve real remittance needs and are not inherently criminal, but they are widely used for professional money laundering and sanctions evasion.
- The September 2026 FATF report describes professionalised, business-like networks, widespread presence across jurisdictions, combination with trade, shell company, and virtual-asset methods, and growing use of digital hawala.
- Informal settlement increasingly runs through regulated rails, so monitoring should cover vIBANs, nested and alias accounts, prepaid cards, and agent networks.
- Net position analysis, deposit-to-payout matching, behavioural account metrics, and trade-price analysis are the core quantitative tools.
- Licensing status, intent evidence, and the predicate offence need to be analysed separately.
- Enforcement should be targeted and proportionate to avoid pushing legitimate users into less transparent channels.

**Conclusion:**

Informal value transfer systems challenge forensic accounting because the evidence is distributed across ledgers, devices, accounts, and jurisdictions, and no single record shows the complete picture. Reconstructing positions, matching flows across borders, and analysing settlement mechanisms allows investigators to estimate the value that actually moved. The regulatory landscape is also moving: FATF payment-transparency changes, the 2027 EU AML rules, and new FATF typology work on digital hawala all point to closer scrutiny of how informal networks interact with regulated finance. Practitioners should pair technical analysis with careful attention to legitimacy, proportionality, and the evidentiary standards of each forum.

**Related Topics:**

- Hawala regulation, registration, and supervision of money or value transfer services
- Trade-based money laundering and over- and under-invoicing analysis
- Black market peso exchange and professional money laundering networks
- Virtual IBANs, nested accounts, and payment service provider risk
- Digital hawala, stablecoin settlement, and blockchain tracing
- Cash courier and bulk cash smuggling controls
- Sanctions evasion typologies and informal channels
- Remittance corridor de-risking and financial inclusion
- Network and link analysis for laundering investigations
- Mutual legal assistance and financial intelligence unit cooperation
- SAR narrative drafting for informal transfer arrangements