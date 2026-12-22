## Pressure and Differential Pressure Transmitters


### Introduction

A **pressure transmitter** measures the pressure of a gas or liquid and converts it into a standardized electrical signal (most commonly 4–20 mA, but also 0–10 V, HART, IO-Link, or a fieldbus) that a PLC reads on an analog input or a network interface. A **differential pressure (DP) transmitter** measures the difference between two pressures applied to its two process ports. Pressure is among the most common process variables, and it is also the basis for measuring **level** (hydrostatic head) and **flow** (pressure drop across a restriction).

Typical applications include pump and compressor monitoring, filter and strainer clogging detection, tank level, flow through orifice plates and Venturi tubes, hydraulic and pneumatic system control, boiler drum control, cleanroom and duct pressure, steam and refrigeration systems, and sterile process monitoring.

A **transducer**, strictly, outputs a low-level or unamplified signal (for example, mV/V from a bridge), while a **transmitter** includes signal conditioning and outputs a standardized signal suited to long cable runs. In practice, the terms are often used interchangeably, so always check the output specification.

**Key Points**

- Pressure is always measured **relative to a reference**. The three references are **gauge** (relative to atmosphere), **absolute** (relative to vacuum), and **differential** (relative to a second pressure). Mixing them up is a common source of error.
- The sensing element (strain gauge, piezoresistive silicon, capacitive, or piezoelectric) converts diaphragm deflection into an electrical change, and the electronics linearize, compensate for temperature, and output the signal.
- **Range selection** matters. Choose a span that places normal operation in roughly the middle 50 to 75% of the range, with the proof and burst ratings above any pressure spikes.
- Accuracy specifications often exclude **installation effects** (impulse-line errors, mounting position, temperature, static pressure, and drift), so the installed accuracy is usually worse than the datasheet reference accuracy.
- A 4–20 mA signal with a **live zero** lets the PLC distinguish a valid 0% reading (4 mA) from a broken loop (0 mA).
- Specifications, ranges, and ratings quoted here are typical. Behavior varies by manufacturer and model, so consult the datasheet.

---

### Pressure Fundamentals

#### Definition and Units

Pressure is force per unit area:

$$P = \frac{F}{A}$$

| Unit | Symbol | Equivalent |
| --- | --- | --- |
| Pascal | Pa | $1\ \text{N/m}^2$ |
| Kilopascal | kPa | 1000 Pa |
| Megapascal | MPa | $10^6$ Pa |
| Bar | bar | 100 kPa |
| Millibar | mbar | 100 Pa |
| Pounds per square inch | psi | ≈ 6.895 kPa |
| Inches of water column | inH₂O | ≈ 249.1 Pa (at 4 °C, standard definitions vary slightly) |
| Millimeters of mercury | mmHg | ≈ 133.3 Pa |
| Standard atmosphere | atm | 101.325 kPa |

Common conversions:

$$1\ \text{bar} = 14.504\ \text{psi}, \qquad 1\ \text{psi} = 0.06895\ \text{bar}$$

#### Pressure References

| Type | Reference | Typical notation | Use |
| --- | --- | --- | --- |
| **Gauge** | Local atmospheric pressure | psig, barg | Most process and utility measurements |
| **Absolute** | Perfect vacuum | psia, bara | Vacuum systems, barometric pressure, boiling-point and altitude-dependent measurements |
| **Differential** | A second applied pressure | psid, mbar d | Filter drop, flow, level |
| **Sealed gauge** | A fixed sealed reference near atmospheric at the factory | — | Gauge-like measurement for high ranges without a vented reference |
| **Compound** | Gauge range spanning both vacuum and positive pressure | — | Systems that go below and above atmosphere |

The relationship between gauge and absolute pressure is:

$$P_{abs} = P_{gauge} + P_{atm}$$

Atmospheric pressure at sea level is about 101.325 kPa, but it varies with altitude and weather. A **gauge** transmitter's reading therefore does not depend on the weather (it vents to the atmosphere), while an **absolute** transmitter's reading includes atmospheric pressure.

**Example: Gauge to absolute conversion**

A gauge transmitter reads 4.50 bar(g), and the local atmospheric pressure is 1.01 bar.

$$P_{abs} = 4.50 + 1.01 = 5.51\ \text{bar(a)}$$

**Output:** the absolute pressure is 5.51 bar(a). Using the wrong reference in a calculation, such as a gas-law or compressor-ratio calculation that needs absolute pressure, produces a significant error.

#### Hydrostatic Pressure

The pressure at depth $h$ in a fluid of density $\rho$ is:

$$P = \rho\,g\,h$$

where $g \approx 9.80665\ \text{m/s}^2$. This relationship underlies hydrostatic level measurement.

**Example:** water ($\rho \approx 998\ \text{kg/m}^3$) at a depth of 3.0 m:

$$P = 998 \times 9.80665 \times 3.0 \approx 29\,360\ \text{Pa} \approx 29.4\ \text{kPa} \approx 0.294\ \text{bar}$$

**Output:** a pressure transmitter at the bottom of a 3 m column of water reads about 0.294 bar(g).

---

### Sensing Technologies

#### Strain Gauge and Piezoresistive Elements

A diaphragm deflects under pressure. Strain gauges (bonded metal foil, thin-film sputtered metal, or silicon piezoresistors diffused into the diaphragm) change resistance with strain. They are connected in a **Wheatstone bridge**, whose output is proportional to excitation voltage and pressure:

$$V_{out} = V_{ex}\cdot S\cdot \frac{P}{P_{FS}}$$

where $S$ is the full-scale sensitivity in mV/V (typically 1 to 30 mV/V depending on the technology) and $P_{FS}$ is the full-scale pressure.

| Technology | Characteristics |
| --- | --- |
| **Bonded foil** | Older, robust, moderate drift |
| **Thin-film (sputtered)** | Excellent long-term stability, high-pressure capability, widely used in industrial transmitters |
| **Piezoresistive silicon (MEMS)** | High sensitivity, low cost, good for low and medium ranges, needs temperature compensation and media isolation |

#### Capacitive Elements

A diaphragm forms one plate of a capacitor, and a fixed electrode forms the other. Pressure deflects the diaphragm and changes the gap $d$ (and therefore capacitance):

$$C = \frac{\varepsilon A}{d}$$

Capacitive sensors are widely used for **low-pressure and differential** measurement because of their high sensitivity. In a DP cell, the sensing diaphragm sits between two fixed electrodes, and the electronics measure the ratio of the two capacitances, which cancels many common errors.

#### Ceramic Sensors

Ceramic (Al₂O₃) capacitive or thick-film sensors resist abrasion and corrosive media and tolerate overpressure well. They are common in water, wastewater, food, and general industrial applications.

#### Piezoelectric Elements

Piezoelectric sensors generate a charge when stressed. They respond well to **dynamic** pressure (pulsation, explosion, vibration) but cannot hold a static value, so they are used for dynamic measurements, not steady process pressure.

#### Resonant and Other Elements

Resonant silicon and quartz sensors detect a frequency shift under pressure and offer very high accuracy and stability. They are common in high-accuracy and calibration instruments.

#### Comparison

| Technology | Typical strength | Typical limitation |
| --- | --- | --- |
| Thin-film strain gauge | Stability, high range | Cost at low ranges |
| Piezoresistive silicon | Sensitivity, low cost | Needs fill fluid or isolation, temperature sensitivity |
| Capacitive (metal) | Low ranges, DP, high turndown | Higher cost, complex electronics |
| Ceramic | Corrosion and abrasion resistance | Temperature and mechanical limits |
| Piezoelectric | Dynamic response | No static measurement |
| Resonant | Highest accuracy | Cost |

---

### Transmitter Construction and Functional Blocks

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Pressure Transmitter Functional Blocks (svg_diagram)</text>
<rect x="30" y="80" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="85" y="107" text-anchor="middle" fill="currentColor">Process</text>
<text x="85" y="125" text-anchor="middle" fill="currentColor">connection</text>
<rect x="170" y="80" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="225" y="107" text-anchor="middle" fill="currentColor">Isolating</text>
<text x="225" y="125" text-anchor="middle" fill="currentColor">diaphragm</text>
<rect x="310" y="80" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="365" y="107" text-anchor="middle" fill="currentColor">Sensing</text>
<text x="365" y="125" text-anchor="middle" fill="currentColor">element</text>
<rect x="450" y="80" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="505" y="107" text-anchor="middle" fill="currentColor">Signal</text>
<text x="505" y="125" text-anchor="middle" fill="currentColor">conditioning</text>
<rect x="590" y="80" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="645" y="107" text-anchor="middle" fill="currentColor">Output stage</text>
<text x="645" y="125" text-anchor="middle" fill="currentColor">4-20 mA / HART</text>
<line x1="140" y1="110" x2="168" y2="110" stroke="#888" stroke-width="2" marker-end="url(#pt)" />
<line x1="280" y1="110" x2="308" y2="110" stroke="#888" stroke-width="2" marker-end="url(#pt)" />
<line x1="420" y1="110" x2="448" y2="110" stroke="#888" stroke-width="2" marker-end="url(#pt)" />
<line x1="560" y1="110" x2="588" y2="110" stroke="#888" stroke-width="2" marker-end="url(#pt)" />
<line x1="700" y1="110" x2="770" y2="110" stroke="#888" stroke-width="2" marker-end="url(#pt)" />
<text x="735" y="98" text-anchor="middle" fill="currentColor">to PLC</text>
<text x="225" y="175" text-anchor="middle" fill="currentColor">Fill fluid (oil) transfers pressure</text>
<text x="505" y="175" text-anchor="middle" fill="currentColor">Amplify, linearize, temperature compensate</text>
<text x="400" y="225" text-anchor="middle" fill="currentColor">Pressure in, standardized electrical signal out</text>
</svg>

#### Main Elements

| Element | Function |
| --- | --- |
| **Process connection** | Threaded (NPT, G, BSP), flange, sanitary clamp, or diaphragm seal fitting |
| **Isolating diaphragm** | Thin metal or ceramic membrane that separates the process from the sensor and transmits pressure through a fill fluid or directly |
| **Fill fluid** | Silicone or other oil that transmits pressure to the sensor in many designs. Select it for temperature range and compatibility (food-grade or oxygen-service fluids exist) |
| **Sensing element** | Converts deflection into an electrical change |
| **Electronics** | Amplification, analog-to-digital conversion, linearization, temperature compensation, damping, scaling, and output generation |
| **Housing** | Stainless steel or aluminum, with an IP rating and, where needed, a hazardous-area certification |
| **Display and local interface** | Optional LCD, pushbuttons, or a configuration port |

**Wetted materials** (diaphragm, process connection, O-rings) must be compatible with the process medium. Common choices are 316L stainless steel, Hastelloy, Monel, tantalum, titanium, and ceramic, with elastomer seals such as FKM, EPDM, or PTFE chosen for the media.

---

### Differential Pressure Transmitters

A DP transmitter has a **high-pressure (HP) side** and a **low-pressure (LP) side**. It outputs a signal proportional to:

$$\Delta P = P_{HP} - P_{LP}$$

The output is positive when $P_{HP} > P_{LP}$. Many DP transmitters can also be ranged for bidirectional measurement (a span that spans zero) and measure reverse flow or negative differences.

#### Construction

A DP cell has two isolating diaphragms (one per side) connected through fill fluid to a central sensing diaphragm. The central diaphragm deflects with the pressure difference. Overpressure on either side is limited by mechanical stops, so the cell survives a one-sided overload.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" width="700" height="270" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Differential Pressure Cell (svg_diagram)</text>
<rect x="200" y="70" width="300" height="130" rx="10" fill="none" stroke="#888" stroke-width="2" />
<line x1="350" y1="70" x2="350" y2="200" stroke="#888" stroke-width="3" stroke-dasharray="6,3" />
<text x="350" y="62" text-anchor="middle" fill="currentColor">Sensing diaphragm</text>
<line x1="200" y1="90" x2="200" y2="180" stroke="#888" stroke-width="4" />
<line x1="500" y1="90" x2="500" y2="180" stroke="#888" stroke-width="4" />
<text x="195" y="215" text-anchor="end" fill="currentColor">Isolating diaphragm</text>
<text x="505" y="215" text-anchor="start" fill="currentColor">Isolating diaphragm</text>
<line x1="80" y1="135" x2="198" y2="135" stroke="#888" stroke-width="2" />
<text x="80" y="125" fill="currentColor">HP port</text>
<line x1="502" y1="135" x2="620" y2="135" stroke="#888" stroke-width="2" />
<text x="620" y="125" text-anchor="end" fill="currentColor">LP port</text>
<text x="275" y="140" text-anchor="middle" fill="currentColor">Fill fluid</text>
<text x="425" y="140" text-anchor="middle" fill="currentColor">Fill fluid</text>
<text x="350" y="250" text-anchor="middle" fill="currentColor">Deflection of the center diaphragm is proportional to HP minus LP</text>
</svg>

#### Static Pressure and Overpressure Effects

A DP transmitter is also subject to the **line (static) pressure** applied to both sides. Static pressure can shift zero and span slightly, and datasheets specify the **static pressure effect**. Many transmitters can be **zero-trimmed at line pressure** to cancel the zero shift. The **overpressure limit** (OPL) and **maximum working pressure (MWP)** define the safe pressure on both sides.

#### Typical Applications of DP

| Application | How DP is used |
| --- | --- |
| **Filter or strainer condition** | DP across the element rises as it clogs |
| **Flow** | DP across an orifice plate, Venturi, flow nozzle, or averaging Pitot tube |
| **Level** | DP between the bottom of a tank and the vapor space (or a reference leg) |
| **Pump or valve performance** | DP across a control valve or heat exchanger |
| **Cleanroom or duct pressure** | Small DP between rooms, or across a fan |

---

### Flow Measurement from Differential Pressure

For a restriction in a pipe, the volumetric flow rate through a primary element is proportional to the square root of the differential pressure:

$$Q = K\sqrt{\Delta P}$$

where $K$ is a constant that includes the discharge coefficient, the geometry (pipe and bore diameters), and the fluid density. A more complete form for a liquid is:

$$Q = C_d\,\varepsilon\,A_t\sqrt{\frac{2\,\Delta P}{\rho\left(1-\beta^4\right)}}$$

where $C_d$ is the discharge coefficient, $\varepsilon$ the expansion factor (1 for liquids), $A_t$ the throat (bore) area, $\rho$ the fluid density, and $\beta$ the ratio of bore diameter to pipe diameter.

Because flow varies with $\sqrt{\Delta P}$, the transmitter output (linear in $\Delta P$) must be passed through a **square-root extraction** in the transmitter or the PLC to obtain a signal linear in flow.

**Example: Square-root extraction**

A DP transmitter is ranged 0 to 250 mbar for a maximum flow of 100 m³/h. The reading is 4 mA to 20 mA over this DP span. At 12 mA, the DP fraction is $(12-4)/16 = 0.5$.

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}} = 100\sqrt{0.5} \approx 70.7\ \text{m}^3/\text{h}$$

**Output:** the flow is about 70.7 m³/h, which is 70.7% of the maximum flow, not 50%. At low DP the square-root relationship is very sensitive to noise and zero error, so a **low-flow cutoff** (for example, set the flow to zero below roughly 1 to 5% of the DP span) is typically applied.

**Turndown limits:** because the DP falls with the square of flow, a flow range of 10:1 corresponds to a DP range of 100:1. DP-based flow measurement is usually reliable down to about 3:1 or 4:1 flow turndown, depending on the accuracy requirement. [Inference: practical turndown depends on the transmitter's accuracy at low span, the primary element, and the application.]

---

### Level Measurement from Pressure

#### Open Tank (Vented to Atmosphere)

For a tank open to the atmosphere, a gauge pressure transmitter mounted at or near the bottom measures the hydrostatic head:

$$h = \frac{P}{\rho\,g}$$

**Example:** a gauge transmitter at the bottom of an open tank of a liquid with specific gravity $SG = 0.85$ (so $\rho \approx 850\ \text{kg/m}^3$) reads 18.0 kPa:

$$h = \frac{18\,000}{850 \times 9.80665} \approx 2.16\ \text{m}$$

**Output:** the liquid level is about 2.16 m above the transmitter's diaphragm. If the density of the liquid changes with temperature or composition, the level reading changes with it, so density variation is an error source.

#### Closed (Pressurized) Tank

In a sealed tank, the gas pressure above the liquid acts on the liquid surface and adds to the pressure at the bottom. A DP transmitter's HP side connects to the bottom of the tank, and the LP side connects to the vapor space, so the gas pressure cancels:

$$\Delta P = \rho\,g\,h$$

Two arrangements are common:

| Arrangement | Description | Notes |
| --- | --- | --- |
| **Dry leg** | LP impulse line carries gas only | Condensation can fill the LP line with liquid and create an error, so keep the line drained or use a trap |
| **Wet leg** | LP line deliberately filled with a reference liquid | Gives a constant reference head, and the transmitter is ranged with a **suppressed** or **elevated zero** to compensate for the leg head |
| **Diaphragm seals with capillaries** | Remote seals on both sides connected by fill-fluid capillaries | Avoids impulse lines for hot, viscous, corrosive, or sanitary media |

With a wet leg of height $h_{ref}$ and density $\rho_{ref}$, the DP is:

$$\Delta P = \rho\,g\,h - \rho_{ref}\,g\,h_{ref}$$

so at an empty tank the DP is **negative** (a suppressed zero), and the range must be set to 0% at that value.

**Example: Suppressed zero**

A wet leg of height 2.0 m is filled with water ($\rho_{ref} = 1000\ \text{kg/m}^3$), and the process liquid has $\rho = 800\ \text{kg/m}^3$ over a span of 0 to 2.0 m of level above the transmitter tap.

$$\Delta P_{0\%} = 0 - 1000 \times 9.80665 \times 2.0 = -19\,613\ \text{Pa} \approx -19.6\ \text{kPa}$$



$$\Delta P_{100\%} = 800 \times 9.80665 \times 2.0 - 19\,613 = 15\,691 - 19\,613 = -3\,922\ \text{Pa} \approx -3.92\ \text{kPa}$$

**Output:** the transmitter is ranged from −19.6 kPa (4 mA) to −3.92 kPa (20 mA), a span of 15.7 kPa. The 0% point is negative because the wet-leg head exceeds the process head at an empty tank. Use the **lower range value (LRV)** and **upper range value (URV)** commands of the transmitter to set these values.

#### Level Application Cautions

- Hydrostatic level is a **mass-based** (pressure-based) measurement, so changes in fluid density produce level errors.
- Foam, agitation, and fluid motion add noise, so use damping.
- Solids buildup or clogging of the impulse lines causes errors, so use flush rings, seals, or flush-mounted diaphragms for sticky or solids-laden media.

---

### Performance Specifications and Terminology

| Term | Meaning |
| --- | --- |
| **Span** | Difference between the upper and lower range values ($URV - LRV$) |
| **Range** | The pressures between which the transmitter is calibrated (LRV to URV) |
| **Upper range limit (URL)** | Maximum pressure the sensor can be ranged to |
| **Turndown ratio (TD)** | URL divided by the calibrated span |
| **Reference accuracy** | Combined linearity, hysteresis, and repeatability, usually as a percentage of span at reference conditions |
| **Total probable error (TPE) or total performance** | Reference accuracy combined with temperature, static pressure, and mounting effects |
| **Long-term stability** | Drift over a specified period, such as 0.1% of URL per year |
| **Temperature effect** | Change in output per degree of ambient or process temperature change |
| **Overpressure limit (OPL)** | Pressure that can be applied without damaging the sensor |
| **Proof pressure** | Pressure the sensor can see without changing its performance after returning to normal |
| **Burst pressure** | Pressure at which the sensor fails and may leak |
| **Response time** | Time to reach a stated fraction (for example, 63% or 90%) of a step change, including damping |
| **Damping** | Adjustable low-pass filtering (time constant) to smooth noise |

$$TD = \frac{URL}{\text{Calibrated span}}$$

**Example: Turndown and accuracy**

A transmitter has URL = 1000 kPa, a reference accuracy of ±0.075% of span (valid up to a turndown of 10:1), and is calibrated for 0 to 100 kPa.

$$TD = \frac{1000}{100} = 10:1$$



$$\text{Reference error} = 0.00075 \times 100\ \text{kPa} = \pm 0.075\ \text{kPa}$$

**Output:** at a 10:1 turndown, the reference accuracy is ±0.075 kPa. Beyond the specified turndown, accuracy usually degrades in proportion, so calibrating a 1000 kPa transmitter to 0 to 20 kPa (50:1) would give a much worse accuracy than the reference figure. Check the datasheet's accuracy-versus-turndown equation.

#### Selecting the Measurement Range

- Pick a range so the normal operating pressure sits in roughly **50% to 75% of the span**, leaving headroom for upsets.
- The **maximum expected pressure, including transients (pressure spikes, water hammer, pump starts)**, must remain below the overpressure limit. Use pulsation dampeners or snubbers where spikes exceed the rating.
- Avoid choosing an excessively high range for a low-pressure measurement because accuracy is expressed relative to the span (or URL).

---

### Output Signals and Communication

| Output | Description | Notes |
| --- | --- | --- |
| **4–20 mA (2-wire, loop-powered)** | Current proportional to the measurement. The loop carries both power and signal | Most common, robust, long cables, live zero allows wire-break detection |
| **4–20 mA with HART** | A digital FSK signal superimposed on the analog current | Allows remote configuration and diagnostics, and secondary variables |
| **0–10 V or 1–5 V** | Voltage output | Short runs, more noise-sensitive, 3-wire (needs a separate supply) |
| **Ratiometric (for example, 0.5–4.5 V)** | Output proportional to supply voltage | Used in OEM and mobile equipment, the ADC reference should track the supply |
| **mV/V (bridge)** | Unamplified bridge output | Used with a bridge-input module or an external conditioner |
| **IO-Link** | Digital point-to-point link | Process value, parameters, and diagnostics in a standard sensor connection |
| **Fieldbus (PROFIBUS PA, Foundation Fieldbus, Modbus, PROFINET, EtherNet/IP)** | Network interface | Multiple variables and diagnostics over a network |
| **Switch output (PNP/NPN)** | Discrete setpoints in a pressure switch or a transmitter with a switch output | Simple alarms and pump control |
| **NAMUR NE43 fault signaling** | Out-of-range and failure signals at less than 3.8 mA or greater than 20.5 mA | Many transmitters signal a fault at 3.6 mA or 21 mA or similar |

#### 4–20 mA Loop Considerations

A 2-wire loop-powered transmitter needs a minimum terminal voltage (often about 10.5 to 12 V DC) to operate at any loop current. The loop power supply must provide enough voltage for the transmitter plus all the series resistance (the PLC input resistor, cable, barriers, and any indicators). The maximum loop resistance is:

$$R_{max} = \frac{V_{supply} - V_{min,tx}}{I_{max}}$$

where $I_{max}$ is the highest loop current (typically 22 to 23 mA, which includes fault currents).

**Example:** a 24 V supply, a transmitter minimum voltage of 12 V, and a maximum current of 22.5 mA:

$$R_{max} = \frac{24 - 12}{0.0225} \approx 533\ \Omega$$

**Output:** the total loop resistance must stay below about 533 Ω. A typical PLC input of 250 Ω and a cable of 20 Ω leaves a comfortable margin. HART communication generally needs a minimum loop resistance of about 230 to 250 Ω, so check that the loop is not too low as well.

---

### Scaling and Conversion

#### Linear Scaling of a 4–20 mA Signal

For a transmitter ranged from $P_{min}$ at 4 mA to $P_{max}$ at 20 mA:

$$P = P_{min} + \frac{I - 4}{16}\,(P_{max} - P_{min})$$

For an analog input module returning an integer count $N$ between $N_{min}$ (4 mA) and $N_{max}$ (20 mA):

$$P = P_{min} + \frac{N - N_{min}}{N_{max} - N_{min}}\,(P_{max} - P_{min})$$

The count range depends on the module (for example, 0 to 27648 on many Siemens modules for 4–20 mA configured as 0–100%, or 6400 to 32000 on some Rockwell configurations), so use the module datasheet.

**Example:** a pressure transmitter is ranged 0 to 10 bar, and the PLC measures 14.4 mA:

$$P = 0 + \frac{14.4 - 4}{16}\times 10 = 0.65 \times 10 = 6.5\ \text{bar}$$

**Output:** the pressure is 6.5 bar.

#### Square-Root Extraction for Flow

$$\%Flow = 100\sqrt{\frac{\%\Delta P}{100}}$$

where $\%\Delta P = \dfrac{I - 4}{16}\times 100$. Apply a low-flow cutoff to avoid noisy values near zero.

#### Unit Conversion in the Program

Convert the engineering unit once, in a defined place, and keep a single internal unit (for example, bar or kPa) throughout the program, converting only for display or reporting.

---

### Installation Guidelines

| Topic | Guidance |
| --- | --- |
| **Mounting position** | Orientation affects zero (the fill fluid's weight). Mount in the orientation used at calibration, or trim the zero after installation |
| **Impulse lines (gauge and DP)** | Keep them short, sloped, and as large as the process allows (commonly 10 to 12 mm ID for gas and liquids, and larger for viscous or solids-laden fluids), with no air or liquid traps |
| **Liquid service** | Mount the transmitter **below** the tap, with the impulse line sloping down to the transmitter to avoid trapped gas, or use a vent valve to bleed |
| **Gas service** | Mount the transmitter **above** the tap, with the line sloping up so condensate drains back to the process |
| **Steam service** | Use a **siphon (pigtail) or condensate pot** to protect the sensor from direct steam temperature, and fill the line with condensate before commissioning |
| **Isolation and manifolds** | Use a **3-valve (DP) or 5-valve manifold**, or a block-and-bleed valve (gauge), so the transmitter can be isolated, vented, and zeroed without shutting down the process |
| **Equal-leg heating** | Keep both impulse lines at the same temperature to avoid density differences in DP measurements |
| **Diaphragm seals** | Use for hot, viscous, corrosive, crystallizing, or hygienic media. Match capillary lengths and routing on both sides of a DP system to limit temperature errors |
| **Freeze protection** | Use heat tracing or insulation for impulse lines in freezing conditions |
| **Vibration** | Mount on a stable support, and use a short flexible connection if the process line vibrates |
| **Pulsation** | Use a snubber, damper, or software damping for reciprocating pumps and compressors |
| **Wiring** | Use shielded twisted pair, ground the shield at one end, separate from power and VFD cables |
| **Cable glands and conduits** | Use correct sealing, a drip loop, and a rated gland to maintain the IP rating |
| **Sunlight and heat** | Shield the transmitter from radiant heat that adds an error |
| **Hazardous areas** | Use certified instruments, barriers, and installation as required by the zone and the local code |

#### Typical Manifold Sequence for Zeroing a DP Transmitter

The following is a conceptual order of operations. Always follow the site procedure and the manifold manufacturer's instructions, because the exact sequence depends on the manifold and the process.

1. With the process running, close the HP and LP isolation (block) valves.
2. Open the equalizing valve so both sides see the same pressure.
3. Verify the reading is near zero, and trim the zero using the transmitter's zero-trim function.
4. Close the equalizing valve.
5. Open the LP and HP isolation valves, normally in the sequence that avoids subjecting the cell to a one-sided overpressure.

---

### Selection

```mermaid
flowchart TD
    A["Define measured variable: pressure, level or flow"] --> B{"Two process points or a pressure difference needed?"}
    B -- "Yes" --> C["Differential pressure transmitter"]
    B -- "No" --> D{"Reference: atmosphere, vacuum or sealed?"}
    D -- "Atmosphere" --> E["Gauge pressure transmitter"]
    D -- "Vacuum" --> F["Absolute pressure transmitter"]
    D -- "Spans vacuum and pressure" --> G["Compound range gauge transmitter"]
    C --> H{"Hot, viscous, corrosive or hygienic process?"}
    E --> H
    F --> H
    G --> H
    H -- "Yes" --> I["Use diaphragm seal or flush diaphragm, select fill fluid"]
    H -- "No" --> J["Standard threaded or flange connection"]
    I --> K["Select wetted materials, range, overpressure and accuracy"]
    J --> K
    K --> L["Choose output: 4-20 mA, HART, IO-Link or fieldbus"]
    L --> M["Check hazardous-area approval, IP rating, temperature and PLC input module"]
```

#### Selection Checklist

| Factor | Question |
| --- | --- |
| Measured quantity | Gauge, absolute, differential, level, or flow |
| Range and span | Normal and maximum pressure, turndown, overpressure and spike limits |
| Accuracy | Reference accuracy, and total installed error including temperature and static pressure |
| Process media | Corrosive, abrasive, viscous, sanitary, oxygen service, or crystallizing |
| Wetted materials | Compatibility of diaphragm, body, and seals |
| Process conditions | Temperature, pressure, vibration, pulsation, freezing |
| Connection | Thread, flange, clamp, or diaphragm seal |
| Output | 4–20 mA, HART, IO-Link, fieldbus, or switch |
| Supply and loop | Loop-powered or external supply, loop resistance budget |
| Environment | Ambient temperature, IP rating, EMI, hazardous area, washdown |
| Standards | Hygienic (3-A, EHEDG), oxygen-clean, or safety (SIL) requirements |
| Maintenance | Calibration access, manifolds, diagnostics, and spare strategy |

---

### PLC Programming Examples

#### Example 1: Scaling a Pressure Signal With Fault Detection (Structured Text)

A 4–20 mA pressure transmitter ranged 0 to 10 bar is read through an analog module. The program scales the signal, detects wire break and short circuit using the NAMUR-style limits, and applies a first-order filter.

```iecst
PROGRAM PressureScaling
VAR
    iRawCount     AT %IW0 : INT;        // Raw count, 4-20 mA
    iCountMin     : INT := 6400;        // Count at 4 mA (module dependent)
    iCountMax     : INT := 32000;       // Count at 20 mA (module dependent)
    iFaultLow     : INT := 5920;        // About 3.7 mA, below this is a wire break or fault
    iFaultHigh    : INT := 32640;       // About 20.4 mA, above this is a fault or overrange
    rPressMin     : REAL := 0.0;        // bar at 4 mA
    rPressMax     : REAL := 10.0;       // bar at 20 mA

    rPressureBar  : REAL;
    rPressFilt    : REAL;
    rAlpha        : REAL := 0.2;        // Filter factor, 0 to 1
    xSignalFault  : BOOL;
    xInitDone     : BOOL;
END_VAR

xSignalFault := (iRawCount < iFaultLow) OR (iRawCount > iFaultHigh);

IF NOT xSignalFault THEN
    rPressureBar := rPressMin + (INT_TO_REAL(iRawCount - iCountMin)
                    / INT_TO_REAL(iCountMax - iCountMin)) * (rPressMax - rPressMin);

    IF NOT xInitDone THEN
        rPressFilt := rPressureBar;
        xInitDone  := TRUE;
    ELSE
        rPressFilt := rPressFilt + rAlpha * (rPressureBar - rPressFilt);
    END_IF;
END_IF;
END_PROGRAM
```

**Output:** `rPressureBar` holds the instantaneous pressure in bar, and `rPressFilt` the filtered value. `xSignalFault` becomes TRUE when the raw count falls below the 4 mA limit (broken loop reads near 0 mA) or exceeds the upper limit. When a fault is active, the program keeps the last values, so downstream logic must check `xSignalFault` before using the pressure. The count constants depend on the analog module, so replace them with the figures from its documentation. The filter time constant depends on the task cycle time and `rAlpha`.

#### Example 2: Pump Control With Pressure Hysteresis, Alarms, and Fault Handling

A booster pump holds pressure between two thresholds. A high-pressure trip and a signal fault force the pump off, and the trip latches until reset.

```iecst
PROGRAM PumpPressureControl
VAR_INPUT
    rPressureBar  : REAL;      // Scaled, filtered pressure
    xSignalFault  : BOOL;
END_VAR
VAR
    rStartBelow   : REAL := 4.0;     // Start the pump below this pressure
    rStopAbove    : REAL := 6.0;     // Stop the pump above this pressure
    rHighTrip     : REAL := 8.5;     // High-pressure trip
    rLowAlarm     : REAL := 2.0;     // Low-pressure alarm
    xResetTrip    AT %IX0.0 : BOOL;
    xPumpRun      AT %QX0.0 : BOOL;
    xHighTripped  : BOOL;
    xLowAlarm     : BOOL;
    tonLowDelay   : TON;
END_VAR

// Latch the high-pressure trip
IF rPressureBar >= rHighTrip THEN
    xHighTripped := TRUE;
END_IF;

IF xResetTrip AND (rPressureBar < rHighTrip - 0.5) THEN
    xHighTripped := FALSE;
END_IF;

// Low-pressure alarm with a delay to ignore short dips
tonLowDelay(IN := rPressureBar <= rLowAlarm AND xPumpRun, PT := T#10s);
xLowAlarm := tonLowDelay.Q;

// Pump control: stop on fault or trip, otherwise run with hysteresis
IF xSignalFault OR xHighTripped THEN
    xPumpRun := FALSE;
ELSIF rPressureBar <= rStartBelow THEN
    xPumpRun := TRUE;
ELSIF rPressureBar >= rStopAbove THEN
    xPumpRun := FALSE;
END_IF;
END_PROGRAM
```

**Output:** the pump starts below 4.0 bar, stops above 6.0 bar, and holds its state in between. A signal fault or a latched high-pressure trip forces the pump off, and `xLowAlarm` is TRUE if the pressure stays below 2.0 bar for 10 s while the pump is running (a possible dry run, leak, or failed pump). This software trip is **not** a substitute for an independent mechanical relief valve or a certified pressure switch where over-pressure presents a hazard. Whether a pump should stop or continue on a sensor fault is a process decision, so choose the safe state for the actual plant.

#### Example 3: Flow From a DP Transmitter With Square-Root Extraction and Low-Flow Cutoff

A DP transmitter across an orifice plate is ranged 0 to 250 mbar for 0 to 100 m³/h.

```iecst
PROGRAM DPFlow
VAR
    iRawCount     AT %IW2 : INT;        // Raw count, 4-20 mA from the DP transmitter
    iCountMin     : INT := 6400;
    iCountMax     : INT := 32000;
    iFaultLow     : INT := 5920;
    iFaultHigh    : INT := 32640;

    rDPMax_mbar   : REAL := 250.0;      // DP at 20 mA
    rFlowMax      : REAL := 100.0;      // m3/h at the maximum DP
    rCutoffPct    : REAL := 2.0;        // Low-flow cutoff, % of DP span

    rDPFraction   : REAL;               // 0.0 to 1.0
    rDP_mbar      : REAL;
    rFlow         : REAL;
    xSignalFault  : BOOL;
END_VAR

xSignalFault := (iRawCount < iFaultLow) OR (iRawCount > iFaultHigh);

IF NOT xSignalFault THEN
    rDPFraction := INT_TO_REAL(iRawCount - iCountMin)
                   / INT_TO_REAL(iCountMax - iCountMin);

    // Limit small negative values caused by zero error
    IF rDPFraction < 0.0 THEN
        rDPFraction := 0.0;
    END_IF;

    rDP_mbar := rDPFraction * rDPMax_mbar;

    // Low-flow cutoff: set the flow to zero below the cutoff
    IF rDPFraction * 100.0 < rCutoffPct THEN
        rFlow := 0.0;
    ELSE
        rFlow := rFlowMax * SQRT(rDPFraction);
    END_IF;
END_IF;
END_PROGRAM
```

**Output:** at 12 mA, `rDPFraction` is 0.5 and `rFlow` is about 70.7 m³/h. Below 2% of the DP span (about 5 mbar here), the flow reads zero to prevent noise from appearing as flow. For billing or custody-transfer accuracy, a dedicated flow computer should apply density (pressure and temperature) compensation, the expansion factor for gases, and the discharge coefficient's Reynolds-number dependence, because this simplified model assumes constant fluid properties.

#### Example 4: Filter Clogging Detection With Delay and Hysteresis

A DP transmitter across a filter warns of clogging and raises a fault if the DP stays above the limit.

```iecst
PROGRAM FilterMonitor
VAR_INPUT
    rDP_kPa       : REAL;       // Differential pressure across the filter
    xPumpRunning  : BOOL;
    xSignalFault  : BOOL;
END_VAR
VAR
    rWarnLevel    : REAL := 60.0;     // Change-filter warning
    rFaultLevel   : REAL := 90.0;     // Filter blocked
    rClearMargin  : REAL := 5.0;      // Hysteresis for clearing
    tonWarn       : TON;
    tonFault      : TON;
    xWarning      : BOOL;
    xBlocked      : BOOL;
END_VAR

// Evaluate only while flow is established, otherwise the DP is not representative
tonWarn(IN := xPumpRunning AND NOT xSignalFault AND rDP_kPa >= rWarnLevel, PT := T#30s);
tonFault(IN := xPumpRunning AND NOT xSignalFault AND rDP_kPa >= rFaultLevel, PT := T#10s);

IF tonWarn.Q THEN
    xWarning := TRUE;
ELSIF rDP_kPa < (rWarnLevel - rClearMargin) THEN
    xWarning := FALSE;
END_IF;

IF tonFault.Q THEN
    xBlocked := TRUE;
END_IF;
END_PROGRAM
```

**Output:** `xWarning` is raised after 30 s of DP at or above 60 kPa while the pump runs, and clears when the DP drops below 55 kPa. `xBlocked` latches after 10 s above 90 kPa, and the program would need a reset input after the filter is replaced (not shown). Filter DP depends on flow rate and fluid viscosity, so thresholds taken at one flow may need compensation or evaluation at a fixed flow condition.

---

### Calibration and Commissioning

#### Calibration Basics

Calibration compares the transmitter output against a **traceable reference standard** (a deadweight tester, a pressure controller, or a calibrated reference gauge) at several points across the range, commonly 0, 25, 50, 75, and 100%, going up and then down to reveal hysteresis.

| Adjustment | Purpose |
| --- | --- |
| **Zero trim** | Corrects the offset at the lower end (a single-point adjustment at zero pressure, or at equalized DP) |
| **Span trim** | Corrects the gain at the upper end |
| **Sensor trim (HART)** | Adjusts the sensor's digital reading against the applied reference |
| **Output (analog) trim** | Adjusts the 4 mA and 20 mA output levels against the PLC or a milliammeter |
| **Range setting (LRV and URV)** | Defines which pressures correspond to 4 and 20 mA, without needing an applied pressure |

Distinguish **ranging** (assigning 4 and 20 mA to pressure values) from **trimming** (correcting the sensor's measurement against a reference). Range changes alone do not correct sensor error.

**Example: As-found and as-left check**

A 0 to 10 bar transmitter is checked with an applied 5.00 bar reference. The loop reads 12.06 mA (ideal 12.00 mA).

$$\text{Error} = \frac{12.06 - 12.00}{16}\times 100 = 0.375\%\ \text{of span}$$

**Output:** the error is 0.375% of span, which is outside a ±0.25% tolerance, so the instrument needs a trim. Record the **as-found** result before adjusting and the **as-left** result afterward.

#### Commissioning Checklist

1. Verify the process connection, orientation, and manifold valve positions.
2. Check the wiring, polarity, shield, and loop voltage.
3. Confirm the range, units, damping, and output mode (including the fault direction) in the transmitter configuration.
4. Apply zero (vent a gauge transmitter, or equalize a DP transmitter) and verify the 4 mA reading.
5. Apply a mid-range and full-range pressure if possible.
6. Compare the PLC value against the local indicator or a reference gauge.
7. Verify alarms, interlocks, and the program's fault handling by simulating a broken loop.
8. Record the configuration and calibration data.

---

### Common Error Sources and Mitigation

| Source | Description | Mitigation |
| --- | --- | --- |
| **Zero shift from mounting position** | Fill-fluid weight changes with orientation | Zero-trim after installation |
| **Temperature effects** | Ambient and process temperature change the zero and span | Select a compensated transmitter, insulate, use remote seals appropriately |
| **Static pressure effect (DP)** | Line pressure shifts the zero and span | Zero-trim at line pressure, and use a unit with a small static pressure effect |
| **Impulse line errors** | Trapped gas or liquid, clogging, freezing, unequal leg temperatures | Slope the lines, vent and drain, heat trace, and use remote seals for difficult media |
| **Density variation (level)** | Density changes alter the head | Compensate with temperature or a density measurement |
| **Overpressure damage** | Spikes beyond the rating shift or destroy the sensor | Use snubbers and the proper range, and confirm OPL |
| **Pulsation and noise** | Pump pulsation causes an unstable reading | Damping, a snubber, or a pulsation dampener |
| **Clogged port** | Process solids block the sensing port | Use flush diaphragms or seals |
| **Wrong reference type** | Gauge versus absolute confusion | Verify the type on the datasheet and in calculations |
| **Long-term drift** | Sensor aging | Periodic calibration and replacement schedule |
| **Electrical noise** | Induced noise on the loop | Shielded twisted pair, separation from power cables, and good grounding |
| **Loop supply too low** | Transmitter cannot reach 20 mA | Check the loop voltage budget |

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| Output at 0 mA or below 3.6 mA | Open loop, no supply, blown fuse, reversed polarity, or the transmitter's low-failure alarm | Check the supply and wiring, the polarity, and the transmitter diagnostics |
| Output stuck at about 21 to 22 mA | High-failure alarm, sensor fault, or the transmitter overrange | Read the HART diagnostics, check the sensor and the pressure against the range |
| Reading offset at zero pressure | Mounting position, zero drift, trapped fluid in a vented port | Zero-trim with a vented or equalized sensor, and check the ports |
| Reading noisy or jumping | Pulsation, turbulence, air in the impulse lines, EMI | Increase damping, bleed the lines, add a snubber, check shielding |
| Reading slow to respond | Clogged or long impulse lines, high damping, viscous fill | Clean the lines, reduce damping, shorten the lines, use a remote seal |
| Reading drifts with temperature | Temperature effects, uninsulated lines, unequal leg temperatures | Insulate, shield from radiant heat, and equalize the leg temperatures |
| Level reading wrong after a process change | Density change, a wet-leg level change, wrong range | Update the density or recalibrate, and check the wet-leg fill |
| Flow reading shows flow at zero | Low-flow noise, zero error, no cutoff | Equalize and zero-trim the DP, and apply a low-flow cutoff |
| DP reading negative | HP and LP connections swapped, or the range configured for the opposite direction | Check the connections, and verify the range sign |
| Transmitter damaged after a pressure event | Overpressure, water hammer, or freezing | Replace, then add protection (snubber, relief, heat tracing) |
| Wrong value in the PLC | Scaling, count range, or unit mismatch | Verify the range and the module's count values, and the program scaling |
| HART communication fails | Loop resistance too low or too high, no HART filter in the input module, noise | Check the loop resistance, use a HART-compatible input, and check shielding |
| Readings differ from a local gauge | Different reference, calibration error, the elevation of the instruments | Compare using the same reference and the same height, and recalibrate |

---

### Safety Considerations

- A standard pressure transmitter and PLC input are **not** a safety function. Protection against dangerous overpressure must use an **independent** device, such as a mechanical **pressure relief valve** or a safety-rated pressure transmitter or switch evaluated to the required **SIL** (IEC 61508 and IEC 61511 for process industries) or **Performance Level** (ISO 13849-1 for machinery), connected to a safety controller.
- Define the **fail-safe state** for the signal. Choose the transmitter's failure alarm direction (high or low) to drive the process toward its safe state, and make the program treat a broken loop as a fault.
- **Depressurize and isolate** the process before removing a transmitter, and follow lock-out and tag-out procedures. Residual pressure, hot fluids, and toxic or flammable media can cause injury.
- **Oxygen service** requires oxygen-clean instruments with approved fill fluids and materials, because ordinary oil can ignite in high-pressure oxygen.
- In **hazardous (explosive) areas**, use instruments with the appropriate certification (intrinsically safe, flameproof, or other) and associated barriers, and follow the applicable codes.
- Observe the **maximum working pressure, burst pressure, and temperature ratings** of the process connection, diaphragm seals, and capillaries.
- Use correctly rated **manifold valves** and avoid operating them in a sequence that over-pressurizes one side of a DP cell.
- Hygienic and pharmaceutical processes require instruments and fill fluids that meet food-contact and cleanability requirements.

---

**Conclusion**

Pressure and differential pressure transmitters convert process pressure into standardized signals that a PLC can monitor and control, and they underpin pressure, level, and flow measurement across industry. Accurate use depends on choosing the right reference (gauge, absolute, or differential), the sensing technology and wetted materials for the process, and a range that provides headroom and good turndown. Reliable results also depend on proper installation (impulse lines, manifolds, orientation, and temperature control), correct scaling and square-root extraction in the program, fault detection on the 4–20 mA loop, periodic calibration with distinct ranging and trimming, and independent protection devices wherever pressure presents a hazard.

### Related Topics

**Related Topics**

- Analog input modules, 4–20 mA loops, and signal scaling
- HART communication and device configuration
- Orifice plates, Venturi tubes, and DP flow elements
- Hydrostatic level measurement and wet-leg and dry-leg systems
- Diaphragm seals and capillary systems
- Pressure switches and mechanical pressure gauges
- Flow sensors and flow computers
- PID control for pressure and flow loops
- Safety instrumented systems and overpressure protection
- Instrument calibration and traceability
- Hazardous-area instrumentation and intrinsic safety
- Sensor wiring practices, shielding, and EMC