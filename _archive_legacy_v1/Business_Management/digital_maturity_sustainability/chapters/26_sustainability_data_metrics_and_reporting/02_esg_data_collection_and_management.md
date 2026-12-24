## ESG Data Collection and Management


### Overview

ESG data collection and management is the discipline of identifying, sourcing, validating, storing, governing, and distributing environmental, social, and governance data so it can support decisions, regulatory disclosure, investor reporting, and independent assurance. In a digital maturity context, it is the shift from spreadsheet-and-email collection to a governed, automated, auditable data supply chain that treats sustainability data with the same rigor as financial data.

**Key Points**

- ESG data is heterogeneous: metered quantities, financial transactions, HR records, policies, narrative disclosures, and third-party estimates all coexist.
- Disclosure-grade ESG data must be traceable (lineage), repeatable (documented methods), and controlled (internal controls), because it increasingly falls under external assurance.
- Most reporting failures trace back to weak data foundations (inconsistent boundaries, unclear ownership, undocumented estimates), not to the reporting templates themselves.
- Automation raises both speed and risk; controls must scale with it.

---

### ESG Data Domains

| Pillar | Example metric families | Typical source systems | Data character |
| --- | --- | --- | --- |
| Environmental | Scope 1/2/3 GHG emissions, energy, water withdrawal and discharge, waste by type and disposal route, biodiversity-sensitive sites, pollutants | Utility meters, BMS/SCADA, ERP (fuel, purchasing), fleet telematics, travel platforms, supplier portals | Quantitative, high-volume, time-series |
| Social | Headcount, turnover, pay equity metrics, training hours, health and safety incidents (e.g., TRIR, LTIFR), human rights due diligence findings, supply chain labor audits | HRIS, payroll, EHS systems, audit platforms, grievance tools | Mixed, privacy-sensitive |
| Governance | Board composition, ethics and anti-corruption training, whistleblowing cases, political contributions, policy inventory, data security incidents | Corporate secretary tools, GRC platforms, legal case management | Often qualitative or categorical |
| Cross-cutting | Taxonomy-aligned revenue, CapEx, OpEx; transition plan metrics; materiality assessment results | Finance systems, strategy documents, stakeholder surveys | Mixed, judgment-heavy |

---

### Drivers: Frameworks and Regulation

ESG data requirements are shaped by overlapping frameworks. The data platform should model requirements at the data-point level and map each data point to multiple frameworks, rather than building one pipeline per framework.

| Framework or regulation | Nature | Data implication |
| --- | --- | --- |
| GHG Protocol (Corporate Standard, Scope 2 Guidance, Scope 3 Standard) | Accounting standard | Organizational and operational boundaries, activity data, emission factors, dual Scope 2 reporting |
| ESRS (EU) under CSRD | Mandatory EU standard for in-scope entities | Data-point-level requirements, double materiality, digital tagging (XBRL), assurance |
| IFRS S1 and S2 (ISSB) | Global baseline, adopted jurisdiction by jurisdiction | Climate-related financial disclosures, industry-based metrics |
| GRI Standards | Impact-focused voluntary standard | Stakeholder-oriented impact metrics |
| SASB industry standards (now maintained within ISSB) | Industry-specific metrics | Sector metric sets |
| CDP | Disclosure platform | Annual questionnaires on climate, water, forests |
| EU Taxonomy, SFDR | Classification and investor disclosure | Activity-level eligibility and alignment data, principal adverse impact indicators |
| PCAF | Financial-sector standard | Financed emissions with data quality scores |

**Regulatory status note (verify before relying on it).** The EU regulatory landscape was changing in 2026. Secondary sources report that the Omnibus I package narrowed the scope of CSRD to companies with more than 1,000 employees and more than €450 million in annual net turnover, with separate thresholds for non-EU undertakings (the CSRD thresholds were raised to firms with more than 1,000 employees and above 450 million euros in annual net turnover). The amending act was published as Directive (EU) 2026/470 in February 2026 (publication in the Official Journal on 26 February 2026). Revised, simplified ESRS were also in progress, and one presentation describes three optional approaches to applying ESRS for FY2026 (entities have three options for ESRS application in FY 2026). Exact dates, thresholds, datapoint counts, and national transposition details vary across secondary sources and are [Unverified] here; confirm them against the Official Journal, European Commission, and EFRAG publications. Regardless of scope changes, voluntary reporting, customer questionnaires, and lender requirements keep the data requirements alive. [omnibus i csrd and cs3d simplification council of european union adopts final text t simplify sustainability reporting and due diligence requirements +2](https://www.regulationtomorrow.com/2026/02/omnibus-i-csrd-and-cs3d-simplification-council-of-european-union-adopts-final-text-t-simplify-sustainability-reporting-and-due-diligence-requirements/)

---

### Data Lifecycle and Reference Architecture

The ESG data lifecycle has six stages: **define, collect, validate, store and calculate, govern and assure, and disclose and use**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-labelledby="esgArchTitle">
<title id="esgArchTitle">ESG Data Management Reference Architecture (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">ESG Data Management Reference Architecture (svg_diagram)</text>
<rect x="20" y="50" width="160" height="330" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="100" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">1. Sources</text>
<text x="100" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Utility meters / IoT</text>
<text x="100" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">ERP / Procurement</text>
<text x="100" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">HRIS / Payroll</text>
<text x="100" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">EHS / Fleet / Travel</text>
<text x="100" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Supplier portals</text>
<text x="100" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Documents / PDFs</text>
<text x="100" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Third-party datasets</text>
<text x="100" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Manual templates</text>
<rect x="215" y="50" width="160" height="330" rx="8" fill="#e9f7ef" stroke="#2f855a" />
<text x="295" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">2. Ingestion</text>
<text x="295" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">API connectors</text>
<text x="295" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Batch / file loads</text>
<text x="295" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Stream (IoT)</text>
<text x="295" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Document extraction</text>
<text x="295" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Data-entry workflows</text>
<text x="295" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-style="italic" fill="#1a1a1a">Raw / landing zone</text>
<rect x="410" y="50" width="200" height="330" rx="8" fill="#fff7e6" stroke="#c05621" />
<text x="510" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">3. Core ESG Platform</text>
<text x="510" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Validation and DQ rules</text>
<text x="510" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Master data (entities, sites)</text>
<text x="510" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Emission factor library</text>
<text x="510" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Calculation engine</text>
<text x="510" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Estimation / gap-filling</text>
<text x="510" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Versioned metric store</text>
<text x="510" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Lineage and audit log</text>
<text x="510" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Approval workflow</text>
<rect x="645" y="50" width="235" height="330" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="762" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">4. Consumption</text>
<text x="762" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Regulatory reports (ESRS, ISSB)</text>
<text x="762" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Digital tagging (XBRL)</text>
<text x="762" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Investor / CDP questionnaires</text>
<text x="762" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Internal dashboards / targets</text>
<text x="762" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Customer data requests</text>
<text x="762" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Assurance evidence packs</text>
<polygon points="185,215 210,215 210,208 225,218 210,228 210,221 185,221" fill="#4a5568" />
<polygon points="380,215 405,215 405,208 420,218 405,228 405,221 380,221" fill="#4a5568" />
<polygon points="615,215 640,215 640,208 655,218 640,228 640,221 615,221" fill="#4a5568" />
<rect x="20" y="395" width="860" height="60" rx="8" fill="#edf2f7" stroke="#4a5568" />
<text x="450" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cross-cutting governance layer</text>
<text x="450" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ownership (RACI) | Data catalogue | Internal controls | Access and privacy | Retention | Change management</text>
</svg>

**Mermaid view of the collection-to-disclosure workflow**

```mermaid
flowchart TD
    A[Define data requirements and boundaries] --> B[Map data points to sources and owners]
    B --> C[Collect: API, file, IoT, manual]
    C --> D{Automated validation}
    D -- Fail --> E[Return to data owner with issue ticket]
    E --> C
    D -- Pass --> F[Apply emission factors and calculation methods]
    F --> G[Estimate and gap-fill with documented method]
    G --> H{Review and approval}
    H -- Rejected --> E
    H -- Approved --> I[Lock period and version dataset]
    I --> J[Disclose: reports, questionnaires, dashboards]
    I --> K[Assurance evidence pack]
    J --> L[Feedback: restatements, new requirements]
    L --> A
```

---

### Step 1: Defining Scope and Boundaries

Before collecting anything, define what is being measured and for whom.

**Organizational boundary.** The GHG Protocol allows three consolidation approaches: *equity share*, *financial control*, and *operational control*. The choice must be applied consistently across all sites and years, and changes trigger base-year recalculation policies.

**Reporting boundary and period.** Define the legal entities, sites, and value chain tiers covered, and align the reporting period with financial reporting where possible.

**Materiality-driven data scoping.** Under double materiality (impact materiality and financial materiality), the topics that are material determine which data points must be collected. Maintain a *requirements register* (one row per data point) with these attributes:

| Attribute | Example |
| --- | --- |
| Data point ID | `E1-6-01` (internal convention) |
| Definition | Gross Scope 1 GHG emissions (tCO2e) |
| Frameworks mapped | ESRS, GRI, CDP, ISSB (as applicable) |
| Unit and precision | tonnes CO2e, 2 decimals |
| Owner | Head of Facilities |
| Source system | Fuel purchases (ERP), fleet telematics |
| Frequency | Monthly |
| Method reference | Internal methodology document v3.1 |
| Assurance level targeted | Limited |

---

### Step 2: Data Collection Methods

| Method | Description | Strengths | Risks |
| --- | --- | --- | --- |
| System integration (API/ELT) | Scheduled pulls from ERP, HRIS, EHS | Repeatable, traceable, scalable | Source data may not be fit for ESG purposes (e.g., fuel booked as generic expense) |
| IoT and smart metering | Interval data from meters and sensors | High granularity, near real time | Sensor drift, gaps, calibration records needed |
| Structured templates | Standardized spreadsheets or web forms for sites | Fast to start, flexible | Version sprawl, manual errors, weak lineage |
| Supplier questionnaires and portals | Primary data from suppliers | Enables primary-data-based Scope 3 | Low response rates, inconsistent methods |
| Document extraction | OCR and language-model extraction from invoices, bills, certificates | Reduces keying effort | Extraction errors; human verification is required [Inference: accuracy varies by document quality and model] |
| Third-party datasets | Emission factors, grid mixes, ESG ratings, geospatial data | Fills gaps cheaply | Licensing, vintage, methodology opacity |
| Surveys and interviews | Social, culture, stakeholder inputs | Captures perception data | Sampling bias, response bias |

**Design principle: prefer data nearest to the source of truth.** Metered utility data beats invoice data, which beats spend-derived estimates. Record the data's *origin type* as a field so it can feed data quality scoring.

---

### Step 3: Data Modeling

A dimensional model with an explicit separation between **activity data** (what happened) and **emission factors** (how it converts) keeps calculations auditable and allows recalculation when factors are updated.

**Example: core relational schema (simplified)**

```sql
CREATE TABLE dim_entity (
    entity_id        VARCHAR(20) PRIMARY KEY,
    legal_name       VARCHAR(200) NOT NULL,
    parent_entity_id VARCHAR(20),
    control_type     VARCHAR(20),        -- e.g., 'operational', 'financial', 'equity'
    equity_share_pct DECIMAL(5,2),
    valid_from       DATE NOT NULL,
    valid_to         DATE
);

CREATE TABLE dim_site (
    site_id     VARCHAR(20) PRIMARY KEY,
    entity_id   VARCHAR(20) REFERENCES dim_entity(entity_id),
    site_name   VARCHAR(200),
    country     CHAR(2),
    grid_region VARCHAR(50),
    site_type   VARCHAR(50)
);

CREATE TABLE dim_emission_factor (
    factor_id     VARCHAR(30) PRIMARY KEY,
    activity_type VARCHAR(50) NOT NULL,
    unit          VARCHAR(20) NOT NULL,
    ghg_gas       VARCHAR(10) NOT NULL,   -- CO2, CH4, N2O or 'CO2e' aggregate
    factor_value  DECIMAL(18,8) NOT NULL,
    gwp_basis     VARCHAR(10),            -- e.g., 'AR5', 'AR6'
    source_name   VARCHAR(100) NOT NULL,
    source_year   INT NOT NULL,
    region        VARCHAR(50),
    valid_from    DATE NOT NULL,
    valid_to      DATE
);

CREATE TABLE fact_activity_data (
    record_id      BIGINT PRIMARY KEY,
    site_id        VARCHAR(20) REFERENCES dim_site(site_id),
    period_start   DATE NOT NULL,
    period_end     DATE NOT NULL,
    activity_type  VARCHAR(50) NOT NULL,
    quantity       DECIMAL(18,4) NOT NULL,
    unit           VARCHAR(20) NOT NULL,
    origin_type    VARCHAR(30) NOT NULL,   -- 'metered','invoice','estimated','supplier_primary','spend_based'
    source_system  VARCHAR(50) NOT NULL,
    source_ref     VARCHAR(100),           -- document or transaction id
    submitted_by   VARCHAR(100),
    submitted_at   TIMESTAMP NOT NULL,
    approval_status VARCHAR(20) NOT NULL,
    dataset_version INT NOT NULL
);

CREATE TABLE fact_emissions (
    emission_id    BIGINT PRIMARY KEY,
    record_id      BIGINT REFERENCES fact_activity_data(record_id),
    factor_id      VARCHAR(30) REFERENCES dim_emission_factor(factor_id),
    scope          SMALLINT NOT NULL,
    scope3_category SMALLINT,
    method         VARCHAR(30),            -- 'location_based','market_based','spend_based', etc.
    tco2e          DECIMAL(18,6) NOT NULL,
    calculated_at  TIMESTAMP NOT NULL,
    calc_version   VARCHAR(20) NOT NULL
);
```

**Modeling guidance**

- Keep **bi-temporal** awareness: *reporting period* (when the activity occurred) versus *transaction time* (when it was recorded or restated).
- Store **units explicitly** and convert through a controlled unit library. Never infer units from column names.
- Version the **dataset** and the **calculation logic** separately, so a restatement can be explained as a data change, a factor change, or a method change.
- Model **entity hierarchy with validity dates** so acquisitions, divestments, and control changes are reproducible.

---

### Step 4: Calculation Fundamentals

**Core activity-based equation**

$$E = A \times EF$$

where $E$ is emissions, $A$ is activity data (e.g., kWh, litres, tonne-km), and $EF$ is the emission factor in mass of gas per unit of activity.

**Converting multiple gases to CO2-equivalent**

$$E_{CO_2e} = \sum_{i} m_i \times GWP_i$$

where $m_i$ is the mass of gas $i$ and $GWP_i$ is its global warming potential over a chosen time horizon (commonly 100 years) from a stated IPCC assessment report. Record the GWP basis (e.g., AR5 or AR6) because values differ between reports and affect totals.

**Scope 2: dual reporting**

- **Location-based:** $E_{loc} = \sum (\text{kWh}_{grid} \times EF_{grid\,average})$
- **Market-based:** $E_{mkt} = \sum (\text{kWh}_{contracted} \times EF_{supplier\,or\,instrument}) + \sum (\text{kWh}_{unspecified} \times EF_{residual\,mix})$

Market-based accounting requires evidence of contractual instruments (e.g., certificates, PPAs) that meet quality criteria, so the data model must hold instrument metadata (type, vintage, volume, retirement proof).

**Scope 3 calculation approaches (by data quality, high to low in general)**

| Approach | Equation sketch | Typical use |
| --- | --- | --- |
| Supplier-specific | $E = \text{units purchased} \times \text{supplier product footprint}$ | Strategic suppliers with primary data |
| Average-data | $E = \text{physical quantity} \times EF_{avg}$ | Materials, waste, transport by mass or distance |
| Spend-based | $E = \text{spend} \times EF_{EEIO}$ | Early maturity, broad coverage |
| Hybrid | Mix of the above by supplier tier | Practical middle ground |

EEIO means environmentally extended input-output factors, typically expressed per currency unit and tied to a specific currency and base year. Inflation and currency adjustment is a required step, not an optional one.

**Boundary-sensitive aggregation for equity-share reporting**

$$E_{reported} = \sum_{j} s_j \times E_j$$

where $s_j$ is the equity share (or 1 or 0 under control approaches) for entity $j$.

---

### Step 5: Data Quality Management

**Data quality dimensions for ESG**

| Dimension | Question | Example check |
| --- | --- | --- |
| Completeness | Is every in-scope site and period present? | Expected site-month combinations vs. received |
| Accuracy | Does it reflect reality? | Reconcile electricity kWh to invoices |
| Consistency | Do values agree across systems and periods? | Headcount in HRIS equals headcount in the social report |
| Timeliness | Was it available when needed? | Submission lag vs. close calendar |
| Validity | Does it conform to format and range rules? | Unit in allowed list, non-negative values |
| Uniqueness | Are there duplicates? | Duplicate invoice numbers |
| Traceability | Can the number be traced to evidence? | Source reference populated and retrievable |
| Comparability | Are methods stable across periods? | Same boundary and factor set unless restated |

**Metric formulas**

Completeness rate:

$$C = \frac{N_{received}}{N_{expected}}$$

Weighted data quality score for a record or metric:

$$DQS = \sum_{k=1}^{n} w_k \cdot s_k, \quad \sum_{k=1}^{n} w_k = 1$$

where $s_k$ is the score (e.g., 1 to 5) on dimension $k$ and $w_k$ is the weight set by policy.

**PCAF-style attribution and quality weighting (financial institutions)**

$$AF_i = \frac{\text{Outstanding amount}_i}{EVIC_i}, \qquad E_{financed} = \sum_i AF_i \times E_i$$

PCAF uses a 1 to 5 data quality score where lower numbers indicate higher-quality (more verified, primary) data; a portfolio-level score is typically weighted by financed emissions or exposure. Confirm the current methodology text before applying.

**Validation rule catalogue**

| Rule type | Example | Action on failure |
| --- | --- | --- |
| Schema | Required fields present | Reject |
| Domain | `unit` in allowed set for `activity_type` | Reject |
| Range | Electricity per site-month within historical band | Flag for review |
| Period-over-period | Change greater than a set percentage vs. prior month | Flag with explanation required |
| Cross-source | Fuel litres vs. fuel spend implies plausible price | Flag |
| Reconciliation | Sum of site data equals consolidated total | Block close |
| Evidence | Source reference exists for manually entered values | Warn or block, by policy |

**Example: Python validation and calculation pipeline**

```python
import pandas as pd

ALLOWED_UNITS = {
    "electricity": {"kWh"},
    "natural_gas": {"m3"},
    "diesel": {"L"},
}

activity = pd.DataFrame({
    "facility_id": ["F001", "F001", "F001"],
    "period": ["2026-01", "2026-01", "2026-01"],
    "activity_type": ["electricity", "natural_gas", "diesel"],
    "quantity": [120000, 15000, 4000],
    "unit": ["kWh", "m3", "L"],
    "scope": [2, 1, 1],
    "origin_type": ["metered", "invoice", "invoice"],
})

# Illustrative factors only; use a documented, current source in practice.
factors = pd.DataFrame({
    "activity_type": ["electricity", "natural_gas", "diesel"],
    "unit": ["kWh", "m3", "L"],
    "ef_kgco2e_per_unit": [0.40, 2.02, 2.68],
    "factor_source": ["grid_avg_illustrative", "gas_illustrative", "diesel_illustrative"],
})

def validate(df: pd.DataFrame) -> pd.DataFrame:
    issues = []
    for i, row in df.iterrows():
        if row["quantity"] < 0:
            issues.append((i, "negative_quantity"))
        allowed = ALLOWED_UNITS.get(row["activity_type"], set())
        if row["unit"] not in allowed:
            issues.append((i, f"invalid_unit:{row['unit']}"))
    return pd.DataFrame(issues, columns=["row", "issue"])

issues = validate(activity)
assert issues.empty, issues

result = activity.merge(factors, on=["activity_type", "unit"], how="left", validate="m:1")
assert result["ef_kgco2e_per_unit"].notna().all(), "Missing emission factor"

result["tco2e"] = result["quantity"] * result["ef_kgco2e_per_unit"] / 1000.0
print(result.groupby("scope")["tco2e"].sum())
```

**Output**



```
scope
1    41.02
2    48.00
Name: tco2e, dtype: float64
```

The arithmetic: electricity $120000 \times 0.40 / 1000 = 48.00$ t; gas $15000 \times 2.02 / 1000 = 30.30$ t; diesel $4000 \times 2.68 / 1000 = 10.72$ t; Scope 1 total $30.30 + 10.72 = 41.02$ t. The factor values are illustrative placeholders, not authoritative; behavior of `merge` options may vary slightly across pandas versions.

---

### Step 6: Estimation and Gap-Filling

Missing data is inevitable. The key is to estimate *transparently*.

| Technique | Use | Example |
| --- | --- | --- |
| Interpolation or carry-forward | Short meter outages | Fill a missing week from adjacent weeks |
| Proxy or intensity-based | Sites without data | $E_{est} = \text{floor area} \times \text{intensity}_{peer\,group}$ |
| Billing-period proration | Invoices that straddle periods | Allocate by days |
| Extrapolation | Partial-year coverage | Scale known months using degree-day normalization |
| Spend-based fallback | No physical data | Spend times EEIO factor |

**Controls for estimates**

- Flag every estimated record (`origin_type = 'estimated'`) and report the **estimated share** of each metric.
- Store the **estimation method ID, parameters, and approver**.
- Define **materiality thresholds** for when an estimate must be replaced by actuals.
- Track estimation share over time as a maturity KPI.

---

### Step 7: Scope 3 and Value Chain Data

Scope 3 is typically the largest and least controlled data domain. The GHG Protocol defines 15 categories (8 upstream, 7 downstream).

**Practical collection strategy**

1. **Screen** all 15 categories using spend and rough physical estimates to identify the significant ones.
2. **Prioritize** categories by size, influence, risk, and data availability.
3. **Segment suppliers** (e.g., top suppliers by spend or emissions) and request primary data from strategic tiers.
4. **Standardize requests** with a common template and data dictionary to limit supplier fatigue.
5. **Score supplier data** and progressively replace spend-based values with higher-quality values.
6. **Document double-counting risks** (e.g., purchased goods versus upstream transport) and boundary choices.

**Example data-quality improvement path for one category**

| Stage | Method | Coverage | Quality (illustrative) |
| --- | --- | --- | --- |
| 1 | Spend-based on all procurement | 100% | Low |
| 2 | Average-data for top material categories | 60% of spend | Medium |
| 3 | Supplier-specific for top suppliers | 30% of spend | High |

---

### Step 8: Data Governance for ESG

**Roles**

| Role | Responsibility |
| --- | --- |
| Executive sponsor (e.g., CFO or CSO) | Accountability for disclosure integrity |
| ESG data governance council | Policies, standards, escalation, framework changes |
| Data owner | Accountable for a data domain (e.g., HR owns workforce data) |
| Data steward | Operational quality, issue resolution, definitions |
| Site or business-unit contributors | Provide and attest to data |
| Internal audit / second line | Independent control testing |
| IT / data engineering | Platform, pipelines, access, lineage tooling |

**Example RACI for a monthly emissions cycle**

| Activity | Site contributor | Data steward | Sustainability lead | Finance controller | Internal audit |
| --- | --- | --- | --- | --- | --- |
| Submit activity data | R | I | I | I | - |
| Validate and resolve flags | C | R | A | I | - |
| Maintain emission factor library | - | R | A | C | I |
| Approve period close | I | C | R | A | I |
| Test controls | - | C | I | I | R/A |

(R = Responsible, A = Accountable, C = Consulted, I = Informed.)

**Core governance artefacts**

- **Data dictionary and metric catalogue** with definitions, formulas, units, and framework mappings.
- **Methodology documents** per metric (boundary, method, factors, estimation rules, limitations).
- **Data lineage records** from reported figure back to source evidence.
- **Control matrix** covering preventive, detective, and corrective controls.
- **Change log** for definitions, factors, boundaries, and restatements.
- **Access model** following least privilege, with segregation between data submitters and approvers.

**Privacy and ethics.** Social data (diversity, health, pay) often constitutes personal data. Apply aggregation thresholds, anonymization, lawful-basis checks, and retention limits. Legal requirements vary by jurisdiction.

---

### Step 9: Internal Controls and Assurance Readiness

ESG disclosures are increasingly subject to external assurance, commonly starting at limited assurance and progressing toward reasonable assurance in some regimes. Common assurance standards include ISAE 3000 (Revised), ISAE 3410 for GHG statements, and the newer ISSA 5000, though which applies depends on jurisdiction and the engagement.

**Control design for ESG reporting (aligned in spirit with financial reporting controls)**

| Control objective | Example control | Evidence |
| --- | --- | --- |
| Completeness | Site-month submission tracker with escalation | Tracker snapshot, reminders |
| Accuracy | Automated reconciliation of metered data to invoices | Reconciliation report |
| Cut-off | Period lock after approval | System lock log |
| Authorization | Approval workflow with named approvers | Approval records |
| Change management | Peer review of factor and formula changes | Change tickets |
| Reasonableness | Variance analysis with commentary | Signed variance report |
| IT general controls | Access reviews, backup, deployment controls | ITGC test results |

**Evidence pack contents per metric:** definition, methodology, source extracts, calculation workbook or query, factor references, review sign-offs, and variance explanations.

---

### Step 10: Technology Stack Patterns

| Layer | Capability | Example technology categories |
| --- | --- | --- |
| Ingestion | Connectors, ELT, streaming | Workflow orchestrators, managed ELT, message queues |
| Storage | Lake or warehouse with raw, curated, and reporting zones | Cloud data warehouse, lakehouse formats |
| Transformation | Version-controlled SQL or code | SQL-based transformation frameworks |
| Data quality | Declarative tests, anomaly detection | Data testing libraries, observability tools |
| Calculation | Factor library, unit conversion, scope logic | Custom services or specialized ESG platforms |
| Metadata and lineage | Catalogue, column-level lineage | Data catalogue, lineage standards |
| Reporting | Narrative plus data, tagging | Disclosure management, XBRL tagging tools |
| Security | IAM, encryption, audit logging | Cloud-native security services |

**Buy, build, or hybrid**

- *Buy* a specialized ESG platform for faster time to value, built-in framework mappings, and supplier workflows. Risks include lock-in, opaque calculations, and integration cost.
- *Build* on an existing data platform for flexibility and deeper integration. Risks include framework maintenance burden and slower start.
- *Hybrid* is common: a general data platform for ingestion and quality, with a specialized tool for factor management or reporting. [Inference: this is a frequently observed pattern, not a universal recommendation.]

**Sustainability of the platform itself.** Data pipelines consume energy. Practices such as retention limits, avoiding redundant copies, scheduling heavy jobs in lower-carbon regions or times where feasible, and right-sizing compute reduce the data platform's own footprint, which in turn becomes a Scope 2 and 3 data point.

**Emerging pattern: AI-assisted collection.** Language models can extract fields from unstructured documents, classify spend into emission categories, and draft variance commentary. Controls should include confidence thresholds, human review of material items, prompt and model version logging, and sampling-based accuracy testing. [Inference: error rates depend on document quality and model, and should be measured on your own data.]

---

### ESG Data Management Maturity Model

| Level | Name | Characteristics | Typical KPI signals |
| --- | --- | --- | --- |
| 1 | Ad hoc | Spreadsheets, email, undocumented methods, single-person dependency | Low completeness, many late submissions |
| 2 | Repeatable | Standard templates, defined calendar, basic review | Consistent timelines, high manual share |
| 3 | Defined | Central repository, documented methods, owner roles, basic controls | Lineage for key metrics, reduced rework |
| 4 | Managed | Automated integrations, rule-based validation, factor library, assurance-ready evidence | High automation share, measured DQ scores |
| 5 | Optimized | Near-real-time data, continuous controls monitoring, predictive analytics, integrated with financial planning | Low estimation share, fast close, minimal restatements |

**Operational KPIs worth tracking**

- Percentage of data points collected via automated pipelines versus manual entry
- Data quality score by metric and by site
- Estimated-data share per metric
- Days from period end to approved dataset
- Number and severity of assurance findings
- Restatement count and magnitude
- Supplier primary-data coverage (share of Scope 3 emissions based on supplier-specific data)

---

### Worked Scenario: Building a Multi-Site Emissions Data Process

A manufacturer with 40 sites in 12 countries needs annual Scope 1 and 2 reporting plus a Scope 3 screening.

1. **Boundary:** Operational control, with a documented list of entities and a change-in-control rule.
2. **Requirement register:** 85 data points mapped to ESRS-style disclosures, CDP, and customer requests, each with owner and frequency.
3. **Collection:** Utility and fuel data via ERP and a utility-bill extraction service (with human verification); remaining sites via a web form that enforces units and requires an evidence upload.
4. **Validation:** Range checks per site against a rolling 12-month baseline; flags above a variance threshold require commentary.
5. **Calculation:** A versioned factor library with country-level grid factors, residual mix factors for market-based reporting, and a recorded GWP basis.
6. **Estimation:** Late sites estimated by intensity per square metre, flagged as estimated, and replaced upon receipt of actuals.
7. **Governance:** Monthly data council review; quarterly internal audit sampling; period lock after sign-off.
8. **Disclosure:** One approved, versioned dataset feeds the sustainability report, CDP response, and customer portal responses, preventing inconsistent figures.
9. **Improvement:** Track estimated share and manual share; set annual targets for each.

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Boundary drift between years | Non-comparable trends | Documented boundary policy, base-year recalculation rules |
| Unit confusion (kWh vs. MWh, short ton vs. tonne) | Order-of-magnitude errors | Controlled unit library, validation rules |
| Mixed GWP bases | Inconsistent totals | Single policy, stored `gwp_basis` field |
| Outdated or mismatched emission factors | Misstated emissions | Factor library with validity dates and review calendar |
| Double counting (Scope 3, market-based instruments) | Overstated or invalid claims | Allocation rules, instrument retirement tracking |
| Manual overrides without trace | Failed assurance | Immutable audit log, mandatory justification |
| Treating ESG data as non-financial and uncontrolled | Weak reliability | Apply financial-grade controls |
| Over-reliance on spend-based Scope 3 | Poor decision usefulness | Phase in primary data for top contributors |
| Survey fatigue for sites and suppliers | Low response and quality | Consolidate requests, reuse data, simplify templates |
| Ignoring privacy in social data | Compliance exposure | Aggregation thresholds, access controls |

---

### Design Principles Summary

1. **Collect once, use many times.** One governed dataset, many disclosures.
2. **Separate data, factors, and methods.** Enables recalculation and explanation.
3. **Make quality visible.** Score and publish it internally.
4. **Document every estimate.** Transparency is more defensible than false precision.
5. **Design for assurance from day one.** Evidence and lineage are cheaper to build than to retrofit.
6. **Automate with control.** Faster pipelines need stronger monitoring.
7. **Plan for change.** Frameworks, thresholds, and factor sets will keep evolving; keep mappings and configurations data-driven.

**Conclusion**

Effective ESG data management combines clear scoping, well-modeled data, rigorous quality and control practices, defined ownership, and a progressive automation roadmap. Organizations that treat sustainability data as a governed enterprise asset can respond to changing regulation, produce consistent disclosures across audiences, and use the same data to steer decarbonization and risk management. Regulatory details and method specifics vary by jurisdiction and over time, so validate current requirements with primary sources before finalizing policies.

**Related Topics**

- GHG Protocol accounting boundaries and base-year recalculation
- Emission factor libraries and selection criteria
- Double materiality assessment and data-point scoping
- Scope 3 supplier engagement programs
- Digital sustainability reporting and XBRL tagging
- ESG data assurance (ISAE 3000, ISSA 5000)
- Data lineage and catalogue tooling for ESG
- ESG ratings and data provider methodologies
- Financed emissions and PCAF methodology
- Green data platform engineering (carbon-aware computing)