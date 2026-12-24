## Greenhouse Gas Protocol and Value Chain Emissions Accounting


### Purpose and Scope

The Greenhouse Gas Protocol (GHG Protocol) is the most widely used set of corporate methodologies for measuring and reporting greenhouse gas (GHG) emissions. It is a voluntary standard. Many regulatory and voluntary frameworks reference it, including IFRS S2, ESRS E1, CDP, GRI 305 and the California climate disclosure laws.

For accountants, auditors and forensic examiners, GHG inventories are non-financial data that increasingly feed decisions with financial consequences:

- sustainability-linked loan margins
- executive compensation targets
- carbon cost exposure and internal carbon prices
- investor and lender decisions
- regulatory filings and legal liability for misstatement

This reference covers:

- the standards suite and accounting principles
- gases, global warming potentials (GWPs) and boundaries
- Scope 1, 2 and 3 calculation methods, including financed emissions
- base-year recalculation and data quality
- the link to reporting frameworks and assurance
- worked numerical examples
- forensic red flags and analytical procedures

**Accuracy note:** The GHG Protocol is under major revision. Items marked [Unverified] come from secondary sources or may have changed. Emission factors in examples are illustrative and not authoritative. Always use current published factors and the version of the standard applicable to your reporting period.

---

### The GHG Protocol Standards Suite

| Document | Year | Role |
| --- | --- | --- |
| Corporate Accounting and Reporting Standard (Corporate Standard) | 2004 (revised edition) | Foundation: principles, organizational and operational boundaries, Scope 1 and 2, base year, reporting |
| Scope 2 Guidance | 2015 | Dual reporting: location-based and market-based methods |
| Corporate Value Chain (Scope 3) Accounting and Reporting Standard | 2011 | Fifteen categories of upstream and downstream indirect emissions |
| Technical Guidance for Calculating Scope 3 Emissions | 2013 | Calculation methods and data sources per category |
| Product Life Cycle Accounting and Reporting Standard | 2011 | Product-level (cradle-to-grave) footprints |
| Project Protocol | 2005 | Quantifying emission reductions from projects |
| Land Sector and Removals Standard and Guidance | Reported as published in 2026 [Unverified] | Land-use emissions and carbon removals, separate from the corporate-standard consolidation |

---

### Revision Status (as of November 2026)

| Workstream | Reported status |
| --- | --- |
| Corporate Standard | A standalone consultation draft planned for 2026 was reportedly deferred in favor of a consolidated draft [Unverified] |
| Scope 2 Guidance | Public consultation ran October 2025 to 31 January 2026, with over 1,000 submissions. Proposals included hourly matching of energy attribute certificates (EACs) to consumption and deliverability. Feedback was reportedly mixed or negative on hourly matching. A 16 October 2026 update describes two market-based methods under consideration. Method 1 adds hourly matching, deliverability and incrementality. Method 2 retains the 2015 rules until a transition date to be determined [Unverified]. |
| Scope 3 Standard | A Phase 1 Progress Update (March 2026) described proposed revisions. It is not a draft standard and is subject to change. Reported proposals include a 95% coverage threshold for the minimum boundary, quantitative justification of exclusions, disaggregation by data type, data quality improvement targets and restricted corporate-level allocation of supplier data [Unverified]. |
| Actions and Market Instruments (AMI) | Workstream on carbon credits, removals and other market instruments, with a draft expected later and a final standard reportedly targeted for late 2028 [Unverified] |
| ISO 14064-1 alignment | The GHG Protocol and ISO announced intent to consolidate the Corporate Standard, Scope 2 Guidance, Scope 3 Standard and AMI work with ISO 14064-1 into a joint standard. An integrated consultation is reported for Q2 2027 and publication for Q4 2028 [Unverified]. |

**Key Points**

- Existing standards remain the operative references until replaced. The consolidated standard will not automatically take effect in regulated reporting.
- Entities should model sensitivity to possible Scope 2 and Scope 3 changes, particularly reliance on unbundled annual certificates and on spend-based estimates.

---

### Accounting and Reporting Principles

The Corporate Standard sets five principles that parallel qualitative characteristics in financial reporting:

| Principle | Meaning | Financial reporting analogue |
| --- | --- | --- |
| Relevance | Inventory reflects emissions and serves users' decision needs | Relevance |
| Completeness | All emission sources within the chosen boundary are accounted for, and exclusions are disclosed and justified | Completeness |
| Consistency | Methods are applied consistently over time, and changes are documented | Consistency, comparability |
| Transparency | Assumptions, methodologies and references are disclosed so a reviewer can follow them | Transparency, auditability |
| Accuracy | Quantification is neither systematically over nor under actual emissions, with uncertainty reduced as far as practicable | Faithful representation |

---

### Gases and Global Warming Potentials

The Kyoto basket of seven gases is covered: carbon dioxide ($CO_2$), methane ($CH_4$), nitrous oxide ($N_2O$), hydrofluorocarbons (HFCs), perfluorocarbons (PFCs), sulfur hexafluoride ($SF_6$) and nitrogen trifluoride ($NF_3$). Emissions are converted to carbon dioxide equivalent ($CO_2e$) using 100-year GWPs:

$$E_{CO_2e} = \sum_{g} m_g \times GWP_g$$

where $m_g$ is the mass of gas $g$ emitted.

| Gas | IPCC AR4 (100-yr) | IPCC AR5 (100-yr) | IPCC AR6 (100-yr) |
| --- | --- | --- | --- |
| $CH_4$ | 25 | 28 | 29.8 (fossil), 27.0 (non-fossil) |
| $N_2O$ | 298 | 265 | 273 |
| $SF_6$ | 22,800 | 23,500 | 25,200 |
| HFC-134a | 1,430 | 1,300 | 1,530 |

Values are approximate and should be confirmed against the published assessment report tables.

**Why this matters:** the choice of GWP vintage changes reported totals, especially for methane- and refrigerant-intensive entities. IFRS S2 requires GWP values from the latest IPCC assessment report. Targeted amendments issued in December 2025, effective for periods beginning on or after 1 January 2027 (early application permitted), introduce jurisdictional relief from this requirement. Consistent application across periods is an auditable attribute.

---

### Organizational Boundaries

An entity first decides which operations to include. The Corporate Standard allows three consolidation approaches:

| Approach | Emissions included |
| --- | --- |
| Equity share | The entity's percentage share of each operation's emissions, reflecting economic interest |
| Financial control | 100% of emissions from operations it financially controls (the ability to direct financial and operating policies to gain economic benefits) |
| Operational control | 100% of emissions from operations it operationally controls (authority to introduce and implement operating policies) |

Operations over which the entity has no control, such as most associates, are reported using the other approaches or as Scope 3 (Category 15, investments), depending on the approach chosen.

**Connectivity point:** IFRS S2 requires an entity to disclose the approach it uses and to separately present emissions of the consolidated accounting group and of other investees (associates, joint ventures, unconsolidated subsidiaries). The boundary should be reconcilable to the entity's financial statement consolidation scope. Differences must be explained.

---

### Operational Boundaries: Scopes 1, 2 and 3

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="t2">
<title id="t2">GHG Protocol Value Chain Scopes (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">GHG Protocol Value Chain Scopes (svg_diagram)</text>
<rect x="20" y="50" width="270" height="320" rx="10" fill="#fff4d6" stroke="#b54708" stroke-width="2" />
<text x="155" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Upstream Scope 3</text>
<text x="34" y="108" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">1 Purchased goods and services</text>
<text x="34" y="132" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">2 Capital goods</text>
<text x="34" y="156" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">3 Fuel- and energy-related activities</text>
<text x="34" y="180" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">4 Upstream transport and distribution</text>
<text x="34" y="204" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">5 Waste generated in operations</text>
<text x="34" y="228" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">6 Business travel</text>
<text x="34" y="252" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">7 Employee commuting</text>
<text x="34" y="276" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">8 Upstream leased assets</text>
<text x="155" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Indirect: occurs in suppliers'</text>
<text x="155" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">and service providers' operations</text>
<rect x="315" y="50" width="270" height="320" rx="10" fill="#e8eefc" stroke="#175cd3" stroke-width="2" />
<text x="450" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Reporting Company</text>
<rect x="330" y="92" width="240" height="120" rx="8" fill="#fde8e8" stroke="#b42318" />
<text x="450" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Scope 1: direct emissions</text>
<text x="450" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Stationary combustion</text>
<text x="450" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Mobile combustion</text>
<text x="450" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Process emissions</text>
<text x="450" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Fugitive emissions</text>
<rect x="330" y="226" width="240" height="120" rx="8" fill="#e4f5e8" stroke="#067647" />
<text x="450" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Scope 2: purchased energy</text>
<text x="450" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Electricity, steam, heat, cooling</text>
<text x="450" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Location-based method</text>
<text x="450" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Market-based method</text>
<text x="450" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Both reported (dual reporting)</text>
<rect x="610" y="50" width="270" height="320" rx="10" fill="#fff4d6" stroke="#b54708" stroke-width="2" />
<text x="745" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Downstream Scope 3</text>
<text x="624" y="108" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">9 Downstream transport</text>
<text x="624" y="132" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">10 Processing of sold products</text>
<text x="624" y="156" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">11 Use of sold products</text>
<text x="624" y="180" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">12 End-of-life treatment</text>
<text x="624" y="204" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">13 Downstream leased assets</text>
<text x="624" y="228" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">14 Franchises</text>
<text x="624" y="252" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">15 Investments</text>
<text x="745" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Indirect: occurs in customers'</text>
<text x="745" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">and investees' operations</text>
<line x1="290" y1="210" x2="315" y2="210" stroke="#475467" stroke-width="3" />
<line x1="585" y1="210" x2="610" y2="210" stroke="#475467" stroke-width="3" />

<text x="450" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">One entity's Scope 3 is partly another entity's Scope 1 and 2, so summing across entities double counts.</text>

</svg>

**Definitions:**

- **Scope 1:** direct emissions from sources owned or controlled by the entity.
- **Scope 2:** indirect emissions from generation of purchased or acquired electricity, steam, heat or cooling consumed by the entity.
- **Scope 3:** all other indirect emissions in the value chain, upstream and downstream.

Scope 1 and 2 are required for a conformance claim to the Corporate Standard. Scope 3 is optional under the Corporate Standard but governed by the Scope 3 Standard when reported.

---

### Scope 1 Quantification

**Source categories:**

1. **Stationary combustion:** boilers, furnaces, turbines, generators.
2. **Mobile combustion:** owned or controlled vehicles, vessels and aircraft.
3. **Process emissions:** chemical or physical processes, such as cement calcination or aluminum smelting.
4. **Fugitive emissions:** intentional or unintentional releases, such as refrigerant leakage, methane from equipment and venting.

**Core calculation:**

$$E_{gas} = A \times EF_{gas}$$

where $A$ is activity data (fuel quantity, production volume) and $EF$ is the emission factor. For fuel combustion, $CO_2$, $CH_4$ and $N_2O$ factors are applied separately and converted with GWPs, though aggregated $CO_2e$ factors are often used.

For refrigerants, a common method is the mass balance (purchases and top-ups reconciled to inventory changes):

$$E_{refrigerant} = (Inv_{open} + Purchases - Inv_{close} - Disposals) \times GWP$$



---

### Scope 2 Quantification: Dual Reporting

Scope 2 Guidance requires reporting under two methods:

| Method | What it reflects | Emission factor |
| --- | --- | --- |
| Location-based | Average emissions intensity of the grid where consumption occurs | Grid-average factor for the region |
| Market-based | Emissions from the electricity the entity has chosen to purchase through contractual instruments | Hierarchy: supplier-specific or product-specific factors and instruments (EACs, PPAs), then residual mix, then grid average |

$$E_{loc} = \sum_i Q_i \times EF_{grid,i}$$



$$E_{mkt} = \sum_j \left(Q_j - Q_{EAC,j}\right) \times EF_{residual,j} + \sum_k Q_{EAC,k} \times EF_{instrument,k}$$

where $Q$ is electricity consumed in MWh and $Q_{EAC}$ is the quantity covered by qualifying instruments.

**Quality criteria for contractual instruments (2015 Guidance)** include that the instrument conveys the attribute claim, is the only instrument carrying that claim, is issued and redeemed close to the period of consumption, and comes from the same market as the consumption. Proposals under consultation would add hourly matching and deliverability criteria [Unverified final form].

**Disclosure under IFRS S2** requires location-based Scope 2 emissions, together with information about contractual instruments that provide information to users. ESRS E1 requires both location-based and market-based figures.

---

### Scope 3: Fifteen Categories

| Cat. | Name | Typical activity data | Typical method |
| --- | --- | --- | --- |
| 1 | Purchased goods and services | Supplier data, quantities, spend | Supplier-specific, hybrid, average-data, spend-based |
| 2 | Capital goods | Capex ledger, asset quantities | Spend-based or average-data |
| 3 | Fuel- and energy-related activities (not in Scope 1 or 2) | Fuel and electricity use | Upstream fuel factors, transmission and distribution losses |
| 4 | Upstream transportation and distribution | Tonne-km, freight spend | Distance-based or spend-based |
| 5 | Waste generated in operations | Waste by type and treatment | Waste-type-specific factors |
| 6 | Business travel | Distance, class, hotel nights | Distance-based, spend-based |
| 7 | Employee commuting | Survey, headcount, distance | Average-data |
| 8 | Upstream leased assets | Leased area, energy use | Asset-specific, average-data |
| 9 | Downstream transportation and distribution | Tonne-km, shipped volumes | Distance-based |
| 10 | Processing of sold products | Intermediate product volumes | Customer data, average-data |
| 11 | Use of sold products | Units sold, lifetime, energy use | Direct use-phase (required) and indirect use-phase (optional) |
| 12 | End-of-life treatment of sold products | Product mass and disposal mix | Waste-type-specific factors |
| 13 | Downstream leased assets | Leased area, energy use | Asset-specific, average-data |
| 14 | Franchises | Franchisee Scope 1 and 2 | Franchisee-specific or average-data |
| 15 | Investments | Investee emissions, ownership share | Investment-specific; financed emissions for financial institutions |

#### Calculation Methods and Data Quality Hierarchy

| Method | Description | Typical quality |
| --- | --- | --- |
| Supplier-specific | Primary data from the supplier, covering cradle-to-gate emissions of the product | Highest |
| Hybrid | Supplier data for some inputs, secondary for others | High to medium |
| Average-data | Physical activity (mass, units) times average secondary factor | Medium |
| Spend-based | Monetary spend times an environmentally extended input-output (EEIO) factor | Lowest, but broadest coverage |

$$E_{spend} = \sum_k S_k \times EF_{EEIO,k}$$

where $S_k$ is spend in sector $k$, with price-year and currency adjustments applied.

**Limitations of spend-based methods:** emissions rise with price inflation and fall with price cuts, regardless of actual physical activity. They do not reflect supplier decarbonization, and sector-average factors can mask large supplier differences.

#### Category 15 and Financed Emissions

For financial institutions, Category 15 includes financed emissions. The Partnership for Carbon Accounting Financials (PCAF) methodology is widely used. For a loan or investment in a company, the attribution factor is the outstanding amount divided by the investee's value:

$$AF = \frac{Outstanding\ Amount}{EVIC}$$

where EVIC is enterprise value including cash for listed companies. For unlisted companies, total equity plus debt is typically used. Financed emissions are:

$$E_{financed} = \sum_i AF_i \times E_i$$

PCAF assigns data quality scores from 1 (best, verified reported emissions) to 5 (estimated from economic activity proxies).

December 2025 amendments to IFRS S2 permit entities with asset management, commercial banking or insurance activities to limit Category 15 to financed emissions as defined in IFRS S2. They also permit alternative industry classifications to GICS. The amendments are effective for periods beginning on or after 1 January 2027, with early application permitted.

---

### Base Year, Recalculation and Quality Management

A base year is a historical period against which emissions are tracked. The entity should choose a representative year with reliable data and set a recalculation policy.

**Recalculation triggers** (when changes are significant, commonly using a significance threshold set by policy, often around 5% of base-year emissions):

- structural changes: mergers, acquisitions, divestments, outsourcing or insourcing
- changes in methodology or improvements in data accuracy
- discovery of significant errors

Organic growth or decline (changes in production volume or business activity) does not trigger recalculation.

**Data quality and uncertainty:**

- Document emission factor sources and dates.
- Assess uncertainty in activity data, factors and models (parameter, model and scenario uncertainty).
- Apply internal quality assurance (reconciliations, review sign-offs, data lineage).
- Maintain an inventory management plan.

---

### Reporting Requirements

A report claiming conformance with the Corporate Standard should include, at a minimum:

- the organizational boundary and consolidation approach
- the operational boundary and which Scope 3 categories are included
- total Scope 1 and Scope 2 emissions independent of any trades (sold, purchased or transferred offsets or credits)
- emissions data by gas in metric tonnes and in $CO_2e$
- the base year, base-year emissions and recalculation policy
- methodologies and emission factor sources
- any exclusions with justification

**Offsets and removals** are reported separately from the gross inventory. They are not netted against Scope 1, 2 or 3 emissions in a conformant inventory.

**Biogenic $CO_2$** from biomass combustion is reported separately from Scope 1 and is not included in the Scope 1 total, though $CH_4$ and $N_2O$ from biomass combustion are included.

---

### Links to Sustainability and Regulatory Frameworks

| Framework | Relevance |
| --- | --- |
| IFRS S2 | Requires absolute gross Scope 1, 2 and 3 emissions in $CO_2e$ using the GHG Protocol Corporate Standard (2004) unless jurisdictional relief applies. Scope 3 requires consideration of all 15 categories, with measurement approach and exclusions disclosed. Amendments effective 1 January 2027 provide relief for Category 15, industry classification, jurisdictional measurement methods and GWP values. |
| ESRS E1 (EU) | Gross Scope 1, 2 (location- and market-based) and 3 emissions. Scope and standard content are being simplified under the EU Omnibus package, so confirm the current delegated act [Unverified]. |
| SEC climate rules (US) | Would have required Scope 1 and 2 disclosure for certain filers with assurance phase-in. Stayed, and the SEC proposed rescission in May 2026. |
| California SB 253 | Scope 1 and 2 reporting from 2026 and Scope 3 from 2027 for covered entities, referencing the GHG Protocol. Confirm current implementation and litigation status [Unverified]. |
| GRI 305, CDP | Widely used voluntary disclosure frameworks that reference GHG Protocol methodologies |
| SBTi | Target-setting body whose criteria rely on GHG Protocol inventories. Target setting is separate from inventory accounting. |

---

### Assurance of GHG Information

| Standard | Use |
| --- | --- |
| ISAE 3410 | Assurance engagements on GHG statements |
| ISSA 5000 | General requirements for sustainability assurance engagements |
| ISO 14064-3 | Verification and validation of GHG statements |

Common practice is limited assurance on Scope 1 and 2, with reasonable assurance phasing in under some regimes. Scope 3 data are generally harder to assure because of estimation uncertainty and reliance on third-party data. Assurance providers focus on boundary completeness, source data traceability, emission factor appropriateness, calculation accuracy, estimates and judgments, and consistency with prior periods.

---

### Process Flow

```mermaid
flowchart TD
    A["Define organizational boundary: equity share, financial control or operational control"] --> B["Identify emission sources within Scope 1, 2 and 3"]
    B --> C["Screen Scope 3 categories for relevance and size"]
    C --> D["Collect activity data: fuel, electricity, spend, quantities, supplier data"]
    D --> E["Select emission factors and GWP vintage"]
    E --> F["Calculate emissions by gas and convert to CO2e"]
    F --> G{"Scope 2?"}
    G -- "Yes" --> H["Compute location-based and market-based totals"]
    G -- "No" --> I["Aggregate Scope 1 and Scope 3 results"]
    H --> I
    I --> J["Apply base-year and recalculation policy"]
    J --> K["Quality checks: reconciliations, uncertainty, reasonableness"]
    K --> L["Prepare disclosures: methods, exclusions, restatements"]
    L --> M["Assurance and management approval"]
    M --> N["Publish with connectivity to financial statements"]
```

---

### Worked Examples

**Example A: Scope 1 Inventory**

A manufacturer reports the following for the year (emission factors illustrative):

| Source | Activity data | Factor | Emissions |
| --- | --- | --- | --- |
| Diesel (fleet and generators) | 100,000 litres | 2.68 kg $CO_2$/litre | 268.0 t |
| Natural gas (boilers) | 1,500,000 kWh | 0.184 kg $CO_2e$/kWh | 276.0 t |
| Refrigerant HFC-134a leakage | 50 kg | GWP 1,300 (AR5) | 65.0 t |

**Output:** Scope 1 $= 268.0 + 276.0 + 65.0 = 609.0\ tCO_2e$. Under AR6 (GWP 1,530), refrigerant emissions would be 76.5 t, raising Scope 1 to 620.5 t.

**Example B: Scope 2 Dual Reporting**

Electricity consumed: 10,000 MWh. Grid average factor: 0.50 $tCO_2e$/MWh. The entity holds qualifying EACs covering 6,000 MWh (renewable, zero factor). The residual mix factor for the remaining consumption is 0.60 $tCO_2e$/MWh.

- Location-based: $10{,}000 \times 0.50 = 5{,}000\ tCO_2e$
- Market-based: $6{,}000 \times 0 + 4{,}000 \times 0.60 = 2{,}400\ tCO_2e$

**Output:** The 52% gap between the two totals ($(5{,}000 - 2{,}400)/5{,}000$) shows why disclosure of both methods and of instrument quality matters. If the 6,000 EACs failed eligibility under revised criteria, the market-based total would rise to $10{,}000 \times 0.60 = 6{,}000$ tonnes.

**Example C: Scope 3 Calculations**

- **Category 1, spend-based:** purchased goods and services spend of $10 million, sector factor 0.4 kg $CO_2e$ per $: $10{,}000{,}000 \times 0.4 = 4{,}000{,}000$ kg $= 4{,}000$ t.
- **Category 4, distance-based:** 2,000,000 tonne-km at 0.1 kg $CO_2e$/tonne-km $= 200{,}000$ kg $= 200$ t.
- **Category 11, direct use-phase:** 50,000 appliances sold, lifetime 12 years, 300 kWh per year, factor 0.4 kg $CO_2e$/kWh:

$$50{,}000 \times 12 \times 300 \times 0.4 = 72{,}000{,}000\ \text{kg} = 72{,}000\ t$$

Lifetime emissions are reported in the year of sale.

**Example D: Financed Emissions (Category 15)**

A bank lends $20 million to a listed company with EVIC of $500 million and annual emissions of 100,000 $tCO_2e$.

$$AF = \frac{20}{500} = 4\%, \qquad E_{financed} = 0.04 \times 100{,}000 = 4{,}000\ tCO_2e$$

**Example E: Consolidated Inventory and Intensity**

| Item | $tCO_2e$ |
| --- | --- |
| Scope 1 | 609 |
| Scope 2 (market-based) | 2,400 |
| Scope 2 (location-based, memo) | 5,000 |
| Scope 3: Cat. 1 | 4,000 |
| Scope 3: Cat. 4 | 200 |
| Scope 3: Cat. 6 (business travel, given) | 150 |
| Scope 3: Cat. 11 | 72,000 |
| Scope 3: Cat. 12 (end-of-life, given) | 900 |
| **Scope 3 total** | **77,250** |
| **Total (Scope 2 market-based)** | **80,259** |

Scope 3 share $= 77{,}250 / 80{,}259 \approx 96.3\%$. With revenue of $250 million, Scope 1 and 2 (market-based) intensity is $3{,}009 / 250 \approx 12.0\ tCO_2e$ per $ million.

**Example F: Base-Year Recalculation**

Base-year Scope 1 and 2 emissions were 3,200 t. The entity acquires a facility that emitted 400 t in the base year.

$$\frac{400}{3{,}200} = 12.5\%$$

This exceeds a 5% significance threshold, so the base year is recalculated to 3,600 t. Current-year emissions include the acquired facility from the acquisition date.

**Forensic recalculation sketch (Python):**

```python
# Illustrative inventory recomputation; factors are examples, not authoritative.
scope1 = {
    "diesel_l": (100_000, 2.68),          # litres, kg CO2 per litre
    "gas_kwh": (1_500_000, 0.184),        # kWh, kg CO2e per kWh
}
refrigerant_kg, gwp = 50, 1300            # AR5 HFC-134a

s1_t = sum(a * ef for a, ef in scope1.values()) / 1000 + refrigerant_kg * gwp / 1000

mwh, grid_ef = 10_000, 0.50
eac_mwh, residual_ef = 6_000, 0.60
s2_loc = mwh * grid_ef
s2_mkt = (mwh - eac_mwh) * residual_ef

s3 = {"cat1": 4_000, "cat4": 200, "cat6": 150, "cat11": 72_000, "cat12": 900}

print(round(s1_t, 1))                        # 609.0
print(s2_loc, s2_mkt)                        # 5000.0 2400.0
print(sum(s3.values()))                      # 77250
print(round(s1_t + s2_mkt + sum(s3.values())))  # 80259
```

---

### Forensic Accounting Perspective

GHG data are produced mostly outside the financial ledger, with less control infrastructure and more discretion. This creates opportunities for manipulation, error and misleading claims. Forensic examiners treat the inventory like any estimate-heavy disclosure: test boundaries, inputs, methods and consistency.

#### Red Flags

| Area | Red flag | Concern |
| --- | --- | --- |
| Boundary | Consolidation approach changed without explanation, or high-emitting subsidiaries or joint ventures excluded | Understated emissions |
| Boundary vs financials | Reporting entity list differs from the financial statement consolidation scope | Completeness gap, weak connectivity |
| Divestments and outsourcing | Emitting activity moved to a supplier or sold, with Scope 1 falling and Scope 3 not captured | Emissions shifted out of the inventory rather than reduced |
| Base year | Base year changed or not recalculated after structural change; unusually high base year | Flattering progress against targets |
| Scope 3 selection | Only low-emitting categories reported; major categories excluded with qualitative justification only | Understated total footprint |
| Scope 3 method | Switch from physical to spend-based data without disclosure; falling spend interpreted as decarbonization | Spurious reductions |
| Emission factors | Factors outdated, from unusually favorable regions or unsupported by a source | Biased results |
| GWP | GWP vintage changed or mixed across gases | Inconsistent totals |
| Scope 2 | Heavy reliance on unbundled certificates with weak provenance, double claims, or certificates from a different market | Overstated renewable claims |
| Intensity metrics | Intensity falls while absolute emissions grow, with intensity highlighted | Misleading emphasis |
| Offsets | Offsets netted against gross emissions or presented as reductions | Non-conformance with the Corporate Standard |
| Data trail | Energy quantities not reconcilable to invoices, meter data or the general ledger | Fabrication or error |
| Timing | Reporting periods differ from the financial year, or late-year data estimated and never trued up | Cutoff and accuracy issues |
| Incentives | Executive pay or loan margins tied to emissions KPIs with self-reported data | Motive to manipulate |

#### Analytical and Substantive Procedures

1. **Boundary reconciliation:** compare the list of facilities and entities in the inventory to the fixed asset register, lease schedules, legal entity list and consolidation workings. Investigate omissions.
2. **Activity data tracing:** reconcile fuel and electricity quantities to purchase invoices, meter readings, supplier statements and general ledger expense accounts. Test fuel spend divided by unit price against reported quantities.
3. **Recalculation:** rebuild a sample of calculations independently with documented factors and GWPs, as in the sketch above.
4. **Emission factor review:** confirm source, vintage, geography and applicability for each factor, and check for unexplained changes between years.
5. **Scope 2 instrument testing:** obtain certificate registries and retirement evidence, confirm the vintage and market match, and check that no other party claimed the same attributes.
6. **Scope 3 completeness:** compare category materiality screening to the spend ledger, product volumes and logistics records. Test whether excluded categories are truly immaterial.
7. **Trend and benchmark analysis:** compare absolute and intensity trends to production, revenue, headcount and peer ratios. Investigate reductions that are not supported by operational changes.
8. **Restatement analysis:** review prior-period restatements for patterns (frequent downward revisions, undisclosed changes).
9. **Target and incentive analysis:** map emissions KPIs to compensation, financing covenants and public pledges, and consider fraud triangle pressures.
10. **Consistency checks with the financial statements and narrative:** compare energy costs, capex on decarbonization, impairment assumptions and stated closure dates to the inventory and transition plan.

#### Typical Misstatement Patterns

- **Selective boundary:** excluding a subsidiary mid-year while retaining its revenue in the financial statements.
- **Reclassification between scopes:** moving emissions from a reported scope to an unreported category.
- **Double counting:** claiming the same renewable attributes in both the entity's market-based figure and a supplier's or another party's claim.
- **Aggregation errors:** mixing equity-share and operational control data across subsidiaries.
- **Unit and conversion errors:** kWh versus MWh, litres versus gallons, short tons versus tonnes, $CO_2$ versus $CO_2e$.
- **Stale or mismatched factors:** using factors for a different country, year or fuel grade.

Regulators and courts have pursued misleading sustainability claims, though cases to date concern mainly broader ESG or environmental marketing statements rather than GHG inventories specifically. A material misstatement in emissions data could carry legal, regulatory and financing consequences depending on jurisdiction and context.

---

### Common Pitfalls

| Pitfall | Better practice |
| --- | --- |
| Treating Scope 3 as a single figure | Disclose categories, methods and data quality by category |
| Equating spend decline with decarbonization | Use physical activity data where possible and disclose the method |
| Reporting only market-based Scope 2 | Report both, and explain instruments |
| Ignoring recalculation triggers | Apply and disclose a recalculation policy with a threshold |
| Mixing GWP vintages | Fix a vintage per period and disclose it |
| Netting offsets against the inventory | Report gross emissions and report offsets and removals separately |
| Boundary inconsistent with financial consolidation | Reconcile and explain differences |
| Assuming current rules are final | Monitor the revision programme and assess sensitivity |

---

**Key Points**

- The GHG Protocol provides the measurement framework for corporate emissions and underpins most disclosure regimes.
- Scope 1 and 2 are relatively well controlled. Scope 3 is usually the largest share of total emissions but the least certain.
- Scope 2 must be reported under both location-based and market-based methods. Revision proposals could tighten market-based criteria.
- Boundary choices, base-year policy, factors and GWPs drive reported results and are the main manipulation risks.
- Consistency between the GHG boundary, the financial statement consolidation scope and external narrative is a core forensic test.
- Existing GHG Protocol standards remain operative while the revision and ISO consolidation proceed. Entities should monitor and model sensitivity to potential changes.

**Conclusion**

Greenhouse gas accounting is an estimation discipline with explicit principles, boundaries and recalculation rules similar to financial reporting. Quality depends on documented boundaries, traceable activity data, appropriate factors and consistent methods. Forensic accountants and assurance practitioners should treat the inventory as management-prepared data subject to bias, test it against financial and operational records, and examine how it supports claims, targets and financing terms.

**Related Topics**

- IFRS S2 climate-related disclosures and GHG metric requirements
- ESRS E1 climate change disclosures
- Product carbon footprints and ISO 14067
- Financed emissions and PCAF methodology
- Carbon credits, offsets, removals and the Actions and Market Instruments workstream
- Energy attribute certificates and renewable electricity claims
- Science-based targets and transition plan disclosures
- Assurance of sustainability information (ISSA 5000, ISAE 3410, ISO 14064-3)
- Internal carbon pricing and its link to financial reporting
- Greenwashing detection and sustainability fraud investigation