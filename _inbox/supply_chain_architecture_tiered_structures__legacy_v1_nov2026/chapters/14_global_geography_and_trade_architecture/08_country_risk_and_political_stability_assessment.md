## Country Risk and Political Stability Assessment


### Overview

**Country risk** is the probability and impact of losses arising from conditions specific to a country: political, economic, legal, regulatory, security, social, and environmental. **Political stability** is the part that concerns the continuity of government, the absence of violence and unrest, and the predictability of policy.

In a tiered supply chain, a Tier-0 buyer depends on Tier-1 assemblers, Tier-2 component makers, Tier-3 materials processors, and raw-material and energy producers. Each node sits in a jurisdiction. A coup, a sanctions designation, an export ban, or a currency crisis hits every supplier in that country at once, however well diversified the supplier list looks by company.

Country risk assessment turns jurisdiction-level conditions into decisions about:

- where to source and how much to concentrate,
- how much inventory and cash to hold,
- which contract and insurance protections to put in place,
- when to trigger contingency plans.

**Key Points**

- Country risk is multi-dimensional, so a single score hides which risk is driving it.
- Most published indices were built for other uses (sovereign credit, export credit, governance research), so they must be adapted before use for supply continuity.
- Exposure matters more than score: a high-risk country with a small, substitutable spend is a lesser problem than a moderate-risk country hosting a sole-source Tier-2 supplier.
- Indices are lagging and coarse, so leading indicators (event data, market signals) and subnational analysis are needed.

---

### Risk Taxonomy

| Risk type | Definition | Supply chain effect |
| --- | --- | --- |
| **Political violence** | War, civil unrest, insurgency, terrorism, coups | Plant shutdowns, port and road closures, staff safety |
| **Expropriation and resource nationalism** | Seizure, forced renegotiation, export bans or quotas, local-content mandates | Loss of assets or supply, price shocks |
| **Policy and regulatory volatility** | Sudden tariffs, licensing changes, tax changes, environmental rules | Cost shocks, compliance gaps |
| **Sanctions and trade controls** | Sanctions, export controls, entity lists, forced-labor import bans | Supplier becomes unusable, shipment seizure, legal liability |
| **Transfer and convertibility** | Capital controls, FX shortages, delayed remittances | Inability to pay or repatriate, supplier distress |
| **Sovereign and macro-financial** | Default, devaluation, inflation, banking stress | Supplier insolvency, price instability |
| **Legal and contract enforcement** | Weak courts, corruption, arbitrary enforcement | Contract disputes, IP loss |
| **Operational and infrastructure** | Power, ports, roads, customs efficiency | Lead-time variability |
| **Social, labor, and ESG** | Strikes, forced labor, safety failures | Stoppages, reputational and legal exposure |
| **Climate and natural hazard** | Floods, droughts, earthquakes, storms | Physical outages (assess jointly, though scored separately) |
| **Cyber and information** | State-linked cyber activity, data localization | Outages, data access restrictions |

---

### Political Stability: Structural Drivers and Triggers

**Structural drivers (slow-moving)**

- Regime type and institutional strength, including succession mechanisms
- Elite cohesion and factionalism
- Ethnic, religious, or regional grievances
- Economic inequality, youth unemployment, and demographic pressure
- State capacity: security forces, public services, tax collection
- Dependence on a narrow revenue base (commodity rents)
- External pressures: neighbors, foreign intervention, refugee flows

**Triggers (fast-moving)**

- Elections and disputed results, constitutional changes, term-limit changes
- Fuel or food price shocks, subsidy removal
- Currency collapse, bank runs
- Leader health or death, succession disputes
- Mass protests, general strikes
- Military mutiny or coup
- Border incidents, sanctions announcements

Structural drivers set the baseline probability of instability. Triggers determine timing. Assessment frameworks need both a baseline score and an event-monitoring layer.

---

### Data Sources and Indices

| Source | What it measures | Scale and structure | Main caveats |
| --- | --- | --- | --- |
| **World Bank Worldwide Governance Indicators (WGI)** | Six governance dimensions: Voice and Accountability, Political Stability and Absence of Violence/Terrorism, Government Effectiveness, Regulatory Quality, Rule of Law, Control of Corruption | Aggregates of many underlying perception-based sources, reported as estimates (roughly -2.5 to +2.5) and percentile ranks, with margins of error | Perception-based and lagged (annual update, data through the prior year); source-data revisions can change earlier years; not used by the World Bank to allocate resources |
| **Fragile States Index (Fund for Peace)** | State vulnerability to conflict and collapse | 12 indicators in four clusters (cohesion, economic, political, social), each scored 0–10, total 0–120, higher is more fragile; coverage about 176 countries | Mixes quantitative data and content analysis; band labels vary by edition |
| **OECD Country Risk Classification** | Country credit risk for officially supported export credits | Categories 0 to 7 (7 highest risk); high-income OECD and euro area countries are not classified on the scale; built from a quantitative model (CRAM) plus expert assessment of political and other factors | Reviewed by an expert group several times a year and at least once a year per country; measures payment risk, not operational continuity |
| **Coface country risk** | Country and business-environment risk for trade credit | Ratings from A1 (very low) to E (extreme), about 160 countries; combines an econometric model with regional economist judgment | Insurer's view of corporate payment risk, not supplier disruption |
| **PRS Group ICRG** | Political, financial, and economic risk | Political component out of 100, financial and economic out of 50 each; composite is $0.5\,(P+F+E)$ on a 0–100 scale (documented structure; versions may vary) | Subscription data; expert-scored |
| **EIU Country Risk Service** | Sovereign, currency, banking, political, and structural risk | Category scores and an overall rating | Subscription data; model details partly proprietary |
| **Sovereign credit ratings (S&P, Moody's, Fitch)** | Likelihood of sovereign default | Letter scales | Not designed for supply continuity |
| **Global Peace Index, V-Dem, Freedom House** | Peacefulness, democracy quality, political rights | Composite indices | Conceptual differences; democracy is not the same as stability |
| **Transparency International CPI** | Perceived public-sector corruption | 0–100 (higher is cleaner) | Perception-based |
| **ACLED, UCDP, GDELT** | Event-level political violence, protests, conflict, news events | Geo-referenced event data, updated frequently | Coding and reporting biases; volume does not equal severity |
| **World Bank Logistics Performance Index, ND-GAIN** | Logistics quality; climate vulnerability and readiness | Index scores | Infrequent updates |
| **Market signals** | Sovereign CDS and bond spreads, FX volatility, parallel-market FX premium | Continuous | Thinly traded markets are noisy; absent for many countries |

Use a **blend**: slow structural indices for the baseline, event data and market signals for early warning, and expert judgment for context.

---

### Building a Country Risk Scorecard

**Step 1. Define dimensions and indicators.** Typical dimensions are political stability, governance and rule of law, macro-financial and FX, trade policy and sanctions, operational and logistics, social and ESG, and climate. Choose indicators from the sources above.

**Step 2. Normalize.** Convert every indicator to a common 0–100 risk scale with higher meaning riskier. Min–max normalization for indicator $d$ in country $c$:

$$x'_{c,d}=\frac{x_{c,d}-\min_d}{\max_d-\min_d}\times 100$$

Flip the direction for indicators where higher is better, for example $x'_{c,d}=100-x'_{c,d}$ for governance quality scores.

**Step 3. Weight and aggregate.** A compensatory weighted sum:

$$S_c=\sum_{d}w_d\,x'_{c,d},\qquad \sum_d w_d=1$$

Weights should reflect the firm's own loss drivers (for example, sanctions weight higher for a firm shipping dual-use goods) rather than a generic default.

**Step 4. Apply non-compensatory (knockout) rules.** A weighted average lets a low score on one dimension offset a catastrophic score on another. Add overrides such as:

- sanctions or trade-control score above a threshold, or entity on a prohibited list: block regardless of composite;
- political violence score above a threshold: require executive approval and a contingency plan.

A weakest-link alternative is the weighted geometric mean, which penalizes extreme values more than the arithmetic mean.

**Step 5. Add trend and uncertainty.** Record the direction of change (improving, stable, deteriorating) and a confidence level. A score of 50 with a rapidly worsening trend deserves a different response than a stable 50.

**Step 6. Validate and backtest.** Compare scores against past disruptions (coups, sanctions, export bans) in the firm's own history. Rank-order accuracy matters more than the absolute value, because most indices are not calibrated probabilities [Inference: calibration to actual loss probabilities usually requires proprietary loss data].

**Step 7. Refresh on a schedule.** Quarterly for baseline scores; event-driven updates between cycles.

---

### Example: Scorecard with Tier-Weighted Exposure

**Example**

The countries below are hypothetical placeholders. The script computes composite scores, applies knockout rules, and compares a simple spend-weighted portfolio score with one adjusted for tier criticality and sole-source status.

```python
WEIGHTS = {"political": 0.25, "governance": 0.20, "economic": 0.20,
           "trade": 0.15, "operational": 0.10, "climate": 0.10}

COUNTRIES = {  # risk scores, 0-100, higher = riskier (illustrative)
    "A": {"political": 20, "governance": 25, "economic": 30, "trade": 15, "operational": 20, "climate": 30},
    "B": {"political": 55, "governance": 50, "economic": 60, "trade": 40, "operational": 45, "climate": 50},
    "C": {"political": 80, "governance": 70, "economic": 75, "trade": 85, "operational": 60, "climate": 40},
    "D": {"political": 35, "governance": 40, "economic": 45, "trade": 30, "operational": 50, "climate": 70},
}

TIER_FACTOR = {1: 1.0, 2: 1.25, 3: 1.5}  # less visibility and more criticality upstream
SOLE_SOURCE_MULT = 1.25

SUPPLIERS = [  # (tier, country, spend_usd_m, sole_source)
    (1, "A", 40, False),
    (1, "B", 25, False),
    (2, "C", 10, True),
    (2, "D", 15, False),
    (3, "B", 10, True),
]

def composite(s):
    return sum(WEIGHTS[d] * s[d] for d in WEIGHTS)

def knockout(s):
    return s["trade"] >= 80 or s["political"] >= 75

scores = {c: composite(s) for c, s in COUNTRIES.items()}
for c, v in scores.items():
    print(c, round(v, 2), "KNOCKOUT" if knockout(COUNTRIES[c]) else "ok")

total_spend = sum(sp for _, _, sp, _ in SUPPLIERS)
spend_weighted = sum(sp * scores[c] for _, c, sp, _ in SUPPLIERS) / total_spend

def weight(tier, spend, sole):
    return spend * TIER_FACTOR[tier] * (SOLE_SOURCE_MULT if sole else 1.0)

W = [weight(t, sp, so) for t, _, sp, so in SUPPLIERS]
adjusted = sum(w * scores[c] for w, (_, c, _, _) in zip(W, SUPPLIERS)) / sum(W)
ko_share = sum(w for w, (_, c, _, _) in zip(W, SUPPLIERS) if knockout(COUNTRIES[c])) / sum(W)

print("Spend-weighted score:", round(spend_weighted, 2))
print("Tier/sole-source adjusted score:", round(adjusted, 2))
print("Adjusted exposure in knockout countries: {:.1f}%".format(ko_share * 100))
```

**Output**

```text
A 23.25 ok
B 51.25 ok
C 71.75 KNOCKOUT
D 42.25 ok
Spend-weighted score: 40.75
Tier/sole-source adjusted score: 43.05
Adjusted exposure in knockout countries: 13.2%
```

**Interpretation.** Country C holds 10% of spend but 13.2% of adjusted exposure because it hosts a sole-source Tier-2 supplier, and it is blocked by the knockout rule. Spend alone understates the risk. Weights and factors here are assumptions chosen for illustration and should be calibrated to the organization's own data.

---

### Linking Country Risk to Tiered Supply Chain Exposure

| Tier | Typical risk concentration | Visibility |
| --- | --- | --- |
| **Tier-0 (OEM, retailer)** | Market-side risks: demand, regulation, sanctions on end markets | High |
| **Tier-1 (assemblers)** | Labor, logistics, tariffs, local policy | Medium to high |
| **Tier-2 (component makers)** | Sole-source parts, export controls, concentrated geographic clusters | Low to medium |
| **Tier-3 (materials and processing)** | Resource nationalism, export quotas, energy dependence, forced-labor and conflict-mineral exposure | Often very low |
| **Raw materials and energy** | Political violence, expropriation, sovereign instability | Mostly price signals |

**Scaling exposure.** A firm-level portfolio score weights each node by its criticality:

$$PR=\frac{\sum_{i}\omega_i\,\kappa_{t(i)}\,S_{c(i)}}{\sum_{i}\omega_i\,\kappa_{t(i)}}$$

where $\omega_i$ is spend or volume (with sole-source multipliers), $\kappa_t$ is a tier criticality factor, and $S_c$ is the country composite.

**Time-to-survive versus time-to-recover.** The impact of a disruption depends on how long the firm can operate without a node (time-to-survive, TTS: inventory cover plus alternate supply ramp) versus how long the node will be unavailable (time-to-recover, TTR). The loss is approximately:

$$\text{Loss}\approx m\times\max(0,\ TTR-TTS)$$

where $m$ is daily margin at risk. With $m=\$200{,}000$, $TTR=45$ days, and $TTS=28$ days, the gap is 17 days and the loss is about $3.4 million. This framing links country scores to inventory and dual-sourcing decisions.

**Correlation across countries.** Dual sourcing helps only if the two countries' risks are not strongly correlated. Neighbors that share a border dispute, a sanctions regime, a regional currency crisis, or a common port (see the next paragraph) fail together. Compare countries by shared drivers, not only by separate scores.

**Interaction with logistics chokepoints.** A maritime chokepoint is a narrow passage, such as Hormuz or Malacca, through which a large share of seaborne trade must pass. A supplier country with a low risk score can still be exposed if its exports depend on a single chokepoint or port. Combine country scores with route and port analysis.

---

### Subnational and Site-Level Assessment

A national score hides local variation. Large countries often contain provinces with very different security, labor, and infrastructure conditions.

- Map each supplier site, port, and logistics corridor to its province or city.
- Overlay event data (for example ACLED events within a radius of each site), flood and seismic hazard layers, and regional labor-dispute history.
- Assess the **port and customs gateway** used by each supplier, not only the supplier's address.
- Track site-specific enablers: single power substation, single access road, or a single cluster of sub-suppliers.

---

### Early Warning and Leading Indicators

| Signal | Source | Example trigger |
| --- | --- | --- |
| Protest and violence event counts | ACLED, GDELT | Sustained increase over a rolling window near key sites |
| Election and succession calendar | Official calendars, analyst notes | Disputed election, term-limit change |
| FX and capital controls | Central bank notices, parallel-market premium | Widening gap between official and parallel rates |
| Sovereign spread and CDS | Market data | Sharp widening versus peers |
| Sanctions and trade control actions | OFAC, EU, UN, national export-control lists | New designation of a sector or entity |
| Fuel, food, and power shortages | Local media, utility notices | Rationing, subsidy removal |
| Security force behavior | News, travel advisories | Troop deployments, curfews, internet shutdowns |
| Supplier behavior | Supplier audits, payment terms, order patterns | Requests for advance payment, delayed shipments |

Escalation thresholds should be defined in advance (watch, prepare, act) and tied to named owners and playbooks.

---

### Scenarios and Impact Pathways

| Scenario | Transmission | Supply chain effect | Typical response |
| --- | --- | --- | --- |
| **Coup or regime collapse** | Border closures, curfews, banking freeze | Sudden stoppage, payment failure | Activate alternate sources; evacuation and staff safety |
| **Sanctions designation** | Banks and carriers withdraw; goods seized | Supplier unusable within days | Screening, exit playbook, legal review |
| **Export ban or quota on a raw material** | Supply cut at Tier-3 | Price spikes, shortages (examples reported for nickel, cobalt, and critical minerals; verify current status) | Strategic stock, alternate origins, recycling |
| **Currency crisis** | Import costs jump; suppliers cannot buy inputs | Supplier distress, price renegotiation | FX hedging, prepayment limits, local-currency contracts |
| **Disputed election or mass unrest** | Strikes, road blocks, port delays | Lead-time variability | Buffer stock, route alternatives |
| **Expropriation or forced renegotiation** | Asset seizure or contract changes | Loss of control of supply | Political risk insurance, investment treaty protection |
| **Interstate conflict** | Airspace and sea closures, sanctions | Network-wide rerouting | Scenario plans, regional diversification |

---

### Mitigation and Risk Transfer

| Lever | Mechanism | Trade-off |
| --- | --- | --- |
| **Geographic diversification** | Dual or multi-source across uncorrelated countries | Qualification time, higher cost |
| **Inventory and capacity buffers** | Raise TTS for critical nodes | Working capital |
| **Nearshoring and friend-shoring** | Shift to politically aligned or closer jurisdictions | Cost, capability gaps |
| **Political risk insurance** | Covers expropriation, currency inconvertibility and transfer restriction, political violence, breach of contract (MIGA, export credit agencies, private markets) | Premium; exclusions and waiting periods |
| **Trade credit insurance and letters of credit** | Reduce payment risk | Cost, coverage limits |
| **Contract design** | Sanctions and change-in-law clauses, force majeure definitions, governing law and arbitration seat, step-in rights, tooling and IP escrow | Negotiation leverage |
| **Financial hedging** | FX forwards, local-currency invoicing | Basis risk, cost |
| **Supplier development** | Financing, audits, backup sub-suppliers | Management effort |
| **Investment treaty protection** | Structure investments to benefit from bilateral investment treaties | Legal complexity; check validity before relying on it |

---

### Compliance, Sanctions, and Due Diligence

Country risk assessment overlaps with legal compliance:

- **Sanctions and export controls:** screen suppliers, owners, and ports against OFAC, EU, UN, and national lists; monitor changes continuously.
- **Forced-labor import restrictions and due diligence laws:** examples include the US Uyghur Forced Labor Prevention Act, German and EU supply chain due diligence regimes, and the EU forced-labour regulation. Scope and application dates have been changing, so verify current status with counsel.
- **Conflict minerals rules:** apply to tin, tantalum, tungsten, and gold supply chains.
- **Anti-corruption laws:** FCPA, UK Bribery Act; higher exposure in jurisdictions with weak control of corruption.
- **Financial crime lists:** FATF high-risk and monitored jurisdictions affect banking and payments.

This is general information, not legal advice.

---

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<rect width="760" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Country Risk Assessment Pipeline (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<rect x="20" y="70" width="125" height="90" rx="6" fill="#e8f1fb" stroke="#1f5fa8" />
<text x="82" y="100" font-weight="bold">1. Inputs</text>
<text x="82" y="120">Indices, event data,</text>
<text x="82" y="136">market signals</text>
<rect x="165" y="70" width="125" height="90" rx="6" fill="#e8f1fb" stroke="#1f5fa8" />
<text x="227" y="100" font-weight="bold">2. Normalize</text>
<text x="227" y="120">Common 0-100</text>
<text x="227" y="136">risk scale</text>
<rect x="310" y="70" width="125" height="90" rx="6" fill="#e8f1fb" stroke="#1f5fa8" />
<text x="372" y="100" font-weight="bold">3. Aggregate</text>
<text x="372" y="120">Weights and</text>
<text x="372" y="136">knockout rules</text>
<rect x="455" y="70" width="125" height="90" rx="6" fill="#fdf2e9" stroke="#e67e22" />
<text x="517" y="100" font-weight="bold">4. Overlay</text>
<text x="517" y="120">Spend, tier, sole</text>
<text x="517" y="136">source, lead time</text>
<rect x="600" y="70" width="140" height="90" rx="6" fill="#fdedec" stroke="#c0392b" />
<text x="670" y="100" font-weight="bold">5. Act</text>
<text x="670" y="120">Triggers, playbooks,</text>
<text x="670" y="136">risk transfer</text>
</g>
<line x1="145" y1="115" x2="163" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="115" x2="308" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="435" y1="115" x2="453" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="115" x2="598" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="200" width="720" height="60" rx="6" fill="#f4f4f4" stroke="#999999" stroke-dasharray="6,4" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="380" y="224" font-weight="bold">Continuous loop: event monitoring, subnational mapping, trend and confidence updates</text>
<text x="380" y="244">Feedback from incidents and backtests recalibrates weights, thresholds, and tier factors</text>
</g>
<line x1="670" y1="160" x2="670" y2="198" stroke="#999999" stroke-width="2" stroke-dasharray="4,3" />
<line x1="82" y1="198" x2="82" y2="160" stroke="#999999" stroke-width="2" stroke-dasharray="4,3" />
</svg>

The escalation workflow from signal to action can be sketched as:

```mermaid
flowchart TD
    A["Signals: event data, market moves, policy notices"] --> B["Update country and site scores"]
    B --> C{"Knockout rule triggered?"}
    C -->|"Yes"| D["Block new orders; legal and executive review"]
    C -->|"No"| E{"Score or trend crosses threshold?"}
    E -->|"Watch"| F["Increase monitoring; verify buffers"]
    E -->|"Prepare"| G["Pre-position inventory; qualify alternates"]
    E -->|"Act"| H["Activate playbook: reroute, reallocate, notify"]
    D --> I["Post-event review"]
    F --> I
    G --> I
    H --> I
    I --> J["Recalibrate weights, thresholds, tier factors"]
    J --> B
```

---

### Limitations and Common Pitfalls

- **Perception and lag:** governance indices are built largely from perception data and annual updates, so they lag fast-moving events.
- **Wrong tool for the question:** sovereign ratings and export-credit categories measure payment risk, not whether a plant will keep operating.
- **Aggregation hides drivers:** a single composite conceals which dimension is deteriorating.
- **Compensability:** weighted averages can mask a deadly sub-score, so combine with knockout rules.
- **Ranking is not probability:** scores order countries but are rarely calibrated probabilities of loss.
- **National averages miss local risk:** use subnational and site-level data.
- **Correlated indices:** many indices share the same underlying sources, so agreement among them is weaker evidence than it looks.
- **Ignoring upstream tiers:** Tier-2 and Tier-3 jurisdictions often escape mapping.
- **Stale scorecards:** a quarterly refresh with no event-driven updates misses fast crises.
- **Political bias:** analysts should separate risk from ideology. Stability and democracy are different concepts, and both stable authoritarian and unstable democratic regimes pose distinct risks.

---

### Environment Snapshot (as of November 2026)

The conditions below come from secondary reporting and change quickly. Verify against primary sources before use.

- **Rating activity:** Coface's February 2026 handbook reported seven country rating changes (six upgrades) across 160 countries. Later in 2026, trade press reported it cutting its global growth forecast and downgrading several countries, citing supply chain disruption and high energy prices.
- **Political risk level:** an October 2025 Coface release was reported to put its global political risk index at a record high, above its pandemic-era level.
- **OECD classifications:** updates are published several times a year, and individual changes continue through 2026 (for example, a reported upgrade of Guyana in October 2026).
- **WGI:** the World Bank's 2024 update added a new source (the World Bank Enterprise Surveys), covered 1996–2023, and revised past data. A secondary source notes that the 2025 edition introduced methodological updates. Use the latest release and avoid comparing across releases without checking revisions.
- **Energy and security shocks:** the 2026 Middle East conflict and its effect on shipping and energy markets show how country-level conflict spills into regional and global exposure.

---

**Conclusion**

Country risk assessment is a decision tool, not a ranking exercise. A robust approach combines multiple indices for the baseline, event and market data for early warning, subnational mapping for site-level detail, and exposure weighting across tiers. It adds knockout rules for sanctions and extreme political risk, and it links scores to time-to-survive and recovery plans. The score matters less than the operational response it triggers.

**Sources**

- [World Bank: WGI 2024 update, changes in underlying source data](https://www.worldbank.org/content/dam/sites/govindicators/doc/wgisourcedatarevisions.pdf)
- [World Bank Data Catalog: Worldwide Governance Indicators](https://datacatalog.worldbank.org/search/dataset/0038026)
- [Fund for Peace: Fragile States Index 2024 report](https://fragilestatesindex.org/wp-content/uploads/2025/02/FSI-2024-Report-A-World-Adrift.pdf)
- [OECD: Country Risk Classification](https://www.oecd.org/en/topics/country-risk-classification.html)
- [German export credit guarantees: country categories](https://www.exportkreditgarantien.de/en/solutions/costs/country-risk-categories.html)
- [Guyana Chronicle (via Brazil Energy Insight): OECD risk-rating upgrade](https://brazilenergyinsight.com/2026/10/20/guyana-secures-major-oecd-risk-rating-upgrade-paving-way-for-cheaper-international-financing/)
- [Express TV: Coface 2026 global growth and rating changes](https://en.expresstv.ma/2026/02/coppas-global-growth-slowdown-to-2-6-by-2026-amidst-rising-risks)
- [Morocco World News: Coface October 2025 Risk Review](https://www.moroccoworldnews.com/2025/10/263969/coface-maintains-moroccos-b-rating-confirms-controlled-risk-level/)
- [Poland Insight: Coface rating methodology note](https://polandinsight.com/polands-economic-momentum-recognized-coface-upgrades-country-risk-rating-to-a3-17429/)

**Related Topics**

- Sanctions, export controls, and trade compliance screening
- Political risk insurance and trade credit instruments
- Supplier risk scoring and Tier-N visibility mapping
- Subnational hazard and event-data analytics
- Supplier concentration, dual-sourcing, and correlation analysis
- Resource nationalism and critical minerals export policy
- Scenario planning, stress testing, and business continuity playbooks
- Maritime chokepoints and logistics corridor risk