## TCFD Recommendations and TNFD Framework


### Overview and Purpose

The **Task Force on Climate-related Financial Disclosures (TCFD)** and the **Taskforce on Nature-related Financial Disclosures (TNFD)** are two market-led disclosure frameworks. Both help organisations report how environmental conditions affect financial performance and how the organisation affects the environment.

- **TCFD** (established 2015 by the Financial Stability Board, final recommendations June 2017) covers *climate change*.
- **TNFD** (launched 2021, final v1.0 recommendations September 2023) covers *nature*: biodiversity, ecosystems, water, land and ocean use, and the services they provide.

Both are voluntary, decision-useful frameworks aimed at investors, lenders and insurers. Both are built on the same four-pillar structure, which later became the architecture of the ISSB (International Sustainability Standards Board) standards, **IFRS S1** (general sustainability-related disclosures) and **IFRS S2** (climate-related disclosures).

**Key Points**

- TCFD has 4 pillars and 11 recommended disclosures. TNFD has 4 pillars and 14 recommended disclosures, 11 of them adapted from TCFD.
- TCFD focuses on *financial materiality* for climate. TNFD adds *dependencies and impacts* on nature and requires a *location-based* view.
- The TCFD was disbanded in October 2023 after its final status report. The IFRS Foundation took over monitoring of company progress, and its content now lives inside IFRS S2.
- TNFD will finish its current technical work by Q3 2026 and pause further technical guidance, while the ISSB aims to release an Exposure Draft on nature-related disclosures by CBD COP17 in October 2026. [bdo](https://www.bdo.global/en-gb/news/ifrs-news/issb-to-advance-nature-related-disclosure-standards-using-tnfd-framework)
- Regulatory status changes quickly and varies by jurisdiction. Verify current requirements before relying on any statement below.

### Evolution and Convergence

```mermaid
flowchart LR
    FSB["FSB creates TCFD<br/>2015"] --> TCFDF["TCFD final report<br/>June 2017<br/>11 disclosures"]
    TCFDF --> TCFDU["TCFD 2021 update<br/>metrics and transition plans"]
    TCFDU --> S2["IFRS S1 and S2<br/>June 2023"]
    TCFDF --> TNFDL["TNFD launched<br/>2021"]
    TNFDL --> TNFD1["TNFD v1.0<br/>Sept 2023<br/>14 disclosures"]
    TCFDU --> DIS["TCFD disbanded<br/>Oct 2023"]
    DIS --> S2
    TNFD1 --> ISSBN["ISSB nature project<br/>2025 to 2026"]
    S2 --> ISSBN
    ISSBN --> ED["Exposure Draft<br/>targeted Oct 2026"]
```

### Part 1: TCFD Recommendations

#### Core Concepts

The TCFD organised climate-related financial risk into two categories plus opportunities.

| Category | Sub-type | Examples |
| --- | --- | --- |
| **Transition risk** | Policy and legal | Carbon pricing, emissions caps, litigation |
|  | Technology | Substitution by lower-emission products, failed R&D bets |
|  | Market | Shifting customer preferences, commodity price changes |
|  | Reputation | Stakeholder concern, sector stigmatisation |
| **Physical risk** | Acute | Cyclones, floods, wildfires |
|  | Chronic | Sea-level rise, sustained heat, water stress |
| **Opportunities** | Resource efficiency, energy source, products and services, markets, resilience | Efficient buildings, renewables, low-carbon products |

Climate risks flow into financial statements through three channels: the *income statement* (revenue, costs), the *cash flow statement* (capex, financing) and the *balance sheet* (asset values, liabilities).

#### The 11 Recommended Disclosures

| Pillar | Ref. | Disclosure |
| --- | --- | --- |
| **Governance** | a | Board oversight of climate-related risks and opportunities |
|  | b | Management's role in assessing and managing them |
| **Strategy** | a | Risks and opportunities identified over the short, medium and long term |
|  | b | Impact on business, strategy and financial planning |
|  | c | Resilience of strategy under different scenarios, including a 2°C or lower scenario |
| **Risk Management** | a | Processes for identifying and assessing climate-related risks |
|  | b | Processes for managing them |
|  | c | Integration into overall risk management |
| **Metrics and Targets** | a | Metrics used to assess risks and opportunities |
|  | b | Scope 1, Scope 2 and, if appropriate, Scope 3 GHG emissions |
|  | c | Targets and performance against targets |

#### 2021 Guidance Update: Cross-Industry Metric Categories

The 2021 guidance added seven cross-industry metric categories: **GHG emissions**, **transition risks**, **physical risks**, **climate-related opportunities**, **capital deployment**, **internal carbon prices** and **remuneration**. It also introduced guidance on *transition plans* and portfolio-alignment metrics for financial institutions.

Common quantitative metrics include the following.

**Weighted Average Carbon Intensity (WACI)**, used by asset owners and managers:

$$WACI = \sum_{i=1}^{n} w_i \cdot \frac{E_i}{R_i}$$

Here $w_i$ is the portfolio weight of holding $i$, $E_i$ is its Scope 1+2 emissions (tCO₂e) and $R_i$ is its revenue (USD million).

**Financed emissions** (PCAF-style attribution):

$$FE = \sum_{i=1}^{n} \frac{O_i}{EV_i} \cdot E_i$$

Here $O_i$ is the outstanding investment or loan and $EV_i$ is the enterprise value including cash of the counterparty.

**Carbon-price-adjusted investment appraisal**, using an internal carbon price $P_c(t)$ and emissions quantity $Q_t$:

$$NPV_{adj} = \sum_{t=0}^{T} \frac{CF_t - P_c(t) \cdot Q_t}{(1+r)^t}$$

**Scenario-weighted expected loss**, over scenarios $s$ with probability or weight $p_s$:

$$EL = \sum_{s} p_s \cdot (V_0 - V_s)$$

Here $V_0$ is the baseline value and $V_s$ is the value under scenario $s$. Scenario weights are often judgemental rather than statistically derived. Many practitioners show scenarios as *exploratory ranges* rather than probability-weighted averages.

#### Scenario Analysis

TCFD Strategy (c) asks for resilience testing across multiple plausible futures. Commonly used scenario sets include:

- **NGFS** (Network for Greening the Financial System) scenarios, such as Net Zero 2050, Delayed Transition and Current Policies.
- **IEA** (International Energy Agency) scenarios, such as Net Zero Emissions by 2050 and Stated Policies.
- **IPCC** pathways (SSP-RCP combinations) for physical risk.

A typical process is to define the scope and time horizons, select scenarios, map drivers to the business, quantify impacts, and then identify and document management responses.

#### Metrics Example

**Example**

```python
# Illustrative WACI calculation (values are hypothetical)
holdings = [
    # (market_value_musd, scope12_tco2e, revenue_musd)
    (50, 200_000, 1_000),
    (30,  50_000,   500),
    (20,  10_000, 2_000),
]

total_value = sum(h[0] for h in holdings)
waci = sum((v / total_value) * (e / r) for v, e, r in holdings)
print(f"WACI = {waci:.1f} tCO2e per USD million revenue")
```

**Output**



```
WACI = 131.0 tCO2e per USD million revenue
```

#### Adoption and Regulatory Status

- **UK**: climate-related financial disclosure is mandatory for large companies and LLPs under Companies Act regulations, and for premium-listed issuers on a comply-or-explain basis.
- **New Zealand, Hong Kong, Singapore, Japan, Switzerland, Brazil and others**: have mandated TCFD-aligned or ISSB-aligned climate reporting to varying extents.
- **EU**: the CSRD (Corporate Sustainability Reporting Directive) and ESRS E1 incorporate TCFD concepts. The ESRS (European Sustainability Reporting Standards) have been subject to simplification proposals.
- **US**: the SEC climate rule and state-level laws (for example, California climate disclosure statutes) have faced litigation and shifting status. [Unverified] for the current position, so check primary sources.

#### TCFD to IFRS S2 Mapping

IFRS S2 (effective for annual periods beginning on or after 1 January 2024, subject to local adoption) fully incorporates the four TCFD pillars and adds requirements.

| Topic | TCFD | IFRS S2 |
| --- | --- | --- |
| Structure | 4 pillars, 11 disclosures | Same 4 pillars, with detailed requirements |
| GHG emissions | Scope 1, 2 and, if appropriate, 3 | Scope 1, 2 and 3 required, per the GHG Protocol, with transitional reliefs |
| Industry metrics | Recommended in supplemental guidance | Required, informed by SASB industry standards |
| Financial effects | Qualitative or quantitative | Current and anticipated effects, with proportionality relief |
| Resilience | Scenario analysis | Climate-related scenario analysis scaled to the entity's circumstances |
| Status | Voluntary, framework disbanded | Standard, applied where jurisdictions adopt it |

### Part 2: TNFD Framework

#### Why Nature Needs Its Own Framework

Nature loss differs from climate change in ways that change how disclosure must work.

- **Location-specific**: a litre of water or a hectare of forest matters differently depending on the local ecosystem.
- **No single unit**: there is no equivalent of tCO₂e, so multiple metrics are needed.
- **Two-way relationship**: organisations *depend* on ecosystem services (for example pollination, water supply) and *impact* nature through drivers of loss.
- **Systemic risk**: tipping points and ecosystem collapse can cascade across sectors.

#### Key Definitions

| Term | Meaning |
| --- | --- |
| **Nature** | The natural world, with its diversity of living organisms, ecosystems and abiotic components |
| **Realms** | Land, ocean, freshwater and atmosphere |
| **Dependencies** | Reliance on ecosystem services and natural assets for business operations |
| **Impacts** | Changes in the state of nature caused by an organisation's activities |
| **Priority locations** | Locations that are *material* (significant risks, opportunities, dependencies or impacts) **or** *sensitive* (high biodiversity importance, high ecosystem integrity or rapidly declining integrity, high physical water risk, or important to Indigenous Peoples, Local Communities and stakeholders) |
| **Ecosystem services** | Benefits nature provides: provisioning, regulating, cultural, supporting |

The five **direct drivers of nature loss**, from the IPBES (Intergovernmental Science-Policy Platform on Biodiversity and Ecosystem Services) framework, are land/freshwater/sea-use change, direct resource exploitation, climate change, pollution and invasive alien species.

**Nature-related risks** fall into three types: *physical* (acute, chronic), *transition* (policy and legal, market, technology, reputational) and *systemic* (ecosystem collapse, aggregated risk, contagion). **Opportunities** include resource efficiency, markets, products and services, capital flow and financing, reputational capital, and ecosystem protection and restoration.

#### The Six General Requirements

TNFD applies a common set of cross-cutting requirements to all disclosures:

1. **Application of materiality**: aligned with the ISSB's financial-materiality lens, with an option to disclose impact materiality.
2. **Scope of disclosures**: covering direct operations and upstream and downstream value chain.
3. **Location of nature-related issues**: disclosing geographic locations where possible.
4. **Integration with other sustainability-related disclosures**: for example climate.
5. **Time horizons**: short, medium and long term.
6. **Engagement with Indigenous Peoples, Local Communities and affected stakeholders.**

#### The 14 Recommended Disclosures

| Pillar | Ref. | Disclosure |
| --- | --- | --- |
| **Governance** | A | Board oversight of nature-related dependencies, impacts, risks and opportunities |
|  | B | Management's role in assessing and managing them |
|  | C | Human rights policies and engagement activities, and board/management oversight of stakeholder engagement |
| **Strategy** | A | Nature-related dependencies, impacts, risks and opportunities identified over the short, medium and long term |
|  | B | Effect on business model, value chain, strategy, financial planning and transition plans |
|  | C | Resilience of strategy under different scenarios |
|  | D | Locations of assets and activities in priority locations |
| **Risk and Impact Management** | A(i) | Processes for identifying, assessing and prioritising issues in direct operations |
|  | A(ii) | The same processes for upstream and downstream value chains |
|  | B | Processes for managing nature-related issues |
|  | C | Integration into overall risk management |
| **Metrics and Targets** | A | Metrics used to assess and manage material nature-related risks and opportunities |
|  | B | Metrics used to assess and manage dependencies and impacts |
|  | C | Targets and goals and performance against them |

Strategy D and Governance C are the two additions with the most practical effect. Strategy D forces location-level disclosure, and Governance C embeds stakeholder and human rights considerations.

```mermaid
flowchart TD
    G["Governance<br/>3 disclosures"] --> S["Strategy<br/>4 disclosures"]
    S --> R["Risk and Impact Management<br/>4 disclosures"]
    R --> M["Metrics and Targets<br/>3 disclosures"]
    M -.->|"feedback"| G
```

#### Illustration: Shared Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Shared four-pillar architecture of TCFD and TNFD (svg_diagram)</title>
<rect width="780" height="340" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Shared Four-Pillar Architecture (svg_diagram)</text>
<rect x="20" y="45" width="170" height="34" rx="4" fill="#111827" />
<text x="105" y="67" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">Governance</text>
<rect x="205" y="45" width="170" height="34" rx="4" fill="#111827" />
<text x="290" y="67" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">Strategy</text>
<rect x="390" y="45" width="170" height="34" rx="4" fill="#111827" />
<text x="475" y="67" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">Risk (and Impact) Mgmt</text>
<rect x="575" y="45" width="170" height="34" rx="4" fill="#111827" />
<text x="660" y="67" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">Metrics and Targets</text>
<rect x="20" y="95" width="170" height="78" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="105" y="117" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">TCFD: 2 disclosures</text>
<text x="105" y="139" text-anchor="middle" font-size="11" fill="#1f2937">Board oversight</text>
<text x="105" y="156" text-anchor="middle" font-size="11" fill="#1f2937">Management role</text>
<rect x="205" y="95" width="170" height="78" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="290" y="117" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">TCFD: 3 disclosures</text>
<text x="290" y="139" text-anchor="middle" font-size="11" fill="#1f2937">Risks, opportunities, impacts</text>
<text x="290" y="156" text-anchor="middle" font-size="11" fill="#1f2937">Scenario resilience</text>
<rect x="390" y="95" width="170" height="78" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="475" y="117" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">TCFD: 3 disclosures</text>
<text x="475" y="139" text-anchor="middle" font-size="11" fill="#1f2937">Identify, assess, manage</text>
<text x="475" y="156" text-anchor="middle" font-size="11" fill="#1f2937">Integrate into ERM</text>
<rect x="575" y="95" width="170" height="78" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="660" y="117" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">TCFD: 3 disclosures</text>
<text x="660" y="139" text-anchor="middle" font-size="11" fill="#1f2937">Metrics, Scope 1-3 GHG</text>
<text x="660" y="156" text-anchor="middle" font-size="11" fill="#1f2937">Targets and performance</text>
<text x="105" y="198" text-anchor="middle" font-size="11" fill="#374151">+ nature extensions</text>
<text x="290" y="198" text-anchor="middle" font-size="11" fill="#374151">+ nature extensions</text>
<text x="475" y="198" text-anchor="middle" font-size="11" fill="#374151">+ nature extensions</text>
<text x="660" y="198" text-anchor="middle" font-size="11" fill="#374151">+ nature extensions</text>
<rect x="20" y="210" width="170" height="78" rx="6" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5" />
<text x="105" y="232" text-anchor="middle" font-size="12" font-weight="bold" fill="#14532d">TNFD: 3 disclosures</text>
<text x="105" y="254" text-anchor="middle" font-size="11" fill="#1f2937">Board and management</text>
<text x="105" y="271" text-anchor="middle" font-size="11" fill="#1f2937">+ human rights, stakeholders</text>
<rect x="205" y="210" width="170" height="78" rx="6" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5" />
<text x="290" y="232" text-anchor="middle" font-size="12" font-weight="bold" fill="#14532d">TNFD: 4 disclosures</text>
<text x="290" y="254" text-anchor="middle" font-size="11" fill="#1f2937">Dependencies, impacts, risks</text>
<text x="290" y="271" text-anchor="middle" font-size="11" fill="#1f2937">+ priority locations</text>
<rect x="390" y="210" width="170" height="78" rx="6" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5" />
<text x="475" y="232" text-anchor="middle" font-size="12" font-weight="bold" fill="#14532d">TNFD: 4 disclosures</text>
<text x="475" y="254" text-anchor="middle" font-size="11" fill="#1f2937">Own operations + value chain</text>
<text x="475" y="271" text-anchor="middle" font-size="11" fill="#1f2937">Integrate into ERM</text>
<rect x="575" y="210" width="170" height="78" rx="6" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5" />
<text x="660" y="232" text-anchor="middle" font-size="12" font-weight="bold" fill="#14532d">TNFD: 3 disclosures</text>
<text x="660" y="254" text-anchor="middle" font-size="11" fill="#1f2937">Dependency and impact metrics</text>
<text x="660" y="271" text-anchor="middle" font-size="11" fill="#1f2937">Targets and performance</text>
<text x="390" y="322" text-anchor="middle" font-size="12" fill="#111827">Totals: TCFD = 11 disclosures, TNFD = 14 disclosures</text>
</svg>

#### The LEAP Approach

TNFD's **LEAP** (Locate, Evaluate, Assess, Prepare) is an optional but widely used integrated assessment process for nature-related issues.

```mermaid
flowchart LR
    L["LOCATE<br/>Interface with nature"] --> E["EVALUATE<br/>Dependencies and impacts"]
    E --> A["ASSESS<br/>Risks and opportunities"]
    A --> P["PREPARE<br/>Respond and report"]
    P -.->|"iterate"| L
```

| Phase | Steps |
| --- | --- |
| **Locate** | L1 business model and value chain scoping; L2 dependency and impact screening; L3 interface with nature; L4 interface with sensitive locations |
| **Evaluate** | E1 environmental assets, ecosystem services and impact drivers; E2 identify dependencies and impacts; E3 measure them; E4 impact materiality assessment |
| **Assess** | A1 risk and opportunity identification; A2 adjust existing risk-mitigation and management; A3 measure and prioritise; A4 risk and opportunity materiality assessment |
| **Prepare** | P1 strategy and resource allocation; P2 target setting and performance measurement; P3 reporting; P4 presentation |

#### Metrics

TNFD defines **core global metrics** intended to be reported by all organisations on a comply-or-explain basis, plus **sector-specific** and **additional** metrics. Exact indicator codes and definitions change between releases, so consult the official guidance. Metrics are grouped into these families:

- **Impact drivers**: land, freshwater and ocean-use change (spatial footprint), GHG emissions, pollutants, water withdrawal and consumption (especially in water-scarce areas), waste, and high-risk natural commodity volumes.
- **State of nature**: ecosystem extent and condition, species extinction risk.
- **Dependencies**: reliance on ecosystem services, such as water supply.
- **Risks and opportunities**: value of assets, liabilities, revenue and expenses vulnerable to transition or physical nature-related risks, capex and financing directed at nature-positive outcomes, and revenue from products with positive impacts.
- **Response**: targets, restoration actions and engagement.

Targets often reference the Kunming-Montreal Global Biodiversity Framework (adopted December 2022), whose Target 15 encourages large and transnational companies and financial institutions to monitor, assess and disclose nature-related risks, dependencies and impacts.

#### Tools and Data Sources

| Tool or dataset | Typical use |
| --- | --- |
| **ENCORE** | Screening sector-level dependencies and impacts on nature |
| **IBAT** | Proximity to protected areas and Key Biodiversity Areas |
| **WWF Biodiversity Risk Filter / Water Risk Filter** | Location-level risk screening |
| **WRI Aqueduct** | Baseline water stress and flood indicators |
| **Global Forest Watch** | Deforestation and land-cover monitoring |
| **STAR metric, MSA, Biodiversity Intactness Index** | Species and ecosystem-condition proxies |

Tools differ in methodology, resolution and licensing, so document which version and assumptions were used.

#### Example: Priority Location Screening

A common first analytical step is to classify sites as *sensitive*, *material* or both. The thresholds below are illustrative only and must be calibrated to the organisation's context and the TNFD guidance.

**Example**

```python
sites = [
    {"name": "Plant-Manila",        "water_stress": 4.1, "km_to_protected": 2.0,  "kba_overlap": False, "revenue_share": 0.35},
    {"name": "Farm-Mindanao",       "water_stress": 3.2, "km_to_protected": 0.5,  "kba_overlap": False, "revenue_share": 0.40},
    {"name": "Plant-Lisbon",        "water_stress": 2.1, "km_to_protected": 12.0, "kba_overlap": False, "revenue_share": 0.15},
    {"name": "Warehouse-Rotterdam", "water_stress": 1.0, "km_to_protected": 30.0, "kba_overlap": False, "revenue_share": 0.10},
]

def classify(s):
    sensitive = s["water_stress"] >= 3.5 or s["km_to_protected"] <= 1.0 or s["kba_overlap"]
    material = s["revenue_share"] >= 0.20
    return sensitive, material

for s in sites:
    sensitive, material = classify(s)
    status = "PRIORITY" if (sensitive or material) else "non-priority"
    print(f'{s["name"]:<22} sensitive={sensitive!s:<5} material={material!s:<5} -> {status}')
```

**Output**



```
Plant-Manila           sensitive=True  material=True  -> PRIORITY
Farm-Mindanao          sensitive=True  material=True  -> PRIORITY
Plant-Lisbon           sensitive=False material=False -> non-priority
Warehouse-Rotterdam    sensitive=False material=False -> non-priority
```

The priority sites then feed Strategy D (location disclosure) and drive deeper LEAP evaluation, such as dependency quantification and stakeholder engagement.

#### Worked Scenario: Food and Beverage Manufacturer

1. **Locate**: map sourcing regions (sugar, palm oil, water-intensive plants) and overlay them with protected areas and water-stress layers.
2. **Evaluate**: use ENCORE to identify dependencies on water supply and pollination, and impact drivers such as land conversion and effluent discharge.
3. **Assess**: estimate the revenue exposed to a supply disruption in water-stressed basins and the cost of regulatory tightening on deforestation-linked commodities.
4. **Prepare**: set targets for traceable, deforestation-free sourcing and water-use reduction at priority sites. Integrate the risks into the enterprise risk register and disclose against the 14 recommendations.

### Part 3: Comparing TCFD and TNFD

| Dimension | TCFD | TNFD |
| --- | --- | --- |
| Subject | Climate change | Nature (biodiversity, ecosystems, water, land, ocean) |
| Disclosures | 11 | 14 |
| Perspective | Primarily financial materiality | Financial materiality, with guidance for impact materiality |
| Geography | Mostly entity-level | Explicit location-based (priority locations) |
| Value chain | Scope 3 where appropriate | Upstream and downstream assessment expected |
| Stakeholders | Limited | Indigenous Peoples, Local Communities and affected stakeholders emphasised |
| Assessment process | Scenario analysis | LEAP plus scenario analysis |
| Metrics | GHG-centric | Multi-metric (impact drivers, state of nature, dependencies, financial) |
| Status | Disbanded 2023, content absorbed into IFRS S2 | Active framework, technical work completing in 2026, being drawn upon by the ISSB |

### Part 4: Convergence Toward ISSB and Other Regimes

#### ISSB and Nature

The ISSB is the standard-setting body of the IFRS Foundation. IFRS S1 requires disclosure of all material sustainability-related risks and opportunities, which already covers nature where material. The ISSB announced standard-setting to introduce incremental nature-related requirements, drawing on the TNFD framework and its non-siloed approach to nature as a whole rather than sub-topics. In February 2026 it confirmed the proposals would focus on "nature-related risks and opportunities", mirroring the scope language of IFRS S2. [ifrs](https://www.ifrs.org/content/ifrs/home/news-and-events/news/2025/11/issb-welcomes-tnfd-support-nature-related-disclosure.html)[kpmg](https://kpmg.com/xx/en/our-insights/ifrg/2026/issb-nature-reporting.html)

Reporting in spring 2026 describes the intended instrument as an IFRS Practice Statement built on TNFD foundations, with the IFRS Foundation Board confirming in April 2026 that the ISSB's nature work would build on the TNFD recommendations. Sources differ on whether the final instrument will be a standard or non-mandatory guidance, so treat the form as [Unverified] until the Exposure Draft is read. [fiegenbaum](https://www.fiegenbaum.solutions/en/blog/understanding-tnfd-integrating-nature-risks-and-opportunities-in-financial-decisions?hsLang=en)

The ISSB chair encouraged market participants to keep using the TNFD framework, as it helps prepare disclosures under IFRS S1 and readiness for future ISSB requirements. As of early October 2026, the Exposure Draft was targeted for around CBD COP17, so check the IFRS Foundation site for its publication status. [ifrs](https://www.ifrs.org/content/ifrs/home/news-and-events/news/2025/11/issb-welcomes-tnfd-support-nature-related-disclosure.html)

#### Adoption Indicators

Over 730 organisations had adopted the TNFD framework by November 2025. Industry commentary cites roughly USD 22.4 trillion in assets under management among TNFD adopters, though such figures depend on how each source counts. [Unverified] [kpmg](https://kpmg.com/xx/en/our-insights/ifrg/2026/issb-nature-reporting.html)

#### Crosswalk with Other Frameworks

| Framework | Relationship |
| --- | --- |
| **IFRS S1 / S2** | Contain the TCFD architecture. The ISSB is developing nature requirements referencing TNFD. |
| **ESRS E1 (climate), E4 (biodiversity and ecosystems)** | EU reporting standards with double materiality. Substantial conceptual overlap with TCFD and TNFD. Content is subject to simplification, so verify the current text. |
| **GRI 101: Biodiversity (2024)** | Impact-focused GRI topic standard for biodiversity. Referenced alongside TNFD in multi-framework reporting. |
| **SBTN (Science Based Targets Network)** | Provides science-based target-setting for nature. Complements TNFD Metrics and Targets. |
| **GHG Protocol** | Accounting basis for Scope 1, 2 and 3 emissions used in TCFD and IFRS S2 metrics. |
| **SASB industry standards** | Industry-specific metrics informing IFRS S2 industry-based disclosures. |

### Part 5: Implementation Roadmap

#### Phased Approach

| Phase | Activities | Deliverables |
| --- | --- | --- |
| 1. Mobilise | Executive sponsorship, cross-functional team (sustainability, risk, finance, procurement, IT) | Charter, RACI |
| 2. Baseline | Materiality assessment, GHG inventory, value-chain and site mapping | Data inventory, gap analysis |
| 3. Assess | Climate scenario analysis, LEAP for priority sectors and locations | Risk and opportunity register |
| 4. Integrate | Embed in enterprise risk management, capex and procurement decisions, remuneration | Updated policies and controls |
| 5. Disclose | Draft disclosures against TCFD/IFRS S2 and TNFD, assurance readiness | Report, index, data pack |
| 6. Improve | Annual cycle, target review, regulatory watch | Roadmap updates |

#### Digital Maturity Considerations

- **Data architecture**: establish a governed repository linking financial, ERP, procurement and geospatial data. Nature disclosure requires site coordinates and supplier-origin data, and climate disclosure requires activity data.
- **Lineage and controls**: apply financial-reporting-grade internal controls, versioning and audit trails to sustainability data.
- **Digital reporting**: the IFRS Sustainability Disclosure Taxonomy enables machine-readable tagging of ISSB disclosures. Plan for structured data output.
- **Geospatial capability**: GIS (geographic information system) tooling, remote sensing and open datasets support priority-location screening.
- **Automation**: automate emissions calculations and location overlays, but keep human review for judgement-heavy items such as materiality and scenario narratives.

#### Common Pitfalls

| Pitfall | Mitigation |
| --- | --- |
| Treating nature as "climate with different metrics" | Adopt location-based analysis and dependency assessment |
| Reporting only direct operations | Extend LEAP to the upstream value chain, prioritising high-impact commodities |
| Scenario analysis as a one-off exercise | Embed in strategic planning and update periodically |
| Inconsistent data across frameworks | Maintain a single source of truth with framework mapping tables |
| Generic risk descriptions | Quantify financial effects where possible and explain assumptions |
| Ignoring stakeholders and rights holders | Document engagement, consent considerations and grievance mechanisms |

#### Disclosure Index Template

```markdown
| Framework Ref. | Disclosure | Report Location | Data Owner | Assurance Status |
|---|---|---|---|---|
| TCFD Gov-a / IFRS S2 para. 6 | Board oversight | Governance section | Company Secretary | Reviewed |
| TNFD Strat-D | Priority locations | Nature appendix | Sustainability + GIS | Pending |
| TNFD Metrics-B | Dependency and impact metrics | Metrics table | Operations | Pending |
```

Verify paragraph references against the current text of the standard before publication.

**Conclusion**

TCFD established the four-pillar, decision-useful template for climate-related financial disclosure, and that template now underpins IFRS S2. TNFD extends it to nature with 14 disclosures, a location-based focus, value-chain scope and the LEAP assessment process. Because the ISSB is building its nature-related requirements on the TNFD framework, organisations that already work with TNFD should find the transition to ISSB-based requirements easier. Behaviour of regulators and standard-setters varies by jurisdiction and changes over time, so confirm current mandates and timelines against primary sources.

**Related Topics**

- IFRS S1 and IFRS S2 (ISSB standards)
- ISSB nature-related Exposure Draft and Practice Statement
- EU CSRD and ESRS E1 / E4
- Double materiality and financial materiality
- GHG Protocol Scope 1, 2 and 3 accounting
- Climate transition plans and net-zero targets
- Science Based Targets initiative (SBTi) and SBTN
- Kunming-Montreal Global Biodiversity Framework
- GRI 101: Biodiversity
- Climate and nature scenario analysis (NGFS, IEA, IPCC)
- PCAF financed emissions
- Geospatial data and ESG data architecture
- Digital sustainability reporting and the IFRS Sustainability Disclosure Taxonomy
- Assurance of sustainability information (ISSA 5000)