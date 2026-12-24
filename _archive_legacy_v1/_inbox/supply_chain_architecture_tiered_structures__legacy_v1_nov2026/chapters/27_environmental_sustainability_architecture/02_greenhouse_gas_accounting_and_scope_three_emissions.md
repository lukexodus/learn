## Greenhouse Gas Accounting and Scope Three Emissions


### Overview

Greenhouse gas (GHG) accounting is the discipline of quantifying, classifying, and reporting the emissions caused by an organization's activities. The dominant framework is the **GHG Protocol**, which includes the Corporate Accounting and Reporting Standard (the "Corporate Standard") and the Corporate Value Chain (Scope 3) Accounting and Reporting Standard (the "Scope 3 Standard"). Both were developed by the World Resources Institute (WRI) and the World Business Council for Sustainable Development (WBCSD).

Emissions are divided into three scopes:

- **Scope 1**: direct emissions from sources the company owns or controls.
- **Scope 2**: indirect emissions from purchased electricity, steam, heat, and cooling.
- **Scope 3**: all other indirect emissions across the value chain, split into 15 categories.

In many sectors Scope 3 is the largest share of a company's footprint. It is also the scope that depends most on the supply chain's tiered structure, because a buyer's Scope 3 is built from its suppliers' operations. Scope 3 accounting is therefore a data-architecture problem as much as a carbon-accounting problem. It needs supplier segmentation, data exchange, allocation rules, quality scoring, and audit trails.

Emission factors, regulatory interpretations, and tool behavior vary by jurisdiction, dataset vintage, and standard version. Validate all numbers against the framework you report under.

### Accounting Fundamentals

#### The Seven Kyoto Gases and CO2e

The Corporate Standard covers carbon dioxide (CO2), methane (CH4), nitrous oxide (N2O), hydrofluorocarbons (HFCs), perfluorocarbons (PFCs), sulfur hexafluoride (SF6), and nitrogen trifluoride (NF3). Each gas is converted to carbon dioxide equivalent (CO2e) using its 100-year Global Warming Potential (GWP):

$$E_{\text{CO}_2\text{e}} = \sum_i m_i \times GWP_i$$

| Gas | GWP-100 (IPCC AR5) | GWP-100 (IPCC AR6) |
| --- | --- | --- |
| CO2 | 1 | 1 |
| CH4 | 28 | 27.0 (non-fossil) / 29.8 (fossil) |
| N2O | 265 | 273 |
| HFC-134a | 1,300 | 1,530 |
| CF4 (a PFC) | 6,630 | 7,380 |
| SF6 | 23,500 | 25,200 |
| NF3 | 16,100 | 17,400 |

AR5 values shown exclude climate-carbon feedbacks. Verify the exact GWP set your framework or regulator mandates, and use one set consistently across all scopes.

**Example**: A leak of 100 kg of fossil methane equals 100 × 28 = 2,800 kg CO2e under AR5, or 100 × 29.8 = 2,980 kg CO2e under AR6.

#### The Core Calculation

Almost every GHG calculation reduces to an activity quantity multiplied by an emission factor (EF):

$$E = A \times EF$$

Here $A$ is activity data (kWh, tonne-km, kg of material, spend in a currency) and $EF$ is the emissions per unit of activity (kg CO2e per unit). Inventory quality depends on how well $A$ and $EF$ represent the actual activity.

#### Accounting Principles

The GHG Protocol sets five principles:

- **Relevance**: the inventory reflects the company's emissions and serves decision-making.
- **Completeness**: all emission sources within the boundary are accounted for, with any exclusions disclosed and justified.
- **Consistency**: methods are applied the same way over time so trends are meaningful.
- **Transparency**: assumptions, methods, and data sources are documented and auditable.
- **Accuracy**: systematic over- or under-estimation is reduced as far as practicable, and uncertainty is kept low enough for users to decide with confidence.

#### Organizational Boundary

A company must choose one consolidation approach and apply it consistently:

| Approach | Rule | Typical use |
| --- | --- | --- |
| Equity share | Account for emissions in proportion to ownership share | Joint ventures with economic-interest focus |
| Financial control | Account for 100% of operations the company controls financially | Common in financial reporting alignment |
| Operational control | Account for 100% of operations where the company has authority to set operating policies | Most common in practice |

Operations that fall outside the chosen boundary become candidates for Scope 3. For example, an operation excluded under operational control may be reported in Category 15 (investments) or Category 13 (downstream leased assets).

#### Scope 2: Dual Reporting

The Scope 2 Guidance requires two parallel figures:

- **Location-based**: purchased electricity multiplied by the average grid emission factor for the region where it was consumed.
- **Market-based**: purchased electricity multiplied by emission factors tied to contractual instruments (energy attribute certificates, power purchase agreements, supplier-specific rates) or the residual mix.

The Scope 2 Guidance is itself under revision, so check its current status before reporting.

### Scope 3 Categories

Scope 3 is divided into upstream categories (1 to 8) and downstream categories (9 to 15). The **Scope 3 Standard** names these 15 categories and defines their boundaries.

| # | Category | Stream | What it covers | Typical methods |
| --- | --- | --- | --- | --- |
| 1 | Purchased goods and services | Upstream | Cradle-to-gate emissions of everything bought, including all upstream tiers | Supplier-specific, hybrid, average-data, spend-based |
| 2 | Capital goods | Upstream | Cradle-to-gate emissions of capital equipment, reported in the year of acquisition | Average-data, spend-based |
| 3 | Fuel- and energy-related activities | Upstream | Upstream fuel extraction and refining, transmission and distribution losses, and energy purchased for resale (not in Scope 1 or 2) | Energy quantities × upstream EFs |
| 4 | Upstream transportation and distribution | Upstream | Inbound transport between Tier 1 suppliers and the company, plus transport services the company buys, including outbound | Distance-based (tonne-km), fuel-based, spend-based |
| 5 | Waste generated in operations | Upstream | Third-party treatment of the company's waste | Waste type and treatment method × EF |
| 6 | Business travel | Upstream | Employee travel in vehicles not owned by the company | Distance-based, spend-based |
| 7 | Employee commuting | Upstream | Employee travel between home and work | Survey-based, extrapolated |
| 8 | Upstream leased assets | Upstream | Operation of assets the company leases (as lessee) outside Scope 1 and 2 | Asset-specific, average-data |
| 9 | Downstream transportation and distribution | Downstream | Transport of sold products when not paid for by the company | Distance-based, average-data |
| 10 | Processing of sold products | Downstream | Further processing of intermediate products by customers | Process-specific, average-data |
| 11 | Use of sold products | Downstream | Direct use-phase emissions (indirect use-phase emissions are optional) | Lifetime energy or fuel use × EF |
| 12 | End-of-life treatment of sold products | Downstream | Disposal and recycling of sold products and packaging | Mass × waste-treatment EF |
| 13 | Downstream leased assets | Downstream | Operation of assets the company owns and leases to others | Asset-specific, average-data |
| 14 | Franchises | Downstream | Operation of franchises not in Scope 1 or 2 | Franchisee data, average-data |
| 15 | Investments | Downstream | Emissions associated with equity and debt investments | Investee data, PCAF methods |

### Supply Chain Tiers and Scope Mapping

A supply chain is organized into tiers. Tier 1 suppliers sell directly to the reporting company, Tier 2 suppliers sell to Tier 1, and so on back to raw material extraction. The central accounting identity is that **one organization's Scope 1 and 2 emissions are part of its customers' Scope 3**. Category 1 is a cradle-to-gate figure: it covers a Tier 1 supplier's own Scope 1 and 2 emissions plus everything upstream of that supplier.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 420" width="100%" role="img" aria-labelledby="svgt1">
<title id="svgt1">Value Chain Tiers and GHG Scope Mapping (svg_diagram)</title>
<rect x="0" y="0" width="940" height="420" fill="#fafafa" stroke="#b0bec5" />
<text x="470" y="30" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#263238">Value Chain Tiers and GHG Scope Mapping (svg_diagram)</text>
<rect x="20" y="60" width="125" height="80" rx="8" fill="#eceff1" stroke="#546e7a" />
<text x="82" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#263238">Tier 3</text>
<text x="82" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#263238">Raw materials</text>
<rect x="175" y="60" width="125" height="80" rx="8" fill="#eceff1" stroke="#546e7a" />
<text x="237" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#263238">Tier 2</text>
<text x="237" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#263238">Components</text>
<rect x="330" y="60" width="125" height="80" rx="8" fill="#eceff1" stroke="#546e7a" />
<text x="392" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#263238">Tier 1</text>
<text x="392" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#263238">Direct suppliers</text>
<rect x="485" y="60" width="125" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="547" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#263238">Reporting</text>
<text x="547" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#263238">company</text>
<rect x="640" y="60" width="125" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="702" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#263238">Customers and</text>
<text x="702" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#263238">distribution</text>
<rect x="795" y="60" width="125" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="857" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#263238">End-of-life</text>
<text x="857" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#263238">treatment</text>
<line x1="145" y1="100" x2="175" y2="100" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="100" x2="330" y2="100" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="455" y1="100" x2="485" y2="100" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="610" y1="100" x2="640" y2="100" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="765" y1="100" x2="795" y2="100" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="165" width="435" height="36" rx="6" fill="#ffe0b2" stroke="#ef6c00" />
<text x="237" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#263238">Upstream Scope 3 (Categories 1 to 8)</text>
<rect x="485" y="165" width="125" height="36" rx="6" fill="#c8e6c9" stroke="#2e7d32" />
<text x="547" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#263238">Scope 1 + 2</text>
<rect x="640" y="165" width="280" height="36" rx="6" fill="#bbdefb" stroke="#1565c0" />
<text x="780" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#263238">Downstream Scope 3 (Categories 9 to 15)</text>
<rect x="20" y="225" width="900" height="105" rx="8" fill="#ffffff" stroke="#b0bec5" />
<text x="36" y="252" font-family="sans-serif" font-size="13" fill="#263238">Each tier's own Scope 1 and 2 emissions become part of its customer's Scope 3 (cradle-to-gate).</text>
<text x="36" y="276" font-family="sans-serif" font-size="13" fill="#263238">Tier 2 and Tier 3 emissions reach the buyer embedded in Tier 1 supplier-specific or secondary data.</text>
<text x="36" y="300" font-family="sans-serif" font-size="13" fill="#263238">Inbound and outbound transport are Categories 4 and 9; the use phase of sold products is Category 11.</text>
<text x="36" y="322" font-family="sans-serif" font-size="13" fill="#263238">Reduction claims must avoid double counting the same tonne at multiple tiers.</text>
<line x1="455" y1="360" x2="40" y2="360" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="470" y="395" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#263238">Direct data visibility and data quality generally decrease with tier depth</text>
</svg>

### Calculation Methods and the Data Hierarchy

The Scope 3 Standard describes methods ranging from coarse to precise. The same category can mix methods across line items.

#### Supplier-Specific Method

Collect cradle-to-gate emissions data from the supplier, ideally as a product carbon footprint (PCF) per unit purchased:

$$E_{\text{cat1}} = \sum_i Q_i \times EF_{i,\text{supplier}}$$

Here $Q_i$ is the quantity of item $i$ purchased and $EF_{i,\text{supplier}}$ is the supplier's cradle-to-gate emissions per unit. Verify that the data includes the supplier's Scope 1, Scope 2, and upstream emissions, and that it excludes unrelated activities.

#### Hybrid Method

Combine supplier-provided Scope 1 and 2 data with secondary data for materials, transport, and waste the supplier does not report.

#### Average-Data Method

Estimate emissions from physical quantities and secondary cradle-to-gate factors:

$$E = \sum_i m_i \times EF_{i,\text{avg}}$$

Here $m_i$ is the mass (or other physical unit) of material $i$ and $EF_{i,\text{avg}}$ is a published average factor from a database such as ecoinvent or a national inventory.

#### Spend-Based Method

Multiply spend by an environmentally extended input-output (EEIO) factor for the matching sector:

$$E = \sum_i S_{i,\text{adj}} \times EF_{s,i}, \quad S_{\text{adj}} = S \times FX \times \frac{CPI_{\text{EF year}}}{CPI_{\text{spend year}}}$$

Here $S$ is spend, $FX$ is the exchange rate to the factor's currency, and the CPI ratio deflates spend to the factor's base year. Common EEIO sources include US EPA USEEIO and EXIOBASE. Also confirm whether the factor is defined on purchaser prices or producer (basic) prices, and whether it already includes margins and freight.

**Key Points**

- Spend-based screening is fast and complete but weakly reflects supplier decarbonization. A supplier that cuts its emissions in half does not change a spend-based result.
- Spend-based figures rise with price inflation even when physical activity is flat, unless spend is deflated.
- A reported figure should disclose which method produced each part of the result.

#### Transport Methods (Category 4 and 9)

$$E = \text{mass (t)} \times \text{distance (km)} \times EF_{\text{t-km}}$$

The GLEC Framework and ISO 14083 provide harmonized methods for logistics emissions, including well-to-wheel boundaries and shared-load allocation.

#### Method Selection Logic

```mermaid
flowchart TD
    A["Purchased item or activity"] --> B{"Verifiable supplier-specific cradle-to-gate data available?"}
    B -- Yes --> C["Use supplier-specific method"]
    B -- No --> D{"Physical quantity data available?"}
    D -- Yes --> E["Use average-data method"]
    D -- No --> F["Use spend-based method"]
    C --> G{"Hotspot or above materiality threshold?"}
    E --> G
    F --> G
    G -- Yes --> H["Engage supplier and upgrade data quality"]
    G -- No --> I["Retain method and review annually"]
```

### Allocation

When a supplier facility serves several customers, its emissions must be allocated to the buyer's purchases. The Scope 3 Standard describes these approaches, in rough order of preference where the data supports them:

- **Physical allocation**: based on mass, volume, energy content, or another causal physical relationship.
- **Economic allocation**: based on the revenue or market value of co-products. It is widely used but sensitive to price changes.
- **Facility-level revenue share**: a pragmatic approximation, written as

$$E_{\text{allocated}} = E_{\text{facility}} \times \frac{R_{\text{buyer}}}{R_{\text{total}}}$$

**Example**: A supplier facility emits 10,000 t CO2e, and the buyer accounts for 8% of the facility's revenue. The buyer's economic allocation is 10,000 × 0.08 = 800 t CO2e. If the facility's output mix is physically homogeneous, a mass-based split can give a different and more defensible answer.

Allocation choices should be documented and applied consistently across suppliers. Otherwise two buyers can claim overlapping or incomplete shares of the same facility.

### Data Quality and Uncertainty

#### Data Quality Indicators

The Scope 3 Standard recommends scoring data on five indicators, commonly on a 1-to-5 scale:

| Indicator | Question |
| --- | --- |
| Technological representativeness | Does the data reflect the actual technology or process? |
| Temporal representativeness | Does the data match the reporting year? |
| Geographical representativeness | Does the data match the production region? |
| Completeness | What share of the activity is covered, and do any sources go unmeasured? |
| Reliability | Is the data measured, calculated, or estimated, and is it verified? |

#### Uncertainty Propagation

For independent inputs in a product $E = A \times EF$, relative uncertainties combine approximately as:

$$\left(\frac{\sigma_E}{E}\right)^2 \approx \left(\frac{\sigma_A}{A}\right)^2 + \left(\frac{\sigma_{EF}}{EF}\right)^2$$

For a sum of independent line items:

$$\sigma_{\text{total}} = \sqrt{\sum_i \sigma_i^2}$$

Monte Carlo simulation is preferred when distributions are skewed or when inputs are correlated. [Inference] Spend-based factors typically carry much wider uncertainty than supplier-measured data, but the magnitude varies by sector and dataset.

### Reference Architecture for a Scope 3 Data Platform

```mermaid
flowchart LR
    subgraph Sources["Data Sources"]
        ERP["ERP and procurement spend"]
        TMS["TMS and logistics data"]
        SUP["Supplier PCFs and questionnaires"]
        HRD["Travel and commuting data"]
        BOM["Product BOM and use-phase specs"]
    end
    subgraph Core["Calculation Core"]
        CLS["Classification and category mapping"]
        EFL["Versioned emission factor library"]
        ENG["Calculation engine with method selection"]
        DQS["Data quality scoring and uncertainty"]
    end
    subgraph Out["Governance and Output"]
        LED["Inventory ledger and audit trail"]
        HOT["Hotspot analytics and targets"]
        DIS["Disclosures: CSRD, SB 253, CDP, ISSB"]
        ASR["Assurance workpapers"]
    end
    ERP --> CLS
    TMS --> CLS
    SUP --> ENG
    HRD --> CLS
    BOM --> ENG
    CLS --> ENG
    EFL --> ENG
    ENG --> DQS
    DQS --> LED
    LED --> HOT
    LED --> DIS
    LED --> ASR
```

Design requirements for such a platform:

- **Versioned emission factors**: every calculation records the factor source, year, GWP set, and version so that results can be reproduced and restated.
- **Method provenance per line**: each record carries its data type (supplier-specific, secondary, spend-based) and a quality score.
- **Tier-aware supplier records**: store each supplier's tier, spend, estimated emissions, engagement status, and data request history.
- **Immutable audit trail**: assurance providers need to trace every reported tonne back to source records.
- **Restatement support**: methodology changes, structural changes, and error corrections trigger base-year recalculation.

### Supplier Engagement and Data Exchange

#### Segmentation

A common approach is to rank suppliers by estimated emissions and spend, then engage in tiers of intensity:

| Segment | Typical basis | Engagement |
| --- | --- | --- |
| Strategic emitters | Highest share of estimated Scope 3 | Request PCFs, joint reduction plans, contractual data clauses |
| Material suppliers | Meaningful share of spend or emissions | Questionnaires, standardized data templates |
| Long tail | Low individual impact | Spend-based estimation, industry average factors |

#### Data Exchange Standards

- **ISO 14067** defines carbon footprint of products requirements.
- **PACT Pathfinder Framework** (WBCSD) standardizes how PCFs are calculated and exchanged between companies.
- **Catena-X** provides data-space conventions and PCF rulebooks for the automotive supply chain.
- **CDP supply chain program** collects supplier climate disclosures at scale.
- **ISO 14083 and GLEC Framework** standardize logistics emissions.

#### Limits on Supplier Information Requests

Information requests to smaller suppliers are now constrained by law in the EU. A statutory value-chain cap protects counterparties with up to 1,000 employees from disproportionate sustainability information requests, and a reporting company that stays within the cap is deemed compliant on value-chain reporting, including by using estimates where necessary. Supplier contract clauses and data templates should be designed with these limits in mind. They can still invite voluntary data sharing (for example through the voluntary SME standard) without compelling it. [mofo](https://www.mofo.com/pdf/resources/insights/251222-eu-sustainability-omnibus-i-detailed-omnibus)

### Worked Example and Implementation

**Example**: A manufacturer sells 50,000 energy-using devices per year. The inventory below uses illustrative emission factors, not published values.

| Category | Activity | Emission factor | Data type | tCO2e |
| --- | --- | --- | --- | --- |
| 1 (steel components) | USD 12,000,000 spend | 0.45 kg CO2e/USD | Spend-based | 5,400 |
| 1 (sensor modules) | 200,000 units | 3.2 kg CO2e/unit (supplier PCF) | Supplier-specific | 640 |
| 4 (inbound freight) | 2,500 t × 1,800 km = 4,500,000 t-km | 0.062 kg CO2e/t-km | Secondary | 279 |
| 6 (business travel) | 1,200,000 passenger-km | 0.15 kg CO2e/pkm | Secondary | 180 |
| 11 (use phase) | 50,000 units × 10 yr × 120 kWh/yr = 60,000,000 kWh | 0.40 kg CO2e/kWh | Secondary | 24,000 |
| 12 (end-of-life) | 600,000 kg | 0.35 kg CO2e/kg | Secondary | 210 |

Suppose Scope 1 is 2,000 t and market-based Scope 2 is 2,800 t. The six computed Scope 3 lines then sum to 30,709 t, so Scope 3 would be about 86.5% of the combined total of 35,509 t. This is an illustration and covers only the categories shown.

The following Python script reproduces the category totals, shares, and data-type mix:

```python
from collections import defaultdict
from dataclasses import dataclass


@dataclass(frozen=True)
class EmissionLine:
    category: int
    description: str
    activity: float
    ef_kg_per_unit: float
    data_type: str  # supplier_specific | secondary | spend_based

    @property
    def tco2e(self) -> float:
        return self.activity * self.ef_kg_per_unit / 1000.0


LINES = [
    EmissionLine(1, "Steel components (spend, USD)", 12_000_000, 0.45, "spend_based"),
    EmissionLine(1, "Sensor modules (supplier PCF, units)", 200_000, 3.2, "supplier_specific"),
    EmissionLine(4, "Inbound freight (t-km)", 4_500_000, 0.062, "secondary"),
    EmissionLine(6, "Air and rail travel (passenger-km)", 1_200_000, 0.15, "secondary"),
    EmissionLine(11, "Use phase (kWh over lifetime)", 60_000_000, 0.40, "secondary"),
    EmissionLine(12, "End-of-life treatment (kg)", 600_000, 0.35, "secondary"),
]

by_cat = defaultdict(float)
by_type = defaultdict(float)
for line in LINES:
    by_cat[line.category] += line.tco2e
    by_type[line.data_type] += line.tco2e
total = sum(by_cat.values())

print(f"{'Category':<10}{'tCO2e':>12}{'Share %':>10}  Material (>5%)")
for cat in sorted(by_cat):
    share = 100 * by_cat[cat] / total
    flag = "yes" if share > 5 else "no"
    print(f"{cat:<10}{by_cat[cat]:>12,.1f}{share:>10.2f}  {flag}")
print(f"{'Total':<10}{total:>12,.1f}")
print()
for dtype, value in by_type.items():
    print(f"{dtype:<20}{100 * value / total:>6.1f}%")
```

**Output**



```
Category         tCO2e   Share %  Material (>5%)
1              6,040.0     19.67  yes
4                279.0      0.91  no
6                180.0      0.59  no
11            24,000.0     78.15  yes
12               210.0      0.68  no
Total         30,709.0

spend_based           17.6%
supplier_specific      2.1%
secondary             80.3%
```

Reading the result:

- Categories 1 and 11 together make up about 98% of the calculated Scope 3, so they are the hotspots to refine.
- Only about 2% of the reported emissions rests on supplier-specific data, which is a weak position for supplier-engagement credibility.
- Reducing Category 11 means redesigning the product (energy efficiency), not procurement. Reducing Category 1 means supplier decarbonization or material substitution.

### Boundary Setting, Base Years, and Reductions

- **Base year**: choose a representative year and recalculate it when structural changes (acquisitions, divestitures), methodology changes, or discovered errors exceed a significance threshold. The threshold is company-defined, and 5% is a common choice.
- **Reduction accounting**: report gross emissions separately from removals, offsets, and avoided emissions. Avoided emissions and credits are not subtracted from the inventory.
- **Biogenic CO2**: report separately from the scopes.
- **Exclusions**: disclose and justify each one, and quantify them where possible.
- **Hotspot analysis**: use a first-pass spend-based screening of all 15 categories to identify where primary data investment pays off.

### Regulatory and Standards Landscape (as of November 2026)

This area is changing quickly. Several items below are proposals or preliminary stages, so verify current status before relying on them.

#### GHG Protocol Scope 3 Revision

- The GHG Protocol issued a Phase 1 progress update on its Scope 3 Standard revision in March 2026, the standard's first major rewrite since 2011. [verdantix](https://www.verdantix.com/client-portal/blog/what-the-ghg-protocol-scope-3-revisions-mean-for-businesses-and-software-providers)
- The update is explicitly a progress report rather than a draft standard for consultation, and every proposal in it remains subject to change. [societycorpgov](https://www.societycorpgov.org/blogs/randi-morrison/2026/04/22/ghg-protocol-signals-direction-of-scope-3-standard?hlmlt=BL)
- Phase 1 covers data quality, inventory boundary setting, Category 15 investments, and a proposed new optional Category 16. [nusconsulting](https://www.nusconsulting.com/energy-news/ghg-protocol-scope-3-revision-phase-1-key-takeaways/)
- One proposal would require reporting of at least 95% of total required Scope 3 emissions in order to claim conformance. [our-trace](https://www.our-trace.com/blog/ghg-protocol-scope-3-standard-update-asrs-issb)
- Exclusions would have to be validated quantitatively every year, though hotspot analysis remains permitted, and weak qualitative justifications would no longer be enough. [orennow](https://www.orennow.com/blog/ghg-protocol-scope-3-revisions-phase-1-2026)
- Reported Scope 3 would be disaggregated by data type into specific (primary), secondary, and spend-based emissions. [orennow](https://www.orennow.com/blog/ghg-protocol-scope-3-revisions-phase-1-2026)
- Investee Scope 3 emissions, previously optional, would become part of the required Category 15 boundary for financial institutions. [verdantix](https://research.verdantix.com/venture/blog/what-the-ghg-protocol-scope-3-revisions-mean-for-businesses-and-software-providers)
- One analysis also reads the revision as making Scope 3 reporting a required part of a conforming corporate inventory, and notes a proposal to withdraw a widely used supplier-emissions calculation method. [Unverified: details of the withdrawn method] [terrascope](https://www.terrascope.com/blog/ghg-protocol-changes-for-corporates-scope-3)
- A July 2026 update points to a single integrated public consultation in the second quarter of 2027 with publication in the fourth quarter of 2028, and reportedly set aside the separate Corporate Standard consultation draft that had been due in mid-2026. [Unverified: secondary sources report differing timelines] [onestopesg](https://onestopesg.com/esg-news/ghg-protocol-iso-consolidated-standard-prepare-2028)

[Inference] Companies that rely mainly on spend-based data should expect growing pressure to move toward supplier-specific data, and should expect data-type disaggregation to become a normal disclosure element.

#### California SB 253

- SB 253 applies to US-organized entities doing business in California with annual revenue above USD 1 billion, and requires Scope 1, 2, and 3 disclosure. [mondaq](https://www.mondaq.com/unitedstates/climate-change/1822662/carb-workshop-for-california-climate-disclosure-rule-sb-253-key-takeaways-from-july-21-2026-workshop)
- CARB's initial regulation took effect on October 12, 2026, and the first reporting deadline is November 10, 2026. That first round covers Scope 1 and 2. [akingump](https://www.akingump.com/print/v2/content/1137300/californias-initial-climate-disclosure-regulation-takes-effect-as-first-sb-253-reporting-deadline-approaches.pdf)
- Scope 3 reporting starts in 2027. CARB staff concepts would initially require five commonly reported categories: purchased goods and services (1), fuel- and energy-related activities (3), waste generated in operations (5), business travel (6), and employee commuting (7). [mondaq](https://www.mondaq.com/unitedstates/clean-air-pollution/1826310/carb-previews-next-phase-of-sb-253-insights-from-the-latest-public-workshop)
- The required five do not necessarily include a company's largest sources. Financed emissions, use of sold products, and transportation categories 4 and 9 sit in the voluntary group, and CARB has not committed to a date for full fifteen-category reporting. [mondaq](https://www.mondaq.com/unitedstates/climate-change/1821952/sb-253s-2027-rules-take-shape-what-carb-previewed-at-its-july-workshop)
- For each reported category, companies would disclose the calculation method, the data types used, and the share of emissions calculated from primary data. [mondaq](https://www.mondaq.com/unitedstates/climate-change/1821952/sb-253s-2027-rules-take-shape-what-carb-previewed-at-its-july-workshop)
- CARB proposed allowing spend-based or activity-based calculations with public emission factors, or data collected directly from suppliers. [davispolk](https://www.davispolk.com/index%2ephp/print/pdf/node/116317)
- Limited assurance on Scope 1 and 2 is proposed from 2027. [iss-corporate](https://www.iss-corporate.com/resources/blog/carb-updates-on-californias-sb-253-climate-disclosure-rule-april-2026/)
- The five-category approach remains at the pre-proposal stage and may change when draft regulatory text is released. [akingump](https://www.akingump.com/en/insights/blogs/speaking-sustainability/carb-previews-next-phase-of-sb-253-insights-from-the-latest-public-workshop)

#### EU CSRD and ESRS

- Omnibus I (Directive (EU) 2026/470, published February 26, 2026) narrows CSRD scope to undertakings with more than 1,000 employees and more than EUR 450 million net turnover, requires both thresholds, and removes the sector-specific ESRS mandate. [generationimpact](https://generationimpact.global/?p=14551)
- For the first three reporting years, companies that cannot obtain all value-chain information may explain why, document their efforts, and describe plans to obtain it. [generationimpact](https://generationimpact.global/blog/omnibus-i-double-materiality/)
- EFRAG's draft simplified ESRS cut mandatory datapoints by 61 percent and relax value-chain data collection requirements. They also remove the preference for direct data over estimates in value-chain reporting. [proskauer](https://www.proskauer.com/blog/edging-closer-to-csrd-clarity-on-scope)[bakermckenzie](https://www.bakermckenzie.com/en/insight/publications/2025/12/sustainability-omnibus-heads-to-its-final-lap)
- [Unverified] The adoption status of the simplified ESRS delegated act and its final datapoints should be confirmed against current Commission publications.

#### SBTi Corporate Net-Zero Standard

- SBTi published the final Corporate Net-Zero Standard V2.0 on June 11, 2026. [tanso](https://www.tanso.de/en/blog/sbti-corporate-net-zero-standard-v2-final)
- The final standard keeps a materiality-based approach that requires targets on Scope 3 categories exceeding 5% of total Scope 3 emissions. [ramboll](https://www.ramboll.com/en-us/insights/decarbonise-for-net-zero/new-sbti-guidance-for-corporate-net-zero-target-setting-goes-into-effect-in-2028)
- Long-term Scope 3 targets become optional, and V1's economic and physical intensity methods for Scope 3 are removed. [nusconsulting](https://www.nusconsulting.com/energy-news/sbti-corporate-standard-v2-key-changes-scope-1-2-3/)
- Companies with target commitments or renewals due in 2026 or 2027 are recommended to continue under version 1.3 and move to version 2 in their next cycle. The V2 validation portal is scheduled to open in the first quarter of 2027. [esgdive](https://esgdive.com/news/sbti-finalizes-long-awaited-update-to-its-corporate-net-zero-standard/822824/)[terrascope](https://www.terrascope.com/blog/sbti-corporate-net-zero-standard-v2-whats-changed-for-large-companies)

#### ISSB IFRS S2

[Unverified] IFRS S2 requires disclosure of Scope 1, 2, and 3 emissions measured under the GHG Protocol Corporate Standard, with Scope 3 categories subject to materiality and with jurisdiction-specific adoption. Recent amendments added transitional reliefs. Confirm the current text and local adoption before applying.

#### Related Instruments

- **ISO 14064-1 and 14064-3** provide organizational GHG quantification and verification requirements.
- **PCAF** provides methods for financed emissions (Category 15).
- **EU CBAM** concerns embedded emissions of imported goods and relies on installation-level emissions data from producers.

### Assurance

- **Limited assurance** provides moderate confidence through inquiry and analytical procedures. **Reasonable assurance** provides high confidence through more extensive testing.
- Common standards include ISO 14064-3, ISAE 3410, and AA1000AS. CARB's proposed menu for Scope 1 and 2 assurance includes AA1000AS v3 among its five options. [mondaq](https://www.mondaq.com/unitedstates/climate-change/1821952/sb-253s-2027-rules-take-shape-what-carb-previewed-at-its-july-workshop)
- Assurance readiness depends on complete documentation of boundaries, factors, assumptions, exclusions, and data lineage.

### Common Pitfalls

- **Double counting between categories**: capital goods in Category 2 must not also appear in Category 1, and fuel and energy upstream emissions in Category 3 must not duplicate Scope 1 and 2.
- **Incomplete cradle-to-gate boundaries**: supplier data that covers only the supplier's Scope 1 and 2, with nothing upstream, understates Category 1.
- **Freight overlap**: if a supplier's delivered price or PCF already includes freight, adding Category 4 transport for the same movement double counts.
- **Mixed GWP sets or factor vintages**: combining AR5 and AR6 values, or factors from different base years, produces inconsistent totals.
- **Treating spend reduction as decarbonization**: switching to cheaper suppliers lowers a spend-based result without necessarily lowering real emissions.
- **Ignoring Categories 11, 12, and 15 for the sector**: these can dominate in energy-using products, product disposal, and financial services.
- **Unrecorded method changes**: switching from spend-based to supplier-specific data changes the result without any real change in emissions, so it should be flagged and, where material, trigger restatement.

### Maturity Roadmap

1. **Screening**: estimate all 15 categories with spend-based and average-data methods, document boundaries, and identify hotspots.
2. **Refinement**: replace hotspot estimates with activity-based calculations and begin structured supplier engagement.
3. **Supplier-specific data**: collect PCFs or facility-level data from strategic suppliers, using standard exchange formats.
4. **Integration**: connect emissions data to procurement decisions, product design, and logistics planning.
5. **Assurance readiness**: lock down data lineage, controls, restatement policies, and assurance workpapers.

**Key Points**

- Scope 3 is the cradle-to-grave extension of the inventory. In supply chain terms, each tier's Scope 1 and 2 becomes part of its customers' Scope 3.
- Method choice (supplier-specific, hybrid, average-data, spend-based) determines both accuracy and how responsive the inventory is to real decarbonization.
- Data provenance (data type, quality score, uncertainty, factor version) should be stored per line item, because regulations and the revised GHG Protocol increasingly expect it.
- Regulatory frameworks (CSRD, SB 253, SBTi, ISSB) differ in scope, category coverage, and assurance, but all build on the GHG Protocol's Scope 3 Standard.
- Category materiality should be reassessed regularly. The largest sources are often not the most commonly reported categories.

**Conclusion**

Effective Scope 3 accounting combines GHG Protocol fundamentals with supply chain data architecture. It requires a clear boundary, a prioritized supplier segmentation, a method hierarchy that moves from spend-based screening toward supplier-specific data, and a governed platform that preserves provenance and supports assurance. The regulatory landscape is moving toward more required categories, stricter data-type disclosure, and external verification, even as some frameworks narrow the set of companies in scope or limit information requests to smaller suppliers. Organizations that build flexible, auditable data foundations can adapt to these changes without rebuilding their inventories.

**Related Topics**

- Product carbon footprints and life cycle assessment (ISO 14040/14044, ISO 14067)
- PACT Pathfinder Framework and Catena-X PCF data exchange
- Logistics emissions accounting (GLEC Framework, ISO 14083)
- Financed emissions and Category 15 (PCAF)
- Supplier decarbonization programs and target cascading
- Science-based target setting for Scope 3
- Environmentally extended input-output models and emission factor databases
- Carbon data assurance (ISO 14064-3, ISAE 3410)
- Climate disclosure regimes (CSRD and ESRS, California SB 253, ISSB IFRS S2)
- EU Carbon Border Adjustment Mechanism and embedded emissions