## Sanctions Evasion Typologies


### Scope and Learning Objectives

Sanctions evasion is the deliberate use of concealment, deception or structuring to carry out activity that a sanctions regime prohibits. This covers dealing with designated persons, supplying restricted goods or technology, buying capped or embargoed commodities, and using restricted financial channels. It overlaps with money laundering (ML) because both rely on shell companies, layered payments and falsified documents. The difference is the legal trigger. ML concerns the criminal origin of funds. Sanctions evasion concerns the identity of the parties, the nature of the goods or the destination of the funds, so the money may be entirely lawful in origin.

After studying this topic you should be able to:

- Distinguish sanctions evasion, circumvention, inadvertent breach and proliferation financing (PF).
- Map the main legal regimes: UN, US (OFAC and export controls), EU and UK.
- Classify evasion techniques by ownership, financial, trade, maritime, asset and enabler typologies.
- Apply quantitative forensic methods: ownership aggregation, mirror trade analysis, price-cap testing, vessel behavior analytics and composite risk scoring.
- Recognize red flags and design controls and investigation workflows.
- Understand the accounting, audit and reporting consequences of sanctions exposure.

---

### Definitions and Terminology

| Term | Meaning |
| --- | --- |
| Sanctions evasion | Intentional acts to avoid or defeat sanctions measures, usually involving concealment or deception |
| Circumvention | The EU term for the same family of conduct; EU law also targets it through anti-circumvention provisions |
| Inadvertent breach | A violation without intent, such as a screening failure. In several regimes this is still actionable (see strict liability below) |
| Sanctions avoidance | Lawful restructuring within the rules. The boundary with evasion depends on intent and on whether the structure is real or a sham |
| Targeted financial sanctions (TFS) | An asset freeze plus a prohibition on making funds or economic resources available to designated persons, directly or indirectly |
| Sectoral and trade measures | Restrictions on defined sectors, goods, services or price levels (for example export controls, import bans, price caps) |
| Proliferation financing | Financing linked to weapons of mass destruction and delivery systems. FATF Recommendation 7 applies TFS to UN proliferation-related regimes. PF is a subset of sanctions-evasion risk |
| Secondary sanctions | Measures that threaten non-national third parties for dealing with designated targets (a feature of US practice) |
| Enabler | A professional or intermediary (bank officer, lawyer, trust and company service provider, accountant, shipping agent) that facilitates evasion knowingly or through willful blindness |

**Key Points**

- Evasion is defined by the prohibited counterparty, good, price or destination rather than by criminal proceeds.
- The same network often serves several sanctioned programs (Russia, Iran, DPRK), so typologies cross over.
- Whether intent is required depends on the regime and on whether the consequence is civil or criminal.

---

### Legal and Regulatory Landscape

| Regime or instrument | Relevance |
| --- | --- |
| UN Security Council sanctions | Binding on member states, implemented through national law. Includes DPRK-related measures and the terrorism lists |
| FATF Recommendation 6 and 7 | TFS for terrorism and for proliferation-related UN regimes: freeze without delay |
| FATF Recommendation 1 (revised 2020) | Requires assessment and mitigation of PF risk, focused on potential breach, non-implementation or evasion of PF-related TFS |
| US (OFAC) | Based mainly on IEEPA and implementing regulations. Civil liability is generally strict: intent is not required for civil penalties. Criminal liability requires willfulness. The statutory maximum civil penalty is the greater of an inflation-adjusted amount per violation or twice the transaction value (confirm current figure) |
| OFAC 50 Percent Rule | Entities owned 50% or more in the aggregate, directly or indirectly, by one or more blocked persons are themselves blocked, even if not listed |
| US export controls (BIS) | Controls on exports, re-exports and transfers, including "Common High Priority" items repeatedly diverted to Russia |
| EU restrictive measures | Council regulations (for example Regulation 833/2014 and 269/2014 for Russia) plus an anti-circumvention toolkit. Directive (EU) 2024/1226 harmonizes criminal offences and penalties for violating EU restrictive measures, with transposition due in 2025 |
| UK | Sanctions and Anti-Money Laundering Act 2018; OFSI civil penalties on a strict liability basis for financial sanctions; criminal enforcement by other agencies |
| Contractual "no re-export" clauses | EU rules require exporters of certain goods to include contractual terms prohibiting re-export to Russia, with enforcement and reporting duties |

**Recent developments (Russia programs; verify against official texts):**

- On 23 July 2026 the EU adopted its 21st sanctions package against Russia, the largest round of individual listings in four years, and for the first time created a legal basis to ban transactions with all crypto operators in a third country found to be assisting evasion. [penningtonslaw](https://www.penningtonslaw.com/insights/eus-21st-sanctions-package-key-impacts-for-banking-energy-and-shipping/)
- The 20th package of April 2026 activated the EU's anti-circumvention tool against a third country for the first time, added 20 more Russian banks to the transaction ban (bringing the total to 70), and added 46 vessels to the shadow fleet list. [hellenicshippingnews](https://www.hellenicshippingnews.com/the-eus-20th-sanctions-package-and-what-it-means-for-maritime-operators/)
- Commentary on the 20th package noted that the EU also intensified pressure on the financial infrastructure of evasion in third countries, including additional Russian and third-country financial institutions. [ridl](https://ridl.io/eu-s-20th-sanctions-package-third-countries-in-the-crosshairs/)

**Regime divergence.** Differences between jurisdictions create arbitrage and compliance conflicts. For example, the EU, UK, Canada and Japan follow a dynamic oil price cap while the United States retained the original $60 per barrel level. [euronews](https://www.euronews.com/my-europe/2026/02/06/eu-delays-new-sanctions-on-russia-as-it-seeks-g7-coordination-on-price-cap)

---

### Evasion Typology Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img">
<title>Sanctions Evasion Typology Map (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Sanctions Evasion Typology Map (svg_diagram)</text>
<rect x="20" y="115" width="160" height="150" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="100" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Sanctioned</text>
<text x="100" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">person, entity,</text>
<text x="100" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">sector or state</text>
<rect x="260" y="50" width="280" height="55" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="400" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ownership and control</text>
<text x="400" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Shells, nominees, sub-50% splits, trusts</text>
<rect x="260" y="120" width="280" height="55" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="400" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Financial channels</text>
<text x="400" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Third-party payers, local currency, crypto</text>
<rect x="260" y="190" width="280" height="55" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="400" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Trade and origin</text>
<text x="400" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Transshipment, false HS codes and end-users</text>
<rect x="260" y="260" width="280" height="55" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="400" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Maritime and logistics</text>
<text x="400" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">AIS manipulation, STS transfers, false flags</text>
<rect x="620" y="115" width="160" height="150" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="700" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Objective</text>
<text x="700" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Access to goods,</text>
<text x="700" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">finance and markets;</text>
<text x="700" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">asset preservation</text>
<line x1="180" y1="190" x2="258" y2="78" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="180" y1="190" x2="258" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="180" y1="190" x2="258" y2="218" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="180" y1="190" x2="258" y2="288" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="540" y1="78" x2="618" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="540" y1="148" x2="618" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="540" y1="218" x2="618" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="540" y1="288" x2="618" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="400" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Enablers (lawyers, company service providers, banks, agents) operate across all four layers</text>
</svg>

```mermaid
flowchart LR
    A["Designated Person or Sanctioned Sector"] -->|"Transfers or hides ownership"| B["Shell and Nominee Companies"]
    B --> C["Third-Country Trading Company"]
    C -->|"Third-party payments, local currency, crypto"| D["Intermediary Bank or VASP"]
    D --> E["Supplier or Buyer"]
    E -->|"Dual-use goods or discounted commodity"| F["Transshipment Hub or Ship-to-Ship Transfer"]
    F -->|"Relabelled origin and falsified documents"| G["Final Destination"]
    G -.->|"Revenue or goods"| A
```

---

### Core Typologies

#### 1. Ownership and Control Obfuscation

| Technique | Description | Why it works |
| --- | --- | --- |
| Sub-threshold splitting | Ownership is divided so that no single designated person holds 50% or more | Screening that checks only direct holdings misses aggregation across several blocked persons |
| Nominee shareholders and directors | Relatives, employees or professional nominees hold legal title | The beneficial owner is not on the public registry |
| Pre-designation transfers | Assets are moved to relatives, trusts or foundations before a listing | Transfers may precede the sanctions action, but control often stays with the designated person |
| Layered holding chains | Multiple jurisdictions and trusts between the entity and the owner | Slows beneficial ownership verification |
| Control without ownership | Control through voting agreements, board appointments, powers of attorney or loan covenants | Some regimes (notably the EU and UK) apply control tests as well as ownership tests |
| Rapid re-registration | Companies change names, addresses and directors after designation | Name-based screening decays |
| Front companies | Newly formed firms with generic descriptions, no staff or website, and shared addresses | Replaces designated or high-profile counterparties in trade and payments |

#### 2. Financial Channel Obfuscation

- **Third-party and intermediary payments:** payers and payees unrelated to the contracting parties, sometimes registered in different countries from the goods' origin or destination.
- **Local-currency and netting arrangements:** settlement in non-restricted currencies, offset arrangements and barter that reduce reliance on correspondent banking.
- **Wire message manipulation:** omitting or altering originator, beneficiary or purpose information ("stripping"), or using cover-payment structures that hide the underlying party from intermediary banks.
- **Alternative messaging and payment rails:** domestic messaging systems and non-Western payment networks used to bypass restricted institutions.
- **Back-to-back and loan structures:** disguising payments as loans, services or consulting fees.
- **Virtual assets:** crypto exchanges, over-the-counter brokers, stablecoins and cross-chain swaps used to move value without bank access. Authorities have designated exchanges and related platforms as evasion channels, and the 21st EU package extends transaction prohibitions to additional crypto platforms. [mondaq](https://www.mondaq.com/cyprus/terrorism-homeland-security-defence/1822458/eu-adopts-21st-package-of-sanctions-against-russia)
- **Use of banks in non-aligned or weakly supervised jurisdictions** as bridges.

#### 3. Trade and Origin Obfuscation

- **Transshipment and diversion:** goods routed through hub jurisdictions to hide the real end-user. Exports to hubs surge while the hubs' own consumption does not justify the volumes.
- **Misdescription:** wrong Harmonized System (HS) codes, generic descriptions, or splitting a controlled item into parts shipped separately.
- **False end-user statements and forged certificates.**
- **Origin laundering:** blending, relabeling or minimal processing to change the apparent origin of a commodity. A related example is refining Russian crude in a third country; the EU banned imports of petroleum products refined from Russian crude in third countries, effective January 2026. [thefreedomfrequency](https://www.thefreedomfrequency.org/p/sanctions-on-russian-oil-lessons)
- **Over- and under-invoicing:** shifts value across borders and can hide price-cap breaches or fund hidden transfers.
- **Use of shell traders as "buffer" buyers** that purchase from Western suppliers and resell to the sanctioned market.

#### 4. Maritime and Logistics Obfuscation (Shadow Fleet)

A "shadow fleet" is a set of mostly older vessels with opaque ownership, weak insurance and irregular practices that carry sanctioned or price-cap-exceeding cargoes. One estimate holds that up to 30% of seaborne Russian oil is traded under the cap while the remainder moves via a shadow fleet. [gcaptain](https://gcaptain.com/eu-may-keep-russian-oil-price-cap-unchanged-at-44-per-barrel-to-pressure-moscow/)

Common techniques:

- **AIS (Automatic Identification System) manipulation:** switching the transponder off, spoofing positions or identities, or broadcasting false data.
- **Ship-to-ship (STS) transfers** in open waters to break the cargo's documentary chain.
- **Flag hopping and fraudulent registries**, frequent name changes and single-ship companies.
- **Substandard or fraudulent insurance and certificates.**
- **Falsified bills of lading, certificates of origin and price attestations.**
- **Inflated or deflated declared cargo value** to appear compliant with the price cap.

Scale and enforcement (figures differ by source and listing date):

- The 21st EU package added 41 vessels, taking EU-listed vessels past 670. Another summary puts the EU total at 692 ships by the time of the 21st package, with the UK at 659, the US at 453, Canada at 731 and Australia at 262. [Unverified: counts vary by source and date; confirm against official lists.] [mondaq](https://www.mondaq.com/cyprus/terrorism-homeland-security-defence/1822458/eu-adopts-21st-package-of-sanctions-against-russia)[kyivindependent](https://kyivindependent.com/how-russias-shadow-fleet-forced-europe-back-to-sea/)
- A Ukrainian government register had identified 1,404 vessels as part of the shadow fleet as of May 2026, which shows how much listing definitions differ. [kyivindependent](https://kyivindependent.com/how-russias-shadow-fleet-forced-europe-back-to-sea/)
- Belgian forces, supported by the French Navy, seized the tanker MT Ethera on 28 February 2026. [epc](https://www.epc.eu/publication/strong-on-paper-weak-at-sea-the-blind-spots-of-the-maritime-services-ban/)
- The 21st package also provides for member states to confiscate the assets of shadow fleet vessels they board. [kyivindependent](https://kyivindependent.com/how-russias-shadow-fleet-forced-europe-back-to-sea/)
- The 20th package introduced a scrapping mechanism as a compliant exit for sanctioned vessels. [balticexchange](https://www.balticexchange.com/en/news-and-events/news/member-news/2026/EU-adopts-20th-sanctions-package-against-Russia.html)

#### 5. Asset and Wealth Preservation

- Real estate, yachts, aircraft, art, jewelry and precious metals held through shell owners or trusts.
- Residence and citizenship by investment structures that obscure identity and nationality.
- Moves of wealth to jurisdictions with weaker enforcement before listing.
- Use of art and luxury goods as portable stores of value.

#### 6. Professional Enablers

Lawyers, accountants, trust and company service providers (TCSPs), bankers, shipping agents, insurers and brokers can create, manage or legitimize structures. Typical roles: forming and nominee-managing companies, preparing invoices and contracts, opening accounts, providing introductions to banks, and structuring trusts. Their exposure ranges from direct participation to willful blindness. Increasingly, authorities designate enablers themselves.

#### 7. Cyber-Enabled Evasion and Revenue Generation

State actors under sanctions may use cyber theft, ransomware and fraudulent remote labor arrangements to raise hard currency, then launder it through mixers, bridges, over-the-counter desks and shell companies. This is particularly associated in public reporting with DPRK-linked actors. [Unverified: attribution and amounts should be checked against current official sources.]

---

### Program-Specific Patterns (Public Reporting)

| Program | Commonly reported patterns |
| --- | --- |
| Russia | Shadow fleet oil trade; price-cap attestation fraud; diversion of dual-use components via third-country hubs; third-country banks and crypto platforms; asset concealment by listed individuals |
| Iran | Oil relabeled as another origin, STS transfers, independent refiners, exchange houses and front companies in multiple jurisdictions. UN-level sanctions status has been contested since the 2025 snapback process [Unverified: confirm current legal status] |
| DPRK | Coal and commodity exports, overseas workers, ship-to-ship transfers, cyber theft and fraudulent IT work, front companies and use of overseas bank accounts |
| Other (for example Venezuela, Syria, Myanmar) | Gold and commodity channels, state-linked trading companies, and use of intermediaries in third countries. Program scope and licensing change frequently |

---

### Oil Price Cap Mechanics and Testing

The price cap lets non-coalition buyers purchase Russian oil using coalition shipping, insurance and related services only if the price is at or below the cap. EU operators may provide maritime transport and related services for Russian crude and petroleum products only if the sale is at or below the applicable cap. [europa](https://finance.ec.europa.eu/news/new-dynamic-mechanism-lower-price-cap-russian-crude-oil-4410-barrel-2026-01-15_en?prefLang=sv)

- The EU applied its dynamic mechanism for the first time in January 2026, setting the crude cap at $44.10 per barrel from 1 February, with old contracts executable for 90 days. [ieu-monitoring](https://ieu-monitoring.com/?p=873579)
- The mechanism keeps the cap 15% below the average Urals market price over a 22-week reference period. [shipuniverse](https://www.shipuniverse.com/?p=13170)
- In mid-2026 the EU was reported to be weighing a freeze, or other limits on automatic increases, because of high oil prices linked to a Middle East conflict. [Unverified: the outcome of that review should be confirmed with current EU and UK notices.] [business-standard](https://www.business-standard.com/world-news/european-union-mulls-temporary-freeze-on-russian-crude-oil-price-cap-126053100801_1.html)

**Price premium test**

$$\text{Excess}=(P_{\text{invoice}}-P_{\text{cap}})\times Q$$



$$\text{Premium}\ \%=\frac{P_{\text{invoice}}-P_{\text{cap}}}{P_{\text{cap}}}\times 100$$

**Example**

A cargo of 700,000 barrels is sold at $52.00 per barrel using EU-based services while the applicable cap is $44.10.

$$\text{Excess}=(52.00-44.10)\times 700{,}000=5{,}530{,}000$$



$$\text{Premium}\ \%=\frac{7.90}{44.10}\times 100\approx 17.9\%$$

**Output interpretation:** the cargo is about $5.53 million above the cap value (17.9%). If the services were provided by a regulated operator relying on a price attestation, the attestation, the contract and any unbundled freight and insurance charges must be reviewed. Evasion techniques include inflating the freight or ancillary fees while understating the commodity price, so the analysis must examine the whole price build-up. The correct benchmark and measurement point (for example free-on-board basis) depend on the applicable regime's rules.

---

### Red Flag Indicators

| Category | Indicator |
| --- | --- |
| Customer and ownership | Newly formed company with no web presence or staff; shared address or director with many unrelated firms; ownership recently moved to relatives or nominees; beneficial owner unwilling to disclose |
| Screening | Name variants of listed persons; transliteration differences; use of aliases; listed person's relatives or associates in ownership chain |
| Payments | Payer unrelated to buyer; payments from jurisdictions with no trade link; round-number payments; sudden change in payment instructions or currency; payments routed through multiple banks |
| Trade | Buyer's business inconsistent with goods; vague or missing end-user; shipment to a hub with no local demand; HS code mismatch; unusual routing; high-priority or dual-use goods |
| Pricing | Invoice price far from market benchmark; premium or discount inconsistent with quality; unbundled freight and insurance charges that look inflated |
| Maritime | AIS gaps or loitering; STS transfers; frequent flag or name changes; vessel age and insurer inconsistent with cargo; vessel or manager listed or linked to listed parties |
| Behavior | Reluctance to provide documents; urgent requests to bypass controls; pressure to use particular intermediaries; client refuses contractual sanctions clauses |
| Virtual assets | Counterparty exchange linked to designated or high-risk operators; rapid chain-hopping; use of stablecoins issued or promoted by sanctioned platforms |

---

### Forensic Accounting and Analytics Techniques

#### Ownership Aggregation and Look-Through

Let $B$ be the set of blocked persons and $p_{i,E}$ the percentage of entity $E$ held by owner $i$. Under an aggregate rule in the style of the OFAC 50 Percent Rule:

$$O_E=\sum_{i\in B} p_{i,E}$$

Entity $E$ is added to $B$ if $O_E\ge 50$. Because a newly blocked entity can in turn block others, the calculation repeats until no new entity is added (a fixed point). This differs from simple proportional multiplication along a chain, and other regimes (EU, UK) apply their own ownership and control tests and calculation conventions, so the method must match the regime.

**Example**

Designated persons: B and D. Holdings (percent):

| Owner | Entity | Share |
| --- | --- | --- |
| B | Y | 60 |
| B | X | 30 |
| B | V | 30 |
| B | W | 20 |
| D | V | 25 |
| Y | X | 40 |

Pass 1: Y = 60 (blocked), V = 30 + 25 = 55 (blocked), X = 30, W = 20.

Pass 2: Y is now blocked, so its 40% in X counts, giving X = 30 + 40 = 70 (blocked).

Proportional multiplication would give X = 30 + 0.6 × 40 = 54, a different result. Under this aggregate approach, V is blocked despite neither B nor D holding 50% alone.

```python
from collections import defaultdict

holdings = {
    "B": {"Y": 60, "X": 30, "V": 30, "W": 20},
    "D": {"V": 25},
    "Y": {"X": 40},
}
designated = {"B", "D"}

def aggregate_blocked(holdings, designated, threshold=50):
    blocked = set(designated)
    pct = {}
    changed = True
    while changed:
        changed = False
        totals = defaultdict(float)
        for owner, stakes in holdings.items():
            if owner in blocked:
                for entity, p in stakes.items():
                    totals[entity] += p
        for entity, total in totals.items():
            pct[entity] = total
            if total >= threshold and entity not in blocked:
                blocked.add(entity)
                changed = True
    return blocked, pct

blocked, pct = aggregate_blocked(holdings, designated)
print(sorted(blocked))
print(dict(sorted(pct.items())))
```

**Output**

```plaintext
['B', 'D', 'V', 'X', 'Y']
{'V': 55.0, 'W': 20.0, 'X': 70.0, 'Y': 60.0}
```

The script implements one regime's aggregation logic for teaching purposes. Production systems must also handle control tests, missing data, circular holdings and regime-specific rules.

#### Mirror Trade and Diversion Analysis

Compare exports reported by supplier country $E$ to a hub $H$ with imports reported by $H$ from $E$:

$$D=\frac{|X-M|}{(X+M)/2}$$

Also measure the growth of controlled-goods exports to hubs relative to a pre-sanctions baseline:

$$g=\frac{X_t-X_0}{X_0}$$

**Example:** Reported exports of a controlled item category to a hub rise from $20 million in the baseline year to $180 million.

$$g=\frac{180-20}{20}=8.0\ (800\%)$$

If the hub's own reported consumption and domestic industry cannot justify the volume, and its re-exports of the same goods to the sanctioned market rise by a similar amount, diversion is a plausible explanation. [Inference: this pattern alone does not prove illicit activity. Re-export to non-sanctioned markets, stockpiling or reporting errors can also explain it.]

#### Vessel Behavior Analytics

Flag AIS gaps that exceed a threshold, especially near ports, STS hot spots or sanctioned jurisdictions. Combine with ownership history, flag changes, insurer data and cargo records.

```python
from datetime import datetime

pings = [
    "2026-03-01 00:00",
    "2026-03-01 03:00",
    "2026-03-01 06:00",
    "2026-03-02 06:00",
    "2026-03-02 09:00",
]
times = [datetime.strptime(p, "%Y-%m-%d %H:%M") for p in pings]
GAP_HOURS = 12

for prev, cur in zip(times, times[1:]):
    gap = (cur - prev).total_seconds() / 3600
    if gap >= GAP_HOURS:
        print(f"{prev:%Y-%m-%d %H:%M} -> {cur:%Y-%m-%d %H:%M}: {gap:.1f} h")
```

**Output**

```plaintext
2026-03-01 06:00 -> 2026-03-02 06:00: 24.0 h
```

A 24-hour gap is a prompt for review. Transponder gaps also occur for legitimate reasons (coverage, equipment faults), so the signal must be combined with other indicators. Real analytics use positional data, speed and heading continuity, and geofencing.

#### Composite Transaction Risk Scoring

A weighted score can prioritize trade finance alerts:

$$S=\sum_{i=1}^{n} w_i f_i,\qquad \sum_{i} w_i=1,\quad f_i\in\{0,1\}$$

**Example**

| Factor | Weight | Flag |
| --- | --- | --- |
| New entity | 0.20 | 1 |
| Hub jurisdiction | 0.15 | 1 |
| Controlled or high-priority goods | 0.25 | 1 |
| Third-party payer | 0.20 | 1 |
| Price anomaly | 0.10 | 0 |
| Vague end-user | 0.10 | 1 |

$$S=0.20+0.15+0.25+0.20+0+0.10=0.90$$

With an escalation threshold of 0.60, the transaction is escalated. Weights and thresholds must be calibrated and validated through model governance.

#### Screening Effectiveness

Name screening for evasion must handle transliteration, aliases and partial matches. A basic effectiveness measure is precision:

$$\text{Precision}=\frac{TP}{TP+FP}$$

If 1,200 alerts produce 18 true matches, precision is $18/1200=1.5\%$. Low precision is normal in screening, but it signals a need for tuning, secondary identifiers (dates of birth, registration numbers, addresses, vessel IMO numbers) and entity resolution. Records of dispositions should be retained.

#### Payment and Document Tracing

- Reconcile contract, invoice, bill of lading, customs declaration, insurance certificate and bank payment for each trade leg.
- Check payer and payee against contract parties.
- Compare declared goods and quantities with shipping data, port calls and customs records.
- Examine cover payments and intermediary bank messages for missing or altered party information.
- Trace funds from the end buyer through each intermediary to the final beneficiary.

#### Network and Entity-Resolution Analysis

Represent companies, directors, addresses, phone numbers, bank accounts, vessels and domains as nodes and relationships as edges. Look for:

- shared addresses, agents or email domains across newly formed companies;
- clusters that appear after a designation and replicate the old network's customers or routes;
- brokers with high betweenness centrality connecting otherwise separate groups.

#### Virtual Asset Tracing

Collect wallet addresses from records and open sources, cluster them with blockchain analytics, follow funds through bridges and mixers, identify exchange or over-the-counter off-ramps, and preserve evidence with transaction hashes, timestamps and methodology notes.

---

### Investigation Workflow

1. **Triage and scoping:** define the program, the legal exposure and the period under review.
2. **Preserve evidence:** secure records, email, payment messages and trade documents with chain of custody.
3. **Establish ownership and control:** obtain registries, shareholder records, nominee agreements and director histories.
4. **Map the flow of funds and goods:** reconcile documents against payments and shipping data.
5. **Test for prohibited elements:** designated parties, restricted goods, price levels, destinations and services.
6. **Assess intent and knowledge:** review communications, red flags ignored, overrides and incentives. Keep facts and inferences separate in reports.
7. **Report and remediate:** file required reports, consider voluntary disclosure, freeze or block as required, and strengthen controls.

---

### Compliance Controls

| Control area | Practice |
| --- | --- |
| Risk assessment | Enterprise-wide sanctions risk assessment covering customers, products, geographies, delivery channels and counterparties; refresh on major sanctions events |
| Ownership and control due diligence | Beneficial ownership verification, aggregate ownership calculation, control analysis, periodic refresh and trigger-based review |
| Screening | Customers, owners, directors, counterparties, vessels and payment messages; list update governance and documented tuning |
| Trade and maritime due diligence | End-use and end-user verification, goods classification, price benchmarking, vessel history, AIS review, insurance and ownership checks |
| Contract clauses | Sanctions warranties, no re-export clauses, audit and termination rights |
| Price cap attestations | Obtain, verify and retain attestations and supporting price information |
| Payments | Message integrity checks, rejection of stripped or incomplete messages, third-party payment review |
| Enabler oversight | Due diligence on agents, TCSPs, brokers and professional advisers |
| Governance and culture | Board oversight, escalation, protection for whistleblowers, incentives aligned with compliance |
| Reporting and disclosure | Blocking and rejection reports, suspicious activity reporting, voluntary self-disclosure where appropriate |
| Testing and training | Independent testing, scenario-based training, lessons-learned loops from enforcement cases |

Record-keeping periods vary by jurisdiction and regime, so confirm local requirements.

---

### Accounting, Audit and Reporting Implications

- **Blocked or frozen assets:** The asset typically stays on the holder's books but is restricted. Institutions must keep blocked-property records and report to the competent authority under local rules.
- **Provisions and contingencies:** Probable penalties, remediation costs and legal fees may require recognition under IAS 37 (or local GAAP equivalent); possible but not probable outcomes require contingent liability disclosure.
- **Impairment and expected credit losses:** Exposure to sanctioned counterparties or jurisdictions can trigger impairment testing under IAS 36 and IFRS 9 expected credit loss reassessment.
- **Loss of control and deconsolidation:** Sanctions or local restrictions may limit a parent's ability to direct a subsidiary's activities, which can prompt analysis under IFRS 10 (control).
- **Going concern and disclosure:** Sanctions exposure and supply or customer disruption can affect going concern assessments and risk disclosures.
- **Auditor responsibilities:** ISA 250 (Revised) addresses laws and regulations, and ISA 240 addresses fraud. Auditors respond to identified or suspected non-compliance and consider reporting obligations. They are not responsible for detecting all violations.
- **Forensic engagement quality:** Maintain evidence integrity, document assumptions, state limitations, and observe privilege and confidentiality constraints.

---

### Enforcement Illustrations (Public Record)

| Matter | Theme |
| --- | --- |
| Multi-billion-dollar resolutions with large international banks in the 2010s | Processing payments for sanctioned jurisdictions through opaque messaging and stripped information; for example, a French bank resolution in 2014 of roughly $8.9 billion |
| Technology and telecommunications export cases | Unauthorized exports and re-exports of controlled goods and false statements to authorities |
| Shipping, insurance and trading company designations and penalties | Facilitation of shadow fleet trade and price cap non-compliance |
| Enabler and professional services cases | Corporate service providers and advisers designated or prosecuted for structuring and concealment |

Verify all amounts, dates and legal characterizations in primary agency or court documents before citing them in formal work.

---

### Emerging Challenges and Trends

- **Shift toward enabling ecosystems:** authorities increasingly list vessel managers, traders, third-country banks, crypto operators and entire sectors in third countries, extending risk to counterparties of those enablers.
- **Physical enforcement at sea:** boardings, seizures and confiscation powers add legal and operational risk for vessel-linked transactions.
- **Dynamic and divergent measures:** automatic price cap adjustments and differences between US, EU and UK rules raise compliance complexity and arbitrage opportunities.
- **Crypto and stablecoin channels:** speed, pseudonymity and platform substitution after takedowns continue to challenge controls, although public ledgers can also help investigators.
- **Cross-program convergence:** the same front companies, vessels and exchange houses can serve several sanctioned states.
- **Fragmented data and de-risking:** over-broad de-risking pushes activity into less regulated channels, while data gaps in ownership registries weaken look-through.
- **Regulatory criminalization:** harmonized criminal offences for sanctions violations in the EU increase personal liability for staff and directors.

---

**Key Points**

- Sanctions evasion turns on who the parties are, what is traded, at what price and where it goes, not on whether the funds are criminal.
- Ownership and control obfuscation is the foundation of most evasion structures, so aggregate and control-based look-through is a core control.
- Trade, maritime and payment documents must be reconciled against each other; inconsistencies are the strongest signal.
- Quantitative techniques (mirror trade, price tests, AIS analytics, risk scoring) support, but do not replace, judgment, intelligence and legal analysis.
- Regimes diverge in thresholds, strict liability, control tests and penalties; applicable law must be confirmed for each case, and sanctions programs change frequently.

**Conclusion**

Sanctions evasion typologies combine the concealment techniques of money laundering with the legal specificity of designation, trade restriction and price controls. Effective detection depends on integrating ownership transparency, payment integrity, trade and maritime due diligence, and network analytics, supported by strong governance and evidence discipline. Forensic accountants must apply the correct regime's rules, quantify exposure, separate facts from inference, and prepare findings suitable for regulators, auditors and courts.

**Related Topics**

- Trade-based money laundering and mirror trade analytics
- Terrorist and proliferation financing
- Beneficial ownership transparency and shell company analysis
- Shadow fleet and maritime sanctions due diligence
- Virtual asset tracing and blockchain forensics
- Correspondent banking and payment message transparency
- Export controls and dual-use goods classification
- Sanctions screening design, fuzzy matching and model governance
- Professional enabler risk and TCSP regulation
- Voluntary self-disclosure and enforcement mitigation
- Accounting for sanctions exposure under IFRS