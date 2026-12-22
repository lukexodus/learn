## Thermocouple and RTD Signal Conditioning


### Overview

**Signal conditioning** is the set of analog and digital operations that convert a raw sensor output into a clean, accurate, standardized signal that a controller, remote I/O module, or transmitter can use. Temperature sensors are among the most demanding sources for conditioning because their raw outputs are tiny, non-linear, and easily corrupted by noise and wiring errors.

The two dominant industrial contact temperature sensors are:

- **Thermocouple (TC):** two dissimilar metal conductors joined at a measuring junction. It generates a small voltage (microvolts to tens of millivolts) that depends on the temperature difference between the measuring junction and the reference (cold) junction.
- **Resistance Temperature Detector (RTD):** a metal element (usually platinum) whose electrical resistance increases with temperature in a repeatable, nearly linear way. It is a passive sensor and must be excited with a known current.

**Key Points**

- A thermocouple produces a voltage and requires **cold-junction compensation (CJC)** and **linearization**. It is self-powered, rugged, and covers a very wide range.
- An RTD produces a resistance change and requires **excitation current**, **lead-wire compensation** (2-, 3-, or 4-wire), and **linearization**. It is more accurate and stable over a moderate range.
- Both signals are small, so conditioning includes amplification, filtering (mains-frequency rejection), isolation, and analog-to-digital conversion.
- Conditioned output is delivered as a native sensor input module, a **4–20 mA loop-powered transmitter**, a **HART** transmitter, or a **digital fieldbus** value (for example IO-Link, PROFINET, EtherNet/IP, or Modbus).
- Sensor burnout (open-circuit) detection and diagnostics are an essential part of conditioning.

### Conditioning Signal Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 230" width="800" height="230" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Temperature Signal Conditioning Chain (svg_diagram)</title>
<text x="10" y="22" fill="currentColor" stroke="none" font-size="14" font-weight="bold">Temperature Signal Conditioning Chain (svg_diagram)</text>
<rect x="10" y="70" width="100" height="70" rx="4" />
<text x="60" y="100" text-anchor="middle" fill="currentColor" stroke="none">Sensor</text>
<text x="60" y="116" text-anchor="middle" fill="currentColor" stroke="none">TC or RTD</text>
<line x1="110" y1="105" x2="135" y2="105" marker-end="url(#arr2)" />
<rect x="140" y="70" width="100" height="70" rx="4" />
<text x="190" y="95" text-anchor="middle" fill="currentColor" stroke="none">Excitation</text>
<text x="190" y="111" text-anchor="middle" fill="currentColor" stroke="none">(RTD) or</text>
<text x="190" y="127" text-anchor="middle" fill="currentColor" stroke="none">CJC (TC)</text>
<line x1="240" y1="105" x2="265" y2="105" marker-end="url(#arr2)" />
<rect x="270" y="70" width="100" height="70" rx="4" />
<text x="320" y="95" text-anchor="middle" fill="currentColor" stroke="none">Filter and</text>
<text x="320" y="111" text-anchor="middle" fill="currentColor" stroke="none">Amplifier</text>
<text x="320" y="127" text-anchor="middle" fill="currentColor" stroke="none">(PGA)</text>
<line x1="370" y1="105" x2="395" y2="105" marker-end="url(#arr2)" />
<rect x="400" y="70" width="100" height="70" rx="4" />
<text x="450" y="100" text-anchor="middle" fill="currentColor" stroke="none">ADC</text>
<text x="450" y="116" text-anchor="middle" fill="currentColor" stroke="none">(Sigma-Delta)</text>
<line x1="500" y1="105" x2="525" y2="105" marker-end="url(#arr2)" />
<rect x="530" y="70" width="110" height="70" rx="4" />
<text x="585" y="95" text-anchor="middle" fill="currentColor" stroke="none">Linearization</text>
<text x="585" y="111" text-anchor="middle" fill="currentColor" stroke="none">Scaling and</text>
<text x="585" y="127" text-anchor="middle" fill="currentColor" stroke="none">Diagnostics</text>
<line x1="640" y1="105" x2="665" y2="105" marker-end="url(#arr2)" />
<rect x="670" y="70" width="120" height="70" rx="4" />
<text x="730" y="95" text-anchor="middle" fill="currentColor" stroke="none">Output</text>
<text x="730" y="111" text-anchor="middle" fill="currentColor" stroke="none">4-20 mA / HART /</text>
<text x="730" y="127" text-anchor="middle" fill="currentColor" stroke="none">Fieldbus</text>
<text x="400" y="190" text-anchor="middle" fill="currentColor" stroke="none">Galvanic isolation may be placed before or after the ADC (design dependent)</text>
</svg>

### Thermocouple Fundamentals

#### Seebeck Effect

When two dissimilar conductors A and B form a closed circuit and their two junctions are at different temperatures, a net voltage appears. For a small temperature range, the open-circuit voltage is approximated by:

$$V \approx S_{AB}\,(T_{meas} - T_{ref})$$

where $S_{AB}$ is the Seebeck coefficient of the pair (typically 6 to 70 µV/°C depending on type and temperature) and the true relationship is non-linear over a wide range.

A thermocouple measures a **temperature difference**, not an absolute temperature. The absolute temperature at the measuring junction is only obtained when the reference junction temperature is known.

#### Common Thermocouple Types

Ranges and sensitivities below are typical and approximate. The authoritative values are the reference tables and polynomial coefficients in IEC 60584-1 (and the NIST ITS-90 thermocouple database).

| Type | Positive leg | Negative leg | Approx. useful range | Approx. sensitivity near 25 °C | Notes |
| --- | --- | --- | --- | --- | --- |
| K | Nickel-Chromium | Nickel-Aluminum | -200 to 1250 °C | ~41 µV/°C | General purpose, most common |
| J | Iron | Constantan | -40 to 750 °C | ~52 µV/°C | Iron oxidizes in moist or oxidizing atmospheres |
| T | Copper | Constantan | -200 to 350 °C | ~41 µV/°C | Good at low temperature |
| E | Nickel-Chromium | Constantan | -200 to 900 °C | ~61 µV/°C | Highest output among common types |
| N | Nicrosil | Nisil | -200 to 1300 °C | ~26 µV/°C | Better high-temperature stability than K |
| R | Platinum-13% Rhodium | Platinum | 0 to 1450 °C | ~6 µV/°C | Noble metal, high temperature, low output |
| S | Platinum-10% Rhodium | Platinum | 0 to 1450 °C | ~6 µV/°C | Noble metal, high temperature, low output |
| B | Platinum-30% Rhodium | Platinum-6% Rhodium | 600 to 1700 °C | ~0 µV/°C below ~50 °C | Very small output at low temperature |

Type B is nearly insensitive near ambient, so cold-junction error has little effect on it. This is a characteristic useful in design, though it is not a reason to omit CJC in a general-purpose module.

#### Thermocouple Wire, Extension, and Compensating Cable

- **Thermocouple grade wire** has the same alloy as the sensor and is used for the full run.
- **Extension grade wire** uses the same alloys as the sensor (or very close) at a lower cost, with a more limited error band.
- **Compensating cable** uses different, cheaper alloys that mimic the thermocouple's output over a limited temperature range (typical for noble-metal types R, S, and B).

The cable must match the thermocouple type. Using the wrong cable or reversing polarity introduces errors that conditioning cannot correct. Standard color codes differ between IEC (international) and ANSI/ASTM (North America), so confirm the code used at the installation.

#### Law of Intermediate Metals

A third metal inserted into the circuit (for example a copper terminal block or copper PCB trace) does not alter the output **provided both ends of that third metal are at the same temperature**. This law allows thermocouples to connect to copper terminals and amplifiers. It also explains why the terminal block temperature becomes the effective reference junction.

### Cold-Junction Compensation

#### The Problem

The conditioning module measures the voltage at its terminals, where the thermocouple wires meet copper. That terminal temperature is the **reference (cold) junction** temperature $T_{CJ}$. The module must add the voltage corresponding to $T_{CJ}$ back to the measured voltage to obtain the voltage relative to 0 °C, which is how reference tables are defined.

#### Software (Isothermal Block) Compensation

A precision temperature sensor (thermistor, RTD, or integrated IC) measures the temperature of an **isothermal terminal block** at the module input. The module computes:

$$V_{0^\circ C}(T_{meas}) = V_{measured} + V_{table}(T_{CJ})$$

where $V_{table}(T_{CJ})$ is the thermocouple voltage the same type would produce at $T_{CJ}$ referenced to 0 °C. The sum is then converted to temperature using the inverse polynomial or lookup table.

It is **incorrect** to simply add the cold-junction *temperature* to the temperature computed from the measured voltage, because the voltage-temperature relationship is non-linear. Compensation must be done in the voltage domain.

#### Hardware Compensation

An analog network (for example a bridge containing a temperature-sensitive element) adds a compensating voltage that tracks $T_{CJ}$, either approximating the thermocouple characteristic of one specific type. Hardware CJC is simpler but typically less accurate and is type-specific.

#### Ice-Point Reference

A reference junction held at 0 °C in a stirred ice bath or a thermoelectric reference cell. This is accurate but impractical for most industrial installations. It is used in calibration laboratories.

#### Practical CJC Considerations

- Thermal gradients across the terminal block (caused by neighboring heat sources, drafts, or module power dissipation) produce CJC error. Quality modules use an isothermal block with sensors placed near the terminals, sometimes with sensors at both ends of the block.
- Using the **correct terminal block** and removable connector with the module is important because the CJC sensor is calibrated to that assembly.
- Extending thermocouple wire to a remote junction box and placing the CJC sensor there (or running copper from the box) changes where the reference junction actually sits. Keep the reference at the measured point.

**Example: Cold-Junction Compensation**

A type K thermocouple is connected to an input module. The terminal block temperature is 25 °C. The module measures 16.397 mV at its terminals.

From the standard type K tables (values approximate):

- $V_K(25\,°C) \approx 1.000\ \text{mV}$ (referenced to 0 °C)
- Corrected voltage: $16.397 + 1.000 = 17.397\ \text{mV}$

The standard type K tables give about 17.4 mV near 420 °C, so the junction is near 420 °C. If one instead computed 16.397 mV, whose temperature is approximately 395 °C, and added 25 °C, the result would be about 420 °C only coincidentally close because K is nearly linear in this region. For types with greater curvature, or at lower temperatures, the shortcut yields a noticeably larger error. Always compensate in the voltage domain.

[Inference: the table values above are rounded from memory of type K reference data. Verify against IEC 60584-1 or the NIST ITS-90 tables for any real calculation.]

### Thermocouple Linearization

Thermocouple voltage is a polynomial function of temperature, with coefficients defined by NIST/IEC for each type and temperature subrange:

$$E(T) = \sum_{i=0}^{n} c_i\, T^i$$

Conversion from voltage to temperature uses the **inverse polynomial**:

$$T(E) = \sum_{i=0}^{n} d_i\, E^i$$

Both are defined piecewise across temperature ranges. Embedded firmware stores these coefficient sets (or an equivalent lookup table with interpolation). Some type K and N ranges also include an exponential term in the forward polynomial.

### Thermocouple Junction Types

| Junction | Description | Characteristics |
| --- | --- | --- |
| Grounded | Measuring junction welded to the sheath | Fast response, but susceptible to ground loops and electrical noise from the process |
| Ungrounded (isolated) | Junction insulated from sheath | Slower response, electrically isolated, better noise immunity |
| Exposed | Junction protrudes from sheath | Fastest response, only for non-corrosive, non-pressurized media |

A grounded junction connected to an **input that is also grounded or non-isolated** can create a ground loop that corrupts the measurement. Isolated input channels or ungrounded junctions mitigate this problem.

### Thermocouple Burnout and Fault Detection

Thermocouple circuits have very low source impedance, so detecting an open wire is not automatic. Modules commonly inject a small **bias current** or use a pull-up/pull-down network to force the reading to full scale (upscale burnout) or zero scale (downscale burnout) when the circuit is broken. Many modules allow configuration of upscale or downscale behavior and report an open-circuit diagnostic.

Choose the burnout direction so that a failed sensor drives the process to a safe state. For a heater control loop, a downscale (low reading) failure would ask for more heat and could be unsafe, so upscale burnout is often chosen for such a loop. For a refrigeration or minimum-temperature alarm, the opposite may apply. The correct choice depends on the process.

Bias current can introduce a small offset error across long, high-resistance wire runs. Consult the module datasheet.

### RTD Fundamentals

#### Resistance-Temperature Relationship

Platinum RTDs follow the **Callendar–Van Dusen equation**. For temperatures at or above 0 °C:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right)$$

For temperatures below 0 °C:

$$R(T) = R_0\left[1 + A\,T + B\,T^2 + C\,(T - 100)\,T^3\right]$$

where $R_0$ is the resistance at 0 °C, and the standard IEC 60751 coefficients for industrial platinum RTDs are:

$$A = 3.9083\times10^{-3}\ \text{°C}^{-1},\quad B = -5.775\times10^{-7}\ \text{°C}^{-2},\quad C = -4.183\times10^{-12}\ \text{°C}^{-4}$$

The mean temperature coefficient (alpha) for the standard European curve is $\alpha = 0.00385\ \Omega/\Omega/°C$ (defined between 0 and 100 °C).

#### Common RTD Types

| Element | R₀ | Typical sensitivity (about) | Notes |
| --- | --- | --- | --- |
| Pt100 | 100 Ω | ~0.385 Ω/°C | Most common industrial RTD |
| Pt500 | 500 Ω | ~1.93 Ω/°C | Higher signal, less sensitive to lead resistance |
| Pt1000 | 1000 Ω | ~3.85 Ω/°C | Common in HVAC, building automation |
| Ni120 | 120 Ω | varies | Nickel element, older installations (alpha differs) |
| Cu10 | 10 Ω | varies | Copper element, motor-winding applications |

The **Pt100 table** for the 0.00385 curve gives, at standard values:

| Temperature (°C) | Resistance (Ω), approximate |
| --- | --- |
| -200 | 18.52 |
| 0 | 100.00 |
| 100 | 138.51 |
| 200 | 175.86 |
| 400 | 247.09 |
| 600 | 313.71 |
| 850 | 390.48 |

[Inference: resistance values are rounded from the IEC 60751 reference curve. Verify against the standard for precision work.]

A North American "alpha 0.00392" curve also exists for older Pt100 sensors. Using the wrong curve type produces a measurable error, so confirm the configured RTD type in the input module.

#### Accuracy Classes (IEC 60751)

| Class | Tolerance (°C) | Typical range |
| --- | --- | --- |
| AA (1/3 DIN) | ±(0.1 + 0.0017· | t |
| A | ±(0.15 + 0.002· | t |
| B | ±(0.30 + 0.005· | t |
| C | ±(0.60 + 0.010· | t |

$|t|$ is the absolute value of temperature in °C. Range limits differ between wire-wound and thin-film constructions, so confirm against the current edition of the standard.

#### Element Construction

- **Wire-wound:** platinum wire wound on a ceramic or glass body. Very stable, wider range.
- **Thin-film:** a platinum film deposited on a ceramic substrate. Compact, fast, lower cost, and often more sensitive to vibration and thermal shock.

### RTD Excitation and Self-Heating

An RTD must be driven with a current to produce a measurable voltage. This current dissipates power in the element:

$$P = I^2 R$$

Self-heating raises the element above the process temperature and creates a positive measurement error:

$$\Delta T = \frac{P}{\delta} = \frac{I^2 R_T}{\delta}$$

where $\delta$ is the **dissipation constant** (mW/°C), which depends on construction and the medium (still air versus flowing liquid). Typical excitation currents are 0.1 mA to 1 mA for Pt100. A lower current reduces self-heating but also reduces the output signal.

**Example: Self-Heating Estimate**

A Pt100 element at 100 °C has $R = 138.5\ \Omega$ and is excited with 1 mA. The dissipation constant in still air is assumed to be 5 mW/°C.

$$P = (0.001)^2 \times 138.5 = 1.385\times10^{-4}\ \text{W} = 0.1385\ \text{mW}$$



$$\Delta T = \frac{0.1385\ \text{mW}}{5\ \text{mW/°C}} \approx 0.028\ \text{°C}$$

At 1 mA this error is small, but it grows with the square of current. If the dissipation constant were lower (a small, thermally isolated sensor in still gas), the same current could produce a significantly larger error. [Inference: dissipation constants vary widely. Use the sensor datasheet value.]

### RTD Lead-Wire Configurations

The resistance of the cable connecting the RTD to the instrument adds to the measurement. For a Pt100 sensitivity of about 0.385 Ω/°C, **each ohm of lead resistance appears as roughly 2.6 °C** of error.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>RTD 2-, 3-, and 4-Wire Connections (svg_diagram)</title>
<text x="10" y="22" fill="currentColor" stroke="none" font-size="14" font-weight="bold">RTD 2-, 3-, and 4-Wire Connections (svg_diagram)</text>
<g>
<text x="40" y="52" fill="currentColor" stroke="none" font-weight="bold">2-Wire</text>
<rect x="40" y="70" width="90" height="60" rx="4" />
<text x="85" y="104" text-anchor="middle" fill="currentColor" stroke="none">Instrument</text>
<line x1="130" y1="85" x2="200" y2="85" />
<line x1="130" y1="115" x2="200" y2="115" />
<text x="165" y="78" text-anchor="middle" fill="currentColor" stroke="none">RL</text>
<text x="165" y="132" text-anchor="middle" fill="currentColor" stroke="none">RL</text>
<rect x="200" y="75" width="40" height="50" rx="4" />
<text x="220" y="104" text-anchor="middle" fill="currentColor" stroke="none">RTD</text>
<line x1="200" y1="85" x2="200" y2="75" />
<line x1="200" y1="115" x2="200" y2="125" />
</g>
<g transform="translate(270,0)">
<text x="40" y="52" fill="currentColor" stroke="none" font-weight="bold">3-Wire</text>
<rect x="40" y="70" width="90" height="90" rx="4" />
<text x="85" y="120" text-anchor="middle" fill="currentColor" stroke="none">Instrument</text>
<line x1="130" y1="85" x2="200" y2="85" />
<line x1="130" y1="115" x2="200" y2="115" />
<line x1="130" y1="145" x2="220" y2="145" />
<line x1="220" y1="145" x2="220" y2="125" />
<text x="165" y="78" text-anchor="middle" fill="currentColor" stroke="none">RL1</text>
<text x="165" y="108" text-anchor="middle" fill="currentColor" stroke="none">RL2</text>
<text x="175" y="162" text-anchor="middle" fill="currentColor" stroke="none">RL3 (sense)</text>
<rect x="200" y="75" width="40" height="50" rx="4" />
<text x="220" y="104" text-anchor="middle" fill="currentColor" stroke="none">RTD</text>
</g>
<g transform="translate(540,0)">
<text x="40" y="52" fill="currentColor" stroke="none" font-weight="bold">4-Wire</text>
<rect x="40" y="70" width="90" height="110" rx="4" />
<text x="85" y="130" text-anchor="middle" fill="currentColor" stroke="none">Instrument</text>
<line x1="130" y1="85" x2="200" y2="85" />
<line x1="130" y1="105" x2="200" y2="105" />
<line x1="130" y1="135" x2="200" y2="135" />
<line x1="130" y1="155" x2="200" y2="155" />
<text x="165" y="78" text-anchor="middle" fill="currentColor" stroke="none">I+</text>
<text x="165" y="123" text-anchor="middle" fill="currentColor" stroke="none">V+</text>
<text x="165" y="168" text-anchor="middle" fill="currentColor" stroke="none">I- / V-</text>
<rect x="200" y="85" width="40" height="70" rx="4" />
<text x="220" y="124" text-anchor="middle" fill="currentColor" stroke="none">RTD</text>
</g>
<text x="40" y="240" fill="currentColor" stroke="none">2-wire: lead resistance adds directly to the reading (2·RL error).</text>
<text x="40" y="262" fill="currentColor" stroke="none">3-wire: one extra lead senses RL; assumes all three leads have equal resistance.</text>
<text x="40" y="284" fill="currentColor" stroke="none">4-wire: separate current and voltage pairs; lead resistance has negligible effect.</text>
<text x="40" y="306" fill="currentColor" stroke="none">The 3- and 4-wire drawings are schematic. Actual terminal assignments vary by module.</text>
</svg>

#### 2-Wire

Both leads are in series with the element. The measured resistance is:

$$R_{meas} = R_{RTD} + 2R_L$$

This is suitable only for very short runs, low-accuracy applications, or high-resistance elements such as Pt1000, where lead resistance is proportionally small.

#### 3-Wire

The most common industrial arrangement. A third wire provides a second measurement path so the instrument can estimate and subtract lead resistance. The method assumes the **three lead resistances are equal**, so it fully cancels error only when the cable is matched and at the same temperature. Typical implementations use a bridge circuit or two current sources with a ratiometric measurement.

If the leads are not matched, a residual error remains. For example, a 0.1 Ω difference between leads on a Pt100 appears as about 0.26 °C in some implementations. [Inference: the exact residual depends on the instrument's measurement topology.]

#### 4-Wire (Kelvin)

Two wires carry the excitation current and two separate wires sense the voltage across the element. Because the voltage sense path draws essentially no current, lead resistance does not enter the measurement. This is the most accurate arrangement and is standard in laboratory and high-precision applications.

**Example: Lead Resistance Error**

A Pt100 is connected with 2-wire copper cable. Each conductor is 50 m long with a resistance of 0.1 Ω/m... a figure that is unrealistically high, so use a realistic 0.05 Ω/m (about 1.0 mm² copper at 20 °C is roughly 0.018 Ω/m; 0.05 Ω/m corresponds to a thinner conductor of about 0.35 mm²).

- Round-trip lead resistance: $2 \times 50 \times 0.05 = 5\ \Omega$
- Temperature error: $\frac{5\ \Omega}{0.385\ \Omega/°C} \approx 13\ °C$

This is a large error. With a 3-wire connection and matched leads, the compensation largely removes it. With 4-wire, it is eliminated by the measurement method.

### Measurement Circuits for RTDs

#### Wheatstone Bridge

The RTD forms one arm of a bridge. The bridge output voltage depends on the imbalance caused by resistance change. A 3-wire bridge places a lead in each of two adjacent arms so the lead resistances cancel. Bridges were common in older analog transmitters and are still used in some designs.

#### Constant Current Source with Ratiometric Measurement

Modern designs drive the RTD with a precision current source and measure the resulting voltage. A common technique is to use the same current to excite a **precision reference resistor** $R_{REF}$ and use the voltage across it as the ADC reference. The ADC output code then depends on the **ratio**:

$$\text{Code} \propto \frac{V_{RTD}}{V_{REF}} = \frac{I\,R_{RTD}}{I\,R_{REF}} = \frac{R_{RTD}}{R_{REF}}$$

The excitation current cancels out of the result, so drift in the current source does not affect accuracy. Accuracy is determined by the stability of $R_{REF}$, which should be a low-temperature-coefficient, tight-tolerance resistor.

#### RTD Linearization

Converting resistance to temperature requires inverting the Callendar–Van Dusen equation. For $T \ge 0\,°C$, the quadratic can be solved directly:

$$T = \frac{-A + \sqrt{A^2 - 4B\left(1 - \frac{R_T}{R_0}\right)}}{2B}$$

For temperatures below 0 °C, an iterative method (Newton–Raphson), a polynomial approximation, or a lookup table is typically used because the quartic term prevents a closed-form solution.

**Example: Pt100 Temperature from Resistance**

A Pt100 measures $R_T = 138.51\ \Omega$.

$$\frac{R_T}{R_0} = 1.3851,\quad 1 - 1.3851 = -0.3851$$



$$A^2 = (3.9083\times10^{-3})^2 = 1.5275\times10^{-5}$$



$$-4B(-0.3851)\ \text{with}\ B = -5.775\times10^{-7}: \quad -4(-5.775\times10^{-7})(-0.3851) = -8.896\times10^{-7}$$



$$A^2 + (-8.896\times10^{-7}) = 1.4385\times10^{-5},\quad \sqrt{\cdot} = 3.7928\times10^{-3}$$



$$T = \frac{-3.9083\times10^{-3} + 3.7928\times10^{-3}}{2(-5.775\times10^{-7})} = \frac{-1.155\times10^{-4}}{-1.155\times10^{-6}} \approx 100\ °C$$

The result matches the expected 100 °C for 138.51 Ω.

### Comparison: Thermocouple versus RTD

| Characteristic | Thermocouple | RTD (Pt100) |
| --- | --- | --- |
| Output type | Voltage (µV–mV) | Resistance (Ω) |
| Power requirement | None (self-generated) | Excitation current required |
| Typical range | -200 to 1700 °C (type-dependent) | -200 to 850 °C |
| Accuracy | Typically ±1 to ±2.2 °C or 0.4 to 0.75% of reading (standard grades) | Typically ±0.1 to ±0.6 °C near 0 °C (Class AA to B) |
| Long-term stability | Drift, especially at high temperatures | Excellent |
| Response time | Fast (small junction) | Slower (larger element) |
| Linearity | Non-linear | Nearly linear |
| Cost | Low sensor cost | Higher sensor cost |
| Ruggedness | Very good, vibration tolerant | Fair (film elements are sensitive to shock) |
| Reference junction | Required (CJC) | Not applicable |
| Lead wire | Matched thermocouple/extension cable | Copper (2-, 3-, 4-wire) |
| Noise susceptibility | High (tiny voltage, high impedance wiring faults) | Moderate (higher signal, current-driven) |

### Analog-to-Digital Conversion and Noise Rejection

#### Sigma-Delta ADCs

Most modern temperature input modules use **sigma-delta ($\Sigma\Delta$) ADCs** with high resolution (16 to 24 bits). The built-in digital filter provides adjustable averaging, notch filtering at line frequency (50 or 60 Hz), and programmable gain amplification for the small TC signals.

#### Line-Frequency Rejection

Mains interference at 50/60 Hz is a dominant noise source. Modules offer a configurable filter (for example 50 Hz, 60 Hz, or both) that places a notch at the configured frequency and its harmonics. The trade-off is **update time versus noise rejection**: stronger filtering needs a longer integration time. A filter setting must match the local mains frequency or noise rejection degrades. Many modules also reject 50 and 60 Hz simultaneously at a longer update time.

#### Common-Mode and Normal-Mode Noise

- **Normal-mode (differential) noise:** appears between the two sensor leads. It is reduced by filtering, twisted pairs, and averaging.
- **Common-mode noise:** appears equally on both leads relative to ground. It is reduced by differential inputs, isolation, shielding, and the amplifier's **common-mode rejection ratio (CMRR)**.

Typical CMRR specifications for industrial input modules are in the range of 90 to 120 dB at line frequency. This is vendor-dependent.

#### Resolution and Effective Temperature Resolution

A converter with $N$ bits across a span has a step size of:

$$\text{LSB} = \frac{\text{Span}}{2^N}$$

Effective resolution is lower than nominal because of noise. Manufacturers often quote resolution in temperature units (for example 0.1 °C) at a stated filter setting.

#### Isolation

**Galvanic isolation** between the field input and the controller logic prevents ground loops and protects the system from field-side transients. Isolation can be provided **channel-to-channel** (each input independent), **group-to-group**, or only **field-to-backplane**. Channel-to-channel isolation is preferred when sensors are at different ground potentials, for example grounded thermocouple junctions on separate vessels. Isolation ratings are usually expressed in volts (for example 500 V AC or 1500 V AC) and vary by product.

### Shielding, Grounding, and Wiring Practices

- Use **twisted-pair, shielded cable** for all sensor wiring.
- Ground the shield at **one end only**, typically the instrument end, to avoid ground loops. [Inference: the recommended end can differ with the installation standard or manufacturer instruction. Follow the module's manual.]
- Keep sensor cables **separated from power cables**. Cross power wiring at right angles where unavoidable.
- Do not run thermocouple wire through unrelated junction boxes with dissimilar-metal terminals unless thermocouple-grade terminals are used.
- Avoid splices and connectors made from copper in thermocouple runs. Use **thermocouple connectors** (miniature plug type with matching alloy pins).
- For RTDs, use equal-length, same-gauge conductors and keep the three leads of a 3-wire circuit together in the same cable.
- Protect against **thermal EMFs** from temperature gradients at screw terminals and from dissimilar metal junctions that were not intended.

### Where Conditioning Is Performed

#### Direct Input Module

The sensor connects to a PLC or remote I/O module with native TC and RTD channels. The module performs CJC, excitation, linearization, scaling, and diagnostics, and returns engineering-unit or raw-count data across the backplane or network.

Typical configuration parameters:

| Parameter | Typical options |
| --- | --- |
| Sensor type | TC types J, K, T, E, N, R, S, B; RTD Pt100, Pt1000, Ni120, Cu10 |
| Wire configuration (RTD) | 2-, 3-, or 4-wire |
| Units | °C, °F, K, or raw millivolts/ohms |
| Filter | 50 Hz, 60 Hz, or both; selectable update time |
| Burnout | Upscale, downscale, or none |
| CJC | Internal, fixed value, or external channel |
| Alarm limits | High and low, with deadband |
| Offset/calibration | Per-channel offset or user calibration |

#### Head-Mounted or Rail-Mounted Temperature Transmitter

A small transmitter is mounted in the sensor's connection head (or on a DIN rail) and converts the sensor signal into a **4–20 mA** output (with or without **HART**) or a digital signal. The transmitter:

- Provides sensor-matched conditioning close to the source, which shortens the sensitive wiring run
- Converts to a robust current signal that tolerates long cable runs and noise
- Is configured for sensor type, range, burnout, and damping, often via HART, a vendor tool, or a handheld communicator
- Sends the scaled temperature as a 4–20 mA signal, where 4 mA corresponds to the lower range value (LRV) and 20 mA to the upper range value (URV)

The 4–20 mA current is given by a linear scaling of temperature across the configured range:

$$I = 4 + 16\cdot\frac{T - T_{LRV}}{T_{URV} - T_{LRV}}\ \ \text{mA}$$

**Example: 4–20 mA Scaling**

A Pt100 transmitter is ranged 0 to 200 °C. At $T = 75\ °C$:

$$I = 4 + 16\cdot\frac{75 - 0}{200 - 0} = 4 + 6 = 10\ \text{mA}$$

The receiving analog input scales 10 mA back to:

$$T = 0 + \frac{10 - 4}{16}\times 200 = 75\ °C$$

#### NAMUR NE43 Failure Signaling

NAMUR recommendation NE43 defines signal levels for 4–20 mA transmitters so failures can be distinguished from valid measurements. Typical values are:

| Condition | Current |
| --- | --- |
| Valid measurement range | 3.8 to 20.5 mA |
| Underrange / downscale failure | ≤ 3.6 mA (configurable, often 3.5 mA) |
| Overrange / upscale failure | ≥ 21 mA (configurable, often 21 to 23 mA) |

Receivers should treat currents outside the valid band as a fault, not as a process value. Always confirm the transmitter's configured alarm direction.

#### HART and Digital Variables

A HART-enabled temperature transmitter superimposes a digital FSK signal on the 4–20 mA loop. HART provides the primary variable (PV) in engineering units along with secondary variables, which for temperature transmitters can include the **cold-junction (terminal) temperature**, sensor resistance, sensor millivolts, and device diagnostics. The exact variable mapping is device-specific.

#### Dual-Sensor and Redundant Measurement

Many transmitters accept two sensor inputs. Features may include:

- **Redundancy / sensor backup:** if the primary sensor fails, the transmitter switches to the second sensor and flags the fault.
- **Differential or average measurement:** PV is the difference or the mean of two inputs.
- **Sensor drift alert:** an alarm if the two sensors deviate by more than a configured amount.

#### Digital Fieldbus and IO-Link

Some sensors and I/O modules deliver the conditioned value directly as a digital process variable, for example over **IO-Link** (a point-to-point digital interface), **PROFIBUS PA**, **FOUNDATION Fieldbus**, **PROFINET**, or **EtherNet/IP** devices. The data typically arrives as a scaled integer (for example in tenths of a degree) accompanied by a status or quality byte. Check the device's documentation for the data format and scaling factor.

### Example: Modbus Register Scaling for a Temperature Module

Suppose a remote I/O module reports a Type K channel via a Modbus holding register as a signed 16-bit integer representing tenths of °C. The master reads input register 30001 (Modbus address 0).

A Modbus TCP read of one register (function code `0x03` for holding registers or `0x04` for input registers):

```plaintext
00 01 00 00 00 06 01 04 00 00 00 01
```

Assume the response register value is `0x0344`, which is 836 decimal.

$$T = \frac{836}{10} = 83.6\ °C$$

For a signed value, interpret it as a two's-complement 16-bit integer. For example, `0xFF9C` is -100, so the temperature would be -10.0 °C.

```plaintext
// Structured Text sketch: convert raw register to temperature
VAR
    rawReg   : INT;       // signed 16-bit from Modbus
    TempC    : REAL;
    SensorOK : BOOL;
END_VAR

// Typical sentinel values for open sensor vary by device;
// consult the device manual.
IF rawReg = 32767 OR rawReg = -32768 THEN
    SensorOK := FALSE;
ELSE
    SensorOK := TRUE;
    TempC := INT_TO_REAL(rawReg) / 10.0;
END_IF;
```

[Unverified: The sentinel values shown for an open sensor are common in some devices but are not standardized. Always confirm against the specific device's documentation.]

### Calibration and Accuracy

#### Error Sources

| Source | Applies to | Mitigation |
| --- | --- | --- |
| CJC sensor error and block gradients | TC | Quality terminal block, avoid drafts and heat sources |
| Wire mismatch, wrong cable type | TC | Use matching extension or compensating cable |
| Inhomogeneity of thermocouple wire | TC | Avoid steep gradients along the wire, replace aged sensors |
| Lead resistance | RTD | Use 3- or 4-wire connection |
| Self-heating | RTD | Reduce excitation, use correct immersion |
| Reference resistor drift | RTD | Low-TC, stable resistor |
| Sensor tolerance | Both | Select the proper class or calibrate to the sensor |
| Ground loops and noise | Both | Isolation, shielding, filtering |
| Immersion and thermal conduction (stem effect) | Both | Adequate immersion depth, thermowell design |
| ADC offset and gain error | Both | Module calibration, auto-zero, periodic recalibration |

A total error budget is often estimated using the **root-sum-square** of independent error contributions:

$$\varepsilon_{total} = \sqrt{\sum_{i}\varepsilon_i^2}$$

**Example: Error Budget**

A Pt100 Class A sensor at 100 °C has a tolerance of ±(0.15 + 0.002·100) = ±0.35 °C. The input module specifies ±0.15 °C, lead-resistance residual is ±0.05 °C, and self-heating is 0.03 °C.

$$\varepsilon_{total} = \sqrt{0.35^2 + 0.15^2 + 0.05^2 + 0.03^2} = \sqrt{0.1225 + 0.0225 + 0.0025 + 0.0009} = \sqrt{0.1484} \approx 0.385\ °C$$

The sensor tolerance dominates. Sensor-transmitter matching (entering Callendar–Van Dusen coefficients for a calibrated sensor) can reduce this contribution significantly.

#### Calibration Methods

- **Loop calibration:** inject a simulated sensor signal at the transmitter or module input (a decade box for RTD, a precision millivolt source plus CJC simulation for TC) and verify the output.
- **Sensor calibration:** compare the sensor with a reference thermometer in a dry-block calibrator, a stirred liquid bath, or a fixed-point cell.
- **Sensor-transmitter matching:** program the sensor's measured Callendar–Van Dusen coefficients into the transmitter to correct individual sensor deviation.
- **Ice-point check:** a quick verification of an RTD (should read near 100.00 Ω for Pt100 at 0 °C) or a TC.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Reading pinned at full scale | Open thermocouple with upscale burnout, broken RTD element | Check sensor continuity and terminations |
| Reading pinned at zero or negative scale | Downscale burnout, shorted sensor, reversed polarity (TC) | Check wiring, polarity, and short circuits |
| Reading offset by room temperature | CJC wrong, bad terminal block, wrong TC type | Verify module configuration and CJC sensor |
| Reading is off by a constant for RTD | Lead resistance, wrong wire configuration setting | Verify 2/3/4-wire setting and lead matching |
| Reading drifts slowly | Sensor aging, moisture ingress, reference drift | Inspect sensor, test insulation resistance |
| Reading noisy or jumping | Mains interference, poor shielding, ground loop | Check filter setting, shield grounding, isolation |
| Reading wrong by a large factor | Wrong sensor type selected (for example K instead of J) | Confirm type matches the installed sensor |
| Reading rises when it should fall (TC) | Reversed leads | Correct polarity per color code |
| Intermittent fault | Loose terminal, damaged cable, connector corrosion | Inspect and re-terminate |
| Thermocouple reads low in a long run | Gradient across cable of mismatched alloys | Replace with correct extension grade cable |

Useful field checks:

- **TC:** measure millivolts at the terminals with a sensitive meter. Compare against the table for the expected temperature after allowing for the reference junction.
- **RTD:** disconnect the sensor and measure its resistance with a meter. Compare against the Pt100 table. A 4-wire meter reading avoids lead error.
- **Insulation resistance:** especially for mineral-insulated sensors in humid environments, test insulation between the element and sheath.
- **Response check:** move the sensor to a known temperature (ice water or a dry-block) and watch the time response.

### Selection Flow

```mermaid
flowchart TD
    A[Define measurement] --> B{Temperature range?}
    B -->|Above about 600 C| C[Thermocouple: type K, N, R, S, or B]
    B -->|Below about 600 C| D{Need high accuracy or stability?}
    D -->|Yes| E[RTD Pt100 or Pt1000]
    D -->|No, rugged or fast response| F[Thermocouple: type K, J, T, or E]
    E --> G{Cable run length and accuracy?}
    G -->|Long run, high accuracy| H[4-wire or 3-wire with head transmitter]
    G -->|Short run| I[3-wire direct to input module]
    C --> J{Grounded junction?}
    F --> J
    J -->|Yes| K[Use isolated channel input]
    J -->|No| L[Standard isolated input acceptable]
    H --> M{Signal path to controller}
    I --> M
    K --> M
    L --> M
    M -->|Long distance or noisy plant| N[Head transmitter 4-20 mA with HART]
    M -->|Short distance, native module| O[Direct TC or RTD input module]
    M -->|Digital architecture| P[IO-Link or fieldbus sensor]
```

### Best Practices

- Select the sensor by range, accuracy, response time, and environment first, then select conditioning to match.
- Configure the input module for the exact sensor type, curve, wire count, units, filter frequency, and burnout direction. A mismatch is a common cause of commissioning errors.
- Use **head-mounted transmitters** for long cable runs or electrically noisy environments to convert the weak sensor signal to a robust 4–20 mA loop.
- Maintain the thermocouple alloy throughout the circuit, from sensor to input terminals, using matching extension cable and connectors.
- Prefer 3-wire or 4-wire RTDs for any run longer than a few meters. Use 4-wire where accuracy is critical.
- Keep the terminal block at a stable temperature and shielded from drafts and heat sources.
- Match the filter setting to the mains frequency (50 or 60 Hz).
- Use isolated channels with grounded-junction thermocouples or multiple sensors at different ground potentials.
- Choose the **burnout direction** with the process safety consequence in mind, and monitor the transmitter's diagnostic status in the control system.
- Document sensor type, wiring configuration, range, and alarm settings in the loop sheet and instrument database.
- Calibrate periodically and after sensor replacement. Consider sensor-transmitter matching for critical measurements.
- Temperature measurements used in safety instrumented functions should use devices certified for that purpose (for example IEC 61508 / IEC 61511 rated transmitters).

**Conclusion**

Thermocouple and RTD signal conditioning transforms very small, non-linear sensor outputs into reliable temperature values. Thermocouples need cold-junction compensation, polynomial linearization, and careful handling of alloy continuity and burnout. RTDs need a stable excitation current, lead-wire compensation through 3- or 4-wire techniques, and Callendar–Van Dusen linearization. In both cases, sigma-delta conversion, mains-frequency filtering, isolation, shielding, and diagnostics determine the real-world accuracy. Conditioning can be performed in a native input module, a head-mounted transmitter delivering 4–20 mA with HART, or a digital sensor with a fieldbus interface, and the right architecture depends on distance, noise, accuracy, and system integration needs.

**Related Topics**

- Thermocouple reference tables and IEC 60584 / NIST ITS-90 polynomials
- IEC 60751 Platinum RTD standard and Callendar–Van Dusen coefficients
- 4–20 mA current loop fundamentals and loop power budgets
- HART protocol device variables, commands, and burnout configuration
- NAMUR NE43 and NE107 diagnostics
- Thermowell design, immersion depth, and response-time calculations
- Thermistor and semiconductor temperature sensors
- Sigma-delta ADC architecture and digital filtering
- Grounding, shielding, and EMC practices for analog signals
- IO-Link and PROFINET temperature devices
- Sensor-transmitter matching and calibration procedures
- Safety Instrumented Systems (SIS) temperature measurement