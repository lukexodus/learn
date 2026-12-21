## Pollution, Air Quality and Toxic Substances


### Overview

**Pollution** is the introduction of substances or energy into the environment at rates or concentrations that cause harm to human health, ecosystems, materials, or climate. **Air quality** describes the concentrations of pollutants in ambient (outdoor) and indoor air relative to health-based benchmarks. **Toxic substances** are chemicals that cause adverse effects at relevant exposure levels, and many persist, accumulate in organisms, or travel long distances.

Pollution and climate change are tightly linked. Most air pollutants and CO₂ come from the same combustion sources, some pollutants (methane, black carbon, tropospheric ozone) are also climate forcers, and a warming climate worsens several pollution problems (ozone, wildfire smoke, stagnation). Electricity generation is a major source of both air pollutants and CO₂, so **grid carbon intensity** (grams of CO₂-equivalent emitted per kWh of electricity, gCO₂e/kWh) and the grid's air-pollutant intensity (g of NOx, SO₂, or PM per kWh) tend to move together but are not identical.

For digital organizations, pollution arises through electricity use, diesel backup generators, semiconductor and electronics manufacturing, mining of hardware materials, and electronic waste. Digital tools (satellites, low-cost sensors, machine learning, open data platforms) are also central to measuring and managing pollution.

This reference covers:

1. Pollution types and the source–pathway–receptor framework
2. Outdoor air pollutants, chemistry, units, standards, and dispersion
3. Health and environmental effects, including exposure–response calculations
4. Interactions between air pollution and climate
5. Toxic substances, toxicology, risk assessment, and persistence
6. Indoor air, noise, light, and plastics
7. Digital sector footprint and mitigation
8. Monitoring technologies and data sources
9. Management, controls, and policy
10. Code examples
11. Limitations and pitfalls

---

### Part 1: Pollution Types and Frameworks

#### 1.1 Categories of Pollution

| Category | Typical pollutants | Main receptors affected |
| --- | --- | --- |
| Air (outdoor) | PM2.5, PM10, ozone, NO₂, SO₂, CO, lead, VOCs, air toxics | Human respiratory and cardiovascular systems, crops, ecosystems, materials |
| Air (indoor/household) | Smoke from solid fuels, PM, CO, radon, VOCs, formaldehyde | Occupants, especially in poorly ventilated homes |
| Water | Nutrients, pathogens, metals, pesticides, pharmaceuticals, microplastics | Drinking water, aquatic ecosystems, fisheries |
| Soil and land | Heavy metals, persistent organic pollutants, hydrocarbons, salts, waste | Food production, groundwater, soil organisms |
| Chemical (cross-media) | Persistent organic pollutants, PFAS, endocrine-disrupting chemicals | Wildlife and humans through food chains |
| Plastic | Macroplastics, microplastics, additives | Marine and freshwater life, food chains |
| Noise | Traffic, industrial, aircraft, equipment noise | Sleep, cardiovascular health, wildlife behavior |
| Light | Artificial light at night | Wildlife navigation, circadian rhythms, astronomy |
| Radioactive | Radon, fallout, nuclear waste | Human health, long-lived contamination |
| Thermal | Cooling-water discharge | Aquatic oxygen levels and species |

#### 1.2 Source–Pathway–Receptor Framework

Pollution analysis follows a chain from where pollutants originate to what they affect:

1. **Source:** emission or release (stack, tailpipe, field, landfill, product use).
2. **Pathway:** transport and transformation through air, water, soil, or food webs, including dilution, chemical reaction, and deposition.
3. **Receptor:** the people, ecosystems, or assets exposed.
4. **Effect:** the health, ecological, or economic consequence.

Controls can be applied at any link: eliminating or reducing the source, interrupting the pathway, or protecting the receptor. Source control is generally the most effective and durable.

#### 1.3 Hazard, Exposure, and Risk

$$\text{Risk} \propto \text{Hazard} \times \text{Exposure}$$

- **Hazard** is the inherent capacity of a substance to cause harm (toxicity, flammability, persistence).
- **Exposure** is contact between the substance and a receptor (concentration × duration × route).
- **Risk** is the probability and magnitude of harm given both.

A highly hazardous chemical with no exposure pathway poses little risk, and a moderately hazardous chemical with large, widespread exposure can pose high risk.

#### 1.4 Pollution Prevention Hierarchy

| Priority | Strategy | Example |
| --- | --- | --- |
| 1 (most preferred) | Eliminate or substitute | Replace a hazardous solvent with a benign alternative |
| 2 | Reduce at source | Process redesign, efficiency, electrification |
| 3 | Reuse and recycle | Recover metals from electronic waste |
| 4 | Treat | Scrubbers, wastewater treatment |
| 5 (least preferred) | Dispose | Controlled landfill or incineration with emission controls |

---

### Part 2: Outdoor Air Pollutants

#### 2.1 Criteria Pollutants and Air Toxics

"Criteria pollutants" are those with regulated health-based ambient standards in many jurisdictions (the term originates in U.S. law).

| Pollutant | Main sources | Key effects |
| --- | --- | --- |
| PM2.5 (particles with aerodynamic diameter up to 2.5 µm) | Combustion (vehicles, power plants, residential solid fuel), industry, secondary formation from gases, wildfires | Cardiovascular and respiratory disease, lung cancer, premature death, reduced visibility |
| PM10 (up to 10 µm) | Road and construction dust, combustion, sea salt, agriculture | Respiratory irritation and disease |
| Ground-level ozone (O₃) | Secondary: formed from NOx and VOCs in sunlight | Airway inflammation, reduced lung function, crop and forest damage |
| Nitrogen dioxide (NO₂) | Traffic, power generation, industrial combustion | Airway inflammation, precursor of ozone and secondary PM |
| Sulfur dioxide (SO₂) | Coal and oil combustion, smelting, shipping fuel | Respiratory irritation, acid deposition, sulfate particle formation |
| Carbon monoxide (CO) | Incomplete combustion (vehicles, heating, biomass burning) | Binds hemoglobin and reduces oxygen delivery |
| Lead (Pb) | Legacy leaded fuel, smelters, battery recycling | Neurodevelopmental effects in children |

**Air toxics** (hazardous air pollutants) include benzene, formaldehyde, polycyclic aromatic hydrocarbons (PAHs), dioxins, and mercury, which have carcinogenic, mutagenic, or other serious effects at low concentrations.

**Other relevant species:** ammonia (NH₃, mainly from agriculture, forms ammonium nitrate and sulfate particles), volatile organic compounds (VOCs, from solvents, fuels, vegetation), and black carbon (soot, a component of PM2.5).

#### 2.2 Primary vs. Secondary Pollutants and Ozone Chemistry

**Primary pollutants** are emitted directly (soot, SO₂, CO). **Secondary pollutants** form in the atmosphere from precursors (ozone, sulfate, nitrate, secondary organic aerosol).

```mermaid
flowchart LR
    A["Sources: combustion, industry, agriculture, natural"] --> B["Primary emissions: PM, NOx, SO2, CO, VOCs, NH3"]
    B --> C["Atmospheric transport and dilution"]
    B --> D["Chemical transformation with sunlight and oxidants"]
    D --> E["Secondary pollutants: ozone, sulfate, nitrate, secondary organic aerosol"]
    C --> F["Exposure: inhalation, deposition, ingestion"]
    E --> F
    F --> G["Health, ecosystem, crop, and climate effects"]
    G --> H["Monitoring, standards, and controls"]
    H -.-> A
```

**Tropospheric ozone cycle.** Sunlight splits NO₂, and the oxygen atom produced combines with O₂ to make ozone. NO then destroys ozone:

$$NO_2 + h\nu \rightarrow NO + O$$



$$O + O_2 + M \rightarrow O_3 + M$$



$$NO + O_3 \rightarrow NO_2 + O_2$$

These reactions alone form a closed cycle with no net ozone production. The **photostationary state** relation gives the ozone level they sustain:

$$[O_3] = \frac{J_{NO_2}\,[NO_2]}{k\,[NO]}$$

where $J_{NO_2}$ is the NO₂ photolysis rate (s⁻¹) and $k$ is the rate constant for NO + O₃ (cm³ molecule⁻¹ s⁻¹).

**Example**

At midday, $J_{NO_2} \approx 8\times 10^{-3}$ s⁻¹, $k \approx 1.9\times 10^{-14}$ cm³ molecule⁻¹ s⁻¹ near 298 K, and $[NO_2]/[NO] = 3$:

$$[O_3] = \frac{8\times 10^{-3}}{1.9\times 10^{-14}} \times 3 \approx 1.26\times 10^{12} \text{ molecules/cm}^3$$

Air at 298 K and 1 atm holds about $2.46\times 10^{19}$ molecules/cm³, so the mixing ratio is $1.26\times 10^{12}/2.46\times 10^{19} \approx 5.1\times 10^{-8}$, or about 51 ppb.

**Net ozone production** occurs when peroxy radicals (formed by VOC oxidation) convert NO to NO₂ without consuming ozone. This is why both NOx and VOCs matter.

| Regime | Condition | Response to controls |
| --- | --- | --- |
| NOx-limited | Abundant VOCs (often rural or downwind) | Reducing NOx lowers ozone |
| VOC-limited | High NOx (often urban cores) | Reducing NOx alone can raise ozone locally, reducing VOCs lowers it |

The "weekend effect" (higher ozone on weekends in some cities when NOx from diesel traffic falls) is attributed to this nonlinearity [Inference: strength varies by city and year]. Near busy roads, fresh NO titrates ozone and lowers local ozone concentrations while raising NO₂.

**Secondary particles.** SO₂ oxidizes to sulfate, NOx oxidizes to nitrate, and NH₃ neutralizes them to ammonium sulfate and ammonium nitrate. VOC oxidation products condense into secondary organic aerosol. In many regions, a large share of PM2.5 mass is secondary, so controlling only primary particle emissions does not eliminate the problem.

#### 2.3 Particulate Matter

Particle size controls where particles deposit in the respiratory tract:

| Size fraction | Typical behavior |
| --- | --- |
| PM10 (up to 10 µm) | Deposits mainly in the nose, throat, and upper airways |
| PM2.5 (up to 2.5 µm) | Penetrates deep into the lungs, with some translocation reported |
| Ultrafine (up to 0.1 µm, UFP) | Deposits efficiently in alveoli, can enter circulation; regulated by number rather than mass in few places |

(svg_diagram) Particle size classes on a logarithmic scale:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" role="img" aria-label="Particle size classes (svg_diagram)">
<title>Particle Size Classes on a Log Scale (svg_diagram)</title>
<rect x="0" y="0" width="700" height="280" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Particle Size Classes on a Log Scale (svg_diagram)</text>
<rect x="70" y="50" width="140" height="24" rx="4" fill="#f4e8f7" stroke="#7b2d8e" />
<text x="218" y="67" font-family="sans-serif" font-size="11" fill="#111111">Ultrafine: up to 0.1 µm</text>
<rect x="70" y="86" width="336" height="24" rx="4" fill="#fdf1dc" stroke="#b36b00" />
<text x="414" y="103" font-family="sans-serif" font-size="11" fill="#111111">PM2.5: up to 2.5 µm</text>
<rect x="70" y="122" width="420" height="24" rx="4" fill="#e8f1fb" stroke="#2b5c99" />
<text x="498" y="139" font-family="sans-serif" font-size="11" fill="#111111">PM10: up to 10 µm</text>
<rect x="588" y="158" width="20" height="24" rx="4" fill="#e9f7ea" stroke="#2f7d32" />
<text x="580" y="175" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">Human hair: about 50 to 70 µm</text>
<line x1="70" y1="205" x2="630" y2="205" stroke="#111111" stroke-width="1.5" />
<line x1="70" y1="199" x2="70" y2="211" stroke="#111111" />
<line x1="210" y1="199" x2="210" y2="211" stroke="#111111" />
<line x1="350" y1="199" x2="350" y2="211" stroke="#111111" />
<line x1="490" y1="199" x2="490" y2="211" stroke="#111111" />
<line x1="630" y1="199" x2="630" y2="211" stroke="#111111" />
<text x="70" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0.01</text>
<text x="210" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0.1</text>
<text x="350" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1</text>
<text x="490" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10</text>
<text x="630" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">100</text>
<text x="350" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Diameter (µm, logarithmic axis)</text>
</svg>

**Key Points**

- PM2.5 is a subset of PM10, so PM10 concentration is always at least the PM2.5 concentration.
- Mass concentration (µg/m³) is dominated by larger particles, while particle number is dominated by ultrafine particles. The two metrics can tell different stories.
- PM composition (black carbon, sulfate, nitrate, organics, metals, dust) affects toxicity and climate effects, not only mass.

#### 2.4 Units and Conversions

Gas concentrations are reported as mixing ratios (ppm, ppb) or mass per volume (µg/m³, mg/m³). At 25 °C and 1 atm, the molar volume of an ideal gas is about 24.45 L/mol, so:

$$C_{\mu g/m^3} = C_{ppb} \times \frac{M}{24.45}$$

where $M$ is molar mass (g/mol). Standards are defined at specified reference conditions, and some jurisdictions use 0 °C or 20 °C instead of 25 °C, which changes conversion factors slightly.

**Example**

NO₂ ($M = 46.01$ g/mol) at 40 ppb:

$$C = 40 \times \frac{46.01}{24.45} \approx 75.3 \ \mu g/m^3$$

A health guideline of 10 µg/m³ NO₂ converts to $10 \times 24.45/46.01 \approx 5.3$ ppb. Ozone ($M = 48.00$ g/mol) at 100 µg/m³ is $100 \times 24.45/48.00 \approx 50.9$ ppb.

#### 2.5 Guidelines, Standards, and the Air Quality Index

**WHO Global Air Quality Guidelines (2021 update)** set health-based recommended levels. Approximate headline values:

| Pollutant | Annual mean | 24-hour mean (99th percentile) |
| --- | --- | --- |
| PM2.5 | 5 µg/m³ | 15 µg/m³ |
| PM10 | 15 µg/m³ | 45 µg/m³ |
| NO₂ | 10 µg/m³ | 25 µg/m³ |
| SO₂ | not set as annual | 40 µg/m³ |
| O₃ | 60 µg/m³ (peak-season 8-hour mean) | 100 µg/m³ (8-hour) |
| CO | not set as annual | 4 mg/m³ |

[Unverified: confirm against the current WHO publication before citing.] Binding national and regional standards (for example, U.S. National Ambient Air Quality Standards, the EU Ambient Air Quality Directives) are generally less strict than WHO guidelines and differ in averaging times and compliance rules. They are periodically revised, so check the current text.

The **Air Quality Index (AQI)** converts a concentration to a dimensionless index using piecewise-linear interpolation between breakpoints:

$$I = \frac{I_{hi} - I_{lo}}{C_{hi} - C_{lo}}\,(C - C_{lo}) + I_{lo}$$

where $C$ is the (truncated) pollutant concentration, $C_{lo}$ and $C_{hi}$ are the breakpoint concentrations bracketing it, and $I_{lo}$ and $I_{hi}$ are the corresponding index values. Breakpoints differ between countries, and the U.S. EPA revised its PM2.5 breakpoints in 2024 [Unverified: confirm current breakpoints before use].

**Example**

Using U.S.-style 24-hour PM2.5 breakpoints, a concentration of 20.0 µg/m³ lies in the band 9.1–35.4 µg/m³, which maps to index values 51–100:

$$I = \frac{100 - 51}{35.4 - 9.1}\,(20.0 - 9.1) + 51 = \frac{49}{26.3} \times 10.9 + 51 \approx 71.3$$

The reported AQI is 71 ("Moderate"). The overall AQI for a location is the highest index among all pollutants measured.

#### 2.6 Emission Inventories and Control Technologies

Emissions are commonly estimated with emission factors:

$$E = A \times EF \times (1 - \eta_{control})$$

where $A$ is activity data (fuel burned, energy produced, distance driven), $EF$ is the uncontrolled emission factor, and $\eta_{control}$ is the control efficiency.

**Example**

A diesel backup generator rated 2,000 kW runs 200 hours per year at 75% load. Energy produced: $2000 \times 0.75 \times 200 = 300{,}000$ kWh. With an illustrative NOx emission factor of 7 g/kWh:

- Uncontrolled NOx: $300{,}000 \times 7 = 2{,}100{,}000$ g = 2.1 t
- With selective catalytic reduction at 90% efficiency: $2.1 \times 0.10 = 0.21$ t
- CO₂ at an illustrative 700 g/kWh: $300{,}000 \times 700 = 210{,}000{,}000$ g = 210 t

Actual emission factors depend on engine tier, load, maintenance, and fuel. Use manufacturer data or regulatory emission factor databases for compliance work.

| Pollutant | Common control technologies | Approx. typical efficiency (design-dependent) |
| --- | --- | --- |
| Particulate matter | Electrostatic precipitators, fabric filters (baghouses), diesel particulate filters | Often above 99% for large point sources |
| SO₂ | Flue gas desulfurization (scrubbers), low-sulfur fuel | About 90–98% for scrubbers |
| NOx | Low-NOx burners, selective catalytic reduction (SCR), selective non-catalytic reduction, three-way catalytic converters | About 30–95% depending on technology |
| VOCs | Capture and thermal or catalytic oxidation, vapor recovery, solvent substitution | Often above 90% |
| Mercury | Activated carbon injection, co-benefit capture in scrubbers and filters | Highly variable |

[Unverified: efficiencies depend on design, operation, and fuel.]

#### 2.7 Atmospheric Dispersion

The **Gaussian plume model** estimates concentration downwind of a continuous point source:

$$C(x,y,z) = \frac{Q}{2\pi u\,\sigma_y\sigma_z}\exp\!\left(-\frac{y^2}{2\sigma_y^2}\right)\left[\exp\!\left(-\frac{(z-H)^2}{2\sigma_z^2}\right)+\exp\!\left(-\frac{(z+H)^2}{2\sigma_z^2}\right)\right]$$

where $Q$ is emission rate (g/s), $u$ is mean wind speed (m/s), $H$ is effective release height (m), and $\sigma_y$, $\sigma_z$ are horizontal and vertical dispersion coefficients (m), which grow with downwind distance and depend on atmospheric stability. At ground level ($z=0$) on the plume centerline ($y=0$) this reduces to:

$$C = \frac{Q}{\pi u\,\sigma_y\sigma_z}\exp\!\left(-\frac{H^2}{2\sigma_z^2}\right)$$

**Example**

$Q = 10$ g/s, $u = 5$ m/s, $H = 50$ m, and at a given downwind distance $\sigma_y = 80$ m and $\sigma_z = 40$ m:

$$C = \frac{10}{\pi \times 5 \times 80 \times 40}\exp\!\left(-\frac{2500}{3200}\right) \approx 1.989\times 10^{-4} \times 0.4578 \approx 9.11\times 10^{-5} \text{ g/m}^3$$

That is about 91 µg/m³.

**Box model for an urban airshed.** Assuming steady state, well-mixed air, and no chemistry or deposition:

$$C_{ss} = C_{background} + \frac{Q_{total}}{u\,W\,H_{mix}}$$

where $W$ is the city's crosswind width and $H_{mix}$ is the mixing height.

**Example**

A city 20 km wide emits 50 g/s of a primary pollutant, wind speed is 2 m/s, and mixing height is 500 m:

$$\Delta C = \frac{50}{2 \times 20{,}000 \times 500} = 2.5\times 10^{-6} \text{ g/m}^3 = 2.5\ \mu g/m^3$$

**Key Points**

- Low wind speed and low mixing height (temperature inversions, stagnation) raise concentrations for the same emissions.
- Gaussian plume results are screening estimates. Complex terrain, buildings, chemistry, and long-range transport require advanced models (for example chemical transport models and regulatory dispersion models). Model behavior varies by version and configuration.

---

### Part 3: Health and Environmental Effects

#### 3.1 Health Burden

Long-term exposure to fine particles is associated with ischemic heart disease, stroke, chronic obstructive pulmonary disease, lung cancer, lower respiratory infections, and adverse birth outcomes. Short-term exposure is associated with asthma exacerbations and cardiovascular events. WHO estimates attribute several million premature deaths per year to ambient (outdoor) air pollution and a similar order of magnitude to household air pollution from cooking and heating with solid fuels [Unverified: estimates differ across WHO, Global Burden of Disease, and other assessments, and are revised between editions]. The IARC classified outdoor air pollution and particulate matter as carcinogenic to humans (Group 1) in 2013.

Vulnerable groups include children, older adults, people with heart or lung disease, pregnant people, outdoor workers, and low-income communities that are often exposed to higher concentrations.

#### 3.2 Exposure–Response and Health Impact Calculations

Epidemiological studies commonly express risk as a **relative risk (RR)** per increment of concentration. A log-linear concentration–response function is:

$$RR = \exp(\beta\,\Delta C) = RR_{10}^{\Delta C/10}$$

where $RR_{10}$ is the relative risk per 10 µg/m³ and $\Delta C$ is the concentration above a counterfactual level. The **attributable fraction** is:

$$AF = \frac{RR - 1}{RR}$$

and attributable cases are:

$$\Delta M = y_0 \times Pop \times AF$$

where $y_0$ is the baseline annual rate of the health outcome.

**Example**

A population of 1,000,000 experiences an annual mean PM2.5 of 35 µg/m³. The counterfactual is 5 µg/m³ ($\Delta C = 30$), $RR_{10} = 1.08$ (illustrative), and the baseline all-cause mortality rate is 0.008 per year (800 per 100,000).

- $RR = 1.08^{3} = 1.2597$
- $AF = 0.2597/1.2597 \approx 0.2062$
- $\Delta M = 0.008 \times 1{,}000{,}000 \times 0.2062 \approx 1{,}649$ attributable deaths per year

Published assessments use outcome-specific, age-specific functions, and large-scale analyses such as the Global Burden of Disease use non-log-linear integrated exposure–response curves, so this calculation is for illustration.

**Key Points**

- Attributable-burden estimates depend on the counterfactual concentration, the exposure–response function, population age structure, and baseline disease rates.
- Concentration–response relationships are most uncertain at very high concentrations, where few cohort studies exist.
- The estimate is a statistical attribution for a population and says nothing about which individual cases were caused by pollution.

#### 3.3 Environmental Effects

| Effect | Mechanism | Consequence |
| --- | --- | --- |
| Acid deposition | SO₂ and NOx oxidize to sulfuric and nitric acid and deposit as wet or dry deposition | Soil and lake acidification, forest damage, corrosion of materials |
| Nitrogen deposition | Reactive nitrogen (NOx, NH₃) deposits on land and water | Eutrophication, shifts in plant communities, biodiversity loss |
| Ozone damage to vegetation | Ozone enters leaf stomata and damages tissue | Reduced crop yields and plant growth, with consequences for carbon uptake |
| Visibility reduction | Particle light scattering and absorption | Haze |
| Materials damage | Acid gases and particles | Corrosion and soiling of buildings and heritage |
| Mercury deposition | Atmospheric transport and deposition of mercury | Methylation in aquatic systems and accumulation in fish |

Rain is naturally slightly acidic (about pH 5.6) because dissolved CO₂ forms carbonic acid. Since $pH = -\log_{10}[H^+]$, rain at pH 4.6 has ten times the hydrogen ion concentration of rain at pH 5.6.

**Example**

At pH 5.6, $[H^+] = 10^{-5.6} \approx 2.5\ \mu mol/L$. At pH 4.6, $[H^+] = 10^{-4.6} \approx 25\ \mu mol/L$.

---

### Part 4: Air Pollution and Climate Interactions

#### 4.1 Pollutants as Climate Forcers

| Species | Climate effect | Approx. atmospheric lifetime |
| --- | --- | --- |
| CO₂ | Long-lived warming | Centuries, with a fraction persisting for millennia |
| Methane (CH₄) | Warming; also a precursor of tropospheric ozone | About 12 years |
| Tropospheric ozone | Warming | Days to weeks |
| Black carbon | Warming (absorbs sunlight; darkens snow and ice when deposited) | Days to about a week or two |
| Sulfate aerosol | Cooling (scatters sunlight, brightens clouds) | Days to about a week |
| Nitrate aerosol | Cooling | Days |
| Organic aerosol | Mostly cooling, with absorbing "brown carbon" components | Days |
| Hydrofluorocarbons and other fluorinated gases | Strong warming per unit mass | Years to millennia depending on species |

Short-lived climate pollutants (methane, black carbon, tropospheric ozone, HFCs) offer a rapid climate benefit when reduced, and reductions often also improve health.

The **Global Warming Potential (GWP)** converts a gas emission to CO₂-equivalent over a time horizon (commonly 100 years):

$$CO_2e = \sum_i m_i \times GWP_i$$

**Example**

Using approximate IPCC Fifth Assessment Report 100-year values, methane 28 and nitrogen trifluoride (NF₃) about 16,100: 10 t CH₄ gives $10 \times 28 = 280$ tCO₂e, and 1 t NF₃ gives about 16,100 tCO₂e. GWP values differ between IPCC assessment reports and depend on whether climate–carbon feedbacks are included, so record which version is used [Unverified: verify against the assessment report adopted by the applicable reporting standard].

#### 4.2 Aerosol Masking

Aerosols from fossil fuel and biomass burning exert a net cooling effect that offsets part of greenhouse gas warming. The IPCC Sixth Assessment Report estimates a substantial negative effective radiative forcing from aerosols over the industrial era, with large uncertainty (roughly −1.3 W/m², with a range of about −2.0 to −0.6 W/m²) [Unverified: confirm values in the current IPCC report]. Cutting SO₂ emissions therefore brings large health benefits but removes some cooling, an effect that can add modestly to near-term warming. The 2020 global limit on sulfur in shipping fuel (from 3.5% to 0.5% by mass) is a case study of this trade-off, and the size of its warming effect is still debated [Unverified].

**Key Points**

- Policies that reduce CO₂-emitting combustion generally reduce co-emitted pollutants, which gives large health co-benefits.
- Reducing cooling aerosols without reducing greenhouse gases can transiently increase warming, which makes air quality policy and climate policy ones that must be designed together.
- Biomass burning and some diesel combustion emit black carbon and organics with different net climate effects than fossil sulfur.

#### 4.3 Climate Effects on Air Quality

| Mechanism | Effect |
| --- | --- |
| Higher temperatures | Faster ozone formation; higher biogenic VOC emissions from vegetation |
| Stagnation and altered circulation | Longer pollutant buildup episodes in some regions |
| Wildfires | More frequent and intense fires emit large quantities of PM2.5, CO, and ozone precursors, sometimes degrading air quality thousands of kilometres away |
| Drought and dust | More windblown dust |
| Humidity and precipitation changes | Altered wet removal of particles |

This is often called the **climate penalty** on ozone: for a given emissions level, warming tends to raise ozone concentrations in many polluted regions [Inference: magnitude varies by region and model].

#### 4.4 Stratospheric Ozone Depletion

Ozone in the stratosphere shields the surface from ultraviolet radiation, whereas ozone near the surface is a pollutant. Chlorofluorocarbons (CFCs) and other ozone-depleting substances release chlorine and bromine in the stratosphere that catalytically destroy ozone. The **Montreal Protocol** (1987) phased out these substances and is widely regarded as a successful international environmental agreement. Its **Kigali Amendment** (2016) phases down hydrofluorocarbons, which do not deplete ozone but are strong greenhouse gases. Substances are rated by **ozone depletion potential (ODP)**, with CFC-11 defined as 1.

---

### Part 5: Toxic Substances

#### 5.1 Major Classes

| Class | Examples | Sources | Concerns |
| --- | --- | --- | --- |
| Heavy metals and metalloids | Lead, mercury, cadmium, arsenic, chromium(VI) | Mining, smelting, coal combustion, batteries, industrial processes, natural geology | Neurotoxicity, kidney damage, cancer; persistent in soils and sediments |
| Persistent organic pollutants (POPs) | PCBs, DDT and other organochlorine pesticides, dioxins and furans | Legacy industrial chemicals, combustion, pesticides | Persistence, bioaccumulation, long-range transport, endocrine and reproductive effects |
| PFAS (per- and polyfluoroalkyl substances) | PFOA, PFOS and thousands of related compounds | Firefighting foams, coatings, textiles, electronics and semiconductor manufacturing | Extreme environmental persistence, widespread detection, immune and other health effects for some members |
| Pesticides and herbicides | Organophosphates, neonicotinoids, glyphosate | Agriculture, pest control | Acute toxicity, pollinator effects, aquatic toxicity |
| Volatile organic compounds | Benzene, formaldehyde, solvents | Fuels, industrial solvents, building materials | Carcinogenicity, ozone precursors |
| Endocrine-disrupting chemicals | Some phthalates, bisphenols, certain flame retardants | Plastics, consumer products | Hormonal system interference at low doses |
| Flame retardants | Brominated compounds, organophosphates | Electronics, textiles, furniture | Persistence, bioaccumulation, developmental effects for some |
| Asbestos and fibers | Asbestos | Legacy building materials | Mesothelioma, lung cancer |
| Radionuclides | Radon, radioactive waste constituents | Natural geology, nuclear industry | Lung cancer (radon), long-lived contamination |
| Plastic additives and microplastics | Plasticizers, stabilizers, particles | Plastic products, tire wear, textiles | Ecological and potential human health effects, an active research area |

#### 5.2 Toxicology and Risk Assessment

**Dose–response.** Toxic effects generally increase with dose. Many non-cancer effects are assumed to have a threshold below which no adverse effect is expected, and many regulatory cancer assessments assume no threshold (a linear relationship at low dose). Some endocrine-active chemicals show non-monotonic responses, a topic that remains debated.

Key terms:

| Term | Meaning |
| --- | --- |
| NOAEL | No-observed-adverse-effect level in a study |
| LOAEL | Lowest-observed-adverse-effect level |
| Reference dose (RfD) | Estimated daily exposure unlikely to cause appreciable harm, typically $RfD = NOAEL/UF$ with uncertainty factors $UF$ |
| Cancer slope factor (CSF) | Risk per unit lifetime average daily dose |
| LC50 / LD50 | Concentration or dose lethal to 50% of test organisms |

**Exposure assessment.** For ingestion of a contaminant in water, the average daily dose is:

$$ADD = \frac{C \times IR \times EF \times ED}{BW \times AT}$$

where $C$ is concentration (mg/L), $IR$ is intake rate (L/day), $EF$ is exposure frequency (days/year), $ED$ is exposure duration (years), $BW$ is body weight (kg), and $AT$ is averaging time (days). For non-cancer effects, $AT = ED \times 365$. For cancer, $AT = 70 \times 365$ (lifetime), giving the lifetime average daily dose (LADD).

**Risk characterization.**

$$HQ = \frac{ADD}{RfD} \qquad HI = \sum_i HQ_i \qquad Risk_{cancer} = LADD \times CSF$$

A hazard quotient above 1 indicates that exposure exceeds the reference dose and warrants attention. Cancer risk benchmarks used by regulators commonly fall in the range of one in a million ($10^{-6}$) to one in ten thousand ($10^{-4}$), depending on jurisdiction and context.

**Example**

A hypothetical contaminant is present in drinking water at 0.02 mg/L. Assume $IR = 2$ L/day, $EF = 350$ days/year, $ED = 30$ years, $BW = 70$ kg, $RfD = 3\times 10^{-4}$ mg/kg/day, and $CSF = 1.5$ (mg/kg/day)⁻¹ (illustrative values).

- Non-cancer: $ADD = \dfrac{0.02 \times 2 \times 350 \times 30}{70 \times 10{,}950} = \dfrac{420}{766{,}500} \approx 5.48\times 10^{-4}$ mg/kg/day
- $HQ = 5.48\times 10^{-4} / 3\times 10^{-4} \approx 1.83$ (above 1)
- Cancer: $LADD = \dfrac{420}{70 \times 25{,}550} \approx 2.35\times 10^{-4}$ mg/kg/day
- $Risk = 2.35\times 10^{-4} \times 1.5 \approx 3.5\times 10^{-4}$, or about 3.5 in 10,000

**Key Points**

- Risk assessments rely on assumptions (default body weight, intake rate, uncertainty factors) that should be stated.
- Mixtures can produce additive or interactive effects, while standard assessments mostly evaluate chemicals one at a time or by summing hazard quotients.
- The **IARC classification** rates evidence of carcinogenicity (Group 1: carcinogenic to humans; 2A: probably; 2B: possibly; 3: not classifiable). The classification reflects strength of evidence of hazard, not the size of risk at a given exposure.

#### 5.3 Persistence, Bioaccumulation, and Long-Range Transport

A substance of high concern is typically **persistent**, **bioaccumulative**, and **toxic** (PBT), and may undergo long-range transport. Degradation commonly follows first-order kinetics:

$$C(t) = C_0\,e^{-kt} \qquad k = \frac{\ln 2}{t_{1/2}}$$

**Example**

A compound with a half-life of 8 years in soil. The fraction remaining after 20 years is:

$$2^{-20/8} = 2^{-2.5} \approx 0.177$$

About 17.7% remains, so persistent chemicals continue to cause exposure long after emissions stop.

Bioaccumulation is quantified by:

| Metric | Definition |
| --- | --- |
| Bioconcentration factor (BCF) | $C_{organism}/C_{water}$ for uptake from water |
| Bioaccumulation factor (BAF) | Uptake from all sources (water, food, sediment) |
| Biomagnification factor / trophic magnification factor (TMF) | Increase in concentration per trophic level |

**Example**

With $BCF = 5000$ L/kg and water at 0.002 µg/L, tissue concentration is $5000 \times 0.002 = 10$ µg/kg. If the TMF is 3, then three trophic levels up the concentration is $10 \times 3^{3} = 270$ µg/kg.

Methylmercury illustrates biomagnification: inorganic mercury from coal combustion and artisanal gold mining is methylated by microbes, accumulates in fish, and concentrates in top predators and the people who eat them. Semi-volatile POPs undergo repeated evaporation and deposition ("grasshopper effect"), reaching remote regions such as the Arctic.

#### 5.4 Chemicals Governance

| Instrument | Scope |
| --- | --- |
| Stockholm Convention (adopted 2001, in force 2004) | Eliminates or restricts listed persistent organic pollutants |
| Minamata Convention on Mercury (adopted 2013, in force 2017) | Controls mercury mining, products, emissions, and releases |
| Basel Convention | Controls transboundary movement and disposal of hazardous wastes, including electronic waste |
| Rotterdam Convention | Prior informed consent for trade in certain hazardous chemicals and pesticides |
| Montreal Protocol and Kigali Amendment | Ozone-depleting substances and HFCs |
| EU REACH | Registration, evaluation, authorization, and restriction of chemicals |
| EU RoHS | Restricts certain hazardous substances in electrical and electronic equipment |
| EU WEEE Directive | Collection and recycling of electronic waste |
| U.S. Toxic Substances Control Act (TSCA) | Chemical review and regulation in the United States |
| Pollutant release and transfer registers (E-PRTR, U.S. Toxics Release Inventory) | Public reporting of facility-level releases |

Lists of regulated substances, restriction thresholds, and PFAS rules are changing rapidly. Verify current text before compliance decisions [Unverified: status evolves].

---

### Part 6: Indoor Air, Noise, Light, and Plastics

#### 6.1 Indoor and Household Air Pollution

People spend most of their time indoors. Sources include cooking and heating with solid fuels (wood, charcoal, dung, coal) and kerosene, tobacco smoke, combustion appliances, building materials, cleaning products, radon from soil, and infiltration of outdoor pollution. A steady-state mass balance for an indoor pollutant gives:

$$C_{in} = C_{out}\,P + \frac{G}{Q}$$

where $P$ is the penetration factor, $G$ is the indoor generation rate (µg/h), and $Q$ is the effective clean-air supply rate (m³/h). With $P=1$ and no deposition, the indoor excess equals $G/Q$.

**Example**

A 50 m³ room with 0.5 air changes per hour has $Q = 25$ m³/h. An indoor source emitting 1,000 µg/h of PM2.5 raises concentration by $1000/25 = 40$ µg/m³. Adding a portable air cleaner with a clean air delivery rate of 150 m³/h gives $Q = 175$ m³/h and an excess of $1000/175 \approx 5.7$ µg/m³.

**Key Points**

- Ventilation and filtration trade off against energy use and outdoor air quality. Where outdoor air is polluted, filtration of recirculated air is preferred over simply increasing intake.
- Clean cooking transitions (LPG, electricity, improved biomass stoves) are major levers for household air pollution.
- Indoor CO₂ concentration is a common proxy for ventilation adequacy but does not measure particulate or chemical pollutants.

#### 6.2 Noise

Sound level uses a logarithmic scale:

$$L = 10\log_{10}\!\left(\frac{I}{I_0}\right)\ \text{dB}$$

Levels from several sources combine as:

$$L_{total} = 10\log_{10}\!\left(\sum_i 10^{L_i/10}\right)$$

**Example**

Two sources of 60 dB each: $10\log_{10}(2\times 10^{6}) \approx 63.0$ dB, so doubling the number of identical sources adds about 3 dB. For a point source in free field, level falls by $20\log_{10}(r_2/r_1)$: a source at 70 dB at 10 m is $70 - 20\log_{10}(4) \approx 58$ dB at 40 m.

Chronic noise exposure is associated with sleep disturbance and cardiovascular effects. Data center chillers, generators, and cooling fans are typical noise sources requiring siting and mitigation measures.

#### 6.3 Light Pollution and Plastics

Artificial light at night disrupts nocturnal animals, insect populations, bird migration, and human circadian rhythms. Mitigations include shielded, downward-directed, warm-spectrum, and dimmable lighting.

Plastic pollution arises from mismanaged waste, tire and textile wear, and product losses. Fragmentation produces microplastics found in oceans, freshwater, soils, air, and food. Plastics also carry chemical additives. Health consequences for humans are an active research area [Unverified: evidence on human effects is still developing].

---

### Part 7: Digital Sector Footprint and Mitigation

#### 7.1 Pathways

| Pathway | Pollutants and issues |
| --- | --- |
| Electricity generation | NOx, SO₂, PM2.5, mercury, and CO₂ from fossil generation, scaled by grid mix |
| On-site backup generation | Diesel generators emit NOx and PM during testing and outages, with local permit limits on running hours |
| Semiconductor and electronics manufacturing | Fluorinated gases (NF₃, SF₆, CF₄) with very high GWP, solvents, acids, arsenic compounds, PFAS use, wastewater |
| Mining and refining of materials | Tailings, acid mine drainage, dust, mercury in some artisanal gold mining, radioactive thorium and uranium in some rare earth ores |
| Batteries and UPS | Lead-acid battery lead handling and recycling, lithium-ion thermal runaway releasing toxic gases including hydrogen fluoride |
| Electronic waste | Lead, mercury, cadmium, brominated flame retardants; informal recycling (open burning, acid leaching) causes severe exposure |
| Facility noise and light | Cooling equipment noise, security lighting |
| Construction | Dust and diesel emissions |

The Global E-waste Monitor reported roughly 62 million tonnes of e-waste generated worldwide in 2022, with only about a fifth documented as formally collected and recycled [Unverified: confirm against the latest edition].

#### 7.2 Mitigation Practices

1. **Cleaner electricity:** Procure low-carbon electricity, which usually also reduces NOx, SO₂, and PM from generation.
2. **Backup power:** Use battery storage, grid services, or lower-emission generators (for example certified high-tier engines with SCR and particulate filters), and minimize testing hours.
3. **Hardware lifecycle:** Extend device life, repair, reuse, and use certified recyclers that avoid informal processing. Prefer suppliers that comply with RoHS-type substance restrictions.
4. **Supply chain due diligence:** Screen suppliers for chemical management, wastewater treatment, and responsible mining practices.
5. **Fluorinated gas abatement:** Request that semiconductor suppliers use point-of-use abatement and lower-GWP chemistries.
6. **Siting:** Screen sites against local air quality, nearby populations, and permitting limits to avoid adding pollution to an already overburdened airshed.
7. **Noise controls:** Enclosures, barriers, quieter equipment, and setback distances.
8. **Disclosure:** Report emissions and chemical releases using recognized frameworks.

#### 7.3 Air Pollutant Intensity of Electricity

For emissions of pollutant $p$ from a generation mix, the average intensity parallels the carbon-intensity calculation:

$$EF_{p,grid} = \frac{\sum_{i} E_i\,EF_{p,i}}{\sum_{i} E_i}$$

where $E_i$ is generation from source $i$ and $EF_{p,i}$ is its emission factor for pollutant $p$ (g/kWh). Health damages associated with a kWh depend on pollutant, location, stack height, and downwind population, so the same emission rate can have very different health effects in different places.

**Key Points**

- Average and marginal emission rates for NOx and SO₂ differ from those for CO₂, because the plants that respond to changes in demand vary in controls and fuel.
- Shifting flexible digital workloads to lower-carbon hours may not minimize air-pollution health damages in the same hours [Inference: the correlation between carbon intensity and NOx/SO₂ intensity is positive in many fossil-heavy grids but not guaranteed].

#### 7.4 Digital Tools for Pollution Management

| Tool | Application |
| --- | --- |
| Satellite instruments (for example TROPOMI on Sentinel-5P for NO₂, aerosol optical depth from MODIS or VIIRS) | Regional and global maps of pollution, plume tracking, estimating emissions |
| Regulatory monitoring networks | Reference-grade measurements of criteria pollutants |
| Low-cost sensors | Dense neighborhood-scale monitoring, requiring calibration and quality control |
| Chemical transport models and reanalysis | Forecasting and source attribution (for example CAMS reanalysis) |
| Machine learning | Air quality forecasting, land-use regression, satellite-based PM2.5 estimation, detecting methane leaks and illegal burning |
| Open platforms | Aggregation of measurements from many sources |
| Chemical compliance software | Tracking substances in products across supply chains |

**Key Points**

- Low-cost PM sensors respond to humidity and particle composition, so uncorrected readings can differ substantially from reference instruments.
- Satellite-derived concentrations depend on retrieval assumptions, cloud cover, and ground validation.
- Model training and inference consume electricity, so carbon and pollution costs of analysis should be weighed against decision value.

---

### Part 8: Monitoring and Data Sources

| Source | Content | Notes |
| --- | --- | --- |
| OpenAQ | Aggregated open air quality measurements from many countries | Quality and coverage depend on contributing networks |
| U.S. EPA AirNow and Air Quality System | U.S. regulatory monitor data and AQI | U.S. coverage |
| European Environment Agency air quality data | European monitoring station data and assessments | Reporting years and validation levels vary |
| Copernicus Atmosphere Monitoring Service (CAMS) | Global and European forecasts and reanalysis | Modeled, not measured |
| NASA and ESA satellite products | NO₂, aerosol, ozone, fire, methane observations | Resolution and retrieval uncertainty vary |
| WHO Ambient Air Quality Database | City-level annual concentrations | Updated periodically |
| Global Burden of Disease (IHME) | Estimated health burden by risk factor and country | Methodology revised across editions |
| Pollutant release and transfer registers (E-PRTR, TRI) | Facility-level releases and transfers | Reporting thresholds apply |
| IARC Monographs | Carcinogenicity classifications | Hazard classification, not risk |
| EPA IRIS, ATSDR, ECHA databases | Toxicity values, profiles, registered substances | Updated on varying schedules |
| Global E-waste Monitor | E-waste generation and recycling statistics | Estimates based on modeled flows |

API formats, licensing, and access terms for these services change, so confirm current documentation before building automated pipelines.

---

### Part 9: Management and Policy

#### 9.1 Air Quality Management Cycle

```mermaid
flowchart TD
    A["Compile emission inventory"] --> B["Monitor and model concentrations"]
    B --> C["Apportion sources: transport, industry, energy, residential, natural"]
    C --> D["Set targets aligned with health guidelines"]
    D --> E["Select controls: fuel switching, technology standards, planning, behavior"]
    E --> F["Implement and enforce"]
    F --> G["Evaluate outcomes: concentrations, exposure, health"]
    G --> H{"Targets met?"}
    H -- "No" --> C
    H -- "Yes" --> I["Maintain, tighten, and report"]
```

#### 9.2 Policy Instruments

| Instrument | Examples |
| --- | --- |
| Ambient standards and limit values | National standards, EU directives |
| Emission standards | Vehicle emission standards (Euro, Tier), industrial emission limits, fuel quality standards |
| Market-based | Emissions trading (for example for SO₂ and NOx), taxes, congestion charging |
| Planning and infrastructure | Low-emission zones, public transport, electrification, clean cooking programs |
| Regional agreements | Convention on Long-range Transboundary Air Pollution and its protocols |
| Information and warning | AQI alerts, health advisories |

Regulatory details differ by jurisdiction and are frequently updated (for example the EU's revised ambient air quality directive and U.S. standards), so verify the current requirements [Unverified: confirm current text and compliance dates].

**Key Points**

- Co-benefit analysis shows that decarbonization measures such as electrifying transport, phasing out coal, and clean cooking typically produce health benefits that can offset a substantial share of mitigation costs [Unverified: magnitude varies by region and study].
- Controlling a single pollutant can leave others unaddressed, so multi-pollutant planning is more effective.
- Environmental justice considerations matter because exposure is often highest in communities with the least political and economic power.

---

### Part 10: Practical Implementation

#### 10.1 Unit Conversion

**Example**

```python
MOLAR_VOLUME_25C = 24.45  # L/mol at 25 C and 1 atm

def ppb_to_ugm3(ppb, molar_mass, molar_volume=MOLAR_VOLUME_25C):
    return ppb * molar_mass / molar_volume

def ugm3_to_ppb(ugm3, molar_mass, molar_volume=MOLAR_VOLUME_25C):
    return ugm3 * molar_volume / molar_mass

print(round(ppb_to_ugm3(40, 46.01), 1))     # NO2, 40 ppb
print(round(ugm3_to_ppb(10, 46.01), 1))     # NO2, 10 ug/m3
print(round(ugm3_to_ppb(100, 48.00), 1))    # O3, 100 ug/m3
```

**Output**

```text
75.3
5.3
50.9
```

#### 10.2 Air Quality Index for PM2.5

**Example**

```python
import math

# Illustrative U.S.-style 24-hour PM2.5 breakpoints; verify current values before use.
PM25_BREAKPOINTS = [
    (0.0, 9.0, 0, 50),
    (9.1, 35.4, 51, 100),
    (35.5, 55.4, 101, 150),
    (55.5, 125.4, 151, 200),
    (125.5, 225.4, 201, 300),
    (225.5, 325.4, 301, 500),
]

def aqi_pm25(conc):
    c = math.floor(conc * 10 + 1e-9) / 10  # truncate to one decimal
    for c_lo, c_hi, i_lo, i_hi in PM25_BREAKPOINTS:
        if c_lo <= c <= c_hi:
            return round((i_hi - i_lo) / (c_hi - c_lo) * (c - c_lo) + i_lo)
    raise ValueError("Concentration outside breakpoint table")

print(aqi_pm25(20.0), aqi_pm25(60.0))
```

**Output**

```text
71 154
```

#### 10.3 Gaussian Plume (Ground-Level Centerline)

**Example**

```python
import math

def plume_ground_centerline_ugm3(q_gs, u, h, sigma_y, sigma_z):
    c_gm3 = q_gs / (math.pi * u * sigma_y * sigma_z) * math.exp(-h**2 / (2 * sigma_z**2))
    return c_gm3 * 1e6

print(round(plume_ground_centerline_ugm3(10, 5, 50, 80, 40), 1))
```

**Output**

```text
91.1
```

Dispersion coefficients depend on distance and stability class, so this function takes them as given inputs and does not model their growth.

#### 10.4 Health Impact Estimate

**Example**

```python
def attributable_deaths(c_exposed, c_counterfactual, rr_per_10, baseline_rate, population):
    delta = max(c_exposed - c_counterfactual, 0.0)
    rr = rr_per_10 ** (delta / 10)
    af = (rr - 1) / rr
    return rr, af, baseline_rate * population * af

rr, af, deaths = attributable_deaths(35, 5, 1.08, 0.008, 1_000_000)
print(round(rr, 4), round(af, 4), round(deaths))
```

**Output**

```text
1.2597 0.2062 1649
```

#### 10.5 Hazard Quotient and Cancer Risk

**Example**

```python
def average_daily_dose(c_mg_l, ir_l_day, ef_d_yr, ed_yr, bw_kg, at_days):
    return c_mg_l * ir_l_day * ef_d_yr * ed_yr / (bw_kg * at_days)

add = average_daily_dose(0.02, 2, 350, 30, 70, 30 * 365)     # non-cancer
ladd = average_daily_dose(0.02, 2, 350, 30, 70, 70 * 365)    # lifetime
rfd = 3e-4      # mg/kg/day, illustrative
csf = 1.5       # (mg/kg/day)^-1, illustrative

print(f"{add:.3e}", round(add / rfd, 2), f"{ladd:.3e}", f"{ladd * csf:.2e}")
```

**Output**

```text
5.479e-04 1.83 2.348e-04 3.52e-04
```

#### 10.6 Emission Estimate and Persistence

**Example**

```python
def emissions_tonnes(power_kw, load, hours, ef_g_per_kwh, control=0.0):
    kwh = power_kw * load * hours
    return kwh * ef_g_per_kwh * (1 - control) / 1e6

nox_uncontrolled = emissions_tonnes(2000, 0.75, 200, 7)
nox_scr = emissions_tonnes(2000, 0.75, 200, 7, control=0.9)
co2 = emissions_tonnes(2000, 0.75, 200, 700)
print(round(nox_uncontrolled, 2), round(nox_scr, 2), round(co2, 1))

def fraction_remaining(years, half_life_years):
    return 2 ** (-years / half_life_years)

print(round(fraction_remaining(20, 8), 3))
```

**Output**

```text
2.1 0.21 210.0
0.177
```

---

### Part 11: Limitations and Common Pitfalls

1. **Comparing concentrations across different averaging times or reference conditions:** Annual means, 24-hour values, and 8-hour maxima are not interchangeable, and µg/m³ conversions depend on temperature and pressure assumptions.
2. **Treating AQI as a physical measurement:** AQI is a scaled index with country-specific breakpoints, so values from different systems are not directly comparable.
3. **Ignoring secondary formation:** Cutting primary PM emissions may not reduce PM2.5 if precursor gases (SO₂, NOx, NH₃, VOCs) are unchanged.
4. **Assuming NOx reductions always reduce ozone:** In VOC-limited urban areas, NOx cuts can raise ozone locally.
5. **Over-interpreting attributable-death estimates:** They depend on the counterfactual concentration, exposure–response function, and baseline rates, and represent population statistics rather than identified cases.
6. **Using uncorrected low-cost sensor data:** Humidity and composition biases can be large, so calibration and co-location with reference monitors are needed.
7. **Equating hazard with risk:** A hazardous substance with no exposure pathway poses little risk, and a modest hazard with wide exposure can matter greatly.
8. **Evaluating chemicals one at a time:** Real exposures involve mixtures, and cumulative effects are poorly captured by single-substance thresholds.
9. **Overlooking upstream pollution:** For digital organizations, the largest pollution burdens often occur in electricity generation, hardware manufacturing, mining, and e-waste handling rather than on site.
10. **Assuming carbon-optimal actions are pollution-optimal:** The grid hours with lowest CO₂ intensity do not always have the lowest NOx, SO₂, or PM intensity.
11. **Ignoring aerosol trade-offs:** Large SO₂ cuts bring health benefits but reduce aerosol cooling, so climate and air quality policies need joint design.
12. **Using stale regulatory values:** Standards, restricted-substance lists, GWP values, and PFAS rules change, so record the source and date [Unverified: verify current values before reporting or compliance].

---

**Key Points**

- Pollution analysis follows the source–pathway–receptor chain, and risk depends on both hazard and exposure.
- Outdoor air pollutants include primary emissions and secondary products such as ozone and fine particles, whose formation depends on chemistry, sunlight, and meteorology.
- PM2.5 is the pollutant with the largest documented health burden, and WHO guideline values are far lower than many national standards.
- Health impact estimates use relative risk, attributable fraction, baseline rates, and population, and each input carries uncertainty.
- Air pollution and climate are coupled through co-emitted pollutants, short-lived climate forcers, aerosol cooling, and climate-driven changes in ozone and wildfire smoke.
- Toxic substances are assessed through dose–response, exposure, and risk characterization, and persistence and bioaccumulation extend exposure across space and time.
- International conventions and national chemical laws regulate persistent, hazardous, and trade-relevant substances, and they change over time.
- Digital infrastructure contributes to pollution through electricity generation, backup generators, manufacturing, mining, and e-waste, and digital tools are central to measuring and managing pollution.
- Effective management combines source control, multi-pollutant planning, monitoring, enforcement, and attention to equity.

**Conclusion**

Pollution, air quality, and toxic substances form a connected set of environmental pressures that share sources with climate change and amplify or offset it through chemistry and aerosol effects. Sound assessment requires consistent units and averaging times, explicit exposure–response and risk assumptions, attention to secondary formation and persistence, and awareness of local conditions. For digital organizations, credible sustainability work covers on-site emissions and equipment, the air-pollutant and carbon intensity of purchased electricity, and the manufacturing, mining, and end-of-life impacts of hardware, while using monitoring and analytics to improve outcomes for the people and ecosystems affected.

**Related Topics**

- Atmospheric Chemistry and Ozone Formation
- Particulate Matter Source Apportionment and Health Epidemiology
- Short-Lived Climate Pollutants and Methane Mitigation
- Air Quality Modeling and Satellite Remote Sensing
- Low-Cost Sensor Networks and Calibration
- Toxicology, Chemical Risk Assessment, and the Precautionary Principle
- Persistent Organic Pollutants and PFAS Management
- Electronic Waste, Circular Electronics, and Responsible Recycling
- Semiconductor Manufacturing Emissions and Fluorinated Gas Abatement
- Data Center Backup Power, Emissions Permitting, and Siting
- Marginal Emissions and Health-Weighted Carbon-Aware Computing
- Environmental Justice and Exposure Inequality