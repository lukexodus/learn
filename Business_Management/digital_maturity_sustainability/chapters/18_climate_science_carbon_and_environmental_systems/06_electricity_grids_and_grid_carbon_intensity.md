## Electricity Grids and Grid Carbon Intensity


### Overview

An electricity grid is the interconnected system that generates, transmits, distributes, and balances electrical energy in real time. **Grid carbon intensity** is the mass of greenhouse gases emitted per unit of electricity, typically expressed in grams of CO₂-equivalent per kilowatt-hour (gCO₂e/kWh). Because electricity is consumed by nearly every digital service, building, and vehicle, the carbon intensity of the grid is the dominant variable in the operational emissions of digital infrastructure. It is also what determines how much "going electric" or "going digital" actually reduces emissions.

This reference covers:

1. Physical and market structure of electricity grids
2. How generation technologies differ in emissions
3. Definitions and calculation methods for carbon intensity (average, marginal, generation-based, consumption-based)
4. Temporal and spatial variability
5. Accounting standards (location-based vs. market-based)
6. Data sources and code examples
7. Carbon-aware operation of digital workloads
8. Limitations and pitfalls

---

### Part 1: Electricity Grid Fundamentals

#### 1.1 Grid Segments

| Segment | Function | Typical Voltage Range | Notes |
| --- | --- | --- | --- |
| Generation | Converts primary energy (fuel, wind, sunlight, water, fission) into electricity | 6–25 kV at the generator terminals | Stepped up for transmission |
| Transmission | Moves bulk power over long distances at high voltage to reduce resistive losses | ~110–765 kV (varies by region) | Meshed network operated by a transmission system operator (TSO) |
| Distribution | Delivers power to end users at lower voltage | ~230 V up to ~35 kV | Operated by distribution system operators (DSOs) or utilities |
| Consumption | Residential, commercial, industrial, and data-center loads | 120/230/400 V and higher | Demand varies by hour and season |

Resistive loss in a conductor scales with current squared:

$$P_{loss} = I^2 R$$

Because power is $P = VI$, raising voltage lowers current for the same power. This is why long-distance transmission uses high voltage, and why transmission and distribution (T&D) losses (commonly a few percent to over 10% depending on the system) matter for carbon accounting.

(svg_diagram) Illustrated below:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" role="img" aria-label="Electricity grid structure (svg_diagram)">
<title>Electricity Grid Structure (svg_diagram)</title>
<rect x="0" y="0" width="700" height="300" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Electricity Grid Structure (svg_diagram)</text>
<rect x="20" y="60" width="130" height="150" rx="8" fill="#e8f1fb" stroke="#2b5c99" />
<text x="85" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Generation</text>
<text x="85" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Coal / Gas</text>
<text x="85" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Nuclear / Hydro</text>
<text x="85" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Wind / Solar</text>
<text x="85" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Batteries (discharge)</text>
<rect x="190" y="60" width="130" height="150" rx="8" fill="#fdf1dc" stroke="#b36b00" />
<text x="255" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Transmission</text>
<text x="255" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Step-up substation</text>
<text x="255" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">High-voltage lines</text>
<text x="255" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Interconnectors</text>
<rect x="360" y="60" width="130" height="150" rx="8" fill="#e9f7ea" stroke="#2f7d32" />
<text x="425" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Distribution</text>
<text x="425" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Step-down substation</text>
<text x="425" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Feeders</text>
<text x="425" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Local transformers</text>
<rect x="530" y="60" width="150" height="150" rx="8" fill="#f4e8f7" stroke="#7b2d8e" />
<text x="605" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Consumption</text>
<text x="605" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Homes / Offices</text>
<text x="605" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Industry</text>
<text x="605" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Data centers</text>
<text x="605" y="172" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">EV charging</text>
<line x1="150" y1="135" x2="190" y2="135" stroke="#111111" stroke-width="2" />
<polygon points="190,135 182,130 182,140" fill="#111111" />
<line x1="320" y1="135" x2="360" y2="135" stroke="#111111" stroke-width="2" />
<polygon points="360,135 352,130 352,140" fill="#111111" />
<line x1="490" y1="135" x2="530" y2="135" stroke="#111111" stroke-width="2" />
<polygon points="530,135 522,130 522,140" fill="#111111" />
<rect x="190" y="235" width="300" height="40" rx="8" fill="#f2f2f2" stroke="#555555" />
<text x="340" y="259" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">System operator: real-time balancing of supply and demand</text>
<line x1="340" y1="235" x2="340" y2="210" stroke="#555555" stroke-dasharray="4 3" />
</svg>

#### 1.2 Real-Time Balancing and Frequency

Electricity cannot be stored cheaply at scale in its native form, so generation must continuously match demand plus losses. The system frequency (50 Hz in most of the world, 60 Hz in North America and parts of Asia) acts as the shared indicator of balance:

- Generation exceeds demand → frequency rises.
- Demand exceeds generation → frequency falls.

For a synchronous system, the aggregate response to an imbalance is described by the swing equation (simplified, per-unit form):

$$\frac{df}{dt} = \frac{f_0 \,(P_{gen} - P_{load})}{2 H S_{sys}}$$

where $f_0$ is nominal frequency, $H$ is the aggregate inertia constant (seconds), and $S_{sys}$ is the system's rated apparent power. Lower inertia (as inverter-based wind and solar displace synchronous machines) makes frequency change faster after a disturbance, which is why grid operators procure fast frequency response, synthetic inertia, and reserves.

Balancing is layered by timescale:

| Layer | Timescale | Mechanism |
| --- | --- | --- |
| Inertial response | Sub-second | Rotating mass of synchronous generators |
| Primary control | Seconds | Governor response, fast frequency response |
| Secondary control | Seconds to minutes | Automatic generation control |
| Tertiary / reserves | Minutes to hours | Dispatchable reserves |
| Scheduling / markets | Day-ahead to intraday | Energy markets and unit commitment |

#### 1.3 Dispatch and the Merit Order

In most liberalized markets, generators are dispatched in **merit order**: sorted by short-run marginal cost (fuel plus variable operating cost), cheapest first, until demand is met. The last unit dispatched sets the market price and is the **marginal generator**.

Typical ordering (varies by fuel prices and carbon pricing):

1. Wind, solar, run-of-river hydro (near-zero marginal cost)
2. Nuclear (low marginal cost, inflexible)
3. Coal or gas, depending on relative fuel and carbon prices
4. Peaking gas turbines, oil, demand response

This ordering has a direct consequence for carbon intensity: the *average* emissions of all running plants differ from the emissions of the *marginal* plant that responds to a small change in demand (see Part 2).

#### 1.4 Grid Topology and Governance

- **Synchronous area:** A set of interconnected grids running at the same frequency (for example, Continental Europe, the Nordic area, Great Britain, and the North American Eastern, Western, and ERCOT interconnections).
- **Balancing authority / TSO:** The entity responsible for maintaining balance within a control area.
- **Interconnectors:** Links between control areas or countries, including high-voltage direct current (HVDC) links that connect asynchronous systems.
- **Wholesale market:** Day-ahead and intraday markets, plus balancing and ancillary-service markets.
- **Behind-the-meter generation:** Rooftop solar and on-site storage that reduce net grid draw.

#### 1.5 Lifecycle Emission Factors by Technology

Emission factors are expressed per kWh of electricity generated. Two bases are commonly used:

- **Direct (combustion/stack) emissions:** Only emissions at the point of generation.
- **Lifecycle emissions:** Include fuel extraction, construction, operation, and decommissioning.

The table below lists approximate median lifecycle values from the IPCC Fifth Assessment Report (Working Group III, Annex III). Exact figures vary with study, technology vintage, and system boundaries, and later literature has revised some values downward.

| Technology | Approx. Lifecycle (gCO₂e/kWh) |
| --- | --- |
| Coal (pulverized) | ~820 |
| Gas (combined cycle) | ~490 |
| Biomass (dedicated) | ~230 |
| Solar PV (utility-scale) | ~48 |
| Solar PV (rooftop) | ~41 |
| Geothermal | ~38 |
| Concentrated solar power | ~27 |
| Hydropower | ~24 |
| Nuclear | ~12 |
| Wind (offshore) | ~12 |
| Wind (onshore) | ~11 |

**Key Points**

- Stack emissions for coal are typically around 0.9–1.0 kgCO₂/kWh and for combined-cycle gas around 0.35–0.45 kgCO₂/kWh (approximate, efficiency-dependent).
- Biogenic emission accounting for biomass is methodologically contested [Unverified: values depend heavily on feedstock and carbon-debt assumptions].
- Hydropower reservoirs can emit methane; values vary widely by site and climate.

---

### Part 2: Grid Carbon Intensity

#### 2.1 Definition and Units

Grid carbon intensity (also called emission factor or emissions intensity) is:

$$CI = \frac{\text{Total emissions (gCO}_2\text{e)}}{\text{Total electricity (kWh)}}$$

Common unit conversions:

| From | To | Factor |
| --- | --- | --- |
| gCO₂e/kWh | kgCO₂e/MWh | 1 : 1 (numerically identical) |
| gCO₂e/kWh | tCO₂e/MWh | divide by 1000 |
| lb CO₂/MWh | gCO₂/kWh | multiply by ~0.4536 |

#### 2.2 Generation-Based Average Intensity

For a given region and time interval, the **average** intensity weights each source's emission factor by its share of generation:

$$CI_{gen} = \frac{\sum_{i} E_i \cdot EF_i}{\sum_{i} E_i}$$

where $E_i$ is the electricity generated by source $i$ (kWh) and $EF_i$ is its emission factor (gCO₂e/kWh).

**Example**

A grid has this generation mix in one hour (lifecycle factors from Part 1):

| Source | Generation (MWh) | EF (g/kWh) | Emissions (kg) |
| --- | --- | --- | --- |
| Coal | 30,000 | 820 | 24,600,000 |
| Gas | 40,000 | 490 | 19,600,000 |
| Nuclear | 10,000 | 12 | 120,000 |
| Wind | 12,000 | 11 | 132,000 |
| Solar | 8,000 | 41 | 328,000 |
| **Total** | **100,000** |  | **44,780,000** |

$$CI_{gen} = \frac{44{,}780{,}000}{100{,}000} = 447.8 \text{ gCO}_2\text{e/kWh}$$

(MWh × g/kWh yields kg; the ratio of the sums is therefore directly in g/kWh.)

#### 2.3 Consumption-Based Intensity (Imports, Exports, and Losses)

A region's *consumed* electricity includes imports, which carry the emissions of the exporting region. A simple import-weighted calculation is:

$$CI_{cons} = \frac{E_{local}\cdot CI_{local} + \sum_{k} E_{imp,k}\cdot CI_{k}}{E_{local} + \sum_{k} E_{imp,k}}$$

To approximate the intensity of electricity *delivered* to end users, divide by the fraction that survives T&D losses:

$$CI_{delivered} = \frac{CI_{cons}}{1 - \ell}$$

where $\ell$ is the loss fraction (for example, $\ell = 0.06$).

**Example**

Zone A generates 600 GWh at 200 gCO₂e/kWh and imports 400 GWh from Zone B at 500 gCO₂e/kWh:

$$CI_{cons} = \frac{600 \times 200 + 400 \times 500}{600 + 400} = \frac{320{,}000}{1{,}000} = 320 \text{ gCO}_2\text{e/kWh}$$

With 6% losses:

$$CI_{delivered} = \frac{320}{0.94} \approx 340.4 \text{ gCO}_2\text{e/kWh}$$

**Key Points**

- Simple import-weighting assumes imports are physically and contractually attributable to the source zone. Some data providers instead use **flow tracing**, which follows power flows through the interconnected network to attribute upstream emissions. Methodologies differ between providers, so values for the same zone and hour may not match.
- Transit flows (power passing through a zone) should not be counted as that zone's generation.

#### 2.4 Average vs. Marginal Emission Factors

| Property | Average Emission Factor (AEF) | Marginal Emission Factor (MEF) |
| --- | --- | --- |
| Question answered | "What is the emissions intensity of electricity currently being consumed?" | "How do system emissions change if demand changes by one extra unit?" |
| Formula | Total emissions ÷ total generation | $MEF_t = \dfrac{\Delta \text{Emissions}_t}{\Delta \text{Demand}_t}$ |
| Typical use | Inventory and Scope 2 reporting | Evaluating the effect of a specific action (load shifting, new load, efficiency, demand response) |
| Determined by | Whole generation mix | The marginal (price-setting or ramping) generator(s) |
| Data availability | Widely published | Modeled or estimated; fewer open sources |

**Example**

Suppose a grid is 60% wind, solar, and nuclear at a given hour, with gas as the marginal plant. The AEF might be ~200 gCO₂e/kWh, but if a data center adds 10 MW of flexible load, the additional electricity is likely supplied by gas, so the MEF could be ~400–500 gCO₂e/kWh [Inference: depends on whether renewables are curtailed, in which case the true marginal emissions of extra load could be close to zero].

**Key Points**

- Average factors suit *accounting*; marginal factors suit *decision-making about changes at the margin*.
- During renewable curtailment, the marginal generator may be a zero-emission source that would otherwise be wasted, so MEF can fall well below AEF.
- Using AEF to claim the impact of load shifting can overstate or understate real avoided emissions.

#### 2.5 Temporal Granularity

Carbon intensity changes continuously:

| Resolution | Use | Limitation |
| --- | --- | --- |
| Annual | Corporate inventories, national statistics | Hides daily and seasonal swings |
| Monthly | Seasonal reporting | Hides intraday variation |
| Hourly | Hourly matching, carbon-aware scheduling | Requires granular data |
| Sub-hourly (5–30 min) | Real-time optimization | Data latency and forecast error |

(svg_diagram) Illustrative intraday profile for a grid with high solar share (shape only, not real data):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" role="img" aria-label="Illustrative daily grid carbon intensity profile (svg_diagram)">
<title>Illustrative Daily Carbon Intensity Profile (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Illustrative Daily Carbon Intensity Profile (svg_diagram)</text>
<line x1="60" y1="240" x2="600" y2="240" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="240" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="160" x2="600" y2="160" stroke="#cccccc" stroke-dasharray="4 4" />
<line x1="60" y1="80" x2="600" y2="80" stroke="#cccccc" stroke-dasharray="4 4" />
<text x="52" y="244" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0</text>
<text x="52" y="164" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">200</text>
<text x="52" y="84" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">400</text>
<text x="20" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111" transform="rotate(-90 20 140)">gCO2e/kWh</text>
<text x="60" y="258" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">00h</text>
<text x="195" y="258" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">06h</text>
<text x="330" y="258" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">12h</text>
<text x="465" y="258" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">18h</text>
<text x="600" y="258" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">24h</text>
<polyline points="60,96 127.5,104 195,88 262.5,120 330,164 397.5,156 465,64 532.5,72 600,96" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="330" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Midday solar dip</text>
<text x="480" y="52" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Evening ramp</text>
<text x="320" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Hour of day (illustrative values)</text>
</svg>

**Key Points**

- The midday trough and evening peak shape is often called the "duck curve" in solar-heavy systems.
- Seasonal effects (winter heating demand, summer cooling, hydro availability, wind seasonality) also drive intensity variation.

#### 2.6 Direct vs. Lifecycle Basis

Some data providers publish direct (combustion-only) intensity, others lifecycle intensity. Mixing them in one calculation produces inconsistent results. Always record:

- The basis (direct or lifecycle)
- The greenhouse gases included (CO₂ only vs. CO₂e with CH₄ and N₂O)
- The global warming potential horizon used for CO₂e (commonly 100 years; the specific IPCC assessment report version affects methane's factor)
- Whether T&D losses are included

#### 2.7 Representative Regional Ranges

The ranges below are approximate and vary by year, methodology (direct vs. lifecycle), and data provider. [Unverified: treat as order-of-magnitude orientation, not citable statistics.]

| Region type | Approx. gCO₂e/kWh | Typical drivers |
| --- | --- | --- |
| Hydro/nuclear-dominated grids | ~20–60 | Large hydropower and/or nuclear share |
| Mixed grids with high renewables and gas | ~100–300 | Gas plus wind/solar, falling coal |
| Fossil-heavy grids (gas and coal) | ~350–550 | Gas and coal baseload |
| Coal-dominated grids | ~600–900+ | High coal share |
| Global average | ~440–480 | Weighted by generation worldwide |

---

### Part 3: Carbon Accounting Standards for Electricity

#### 3.1 Scope 2 in the GHG Protocol

Under the Greenhouse Gas Protocol Scope 2 Guidance, organizations report purchased electricity emissions using two methods:

| Method | Emission factor used | Reflects |
| --- | --- | --- |
| Location-based | Average grid intensity where the consumption occurs | Physical grid mix |
| Market-based | Supplier-specific or contractual instrument factors (certificates, PPAs, supplier mix), or the residual mix where no instrument exists | Procurement choices |

$$E_{location} = \sum_{t} kWh_t \times CI_{grid,t}$$



$$E_{market} = \sum_{t} kWh_{covered,t} \times EF_{instrument} + \sum_{t} kWh_{uncovered,t} \times CI_{residual,t}$$

**Example**

A facility consumes 1,000,000 kWh per year. The regional grid average is 450 gCO₂e/kWh. Contractual instruments (zero-emission) cover 60% of consumption. The residual mix factor is 500 gCO₂e/kWh.

- Location-based: $1{,}000{,}000 \times 450 / 10^6 = 450$ tCO₂e
- Market-based: $400{,}000 \times 500 / 10^6 = 200$ tCO₂e

**Key Points**

- The two numbers answer different questions and are reported side by side.
- Annual matching of certificates to consumption can hide hourly mismatches (for example, solar certificates covering nighttime fossil consumption).

#### 3.2 Hourly Matching and 24/7 Carbon-Free Energy

Hourly (or sub-hourly) matching requires that each hour of consumption be matched with carbon-free generation in the same hour, ideally in the same grid region. The metric is often reported as a carbon-free energy (CFE) percentage:

$$CFE\% = \frac{\sum_t \min(Load_t,\; CFE_t)}{\sum_t Load_t} \times 100$$

where $CFE_t$ is the carbon-free energy procured or available for the site in hour $t$.

#### 3.3 Additionality and Claims

- **Additionality:** Whether a purchase causes new clean generation that would not otherwise exist.
- **Deliverability:** Whether the procured energy can physically reach the load (same grid or market boundary).
- **Temporal and geographic correlation:** The closer in time and place, the stronger the claim.

[Inference: rules for hourly matching and regional matching in major corporate reporting frameworks have been under revision; verify the current text of the relevant standard before reporting.]

---

### Part 4: Data Sources

| Source | Content | Notes |
| --- | --- | --- |
| Electricity Maps | Real-time and historical zone intensity (consumption and production based), forecasts | Commercial API with a free tier; methodology documented by the provider |
| WattTime | Marginal emissions rates and signals for automated load shifting | Commercial and nonprofit access tiers |
| UK Carbon Intensity API | Half-hourly forecast and actual intensity for Great Britain, with regional breakdown | Free public API |
| ENTSO-E Transparency Platform | Generation by type, load, cross-border flows for European TSOs | Raw inputs for custom calculations |
| U.S. EIA and EPA eGRID | U.S. generation by fuel, balancing-authority data, subregional emission rates | eGRID is typically published with a multi-year lag |
| Ember | Open global electricity data and annual analysis | Annual and monthly datasets |
| IEA | Country-level emission factors and electricity statistics | Some datasets are paywalled |

**Key Points**

- API endpoints, authentication methods, response schemas, and rate limits change; consult the provider documentation before building on them.
- Free datasets generally provide average, not marginal, intensity.

---

### Part 5: Practical Implementation

#### 5.1 Computing Intensity from a Generation Mix

**Example**

```python
FACTORS_G_PER_KWH = {
    "coal": 820,
    "gas": 490,
    "nuclear": 12,
    "wind": 11,
    "solar": 41,
}

def grid_intensity(mix_mwh: dict, factors: dict) -> float:
    """Average generation-based intensity in gCO2e/kWh.

    MWh * g/kWh = kg, so the ratio of sums is directly g/kWh.
    """
    total_energy = sum(mix_mwh.values())
    if total_energy == 0:
        raise ValueError("Total generation is zero")
    total_emissions = sum(mix_mwh[s] * factors[s] for s in mix_mwh)
    return total_emissions / total_energy

mix = {"coal": 30000, "gas": 40000, "nuclear": 10000, "wind": 12000, "solar": 8000}
print(round(grid_intensity(mix, FACTORS_G_PER_KWH), 1))
```

**Output**

```text
447.8
```

#### 5.2 Consumption-Based Intensity with Imports and Losses

**Example**

```python
def consumption_intensity(local_mwh, local_ci, imports, loss_fraction=0.0):
    """imports: list of (mwh, ci_g_per_kwh) tuples."""
    energy = local_mwh + sum(m for m, _ in imports)
    emissions = local_mwh * local_ci + sum(m * c for m, c in imports)
    return (emissions / energy) / (1.0 - loss_fraction)

print(round(consumption_intensity(600_000, 200, [(400_000, 500)]), 1))
print(round(consumption_intensity(600_000, 200, [(400_000, 500)], 0.06), 1))
```

**Output**

```text
320.0
340.4
```

#### 5.3 Estimating the Emissions of a Digital Workload

Operational emissions of a workload:

$$E = \sum_{t} P_t \,\Delta t \times PUE \times CI_t$$

where $P_t$ is IT power draw, $\Delta t$ the interval length, and $PUE$ the data center power usage effectiveness (total facility energy divided by IT equipment energy).

**Example**

A server draws 500 W for 10 hours with a PUE of 1.4:

$$\text{Energy} = 0.5 \text{ kW} \times 10 \text{ h} \times 1.4 = 7 \text{ kWh}$$

At 447.8 gCO₂e/kWh: $7 \times 447.8 = 3{,}134.6$ gCO₂e (about 3.13 kgCO₂e).

If the same job runs in a window averaging 150 gCO₂e/kWh: $7 \times 150 = 1{,}050$ gCO₂e. The reduction is $3134.6 - 1050 = 2084.6$ g, or about 66.5%.

[Inference: realized savings depend on forecast accuracy, whether average or marginal intensity is the right signal, and whether shifting changes the workload's energy use.]

#### 5.4 Carbon-Aware Scheduling: Finding the Lowest-Intensity Window

**Example**

```python
def best_window(forecast, slots_needed):
    """Return (start_index, average_intensity) of the lowest-average window.

    forecast: list of gCO2e/kWh values, one per time slot.
    """
    if slots_needed > len(forecast):
        raise ValueError("Window longer than forecast")
    best_i, best_avg = 0, float("inf")
    for i in range(len(forecast) - slots_needed + 1):
        avg = sum(forecast[i:i + slots_needed]) / slots_needed
        if avg < best_avg:
            best_i, best_avg = i, avg
    return best_i, best_avg

forecast = [320, 300, 260, 210, 180, 170, 190, 240]  # 30-minute slots
print(best_window(forecast, 3))
```

**Output**

```text
(4, 180.0)
```

#### 5.5 Fetching Public Intensity Data

**Example**

```python
import requests

# UK Carbon Intensity API (public, no key at time of writing; verify before use)
resp = requests.get(
    "https://api.carbonintensity.org.uk/intensity",
    headers={"Accept": "application/json"},
    timeout=10,
)
resp.raise_for_status()
point = resp.json()["data"][0]["intensity"]
print(point.get("forecast"), point.get("actual"), point.get("index"))
```

Behavior, schema, and availability of third-party APIs may change; validate field names against current documentation and handle missing `actual` values (often null for future periods).

#### 5.6 Computation Pipeline

```mermaid
flowchart TD
    A[Collect generation by fuel type per interval] --> B[Select emission factors: direct or lifecycle]
    B --> C[Compute generation-based intensity]
    C --> D{Include imports and exports?}
    D -- No --> F[Apply T and D loss adjustment]
    D -- Yes --> E[Attribute import intensity by flow tracing or import weighting]
    E --> F
    F --> G[Publish gCO2e per kWh with time resolution and boundary metadata]
    G --> H{Intended use}
    H -- Inventory reporting --> I[Use average intensity location-based or market-based]
    H -- Load shifting decisions --> J[Prefer marginal signal if available]
```

---

### Part 6: Variability Drivers

| Driver | Effect on intensity | Timescale |
| --- | --- | --- |
| Solar generation | Lowers midday intensity | Hourly, seasonal |
| Wind variability | Lowers intensity in windy periods; wind lulls raise it | Hours to days |
| Demand peaks | Bring marginal fossil units online | Hourly, seasonal |
| Hydrological conditions | Dry years raise fossil share in hydro-heavy systems | Seasonal, annual |
| Fuel and carbon prices | Shift coal-to-gas merit order | Weeks to years |
| Plant outages and maintenance | Remove low-carbon or dispatchable capacity | Days to months |
| Interconnector flows | Import cleaner or dirtier power | Hourly |
| Curtailment | Wastes renewable output, raising effective intensity | Hourly |

---

### Part 7: Pathways to Lower Grid Carbon Intensity

| Lever | Mechanism |
| --- | --- |
| Renewable expansion | Wind, solar, and hydro displace fossil generation |
| Firm low-carbon supply | Nuclear, geothermal, and (where applicable) fossil generation with carbon capture provide dispatchable low-carbon power |
| Storage | Batteries, pumped hydro, and other storage shift energy from surplus to scarce periods |
| Transmission and interconnection | Share resources across regions to reduce curtailment and smooth variability |
| Demand flexibility | Shift or shed load in response to price or carbon signals |
| Electrification of end uses | Moves emissions from on-site fuel combustion to the grid; benefit grows as the grid decarbonizes |
| Efficiency | Reduces total energy required |
| Grid-forming inverters and system services | Maintain stability as synchronous generation declines |

---

### Part 8: Limitations and Common Pitfalls

1. **Boundary mismatch:** Comparing a direct-emissions figure with a lifecycle figure, or a generation-based value with a consumption-based one.
2. **Average vs. marginal confusion:** Using average intensity to claim avoided emissions from small load changes.
3. **Temporal mismatch:** Applying an annual factor to hourly loads, or vice versa.
4. **Geographic mismatch:** Using a national factor for a region with a very different local mix.
5. **Forecast error:** Scheduling against forecasts that may differ materially from realized intensity.
6. **Rebound effects:** Cheap low-carbon windows may encourage additional consumption.
7. **Data latency and revisions:** Official statistics are often revised after initial publication.
8. **Certificate double counting:** The same renewable attribute claimed by more than one party.
9. **Embodied emissions ignored:** Operational intensity does not capture manufacturing emissions of devices and generation equipment.

---

**Key Points**

- Grid carbon intensity is the emissions-weighted average of the electricity sources serving demand, expressed in gCO₂e/kWh, and it varies by hour, season, and location.
- Generation-based, consumption-based, direct, and lifecycle figures answer different questions and must not be mixed.
- Average intensity supports inventories and Scope 2 reporting; marginal intensity better supports decisions about shifting or adding load.
- Location-based and market-based Scope 2 methods are reported together because they reflect physical grid mix and procurement choices respectively.
- Carbon-aware scheduling can reduce operational emissions of flexible workloads, with benefits that depend on signal quality and data accuracy.

**Conclusion**

Understanding how electricity grids balance supply and demand, and how emissions are attributed to the electricity they deliver, is foundational to measuring and reducing the footprint of digital systems. Accurate work requires explicit choices about boundary, time resolution, and method, and transparent reporting of those choices so figures are comparable and defensible.

**Related Topics**

- Marginal Emissions Rates and Locational Marginal Emissions
- GHG Protocol Scope 2 Guidance and Residual Mix Calculation
- 24/7 Carbon-Free Energy Matching and Granular Certificates
- Carbon-Aware Computing and Temporal/Spatial Workload Shifting
- Power Usage Effectiveness and Data Center Energy Metrics
- Demand Response and Flexibility Markets
- Grid-Scale Energy Storage and Curtailment
- Power Purchase Agreements and Additionality
- Life Cycle Assessment of Generation Technologies
- Electricity Market Design and Merit Order Dispatch