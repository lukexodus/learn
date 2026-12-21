## Water Resources and Water Stress


### Overview

**Water resources** are the freshwater stocks and flows (rivers, lakes, soil moisture, groundwater, glaciers, snowpack, and rainfall) that people and ecosystems draw on. **Water stress** describes the pressure placed on those resources when demand and pollution approach or exceed what can be sustainably supplied. Related terms are often confused:

| Term | Meaning |
| --- | --- |
| Water scarcity | Physical shortage of renewable freshwater relative to demand, often per capita or per basin |
| Water stress | Broader condition including quantity, quality, seasonality, and access, where supply constrains use or ecosystems |
| Water risk | Probability and consequence of water-related problems for an organization (physical, regulatory, reputational) |
| Water security | Reliable access to adequate, safe water for health, livelihoods, and ecosystems |

Climate change alters the water cycle through warmer air, shifting rainfall patterns, reduced snowpack, and sea-level rise, so water stress is closely tied to climate. Water also couples to energy: pumping, treating, and heating water uses electricity, and generating electricity uses water. **Grid carbon intensity** (grams of CO₂-equivalent emitted per kWh of electricity, gCO₂e/kWh) links the two. For digital infrastructure, water appears directly in data center cooling and chip manufacturing, and indirectly through the electricity those systems consume.

This reference covers:

1. Hydrological foundations (water balance, groundwater, runoff)
2. Water use, footprints, and the water–energy nexus
3. Water stress metrics and thresholds
4. Climate change impacts on water
5. Water quality
6. Management and adaptation options
7. The digital sector and water
8. Data sources and reporting standards
9. Code examples
10. Limitations and pitfalls

---

### Part 1: Hydrological Foundations

#### 1.1 Global Water Distribution

Approximate shares (varying slightly by source):

| Reservoir | Approx. share of total water | Notes |
| --- | --- | --- |
| Oceans (saline) | ~96.5–97.5% | Not directly usable without desalination |
| Freshwater | ~2.5–3.5% | Includes ice, groundwater, and surface water |
| Of freshwater: glaciers and ice caps | ~68–69% | Locked in ice, with melt feeding rivers seasonally |
| Of freshwater: groundwater | ~30% | Much of it deep or slowly renewed |
| Of freshwater: lakes, soil moisture, rivers, atmosphere, biota | ~1% | Includes the most accessible water |

[Unverified: exact percentages differ between published estimates and depend on how saline groundwater and permafrost are counted.]

**Key Points**

- Only a small fraction of Earth's water is readily accessible and renewable on human timescales.
- Renewable supply is a **flow** (volume per year), not a stock. Mining a stock (for example, fossil groundwater) is not sustainable on human timescales.

#### 1.2 The Water Balance

For a catchment (drainage basin) over a time period, conservation of mass gives:

$$P = ET + Q + \Delta S$$

where $P$ is precipitation, $ET$ is evapotranspiration (evaporation plus plant transpiration), $Q$ is runoff (streamflow plus groundwater outflow), and $\Delta S$ is the change in storage (soil moisture, groundwater, snow, reservoirs), all in the same units (commonly mm/yr or km³/yr).

**Example**

A catchment receives $P = 900$ mm/yr. Measured $ET = 550$ mm/yr and $Q = 330$ mm/yr.

$$\Delta S = 900 - 550 - 330 = 20 \text{ mm/yr}$$

The runoff coefficient is $Q/P = 330/900 \approx 0.367$, and about 61% of rainfall returns to the atmosphere as evapotranspiration.

Useful derived quantities:

| Quantity | Formula | Interpretation |
| --- | --- | --- |
| Runoff coefficient | $C = Q/P$ | Fraction of precipitation leaving as runoff |
| Aridity index | $AI = P/PET$ | Ratio of precipitation to potential evapotranspiration |
| Unit conversion | $1 \text{ mm over } 1 \text{ ha} = 10 \text{ m}^3$ | Links depth to volume |
| Unit conversion | $1 \text{ mm over } 1 \text{ km}^2 = 1000 \text{ m}^3$ | Links depth to volume |

UNEP aridity classes are approximately: hyper-arid ($AI < 0.05$), arid (0.05–0.20), semi-arid (0.20–0.50), dry sub-humid (0.50–0.65), humid (above 0.65).

**Example**

$P = 450$ mm/yr and $PET = 1500$ mm/yr gives $AI = 0.30$, which is semi-arid.

(svg_diagram) Catchment water balance, with values from the example above:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" role="img" aria-label="Catchment water balance (svg_diagram)">
<title>Catchment Water Balance (svg_diagram)</title>
<rect x="0" y="0" width="700" height="320" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Catchment Water Balance (svg_diagram)</text>
<rect x="200" y="44" width="220" height="44" rx="22" fill="#e8f1fb" stroke="#2b5c99" />
<text x="310" y="63" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Precipitation P</text>
<text x="310" y="79" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">900 mm/yr</text>
<line x1="310" y1="88" x2="310" y2="150" stroke="#2b5c99" stroke-width="3" />
<polygon points="310,158 303,146 317,146" fill="#2b5c99" />
<rect x="120" y="160" width="380" height="110" rx="6" fill="#e9f7ea" stroke="#2f7d32" />
<text x="310" y="184" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Catchment</text>
<text x="310" y="206" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Soil moisture, groundwater, snow, reservoirs</text>
<text x="310" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Storage change ΔS = +20 mm/yr</text>
<text x="310" y="254" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P = ET + Q + ΔS</text>
<line x1="170" y1="160" x2="170" y2="100" stroke="#b36b00" stroke-width="3" />
<polygon points="170,92 163,104 177,104" fill="#b36b00" />
<text x="170" y="82" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Evapotranspiration ET</text>
<text x="170" y="68" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">550 mm/yr</text>
<line x1="500" y1="215" x2="590" y2="215" stroke="#7b2d8e" stroke-width="3" />
<polygon points="598,215 586,208 586,222" fill="#7b2d8e" />
<text x="600" y="196" text-anchor="start" font-family="sans-serif" font-size="11" fill="#111111">Runoff Q</text>
<text x="600" y="240" text-anchor="start" font-family="sans-serif" font-size="11" fill="#111111">330 mm/yr</text>
</svg>

#### 1.3 Blue, Green, and Grey Water

| Category | Definition | Examples |
| --- | --- | --- |
| Blue water | Liquid freshwater in rivers, lakes, reservoirs, and aquifers | Irrigation withdrawals, municipal supply |
| Green water | Rainfall stored in soil and used by plants (evapotranspiration) | Rainfed agriculture, forests, pasture |
| Grey water (footprint concept) | Volume of freshwater needed to dilute pollutants to meet ambient quality standards | Nutrient or chemical loads in effluent |

Green water supports roughly the majority of global crop evapotranspiration [Unverified: share varies by dataset], so analyses that count only blue water miss much of agricultural water use.

#### 1.4 Groundwater

Aquifers are saturated geological formations that store and transmit water. Groundwater flow is described by **Darcy's law**:

$$Q = -K A \frac{dh}{dl}$$

where $Q$ is volumetric flow (m³/day), $K$ is hydraulic conductivity (m/day), $A$ is cross-sectional area (m²), and $dh/dl$ is the hydraulic gradient (dimensionless).

**Example**

$K = 10$ m/day, a flow cross-section of 1000 m wide by 20 m thick ($A = 20{,}000$ m²), and a gradient of 0.002:

$$Q = 10 \times 20{,}000 \times 0.002 = 400 \text{ m}^3/\text{day}$$

Storage change in an unconfined aquifer relates to water-table change through specific yield $S_y$:

$$\Delta S = S_y \cdot A \cdot \Delta h$$

**Example**

An aquifer of area 100 km² ($10^8$ m²) with $S_y = 0.15$ whose water table drops 2 m loses:

$$\Delta S = 0.15 \times 10^{8} \times 2 = 3 \times 10^{7} \text{ m}^3 = 0.03 \text{ km}^3$$

**Key Points**

- **Sustainable yield** is not simply recharge. Pumping also captures discharge that previously supported streams and wetlands, so safe extraction is usually well below recharge.
- Groundwater depletion shows up as falling water tables, dry wells, land subsidence, saltwater intrusion, and reduced baseflow to rivers.
- Satellite gravimetry (GRACE and GRACE-FO) measures regional changes in total water storage, helping identify depletion hotspots where in-situ monitoring is sparse.
- Fossil (non-renewable) aquifers recharge on timescales much longer than human use, so extraction is effectively mining.

#### 1.5 Runoff, Floods, and Return Periods

Water stress includes too much water as well as too little. The **return period** $T$ of an event is the inverse of its annual exceedance probability $p$:

$$T = \frac{1}{p}$$

The probability of at least one exceedance in $n$ years is:

$$P_n = 1 - \left(1 - \frac{1}{T}\right)^{n}$$

**Example**

A "100-year" flood ($p = 0.01$) over a 30-year period:

$$P_{30} = 1 - 0.99^{30} \approx 1 - 0.7397 = 0.260$$

That is about a 26% chance of at least one such flood. Climate change shifts these probabilities, so historical return periods can understate future risk.

The **rational method** gives peak runoff for small urban catchments:

$$Q_{peak} = 0.278\,C\,i\,A$$

with $Q_{peak}$ in m³/s, rainfall intensity $i$ in mm/h, and area $A$ in km².

**Example**

$C = 0.6$ (partially paved), $i = 50$ mm/h, $A = 2$ km²:

$$Q_{peak} = 0.278 \times 0.6 \times 50 \times 2 \approx 16.68 \text{ m}^3/\text{s}$$

Impervious surfaces raise $C$, increasing runoff volume and peak flow and reducing infiltration and groundwater recharge.

---

### Part 2: Water Use, Footprints, and the Water–Energy Nexus

#### 2.1 Withdrawal vs. Consumption

| Term | Definition |
| --- | --- |
| Withdrawal | Water taken from a source (some may be returned) |
| Consumption | Withdrawn water that is not returned to the same basin (evaporated, incorporated into products, or transpired) |
| Return flow | Water returned after use, often at lower quality or a different time or place |

$$\text{Consumption} = \text{Withdrawal} - \text{Return flow}$$

**Example**

A facility withdraws 1,000,000 m³/yr and returns 700,000 m³/yr of treated effluent to the same river. Consumption is 300,000 m³/yr (30% of withdrawal). Because stress depends on consumption in water-scarce basins, withdrawal alone can overstate or understate local impact depending on return flow quality and location.

#### 2.2 Sectoral Use

Approximate global freshwater withdrawal shares: agriculture roughly 70%, industry roughly 15–20% (including energy), and municipal/domestic roughly 10–12% [Unverified: shares vary by year, source, and country income level]. Agriculture also has the highest consumptive fraction because irrigation water largely evaporates or is transpired.

| Sector | Typical pressures |
| --- | --- |
| Irrigated agriculture | Large volumes, seasonal peaks, groundwater overdraft, salinization |
| Thermoelectric power | Cooling water withdrawals (once-through systems withdraw large volumes but consume less; recirculating cooling towers consume more per kWh) |
| Manufacturing and mining | Process water, effluent, ultrapure water for semiconductors |
| Municipal | Leakage, peak demand, informal and unserved populations |
| Data centers | Evaporative cooling consumption and indirect water from electricity |

#### 2.3 Water Footprints and Virtual Water

The **water footprint** of a product or organization is the freshwater volume used, consumed, or polluted across its supply chain. **Virtual water** is the water embodied in traded goods.

$$WF = WF_{blue} + WF_{green} + WF_{grey}$$

The **grey water footprint** is based on pollutant load $L$ (mass per time), maximum acceptable concentration $c_{max}$, and natural background concentration $c_{nat}$:

$$WF_{grey} = \frac{L}{c_{max} - c_{nat}}$$

**Example**

A discharge carries a nitrogen load of $L = 10$ kg/day. The ambient standard is $c_{max} = 10$ mg/L and $c_{nat} = 0$:

$$WF_{grey} = \frac{10 \times 10^{6} \text{ mg/day}}{10 \text{ mg/L}} = 10^{6} \text{ L/day} = 1000 \text{ m}^3/\text{day}$$

Published product footprints, such as water per kilogram of beef, grain, or coffee, vary enormously with climate, practice, and system boundaries [Unverified: treat any single published figure as indicative, not exact].

**Key Points**

- Footprint volumes alone do not indicate impact. The same volume matters far more in a water-stressed basin than in a water-rich one.
- Impact-weighted approaches multiply volumes by a local stress or scarcity factor (for example, AWARE characterization factors in life cycle assessment).

#### 2.4 The Water–Energy Nexus

Water systems consume energy for pumping, treatment, conveyance, heating, and desalination, and energy systems consume water for cooling, fuel production, and some generation types.

Pumping energy per cubic metre against a total head $H$ (metres) with overall pump-motor efficiency $\eta$:

$$E = \frac{\rho\, g\, H}{3.6 \times 10^{6}\, \eta} \approx \frac{0.002725\, H}{\eta} \text{ kWh/m}^3$$

**Example**

Lifting water $H = 100$ m with $\eta = 0.6$:

$$E = \frac{0.002725 \times 100}{0.6} \approx 0.454 \text{ kWh/m}^3$$

For 1,000,000 m³: about 454,167 kWh. At a grid intensity of 450 gCO₂e/kWh, emissions are:

$$454{,}167 \times 450 \text{ g} \approx 204{,}375 \text{ kg} \approx 204.4 \text{ tCO}_2\text{e}$$

| Water-related energy use | Approx. electricity intensity |
| --- | --- |
| Groundwater pumping | Scales with lift (about 0.3–0.5 kWh/m³ for 100 m at typical efficiency, per the formula) |
| Wastewater treatment | Often a few tenths of a kWh/m³ [Unverified: depends on process] |
| Seawater reverse osmosis desalination | Commonly around 3–4 kWh/m³ at plant level [Unverified: varies by plant and recovery ratio] |

**Example**

Desalination at 3.5 kWh/m³ on a grid at 450 gCO₂e/kWh emits $3.5 \times 450 = 1575$ gCO₂e/m³, or about 1.6 kgCO₂e per cubic metre. On a grid at 50 gCO₂e/kWh the same plant emits about 175 gCO₂e/m³.

**Key Points**

- Water supply decisions (desalination, long-distance transfer, deep groundwater) can raise emissions, and the size of that effect depends on grid carbon intensity.
- Electricity from solar PV and wind uses little cooling water, whereas thermoelectric plants with cooling towers consume water per kWh. Decarbonizing power therefore often reduces water use as well.

---

### Part 3: Water Stress and Scarcity Metrics

#### 3.1 Dimensions of Stress

| Dimension | Question |
| --- | --- |
| Quantity | Is there enough water relative to use? |
| Quality | Is the water fit for the intended use? |
| Timing | Does supply match demand through the seasons and across years? |
| Access | Can people physically and economically reach safe water? |
| Ecosystem needs | Is enough water left in rivers, wetlands, and aquifers for ecological function? |

#### 3.2 Falkenmark Indicator (Per Capita Availability)

$$W_{pc} = \frac{\text{Annual renewable freshwater (m}^3\text{)}}{\text{Population}}$$

| Renewable water per person (m³/yr) | Category |
| --- | --- |
| Above 1,700 | No stress (generally) |
| 1,000–1,700 | Water stress |
| 500–1,000 | Water scarcity |
| Below 500 | Absolute scarcity |

**Example**

A country with 4 km³/yr ($4 \times 10^9$ m³) of renewable water and 5 million people:

$$W_{pc} = \frac{4 \times 10^{9}}{5 \times 10^{6}} = 800 \text{ m}^3/\text{person/yr}$$

This falls in the "scarcity" band. Population growth lowers $W_{pc}$ even when supply is unchanged.

#### 3.3 Withdrawal-to-Availability Ratios

The UN Sustainable Development Goal indicator 6.4.2 ("level of water stress") is:

$$WS = \frac{TFWW}{TRWR - EFR} \times 100$$

where $TFWW$ is total freshwater withdrawn, $TRWR$ is total renewable freshwater resources, and $EFR$ is environmental flow requirements.

| WS (%) | SDG 6.4.2 category |
| --- | --- |
| Below 25 | No stress |
| 25–50 | Low |
| 50–75 | Medium |
| 75–100 | High |
| Above 100 | Critical |

**Example**

A country withdraws $TFWW = 12$ km³/yr. $TRWR = 30$ km³/yr and $EFR = 9$ km³/yr:

$$WS = \frac{12}{30 - 9} \times 100 \approx 57.1\%$$

That is "medium" stress. Without accounting for $EFR$, the ratio would be $12/30 = 40\%$, which would look like "low" stress, so ignoring ecological needs understates pressure.

(svg_diagram) SDG 6.4.2 level-of-water-stress categories:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 170" role="img" aria-label="Water stress categories (svg_diagram)">
<title>SDG 6.4.2 Water Stress Categories (svg_diagram)</title>
<rect x="0" y="0" width="700" height="170" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">SDG 6.4.2 Water Stress Categories (svg_diagram)</text>
<rect x="60" y="50" width="125" height="40" fill="#cfe8cf" stroke="#2f7d32" />
<rect x="185" y="50" width="125" height="40" fill="#e6f0b8" stroke="#6b8e23" />
<rect x="310" y="50" width="125" height="40" fill="#fdf1b0" stroke="#b39b00" />
<rect x="435" y="50" width="125" height="40" fill="#f9c98b" stroke="#b36b00" />
<rect x="560" y="50" width="100" height="40" fill="#f2a6a0" stroke="#a93226" />

<text x="122" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">No stress</text>

<text x="247" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">Low</text>

<text x="372" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">Medium</text>

<text x="497" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">High</text>

<text x="610" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">Critical</text>

<text x="60" y="108" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">0</text>

<text x="185" y="108" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">25</text>

<text x="310" y="108" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">50</text>

<text x="435" y="108" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">75</text>

<text x="560" y="108" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">100</text>

<text x="660" y="108" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">above 100</text>

<text x="360" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">Water stress WS (% of renewable supply after environmental flows)</text>

<line x1="372" y1="40" x2="372" y2="50" stroke="#111111" stroke-width="2" />
<polygon points="372,50 366,40 378,40" fill="#111111" />
<text x="372" y="36" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">57.1 (example)</text>
</svg>

**Aqueduct baseline water stress** (World Resources Institute) uses the ratio of total water withdrawals to available renewable supply at sub-basin scale. Its commonly used categories are low (below 10%), low-to-medium (10–20%), medium-to-high (20–40%), high (40–80%), and extremely high (above 80%). Thresholds and methodology are updated between releases, so check the current documentation.

#### 3.4 Environmental Flow Requirements

Environmental flows are the water regimes needed to sustain freshwater and estuarine ecosystems. A widely used global heuristic is the **variable monthly flow (VMF)** method, which sets $EFR$ as a fraction of mean monthly flow ($MMF$) depending on whether the month is low-, intermediate-, or high-flow relative to mean annual flow ($MAF$):

| Month type | Condition | Environmental flow |
| --- | --- | --- |
| Low-flow | $MMF \le 0.4\,MAF$ | $0.60\,MMF$ |
| Intermediate | $0.4\,MAF < MMF \le 0.8\,MAF$ | $0.45\,MMF$ |
| High-flow | $MMF > 0.8\,MAF$ | $0.30\,MMF$ |

**Example**

With $MAF = 100$ m³/s: a month with $MMF = 30$ is low-flow, so $EFR = 18$ m³/s. A month with $MMF = 60$ gives $EFR = 27$ m³/s, and $MMF = 120$ gives $EFR = 36$ m³/s.

These are screening-level heuristics. Basin-specific ecological studies are preferred for decisions, and results depend on the species and processes of concern.

#### 3.5 Drought and Seasonal Indicators

| Drought type | Definition |
| --- | --- |
| Meteorological | Prolonged precipitation deficit |
| Agricultural | Soil moisture deficit affecting crops |
| Hydrological | Low streamflow, reservoir, or groundwater levels |
| Socioeconomic | Shortage affecting economic goods and services |

The **Standardized Precipitation Index (SPI)** is formed by fitting a probability distribution (typically gamma) to accumulated precipitation over a chosen window (1, 3, 6, 12 months, and so on) and transforming it to a standard normal variate:

$$SPI = \Phi^{-1}\big(F(x)\big)$$

A simplified standardized anomaly assuming roughly normal data is:

$$z = \frac{x - \mu}{\sigma}$$

**Example**

Seasonal rainfall $x = 270$ mm, with mean $\mu = 450$ mm and standard deviation $\sigma = 100$ mm gives $z = -1.8$, which corresponds to the "severely dry" band (approximately $-1.5$ to $-2.0$). The SPI ignores temperature and evaporative demand. The **SPEI** (Standardized Precipitation Evapotranspiration Index) and the Palmer Drought Severity Index include them, which matters as warming increases evaporative demand.

#### 3.6 Limits of Stress Metrics

- National averages hide basin and seasonal variation. A country can look "unstressed" while a large city is in a stressed basin.
- Withdrawal-based ratios ignore return flows, water quality, and the actual infrastructure available.
- Per capita thresholds ignore a society's ability to adapt (for example, through trade, efficiency, and reuse).
- Annual values hide intra-annual scarcity, and monthly analysis often shows stress in dry seasons even in annually "unstressed" basins.
- A frequently cited estimate is that roughly 4 billion people face severe water scarcity for at least one month per year (Mekonnen and Hoekstra, 2016) [Unverified: results depend on thresholds and spatial resolution].

---

### Part 4: Climate Change and Water

#### 4.1 Physical Mechanisms

**Warmer air holds more moisture.** The Clausius–Clapeyron relation implies saturation vapor pressure increases by about 6–7% per °C near surface temperatures:

$$\frac{1}{e_s}\frac{de_s}{dT} \approx 0.07 \text{ K}^{-1}$$

**Example**

For a 3 °C warming: $1.07^3 \approx 1.225$, so air can hold roughly 22% more water vapor. Heavy precipitation extremes tend to scale at or near this rate in many regions, though regional results vary with dynamics and storm type [Unverified: scaling differs by region and event duration].

| Mechanism | Effect on water resources |
| --- | --- |
| Higher evaporative demand | Increases ET and irrigation need, reducing runoff in many regions |
| Altered precipitation patterns | Some regions wetter, others drier, with more intense rainfall events and longer dry spells |
| Reduced snowpack and earlier melt | Peak flow shifts earlier, lowering summer supply in snow-fed basins |
| Glacier retreat | Short-term increases in meltwater, followed by declining flow after "peak water" |
| Sea-level rise | Saltwater intrusion into coastal aquifers and estuaries |
| Warmer water | Lower dissolved oxygen, more algal blooms, altered ecology |
| Extreme events | More severe floods and droughts, with compound events such as heat and drought together |

**Reference evapotranspiration** (FAO-56 Penman–Monteith) is the standard way to estimate evaporative demand:

$$ET_0 = \frac{0.408\,\Delta\,(R_n - G) + \gamma \dfrac{900}{T + 273}\,u_2\,(e_s - e_a)}{\Delta + \gamma\,(1 + 0.34\,u_2)}$$

where $\Delta$ is the slope of the vapor pressure curve (kPa/°C), $R_n$ is net radiation (MJ m⁻² day⁻¹), $G$ is soil heat flux, $\gamma$ is the psychrometric constant (kPa/°C), $T$ is mean air temperature at 2 m (°C), $u_2$ is wind speed at 2 m (m/s), and $e_s - e_a$ is the vapor pressure deficit (kPa). The result is in mm/day.

#### 4.2 Saltwater Intrusion

For an unconfined coastal aquifer, the Ghyben–Herzberg relation estimates the depth of the freshwater–saltwater interface below sea level:

$$z = \frac{\rho_f}{\rho_s - \rho_f}\,h \approx 40\,h$$

with $\rho_f \approx 1000$ kg/m³, $\rho_s \approx 1025$ kg/m³, and $h$ the freshwater head above sea level.

**Example**

A water table 1.5 m above sea level supports a freshwater lens extending about $40 \times 1.5 = 60$ m below sea level. Pumping that lowers the water table by 0.5 m reduces $h$ to 1.0 m, shrinking the lens to about 40 m, so a small drawdown produces a much larger loss of freshwater thickness. This is an idealized sharp-interface model, and real aquifers have a mixing zone.

#### 4.3 Compounding Stressors

Climate change interacts with population growth, urbanization, land-use change, and groundwater depletion. Drought raises demand for groundwater, which reduces baseflow to rivers and wetlands. Flooding can contaminate supplies and overwhelm treatment and sanitation systems. Heat reduces thermoelectric efficiency and cooling-water availability exactly when electricity demand peaks.

---

### Part 5: Water Quality

Quantity cannot be separated from quality, because polluted water is unusable for many purposes and reduces effective supply.

| Parameter | Meaning | Common concern |
| --- | --- | --- |
| Dissolved oxygen (DO) | Oxygen available to aquatic life | Low DO from organic loading and warm water causes fish kills |
| Biochemical oxygen demand (BOD) | Oxygen consumed by microbial breakdown of organic matter | Indicates organic pollution |
| Nutrients (nitrogen, phosphorus) | Plant-growth limiting elements | Eutrophication and harmful algal blooms |
| Salinity / total dissolved solids | Dissolved salts | Irrigation damage, drinking-water limits, coastal intrusion |
| Pathogens | Bacteria, viruses, protozoa | Waterborne disease |
| Turbidity and suspended solids | Particles in water | Treatment cost, habitat harm |
| Contaminants of concern | Heavy metals, pesticides, industrial chemicals, pharmaceuticals, microplastics | Toxicity and persistence |

**Eutrophication** occurs when excess nutrients drive algal growth, and decomposition then depletes oxygen. The Redfield ratio of about C:N:P = 106:16:1 (by moles) describes typical nutrient proportions in algal biomass and is used to identify which nutrient limits growth.

First-order decay is commonly used to model oxygen-demanding pollutants:

$$L_t = L_0\,e^{-kt}$$

where $L_0$ is the initial oxygen demand and $k$ is a rate constant that increases with temperature.

**Key Points**

- Warming reduces oxygen solubility and speeds biological reaction rates, so the same pollution load can have larger effects in warmer water.
- Water scarcity concentrates pollutants because lower flows provide less dilution.
- Wastewater reuse can expand supply but needs treatment matched to the intended use.

---

### Part 6: Management and Adaptation

#### 6.1 Management Framework

**Integrated Water Resources Management (IWRM)** coordinates water, land, and related resources at the basin scale to maximize economic and social welfare without compromising ecosystems. Its principles include participation, the basin as the unit of analysis, and attention to equity, efficiency, and sustainability.

#### 6.2 Options

| Category | Options | Notes |
| --- | --- | --- |
| Demand management | Efficient irrigation, leak reduction, efficient appliances, pricing, behavior change, crop choice | Often the lowest-cost option |
| Supply augmentation | Reservoirs, inter-basin transfers, rainwater harvesting, managed aquifer recharge | Environmental and social trade-offs |
| Alternative sources | Wastewater reuse, desalination, stormwater capture | Energy and cost trade-offs, brine disposal for desalination |
| Nature-based solutions | Wetland and floodplain restoration, forest protection, soil conservation | Buffer floods, improve quality and recharge |
| Governance | Allocation rules, groundwater permits, transboundary agreements, monitoring | Often the binding constraint |
| Risk management | Early warning, drought plans, flood defences, insurance | Adaptation to variability and extremes |

#### 6.3 Leakage and Non-Revenue Water

$$NRW\,(\%) = \frac{\text{System input} - \text{Billed authorized consumption}}{\text{System input}} \times 100$$

**Example**

A utility injects 10,000 m³/day and bills 6,800 m³/day:

$$NRW = \frac{10{,}000 - 6{,}800}{10{,}000} \times 100 = 32\%$$

Non-revenue water includes physical losses (leaks), apparent losses (metering errors, theft), and unbilled authorized use. Reducing leakage saves both water and the energy and emissions embedded in pumping and treating it.

#### 6.4 Irrigation Requirements

Crop evapotranspiration is estimated from reference ET and a crop coefficient $K_c$:

$$ET_c = K_c \times ET_0$$

Gross irrigation depth accounts for effective rainfall and application efficiency $E_a$:

$$d_{gross} = \frac{ET_c - P_{eff}}{E_a}$$

**Example**

$ET_0 = 5$ mm/day, $K_c = 1.15$, over 30 days, effective rainfall 20 mm, and $E_a = 0.75$:

- $ET_c = 5 \times 1.15 \times 30 = 172.5$ mm
- Net requirement $= 172.5 - 20 = 152.5$ mm
- $d_{gross} = 152.5 / 0.75 \approx 203.3$ mm
- Volume per hectare: $203.3 \times 10 \approx 2033$ m³/ha

Switching from a system with $E_a = 0.60$ to one with $E_a = 0.90$ reduces gross demand for the same net requirement by one third, and both the withdrawal saving and the consumptive saving depend on whether the lost water would have returned to the basin.

**Key Points**

- Efficiency gains at field scale can fail to reduce basin-level consumption if saved water is reallocated to expand irrigated area (a rebound or "paradox of efficiency" effect, sometimes called the Jevons-type effect in water).
- Return flows from inefficient irrigation can recharge aquifers or supply downstream users, so basin-scale accounting differs from field-scale accounting.

---

### Part 7: The Digital Sector and Water

#### 7.1 Direct and Indirect Water Use

| Source | Description |
| --- | --- |
| Data center cooling | Evaporative cooling towers and adiabatic systems consume water to reject heat |
| Electricity generation | Water consumed by thermal power plants and hydropower evaporation, attributed to the electricity a facility uses |
| Semiconductor and electronics manufacturing | Ultrapure water for wafer processing and rinsing, with significant wastewater treatment requirements |
| Mining of materials | Water for extraction and processing of metals and minerals used in hardware |
| Construction | Concrete and site works for facilities |

#### 7.2 Metrics

**Water Usage Effectiveness (WUE)** relates on-site water to IT energy. The related **Power Usage Effectiveness (PUE)** is the ratio of total facility energy to IT equipment energy:

$$WUE_{site} = \frac{\text{Annual on-site water use (L)}}{\text{IT equipment energy (kWh)}} \qquad PUE = \frac{E_{facility}}{E_{IT}}$$

Indirect water is estimated from the **Energy Water Intensity Factor (EWIF)** of the electricity supply (litres consumed per kWh generated):

$$WUE_{source} = WUE_{site} + PUE \times EWIF$$

**Example**

$WUE_{site} = 1.8$ L/kWh, $PUE = 1.4$, and a grid with $EWIF = 2.0$ L/kWh (illustrative):

- Indirect: $1.4 \times 2.0 = 2.8$ L per kWh of IT energy
- Total: $1.8 + 2.8 = 4.6$ L per kWh of IT energy

In this illustration, indirect water exceeds on-site water. Actual EWIF values vary widely by region and generation mix, and from near zero (wind, solar PV) to several litres per kWh for some thermal and hydro systems [Unverified: published factors differ by method and treatment of hydropower evaporation].

#### 7.3 Evaporative Cooling Estimate

Evaporating one kilogram of water absorbs approximately $2.26$ MJ at 100 °C (about 2.4 MJ near ambient temperature). One kWh equals 3.6 MJ, so rejecting 1 kWh of heat by evaporation consumes roughly:

$$\frac{3.6}{2.26} \approx 1.59 \text{ kg} \approx 1.59 \text{ L}$$

Cooling towers also discharge **blowdown** water to control dissolved solids. With cycles of concentration $COC$, makeup water is approximately:

$$\text{Makeup} = \text{Evaporation} \times \frac{COC}{COC - 1}$$

(ignoring drift losses).

**Example**

A facility rejects 10 MW of heat entirely by evaporation with $COC = 4$:

- Evaporation: $10{,}000 \text{ kW} \times 1.59 \text{ L/kWh} \approx 15{,}929$ L/h
- Makeup: $15{,}929 \times 4/3 \approx 21{,}239$ L/h
- Annual: $21{,}239 \times 8760 \approx 186.1$ million L

Real facilities reject part of their heat through dry (air) heat exchange, so actual consumption depends on climate, design, and operating mode.

#### 7.4 Cooling Trade-offs

| Cooling approach | Water use | Energy use | Notes |
| --- | --- | --- | --- |
| Evaporative towers | High | Lower | Efficiency depends on wet-bulb temperature |
| Adiabatic / hybrid | Moderate | Moderate | Uses water mainly during hot periods |
| Air-cooled chillers | Low on-site | Higher (raises PUE) | Higher electricity use can increase indirect water and emissions |
| Direct liquid / immersion cooling | Low on-site potential | Can be lower, depending on design | Higher-density hardware; heat can be reused |

**Key Points**

- Minimizing on-site water can raise energy use, and the combined effect on emissions and indirect water depends on the grid. Assess water, energy, and carbon together.
- Using reclaimed or non-potable water for cooling reduces pressure on drinking-water supplies, but it needs treatment and corrosion control.
- Siting in water-stressed basins raises local risk and community-impact concerns. Many operators assess basin-level stress before choosing sites [Inference: stress screening is increasingly part of siting practice, but adoption varies].

#### 7.5 Digital Tools for Water Management

| Tool | Application |
| --- | --- |
| Satellite remote sensing | Precipitation, soil moisture, snow cover, surface water extent, evapotranspiration, gravimetric groundwater storage |
| IoT sensors and SCADA | Flow, pressure, level, and quality monitoring in networks and treatment plants |
| Smart metering | Demand profiles, leak detection, and billing |
| Machine learning | Flood and streamflow forecasting, demand prediction, leak localization, crop water stress detection |
| Digital twins | Simulation of distribution networks and basins for operations and planning |
| Open data platforms | Basin-level risk and stress mapping |

**Key Points**

- Model training and inference consume electricity (and thus indirect water), so heavy computation should be weighed against the value of the decision it supports.
- Sensor and model data have uncertainty. Gauge networks are sparse in many regions, and satellite products need ground validation.

---

### Part 8: Data Sources and Reporting Standards

#### 8.1 Data Sources

| Source | Content | Notes |
| --- | --- | --- |
| FAO AQUASTAT | Country-level water resources, withdrawals, irrigation | Basis for SDG 6.4.2 reporting; update intervals vary |
| WRI Aqueduct | Basin-level baseline water stress, drought and flood risk, projections | Methodology versions differ |
| UN-Water SDG 6 Data Portal | SDG 6 indicators including 6.4.1 and 6.4.2 | Country reporting completeness varies |
| NASA GRACE / GRACE-FO | Monthly total water storage anomalies | Coarse resolution (hundreds of km) |
| USGS National Water Information System | U.S. streamflow, groundwater, and quality data | U.S. coverage only |
| Global Runoff Data Centre (GRDC) | Historical river discharge | Station coverage uneven |
| ERA5 reanalysis, CHIRPS | Gridded precipitation and climate variables | Reanalysis and blended-product uncertainty |
| Copernicus Global Flood Awareness System (GloFAS) | River discharge forecasts and flood outlooks | Modeled, not measured |
| WHO/UNICEF Joint Monitoring Programme (JMP) | Access to drinking water, sanitation, and hygiene | Household survey based |

Access methods, licensing, and APIs change, so confirm current documentation before building automated pipelines.

#### 8.2 Disclosure and Stewardship Frameworks

| Framework | Focus |
| --- | --- |
| CDP Water Security | Corporate water questionnaire covering withdrawals, risk, and governance |
| GRI 303: Water and Effluents | Disclosure standard for water interactions, withdrawal, consumption, and discharge |
| ESRS E3 (EU CSRD) | Water and marine resources reporting standard; scope and timing have been subject to regulatory revision [Unverified: confirm current requirements] |
| TNFD | Nature-related risk disclosure, including water dependencies and impacts |
| Alliance for Water Stewardship (AWS) Standard | Site-level stewardship certification |
| CEO Water Mandate | Corporate commitment framework for water stewardship |
| SDG 6 | UN goal on clean water and sanitation, with targets including 6.4 on water-use efficiency and sustainable withdrawals |

---

### Part 9: Practical Implementation

#### 9.1 Stress Metrics

**Example**

```python
def falkenmark(renewable_m3_per_year, population):
    per_capita = renewable_m3_per_year / population
    if per_capita > 1700:
        category = "no stress"
    elif per_capita >= 1000:
        category = "stress"
    elif per_capita >= 500:
        category = "scarcity"
    else:
        category = "absolute scarcity"
    return per_capita, category

def sdg_642(withdrawals, trwr, efr):
    """Level of water stress (%). Inputs share one volume unit (for example km3/yr)."""
    available = trwr - efr
    if available <= 0:
        raise ValueError("Renewable resources do not exceed environmental flow requirement")
    return 100 * withdrawals / available

def sdg_category(ws):
    if ws < 25:
        return "no stress"
    if ws < 50:
        return "low"
    if ws < 75:
        return "medium"
    if ws <= 100:
        return "high"
    return "critical"

print(falkenmark(4e9, 5_000_000))
ws = sdg_642(12, 30, 9)
print(round(ws, 1), sdg_category(ws))
```

**Output**

```text
(800.0, 'scarcity')
57.1 medium
```

#### 9.2 Pumping Energy and Emissions

**Example**

```python
def pumping_kwh_per_m3(head_m, efficiency, rho=1000, g=9.81):
    return rho * g * head_m / efficiency / 3.6e6

e = pumping_kwh_per_m3(100, 0.6)
print(round(e, 4))

volume_m3 = 1_000_000
kwh = e * volume_m3
print(round(kwh))

grid_g_per_kwh = 450
print(round(kwh * grid_g_per_kwh / 1e6, 1))  # tCO2e
```

**Output**

```text
0.4542
454167
204.4
```

The emissions value depends on the grid carbon intensity at the time and place of pumping, which varies by hour and season.

#### 9.3 Data Center Water Intensity

**Example**

```python
def total_water_intensity(wue_site, pue, ewif):
    """Return (on-site, indirect, total) in L per kWh of IT energy."""
    indirect = pue * ewif
    return wue_site, indirect, wue_site + indirect

print(tuple(round(x, 2) for x in total_water_intensity(1.8, 1.4, 2.0)))

def evaporative_makeup_lph(heat_kw, coc, latent_mj_per_kg=2.26):
    evap_l_per_kwh = 3.6 / latent_mj_per_kg  # about 1 kg per litre
    evaporation = heat_kw * evap_l_per_kwh
    return evaporation * coc / (coc - 1)

makeup = evaporative_makeup_lph(10_000, 4)
print(round(makeup))
print(round(makeup * 8760 / 1e6, 1))  # million litres per year
```

**Output**

```text
(1.8, 2.8, 4.6)
21239
186.1
```

The second calculation assumes all heat is rejected by evaporation and ignores drift loss. Treat it as an upper-bound style screening estimate.

#### 9.4 Irrigation Requirement

**Example**

```python
def irrigation_gross_mm(et0_mm_day, kc, days, eff_rain_mm, app_eff):
    etc = et0_mm_day * kc * days
    net = max(etc - eff_rain_mm, 0)
    return net / app_eff

g = irrigation_gross_mm(5, 1.15, 30, 20, 0.75)
print(round(g, 1), round(g * 10))  # mm, and m3 per hectare
```

**Output**

```text
203.3 2033
```

#### 9.5 Water Stress Assessment Workflow

```mermaid
flowchart TD
    A["Define basin or site boundary and time resolution"] --> B["Quantify supply: renewable surface water and groundwater"]
    B --> C["Estimate environmental flow requirements"]
    C --> D["Quantify demand: withdrawals and consumption by sector"]
    D --> E["Compute stress ratio and seasonal variation"]
    E --> F{"Stress high or critical?"}
    F -- "No" --> G["Monitor, maintain efficiency, and report"]
    F -- "Yes" --> H["Evaluate options: efficiency, reuse, alternative sources, siting"]
    H --> I["Assess trade-offs: energy, carbon, ecosystems, equity"]
    I --> G
    G --> J["Disclose using CDP, GRI 303, ESRS E3, or TNFD"]
```

---

### Part 10: Limitations and Common Pitfalls

1. **Confusing withdrawal with consumption:** A large withdrawal with high return flow may have a smaller local impact than a smaller, fully consumptive use.
2. **Ignoring environmental flows:** Stress ratios that omit ecological needs understate pressure on ecosystems.
3. **Relying on national or annual averages:** Basin, sub-basin, and monthly resolution is often needed to see real stress.
4. **Treating all water volumes as equivalent:** One litre in a humid basin and one litre in an arid basin have very different impacts, so use stress-weighted measures where possible.
5. **Equating recharge with sustainable yield:** Pumping captures water that previously fed rivers and wetlands.
6. **Overstating efficiency savings:** Field-level efficiency may not reduce basin-level consumption, and saved water is often reallocated.
7. **Neglecting water quality:** Polluted water reduces usable supply even when volumes look adequate.
8. **Optimizing water in isolation:** Reducing water use through energy-intensive options (air cooling, desalination) can raise emissions and indirect water, depending on the grid.
9. **Applying historical statistics to a changing climate:** Return periods, mean flows, and drought frequencies shift under climate change.
10. **Using outdated or inconsistent factors:** EWIF, footprint, and stress thresholds vary by source and year. Record the source, boundary, and date [Unverified: verify against current datasets before reporting].
11. **Ignoring upstream water:** For digital organizations, manufacturing, mining, and electricity can account for more water than on-site operations.

---

**Key Points**

- Water resources are renewable flows. The water balance $P = ET + Q + \Delta S$ is the basis for assessing supply, and groundwater storage can be depleted faster than it recharges.
- Withdrawal, consumption, and return flow must be distinguished, and blue, green, and grey water give a more complete picture of use and pollution.
- Stress metrics (Falkenmark per capita thresholds, SDG 6.4.2, Aqueduct) capture different aspects of pressure, and each hides variation in space, time, and quality.
- Climate change intensifies the water cycle, with warmer and more moisture-laden air, more evaporative demand, reduced snowpack, sea-level rise, and more extreme floods and droughts.
- Water and energy are coupled. Pumping, treatment, and desalination consume electricity, while thermal power generation consumes water, so grid carbon intensity and grid water intensity both matter.
- Data centers and electronics manufacturing use water directly and indirectly, and cooling choices trade water against energy and emissions.
- Management combines demand reduction, alternative sources, nature-based solutions, governance, and monitoring, with digital tools supporting measurement and operations.
- Disclosure frameworks (CDP, GRI 303, ESRS E3, TNFD) give organizations structured ways to report water dependencies, risks, and impacts.

**Conclusion**

Water stress is determined by how much renewable water is available, how much of it is used or polluted, how much must remain in ecosystems, and when and where these things happen. Climate change shifts all of these at once, while the energy needed to move, treat, and cool water ties water decisions to carbon emissions. Credible analysis therefore uses basin-scale and seasonal data, separates withdrawal from consumption, includes environmental flows and quality, and evaluates water, energy, and carbon trade-offs together. For digital organizations, this means accounting for on-site cooling, indirect water in electricity, and the water embedded in hardware supply chains, while using digital tools to improve water monitoring and management.

**Related Topics**

- Hydrological Modeling and Streamflow Forecasting
- Groundwater Depletion and Managed Aquifer Recharge
- Drought Indices and Early Warning Systems
- Water Footprint Assessment and Life Cycle Impact Methods
- Water–Energy–Food Nexus
- Data Center Cooling Technologies and Water Usage Effectiveness
- Desalination, Wastewater Reuse, and Circular Water Systems
- Flood Risk Management and Nature-Based Solutions
- Transboundary Water Governance
- Water Quality Monitoring and Eutrophication
- Corporate Water Stewardship and Disclosure (CDP, GRI 303, ESRS E3, TNFD)