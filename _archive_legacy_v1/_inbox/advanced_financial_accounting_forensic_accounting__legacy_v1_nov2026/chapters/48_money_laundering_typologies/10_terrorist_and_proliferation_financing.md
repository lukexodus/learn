## Terrorist and Proliferation Financing


### Scope and Learning Objectives

Terrorist financing (TF) and proliferation financing (PF) are financial crimes whose purpose is to fund violence or weapons programs, not to enrich offenders. They are classed with money laundering (ML) typologies because they use the same financial infrastructure: banks, money service businesses (MSBs), trade finance, shell companies, informal value transfer and virtual assets. The accounting and analytical challenge differs, though. The funds can be small, can come from lawful sources, and are judged by their destination and purpose rather than their origin.

After studying this topic you should be able to:

- Define TF and PF and distinguish them from ML and from general sanctions evasion.
- Map the international legal and standards framework (FATF Recommendations, UN Security Council Resolutions, national statutes).
- Describe the raise, store, move and use stages of TF and the procurement and disguise stages of PF.
- Apply forensic accounting techniques: sources and applications of funds, mirror trade analysis, NPO fund-flow reconciliation, network analysis and name-screening logic.
- Identify red flags, quantify risk and design detection scenarios.
- Understand the accounting, audit and reporting implications of frozen assets, sanctions exposure and suspicious activity reporting.

---

### Definitions and Legal Framework

**Terrorist financing** is the financing of terrorist acts, terrorists and terrorist organizations. The International Convention for the Suppression of the Financing of Terrorism (1999) makes it an offence to provide or collect funds, by any means, directly or indirectly, with the intention or knowledge that they will be used to carry out terrorist acts. A key feature is that the offence does not require the funds to be used in an actual attack or linked to a specific act.

**Proliferation financing** has no single treaty definition. The FATF working definition describes it as the provision of funds or financial services used, in whole or in part, for the manufacture, acquisition, possession, development, export, trans-shipment, brokering, transport, transfer, stockpiling or use of nuclear, chemical or biological weapons and their means of delivery and related materials, including dual-use technologies and goods used for non-legitimate purposes, in violation of national laws or international obligations.

**Distinction between PF and sanctions evasion.** PF is narrower. Under the FATF Standards, mandatory PF obligations (Recommendation 7) apply to United Nations targeted financial sanctions on WMD proliferation, principally the DPRK and Iran regimes. Sanctions evasion in general, such as evasion of country-specific programs unrelated to WMD, is broader. The two overlap in practice because networks and methods are shared.

### Key Standards and Instruments

| Instrument | Relevance |
| --- | --- |
| FATF Recommendation 5 | Criminalize TF, including financing of individual terrorists and organizations without a link to a specific act |
| FATF Recommendation 6 | Targeted financial sanctions (TFS) on terrorism and TF: freeze without delay |
| FATF Recommendation 7 | TFS on proliferation financing: freeze without delay |
| FATF Recommendation 8 | Non-profit organizations (NPOs); revised in 2023 to stress a risk-based, targeted approach rather than treating all NPOs as high risk |
| FATF Recommendation 1 / INR.1 | Risk assessment; since October 2020 includes assessing and mitigating PF risk |
| FATF Recommendation 15 | Virtual assets and virtual asset service providers (VASPs) |
| FATF Recommendation 16 | Wire transfer transparency; revised in 2025 to strengthen payment transparency |
| FATF Immediate Outcomes 9, 10, 11 | Effectiveness: TF investigation and prosecution (IO.9), preventive measures and TFS for TF (IO.10), PF TFS (IO.11) |
| UNSCR 1267/1989/2253 | ISIL (Da'esh) and Al-Qaida sanctions list |
| UNSCR 1988 | Taliban sanctions list |
| UNSCR 1373 | Obliges states to criminalize TF and freeze assets; national designations |
| UNSCR 1540 | Prevents non-state actors from acquiring WMD and related materials |
| UNSCR 1718 and successors | DPRK sanctions regime |
| UNSCR 2231 | Iran nuclear agreement endorsement; status of residual and snapback measures has been contested [Unverified for current state; confirm against current UN and national sources] |
| US statutes (examples) | 18 U.S.C. §§ 2339A, 2339B, 2339C (material support, TF); IEEPA and OFAC regulations; Bank Secrecy Act |
| UK (examples) | Terrorism Act 2000 (offences and reporting duties), Sanctions and Anti-Money Laundering Act 2018, Money Laundering Regulations 2017 as amended |
| EU (examples) | AML Directives and the 2024 AML Regulation framework; EU restrictive measures regulations |

**Key Points**

- TF can use clean money for a dirty purpose; ML uses dirty money for a clean appearance.
- "Freeze without delay" in TFS is interpreted by the FATF as ideally within hours of a UN designation, which makes automated, near-real-time screening a control requirement.
- Regulatory thresholds, timelines and scope vary by jurisdiction; confirm against the applicable local law.

---

### Comparison of ML, TF and PF

| Dimension | Money Laundering | Terrorist Financing | Proliferation Financing |
| --- | --- | --- | --- |
| Objective | Legitimize proceeds of crime | Fund terrorist acts, networks, and support | Procure WMD, delivery systems, dual-use goods; fund state programs |
| Source of funds | Criminal | Legal or illegal (salary, loans, donations, crime, state sponsors) | State revenue, trade, cyber theft, front companies |
| Typical amounts | Often large | Often small; sometimes large for organizations | Often large, and embedded in apparently normal trade |
| Flow direction | Illicit to apparently legitimate | Legitimate or illicit to illicit end-use ("reverse laundering" in some cases) | Often legitimate-looking to a prohibited end-use |
| Principal actors | Criminals, professional launderers | Individuals, cells, organizations, state sponsors | States, procurement agents, front companies |
| Detection signal | Source of funds inconsistent with profile | Purpose, counterparties, geography, network | Trade anomalies, dual-use items, end-user inconsistencies, sanctioned parties |
| Legal hook | Predicate crime plus ML offence | TF offence, TFS | Sanctions, export control law, PF TFS |

---

### Lifecycle of Terrorist Financing

The FATF and many national assessments describe TF in four stages: **raising**, **storing**, **moving** and **using** funds.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 280" width="800" height="280" role="img">
<title>Terrorist Financing Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="800" height="280" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Terrorist Financing Lifecycle (svg_diagram)</text>
<rect x="20" y="70" width="160" height="110" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="100" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">1. RAISE</text>
<text x="100" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Self-funding, donations,</text>
<text x="100" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">crime, NPO abuse,</text>
<text x="100" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">state sponsors, crowdfunding</text>
<rect x="220" y="70" width="160" height="110" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="300" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">2. STORE</text>
<text x="300" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bank and prepaid accounts,</text>
<text x="300" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">cash, gold, wallets,</text>
<text x="300" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">nominee holders</text>
<rect x="420" y="70" width="160" height="110" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="500" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">3. MOVE</text>
<text x="500" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Wires, MSBs, hawala,</text>
<text x="500" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">cash couriers, trade,</text>
<text x="500" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">virtual assets</text>
<rect x="620" y="70" width="160" height="110" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="700" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">4. USE</text>
<text x="700" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Operations, weapons,</text>
<text x="700" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">travel, salaries,</text>
<text x="700" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">propaganda, logistics</text>
<line x1="180" y1="125" x2="218" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="125" x2="418" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="125" x2="618" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="400" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Detection points: onboarding (KYC), screening, transaction monitoring, STR/SAR, financial intelligence sharing</text>
<line x1="100" y1="185" x2="100" y2="205" stroke="#666666" stroke-width="1" stroke-dasharray="4 3" />
<line x1="700" y1="185" x2="700" y2="205" stroke="#666666" stroke-width="1" stroke-dasharray="4 3" />
<line x1="100" y1="205" x2="700" y2="205" stroke="#666666" stroke-width="1" stroke-dasharray="4 3" />
</svg>

### Sources of Terrorist Financing

**Self-funding and lone actors**

- Salary, savings, welfare and benefits.
- Consumer loans and credit cards taken out with intent not to repay, sometimes with falsified documents.
- Sale of personal assets (vehicles, property).

**Criminal activity**

- Drug trafficking, smuggling (cigarettes, fuel, people), counterfeit goods, fraud, kidnapping for ransom, extortion and "taxation" of populations in controlled territory.
- Looting and trafficking of antiquities, illicit oil and mineral sales, and wildlife trafficking.

**Abuse of non-profit organizations**

- Diversion of funds by insiders or partners.
- Sham charities, or legitimate charities with infiltrated affiliates.
- Support to terrorist recruitment or exploitation of humanitarian operations.

**State sponsorship and diaspora networks**

- Direct funding, logistics or in-kind support from states.
- Remittance and donation flows from sympathizer communities (often legitimate flows with a small diverted fraction).

**Commercial enterprises**

- Businesses that generate cash, serve as cover for transfers, or are owned by designated persons.
- Companies paying "protection" or "taxes" to armed groups to operate in conflict zones. Enforcement has occurred where multinational firms made such payments; for example, a major cement manufacturer pleaded guilty in the United States in 2022 to conspiring to provide material support to terrorist organizations in connection with payments in Syria.

**Digital channels**

- Crowdfunding, social media appeals and encrypted messaging coordination.
- Virtual asset transfers, including stablecoins, which in some cases provide traceable ledgers that investigators can exploit.

**Ideologically motivated extremism**

- Ethnically or racially motivated and other extremist groups often rely on small donations, merchandise sales, events, online platforms and membership fees rather than large transnational networks.

---

### Methods of Moving Terrorist Funds

| Method | Description | Forensic challenge |
| --- | --- | --- |
| Banking system | Wires, cash deposits, structured payments, third-party deposits | Small values blend into normal activity |
| MSBs and remittance | Money transfer operators, exchange houses | Fragmented customer data, agent-level control gaps |
| Hawala and other informal value transfer (HOSSPs) | Value moves via a network of brokers; settlement occurs through offsets, trade or cash | Little or no transaction record; ledger reconstruction needed |
| Cash couriers and bulk cash | Cross-border physical transport | Declaration thresholds, border detection |
| Trade-based methods | Over/under-invoicing, phantom shipments, gold and precious goods | Requires trade data reconciliation |
| Prepaid cards and mobile money | Loaded cards, e-wallets, SIM-based payments | Nominee registration, rapid cash-out |
| Virtual assets | Direct wallet transfers, mixers, chain-hopping, privacy coins, OTC brokers | Attribution of wallets to persons |
| Misuse of correspondent banking | Nested accounts, payable-through accounts | Limited visibility of the underlying originator |

---

### Costs of Terrorism: Why Thresholds Fail

Terrorist operations can be inexpensive relative to the damage they cause, which weakens detection logic that relies on high-value thresholds. The following figures are approximate, publicly reported estimates and differ between sources.

| Event (illustrative) | Approximate publicly cited cost | Observation |
| --- | --- | --- |
| September 11, 2001 attacks | Roughly $400,000 to $500,000 | Funds moved through ordinary bank accounts and wires |
| Bali bombings, 2002 | Tens of thousands of USD | Included funds from criminal activity and courier movement |
| Madrid train bombings, 2004 | Low tens of thousands of USD | Partly funded by drug sales |
| London transport attacks, 2005 | A few thousand GBP | Largely self-funded |
| Paris 2015 attacks | Low tens of thousands of EUR | Consumer credit and small-scale financing |

**Implication:** Transaction monitoring based solely on value thresholds will miss most TF. Typologies, counterparty risk, behavioral patterns and intelligence-led indicators are required.

---

### Proliferation Financing: Structure and Methods

PF networks are usually organized around a state-linked program that needs foreign goods, technology, hard currency and access to the international financial system. Common stages identified by the FATF are:

1. **Raising funds**: state budget, export revenue (commodities, labor, arms), illicit trade, cyber-enabled theft and ransomware proceeds.
2. **Disguising funds**: front companies, shell companies, complex ownership, third-country intermediaries, exchange houses, and use of non-sanctioned jurisdictions and VASPs.
3. **Procuring materials and technology**: dual-use goods, controlled technology, and components purchased abroad through agents and falsified end-user documentation.

```mermaid
flowchart LR
    A["Sanctioned State Program"] -->|"Procurement requirement"| B["Procurement Agent / Front Company"]
    A -.->|"Funds: commodity exports, cyber theft, illicit trade"| E["Shell Companies / Exchange Houses"]
    E -->|"Payments via correspondent banking or VASPs"| F["Intermediary Bank / VASP"]
    F --> C["Foreign Supplier"]
    B -->|"Purchase order and falsified end-user certificate"| C
    C -->|"Dual-use goods"| D["Transshipment Hub"]
    D -->|"Re-labelled cargo / altered documents"| A
```

**Typical PF methods**

- **Front and shell companies** incorporated in hub jurisdictions with generic business descriptions and no apparent operations.
- **Falsified shipping and customs documentation**: misdescribed goods, wrong Harmonized System (HS) codes, forged end-user certificates.
- **Transshipment** through ports with weak controls.
- **Shipping abuse**: ship-to-ship transfers, flag hopping, disabling or spoofing AIS transponders, opaque ownership of vessels.
- **Use of third-party payers** unrelated to the buyer or seller, and payments routed through multiple banks.
- **Cyber-enabled revenue generation** by state-linked actors, including theft from exchanges and banks and fraudulent remote IT work, laundered through mixers, OTC brokers and cross-chain swaps.
- **Barter and in-kind arrangements** that avoid the banking system.

**Illustrative cases (public record)**

- The A.Q. Khan nuclear procurement network operated across multiple countries using intermediaries and front companies to sell technology and components.
- The 2016 Bangladesh Bank cyber-heist (attempted transfers of about $951 million, with about $81 million lost) was attributed by authorities to DPRK-linked actors.
- Large thefts from virtual asset platforms have been publicly attributed by US authorities to DPRK-linked groups, including a very large theft reported in early 2025. [Unverified: precise figures and attribution should be confirmed in current official sources.]

**Status of international monitoring [Unverified, evolving]:** The UN Panel of Experts supporting the DPRK sanctions committee ceased in 2024 after its mandate was not renewed, and a group of states set up a separate Multilateral Sanctions Monitoring Team (MSMT) in 2024. The Iran-related UN sanctions situation has also been contested since the 2025 "snapback" process. Practitioners should verify current legal status with official UN and national authorities before relying on this summary.

---

### Targeted Financial Sanctions and Screening

TFS comprises an **asset freeze** and a **prohibition on making funds or economic resources available**, directly or indirectly, to designated persons and entities.

**Operational requirements for financial institutions and businesses**

- Screen customers, beneficial owners, controllers, counterparties, vessels and payment messages against UN, national and (where relevant) other lists.
- Apply ownership and control rules. For example, the US OFAC "50 Percent Rule" treats entities owned 50% or more in aggregate by blocked persons as blocked; UK and EU frameworks use ownership and control tests with their own criteria.
- Freeze without delay, report to the competent authority, and avoid tipping off.
- Maintain records of matches, false positives and decisions.

**Fuzzy name matching**

Names are transliterated inconsistently, so exact matching fails. A common normalized edit-distance similarity measure is:

$$\text{sim}(a,b)=1-\frac{d_L(a,b)}{\max(|a|,|b|)}$$

where $d_L$ is the Levenshtein distance (minimum number of single-character insertions, deletions or substitutions).

**Example**

Comparing `MOHAMMED` with `MUHAMMAD` (8 characters each): two substitutions (O to U, E to A) give $d_L=2$.

$$\text{sim}=1-\frac{2}{8}=0.75$$

If the institution's alert threshold is 0.70, this pair generates an alert for analyst review. Matching on secondary identifiers (date of birth, nationality, address, passport number) resolves false positives. Real systems often combine several algorithms (phonetic, token-based, Jaro-Winkler) and configure thresholds by risk appetite; results vary by implementation.

---

### Risk Assessment Methodology

A widely used model treats risk as a function of threat, vulnerability and consequence:

$$R = T \times V \times C$$

Residual risk after controls can be expressed as:

$$R_{res}=R_{inh}\times(1-E_c)$$

where $E_c\in[0,1]$ is the assessed control effectiveness.

**Worked example (illustrative scoring on a 1 to 5 scale)**

For a trade finance product line: threat $T=4$, vulnerability $V=3$, consequence $C=5$.

$$R_{inh}=4\times3\times5=60 \quad (\text{maximum } 125)$$

With assessed control effectiveness $E_c=0.6$:

$$R_{res}=60\times(1-0.6)=24$$

This corresponds to $24/125=19.2\%$ of the maximum scale value. Institutions then compare residual risk against risk appetite and determine whether enhanced controls are needed.

**PF-specific note:** Under the revised FATF Recommendation 1, PF risk assessment focuses on the potential breach, non-implementation or evasion of the PF-related targeted financial sanctions. Typical factors include customer base (links to sanctioned jurisdictions), trade finance and shipping exposure, correspondent relationships, jurisdictional links to transshipment hubs, and use of virtual assets.

---

### Red Flag Indicators

#### Terrorist Financing Indicators

| Category | Indicator |
| --- | --- |
| Customer profile | Transactions inconsistent with occupation or income; abrupt change in behavior; adverse media linking the customer to extremism |
| Account activity | Many small deposits from unrelated third parties; rapid withdrawal of funds, especially in cash abroad; dormant account suddenly active |
| Geography | Transfers to or from areas near conflict zones or where terrorist groups operate; ATM withdrawals in border regions |
| Credit | Multiple consumer loans or credit lines drawn quickly with immediate cash-out or no repayment intent |
| Purchases | Purchases of items consistent with operational needs (travel, communications, chemical precursors) in combination with other indicators |
| Crowdfunding / digital | Appeals using vague humanitarian language; rapid conversion of donations to virtual assets; wallets linked to designated entities |
| Relationships | Links to designated persons, shared addresses, phones, devices or IP addresses |

#### NPO-Related Indicators

- Programs or beneficiaries that cannot be verified.
- Disbursements to partners in high-risk areas without proper due diligence or reporting.
- Large cash transactions, or cash couriers, in lieu of banking channels.
- Expenditures inconsistent with stated programs, or inflated administration and logistics costs.
- Governance weaknesses: dominant individuals, unexplained changes of signatories, lack of independent audit.

#### Proliferation Financing Indicators

| Category | Indicator |
| --- | --- |
| Customer | Customer or counterparty has opaque ownership; shell company with no web presence or staff; address shared with many unrelated entities |
| Goods | Dual-use or controlled goods (for example, high-specification machine tools, specialized valves, carbon fiber, high-strength alloys, certain electronics); mismatch between goods and the buyer's business |
| Trade | Goods shipped via unusual routes or transshipment hubs; shipping documents inconsistent with invoices; end-user unknown or vague |
| Pricing | Prices far above or below market for the product (see z-score below) |
| Payment | Third-party payers with no apparent link; payment in a currency inconsistent with the trade; last-minute changes in payment instructions or destination |
| Vessel / shipping | AIS gaps, frequent flag or name changes, ship-to-ship transfers, vessels with ties to designated parties |
| Geography | Links to the DPRK, Iran or neighboring jurisdictions known for transshipment or sanctions evasion |

---

### Forensic Accounting Techniques

#### Sources and Applications of Funds

This indirect method reconstructs the financial flows of a subject over a period:

$$\text{Sources}=\text{Applications}+\Delta\text{Balances}$$

The analyst separates documented legitimate income from other inflows and examines where funds were applied.

**Example**

A subject's accounts over 12 months show:

| Sources | Amount (USD) |
| --- | --- |
| Salary (documented) | $30,000 |
| Cash deposits | $12,000 |
| Consumer loan proceeds | $8,000 |
| Third-party wires received | $9,500 |
| **Total sources** | **$59,500** |

| Applications | Amount (USD) |
| --- | --- |
| Living expenses | $26,000 |
| Wires out to a jurisdiction of concern | $11,000 |
| Virtual asset purchases | $7,500 |
| Cash withdrawals | $5,000 |
| **Total applications** | **$49,500** |

Balance increase: $59{,}500-49{,}500=\$10{,}000$.

Sources not attributable to documented legitimate income:

$$30{,}000\text{ excluded; }59{,}500-30{,}000=\$29{,}500 \quad (\approx 49.6\%\text{ of total sources})$$

Outbound flows to the jurisdiction of concern:

$$\frac{11{,}000}{49{,}500}\approx 22.2\%\text{ of applications}$$

**Output interpretation:** About half of inflows are not explained by documented income, and over a fifth of outflows go to a jurisdiction of concern. That does not prove TF, but together with other indicators it supports escalation and filing of a suspicious activity report. Alternative explanations (family support, business income) must be tested.

#### Mirror Trade Analysis

Compare reported exports from country E to country I with reported imports of country I from country E. The relative discrepancy is:

$$D=\frac{|X-M|}{(X+M)/2}$$

**Example:** Exporter reports $4.0M of exports of a controlled item category; the importing country reports $1.0M of imports.

$$D=\frac{|4.0-1.0|}{2.5}=1.2=120\%$$

Differences of around 10% may arise from freight and insurance (CIF versus FOB) and timing. A 120% gap warrants examination of transshipment, misdeclaration, or diversion. Follow-up compares the transshipment hub's reported imports and re-exports for the same goods.

#### Unit Price Anomaly Detection

$$z=\frac{p_i-\mu_p}{\sigma_p}$$

**Example:** For a given industrial valve category, the market mean price is $1,200 per unit with standard deviation $150. An invoice shows $2,100 per unit.

$$z=\frac{2{,}100-1{,}200}{150}=6.0$$

A z-score of 6 is a strong outlier and may indicate over-invoicing, disguised value transfer, or goods differing from those described. Peer groups should be defined by product, origin, quantity and time period. [Inference: real price distributions are often skewed, so robust statistics such as median and MAD can perform better than mean and standard deviation.]

#### NPO Fund-Flow Reconciliation

Trace donation receipts through grants, partners and field expenditures, and verify with independent evidence.

**Example (fictional charity)**

- Donations received: $2.4M.
- Reported transfers to a field partner: $1.9M (79.2% of donations).
- Independent confirmation from the partner and local bank records shows receipts of $1.1M.
- Unreconciled gap: $1.9-1.1=\$0.8\text{M}$, or $0.8/1.9\approx 42.1\%$ of transfers.

Steps: obtain bank statements for the NPO, partner and sub-grantees; compare cash disbursement logs against bank records; examine exchange-house or hawala settlements; interview staff; review beneficiary verification and field monitoring reports; examine any connections between partner principals and designated persons. The gap is a red flag for diversion or poor controls and is not proof of TF by itself.

#### Network and Link Analysis

Represent accounts, persons, phones, devices and addresses as nodes and transactions or shared attributes as edges. Useful measures include:

- **Degree centrality** (number of connections): identifies hubs.
- **Betweenness centrality**: identifies brokers or intermediaries between clusters.
- **Community detection**: reveals cells or networks.
- **Fan-in / fan-out patterns**: many small payers to a single recipient (collection), or one source to many recipients (distribution).

#### Virtual Asset Tracing

- Collect wallet addresses from seized devices, KYC records, exchange records and open-source intelligence.
- Use blockchain analytics to cluster addresses and follow flows through mixers, bridges and exchanges.
- Identify off-ramps (exchanges, OTC desks) where identity data may be obtained through legal process.
- Preserve evidence with timestamps, transaction hashes, block heights and analytical methodology notes.

---

### Data Analytics Example: Fan-In Detection with Sub-Threshold Amounts

The script below flags receivers that accept many small payments from different senders, an example of a collection-pattern scenario. Parameters are illustrative and must be calibrated; library behavior and output formatting may vary by version.

```python
import pandas as pd

df = pd.DataFrame(
    [
        ("T1", "A", "X", 900, "SY"),
        ("T2", "B", "X", 950, "SY"),
        ("T3", "C", "X", 980, "SY"),
        ("T4", "D", "X", 920, "TR"),
        ("T5", "A", "Y", 150, "GB"),
        ("T6", "E", "Y", 200, "GB"),
    ],
    columns=["txn_id", "sender", "receiver", "amount_usd", "sender_country"],
)

HIGH_RISK = {"SY"}  # illustrative only; use a governed risk list

summary = df.groupby("receiver").agg(
    n_senders=("sender", "nunique"),
    total_usd=("amount_usd", "sum"),
    max_amt=("amount_usd", "max"),
    n_hr=("sender_country", lambda s: s.isin(HIGH_RISK).sum()),
)

summary["flagged"] = (
    (summary["n_senders"] >= 3)
    & (summary["max_amt"] < 1000)
    & (summary["total_usd"] >= 3000)
)

print(summary)
```

**Output**

```plaintext
          n_senders  total_usd  max_amt  n_hr  flagged
receiver
X                 4       3750      980     3     True
Y                 2        350      200     0    False
```

Receiver `X` is flagged because it received payments from four distinct senders, each under $1,000, totaling $3,750, with three payments originating from a higher-risk jurisdiction. Receiver `Y` is not flagged. In production, such scenarios are tuned by segment, time window and typology, tested with above-the-line and below-the-line sampling, and documented for model governance.

---

### Case Scenarios

#### Scenario 1: Consumer Credit Used for Operational Funding

A customer with a modest salary obtains several consumer loans in a short period from different lenders with similar documents. Proceeds are withdrawn in cash and a portion is wired to a third party abroad. There are no repayments after the first installment.

**Forensic approach:** Compare loan applications for inconsistencies (employer, income). Reconstruct the funds trail from loan disbursement to withdrawal and wire. Review device, IP and address overlaps with other applicants. File an STR with the loan and fraud indicators and any information on the beneficiary.

#### Scenario 2: NPO Diversion in a Conflict Region

A relief organization sends funds to a partner in a high-risk area via an exchange house. Partner reports do not match bank records, and the exchange house settles through cash couriers.

**Forensic approach:** Perform the reconciliation above, trace exchange-house settlement, examine the partner's beneficial owners and screen all parties against sanctions lists. Evaluate whether the issue is poor controls, fraud or deliberate TF, and report accordingly. Balance the response against the need to preserve legitimate humanitarian access.

#### Scenario 3: Dual-Use Goods through a Hub

A newly formed trading company in a transshipment hub orders industrial equipment from several suppliers. Payments come from unrelated third-party companies in multiple countries. Stated end-users are vague, and shipments route through two further jurisdictions.

**Forensic approach:** Check ownership and directors against lists, review corporate registry and web presence, review HS codes against export control lists, run mirror trade analysis, screen vessels and ports, and review all payers. Escalate for potential PF and sanctions exposure, consider freezing obligations if a designated person is involved, and notify the authority.

---

### Compliance Program Components

| Component | Key features |
| --- | --- |
| Governance | Board oversight, defined responsibilities, resourced compliance function |
| Risk assessment | Enterprise-wide TF, PF and sanctions risk assessment, updated periodically and on trigger events |
| CDD / EDD | Beneficial ownership identification, enhanced due diligence on high-risk customers, NPOs, correspondent banks, trade finance clients |
| Screening | Customer, counterparty, beneficial owner, vessel, and payment screening; list update governance; documented tuning |
| Transaction monitoring | Typology-based scenarios, behavioral analytics, network detection, calibrated thresholds |
| Trade finance controls | Document review, price and goods checks, end-user verification, dual-use goods lists, vessel tracking |
| Reporting | STR/SAR process, TFS reports to authorities, internal escalation, no tipping-off |
| Training | Role-specific, typology-focused, with updated case studies |
| Record keeping | Generally at least five years under FATF Recommendation 11; local rules may be longer |
| Independent testing | Internal audit and external reviews of effectiveness |
| Information sharing | Public-private partnerships and FIU engagement |

**Information-sharing frameworks (examples):** national financial intelligence units (FIUs) that cooperate through the Egmont Group; US FinCEN Section 314 information sharing; UK Joint Money Laundering Intelligence Taskforce; the EU-US Terrorist Finance Tracking Program for specified data. Availability and scope vary.

---

### Accounting, Audit and Reporting Implications

- **Frozen or blocked assets:** The asset generally remains on the account holder's books but is restricted. Financial institutions must maintain blocked property records and report to the competent authority. Interest-bearing treatment and reporting follow national regulations (for example, OFAC requirements in the US).
- **Provisions and contingencies:** Potential fines, penalties and remediation costs may require recognition under IAS 37 (or the equivalent under local GAAP) when criteria are met, and disclosure of contingent liabilities otherwise.
- **Credit and impairment:** Exposures to sanctioned counterparties or in sanctioned jurisdictions may require reassessment under IFRS 9 expected credit loss modeling and IAS 36 impairment testing.
- **Going concern and disclosures:** Sanctions exposure may affect going concern assessments and risk disclosures.
- **Auditor responsibilities:** ISA 250 (Revised) addresses consideration of laws and regulations, and ISA 240 addresses fraud. Auditors are not responsible for detecting all TF or PF, but must respond to identified or suspected non-compliance and consider reporting duties.
- **Forensic engagement controls:** Preserve evidence and chain of custody, document methodology and assumptions, separate fact from inference in reports, and comply with legal privilege and confidentiality limits. Expert reports should state limitations clearly.

---

### Enforcement and Regulatory Illustrations (Public Record)

| Matter | Theme |
| --- | --- |
| Large international bank resolution with US authorities (2014, multi-billion USD) | Sanctions violations through opaque payment practices involving sanctioned jurisdictions |
| Global telecommunications manufacturer settlement (2017) | Export of controlled goods to sanctioned destinations and false statements to authorities |
| Multinational cement company guilty plea (2022) | Payments to armed groups in a conflict zone, treated as material support to terrorist organizations |
| Large crypto exchange plea (2023) | AML program and sanctions compliance failures involving flows linked to prohibited users |

Details, amounts and legal characterizations should be verified in the primary court and agency documents before citation in formal work.

---

### Emerging Challenges and Trends

- **Virtual assets and stablecoins:** Speed, pseudonymity and cross-border reach increase risk, though on-chain traceability and issuer freezes support investigations. The FATF reports annually on implementation of its virtual asset standards.
- **Payment transparency:** Revisions to FATF Recommendation 16 (2025) aim to improve the quality of originator and beneficiary information in cross-border payments.
- **Risk-based NPO supervision:** The 2023 revision to Recommendation 8 reinforces that over-regulation of legitimate NPOs can impair humanitarian and civic activity.
- **Crowdfunding, social media, gaming and platform payments:** Small-value, high-volume flows are difficult to monitor.
- **Cyber-enabled revenue for proliferation programs:** Requires cooperation between cybersecurity, fraud and financial crime teams.
- **Trade complexity and maritime evasion:** Spoofing, shadow fleets and layered ownership require integration of shipping intelligence into financial controls.
- **Conflicting regimes and de-risking:** Over-broad de-risking of regions or customer types can push flows to informal channels and undermine financial inclusion.

---

**Key Points**

- TF is defined by purpose, not by the origin of funds; amounts can be very small.
- PF is tied to WMD programs and relevant sanctions, and often looks like ordinary international trade.
- TFS screening and freezing are time-critical, strict obligations that require automated list management and ownership/control analysis.
- Forensic accounting tools (sources and applications analysis, mirror trade, price analytics, NPO reconciliation, network and blockchain tracing) provide evidence but must be combined with intelligence and context.
- Red flags are indicators, not proof; document alternative explanations and reasoning.
- Regulatory requirements, thresholds, and the status of sanctions regimes vary by jurisdiction and change over time.

**Conclusion**

Terrorist and proliferation financing require a different analytical mindset from classic money laundering. Detection depends on understanding purpose, counterparties, geography, networks and trade patterns rather than on transaction size. Institutions and forensic accountants must combine regulatory knowledge (TFS, risk-based approach), quantitative techniques (reconciliation, anomaly detection, network analysis) and evidence-handling discipline to support reporting, investigation and prosecution while managing legal, operational and reputational risk.

**Related Topics**

- FATF Recommendations on targeted financial sanctions and risk-based approach
- Sanctions evasion typologies and shadow fleet analysis
- Trade-based money laundering
- Hawala and informal value transfer systems
- Non-profit organization abuse and risk assessment
- Virtual asset tracing and blockchain forensics
- Beneficial ownership transparency and shell company analysis
- Suspicious activity report drafting and financial intelligence unit liaison
- Correspondent banking risk and payment transparency
- Export controls and dual-use goods classification
- Expert witness reporting and evidence handling in financial crime cases