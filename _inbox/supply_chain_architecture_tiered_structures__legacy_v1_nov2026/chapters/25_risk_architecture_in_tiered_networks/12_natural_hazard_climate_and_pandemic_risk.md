## Natural Hazard, Climate and Pandemic Risk


### Overview

**Natural hazard, climate, and pandemic risk** is the exposure of a supply network to physical and biological events that damage facilities, disable infrastructure, remove workers, or interrupt transport. These events are not caused by human counterparties. They have no intent, no negotiation, and no regulatory reversibility, but they do have statistical structure: frequencies, footprints, intensities, and durations that can be modeled.

Three families are covered here:

- **Natural hazards (acute perils):** earthquakes, tsunamis, volcanic eruptions, floods, tropical cyclones, severe storms, wildfires, heat waves, cold snaps, and drought.
- **Climate risk:** the combination of **physical risk** (acute events and chronic shifts such as sea-level rise, heat stress, and water scarcity made more likely or severe by a changing climate) and **transition risk** (cost, policy, technology, and market changes from decarbonization).
- **Pandemic and epidemic risk:** human, animal, and plant disease events that remove labor, close borders and ports, distort demand, and trigger trade restrictions.

In a tiered structure, the focal firm (OEM or brand owner) contracts with Tier-1 suppliers, who contract with Tier-2 suppliers, and so on to raw materials. The focal firm typically sees only the first link, while physical dependency runs through every tier. A flooded Tier-3 chemical plant can halt an OEM assembly line without the OEM knowing the plant exists.

**Key Points**

- Impact is a function of **hazard**, **exposure** (what is in the footprint), and **vulnerability** (how badly it is damaged and how long recovery takes), not of event magnitude alone.
- Natural hazards are **geographically correlated**. One event can disable every node inside its footprint at once, so independent-looking suppliers can fail together.
- The decisive comparison is **time-to-survive** versus **time-to-recover**, not the probability of the event alone.
- Climate change makes historical frequencies an unreliable guide (nonstationarity), and pandemics break the assumption that disruptions are local.

### Core Concepts

**Risk equation.** A standard catastrophe-risk decomposition expresses risk as the product of three components:

$$R = H \times E \times V$$

where $H$ is hazard (the probability and intensity of the event at a location), $E$ is exposure (the value, capacity, or flow located in the footprint), and $V$ is vulnerability (the damage and downtime resulting from a given intensity). Supply networks add a fourth layer, **propagation**, which converts local downtime at one node into performance loss at other nodes.

**Return period and exceedance probability.** An event with return period $T$ years has annual probability $1/T$. The probability of at least one occurrence in $n$ years is:

$$P_n = 1 - \left(1 - \frac{1}{T}\right)^n$$

**Example**

For a 100-year flood affecting a supplier site:

- Over 10 years: $P_{10} = 1 - 0.99^{10} \approx 9.6\%$
- Over a 25-year facility life: $P_{25} = 1 - 0.99^{25} \approx 22.2\%$

A "100-year" event is not rare over a facility's planning horizon, and the probability applies independently each year.

**Time-to-survive and time-to-recover.** Time-to-recover ($\text{TTR}$) is how long a node needs to return to full supply capability. Time-to-survive ($\text{TTS}$) is how long the downstream network can keep operating at target performance without that node, determined by inventory, alternate sources, and flexible capacity. The exposure window is:

$$E_w = \max(0,\ \text{TTR} - \text{TTS})$$

A node is a performance vulnerability when $\text{TTR} > \text{TTS}$.

### Hazard Taxonomy and Characteristics

| Hazard class | Examples | Onset and warning | Typical footprint | Network-relevant property |
| --- | --- | --- | --- | --- |
| Geophysical | Earthquake, tsunami, volcanic ash | Sudden, seconds to none for quakes; hours for tsunami | Tens to hundreds of km | Specialized fabs and precision plants have long requalification times |
| Hydrological | River and coastal flood, flash flood, drought, low river water | Hours to days for floods; months for drought | River basin, delta, or coastal zone | Industrial estates cluster on floodplains; low water limits barge draft |
| Meteorological | Tropical cyclone, severe convective storm, winter storm, extreme heat | Days of forecast for cyclones; hours for convective storms | Hundreds of km for cyclones | Power-grid and port outages outlast direct damage |
| Climatological | Wildfire, prolonged heat, water stress | Seasonal build-up | Regional | Labor productivity, cooling water, and power rationing |
| Biological (human) | Epidemic, pandemic | Weeks to months, with accelerating spread | Local to global | Hits labor, demand, borders, and logistics simultaneously |
| Biological (animal, plant) | Avian influenza, African swine fever, crop disease | Weeks | Regional to national | Triggers culling, trade bans, and import restrictions |
| Space and other | Geomagnetic storms, ash clouds | Hours to days | Continental | Grid and aviation disruption |

**Key Points**

- Warning time determines which mitigations work. Cyclones allow pre-positioned inventory and evacuation. Earthquakes allow none, so structural resilience and buffers must already be in place.
- Slow-onset hazards (drought, water stress, sea-level rise) rarely appear as discrete events in loss history, so event-based models understate them.

### Why Tiered Networks Amplify Natural Hazard Exposure

| Structural property | Effect on exposure |
| --- | --- |
| Limited multi-tier visibility | The focal firm does not know that several Tier-1 suppliers draw on the same sub-tier site |
| Geographic clustering of specialized industries | One metropolitan area or industrial estate may host most global capacity for a component |
| Lean inventories | Short $\text{TTS}$ turns a regional outage into a stockout within days |
| Single-site specialization | A sole-source node has no substitute while it is down |
| Shared infrastructure | Power, water, ports, rail, and rivers serve many nodes at once |
| Long requalification | Even undamaged alternates cannot be used until approved |
| Correlated hazards | A typhoon or heat wave can hit several Asian assembly sites in the same week |
| Contingent exposure | Insurance and contracts often cover direct sites better than sub-tier dependencies |

### Diagram: Regional Hazard Footprints Across a Tiered Network

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" aria-label="Regional hazard footprints across a tiered network">
<title>Regional Hazard Footprints Across a Tiered Network (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Regional Hazard Footprints Across a Tiered Network (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#374151">
<text x="110" y="50">Tier 3</text>
<text x="290" y="50">Tier 2</text>
<text x="470" y="50">Tier 1</text>
<text x="670" y="50">OEM</text>
</g>
<rect x="10" y="60" width="575" height="135" rx="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="20" y="77" font-family="sans-serif" font-size="11" font-weight="bold" fill="#7f1d1d">Region A: seismic and typhoon footprint</text>
<rect x="10" y="205" width="575" height="85" rx="10" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="20" y="221" font-family="sans-serif" font-size="11" font-weight="bold" fill="#78350f">Region B: hurricane and flood footprint</text>
<rect x="10" y="300" width="575" height="85" rx="10" fill="#d1fae5" stroke="#047857" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="20" y="316" font-family="sans-serif" font-size="11" font-weight="bold" fill="#064e3b">Region C: low modeled hazard</text>
<g stroke="#475569" stroke-width="1.5" fill="none" marker-end="url(#arrh)">
<line x1="175" y1="122" x2="223" y2="122" />
<line x1="355" y1="122" x2="403" y2="122" />
<line x1="535" y1="122" x2="603" y2="205" />
<line x1="355" y1="250" x2="410" y2="144" />
<line x1="175" y1="347" x2="223" y2="347" />
<line x1="355" y1="347" x2="403" y2="347" />
<line x1="535" y1="347" x2="603" y2="222" />
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111827">
<rect x="45" y="100" width="130" height="44" rx="6" fill="#ffffff" stroke="#b91c1c" stroke-width="2" />
<text x="110" y="119"><tspan x="110">Substrate</tspan><tspan x="110" dy="14">supplier</tspan></text>
<rect x="225" y="100" width="130" height="44" rx="6" fill="#ffffff" stroke="#b91c1c" stroke-width="2" />
<text x="290" y="119"><tspan x="290">Fab</tspan><tspan x="290" dy="14">(sole source)</tspan></text>
<rect x="405" y="100" width="130" height="44" rx="6" fill="#ffffff" stroke="#b91c1c" stroke-width="2" />
<text x="470" y="119"><tspan x="470">Assembly</tspan><tspan x="470" dy="14">plant</tspan></text>
<rect x="225" y="235" width="130" height="44" rx="6" fill="#ffffff" stroke="#b45309" stroke-width="2" />
<text x="290" y="254"><tspan x="290">Resin</tspan><tspan x="290" dy="14">producer</tspan></text>
<rect x="45" y="325" width="130" height="44" rx="6" fill="#ffffff" stroke="#047857" stroke-width="2" />
<text x="110" y="344"><tspan x="110">Alternate</tspan><tspan x="110" dy="14">substrate</tspan></text>
<rect x="225" y="325" width="130" height="44" rx="6" fill="#ffffff" stroke="#047857" stroke-width="2" />
<text x="290" y="344"><tspan x="290">Alternate fab</tspan><tspan x="290" dy="14">(not qualified)</tspan></text>
<rect x="405" y="325" width="130" height="44" rx="6" fill="#ffffff" stroke="#047857" stroke-width="2" />
<text x="470" y="344"><tspan x="470">Assembly plant</tspan><tspan x="470" dy="14">(alternate)</tspan></text>
<rect x="605" y="190" width="130" height="44" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="670" y="216">OEM</text>
</g>
<text x="20" y="408" font-family="sans-serif" font-size="11" fill="#374151">One event footprint can disable every node inside its band at once, so tiers that look independent on paper fail together.</text>
</svg>

### Climate Risk

#### Physical Risk

**Acute physical risk** is the change in frequency or severity of discrete events (cyclone intensity, extreme rainfall, heat waves, wildfire). **Chronic physical risk** is a gradual shift in baseline conditions: sea-level rise, rising mean temperature, changing rainfall patterns, and water stress.

| Channel | Supply-chain mechanism | Example exposure |
| --- | --- | --- |
| Extreme heat | Reduced labor productivity, power rationing, equipment derating, rail and road damage | Outdoor labor in agriculture and construction, energy-intensive manufacturing |
| Water stress and drought | Process-water shortages, reduced hydropower, low river levels that cut barge loads | Semiconductors, textiles, beverages, chemicals, inland waterway shipping |
| Flooding | Plant inundation, road and rail washouts, port closures | Industrial estates on floodplains, coastal terminals |
| Sea-level rise and storm surge | Chronic port and coastal-plant exposure, rising insurance cost | Low-lying ports and coastal assembly sites |
| Wildfire and smoke | Direct damage, evacuations, grid shutoffs, air-quality shutdowns | Forestry, mining, and manufacturing near forests |
| Shifting growing conditions | Yield changes, crop quality, geographic shift of production | Coffee, cocoa, grain, cotton |

**Nonstationarity.** Hazard frequency estimated from historical records assumes the climate is statistically stable. When frequency is trending, historical return periods understate current risk.

**Example**

A site historically has a 100-year flood ($T = 100$). If climate change doubles the frequency, the effective return period becomes 50 years:

- Over 25 years, historical estimate: $1 - 0.99^{25} \approx 22.2\%$
- Over 25 years, adjusted estimate: $1 - 0.98^{25} \approx 39.7\%$

The frequency change in this illustration is an assumed input, not a forecast for any specific location. Real adjustments come from regional hazard models and vary by peril and place.

#### Transition Risk

Transition risk arises from the shift to a lower-carbon economy:

- **Policy and legal:** carbon pricing, border carbon adjustments, emissions-reporting mandates, efficiency standards, bans on specific products or processes.
- **Technology:** substitution of carbon-intensive inputs, stranded assets, capital expenditure for decarbonization.
- **Market:** shifts in customer demand and in commodity and energy prices.
- **Reputational:** investor, customer, and public scrutiny of emissions in the supply base.

Transition risk is passed up the tiers as a cost and data burden. Carbon-intensive Tier-2/3 producers of steel, aluminum, cement, chemicals, and fertilizer face the highest cost pressure.

**Example**

A material has embedded emissions of 1.8 tonnes CO₂e per tonne and a market price of $900 per tonne. With an illustrative carbon price of $80 per tonne CO₂e:

$$\Delta C = e \times p_c = 1.8 \times 80 = \$144 \text{ per tonne}$$

This is a 16% cost increase ($144 / 900$) if the full carbon cost is passed through. The result depends on the actual carbon price, the covered emissions scope, free-allocation rules, and contract pass-through terms.

#### Climate Scenario Analysis

A standard workflow translates climate scenarios into network impact:

1. **Identify hazards and time horizons** (short, roughly 0 to 5 years; medium, 5 to 15; long, 15 to 30 or more).
2. **Select scenarios** (for example, emissions pathways from the IPCC and transition pathways from the Network for Greening the Financial System).
3. **Downscale hazard intensity** to each site's coordinates.
4. **Translate to operational impact** (downtime, yield, labor hours, transport delay).
5. **Translate to financial impact** (lost margin, capital cost, insurance cost, carbon cost).
6. **Test adaptation options** (relocation, hardening, diversification, buffers).
7. **Disclose and monitor** against the applicable reporting framework.

Model uncertainty grows with horizon, and downscaled projections for individual sites are less reliable than regional trends [Inference]. Scenario outputs support planning ranges, not point forecasts.

### Pandemic and Epidemic Risk

#### Transmission Mechanisms in Supply Networks

| Channel | Mechanism | Direction |
| --- | --- | --- |
| Labor absence | Illness, caregiving, quarantine reduce plant, warehouse, port, and trucking staffing | Supply side, at every tier |
| Mandated closure | Lockdowns, curfews, border or port closures | Supply side, and logistics |
| Demand shift | Sudden drops in some categories and surges in others, with forecast distortion upstream | Demand side, propagating up the tiers |
| Logistics disruption | Container and air-freight imbalance, port congestion, crew-change limits | Lateral across all tiers |
| Trade restrictions | Export bans on medical goods, food, or pharmaceuticals; import controls on animal products | Cross-border |
| Input scarcity | Shortages of test kits, protective gear, or key materials | Cross-tier |
| Financial stress | Customer insolvency, delayed payments, tightening trade credit | Bidirectional |
| Behavioral change | Lasting shifts in work, shopping, and travel patterns | Demand, long-term |

#### Epidemic Dynamics

The compartmental **SIR model** divides a population of size $N$ into susceptible ($S$), infectious ($I$), and recovered ($R$):

$$\frac{dS}{dt} = -\beta \frac{S I}{N}, \qquad \frac{dI}{dt} = \beta \frac{S I}{N} - \gamma I, \qquad \frac{dR}{dt} = \gamma I$$

The basic reproduction number is $R_0 = \beta / \gamma$. Early in an outbreak the infectious count grows at rate $r = \beta - \gamma$, with doubling time $t_d = \ln 2 / r$.

**Example**

With $R_0 = 2.5$ and a mean infectious period of 7 days ($\gamma = 1/7 \approx 0.143$ per day):

$$\beta = R_0 \gamma \approx 0.357, \qquad r = \beta - \gamma \approx 0.214 \text{ per day}, \qquad t_d = \frac{\ln 2}{0.214} \approx 3.2 \text{ days}$$

Early growth is rapid, which is why the window for planning is short. A simple homogeneous model like this ignores age structure, contact networks, behavior change, immunity, and interventions, so it illustrates dynamics and is not a forecast.

#### Capacity Model for a Network under Pandemic Conditions

A node's available capacity can be modeled as:

$$C_i(t) = C_i^{0}\,\bigl(1 - a_i(t)\bigr)\bigl(1 - \ell_i(t)\bigr)$$

where $a_i(t)$ is the absenteeism fraction and $\ell_i(t)$ is the fraction of capacity closed by mandate. For a serial chain, throughput is limited by the tightest node:

$$\Theta = \min_i \frac{C_i(t)}{C_i^{0}}$$

**Example**

A Tier-2 plant faces 15% absenteeism and a 25% mandated capacity reduction:

$$\frac{C}{C^0} = (1 - 0.15)(1 - 0.25) = 0.6375$$

If the Tier-3 and Tier-1 nodes run at 0.90 and 0.80 of capacity, then $\Theta = \min(0.90,\ 0.6375,\ 0.80) = 0.6375$, so the Tier-2 plant is the bottleneck.

**Time-to-survive under partial capacity.** If inventory $I$ is measured in units and $D$ is daily demand:

$$\text{TTS} = \frac{I}{(1 - \Theta)\,D}$$

With inventory equal to 30 days of demand, $\text{TTS} = 30 / 0.3625 \approx 83$ days. Partial capacity loss stretches survival time compared with a full stoppage, but pandemic duration (months to years) can still exceed it.

#### How Pandemics Differ from Localized Disasters

- **Global and simultaneous:** many nodes in many regions are impaired at once, so regional diversification offers less protection.
- **Prolonged and multi-wave:** inventory sized for weeks of site outage is inadequate for months of reduced capacity.
- **Two-sided:** supply and demand shocks occur together, and demand distortion travels up the tiers.
- **Policy-mediated:** government responses (closures, export bans, border measures) often matter as much as the disease itself.
- **Variable severity:** impact depends on the pathogen, transmissibility, severity, and countermeasures, so scenarios should span mild to severe cases.

#### Animal and Plant Disease

Animal disease (for example, avian influenza or African swine fever) acts through culling, movement restrictions, regionalization of trade bans, and import suspensions, which can remove supply from affected regions abruptly. Plant disease and pests reduce yields and can trigger phytosanitary import restrictions. Food and agricultural networks should treat these as distinct scenarios, because trade bans can apply to a whole country even when infection is regional.

### Current Conditions Snapshot (as of 8 November 2026)

Conditions in this area change quickly. The table is a dated snapshot for building and testing scenarios. Confirm current values against the issuing agencies (NOAA, the Panama Canal Authority, WHO) before acting.

| Domain | Status snapshot | Supply-chain implication |
| --- | --- | --- |
| El Niño | NOAA declared El Niño conditions in June 2026. NOAA put the probability of a very strong event during the 2026-27 northern autumn and winter above 90%, and the chance of a historic event in October to December at 69%. | Treat a very strong El Niño as the base scenario for late 2026 and early 2027 planning |
| Panama Canal | The Panama Canal Authority first reduced the Neopanamax draft limit from 50 to 49.5 feet on 3 July. It then set 48 feet from 26 August and 47.5 feet from 3 September. Daily transits were cut from 36 to 32 in September, with an average of 29.5 planned from October. The authority reversed an earlier pledge not to limit vessel passage. | Lower draft cuts vessel loads and lower slot counts cut capacity. Plan alternative routings and surcharge exposure |
| Canal history | The 2023 to 2024 drought cut daily transits to as few as 24 and drafts below 44 feet. | A reference severity case for stress tests |
| Carrier response | Container lines were reported to be raising Panama-related charges. | Landed-cost models should include routing and surcharge scenarios |
| Atlantic hurricanes | El Niño tends to suppress Atlantic hurricane formation through increased wind shear, so the Atlantic is the one basin where conditions ease. | Lower Atlantic cyclone risk does not remove it. Pacific cyclone and flood risk can rise [Inference] |
| Rhine low water | One trade-press analysis reported record-low gauges at Kaub and Cologne, with draft restrictions and higher freight costs expected through October. [Unverified: confirm current gauge levels with the waterway authorities] | Inland barge capacity for bulk and chemicals may be constrained |
| Avian influenza | WHO counted 1,000 human H5N1 cases and 479 deaths from 2003 to 8 May 2026, and reported no sustained human-to-human transmission linked to recent H5 infections. The overall pandemic risk associated with A(H5) was assessed as not significantly changed. | Low current pandemic probability but a high-consequence tail. Animal outbreaks still drive trade bans |
| Pandemic governance | The WHO Pandemic Agreement, adopted in May 2025, cannot come into effect without agreement on the pathogen access and benefit-sharing (PABS) annex. The May 2026 World Health Assembly agreed that negotiations continue, with the outcome going to the 2027 Assembly or an earlier special session. | Global coordination mechanisms for pathogen sharing and countermeasure distribution remain incomplete |
| Climate disclosure | As of 22 April 2026, 28 jurisdictions had adopted the ISSB standards, with 12 more planning to. California's air regulator adopted its initial SB 253 regulation on 26 February 2026, and SB 261 was paused pending a Ninth Circuit ruling. The US SEC proposed rescinding its climate rules in full on 29 May 2026. Reported SB 253 deadlines have varied across sources [Unverified: confirm current dates with the regulator] | Supply-chain emissions data requests continue to flow down the tiers even where direct legal scope is narrow [how el nino 2026 could reshape global shipping operations +16](https://www.ajot.com/news/how-el-nino-2026-could-reshape-global-shipping-operations) |

### Quantitative Methods

#### Annual Average Loss and Exceedance Curves

A **catastrophe model** represents risk as an **event set**. Each event $e$ has an annual rate $\lambda_e$, a footprint (the nodes affected), and a loss $L_e$ after applying vulnerability and buffers. Two standard outputs are:

$$\text{AAL} = \sum_e \lambda_e L_e$$

and the **occurrence exceedance curve**, the annual rate of events with loss at least $x$:

$$\text{OEP}(x) = \sum_{e:\,L_e \ge x} \lambda_e$$

The "1-in-$T$" occurrence loss is the loss at which $\text{OEP}(x) = 1/T$. The **probable maximum loss (PML)** at a return period is a point on this curve. The expected annual loss hides the tail, so both must be reported.

#### Node Loss with Buffers

For a node with margin at risk $m$ per day, buffer (time-to-survive coverage) $b$ days, and event downtime $d$ days:

$$L = m \cdot \max(0,\ d - b)$$

This treats each node independently and ignores substitution between nodes, so it is a conservative first screen. Real networks may recover faster through alternates or slower through knock-on effects.

#### Parametric Risk Transfer

A parametric contract pays on a measured index (wind speed, rainfall, earthquake magnitude) rather than on assessed loss. A linear payout between attachment $x_0$ and exhaustion $x_1$ with limit $L_{\max}$ is:

$$\text{Payout} = L_{\max}\cdot\min\!\left(1,\ \max\!\left(0,\ \frac{x - x_0}{x_1 - x_0}\right)\right)$$

**Example**

With attachment at 150 km/h, exhaustion at 220 km/h, and a $10M limit, a measured wind speed of 190 km/h pays $10 \times 40/70 \approx \$5.71\text{M}$. The payout is fast and objective, but it carries **basis risk**: the index at the measurement station may differ from the actual damage at the insured site.

### Practical Simulation: Event-Based Loss Model with Buffers

The program below computes AAL and an occurrence exceedance curve for a toy network with a Tier-3 mine, two Tier-2 suppliers, and two Tier-1 assembly plants. It includes one correlated event (a typhoon affecting two nodes) and tests the effect of adding buffer inventory. Node losses are summed and substitution between nodes is ignored, so results show structural sensitivity only, and real behavior may differ.

**Example**

```python
NODES = {  # node: (margin_lost_$k_per_day, buffer_days)
    "T2_Fab_TW":   (300, 14),
    "T2_Resin_TX": (120, 30),
    "T1_Assy_VN":  (200, 10),
    "T1_Assy_MX":  (150, 10),
    "T3_Mine_CL":  (80, 45),
}

EVENTS = {  # event: (annual_rate, {node: downtime_days})
    "E1_TW_Quake":        (0.02, {"T2_Fab_TW": 60}),
    "E2_Gulf_Hurricane":  (0.05, {"T2_Resin_TX": 45}),
    "E3_Mekong_Flood":    (0.04, {"T1_Assy_VN": 25}),
    "E4_Chile_Quake":     (0.03, {"T3_Mine_CL": 70}),
    "E5_MX_Heat_Drought": (0.12, {"T1_Assy_MX": 12}),
    "E6_Pacific_Typhoon": (0.08, {"T2_Fab_TW": 10, "T1_Assy_VN": 22}),
}


def event_loss(downtimes, extra_buffer=0):
    """Loss in $M: margin * days of outage beyond buffer, summed over nodes."""
    total = 0.0
    for node, days in downtimes.items():
        margin, buf = NODES[node]
        total += margin * max(0, days - (buf + extra_buffer))
    return total / 1000.0


def analyze(extra_buffer=0):
    rows = [(n, r, event_loss(d, extra_buffer)) for n, (r, d) in EVENTS.items()]
    aal = sum(r * l for _, r, l in rows)
    rows.sort(key=lambda x: -x[2])          # largest loss first
    cum, curve = 0.0, []
    for n, r, l in rows:
        cum += r                             # cumulative exceedance rate
        curve.append((n, l, cum))
    return aal, curve


def loss_at(curve, return_period):
    threshold = 1.0 / return_period
    ok = [l for _, l, c in curve if c <= threshold + 1e-9]
    return min(ok) if ok else 0.0


aal, curve = analyze()
print(f"AAL (base): ${aal:.3f}M")
for n, l, c in curve:
    print(f"{n:<20} loss ${l:>5.1f}M  exceed rate {c:.2f}  return period {1/c:>5.1f} yr")
print(f"1-in-10 occurrence loss: ${loss_at(curve, 10):.1f}M")
print(f"1-in-20 occurrence loss: ${loss_at(curve, 20):.1f}M")

aal2, _ = analyze(extra_buffer=14)
print(f"AAL (+14 days buffer): ${aal2:.3f}M  (reduction {100*(1-aal2/aal):.1f}%)")
```

**Output**

```text
AAL (base): $0.774M
E1_TW_Quake          loss $ 13.8M  exceed rate 0.02  return period  50.0 yr
E3_Mekong_Flood      loss $  3.0M  exceed rate 0.06  return period  16.7 yr
E6_Pacific_Typhoon   loss $  2.4M  exceed rate 0.14  return period   7.1 yr
E4_Chile_Quake       loss $  2.0M  exceed rate 0.17  return period   5.9 yr
E2_Gulf_Hurricane    loss $  1.8M  exceed rate 0.22  return period   4.5 yr
E5_MX_Heat_Drought   loss $  0.3M  exceed rate 0.34  return period   2.9 yr
1-in-10 occurrence loss: $3.0M
1-in-20 occurrence loss: $13.8M
AAL (+14 days buffer): $0.232M  (reduction 70.0%)
```

**Interpretation**

- The Taiwan earthquake is a low-probability, high-severity event that dominates the tail. A single sole-source Tier-2 fab with only 14 days of cover produces a loss several times larger than any other event.
- The Pacific typhoon is a **correlated** event that touches two nodes. The fab's buffer absorbs its short outage, but the assembly plant in Vietnam still loses margin, which shows how footprint-based modeling captures joint exposure that node-by-node views miss.
- Adding 14 days of buffer cuts AAL by about 70% because many events are short relative to the added cover. Buffer is cost-effective against frequent short outages.
- Buffer helps much less against long-outage tails: the earthquake loss falls only from $13.8M to $9.6M, which is why pre-qualifying an alternate fab matters for events where $\text{TTR}$ is many months.
- The model assumes independent node losses, deterministic downtimes, and no substitution. Production models use stochastic downtime distributions, network substitution, and uncertainty in rates and vulnerability.

### Diagram: Hazard Risk Assessment and Response Workflow

```mermaid
flowchart TD
    A["Geocode every site: Tier-1 to Tier-N plants, warehouses, ports, utilities"] --> B["Overlay hazard data: quake, flood, cyclone, wildfire, heat, water stress, disease hotspots"]
    B --> C["Define event set: annual rates, footprints, intensity, duration"]
    C --> D["Estimate vulnerability: damage ratio, downtime, labor availability"]
    D --> E["Propagate through network: capacity, substitution, buffers"]
    E --> F{"Downtime exceeds time-to-survive?"}
    F -- "Yes" --> G["Quantify loss: lost margin, penalties, expedite cost, lost sales"]
    F -- "No" --> H["Absorbed: cost of buffer draw-down only"]
    G --> I["Aggregate: AAL, exceedance curve, PML by footprint"]
    H --> I
    I --> J["Select mitigation: diversify, buffer, harden, insure, contract"]
    J --> K["Set triggers: forecasts, gauge levels, case counts, advisories"]
    K --> L["Monitor and re-run when network, hazard data, or climate outlook changes"]
    L --> B
```

### Mitigation Architecture

**Visibility and data**

- Geocode every critical site at every tier, including utilities, ports, and rail links the site depends on. An N-tier map (a map of suppliers beyond Tier-1, extending toward raw materials) is the basis for any footprint analysis.
- Overlay hazard layers (seismic, flood, cyclone, wildfire, heat, water stress) and track **how many critical nodes share each footprint**.
- Ask critical suppliers for their own site lists, backup power and water arrangements, and recovery-time estimates.

**Structural resilience**

- **Geographic diversification** of critical inputs, verified to be independent of shared hazard footprints and shared infrastructure through the sub-tier.
- **Pre-qualified alternates** to shorten $\text{TTR}$. An alternate that is not qualified does not reduce exposure for long outages.
- **Buffer inventory and safety stock** sized against $\text{TTR}$ for each critical input, positioned outside the hazard footprint of the source.
- **Site hardening:** elevating equipment above flood levels, seismic bracing, redundant power and water supply, wildfire defensible space.
- **Flexible capacity and design:** multi-site production, common platforms, and design for part interchangeability.

**Operational response**

- **Trigger-based playbooks** keyed to forecasts and gauges (cyclone track, river level, canal draft notices, heat advisories, case counts), with named owners and decision rights.
- **People safety first:** evacuation plans, communication channels, and return-to-work protocols.
- **Pandemic playbooks:** cross-training, split shifts, remote work for eligible functions, health protocols, and prioritization rules for scarce supply.
- **Logistics flexibility:** alternative routes, modes, and ports, with pre-agreed rerouting rules when canal or river limits tighten.

**Contractual**

- **Force majeure clauses** that specify covered natural hazards and epidemics, notification deadlines, mitigation duties, and allocation of scarce supply.
- **Supply allocation priority**, safety-stock obligations, and step-in or alternate-source rights.
- **Business continuity requirements** for critical suppliers, with testing evidence and audit rights.
- Explicit treatment of **freight, surcharge, and routing cost** changes.

**Financial and risk transfer**

- **Property and business interruption insurance** for owned sites, and **contingent business interruption** for named supplier and customer locations. Check whether cover requires physical damage, whether sub-tier suppliers are included, and what waiting periods, sublimits, and exclusions (including epidemic exclusions) apply.
- **Parametric cover** for fast liquidity after a defined index event, with attention to basis risk.
- **Catastrophe bonds and captive structures** for large aggregate exposures.
- **Liquidity buffers** to fund expedite costs and prepayments during recovery.

**Climate adaptation and transition**

- Embed climate scenarios into site selection, capital planning, and supplier selection.
- Engage high-emission suppliers on decarbonization and data quality, and include carbon-cost clauses in long-term contracts.
- Align emissions and climate-risk data collection with the reporting frameworks that apply to the firm and its customers.

**Governance**

- Assign an owner for cross-tier hazard risk, because procurement, operations, risk, insurance, and sustainability each see only part of it.
- Run annual scenario exercises: regional quake, cyclone landfall, canal restriction, multi-month pandemic, and a prolonged heat and drought season.
- Track leading indicators (inventory cover, supplier recovery plans, hazard forecasts) alongside lagging loss data.

### Indicative Recovery Times by Hazard

These ranges are illustrative [Inference] and vary widely by industry, site, and event severity.

| Hazard | Typical node downtime range | Leading mitigations |
| --- | --- | --- |
| Earthquake (precision manufacturing) | Weeks to many months | Alternate qualified source, seismic design, buffer inventory |
| Tropical cyclone | Days to several weeks, longer if grid or port is damaged | Pre-positioned stock, hardened sites, port alternatives |
| Flood | Weeks to months | Elevation, relocation, flood barriers, alternate sites |
| Drought or low water | Seasonal, months | Water recycling, modal shift, route alternatives |
| Heat wave | Days to weeks | Cooling capacity, shift scheduling, power backup |
| Wildfire | Days to weeks, longer if grid or road is cut | Defensible space, alternate logistics, backup power |
| Pandemic | Months to years in waves | Cross-training, diversified regions, long-lead inventory, demand-planning flexibility |

### Historical Cases

These events are widely reported. Figures and attributions vary by source, so they are given only at an approximate level.

- **Tohoku earthquake and tsunami (2011):** Damage to Japanese microcontroller and materials plants disrupted automotive and electronics production worldwide, because many Tier-1 suppliers relied on the same sub-tier sources.
- **Thailand floods (2011):** Industrial estates were inundated and hard-disk-drive and component output was disrupted, affecting computer makers with no direct relationship to the flooded factories.
- **Hurricane Maria and Puerto Rico (2017):** Damage to medical manufacturing on the island contributed to intravenous-fluid shortages in the United States, which illustrates geographic concentration of a critical product.
- **Hurricane Harvey (2017) and the Texas winter storm (February 2021):** Gulf Coast petrochemical shutdowns restricted plastic resin and chemical supply, and the 2021 storm also halted several semiconductor plants because of grid and water loss.
- **Taiwan drought (2021) and the Sichuan heat wave (2022):** Water scarcity and hydropower-driven power rationing constrained semiconductor and other manufacturing, showing slow-onset climate exposure of power and water.
- **COVID-19 (2020 to 2022):** Plant closures, port outbreaks and congestion, labor shortages, demand whiplash, and export restrictions on medical goods affected virtually all networks at once.
- **Panama Canal drought (2023 to 2024):** Low water in the canal's reservoir forced draft and transit limits and rerouting, an example of climate-linked logistics constraint.
- **African swine fever and avian influenza outbreaks:** Culling and trade bans reshaped regional protein supply and import flows, which shows how animal disease creates rapid, border-based supply shocks.

### Metrics and Indicators

| Metric | Definition | Use |
| --- | --- | --- |
| Footprint concentration | Share of critical spend or nodes within a single hazard footprint | Identifies correlated exposure |
| AAL and PML | Average annual loss and probable maximum loss at chosen return periods | Sizes retention, insurance, and mitigation budgets |
| $\text{TTS}$ and $\text{TTR}$ gap | Time-to-survive versus time-to-recover by critical node | Prioritizes buffers and alternates |
| Requalification lead time | Days to qualify an alternate for a critical part | Sets effective $\text{TTR}$ for long outages |
| Supplier BCP maturity | Share of critical suppliers with tested continuity plans | Measures sub-tier readiness |
| Hazard-trigger readiness | Time from a trigger (forecast, advisory) to executed response | Measures response speed |
| Insurance gap | Modeled loss minus recoverable insurance, by scenario | Reveals contingent and sublimit shortfalls |
| Climate cost-at-risk | Modeled carbon, energy, and adaptation cost under scenarios | Transition planning |
| Single-origin dependency | Number of critical inputs with one source region | Concentration screening |

### Common Pitfalls

- **Counting suppliers instead of footprints:** two suppliers in the same flood basin or seismic zone are one exposure, not two.
- **Using stationary history for a changing climate:** frequency and intensity estimates from past records can understate current risk.
- **Sizing buffers for site outages but not for prolonged events:** inventory that covers weeks does not cover multi-month pandemic or canal-constraint scenarios.
- **Ignoring infrastructure dependencies:** the plant may be undamaged but without power, water, road, or port access.
- **Treating an unqualified alternate as protection:** if requalification takes months, the alternate does not reduce exposure within the relevant window.
- **Overlooking sub-tier and contingent exposure in insurance:** policy wording often limits cover to named locations, requires physical damage, or excludes epidemics.
- **Assuming single-point forecasts:** seasonal outlooks such as El Niño are probabilistic, and impacts vary by region and timing.
- **Neglecting people safety and recovery capacity:** labor availability and local infrastructure often determine recovery time more than equipment damage.
- **Static maps:** supplier locations, sub-tier relationships, and hazard data change and need a refresh process.

**Conclusion**

Natural hazard, climate, and pandemic risk reaches a tiered network through physical footprints, shared infrastructure, and labor availability, and it spreads to firms that never contracted with the affected node. Effective risk architecture geocodes every tier, identifies which critical nodes share a hazard footprint, quantifies loss as an annual average and as a tail, and compares recovery time against time-to-survive. Mitigation should match the hazard: buffers and hardening for frequent short outages, qualified alternates and diversification for long outages, and flexible, global playbooks for pandemics. Current conditions, including the developing El Niño and its effect on canal transits, show how a climate signal becomes a logistics constraint within months. The models here are simplified screening tools, and real outcomes depend on event specifics, recovery decisions, contracts, and insurance terms, and may differ from modeled results.

**Related Topics**

- Multi-tier supply chain mapping and site geocoding
- Catastrophe modeling and event-based loss analysis
- Time-to-survive and time-to-recover analysis
- Business continuity planning and crisis playbooks
- Contingent business interruption and parametric insurance
- Climate scenario analysis and physical risk assessment
- Water stress, drought, and inland waterway logistics risk
- Pandemic preparedness and labor-capacity planning
- Inventory positioning and strategic buffer design
- Supplier resilience assessment and business continuity auditing