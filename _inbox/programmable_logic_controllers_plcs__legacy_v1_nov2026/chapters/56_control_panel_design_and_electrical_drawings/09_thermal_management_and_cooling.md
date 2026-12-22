## Thermal Management and Cooling


### Overview

**Thermal management** in a PLC control panel is the practice of calculating, controlling, and monitoring the temperature inside an enclosure so that every component operates within its rated temperature range for its full service life. Nearly all the electrical power lost inside a panel becomes heat, and a sealed enclosure traps it. That heat is released by power supplies, variable frequency drives (VFDs), transformers, contactors, PLC modules, and network equipment. Heat can also enter from outside through ambient air and solar radiation.

Enclosure protection ratings add a design constraint. NEMA 250 Type ratings (for example Type 4X) and IEC 60529 IP codes (for example IP66) classify how well an enclosure excludes dust and water. Sealed, high-rated enclosures prohibit free air exchange, so heat must be rejected through the walls or removed by a cooling device that keeps the rating intact.

A complete thermal design answers five questions:

1. How much heat is generated inside the enclosure (heat load)?
2. How much heat can the enclosure dissipate by itself (passive dissipation)?
3. What is the highest internal air temperature that all components tolerate?
4. How much additional cooling or heating is needed, and by what method?
5. How will temperature be monitored, alarmed, and maintained over the life of the panel?

### Why Temperature Matters

Heat degrades electronics through several mechanisms:

- **Component aging.** The life of aluminum electrolytic capacitors, which are common in power supplies and drives, is commonly modeled with an Arrhenius-type relationship. A frequently cited rule of thumb is that life roughly doubles for every 10 K reduction in operating temperature. [Inference] The exact factor varies by capacitor series and manufacturer.
- **Derating and nuisance trips.** Drives and power supplies reduce output or fault on over-temperature, which causes unplanned downtime.
- **Memory and communication errors.** Operation near the upper limit raises the risk of erratic behavior in CPUs, network switches, and displays.
- **Battery wear.** Lead-acid and lithium backup batteries in UPS units and PLC CPUs lose capacity quickly when hot.
- **Condensation and corrosion** when temperature swings or cooling is set too low (covered in a later section).
- **Insulation and wiring stress.** Conductor ampacity falls as ambient temperature rises, and plastics embrittle.
- **Safety.** Overheated devices are a fire and shutdown risk.

Cold also matters. Many LCD displays, batteries, and relays have lower limits, and condensation risk rises during warm-up after a cold soak.

### Heat Transfer in an Enclosure

Heat leaves a sealed panel by three mechanisms:

| Mechanism | Description | Role in Panels |
| --- | --- | --- |
| **Conduction** | Heat flows through solids, from components to the mounting plate, heatsinks, and enclosure walls | Heat spreads through the back panel and walls; through-panel heatsink mounting |
| **Convection** | Heat is carried by moving air, either natural (buoyancy) or forced (fans) | Internal air stratification; external wall cooling; filter fans and circulation fans |
| **Radiation** | Heat is emitted and absorbed as infrared and visible radiation | Solar gain on outdoor panels; surface finish and color affect absorption |

Inside a sealed enclosure, natural convection causes **thermal stratification**: warm air rises and collects at the top while cooler air settles at the bottom. Temperature differences between the bottom and top of a tall enclosure can be large. [Inference] Differences on the order of 10 to 20 K are common in tall, densely loaded enclosures with no air circulation.

The steady-state energy balance of a panel is:

$$P_v + Q_{solar} = Q_{passive} + Q_{cool}$$

where $P_v$ is the internal power loss, $Q_{solar}$ is the radiation heat gain, $Q_{passive}$ is the heat rejected through the walls, and $Q_{cool}$ is the heat removed by an active cooling device. When $Q_{cool}$ is zero or negative, the enclosure needs no cooling and may need heating instead.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img" aria-label="Heat balance of a control panel enclosure showing internal losses, solar gain, passive wall dissipation and active cooling">
<rect x="0" y="0" width="720" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Enclosure Heat Balance (svg_diagram)</text>
<rect x="240" y="80" width="240" height="220" fill="#eef3f8" stroke="#1a4fa0" stroke-width="3" />
<rect x="260" y="105" width="60" height="45" fill="#fde7d3" stroke="#c26a00" stroke-width="2" />
<text x="290" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">VFD</text>
<rect x="330" y="105" width="60" height="45" fill="#fde7d3" stroke="#c26a00" stroke-width="2" />
<text x="360" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">PSU</text>
<rect x="400" y="105" width="60" height="45" fill="#fde7d3" stroke="#c26a00" stroke-width="2" />
<text x="430" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">PLC</text>
<text x="360" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Internal losses Pv = sum of device losses</text>
<text x="360" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Internal air temperature Ti</text>
<text x="360" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Ti must stay at or below the limit of the</text>
<text x="360" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">most temperature-sensitive component</text>
<line x1="300" y1="52" x2="300" y2="78" stroke="#c26a00" stroke-width="3" marker-end="url(#arrSun)" />
<text x="312" y="62" font-family="Arial, sans-serif" font-size="12" fill="#c26a00">Solar gain Qsolar (outdoor)</text>
<line x1="482" y1="120" x2="560" y2="120" stroke="#333333" stroke-width="3" marker-end="url(#arrOut)" />
<line x1="482" y1="190" x2="560" y2="190" stroke="#333333" stroke-width="3" marker-end="url(#arrOut)" />
<line x1="482" y1="260" x2="560" y2="260" stroke="#333333" stroke-width="3" marker-end="url(#arrOut)" />
<text x="568" y="180" font-family="Arial, sans-serif" font-size="12" fill="#222222">Passive wall</text>
<text x="568" y="196" font-family="Arial, sans-serif" font-size="12" fill="#222222">dissipation</text>
<text x="568" y="212" font-family="Arial, sans-serif" font-size="12" fill="#222222">k·A·(Ti − Ta)</text>
<rect x="188" y="140" width="50" height="100" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="213" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Cooler</text>
<line x1="188" y1="190" x2="110" y2="190" stroke="#1e7e34" stroke-width="3" marker-end="url(#arrCool)" />
<text x="104" y="176" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#1e7e34">Active cooling</text>
<text x="104" y="192" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#1e7e34">Qcool</text>
<text x="360" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Steady state: Pv + Qsolar = Qpassive + Qcool</text>
<text x="360" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Ta = ambient air temperature. If Ta exceeds Ti, Qpassive becomes negative (heat flows in).</text>
</svg>

### Component Temperature Limits

The internal design temperature, $T_{i,max}$, is set by the **most limiting component**, not by the PLC alone. Always take the limits from the datasheets of the actual products.

| Device Type | Typical Operating Limit (Inside Enclosure) | Notes |
| --- | --- | --- |
| PLC CPU and I/O modules (DIN-rail) | 0 to 55 or 60 °C | Some models offer extended ranges such as -20 to 60 °C or wider |
| 24 VDC DIN-rail power supplies | Full load up to about 50 to 60 °C | Output derates above that, commonly to a 70 °C maximum |
| VFDs (open or IP20 type) | 40 to 50 °C without derating | Derating above that; often the limiting component |
| Servo drives | 40 to 45 °C | Model-dependent |
| Soft starters | 40 to 50 °C | Bypass and non-bypass types differ |
| Industrial Ethernet switches | 0 to 60 °C standard; -40 to 75 °C extended | Fanless designs rely on enclosure airflow |
| LCD HMIs | 0 to 50 °C | Display lifetime and readability fall at the upper limit |
| VRLA / lithium backup batteries | Optimal near 20 to 25 °C | Battery life falls sharply with heat |
| Circuit breakers and contactors | Often rated for 40 °C reference with derating above | Trip curves shift with temperature |

[Inference] The values above are typical ranges. They differ significantly between manufacturers, series, and mounting orientation, so verify against the datasheet.

Default ambient assumptions in electrical standards also matter. IEC 60204-1 (electrical equipment of machines) assumes an ambient air temperature between +5 °C and +40 °C, with the 24-hour average not exceeding 35 °C, at altitudes up to 1000 m. NFPA 79 uses similar default operating conditions. Panels expected to exceed these conditions must be designed and marked accordingly.

### Calculating the Heat Load

#### Sources of Heat

| Source | How to Estimate | Typical Magnitude |
| --- | --- | --- |
| **PLC CPU and I/O modules** | Datasheet power dissipation (W) per module | A few W per module |
| **24 VDC power supply** | $P_{loss} = P_{out}\left(\frac{1}{\eta} - 1\right)$ | Roughly 5 to 15% of output power |
| **VFD** | Datasheet losses at operating point; otherwise a percentage of drive rating | Roughly 2 to 3% of rated power at full load |
| **Control transformer** | Datasheet losses (no-load plus load losses) | Roughly 2 to 5% of rating |
| **Contactors and relays** | Coil holding power (W) per device | About 1 to 10 W each; DC economizer coils are lower |
| **Circuit breakers and fuses** | Datasheet watt loss per pole at operating current | Roughly 2 to 8 W per pole near rated current |
| **Ethernet switches, gateways, I/O blocks** | Datasheet maximum power | 5 to 20 W |
| **HMI mounted inside** | Datasheet power | 15 to 40 W |
| **Resistors, braking resistors, heaters** | Rated power times duty cycle | Can be hundreds of W; best placed outside the enclosure |
| **Wiring and terminals** | $I^2R$ losses | Allow a small margin of 5 to 10% [Inference] |

[Inference] The magnitudes are generic planning values. Use manufacturer datasheet figures for any real calculation, and note that VFD losses depend on load, switching frequency, and cabling.

Power supply losses are derived from the efficiency $\eta$:

$$P_{loss} = P_{out}\left(\frac{1}{\eta} - 1\right)$$

**Example**

A 24 VDC supply feeds a load of 6 A (144 W) with an efficiency of 90%:

$$P_{loss} = 144 \cdot \left(\frac{1}{0.9} - 1\right) = 144 \cdot 0.1111 \approx 16\ \text{W}$$

The supply dissipates about 16 W inside the enclosure.

#### Diversity and Duty Factors

Not every device dissipates its maximum power continuously. A drive that runs at 50% load, or contactors that are mostly de-energized, dissipate less than nameplate figures. However, thermal design should normally use the **worst-case sustained operating condition**, including summer ambient and full production load. Diversity factors should be applied only with documented justification.

#### Solar and External Heat Gain

Outdoor enclosures in direct sunlight absorb radiation. A simplified estimate is:

$$Q_{solar} = \alpha \cdot A_{exposed} \cdot G$$

where $\alpha$ is the surface absorptivity (dimensionless), $A_{exposed}$ is the sun-facing area in $\text{m}^2$, and $G$ is the solar irradiance (about $1000\ \text{W/m}^2$ at peak clear-sky conditions).

| Surface Finish | Approximate Solar Absorptivity $\alpha$ |
| --- | --- |
| White or light-reflective paint | 0.2 to 0.3 |
| Light grey paint | 0.4 to 0.5 |
| Brushed stainless steel | 0.4 to 0.5 |
| Dark paint | 0.8 to 0.9 |

[Inference] This is a conservative planning approximation. Published values of $k$ already include some radiation effects, and real solar load depends on latitude, orientation, wind, and shading. Manufacturers of enclosure cooling equipment publish their own solar-load methods, which should be preferred when available.

For a 1.0 m by 0.8 m sun-facing face with $\alpha = 0.5$, the estimate gives about 400 W, which can exceed the internal electrical losses. A **sun shield** (a ventilated canopy above and around the enclosure) can remove most of this load and is usually much cheaper than a larger cooling unit.

Other external heat sources include nearby furnaces, ovens, steam lines, and hot process piping. Radiant heat from these sources should be treated as additional heat gain or avoided by relocating the panel.

### Passive Dissipation Through the Enclosure Walls

#### Effective Surface Area

IEC 60890 provides simplified formulas for the **effective heat-dissipating surface area** $A$ of a single enclosure, depending on installation. For a **wall-mounted** single enclosure with height $H$, width $W$, and depth $D$ in meters (the back face against the wall does not dissipate):

$$A = 1.4 \cdot W \cdot (H + D) + 1.8 \cdot H \cdot D$$

For a **free-standing** single enclosure with all faces except the base free to dissipate:

$$A = 1.8 \cdot H \cdot (W + D) + 1.4 \cdot W \cdot D$$

Enclosures installed side by side, with covered tops, or against other panels have reduced effective areas. Use the tables of IEC 60890 or the enclosure manufacturer's formulas for those cases.

#### Heat Transfer Coefficient

The heat transfer coefficient $k$ depends on the wall material, coating, and airflow. Commonly published planning values are:

| Wall Material | $k$ in W/(m²·K) | $k$ in BTU/(h·ft²·°F) |
| --- | --- | --- |
| Painted sheet steel | 5.5 | 0.97 |
| Stainless steel | 4.5 | 0.79 |
| Aluminum | 12 | 2.11 |
| Plastic (polycarbonate, fiberglass) | 3.5 | 0.62 |

[Inference] These are widely used approximations. The actual value depends on paint, surface condition, wind, mounting position, and the calculation method of each manufacturer.

The passive heat flow is:

$$Q_{passive} = k \cdot A \cdot \Delta T$$

with $\Delta T = T_i - T_a$, where $T_i$ is the allowed internal air temperature and $T_a$ is the maximum ambient temperature. If $T_a \ge T_i$, the enclosure walls cannot reject any heat. Heat flows inward, and only a cooling system that works below ambient (air conditioner, thermoelectric cooler, air-to-water exchanger, or vortex cooler) can hold the internal temperature.

For North American practice, cooling capacity is commonly stated in BTU/h:

$$1\ \text{W} = 3.412\ \text{BTU/h}, \qquad 1\ \text{ton of refrigeration} = 12000\ \text{BTU/h}$$

### Sizing the Required Cooling

The required net cooling capacity is:

$$Q_{cool} = \left(P_v + Q_{solar} - k \cdot A \cdot (T_i - T_a)\right) \cdot f_s$$

where $f_s$ is a safety factor, commonly 1.1 to 1.25, covering ageing, filter fouling, future additions, and uncertainty in loss estimates. [Inference] The selected margin depends on company practice and how reliable the loss data is.

**Example**

A wall-mounted, painted-steel panel is $H = 1.0\ \text{m}$, $W = 0.8\ \text{m}$, $D = 0.3\ \text{m}$, indoors with no solar load. The internal loss budget is:

| Device | Loss (W) |
| --- | --- |
| 7.5 kW VFD (about 2.5% of rating) | 190 |
| 24 VDC supply (6 A load) | 16 |
| PLC CPU plus I/O modules | 25 |
| Industrial Ethernet switch | 10 |
| Six contactors (3 W each) | 18 |
| 500 VA control transformer | 25 |
| Ten interface relays | 10 |
| Wiring, terminals, breakers (allowance) | 15 |
| **Total $P_v$** | **309** |

The effective area is:

$$A = 1.4 \cdot 0.8 \cdot (1.0 + 0.3) + 1.8 \cdot 1.0 \cdot 0.3 = 1.456 + 0.54 \approx 2.0\ \text{m}^2$$

**Scenario A:** maximum ambient $T_a = 40\ \text{°C}$, allowed internal temperature $T_i = 50\ \text{°C}$, so $\Delta T = 10\ \text{K}$.

$$Q_{passive} = 5.5 \cdot 2.0 \cdot 10 \approx 110\ \text{W}$$



$$Q_{cool} = (309 - 110) \cdot 1.2 \approx 239\ \text{W}$$

**Scenario B:** the VFD must stay at or below 40 °C inside the panel, so $T_i = 40\ \text{°C}$ with the same ambient, giving $\Delta T = 0$.

$$Q_{passive} = 0\ \text{W}$$



$$Q_{cool} = 309 \cdot 1.2 \approx 371\ \text{W} \quad (\approx 1266\ \text{BTU/h})$$

**Output**

| Scenario | Net Heat to Remove | With 20% Margin | Practical Meaning |
| --- | --- | --- | --- |
| A: $T_i = 50\ \text{°C}$ | about 199 W (about 680 BTU/h) | about 239 W | A cooling device must still remove roughly 240 W, but several method choices are possible |
| B: $T_i = 40\ \text{°C}$ | 309 W (about 1054 BTU/h) | about 371 W | Walls reject nothing; only below-ambient cooling (for example an air conditioner) can reach the target |

The same drive losses require about 55% more cooling capacity when the allowed internal temperature drops from 50 °C to 40 °C. This shows why the weakest component's limit often drives the cooling decision.

**Unit conversion check for Scenario A (imperial):** $k = 0.97\ \text{BTU/(h·ft}^2\text{·°F)}$, $A = 21.5\ \text{ft}^2$, $\Delta T = 18\ \text{°F}$, so $Q_{passive} \approx 0.97 \cdot 21.5 \cdot 18 \approx 375\ \text{BTU/h}$, which equals about 110 W.

### Cooling Methods

#### Passive Cooling (Sealed, No Active Device)

Heat leaves through the walls only. It is silent, has no moving parts, needs no maintenance, and preserves any enclosure rating. It is the best choice when $P_v + Q_{solar} \le k \cdot A \cdot \Delta T$. Measures that help include:

- Choosing an enclosure large enough for the desired $\Delta T$.
- Using a high-conductivity material (aluminum) or a larger surface area.
- Keeping walls unobstructed with clear space for airflow around the exterior.
- Reducing heat sources by selecting efficient power supplies and drives.

#### Internal Air Circulation

Small fans inside a sealed enclosure mix the air and break up stratification. They do not remove heat from the enclosure, but they:

- Remove hot spots around drives and power supplies.
- Increase the effective heat transfer to the walls by distributing heat more evenly.
- Reduce temperature differences between the top and bottom of the panel.

Because the fan motor itself adds heat, include its power in $P_v$. Circulation fans should draw from the cooler zone and exhaust toward hot components, without blocking vents of devices.

#### Filter Fans with Exhaust Filters (Forced Ventilation)

A filter fan blows ambient air through a filter into the enclosure while an exhaust filter or louver releases warm air near the top. Air enters low and leaves high to take advantage of buoyancy. This creates a slight positive pressure, which helps reduce dust entry.

The required volume flow follows from the energy balance for air:

$$\dot{V} = \frac{3600 \cdot Q}{\rho \cdot c_p \cdot \Delta T}$$

For air near sea level at 30 to 35 °C, $\rho \cdot c_p \approx 1170$ to $1190\ \text{J/(m}^3\text{·K)}$, which gives the commonly used form:

$$\dot{V} \approx \frac{f \cdot (P_v - Q_{passive})}{\Delta T}, \quad f \approx 3.1 \text{ at sea level}$$

with $\dot{V}$ in $\text{m}^3/\text{h}$, heat in W, and $\Delta T$ in K. The factor $f$ increases with altitude because the air density is lower (roughly 3.5 near 1000 m). [Inference] Exact $f$ values by altitude vary slightly between manufacturers.

**Example**

Using Scenario A (net heat 199 W, $\Delta T = 10\ \text{K}$):

$$\dot{V} \approx \frac{3.1 \cdot 199}{10} \approx 62\ \text{m}^3/\text{h} \quad (\approx 36\ \text{CFM})$$

Fan curves are given for free-air flow. Filters and louvers add pressure drop and reduce actual flow, so select a fan with a rated free-air flow considerably greater, commonly 1.5 to 2 times the calculated value. [Inference] The correct factor depends on the specific fan curve and filter mat.

**Constraints and cautions:**

- The ambient air must be **cooler than** the allowed internal temperature, and the smaller the $\Delta T$, the larger the fan required.
- The air must be **reasonably clean**. Oil mist, conductive dust, fibers, and corrosive gases make filter fans unsuitable.
- Openings reduce the ingress protection of the enclosure. Many filter fan assemblies maintain roughly IP54 or Type 12 performance, while special weather-protected designs reach higher classes. [Inference] The achieved rating is product-specific, so check the product certification.
- Fans and filters wear. Include fan failure monitoring and a filter maintenance schedule.

#### Air-to-Air Heat Exchangers

An air-to-air heat exchanger (often a plate or heat-pipe design) has two separate air circuits: an **internal** loop that carries enclosure air through the exchanger and an **external** loop that carries ambient air through it. The loops never mix, so the enclosure stays sealed and keeps its Type 4X or IP66 rating.

The capacity is specified as a **specific output** $q$ in W/K:

$$Q_{HX} = q \cdot (T_i - T_a)$$

The ambient air must be cooler than the internal target. Heat exchangers are efficient at moderate to large $\Delta T$ and ineffective when ambient approaches the internal temperature.

**Example**

In Scenario A the net heat is 199 W at $\Delta T = 10\ \text{K}$, so the required specific output is about $199 / 10 \approx 19.9\ \text{W/K}$, or about 24 W/K with a 20% margin. Because that is a large specific output for a small $\Delta T$, an air conditioner is usually the more practical choice for this duty. In Scenario B ($\Delta T = 0$), a heat exchanger cannot work at all.

#### Air-to-Water Heat Exchangers

An air-to-water exchanger passes internal air across a coil supplied by process chilled water or a dedicated chiller. It is quiet, keeps the enclosure sealed, and can cool well below ambient. It suits plants that already have chilled-water loops and very hot, dirty, or washdown areas.

Design points:

- Water supply temperature must stay above the internal air **dew point** or be regulated by a control valve to avoid condensation.
- Provide leak detection and drip protection, since water inside or near electrical equipment is a hazard.
- Specify materials compatible with the plant water quality (corrosion, scaling).

#### Compressor-Based Air Conditioners (Enclosure Cooling Units)

Enclosure air conditioners use a vapor-compression refrigeration cycle with a closed internal air loop and a separate external loop for the condenser. They can hold the internal temperature **below ambient**, which makes them the standard solution for hot environments and sealed Type 4X or IP66 enclosures.

```mermaid
flowchart LR
    A["Internal enclosure air (warm)"] --> B["Evaporator coil (absorbs heat)"]
    B --> C["Cooled air returned to enclosure"]
    B --> D["Compressor"]
    D --> E["Condenser coil (rejects heat)"]
    E --> F["Expansion device"]
    F --> B
    G["Ambient air (external loop)"] --> E
    E --> H["Warm exhaust to ambient"]
```

Selection points:

- **Capacity rating.** Units are specified in W or BTU/h, usually at defined test points, for example 35 °C ambient with 35 °C internal and 35 °C ambient with 50 °C internal. [Inference] The labeling convention differs between manufacturers. Always check the capacity curve at your **actual** ambient and internal temperatures, because capacity falls as ambient rises.
- **Maximum ambient.** Verify the allowed ambient range of the unit (commonly around 50 to 55 °C, product-dependent).
- **Setpoint.** Use the highest setpoint that satisfies the component limits, commonly in the 30 to 40 °C range. Lower setpoints waste energy and raise condensation risk.
- **Condensate.** Cooling below the dew point produces water. Choose units with condensate evaporation or a drain hose, and route drains so water cannot enter the enclosure.
- **Sizing.** An oversized unit cycles on and off frequently, which stresses the compressor. An undersized unit runs continuously and may not reach setpoint.
- **Installation.** Keep inlets and outlets unobstructed, observe clearances, and use a door switch so the unit stops when the door is open.
- **Listing and environment.** Cooling units may carry UL 1995 or equivalent certifications and have their own NEMA or IP ratings. [Inference] Listing details vary by model, so confirm certification for hazardous or washdown applications.

#### Thermoelectric (Peltier) Coolers

Thermoelectric coolers move heat across semiconductor junctions when current flows. They have no compressor or refrigerant, are vibration-tolerant, and can cool below ambient. They are best for small loads, typically up to a few hundred watts, and their efficiency (coefficient of performance) is lower than compressor-based systems. [Inference] Practical capacity and efficiency depend strongly on the temperature difference across the module.

#### Vortex Coolers

A vortex cooler uses compressed air expanded through a vortex tube to produce a cold air stream, which is injected into the enclosure, while hot air is vented outside. It has no moving parts or electrical components, so it suits hazardous areas, very hot ambients, and spot cooling. The costs are continuous compressed-air consumption, noise, and the need for clean, dry air. The cold exhaust slightly pressurizes the enclosure, and the supply air should be filtered and dried to avoid introducing moisture. [Inference] Capacity and air consumption figures vary by model, so use manufacturer tables.

#### Through-Panel Heatsink Mounting and Liquid Cooling

Some drives are designed so the heatsink can protrude through the back plate or a cutout in the enclosure wall. This moves a large fraction of the drive's losses outside the enclosure. A seal or gasket preserves the enclosure rating around the cutout. [Inference] The percentage of losses removed depends on the drive design, so refer to the drive manufacturer's flange-mount or push-through data. Cold-plate and liquid-cooled drives take the idea further, with a coolant loop carrying losses to a remote heat exchanger.

#### Method Comparison

| Method | Cools Below Ambient | Preserves Enclosure Rating | Relative Maintenance | Typical Use |
| --- | --- | --- | --- | --- |
| Passive (sealed walls) | No | Yes | Very low | Low-loss panels with enough surface area |
| Internal circulation fan | No | Yes | Low | Removing hot spots, mixing air |
| Filter fan | No | Reduces rating (product-dependent) | Moderate (filters) | Clean environments, small $\Delta T$ not required to be large |
| Air-to-air heat exchanger | No | Yes | Low to moderate | Dusty or wet areas with ambient well below internal target |
| Air-to-water exchanger | Yes (water temperature dependent) | Yes | Moderate (water system) | Plants with chilled-water supply |
| Compressor air conditioner | Yes | Yes | Moderate (coils, filters, condensate) | Hot ambients, sealed enclosures, high loads |
| Thermoelectric cooler | Yes | Yes | Low | Small loads, vibration environments |
| Vortex cooler | Yes | Yes (with proper venting) | Low (air quality) | Hazardous areas, hot ambient, spot cooling |

### Cooling Method Selection Flow

```mermaid
flowchart TD
    A["Collect device losses from datasheets"] --> B["Sum losses to get Pv, apply justified diversity only"]
    B --> C["Add solar and external heat gain Qsolar"]
    C --> D["Set Ti,max = lowest temperature limit among all components"]
    D --> E["Compute delta T = Ti,max minus Ta,max"]
    E --> F{"Is delta T greater than zero?"}
    F -- "No" --> G["Walls cannot reject heat: use below-ambient cooling such as air conditioner, thermoelectric, air-to-water or vortex"]
    F -- "Yes" --> H["Compute passive dissipation Q = k x A x delta T"]
    H --> I{"Pv + Qsolar at or below passive Q?"}
    I -- "Yes" --> J["Sealed passive design, add internal circulation fans if hot spots exist"]
    I -- "No" --> K{"Ambient air clean and enclosure rating allows openings?"}
    K -- "Yes" --> L["Filter fan sized with airflow formula and filter pressure drop"]
    K -- "No" --> M{"Delta T large enough for air-to-air heat exchanger?"}
    M -- "Yes" --> N["Air-to-air heat exchanger sized by W per K"]
    M -- "No" --> G
    G --> O["Check capacity curve at actual ambient and internal temperature"]
    J --> P{"Minimum ambient low or condensation risk?"}
    L --> P
    N --> P
    O --> P
    P -- "Yes" --> Q["Add thermostat-controlled heater and hygrostat"]
    P -- "No" --> R["Add temperature monitoring and alarms"]
    Q --> R
    R --> S["Document thermal calculation on drawings"]
```

### Heating, Cold Climates, and Heater Sizing

Heaters keep the internal temperature above the minimum operating limits of components and prevent condensation. The required heater power is:

$$Q_{heat} = k \cdot A \cdot (T_{i,min} - T_{a,min}) - P_{v,min}$$

where $T_{i,min}$ is the lowest allowed internal temperature, $T_{a,min}$ is the lowest ambient temperature, and $P_{v,min}$ is the internal loss when the equipment is idle.

**Example**

Using the same enclosure ($k \cdot A = 5.5 \cdot 2.0 = 11\ \text{W/K}$):

- **Anti-condensation duty:** hold the internal air 5 K above ambient: $Q_{heat} \approx 11 \cdot 5 = 55\ \text{W}$ (minus any idle losses).
- **Cold-start duty:** hold 5 °C inside when ambient is -20 °C ($\Delta T = 25\ \text{K}$) with idle losses of 40 W: $Q_{heat} \approx 11 \cdot 25 - 40 = 235\ \text{W}$.

The second case shows why outdoor panels in cold climates often use insulated enclosures or a controlled warm-up procedure instead of continuously running large heaters.

Heater practices:

- Use **thermostat-controlled** heaters, with a hygrostat if humidity control is needed.
- Prefer **finger-safe, self-regulating (PTC)** heaters with limited surface temperature, installed low in the enclosure so heat rises through the equipment.
- Keep heaters away from plastic parts, wire bundles, and temperature-sensitive devices, and allow clearance as specified by the manufacturer.
- Add a fan heater or circulation fan to avoid a hot zone at the heater.
- Interlock the heater so it does not run when an over-temperature condition exists.

### Condensation and Humidity Control

Moisture condenses on any surface below the **dew point** of the surrounding air. Condensation inside an enclosure can cause tracking, corrosion, and insulation failure.

Common causes include:

- Cooling surfaces or air below the dew point (overly low air conditioner setpoint, cold evaporator coil).
- Daily temperature cycling, where warm moist air is drawn in as the enclosure cools and then condenses.
- Opening the door in humid conditions, especially when the interior is cold.
- Cold-soaked equipment brought into warm, humid air.

The dew point can be estimated with the Magnus formula:

$$\gamma = \ln\left(\frac{RH}{100}\right) + \frac{a \cdot T}{b + T}, \qquad T_d = \frac{b \cdot \gamma}{a - \gamma}$$

with $a = 17.62$ and $b = 243.12\ \text{°C}$ (valid for roughly -45 to 60 °C), $T$ the air temperature in °C, and $RH$ the relative humidity in percent.

**Example**

Air at $T = 35\ \text{°C}$ and $RH = 60\%$:

$$\gamma = \ln(0.6) + \frac{17.62 \cdot 35}{243.12 + 35} = -0.511 + 2.217 = 1.707$$



$$T_d = \frac{243.12 \cdot 1.707}{17.62 - 1.707} \approx 26\ \text{°C}$$

Any surface in contact with this air that falls below about 26 °C will collect condensation. A cooling unit setpoint or coil temperature below that level, with humid air inside, risks water formation.

**Prevention measures:**

- Set cooling setpoints no lower than required and above the likely dew point.
- Keep gaskets, cable entries, and unused openings sealed so moist air cannot enter.
- Use anti-condensation heaters with thermostats or hygrostats.
- Fit breather or pressure-equalization vents with hydrophobic membranes where temperature cycling is large, and drain plugs at the lowest point. Avoid them on submersion-rated enclosures unless the product is certified for that use.
- Use desiccant or vapor-corrosion inhibitors in difficult sealed applications.
- Keep the door closed whenever practical; connect a door switch to the cooling unit.

### Layout Practices That Improve Thermal Performance

| Practice | Reason |
| --- | --- |
| Do not mount temperature-sensitive devices (PLC, batteries, HMI electronics) directly above hot devices | Rising hot air raises the temperature of devices above it |
| Keep VFDs, transformers, and heavy power supplies separated from PLC modules | Reduces heat transfer and conducted heating |
| Observe manufacturer clearance distances above, below, and beside devices | Devices rely on natural convection through their vents |
| Mount DIN-rail PLC modules in the orientation specified by the manufacturer | Cooling and derating assume that orientation |
| Keep wireways from blocking vents and do not fill them beyond limits | Dense wiring bundles restrict air flow and trap heat |
| Place braking resistors and large power resistors outside the enclosure or in a dedicated ventilated compartment | They can dissipate hundreds of watts |
| Locate high-loss equipment in a separate drive enclosure or a divided compartment | Allows targeted cooling for the heat source |
| Do not locate the enclosure near furnaces, boilers, or direct sun | Reduces external heat gain |
| Use a sun shield and light-colored finish for outdoor panels | Reduces $Q_{solar}$ |
| Place cooler or fan inlets and outlets so airflow is not short-circuited | Prevents cold air returning directly to the unit without passing over hot devices |
| Avoid pointing cold air directly at sensors, humid components, or connectors | Avoids local condensation and false temperature readings |
| Mount the control temperature sensor away from direct exhaust of heat sources, in representative air | Provides a realistic reading for control and alarms |

### Derating

Many devices keep full rating only up to a reference temperature and then reduce output. The general form is:

$$P_{derated} = P_{rated} \cdot \left(1 - d \cdot (T - T_{ref})\right) \quad \text{for } T > T_{ref}$$

where $d$ is the derating slope per K and $T_{ref}$ is the temperature at which derating starts.

[Inference] Typical planning ranges are about 1 to 3% per K above the reference for power supplies and drives, and about 1% per 100 m above 1000 m altitude for drives and power supplies. These figures vary widely by product, so always use the manufacturer's derating curve.

**Example**

A 10 A, 24 VDC supply is rated for full load to 50 °C and derates at 2.5% per K above that. At an internal temperature of 60 °C:

$$P_{derated} = 10 \cdot (1 - 0.025 \cdot 10) = 7.5\ \text{A}$$

Here the supply delivers only 7.5 A, so if the load needs 8 A, the supply must be moved to a cooler location, upsized, or the enclosure cooled further.

Altitude also reduces the effectiveness of air cooling because the air is less dense. Fan airflow, filter-fan capacity, and heat exchanger performance should be corrected for installations above about 1000 m.

### Monitoring and Control with the PLC

#### Temperature Sensing

The PLC can monitor the panel directly using:

- An RTD (Pt100/Pt1000) or NTC sensor connected to an analog or temperature input module.
- A thermostat or temperature switch wired to a digital input.
- Internal diagnostic temperature values reported by CPUs, drives, and power supplies over the network.
- Alarm and fault contacts or serial/industrial Ethernet data from cooling units, including filter-clogged and compressor-fault signals.
- Fan tachometer or airflow switch signals to detect fan failure.

#### Control and Alarm Strategy

A typical strategy uses staged setpoints with hysteresis:

| Stage | Example Threshold | Action |
| --- | --- | --- |
| Heater on / off | Below 5 °C on, above 10 °C off | Maintain minimum temperature and avoid condensation |
| Fan or cooling on / off | At or above 40 °C on, at or below 35 °C off | Stage cooling with hysteresis to avoid short cycling |
| Warning | At or above 50 °C for 30 s | Notify operator, log event |
| High-high alarm | At or above 55 °C for 10 s | Latched alarm; controlled shutdown or drive inhibit |
| Sensor fault | Reading outside valid range | Fail to a safe state: fan on, heater off, alarm |

The thresholds above are illustrative and must be set from the actual component limits.

**Example**

The following IEC 61131-3 Structured Text program runs in a 1 s periodic task. [Inference] Syntax details and function block names (for example `TON`) vary slightly between PLC platforms, so adapt it to the target environment.

```plaintext
PROGRAM PRG_PanelThermal
VAR_INPUT
    iRawTemp     : INT;    // Raw analog value, 0.1 degC per count
    bCoolerFault : BOOL;   // Dry contact from cooling unit, TRUE = fault
    bReset       : BOOL;   // Operator alarm reset
END_VAR
VAR_OUTPUT
    bFanRun      : BOOL;
    bHeaterOn    : BOOL;
    bWarning     : BOOL;
    bAlarm       : BOOL;   // Latched high-high alarm, used to inhibit drives
    bSensorFault : BOOL;
END_VAR
VAR
    rTemp        : REAL;
    rTempFilt    : REAL := 25.0;
    tonWarn      : TON;
    tonAlarm     : TON;
END_VAR
VAR CONSTANT
    cAlpha       : REAL := 0.2;    // Filter coefficient for 1 s task
    cFanOn       : REAL := 40.0;
    cFanOff      : REAL := 35.0;
    cHeatOn      : REAL := 5.0;
    cHeatOff     : REAL := 10.0;
    cWarn        : REAL := 50.0;
    cAlarmLvl    : REAL := 55.0;
    cMinValid    : REAL := -40.0;
    cMaxValid    : REAL := 120.0;
END_VAR

// Scale and validate the measurement
rTemp := INT_TO_REAL(iRawTemp) / 10.0;
bSensorFault := (rTemp < cMinValid) OR (rTemp > cMaxValid);

// First-order low-pass filter, only on valid readings
IF NOT bSensorFault THEN
    rTempFilt := rTempFilt + cAlpha * (rTemp - rTempFilt);
END_IF

// Fan or cooling control with hysteresis (fail-safe: run on sensor fault)
IF bSensorFault THEN
    bFanRun := TRUE;
ELSIF rTempFilt >= cFanOn THEN
    bFanRun := TRUE;
ELSIF rTempFilt <= cFanOff THEN
    bFanRun := FALSE;
END_IF

// Heater control with hysteresis (heater off on sensor fault)
IF bSensorFault THEN
    bHeaterOn := FALSE;
ELSIF rTempFilt <= cHeatOn THEN
    bHeaterOn := TRUE;
ELSIF rTempFilt >= cHeatOff THEN
    bHeaterOn := FALSE;
END_IF

// Warning and alarm with on-delay timers
tonWarn(IN := (rTempFilt >= cWarn) OR bCoolerFault, PT := T#30S);
tonAlarm(IN := (rTempFilt >= cAlarmLvl) OR bSensorFault, PT := T#10S);

bWarning := tonWarn.Q;

// Latched alarm with reset only when temperature has recovered
IF tonAlarm.Q THEN
    bAlarm := TRUE;
END_IF
IF bReset AND (rTempFilt < cWarn) AND (NOT bSensorFault) THEN
    bAlarm := FALSE;
END_IF
END_PROGRAM
```

**Important:** PLC-based supervision does not replace independent protection. Use hardwired thermal protection, such as a bimetal thermostat or PTC thermistor trip in series with a drive's external fault input, for protection that must work when the PLC is stopped, faulted, or powered off. Safety functions must follow the applicable functional safety standards.

### Standards and Reference Documents

| Standard | Relevance |
| --- | --- |
| **IEC 60890** | Simplified method to determine temperature rise in low-voltage assemblies, including effective surface area formulas |
| **IEC 61439-1 / -2** | Verification of temperature rise in low-voltage switchgear and controlgear assemblies |
| **IEC 60204-1** | Electrical equipment of machines: default ambient conditions (+5 to +40 °C, up to 1000 m altitude) |
| **NFPA 79** | Electrical standard for industrial machinery, including operating environment assumptions |
| **UL 508A** | Industrial control panels in the US; components must be suitable for the actual internal temperature |
| **IEC 60529 / NEMA 250** | Ingress protection (IP code) and enclosure Types, which constrain how cooling may penetrate the enclosure |
| **UL 1995 and related product standards** | Heating and cooling equipment safety; [Inference] applicability and listing depend on the specific product |
| **NFPA 496 / IEC 60079-2** | Purged and pressurized enclosures for hazardous locations |
| **NFPA 70B** | Electrical equipment maintenance, including thermographic inspection practice |

### Energy Efficiency Considerations

Cooling has an ongoing energy cost. Measures that reduce both heat load and energy use include:

- Selecting high-efficiency power supplies and VFDs with low losses.
- Using DC contactors and relays with economizer (reduced hold) coils, and LED indicators.
- Raising the allowed internal temperature to the real component limit rather than an arbitrary target.
- Using EC (electronically commutated) fans, variable-speed fans, and inverter-driven compressors where offered.
- Interlocking cooling with a door switch so units stop when the door is open.
- Moving high-loss components (braking resistors, large heatsinks) outside the enclosure when permitted.
- Providing sun shields for outdoor panels.

### Maintenance and Inspection

| Task | Typical Interval | Notes |
| --- | --- | --- |
| Inspect and clean or replace filter mats on filter fans and units | Monthly to quarterly, depending on dust | Clogged filters sharply reduce airflow |
| Clean condenser and heat exchanger coils | Quarterly to semiannual | Dust on coils reduces capacity |
| Verify fan rotation, noise, and tachometer signals | Quarterly | Fan bearings are wear items; [Inference] ball-bearing axial fans are commonly specified for tens of thousands of hours of life at rated temperature |
| Check condensate drains and evaporation heaters | Quarterly | Blocked drains cause water to back up |
| Inspect door gaskets, seals, and cable entries | Semiannual | Seal failures lead to dust and moisture ingress and may bypass the rating |
| Verify temperature sensor accuracy and alarm setpoints | Annually | Sensor drift can hide problems |
| Perform infrared thermography on energized panels by qualified personnel | Annually or per maintenance program | Finds hot connections, overloaded devices, and unbalanced loads |
| Review logged temperature trends | Continuous or monthly | A rising baseline signals clogging, failing cooling, or added load |
| Check refrigerant system and electrical connections of air conditioners | Per manufacturer's schedule | Refrigerant work requires qualified technicians |

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Internal temperature higher than design in summer | Heat load grew, filter clogged, ambient higher than assumed, solar gain not included | Recalculate $P_v$; clean filters; add shade; upsize cooling |
| Cooling unit runs continuously and does not reach setpoint | Undersized unit, door left open, clogged condenser, setpoint too low, high ambient | Check capacity at actual conditions; clean coils; fix gaskets; raise setpoint |
| Cooling unit cycles rapidly | Oversized unit or setpoint hysteresis too small | Increase hysteresis; consider a smaller or variable-capacity unit |
| Water inside enclosure | Condensation from low setpoint or humid air ingress; blocked drain | Raise setpoint; fit heater and hygrostat; seal entries; clear drains |
| VFD trips on over-temperature | Poor airflow around drive, blocked vents, internal hot spot, high ambient | Verify clearances; add circulation fan; improve cooling; check derating |
| Hot spot at top of enclosure | Stratification, devices blocking airflow | Add circulation fan; reposition devices; add top-mounted extraction path |
| PLC or network devices fail intermittently when hot | Temperature above rated limit or nearby heat source | Measure at device location; relocate; improve cooling |
| Filter fan runs but enclosure is still warm | Ambient too close to internal temperature, restricted exhaust | Check $\Delta T$; clear exhaust; consider a sealed cooler |
| Heater runs constantly | Thermostat misadjusted, poor insulation, undersized heater for extreme cold | Verify setpoints; add insulation; recompute heater load |
| Cooling unit alarm for high-pressure or low-pressure | Dirty condenser, refrigerant leak, failed fan | Clean coil; call qualified refrigeration technician |

### Documenting Thermal Design on Drawings

The thermal calculation should be recorded alongside the electrical drawings so installers, inspectors, and maintenance staff can verify and revise it later.

**Example**

```plaintext
THERMAL DESIGN DATA
-------------------
Enclosure tag:            CP-205
Enclosure:                800 W x 1000 H x 300 D mm, painted steel, wall mounted
Effective surface area:   2.0 m2 (IEC 60890 wall-mounted formula)
Heat transfer coeff. k:   5.5 W/(m2*K)

Internal losses Pv:       309 W (see loss table, rev. B)
Solar gain Qsolar:        0 W (indoor installation)
Max ambient Ta,max:       40 C
Max internal Ti,max:      40 C (limited by VFD-1, 40 C no-derating limit)
Min ambient Ta,min:       5 C

Passive dissipation:      0 W (delta T = 0 K)
Required cooling:         309 W x 1.2 = 371 W (about 1266 BTU/h)

Selected cooling:         Enclosure air conditioner, capacity >= 375 W at 40 C ambient / 40 C internal
                          per manufacturer capacity curve; condensate evaporation fitted
Setpoint:                 38 C (above design dew point), hysteresis 3 K
Heater:                   55 W PTC with thermostat, on below 5 C
Monitoring:               Pt1000 sensor AI-3, warning 50 C, alarm 55 C, cooler fault contact DI-12

Notes:                    Re-verify calculation when devices are added or replaced.
```

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Using the PLC's temperature limit as the only design limit | A drive, supply, or battery overheats first | Use the lowest limit of every component |
| Using nameplate ratings instead of actual losses | Over- or undersized cooling | Use datasheet losses at the operating point |
| Ignoring solar gain on outdoor panels | Internal temperatures far above design | Add $Q_{solar}$ or a sun shield |
| Using a filter fan in an oily, dusty, or corrosive area | Clogged filters, contamination, overheating | Use a sealed cooling method |
| Selecting a heat exchanger when ambient is close to the internal target | Heat exchanger delivers very little | Use a below-ambient cooler |
| Sizing the cooler only at its nominal rating point | Insufficient capacity at actual conditions | Check the capacity curve at actual ambient and internal temperatures |
| Setting air conditioner setpoints too low | Condensation, energy waste | Use the highest acceptable setpoint |
| Leaving the door open with a cooling unit running | Moisture ingress and wasted energy | Door switch interlock |
| Blocking vents and cooling unit inlets with wireways or devices | Reduced airflow and hot spots | Keep airflow paths clear |
| Mounting sensitive devices above heat sources | Elevated temperatures for those devices | Rearrange layout |
| Relying solely on PLC logic for over-temperature protection | No protection when the PLC is stopped or failed | Add hardwired thermal protection |
| Forgetting altitude or derating curves | Devices underperform | Apply derating and altitude corrections |
| Never updating the thermal calculation after panel modifications | Overheating after added equipment | Revise and approve the calculation with each change |

**Key Points**

- Almost all electrical power lost inside a panel becomes heat, so the heat load is the sum of device losses (plus any solar or external gain).
- The allowed internal temperature is set by the most limiting component, and design should be verified at the worst-case ambient and load.
- Passive dissipation is estimated by $Q_{passive} = k \cdot A \cdot \Delta T$ using the effective surface area from IEC 60890 and a heat transfer coefficient for the wall material.
- The required cooling is $Q_{cool} = (P_v + Q_{solar} - Q_{passive}) \cdot f_s$, and when ambient equals or exceeds the internal target, only below-ambient cooling methods work.
- Filter fans, heat exchangers, air conditioners, thermoelectric coolers, vortex coolers, and air-to-water exchangers differ in capacity, maintenance, and effect on enclosure rating.
- Open ventilation lowers the enclosure rating; closed-loop solutions keep it.
- Heating, hygrostats, correct setpoints, and good sealing prevent condensation and cold-temperature problems.
- Layout, clearance, and air circulation have a large effect on hot spots and device lifetime.
- Monitoring with PLC temperature inputs and alarms improves reliability, but hardwired protection should back up critical functions.
- Maintenance of filters, coils, fans, drains, and gaskets keeps the cooling system performing as designed.
- Capacity and derating values vary by manufacturer, model, and conditions, so always confirm against current datasheets and manufacturer sizing tools.

**Conclusion**

Thermal management is a calculation-driven part of control panel design, not an afterthought. A sound approach lists all heat sources from datasheets, determines the lowest allowable internal temperature, quantifies passive dissipation through the enclosure walls, and selects the simplest cooling method that closes the heat balance with margin while preserving the required enclosure rating. Heating, condensation control, careful layout, derating checks, monitoring, and documented maintenance complete the design. Because published coefficients and capacities are approximations that differ among manufacturers and installations, final designs should be verified against manufacturer data, applicable standards, and commissioning measurements of actual internal temperatures.

**Related Topics**

- Enclosure ratings (NEMA Types and IP codes) and their effect on ventilation options
- Panel layout, wire routing, and segregation of power and control circuits
- Power supply sizing, redundancy, and derating
- VFD installation, mounting methods, and drive cooling requirements
- Heat load calculation tools and manufacturer sizing software
- Infrared thermography for electrical panel inspection
- Condensation control, humidity management, and corrosion protection
- Purged and pressurized enclosures for hazardous locations
- Environmental ratings of field I/O and remote PLC modules
- Panel diagnostics, alarm management, and condition monitoring
- Energy efficiency in control panel design
- Preventive maintenance planning for control panels