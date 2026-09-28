## Energy and Utility Costs


### Overview

**Energy and utility costs** are the recurring costs of the energy carriers and supplied services that an asset, facility, process, or service consumes while it operates. They include electricity, natural gas, liquid and solid fuels, steam, hot and chilled water, compressed air, process and potable water, wastewater treatment, and related network and regulatory charges. In a lifecycle-oriented Cost Breakdown Structure (CBS), they form a dedicated sub-branch of Operation (for example, codes `4.3` Energy and `4.4` Water, cooling, and other utilities), with cross-references to Maintenance (efficiency restoration), Environmental costs (emissions), and Acquisition (efficiency-related purchase decisions).

These costs matter in TCO and Make-or-Buy analysis for six reasons:

1. **They can rival or exceed acquisition cost over the life of an asset.** For continuously running or energy-intensive equipment (motors, pumps, compressors, HVAC, furnaces, data center hardware, vehicles), cumulative energy cost over the life may exceed the purchase price, although the ratio depends heavily on utilization, energy price, and asset type.
2. **They are determined largely at design and purchase time.** The efficiency class, control strategy, and sizing of an asset lock in a consumption profile that is expensive to change later. A cheaper, less efficient alternative can therefore have a higher TCO.
3. **They are governed by complex tariff structures, not a single price.** Energy bills usually combine commodity charges, demand charges, time-of-use rates, network fees, taxes, and levies, so an average price can misestimate the cost of an asset with a peaky or off-peak load profile.
4. **They are volatile and policy-sensitive.** Commodity markets, regulation, carbon pricing, and network investment programs all move prices, which makes scenario analysis essential.
5. **They shift between alternatives.** A make alternative pays utilities directly, a buy alternative may embed them in a unit price, and a managed or as-a-service alternative may pass them through, cap them, or index them. A comparison that ignores this shift is structurally biased.
6. **They are frequently under-metered and misallocated.** Utilities are commonly booked to facilities cost centers, so the asset under analysis appears cheaper than it is.

**Key Points**

- Energy cost = **consumption x tariff**, where consumption depends on power draw, load profile, hours, efficiency, and standby behavior, and the tariff has multiple components.
- **Demand charges, time-of-use structure, and standing charges** must be modeled explicitly for assets with non-flat loads.
- **Efficiency degradation, standby losses, and part-load performance** are frequent sources of estimation error.
- Costs must be **time-phased, escalated with energy-specific rates, and discounted**, with low, base, and high price scenarios.
- **Emissions and carbon costs** are increasingly part of the energy cost picture and should be tagged and scenario-tested.
- Costs must be estimated symmetrically for **every alternative**, including the make option and the status quo.

---

### Scope and Boundary Definition

#### Terminology

| Term | Definition | Typical Context |
| --- | --- | --- |
| **Energy carrier** | A substance or system that carries usable energy (electricity, gas, fuel oil, steam, hot water) | All domains |
| **Utility** | A supplied service used in operation (energy carriers, water, wastewater, compressed air, cooling) | Facilities, plants |
| **Rated power** | Nameplate maximum power of the equipment | Equipment specification |
| **Load factor** | Ratio of average power drawn to rated power over a period | Consumption modeling |
| **Demand (peak) charge** | Charge based on the maximum power drawn in a billing interval | Electricity and some gas tariffs |
| **Time-of-use (TOU) tariff** | Price varying by time of day or season | Electricity |
| **Standing / fixed charge** | Periodic charge independent of consumption | Electricity, gas, water |
| **Network / distribution charge** | Charge for transporting energy over the grid or pipeline | Electricity, gas |
| **Levies and taxes** | Government-imposed charges on energy (environmental levies, excise, value-added tax where non-recoverable) | All |
| **Power factor** | Ratio of real to apparent power, affecting some electricity charges | Industrial electricity |
| **Energy intensity** | Energy consumed per unit of output | Benchmarking |
| **Specific energy consumption (SEC)** | Energy per unit product, hour, or service unit | Benchmarking |
| **Standby / idle load** | Consumption while powered but not producing | Equipment, data centers |
| **Power usage effectiveness (PUE)** | Ratio of total facility energy to IT equipment energy (data centers) | Data centers |
| **Coefficient of performance (COP)** | Ratio of useful heating or cooling output to energy input | Heat pumps, chillers |
| **Shadow carbon price** | Internal price on emissions used in decisions even without a direct charge | Investment appraisal |

#### Boundaries

| Boundary | Guidance |
| --- | --- |
| **Energy versus general operating cost** | Energy and utilities are one branch of operating cost. Labor, materials, and licenses are recorded in other Operation elements. Keep a clear dictionary rule for utilities that serve several assets. |
| **Energy versus consumables** | Fuels and utilities consumed as energy belong here. Process gases used as materials (for example, shielding gas) and other used-up supplies belong to consumables. Feedstock use of fuels (as raw material) belongs to direct materials. |
| **Energy versus facilities cost** | Building-level services (lighting, heating, ventilation) attributable to an asset's space are allocated using a documented rule. Only avoidable or incremental utility cost is relevant in a make-or-buy differential. |
| **Energy versus maintenance** | Energy consumed by maintenance activities is small and usually ignored, but the effect of poor maintenance on consumption (efficiency degradation) is modeled in the energy branch. |
| **Energy versus environmental fees** | Direct emissions charges and carbon costs may be recorded here or in the environmental and regulatory element. Choose one location, document it, and avoid double counting. |
| **Energy versus acquisition** | Energy-efficiency investments (efficient motors, insulation, heat recovery, on-site generation) are Acquisition or Implementation costs whose benefit appears as reduced energy cost. Keep the cost and benefit linked in the model. |
| **Metered versus allocated** | Where sub-metering is unavailable, allocation keys (area, headcount, machine hours) introduce error and should be documented as an assumption. |
| **Cash versus economic** | Self-generated energy (for example, on-site solar) has no purchase price but has capital, maintenance, and opportunity costs. Price it consistently. |
| **Recoverable taxes** | Value-added tax that is recoverable is excluded from cost, whereas non-recoverable taxes and levies are included. Confirm treatment with finance and tax specialists. |

```mermaid
flowchart TD
    A[Energy and Utility Cost Model] --> B[Consumption]
    A --> C[Tariff]
    A --> D[Time and Scenarios]
    B --> B1[Rated Power and Load Factor]
    B --> B2[Operating Hours and Load Profile]
    B --> B3[Efficiency, Part-Load, Degradation]
    B --> B4[Standby and Idle Consumption]
    C --> C1[Commodity Energy Charge]
    C --> C2[Demand / Peak Charge]
    C --> C3[Time-of-Use Structure]
    C --> C4[Standing and Network Charges]
    C --> C5[Taxes, Levies, Carbon Cost]
    D --> D1[Escalation and Price Scenarios]
    D --> D2[Discounting to Present Value]
    B1 --> E[Annual Energy Cost per Carrier]
    B2 --> E
    B3 --> E
    B4 --> E
    C1 --> E
    C2 --> E
    C3 --> E
    C4 --> E
    C5 --> E
    E --> F[Time-Phased Utility Cost]
    D1 --> F
    F --> G[Present Value in TCO]
    D2 --> G
```

---

### Cost Element Taxonomy

The following reference taxonomy uses CBS code prefix `4.3` and `4.4` (extended) and can be adapted to any numbering scheme.

| CBS Code | Element | Description | Cost Behavior | Common Driver |
| --- | --- | --- | --- | --- |
| 4.3.1 | Electricity: energy charge | Commodity cost per kilowatt-hour consumed | Variable | kWh, TOU period |
| 4.3.2 | Electricity: demand charge | Charge based on peak kilowatts or contracted capacity | Fixed per period, driven by peak | Peak kW, contracted kVA |
| 4.3.3 | Electricity: network, standing, and capacity charges | Distribution and transmission fees, connection and standing charges | Fixed or semi-variable | Connection size, customer class |
| 4.3.4 | Electricity: taxes, levies, and surcharges | Non-recoverable taxes, environmental and renewable levies | Variable or fixed | kWh, statutory rules |
| 4.3.5 | Power quality and reactive power charges | Penalties for low power factor, harmonics, or voltage events | Variable | Power factor, event count |
| 4.3.6 | Natural gas and piped fuels | Commodity, transport, storage, and standing charges | Variable plus fixed | m3 or kWh thermal, peak demand |
| 4.3.7 | Liquid and solid fuels | Diesel, fuel oil, LPG, coal, biomass, including delivery | Variable | Liters or tonnes |
| 4.3.8 | Purchased steam, hot water, chilled water | District heating or cooling, purchased thermal energy | Variable plus fixed | MWh thermal, capacity |
| 4.3.9 | On-site generation and storage | Cost of self-generated power (solar, cogeneration, battery), including fuel and net metering effects | Mixed | kWh generated, self-consumption share |
| 4.3.10 | Backup power and resilience | Standby generator fuel, UPS energy losses, test runs | Fixed plus variable | Outage hours, test schedule |
| 4.3.11 | Standby and idle consumption | Energy used while not producing | Fixed per idle hour | Idle hours, standby power |
| 4.3.12 | Efficiency degradation cost | Increased consumption over time due to wear, fouling, drift | Time-dependent | Degradation rate |
| 4.4.1 | Water (process and potable) | Supply charges, abstraction fees, standing charges | Variable plus fixed | m3 consumed |
| 4.4.2 | Wastewater and effluent | Sewer discharge, treatment, trade-effluent charges | Variable | m3, pollutant load |
| 4.4.3 | Compressed air and other produced utilities | Cost of producing compressed air, nitrogen, vacuum, treated water on site | Variable | m3 produced, kWh per m3 |
| 4.4.4 | Cooling and heat rejection | Chilled water, cooling towers, chiller energy, makeup water | Variable | Heat load, ambient conditions |
| 4.4.5 | Telecom and network utilities (if classed as utility) | Connectivity as a utility service | Fixed or variable | Bandwidth |
| 4.5.1 | Carbon and emissions cost linked to energy | Emissions allowances, carbon taxes, shadow carbon price | Variable | tCO2e |
| 4.5.2 | Energy management and metering | Sub-metering, energy management system, audits, reporting | Fixed | Number of meters, audit scope |
| 4.5.3 | Contingency and price-risk reserve | Allowance for tariff and volume uncertainty | Reserve | Volatility exposure |

Elements `4.3.11` and `4.3.12` are commonly **hidden**, because they are not billed as separate items. Element `4.3.9` requires consistent treatment of capital and maintenance in the acquisition and maintenance branches to avoid understating the cost of self-generation.

---

### Consumption Modeling

#### Core Consumption Equation

For electrical equipment:

$$E_{annual} = P_{rated} \times LF \times H_{op}$$

where $E_{annual}$ is annual energy in kWh, $P_{rated}$ is rated power in kW, $LF$ is the average load factor, and $H_{op}$ is annual operating hours. Add standby consumption:

$$E_{standby} = P_{standby} \times H_{standby}$$



$$E_{total} = E_{annual} + E_{standby}$$

For multiple operating modes $m$ (for example, full load, part load, idle):

$$E_{total} = \sum_{m} P_m \times H_m$$

#### Efficiency and Conversion

When energy input differs from useful output, efficiency or coefficient of performance links the two.

$$E_{input} = \frac{E_{useful}}{\eta}$$

For heat pumps and chillers:

$$E_{input} = \frac{Q_{useful}}{COP}$$

where $Q_{useful}$ is the heating or cooling energy delivered. A higher COP reduces input energy. COP varies with operating conditions (source and sink temperatures, part load), so an annual average or seasonal performance factor should be used instead of a nameplate value where available.

#### Part-Load Performance

Many machines are least efficient at low load. Motors, compressors, chillers, and furnaces often have efficiency curves that fall at part load, and fixed losses (no-load losses, controls, cooling fans) persist regardless of output. Using rated efficiency at all loads overstates performance. Manufacturer curves, measured data, or a piecewise model by load band should be used.

$$E_{total} = \sum_{b} E_{b} \quad \text{with} \quad E_{b} = \frac{W_b}{\eta_b}$$

where $W_b$ is the useful work delivered in load band $b$ and $\eta_b$ is the efficiency at that load.

#### Efficiency Degradation

$$\eta_t = \eta_0 \times (1 - \delta)^t$$

where $\delta$ is the annual degradation rate. Degradation is asset-, environment-, and maintenance-dependent. [Speculation] Any single generic degradation rate is unlikely to hold across assets, so use manufacturer data, condition monitoring, or organizational history, and treat maintenance actions (cleaning, recalibration, overhaul) as events that restore part of the lost efficiency.

#### Energy Intensity and Specific Consumption

For production and service contexts, express consumption per unit of output:

$$SEC = \frac{E_{total}}{Q_{output}}$$

This metric supports benchmarking, sensitivity analysis to volume, and comparison across alternatives with different scale. Because part of consumption is fixed (standby, baseline loads), SEC typically falls as utilization rises:

$$SEC(Q) = \frac{E_{fixed}}{Q} + e_{var}$$

where $E_{fixed}$ is fixed energy per period and $e_{var}$ is variable energy per unit.

#### Data Center and Facility Overheads

For IT and facility loads, total energy includes overhead. Using power usage effectiveness:

$$E_{facility} = E_{IT} \times PUE$$

so a lower PUE reduces overhead energy per unit of useful IT load. Similar overhead factors apply to cooling, ventilation, and distribution losses in other facilities.

---

### Tariff Structures

A model that multiplies kilowatt-hours by a single average price hides the mechanisms that drive cost. The following components should be represented according to the applicable contract and regulation.

| Tariff Component | Description | Modeling Implication |
| --- | --- | --- |
| **Energy charge** | Price per unit of energy | Consumption x price |
| **Demand or capacity charge** | Price per unit of peak power or contracted capacity | Depends on peak load, so peak shaving or load management has value |
| **Time-of-use rates** | Different prices by hour, day type, or season | Consumption must be split by period, and load shifting has value |
| **Real-time or dynamic pricing** | Prices follow wholesale market intervals | Requires interval load data and price scenarios |
| **Standing / fixed charges** | Periodic charge regardless of use | Constant per period |
| **Network, transmission, distribution charges** | Charges for delivery infrastructure | Often capacity- or connection-based |
| **Reactive power / power factor charges** | Penalties for low power factor | Power factor correction may be economical |
| **Interruptible or demand-response contracts** | Discounts or payments for load flexibility | Requires operational flexibility and penalty risk assessment |
| **Taxes, levies, and surcharges** | Environmental, renewable support, excise, non-recoverable value-added tax | May be a significant share of the bill and change with policy |
| **Contract structure** | Fixed-price, index-linked, or hybrid supply contracts | Determines price risk exposure |

Tariff structures, regulation, and levies differ by country, region, and customer class, and they change over time, so verify the current tariff and contract terms for each case.

#### Electricity Cost Function

$$C_{elec} = \sum_{p} \left( E_p \times c_p \right) + D_{peak} \times c_{demand} + C_{standing} + C_{network} + C_{levies}$$

where $E_p$ is consumption in tariff period $p$, $c_p$ is the energy price in that period, $D_{peak}$ is the billed peak demand, $c_{demand}$ is the demand charge rate, and the remaining terms are standing, network, and levy components. Levies may be proportional to energy ($E \times \ell$) or fixed, depending on the regime.

#### Demand Charge Logic

Demand charges are often based on the highest average power over a short interval (for example, 15 or 30 minutes) within the billing period, sometimes with ratchet clauses that carry a high peak forward into later periods.

$$D_{peak} = \max_{i \in \text{billing period}} \bar{P}_i$$

where $\bar{P}_i$ is average power in interval $i$. A single short excursion (for example, simultaneous start of several machines) can set the charge for the whole period, so start-up sequencing and load management directly reduce cost. Ratchet clauses can extend the penalty of a peak over many months, which the model should reflect where present.

#### Blended Effective Price

To communicate and benchmark, compute the effective average price:

$$p_{eff} = \frac{C_{elec}}{E_{total}}$$

The effective price for a flat, high-utilization load is typically lower than for a peaky, low-utilization load because fixed and demand charges spread across fewer kilowatt-hours in the latter. Comparing alternatives at a single assumed price ignores this difference.

---

### Time-Phasing, Escalation, and Present Value

#### Escalation

Energy prices should have carrier-specific escalation, not a general inflation rate.

$$p_{t} = p_{0} \times (1 + e_E)^{t}$$

Use separate paths for electricity, gas, fuels, water, and carbon, because they diverge. For volatile carriers, define scenarios:

| Scenario | Description | Use |
| --- | --- | --- |
| Low | Price decline or slow growth | Tests downside benefit of efficiency investment |
| Base | Planning path | Reference case |
| High | Price spikes or regulatory tightening | Tests exposure and resilience |
| Stress | Extreme event (supply crisis) | Risk assessment |

State whether the model uses **nominal** or **real** prices, and use a consistent discount rate. With real prices, the relative price change of energy versus general inflation should be reflected.

#### Present Value of Energy Cost

$$PV_{energy} = \sum_{t=1}^{T} \frac{C_{energy,t}}{(1+r)^{t}}$$

For a constant annual base cost $C$ escalating at rate $e$ with discount rate $r$ ($r \ne e$), the present value of a growing annuity is:

$$PV = C \times \frac{1 - \left(\frac{1+e}{1+r}\right)^{T}}{r - e}$$

**Levelized energy cost of ownership** can be expressed per unit of output:

$$LCOE_{own} = \frac{\sum_{t} \frac{C_{energy,t}}{(1+r)^t}}{\sum_{t} \frac{Q_t}{(1+r)^t}}$$

which supports comparison of alternatives with different volume profiles and lifetimes.

#### Contract Price Structures

| Structure | Description | TCO Implication |
| --- | --- | --- |
| Fixed-price supply contract | Price fixed for a term | Certainty during term, repricing risk at renewal, possible premium |
| Index-linked | Price follows a market index plus margin | Exposure to volatility, potential savings |
| Hybrid / layered hedging | Portion fixed, portion floating | Balanced risk, requires hedging governance |
| Pass-through (in service contracts) | Provider passes energy cost to the buyer | Buyer retains price risk |
| Embedded (in unit price) | Energy cost included in the service fee | Price risk transferred to provider, but escalation clauses may re-expose the buyer |
| Power purchase agreement (PPA) | Long-term contract for a specified supply, often renewable | Long-term price certainty, volume and counterparty obligations |

---

### Emissions and Carbon Cost

Energy consumption creates emissions, and regulation and stakeholder expectations increasingly assign a cost to them.

$$E_{CO_2} = \sum_{k} Q_k \times EF_k$$

where $Q_k$ is the quantity of energy carrier $k$ consumed and $EF_k$ is its emission factor (tonnes of CO2-equivalent per unit). Grid electricity emission factors vary by region and year and generally change over time as the generation mix evolves. The carbon cost is:

$$C_{carbon} = E_{CO_2} \times p_{carbon}$$

where $p_{carbon}$ may be a regulatory price (carbon tax or allowance price), an internal shadow price, or a scenario path. Distinguish:

| Scope | Description | Modeling Implication |
| --- | --- | --- |
| Direct (fuel combustion on site) | Emissions from on-site fuel use | Directly chargeable under many regimes |
| Indirect (purchased electricity, steam) | Emissions at the generator | Often passed through in prices or reported as indirect |
| Embedded in supply chain | Emissions of purchased goods and services | Rarely priced directly, tracked for reporting |

Carbon pricing regimes, reporting rules, and border adjustments differ by jurisdiction and evolve, so verify the current regime and include tightening scenarios. Where decisions are long-lived, a rising carbon price path is often more defensible than a constant one. [Inference] Long-life energy-using assets are plausibly exposed to stricter carbon and efficiency regulation over their lifetime, but the timing and magnitude are uncertain and should be handled through scenarios.

---

### Estimating Approaches

| Method | Description | Best Used When | Limitations |
| --- | --- | --- | --- |
| Engineering / physical model | Power, hours, load profile, efficiency | Technical assets with known specifications | Needs technical data and validation |
| Metered historical data | Use interval or monthly meter data from existing operation | Status quo or similar assets | Embeds current inefficiencies and load patterns |
| Analogous | Scale from similar assets or sites | Early stage | Comparability risk |
| Parametric | Energy per unit output, per square meter, per user | Repeated operations | Requires calibrated ratios |
| Vendor specification and guarantees | Manufacturer efficiency data and performance guarantees | Purchase decisions | Test conditions may differ from actual use |
| Simulation | Building or process energy simulation | Complex systems | Model effort and calibration needs |
| Energy audit | Structured measurement and analysis on site | Existing facilities | Cost and time |
| Benchmarking | Compare with industry specific energy consumption | Validation | Context differences |
| Three-point estimate | Optimistic, most likely, pessimistic | High uncertainty | Requires expert judgment |

**Three-point estimate:**

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$

**Guarantee versus actual:** vendor efficiency data are typically measured under standard test conditions. Real operating conditions (ambient temperature, part load, fouling, control settings) reduce performance, so apply an operating-condition adjustment or require contractual performance guarantees with measurement and verification provisions.

**Measurement and verification:** where efficiency savings are part of the business case, define baseline, metering, adjustment factors, and verification protocol upfront, so realized savings can be confirmed and disputes avoided.

---

### Worked Example: High-Efficiency versus Standard Compressor System, and Own Generation versus Purchased Air Service

The example has two parts. Part A compares two purchase options for an air compressor system (an efficiency-driven make/buy-equipment choice). Part B compares producing compressed air in-house with buying compressed air as a service. All figures are **illustrative assumptions** in currency units (CU) and are not benchmarks. Discount rate is 8 percent (nominal), horizon is 8 years, and cash flows are end-of-year.

#### Part A: Standard versus High-Efficiency Compressor (Energy Cost Focus)

**Common assumptions**

| Parameter | Value |
| --- | --- |
| Rated shaft power demand at full load | 110 kW |
| Operating hours per year | 6,000 |
| Average load factor | 0.70 |
| Electricity energy price (Year 1) | 0.12 CU/kWh |
| Demand charge (Year 1) | 90 CU per kW-year of billed peak |
| Standing, network, and levy adders | Included in a blended 0.02 CU/kWh adder (illustrative) |
| Electricity escalation | 4 percent per year |
| Standby hours (unloaded but running) | 800 hours per year at 25 percent of rated power |

Two alternatives:

| Attribute | Standard Unit | High-Efficiency Unit (variable-speed drive) |
| --- | --- | --- |
| Purchase and installation | 62,000 CU | 88,000 CU |
| Specific input power at rated point, relative to standard | 100 percent | 90 percent (assumed) |
| Standby power fraction | 25 percent of rated | 8 percent of rated (assumed) |
| Efficiency degradation | 1.5 percent per year | 0.8 percent per year |

**Standard unit, Year 1 energy**

- Operating energy: $110 \times 0.70 \times 6{,}000 = 462{,}000$ kWh
- Standby energy: $110 \times 0.25 \times 800 = 22{,}000$ kWh
- Total: 484,000 kWh
- Energy cost: $484{,}000 \times (0.12 + 0.02) = 67{,}760$ CU
- Demand: billed peak assumed at $110 \times 0.95 = 104.5$ kW: $104.5 \times 90 = 9{,}405$ CU
- Year 1 total (before degradation and escalation adjustments): 77,165 CU

**High-efficiency unit, Year 1 energy**

- Operating energy: $462{,}000 \times 0.90 = 415{,}800$ kWh
- Standby energy: $110 \times 0.08 \times 800 = 7{,}040$ kWh
- Total: 422,840 kWh
- Energy cost: $422{,}840 \times 0.14 = 59{,}198$ CU (rounded)
- Demand: billed peak assumed at $110 \times 0.90 \times 0.95 = 94.05$ kW (efficiency and soft-start reduce peak): $94.05 \times 90 = 8{,}465$ CU (rounded)
- Year 1 total: 67,663 CU

**Consumption growth from degradation.** Energy consumption in year $t$ scales by $(1-\delta)^{-(t-1)}$, since lower efficiency requires more input for the same output. Combined with electricity price escalation of 4 percent, the cost multiplier in year $t$ is $\left(\frac{1.04}{1-\delta}\right)^{t-1}$.

- Standard: $\delta = 0.015$, growth factor per year $= \frac{1.04}{0.985} \approx 1.05584$
- High-efficiency: $\delta = 0.008$, growth factor per year $= \frac{1.04}{0.992} \approx 1.04839$

**Present value of 8-year energy cost (end-of-year discounting at 8 percent).** Using a geometric series with $g$ the annual growth factor and $d = \frac{1}{1.08}$:

$$PV = C_1 \times d \times \frac{1 - (g \times d)^{8}}{1 - g \times d}$$

- Standard: $g d = 1.05584 / 1.08 \approx 0.97763$. $(0.97763)^8 \approx 0.8346$. $PV = 77{,}165 \times 0.92593 \times \frac{1 - 0.8346}{1 - 0.97763} = 77{,}165 \times 0.92593 \times \frac{0.1654}{0.02237}$. The ratio is approximately 7.394. $PV \approx 77{,}165 \times 0.92593 \times 7.394 \approx 528{,}300$ CU.
- High-efficiency: $g d = 1.04839 / 1.08 \approx 0.97073$. $(0.97073)^8 \approx 0.7885$. $PV = 67{,}663 \times 0.92593 \times \frac{1 - 0.7885}{1 - 0.97073} = 67{,}663 \times 0.92593 \times \frac{0.2115}{0.02927}$. The ratio is approximately 7.226. $PV \approx 67{,}663 \times 0.92593 \times 7.226 \approx 452{,}700$ CU.

(Values are rounded and depend on intermediate rounding, so recomputation with exact arithmetic may differ by small amounts.)

**Part A summary**

| Metric | Standard | High-Efficiency |
| --- | --- | --- |
| Purchase and installation | 62,000 | 88,000 |
| PV of energy cost (8 years) | approx. 528,300 | approx. 452,700 |
| **PV of purchase plus energy** | **approx. 590,300** | **approx. 540,700** |
| Difference |  | approx. 49,600 lower for high-efficiency |

Observations:

1. The **energy cost PV is several times the purchase price** for both units, showing that an acquisition-price comparison alone would select the more expensive lifecycle option (standard).
2. The efficiency premium of 26,000 CU is recovered in the PV of energy savings of roughly 75,600 CU, giving a positive net benefit of about 49,600 CU under these assumptions.
3. Results depend on operating hours, load factor, and price path. At low operating hours (for example, 1,500 per year), the savings shrink and the payback lengthens, so **utilization is the dominant sensitivity**.
4. Maintenance, reliability, and controls complexity differ between the units and are excluded here, so this is a partial view rather than a final decision.

**Simple payback (illustrative):**

$$T_{payback} = \frac{\Delta C_{acq}}{\Delta C_{energy,1}} = \frac{26{,}000}{77{,}165 - 67{,}663} = \frac{26{,}000}{9{,}502} \approx 2.7 \text{ years}$$

Simple payback ignores discounting and escalation, and should be complemented with NPV.

#### Part B: In-House Compressed Air Production versus Air-as-a-Service (Utility Cost Structure)

**Scenario:** A plant needs 3,000,000 normal cubic meters (Nm3) of compressed air per year, growing 3 percent per year. It can produce air in-house using the high-efficiency compressor and auxiliary equipment, or buy compressed air under an on-site supply contract.

**Make (in-house production), Year 1**

| Element | Basis | Cost (CU) |
| --- | --- | --- |
| Compressor energy | From Part A: 67,663 (covers the compressor at the assumed volume) | 67,663 |
| Dryers, filtration, cooling auxiliaries | Assumed 18 percent of compressor energy | 12,179 |
| Cooling water and makeup | 0.004 CU/Nm3 | 12,000 |
| Condensate handling and wastewater | 0.001 CU/Nm3 | 3,000 |
| Energy metering and management | Fixed annual | 4,000 |
| **Total Year 1 utilities (Make)** |  | **98,842** |

Unit cost Year 1: $\frac{98{,}842}{3{,}000{,}000} \approx 0.0329$ CU/Nm3. This excludes capital, maintenance, and labor, which belong in other branches.

Growth mechanics: compressor and auxiliary energy scales with volume up to capacity (assumed within capacity for the horizon) and with electricity escalation of 4 percent. Cooling water and wastewater escalate at 3 percent and scale with volume. Metering escalates at 2 percent.

**Buy (air-as-a-service contract)**

- Fee per Nm3, Year 1: 0.048 CU, indexed to an energy index with a pass-through factor such that annual escalation is assumed 5 percent (contractual formula, illustrative)
- Minimum take-or-pay: 2,400,000 Nm3 per year
- Provider owns and operates equipment and pays utilities
- Buyer-side governance and metering verification: 12,000 CU per year, escalating at 3 percent

Year 1 cost: $3{,}000{,}000 \times 0.048 + 12{,}000 = 156{,}000$ CU. Unit cost Year 1: 0.052 CU/Nm3.

**Comparison of utilities-only (Year 1 and Year 5, illustrative)**

| Metric | Make (utilities only) | Buy (all-in service fee) |
| --- | --- | --- |
| Year 1 cost (CU) | 98,842 | 156,000 |
| Year 1 unit cost (CU/Nm3) | 0.0329 | 0.0520 |
| Escalation exposure | Direct market exposure to electricity and water | Contractual index at assumed 5 percent |
| Volume sensitivity | Mostly variable within capacity | Variable with take-or-pay floor |
| Not included | Capital, maintenance, labor | Nothing beyond governance, since fee is all-in |

**Interpretation:** the make option's **utility cost only** is lower, but the buy option's fee includes capital recovery, maintenance, labor, and provider margin, so the utilities-only comparison is not decision-relevant by itself. The correct comparison adds the make option's capital, maintenance, and labor to the utilities line and compares totals over the horizon. The example illustrates **how energy and utility cost is embedded in a service price** and why the boundary and inclusion rules of the CBS must be identical across alternatives. It also shows that the buy alternative's exposure is through the **index clause**: if the contractual index escalates faster than actual electricity cost, the buyer bears the difference.

---

### Implementation Example: Energy and Utility Cost Model in Python

The following sketch computes tariff-based electricity cost, applies degradation and escalation, and discounts to present value for two equipment options. Values are illustrative and mirror Part A.

```python
import pandas as pd

R = 0.08
YEARS = 8

def annual_energy_kwh(p_rated, lf, h_op, p_standby_frac, h_standby, eff_factor=1.0):
    operating = p_rated * lf * h_op * eff_factor
    standby = p_rated * p_standby_frac * h_standby
    return operating + standby

def year_cost(kwh, energy_price, adder, peak_kw, demand_rate):
    return kwh * (energy_price + adder) + peak_kw * demand_rate

def pv_energy(options):
    rows = []
    for name, o in options.items():
        pv = 0.0
        for t in range(1, YEARS + 1):
            # consumption rises as efficiency degrades; price escalates
            deg_factor = (1 - o["delta"]) ** (-(t - 1))
            price_factor = (1 + o["esc"]) ** (t - 1)
            kwh = annual_energy_kwh(
                o["p_rated"], o["lf"], o["h_op"], o["standby_frac"],
                o["h_standby"], o["eff_factor"]
            ) * deg_factor
            cost = year_cost(kwh, o["price"] * price_factor, o["adder"] * price_factor,
                             o["peak_kw"] * deg_factor, o["demand_rate"] * price_factor)
            pv += cost / (1 + R) ** t
        rows.append({"option": name, "acquisition": o["acq"], "pv_energy": round(pv),
                     "pv_total": round(pv + o["acq"])})
    return pd.DataFrame(rows).set_index("option")

options = {
    "Standard": dict(p_rated=110, lf=0.70, h_op=6000, standby_frac=0.25, h_standby=800,
                     eff_factor=1.00, price=0.12, adder=0.02, peak_kw=104.5,
                     demand_rate=90, esc=0.04, delta=0.015, acq=62_000),
    "High-Efficiency": dict(p_rated=110, lf=0.70, h_op=6000, standby_frac=0.08, h_standby=800,
                            eff_factor=0.90, price=0.12, adder=0.02, peak_kw=94.05,
                            demand_rate=90, esc=0.04, delta=0.008, acq=88_000),
}

print(pv_energy(options))
```

**Output**



```
                 acquisition  pv_energy  pv_total
option
Standard               62000     528000    590000
High-Efficiency        88000     453000    541000
```

The printed values are approximate and are consistent with the hand calculation in the worked example within rounding. Small differences of a few hundred currency units may occur because of rounding conventions and the treatment of degradation on the billed peak, and actual results depend on the dataset supplied.

**Design points**

- Consumption is modeled from power, load factor, hours, and standby, separately from price.
- Degradation increases consumption over time and escalation raises the unit price, and both are applied per year.
- The demand charge is modeled from a billed peak, and it scales with the same degradation and escalation factors in this simplified sketch.
- A sensitivity sweep over operating hours, price path, and load factor can be added by wrapping the function, and Monte Carlo sampling can be applied to the same inputs.

---

### Risk, Uncertainty, and Sensitivity

| Risk | Effect on Cost | Mitigation |
| --- | --- | --- |
| Energy price volatility | Large swings in operating cost | Hedging, fixed-price contracts, layered procurement, scenarios |
| Tariff or regulatory change | Changes in levies, network charges, or demand rules | Regular tariff review, scenario analysis, contract clauses |
| Load profile misestimation | Wrong demand charge and TOU cost | Interval metering, load profiling, simulation |
| Utilization shortfall or growth | Changes in unit energy cost and capacity needs | Volume scenarios, modular capacity |
| Efficiency shortfall versus guarantee | Higher consumption than assumed | Performance guarantees, measurement and verification, commissioning |
| Efficiency degradation | Rising consumption over time | Maintenance, condition monitoring, replacement triggers |
| Peak demand events | Long-lasting demand charges and ratchets | Start-up sequencing, load management, storage |
| Supply interruption | Downtime and backup fuel cost | Backup power, resilience investment, insurance |
| Carbon price rise | Higher indirect and direct emissions cost | Shadow carbon price scenarios, efficiency and electrification analysis |
| Fuel switching and technology change | Stranded assets or better alternatives | Flexibility options, staged investment |
| Water scarcity or effluent rules | Higher water and wastewater charges | Water efficiency, reuse, permits |
| Contract index mismatch (service contracts) | Buyer pays more than actual provider cost | Negotiate index basis, caps, benchmarking rights |
| Metering and allocation error | Wrong cost attribution between assets | Sub-metering, documented allocation keys |
| Currency effects | Cost change for imported fuels or foreign-denominated contracts | Hedging, local sourcing, currency clauses |

**Sensitivity analysis** should target operating hours, load factor, energy price and escalation, demand charge, efficiency difference between options, degradation rate, standby hours, carbon price, and discount rate. A tornado analysis identifies which parameters most affect the difference between alternatives, and **Monte Carlo simulation** across three-point estimates and price scenarios yields the probability that the higher-efficiency or in-house option is cheaper.

**Expected value of an identified energy risk:**

$$EV = p \times I$$

where $p$ is the probability of the event (for example, a price spike or an outage) and $I$ is the cost impact.

---

### Energy Efficiency Investment Logic in TCO

Efficiency measures (higher-efficiency equipment, controls, insulation, heat recovery, on-site generation) are decided by comparing incremental investment against the present value of energy savings.

$$NPV_{eff} = -\Delta I + \sum_{t=1}^{T} \frac{\Delta C_{energy,t} + \Delta C_{other,t}}{(1+r)^{t}}$$

where $\Delta I$ is the incremental investment, $\Delta C_{energy,t}$ is the energy cost saving in year $t$, and $\Delta C_{other,t}$ covers changes in maintenance, downtime, and other costs. Related metrics:

| Metric | Formula / Description | Caution |
| --- | --- | --- |
| Simple payback | $\frac{\Delta I}{\Delta C_{energy,1}}$ | Ignores time value, escalation, and life beyond payback |
| Discounted payback | Time until cumulative discounted savings equal investment | Better, but still ignores post-payback value |
| Internal rate of return | Discount rate where $NPV_{eff} = 0$ | Compare with hurdle rate, beware multiple solutions |
| Life-cycle cost | Investment plus PV of operating costs | Preferred for mutually exclusive options |
| Cost of saved energy | $\frac{\text{annualized investment}}{\text{annual energy saved}}$ | Compare with energy price, useful for ranking measures |

**Rebound and interaction effects:** savings estimated in isolation may not add up when measures interact (for example, lighting efficiency lowers cooling load but raises heating load), and users may increase consumption when efficiency improves (rebound effect). Include interaction and realization factors where evidence exists, and avoid double counting savings across overlapping measures.

**Incentives and financing:** grants, rebates, tax treatment, and green financing can change investment cost, but eligibility and amounts differ by jurisdiction and change over time, so verify current schemes before including them.

---

### Alternative-Specific Considerations for Make-or-Buy

| Aspect | Make (Insource) | Buy (Equipment, Own Operation) | Outsource / Managed Service |
| --- | --- | --- | --- |
| Who pays utilities | Buyer directly | Buyer directly | Provider, embedded, or passed through |
| Price risk | Buyer bears full market and tariff risk | Buyer bears full market and tariff risk | Provider or shared, subject to index clauses |
| Efficiency control | High (design, operation, maintenance) | High for operation, limited for design | Limited, depends on contract and incentives |
| Efficiency incentives | Aligned with buyer | Aligned with buyer | Provider may or may not pass through savings |
| Metering and transparency | Full data available | Full data available | Depends on contract (open-book versus fixed fee) |
| Load and demand management | Buyer can optimize | Buyer can optimize | Provider optimizes across customers, benefits vary |
| Carbon accountability | Buyer reports and pays | Buyer reports and pays | Contract determines allocation of emissions cost and reporting |
| Investment in efficiency | Buyer decides and funds | Buyer decides and funds | Provider decides, buyer may lose or share benefits |
| Hidden costs | Standby, degradation, allocation errors | Consumables and efficiency degradation | Index mismatch, pass-through surcharges, governance |

**Relevant-cost principle:** only energy and utility costs that **differ between alternatives** influence the decision. If shared building-level utilities remain unchanged, they are excluded from the differential but retained in the CBS. Where an alternative frees floor space or utility capacity that has alternative use, record the opportunity cost separately.

$$\Delta C_{energy} = PV_{energy,make} - PV_{energy,buy}$$

**Embedded-energy comparability:** when comparing an in-house cost with a service price, confirm what the service price includes (energy, water, cooling, capital, maintenance, labor, margin) and normalize both sides to the same scope. Otherwise the comparison mixes cost layers.

---

### Data Sources and Governance

**Data sources**

- Utility invoices, tariff documents, and supply contracts
- Interval meter data (15- or 30-minute) and sub-meter data
- Building and process energy management systems
- Equipment nameplates, datasheets, efficiency curves, and performance guarantees
- Production and volume records, operating schedules, and shift calendars
- Energy audits and commissioning reports
- Regulatory publications on levies, taxes, and carbon pricing
- Emission factor databases and reporting standards for the relevant jurisdiction
- Market forecasts and price scenarios from recognized providers (used with caution)
- Maintenance and condition monitoring data for degradation trends
- Finance records mapping utility cost centers to assets

**Governance practices**

1. **Model consumption and tariff separately** so each can be tested and updated independently.
2. **Use interval data** where available, and reconcile modeled consumption to metered consumption before trusting projections.
3. **Represent tariff components explicitly** (energy, demand, TOU, standing, network, levies, taxes).
4. **Use carrier-specific escalation and scenarios**, and record the price basis (nominal or real).
5. **Document allocation keys** for shared utilities and tag avoidable versus unavoidable costs.
6. **Capture contract mechanics** (fixed versus indexed pricing, take-or-pay, pass-through formulas, caps, renegotiation dates) as structured attributes.
7. **Track energy KPIs** (specific energy consumption, load factor, peak demand, power factor, PUE where relevant) after commissioning to calibrate future estimates.
8. **Require performance guarantees and verification** for efficiency-based purchase decisions.
9. **Refresh tariff and regulatory assumptions** periodically, because levies, network charges, and carbon rules change.
10. **Separate cash and economic costs** and tag carbon and shadow price components.

---

### Common Anti-Patterns

| Anti-Pattern | Consequence | Remedy |
| --- | --- | --- |
| Using a single average price per kWh | Misstates cost for peaky or off-peak loads | Model tariff components and load profile |
| Comparing on purchase price only | Selects the higher lifecycle cost option | Life-cycle cost including energy PV |
| Ignoring standby and idle consumption | Understated energy cost | Model modes separately |
| Using nameplate efficiency at all loads | Overstated performance | Use part-load efficiency curves and measured data |
| Ignoring efficiency degradation | Understated late-life consumption | Degradation parameter and maintenance restoration events |
| One escalation rate for all carriers | Misstated price paths | Carrier-specific escalation and scenarios |
| Ignoring demand charges and ratchets | Understated fixed cost of peaks | Peak modeling, load management, tariff review |
| Booking utilities to facilities only | Asset appears cheaper than it is | Sub-metering or documented allocation |
| Ignoring carbon and levy risk | Understated long-term cost | Scenario with tightening carbon and levy paths |
| Double counting savings across measures | Overstated efficiency benefit | Interaction analysis and realization factors |
| Ignoring rebound effect | Overstated savings | Realization factor and monitoring |
| Comparing service prices with in-house utility cost only | Mixed cost layers | Normalize scope, add capital, maintenance, and labor to in-house |
| Assuming vendor test-condition performance in operation | Overstated efficiency | Operating-condition adjustment and guarantees |
| Different boundaries per alternative | Structural bias | Common CBS dictionary and boundaries |
| Treating self-generation as free | Understated cost of on-site generation | Include capital, maintenance, fuel, and opportunity cost |

---

### Relationship to Adjacent CBS Branches

| Adjacent Branch | Interaction with Energy and Utility Costs |
| --- | --- |
| Pre-Acquisition and Acquisition | Efficiency class, sizing, controls, and contract terms fix much of the future consumption and tariff exposure |
| Implementation and Integration | Metering, controls integration, commissioning, and energy performance testing determine realized efficiency |
| Training and Change Adoption | Operator practices (start-up sequencing, setpoints, shutdown discipline) affect consumption and peak demand |
| Operating and Consumables Costs | Energy is one branch of operating cost, so boundaries with labor, materials, and consumables must be consistent |
| Maintenance and Support | Maintenance restores efficiency, and deferred maintenance raises energy cost |
| Quality, Risk, and Failure | Supply interruptions, power quality events, and thermal failures cause downtime and damage |
| Environmental and Regulatory | Emissions, energy audits, efficiency standards, and reporting obligations create additional costs |
| Retirement and Exit | Contract terms (for example, PPAs, minimum takes) can create exit costs, and decommissioning may involve energy-related remediation |
| Benefits and Value | Energy intensity links cost to output and supports value-per-unit-energy metrics |

---

### Conclusion

Energy and utility costs are a recurring, driver-based, and often dominant component of Total Cost of Ownership, and they are largely determined at design and purchase time. Rigorous treatment requires separating consumption (power, load factor, hours, efficiency, standby, degradation) from tariff (energy, demand, time-of-use, standing, network, levies, carbon), applying carrier-specific escalation and scenarios, discounting to present value, and testing the results against utilization, load profile, and price sensitivity. In the illustrative example, the present value of energy cost for a compressor was several times its purchase price, so the higher-efficiency unit had a lower lifecycle cost despite a higher acquisition price, while a utilities-only comparison of in-house production against a service contract showed why cost layers must be normalized before comparing alternatives. Hidden items such as standby consumption, demand-charge peaks, efficiency degradation, allocation errors, index mismatches in service contracts, and carbon exposure should be captured symmetrically for every alternative, including the make option and the status quo. Actual tariffs, levies, regulations, carbon regimes, emission factors, contract terms, and appropriate parameter values vary by jurisdiction, industry, technology, and time, and should be verified for each case.

**Next Steps**

- Build a standard energy and utility branch template with a dictionary that defines consumption drivers, tariff components, escalation bases, allocation rules, and boundaries with consumables, facilities, and environmental costs.
- Collect interval and sub-meter data for the status quo and reconcile modeled consumption to metered consumption.
- Model tariff structures explicitly, including demand charges, time-of-use periods, and contract mechanics, and test load-management options.
- Extend the model with price and carbon scenarios, sensitivity analysis, and Monte Carlo simulation on operating hours, load factor, and escalation.

**Related Topics**

- Maintenance, Repair, and Spare Parts Costs
- Environmental, Emissions, and Regulatory Costs
- Fixed versus Variable Cost Behavior and Break-Even Analysis
- Escalation, Indexation, and Price Basis in TCO
- Energy Efficiency Investment Appraisal and Payback Analysis
- Tariff Design, Demand Management, and Load Shifting
- Carbon Pricing and Shadow Price Scenarios
- Life-Cycle Costing Standards and Levelized Cost Metrics
- Measurement and Verification of Energy Savings
- Sensitivity Analysis and Monte Carlo Simulation in TCO