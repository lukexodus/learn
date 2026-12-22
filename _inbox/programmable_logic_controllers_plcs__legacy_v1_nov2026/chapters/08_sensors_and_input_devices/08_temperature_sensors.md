## Temperature Sensors


### Introduction

A **temperature sensor** converts thermal energy into an electrical quantity (resistance, voltage, current, or a digital word) that a PLC can read. Temperature is among the most frequently measured process variables in industry. It appears in furnaces, ovens, extruders, injection molding, heat treatment, HVAC, refrigeration, boilers, food and beverage pasteurization, chemical reactors, and motor and bearing protection.

The principal sensor families in PLC-based systems are:

- **Thermocouples (TC)**: two dissimilar metals joined at a junction generate a small voltage that depends on the temperature difference between the junction and a reference.
- **Resistance temperature detectors (RTD)**: a metal element (usually platinum) whose resistance rises predictably with temperature.
- **Thermistors (NTC and PTC)**: ceramic or polymer semiconductors with a large, nonlinear resistance change.
- **Integrated-circuit (IC) and semiconductor sensors**: silicon devices with analog or digital outputs.
- **Infrared (IR) pyrometers and thermal cameras**: non-contact measurement from emitted radiation.
- **Bimetal, filled-system, and mechanical thermostats and switches**: contact-based switching at a set temperature.
- **Temperature transmitters**: signal conditioners that convert a sensor signal to 4–20 mA, HART, IO-Link, or a fieldbus.

**Key Points**

- Choose the sensor by **temperature range, accuracy, response time, environment, and cost**. Thermocouples cover the widest range, RTDs give the best accuracy and stability in the moderate range, and thermistors give high sensitivity over a narrow range.
- Thermocouples need **cold-junction compensation** and the correct **extension (compensating) cable**. RTDs need **lead-wire compensation** (2-, 3-, or 4-wire).
- Measurement error often comes from **installation** (immersion depth, heat conduction along the stem, poor thermal contact, thermowell lag) more than from the sensor itself.
- Analog input modules must be configured for the sensor type, range, and linearization, or the PLC reads wrong values.
- Specifications, ranges, and tolerances quoted here are typical. Behavior varies by manufacturer and model, so consult the datasheet and the applicable standard (for example, IEC 60584 for thermocouples and IEC 60751 for platinum RTDs).

---

### Comparison of Sensor Types

| Criterion | Thermocouple | RTD (Pt100/Pt1000) | Thermistor (NTC) | IC sensor | IR pyrometer |
| --- | --- | --- | --- | --- | --- |
| Typical range | About −200 to 1800 °C (type dependent) | About −200 to 850 °C | About −50 to 150 °C (some to 300 °C) | About −55 to 150 °C | About −50 to 3000 °C (model dependent) |
| Accuracy | Moderate (about ±0.5 to ±2.5 °C typical class tolerance) | High (about ±0.1 to ±0.5 °C near 0 °C, class dependent) | High within a narrow calibrated span | Moderate (±0.5 to ±2 °C) | Moderate, depends on emissivity |
| Linearity | Nonlinear | Nearly linear | Strongly nonlinear | Linear | Nonlinear (T⁴ relation) |
| Output | mV (microvolts per °C) | Ω | Ω | V, mA, or digital | mA, V, or digital |
| Response | Fast (small junction) | Slower (larger element) | Fast | Moderate | Very fast |
| Stability | Drifts with aging and contamination | Excellent | Good | Good | Depends on optics cleanliness |
| Self-heating | None | Yes (keep current low) | Yes (significant) | Small | None |
| Cost | Low | Moderate | Low | Low | Moderate to high |
| Power needed | None | Excitation current | Excitation | Supply | Supply |
| Typical use | Furnaces, kilns, exhaust, extruders | Process, HVAC, food, pharma | Motor windings, battery, appliances | On-board electronics | Moving, hot, or inaccessible targets |

---

### Thermocouples

#### Seebeck Effect

When two dissimilar conductors A and B are joined at two junctions held at different temperatures, a voltage appears in the loop. For a small temperature span, the voltage is approximately:

$$V \approx S_{AB}\,(T_{hot} - T_{ref})$$

where $S_{AB}$ is the Seebeck coefficient for the pair (typically 6 to 70 µV/°C, depending on type and temperature). The relationship is **nonlinear** over wide ranges, so standard reference tables or polynomials (from IEC 60584 or NIST ITS-90) convert voltage to temperature.

**Key principle:** a thermocouple measures the **difference** between the measuring (hot) junction and the reference (cold) junction, not an absolute temperature. The PLC or transmitter must therefore know the cold-junction temperature.

#### Common Thermocouple Types

| Type | Materials (+ / −) | Typical range | Approx. sensitivity | Notes |
| --- | --- | --- | --- | --- |
| **K** | Chromel / Alumel | −200 to 1260 °C | ~41 µV/°C | Most common general-purpose type. Alumel is magnetic, and drift occurs in some atmospheres |
| **J** | Iron / Constantan | −40 to 750 °C | ~52 µV/°C | Common in older plastics equipment. The iron leg rusts, so it suits reducing or dry atmospheres |
| **T** | Copper / Constantan | −200 to 350 °C | ~43 µV/°C | Good at low temperatures and moisture tolerant |
| **E** | Chromel / Constantan | −200 to 900 °C | ~68 µV/°C | Highest sensitivity of the common types |
| **N** | Nicrosil / Nisil | −200 to 1300 °C | ~39 µV/°C | Better stability than K at high temperature |
| **R** | Pt-13%Rh / Pt | 0 to 1600 °C | ~10 µV/°C | Noble metal, high temperature, low output, costly |
| **S** | Pt-10%Rh / Pt | 0 to 1600 °C | ~10 µV/°C | Noble metal, laboratory and industrial reference use |
| **B** | Pt-30%Rh / Pt-6%Rh | 600 to 1700 °C | ~10 µV/°C | Highest temperature, very low output below about 600 °C |

Ranges and sensitivities are approximate and vary with the standard and the wire size. Always confirm against the datasheet.

#### Junction Styles

| Style | Description | Characteristics |
| --- | --- | --- |
| **Grounded** | Junction welded to the sheath | Fast response, but susceptible to ground loops and noise |
| **Ungrounded (isolated)** | Junction insulated from the sheath | Slower, electrically isolated, preferred with grounded input modules |
| **Exposed** | Junction protrudes from the sheath | Fastest response, no protection, for clean gas streams |

#### Cold-Junction Compensation (CJC)

The voltage measured at the PLC input terminals reflects the temperature difference between the hot junction and the **terminal block** (the effective cold junction). To obtain the hot-junction temperature, the module measures the terminal temperature (with a thermistor or IC sensor in the terminal block) and adds the equivalent voltage:

$$V_{hot\text{-}vs\text{-}0^\circ C} = V_{measured} + V(T_{cold})$$

The temperature is then found from the thermocouple table using the corrected voltage, because the table is referenced to 0 °C.

**Example: Cold-junction compensation (type K)**

- Measured loop voltage at the terminals: 8.10 mV.
- Terminal block temperature: 25 °C, with a type K voltage at 25 °C of approximately 1.00 mV.
- Compensated voltage: $8.10 + 1.00 = 9.10\ \text{mV}$.
- Type K table: 9.10 mV corresponds to approximately 224 °C.

**Output:** the process temperature is about 224 °C. Without compensation, a direct lookup of 8.10 mV would give about 199 °C, an error of roughly 25 °C. Compensation must be applied by voltage addition, not by adding the cold-junction temperature to the result, because the voltage-temperature curve is not linear. (For this example, the error from a simple temperature addition is small, but it grows at high temperatures and for types with low sensitivity. The lookup values are approximate, so use the standard tables or the module's built-in linearization.)

#### Extension and Compensating Cables

Thermocouple signals must travel through the same alloy (**extension cable**) or an alloy with matching thermoelectric properties over a limited range (**compensating cable**) all the way to the cold junction. Using ordinary copper wire introduces extra junctions, each of which generates its own voltage.

- Use extension wire for the **same type** as the thermocouple (for example, type K extension wire for a type K sensor).
- Observe **polarity**: the cable color code differs between standards (ANSI, IEC, and others), and a reversed connection produces wrong, often decreasing readings.
- Keep connectors and terminal blocks made of the thermocouple alloy, or use mini-connectors of the correct type.

| Standard | Type K positive | Type K negative | Jacket (typical) |
| --- | --- | --- | --- |
| ANSI (US) | Yellow | Red | Yellow |
| IEC 60584 | Green | White | Green |

The red conductor in ANSI color codes is **always** the negative conductor. Verify the code used on the installation.

#### Thermocouple Failure Modes

- **Open circuit** (burnout): the module reads full-scale high or low depending on its **burnout detection** setting (upscale, downscale, or hold).
- **Drift**: from oxidation, contamination, grain growth, or metallurgical change. The calibration shifts over time.
- **Short at the wire**: damaged insulation produces an unintended junction, so the reading reflects a lower temperature at the short, not at the tip.
- **Noise pickup**: microvolt-level signals are vulnerable to interference, so shielding and twisted pair are essential.

---

### Resistance Temperature Detectors (RTDs)

#### Principle

A metal's resistance increases with temperature. Platinum is preferred for its stability, linearity, and repeatability. The **Callendar–Van Dusen** equation describes the resistance of a platinum RTD for $T \ge 0\ ^\circ\text{C}$:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right)$$

with the IEC 60751 coefficients $A = 3.9083 \times 10^{-3}\ ^\circ\text{C}^{-1}$ and $B = -5.775 \times 10^{-7}\ ^\circ\text{C}^{-2}$, where $R_0$ is the resistance at 0 °C. For $T < 0\ ^\circ\text{C}$, an additional cubic term applies.

**Example: Pt100 resistance at 100 °C**

$$R(100) = 100\left(1 + 3.9083\times10^{-3}\times100 - 5.775\times10^{-7}\times100^2\right)$$



$$R(100) = 100\left(1 + 0.39083 - 0.005775\right) = 138.51\ \Omega$$

**Output:** a Pt100 reads 138.51 Ω at 100 °C, matching the standard table.

The **temperature coefficient of resistance (alpha)** of standard industrial platinum RTDs is about 0.00385 Ω/Ω/°C. For a Pt100, the average sensitivity between 0 and 100 °C is about 0.385 Ω/°C.

#### RTD Types and Element Construction

| Type | Description | Notes |
| --- | --- | --- |
| **Pt100** | 100 Ω at 0 °C | Industry standard |
| **Pt1000** | 1000 Ω at 0 °C | Ten times the sensitivity, lower relative lead-wire error, common in HVAC and building automation |
| **Pt500** | 500 Ω at 0 °C | Less common |
| **Ni100 and Ni1000** | Nickel elements | Higher sensitivity, narrower range, common in HVAC |
| **Cu10** | Copper element | Used in some motor-winding applications |
| **Thin-film** | Platinum film on ceramic | Compact, fast, lower cost, good for general use |
| **Wire-wound** | Platinum wire on a carrier | Wider range, best stability, more costly |

**Accuracy classes (IEC 60751, tolerance in °C, with $t$ the temperature in °C):**

| Class | Tolerance | At 0 °C |
| --- | --- | --- |
| AA (1/3 DIN) | $\pm(0.1 + 0.0017\,|t|)$ | ±0.10 °C |
| A | $\pm(0.15 + 0.002\,|t|)$ | ±0.15 °C |
| B | $\pm(0.30 + 0.005\,|t|)$ | ±0.30 °C |
| C | $\pm(0.6 + 0.01\,|t|)$ | ±0.60 °C |

#### Lead-Wire Compensation: 2-, 3-, and 4-Wire Connections

The lead wires add their own resistance in series with the element. For a Pt100 with 0.385 Ω/°C sensitivity, even a small lead resistance produces a significant error.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">RTD 2-, 3-, and 4-Wire Connections (svg_diagram)</text>
<text x="20" y="62" font-weight="bold" fill="currentColor">2-wire</text>
<rect x="320" y="70" width="60" height="30" rx="4" fill="none" stroke="#888" stroke-width="2" />
<text x="350" y="90" text-anchor="middle" fill="currentColor">RTD</text>
<line x1="120" y1="78" x2="320" y2="78" stroke="#888" stroke-width="2" />
<line x1="120" y1="94" x2="320" y2="94" stroke="#888" stroke-width="2" />
<text x="130" y="70" fill="currentColor">Lead + element</text>
<text x="420" y="90" fill="currentColor">Lead resistance adds directly to the reading</text>
<text x="20" y="152" font-weight="bold" fill="currentColor">3-wire</text>
<rect x="320" y="150" width="60" height="30" rx="4" fill="none" stroke="#888" stroke-width="2" />
<text x="350" y="170" text-anchor="middle" fill="currentColor">RTD</text>
<line x1="120" y1="154" x2="320" y2="154" stroke="#888" stroke-width="2" />
<line x1="120" y1="166" x2="320" y2="166" stroke="#888" stroke-width="2" />
<line x1="120" y1="178" x2="320" y2="178" stroke="#888" stroke-width="2" />
<text x="420" y="170" fill="currentColor">Extra lead senses lead resistance (assumes equal leads)</text>
<text x="20" y="242" font-weight="bold" fill="currentColor">4-wire</text>
<rect x="320" y="238" width="60" height="30" rx="4" fill="none" stroke="#888" stroke-width="2" />
<text x="350" y="258" text-anchor="middle" fill="currentColor">RTD</text>
<line x1="120" y1="240" x2="320" y2="240" stroke="#888" stroke-width="2" />
<line x1="120" y1="248" x2="320" y2="248" stroke="#888" stroke-width="2" />
<line x1="120" y1="258" x2="320" y2="258" stroke="#888" stroke-width="2" />
<line x1="120" y1="266" x2="320" y2="266" stroke="#888" stroke-width="2" />
<text x="420" y="256" fill="currentColor">Separate current and voltage leads cancel lead resistance</text>
<text x="380" y="310" text-anchor="middle" fill="currentColor">Use 3-wire for most industrial work, 4-wire for precision or long leads</text>
</svg>

| Connection | Lead-wire error | Typical use |
| --- | --- | --- |
| **2-wire** | Lead resistance adds fully to the element resistance | Short runs, Pt1000 sensors, low-accuracy needs |
| **3-wire** | Cancels lead resistance if the leads have equal resistance (bridge or measurement-based compensation) | Industrial standard |
| **4-wire** | Cancels lead resistance completely, independent of lead matching | High-accuracy, laboratory, and long-lead applications |

**Example: Error from lead resistance in a 2-wire Pt100**

Each lead has 1.5 Ω of resistance, so the loop adds 3.0 Ω.

$$\Delta T = \frac{3.0\ \Omega}{0.385\ \Omega/^\circ\text{C}} \approx 7.8\ ^\circ\text{C}$$

**Output:** the reading is about 7.8 °C too high. With a Pt1000 (3.85 Ω/°C), the same 3.0 Ω gives only about 0.78 °C of error, which is why Pt1000 is common with 2-wire connections over longer runs.

#### Self-Heating

The excitation current dissipates power in the element and warms it above the surrounding temperature. The self-heating error is:

$$\Delta T_{sh} = \frac{I^2 R}{\delta}$$

where $\delta$ is the **dissipation constant** (mW/°C, from the datasheet, which depends strongly on the medium: it is lower in still air than in flowing liquid). Typical RTD excitation currents are 0.1 to 1 mA.

**Example:** a Pt100 at 100 °C ($R = 138.5\ \Omega$) with 1 mA excitation in still air, $\delta = 5\ \text{mW/}^\circ\text{C}$:

$$P = (0.001)^2 \times 138.5 = 138.5\ \mu\text{W} = 0.1385\ \text{mW}$$



$$\Delta T_{sh} = \frac{0.1385}{5} \approx 0.028\ ^\circ\text{C}$$

**Output:** self-heating adds about 0.03 °C, which is small at this current, though it grows with the square of the current and with a lower dissipation constant.

---

### Thermistors

A thermistor is a semiconductor resistor with a large, nonlinear temperature response.

| Type | Behavior | Typical use |
| --- | --- | --- |
| **NTC (negative temperature coefficient)** | Resistance falls as temperature rises | Temperature measurement, inrush limiting, compensation |
| **PTC (positive temperature coefficient)** | Resistance rises sharply above a switching temperature | Motor-winding protection, overcurrent protection, self-regulating heaters |

For an NTC thermistor, the **Beta equation** gives a two-point approximation:

$$R(T) = R_{0}\,\exp\!\left[B\left(\frac{1}{T} - \frac{1}{T_{0}}\right)\right]$$

where $T$ and $T_0$ are absolute temperatures in kelvin, $R_0$ is the resistance at the reference temperature $T_0$ (commonly 25 °C = 298.15 K), and $B$ is the material constant (typically 3000 to 4500 K).

For better accuracy over a wide range, the **Steinhart–Hart** equation is used:

$$\frac{1}{T} = a + b\ln R + c\,(\ln R)^3$$

The coefficients $a$, $b$, and $c$ are specific to each thermistor and come from the manufacturer or from calibration at three points.

**Example: NTC 10 kΩ with B = 3950 K, resistance at 50 °C**

- $T_0 = 298.15\ \text{K}$, $T = 323.15\ \text{K}$.

$$R(50) = 10\,000\,\exp\!\left[3950\left(\frac{1}{323.15} - \frac{1}{298.15}\right)\right]$$



$$\frac{1}{323.15} - \frac{1}{298.15} = 0.0030945 - 0.0033540 = -0.0002595$$



$$R(50) = 10\,000\,\exp(-1.0250) \approx 3\,588\ \Omega$$

**Output:** the thermistor reads about 3.59 kΩ at 50 °C, and the datasheet value for this type is close to this figure, since the Beta model is only an approximation.

#### PTC Thermistors for Motor Protection

PTC sensors (often called **PTC thermistor sensors** or **thermistor protection**) are embedded in motor windings. Their resistance stays low (tens to a few hundred ohms) below the **nominal response temperature (NAT)** and rises by orders of magnitude within a narrow band above it. A thermistor relay or PLC input detects the jump and trips the motor. These devices are binary protection sensors, not measurement sensors.

#### Thermistor Considerations

- Thermistors have high sensitivity and fast response, but their **nonlinearity** and **limited range** require linearization in the PLC or a dedicated input module.
- **Self-heating** is significant because of the high resistance and tiny thermal mass, so keep measurement current low.
- Interchangeability is lower than for RTDs unless matched or tightly toleranced parts are used.

---

### Semiconductor and IC Temperature Sensors

| Type | Output | Notes |
| --- | --- | --- |
| **Analog IC (voltage or current)** | Proportional to absolute temperature, for example 10 mV/°C, or 1 µA/K | Simple, linear, limited range (about −55 to 150 °C) |
| **Digital IC (I²C, SPI, 1-Wire)** | Digital word | Needs a microcontroller or gateway, so it is uncommon directly on PLC inputs |
| **Silicon (KTY-type) sensors** | Resistance rising with temperature, nearly linear, positive coefficient | Common as motor winding and drive heat-sink sensors read by drives |

These sensors usually appear inside drives, power supplies, and instruments. A PLC typically reads them indirectly through a drive parameter or a transmitter.

---

### Non-Contact (Infrared) Temperature Measurement

An infrared sensor measures the thermal radiation emitted by a surface. The total radiated power per unit area follows the **Stefan–Boltzmann law**:

$$M = \varepsilon\,\sigma\,T^{4}$$

where $\varepsilon$ is the surface **emissivity** (0 to 1), $\sigma = 5.67\times10^{-8}\ \text{W/m}^2\text{K}^4$, and $T$ is the absolute temperature in kelvin.

#### Emissivity

Emissivity describes how efficiently a surface emits radiation compared with an ideal blackbody. It is the largest source of error in IR measurement:

| Surface (typical) | Approximate emissivity |
| --- | --- |
| Matte black paint, oxidized steel | 0.85 to 0.95 |
| Most organic materials, paper, rubber, water | 0.90 to 0.97 |
| Glass, ceramics | 0.85 to 0.95 (wavelength dependent) |
| Polished aluminum | 0.05 to 0.10 |
| Polished stainless steel | 0.10 to 0.30 |
| Polished copper or brass | 0.02 to 0.10 |

Values vary with temperature, surface finish, oxidation, and wavelength. Highly reflective metals are difficult to measure accurately, so consider painting or taping a spot with a known emissivity, or use a two-color (ratio) pyrometer.

#### Optical Resolution and Field of View

The **distance-to-spot ratio (D:S)** describes how large an area the sensor averages at a given distance. A sensor with D:S = 20:1 measures a 50 mm spot at 1 m. The target must **fill the spot** completely, or the reading averages in the background.

$$\text{Spot diameter} = \frac{\text{Distance}}{D\!:\!S}$$

#### IR Sensor Types

| Type | Description | Typical use |
| --- | --- | --- |
| **Single-color (total radiation or band) pyrometer** | Measures one wavelength band, depends on emissivity | Surfaces with known emissivity |
| **Two-color (ratio) pyrometer** | Compares two wavelengths, partly independent of emissivity, dust, and partial obscuration | Hot metals, furnaces, smoky environments |
| **Fixed-mount IR sensor with 4–20 mA or IO-Link output** | Industrial PLC-friendly output | Moving webs, rollers, glass, plastics |
| **Thermal imaging camera** | 2D temperature map | Inspection, hot-spot monitoring, quality control |

Practical points: keep the lens clean, avoid steam, dust, and gas that absorb in the sensor's band, mind ambient-temperature effects on the sensor head, and use air-purge and cooling housings in hot or dirty settings.

---

### Mechanical and Switching Temperature Devices

| Device | Principle | Typical use |
| --- | --- | --- |
| **Bimetal thermostat** | Two bonded metals with different expansion bend with temperature and snap a contact | Simple on/off control, thermal protection, motor protectors |
| **Capillary (filled-system) thermostat** | Liquid or gas in a bulb and capillary expands, moving a diaphragm and a microswitch | Ovens, boilers, refrigeration |
| **Bimetal dial thermometer** | Helical bimetal drives a pointer | Local indication |
| **Thermal fuse (one-shot)** | Link melts at a set temperature and opens the circuit | Final protection against overheating |
| **Resettable thermal cut-out** | Snap disc, manual or automatic reset | Heater and motor protection |
| **Temperature switch with electronic output** | Sensor plus comparator, PNP/NPN output, adjustable setpoint | Cooling water and oil monitoring, frequently with IO-Link |

Mechanical devices have limited accuracy and hysteresis, and they are common for protection rather than precise measurement.

---

### Temperature Transmitters and Signal Conditioning

A **temperature transmitter** is mounted in the sensor head or on a DIN rail. It amplifies, linearizes, and isolates the signal, and sends a standard output to the PLC.

| Feature | Description |
| --- | --- |
| **Input types** | TC (many types), RTD (2-, 3-, 4-wire), resistance, mV |
| **Output** | 4–20 mA (2-wire loop-powered), HART, PROFIBUS PA, Foundation Fieldbus, IO-Link, Modbus |
| **Linearization** | Built-in tables for the selected sensor type |
| **Cold-junction compensation** | Internal CJC sensor in the head or the DIN-rail terminals |
| **Galvanic isolation** | Breaks ground loops and protects the input |
| **Burnout and sensor diagnostics** | Drives the output to a defined fault value (for example, 3.6 mA or 21 mA, following NAMUR NE43 where supported) on sensor failure |
| **Sensor matching** | Callendar–Van Dusen coefficients can be loaded to match a specific RTD |

**Benefits of head-mounted transmitters:**

- The weak sensor signal is converted to a robust 4–20 mA signal close to the source, which gives better noise immunity and allows long cable runs with ordinary copper wire.
- No thermocouple extension wire is needed between the head and the PLC.
- The signal is linear in temperature, so the PLC scaling is simple.

#### Scaling a 4–20 mA Transmitter

For a transmitter ranged from $T_{min}$ (4 mA) to $T_{max}$ (20 mA), the temperature at current $I$ is:

$$T = T_{min} + \frac{I - 4}{16}\,(T_{max} - T_{min})$$

**Example:** a transmitter is ranged 0 to 400 °C, and the PLC measures 12.8 mA:

$$T = 0 + \frac{12.8 - 4}{16}\times 400 = 0.55 \times 400 = 220\ ^\circ\text{C}$$

**Output:** the measured temperature is 220 °C.

For an analog input module that returns an integer count between $N_{min}$ and $N_{max}$ for 4–20 mA:

$$T = T_{min} + \frac{N - N_{min}}{N_{max} - N_{min}}\,(T_{max} - T_{min})$$

The count range depends on the module (for example, 0 to 27648 on many Siemens modules, or 6400 to 32000 on some Rockwell configurations), so use the module datasheet.

---

### PLC Input Modules for Temperature

| Module type | Notes |
| --- | --- |
| **Dedicated TC input module** | Handles multiple TC types, built-in CJC and linearization, configurable for burnout detection and filtering |
| **Dedicated RTD input module** | Supports Pt100, Pt1000, Ni types in 2-, 3-, or 4-wire, with a fixed excitation current |
| **Universal analog module** | Configurable per channel for mV, TC, RTD, or mA |
| **Standard 4–20 mA module with transmitters** | Most flexible and noise-resistant, requires one transmitter per point |
| **Remote or distributed I/O** | Places the module close to the sensors to shorten leads |

#### Configuration Parameters (typical)

| Parameter | Purpose |
| --- | --- |
| Sensor type | TC type (J, K, T, E, N, R, S, B) or RTD type (Pt100, Pt1000, Ni100) |
| Wiring | 2-, 3-, or 4-wire for RTD |
| Units and scale | °C, °F, or K, with the resolution (for example, 0.1 °C per count) |
| CJC source | Internal or external reference |
| Filter | Notch filter (50/60 Hz rejection) and averaging, which trade noise rejection against update time |
| Burnout behavior | Upscale, downscale, or last value |
| Alarm limits | High and low process and rate-of-change alarms in the module |
| Update time | The scan time of the module across all channels |

Many modules return temperature in **tenths of a degree** as an integer (for example, 2205 for 220.5 °C), so the program must divide by 10 to obtain engineering units. Confirm the format in the module manual.

---

### Response Time and Thermowells

#### Thermal Time Constant

Temperature sensors respond with a first-order lag. The sensor reading follows a step change in temperature as:

$$T_{sensor}(t) = T_{final} - (T_{final} - T_{initial})\,e^{-t/\tau}$$

where $\tau$ is the **time constant**. After one time constant the reading has covered about 63.2% of the step, after $3\tau$ about 95%, and after $5\tau$ about 99%.

**Example:** a sensor with $\tau = 8\ \text{s}$ in a thermowell is moved from 20 °C to 100 °C.

$$T(8\ \text{s}) = 100 - 80\,e^{-1} \approx 100 - 29.4 = 70.6\ ^\circ\text{C}$$



$$t_{95\%} \approx 3\tau = 24\ \text{s}$$

**Output:** after 8 s the sensor reads about 70.6 °C, and it takes about 24 s to reach 95% of the step. A control loop on this sensor must account for the lag, because the sensor can mislead the controller during fast changes.

Time-constant values depend heavily on the sensor size, the medium, flow velocity, the thermowell, and the thermal contact, so published values refer to specified test conditions (for example, water at a given velocity).

#### Thermowells

A **thermowell** is a closed-end tube that protects the sensor from pressure, flow, corrosion, and abrasion, and allows replacement without opening the process.

| Consideration | Effect |
| --- | --- |
| Wall thickness and material | Thicker walls give more protection and slower response |
| Insertion length | Short wells increase stem-conduction error |
| Air gap between the sensor and well | Increases lag, so use a spring-loaded sensor or thermal paste or oil where permitted |
| Flow-induced vibration | High velocity can cause resonance and well failure, so check the wake-frequency calculation (for example, ASME PTC 19.3 TW) |
| Process compatibility | Select material for corrosion, temperature, and pressure |

---

### Measurement Errors and How to Reduce Them

| Source | Description | Mitigation |
| --- | --- | --- |
| **Stem conduction (immersion) error** | Heat flows along the sensor stem to or from the surroundings, so the tip does not equal the process temperature | Insert to a depth of at least 10 to 15 times the sensor diameter (more for thermowells), and insulate the exposed portion |
| **Thermal lag** | Slow response through the well and sheath | Use a thinner sensor, a fast-response well, or good thermal contact |
| **Self-heating (RTD, thermistor)** | Excitation power warms the element | Limit the current, and use modules with pulsed or low-current excitation |
| **Lead-wire resistance (RTD)** | Series resistance adds error | Use 3- or 4-wire connections or a transmitter |
| **Cold-junction error (TC)** | Wrong or unstable reference temperature | Use proper CJC, place terminals away from heat sources, and avoid temperature gradients across the terminal block |
| **Wrong cable or polarity (TC)** | Extra junctions or reversed leads | Use matched extension cable and verify polarity |
| **Electromagnetic interference** | Induced noise on low-level signals | Use shielded twisted pair, keep away from motor and VFD cables, ground the shield at one end, and use filtered or isolated inputs |
| **Ground loops** | Multiple ground paths add offsets | Use ungrounded junctions, isolated inputs, or isolators |
| **Sensor drift and aging** | Calibration shifts with time | Calibrate periodically and replace sensors at defined intervals |
| **Emissivity and surface effects (IR)** | Wrong emissivity setting | Set emissivity correctly, use paint or tape, or a two-color pyrometer |
| **Radiation and flow effects** | Sensor sees radiant heat or the flow is stratified | Use shields, and position the sensor in a mixed region |
| **Linearization or configuration error** | Wrong sensor type selected | Verify the module configuration against the sensor |

---

### Selection

```mermaid
flowchart TD
    A["Define range, accuracy, response time, medium and environment"] --> B{"Contact with the target possible?"}
    B -- "No: moving, hot, remote or hazardous surface" --> C["Infrared pyrometer or thermal camera"]
    B -- "Yes" --> D{"Temperature above about 600 C or very wide range?"}
    D -- "Yes" --> E{"Above about 1260 C?"}
    E -- "Yes" --> F["Noble-metal thermocouple: type R, S or B"]
    E -- "No" --> G["Thermocouple: type K or N, or other as needed"]
    D -- "No" --> H{"Need high accuracy and stability?"}
    H -- "Yes" --> I["Pt100 or Pt1000 RTD, 3- or 4-wire"]
    H -- "No" --> J{"Narrow range, fast response, low cost?"}
    J -- "Yes" --> K["NTC thermistor, or PTC for protection"]
    J -- "No" --> I
    C --> L["Choose output: transmitter 4-20 mA / IO-Link, or direct to a TC or RTD module"]
    F --> L
    G --> L
    I --> L
    K --> L
    L --> M["Choose sheath, thermowell, immersion depth, connection head and IP rating"]
    M --> N["Verify error budget, response time, hazardous-area rating and PLC configuration"]
```

#### Selection Checklist

| Factor | Question |
| --- | --- |
| Range | Minimum and maximum temperature, including excursions |
| Accuracy | Required accuracy, and the full error budget including installation |
| Response | Required response time, and the effect of a thermowell |
| Medium | Gas, liquid, solid surface, or molten material, with flow, pressure, and corrosiveness |
| Environment | Ambient temperature, vibration, moisture, EMI, hazardous area |
| Output | Direct TC or RTD, transmitter with 4–20 mA, HART, or IO-Link |
| Mechanical | Sheath material and diameter, immersion length, process connection, thermowell |
| Cable | Distance to the PLC, extension wire needs, shielding |
| Safety | Whether the measurement is part of a safety function (for example, over-temperature protection) |
| Maintenance | Calibration interval, replacement without process shutdown |

---

### Installation Guidelines

| Topic | Guidance |
| --- | --- |
| Immersion depth | Insert deep enough to avoid stem conduction error, with the sensing element fully inside the process and ideally in a region of good flow |
| Orientation | In pipes, insert against or across the flow, in an elbow if possible, and avoid dead legs |
| Thermal contact | For surface sensors, use good contact with thermal paste, clamps, or adhesive, and insulate to prevent ambient influence |
| Cable routing | Separate low-level sensor cables from power, motor, and VFD cables, and cross at right angles where unavoidable |
| Shielding and grounding | Use shielded twisted pair, ground the shield at one end (usually at the PLC or transmitter), and avoid ground loops |
| Thermocouple wiring | Use extension wire of the correct type and polarity all the way to the module, and avoid copper splices |
| RTD wiring | Use 3- or 4-wire cable with equal lead gauge and length, and match the module configuration |
| Terminals | Keep terminal blocks free of drafts and heat sources, particularly for TC with CJC |
| Strain relief and sealing | Protect connection heads from moisture, and use cable glands of the correct rating |
| Calibration access | Allow for removal or in-place checking with a dry-block calibrator or a reference sensor |
| Hazardous areas | Use certified sensors, transmitters, and barriers, and follow local codes |
| Labeling | Mark sensor type and range at the head and the panel to prevent configuration errors |

---

### PLC Programming Examples

#### Example 1: Scaling a Temperature Module Value and Handling Open-Sensor Faults (Structured Text)

An RTD or TC module returns an integer in tenths of a degree. When the sensor is open, the module returns an extreme value, such as full scale. The program converts the value to °C, checks for faults and range, and applies a simple filter.

```iecst
PROGRAM TempScaling
VAR
    iRawTemp      AT %IW0 : INT;       // Module value, tenths of a degree C (for example, 2205 = 220.5 C)
    rTempC        : REAL;
    rTempFilt     : REAL;
    rFilterAlpha  : REAL := 0.2;       // Filter factor, 0 to 1

    iFaultHigh    : INT := 32000;      // Open-sensor/overrange indication (module dependent)
    iFaultLow     : INT := -3000;      // Underrange indication (module dependent)
    xSensorFault  : BOOL;
    xInitDone     : BOOL;
END_VAR

// Fault detection: values outside the valid span indicate open circuit, short, or over/underrange
xSensorFault := (iRawTemp >= iFaultHigh) OR (iRawTemp <= iFaultLow);

IF NOT xSensorFault THEN
    // Convert tenths of a degree to degrees
    rTempC := INT_TO_REAL(iRawTemp) / 10.0;

    // First-order exponential filter: initialize on the first valid sample
    IF NOT xInitDone THEN
        rTempFilt := rTempC;
        xInitDone := TRUE;
    ELSE
        rTempFilt := rTempFilt + rFilterAlpha * (rTempC - rTempFilt);
    END_IF;
END_IF;
END_PROGRAM
```

**Output:** `rTempC` holds the temperature in °C, and `rTempFilt` smooths the value with a time constant set by `rFilterAlpha` and the task cycle time. `xSensorFault` becomes TRUE when the raw value leaves the valid span. When a fault is active, the program keeps the last values, so downstream logic must check `xSensorFault` before using the temperature. The fault threshold values and the scaling (tenths of a degree) depend on the module, so replace them with the figures from its manual.

#### Example 2: On/Off Temperature Control with Hysteresis and Alarms

A heater is controlled around a setpoint with hysteresis to avoid rapid cycling. High-temperature and sensor-fault conditions force the heater off, and the alarm latches until reset.

```iecst
PROGRAM HeaterControl
VAR_INPUT
    rTempC        : REAL;      // Process temperature, degrees C
    xSensorFault  : BOOL;
END_VAR
VAR
    rSetpoint     : REAL := 80.0;    // Setpoint
    rHysteresis   : REAL := 2.0;     // Band, total width
    rHighLimit    : REAL := 95.0;    // Over-temperature trip
    xResetAlarm   AT %IX0.0 : BOOL;
    xHeaterOn     AT %QX0.0 : BOOL;
    xOverTemp     : BOOL;
END_VAR

// Latch over-temperature alarm
IF rTempC >= rHighLimit THEN
    xOverTemp := TRUE;
END_IF;

IF xResetAlarm AND (rTempC < rHighLimit - 5.0) THEN
    xOverTemp := FALSE;
END_IF;

// Heater control: fail-safe off on fault or over-temperature
IF xSensorFault OR xOverTemp THEN
    xHeaterOn := FALSE;
ELSIF rTempC <= (rSetpoint - rHysteresis / 2.0) THEN
    xHeaterOn := TRUE;
ELSIF rTempC >= (rSetpoint + rHysteresis / 2.0) THEN
    xHeaterOn := FALSE;
END_IF;
END_PROGRAM
```

**Output:** the heater switches on at 79 °C and off at 81 °C with these values, and holds its state between them. A sensor fault or a latched over-temperature forces the heater off. This software alarm is **not** a substitute for an independent hardware over-temperature protection device (such as a separate thermostat, a thermal cut-out, or a certified safety temperature limiter), because a PLC or sensor fault could prevent the software from acting. For tight regulation, use a PID loop instead of on/off control.

#### Example 3: Rate-of-Rise Detection and Sensor Plausibility Check

A rapid temperature rise can indicate a runaway condition, and a reading that never changes can indicate a frozen or failed sensor. The program samples the temperature at fixed intervals.

```iecst
PROGRAM TempDiagnostics
VAR_INPUT
    rTempC        : REAL;
END_VAR
VAR
    tonSample     : TON;
    rPrevTemp     : REAL;
    rRatePerMin   : REAL;
    rSamplePeriodS: REAL := 5.0;      // Sample period in seconds
    rMaxRatePerMin: REAL := 30.0;     // Maximum allowed rise, degrees C per minute
    xRateAlarm    : BOOL;

    rStuckRef     : REAL;
    tonStuck      : TON;
    xStuckAlarm   : BOOL;
    xInit         : BOOL;
END_VAR

// Sample every 5 s
tonSample(IN := NOT tonSample.Q, PT := T#5s);

IF tonSample.Q THEN
    IF xInit THEN
        rRatePerMin := (rTempC - rPrevTemp) * (60.0 / rSamplePeriodS);
        xRateAlarm  := rRatePerMin > rMaxRatePerMin;
    END_IF;
    rPrevTemp := rTempC;
    xInit     := TRUE;
END_IF;

// Plausibility: flag a reading that stays within 0.05 C for 10 minutes while the process should be moving
IF ABS(rTempC - rStuckRef) > 0.05 THEN
    rStuckRef := rTempC;
END_IF;
tonStuck(IN := ABS(rTempC - rStuckRef) <= 0.05, PT := T#10m);
xStuckAlarm := tonStuck.Q;
END_PROGRAM
```

**Output:** `xRateAlarm` is TRUE when the temperature climbs faster than 30 °C per minute between two samples, and `xStuckAlarm` is TRUE when the value has not moved beyond 0.05 °C for 10 minutes. A stable process legitimately holds a steady temperature, so the stuck-value alarm is meaningful only where noise or a slow drift is normally present, and the limits must be set from the actual process. The 5-second sample time is set by the timer, so the real period depends on the task cycle time.

#### Example 4: Thermocouple Voltage Conversion (Linear Approximation, Illustrative)

A module that returns raw millivolts can use a linear approximation over a narrow span. This is only appropriate for a limited range, and standard modules perform full linearization internally.

```iecst
PROGRAM TCLinearApprox
VAR
    rMillivolts   : REAL;            // Measured thermocouple voltage after CJC compensation, in mV
    rTempC        : REAL;
    rSensitivity  : REAL := 0.041;   // Approximate type K sensitivity, mV per degree C (about 41 uV/C)
END_VAR

// Linear approximation relative to 0 C: only valid over a narrow span near the calibration point
rTempC := rMillivolts / rSensitivity;
END_PROGRAM
```

**Output:** for 4.10 mV, the result is 100 °C, which agrees with the type K table near that point. [Inference: the sensitivity of a thermocouple changes with temperature, so this linear model gives increasing error away from the point where the coefficient was chosen.] Use the module's built-in linearization or a polynomial or table lookup from the standard for accurate results over a wide range.

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| Reading at full scale (high) | Open thermocouple (upscale burnout), open RTD, broken wire, loose terminal | Check continuity, terminals, and the sensor |
| Reading at minimum or negative | Shorted RTD, reversed TC polarity, downscale burnout setting | Check wiring and polarity, and verify the burnout configuration |
| Reading too low (TC) | Reversed polarity at a junction, wrong extension cable, short in the cable, wrong TC type selected | Verify polarity and cable type, test for shorts, and check the module configuration |
| Reading too high (RTD) | 2-wire lead resistance, wrong wiring configuration, wrong sensor type | Use 3- or 4-wire, match the module configuration, and verify Pt100 versus Pt1000 |
| Reading offset by a nearly constant amount | CJC error, calibration drift, stem conduction | Check the terminal temperature and CJC, calibrate, and increase the immersion depth |
| Noisy or jumping values | EMI, poor shielding, ground loop, loose connection | Use shielded twisted pair, ground correctly, and increase the module filter |
| Slow response | Thermowell, air gap, thick sheath, low flow | Use a faster sensor or well, improve thermal contact, and add thermal paste where allowed |
| Readings differ between two sensors in the same place | Calibration differences, different time constants, stratified flow | Compare against a reference, and reposition the sensors |
| Drift over time | Sensor aging, contamination, moisture in the sheath | Recalibrate or replace, and check the seals |
| Reading wrong only on one channel | Channel configuration error | Check sensor type, wiring, and range for that channel |
| IR reading much lower than expected | Wrong emissivity setting, reflective surface, dirty lens, target smaller than the spot | Adjust emissivity, apply paint or tape, clean the lens, and check D:S ratio |
| Values change when nearby equipment starts | Induced noise from VFDs or motors | Reroute cables, add filtering, and use an isolated transmitter |
| Motor PTC protection trips without overheating | Open or shorted loop wiring, wrong relay, cable damage | Test PTC resistance cold, check the wiring and the relay |

---

### Calibration and Maintenance

- **Calibrate** against a traceable reference using a **dry-block calibrator**, a stirred liquid bath, or a fixed-point cell, comparing readings at several points across the working range.
- **Loop calibration** checks the entire chain (sensor, transmitter, cable, and PLC input) rather than the sensor alone. A **simulation** of the sensor input (a precision mV source for thermocouples or a decade resistance box for RTDs) checks the electronics.
- Set the **calibration interval** by criticality and observed drift. Thermocouples in high-temperature service may need more frequent checks than RTDs in moderate service.
- Keep **records**: serial number, installation date, calibration results, and replacement history.
- For critical measurements, use **redundant sensors** and compare their readings in the PLC, flagging a deviation beyond a limit.

---

### Safety Considerations

- A standard temperature sensor and PLC input are **not** a safety function. Over-temperature protection that protects people or equipment must use an **independent** device (a safety temperature limiter or monitor, a thermal cut-out, or a certified safety-rated sensor chain) evaluated to the required **Performance Level** or **SIL**, in line with standards such as ISO 13849-1, IEC 62061, and IEC 61511 (process industries).
- Define the **fail-safe state** for sensor faults. A broken thermocouple that reads low can drive a heater fully on, so configure burnout detection to the safe direction (usually upscale for heating control) and verify it.
- In **explosive atmospheres**, use sensors, transmitters, and barriers with the appropriate certification (for example, intrinsically safe or flameproof) and follow the applicable codes.
- Hot surfaces, steam, and process fluids present **burn and pressure hazards** during installation and replacement. Depressurize and cool the system, and follow lock-out and tag-out procedures before removing thermowells or sensors.
- Use thermowells correctly rated for the **pressure, temperature, and flow velocity**, because a failed well can release process fluid.
- Do not exceed the **maximum temperature** of the sensor, the cable insulation, or the connection head.

---

**Conclusion**

Temperature sensors convert heat into signals that a PLC can monitor and control. Thermocouples serve wide and high-temperature ranges at low cost but need cold-junction compensation and correct extension cable. RTDs offer superior accuracy and stability across moderate ranges, with lead-wire compensation chosen to match the accuracy needed. Thermistors provide sensitive, fast measurement in narrow spans and are widely used for protection, and infrared sensors measure moving, remote, or hot targets without contact, subject to emissivity. Reliable measurement depends on selecting the sensor for range, accuracy, and environment, installing it with proper immersion and thermal contact, using the correct cable and shielding, configuring the PLC input module for the sensor type and wiring, handling sensor faults and scaling in the program, and protecting people and equipment with independent over-temperature devices.

### Related Topics

**Related Topics**

- Analog input modules, 4–20 mA loops, and signal scaling
- PID control and temperature loop tuning
- Thermocouple and RTD input module configuration
- HART, IO-Link, and fieldbus temperature transmitters
- Thermowell selection and wake-frequency calculation
- Infrared pyrometry and thermal imaging
- Motor winding protection and PTC thermistor relays
- Safety temperature limiters and over-temperature protection
- Sensor calibration, dry-block calibrators, and traceability
- Pressure and flow sensors
- Sensor wiring practices, shielding, and EMC