## Emission Factors and Activity Data

### Overview

Almost every GHG inventory estimate is built from two ingredients: a measure of **what was done** (activity data) and a coefficient that converts that activity into **how much gas was emitted** (emission factor). The quality of an inventory depends on how well these two inputs are chosen, matched, documented, and managed.

The basic calculation is:

$$E = A \times EF$$

Here $E$ is the emission, $A$ is the activity data, and $EF$ is the emission factor. When several gases and sources are involved, emissions are converted to carbon dioxide equivalent (CO2e) with Global Warming Potentials (GWPs):

$$E_{CO_2e} = \sum_{s}\sum_{g} A_s \times EF_{s,g} \times GWP_g$$

Here $s$ indexes emission sources and $g$ indexes gases. This calculation approach is used by the **GHG Protocol** corporate standards, **ISO 14064-1:2018**, and the **IPCC Guidelines for National Greenhouse Gas Inventories**. The method applies to all three emission scopes:

- **Scope 1:** direct emissions from owned or controlled sources, such as fuel combustion, process emissions, and fugitive releases.
- **Scope 2:** indirect emissions from purchased electricity, steam, heating, and cooling.
- **Scope 3:** all other indirect emissions in the value chain (15 categories, from purchased goods to investments).

The same equation takes different inputs in each scope. For example, a Scope 1 boiler uses litres or MMBtu of fuel, Scope 2 uses MWh, and Scope 3 may use tonne-kilometres, kilograms of material, or currency spend.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| Activity data | A quantified measure of an emitting activity: fuel burned, energy purchased, distance traveled, material consumed, waste treated, or money spent |
| Emission factor (EF) | Mass of gas emitted per unit of activity, such as kg CO2 per litre of diesel or kg CO2e per kWh |
| Global Warming Potential (GWP) | A factor that converts a mass of a gas into CO2e over a time horizon, normally 100 years |
| Pre-aggregated (CO2e) factor | A factor that already combines CO2, CH4, N2O, and other gases using a specific GWP set |
| Gas-level factor | A factor for one gas that must be multiplied by that gas's GWP |
| Oxidation factor | Fraction of fuel carbon actually oxidized to CO2 during combustion |
| Heating value (HHV/LHV) | Energy content per unit of fuel. Higher heating value (gross) includes latent heat of water vapor and lower heating value (net) excludes it |
| Boundary of a factor | The lifecycle stages a factor covers, such as combustion only, well-to-tank, or cradle-to-gate |
| Proxy data | Data from a related activity or entity used to estimate missing activity data |
| Primary data | Data measured or collected directly from the actual process, site, or supplier |
| Secondary data | Data from generic or published sources that are not specific to the actual process |
| Spend-based factor | An emission factor per unit of currency, derived from economic input-output models |
| Intensity factor | Emissions or energy per unit of a driver such as floor area or production output |
| Data lineage | The traceable path from a reported figure back to the original records, factors, and calculations |

### Activity Data

#### What Counts as Activity Data

| Scope or category | Typical activity data | Typical unit |
| --- | --- | --- |
| Scope 1 stationary combustion | Fuel consumed | litres, m3, kg, MMBtu, therms, GJ |
| Scope 1 mobile combustion | Fuel consumed, or distance driven | litres, gallons, km, miles |
| Scope 1 process emissions | Material throughput or production | tonnes of clinker, ammonia, steel |
| Scope 1 fugitive emissions | Refrigerant charged or lost, gas leaked | kg of refrigerant |
| Scope 2 | Electricity, steam, heat, and cooling purchased | kWh, MWh, GJ |
| Scope 3 Category 1 and 2 | Mass, volume, or spend of purchased goods | tonnes, units, currency |
| Scope 3 Category 4 and 9 | Freight transported | tonne-km |
| Scope 3 Category 5 | Waste by treatment route | tonnes |
| Scope 3 Category 6 and 7 | Distance traveled, hotel nights | passenger-km, room-nights |
| Scope 3 Category 11 | Units sold, lifetime, energy use per unit | units, years, kWh/year |

#### Sources and Collection Methods

| Method | Description | Typical reliability |
| --- | --- | --- |
| Metered | Direct meter or flow measurement (electricity meters, fuel flow meters, tank gauges) | High |
| Invoiced or purchased | Utility bills, fuel invoices, purchase records | High to moderate (billing periods may not match reporting periods) |
| Fuel card or telematics | Fuel-card transactions, vehicle telematics | High to moderate |
| Inventory-change (mass balance) | Opening stock plus purchases minus closing stock | High if records are complete |
| Estimated | Calculated from drivers such as floor area, hours of operation, or headcount | Moderate to low |
| Surveyed | Sampled responses extrapolated to a population (for example, commuting surveys) | Moderate to low |
| Modeled | Output from simulation or allocation models | Variable |
| Supplier-reported | Data collected from suppliers, customers, or investees | Variable |

Direct measurement is preferred where it is practical and material. Estimates are acceptable for small or low-risk sources if the method is documented.

#### Unit Normalization

Activity data and emission factors must be in compatible units. Typical conversions are listed below. [Unverified: confirm values against the standard you apply, since some programs define slightly different constants.]

| Conversion | Value |
| --- | --- |
| 1 MMBtu | 10 therms = 1.055056 GJ ≈ 293.07 kWh |
| 1 MWh | 3.6 GJ |
| 1 GJ | ≈ 277.78 kWh |
| 1 US gallon | 3.78541 litres |
| 1 imperial gallon | 4.54609 litres |
| 1 short ton | 0.907185 tonnes |
| 1 mile | 1.609344 km |
| 1 nautical mile | 1.852 km |
| 1 barrel (oil) | ≈ 158.987 litres |

For fuels, three further conversions often cause errors:

- **Volume to mass:** multiply by the density, which varies by fuel grade and temperature.
- **Volume or mass to energy:** multiply by the heating value, which varies by fuel and by gross or net basis. Gas volumes also depend on reference temperature and pressure.
- **Energy basis:** gross (HHV) and net (LHV) values differ. For natural gas the ratio is roughly 1.11, and for liquid fuels roughly 1.06 to 1.07. [Inference: exact ratios vary with composition.]

When a factor is expressed per unit of energy and activity is in volume, convert with:

$$EF_{volume} = EF_{energy} \times HV_{volume}$$

Here $HV_{volume}$ is the heating value per unit volume, and it must be on the same gross or net basis as the factor.

#### Period Alignment

Bills rarely match the reporting period exactly. A common approach is to prorate by days:

$$A_{P} = \sum_{b} A_b \times \frac{|b \cap P|}{|b|}$$

Here $A_b$ is the quantity on bill $b$, $|b|$ is the number of days in the billing period, and $|b \cap P|$ is the number of those days that fall inside reporting period $P$. Where consumption is strongly seasonal, day-based proration can misallocate energy use. Meter-read or interval data are better.

#### Gap Filling and Estimation

When data are missing, estimate them with a documented, repeatable method and flag the result:

| Technique | Formula or description | Typical use |
| --- | --- | --- |
| Extrapolation | $\hat{A} = \bar{a} \times d$ (average daily use times days missing) | Short gaps in stable use |
| Intensity-based | $\hat{A} = I \times Q$ (intensity times driver, such as kWh/m2 times floor area) | Sites without bills |
| Regression | Fit consumption against degree-days or production | Weather- or output-dependent loads |
| Proxy site | Use a comparable site's data scaled by a driver | Small or unreachable sites |
| Prior-period carry forward | Reuse last period's value with a flag | Last resort |

[Inference: simple extrapolation and carry-forward methods can understate or overstate emissions where use is weather- or output-dependent.] Record the share of each inventory that is estimated, because it feeds data quality scoring.

#### QA/QC of Activity Data

- **Completeness:** check that every site, meter, and fuel type in the source register has data for every period.
- **Unit and magnitude checks:** detect kWh recorded as MWh, litres as gallons, or tonnes as kilograms.
- **Range checks:** compare against plausible bounds, such as consumption per square metre or per vehicle.
- **Variance tests:** flag large period-over-period changes and require an explanation (for example, a plant closure).
- **Reconciliation:** compare purchased fuel with metered consumption and stock changes, and compare billed electricity with sub-meter totals.
- **Duplicate and overlap checks:** detect invoices counted twice or bills that overlap.
- **Calibration records:** confirm meters are calibrated within the tolerance of their accuracy class.

### Emission Factors

#### Anatomy of an Emission Factor

A usable emission factor has more than a number. At minimum it needs:

| Attribute | Why it matters |
| --- | --- |
| Numerator (gas or CO2e) and denominator (activity unit) | Determines whether it can be applied to the activity data |
| Gases covered and GWP set | A pre-aggregated factor embeds its GWP set |
| Boundary | Combustion only, well-to-tank, well-to-wheel, cradle-to-gate, or cradle-to-grave |
| Basis | Gross or net heating value, generation or consumption (electricity), producer or purchaser price (spend) |
| Geography | Country, region, grid, or global |
| Reference year | Technology, fuel mix, and prices change |
| Technology or category | Fuel type, vehicle class, production route |
| Source and edition | Needed for audit and for restating prior periods |
| Uncertainty | A range or quality rating, where available |

#### Deriving Combustion Factors

For carbon in fuel, CO2 can be calculated from the fuel's carbon content:

$$EF_{CO_2} = w_C \times \frac{M_{CO_2}}{M_C} \times OF, \qquad \frac{M_{CO_2}}{M_C} = \frac{44.01}{12.011} \approx 3.664$$

Here $w_C$ is the carbon mass fraction and $OF$ is the oxidation factor. For a volume-based factor, multiply by fuel density:

$$EF_{CO_2,\,per\ litre} = \rho \times w_C \times 3.664 \times OF$$

For example, a liquid fuel with $w_C = 0.87$, $\rho = 0.84$ kg/L, and $OF = 1$ gives $0.84 \times 0.87 \times 3.664 \approx 2.68$ kg CO2 per litre. CO2 depends almost entirely on fuel carbon, so fuel-based CO2 estimates are robust. CH4 and N2O depend on combustion technology and conditions, so their factors vary by equipment type.

#### Types of Emission Factors

| Type | Description | Typical accuracy | Typical use |
| --- | --- | --- | --- |
| Site-specific measured | Derived from measurement at the actual source (stack testing, fuel analysis, continuous monitoring) | Highest | Large industrial sources |
| Supplier or product-specific | From supplier disclosures, product carbon footprints, or environmental product declarations | High if verified | Scope 3 Category 1 for key suppliers |
| National or regional published | Government or agency datasets for fuels, grids, transport, waste | Moderate to high | Most Scope 1, 2, and 3 activities |
| International default | Generic values from IPCC guidelines or international datasets | Moderate | Where national data are unavailable |
| Process-based LCA | From life cycle assessment databases | Moderate to high | Materials, products, services |
| Spend-based (EEIO) | Per unit of currency, from environmentally extended input-output models | Lowest | Screening and long-tail Scope 3 |

The IPCC describes a tier system for estimation approaches. Tier 1 uses default factors, Tier 2 uses country- or fuel-specific factors, and Tier 3 uses facility-specific measurement or detailed models. Accuracy generally increases with the tier, at the cost of data effort.

#### Factor Boundaries

The same fuel can have different factors depending on lifecycle boundary:

| Boundary | What it includes | GHG Protocol placement |
| --- | --- | --- |
| Combustion (tank-to-wheel, direct) | Emissions released when the fuel is burned | Scope 1 |
| Well-to-tank (WTT, upstream) | Extraction, processing, and delivery of the fuel | Scope 3 Category 3 (fuel- and energy-related activities) |
| Well-to-wheel (WTW) | Combustion plus WTT | Sum of Scope 1 and Scope 3 Category 3 |
| Cradle-to-gate | Raw material extraction to production gate | Scope 3 Category 1 and 2 |
| Cradle-to-grave | Cradle-to-gate plus use and end-of-life | Scope 3 Category 11 and 12 considerations |

Using a well-to-wheel factor for Scope 1 fuel combustion would put upstream emissions in the wrong scope and overstate Scope 1.

#### Electricity and Heat Factors

For purchased electricity, the factor depends on the method:

- **Location-based method:** uses the average emission factor of the grid where the electricity is consumed.
- **Market-based method:** uses factors tied to contractual instruments (energy attribute certificates, power purchase agreements, supplier-specific rates), a residual mix, or the grid average as a last resort.

Grid factors can be based on generation or on consumption (including transmission and distribution losses), so record the basis. T&D losses are reported by the end user in Scope 3 Category 3. Steam, heat, and cooling factors are often derived from fuel factors divided by plant efficiency:

$$EF_{heat} = \frac{EF_{fuel}}{\eta}$$

Here $\eta$ is the plant or boiler efficiency.

#### GWP Sets

Pre-aggregated factors embed the GWP set used to create them. The IPCC publishes new GWPs with each Assessment Report, and reporting programs prescribe or permit different sets.

| Gas | AR4 | AR5 | AR6 |
| --- | --- | --- | --- |
| CO2 | 1 | 1 | 1 |
| CH4 (fossil) | 25 | 30 | 29.8 |
| CH4 (non-fossil) | 25 | 28 | 27.0 |
| N2O | 298 | 265 | 273 |
| HFC-134a | 1,430 | 1,300 | 1,530 |
| SF6 | 22,800 | 23,500 | 25,200 |

AR4 does not distinguish fossil and non-fossil CH4. AR5 values shown exclude climate-carbon feedbacks, and a version that includes them gives higher CH4 and N2O values. [Unverified: confirm GWP values against the IPCC report and the reporting program you use.]

Practical implications:

- State the GWP set in every inventory, and do not mix sets across sources or years.
- A pre-aggregated CO2e factor cannot be re-based to a different GWP set without the underlying gas-level values.
- A change of GWP set changes reported totals even when nothing real has changed, so restate comparatives when the set changes.

#### Spend-Based Factors

Spend-based factors express emissions per unit of currency and must be matched to the price year, currency, and price basis (producer or purchaser price) of the factor:

$$S_{adj} = S_{nominal} \times \frac{CPI_{factor\ year}}{CPI_{spend\ year}} \times FX$$

Here $CPI$ is a price index and $FX$ converts currency. Then:

$$E = S_{adj} \times EF_{spend}$$

Spend-based factors treat all spending in a sector the same, so they do not reflect supplier-specific performance or price differences.

### Major Factor Sources

| Source | Typical coverage | Notes |
| --- | --- | --- |
| IPCC Guidelines (2006) and 2019 Refinement; IPCC Emission Factor Database | Default factors for fuels, industrial processes, agriculture, waste | International defaults, often in energy units on a net basis |
| U.S. EPA GHG Emission Factors Hub; eGRID | U.S. fuels, grid subregions, mobile combustion, transport, waste | Updated periodically |
| UK Government (DESNZ and Defra) GHG Conversion Factors | UK and widely used internationally for fuels, travel, freight, waste, water, WTT | Updated annually |
| National inventories and agency datasets (for example Australia, Japan, France, Germany) | National fuels, grids, products | Often better for the local context |
| IEA emission factors | National grid and fuel factors | Licensed |
| LCA databases (such as ecoinvent) | Materials, products, processes | Licensed, with cradle-to-gate boundaries |
| EEIO datasets (such as USEEIO and EXIOBASE) | Spend-based factors by sector and region | Used for screening |
| Logistics frameworks (GLEC Framework, ISO 14083) | Freight and logistics | Harmonized transport methods |
| PCAF | Financed emissions factors and methodology | Asset-class specific |
| Supplier data and environmental product declarations (EPDs) | Product-specific footprints | Quality depends on verification |

[Unverified: dataset names, editions, licensing, and coverage change over time. Confirm current availability and terms.]

Examples of how sources behave in practice:

- DESNZ published the 2026 edition of the UK Government greenhouse gas conversion factors on 11 June 2026. [compareyourfootprint](https://www.compareyourfootprint.com/en-gb/resources/uk-ghg-conversion-factors)
- In that edition the UK electricity factor fell by about a quarter, reflecting grid decarbonization together with a revised method that uses more recent data and shortens the reporting lag. A change of this kind lowers reported emissions with no change in activity, so it needs to be separated from real reductions when explaining year-on-year movement. [circularecology](https://circularecology.com/news/desnz-2026-uk-ghg-conversion-factors)
- The UK methodology paper reminds users to check whether heating values are on a gross or net calorific basis before calculating from energy use. [service](https://assets.publishing.service.gov.uk/media/6a2940543b15d05a7ce3202e/2026-GHG-conversion-factors-methodology-report.pdf)
- A third-party factor catalogue notes that the UK factors use AR5 GWPs for most categories, with some categories, such as bioenergy and hotel stays, on AR4. [Unverified: confirm the GWP basis for the edition you use.] [climatiq](https://www.climatiq.io/data/source/beis)
- The EPA Emission Factors Hub draws on the Greenhouse Gas Reporting Program, eGRID, the national inventory, the WARM waste model, and IPCC AR5, and its January 2025 update added grid gross loss percentages by eGRID subregion for calculating T&D losses in Scope 3 Category 3. [Unverified: a more recent edition may have been published, so check the current release.] [epa](https://epa.gov/climateleadership/ghg-emission-factors-hub)

### Selecting Emission Factors

#### Factor Selection Workflow

```mermaid
flowchart TD
    A["Define emission source and required boundary"] --> B{"Is measured or site-specific data available?"}
    B -->|Yes| C["Use measured or site-specific factor and record the method"]
    B -->|No| D{"Is verified supplier or product-specific data available?"}
    D -->|Yes| E["Use supplier or product-specific factor"]
    D -->|No| F{"Is a national or regional published factor available?"}
    F -->|Yes| G["Use the official factor matching geography and year"]
    F -->|No| H{"Is an international default available?"}
    H -->|Yes| I["Use IPCC or similar default and note higher uncertainty"]
    H -->|No| J["Use EEIO or proxy factor and flag low quality"]
    C --> K["Run fit checks: unit, boundary, basis, GWP set, geography, year"]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L{"Do all checks pass?"}
    L -->|No| M["Adjust the factor or select another source"]
    M --> B
    L -->|Yes| N["Store factor version and calculate emissions"]
```

#### Factor Fit Checklist

| Check | Question |
| --- | --- |
| Unit | Does the factor's denominator match the activity data unit exactly? |
| Boundary | Is the factor combustion-only, well-to-tank, or cradle-to-gate, as the scope and category require? |
| Basis | Are heating values gross or net, and is electricity on a generation or consumption basis? |
| GWP set | Does the factor use the same GWP set as the rest of the inventory? |
| Geography | Is the factor for the right country, region, or grid? |
| Time | Is the factor's reference year appropriate for the activity year? |
| Technology | Does it match the fuel, equipment, vehicle class, or process? |
| Completeness | Does it cover all relevant gases, including CH4, N2O, and fluorinated gases? |
| Biogenic carbon | Is biogenic CO2 separated from fossil CO2? |
| Licensing | Can the factor be used and disclosed under its licence terms? |

#### Rules of Thumb

- Prefer the most specific factor that is documented, current, and consistent in boundary with the activity.
- Use the same source for related items where possible, to avoid mixing methods.
- Apply the highest-quality data to the largest sources, and accept simpler factors for small ones, with a documented materiality rationale.
- Keep factor sets stable within a reporting period, and record every change.

### Calculation Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Activity Data to Emissions Calculation Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Activity Data to Emissions Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="150" height="250" rx="10" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="95" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Activity data</text>
<g font-size="11" fill="#0f172a" text-anchor="middle">
<text x="95" y="115">Meters and invoices</text>
<text x="95" y="140">Fuel cards and ERP</text>
<text x="95" y="165">Fleet telematics</text>
<text x="95" y="190">Maintenance logs</text>
<text x="95" y="215">Spend ledgers</text>
<text x="95" y="240">Surveys and supplier data</text>
</g>
<rect x="195" y="60" width="150" height="250" rx="10" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="270" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Validate and normalize</text>
<g font-size="11" fill="#0f172a" text-anchor="middle">
<text x="270" y="115">Unit conversion</text>
<text x="270" y="140">Period alignment</text>
<text x="270" y="165">Range and variance checks</text>
<text x="270" y="190">Gap filling with flags</text>
<text x="270" y="215">Reconciliation</text>
</g>
<rect x="370" y="60" width="150" height="250" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="445" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Select factor</text>
<g font-size="11" fill="#0f172a" text-anchor="middle">
<text x="445" y="115">Match boundary and basis</text>
<text x="445" y="140">Match geography and year</text>
<text x="445" y="165">HHV or LHV consistency</text>
<text x="445" y="190">Versioned factor library</text>
<text x="445" y="215">Source and licence recorded</text>
</g>
<rect x="545" y="60" width="150" height="250" rx="10" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="620" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Apply GWP</text>
<g font-size="11" fill="#0f172a" text-anchor="middle">
<text x="620" y="115">Gas-level factors</text>
<text x="620" y="140">Multiply by GWP set</text>
<text x="620" y="165">(AR5 or AR6, disclosed)</text>
<text x="620" y="190">Biogenic CO2 separated</text>
<text x="620" y="215">Offsets never netted</text>
</g>
<rect x="720" y="60" width="160" height="250" rx="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="800" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Emissions output</text>
<g font-size="11" fill="#0f172a" text-anchor="middle">
<text x="800" y="115">tCO2e by scope</text>
<text x="800" y="140">Category and site</text>
<text x="800" y="165">Gas breakdown</text>
<text x="800" y="190">Uncertainty estimate</text>
<text x="800" y="215">Audit trail</text>
</g>
<line x1="170" y1="185" x2="193" y2="185" stroke="#334155" stroke-width="2" marker-end="url(#a4)" />
<line x1="345" y1="185" x2="368" y2="185" stroke="#334155" stroke-width="2" marker-end="url(#a4)" />
<line x1="520" y1="185" x2="543" y2="185" stroke="#334155" stroke-width="2" marker-end="url(#a4)" />
<line x1="695" y1="185" x2="718" y2="185" stroke="#334155" stroke-width="2" marker-end="url(#a4)" />
<rect x="20" y="335" width="860" height="50" rx="8" fill="#f0fdf4" stroke="#15803d" stroke-width="2" />
<text x="450" y="357" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">E = A x EF x GWP, summed over sources and gases</text>
<text x="450" y="375" text-anchor="middle" font-size="11" fill="#0f172a">Every result links to its activity record, factor version, and calculation date</text>
</svg>

### Worked Example

**Example**

A facility reports annual emissions from six items. All factors are illustrative.

| Item | Activity data | Factor or method |
| --- | --- | --- |
| Natural gas (Scope 1) | 800,000 therms | 53.06 kg CO2, 1.0 g CH4, and 0.10 g N2O per MMBtu (1 therm = 0.1 MMBtu); fossil CH4 GWP 30 and N2O GWP 265 (AR5) |
| Diesel (Scope 1) | 50,000 litres | 2.68 kg CO2e/litre (pre-aggregated) |
| Electricity (Scope 2, location-based) | 6,000 MWh | Grid average 0.35 tCO2e/MWh |
| Refrigerant R-134a (Scope 1) | 40 kg lost (mass balance) | GWP 1,300 (AR5) |
| Purchased steel (Scope 3 Category 1) | 300 t | 2.10 tCO2e/t (average-data) |
| IT services (Scope 3 Category 1) | 500,000 USD (current-year prices) | 0.20 kgCO2e/USD in factor-year prices, price index 100 for the factor year and 125 for the spend year |

```python
GWP = {
    "AR5": {"CH4": 30,   "N2O": 265, "R134a": 1300},
    "AR6": {"CH4": 29.8, "N2O": 273, "R134a": 1530},
}


def natural_gas(therms, ar="AR5"):
    """Gas-level calculation, returns tCO2e."""
    mmbtu = therms * 0.1
    co2_t = mmbtu * 53.06 / 1_000
    ch4_t = mmbtu * 1.0 / 1_000_000
    n2o_t = mmbtu * 0.10 / 1_000_000
    g = GWP[ar]
    return co2_t + ch4_t * g["CH4"] + n2o_t * g["N2O"]


def refrigerant(kg_lost, ar="AR5"):
    return kg_lost * GWP[ar]["R134a"] / 1_000


def spend_based(spend, ef_kg_per_usd, cpi_factor_year, cpi_spend_year):
    adjusted = spend * cpi_factor_year / cpi_spend_year
    return adjusted * ef_kg_per_usd / 1_000


items = [
    ("Natural gas (Scope 1)",           "fuel x factor", natural_gas(800_000)),
    ("Diesel (Scope 1)",                "fuel x factor", 50_000 * 2.68 / 1_000),
    ("Electricity (Scope 2, location)", "grid average",  6_000 * 0.35),
    ("Refrigerant R-134a (Scope 1)",    "mass balance",  refrigerant(40)),
    ("Purchased steel (Scope 3 Cat 1)", "average-data",  300 * 2.10),
    ("IT services (Scope 3 Cat 1)",     "spend-based",
     spend_based(500_000, 0.20, 100, 125)),
]

total = sum(v for _, _, v in items)

print(f"{'Item':<34}{'Method':<14}{'tCO2e':>10}{'Share':>8}")
for name, method, val in sorted(items, key=lambda r: -r[2]):
    print(f"{name:<34}{method:<14}{val:>10,.1f}{val / total:>8.1%}")
print(f"{'Total':<34}{'':<14}{total:>10,.1f}{1:>8.1%}")

for ar in ("AR5", "AR6"):
    print(f"{ar}: natural gas {natural_gas(800_000, ar):,.1f} t | "
          f"refrigerant {refrigerant(40, ar):,.1f} t")

before = 6_000 * 0.35
after = 6_000 * 0.28
print(f"Factor edition effect: {before:,.1f} -> {after:,.1f} tCO2e "
      f"({after - before:+,.1f})")
```

**Output**



```
Item                              Method         tCO2e   Share
Natural gas (Scope 1)             fuel x factor  4,249.3   58.6%
Electricity (Scope 2, location)   grid average   2,100.0   29.0%
Purchased steel (Scope 3 Cat 1)   average-data     630.0    8.7%
Diesel (Scope 1)                  fuel x factor    134.0    1.8%
IT services (Scope 3 Cat 1)       spend-based       80.0    1.1%
Refrigerant R-134a (Scope 1)      mass balance      52.0    0.7%
Total                                              7,245.3  100.0%
AR5: natural gas 4,249.3 t | refrigerant 52.0 t
AR6: natural gas 4,249.4 t | refrigerant 61.2 t
Factor edition effect: 2,100.0 -> 1,680.0 tCO2e (-420.0)
```

Console formatting and floating-point rounding may vary by environment.

Step-by-step verification of the main figures:

- **Natural gas CO2:** $800{,}000 \times 0.1 = 80{,}000$ MMBtu; $80{,}000 \times 53.06 / 1000 = 4{,}244.8$ t.
- **Natural gas CH4:** $80{,}000 \times 1.0 / 10^6 = 0.08$ t; $0.08 \times 30 = 2.4$ tCO2e.
- **Natural gas N2O:** $80{,}000 \times 0.10 / 10^6 = 0.008$ t; $0.008 \times 265 = 2.12$ tCO2e. The total is $4{,}244.8 + 2.4 + 2.12 = 4{,}249.32$ tCO2e.
- **Diesel:** $50{,}000 \times 2.68 / 1000 = 134.0$ tCO2e.
- **Electricity:** $6{,}000 \times 0.35 = 2{,}100$ tCO2e.
- **Refrigerant:** $40 \times 1{,}300 / 1000 = 52.0$ tCO2e.
- **Steel:** $300 \times 2.10 = 630$ tCO2e.
- **IT services:** $500{,}000 \times 100 / 125 = 400{,}000$ USD in factor-year prices; $400{,}000 \times 0.20 / 1000 = 80.0$ tCO2e.

Interpretation:

- Natural gas and electricity together account for about 88% of the total, so improvements in their data quality matter most.
- Switching from AR5 to AR6 changes the gas-level items (natural gas by about 0.1 t, refrigerant by about 9 t, or 18%). The refrigerant effect is large because HFC GWPs changed substantially between reports. Pre-aggregated items (diesel, electricity, steel, and the spend-based item) cannot be re-based without the underlying gas-level factors, which illustrates why the GWP set must be stored with each factor.
- A drop in the electricity factor from 0.35 to 0.28 tCO2e/MWh reduces the result by 420 t with no change in consumption. This is the effect of a factor edition, not an operational reduction, so it should be disclosed and tracked separately from activity-driven change.
- The spend-based item is small here, but it is the least precise. Its result depends on the price index adjustment and on a sector average that says nothing about the specific supplier.

### Uncertainty and Data Quality

For a single estimate of the form $E = A \times EF$, the relative uncertainty of independent inputs combines as:

$$U_E = \sqrt{U_A^2 + U_{EF}^2}$$

Here $U_A$ and $U_{EF}$ are the relative uncertainties (as fractions) of activity data and the emission factor. For example, if natural gas consumption is known within 2% and the factor within 5%, then $U_E = \sqrt{0.02^2 + 0.05^2} \approx 5.4\%$.

For a total across independent sources:

$$U_{total} = \frac{\sqrt{\sum_{i} (U_i \times E_i)^2}}{\left|\sum_{i} E_i\right|}$$

This assumes independence between sources. Shared factors or systematic biases produce correlated errors, which can make real uncertainty larger than the calculation shows.

| Data type | Typical uncertainty drivers |
| --- | --- |
| Metered fuel and electricity | Meter accuracy, calibration, billing estimates |
| Estimated activity | Driver assumptions, extrapolation method |
| Default fuel factors | Fuel composition variation, heating value basis |
| Grid factors | Annual averaging, regional granularity, publication lag |
| Refrigerant leakage | Leak-rate assumptions, record completeness |
| Spend-based factors | Price variation, sector aggregation, inflation adjustment |
| Supplier-reported data | Boundary differences, allocation methods, verification |

[Inference: spend-based and proxy-based estimates are usually less precise than metered or measured ones, but magnitudes depend on sector and data.]

Common data quality indicators, recorded per source:

| Indicator | Question |
| --- | --- |
| Technological representativeness | Does the factor match the actual technology or process? |
| Geographical representativeness | Does it match the region? |
| Temporal representativeness | Does it match the reporting year? |
| Completeness | Are all relevant sources, sites, and gases covered? |
| Reliability | Is the data measured and traceable, or estimated? |

A five-point scale per indicator is a common convention, and the results can be aggregated into a data quality score per category.

### Managing Emission Factors Over Time

#### Factor Library Design

A governed factor library prevents silent changes and supports restatement. Each record should hold:

| Field | Purpose |
| --- | --- |
| Factor ID | Stable key referenced by calculations |
| Name and description | Identifies the activity and category |
| Value, numerator unit, denominator unit | The coefficient and its units |
| Gas and GWP set | Prevents mixing GWP sets |
| Boundary and basis | Combustion, WTT, cradle-to-gate, HHV or LHV, generation or consumption |
| Geography | Country, region, or grid |
| Valid-from and valid-to dates | Supports time-correct calculations |
| Source, edition, and URL | Citation for audit |
| Licence and usage terms | Controls disclosure and redistribution |
| Uncertainty or quality rating | Feeds uncertainty analysis |
| Status and approver | Draft, approved, deprecated |

#### Update and Restatement Practices

- Treat published factors as immutable once used. Create new versions rather than overwriting.
- Record which version each calculation used, so any reported figure can be reproduced.
- Define a policy for adopting new editions (for example, annual update at a fixed point in the reporting cycle).
- Separate the effect of **activity change**, **factor change**, and **methodology change** when explaining year-on-year movements.
- Where a factor or GWP change is material, restate the base year and comparatives according to the recalculation policy, or at least disclose the effect.
- Keep deprecated factors available for restatement and audit.

#### Time-Varying Factors

Annual averages are standard practice. More granular data, such as monthly, hourly, or marginal grid factors, can improve analysis and decision-making, but they should be labeled and kept separate from the reported inventory unless the reporting program permits them. [Inference: higher-resolution factors require matching high-resolution activity data, otherwise the extra precision adds little.]

### Reporting and Disclosure

Typical disclosures about factors and activity data:

- Emission factor sources and editions, including the data year.
- GWP values and the Assessment Report used.
- Heating value basis (gross or net) and conversion assumptions.
- Methods for each major source (measured, calculated, estimated, spend-based).
- Share of emissions estimated or based on proxy or spend data.
- Treatment of biogenic CO2, which is reported separately from scope totals.
- Estimation methods for missing data and the extent of gap filling.
- Any change in factors, GWP set, or methodology and its effect on comparatives.
- Uncertainty and data quality assessments.

| Framework or program | Relevance to factors and activity data (summary) |
| --- | --- |
| GHG Protocol standards | Require documentation of methodologies, emission factor sources, and exclusions |
| ISO 14064-1:2018 | Requires documented quantification methods, emission factor selection, data quality, and uncertainty assessment |
| IFRS S2 (ISSB) | Requires disclosure of the measurement approach, inputs, and assumptions, including the GWP values used |
| ESRS E1 (CSRD) | Requires disclosure of methodologies, significant assumptions, and emission factor sources |
| CDP | Asks for emission factor sources, methodologies, and the GWP set |
| Regulatory programs (for example the EPA Greenhouse Gas Reporting Program and the EU Emissions Trading System) | Prescribe monitoring methods, factor tiers, and sometimes the factors themselves |

[Unverified: sustainability disclosure requirements are being amended in several jurisdictions, so confirm current text and dates before reporting.]

Where a regulatory program prescribes factors or tiers, its values can differ from those used for a voluntary corporate inventory. Reconcile the two and explain the differences.

### Digital Maturity and Data Systems

| Data domain | Typical digital sources |
| --- | --- |
| Energy and fuel consumption | Utility portals, smart meters, building management systems, fuel-card platforms, tank telemetry |
| Fleet activity | Telematics, fleet management systems |
| Process and production data | Historians, SCADA, laboratory information systems, production planning systems |
| Procurement and spend | ERP, accounts payable, procurement platforms |
| Product and materials | Bills of materials, product lifecycle management |
| Travel and commuting | Booking tools, expense systems, HR records, surveys |
| Emission factors | Versioned libraries, licensed databases, public datasets via APIs |
| Evidence | Invoices, certificates, calibration records, supplier submissions |

Illustrative maturity progression [Inference: not a formal standard]:

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Spreadsheets with manually copied factors, unclear sources, and no version control |
| 2. Documented | Written methodology, central factor list with sources, standard data request templates |
| 3. Integrated | Activity data feed in from systems of record, and a controlled factor library is linked to calculations |
| 4. Automated | Automated ingestion, unit normalization, validation rules, anomaly detection, and effective-dated factors |
| 5. Assured and continuous | Full data lineage from report to source record, automated restatement, API-based factor updates, audit-ready controls, and machine-readable disclosure |

Practices that support reliable calculations:

- Make calculations **reproducible**: given the same inputs and factor versions, the same outputs result.
- Use **effective-dated** factors so an activity is matched to the factor valid for its period.
- Store both raw and normalized activity values, with the conversion applied.
- Apply **validation rules** at ingestion (units, ranges, duplicates, missing periods).
- Preserve **lineage** from each reported number back to the invoice, meter reading, or supplier submission and the factor version.
- Use **change control** for methodology updates, with documented approval and impact assessment.
- Automate comparisons between factor editions to quantify their effect before adoption.

### Common Pitfalls

- Mixing units, such as US gallons with litres, short tons with tonnes, kWh with MWh, or therms with MMBtu.
- Applying a factor with a different boundary than the activity requires, such as well-to-wheel factors in Scope 1.
- Mixing gross (HHV) and net (LHV) heating values between activity data and factors.
- Applying an oxidation factor twice, or ignoring it when the factor set does not include it.
- Using a factor from the wrong geography, such as a national average where a regional or grid-specific factor exists.
- Using outdated factors without disclosing the vintage, or switching editions between years without separating factor effects from real change.
- Mixing GWP sets across sources, or comparing totals computed with different sets.
- Treating pre-aggregated CO2e factors as if they can be re-based to a different GWP set.
- Using spend-based factors without adjusting for inflation, currency, and price basis, or applying them to purchases with very different carbon intensity.
- Leaving out CH4, N2O, and fluorinated gases because CO2 dominates, without checking their contribution.
- Counting estimated or proxy data as if it were measured, without flagging it.
- Treating billed periods as calendar periods.
- Double counting activity across sites, systems, or categories.
- Overwriting factor values in place so that past results cannot be reproduced.
- Ignoring licence terms when disclosing or redistributing factor data.

### Best Practices Checklist

1. Define the inventory boundary and the list of sources before collecting data.
2. Build a source register that links each source to its activity data owner, data type, unit, and factor.
3. Prefer metered or primary activity data for material sources, and document estimates for the rest.
4. Normalize units at ingestion, and record conversions, densities, and heating values used.
5. Select the most specific factor available that matches boundary, basis, geography, year, and technology.
6. Disclose the GWP set and apply it consistently, and keep gas-level factors where re-basing may be needed.
7. Keep a versioned, effective-dated factor library with source, edition, licence, and approval.
8. Align reporting periods with bills and meter reads, and prorate by days where necessary.
9. Flag and quantify estimated or proxy data, and track the share per category.
10. Run QA/QC checks for completeness, units, range, variance, duplicates, and reconciliation.
11. Quantify uncertainty and data quality for each material source.
12. Separate activity, factor, and methodology effects when explaining changes over time.
13. Restate base year and comparatives for material factor, GWP, or boundary changes, according to the recalculation policy.
14. Maintain full lineage from reported figures to source records and factor versions.
15. Review factors and data sources at least annually and whenever a source publishes a new edition.

**Key Points**

- Emissions are calculated as activity data multiplied by an emission factor, converted to CO2e with GWPs, and summed across sources and gases.
- Activity data quality depends on the collection method (metered, invoiced, estimated, surveyed), unit normalization, period alignment, gap filling, and QA/QC.
- An emission factor needs more than a number: its units, gases, GWP set, boundary, basis (gross or net, generation or consumption), geography, year, and source all determine whether it fits an activity.
- Factors range from site-specific measurements to national defaults, LCA data, and spend-based economic factors, and accuracy generally rises with specificity.
- Boundary mismatches (combustion versus well-to-tank versus cradle-to-gate) and basis mismatches (HHV versus LHV) can move results by several percent or more.
- GWP set changes alter reported totals even when nothing real changed. The worked example shows a refrigerant result moving from 52.0 to 61.2 tCO2e on rebasing from AR5 to AR6.
- Factor editions change too, so factor effects must be separated from activity effects. The worked example shows a 420 tCO2e reduction from a factor update alone.
- Governed factor libraries with versioning, effective dating, and lineage make results reproducible and auditable.
- Disclose factor sources, GWP set, estimation methods, and data quality, and confirm the current requirements of the reporting framework.

**Related Topics**

- Scope 1 direct emissions
- Scope 2 location-based and market-based methods
- Scope 3 value chain categories
- GWP sets and metric choices (AR5 vs. AR6, GWP-20, and GWP*)
- Emission factor databases (IPCC EFDB, EPA, DESNZ, ecoinvent, EEIO datasets)
- Heating value conversions and fuel properties
- Uncertainty analysis and inventory QA/QC
- Base year selection and recalculation policy
- Product carbon footprints and supplier data exchange (ISO 14067)
- Smart metering and interval data management
- Carbon accounting data architecture and lineage
- Assurance of GHG inventories (ISO 14064-3, ISAE 3410)