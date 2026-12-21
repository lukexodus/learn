## GHG Protocol Standards Suite


### Overview

The **Greenhouse Gas Protocol (GHG Protocol)** is the most widely used set of accounting standards and guidance for measuring and managing greenhouse gas (GHG) emissions. It was established in the late 1990s through a partnership between the **World Resources Institute (WRI)** and the **World Business Council for Sustainable Development (WBCSD)**. The first Corporate Standard was published in 2001 and revised in 2004. The two partner organizations govern the standards, and development involves multi-stakeholder technical working groups and public consultation.

The GHG Protocol is **not a regulation and not an ISO standard**. It is a voluntary, privately governed accounting framework that has become the de facto reference because regulators, disclosure frameworks, and voluntary programs have adopted it as their measurement basis. Adoption is typically voluntary, though it becomes effectively mandatory where a regulation or disclosure standard references it (for example, IFRS S2 refers to it as the default measurement approach).

The suite is organized into **standards** (requirements, using "shall" language), **guidance** (non-mandatory implementation help), and **tools** (calculation spreadsheets and databases).

| Component | Type | Subject |
| --- | --- | --- |
| Corporate Accounting and Reporting Standard (2004 revised edition) | Standard | Organization-level inventory of Scope 1 and Scope 2, with optional Scope 3 |
| Scope 2 Guidance (2015) | Guidance amendment to the Corporate Standard | Dual reporting of location-based and market-based Scope 2 |
| Corporate Value Chain (Scope 3) Accounting and Reporting Standard (2011) | Standard | Indirect value chain emissions across 15 categories |
| Technical Guidance for Calculating Scope 3 Emissions (2013) | Guidance | Methods and data for each Scope 3 category |
| Product Life Cycle Accounting and Reporting Standard (2011) | Standard | Product-level carbon footprint |
| Project Protocol (2005) | Standard | Quantifying emission reductions from projects |
| Policy and Action Standard (2014) | Standard | Assessing the effect of policies and actions |
| Mitigation Goal Standard (2014) | Standard | Accounting for national and subnational mitigation goals |
| Global Protocol for Community-Scale GHG Inventories (GPC) | Standard | City and community-scale inventories (with C40 and ICLEI) |
| Land Sector and Removals Standard | Standard (in development) | Land-sector emissions and removals [Unverified: publication status] |
| Sector guidance and calculation tools | Guidance and tools | Sector-specific methods (for example, cross-sector and sector-specific calculation tools) |

**Key Points**

- The Corporate Standard, Scope 2 Guidance, and Scope 3 Standard are the three documents most organizations use for corporate inventories and are the ones referenced by most disclosure regimes.
- The suite is under active revision. WRI and WBCSD launched a multi-year revision process covering Scope 2, Scope 3, the Corporate Standard, and Actions and Market Instruments, with public consultations. Revised standards may differ materially from the current editions [Unverified: current timelines and status; check ghgprotocol.org].
- Accounting rules (what to count and how) are separate from reporting targets (how much to reduce). The GHG Protocol does not set reduction targets.

### Relevance to Digital Maturity and Sustainability

An inventory under the GHG Protocol is only as good as its data pipelines. Digital maturity influences credibility and cost of reporting:

- **Data collection and integration:** Automated feeds from utility meters, fuel cards, fleet telematics, ERP, travel booking, and procurement systems reduce manual transcription error and enable consolidation across entities.
- **Emission factor governance:** A controlled library with versioning (source, year, GWP set, geography) prevents silent factor changes and supports recalculation.
- **Calculation transparency:** Reproducible calculation logic and audit trails support assurance and regulatory scrutiny.
- **Base year and recalculation control:** Systems need entity-level change tracking (acquisitions, divestments, methodology changes) to apply the recalculation policy consistently.
- **Supplier data exchange:** Moving Scope 3 from spend-based estimates to supplier-specific data depends on structured data exchange with partners.
- **Interoperability:** A well-structured data model can feed multiple outputs (CDP, ESRS, IFRS S2, GRI 305, SBTi, and customer requests) from one inventory.

### Core Accounting and Reporting Principles

The Corporate Standard sets five principles that govern every accounting decision:

| Principle | Meaning |
| --- | --- |
| Relevance | The inventory appropriately reflects the company's emissions and serves the decision-making needs of users |
| Completeness | Account for and report all emission sources and activities within the chosen inventory boundary, and disclose and justify any exclusions |
| Consistency | Use consistent methodologies to allow meaningful comparisons over time, and document changes |
| Transparency | Address all relevant issues in a factual and coherent manner, with a clear audit trail |
| Accuracy | Reduce bias and uncertainty as far as practical, and ensure sufficient accuracy for decision-makers |

ISO 14064-1 uses the same five principles. This is one reason the two frameworks are commonly used together.

### Corporate Accounting and Reporting Standard

#### Setting Boundaries

**Organizational boundary:** The operations to include. A company selects one consolidation approach and applies it consistently.

| Approach | Rule | Typical use |
| --- | --- | --- |
| Equity share | Account for emissions according to ownership percentage (economic interest) | Joint ventures where ownership and risk-reward are aligned |
| Financial control | Account for 100% of emissions from operations over which the company has the ability to direct financial and operating policies to gain economic benefits | Aligns with financial reporting consolidation |
| Operational control | Account for 100% of emissions from operations over which the company (or a subsidiary) has full authority to introduce and implement its operating policies | Most commonly used approach |

Under the control approaches, emissions from operations not controlled are excluded from Scope 1 and 2 (they may fall in Scope 3, for example as investments). The standard requires that the company report using control or equity share consistently, and that Scope 3 reporting uses the same consolidation approach for defining boundary.

**Operational boundary:** The categorization of emissions into scopes.

#### Scopes

| Scope | Definition | Examples |
| --- | --- | --- |
| Scope 1 | Direct emissions from sources owned or controlled by the company | Stationary combustion (boilers, furnaces), mobile combustion (company vehicles), process emissions, fugitive emissions (refrigerant leaks, methane) |
| Scope 2 | Indirect emissions from generation of purchased or acquired electricity, steam, heat, or cooling consumed by the company | Purchased grid electricity, district heating |
| Scope 3 | All other indirect emissions in the value chain (optional under the Corporate Standard, with its own Scope 3 Standard for reporting) | Purchased goods, business travel, use of sold products |

```mermaid
flowchart LR
    U["Upstream activities (Scope 3)"] --> C["Reporting company"]
    C --> D["Downstream activities (Scope 3)"]
    C --> S1["Scope 1: direct emissions from owned or controlled sources"]
    E["Purchased electricity, steam, heat, cooling"] --> S2["Scope 2: indirect energy emissions"]
    S2 --> C
```

#### Gases Covered

The Kyoto Protocol basket of seven gases: **carbon dioxide (CO₂), methane (CH₄), nitrous oxide (N₂O), hydrofluorocarbons (HFCs), perfluorocarbons (PFCs), sulphur hexafluoride (SF₆), and nitrogen trifluoride (NF₃)**. Emissions are converted to carbon dioxide equivalent (CO₂e) using 100-year Global Warming Potentials (GWPs) from an IPCC assessment report. The GHG Protocol publishes a GWP table, and it recommends using values from the most recent IPCC assessment report or consistently stating the report used. Disclosing the GWP source is required. Disclosure frameworks may mandate a specific assessment report, so check the program [Inference: varies by program].

$$E_{CO_2e} = \sum_{g} E_{g} \times GWP_{g}$$

| Gas | GWP-100 (AR5) | GWP-100 (AR6) |
| --- | --- | --- |
| CO₂ | 1 | 1 |
| CH₄ (fossil) | 30 (AR5 including climate-carbon feedback; 28 without) | 29.8 |
| CH₄ (non-fossil) | 30 (with feedback) | 27.0 |
| N₂O | 265 (298 in AR4) | 273 |
| SF₆ | 23,500 | 25,200 |

Always confirm exact values (including treatment of climate-carbon feedbacks) against the published GHG Protocol GWP table before use.

#### Biogenic CO₂

CO₂ from biologically sequestered carbon (for example, burning biomass) is reported **separately from the scopes** and not included in the scope totals. CH₄ and N₂O emissions from biomass combustion are included in the scopes. Land use and carbon removals are subject to evolving guidance.

#### Base Year and Recalculation

The company chooses a base year with verifiable data and states the reason for the choice. The base year emissions must be recalculated when **significant changes** occur that would compromise consistency:

- Structural changes: mergers, acquisitions, divestments, outsourcing and insourcing.
- Changes in calculation methodology or improvements in data accuracy.
- Discovery of significant errors.

Organic growth or decline (changes in production, closures, or openings of owned operations) does **not** trigger recalculation. The company sets and discloses a **significance threshold** (a common practice is 5%, but the standard leaves the threshold to the company's policy).

$$E_{base,recalc} = E_{base} + \Delta E_{structural} + \Delta E_{method}$$

#### Calculation Approaches

The most common method is activity data multiplied by an emission factor:

$$E = AD \times EF$$

Other methods include direct measurement (continuous emissions monitoring), mass balance, and engineering estimates. Emission factors come from sources such as national inventory agencies, IPCC defaults, supplier-specific data, and databases. Their selection should be documented.

**Example**

```python
# Scope 1 and Scope 2 calculation with explicit GWPs (illustrative factors only)
GWP = {"CO2": 1, "CH4": 29.8, "N2O": 273}  # IPCC AR6 100-year, fossil CH4

# Natural gas combustion: activity in GJ; factors in kg gas per GJ (illustrative)
gas_gj = 20_000
ef_gas = {"CO2": 56.1, "CH4": 0.001, "N2O": 0.0001}
scope1_gas = sum(gas_gj * ef_gas[g] * GWP[g] for g in ef_gas)

# Refrigerant leak: 12 kg R-410A, GWP assumed 2,256 (illustrative; verify blend GWP)
scope1_refrig = 12 * 2256

# Purchased electricity: 4,000,000 kWh
elec_kwh = 4_000_000
ef_location = 0.45   # kg CO2e/kWh, grid average (illustrative)
ef_market = 0.10     # kg CO2e/kWh, supplier-specific/residual-adjusted (illustrative)
scope2_location = elec_kwh * ef_location
scope2_market = elec_kwh * ef_market

scope1 = (scope1_gas + scope1_refrig) / 1000  # tonnes
print(f"Scope 1: {scope1:,.1f} t CO2e")
print(f"Scope 2 location-based: {scope2_location/1000:,.1f} t CO2e")
print(f"Scope 2 market-based:   {scope2_market/1000:,.1f} t CO2e")
```

**Output**

```text
Scope 1: 1,149.8 t CO2e
Scope 2 location-based: 1,800.0 t CO2e
Scope 2 market-based:   400.0 t CO2e
```

Scope 1 is dominated by CO₂ from natural gas (about 1,122 t CO₂e) with a small contribution from refrigerant leakage (about 27 t CO₂e). The gap between the two Scope 2 values illustrates why reporting both methods matters. The numeric factors above are illustrative, so use verified, jurisdiction- and year-appropriate factors in a real inventory.

#### Uncertainty

The standard discusses statistical uncertainty (parameter and model) and recommends qualitative or quantitative uncertainty assessment. The GHG Protocol provides a cross-sector uncertainty calculation tool. For independent sources combined by addition, a common approximation is:

$$U_{total} = \frac{\sqrt{\sum_i (U_i E_i)^2}}{\left|\sum_i E_i\right|}$$

where $U_i$ is the relative uncertainty and $E_i$ the emission value of source $i$. For products of independent terms (activity data and factor), $U = \sqrt{U_{AD}^2 + U_{EF}^2}$. Correlated errors and skewed distributions call for approaches such as Monte Carlo simulation.

#### Required Report Content

A report in conformance with the Corporate Standard includes:

- Description of the company and the inventory boundary: organizational boundary, consolidation approach, operational boundary, and reporting period.
- Total Scope 1 and Scope 2 emissions independent of any trades (sales, purchases, transfers, or banking of allowances), reported separately.
- Emissions data for all seven GHGs separately, in metric tonnes and in tonnes of CO₂e.
- Year chosen as the base year, the emissions in the base year, the context for any significant changes that trigger recalculation, and the recalculation policy.
- Appropriate context for any significant emissions changes.
- Methodologies used for calculation or references to the sources, and any calculation tools used.
- Any specific exclusions of sources, facilities, and operations.

Optional information includes Scope 3 emissions, emission reduction targets, offsets and removals, and performance indicators such as intensity ratios.

### Scope 2 Guidance (2015)

The 2015 Scope 2 Guidance requires companies with operations in markets providing product or supplier-specific data in the form of contractual instruments to report Scope 2 using **two methods**:

| Method | Reflects | Factor sources |
| --- | --- | --- |
| Location-based | Average emissions intensity of grids on which energy consumption occurs | Grid-average emission factors |
| Market-based | Emissions from electricity that companies have purposefully chosen (or their lack of choice) | Contractual instruments, in a defined hierarchy |

**Contractual instruments** include energy attribute certificates (EACs: for example, Renewable Energy Certificates (RECs), Guarantees of Origin (GOs)), power purchase agreements (PPAs), supplier-specific emission rates, and residual mix factors.

Market-based factor hierarchy (best available first):

1. Energy attribute certificates, or equivalent instruments, that convey the information to the consumer.
2. Contracts (direct contracts for bundled energy attribute claims, or contracts for unbundled instruments).
3. Supplier or utility emission rates.
4. Residual mix (if no other data is available, and when available).
5. Other grid-average emission factors (location-based factors as the fallback, with disclosure).

**Quality criteria for contractual instruments** require, for example, that the instrument conveys the emission rate attribute, is the only instrument that carries the attribute claim, is tracked and redeemed by or on behalf of the reporting entity, and is issued and redeemed as close as possible to the period of energy consumption and from the same market as the consumer.

Double counting is a core risk. Residual mix factors reflect emissions after attributes have been claimed and removed, so using grid-average factors for unclaimed electricity can overstate or double count the benefit when instruments are also claimed. The 2015 guidance recommends the use of the residual mix where available.

$$E_{S2,market} = \sum_{k} Q_k \times EF_k$$

where $Q_k$ is the electricity quantity covered by instrument or factor $k$ and $EF_k$ is the corresponding emission factor (zero for qualifying renewable instruments).

The Scope 2 revision under way (including considerations on hourly matching and deliverability) may change the market-based requirements [Unverified: revised requirements pending finalization].

### Corporate Value Chain (Scope 3) Standard (2011)

The Scope 3 Standard enables companies to assess the entire value chain emissions impact and identify where reductions are most effective. It sets requirements for accounting and reporting and gives definitions of the 15 categories.

#### Upstream and Downstream Categories

| # | Category | Direction | Description |
| --- | --- | --- | --- |
| 1 | Purchased goods and services | Upstream | Cradle-to-gate emissions of purchased products and services |
| 2 | Capital goods | Upstream | Cradle-to-gate emissions of purchased capital goods |
| 3 | Fuel- and energy-related activities not included in Scope 1 or 2 | Upstream | Upstream fuel production, transmission and distribution losses |
| 4 | Upstream transportation and distribution | Upstream | Transportation and distribution of purchased products between tier 1 suppliers and the company, and paid outbound logistics |
| 5 | Waste generated in operations | Upstream | Disposal and treatment of waste generated in operations |
| 6 | Business travel | Upstream | Employee travel in vehicles owned by others |
| 7 | Employee commuting | Upstream | Employee travel between home and work |
| 8 | Upstream leased assets | Upstream | Operation of assets leased by the company (lessee) not in Scope 1 or 2 |
| 9 | Downstream transportation and distribution | Downstream | Transportation and distribution of sold products not paid for by the company |
| 10 | Processing of sold products | Downstream | Processing of intermediate products by downstream companies |
| 11 | Use of sold products | Downstream | Direct and indirect use-phase emissions of sold products |
| 12 | End-of-life treatment of sold products | Downstream | Disposal and treatment of sold products |
| 13 | Downstream leased assets | Downstream | Operation of assets owned by the company (lessor) and leased to others |
| 14 | Franchises | Downstream | Operation of franchises not in Scope 1 or 2 |
| 15 | Investments | Downstream | Operation of investments (including equity and debt investments and project finance) |

Mapping to ISO 14064-1 categories is approximate and not one-to-one, because ISO 14064-1 organizes indirect emissions into categories 3 to 6 using different boundaries. Reconcile carefully when reporting under both.

#### Requirements

- Companies must account for all Scope 3 emissions and disclose and justify any exclusions. In practice, companies screen all 15 categories and set a significance threshold to decide which to include. The standard provides criteria for identifying relevance (size, influence, risk, stakeholder, outsourcing, sector guidance, and others).
- Companies must account for emissions from each category separately, report them separately by scope 3 category, and disclose the types and sources of data, and the percentage of emissions calculated using primary data obtained from suppliers or other value chain partners.
- Companies must use the same consolidation approach (equity share, financial control, or operational control) for Scope 3 as for Scope 1 and 2.
- Companies must set a base year and recalculate under similar principles.
- Companies must **avoid double counting** within a scope 3 category, though the same emissions can legitimately appear in different companies' Scope 3 inventories since each company reports its own value chain.
- Scope 3 reporting is **not** meant to be used for summing across companies to produce a global total.

#### Calculation Methods

Methods range from least to most specific. Higher specificity generally improves accuracy and the ability to show reductions from supplier actions.

| Method | Description | Typical Use |
| --- | --- | --- |
| Spend-based | Economic value of purchases × EEIO emission factor | Screening, initial prioritization |
| Average-data | Physical quantity (mass, units) × average cradle-to-gate factor | Where physical data are known but supplier data are unavailable |
| Hybrid | Supplier-specific data for some activities plus average data for others | Transition stage |
| Supplier-specific | Allocated cradle-to-gate emissions data from suppliers | Strategic suppliers and material categories |

$$E_{S3,c1}^{spend} = \sum_i P_i \times EF_i^{EEIO}$$



$$E_{S3,c1}^{supplier} = \sum_s \left(Q_s \times EF_s\right)$$

When deflating spend across years or converting currency, use appropriate price indices and exchange rates to keep factors consistent with the data year.

#### Data Quality Indicators

The Standard recommends assessing data quality across technological, temporal, geographical representativeness, completeness, and reliability. It also recommends considering uncertainty. A simple scoring matrix helps prioritize data improvement.

**Example**

```python
# Scope 3 Category 1: hybrid approach with data quality flags (illustrative values)
purchases = [
    # (supplier, method, quantity_or_spend, factor, unit_label)
    ("Steel supplier A",   "supplier",  800,       2.10, "t"),        # kg CO2e/kg -> t * 1000 kg * factor
    ("Packaging supplier", "average",   150,       1.50, "t"),
    ("IT services",        "spend",     2_000_000, 0.20, "USD"),      # kg CO2e per USD
    ("Facilities services","spend",     900_000,   0.30, "USD"),
]

total_t = 0
by_method = {}
for name, method, q, ef, unit in purchases:
    kg = q * 1000 * ef if unit == "t" else q * ef
    t = kg / 1000
    total_t += t
    by_method[method] = by_method.get(method, 0) + t

for m, t in by_method.items():
    print(f"{m}: {t:,.1f} t CO2e ({100*t/total_t:.1f}%)")
print(f"Total Category 1: {total_t:,.1f} t CO2e")
```

**Output**

```text
supplier: 1,680.0 t CO2e (63.6%)
average: 225.0 t CO2e (8.5%)
spend: 735.0 t CO2e (27.8%)
Total Category 1: 2,640.0 t CO2e
```

The Standard requires reporting the percentage of emissions calculated using primary data from suppliers (here, 63.6%), which shows how mature the data collection is.

#### Prioritization and Screening

Because Scope 3 is large and uncertain, a typical workflow is:

```mermaid
flowchart TD
    A["Screen all 15 categories using spend-based estimates"] --> B["Apply relevance and significance criteria"]
    B --> C["Select categories for detailed accounting"]
    C --> D["Collect activity and supplier-specific data"]
    D --> E["Calculate with best available method per category"]
    E --> F["Assess data quality and uncertainty"]
    F --> G["Report by category, disclose exclusions and method"]
    G --> H["Target hotspots and engage suppliers"]
    H --> D
```

### Product Life Cycle Accounting and Reporting Standard (2011)

The Product Standard covers the life cycle GHG emissions of a single product, from raw material extraction to end-of-life, so that product-level information can support design decisions and consumer communication. It is consistent with life cycle assessment (LCA) approaches such as ISO 14040/14044 and with ISO 14067 for carbon footprint of products, though they are separate standards and the requirements differ in detail.

| Element | Requirement or guidance |
| --- | --- |
| Scope | Select the product and the functional unit (a quantified performance of the product), reporting period |
| Boundary | Cradle-to-grave is the default, with life cycle stages (material acquisition, production, distribution and storage, use, end-of-life) |
| Allocation | Avoid by subdivision or system expansion where possible, otherwise allocate using physical, economic, or other relationships, and document the choice |
| Data | Primary data for processes under the company's control, secondary data for others, with data quality assessment |
| Exclusions | Capital goods, and some other items, may be excluded (check the Standard) |
| Reporting | Report total product life cycle emissions, by life cycle stage, and by gas, with uncertainty and methodology |

Digital product passports and supplier data exchanges increasingly depend on consistent product-level footprint data.

### Other Standards in the Suite

**Project Protocol (2005).** Quantifies GHG reductions from specific projects relative to a baseline scenario, using project-based accounting rather than an organization's inventory. Concepts include baseline scenario selection, additionality assessment, and secondary effects (leakage). It differs from ISO 14064-2 in structure and in the way requirements are written, though both address project accounting. Offset programs typically define their own methodologies.

**Policy and Action Standard (2014).** Provides a framework for estimating the GHG effects of policies and actions, with steps including defining the assessment boundary, estimating baseline and policy scenario emissions, and monitoring performance.

**Mitigation Goal Standard (2014).** Guides national and subnational governments in designing and accounting for mitigation goals, including base year, target, and tracking.

**Global Protocol for Community-Scale GHG Inventories (GPC).** Developed with C40 Cities and ICLEI for city-level inventories, with BASIC and BASIC+ reporting levels and sector scopes (stationary energy, transportation, waste, industrial processes, agriculture and land use, and others) that map to territorial and activity-based scopes.

**Sector guidance and tools.** The suite includes calculation tools (for example, stationary combustion, mobile combustion, refrigeration and air conditioning, purchased electricity, and sector-specific tools). Tools are periodically updated, so users should confirm the current version and emission factor sources.

### Targets, Claims, and the Role of the Standard

The GHG Protocol sets accounting rules, and other initiatives build targets and claims on top:

| Initiative | Relationship |
| --- | --- |
| Science Based Targets initiative (SBTi) | Requires inventories aligned with the GHG Protocol and sets criteria for targets covering Scope 1, 2, and 3 |
| CDP | Disclosure platform with questionnaires based on GHG Protocol categories and methods |
| GRI 305 (Emissions) | References the GHG Protocol for methods and the scopes |
| IFRS S2 (ISSB) | Requires measuring GHG emissions following the GHG Protocol Corporate Standard unless a jurisdiction requires otherwise, and requires Scope 1, 2, and 3 disclosure (with phase-in and relief in some jurisdictions) [Unverified: jurisdictional adoption and relief provisions vary] |
| EU CSRD and ESRS E1 | Requires GHG disclosure with reference to the GHG Protocol, with ESRS-specific requirements on boundaries and methods, and subject to ongoing simplification changes [Unverified: check current status of ESRS and Omnibus changes] |
| US state disclosure laws (for example, California SB 253) | Reference the GHG Protocol for reporting Scope 1, 2, and 3 emissions, with phased timelines [Unverified: check implementing regulations and dates] |
| ISO 14064-1 | Compatible principles and categories, and can be used with the GHG Protocol |

Assurance of the inventory is typically performed under ISAE 3410 or ISO 14064-3, and the GHG Protocol does not itself require third-party verification, though it encourages it.

### Comparison with ISO 14064-1

| Aspect | GHG Protocol Corporate Standard | ISO 14064-1:2018 |
| --- | --- | --- |
| Governance | WRI and WBCSD (private partnership) | ISO (international standards body) |
| Boundary approaches | Equity share, financial control, operational control | Control (financial or operational) or equity share |
| Classification | Scope 1, 2, 3 | Six categories (direct, indirect from imported energy, transportation, products used, use of the organization's products, other) |
| Scope 3 / indirect | 15 categories with a dedicated standard | Organization defines significance criteria for indirect emissions |
| Scope 2 reporting | Dual reporting (location and market) | Requires disclosure of the approach used; check how dual reporting is handled |
| Verification | Encouraged, not required | Verification via ISO 14064-3 |
| Use in regulation | Referenced widely by disclosure rules | Referenced in some national schemes and by verification bodies |

### Implementation Roadmap

1. **Define purpose and scope:** Clarify the reporting program, audience, and timing (regulatory disclosure, supplier request, targets).
2. **Set boundaries:** Choose the consolidation approach, define the organizational structure, and document the reporting period.
3. **Identify sources:** Map facilities, fleets, processes, energy, refrigerants, and value chain activities across the 15 Scope 3 categories.
4. **Select the base year and policy:** Define the base year, significance threshold, and recalculation rules.
5. **Collect data and select factors:** Establish data owners, collection templates or integrations, and a controlled emission factor library with GWP set.
6. **Calculate and consolidate:** Compute by source, gas, and scope. Apply dual reporting for Scope 2. Screen Scope 3 and prioritize.
7. **Assess quality and uncertainty:** Document data quality, uncertainty, and exclusions.
8. **Review and verify:** Conduct internal review, and obtain external assurance where required or useful.
9. **Report and set targets:** Prepare the report with the required content and align targets with recognized methodologies.
10. **Improve:** Increase the share of primary data, automate data flows, and update the inventory annually.

### Digital Enablement Reference Architecture

| Layer | Capabilities |
| --- | --- |
| Sources | Utility meters, fuel cards, telematics, BMS and SCADA, ERP and procurement, travel and expense systems, supplier portals, HR and commuting surveys |
| Ingestion | APIs, file ingestion, EDI, OCR for utility bills, validation rules, unit conversion |
| Data platform | Time-series and relational stores, entity hierarchy, lineage, data quality flags |
| Calculation engine | Emission factor library (versioned), GWP sets, scope and category mapping, location and market-based Scope 2, uncertainty |
| Governance | Role-based access, approvals, locked reporting periods, recalculation workflow, audit trail |
| Outputs | Standard reports, disclosure mappings (ESRS, IFRS S2, CDP, GRI), target tracking, assurance packages |

### Common Pitfalls

- Mixing consolidation approaches across scopes or years without documenting and restating.
- Reporting only market-based Scope 2 and omitting location-based figures, or vice versa.
- Using outdated or inconsistent GWPs and emission factors, and not recalculating the base year when the methodology changes.
- Double counting renewable electricity claims through unbundled certificates that do not meet quality criteria, or ignoring the residual mix.
- Treating spend-based Scope 3 estimates as precise, and then claiming reductions that reflect changes in spend or prices rather than actual emissions.
- Excluding Scope 3 categories without a documented screening or justification.
- Failing to treat biogenic CO₂ separately.
- Summing Scope 3 across companies to claim a global total.
- Weak controls over spreadsheets, with no version control, review steps, or audit trail.

### Conclusion

The GHG Protocol suite supplies the shared accounting language for corporate and value chain emissions: Scope 1, 2, and 3 definitions, boundary approaches, calculation principles, and reporting requirements. Its Corporate, Scope 2, and Scope 3 documents anchor most disclosure regimes and target-setting programs, while the Product, Project, and community-scale standards address other levels of analysis. Because revisions are in progress, practitioners should design inventory systems with flexible boundaries, versioned emission factors, and clear recalculation logic. Organizations with mature, integrated data pipelines can produce credible, auditable inventories and reuse them across multiple regulatory and voluntary reporting needs.

### Related Topics

**Next Steps**

- ISO 14064-1, 14064-3, and ISO 14067 (carbon footprint of products)
- Scope 2 market-based accounting, EACs, PPAs, and hourly matching
- Scope 3 category deep dives (purchased goods, use of sold products, investments)
- PCAF Standard for financed emissions (Category 15)
- Science Based Targets initiative methodologies and net-zero standard
- IFRS S1/S2, EU CSRD/ESRS E1, and California SB 253/261
- Environmentally extended input-output (EEIO) databases and emission factor sources
- Carbon accounting software architecture and data governance
- Assurance standards (ISAE 3410, ISO 14064-3)
- Digital product passports and Partnership for Carbon Transparency (PACT) data exchange