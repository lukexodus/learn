## Sustainability Performance Indicators


### Overview

A **sustainability performance indicator** is a quantitative or qualitative measure that tracks how an organisation, asset, product, or portfolio performs against environmental, social, and governance (ESG) objectives. Indicators turn sustainability ambitions into observable, comparable, and auditable numbers. Typical examples are greenhouse gas (GHG) emissions, energy and water use, injury rates, workforce diversity, and the share of revenue aligned with a green taxonomy.

Indicators serve several uses at once:

- internal steering, such as targets, incentives, and capital allocation
- external disclosure to investors, regulators, and customers
- supply-chain data exchange
- assurance and audit

For digital maturity, the quality of indicators depends on the data architecture behind them. The relevant elements are source-system integration, emission-factor management, controls, lineage, and machine-readable reporting formats.

**Key Points**

- Indicators sit at the top of a data hierarchy: raw data becomes metrics, metrics become indicators, and indicators become key performance indicators (KPIs) once a target, owner, and threshold are attached.
- Good indicators are material, measurable, comparable, verifiable, and timely. Measures of impact and measures of financial relevance must both be considered.
- Standards define what to measure (GRI, ESRS, IFRS S1/S2, SASB), how to calculate it (GHG Protocol, PCAF, ISO 14064), and how to set targets (SBTi). The landscape is shifting in 2026, so definitions and dates need verification.
- Intensity indicators can mask absolute growth, and absolute indicators can mask efficiency. Use both.
- Reliable indicators need versioned emission factors, documented boundaries, recalculation rules, internal controls, and an audit trail.

### Terminology and Hierarchy

| Term | Definition | Example |
| --- | --- | --- |
| Data | Raw observation or record | 120,000 kWh on a utility invoice |
| Metric | Calculated measurement from data | 21.6 tCO2e from gas combustion |
| Indicator | Metric chosen to represent performance on a topic | Scope 1 + 2 tCO2e per million of revenue |
| KPI | Indicator with an owner, target, threshold, and review cycle | Reduce Scope 1 + 2 by 4.2% of base-year level per year |
| Target | Quantified commitment with a base year and deadline | −33.6% by 2030 against 2022 |
| Index or composite score | Weighted aggregation of several indicators | Internal sustainability scorecard |

**Useful distinctions**

- **Leading versus lagging.** Lagging indicators report outcomes (emissions, injuries). Leading indicators signal future performance (near-miss reports, share of capital expenditure (CapEx) aligned with a taxonomy, supplier engagement coverage).
- **Absolute versus intensity.** An absolute indicator reports total quantity (tCO2e). An intensity indicator normalises by a denominator (tCO2e per unit output, revenue, or employee).
- **Input, output, outcome, impact.** Energy purchased is an input and kWh saved is an output. Lower emissions is an outcome, and reduced ecosystem or health damage is an impact. Impact is the hardest level to measure and the most meaningful.
- **Pressure-State-Response.** A common environmental structure separates pressures (emissions), states (air quality), and responses (policy or corporate action).
- **SMART criteria.** Indicators and targets should be specific, measurable, achievable, relevant, and time-bound.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img" aria-label="Indicator hierarchy">
<title>(svg_diagram) From Raw Data to Targets and Decisions</title>
<rect width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">(svg_diagram) From Raw Data to Targets and Decisions</text>
<rect x="10" y="60" width="160" height="70" rx="6" fill="#e8eef7" stroke="#3b5b8c" />
<text x="90" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Raw Data</text>
<text x="90" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">meter readings, invoices</text>
<rect x="190" y="60" width="160" height="70" rx="6" fill="#e3f2d9" stroke="#4a7f2a" />
<text x="270" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Metric</text>
<text x="270" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">activity x factor = tCO2e</text>
<rect x="370" y="60" width="160" height="70" rx="6" fill="#f6efcf" stroke="#8a7a1f" />
<text x="450" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Indicator</text>
<text x="450" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">tCO2e per unit revenue</text>
<rect x="550" y="60" width="160" height="70" rx="6" fill="#f6e6cf" stroke="#9a6a1f" />
<text x="630" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">KPI</text>
<text x="630" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">owner, threshold, cadence</text>
<rect x="730" y="60" width="160" height="70" rx="6" fill="#f2d9e0" stroke="#8c3b55" />
<text x="810" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Target</text>
<text x="810" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">base year, goal, deadline</text>
<line x1="170" y1="95" x2="190" y2="95" stroke="#555555" stroke-width="2" />
<line x1="350" y1="95" x2="370" y2="95" stroke="#555555" stroke-width="2" />
<line x1="530" y1="95" x2="550" y2="95" stroke="#555555" stroke-width="2" />
<line x1="710" y1="95" x2="730" y2="95" stroke="#555555" stroke-width="2" />
<rect x="190" y="170" width="520" height="50" rx="6" fill="#f4f4f4" stroke="#777777" />
<text x="450" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Controls, lineage, and assurance apply at every step</text>
<line x1="810" y1="130" x2="810" y2="255" stroke="#555555" stroke-width="2" />
<line x1="810" y1="255" x2="90" y2="255" stroke="#555555" stroke-width="2" />
<line x1="90" y1="255" x2="90" y2="135" stroke="#555555" stroke-width="2" />
<polygon points="90,135 85,145 95,145" fill="#555555" />
<text x="450" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#555555">Feedback loop: decisions, investment, disclosure, and data improvements</text>
</svg>

### Characteristics of High-Quality Indicators

| Quality | Meaning | Failure Mode |
| --- | --- | --- |
| Materiality | Matters to impacts, stakeholders, or enterprise value | Reporting what is easy rather than what matters |
| Measurability | Defined formula, unit, and boundary | Ambiguous definitions across sites |
| Comparability | Consistent over time and across peers | Silent changes in methodology |
| Completeness | Covers the full boundary | Omitting subsidiaries or Scope 3 hotspots |
| Accuracy | Errors small enough not to mislead | Estimates presented as measurements |
| Verifiability | Evidence trail supports re-performance | Spreadsheet data without lineage |
| Timeliness | Available when decisions are made | Annual-only data for operational decisions |
| Balance | Reports positive and negative performance | Selective disclosure |
| Actionability | Can drive a decision or intervention | Vanity metrics |

### Indicator Categories

#### Environmental

| Indicator | Definition | Unit | Typical References |
| --- | --- | --- | --- |
| Scope 1 GHG | Direct emissions from owned or controlled sources | tCO2e | GRI 305; ESRS E1; IFRS S2 |
| Scope 2 GHG | Indirect emissions from purchased energy, reported by location-based and market-based methods | tCO2e | GRI 305; ESRS E1; IFRS S2 |
| Scope 3 GHG | Value-chain emissions across 15 categories | tCO2e | GRI 305; ESRS E1; IFRS S2 |
| GHG intensity | Emissions per revenue or output | tCO2e per unit | ESRS E1; IFRS S2 |
| Energy use and mix | Total consumption and renewable share | MWh, % | GRI 302; ESRS E1 |
| Water | Withdrawal, consumption, stress-area share | m3, % | GRI 303; ESRS E3 |
| Waste | Generated, diverted, disposed | t, % | GRI 306; ESRS E5 |
| Circularity | Material circularity or recycled content | %, index | ESRS E5 |
| Biodiversity | Operations near sensitive areas; land use change | ha, count | GRI 101; ESRS E4; TNFD |
| Air pollutants | NOx, SOx, particulates | t | GRI 305; ESRS E2 |

#### Social

| Indicator | Definition | Unit |
| --- | --- | --- |
| Total recordable incident rate (TRIR) | Recordable injuries normalised by hours worked | per 200,000 or 1,000,000 hours (convention varies) |
| Lost-time injury frequency rate (LTIFR) | Lost-time injuries normalised by hours worked | per 1,000,000 hours |
| Fatalities | Work-related deaths | count |
| Employee turnover | Leavers over average headcount | % |
| Training | Hours or spend per employee | hours, currency |
| Gender pay gap | Difference in average pay between genders | % |
| Representation | Women or underrepresented groups in management | % |
| Collective bargaining coverage | Employees covered by agreements | % |
| Supplier assessment | Suppliers audited or screened for labour and human-rights risk | %, count |
| Human-rights incidents | Confirmed cases and remediation | count |

#### Governance

Board independence, board gender diversity, ethics and anti-corruption incidents, whistleblowing cases and resolution time, supplier code-of-conduct coverage, ESG-linked executive remuneration share, cybersecurity incidents, and tax transparency measures.

#### Economic and Transition-Finance

Revenue, CapEx, and operating expenditure (OpEx) aligned with a taxonomy (such as the EU Taxonomy), green revenue share, sustainable CapEx, internal carbon price, and climate-related financial impacts. Each is a ratio of aligned amounts to the relevant total, for example:

$$\text{Alignment}_{turnover} = \frac{\text{Taxonomy-aligned turnover}}{\text{Total turnover}}$$

### Core Formulas

**GHG accounting.** Emissions equal activity data $A_i$ multiplied by an emission factor $EF_i$, summed across sources:

$$E = \sum_i A_i \times EF_i$$

When emission factors are per gas, convert with global warming potentials (GWP):

$$CO_2e = \sum_g m_g \times GWP_g$$

**Intensity** divides emissions by a denominator $D$ (revenue, production, floor area):

$$I = \frac{E}{D}$$

**Water consumption** is withdrawal minus discharge:

$$W_{consumed} = W_{withdrawn} - W_{discharged}$$

**Waste diversion rate:**

$$\text{Diversion} = \frac{W_{diverted}}{W_{total}} \times 100$$

**Incident rates** (conventions differ by jurisdiction and standard, so state the base):

$$LTIFR = \frac{\text{Lost-time injuries}}{\text{Hours worked}} \times 10^6$$

**Gender pay gap** compares mean hourly pay $\bar{w}$ by gender:

$$GPG = \frac{\bar{w}_m - \bar{w}_f}{\bar{w}_m}$$

**Material Circularity Indicator** (Ellen MacArthur Foundation method). With $LFI$ the linear flow index and $X$ a utility factor for product lifetime and intensity of use:

$$MCI = 1 - LFI \times F(X), \qquad F(X) = \frac{0.9}{X}$$

**Weighted average carbon intensity (WACI)** for a portfolio with weights $w_i$, emissions $E_i$, and revenue $Rev_i$:

$$WACI = \sum_i w_i \frac{E_i}{Rev_i}$$

**Financed emissions** attribute a share of investee emissions to a lender or investor, where $EVIC_i$ is enterprise value including cash:

$$FE = \sum_i \frac{\text{Outstanding}_i}{EVIC_i} \times E_i$$

**Linear emissions pathway** from base year $t_0$ with annual reduction rate $r$ (a share of base-year emissions):

$$E_t = E_{base}\left(1 - r\,(t - t_0)\right)$$

**Progress toward target:**

$$P = \frac{E_{base} - E_t}{E_{base} - E_{target}}$$

**Emissions change decomposition (log-mean Divisia index, LMDI).** The total change in emissions between periods can be split into activity, structure, and intensity effects, which separates growth from efficiency:

$$\Delta E = \Delta E_{act} + \Delta E_{str} + \Delta E_{int}, \qquad \Delta E_X = \sum_i L(E_i^T, E_i^0)\ln\frac{X^T}{X^0}$$

where $L(a,b) = (a-b)/(\ln a - \ln b)$ is the logarithmic mean.

**Materiality score** for ranking candidate topics, with impact severity $I$ and financial magnitude $F$ and weights $w_i + w_f = 1$:

$$M = w_i I + w_f F$$

### Frameworks and Standards Landscape

*Status reflects information available around early October 2026. Dates and thresholds change frequently, so verify against primary sources.*

| Framework | Role | Scope |
| --- | --- | --- |
| GRI Standards | Impact-oriented disclosure for broad stakeholders | Topic standards (e.g., GRI 302, 303, 305, 403) |
| ESRS (EU) | Mandatory standards under the EU Corporate Sustainability Reporting Directive (CSRD) | Double materiality, topical standards E1–E5, S1–S4, G1 |
| IFRS S1 and S2 (ISSB) | Investor-focused general and climate-related disclosures | Enterprise value, climate metrics |
| SASB Standards | Industry-specific financially material metrics | 77 industries |
| GHG Protocol | Accounting rules for emissions | Corporate, Scope 2, Scope 3, Product |
| PCAF | Financed-emissions methodology | Financial institutions |
| TNFD | Nature-related risk disclosure | Dependencies, impacts, risks, opportunities |
| SBTi | Science-based target validation | Near-term and net-zero targets |
| ISO 14064, ISO 14001, ISO 50001 | Inventory quantification, environmental and energy management | Organisation-level |
| CDP | Disclosure platform and scoring | Climate, water, forests |

#### EU developments

- The Omnibus I directive, Directive (EU) 2026/470, was published in February 2026 and entered into force in March 2026. [dlapiper](https://www.dlapiper.com/insights/blogs/environment-health-safety-and-product-compliance/2026/eu-omnibus-i-directive-amending-csrd-and-csddd-will-enter-into-force-on-18-march-2026)
- It narrows CSRD scope to undertakings with more than 1,000 employees and net turnover above EUR 450 million, plus qualifying parent undertakings. One source estimates the population falls from roughly 50,000 companies to about 5,000. [thommessen](https://www.thommessen.no/en/sustainability/database/regulation/corporate-sustainable-reporting-directive)[dcycle](https://dcycle.io/it/blog/csrd-omnibus-approved-2026/)
- The amendments take effect from financial year 2027, and wave 1 entities that fall out of scope still report FY2026 unless their Member State grants an exemption. [thommessen](https://www.thommessen.no/en/sustainability/database/regulation/corporate-sustainable-reporting-directive)
- The Commission adopted revised ESRS following a feedback period that closed on 3 June 2026. They apply to companies above the new thresholds, are scheduled to enter into force on 10 November 2026 after parliamentary and Council scrutiny, and become mandatory for periods starting in 2027, with optional early adoption in 2026. [kpmg](https://kpmg.com/be/en/insights/sustainability/revised-esrs-now-final.html)
- Reported simplifications include fewer mandatory datapoints, fair presentation applied to the statement as a whole, a more proportionate top-down double materiality assessment, a choice of GHG boundary approach (equity share, operational control, or financial control), and disclosure of whether climate targets are compatible with a 1.5°C pathway. [kpmg](https://kpmg.com/be/en/insights/sustainability/revised-esrs-now-final.html)
- A voluntary standard based on VSME for smaller companies also limits what larger reporters can request from small value-chain firms. [kpmg](https://kpmg.com/be/en/insights/sustainability/revised-esrs-now-final.html)

#### ISSB and GHG Protocol developments

- In December 2025 the ISSB issued targeted amendments to IFRS S2. They let entities limit Scope 3 Category 15 reporting to financed emissions, clarify jurisdictional relief from the GHG Protocol standard, and relax the requirement to use the latest IPCC global warming potential values. They apply to reporting periods beginning on or after 1 January 2027, with early adoption allowed. [hkicpa](https://aplus.hkicpa.org.hk/?p=25855)[esgpost](https://esgpost.com/issb-issues-ifrs-s2-amendments-to-ease-ghg-reporting-challenges/)
- The GHG Protocol is revising its Scope 2 Guidance. A first consultation opened on 20 October 2025, a second is due in 2026, and final publication is expected in 2027. A feedback summary was published in July 2026. [frc](https://www.frc.org.uk/docs/8868/html/)
- IFRS S2 requires disclosure of location-based Scope 2 data, and the ISSB incorporated the two Scope 2 calculation methods as requirements. Scope 2 indicator design therefore needs to track the revision. [frc](https://www.frc.org.uk/docs/8868/html/)

#### Other standards

GRI introduced a biodiversity standard (GRI 101, 2024) and climate-change and energy standards (GRI 102 and GRI 103, 2025) with phased effective dates. Verify applicable dates before adoption. The SBTi is revising parts of its corporate criteria, so check the current version before committing to targets. [Unverified: exact effective dates and version status can change.]

### Selecting Indicators: Materiality

**Double materiality** assesses a topic from two directions: its impact on people and the environment (impact materiality) and its effect on the organisation's financial position (financial materiality). **Financial materiality** alone is the lens of IFRS S1 and S2. GRI emphasises impact materiality.

**Selection process**

1. List candidate topics from standards, peers, regulation, and stakeholder input.
2. Score impact and financial relevance with explicit scales and thresholds.
3. Validate scores with internal experts and external stakeholders.
4. Map material topics to indicators, using standard-defined indicators where they exist.
5. Document exclusions and rationale so the choice can be audited.
6. Review at least annually and after business or regulatory changes.

**Guidance:** pick a small number of indicators per material topic, with at least one outcome indicator and one leading indicator.

### Target Setting and Performance Tracking

- **Base year.** Choose a representative year with reliable data. Define a recalculation policy for structural changes (acquisitions, divestments, boundary changes) and methodology updates. A common significance threshold is around five percent of base-year emissions, but follow the applicable standard.
- **Absolute and intensity targets.** Use absolute targets for climate commitments, and use intensity targets as supplementary indicators for efficiency or where growth is expected.
- **Pathways.** A linear annual reduction is common. SBTi's absolute-contraction approach for 1.5°C-aligned Scope 1 and 2 targets has used a 4.2% annual linear reduction. Check the current criteria version.
- **Normalisation.** Adjust for weather, production volume, or currency only with documented rules and show unadjusted values too.
- **Attribution.** Use decomposition (the LMDI formula above) to separate growth, mix, and efficiency effects, so improvements are not credited to activity declines.

### Data Architecture for Sustainability Indicators

| Layer | Capabilities |
| --- | --- |
| Sources | ERP, building management systems, smart meters, fleet telematics, HR systems, procurement, supplier portals, utility bills, satellite and remote-sensing feeds |
| Ingestion | APIs, file drops, optical character recognition for invoices, validation at entry |
| Storage | Versioned data lake or warehouse with immutable raw layer |
| Calculation | Emission-factor library with source, version, and validity period; unit conversion; boundary logic |
| Controls | Completeness and range checks, reconciliation to financial ledgers, segregation of duties |
| Lineage and audit | Row-level lineage, calculation logs, evidence storage |
| Reporting | Mappings to GRI, ESRS, and IFRS S2, machine-readable tagging, dashboards |
| Assurance | Access for auditors, re-performance support |

```mermaid
flowchart LR
    A[Source systems: meters, ERP, HR, suppliers] --> B[Ingestion and validation]
    B --> C[(Raw data store - immutable)]
    C --> D[Calculation engine]
    E[(Emission factor library - versioned)] --> D
    F[Boundary and ownership rules] --> D
    D --> G[(Indicator store)]
    G --> H[Controls: reconciliation and review]
    H --> I[Standard mappings: GRI, ESRS, IFRS S2]
    I --> J[Disclosure and tagging]
    G --> K[Dashboards and target tracking]
    H --> L[Assurance evidence pack]
    K --> M[Decisions and investment]
    M --> A
```

**Data quality dimensions**

- **Accuracy and precision** of measurement.
- **Coverage** of sites and activities in the boundary.
- **Consistency** of units, methods, and period definitions.
- **Provenance**: measured, supplier-specific, or estimated from averages.
- **Timeliness** relative to decision and reporting needs.

PCAF-style data quality scoring (1 = verified, supplier-specific data to 5 = estimated from proxies) is one way to communicate this uncertainty. Report estimation share where Scope 3 or financed emissions dominate.

**Assurance and controls**

- Treat sustainability reporting like financial reporting. Document processes, controls, owners, and review evidence (internal controls over sustainability reporting).
- External assurance typically progresses from limited to reasonable assurance. Relevant standards include ISAE 3000, ISAE 3410 for GHG statements, and ISSA 5000. Confirm applicable standards and effective dates for your jurisdiction.

**Digital reporting formats.** EU-regulated reporting uses digital tagging. The ESRS digital taxonomy and its updates after the revised standards will determine tagging details. [Inference: taxonomy updates will lag the revised ESRS text.]

### Worked Example: Computing Indicators

**Example**

Illustrative emission factors (not authoritative values) are applied to activity data from two sites. Scope 1 covers gas and diesel combustion, and Scope 2 covers electricity (location-based).

```python
EF = {  # illustrative factors, kg CO2e per unit
    "natural_gas": 0.18,   # per kWh
    "diesel": 2.68,        # per litre
    "electricity": 0.40,   # per kWh, location-based
}
SCOPE = {"natural_gas": 1, "diesel": 1, "electricity": 2}

records = [
    ("A", "natural_gas", 120_000),
    ("A", "electricity", 800_000),
    ("B", "diesel", 25_000),
    ("B", "electricity", 450_000),
]

totals = {1: 0.0, 2: 0.0}
by_site = {}
for site, source, qty in records:
    kg = qty * EF[source]
    totals[SCOPE[source]] += kg
    by_site[site] = by_site.get(site, 0.0) + kg

revenue_m = 50.0
total_t = sum(totals.values()) / 1000
print(f"Scope 1: {totals[1]/1000:.1f} tCO2e")
print(f"Scope 2 (location-based): {totals[2]/1000:.1f} tCO2e")
print(f"Total: {total_t:.1f} tCO2e")
print(f"Intensity: {total_t / revenue_m:.2f} tCO2e per million revenue")
for s, kg in sorted(by_site.items()):
    print(f"Site {s}: {kg/1000:.1f} tCO2e")
```

**Output**

```plaintext
Scope 1: 88.6 tCO2e
Scope 2 (location-based): 500.0 tCO2e
Total: 588.6 tCO2e
Intensity: 11.77 tCO2e per million revenue
Site A: 341.6 tCO2e
Site B: 247.0 tCO2e
```

#### Target progress against a linear pathway

```python
def pathway(base, base_year, annual_pct, year):
    return base * (1 - annual_pct * (year - base_year))

base, base_year = 1000.0, 2022
target_year, annual = 2030, 0.042
target = pathway(base, base_year, annual, target_year)

actual_2025 = 905.0
expected_2025 = pathway(base, base_year, annual, 2025)
progress = (base - actual_2025) / (base - target)

print(f"2030 target: {target:.1f} t")
print(f"2025 pathway: {expected_2025:.1f} t")
print(f"Gap vs pathway: {actual_2025 - expected_2025:+.1f} t")
print(f"Progress to target: {progress:.1%}")
```

**Output**

```plaintext
2030 target: 664.0 t
2025 pathway: 874.0 t
Gap vs pathway: +31.0 t
Progress to target: 28.3%
```

The organisation has delivered 28.3% of the planned reduction by 2025, against 37.5% expected on a linear path ($3/8$ of the period). It is 31 t above the pathway. Review the activity, structure, and intensity effects before choosing corrective actions.

### Indicator Specification Template

An **indicator registry** makes definitions explicit and auditable. Each indicator needs a stable ID, owner, formula, boundary, data sources, factor versions, standard mappings, assurance level, and change history.

```yaml
id: ENV-GHG-S2-LB
name: Scope 2 emissions, location-based
topic: Climate change
definition: Indirect GHG emissions from purchased electricity, steam, heat, and cooling using grid-average factors
formula: sum(activity_kwh * grid_factor_kgco2e_per_kwh) / 1000
unit: tCO2e
boundary: operational control, all sites including leased facilities under operational control
frequency: monthly collection, annual disclosure
data_owner: Head of Facilities
data_sources: [utility_invoices, smart_meter_feed]
factor_source: national grid factor set, version-controlled, vintage = reporting year
mappings: [GRI 305-2, ESRS E1, IFRS S2 cross-industry metrics]
assurance: limited (target: reasonable)
recalculation_policy: restate base year when structural change exceeds 5% of base-year emissions
target_link: TGT-2030-S12
estimated_share_max: 0.10
```

### Digital Maturity Levels for Indicator Management

| Level | Description | Characteristics |
| --- | --- | --- |
| 1. Ad hoc | Manual spreadsheets, annual collection | Inconsistent definitions, no audit trail |
| 2. Repeatable | Standard templates and owners | Basic reviews, still manual |
| 3. Defined | Central repository, indicator registry | Documented methods, factor library |
| 4. Managed | Automated ingestion, controls, lineage | Near-real-time data, assurance-ready |
| 5. Optimised | Integrated with finance and operations, predictive analytics | Indicators drive capital allocation and operational decisions |

### Common Pitfalls

- **Metric overload.** Hundreds of indicators dilute focus. Prioritise by materiality.
- **Boundary inconsistency.** Mixing equity-share and operational-control boundaries across indicators distorts comparisons.
- **Double counting** in Scope 3 or across portfolio companies. Document attribution rules.
- **Intensity masking.** Falling intensity with rising absolute emissions can still be a failure against a climate target.
- **Wrong Scope 2 method.** Use location-based and market-based values for their intended purposes and disclose both when required.
- **Stale emission factors.** Apply factors for the correct year and region.
- **Baseline manipulation.** Changing the base year or recalculating without a policy undermines credibility.
- **Gaming.** Linking pay to a single indicator can encourage boundary shifting. Combine indicators and test controls.
- **Selective disclosure.** Reporting only improving indicators erodes trust and invites greenwashing claims.
- **Ignoring uncertainty.** Estimates need ranges or confidence indicators, especially in Scope 3.

### Implementation Roadmap

1. **Define purpose and audience.** Separate steering, regulatory, investor, and customer needs.
2. **Determine applicable regulation.** Confirm scope under CSRD (including the revised thresholds), ISSB-based jurisdictional rules, and other regimes.
3. **Run a materiality assessment** and shortlist indicators.
4. **Write indicator specifications** and register them.
5. **Map data sources and owners.** Identify gaps and decide between measurement, estimation, and supplier data.
6. **Build the pipeline**: ingestion, validation, factor library, calculation, lineage.
7. **Set the base year, recalculation policy, and targets.**
8. **Implement controls and a review cycle.** Prepare for assurance from the start.
9. **Report and iterate.** Compare against peers, test usefulness, and retire indicators that do not drive decisions.

**Conclusion**

Sustainability performance indicators are only as useful as their definitions, data foundations, and links to decisions. The strongest programs combine a small set of material indicators with clear formulas, versioned methods, and auditable data pipelines. They report both absolute and intensity performance and keep up with fast-moving standards, including the 2026 changes to EU reporting, IFRS S2 amendments, and the GHG Protocol Scope 2 revision. Organisations with higher digital maturity can respond to such changes by updating configuration rather than rebuilding processes.

**Related Topics**

- Double Materiality Assessment
- GHG Protocol Scope 1, 2 and 3 Accounting
- Emission Factor Management and Data Quality
- Science-Based Targets and Net-Zero Pathways
- ESRS, IFRS S1/S2 and GRI Interoperability
- Internal Controls and Assurance for Sustainability Data
- Digital Taxonomies and Machine-Readable Reporting
- Financed Emissions and PCAF Methodology
- Biodiversity and Nature-Related Metrics
- ESG-Linked Executive Remuneration and Incentives
- Sustainability Data Platforms and Automation