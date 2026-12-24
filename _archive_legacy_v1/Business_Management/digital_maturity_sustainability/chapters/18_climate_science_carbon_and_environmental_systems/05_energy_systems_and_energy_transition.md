## Energy Systems and Energy Transition


### Overview

An **energy system** is the whole chain that extracts or captures primary energy sources, converts them into usable carriers (electricity, fuels, heat), delivers them through networks, and uses them to provide services such as mobility, comfort, light, industrial heat and computation. The **energy transition** is the structural shift of that system away from unabated fossil fuels toward low-emissions sources, higher efficiency and wider electrification. Energy supply and use is the largest source of CO₂ emissions, so the transition is central to climate mitigation. It also shapes energy security, affordability, industrial policy and the electricity demand of digital infrastructure.

**Key Points**

- Energy systems must be analyzed end to end: sources, conversion, networks, end-use devices and services. Losses occur at every stage.
- The transition has three main levers: decarbonizing electricity, electrifying end uses, and improving efficiency. Hard-to-abate sectors need additional options such as low-emissions fuels, carbon capture and removals.
- Solar PV has become the dominant source of new electricity and energy supply growth, while fossil fuel use and energy-related emissions are still at or near record levels.
- Variable renewables shift the problem from generation cost to system integration: grids, storage, flexibility and market design.
- Digital infrastructure is both a growing electricity consumer (data centres) and an enabler of grid and demand management.
- Statistics change quickly. Check the latest IEA, IRENA, Ember and national releases before using any figure formally.

### Fundamentals of Energy Systems

#### The Energy Chain

```mermaid
flowchart LR
    A["Primary energy: coal, oil, gas, nuclear, hydro, wind, solar, biomass"] --> B["Conversion: power plants, refineries, heat plants"]
    B --> C["Delivery: grids, pipelines, fuel logistics"]
    C --> D["Final energy: electricity, fuels, heat"]
    D --> E["End-use devices: motors, vehicles, boilers, servers"]
    E --> F["Energy services: mobility, comfort, light, computation"]
    B -.-> G["Conversion and network losses"]
    E -.-> H["End-use losses"]
```

Efficiency can be improved at every link. Because end-use devices such as heat pumps and electric motors often convert energy far more efficiently than combustion devices, electrification typically reduces primary energy demand as well as emissions, when paired with clean power.

#### Units and Conversions

| Quantity | Value |
| --- | --- |
| 1 kWh | 3.6 MJ |
| 1 TWh | 3.6 PJ ($3.6 \times 10^{15}$ J) |
| 1 EJ | about 277.8 TWh |
| 1 Mtoe (million tonnes of oil equivalent) | 41.868 PJ, about 11.63 TWh |

**Power** (rate, in W) and **energy** (quantity, in Wh) are different. The **capacity factor** relates them:

$$CF = \frac{E_{annual}}{P_{rated} \times 8760}$$

where $E_{annual}$ is annual generation and $P_{rated}$ is rated capacity. Approximate typical ranges are 15–30% for utility solar PV, 25–45% for onshore wind, 35–55% for offshore wind and above 80% for well-run nuclear plants. Gas plants and hydropower vary widely by dispatch role and hydrology.

#### Primary Energy Accounting

How non-combustible sources (hydro, wind, solar, nuclear) are counted changes reported shares.

| Method | Treatment |
| --- | --- |
| Substitution method | Grosses up electricity from non-combustible sources by an assumed fossil plant efficiency, which inflates their primary energy |
| Physical energy content | Counts the energy actually produced (for example, wind and solar at 100%, nuclear at its reactor heat conversion efficiency, so nuclear appears larger than its electricity output) |
| Direct equivalent | Counts electricity output at its energy content (1 kWh = 3.6 MJ) |

State the method whenever you quote a primary-energy share, since the same system can show very different renewable shares.

#### Sectors

| Sector | Main energy uses | Main transition options |
| --- | --- | --- |
| Power | Electricity generation | Wind, solar, hydro, nuclear, geothermal, storage, grids, gas or coal with carbon capture |
| Buildings | Space heating, cooling, appliances | Efficiency, heat pumps, district heat, cooling efficiency |
| Transport | Road, rail, aviation, shipping | Electric vehicles, rail, efficiency, sustainable fuels, ammonia or methanol for shipping |
| Industry | Process heat, feedstocks, motors | Efficiency, electrification of low and medium temperature heat, hydrogen-based processes, carbon capture, materials efficiency |
| Agriculture and land | Machinery, fertilizer, irrigation | Electrification, efficiency, bioenergy where sustainable |

#### The Energy Trilemma

Policy design balances three goals that can conflict: **security** (reliable supply, resilience to shocks), **affordability** (consumer and industrial costs) and **sustainability** (emissions and environmental impacts). Recent energy price shocks have pushed security to the fore in many countries, and security-driven choices can favor either domestic renewables and nuclear or domestic fossil resources.

### Power Systems

#### Structure and Operation

Electricity systems must balance supply and demand continuously, because large-scale storage is limited and consumption varies by the second.

- **Generation** feeds a high-voltage **transmission** network, then **distribution** networks to consumers.
- **Frequency control** (holding 50 or 60 Hz) relies on inertia, fast reserves and balancing services.
- **Adequacy** concerns having enough capacity for peak and low-output periods. **Flexibility** concerns ramping and responding to rapid changes.
- **Merit-order dispatch** runs the cheapest available marginal resources first, and wholesale prices commonly follow the marginal unit. Zero-marginal-cost wind and solar push prices down when abundant, which can produce very low or negative prices in some hours.

#### Levelized Cost of Electricity (LCOE)

LCOE is the discounted lifetime cost per unit of electricity:

$$LCOE = \frac{\sum_{t=1}^{n} (I_t + M_t + F_t)/(1+r)^t}{\sum_{t=1}^{n} E_t/(1+r)^t}$$

where $I_t$ is investment, $M_t$ operation and maintenance, $F_t$ fuel (and carbon) cost, $E_t$ generation, $r$ the discount rate and $n$ the lifetime. A common simplified form uses the capital recovery factor:

$$CRF = \frac{r(1+r)^n}{(1+r)^n - 1}$$



$$LCOE = \frac{I \times CRF + FOM}{CF \times 8760} + VC$$

where $I$ is capital cost per kW, $FOM$ fixed O&M per kW-year and $VC$ variable cost per kWh.

IRENA reported that the global weighted-average LCOE of solar PV was unchanged in 2025 at USD 44/MWh, while onshore wind fell to USD 33/MWh and offshore wind to USD 78/MWh. After a long period of declines, variable renewable costs are stabilizing.

**Example**

The script below uses **illustrative** inputs (not market data) to compare technologies, including the effect of a carbon price on gas.

```python
def crf(r, n):
    return r * (1 + r) ** n / ((1 + r) ** n - 1)

def lcoe(capex_kw, fom_kw_yr, cf, life, r, var_cost_mwh=0.0,
         co2_t_per_mwh=0.0, carbon_price=0.0):
    annual_cost = capex_kw * crf(r, life) + fom_kw_yr      # USD per kW-year
    energy_mwh = cf * 8760 / 1000.0                        # MWh per kW-year
    return annual_cost / energy_mwh + var_cost_mwh + co2_t_per_mwh * carbon_price

r = 0.07
print(f"Solar PV              {lcoe(800, 12, 0.18, 25, r):5.1f} USD/MWh")
print(f"Onshore wind          {lcoe(1300, 35, 0.35, 25, r):5.1f} USD/MWh")
print(f"Gas CCGT              {lcoe(1000, 15, 0.55, 30, r, var_cost_mwh=45):5.1f} USD/MWh")
print(f"Gas CCGT (50 USD/tCO2) {lcoe(1000, 15, 0.55, 30, r, 45, 0.37, 50):5.1f} USD/MWh")
```

**Output**

```text
Solar PV               51.1 USD/MWh
Onshore wind           47.8 USD/MWh
Gas CCGT               64.8 USD/MWh
Gas CCGT (50 USD/tCO2)  83.3 USD/MWh
```

LCOE does not capture system integration costs such as grid reinforcement, balancing, backup and curtailment. It also depends heavily on the discount rate and capacity factor, so it should not be used alone to compare variable and dispatchable sources.

#### Integrating Variable Renewables

Solar and wind output varies with weather and time. The net demand that other resources must serve is the **residual load**:

$$L_{res}(t) = D(t) - G_{VRE}(t)$$

where $D(t)$ is demand and $G_{VRE}(t)$ is variable renewable output.

```mermaid
flowchart TD
    A["Variable renewable output: solar and wind"] --> B["Residual load: demand minus variable output"]
    C["Demand: buildings, industry, transport, data centres"] --> B
    B --> D{"Surplus or shortfall?"}
    D -->|Surplus| E["Charge storage, shift flexible demand, export, curtail"]
    D -->|Shortfall| F["Discharge storage, dispatch firm supply, import, reduce demand"]
    E --> G["Frequency and voltage stability services"]
    F --> G
```

Challenges that grow with penetration include midday solar surpluses followed by steep evening ramps (the "duck curve"), curtailment when grids are congested, falling capture prices for the technology at high shares, and reduced inertia. Responses include:

| Flexibility option | Role |
| --- | --- |
| Battery storage | Short-duration shifting (minutes to several hours), fast frequency response |
| Pumped hydro and other long-duration storage | Multi-hour to multi-day shifting |
| Demand response and smart charging | Move flexible load (EV charging, heat, industrial processes, some compute) to match supply |
| Interconnection and transmission | Pool diverse weather and demand across larger areas |
| Flexible and firm supply | Hydro, gas, nuclear, geothermal, bioenergy for low-output periods |
| Grid-forming inverters and synchronous condensers | Provide stability services in low-inertia systems |

IRENA estimates that substantial grid and flexibility investment is needed to reach 2030 energy targets, roughly USD 791–912 billion per year, including about USD 670 billion per year to strengthen electricity grids.

### Technology Profiles

| Technology | Role in the transition | Constraints |
| --- | --- | --- |
| Solar PV | Fastest-growing and lowest-cost new supply in many markets; modular from rooftop to utility scale | Variable output, midday concentration, grid and land requirements, manufacturing concentration |
| Onshore wind | Low-cost bulk generation | Siting and permitting, variability, local acceptance |
| Offshore wind | Higher capacity factors near demand centers | Higher cost, supply chain and port constraints, grid connection |
| Hydropower | Firm and flexible, storage via reservoirs and pumped hydro | Site limits, ecological and social impacts, drought exposure |
| Nuclear | Low-carbon firm supply | High upfront cost, construction timelines, waste and siting policy |
| Geothermal | Firm baseload and heat | Resource-limited by geology, drilling costs |
| Bioenergy | Dispatchable power, heat and fuels | Land and feedstock sustainability, lifecycle emissions vary |
| Gas and coal with carbon capture | Low-emissions firm supply and industrial decarbonization | Cost, capture rates, upstream methane and leakage, storage permanence |
| Batteries | Short-duration balancing, EVs | Critical minerals, recycling, degradation |
| Hydrogen and derivatives | Industrial feedstock, shipping, aviation, seasonal storage in some designs | Conversion losses, cost, infrastructure, low-emissions production requirements |

**Approximate lifecycle emissions** (IPCC AR5-based medians, gCO₂e/kWh; newer harmonized estimates differ and ranges are wide): coal about 820, gas combined cycle about 490, utility solar PV about 48, hydropower about 24, onshore wind about 11, offshore wind about 12, nuclear about 12.

### Demand Side: Efficiency and Electrification

- **Efficiency** reduces the quantity of energy needed for a given service, lowering cost, emissions and infrastructure needs. COP28 set a goal of doubling the global average annual rate of energy efficiency improvement by 2030.
- **Electrification** replaces direct fossil use with electricity where efficient: heat pumps in buildings, electric vehicles in road transport, electric heat and motors in industry. IEA forecasts the share of electricity in final energy consumption to rise from 21% in 2025 to 24% in 2030.
- **Hard-to-abate sectors** (steel, cement, chemicals, aviation, long-distance shipping) combine electrification where possible with hydrogen-based processes, sustainable fuels, carbon capture, and materials efficiency and substitution.
- **Rebound effects** can offset part of efficiency savings when lower costs raise consumption.

### State of the Transition (2025–2026)

**Demand and emissions**

- Global energy demand grew 1.3% in 2025, while electricity demand grew about 3%, adding roughly 800 TWh. The IEA describes this as the arrival of the Age of Electricity.
- Global energy-related CO₂ emissions rose about 0.4% in 2025 and still reached a new record above 38 Gt, according to the IEA. Another summary of the same report puts the total near 38.4 Gt.
- Solar PV was the largest single contributor to global energy demand growth in 2025, meeting more than a quarter of it, which is the first time a modern renewable source has led. Demand for oil, gas and coal all still grew, but more slowly than in 2024.
- Global electricity demand is forecast to grow about 3.6% per year over 2026–2030, from roughly 28,200 TWh in 2025 to 33,600 TWh in 2030, driven by industry, electric vehicles, air conditioning and data centres. Power-sector emissions were flat in 2025 and are forecast to plateau through 2030.
- EV sales exceeded 20 million units in 2025, according to a summary of the IEA review.

**Electricity supply**

- Ember reports that clean sources generated 43% of global electricity in 2025. Renewables supplied about 34%, and wind and solar together 17%. Solar and wind covered almost all of the growth in electricity demand, and coal's share fell below a third for the first time.
- IEA-based summaries put coal at 34% of generation in 2025 and still the largest single source. [Inference] The small difference likely reflects dataset and methodology choices, so use one consistent source within an analysis.
- IRENA reports a record 692 GW of renewable capacity added in 2025, bringing the global total to 5,149 GW, about 49% of installed power capacity. Solar contributed about 510 GW and wind 159 GW. The IEA counts roughly 800 GW of renewable additions and Ember reports 647 GW(DC) of solar. [Inference] Differences arise from scope and from alternating current (AC) versus direct current (DC) capacity reporting.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img">
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Global Electricity Mix 2025, Approximate (svg_diagram)</text>
<line x1="393" y1="96" x2="649" y2="96" stroke="#333333" stroke-width="2" />
<line x1="393" y1="96" x2="393" y2="104" stroke="#333333" stroke-width="2" />
<line x1="649" y1="96" x2="649" y2="104" stroke="#333333" stroke-width="2" />
<text x="521" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Low-carbon sources ~43%</text>
<rect x="50" y="110" width="343" height="60" fill="#616161" />
<rect x="393" y="110" width="53" height="60" fill="#7e57c2" />
<rect x="446" y="110" width="100" height="60" fill="#2e7d32" />
<rect x="546" y="110" width="51" height="60" fill="#29b6f6" />
<rect x="597" y="110" width="52" height="60" fill="#fdd835" />
<text x="221" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Fossil fuels ~57%</text>
<text x="496" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Hydro and other</text>
<text x="496" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">renewables ~17%</text>
<line x1="419" y1="170" x2="419" y2="190" stroke="#333333" stroke-width="1" />
<text x="419" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Nuclear 8.9%</text>
<line x1="571" y1="170" x2="571" y2="190" stroke="#333333" stroke-width="1" />
<text x="571" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wind 8.5%</text>
<line x1="623" y1="170" x2="623" y2="218" stroke="#333333" stroke-width="1" />
<text x="623" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solar 8.7%</text>
<text x="350" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Source values: Ember Global Electricity Review 2026 (rounded). Fossil share shown as the remainder.</text>
<text x="350" y="289" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Hydro and other renewables derived as total renewables (~34%) minus wind and solar.</text>
</svg>

**Investment**

- The IEA expects global energy investment to reach a record USD 3.4 trillion in 2026, about 5% above 2025. Around USD 2.2 trillion goes to renewables, nuclear, grids, storage, low-emissions fuels, efficiency and electrification, and USD 1.2 trillion to oil, gas and coal. The IEA's "clean energy" aggregate includes nuclear and grids, so the definition is broader than renewables alone.
- Electricity-related spending is already close to 60% of global energy investment, and the IEA says decision-makers intend to prioritize energy security after the second global energy crisis in five years.
- [Inference] A large share of fossil investment persists alongside the clean energy lead, so the transition is occurring as an addition of low-emissions capacity to a still fossil-heavy system, not yet as a replacement.

**Targets and policy**

- The COP28 "UAE Consensus" calls for tripling global renewable capacity (IRENA calculates the target as 11.2 TW by 2030), doubling the efficiency improvement rate, and transitioning away from fossil fuels in energy systems in a just, orderly and equitable manner. IRENA judged the tripling goal to remain within reach after the 2024 additions.
- Using IRENA's 2025 figures, reaching 11,200 GW from 5,149 GW needs about 6,050 GW more, or an average of roughly 1,210 GW per year over 2026–2030. That is about 1.75 times the 2025 record of 692 GW. [Inference: simple arithmetic on reported values; actual IRENA tracking uses its own methodology.]
- At COP30 in Belém (November 2025), negotiators did not agree on a formal roadmap for transitioning away from fossil fuels, and the decision text did not mention fossil fuels. The presidency announced roadmaps outside the formal process, and Colombia and the Netherlands planned a first international conference on the topic for late April 2026. [Unverified: outcomes of that conference are not confirmed here.]

### Energy Scenarios

The IEA's World Energy Outlook 2025 has three main scenarios. It reintroduced the **Current Policies Scenario (CPS)** alongside the **Stated Policies Scenario (STEPS)** and the **Net Zero Emissions by 2050 (NZE)** scenario.

| Scenario | Logic | Selected outcomes |
| --- | --- | --- |
| CPS | Only policies already in place | Oil demand rises to about 113 mb/d by 2050; emissions consistent with nearly 3°C of warming by 2100 |
| STEPS | Policies adopted or formally put forward, no aspirational goals | Oil demand peaks around 102 mb/d near 2030 and coal peaks before 2030; consistent with around 2.5°C by 2100 |
| NZE | Pathway designed to meet net-zero CO₂ by 2050 | Warming peaks near 1.65°C around 2050 then declines slowly, with CO₂ removal playing a role |

These are scenarios, not forecasts. The IEA describes STEPS as exploratory, and results depend on assumed policies, costs and geopolitical conditions. Scenario families from other bodies (for example IRENA's 1.5°C pathway, national plans or IPCC-assessed scenarios) use different assumptions, so always cite the scenario name and edition.

### Data Centres and the Digital–Energy Nexus

Digital infrastructure links directly to energy systems in several ways.

**Electricity demand**

- The IEA estimated that data centres used about 415 TWh in 2024, around 1.5% of global electricity. Its Base Case projects demand to more than double to around 945 TWh by 2030, just under 3% of global electricity. That implies growth of about 15% per year, more than four times faster than the rest of the electricity system.
- Accelerated (AI) servers account for almost half of the projected net increase. China and the United States account for nearly 80% of the growth to 2030.
- In the same analysis, data centres account for less than 10% of global electricity demand growth between 2024 and 2030. Local impacts can be much larger because load is geographically concentrated.
- The uncertainty is wide: the IEA's cases span 700 to 1,700 TWh in 2035. It projects natural gas to expand by around 175 TWh to meet data centre demand, notably in the United States.
- [Unverified] Secondary summaries of a 2026 IEA update report 2025 data centre electricity growth of about 15–17%, with AI-focused facilities growing about 50%. Confirm against the IEA publication before citing.

**Key metrics**

$$PUE = \frac{E_{facility}}{E_{IT}}$$



$$WUE = \frac{\text{annual site water use (L)}}{E_{IT}\ \text{(kWh)}}$$

Power usage effectiveness (PUE) approaches 1.0 as non-IT overhead (mainly cooling) falls. PUE does not measure server utilization or the useful work done per kWh, so pair it with workload-level efficiency metrics. The **Software Carbon Intensity (SCI)** specification expresses software emissions per functional unit:

$$SCI = \frac{(E \times I) + M}{R}$$

where $E$ is energy consumed, $I$ is the carbon intensity of that electricity, $M$ is embodied emissions apportioned to the workload and $R$ is the functional unit.

**Matching consumption to clean supply**

Annual "100% renewable" claims can hide hours when consumption is met by fossil power. **Hourly carbon-free energy (CFE) matching** measures this directly:

$$CFE = \frac{\sum_t \min(C_t, G_t)}{\sum_t C_t}$$

where $C_t$ is consumption and $G_t$ is contracted carbon-free generation in hour $t$. Related practices include **location-based** and **market-based** Scope 2 accounting (reported together under the GHG Protocol), power purchase agreements with additionality considerations, on-site generation and storage, and flexible scheduling.

**Example**

The script below shifts a flexible 2-hour batch job to the lowest-carbon window. The hourly intensities are **illustrative**, and real systems should use marginal or average grid signals from a documented source.

```python
intensity = [420, 380, 310, 250, 290, 400]   # gCO2/kWh by hour (illustrative)
job_kw = 500                                  # constant draw for each hour
duration = 2                                  # hours, contiguous

def window_emissions_kg(start):
    return sum(job_kw * intensity[h] for h in range(start, start + duration)) / 1000.0

starts = range(len(intensity) - duration + 1)
best = min(starts, key=window_emissions_kg)
first = window_emissions_kg(0)
best_e = window_emissions_kg(best)
avg = sum(intensity[best:best + duration]) / duration

print(f"Best start hour: {best} (avg {avg:.0f} gCO2/kWh)")
print(f"Emissions at best window: {best_e:.1f} kg CO2")
print(f"Emissions at first window: {first:.1f} kg CO2")
print(f"Savings: {first - best_e:.1f} kg ({100 * (first - best_e) / first:.1f}%)")
```

**Output**

```text
Best start hour: 3 (avg 270 gCO2/kWh)
Emissions at best window: 270.0 kg CO2
Emissions at first window: 400.0 kg CO2
Savings: 130.0 kg (32.5%)
```

Time shifting reduces emissions only if it reflects real changes in grid dispatch, which is why marginal versus average emission signals matter. Moving load to a location can also shift costs and impacts to other grids, so evaluate co-benefits and local constraints.

**Digital as an enabler**

Smart meters, sensors and forecasting support demand response, virtual power plants, distributed energy resource management, grid monitoring, predictive maintenance and building energy management (for example ISO 50001-based programs). These tools can lower system costs, but their own energy use and rebound effects should be included in the assessment.

### Metrics and Accounting

**Grid carbon intensity** is the generation-weighted emission factor of the supply mix:

$$CI = \frac{\sum_i G_i \cdot EF_i}{\sum_i G_i}$$

where $G_i$ is generation from source $i$ and $EF_i$ its emission factor.

**Example**

The example uses an **illustrative** mix and approximate lifecycle emission factors. It does not reproduce any official global figure.

```python
mix = {          # share of generation (%), illustrative
    "coal": 33, "gas": 24, "nuclear": 9,
    "hydro_other": 17, "wind": 8.5, "solar": 8.5,
}
ef = {           # gCO2e/kWh, approximate lifecycle medians
    "coal": 820, "gas": 490, "nuclear": 12,
    "hydro_other": 24, "wind": 11, "solar": 48,
}

total = sum(mix.values())
contrib = {k: mix[k] / total * ef[k] for k in mix}
ci = sum(contrib.values())

print(f"Illustrative grid intensity: {ci:.1f} gCO2e/kWh")
print(f"Coal: {mix['coal']}% of generation, {100 * contrib['coal'] / ci:.1f}% of emissions")
vre_gen = mix['wind'] + mix['solar']
vre_em = contrib['wind'] + contrib['solar']
print(f"Wind + solar: {vre_gen:.1f}% of generation, {100 * vre_em / ci:.1f}% of emissions")
```

**Output**

```text
Illustrative grid intensity: 398.4 gCO2e/kWh
Coal: 33% of generation, 67.9% of emissions
Wind + solar: 17.0% of generation, 1.3% of emissions
```

The IEA reports that the CO₂ intensity of global electricity fell about 14% over the decade to 2025 and is set to fall faster through 2030. Reported intensities differ by whether they use direct combustion or lifecycle factors, so compare like with like.

**Other accounting notes**

- Report **capacity (GW)** and **generation (TWh)** separately. Capacity factors differ widely, so equal GW of solar and gas yield very different energy.
- Specify AC or DC for solar capacity.
- Use **average** emission factors for inventories and **marginal** factors for assessing the effect of a decision on the grid.
- Version emission factors, and keep time resolution (hourly or sub-hourly) where decisions depend on it.

### Policy and Market Instruments

| Instrument | Mechanism |
| --- | --- |
| Carbon pricing (taxes, emissions trading) | Internalizes emission costs across sectors |
| Auctions, contracts for difference, feed-in tariffs | Give revenue certainty to low-emissions generation |
| Performance standards and mandates | Efficiency standards, vehicle standards, building codes, clean fuel standards |
| Grid planning and permitting reform | Shorten interconnection and transmission timelines |
| Capacity, flexibility and ancillary-service markets | Pay for adequacy and system services |
| Subsidy reform and targeted support | Redirect or phase out fossil subsidies, protect vulnerable households |
| Border carbon adjustments (for example the EU CBAM) | Align carbon costs for traded goods; check current phase-in rules |
| Public finance and de-risking | Lower cost of capital, particularly in emerging markets |

Policy design should also address **just transition** issues for workers and communities, and **energy access**, since many people still lack reliable electricity or clean cooking.

### Challenges and Constraints

- **Grids and permitting:** long lead times for transmission, interconnection queues and equipment (transformers, cables) can limit how fast clean capacity connects.
- **Supply chains and critical minerals:** lithium, cobalt, nickel, copper, graphite and rare earths, plus processing and manufacturing capacity, are geographically concentrated, which raises security and price risks.
- **Reliability and flexibility:** high shares of variable renewables require storage, firm capacity and operational reforms.
- **Cost of capital:** capital-intensive technologies are sensitive to financing costs, which are higher in many emerging economies.
- **Energy security shocks:** fossil price spikes can strengthen the case for domestic clean energy but also trigger short-term fossil supply investments.
- **Stranded assets and lock-in:** long-lived fossil infrastructure can either be underused or lock in emissions.
- **Environmental and social impacts:** land use, biodiversity, mining, water, community acceptance and end-of-life recycling for batteries and panels.
- **Residual and hard-to-abate emissions:** require carbon capture, removals or process change.

### Application to Digital Maturity and Sustainability

| Capability | Practice |
| --- | --- |
| Energy data foundation | Interval metering (15-minute to hourly), asset-level monitoring, a time-series data model |
| Emissions accounting | Dual Scope 2 reporting (location and market-based), versioned emission factors, hourly matching where feasible |
| Procurement strategy | PPAs with additionality criteria, on-site generation, storage, and clear rules on certificates |
| Efficiency programs | Energy audits, PUE and utilization tracking, cooling optimization, hardware refresh policy, workload right-sizing |
| Flexibility | Workload scheduling by carbon or price signals, demand response participation, battery and thermal storage |
| Planning | Scenario-based electricity and cost projections, interconnection and site risk assessment, climate resilience of power and cooling |
| Governance | Targets tied to a documented pathway, disclosure of assumptions, regular restatement when methods change |

**Design guidance:** keep consumption data separate from procurement contracts so that emissions can be recomputed under different accounting methods, record the data source and vintage for every grid factor, and track both absolute emissions and intensity so efficiency gains are not masked by growth.

### Limitations and Common Pitfalls

**Conceptual limitations**

- LCOE ignores integration costs and market value. Value-adjusted metrics and system modelling give a fuller picture.
- Scenario outputs depend on assumptions and are not predictions.
- Averaged national statistics hide regional and hourly variation that matters for operations and accounting.
- Demand projections for data centres and AI are highly uncertain and depend on hardware efficiency, utilization and adoption.
- Electrification lowers emissions only to the extent that electricity is clean, and the benefit grows as grids decarbonize.

**Practical pitfalls**

- Confusing capacity additions (GW) with energy delivered (TWh).
- Mixing AC and DC capacity or different data vintages from different agencies.
- Treating the IEA "clean energy" investment aggregate as "renewables only".
- Quoting primary energy shares without stating the accounting method.
- Claiming 100% renewable operation based on annual certificates alone.
- Using average emission factors to evaluate marginal decisions.
- Extrapolating a recent exponential growth rate indefinitely.
- Ignoring embodied emissions of equipment and rebound effects.

Figures here come from reports updated regularly, and behavior may vary by region, dataset and method. Check current editions before formal use.

**Conclusion**

Energy systems turn primary energy into services through conversion, networks and end-use devices, and the transition reshapes each stage. The strongest current trend is the rapid growth of solar and wind alongside electrification, with clean power now covering all growth in global electricity demand. Fossil fuel use and emissions remain at record or near-record levels, and investment is still substantial in both clean and fossil assets. The main bottlenecks are shifting from generation cost toward grids, flexibility, supply chains, financing and policy. For digital organizations, energy is both a growing operating input and a lever for emissions reduction through efficiency, procurement, scheduling and good time-resolved data.

**Related Topics**

- Power system flexibility, storage and grid modernization
- Electricity markets and renewable support mechanisms
- Hydrogen, carbon capture and hard-to-abate sector decarbonization
- Critical minerals and clean energy supply chains
- Data centre energy efficiency, PUE and cooling design
- Carbon-aware computing and 24/7 carbon-free energy matching
- Scope 2 accounting and emission factor selection
- Energy scenarios, pathways and the UAE Consensus targets