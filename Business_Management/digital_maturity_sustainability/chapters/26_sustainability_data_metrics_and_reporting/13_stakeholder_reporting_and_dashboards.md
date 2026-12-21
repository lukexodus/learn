## Stakeholder Reporting and Dashboards


### Purpose and Scope

Stakeholder reporting is the structured communication of sustainability performance, risks, targets and progress to the people and institutions that rely on that information. Dashboards are the interactive, data-driven interfaces that deliver it continuously or on demand. In digital maturity terms, the difference between a manual annual report and an automated, governed reporting pipeline is a major indicator of an organization's sustainability data capability.

Two delivery modes exist side by side:

| Mode | Characteristics | Typical outputs |
| --- | --- | --- |
| **Periodic narrative and disclosure reporting** | Formal, framework-aligned, often assured, published annually | Sustainability statement, integrated annual report, CDP response, investor ESG pack |
| **Continuous analytical reporting (dashboards)** | Interactive, refreshed daily to monthly, drill-down capable | Executive scorecards, site-level operational views, supplier portals, public transparency pages |

Both should draw on one governed source of metrics. Otherwise the dashboard says one thing and the annual report says another, which is a credibility and compliance risk.

### Stakeholder Landscape and Information Needs

Sustainability reporting is built around *decision usefulness*: each stakeholder uses the data to make a specific decision.

| Stakeholder | Primary question | Typical decision | Preferred format | Typical cadence |
| --- | --- | --- | --- | --- |
| Board and executives | Are we on track against targets, and what are the material risks? | Capital allocation, target setting, remuneration links | Executive scorecard, exception alerts | Monthly or quarterly |
| Investors and analysts | How do sustainability factors affect enterprise value and risk? | Invest, divest, engage | Framework-aligned disclosure, structured data, rating-agency questionnaires | Annual with interim updates |
| Regulators and supervisors | Are statutory disclosures complete, consistent and assured? | Enforcement, supervision | Machine-readable (tagged) filings | Annual |
| Lenders and insurers | What are the transition and physical risks of this borrower? | Pricing, covenants, sustainability-linked loan terms | KPI packs with a verification trail | Annual or per covenant |
| Customers and B2B buyers | What are the emissions and ethics of the products and suppliers I buy from? | Procurement, supplier scoring | Product-level footprints, supplier questionnaires, data feeds | Per request or annual |
| Employees and unions | Is this a safe, fair, purpose-driven workplace? | Retention, engagement | Intranet dashboards, town halls | Quarterly |
| Suppliers | What data and performance must I provide, and how am I scored? | Compliance, improvement plans | Supplier portal | Continuous |
| Communities, NGOs, media | What is the local environmental and social impact? | Advocacy, licence to operate | Public web dashboard, plain-language summaries | Annual or event-driven |

### Materiality as the Audience Filter

Materiality determines what is reported. Two perspectives are common:

- **Financial materiality** (investor-centric): information that could reasonably influence the decisions of primary users of general-purpose financial reports. This is the lens of the ISSB standards.
- **Impact materiality**: the organization's significant actual or potential impacts on people and the environment. Combined with financial materiality, it forms **double materiality**, the lens of the European Sustainability Reporting Standards (ESRS).

A practical mapping approach scores each candidate topic on two axes (impact and financial effect), then assigns topics to dashboards and disclosures by stakeholder relevance. Document the thresholds, the stakeholder input and the sign-off, because auditors and regulators ask for the rationale.

### Reporting Frameworks and Regulatory Landscape

| Framework or regime | Issuer | Orientation | Notes |
| --- | --- | --- | --- |
| **GRI Standards** | Global Sustainability Standards Board | Impact, multi-stakeholder | Widely used voluntary standard; topic standards such as GRI 305 (Emissions) |
| **IFRS S1 and IFRS S2 (ISSB)** | IFRS Foundation / ISSB | Financial materiality, investor focus | S1 covers general sustainability-related risks and opportunities; S2 covers climate. Absorbed the monitoring role of the TCFD recommendations |
| **ESRS under the CSRD** | EFRAG and European Commission | Double materiality | Mandatory for in-scope EU entities |
| **SASB Standards** | Now maintained by the ISSB | Industry-specific financial metrics | Used as industry guidance alongside IFRS S1 |
| **CDP** | CDP (non-profit) | Questionnaire-based disclosure | Climate, water, forests; used by investors and buyers |
| **GHG Protocol** | WRI / WBCSD | Accounting method | Defines Scope 1, 2 and 3 accounting that nearly every framework references |
| **SBTi** | Science Based Targets initiative | Target validation | Defines credible reduction trajectories |
| **VSME** | EFRAG | Voluntary standard for SMEs | Common answer to data requests from banks and buyers |
| **EU Taxonomy** | European Union | Classification of environmentally sustainable activities | Reported as share of turnover, CapEx, OpEx aligned |

**Refresher on GHG scopes:** Scope 1 is direct emissions from owned or controlled sources. Scope 2 is indirect emissions from purchased energy (reported on a location-based and a market-based basis). Scope 3 is all other indirect emissions across the value chain, divided into 15 categories.

### Regulatory Status Snapshot

Regulation in this area changes quickly, so verify against current official texts before relying on any of the following.

- **EU Omnibus I simplification.** The EU adopted the Omnibus I package in February 2026, which reduced sustainability reporting requirements and narrowed the CSRD's scope significantly. The CSRD now applies only to companies with more than 1,000 employees and more than EUR 450 million in turnover. Non-EU companies are in scope only when they generate more than EUR 450 million of net turnover in the EU and have an EU subsidiary or branch with turnover above EUR 200 million. [European Union Sustainability Reporting Regulation +2](https://www.cpaontario.ca/sustainability/sustainability-reporting-regulation/european-union-sustainability-reporting-regulation)
- **Transition timing.** Companies that reported in 2025 for FY2024 must still report in 2026 for FY2025, even if they fall outside the revised thresholds, and the Omnibus amendments take effect from FY2027. National transposition may offer exemptions, so entity-level scoping should be confirmed with local counsel. [thommessen](https://www.thommessen.no/en/sustainability/database/regulation/corporate-sustainable-reporting-directive)
- **Revised ESRS.** The European Commission adopted the revised ESRS, which apply to companies above the new thresholds. One source estimates roughly 70% fewer datapoints than the original set. [Inference: the exact reduction depends on how datapoints are counted.] Datapoint identifiers and numbering used in tooling may need remapping to the revised standards. [kpmg](https://kpmg.com/be/en/insights/sustainability/revised-esrs-now-final.html)[projetcelsius](https://projetcelsius.com/en/glossary/omnibus/)
- **Voluntary standard as a fallback.** The voluntary VSME standard is becoming the de facto reference for companies outside CSRD scope, because banks and buyers still request ESG data. [projetcelsius](https://projetcelsius.com/en/glossary/omnibus/)
- **ISSB adoption.** The ISSB standards take effect for corporate reporting only when jurisdictions adopt them, sometimes with local modifications, and the UK issued UK SRS S1 and S2 based on IFRS S1 and S2 in February 2026. The IFRS Foundation issued targeted amendments to IFRS S2 in December 2025. Bangladesh's Financial Reporting Council adopted IFRS S1 and S2, and New Zealand proposed a new climate standard based on IFRS S2. [S&P Global Offerings +2](https://www.spglobal.com/sustainable1/en/insights/research-reports/issb-q2-2026)
- **Other regimes.** US state-level climate disclosure laws (for example in California) and national regimes in Asia-Pacific and Latin America also drive reporting. [Unverified: status and timelines of individual US state requirements change frequently and should be checked directly.]

Design implication: build the metric layer once and map each metric to multiple frameworks, rather than building one pipeline per regulation.

### Reporting Architecture: From Source Data to Stakeholder Output

A robust reporting stack separates concerns into layers: sources, ingestion and storage, a governed metric and calculation layer, and outputs, all under a governance wrapper.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="100%" role="img" aria-label="Sustainability reporting architecture from sources to stakeholder outputs">
<title>Sustainability Reporting Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Sustainability Reporting Architecture (svg_diagram)</text>
<text x="95" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#37474f">1. Sources</text>
<text x="265" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#37474f">2. Ingestion and Storage</text>
<text x="445" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#37474f">3. Metric Layer</text>
<text x="648" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#37474f">4. Outputs</text>
<rect x="20" y="60" width="150" height="45" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="87" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0d1b2a">ERP and Finance</text>
<rect x="20" y="115" width="150" height="45" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="142" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0d1b2a">Energy and Utility Meters</text>
<rect x="20" y="170" width="150" height="45" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="197" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0d1b2a">HRIS and Supplier Portals</text>
<rect x="20" y="225" width="150" height="45" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="252" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0d1b2a">Cloud and IT Telemetry</text>
<rect x="200" y="60" width="130" height="210" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="265" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#3e2723">ETL / ELT pipelines</text>
<text x="265" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#3e2723">Data warehouse</text>
<text x="265" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#3e2723">Quality checks</text>
<text x="265" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#3e2723">Raw and curated zones</text>
<rect x="360" y="60" width="170" height="210" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="445" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1b2e1c">Emission factors</text>
<text x="445" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1b2e1c">KPI definitions</text>
<text x="445" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1b2e1c">Framework mappings</text>
<text x="445" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1b2e1c">Lineage and versioning</text>
<rect x="560" y="60" width="180" height="60" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="650" y="95" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#2a0f33">Stakeholder Dashboards</text>
<rect x="560" y="135" width="180" height="60" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="650" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#2a0f33">Regulatory Disclosure</text>
<text x="650" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#2a0f33">ESRS, ISSB, GRI</text>
<rect x="560" y="210" width="180" height="60" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="650" y="237" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#2a0f33">Ratings and Data Requests</text>
<text x="650" y="255" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#2a0f33">CDP, buyers, lenders</text>
<line x1="170" y1="82" x2="198" y2="130" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="137" x2="198" y2="150" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="192" x2="198" y2="180" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="247" x2="198" y2="200" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="330" y1="165" x2="358" y2="165" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="530" y1="120" x2="558" y2="92" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="530" y1="165" x2="558" y2="165" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="530" y1="210" x2="558" y2="238" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="295" width="720" height="60" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="380" y="320" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Governance and Controls</text>
<text x="380" y="340" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Ownership (RACI) | Internal controls | Audit trail | Restatement policy | Assurance readiness</text>
</svg>

The same architecture can be expressed as a reporting lifecycle:

```mermaid
flowchart TD
    A["Identify stakeholders and information needs"] --> B["Run double and financial materiality assessment"]
    B --> C["Select KPIs and map to frameworks"]
    C --> D["Define metric specifications and owners"]
    D --> E["Collect and ingest source data"]
    E --> F["Validate: completeness, accuracy, consistency"]
    F -->|Fails| E
    F -->|Passes| G["Calculate metrics with versioned factors"]
    G --> H["Review and approval workflow"]
    H --> I["Publish dashboards"]
    H --> J["Publish disclosure report"]
    H --> K["Respond to data requests"]
    I --> L["Collect stakeholder feedback"]
    J --> L
    K --> L
    L --> B
```

### KPI Design and Metric Definitions

#### Characteristics of a good sustainability KPI

- **Defined**: a single written definition, unit, boundary and calculation method.
- **Owned**: a named business owner (accountable) and data steward (responsible).
- **Traceable**: lineage from the published number back to source records.
- **Comparable**: consistent boundaries and baselines over time, with a restatement policy.
- **Decision-relevant**: tied to a target, a risk or a stakeholder question.

#### Core formulas

Greenhouse gas emissions are calculated by multiplying activity data by emission factors:

$$E_{CO_2e} = \sum_{i} A_i \times EF_i$$

where $A_i$ is the activity quantity (for example kWh, litres of fuel, tonne-km) and $EF_i$ is the emission factor for activity $i$ in kgCO2e per unit. Where individual gases are tracked, they are converted using global warming potentials:

$$E_{CO_2e} = \sum_{g} m_g \times GWP_g$$

Emissions intensity normalizes absolute emissions by a business denominator $R$ such as revenue, units produced or employees:

$$I = \frac{E_{CO_2e}}{R}$$

Year-over-year change:

$$\Delta\% = \frac{X_t - X_{t-1}}{X_{t-1}} \times 100$$

A linear reduction pathway from a base year $T_b$ to a target year $T_g$ is:

$$E^{path}_t = E_{base} - \frac{E_{base} - E_{target}}{T_g - T_b}\,(t - T_b)$$

Data completeness for a reporting period:

$$C = \frac{n_{valid}}{n_{expected}} \times 100$$

For digital services, the Software Carbon Intensity (SCI) specification from the Green Software Foundation (standardized as ISO/IEC 21031:2024) gives:

$$SCI = \frac{(E \times I) + M}{R}$$

where $E$ is energy consumed by the software, $I$ is the location-based grid carbon intensity, $M$ is embodied emissions of the hardware, and $R$ is the functional unit (for example per user or per API call).

#### Illustrative KPI catalogue

| Domain | KPI | Unit | Typical audience |
| --- | --- | --- | --- |
| Climate | Scope 1, Scope 2 (location and market), Scope 3 by category | tCO2e | Investors, regulators, buyers |
| Climate | Emissions intensity | tCO2e per EUR million revenue | Investors, board |
| Climate | Progress against validated target | % vs pathway | Board, lenders |
| Energy | Total energy, renewable share | MWh, % | Operations, investors |
| Water | Withdrawal, consumption in water-stressed areas | m3 | Communities, regulators |
| Circularity | Waste generated, diversion rate | tonnes, % | Operations, NGOs |
| Social | Lost-time injury frequency rate | per million hours | Employees, regulators |
| Social | Gender pay gap, training hours | %, hours per FTE | Employees, investors |
| Governance | Supplier code-of-conduct coverage, whistleblowing cases | %, count | Buyers, regulators |
| Digital sustainability | Data-centre PUE, cloud emissions, e-waste, SCI | ratio, tCO2e, tonnes | Board, IT leadership |
| Digital maturity of reporting | Share of KPIs automated, data-quality score | %, score | Internal governance |

#### Metric specification as code

Storing metric definitions in version-controlled configuration enforces consistency and enables automated framework mapping.

```yaml
metric_id: ghg_s1_s2_market_total
name: Total Scope 1 and Scope 2 emissions (market-based)
unit: tCO2e
definition: >
  Sum of direct emissions from owned or controlled sources and indirect emissions
  from purchased electricity, steam, heat and cooling, using the market-based method.
boundary: operational_control
calculation: sum(activity_value * emission_factor_kgco2e) / 1000
emission_factor_source: published_factor_set_versioned
frequency: monthly
owner: Head of Sustainability
data_steward: Sustainability Data Analyst
source_systems: [erp_energy_invoices, meter_platform, fleet_fuel_cards]
quality_rules:
  - completeness >= 98
  - no_negative_values
  - unit_consistency
framework_mapping:
  GRI: [305-1, 305-2]
  ISSB: IFRS S2 cross-industry GHG metric
  ESRS: climate change GHG emissions datapoint
assurance_status: limited_assurance_in_scope
```

[Unverified: datapoint identifiers for the revised ESRS may differ from those of the first ESRS set, so mappings should be validated against the current taxonomy.]

### Data Model and Calculation Layer

A dimensional (star) schema is a common pattern for reporting: fact tables for activity and calculated emissions, plus conformed dimensions for time, site, entity, emission factor and metric.

**Example**: Annual emissions with year-over-year change, using only approved data.

```sql
WITH approved AS (
    SELECT
        d.reporting_year,
        f.site_id,
        f.scope,
        f.activity_value * ef.factor_kgco2e_per_unit AS kgco2e
    FROM fact_activity f
    JOIN dim_date d              ON f.date_key = d.date_key
    JOIN dim_emission_factor ef  ON f.factor_key = ef.factor_key
    WHERE f.quality_status = 'APPROVED'
),
yearly AS (
    SELECT reporting_year, SUM(kgco2e) / 1000.0 AS total_tco2e
    FROM approved
    GROUP BY reporting_year
),
with_prior AS (
    SELECT
        reporting_year,
        total_tco2e,
        LAG(total_tco2e) OVER (ORDER BY reporting_year) AS prior_tco2e
    FROM yearly
)
SELECT
    reporting_year,
    ROUND(total_tco2e, 1) AS total_tco2e,
    ROUND(100.0 * (total_tco2e - prior_tco2e) / NULLIF(prior_tco2e, 0), 2) AS yoy_pct
FROM with_prior
ORDER BY reporting_year;
```

Key design practices:

- **Version emission factors** with effective dates, so restating a prior year uses the factor set that applied (or is explicitly re-run under a documented restatement).
- **Keep a `quality_status` flag** (for example `RAW`, `VALIDATED`, `APPROVED`, `ESTIMATED`) and let dashboards filter or label by it.
- **Store estimates separately from measurements** and flag the estimation method, which matters particularly for Scope 3.
- **Use a semantic or metrics layer** (for example dbt metrics, a BI semantic model) so that every dashboard computes a KPI identically.

### Worked Example: KPI Computation and Pathway Tracking

A manufacturer sets a target of a 42% absolute reduction in Scope 1 and 2 (market-based) emissions by 2030 against a 2022 baseline.

```python
import pandas as pd
import plotly.graph_objects as go

df = pd.DataFrame({
    "year":     [2022, 2023, 2024, 2025],
    "scope1":   [4200, 4050, 3900, 3700],   # tCO2e
    "scope2":   [6100, 5600, 4900, 4300],   # tCO2e, market-based
    "revenue":  [310, 325, 340, 360],       # EUR million
})

df["total"] = df["scope1"] + df["scope2"]
df["intensity"] = df["total"] / df["revenue"]                     # tCO2e per EUR million
df["yoy_pct"] = df["total"].pct_change() * 100
base_year, target_year, reduction = 2022, 2030, 0.42

base_total = df.loc[df["year"] == base_year, "total"].iloc[0]
target_total = base_total * (1 - reduction)
step = (base_total - target_total) / (target_year - base_year)
df["pathway"] = base_total - step * (df["year"] - base_year)
df["status"] = (df["total"] <= df["pathway"]).map({True: "On track", False: "Off track"})
df["vs_base_pct"] = (df["total"] / base_total - 1) * 100

print(df.round(2).to_string(index=False))

fig = go.Figure()
fig.add_bar(x=df["year"], y=df["scope1"], name="Scope 1")
fig.add_bar(x=df["year"], y=df["scope2"], name="Scope 2 (market-based)")
fig.add_scatter(x=df["year"], y=df["pathway"], name="Target pathway", mode="lines+markers")
fig.update_layout(
    barmode="stack",
    title="Scope 1 and 2 emissions vs target pathway (tCO2e)",
    yaxis_title="tCO2e",
    yaxis_rangemode="tozero",
)
fig.show()
```

**Output** (derived values, rounded):

| year | total (tCO2e) | intensity (tCO2e per EUR m) | yoy_pct | pathway (tCO2e) | status | vs_base_pct |
| --- | --- | --- | --- | --- | --- | --- |
| 2022 | 10300 | 33.23 | n/a | 10300.00 | On track | 0.00 |
| 2023 | 9650 | 29.69 | -6.31 | 9759.25 | On track | -6.31 |
| 2024 | 8800 | 25.88 | -8.81 | 9218.50 | On track | -14.56 |
| 2025 | 8000 | 22.22 | -9.09 | 8677.75 | On track | -22.33 |

The target for 2030 is $10300 \times 0.58 = 5974$ tCO2e, giving a linear annual reduction of about 540.75 tCO2e. In 2025, emissions are about 678 tCO2e below the pathway. The dashboard should still show the absolute figures alongside intensity, because intensity can fall while absolute emissions rise if revenue grows faster.

### Dashboard Design Principles

1. **Start from the question, not the data.** Each dashboard page should answer a stated stakeholder question, such as "Are we on track for our 2030 target?".
2. **Create a visual hierarchy.** Headline KPIs at the top, trends and breakdowns in the middle, detail tables at the bottom.
3. **Show context, not just values.** Every KPI needs a comparison: prior period, baseline, target or peer benchmark.
4. **Show absolute and normalized values together.** This prevents misleading impressions from intensity-only views.
5. **Label data status.** Mark figures as *Assured*, *Reviewed*, *Provisional* or *Estimated*, and show the period and boundary.
6. **Communicate uncertainty.** Use ranges or annotations for estimated Scope 3 and survey-based figures.
7. **Use consistent units, scales and definitions.** Put units in titles and axis labels.
8. **Design for accessibility.** Aim for WCAG 2.2 contrast levels (at least 4.5:1 for normal text and 3:1 for graphical objects). Do not use red and green alone to signal status; add icons or text.
9. **Limit cognitive load.** Roughly five to nine primary visuals per page; use drill-through for detail.
10. **Enable traceability.** A "definition and source" panel for every KPI supports trust and audit.

#### Chart selection guide

| Analytical task | Recommended visual | Avoid |
| --- | --- | --- |
| Trend over time | Line or column chart with target line | Truncated axes that exaggerate change |
| Part-to-whole (emissions by scope) | Stacked column or treemap | Pie charts with many slices |
| Ranking (sites, suppliers) | Sorted horizontal bar | 3D charts |
| Progress to target | Bullet chart, pathway line chart | Speedometer gauges with little context |
| Geographic distribution (water risk) | Choropleth or symbol map | Maps that hide scale or normalization |
| Distribution and outliers | Box plot, histogram | Averages with no spread |
| Flow (energy or material balance) | Sankey diagram | Dense, unlabelled flows |
| Compliance status | Matrix or heat table with text labels | Colour-only status |

#### Dashboard types and examples

| Dashboard | Audience | Content | Refresh |
| --- | --- | --- | --- |
| Executive ESG scorecard | Board, C-suite | 10 to 15 headline KPIs, target status, top risks, exceptions | Monthly or quarterly |
| Operational site dashboard | Plant and facility managers | Energy, water, waste, safety by site and line, anomaly alerts | Daily or hourly |
| Regulatory readiness tracker | Reporting team, auditors | Datapoint completeness, open data gaps, control status, sign-off progress | Weekly during close |
| Investor and lender pack | Capital markets | Framework-aligned KPIs, history, restatements, assurance scope | Annual with interim updates |
| Supplier performance portal | Procurement, suppliers | Questionnaire status, supplier emissions data, corrective actions | Continuous |
| Public transparency page | Public, NGOs, media | Plain-language headline metrics, downloadable data | Annual or quarterly |
| Digital sustainability view | CIO, FinOps and GreenOps teams | Cloud emissions, PUE, utilization, SCI per service, e-waste | Weekly |

#### Executive scorecard wireframe

```text
+----------------------------------------------------------------------------------+
| ESG SCORECARD  |  Period: FY2025  |  Boundary: Operational control  | Status: Draft|
+--------------+--------------+--------------+--------------+----------------------+
| Scope 1+2    | Intensity    | Renewable    | LTIFR        | Target progress      |
| 8,000 tCO2e  | 22.2 /EURm   | 54% of MWh   | 0.9          | Ahead of pathway     |
| -9.1% YoY    | -14.2% YoY   | +6 pts       | -0.2         | [bullet chart]       |
+--------------+--------------+--------------+--------------+----------------------+
| Emissions trend vs pathway (stacked)       | Emissions by site (ranked bar)      |
+--------------------------------------------+-------------------------------------+
| Scope 3 by category (est., range shown)    | Exceptions: sites with data gaps    |
+--------------------------------------------+-------------------------------------+
| Data status legend: Assured | Reviewed | Provisional | Estimated   [Definitions]  |
+----------------------------------------------------------------------------------+
```

### Data Quality, Controls and Assurance

#### Data quality dimensions

| Dimension | Check | Example rule |
| --- | --- | --- |
| Completeness | All expected sites and periods present | $C \ge 98\%$ before publication |
| Accuracy | Values match source documents | Sample invoices reconciled to meter data |
| Consistency | Same definitions across sites and periods | Units normalized to kWh, tonnes, m3 |
| Timeliness | Data arrives before close deadline | Late-data alerts at working day 5 |
| Validity | Values within plausible ranges | Reject negative consumption, flag spikes beyond a statistical threshold |
| Uniqueness | No double counting | Deduplicate invoices and meters |

#### Internal control over sustainability reporting

Controls mirror financial-reporting practice: documented process narratives, key controls (reconciliations, review sign-offs, access controls), segregation of duties, and evidence retention. A RACI matrix for each KPI clarifies who collects, who reviews and who approves.

#### Assurance

External assurance increases stakeholder trust. Practitioners commonly apply standards such as ISAE 3000 (Revised), ISAE 3410 (for GHG statements) and the IAASB's ISSA 5000, a general standard for sustainability assurance. The original CSRD envisaged limited assurance with a possible later move to reasonable assurance; verify how the final Omnibus text and national transposition treat assurance. [Unverified: effective dates for ISSA 5000 and national assurance requirements vary by jurisdiction.] For dashboards, show the assurance status of each metric explicitly, since a live dashboard commonly includes figures outside the assured reporting period.

#### Restatements and change management

Define in advance when prior-period data is restated (for example, structural change above a materiality threshold, discovery of a material error, methodology or emission-factor change). Retain the original and restated values with a reason code, and surface a "restated" marker in dashboards.

### Digital Enablement and Tooling

| Capability | Typical technology options (illustrative, not an endorsement) |
| --- | --- |
| Ingestion and orchestration | Airbyte, Fivetran, Apache Airflow, cloud-native ETL services |
| Storage and transformation | Cloud data warehouses, lakehouses, dbt |
| BI and visualization | Power BI, Tableau, Looker, Apache Superset, Metabase, Grafana |
| Sustainability and ESG platforms | Specialized carbon accounting and disclosure-management software |
| Document and disclosure management | Workiva and comparable tools for narrative and tagged output |
| Digital tagging | ESRS digital taxonomy (XBRL) from EFRAG, ISSB Taxonomy, ESEF-style inline tagging for filings |
| Cloud emissions | Provider carbon footprint tools, open-source cloud carbon tools |

Practical architecture guidance:

- Prefer **APIs and automated pipelines** over spreadsheet consolidation for recurring metrics.
- Use **role-based access control** and row-level security so that supplier-, site- or region-specific users see only their data.
- Keep **audit logs** of data changes and approvals.
- Treat **metric definitions, mappings and report templates as code** in version control, with peer review and release tags for each reporting cycle.
- For machine-readable filings, plan **tagging early**: a taxonomy-aware data model reduces rework at publication.

### Digital Maturity Model for Stakeholder Reporting

| Level | Description | Typical characteristics |
| --- | --- | --- |
| 1. Ad hoc | Manual, spreadsheet-based, one-off | Different numbers in different documents, no owners |
| 2. Repeatable | Standard templates and calendar | Central consolidation, partial controls |
| 3. Defined | Documented KPIs, central warehouse, framework mapping | Named owners, basic dashboards, internal review |
| 4. Managed | Automated pipelines, quality monitoring, assurance-ready | Lineage, version control, role-based dashboards, tagged output |
| 5. Optimized | Near-real-time, predictive and integrated with finance | Scenario analysis, target-linked incentives, continuous controls, stakeholder feedback loops |

An assessment can score each dimension (strategy, data, process, technology, people, governance) from 1 to 5 and prioritize the largest gaps against regulatory and stakeholder pressures.

### Sustainability of the Reporting Stack Itself

Dashboards and data platforms consume energy. Reasonable measures include:

- Scheduling heavy refreshes in lower-carbon time windows or regions where feasible.
- Using incremental refresh and query caching instead of full reloads.
- Retiring unused dashboards and datasets (data minimization).
- Right-sizing compute and enabling auto-suspend on warehouses.
- Tracking the footprint of the reporting platform using the SCI approach.

### Avoiding Misleading Reporting

| Risk | Example | Mitigation |
| --- | --- | --- |
| Selective baselines | Choosing a baseline year with unusually high emissions | Document baseline rationale; show multiple periods |
| Intensity-only presentation | Showing falling intensity while absolute emissions rise | Display absolute and intensity together |
| Boundary shifts | Excluding a high-emitting site without disclosure | Disclose boundary changes and restate comparables |
| Offsets obscuring gross emissions | Reporting net figures without gross | Report gross emissions first, then removals and credits separately |
| Hidden estimation | Presenting modelled Scope 3 as measured | Label estimates and show methodology and uncertainty |
| Visual distortion | Truncated axes, cherry-picked ranges | Use zero-based axes for bars, consistent scales |
| Unsubstantiated claims | Marketing statements not backed by data | Route public claims through a review process linked to the metric layer |

Regulators in several jurisdictions are tightening rules on environmental claims (for example in EU consumer-protection law). [Unverified: specific application dates and national implementations vary.] Consult legal counsel on claims in customer-facing dashboards and communications.

### Stakeholder Engagement and Feedback

Reporting is iterative. Mature programs:

- Run **stakeholder surveys and usability tests** on dashboards and reports.
- Track **usage analytics** (which pages are used, which are ignored).
- Maintain a **data request log** to find recurring asks that should become standard outputs.
- Review materiality and KPI selection at least annually and after major events (acquisitions, regulation changes, incidents).
- Provide a **contact channel and methodology notes** so stakeholders can challenge or clarify figures.

### Annual Reporting Calendar (Illustrative)

| Phase | Activities |
| --- | --- |
| Plan (Q4 prior year) | Confirm scope and boundaries, update materiality, freeze metric definitions and factor sets |
| Collect (monthly or quarterly) | Ingest data, run automated quality checks, resolve exceptions |
| Close (weeks 1 to 6 after year end) | Final calculations, restatement assessment, internal reviews |
| Assure (weeks 6 to 10) | Auditor testing, remediation of findings, management representation |
| Publish (aligned with annual report) | Disclosure document, tagged filing, public dashboard refresh |
| Respond (ongoing) | CDP and rating-agency submissions, buyer and lender data requests |
| Review (post-publication) | Lessons learned, backlog for pipeline and control improvements |

### Implementation Checklist

1. Map stakeholders and the decisions each makes with sustainability data.
2. Confirm which regulations and voluntary frameworks apply, with legal input.
3. Complete a materiality assessment and document the outcome.
4. Define KPIs in a metric catalogue with owners, boundaries and framework mappings.
5. Build or consolidate a governed data platform with quality rules and lineage.
6. Version emission factors and calculation logic.
7. Design dashboards per audience, with status labels and definitions.
8. Establish controls, review workflows and an assurance-readiness plan.
9. Pilot with a small set of KPIs; expand iteratively.
10. Monitor usage, collect feedback, and refine annually.

**Key Points**

- Stakeholder reporting succeeds when each output answers a specific stakeholder question, filtered through materiality.
- A single governed metric layer feeding both dashboards and formal disclosures prevents inconsistent numbers and reduces compliance effort.
- Always present absolute values with normalized intensities, and show baselines, targets and data status.
- Regulation is moving quickly: the EU narrowed CSRD scope through the Omnibus process, the ISSB standards continue to spread through jurisdictional adoption, and voluntary standards such as VSME fill the gap for smaller companies. Verify current requirements before committing to a design.
- Controls, lineage, versioning and assurance readiness are what make a dashboard trustworthy rather than merely attractive.
- Digital maturity in reporting is measurable, from manual spreadsheets to automated, tagged, near-real-time pipelines.

**Conclusion**

Effective stakeholder reporting combines three disciplines: relevance (materiality and audience design), rigor (data quality, controls and assurance) and usability (clear, accessible, honest dashboards). Organizations that invest in a shared metric layer and automated pipelines can serve regulators, investors, customers and the public from one source of truth, adapt more quickly to regulatory change, and use sustainability data to steer decisions instead of merely reporting after the fact.

**Next Steps**

- Perform a stakeholder and information-needs mapping workshop.
- Draft a metric catalogue for 10 to 15 priority KPIs with owners and framework mappings.
- Prototype an executive scorecard and a site-level operational dashboard on a governed dataset.
- Run a reporting-maturity self-assessment and prioritize the largest gaps.

**Related Topics**

- Double materiality assessment methodology
- GHG Protocol Scope 1, 2 and 3 accounting
- ESRS, IFRS S1 and IFRS S2 disclosure requirements and interoperability
- Digital tagging with XBRL and the ESRS and ISSB taxonomies
- Internal control over sustainability reporting and assurance standards
- Data quality management and data lineage
- Science-based targets and transition plan disclosure
- VSME and supply-chain data collection
- Green software and digital carbon footprint measurement (SCI)
- Data visualization accessibility and ethical charting practices