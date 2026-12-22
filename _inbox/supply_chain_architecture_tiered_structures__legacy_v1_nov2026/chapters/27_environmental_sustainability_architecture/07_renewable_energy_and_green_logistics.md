## Renewable Energy and Green Logistics


### Overview

**Renewable energy** and **green logistics** are the two physical-infrastructure levers of supply chain decarbonization. Renewable energy addresses the electricity and heat consumed at production, storage, and office nodes. Green logistics addresses the fuel and electricity consumed to move and store goods between those nodes. Both sit inside the emissions that a **Product Carbon Footprint (PCF)**, the cradle-to-gate GHG emissions per unit of product, must capture, and both feed corporate **Scope 1, 2, and 3** inventories.

In a tiered supply chain, energy decisions at Tier-3 and Tier-2 facilities (smelters, refiners, casters, chemical plants) often dominate a finished product's footprint, while logistics determines the carbon cost of connecting every tier. A buyer cannot decarbonize these directly. It can influence them through procurement, contracts, data exchange, and co-investment.

**Key Points**

- Electricity can be accounted for with **location-based** (physical grid) and **market-based** (contractual) methods. Claim quality depends on how instruments match consumption in time and place, and the accounting rules are being revised.
- Annual matching can read as 100% renewable while hourly carbon-free coverage is far lower. The worked example below shows 45% to 95% depending on portfolio design.
- Transport emissions are quantified per shipment as mass × distance × an emission intensity factor, ideally on a **well-to-wake** basis under ISO 14083 and the GLEC Framework.
- Logistics decarbonization follows an **Avoid–Shift–Improve** order. Switching fuels is only one of several levers, and often not the first.
- Regulatory and policy conditions for shipping, aviation, and road freight are in flux. Verify the current status of any rule before relying on it.

### Emissions Mapping to Inventory Scopes

| Activity | Typical inventory location | Notes |
| --- | --- | --- |
| Electricity bought for owned or leased facilities | Scope 2 | Reported with location-based and market-based methods |
| Fuel burned on site (boilers, furnaces, forklifts) | Scope 1 | Heat electrification shifts emissions from Scope 1 to Scope 2 |
| Owned or operated vehicle fleet | Scope 1 (fuel), Scope 2 (charging) | Depends on control boundary |
| Purchased transport of inbound goods | Scope 3 Category 4 | Also covers outbound transport the company pays for |
| Downstream transport not paid by the company | Scope 3 Category 9 | Contract terms (such as Incoterms) influence who pays and where it is reported [Unverified: confirm category assignment against the GHG Protocol Scope 3 guidance] |
| Supplier energy and transport | Embedded in purchased-goods PCFs (Scope 3 Category 1) | Visible only through supplier-specific data |
| Warehousing by a third-party operator | Scope 3 (Category 4 or 9 depending on arrangement) | Often under-reported |

### Part 1: Renewable Energy

#### Energy Demand at Supply Chain Nodes

| End use | Typical energy carrier | Decarbonization route | Practical constraint |
| --- | --- | --- | --- |
| Lighting, HVAC, motors, compressed air | Electricity | Efficiency, renewable electricity | Straightforward |
| Low-temperature process heat (below about 100°C) | Gas, steam | Heat pumps, solar thermal, waste heat recovery | Requires site-specific engineering |
| Medium-temperature heat (about 100 to 400°C) | Gas, steam, oil | Electric boilers, high-temperature heat pumps, biomethane, hydrogen | Cost, grid capacity, fuel availability |
| High-temperature heat (above about 400°C) | Gas, coal, coke | Electric furnaces, induction, hydrogen, process redesign | Hard to abate, long asset lifetimes |
| Refrigeration and cold chain | Electricity, diesel (reefer units) | Efficiency, refrigerant management, electric reefer units | Refrigerant leakage can add substantial GWP-weighted emissions |
| Material handling equipment | Diesel, LPG, electricity | Battery-electric or fuel-cell equipment | Charging and shift patterns |

Feasibility and cost of each route vary by process, region, and energy price conditions [Inference].

#### Electricity Accounting

**Location-based** reporting uses average grid emission factors for the grid where electricity is consumed. **Market-based** reporting reflects the contractual instruments the buyer holds.

Location-based emissions with hourly data:

$$E_{S2,loc} = \sum_{h} C_h \times EF_{grid,h}$$

where $C_h$ is consumption in hour $h$ and $EF_{grid,h}$ the grid emission factor in that hour. With annual data, the sum collapses to a single term.

Market-based emissions assign each unit of consumption an instrument or supplier factor:

$$E_{S2,mkt} = \sum_{j} Q_j \times EF_j$$

where $Q_j$ is the quantity of electricity covered by instrument or supplier $j$, and $EF_j$ is that instrument's factor (zero for qualifying renewable instruments). Consumption not covered by any instrument takes the residual-mix factor, which reflects the grid mix remaining after instruments have been claimed.

**Matching metrics.** Annual matching is the ratio of contracted clean generation to consumption over a year:

$$M_{annual} = \frac{\sum_h G_h}{\sum_h C_h}$$

where $G_h$ is contracted clean generation in hour $h$. It can exceed 100%. Hourly (24/7 carbon-free energy) matching counts only generation that coincides with consumption:

$$CFE = \frac{\sum_h \min(C_h, G_h)}{\sum_h C_h}$$

**Accounting rules are changing.** The GHG Protocol is revising its Scope 2 Guidance. Scope 2 reached public consultation on 20 October 2025, which ran to 31 January 2026 after an extension. Following the feedback, the GHG Protocol is weighing two market-based methods: Method 1 would require hourly matching, deliverability, and incrementality, and Method 2 would retain the 2015 approach, including annual matching and broader geographic boundaries. Of 909 respondents on the hourly matching proposal, 70% gave little or no support, 22% were in favor, and 7% were neutral. The final form and any transition dates are not settled [Unverified: check the GHG Protocol's current publications]. [Live· ·Issue N°— +2](https://onestopesg.com/esg-resources/article/ghg-protocol-scope-2-revision)

Practical consequences for architecture:

- Capture **hourly consumption data** and keep instrument records with generation time stamps and locations, so that either annual or hourly claims can be computed.
- Report location-based and market-based figures side by side, and state the method used for each claim.
- Treat any target-setting or customer requirements for Scope 2 as separate rules from the accounting standard.

#### Procurement Instruments

| Instrument | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Efficiency and flexibility | Reduce and shift load | Lowest cost and risk | Limited by process needs |
| On-site generation | Rooftop or ground-mounted solar, small wind, on-site storage | Direct physical supply, clear claim | Site area, intermittency, scale |
| Physical PPA (direct or via grid) | Long-term contract for output of a specific plant | Strong additionality signal, price certainty | Complexity, volume and shape risk |
| Virtual or financial PPA | Contract for differences settled against market prices, with certificates transferred | Works across grid regions and without physical delivery | Basis and price risk, accounting and credit treatment |
| Green tariff or utility product | Supplier sells renewable-backed supply | Simple | Additionality and attribute quality vary |
| Unbundled energy attribute certificates (EACs) | Certificates traded separately from power | Low transaction cost, global reach | Weakest link to new capacity, quality varies by market and vintage |
| Aggregated procurement | Multiple buyers pool demand | Enables smaller buyers | Governance and allocation of attributes |
| 24/7 CFE contracts | Portfolio and storage designed for hourly matching | Highest temporal credibility | More complex, higher cost, less market infrastructure |

**Quality dimensions** used to judge a renewable electricity claim:

| Dimension | Question |
| --- | --- |
| Temporal matching | Does generation occur in the hour, month, or year of consumption? |
| Geographic deliverability | Could the electricity plausibly be delivered to the consuming site, given grid and market boundaries? |
| Incrementality (additionality) | Does the purchase help bring new clean capacity online? |
| Vintage and tracking | Are certificates recent, unique, and cancelled in a registry to avoid double counting? |
| Attribute ownership | Does the buyer hold the environmental attributes, with no resale or duplicate claim? |

```mermaid
flowchart TD
    A["Quantify load profile and baseline emissions"] --> B{"Efficiency and load flexibility measures exhausted?"}
    B -->|"no"| C["Implement efficiency, electrification readiness, load shifting"]
    C --> A
    B -->|"yes"| D{"Roof or land available for on-site generation?"}
    D -->|"yes"| E["Size on-site PV and storage"]
    D -->|"no"| F
    E --> F{"Off-site contracting feasible: market, volume, credit?"}
    F -->|"yes"| G["Sign PPA or green tariff, shaped to load where possible"]
    F -->|"no"| H["Use quality-screened EACs as a bridge"]
    G --> I["Track annual match and hourly CFE"]
    H --> I
    I --> J["Disclose method, instrument quality, and residual emissions"]
```

#### PPA Mechanics and Risks

For a virtual PPA, the buyer and generator settle the difference between a fixed strike price and the market price on each settlement interval:

$$S_t = \left(P_{strike} - P_{spot,t}\right) \times G_t$$

where $G_t$ is the generator's metered output in interval $t$. A positive $S_t$ is paid by the buyer to the generator, and a negative value flows the other way.

| Risk | Description | Mitigation |
| --- | --- | --- |
| Price | Market price differs from the strike | Hedging structure, collars, portfolio diversification |
| Volume | Output differs from the contracted quantity or the buyer's load | Pay-as-produced versus baseload structures, firming |
| Shape | Generation profile does not match consumption | Technology mix, storage, shaped contracts |
| Basis | Price at generator node differs from price at the buyer's node | Contract at the same market zone where possible |
| Credit and counterparty | Long tenors expose both sides | Credit support, creditworthy structures |
| Regulatory and accounting | Rules for claims and for financial reporting change | Contract change-in-law clauses, regular review |

#### On-Site Generation and Storage

The **levelized cost of energy (LCOE)** compares generation options:

$$LCOE = \frac{\sum_{t=0}^{N}\frac{I_t + M_t + F_t}{(1+r)^t}}{\sum_{t=1}^{N}\frac{E_t}{(1+r)^t}}$$

where $I_t$ is investment cost, $M_t$ operation and maintenance cost, $F_t$ fuel cost (zero for solar and wind), $E_t$ delivered energy, $r$ the discount rate, and $N$ the lifetime in years. Annual yield for solar PV is approximately installed capacity times equivalent full-load hours, reduced over time by degradation.

**Design considerations for industrial and logistics sites**

- Roof structural capacity, shading, orientation, and fire-safety requirements
- Grid connection capacity and export limits
- Self-consumption share and the value of any surplus
- Storage sizing for peak shaving, backup, and shifting solar output into the evening
- Interaction with future loads such as truck charging and electrified heat

#### Supplier Energy Programs in Tiered Structures

| Mechanism | Description | Consideration |
| --- | --- | --- |
| Buyer-led supplier clean-energy programs | Buyer sets expectations and offers support for suppliers to procure renewables | Needs quality criteria and verification |
| Aggregated PPAs for suppliers | Suppliers pool demand, sometimes with buyer credit support | Governance, allocation of attributes, competition-law review |
| Co-investment in on-site generation | Buyer funds or guarantees supplier projects | Ownership of claims and double-counting rules |
| Regional matching of suppliers to markets | Prioritizes suppliers in regions where instruments and grids allow credible claims | Market maturity varies widely |
| Data requirements | Supplier reports consumption, instrument types, and facility-level emission factors | Feeds PCFs and Scope 3 inventories |

Supplier clean-energy claims should be linked to the **facility** that produces the buyer's goods, not only to the supplier's corporate average, so that PCFs reflect the energy actually used.

### Part 2: Green Logistics

#### Emissions Accounting

**ISO 14083:2023** defines how to quantify and report GHG emissions from transport chain operations, and the **GLEC Framework** from the Smart Freight Centre provides aligned implementation guidance and default factors. Core concepts:

| Concept | Meaning |
| --- | --- |
| Transport chain | The sequence of transport and hub operations moving goods from origin to destination |
| Transport operation category (TOC) | A group of transport operations with similar vehicle, fuel, and operating characteristics |
| Hub operation category (HOC) | A group of similar hub operations (warehouse, terminal, transshipment) |
| Well-to-wake (WTW) | Emissions from fuel or energy production and distribution (well-to-tank) plus use in the vehicle (tank-to-wake) |
| Emission intensity | Emissions per tonne-kilometer (or other transport activity unit) for a category of operation |

Shipment emissions combine activity and intensity:

$$E_{shipment} = m \times d \times EI_{WTW}$$

where $m$ is shipment mass in tonnes, $d$ is distance in kilometers, and $EI_{WTW}$ is the well-to-wake intensity in kg CO₂e per tonne-km. Well-to-wake intensity is the sum of the upstream and vehicle-use components:

$$EI_{WTW} = EI_{WTT} + EI_{TTW}$$

For a road vehicle, the intensity depends on fuel use per kilometer, the fuel's emission factor, the vehicle capacity, and the load factor:

$$EI_{tkm} = \frac{c \cdot EF_{fuel}}{Q_{cap} \cdot LF}$$

where $c$ is fuel use per kilometer, $EF_{fuel}$ the fuel's emission factor, $Q_{cap}$ the vehicle's payload capacity in tonnes, and $LF$ the load factor. Because the denominator includes load factor, empty running and part-loaded vehicles raise intensity directly.

**Key methodological choices**

| Choice | Options | Effect |
| --- | --- | --- |
| Distance | Actual distance, shortest feasible distance, great-circle distance (with uplift for some modes) | Changes the activity measure and comparability between carriers |
| Allocation | Mass, volume, pallet positions, TEU, chargeable weight (air) | Determines each shipper's share of a shared vehicle |
| Data source | Carrier-specific measured data, fleet averages, default factors | Defaults hide carrier performance and do not reward improvement |
| System boundary | Tank-to-wake only or well-to-wake, hubs included or excluded | Significant effect on alternative fuels and electric vehicles |

#### Decarbonization Hierarchies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 400" width="940" height="400" role="img" aria-labelledby="t4">
<title id="t4">Energy Procurement and Logistics Decarbonization Hierarchies (svg_diagram)</title>
<rect x="0" y="0" width="940" height="400" fill="#ffffff" stroke="#e5e7eb" />
<text x="470" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Energy Procurement and Logistics Decarbonization Hierarchies (svg_diagram)</text>
<text x="240" y="62" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">Renewable energy procurement order</text>
<text x="700" y="62" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">Logistics: Avoid, Shift, Improve</text>
<rect x="30" y="80" width="420" height="48" rx="6" fill="#bbf7d0" stroke="#374151" />
<text x="240" y="100" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">1. Reduce demand</text>
<text x="240" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Efficiency, load shifting, waste heat recovery</text>
<rect x="30" y="136" width="420" height="48" rx="6" fill="#d9f99d" stroke="#374151" />
<text x="240" y="156" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">2. Electrify end uses</text>
<text x="240" y="174" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Heat pumps, electric boilers, electric vehicles and equipment</text>
<rect x="30" y="192" width="420" height="48" rx="6" fill="#fef08a" stroke="#374151" />
<text x="240" y="212" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">3. Generate on site</text>
<text x="240" y="230" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Solar PV, storage, behind-the-meter supply</text>
<rect x="30" y="248" width="420" height="48" rx="6" fill="#fde68a" stroke="#374151" />
<text x="240" y="268" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">4. Contract off site</text>
<text x="240" y="286" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">PPAs, green tariffs, shaped and same-grid where possible</text>
<rect x="30" y="304" width="420" height="48" rx="6" fill="#fed7aa" stroke="#374151" />
<text x="240" y="324" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">5. Quality-screened certificates</text>
<text x="240" y="342" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Bridge for residual demand, disclose method and quality</text>
<rect x="490" y="80" width="420" height="96" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="700" y="104" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">AVOID</text>
<text x="700" y="124" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Reduce transport demand: network redesign, consolidation,</text>
<text x="700" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">demand and inventory planning, packaging density,</text>
<text x="700" y="156" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">sourcing closer to demand where the net effect is lower</text>
<rect x="490" y="184" width="420" height="96" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="700" y="208" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">SHIFT</text>
<text x="700" y="228" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Move volume to lower-emission modes: sea and rail instead of</text>
<text x="700" y="244" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">air and road, intermodal combinations, slower service levels</text>
<text x="700" y="260" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">where the customer promise allows</text>
<rect x="490" y="288" width="420" height="64" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="700" y="312" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">IMPROVE</text>
<text x="700" y="332" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Vehicle efficiency, load factor, routing, electrification, lower-carbon fuels</text>
<text x="470" y="384" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#6b7280">Both ladders: apply in order of impact and certainty, and base claims on measured, verified data</text>
</svg>

#### Mode Comparison

Intensity differs by an order of magnitude or more between modes, so mode choice is usually the largest single logistics lever.

| Mode | Indicative well-to-wake intensity (kg CO₂e per tonne-km) | Characteristics |
| --- | --- | --- |
| Air freight | about 0.5 to 1.0 | Fastest, highest intensity, strongly dependent on aircraft type and belly-hold versus freighter |
| Road (heavy truck) | about 0.06 to 0.10 | Flexible, intensity sensitive to load factor and return empty running |
| Inland waterway | about 0.03 to 0.05 | Suited to bulk and containers on navigable corridors |
| Rail | about 0.02 to 0.04 | Low on electrified lines with clean power, first and last mile needed |
| Deep-sea container shipping | about 0.008 to 0.02 | Lowest intensity per tonne-km, long lead times, large absolute emissions because of distance |

These ranges are indicative and vary widely by dataset, year, route, vessel or vehicle type, and load. Use ISO 14083-aligned defaults or carrier-specific data for reporting [Unverified for any specific dataset].

**Modal shift saving** for a shipment moved from road to rail over the same distance:

$$\Delta E = m \times d \times \left(EI_{road} - EI_{rail}\right)$$

Add the first-mile and last-mile road legs and any transshipment emissions to find the net saving.

#### Improve: Vehicles, Fuels, and Energy Carriers

| Option | Applicability | Considerations |
| --- | --- | --- |
| Efficiency measures (aerodynamics, tires, speed management, driver training, telematics) | All modes | Low cost, immediate, measurable |
| Load factor and backhaul optimization | Road, rail, shipping | Requires planning data and collaboration between shippers |
| Battery-electric trucks and vans | Urban, regional, and increasingly long-haul depots | Charging infrastructure, grid capacity, payload, total cost of ownership |
| Hydrogen fuel-cell vehicles | Heavier or long-range duty cycles | Fuel availability and cost, vehicle maturity |
| Renewable diesel (such as HVO) and biomethane | Drop-in for existing engines | Feedstock sustainability and availability, well-to-wake benefit varies with feedstock |
| Sustainable aviation fuel (SAF) | Aviation | Limited supply and high cost, benefit depends on feedstock and pathway |
| Alternative marine fuels (methanol, ammonia, LNG, biofuels) | Shipping | Fuel production pathway (green or fossil) determines benefit, engine and bunkering readiness |
| Electrified rail and catenary | Rail, some road corridors | Capital intensive, depends on grid carbon intensity |

**Fuel claims and book-and-claim.** Certificates for low-carbon fuel that are traded separately from the physical fuel are treated differently across frameworks, and rules for how shippers may claim reductions are developing [Unverified: check ISO 14083, the GLEC Framework, and the target framework in use]. Keep records of fuel type, certificate registry, volume, and which party claims the reduction.

#### Depot Charging Infrastructure Sizing

Charging power for a fleet depends on daily energy, the available charging window, and charger efficiency:

$$E_{day} = N \times d \times \epsilon, \qquad P_{avg} = \frac{E_{day}}{T \cdot \eta}$$

where $N$ is the number of trucks, $d$ the daily distance per truck, $\epsilon$ energy consumption per kilometer, $T$ the charging window in hours, and $\eta$ charging efficiency. Peak power is higher than average power when charging sessions overlap or when vehicles arrive with low battery states. Smart charging reduces peak demand, and on-site solar and storage can shave grid import.

**Planning dependencies:** grid connection lead time, local transformer capacity, charger standards, vehicle dwell time, tariff structure (energy and demand charges), and resilience requirements.

#### Warehousing and Hubs

| Area | Measures |
| --- | --- |
| Building energy | Efficient lighting with controls, insulation, heat pumps, building management systems, rooftop solar |
| Material handling | Battery-electric forklifts and automated equipment, charging schedules aligned with solar output |
| Cold storage | Refrigerant selection and leak control, efficient compressors, heat recovery, thermal storage |
| Network design | Fewer, larger consolidation hubs versus more local nodes, trade-off against transport distance |
| Packaging | Right-sizing to reduce transported air, reusable or returnable packaging |
| Data | Sub-metering by zone and process, allocation of facility energy to shipments or pallet-days |

#### Last-Mile Delivery

Last-mile emissions per parcel can be high because of low drop density, failed deliveries, and returns. Measures include micro-hubs with electric vans or cargo bikes in dense areas, pickup points and parcel lockers, delivery-window flexibility, route optimization, failed-delivery reduction, and return-rate reduction.

#### Policy and Regulatory Drivers

Conditions differ by region and change often, so treat the following as a checklist for verification rather than a definitive statement of current obligations.

| Driver | Area | Status notes |
| --- | --- | --- |
| IMO Net-Zero Framework | Global shipping | The Marine Environment Protection Committee is scheduled to resume its second extraordinary session on 4 December 2026 to decide again on adoption, following last year's postponement. Entry into force would be expected 16 months after adoption under the usual MARPOL procedure, and the draft could change substantially before the next vote. |
| EU Emissions Trading System, maritime | Shipping on EU-related voyages | The surrender obligation ramps to 100% of reported emissions from 2027, with 50% coverage for voyages that start or end outside the EU. |
| FuelEU Maritime | Ships calling at EU ports | Limits on greenhouse gas intensity of energy used on board, tightening over time [Unverified: verify current percentages and dates] |
| ReFuelEU Aviation | Aviation fuel supplied in the EU | Minimum SAF shares that increase over time [Unverified: verify current percentages and dates] |
| EU ETS for road transport fuels | Road transport | Carbon pricing for fuel suppliers, start date has been subject to change [Unverified: verify current timing] |
| EU CO₂ standards for heavy-duty vehicles | New heavy-duty vehicles in the EU | Fleet average reduction requirements by milestone year [Unverified: verify current targets] |
| CORSIA | International aviation | Offsetting scheme for emissions growth above a baseline [Unverified: verify current phase rules] [MEPC84: support for Net Zero Framework stabilizes ahead of key decision point in late 2026 +2](https://ammoniaenergy.org/articles/mepc84-support-for-net-zero-framework-stabilizes-ahead-of-key-decision-point-in-late-2026/) |

### Worked Examples

**Scenario.** A factory with a flat 1 MW load wants to understand the difference between annual and hourly renewable matching. Four portfolios are tested on a representative day, each sized so that annual renewable volume equals 100% of load. The model also computes the LCOE of 1 MWp of on-site solar, sizes charging power for a depot truck fleet, and estimates a road-to-rail modal shift saving. All inputs are illustrative.

```python
import math

# ---------- 1. Hourly (24/7) matching on a representative day ----------
HOURS = list(range(24))
load = [1000.0] * 24                                   # kWh per hour, flat 1 MW factory
daily_load = sum(load)

solar_shape = [math.sin(math.pi * (h + 0.5 - 6) / 12) if 6 <= h < 18 else 0.0 for h in HOURS]
wind_shape  = [1 + 0.4 * math.cos(2 * math.pi * (h - 3) / 24) for h in HOURS]

def scaled(shape, energy):
    k = energy / sum(shape)
    return [s * k for s in shape]

def cfe_score(load, gen):
    return sum(min(l, g) for l, g in zip(load, gen)) / sum(load)

def cfe_with_battery(load, gen, cap_kwh, p_kw, rte=0.90):
    eta = math.sqrt(rte)
    soc, matched = 0.0, 0.0
    for day in range(2):                               # run twice, score the second (steady-state) day
        for l, g in zip(load, gen):
            direct = min(l, g)
            surplus, deficit = g - direct, l - direct
            m = direct
            if surplus > 0:
                charge = min(surplus, p_kw, (cap_kwh - soc) / eta)
                soc += charge * eta
            if deficit > 0:
                discharge = min(deficit, p_kw, soc * eta)
                soc -= discharge / eta
                m += discharge
            if day == 1:
                matched += m
    return matched / sum(load)

solar_only = scaled(solar_shape, daily_load)
mix = [a + b for a, b in zip(scaled(solar_shape, 0.6 * daily_load), scaled(wind_shape, 0.4 * daily_load))]

print(f"{'Portfolio (annual volume = 100% of load)':<46}{'Annual match %':>15}{'Hourly CFE %':>14}")
print(f"{'Solar only':<46}{100*sum(solar_only)/daily_load:>15.0f}{100*cfe_score(load, solar_only):>14.1f}")
print(f"{'60% solar + 40% wind':<46}{100*sum(mix)/daily_load:>15.0f}{100*cfe_score(load, mix):>14.1f}")
print(f"{'Solar + 8 MWh / 1 MW battery':<46}{100*sum(solar_only)/daily_load:>15.0f}{100*cfe_with_battery(load, solar_only, 8000, 1000):>14.1f}")
print(f"{'60% solar + 40% wind + 8 MWh / 1 MW battery':<46}{100*sum(mix)/daily_load:>15.0f}{100*cfe_with_battery(load, mix, 8000, 1000):>14.1f}")

# ---------- 2. LCOE of on-site solar PV ----------
kwp, capex, opex, yield_kwh_kwp = 1000, 800_000.0, 10_000.0, 1400.0
life, r, degr = 25, 0.07, 0.005
pv = capex
den = 0.0
for t in range(1, life + 1):
    pv += opex / (1 + r) ** t
    den += yield_kwh_kwp * kwp * (1 - degr) ** (t - 1) / (1 + r) ** t
print()
print(f"LCOE on-site PV: {pv/den:.4f} currency units per kWh  (year-1 yield {kwp*yield_kwh_kwp:,.0f} kWh)")

# ---------- 3. Depot charging sizing ----------
n, km, eps, window, eta = 40, 300, 1.3, 8, 0.90
e_day = n * km * eps
p_kw = e_day / (window * eta)
print(f"Depot energy per day: {e_day:,.0f} kWh; required average charging power: {p_kw:,.0f} kW")

# ---------- 4. Shipment emissions, modal shift ----------
m_t, d_km = 20.0, 800.0
EI_road, EI_rail = 0.080, 0.025                        # illustrative kg CO2e per tonne-km (WTW)
e_road, e_rail = m_t * d_km * EI_road, m_t * d_km * EI_rail
print(f"Road: {e_road:,.0f} kgCO2e  Rail: {e_rail:,.0f} kgCO2e  Saving: {e_road-e_rail:,.0f} kgCO2e ({100*(e_road-e_rail)/e_road:.1f}%)")
```

**Output**

```text
Portfolio (annual volume = 100% of load)      Annual match %  Hourly CFE %
Solar only                                               100          45.1
60% solar + 40% wind                                     100          69.9
Solar + 8 MWh / 1 MW battery                             100          75.9
60% solar + 40% wind + 8 MWh / 1 MW battery              100          95.4

LCOE on-site PV: 0.0586 currency units per kWh  (year-1 yield 1,400,000 kWh)
Depot energy per day: 15,600 kWh; required average charging power: 2,167 kW
Road: 1,280 kgCO2e  Rail: 400 kgCO2e  Saving: 880 kgCO2e (68.8%)
```

**Interpretation**

- All four portfolios score 100% on annual matching, but hourly carbon-free coverage ranges from 45.1% (solar only) to 95.4% (diversified generation plus storage). Annual matching alone can conceal large temporal gaps, and the remaining hours are served by the grid mix.
- Diversifying technologies raised hourly coverage more than adding a battery to solar alone in this example (69.9% versus 75.9% for the battery case, and 95.4% when both were combined). The best combination depends on the load profile, local resource, and prices. The example uses a synthetic day and does not represent a real site.
- The LCOE of about 0.059 currency units per kWh is sensitive to capex, yield, discount rate, and degradation. Compare it with the delivered grid price, any PPA price, and the value of the environmental attributes.
- The depot needs about 2.2 MW of average charging power for 40 trucks over an 8-hour window, which may exceed existing grid connections. Connection lead times can dominate fleet electrification schedules.
- The illustrative road-to-rail shift saves about 69% on the main haul. First- and last-mile road legs and terminal handling would reduce the net saving.

### Data Architecture for Energy and Logistics Emissions

```mermaid
flowchart LR
    A["Shipment and activity data: TMS, WMS, carrier APIs, telematics, fuel cards"] --> B["Normalization and validation: units, modes, distances, load factors"]
    B --> C["Emission intensity library: ISO 14083 / GLEC defaults and carrier-specific values"]
    C --> D["Allocation: mass, volume, TEU, chargeable weight"]
    D --> E["Shipment-level well-to-wake emissions"]
    E --> F["Aggregation by lane, mode, carrier, customer, product"]
    J["Energy data: meters, PPAs, EAC registries, grid factors"] --> K["Facility Scope 2 and warehouse energy emissions"]
    F --> G["PCF engine: transport legs and packaging"]
    K --> G
    F --> H["Scope 3 Categories 4 and 9 inventory"]
    K --> H
    F --> I["Customer and regulatory reporting"]
```

**Design principles**

- Compute emissions at the **shipment or lane level**, and aggregate upward. Reverse allocation from corporate totals loses product-level resolution.
- Keep **energy and logistics factors versioned** with their source, year, and boundary (tank-to-wake versus well-to-wake).
- Join transport legs to **BOM and product identifiers**, so that inbound and outbound transport appear in the correct PCF.
- Preserve both **location-based and market-based** electricity results, with instrument metadata.
- Include **carrier and supplier data quality indicators** such as the share of measured versus default intensity.
- Test integrations against counterpart systems, because carrier APIs and data models vary.

### Performance Indicators

| KPI | Definition |
| --- | --- |
| Hourly carbon-free energy score | Share of facility consumption matched hourly with clean generation |
| Annual renewable matching | Contracted clean volume divided by consumption |
| Share of renewable electricity by instrument type | Split among on-site, PPA, tariff, and certificates |
| Electrified share of heat and equipment | Share of energy demand met through electricity |
| Logistics emission intensity | kg CO₂e per tonne-km, per pallet, or per unit shipped |
| Load factor and empty-running share | Average payload utilization and share of empty kilometers |
| Modal split | Share of tonne-km by mode |
| Share of measured carrier data | Fraction of logistics emissions based on carrier-specific rather than default values |
| Zero-emission vehicle share | Share of fleet kilometers or deliveries by zero-emission vehicles |
| Low-carbon fuel share | Share of fuel use covered by sustainable fuels, with certification status |
| Warehouse energy intensity | kWh per square meter or per pallet handled |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating annual matching as hourly supply | Overstated renewable claims | Report hourly coverage alongside annual match |
| Relying on unbundled certificates for all demand | Weak credibility and little new capacity | Prioritize efficiency, on-site generation, and long-term contracts, and disclose instrument quality |
| Using tank-to-wake only for logistics | Hides upstream emissions of fuels and electricity | Apply well-to-wake as required by the framework in use |
| Using default intensity factors for all carriers | No reward for carrier efficiency | Collect measured carrier data for major lanes |
| Ignoring empty running and load factor | Misstated intensity | Capture load and return legs |
| Electrifying fleets before grid assessment | Delays and stranded vehicles | Start grid connection and charging design early |
| Counting biofuel or SAF certificates twice | Double counting | Maintain registry records and agreed claim ownership |
| Modal shift without first- and last-mile effects | Overstated savings | Model the full door-to-door chain |
| Moving production closer to demand without a full assessment | Possible higher manufacturing emissions | Assess production energy mix and transport together |
| Overlooking refrigerant emissions in cold chains | Under-reported footprint | Track leakage and refrigerant GWP |
| Supplier renewable claims not linked to the supplying facility | PCFs do not reflect the real energy | Collect facility-level instrument and consumption data |

### Implementation Sequence

| Phase | Focus |
| --- | --- |
| Foundation | Meter and map facility energy, establish location-based and market-based baselines, build a shipment-level logistics emissions dataset on a consistent standard, identify hotspots |
| Early actions | Efficiency programs, load-factor and routing improvements, mode-shift pilots, rooftop solar where viable, initial supplier energy data requests |
| Scale | PPAs or green tariffs matched to load, fleet and equipment electrification with charging build-out, carrier data programs, low-carbon fuel procurement with robust claims |
| Optimization | Hourly matching and storage, supplier aggregation programs, network redesign, integration with PCF and Scope 3 systems, assurance of claims |

**Conclusion**

Renewable energy and green logistics determine the physical carbon intensity of every node and link in a tiered supply chain. The credibility of progress depends on how energy and transport are measured: matching in time and place for electricity, and well-to-wake, measured intensities for freight. Effective programs reduce demand first, shift to cleaner modes and energy carriers, and then procure clean supply with quality-screened instruments. Because accounting rules and regulatory regimes for Scope 2, shipping, aviation, and road transport are still evolving, designs should retain granular data that can support multiple accounting methods.

**Related Topics**

- Scope 2 Accounting Methods and Energy Attribute Certificates
- Power Purchase Agreement Structuring and Risk Management
- Hourly Carbon-Free Energy Matching and Storage Design
- Heat Decarbonization and Industrial Electrification
- ISO 14083 and GLEC Framework Implementation
- Zero-Emission Truck Fleets and Charging Infrastructure
- Sustainable Fuels (HVO, SAF, Methanol, Ammonia) and Book-and-Claim Systems
- Intermodal Network Design and Modal Shift
- Cold Chain Energy and Refrigerant Management
- Supplier Clean Energy Programs and Aggregated Procurement
- Last-Mile Delivery Decarbonization
- Maritime and Aviation Decarbonization Regulation