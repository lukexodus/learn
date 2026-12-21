## Renewable Energy Technologies and Storage


### Overview

**Renewable energy technologies** convert naturally replenishing energy flows (sunlight, wind, flowing water, geothermal heat, biomass, ocean motion) into usable electricity or heat. **Energy storage** shifts energy in time, from periods of surplus to periods of scarcity. Together they are the main route to lowering **grid carbon intensity**, the mass of greenhouse gases emitted per unit of electricity (gCO₂e/kWh). Digital services run on electricity, so the technologies behind that electricity largely determine the operational footprint of digital infrastructure.

This reference covers:

1. Core metrics (capacity, capacity factor, LCOE, lifecycle emissions)
2. Solar, wind, hydro, geothermal, bioenergy, and marine technologies
3. Variability and system integration
4. Storage technologies, metrics, sizing, and carbon accounting
5. Materials, end-of-life, and embodied emissions
6. Relevance to digital infrastructure
7. Code examples, limitations, and pitfalls

---

### Part 1: Core Metrics

#### 1.1 Capacity, Energy, and Capacity Factor

- **Rated (nameplate) capacity** $P_{rated}$: maximum output under reference conditions (kW, MW).
- **Energy** $E$: power integrated over time (kWh, MWh).
- **Capacity factor (CF):** the ratio of actual energy produced to the energy that would be produced at rated power continuously.

$$CF = \frac{E_{actual}}{P_{rated} \times 8760}$$

**Example**

A 100 MW wind farm produces 300,000 MWh in a year:

$$CF = \frac{300{,}000}{100 \times 8760} = 0.342 \approx 34.2\%$$

**Key Points**

- Capacity factor reflects resource quality, technology, and curtailment, not plant "efficiency".
- A low capacity factor does not make a technology uneconomic. It means more nameplate capacity is needed per unit of annual energy.

Typical capacity factor ranges (approximate; they vary widely by site, technology vintage, and year):

| Technology | Approx. Capacity Factor |
| --- | --- |
| Solar PV (fixed tilt) | 10–25% |
| Solar PV (single-axis tracking) | 20–35% |
| Onshore wind | 25–45% |
| Offshore wind | 40–60% |
| Run-of-river hydro | 30–60% |
| Reservoir hydro | 30–60% (dispatch dependent) |
| Geothermal | 70–90% |
| Biomass/biogas | 50–85% |
| Concentrated solar power with thermal storage | 30–60% |

#### 1.2 Levelized Cost of Energy (LCOE)

LCOE is the discounted lifetime cost divided by discounted lifetime energy:

$$LCOE = \frac{\sum_{t=0}^{N} \dfrac{I_t + M_t + F_t}{(1+r)^t}}{\sum_{t=1}^{N} \dfrac{E_t}{(1+r)^t}}$$

where $I_t$ is investment, $M_t$ is operations and maintenance, $F_t$ is fuel, $E_t$ is energy produced, $r$ is the discount rate, and $N$ is the lifetime. For a constant-cost approximation, use the capital recovery factor:

$$CRF = \frac{r(1+r)^N}{(1+r)^N - 1}$$



$$LCOE \approx \frac{I \cdot CRF + M_{fixed}}{8760 \cdot CF}$$

**Example**

Capital cost 1,000 USD/kW, fixed O&M 15 USD/kW-yr, $r = 7\%$, $N = 25$ years, $CF = 25\%$:

- $CRF = \dfrac{0.07 \times 1.07^{25}}{1.07^{25} - 1} = 0.0858$
- Annual capital charge: $1000 \times 0.0858 = 85.8$ USD/kW-yr
- Annual cost: $85.8 + 15 = 100.8$ USD/kW-yr
- Annual energy: $8760 \times 0.25 = 2190$ kWh/kW-yr
- $LCOE = 100.8 / 2190 \approx 0.046$ USD/kWh (about 46 USD/MWh)

**Key Points**

- LCOE ignores when energy is delivered, so it does not capture system value (a kWh at the evening peak is worth more than a kWh at midday surplus).
- Results are highly sensitive to the discount rate, and capital-intensive renewables are especially so.
- Published LCOE values change quickly with equipment prices, interest rates, and policy [Unverified: treat any specific published figure as dated].

#### 1.3 Lifecycle Emissions

Lifecycle emissions include manufacturing, transport, construction, operation, and decommissioning. Approximate medians from the IPCC Fifth Assessment Report (Working Group III, Annex III) are below. Later literature has revised several values, mostly downward.

| Technology | Approx. Lifecycle (gCO₂e/kWh) |
| --- | --- |
| Solar PV (utility-scale) | ~48 |
| Solar PV (rooftop) | ~41 |
| Geothermal | ~38 |
| Concentrated solar power | ~27 |
| Hydropower | ~24 |
| Wind (offshore) | ~12 |
| Wind (onshore) | ~11 |
| Biomass (dedicated) | ~230 |
| Coal (reference) | ~820 |
| Gas combined cycle (reference) | ~490 |

**Key Points**

- Renewable lifecycle emissions are dominated by manufacturing, so the grid used for manufacturing affects the result.
- Biomass accounting is contested because it depends on feedstock, land-use change, and carbon-payback assumptions [Unverified: values vary widely by study].
- Reservoir hydropower can emit methane from decaying organic matter, and magnitudes vary strongly by site and climate.

**Energy payback time (EPBT)** is the time a system takes to generate the energy used to build it:

$$EPBT = \frac{E_{embodied}}{E_{annual,output} - E_{annual,O\&M}}$$

Modern PV and wind systems typically repay their embodied energy in months to a few years, depending on technology and location [Unverified: figures vary by study and system boundary].

---

### Part 2: Solar Energy

#### 2.1 Photovoltaics (PV)

A PV cell is a semiconductor junction. Photons with energy above the semiconductor band gap excite electron–hole pairs, and the junction's built-in field separates the charges, driving current through an external circuit.

First-order output:

$$P = \eta \cdot A \cdot G$$

where $\eta$ is module efficiency, $A$ is area (m²), and $G$ is irradiance (W/m²). Standard Test Conditions (STC) are 1000 W/m², 25 °C cell temperature, and air mass 1.5.

**Efficiency limits and technologies**

| Technology | Notes |
| --- | --- |
| Monocrystalline silicon (PERC, TOPCon, heterojunction, back-contact) | Dominant commercial technology; commercial module efficiencies are commonly around 20–24% (approximate) |
| Multicrystalline silicon | Largely displaced by monocrystalline |
| Thin-film (CdTe, CIGS) | Lower material use; CdTe has a significant commercial share |
| Perovskite and perovskite–silicon tandem | Laboratory efficiencies exceed single-junction silicon; long-term stability and scale-up are active areas [Unverified: records and commercial readiness change frequently] |

The **Shockley–Queisser limit** for a single-junction cell is roughly 33–34% under standard solar spectrum. Multi-junction and tandem designs can exceed it.

#### 2.2 Temperature and Degradation

Cell power drops as temperature rises:

$$P = P_{STC}\left[1 + \gamma\,(T_c - 25)\right]$$

where $\gamma$ is the power temperature coefficient (for crystalline silicon commonly about $-0.3$ to $-0.4\,\%/^\circ C$).

**Example**

At $T_c = 55\,^\circ C$ with $\gamma = -0.0035/^\circ C$:

$$P = P_{STC}\left[1 - 0.0035 \times 30\right] = 0.895\,P_{STC}$$

That is a 10.5% reduction.

Annual degradation compounds. With degradation rate $d = 0.5\%$/yr, the remaining output after 25 years is:

$$0.995^{25} \approx 0.882$$

or about 88% of initial output [Unverified: actual rates depend on module technology and climate].

#### 2.3 System-Level Yield

$$E_{year} = P_{peak} \times \frac{H_{tilt}}{G_{STC}} \times PR$$

where $H_{tilt}$ is annual in-plane irradiation (kWh/m²/yr), $G_{STC} = 1$ kW/m², and $PR$ is the performance ratio (a lumped factor for temperature, soiling, wiring, inverter, and availability losses).

**Example**

A 1 kWp array with $H_{tilt} = 1600$ kWh/m²/yr and $PR = 0.80$:

$$E_{year} = 1 \times \frac{1600}{1} \times 0.80 = 1280 \text{ kWh}$$



$$CF = \frac{1280}{8760} = 14.6\%$$

**Key Points**

- Inverters convert DC to AC. Modern grid-following inverters synchronize to the existing grid, while grid-forming inverters can establish voltage and frequency themselves.
- Utility-scale arrays often use single-axis trackers to lengthen the productive part of the day.
- Output is near zero at night, so solar-heavy grids see strong midday surpluses and steep evening ramps.

#### 2.4 Concentrated Solar Power (CSP)

CSP focuses direct sunlight (parabolic troughs, linear Fresnel mirrors, power towers) to heat a fluid, which drives a steam turbine. CSP can integrate **thermal energy storage** (commonly molten salt) to produce electricity after sunset. CSP needs high direct normal irradiance, so it is limited to specific regions.

#### 2.5 Solar Thermal (Heat)

Solar water heaters and process-heat collectors convert sunlight directly to heat, displacing fuel or electricity used for hot water and low-temperature industrial processes.

---

### Part 3: Wind Energy

#### 3.1 Power in the Wind

The kinetic power through a rotor swept area $A$ is:

$$P_{wind} = \tfrac{1}{2}\,\rho\,A\,v^3$$

The extractable power is:

$$P = \tfrac{1}{2}\,\rho\,A\,v^3\,C_p$$

where $\rho$ is air density (about 1.225 kg/m³ at sea level, 15 °C), $v$ is wind speed, and $C_p$ is the power coefficient.

The **Betz limit** states that no turbine can capture more than 16/27 of the wind's kinetic power:

$$C_{p,max} = \frac{16}{27} \approx 0.593$$

Modern utility-scale turbines typically achieve $C_p$ values of roughly 0.40–0.50 in their optimal range.

**Example**

Rotor diameter 150 m ($A = \pi \times 75^2 \approx 17{,}671$ m²), $v = 12$ m/s:

- Power in the wind: $0.5 \times 1.225 \times 17{,}671 \times 12^3 \approx 18.70$ MW
- At the Betz limit: $18.70 \times 0.593 \approx 11.08$ MW
- At $C_p = 0.45$: $18.70 \times 0.45 \approx 8.42$ MW

Because power scales with $v^3$, a 10% increase in wind speed yields about a 33% increase in available power.

#### 3.2 Wind Shear and Hub Height

Wind speed generally increases with height. A common engineering approximation is the power law:

$$v_2 = v_1 \left(\frac{h_2}{h_1}\right)^{\alpha}$$

with $\alpha \approx 0.14$ over open terrain (site-dependent).

**Example**

If $v = 6$ m/s at 10 m, then at 100 m: $v = 6 \times 10^{0.14} \approx 8.28$ m/s. Available power rises by roughly $1.38^3 \approx 2.6$ times, which is why modern turbines use tall towers.

#### 3.3 Turbine Operating Regions

| Region | Behavior |
| --- | --- |
| Below cut-in speed | No generation |
| Between cut-in and rated speed | Output rises roughly with $v^3$ |
| Between rated and cut-out speed | Output held at rated power through blade pitch control |
| Above cut-out speed | Turbine shuts down to protect equipment |

**Key Points**

- Onshore and offshore wind differ in capacity factor, cost structure, and grid-connection requirements.
- Offshore wind adds foundations, subsea cables, and marine logistics but typically has stronger and steadier wind.
- Variable-speed turbines with power electronics can provide grid services, including synthetic inertia in some designs.
- Blade recycling (composite materials) is an active industry challenge.

---

### Part 4: Hydropower, Geothermal, Bioenergy, and Marine Energy

#### 4.1 Hydropower

$$P = \eta\,\rho\,g\,Q\,H$$

where $\eta$ is overall efficiency, $\rho \approx 1000$ kg/m³, $g = 9.81$ m/s², $Q$ is flow rate (m³/s), and $H$ is net head (m).

**Example**

$Q = 50$ m³/s, $H = 80$ m, $\eta = 0.90$:

$$P = 0.90 \times 1000 \times 9.81 \times 50 \times 80 \approx 35.3 \text{ MW}$$

| Type | Characteristics |
| --- | --- |
| Run-of-river | Little storage; output follows river flow |
| Reservoir (storage) hydro | Dispatchable; can store seasonal water |
| Pumped storage | Moves water between reservoirs (see Part 6) |

**Key Points**

- Reservoir hydro provides firm, flexible output and large storage but affects ecosystems, sediment flow, and communities.
- Drought can sharply reduce output and raise fossil generation in hydro-dependent systems.
- Reservoir methane emissions are site-specific.

#### 4.2 Geothermal

Geothermal plants use heat from the subsurface. Technologies include dry steam, flash steam, and binary-cycle plants. Enhanced geothermal systems (EGS) aim to create reservoirs in hot dry rock [Unverified: commercial maturity of EGS is still developing]. Geothermal offers high capacity factors and baseload-like output. Siting depends on geology, and some fields release non-condensable gases.

#### 4.3 Bioenergy

Bioenergy converts biomass (wood, crop residues, organic waste, energy crops) to heat, electricity, or fuels, through combustion, anaerobic digestion (biogas), gasification, or biofuel production.

**Key Points**

- Bioenergy is renewable only to the extent that the biomass regrows or is a true residue. Net emissions depend on feedstock source, land-use change, and timing of carbon uptake.
- Biogas from waste can reduce methane emissions that would otherwise occur.
- Competition with food production and biodiversity impacts are recognized constraints.

#### 4.4 Marine Energy

Tidal barrages and tidal stream turbines exploit predictable tidal flows. Wave energy converters and ocean thermal energy conversion (OTEC) are earlier-stage [Unverified: most marine technologies remain small-scale or pre-commercial].

---

### Part 5: Variability and System Integration

#### 5.1 Variable vs. Dispatchable Sources

| Category | Examples | Operational character |
| --- | --- | --- |
| Variable renewable energy (VRE) | Solar PV, wind, run-of-river | Output follows weather and time of day; forecastable with uncertainty |
| Dispatchable renewable | Reservoir hydro, geothermal, biomass, CSP with storage | Output can be scheduled |

#### 5.2 Integration Challenges

| Challenge | Description |
| --- | --- |
| Curtailment | Output reduced because supply exceeds demand or transmission capacity |
| Ramping | Rapid changes in net load (demand minus VRE), notably the evening ramp in solar-rich systems |
| Reduced inertia | Inverter-based sources do not inherently provide rotating mass, so fast frequency response or synthetic inertia is needed |
| Transmission constraints | Best resources are often far from demand centers |
| Forecast error | Weather forecast errors require reserves |
| Seasonal mismatch | Wind and solar output may not follow seasonal demand |

**Net load** is defined as:

$$L_{net}(t) = L(t) - P_{VRE}(t)$$

The **capacity credit** (or effective load carrying capability, ELCC) of a resource is the amount of firm capacity it can reliably replace for system adequacy. It is usually lower than nameplate capacity for variable sources, and it tends to decline as VRE penetration rises in the same region.

#### 5.3 Flexibility Options

1. Energy storage (Part 6)
2. Demand flexibility (shifting or shedding load, including flexible digital workloads)
3. Geographic diversification and transmission expansion
4. Dispatchable low-carbon generation (hydro, geothermal, biomass)
5. Overbuilding VRE capacity combined with accepted curtailment
6. Sector coupling (electrolysis, heat pumps with thermal storage, EV charging)

(svg_diagram) Illustration of storage technologies by typical discharge duration (shape only, approximate ranges):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" role="img" aria-label="Storage technologies by discharge duration (svg_diagram)">
<title>Storage Technologies by Discharge Duration (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Storage Technologies by Discharge Duration (svg_diagram)</text>
<line x1="170" y1="262" x2="700" y2="262" stroke="#111111" stroke-width="1.5" />
<line x1="180" y1="256" x2="180" y2="268" stroke="#111111" />
<line x1="280" y1="256" x2="280" y2="268" stroke="#111111" />
<line x1="400" y1="256" x2="400" y2="268" stroke="#111111" />
<line x1="530" y1="256" x2="530" y2="268" stroke="#111111" />
<line x1="650" y1="256" x2="650" y2="268" stroke="#111111" />
<text x="180" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">seconds</text>
<text x="280" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">minutes</text>
<text x="400" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">hours</text>
<text x="530" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">days</text>
<text x="650" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">weeks to months</text>
<text x="435" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Typical discharge duration (qualitative scale)</text>

<text x="10" y="78" font-family="sans-serif" font-size="11" fill="`#111111`">Flywheels / supercaps</text>

<rect x="180" y="62" width="110" height="22" rx="4" fill="`#e8f1fb`" stroke="`#2b5c99`" />

<text x="10" y="118" font-family="sans-serif" font-size="11" fill="`#111111`">Lithium-ion batteries</text>

<rect x="280" y="102" width="140" height="22" rx="4" fill="`#fdf1dc`" stroke="`#b36b00`" />

<text x="10" y="158" font-family="sans-serif" font-size="11" fill="`#111111`">Flow batt. / thermal</text>

<rect x="360" y="142" width="120" height="22" rx="4" fill="`#e9f7ea`" stroke="`#2f7d32`" />

<text x="10" y="198" font-family="sans-serif" font-size="11" fill="`#111111`">Pumped hydro / CAES</text>

<rect x="400" y="182" width="170" height="22" rx="4" fill="`#f4e8f7`" stroke="`#7b2d8e`" />

<text x="10" y="238" font-family="sans-serif" font-size="11" fill="`#111111`">Hydrogen / e-fuels</text>

<rect x="480" y="222" width="210" height="22" rx="4" fill="`#f2f2f2`" stroke="`#555555`" />

</svg>

---

### Part 6: Energy Storage Technologies

#### 6.1 Storage Metrics

| Metric | Definition |
| --- | --- |
| Power rating $P$ | Maximum charge or discharge rate (kW, MW) |
| Energy capacity $E$ | Stored energy (kWh, MWh) |
| Duration | $E/P$ (hours) |
| C-rate | $P/E$ (per hour); duration $= 1/\text{C-rate}$ |
| Round-trip efficiency (RTE) | $\eta_{RT} = E_{out}/E_{in}$ |
| Depth of discharge (DoD) | Fraction of nominal capacity actually used |
| State of charge (SoC) | Current stored energy as a fraction of capacity |
| Cycle life | Number of charge–discharge cycles before capacity falls to a defined threshold (often 80%) |
| Calendar life | Lifetime regardless of cycling |
| Self-discharge / standby loss | Energy lost while idle |
| Response time | Time to reach full power |

**Example**

A battery system rated 100 MW / 400 MWh has a duration of 4 hours and a C-rate of 0.25 per hour. If charging draws 100 MWh from the grid and discharging delivers 85 MWh, then $\eta_{RT} = 85\%$.

#### 6.2 Technology Comparison

Values are approximate, vary by design, and shift as technology develops [Unverified: treat as orientation, not specification].

| Technology | Typical RTE | Typical Duration | Typical Life | Notes |
| --- | --- | --- | --- | --- |
| Pumped hydro storage | ~70–85% | 6–20+ h | 40–80 years | Largest share of installed grid storage energy capacity worldwide; needs suitable topography |
| Lithium iron phosphate (LFP) battery | ~85–95% (cell/DC) | 1–4 h typical | ~10–20 years; thousands of cycles | No cobalt or nickel; widely used for stationary storage |
| Lithium nickel-manganese-cobalt (NMC) battery | ~85–95% | 1–4 h | ~8–15 years | Higher energy density, common in EVs |
| Sodium-ion battery | ~80–90% | 1–4 h | Developing | Avoids lithium; commercial scale is early [Unverified] |
| Vanadium redox flow battery | ~65–80% | 4–12 h | 15–25+ years | Energy and power scaled independently; lower energy density |
| Lead-acid battery | ~70–85% | 1–8 h | Short cycle life | Mature and highly recyclable; common in UPS |
| Compressed air (diabatic) | ~40–55% | 6–24 h | 30–40 years | Needs caverns; uses fuel for reheating |
| Compressed air (adiabatic) | ~60–70% (design target) | 6–24 h | Developing | Stores compression heat [Unverified: few commercial plants] |
| Thermal (molten salt, sensible heat) | Varies by use | 4–15 h | 25–30 years | Strongest fit with CSP or industrial heat |
| Hydrogen (power-to-power) | ~30–45% | Days to seasons | Varies | Electrolyzer, storage, and fuel cell or turbine |
| Flywheel | ~85–95% | Seconds–minutes | 20+ years | High power, short duration |
| Supercapacitor | ~90–98% | Seconds | Very long cycle life | Power quality and smoothing |

#### 6.3 Battery Fundamentals

A battery cell stores energy electrochemically. Ions shuttle between electrodes through an electrolyte during charge and discharge. Key practical considerations are:

- **Chemistry:** LFP trades some energy density for safety, cycle life, and material availability. NMC offers higher energy density.
- **Battery management system (BMS):** Monitors voltage, current, and temperature, balances cells, and protects against abuse.
- **Thermal management:** Performance and degradation depend on temperature. Poor thermal control can contribute to thermal runaway in lithium-ion systems.
- **Degradation:** Capacity fade and resistance growth from cycling and aging. High temperature, high SoC, and deep cycling typically accelerate degradation [behavior varies by chemistry and design].
- **Power electronics:** A power conversion system (PCS) connects DC batteries to the AC grid, and its efficiency contributes to overall RTE.

#### 6.4 Pumped Hydro Energy Content

$$E = \eta_{gen}\,\rho\,g\,V\,H$$

**Example**

Upper reservoir volume $V = 1{,}000{,}000$ m³, head $H = 300$ m:

- Gross potential energy: $1000 \times 9.81 \times 10^6 \times 300 = 2.943 \times 10^{12}$ J
- In MWh: $2.943\times 10^{12} / 3.6\times 10^{9} \approx 817.5$ MWh
- With $\eta_{gen} = 0.90$: about 735.8 MWh deliverable

#### 6.5 Hydrogen Round-Trip Efficiency

The overall efficiency is the product of stages:

$$\eta_{RT} = \eta_{electrolyzer} \times \eta_{storage} \times \eta_{reconversion}$$

**Example**

$\eta_{electrolyzer} = 0.70$, $\eta_{storage} = 0.95$, $\eta_{fuel\ cell} = 0.55$:

$$\eta_{RT} = 0.70 \times 0.95 \times 0.55 \approx 0.366$$

So only about 37% of input electricity returns as electricity. Hydrogen storage is typically justified by its long-duration and multi-sector capabilities, not by efficiency.

#### 6.6 Sizing a Battery for an Evening Load

**Example**

A site must supply 10 MW for 4 hours from storage. Usable DoD is 90% and discharge-side efficiency is 94%.

$$E_{nameplate} = \frac{10 \times 4}{0.90 \times 0.94} = \frac{40}{0.846} \approx 47.3 \text{ MWh}$$

If the system must still meet the requirement when capacity has faded to 80% of initial:

$$E_{initial} = \frac{47.3}{0.80} \approx 59.1 \text{ MWh}$$

#### 6.7 Services Storage Provides

| Service | Timescale |
| --- | --- |
| Frequency regulation and fast frequency response | Seconds to minutes |
| Energy arbitrage (shifting from low-price to high-price hours) | Hours |
| Renewable firming and curtailment reduction | Hours |
| Capacity / resource adequacy | Hours to days |
| Transmission and distribution deferral | Seasonal peaks |
| Backup power and microgrid resilience | Minutes to days |
| Black start | Event-based |

#### 6.8 Carbon Accounting for Storage

Storage does not generate energy, and it loses some. Its emissions effect depends on when it charges and when it discharges. If charging occurs at intensity $CI_c$ and RTE is $\eta_{RT}$, the emissions attributable to each kWh discharged are:

$$CI_{discharged} = \frac{CI_c}{\eta_{RT}}$$

**Example**

Charging at 100 gCO₂e/kWh with $\eta_{RT} = 0.85$:

$$CI_{discharged} = \frac{100}{0.85} \approx 117.6 \text{ gCO}_2\text{e/kWh}$$

If this discharge displaces generation at 450 gCO₂e/kWh, net savings are about $450 - 117.6 = 332.4$ gCO₂e per kWh discharged.

**Key Points**

- Storage can increase emissions if it charges from high-carbon power and discharges when the grid is already clean. Its value depends on the charge/discharge pattern and on the grid's marginal generators.
- Average and marginal intensity can lead to different conclusions about avoided emissions [Inference: marginal signals are generally better for operational decisions about storage dispatch].

#### 6.9 Levelized Cost of Storage (LCOS)

$$LCOS = \frac{I \cdot CRF + M_{fixed} + C_{charging}}{E_{discharged,annual}}$$

where $C_{charging}$ is the annual cost of electricity bought for charging and $E_{discharged,annual}$ is the annual energy delivered. LCOS depends strongly on cycles per year, RTE, degradation, and charging cost.

---

### Part 7: Materials, Supply Chains, and End-of-Life

| Technology | Key materials | Considerations |
| --- | --- | --- |
| Crystalline silicon PV | Polysilicon, silver, aluminum, glass | Manufacturing is energy-intensive and geographically concentrated; silver demand is a constraint [Unverified: varies with cell design] |
| CdTe / CIGS PV | Cadmium, tellurium, indium, gallium | Tellurium and indium are limited by byproduct supply |
| Wind turbines | Steel, concrete, fiberglass or carbon-fiber composites, copper; neodymium and dysprosium in some permanent-magnet generators | Blade recycling is difficult; rare-earth supply for permanent magnets |
| Lithium-ion batteries | Lithium, nickel, cobalt, manganese, graphite, iron, phosphate | Mining impacts, supply concentration, and recycling infrastructure vary by chemistry |
| Flow batteries | Vanadium (for vanadium systems), electrolytes | Electrolyte can often be reused |
| Pumped hydro, hydro | Concrete, steel | Land and ecosystem impacts |

**Key Points**

- Circularity (reuse, repair, recycling, second-life use of EV batteries in stationary storage) reduces demand for virgin materials and embodied emissions. Second-life performance and economics vary by case.
- Embodied emissions are front-loaded, so the carbon intensity of the manufacturing electricity matters.
- End-of-life handling of PV modules, blades, and batteries needs collection systems and regulatory support to avoid becoming e-waste.

---

### Part 8: Relevance to Digital Infrastructure

| Practice | Description |
| --- | --- |
| Power purchase agreements (PPAs) | Long-term contracts for renewable output; additionality and deliverability determine claim strength |
| 24/7 carbon-free energy matching | Matching hourly consumption with carbon-free supply in the same region, which often requires storage and firm clean power |
| On-site solar and battery | Reduces grid draw and provides backup for facilities |
| UPS and facility batteries as grid resources | Battery fleets can provide frequency response where regulation and operations allow |
| Carbon-aware computing | Shifting flexible workloads to periods of abundant renewable supply |
| Embodied emissions of hardware | Servers, networking equipment, and storage devices carry manufacturing emissions that operational renewables do not remove |
| Edge and remote systems | Solar plus small batteries power sensors, telecom sites, and microgrids |

**Example**

A data center procures annual renewable certificates equal to 100% of its energy use. If hourly consumption is flat but its solar supply produces mostly in daytime hours, the nighttime load is still served by the grid's residual mix. Adding storage or wind contracts increases hourly coverage:

$$CFE\% = \frac{\sum_t \min(Load_t,\; CFE_t)}{\sum_t Load_t} \times 100$$

where $CFE_t$ is the carbon-free energy available to the site in hour $t$.

---

### Part 9: Practical Implementation

#### 9.1 Computing LCOE with Python

**Example**

```python
def crf(rate: float, years: int) -> float:
    """Capital recovery factor."""
    growth = (1 + rate) ** years
    return rate * growth / (growth - 1)

def lcoe_usd_per_mwh(capex_per_kw, fixed_om_per_kw_yr, rate, years, cf):
    annual_cost = capex_per_kw * crf(rate, years) + fixed_om_per_kw_yr
    annual_kwh = 8760 * cf
    return annual_cost / annual_kwh * 1000  # USD/kWh -> USD/MWh

print(round(lcoe_usd_per_mwh(1000, 15, 0.07, 25, 0.25), 2))
```

**Output**

```text
46.03
```

#### 9.2 Wind Power and the Betz Limit

**Example**

```python
import math

def wind_power_mw(diameter_m, v_ms, cp, rho=1.225):
    area = math.pi * (diameter_m / 2) ** 2
    return 0.5 * rho * area * v_ms ** 3 * cp / 1e6

print(round(wind_power_mw(150, 12, 1.0), 2))        # power in the wind
print(round(wind_power_mw(150, 12, 16 / 27), 2))    # Betz limit
print(round(wind_power_mw(150, 12, 0.45), 2))       # realistic Cp
```

**Output**

```text
18.7
11.08
8.42
```

#### 9.3 Battery Dispatch Simulation with Losses

The function below charges from surplus and discharges to cover deficits over one-hour steps. Negative net load means surplus.

**Example**

```python
def dispatch(net_load, cap_mwh, p_max, eta_c, eta_d):
    soc = 0.0
    curtailed = delivered = unserved = charged = 0.0
    for nl in net_load:  # MW for 1-hour steps; negative = surplus
        if nl < 0:
            surplus = -nl
            room = (cap_mwh - soc) / eta_c
            p_in = min(surplus, p_max, room)
            soc += p_in * eta_c
            charged += p_in
            curtailed += surplus - p_in
        else:
            p_out = min(nl, p_max, soc * eta_d)
            soc -= p_out / eta_d
            delivered += p_out
            unserved += nl - p_out
    return curtailed, delivered, unserved, charged

net_load = [-4, -6, -3, 2, 5, 6]
result = dispatch(net_load, cap_mwh=10, p_max=5, eta_c=0.95, eta_d=0.95)
print(tuple(round(x, 3) for x in result))
```

**Output**

```text
(2.474, 9.5, 3.5, 10.526)
```

The tuple is (curtailed MWh, delivered MWh, unserved MWh, charged MWh). The delivered-to-charged ratio is $9.5 / 10.526 \approx 0.9025 = 0.95^2$, matching the combined charge and discharge efficiencies. Real systems add degradation, auxiliary loads, price or carbon signals, and forecast uncertainty.

#### 9.4 Technology Selection Flow

```mermaid
flowchart TD
    A["Define load profile and carbon goal"] --> B["Assess local resources: solar, wind, hydro, geothermal"]
    B --> C["Select generation mix by resource quality and land constraints"]
    C --> D{"Is there a mismatch between supply and demand?"}
    D -- "No" --> H["Operate with forecasting and grid services"]
    D -- "Yes" --> E{"Mismatch duration"}
    E -- "Seconds to minutes" --> F1["Flywheel, supercapacitor, fast battery response"]
    E -- "Hours" --> F2["Lithium-ion, flow battery, thermal storage, demand shifting"]
    E -- "Days to seasons" --> F3["Pumped hydro, hydrogen, firm clean generation, transmission"]
    F1 --> H
    F2 --> H
    F3 --> H
    H --> I["Measure hourly carbon-free energy share and embodied emissions"]
```

---

### Part 10: Limitations and Common Pitfalls

1. **Comparing nameplate capacity across technologies:** 1 GW of solar and 1 GW of geothermal deliver very different annual energy.
2. **Using LCOE alone:** It omits timing, firming, and integration costs.
3. **Ignoring round-trip losses:** Storage consumes more energy than it returns, which matters for carbon accounting.
4. **Assuming storage always reduces emissions:** The effect depends on the charging and displaced generation intensity.
5. **Treating nameplate storage capacity as usable capacity:** DoD, degradation, and conversion losses reduce deliverable energy.
6. **Mixing lifecycle and direct emission factors:** Results become inconsistent.
7. **Annual matching claims:** Annual certificate coverage can hide hourly fossil dependence.
8. **Neglecting embodied emissions and end-of-life:** Operational metrics do not capture manufacturing and disposal impacts.
9. **Over-generalizing technology figures:** Efficiency, cost, and lifetime ranges change quickly with technology and market conditions [Unverified: verify against current sources before use in reports].
10. **Overlooking local constraints:** Permitting, grid interconnection, land use, water, ecology, and community acceptance often determine feasibility more than technical potential.

---

**Key Points**

- Renewable technologies differ in capacity factor, dispatchability, and lifecycle emissions, and these differences drive system design.
- Wind power scales with the cube of wind speed, and the Betz limit caps extraction at about 59.3% of wind kinetic power.
- PV output depends on irradiance, temperature, and system losses, and it degrades slowly over time.
- Storage shifts energy in time but incurs losses, so its carbon benefit depends on when it charges and discharges.
- Storage technologies are matched to duration needs: fast response for seconds to minutes, batteries for hours, and pumped hydro, thermal, or hydrogen for longer durations.
- Materials, manufacturing electricity, and end-of-life handling determine embodied emissions and supply-chain risk.
- For digital infrastructure, hourly carbon-free energy matching, flexible workloads, and hardware embodied emissions matter alongside annual renewable procurement.

**Conclusion**

Renewable generation and storage form a coupled system. Generation technologies supply low-carbon energy with varying profiles, and storage and flexibility align that supply with demand. Sound analysis requires consistent metrics (capacity factor, LCOE, RTE, lifecycle intensity), explicit boundaries and time resolution, and attention to materials and end-of-life impacts. This is the basis for credible claims about the carbon footprint of electricity-dependent digital systems.

**Related Topics**

- Grid Carbon Intensity and Marginal Emissions Rates
- Power Purchase Agreements and Additionality
- 24/7 Carbon-Free Energy Matching and Granular Certificates
- Carbon-Aware Computing and Workload Shifting
- Demand Response and Virtual Power Plants
- Microgrids and Distributed Energy Resources
- Grid-Forming Inverters and Frequency Stability
- Green Hydrogen and Power-to-X
- Life Cycle Assessment of Energy Technologies
- Critical Minerals, Battery Recycling, and Circular Economy
- Data Center Power Systems, PUE, and UPS Design