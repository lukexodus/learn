## Scope 3 Value Chain Categories


### Overview

**Scope 3 emissions** are all indirect greenhouse gas (GHG) emissions, other than purchased-energy emissions, that occur in a reporting organization's value chain. They are consequences of the organization's activities, but they come from sources it neither owns nor controls. For many sectors they are the largest part of the footprint, and they are the hardest to measure.

The classification comes from the **GHG Protocol Corporate Value Chain (Scope 3) Accounting and Reporting Standard** (2011), which divides Scope 3 into **15 categories**: 8 upstream and 7 downstream. **ISO 14064-1:2018** uses six emission categories instead, and its indirect categories 3 to 6 correspond approximately to Scope 3.

Three terms from the wider inventory frame this topic:

- **Scope 1** covers direct emissions from owned or controlled sources.
- **Scope 2** covers emissions from purchased electricity, steam, heating, and cooling.
- The **organizational boundary** is the set of operations whose emissions are consolidated, chosen by an equity share, financial control, or operational control approach. The Scope 3 Standard requires the same consolidation approach for Scope 3 as for Scopes 1 and 2.

The categories exist to make Scope 3 accounting complete (all relevant value-chain activities are covered), consistent (the same activities are classified the same way across companies), and non-overlapping (each emission is placed in exactly one category within one company's inventory).

### Foundational Concepts

| Term | Definition |
| --- | --- |
| Upstream emissions | Emissions from purchased or acquired goods and services |
| Downstream emissions | Emissions from sold products and services, and from other activities after the point of sale |
| Value chain | All activities from raw material extraction to end-of-life of products, including suppliers, logistics, customers, and investments |
| Cradle-to-gate | Emissions from raw material extraction through production, up to the point where the product leaves the producer |
| Activity data | A quantified measure of the emitting activity, such as mass purchased, distance traveled, or energy used |
| Emission factor (EF) | Emissions per unit of activity data |
| Spend-based method | Estimates emissions by multiplying monetary spend by an economic-sector emission factor |
| Average-data method | Estimates emissions by multiplying physical quantities by average industry or process emission factors |
| Supplier-specific method | Uses emissions data collected from the actual suppliers or providers |
| Hybrid method | Combines supplier-specific data for some activities with average data for others |
| Screening | An initial, approximate estimate across all categories used to identify the significant ones |
| Relevance | The Scope 3 Standard's term for judging whether a category is significant enough to prioritize data quality efforts |
| Point-of-sale accounting | Counting lifetime emissions of a sold product in the reporting year in which it was sold |

Gases are converted to carbon dioxide equivalent (CO2e) with Global Warming Potentials (GWPs):

$$E_{CO_2e} = \sum_{g} m_g \times GWP_g$$

Here $m_g$ is the mass of gas $g$ and $GWP_g$ is its 100-year GWP. The organization must disclose the GWP set it uses (for example IPCC AR5 or AR6) and apply it consistently across all categories.

**Standing rules that apply across categories**

- Report each category separately.
- Account for all seven Kyoto gases (CO2, CH4, N2O, HFCs, PFCs, SF6, NF3), or disclose exclusions.
- Report biogenic CO2 separately from the scope totals.
- Do not net offsets or avoided emissions against Scope 3.
- Within one company, count each emission only once. Between companies, the same physical emission can legitimately appear in different scopes, so Scope 3 totals must not be summed across companies.

### Value Chain Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 490" width="900" height="490" font-family="Arial, Helvetica, sans-serif">
<title>Scope 3 Upstream and Downstream Categories (svg_diagram)</title>
<rect x="0" y="0" width="900" height="490" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Scope 3 Value Chain Categories (svg_diagram)</text>
<rect x="20" y="55" width="250" height="360" rx="10" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="145" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Upstream (Cat 1 to 8)</text>
<g font-size="12" fill="#0f172a">
<text x="35" y="115">1 Purchased goods and services</text>
<text x="35" y="147">2 Capital goods</text>
<text x="35" y="179">3 Fuel- and energy-related</text>
<text x="35" y="211">4 Upstream transportation</text>
<text x="35" y="243">5 Waste generated in operations</text>
<text x="35" y="275">6 Business travel</text>
<text x="35" y="307">7 Employee commuting</text>
<text x="35" y="339">8 Upstream leased assets</text>
</g>
<rect x="310" y="55" width="280" height="360" rx="10" fill="#f0fdf4" stroke="#15803d" stroke-width="2" stroke-dasharray="8 4" />
<text x="450" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Reporting company</text>
<rect x="335" y="105" width="230" height="95" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="450" y="130" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Scope 1</text>
<text x="450" y="152" text-anchor="middle" font-size="12" fill="#0f172a">Owned or controlled sources</text>
<text x="450" y="172" text-anchor="middle" font-size="12" fill="#0f172a">Combustion, process, fugitive</text>
<rect x="335" y="225" width="230" height="95" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="450" y="250" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Scope 2</text>
<text x="450" y="272" text-anchor="middle" font-size="12" fill="#0f172a">Purchased electricity, steam,</text>
<text x="450" y="292" text-anchor="middle" font-size="12" fill="#0f172a">heating, and cooling</text>
<text x="450" y="355" text-anchor="middle" font-size="12" fill="#0f172a">Organizational boundary</text>
<text x="450" y="375" text-anchor="middle" font-size="12" fill="#0f172a">sets what is Scope 1 and 2</text>
<rect x="630" y="55" width="250" height="360" rx="10" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="755" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Downstream (Cat 9 to 15)</text>
<g font-size="12" fill="#0f172a">
<text x="645" y="115">9 Downstream transportation</text>
<text x="645" y="147">10 Processing of sold products</text>
<text x="645" y="179">11 Use of sold products</text>
<text x="645" y="211">12 End-of-life treatment</text>
<text x="645" y="243">13 Downstream leased assets</text>
<text x="645" y="275">14 Franchises</text>
<text x="645" y="307">15 Investments</text>
</g>
<line x1="270" y1="235" x2="308" y2="235" stroke="#334155" stroke-width="2" marker-end="url(#a3)" />
<line x1="590" y1="235" x2="628" y2="235" stroke="#334155" stroke-width="2" marker-end="url(#a3)" />

<text x="450" y="445" text-anchor="middle" font-size="12" fill="`#0f172a`">Upstream: purchased or acquired goods and services. Downstream: sold products, leased assets, franchises, investments.</text>

<text x="450" y="465" text-anchor="middle" font-size="12" fill="`#0f172a`">Each category is reported separately in tCO2e.</text>

</svg>

### Summary of the 15 Categories

| No. | Category | Direction | Core activity |
| --- | --- | --- | --- |
| 1 | Purchased goods and services | Upstream | Cradle-to-gate emissions of purchased products and services |
| 2 | Capital goods | Upstream | Cradle-to-gate emissions of capitalized assets acquired in the year |
| 3 | Fuel- and energy-related activities (not in Scope 1 or 2) | Upstream | Upstream fuel and energy emissions and T&D losses |
| 4 | Upstream transportation and distribution | Upstream | Third-party transport and storage of purchased products and company-paid logistics |
| 5 | Waste generated in operations | Upstream | Third-party treatment of waste from the company's operations |
| 6 | Business travel | Upstream | Employee travel in vehicles the company does not own or operate |
| 7 | Employee commuting | Upstream | Employee travel between home and work |
| 8 | Upstream leased assets | Upstream | Operation of assets the company leases (as lessee) |
| 9 | Downstream transportation and distribution | Downstream | Transport and storage of sold products not paid for by the company |
| 10 | Processing of sold products | Downstream | Further processing of sold intermediate products |
| 11 | Use of sold products | Downstream | Emissions from customers' use of sold products |
| 12 | End-of-life treatment of sold products | Downstream | Disposal and treatment of sold products and packaging |
| 13 | Downstream leased assets | Downstream | Operation of assets the company owns and leases to others (as lessor) |
| 14 | Franchises | Downstream | Operation of franchisees (as franchisor) |
| 15 | Investments | Downstream | Operation of investments not consolidated in Scope 1 or 2 |

### Upstream Categories in Detail

#### Category 1: Purchased Goods and Services

- **Scope:** Cradle-to-gate emissions of all goods and services purchased or acquired in the reporting year that are not captured in Categories 2 to 8. This covers raw materials, components, packaging, outsourced manufacturing, IT and cloud services, consulting, marketing, and facility services.
- **Typical size:** Often the largest or second-largest upstream category.
- **Boundary notes:** Freight paid for by the supplier and embedded in the delivered price is part of Category 1. Freight paid for by the reporting company is Category 4.
- **Typical methods:** Supplier-specific product carbon footprints, average-data (kg of material multiplied by process factor), spend-based (spend multiplied by sector factor), or a hybrid.
- **Data sources:** Procurement and ERP spend data, bills of materials, supplier surveys, life cycle assessment (LCA) databases, and environmentally extended input-output (EEIO) factor sets.

#### Category 2: Capital Goods

- **Scope:** Cradle-to-gate emissions of final products acquired in the reporting year that the company capitalizes under its accounting rules (machinery, buildings, vehicles, equipment).
- **Boundary notes:** The full cradle-to-gate emissions are counted in the year of acquisition, with no depreciation or amortization. The split between Category 1 and Category 2 follows the company's own accounting treatment, so it is consistent only within a company.
- **Typical methods:** Spend-based (capital expenditure by asset class), average-data (mass or unit counts), or supplier-specific.

#### Category 3: Fuel- and Energy-Related Activities Not Included in Scope 1 or 2

This category captures four activities:

1. Upstream emissions of purchased fuels (extraction, refining, and transport).
2. Upstream emissions of purchased electricity, steam, heating, and cooling (the fuel supply chain to the generator).
3. Transmission and distribution (T&D) losses for purchased electricity consumed by the end user.
4. Generation of purchased electricity that is sold to end users (relevant to utilities and traders).

The formula for the typical (end-user) case is:

$$E_3 = \sum_f Q_f \times EF_{upstream,f} + \sum_e A_e \times EF_{T\&D+upstream,e}$$

Here $Q_f$ is the quantity of fuel $f$ and $A_e$ is the energy purchased in form $e$. This category derives from activity data already collected for Scope 1 and 2, so it is cheap to compute and often omitted by mistake.

#### Category 4: Upstream Transportation and Distribution

- **Scope:** Transport and distribution of products purchased in the reporting year between tier-1 suppliers and the company's own operations, in vehicles not owned or controlled by the company. It also includes third-party transport and distribution services purchased by the company, including outbound logistics and transport between the company's own facilities.
- **Typical methods:** Fuel-based, distance-based, or spend-based. The standard distance-based form is:

$$E_4 = \sum_{j} m_j \times d_j \times EF_{mode(j)}$$

Here $m_j$ is the mass shipped, $d_j$ is the distance, and $EF_{mode}$ is the factor per tonne-kilometre for the transport mode.

- **Practice:** Frameworks such as the GLEC Framework and ISO 14083 provide harmonized methods for logistics emissions. [Unverified: check the current edition and applicability.]

#### Category 5: Waste Generated in Operations

- **Scope:** Third-party disposal and treatment of waste generated in the company's own operations in the reporting year. This covers landfill, incineration, recycling, composting, and wastewater treatment.
- **Boundary notes:** Waste treated on site in equipment the company owns or controls is Scope 1. Emissions from producing the materials that later become waste belong in Category 1 or 2.
- **Typical methods:** Waste-type-specific (mass by waste stream and treatment route, multiplied by factors), supplier-specific, or spend-based.

$$E_5 = \sum_{w}\sum_{t} m_{w,t} \times EF_{w,t}$$

#### Category 6: Business Travel

- **Scope:** Employee transport for business purposes in vehicles owned or operated by third parties (aircraft, trains, buses, taxis, rental cars). Hotel stays are an optional inclusion in the standard, but many reporters include them.
- **Typical methods:** Distance-based (passenger-km multiplied by mode and class factor), fuel-based, or spend-based. Aviation factors may include or exclude radiative forcing uplift, so disclose the treatment. Non-CO2 aviation effects are generally outside the GHG Protocol inventory.

#### Category 7: Employee Commuting

- **Scope:** Employee travel between home and work in vehicles not owned or operated by the company. Teleworking energy use is an optional inclusion.
- **Typical methods:** Survey-based (sample surveys extrapolated to the workforce) or average-data (commuting norms by country).

$$E_7 = N_{emp} \times d_{work} \times \bar{D} \times EF_{mode}$$

Here $N_{emp}$ is the number of employees, $d_{work}$ is working days per year, $\bar{D}$ is average round-trip distance, and $EF_{mode}$ is the mode-weighted emission factor per passenger-km.

#### Category 8: Upstream Leased Assets

- **Scope:** Operation of assets leased by the reporting company (as lessee) in the reporting year and not already in Scope 1 or 2.
- **Boundary notes:** Whether a leased asset falls in Scope 1 and 2 or in this category depends on the lease type and the consolidation approach. Under operational control, a lessee with operating authority commonly includes the asset in Scope 1 and 2. Under financial control or equity share, operating leases often fall in Category 8. Document the interpretation, because lease classification can depend on the accounting standard applied.
- **Typical methods:** Asset-specific (metered energy), lessor-specific, or average-data (floor area multiplied by an intensity factor).

### Downstream Categories in Detail

#### Category 9: Downstream Transportation and Distribution

- **Scope:** Transport and distribution of sold products between the company's operations and the end consumer (including retail and storage) in vehicles and facilities not owned by the company, and where the company does not pay for the service.
- **Boundary notes:** If the company pays for outbound transport, it is Category 4. Customer travel to retail stores can be included.
- **Typical methods:** Distance-based, site-specific, or average-data.

#### Category 10: Processing of Sold Products

- **Scope:** Processing of intermediate products by third parties after sale, such as a chemical or metal producer selling to a manufacturer that transforms the material.
- **Boundary notes:** Not applicable to final products. The seller usually lacks direct data and must rely on customer data or industry averages.
- **Typical methods:** Site-specific (customer data) or average-data (process factors per tonne).

#### Category 11: Use of Sold Products

- **Scope:** Emissions from customers' use of goods and services sold in the reporting year. The standard distinguishes:
  - **Direct use-phase emissions (required where significant):** products that directly consume energy during use (vehicles, appliances, equipment, data-center hardware), fuels and feedstocks, and products that contain or form GHGs when used (refrigerants, fertilizers).
  - **Indirect use-phase emissions (optional):** products that indirectly consume energy during use, such as apparel that is laundered or food that is cooked.
- **Accounting basis:** The total expected lifetime emissions of products sold in the reporting year are counted in that year.

$$E_{11} = \sum_{p} N_p \times L_p \times C_p \times EF_{use}$$

Here $N_p$ is the number of units of product $p$ sold, $L_p$ is expected lifetime in years, $C_p$ is annual energy or fuel consumption per unit, and $EF_{use}$ is the emission factor of the energy used. For products that contain GHGs, replace $C_p \times EF_{use}$ with the expected leakage multiplied by the GWP.

- **Assumptions to document:** Lifetime, usage profile, grid or fuel factor over the lifetime (a static grid factor is common practice but may overstate emissions where grids decarbonize), and any scenario modeling.

#### Category 12: End-of-Life Treatment of Sold Products

- **Scope:** Waste disposal and treatment of products and packaging sold in the reporting year, at the end of their life.

$$E_{12} = \sum_{p} N_p \times m_p \times \sum_{w} f_{w} \times EF_{w}$$

Here $m_p$ is product mass, $f_w$ is the fraction treated by route $w$ (landfill, incineration, recycling, composting), and $EF_w$ is the factor for that route.

- **Boundary notes:** Recycling credits and avoided emissions are not netted. Document how recycling is treated (for example, a cut-off approach).

#### Category 13: Downstream Leased Assets

- **Scope:** Operation of assets owned by the reporting company (as lessor) and leased to other entities in the reporting year, not already in Scope 1 or 2.
- **Boundary notes:** This is the mirror image of Category 8, and the same lease and consolidation-approach rules apply. Typical for property companies, equipment lessors, and vehicle leasing firms.

#### Category 14: Franchises

- **Scope:** Operation of franchises (the franchisees' Scope 1 and 2 emissions) not included in the franchisor's Scope 1 or 2. It applies to franchisors only.
- **Typical methods:** Franchisee-specific data, or averages from sample sites multiplied by the number of franchises.

#### Category 15: Investments

- **Scope:** The operation of investments not consolidated in Scope 1 or 2, including equity investments, debt investments, and project finance. It is especially significant for financial institutions, and it also applies to companies with non-consolidated stakes in joint ventures and associates.
- **Equity-held operations:** Under a control approach, a company with an equity interest but no control reports its share of the investee's emissions here:

$$E_{15} = \sum_{j} s_j \times \left(E_{S1,j} + E_{S2,j}\right)$$

Here $s_j$ is the equity share in investee $j$ and $E_{S1,j}$ and $E_{S2,j}$ are the investee's Scope 1 and 2 emissions.

- **Financed emissions:** For loans and investments, a common approach from the Partnership for Carbon Accounting Financials (PCAF) attributes investee emissions in proportion to the financier's share:

$$E_{fin} = \sum_{c} \frac{O_c}{V_c} \times E_c$$

Here $O_c$ is the financier's outstanding exposure to counterparty $c$, $V_c$ is the counterparty's value (for example, enterprise value including cash for listed companies), and $E_c$ is the counterparty's emissions. [Unverified: attribution denominators and asset-class rules differ by PCAF edition and framework.]

### Classification and Boundary Decisions

#### Classification Workflow

```mermaid
flowchart TD
    A["Identify value chain activity and emission source"] --> B{"Inside Scope 1 or 2 under the consolidation approach?"}
    B -->|Yes| C["Report in Scope 1 or Scope 2"]
    B -->|No| D{"Upstream purchase or downstream sale or other?"}
    D -->|"Purchased or acquired"| E{"What was purchased?"}
    D -->|"Sold or otherwise downstream"| F{"What downstream activity?"}
    E -->|"Goods or services expensed"| G["Category 1"]
    E -->|"Capitalized assets"| H["Category 2"]
    E -->|"Fuel or energy upstream and T&D losses"| I["Category 3"]
    E -->|"Transport paid for by the company"| J["Category 4"]
    E -->|"Waste treated by third parties"| K["Category 5"]
    E -->|"Employee travel in third-party vehicles"| L["Category 6 or 7"]
    E -->|"Leased assets as lessee"| M["Category 8"]
    F -->|"Transport not paid for by the company"| N["Category 9"]
    F -->|"Processing of intermediate products"| O["Category 10"]
    F -->|"Customer use of products"| P["Category 11"]
    F -->|"Disposal of sold products"| Q["Category 12"]
    F -->|"Assets leased to others as lessor"| R["Category 13"]
    F -->|"Franchise operations"| S["Category 14"]
    F -->|"Equity, debt, or project finance"| T["Category 15"]
```

#### Common Boundary Questions

| Situation | Typical treatment |
| --- | --- |
| Inbound freight paid by the supplier and included in price | Category 1 (embedded in purchased product) |
| Inbound freight paid by the company | Category 4 |
| Outbound freight paid by the company | Category 4 |
| Outbound freight paid by the customer | Category 9 |
| Equipment capitalized under company accounting rules | Category 2 |
| Equipment expensed under company accounting rules | Category 1 |
| Waste treated in company-owned on-site equipment | Scope 1 |
| Waste sent to third-party treatment | Category 5 |
| Electricity purchased and consumed | Scope 2, with upstream fuel and T&D losses in Category 3 |
| Employees using company-owned vehicles | Scope 1 |
| Employees using rental cars or aircraft for business | Category 6 |
| Employee home-to-work travel | Category 7 |
| Lessee of an operating lease | Scope 1 and 2 or Category 8, depending on the consolidation approach and operating authority |
| Lessor of assets operated by tenants | Scope 1 and 2 or Category 13, depending on the same factors |
| Equity stake without control | Category 15 |
| Franchisee energy use (for the franchisor) | Category 14 |
| Intermediate product sold for further processing | Category 10 for the seller |
| Product that consumes energy while in use | Category 11 (direct use-phase) |

#### Timing

Scope 3 accounting is not purely "emissions during the reporting year." Several categories use point-of-sale or point-of-acquisition accounting:

- **Category 2:** full cradle-to-gate emissions in the year of acquisition.
- **Category 11 and 12:** lifetime use and end-of-life emissions of products sold in the reporting year, counted in that year.
- **Category 15:** the investee's emissions for the reporting period, allocated by the company's share.

Because of this, a growing company may see Scope 3 rise before real-world emissions occur, and a declining one may show falling Scope 3 while lifetime emissions from past sales continue.

### Screening, Relevance, and Boundary Setting

#### Process

1. Screen all 15 categories with a quick estimate (often spend-based or sector-average).
2. Rank categories by estimated size.
3. Apply relevance criteria to decide which categories need higher-quality data.
4. Collect higher-tier data for the relevant categories.
5. Document any exclusions with a justification and an estimate of their size.
6. Repeat the screening periodically and after structural change.

#### Relevance Criteria

| Criterion | Question |
| --- | --- |
| Size | Does the category contribute significantly to total Scope 3 emissions? |
| Influence | Could the company reduce the emissions through its choices or supplier engagement? |
| Risk | Does the category expose the company to climate-related risk (regulatory, reputational, supply)? |
| Stakeholders | Do customers, investors, or regulators consider the category important? |
| Outsourcing | Are activities that were previously in-house now outsourced? |
| Sector guidance | Does sector guidance or peer practice treat the category as significant? |
| Other | Are there requirements from reporting programs or target-setting frameworks? |

The standard does not give a numerical materiality threshold for exclusions. Practice for what counts as insignificant varies by company and reporting program, so quantify the excluded share and disclose it.

### Calculation Methods

#### Method Hierarchy

| Method | Data used | Accuracy | Effort | Typical use |
| --- | --- | --- | --- | --- |
| Supplier-specific | Supplier-reported cradle-to-gate or product footprints | Highest | High | Key suppliers and high-impact categories |
| Hybrid | Supplier data for some, averages for others | High to moderate | Moderate | Mixed data availability |
| Average-data | Physical quantities multiplied by average process or product factors | Moderate | Moderate | Materials, waste, transport, commuting |
| Spend-based | Monetary spend multiplied by sector EEIO factors | Lowest | Low | Screening, long-tail purchases |

#### Core Formulas

**Spend-based:**

$$E = \sum_{i} S_i \times EF_{i}, \qquad S_i = S_{i,\,nominal} \times \frac{CPI_{EF\ year}}{CPI_{spend\ year}} \times FX$$

Here $S_i$ is spend in the price year and currency of the emission factor. Adjust for inflation and currency, and watch for purchaser versus producer price bases.

**Average-data:**

$$E = \sum_{i} Q_i \times EF_{i}$$

Here $Q_i$ is the physical quantity (mass, volume, units) and $EF_i$ is the cradle-to-gate factor per unit.

**Supplier-specific with allocation:** When the supplier reports organization-level emissions rather than product-level data, allocate by economic or physical share:

$$E_{alloc} = E_{supplier} \times \frac{R_{buyer}}{R_{supplier}}$$

Here $R_{buyer}$ is the buyer's purchases from the supplier and $R_{supplier}$ is the supplier's total revenue (economic allocation). Mass-based allocation uses physical output instead. State which allocation basis is used, because it changes the result.

**Hybrid:** Sum supplier-specific results for covered purchases and apply average or spend-based factors to the remainder, taking care not to double count the covered portion.

#### Factor Sources

| Category of data | Typical sources |
| --- | --- |
| EEIO factors (spend-based) | Government and academic EEIO datasets, such as USEEIO and EXIOBASE |
| Product and material LCA factors | Commercial and open LCA databases, such as ecoinvent, plus industry association data |
| Transport and logistics | GLEC Framework, ISO 14083-aligned datasets, national conversion factors |
| Travel, hotels, waste, water | National conversion factor sets such as UK DESNZ and U.S. EPA |
| Financed emissions | PCAF database and methodology |
| Product carbon footprints | Supplier PCFs under ISO 14067 or industry frameworks |

[Unverified: dataset names, versions, and licensing change over time, so confirm availability and the current edition.]

### Worked Example

**Example**

A manufacturer of household appliances reports Scope 3 for one year. It sold 100,000 appliances, each with a mass of 25 kg, an expected lifetime of 10 years, and an annual consumption of 350 kWh. All emission factors are illustrative, and CH4 and N2O are included in the CO2e factors.

| Category | Activity data | Factor or method |
| --- | --- | --- |
| 1 Purchased goods | Steel 2,000 t; plastics 500 t; services spend 8,000,000 USD | 2.10 and 3.10 tCO2e/t (average-data); 0.25 kgCO2e/USD (spend-based) |
| 2 Capital goods | Capital spend 6,000,000 USD | 0.30 kgCO2e/USD |
| 3 Fuel and energy | Electricity 30,000 MWh; natural gas 150,000 GJ | 0.06 tCO2e/MWh (upstream plus T&D); 0.015 tCO2e/GJ |
| 4 Upstream transport | Road 12,000,000 t-km; sea 30,000,000 t-km | 0.10 and 0.015 kgCO2e/t-km |
| 5 Waste | Landfill 400 t; recycling 600 t | 0.50 and 0.02 tCO2e/t |
| 6 Business travel | Air 3,000,000 passenger-km; hotel 5,000 room-nights | 0.15 kgCO2e/pkm; 25 kgCO2e/night |
| 7 Employee commuting | 1,200 employees; 220 days; 30 km round trip | 0.12 kgCO2e/pkm |
| 8 Upstream leased assets | Leased warehouse 2,000 MWh | 0.40 tCO2e/MWh |
| 9 Downstream transport | 6,000,000 t-km | 0.09 kgCO2e/t-km |
| 11 Use of sold products | 100,000 units; 10 years; 350 kWh/year | 0.40 kgCO2e/kWh (static grid factor) |
| 12 End of life | 25 kg per unit; 70% recycled, 30% landfilled | 0.02 and 0.30 tCO2e/t |
| 15 Investments | 20% equity in a non-consolidated JV with 5,000 tCO2e (Scope 1 and 2) | Equity share |

Categories 10, 13, and 14 are not relevant to this business.

```python
def spend_based(spend_usd, ef_kg_per_usd):
    return spend_usd * ef_kg_per_usd / 1_000          # tCO2e


def average_data(quantity, ef_t_per_unit):
    return quantity * ef_t_per_unit                   # tCO2e


def activity_kg(quantity, ef_kg_per_unit):
    return quantity * ef_kg_per_unit / 1_000          # tCO2e


cat = {}

cat[1] = ("Purchased goods and services",
          average_data(2_000, 2.10) + average_data(500, 3.10)
          + spend_based(8_000_000, 0.25))
cat[2] = ("Capital goods", spend_based(6_000_000, 0.30))
cat[3] = ("Fuel- and energy-related activities",
          average_data(30_000, 0.06) + average_data(150_000, 0.015))
cat[4] = ("Upstream transportation and distribution",
          activity_kg(12_000_000, 0.10) + activity_kg(30_000_000, 0.015))
cat[5] = ("Waste generated in operations",
          average_data(400, 0.50) + average_data(600, 0.02))
cat[6] = ("Business travel",
          activity_kg(3_000_000, 0.15) + activity_kg(5_000, 25))

commute_pkm = 1_200 * 220 * 30
cat[7] = ("Employee commuting", activity_kg(commute_pkm, 0.12))
cat[8] = ("Upstream leased assets", average_data(2_000, 0.40))
cat[9] = ("Downstream transportation and distribution",
          activity_kg(6_000_000, 0.09))

units, life_y, kwh_y, ef_kwh = 100_000, 10, 350, 0.40
cat[11] = ("Use of sold products",
           activity_kg(units * life_y * kwh_y, ef_kwh))

mass_t = units * 25 / 1_000
cat[12] = ("End-of-life treatment of sold products",
           mass_t * (0.70 * 0.02 + 0.30 * 0.30))
cat[15] = ("Investments", 0.20 * 5_000)

total = sum(v for _, v in cat.values())

print(f"{'Cat':>3}  {'Category':<42}{'tCO2e':>11}{'Share':>8}")
for n, (name, val) in sorted(cat.items(), key=lambda kv: -kv[1][1]):
    print(f"{n:>3}  {name:<42}{val:>11,.1f}{val / total:>8.1%}")
print(f"{'':>3}  {'Total':<42}{total:>11,.1f}{1:>8.1%}")

up = sum(v for n, (_, v) in cat.items() if n <= 8)
down = sum(v for n, (_, v) in cat.items() if n >= 9)
print(f"{'Upstream (Cat 1-8):':<22}{up:>10,.1f} tCO2e")
print(f"{'Downstream (Cat 9-15):':<22}{down:>10,.1f} tCO2e")
```

**Output**



```
Cat  Category                                         tCO2e   Share
 11  Use of sold products                         140,000.0   87.7%
  1  Purchased goods and services                   7,750.0    4.9%
  3  Fuel- and energy-related activities            4,050.0    2.5%
  2  Capital goods                                  1,800.0    1.1%
  4  Upstream transportation and distribution       1,650.0    1.0%
 15  Investments                                    1,000.0    0.6%
  7  Employee commuting                               950.4    0.6%
  8  Upstream leased assets                           800.0    0.5%
  6  Business travel                                  575.0    0.4%
  9  Downstream transportation and distribution       540.0    0.3%
 12  End-of-life treatment of sold products           260.0    0.2%
  5  Waste generated in operations                    212.0    0.1%
     Total                                        159,587.4  100.0%
Upstream (Cat 1-8):   17,787.4 tCO2e
Downstream (Cat 9-15) 141,800.0 tCO2e
```

Console formatting and floating-point rounding may vary by environment.

Step-by-step verification of the main figures:

- **Category 1:** $2{,}000 \times 2.10 = 4{,}200$ t; $500 \times 3.10 = 1{,}550$ t; $8{,}000{,}000 \times 0.25 / 1000 = 2{,}000$ t. Sum: 7,750 t.
- **Category 3:** $30{,}000 \times 0.06 = 1{,}800$ t; $150{,}000 \times 0.015 = 2{,}250$ t. Sum: 4,050 t.
- **Category 4:** $12{,}000{,}000 \times 0.10 / 1000 = 1{,}200$ t; $30{,}000{,}000 \times 0.015 / 1000 = 450$ t. Sum: 1,650 t.
- **Category 7:** $1{,}200 \times 220 \times 30 = 7{,}920{,}000$ pkm; $7{,}920{,}000 \times 0.12 / 1000 = 950.4$ t.
- **Category 11:** $100{,}000 \times 10 \times 350 = 350{,}000{,}000$ kWh; $350{,}000{,}000 \times 0.40 / 1000 = 140{,}000$ t.
- **Category 12:** $100{,}000 \times 25 / 1000 = 2{,}500$ t of product; $2{,}500 \times (0.7 \times 0.02 + 0.3 \times 0.30) = 2{,}500 \times 0.104 = 260$ t.
- **Category 15:** $0.20 \times 5{,}000 = 1{,}000$ t.

Interpretation:

- Use of sold products (Category 11) accounts for about 88% of the total, which is typical for energy-consuming products. Efficiency improvements and cleaner grids affect the inventory far more than supplier-side measures.
- Category 11 depends heavily on assumptions (lifetime, usage, and the grid factor held constant for 10 years), so a modest change in these assumptions moves the total more than the rest of the upstream inventory combined. For example, a grid factor of 0.30 kgCO2e/kWh instead of 0.40 would lower the category from 140,000 t to 105,000 t.
- The upstream categories add up to about 17,800 t, with Category 1 leading. Because part of Category 1 is spend-based, replacing spend-based estimates for the largest suppliers with supplier-specific data is a sensible next step.
- Small categories such as waste and business travel matter less for the total but may matter for engagement and policy reasons.
- Category 3 (4,050 t) is derived from energy data that the company already holds for Scope 1 and 2, and would be omitted entirely if the inventory covered only the obvious purchase categories.

### Data Quality and Uncertainty

#### Data Quality Indicators

| Indicator | Question |
| --- | --- |
| Technological representativeness | Does the factor match the actual technology or process? |
| Geographical representativeness | Does the factor match the region of production or use? |
| Temporal representativeness | Does the factor reflect the right year? |
| Completeness | Is the full activity covered, including all relevant suppliers and products? |
| Reliability | Is the data traceable, measured, verified, or estimated? |

A common practice is to score each dimension on a five-point scale and record the score by category.

#### Uncertainty by Method

| Method | Typical uncertainty drivers |
| --- | --- |
| Spend-based | Price variation, inflation adjustment, sector aggregation, margin differences between suppliers |
| Average-data | Factor representativeness, quantity measurement |
| Supplier-specific | Allocation rules, boundary differences, reporting quality, verification |
| Use-phase (Category 11) | Lifetime, usage behavior, grid evolution, product mix |
| Investments (Category 15) | Investee data quality, estimation of unreported emissions |

[Inference: spend-based estimates are generally less precise than quantity-based or supplier-specific ones, but the actual error range depends on the sector and the data.]

For independent sources, uncertainty can be combined using root-sum-of-squares:

$$U_{total} = \frac{\sqrt{\sum_{i} (U_i \times E_i)^2}}{\left|\sum_{i} E_i\right|}$$

Here $U_i$ is the relative uncertainty of source $i$ and $E_i$ is its emissions. This assumes independence, and shared factors create correlation that can understate the total.

### Reporting Requirements

Core disclosures under the Scope 3 Standard include:

- Total Scope 3 emissions by category, in tCO2e, reported separately from Scope 1 and 2.
- Emissions by gas where available, and the GWP set used.
- Categories and activities included, and exclusions with justification.
- Organizational boundary and consolidation approach.
- Methods, emission factor sources, allocation methods, and assumptions (for example, product lifetimes).
- Data quality assessment and the share of emissions calculated from supplier-specific data.
- Base year, recalculation policy, and recalculations performed.
- Biogenic CO2 reported separately.

| Framework or program | Scope 3 relevance (summary) |
| --- | --- |
| GHG Protocol Corporate Standard | Scope 3 is optional at the corporate-inventory level |
| GHG Protocol Scope 3 Standard | Conformance requires accounting for all Scope 3 emissions, with disclosed and justified exclusions and separate reporting by category |
| ISO 14064-1:2018 | Reports indirect emissions in Categories 3 to 6, with significance assessment and documented methods |
| IFRS S2 (ISSB) | Requires gross Scope 3 emissions and disclosure of the categories included in the measurement, with additional requirements for financed emissions for certain entities |
| ESRS E1 (CSRD) | Requires gross Scope 3 emissions by significant category |
| CDP | Asks for emissions by category, calculation methods, and the share from supplier data |
| SBTi | Requires Scope 3 targets where Scope 3 is a large share of total emissions, with coverage thresholds [Unverified: criteria are under revision] |

[Unverified: disclosure requirements and phase-in dates are being amended in several jurisdictions, so confirm the current text and applicable dates before reporting.]

### Status of the Scope 3 Standard Revision

The 2011 Scope 3 Standard remains the operative text. The GHG Protocol is revising it for the first time since publication. A progress update released on 31 March 2026 is a working draft rather than a final standard. A complete draft for public consultation is still to follow, and formal review and ratification come after that. [seedling](https://www.seedling.earth/post/the-ghg-protocol-scope-3-updates-preparing-for-the-proposed-changes)

Proposals in the progress update include the following:

- A prescriptive completeness requirement, under which at least 95% of required Scope 3 emissions would need to be accounted for, with exclusions limited to 5% and the rule applying only to required (not optional) emissions. [onestopesg](https://onestopesg.com/esg-news/ghg-protocol-proposes-95-scope-3-coverage-rule-and-new-category-16-in-reporting-standard-update)
- Stricter data-quality disclosure, new rules for allocating supplier data in Category 1, and a restructuring of financed-emissions reporting across Category 15 and a proposed new Category 16. [agendi](https://agendi.co/news/scope-3-in-focus/)

The timeline has moved. In July 2026, the GHG Protocol announced that it and ISO will combine their corporate carbon accounting standards into a single harmonized standard, with a consolidated public consultation in Q2 2027 and publication in Q4 2028. Earlier secondary sources had expected a consultation in mid-2026 and a final standard in late 2027. [Unverified: all proposals are subject to change, and the dates above may shift again.] [ghgprotocol](https://ghgprotocol.org/blog/ghg-protocol-announces-key-standard-development-updates-faq-resource)

Practical implications [Inference: based on draft proposals]:

- A quantified coverage floor would remove much of the discretion in excluding categories, so documenting complete screening is already a sound practice.
- Greater emphasis on data-quality disclosure and supplier-data allocation would favor structured, traceable supplier data over spreadsheet estimates.
- Keep reporting under the 2011 Standard until the revised text is final, while checking inventory design against the proposals.

### Decarbonization Levers by Category

| Category | Abatement levers |
| --- | --- |
| 1 Purchased goods and services | Supplier engagement and targets, low-carbon materials and recycled content, design changes, procurement criteria, switching suppliers |
| 2 Capital goods | Low-carbon equipment specifications, longer asset life, refurbishment, lower-carbon construction materials |
| 3 Fuel and energy | Reducing Scope 1 and 2 energy use (this category falls with it), cleaner fuels and supply |
| 4 and 9 Transport | Modal shift, load optimization, route planning, low-carbon fuels, electrified fleets, consolidated shipping |
| 5 Waste | Waste prevention, reuse, recycling and diversion from landfill, organic waste treatment |
| 6 Business travel | Travel policy, virtual meetings, rail instead of air, lower-emission accommodation |
| 7 Employee commuting | Hybrid working policies, transit and cycling incentives, EV charging support |
| 8 and 13 Leased assets | Landlord engagement, green lease clauses, efficiency retrofits, metering |
| 10 Processing of sold products | Customer collaboration, product redesign, supplying lower-process-intensity materials |
| 11 Use of sold products | Energy-efficient design, electrification, refrigerant transitions, extended software and device efficiency, customer education, grid decarbonization (external) |
| 12 End-of-life | Design for recyclability and repair, take-back schemes, packaging reduction, circular business models |
| 14 Franchises | Franchise standards, shared energy programs, franchisee reporting |
| 15 Investments | Investee engagement, portfolio decarbonization targets, sector allocation, green financing |

Points to consider:

- **Influence differs by category.** In Categories 1 and 15, reductions depend on third parties, so engagement and contractual leverage matter.
- **Targets and boundaries must match.** Scope 3 targets should use the same organizational boundary and base year as the inventory, and they need recalculation rules for structural change.
- **Method upgrades can raise reported emissions.** Moving from spend-based to supplier-specific data can increase or decrease totals. Distinguish methodology changes from real reductions, for example by restating the base year.
- **Spend-based methods do not reward supplier action.** An economic-sector factor does not change when a supplier decarbonizes, so tracking reductions requires physical or supplier-specific data.

### Digital Maturity and Data Systems

| Data domain | Typical digital sources |
| --- | --- |
| Purchasing and spend | ERP, procurement and accounts-payable systems, spend cubes |
| Product composition | Bills of materials, product lifecycle management (PLM), product databases |
| Supplier data | Supplier portals, questionnaires, product carbon footprint (PCF) exchange networks, certifications |
| Logistics | Transport management systems (TMS), carrier reports, freight audit data |
| Travel and commuting | Travel booking tools, expense systems, HR data, surveys |
| Product use and end-of-life | Product specifications, sales volumes, telemetry from connected products, take-back records |
| Investments | Portfolio systems, investee disclosures, data vendors |
| Emission factors | Versioned factor libraries and LCA tool outputs |

Illustrative maturity progression [Inference: not a formal standard]:

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Annual spreadsheet screening, spend-based only, limited documentation |
| 2. Documented | Written methodology, category-level data owners, central factor library |
| 3. Integrated | Spend and product data feed a carbon-accounting platform, with mixed spend- and activity-based methods |
| 4. Automated | Supplier PCFs and primary data flow through structured exchange, with validation, versioned factors, and automated recalculation |
| 5. Assured and granular | Product-level and supplier-level footprints, audit-ready lineage, scenario modeling, and machine-readable disclosure |

Practices that support reliable Scope 3 data:

- Map each ledger account, product group, or supplier to a Scope 3 category and keep that mapping under change control.
- Keep a **factor library** with source, edition, year, units, and boundary (cradle-to-gate versus cradle-to-grave).
- Preserve **data lineage** from category totals back to invoices, bills of materials, supplier submissions, or surveys.
- Apply **validation rules**: unit checks, currency and inflation adjustment checks, range checks, and year-on-year variance tests.
- Track a **primary-data coverage ratio** (the share of emissions based on supplier-specific or measured data) as a data-quality KPI.
- Use standardized formats for exchanging product carbon footprints where available, such as the WBCSD Pathfinder Framework and ISO 14067. [Unverified: adoption varies, so confirm current specifications.]

### Common Pitfalls

- Reporting only a handful of "easy" categories without screening all 15 and documenting exclusions.
- Omitting Category 3, even though it derives from existing Scope 1 and 2 data.
- Double counting between categories, such as supplier-paid freight in both Category 1 and Category 4, or capital goods in both Category 1 and Category 2.
- Counting a leased asset in both Scope 1 or 2 and Category 8, or in the lessor's and lessee's inventories, without checking the consolidation approach.
- Using a different consolidation approach for Scope 3 than for Scopes 1 and 2.
- Applying spend-based factors without adjusting for inflation, currency, or price basis.
- Using cradle-to-gate factors for items that require cradle-to-grave (or the reverse).
- Misstating the use-phase in Category 11: wrong lifetime, wrong grid factor, or omission of direct use-phase emissions.
- Netting offsets, avoided emissions, or recycling credits against reported Scope 3 totals.
- Leaving out investments and equity stakes that are not consolidated.
- Changing methods between years without restating the base year, so that method changes look like real reductions.
- Adding Scope 3 totals across companies to estimate a sector or supply chain total.
- Assuming that a decrease in spend-based emissions reflects supplier decarbonization.

### Best Practices Checklist

1. Fix the organizational boundary and consolidation approach, and apply it to Scope 3.
2. Screen all 15 categories, record estimates, and rank them by size.
3. Apply relevance criteria, and document the rationale for each exclusion with an estimate of its size.
4. Select the most accurate practical method for significant categories, and improve it over time.
5. Document emission factor sources, versions, boundaries, GWP set, and price bases.
6. Define the category mapping from ledgers, products, and suppliers, and put it under change control.
7. Use supplier-specific data for the largest suppliers, and engage them with consistent templates and allocation rules.
8. Record assumptions for use-phase and end-of-life calculations, including lifetimes, usage profiles, and grid factors.
9. Report each category separately, with gas breakdown, data quality, and the share of primary data.
10. Set a base year and recalculation policy, and restate when methodologies, boundaries, or errors change results materially.
11. Align targets and reduction plans with the inventory boundary and categories.
12. Preserve an audit trail for every calculation, and review the inventory annually and after structural change.
13. Track the revision of the Scope 3 Standard, and test the inventory against proposed changes such as a completeness threshold.

**Key Points**

- Scope 3 covers all value chain emissions outside Scopes 1 and 2, and it is divided into 15 categories: 8 upstream and 7 downstream.
- Each category has a defined boundary, and classification depends on who purchases, pays, controls, and operates. Lease and consolidation-approach rules decide whether an asset sits in Scope 1 and 2 or in a Scope 3 category.
- Four calculation approaches (supplier-specific, hybrid, average-data, spend-based) trade effort against accuracy. Spend-based methods suit screening, and activity-based or supplier-specific methods support tracking real reductions.
- Several categories use point-of-sale accounting, so Category 11 (use of sold products) counts lifetime emissions of products sold in the year, and it often dominates the inventory for energy-using products.
- The worked example shows Category 11 at about 88% of Scope 3, with Category 1 as the largest upstream category.
- Screening, relevance assessment, and documented exclusions are core to defensible boundaries. Proposals under consultation for the revised standard include a quantified coverage floor.
- Category 15 covers equity stakes and financed emissions that are not consolidated in Scope 1 and 2.
- The revision of the Scope 3 Standard is ongoing and its timeline has shifted, so the 2011 Standard remains the basis for current reporting.
- Reliable Scope 3 reporting depends on governed data: category mapping, versioned factors, supplier data exchange, and traceable lineage.

**Related Topics**

- Organizational and operational boundaries
- Scope 1 direct emissions
- Scope 2 location-based and market-based methods
- Supplier engagement and product carbon footprints (ISO 14067, PCF exchange)
- Environmentally extended input-output (EEIO) and LCA databases
- Freight and logistics emissions accounting (GLEC Framework, ISO 14083)
- Use-phase modeling and product energy efficiency
- Financed emissions and PCAF methodology
- Base year selection and recalculation policy
- Setting science-based targets for Scope 3
- Data quality scoring and uncertainty analysis
- Assurance of GHG inventories (ISO 14064-3, ISAE 3410)
- Digital sustainability reporting and taxonomy tagging