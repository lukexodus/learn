## Water, Biodiversity and Land Use Impacts


### Overview

**Water**, **biodiversity**, and **land use** are the core nature-related impact categories of a supply chain beyond climate. Land use covers the area occupied or transformed by production. Water covers the volumes withdrawn, consumed, and polluted. Biodiversity covers the resulting condition of species and ecosystems. Together they describe where and how a product's supply chain draws on and alters natural systems.

These categories differ from greenhouse gas (GHG) accounting in a way that shapes architecture. A tonne of CO₂e has roughly the same climate effect wherever it is emitted, and so can be summed into a single number. A cubic meter of water, a hectare of land, or a unit of habitat loss has an effect that depends on **where** it occurs, **when**, and **what is already there**. A **Product Carbon Footprint (PCF)**, the cradle-to-gate GHG emissions per unit of product, can be a single global figure. A nature footprint requires location-resolved data at each **tier** (supplier level) of the chain, with most of the impact typically arising upstream in agriculture, forestry, mining, and raw-material processing, often far from the buyer's view.

**Key Points**

- Nature impacts are **place-based**, **non-fungible**, and **threshold-sensitive**. Aggregated averages can hide critical hotspots.
- Resolving a supply chain to **origin** (country, basin, landscape, or plot) is the foundation for all three topics.
- Water requires separate treatment of **withdrawal**, **consumption**, and **quality** (pollution), weighted by local scarcity.
- Biodiversity has no single metric. Practitioners combine proxies (land use, pressure, condition) with a **mitigation hierarchy** (avoid, reduce, restore, transform).
- Rules and frameworks are moving quickly (for example, deforestation regulation, nature disclosure standards). Verify current status before relying on any date or requirement.

### Conceptual Framework

#### Drivers, Pressures, and Impact Pathways

The Intergovernmental Science-Policy Platform on Biodiversity and Ecosystem Services (IPBES) identifies five direct drivers of nature loss: land and sea use change, direct exploitation of organisms, climate change, pollution, and invasive alien species. A supply chain activity creates a **pressure** (such as land conversion or water abstraction), which changes the **state** of nature, which in turn produces an **impact** on species, ecosystems, and the services they provide. Businesses also **depend** on nature (pollination, water supply, soil fertility, flood regulation), so changes in state feed back as risks.

```mermaid
flowchart LR
    A["Supply chain activity: farming, mining, processing, logistics"] --> B["Pressure: land conversion, water abstraction, pollution, disturbance"]
    B --> C["Change in state of nature: habitat extent and condition, water quantity and quality"]
    C --> D["Impact: species and ecosystem loss, reduced ecosystem services"]
    D -.->|"dependency feedback"| E["Business risk: supply disruption, cost, regulation, reputation"]
    E -.-> A
    F["Location context: basin, landscape, protected and sensitive areas"] --> B
    F --> C
```

#### Why Location Matters

| Property | Meaning | Consequence for supply chains |
| --- | --- | --- |
| Place-based | Impact depends on the local ecosystem or basin | Needs coordinates or basin identifiers for suppliers |
| Non-fungible | Gains in one place do not cancel losses elsewhere | Compensation and averaging must be treated with caution |
| Threshold and tipping effects | Systems can degrade abruptly beyond a limit | Absolute pressure in a basin matters, not only intensity per unit |
| Cumulative | Many actors affect the same basin or landscape | Collective action and landscape approaches are often required |
| Multi-metric | Many indicators describe condition | No universal equivalent to CO₂e |

### Land Use and Land-Use Change

#### Concepts

| Term | Definition |
| --- | --- |
| Land occupation | Use of an area for a period, measured in area × time (such as m²·year) |
| Land transformation | Conversion of land from one cover or use to another, measured in area |
| Land-use change (LUC) | Change in use or cover. **Direct** LUC occurs on the supplier's land. **Indirect** LUC arises when demand displaces other production elsewhere. |
| Deforestation and conversion | Loss of forest or other natural ecosystems to other uses |
| Land footprint | Total area, within and across countries, needed to supply a product or an organization |

**Land occupation per unit of product** depends on yield:

$$L_{occ} = \frac{A \times t}{Q} = \frac{1}{Y} \times t$$

where $A$ is area, $t$ the time occupied, $Q$ the output, and $Y$ the yield (output per area per time). Higher yield generally reduces land per unit but may raise other pressures such as water use and fertilizer pollution, a trade-off illustrated in the worked example.

**GHG emissions from direct LUC** link land and climate accounting. Carbon stock lost on conversion is commonly amortized over a fixed period:

$$E_{dLUC} = \frac{\left(C_{before} - C_{after}\right) \times \frac{44}{12} \times A}{T_{amort} \times Q}$$

where $C_{before}$ and $C_{after}$ are carbon stocks per area before and after the change, $44/12$ converts carbon to CO₂, and $T_{amort}$ is the amortization period (commonly 20 years in several product-footprint methods [Unverified: verify the period in the applicable method]).

#### Commodity Drivers and Cut-Off Dates

Most conversion of natural ecosystems linked to trade is driven by a small set of agricultural and forestry commodities, including cattle, soy, oil palm, cocoa, coffee, rubber, and wood. Regulations and corporate commitments use a **cut-off date**: land converted after the date is non-compliant regardless of current use.

**EU Deforestation Regulation (EUDR).** The EUDR (Regulation (EU) 2023/1115, as amended) prohibits placing on the EU market or exporting covered commodities and derived products unless they are deforestation-free, legally produced, and covered by a due diligence statement.

- Large and medium-sized companies must apply it from 30 December 2026, and small and micro-enterprises from 30 June 2027. The date follows a second postponement under Regulation (EU) 2025/2650. [jokey](https://sustainability.jokey.com/?p=4259)[mayerbrown](https://www.mayerbrown.com/ja/insights/publications/2026/02/eu-regulation-on-deforestation-free-products-eudr-what-lies-ahead-in-2026)
- The Commission's May 2026 simplification package reduced the compliance burden without changing the application date, and a third postponement is not planned. Geolocation of the production plots of each batch must be available, and the relevant cut-off date is 31 December 2020. [gerlach-customs](https://gerlach-customs.com/?p=144897)
- As of 28 September 2026, no legislation provides for a further delay. [projetcelsius](https://projetcelsius.com/en/blog/eudr-who-is-affected/)
- Obligations, scope, and roles (operator, trader, downstream processor) differ by company size and position in the chain, so confirm applicability against the regulation text and current Commission guidance [Unverified: details of implementing acts and guidance].

Other jurisdictions have adopted or proposed comparable rules on forest-risk commodities, and national or voluntary commitments use the same logic [Unverified: status varies by country].

#### Traceability and Chain of Custody

| Model | Description | Suitability for plot-level due diligence |
| --- | --- | --- |
| Identity preserved | Product traceable to a single origin | Strongest |
| Segregation | Compliant material kept separate from non-compliant | Strong |
| Mass balance | Compliant and non-compliant inputs mixed, with volumes accounted administratively | Difficult to reconcile with plot-level requirements [Inference] |
| Book and claim | Credits traded independently of physical flow | Not a substitute for origin traceability |

**Monitoring tools** include satellite imagery and forest-cover datasets, commodity flow databases that link production regions to consumers, and certification schemes (forestry, palm oil, soy, cocoa, coffee, and others). Certification complements but does not replace verification of the specific origin and its cut-off compliance.

### Water

#### Concepts and Metrics

| Term | Definition |
| --- | --- |
| Withdrawal | Total water taken from a source |
| Discharge | Water returned to the environment or sent to treatment |
| Consumption | Water withdrawn and not returned to the same basin (evaporation, product incorporation, transfer) |
| Blue water | Surface and groundwater |
| Green water | Rainwater stored in soil and used by plants |
| Grey water | Volume of freshwater needed to dilute pollutants to acceptable quality |
| Water stress or scarcity | Ratio of demand to available supply in a basin |

**Water balance for a facility:**

$$W_{cons} = W_{with} - W_{disch}$$

Consumption removes water from the basin's availability. Withdrawal without consumption can still matter where timing, quality, or ecological flow is affected.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 380" width="940" height="380" role="img" aria-labelledby="t5">
<title id="t5">Facility Water Balance and Scarcity-Weighted Impact (svg_diagram)</title>
<rect x="0" y="0" width="940" height="380" fill="#ffffff" stroke="#e5e7eb" />
<text x="470" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Facility Water Balance and Scarcity-Weighted Impact (svg_diagram)</text>
<rect x="30" y="120" width="170" height="120" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="146" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Water sources</text>
<text x="115" y="166" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Surface water</text>
<text x="115" y="182" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Groundwater</text>
<text x="115" y="198" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Municipal supply</text>
<text x="115" y="214" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Rainwater, third-party</text>
<line x1="202" y1="180" x2="328" y2="180" stroke="#1d4ed8" stroke-width="2" marker-end="url(#w1)" />
<text x="265" y="170" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1d4ed8">Withdrawal</text>
<rect x="330" y="100" width="280" height="160" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="470" y="128" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Facility (supply chain tier node)</text>
<text x="470" y="156" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Process, cooling, cleaning, product</text>
<text x="470" y="180" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Internal reuse and recycling lowers</text>
<text x="470" y="196" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">withdrawal per unit of output</text>
<path d="M420,100 C420,62 520,62 520,100" fill="none" stroke="#15803d" stroke-width="2" marker-end="url(#w2)" />
<text x="470" y="56" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#15803d">Reuse loop</text>
<line x1="612" y1="140" x2="738" y2="110" stroke="#b45309" stroke-width="2" />
<line x1="612" y1="220" x2="738" y2="250" stroke="#374151" stroke-width="2" />
<text x="664" y="116" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#b45309">Consumption</text>
<text x="664" y="254" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">Discharge</text>
<rect x="740" y="60" width="170" height="100" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="825" y="84" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Consumption</text>
<text x="825" y="106" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Evaporation, product content,</text>
<text x="825" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">evapotranspiration: not</text>
<text x="825" y="138" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">returned to the same basin</text>
<rect x="740" y="200" width="170" height="100" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="825" y="224" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Discharge</text>
<text x="825" y="246" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Returned flow: quality</text>
<text x="825" y="262" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">(nutrients, COD, metals,</text>
<text x="825" y="278" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">temperature) sets impact</text>
<rect x="30" y="310" width="880" height="56" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="470" y="332" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Water balance: consumption = withdrawal − discharge</text>
<text x="470" y="352" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Scarcity-weighted impact = consumption × scarcity factor of the basin; grey water = pollutant load ÷ (c_max − c_nat)</text>
</svg>

**Scarcity-weighted water use.** Impact assessment methods such as **AWARE** (Available WAter REmaining) convert consumption into a scarcity-weighted quantity using a regional factor:

$$WF_{scarcity} = \sum_{i} V_{cons,i} \times CF_{AWARE,i}$$

where $V_{cons,i}$ is consumption in region $i$ and $CF_{AWARE,i}$ is the characterization factor expressed in cubic meters world-equivalent per cubic meter consumed. A factor of 1 represents the world average, and factors range widely (approximately 0.1 to 100). Identical volumes consumed in different basins therefore carry very different weights.

**Grey water** expresses pollution as a dilution volume:

$$WF_{grey} = \frac{L}{c_{max} - c_{nat}}$$

where $L$ is the pollutant load, $c_{max}$ the maximum acceptable ambient concentration, and $c_{nat}$ the natural background concentration.

**Intensity indicators** include $I_w = V/Q$ (cubic meters per tonne or per unit of product), reported separately for withdrawal, consumption, and discharge, and for high-stress versus other basins.

#### Water Risk and Context

| Risk type | Examples | Supply chain relevance |
| --- | --- | --- |
| Physical quantity | Drought, declining aquifers, seasonal scarcity | Production curtailment at supplier sites, crop failure |
| Physical quality | Contamination, salinity, high temperature | Process inputs, discharge limits, product safety |
| Flood and extreme events | Facility damage, transport disruption | Facility and logistics resilience |
| Regulatory | Abstraction permits, discharge limits, water pricing | Cost and license to operate |
| Reputational and social | Competition with communities, human right to water | Social license, conflict |

Water can also constrain **logistics**. Low water levels on rivers and canals have been reported to restrict barge and ship capacity in several regions [Unverified: specific events and magnitudes should be verified].

**Typical high-water-intensity sectors:** agriculture and irrigated crops, textiles (dyeing and finishing), semiconductors (ultrapure water), beverages and food processing, pulp and paper, chemicals, mining and metals processing, and data-center cooling.

**Assessment tools and frameworks:** basin-level risk screening tools (for example, WRI Aqueduct and WWF Water Risk Filter), the ISO 14046 water footprint standard, the AWARE method, GRI 303 (Water and Effluents), the CDP water questionnaire, the Alliance for Water Stewardship standard, and the CEO Water Mandate's context-based approaches.

**Mitigation levers**

| Lever | Description | Note |
| --- | --- | --- |
| Efficiency | Process optimization, leak management, cooling redesign | Often the lowest cost |
| Reuse and recycling | Closed loops, treated effluent reuse, zero-liquid-discharge systems | Can raise energy use |
| Source diversification | Rainwater harvesting, treated wastewater, alternative sources | Avoid shifting stress to another basin |
| Wastewater treatment and pollution prevention | Better treatment, chemical substitution, input reduction | Targets discharge quality |
| Agricultural practices | Drip irrigation, soil moisture management, crop selection, nutrient management | Yield and fertilizer effects need joint assessment |
| Basin-level collective action | Joint investment with other users, watershed restoration, regulatory engagement | Addresses shared risk beyond the fence line |
| Siting and sourcing | Prefer lower-stress origins where feasible | Weigh against land, climate, and social effects |

### Biodiversity

#### Concepts and Metric Landscape

**Biodiversity** is the variety of life at the level of genes, species, and ecosystems. Practitioners assess **extent** (area of an ecosystem), **condition** (integrity or quality), and **species** status, and relate them to **ecosystem services**, the benefits people and businesses draw from nature.

| Metric family | Example indicator | What it captures | Limits |
| --- | --- | --- | --- |
| Land-use proxy | Area by land-use type | Pressure from occupation and conversion | Not a direct measure of condition |
| Intactness | Mean Species Abundance (MSA), Biodiversity Intactness Index | Remaining abundance relative to an undisturbed reference | Coarse, model-dependent |
| LCA-based species loss | Potentially Disappeared Fraction of species (PDF) with characterization factors per land use | Potential regional or global species loss attributable to land use | Uncertainty, regional factors, limited coverage |
| Species-threat-based | STAR (Species Threat Abatement and Restoration) | Contribution to threat reduction or restoration for threatened species | Needs spatial data on threats and species |
| Condition-extent units | Habitat area × condition score | Practical for site-level planning | Methods differ by jurisdiction |
| Sensitive-location screening | Overlap with protected areas, key biodiversity areas, high-integrity ecosystems | Location risk | Binary screens miss gradations |

**Illustrative LCA-style calculation.** Land occupation converts to a biodiversity proxy using a characterization factor per land-use type and region:

$$\Delta BD = \sum_{i} A_i \times t_i \times CF_i$$

where $A_i$ is area, $t_i$ the duration, and $CF_i$ the factor for land-use type $i$ in the relevant ecoregion. An intactness-based variant reports loss as area weighted by the fraction of intactness lost:

$$BF = \sum_{i} A_i \times \left(1 - MSA_i\right)$$

Different metrics can rank the same options differently. Document the metric, reference state, and spatial resolution, and test conclusions across more than one metric where possible.

#### Mitigation Hierarchy and Target Logic

The **mitigation hierarchy** orders actions by priority.

| Step | Meaning | Supply chain examples |
| --- | --- | --- |
| Avoid | Prevent the impact | No conversion of natural ecosystems, siting away from sensitive areas |
| Reduce (minimize) | Lessen the impact where it cannot be avoided | Input efficiency, buffer zones, lower pesticide and fertilizer loss |
| Restore and regenerate | Rehabilitate degraded areas on site or nearby | Agroforestry, riparian buffers, ecosystem restoration |
| Transform | Change systems and drivers | Landscape and jurisdictional approaches, sector-wide change, policy engagement |

The Science Based Targets Network (SBTN) frames this as **Avoid, Reduce, Restore and Regenerate, Transform (AR3T)**. Offsets or compensation sit at the end of the hierarchy and require demonstrated additionality, equivalence in type and place, durability, and adherence to local rules. They do not remove the need to avoid and reduce first.

#### Site-Level and Network Effects

- **Proximity to sensitive areas** (protected areas, key biodiversity areas, critical habitat) triggers site assessment and management plans.
- **Pollution** (pesticides, nutrients, chemicals) affects freshwater and marine ecosystems beyond the farm or plant boundary.
- **Invasive alien species** can be moved through trade, including shipping ballast water and packaging. International rules on ballast water management exist for ships.
- **Dependencies** include pollination, soil health, water regulation, and genetic resources. Loss of these services creates production risk for agricultural and food supply chains.
- **Infrastructure and extraction** (mines, quarries, dams, roads, energy projects) create habitat fragmentation and disturbance. This includes the raw-material extraction needed for low-carbon technologies.

### Frameworks, Standards, and Regulation

| Framework | Role | Notes |
| --- | --- | --- |
| Kunming-Montreal Global Biodiversity Framework (2022) | Global goals and targets through 2030, including area-based conservation, restoration, and a target encouraging large companies to assess and disclose nature-related impacts | Intergovernmental, informs national policy |
| TNFD | Disclosure framework with the LEAP approach (Locate, Evaluate, Assess, Prepare) and recommended disclosures | TNFD announced in November 2025 that it would finish its ongoing technical work by Q3 2026 and then pause further technical guidance. |
| ISSB nature-related disclosures | International disclosure guidance building on TNFD | On 22 October 2026 the ISSB published an Exposure Draft of a practice statement on nature-related disclosures, building on IFRS S1, IFRS S2, and the TNFD framework. It would be voluntary at the ISSB level, though jurisdictions could mandate it, and comments are due by 19 February 2027. Entities would also have to disclose trade-offs between climate and nature goals. |
| SBTN | Science-based targets for land, freshwater, and biodiversity using a stepwise method (assess, interpret and prioritize, measure and set, act, track) | Land targets address no conversion of natural ecosystems and land footprint reduction. Freshwater targets address water quantity and quality at basin level [Unverified: current validation availability by target type]. |
| EU Deforestation Regulation | Due diligence and prohibition on deforestation-linked products in the EU market | See the land-use section for dates |
| EU CSRD / ESRS E3, E4 (and E5 for resource use) | Reporting on water and marine resources, biodiversity and ecosystems | Scope and content have been subject to simplification [Unverified: verify current requirements] |
| GRI 303 and GRI 101 | Water and effluents, and biodiversity reporting standards | [Unverified: verify the effective date of the latest biodiversity standard] |
| ISO 14046, ISO 14040/14044 | Water footprint and life cycle assessment | LCIA methods for land and water |
| Accountability Framework Initiative | Definitions and norms for ethical supply chain commitments (no deforestation, no conversion, human rights) | Common reference for corporate commitments |
| CDP forests and water programs | Disclosure platforms with supply chain request functions | Reach suppliers through buyer requests |
| EU Nature Restoration Law | Restoration targets for EU member states | Obligations fall mainly on states rather than individual companies |
| Due diligence legislation (such as EU CSDDD) | Requirements to identify and address adverse environmental impacts | [Unverified: current scope and timing] [issb consultation launched on nature related disclosure guidance +2](https://sustainablefutures.linklaters.com/post/102o6bp/issb-consultation-launched-on-nature-related-disclosure-guidance) |

### Measurement in Tiered Supply Chains

#### Data Resolution Ladder

| Level | Data | Use | Limitation |
| --- | --- | --- | --- |
| 1. Screening | Sector and country averages, input-output databases, materiality screening tools | Identify priority commodities and regions | Cannot rank individual suppliers |
| 2. Commodity and origin | Commodity volumes by country or sub-national region, commodity flow data | Map exposure to higher-risk regions | Still averages across producers |
| 3. Supplier and facility | Facility coordinates, water balances, certifications, land areas | Supplier-specific risk and performance | Supplier data quality varies |
| 4. Plot and asset | Plot polygons, satellite-based monitoring, field verification | Regulatory-grade evidence (such as the EUDR), restoration tracking | Cost, data privacy, smallholder inclusion |

Use the coarser levels to prioritize, and invest in levels 3 and 4 where impacts are material, risks are high, or regulation requires it.

#### Supply Chain Footprint Calculation

An organization's nature footprint aggregates quantities from each supplier, weighted by supplier-specific and location-specific intensity:

$$F_{nature} = \sum_{s} Q_s \times I_{s,\ell_s}$$

where $Q_s$ is the quantity purchased from supplier $s$ and $I_{s,\ell_s}$ the impact intensity at the supplier's location $\ell_s$. For water, the intensity includes the basin scarcity factor. For land and biodiversity, it includes the land-use type, yield, and local biodiversity characterization.

**Allocation.** Co-products (for example, oil and meal from the same crop, or multiple products from one mine) require an allocation rule (mass, energy, or economic). The choice can change the land and water burden assigned to each product substantially, so document it and test sensitivity.

**Combining with climate data.** Because nature impacts and carbon share activities and locations, a supplier data record should hold GHG emissions, water balance, land area, and geolocation together, so that trade-offs can be assessed on one dataset.

### Worked Example: Cotton Garment Sourcing

**Scenario.** A garment's cotton comes from either origin A (irrigated, high water stress, high yield) or origin B (rain-fed, low water stress, lower yield). Each garment uses 0.25 kg of cotton lint. Wet processing at a site in a stressed basin withdraws 100 liters of water per kilogram of fabric (0.22 kg of fabric per garment), with 10% consumed. All values are illustrative and are not data for any real origin.

```python
from dataclasses import dataclass

@dataclass
class Origin:
    name: str
    yield_kg_ha: float     # lint yield, kg per hectare per year
    blue_m3_kg: float      # blue water consumption, m3 per kg lint
    aware_cf: float        # AWARE scarcity factor, m3 world-eq per m3
    grey_m3_kg: float      # grey water, m3 per kg lint
    msa_loss: float        # 1 - MSA of the land-use type (0..1), illustrative

A = Origin("A: irrigated, high stress", 1000, 1.5, 40.0, 1.5, 0.80)
B = Origin("B: rain-fed, low stress",    600, 0.1,  1.5, 1.0, 0.70)

LINT_KG = 0.25                     # cotton lint per garment (incl. yield losses)
FABRIC_KG = 0.22
PROC_WITHDRAW_M3 = FABRIC_KG * 0.100   # 100 L per kg fabric
PROC_CONSUME_SHARE = 0.10
PROC_CF = 20.0                     # AWARE CF at the wet-processing site

def grey_water(load_kg, c_max_kg_m3, c_nat_kg_m3=0.0):
    return load_kg / (c_max_kg_m3 - c_nat_kg_m3)

def footprint(share_a):
    out = {"land": 0.0, "blue": 0.0, "scarce": 0.0, "grey": 0.0, "msa": 0.0}
    for o, s in ((A, share_a), (B, 1 - share_a)):
        kg = LINT_KG * s
        land_m2yr = kg / o.yield_kg_ha * 10_000
        out["land"]   += land_m2yr
        out["blue"]   += kg * o.blue_m3_kg
        out["scarce"] += kg * o.blue_m3_kg * o.aware_cf
        out["grey"]   += kg * o.grey_m3_kg
        out["msa"]    += land_m2yr * o.msa_loss
    return out

proc_consumption = PROC_WITHDRAW_M3 * PROC_CONSUME_SHARE
proc_scarce = proc_consumption * PROC_CF

print(f"{'Sourcing scenario':<26}{'Land m2.yr':>11}{'Blue m3':>9}{'Scarcity m3e':>14}{'Grey m3':>9}{'MSA-loss m2.yr':>16}")
rows = {}
for label, sh in (("100% origin A", 1.0), ("50% A / 50% B", 0.5), ("100% origin B", 0.0)):
    f = footprint(sh); rows[label] = f
    print(f"{label:<26}{f['land']:>11.3f}{f['blue']:>9.3f}{f['scarce']:>14.3f}{f['grey']:>9.3f}{f['msa']:>16.3f}")

print()
print(f"Wet processing: withdrawal {PROC_WITHDRAW_M3:.4f} m3, consumption {proc_consumption:.5f} m3, scarcity-weighted {proc_scarce:.4f} m3e per garment")
fa = rows["100% origin A"]
print(f"Processing share of scarcity-weighted water (origin A): {100*proc_scarce/(fa['scarce']+proc_scarce):.2f}%")
print(f"Grey water per kg lint at N load 0.015 kg and c_max 10 mg/L: {grey_water(0.015, 0.010):.2f} m3")
print(f"Per 1,000,000 garments, origin A scarcity-weighted water: {fa['scarce']*1e6/1e6:.1f} million m3e")
```

**Output**

```text
Sourcing scenario          Land m2.yr  Blue m3  Scarcity m3e  Grey m3  MSA-loss m2.yr
100% origin A                   2.500    0.375        15.000    0.375           2.000
50% A / 50% B                   3.333    0.200         7.519    0.312           2.458
100% origin B                   4.167    0.025         0.038    0.250           2.917

Wet processing: withdrawal 0.0220 m3, consumption 0.00220 m3, scarcity-weighted 0.0440 m3e per garment
Processing share of scarcity-weighted water (origin A): 0.29%
Grey water per kg lint at N load 0.015 kg and c_max 10 mg/L: 1.50 m3
Per 1,000,000 garments, origin A scarcity-weighted water: 15.0 million m3e
```

**Interpretation**

- **Trade-offs are real.** Origin A uses 40% less land per garment (2.5 versus 4.17 m²·year) because of its higher yield, but its scarcity-weighted water use is about 400 times higher (15.0 versus 0.038 m³ world-equivalent). Optimizing a single metric would give opposite sourcing answers.
- **Raw volumes mislead.** Blue water consumption differs by a factor of 15 (0.375 versus 0.025 m³), but scarcity weighting widens the gap to about 400, because the basin context dominates.
- **The hotspot is upstream.** Wet processing contributes only about 0.3% of scarcity-weighted water in the origin A case, even though processing is the part of the chain a buyer can most easily observe. Tier-3 agricultural data is the priority.
- **Biodiversity proxies follow land, not water.** The intactness-loss proxy is lower for the high-yield origin because less land is used. This result depends on the land-use types and factors chosen, and it ignores effects such as the impact of irrigation on river ecosystems, so it should not be treated as a full biodiversity assessment.
- **Scale.** For one million garments, origin A sourcing corresponds to about 15 million m³ world-equivalent of scarcity-weighted water use, which makes the origin choice material.

### Integration into Supply Chain Architecture

```mermaid
flowchart TD
    A["Supplier master data: coordinates, tier, commodity, certifications"] --> B["Origin traceability: batch to plot or facility links"]
    B --> C["Geospatial layer: plots, basins, protected areas, forest cover"]
    C --> D["Risk scoring: deforestation, water stress, sensitive locations"]
    D --> E["Impact calculation: LCA and footprint engine with location-specific factors"]
    F["Supplier-reported data: water balance, land area, practices, evidence"] --> E
    E --> G["Dashboards and disclosures: due diligence statements, TNFD-style reports, targets"]
    D --> H["Mitigation actions: supplier engagement, sourcing change, restoration, collective action"]
    H --> I["Monitoring and verification: satellite, audits, field data"]
    I --> B
```

**Architectural components**

| Component | Function | Consideration |
| --- | --- | --- |
| Spatial supplier master | Coordinates or polygons for facilities and production plots, linked to products and batches | Data privacy and smallholder protection, geometry quality |
| Traceability events | Batch-level origin and transformation records through tiers | Interoperable event standards help, and counterpart integrations should be tested |
| Geospatial analytics | Overlay with basins, protected areas, land cover, and change datasets | Dataset versions and update cycles affect results |
| Factor library | Land-use, water scarcity, and biodiversity characterization factors with sources and versions | Document spatial resolution and method |
| Evidence repository | Documents, imagery, audit reports, certificates with an audit trail | Retention and verification requirements |
| Calculation engine | Aggregates supplier-level impacts into product and corporate footprints | Allocation rules, uncertainty handling |
| Supplier portal | Collects supplier data, issues requests and corrective actions | Burden on small suppliers |
| Reporting layer | Outputs for regulation, voluntary frameworks, customers | Different frameworks request different metrics |

**Governance elements**

- A **policy** covering no deforestation, no conversion of natural ecosystems, no exploitation of people, and water stewardship, with a clear cut-off date and scope.
- **Contract clauses** covering traceability data, geolocation, audit access, remediation, and consequences of non-compliance.
- **Respect for rights**: free, prior, and informed consent for Indigenous peoples and local communities where relevant, access to grievance mechanisms, and remediation processes.
- **Supplier support**: capacity building for smallholders, financing for transition, and inclusive data collection, so that compliance requirements do not simply exclude small producers.
- **Collective action** at landscape, jurisdictional, and basin level, where one buyer cannot change the system alone. Collaboration among competitors needs legal review.

### Trade-offs and Synergies with Other Sustainability Goals

| Intervention | Possible benefit | Possible nature trade-off |
| --- | --- | --- |
| Higher agricultural yield | Less land per unit | More water, fertilizer, or pesticide per hectare |
| Bioenergy and biobased materials | Lower fossil emissions | More land demand, potential conversion pressure |
| Solar and wind expansion | Lower emissions | Land and habitat use, material extraction for equipment |
| Desalination or water recycling | Water security | Higher energy use and brine or residue management |
| Lightweighting and recycled content | Lower raw material extraction | Possible process-water or chemical effects |
| Nearshoring | Shorter transport | Different local water and land conditions |
| Regenerative agriculture and restoration | Soil carbon, habitat, water retention | Measurement difficulty, time to benefits, claim integrity |

Disclosure frameworks increasingly ask for connected climate and nature information, so decisions should be assessed across categories at once.

### Targets and Indicators

| Indicator | Definition | Note |
| --- | --- | --- |
| Traceability coverage | Share of high-risk commodity volume traced to plot or facility level | Distinguish country-level from plot-level evidence |
| Deforestation- and conversion-free share | Volume verified free of deforestation and conversion after the cut-off date | Verification method must be stated |
| Land footprint | Hectares or m²·year per unit and in total | Report alongside yield |
| Water withdrawal and consumption in high-stress basins | Volumes by basin classification | Absolute and intensity measures |
| Scarcity-weighted water use | Consumption multiplied by regional factors | State the method and factor version |
| Effluent compliance and pollutant loads | Discharge against permits and quality targets | Includes supplier sites |
| Facilities near sensitive areas with management plans | Share of relevant sites with an assessed and implemented plan | Define proximity thresholds |
| Restored or regenerated area | Hectares with documented baseline and monitoring | Track condition, not only area |
| Biodiversity metric trend | Chosen metric (for example, an intactness or species-based measure) | Present uncertainty and the limits of the metric |
| Supplier engagement coverage | Share of impact-weighted spend with suppliers covered by programs or targets | Weight by impact, not by supplier count |

**Science-based target structure.** Land targets address conversion of natural ecosystems and land footprint reduction, freshwater targets address quantity and quality in priority basins, and both rely on the AR3T logic and on location-specific baselines. Because the target methods and validation availability are still developing, confirm current guidance from the issuing body.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Averaging water use globally | Hotspots disappear | Use basin-level scarcity weighting |
| Reporting withdrawal only | Consumption and quality impacts missed | Report withdrawal, consumption, and discharge quality separately |
| Treating certification as proof of origin compliance | Gaps in legality or cut-off date compliance | Combine certificates with traceability and verification |
| Relying on mass balance for plot-level regulations | Non-compliant material enters the chain | Use segregated or identity-preserved flows where required |
| Single-metric optimization | Burden shifting between land, water, and biodiversity | Assess multiple categories and trade-offs |
| Country-level data for location-specific decisions | Wrong sourcing signal | Move to sub-national, basin, or plot level for material cases |
| Ignoring smallholders | Exclusion, data gaps, equity concerns | Provide support, shared data tools, and inclusive approaches |
| Using offsets in place of avoidance | Loss of irreplaceable ecosystems | Apply the mitigation hierarchy in order |
| Unversioned spatial datasets | Results not reproducible | Version datasets and factor libraries |
| Treating nature accounting as a copy of carbon accounting | Wrong comparability assumptions | Keep place, threshold, and non-fungibility explicit |

### Implementation Roadmap

| Phase | Focus |
| --- | --- |
| Foundation | Map commodities and tiers, screen for priority materials, regions, and basins, set policy and cut-off date, establish supplier master data with coordinates for high-risk categories |
| Build | Collect facility water balances and plot geolocation for priority suppliers, implement geospatial risk scoring, calculate location-specific footprints, start supplier engagement and contract clauses |
| Scale | Extend traceability depth, integrate evidence and verification, set science-based or equivalent targets for priority areas, support landscape and basin collective action |
| Optimize | Combine nature, climate, and social data in sourcing and design decisions, monitor outcomes with remote sensing and field data, align disclosure with current frameworks |

**Conclusion**

Water, biodiversity, and land use impacts are determined by location and concentrated in the upstream tiers of supply chains. Managing them requires traceability to origin, spatially explicit data, scarcity- and context-aware metrics, and a mitigation hierarchy that puts avoidance first. The worked example shows why a single indicator can mislead, and why supplier-level data in the agricultural tier matters far more than visible downstream operations. Regulation and disclosure frameworks are converging on due diligence, geolocation, and connected climate and nature reporting, so architectures should hold granular, versioned, location-resolved data that can serve several frameworks and be verified.

**Related Topics**

- TNFD LEAP Approach and Nature-Related Risk Assessment
- Science Based Targets for Nature: Land and Freshwater
- EU Deforestation Regulation Due Diligence and Geolocation Data
- Water Footprinting: ISO 14046 and the AWARE Method
- Basin-Level Water Stewardship and Collective Action
- Biodiversity Metrics: MSA, STAR, and LCA Characterization
- Mitigation Hierarchy and Biodiversity Offsets
- Commodity Traceability and Chain-of-Custody Models
- Regenerative Agriculture and Landscape Approaches
- Satellite Monitoring and Geospatial Risk Analytics
- Connected Climate and Nature Disclosure under ISSB Standards
- Critical Minerals Extraction and Nature Impacts