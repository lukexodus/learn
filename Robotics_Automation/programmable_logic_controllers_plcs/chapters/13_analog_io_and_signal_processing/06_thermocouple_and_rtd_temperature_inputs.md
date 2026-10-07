## Thermocouple and RTD Temperature Inputs


### Overview

Temperature is one of the most common process variables a PLC measures, and the two dominant industrial sensor families are **thermocouples (TC)** and **resistance temperature detectors (RTD)**. Both produce very small, non-linear electrical signals that a general-purpose 0–10 V or 4–20 mA input cannot handle well. PLC vendors therefore provide **dedicated temperature input modules** (or accept signals from head-mounted temperature transmitters) that supply excitation, amplify, filter, compensate, linearize, and report temperature directly.

- A **thermocouple** generates a small voltage (tens of microvolts per °C) that depends on the *difference* between the measuring (hot) junction temperature and the reference (cold) junction temperature. It requires **cold-junction compensation (CJC)** and **linearization**.
- An **RTD** is a resistor whose resistance rises with temperature in a well-defined, nearly linear way. It requires a **precision excitation current** and a **lead-wire compensation** scheme (2-, 3-, or 4-wire), plus linearization.

**Key Points**

- Thermocouple accuracy depends heavily on **cold-junction handling, wire type, and installation**; RTD accuracy depends heavily on **lead-wire configuration, excitation current, and self-heating**.
- Modules generally return temperature as an **integer in fixed units** (for example tenths of a degree) or as raw millivolts/ohms; the data format and fault codes are **vendor- and module-specific** and must be confirmed in the module documentation.
- Because the signals are low-level, **shielding, grounding, isolation, and filtering** are especially important.
- The sensor, thermowell, and process determine **response time**, which matters as much to control performance as accuracy does.

### Choosing Between Thermocouples and RTDs

| Attribute | Thermocouple | RTD (platinum, Pt100/Pt1000) | Thermistor (NTC) |
| --- | --- | --- | --- |
| Typical useful range | Very wide (cryogenic to above 1,700 °C depending on type) | About −200 to +600 °C common; up to about 850 °C for some elements | Narrow (about −50 to +150 °C typical) |
| Accuracy | Moderate (often ±1 to ±2.5 °C class) | High (often ±0.1 to ±0.5 °C class) | High over a narrow range |
| Long-term stability | Fair; can drift at high temperature | Excellent | Good in limited range |
| Output signal | Microvolts per °C (very small) | About 0.385 Ω/°C for Pt100 | Large, strongly non-linear |
| Linearity | Non-linear, type-dependent | Nearly linear | Highly non-linear |
| Response time | Fast (small junctions available) | Slower (larger element and sheath) | Fast |
| Needs cold-junction compensation | Yes | No | No |
| Needs excitation | No (self-generating) | Yes | Yes |
| Wiring sensitivity | Requires matched thermocouple/extension wire | Lead resistance matters (2/3/4 wire) | Lead resistance matters less (high resistance) |
| Vibration and high-temperature robustness | Excellent | Fair to good | Fair |
| Cost | Low (base-metal types) to high (noble-metal types) | Moderate | Low |

```mermaid
flowchart TD
    A[Temperature measurement requirement] --> B{Above about 600 C or extreme temperatures?}
    B -- Yes --> C[Thermocouple: choose type by range and atmosphere]
    B -- No --> D{Need high accuracy and long-term stability?}
    D -- Yes --> E[RTD: Pt100 or Pt1000, 3-wire or 4-wire]
    D -- No --> F{Need very fast response or vibration tolerance?}
    F -- Yes --> G[Thermocouple with small or grounded junction]
    F -- No --> H{Long cable run or noisy environment?}
    H -- Yes --> I[Head-mounted transmitter to 4-20 mA]
    H -- No --> J[Either sensor to a dedicated PLC temperature module]
```

### Thermocouple Fundamentals

#### Seebeck Effect and the Thermocouple Laws

When two dissimilar metals are joined at two points held at different temperatures, a voltage appears that depends on the metals and the temperature difference (the **Seebeck effect**). Three empirical laws underpin practical use:

1. **Law of homogeneous circuits:** A current cannot be sustained in a circuit of a single homogeneous material by heat alone. The temperature *path* between the junctions does not affect the output; only the junction temperatures matter.
2. **Law of intermediate metals:** Inserting a third metal into the circuit does not change the output as long as both ends of the inserted metal are at the same temperature. This is why the copper terminals of an input module do not spoil the measurement.
3. **Law of successive (intermediate) temperatures:** The voltage between temperatures $T_1$ and $T_3$ equals the sum of the voltages between $T_1$ and $T_2$ and between $T_2$ and $T_3$. This is the mathematical basis of cold-junction compensation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, sans-serif" font-size="12">
<title>Thermocouple Circuit with Cold Junction (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Thermocouple Circuit with Cold Junction (svg_diagram)</text>
<circle cx="80" cy="135" r="9" fill="#c01c28" />
<text x="80" y="170" text-anchor="middle">Hot junction</text>
<text x="80" y="186" text-anchor="middle">T_hot (process)</text>
<line x1="89" y1="130" x2="320" y2="105" stroke="#1a5fb4" stroke-width="3" />
<line x1="89" y1="140" x2="320" y2="165" stroke="#26a269" stroke-width="3" stroke-dasharray="8,4" />
<text x="200" y="102" fill="#1a5fb4">Metal A (thermocouple / extension wire)</text>
<text x="200" y="196" fill="#26a269">Metal B (thermocouple / extension wire)</text>
<rect x="320" y="80" width="130" height="110" fill="#fff3cd" stroke="#333" />
<text x="385" y="102" text-anchor="middle" font-weight="bold">Terminal block</text>
<text x="385" y="120" text-anchor="middle">Cold junction at T_cj</text>
<text x="385" y="138" text-anchor="middle">(alloy-to-copper)</text>
<rect x="345" y="150" width="80" height="26" fill="#e8f0fe" stroke="#333" />
<text x="385" y="167" text-anchor="middle">CJC sensor</text>
<line x1="450" y1="105" x2="540" y2="105" stroke="#b5651d" stroke-width="3" />
<line x1="450" y1="165" x2="540" y2="165" stroke="#b5651d" stroke-width="3" />
<text x="495" y="97" text-anchor="middle" fill="#b5651d">Cu</text>
<text x="495" y="185" text-anchor="middle" fill="#b5651d">Cu</text>
<rect x="540" y="70" width="180" height="130" fill="#d4edda" stroke="#333" />
<text x="630" y="96" text-anchor="middle" font-weight="bold">Input module</text>
<text x="630" y="118" text-anchor="middle">Amplifier + ADC</text>
<text x="630" y="138" text-anchor="middle">Measures V_meas</text>
<text x="630" y="160" text-anchor="middle">V_meas = E(T_hot) - E(T_cj)</text>
<text x="630" y="180" text-anchor="middle">then adds E(T_cj) back</text>
</svg>

#### Basic Relationship

The measured voltage is the difference of the thermocouple's emf function $E(T)$ at the two junction temperatures:

$$V_{meas} = E(T_{hot}) - E(T_{cj})$$

Approximately, for a small temperature difference, $V \approx S\,(T_{hot} - T_{cj})$, where $S$ is the **Seebeck coefficient (sensitivity)** in µV/°C. The sensitivity is **not constant**: it varies with temperature and thermocouple type, which is why linearization is essential.

#### Common Thermocouple Types

| Type | Positive / negative alloys | Typical reference-table range (°C) | Approximate sensitivity (µV/°C) | Notes |
| --- | --- | --- | --- | --- |
| K | Chromel / Alumel | −270 to 1372 | ~41 | General purpose; magnetic-order effects near 150–200 °C in Alumel; drift in reducing atmospheres |
| J | Iron / Constantan | −210 to 1200 | ~50–55 | Iron oxidizes; practical use commonly limited to about 760 °C |
| T | Copper / Constantan | −270 to 400 | ~40–50 | Good at low temperature; tolerant of moisture |
| E | Chromel / Constantan | −270 to 1000 | ~60–80 | Highest sensitivity among common base-metal types |
| N | Nicrosil / Nisil | −270 to 1300 | ~26–39 | Better high-temperature stability than K |
| R | Pt-13 % Rh / Pt | −50 to 1768 | ~6–12 | Noble metal; low output; high temperature |
| S | Pt-10 % Rh / Pt | −50 to 1768 | ~6–11 | Noble metal; low output; high temperature |
| B | Pt-30 % Rh / Pt-6 % Rh | 0 (practically 250) to 1820 | ~0–12 | Extremely low output at low temperature; cold-junction effect is negligible in normal ambient |

*Sensitivities are approximate averages and vary across the range. Practical limits also depend on wire diameter, sheath, and atmosphere. Use the applicable standard (for example IEC 60584 or ASTM E230) for authoritative tables.*

#### Extension and Compensating Wire

Thermocouple wire is expensive, so the sensor is often connected to the panel with **extension wire** made of the same alloys (or **compensating cable**, which matches the sensor's output over a limited temperature range using cheaper alloys).

- **Use wire matched to the thermocouple type** and observe polarity; copper wire between the sensor and the input creates unintended junctions whose errors depend on the temperatures at each junction.
- **Color codes differ between standards** (for example ANSI/ASTM versus IEC). In the US convention the negative conductor is red; in the IEC convention the negative conductor is white. Verify against the applicable standard and the labels on the wire.
- Extension wire is specified for a limited ambient temperature range; exceeding it introduces error.
- Use **matching connectors** (thermocouple-alloy plugs and jacks) and avoid splicing with copper or crimp lugs of a different alloy.

#### Junction Construction

| Construction | Description | Advantage | Disadvantage |
| --- | --- | --- | --- |
| **Grounded** | Junction welded to the sheath tip | Fast response | Electrically connected to the process metal, so ground loops and common-mode noise can enter |
| **Ungrounded** | Junction electrically insulated from the sheath | Electrical isolation from the process | Slower response |
| **Exposed** | Junction protrudes from the sheath | Fastest response (gas streams) | Not protected from the environment; fragile |

**Key Point:** With grounded junctions and non-isolated inputs, several thermocouples touching the same metal vessel can create ground loops or short each other's signals. Use ungrounded junctions or isolated (channel-to-channel) input channels when this is a risk.

### Cold-Junction Compensation (CJC)

The thermocouple does not measure absolute temperature; it measures the temperature *difference* between the hot junction and the **cold junction**, which is located where the thermocouple (or extension) wire meets the copper terminals of the input. To obtain absolute temperature, the module must measure the temperature of this cold junction and **add the corresponding voltage**:

$$E(T_{hot}) = V_{meas} + E(T_{cj})$$

The result is then converted to temperature using the inverse of $E(T)$.

**Critical point:** Compensation must be applied in the **voltage domain**, not by adding the cold-junction temperature to a temperature computed from $V_{meas}$, because $E(T)$ is non-linear.

**Example: Type K**

The hot junction is at 300 °C and the cold junction at 25 °C. From reference tables, $E(300\ °C) \approx 12.209\ \text{mV}$ and $E(25\ °C) \approx 0.998\ \text{mV}$, so the module measures:

$$V_{meas} = 12.209 - 0.998 = 11.211\ \text{mV}$$

- **Correct method:** $E(T_{hot}) = 11.211 + 0.998 = 12.209\ \text{mV}$, which corresponds to 300 °C.
- **Naive method:** Dividing by an average sensitivity of about 41 µV/°C gives 273.4 °C, then adding 25 °C gives about 298.4 °C, an error of roughly 1.6 °C caused by non-linearity.

#### CJC Methods

| Method | Description | Comments |
| --- | --- | --- |
| **Built-in CJC on module terminal block** | A thermistor or RTD sits in the terminal block and measures the cold-junction temperature | Standard approach; requires the vendor's terminal block/connector to be properly installed and the module at thermal equilibrium |
| **External/remote CJC channel** | A separate RTD or dedicated channel measures a remote terminal block's temperature | Used when the terminals are located away from the module |
| **Fixed reference temperature** | A constant (for example an ice-bath or thermostatic reference) is assumed | High accuracy for laboratory setups; rarely used in plants |
| **Transmitter-based** | A head-mounted transmitter performs CJC at the sensor head | The cold junction is at the head; a 4–20 mA signal travels to the PLC |
| **Software offset** | User-entered offset to trim the CJC reading | Available on some modules for correcting known terminal gradients |

**Sources of CJC error:**

- **Thermal gradients across the terminal block** caused by nearby heat sources (power supplies, drives), drafts, or door openings. Mount temperature modules away from heat sources, avoid drafts, and let them warm up.
- **Non-isothermal terminals**: the CJC sensor does not sit exactly at the junction temperature.
- **Terminal block or cover missing/incorrect**, which allows air movement to disturb equilibrium.
- **Warm-up drift**: many modules specify accuracy only after a warm-up period.

The CJC sensor accuracy adds directly to the temperature error, so a 1 °C CJC error becomes a roughly 1 °C measurement error regardless of the sensor type or the process temperature.

### Thermocouple Linearization

The module converts the compensated voltage to temperature using:

- **Polynomial approximations** of the inverse function (for example the NIST ITS-90 coefficient sets, split into temperature sub-ranges), or
- **Lookup tables with interpolation**.

The module performs this internally when a thermocouple type is configured; the program only needs to implement it when a module returns raw millivolts (or when processing a raw analog signal).

**Example: Table-based conversion in Structured Text (illustrative)**

The tables below contain approximate Type K values for demonstration. Production code should use the official ITS-90 polynomials or a finer table.

```iecst
FUNCTION LinInterp11 : REAL
VAR_INPUT
    X : REAL;
END_VAR
VAR_IN_OUT
    XTab : ARRAY[0..10] OF REAL;   // strictly increasing
    YTab : ARRAY[0..10] OF REAL;
END_VAR
VAR
    i : INT;
END_VAR

IF X <= XTab[0] THEN
    LinInterp11 := YTab[0];
ELSIF X >= XTab[10] THEN
    LinInterp11 := YTab[10];
ELSE
    FOR i := 0 TO 9 DO
        IF (X >= XTab[i]) AND (X < XTab[i+1]) THEN
            LinInterp11 := YTab[i] + (X - XTab[i]) * (YTab[i+1] - YTab[i]) / (XTab[i+1] - XTab[i]);
            EXIT;
        END_IF;
    END_FOR;
END_IF;
END_FUNCTION
```

```iecst
PROGRAM TC_K_FromMillivolts
VAR
    // Hot-junction table: 0..1000 C in 100 C steps (approximate Type K values)
    HotTempC : ARRAY[0..10] OF REAL := [0.0, 100.0, 200.0, 300.0, 400.0, 500.0, 600.0, 700.0, 800.0, 900.0, 1000.0];
    HotMv    : ARRAY[0..10] OF REAL := [0.000, 4.096, 8.138, 12.209, 16.397, 20.644, 24.905, 29.129, 33.275, 37.326, 41.276];
    // Cold-junction table: 0..100 C in 10 C steps (approximate Type K values)
    CjTempC  : ARRAY[0..10] OF REAL := [0.0, 10.0, 20.0, 30.0, 40.0, 50.0, 60.0, 70.0, 80.0, 90.0, 100.0];
    CjMv     : ARRAY[0..10] OF REAL := [0.000, 0.397, 0.798, 1.203, 1.612, 2.023, 2.436, 2.851, 3.267, 3.682, 4.096];
    Vmeas_mV : REAL := 11.211;   // measured thermocouple voltage
    Tcj_C    : REAL := 25.0;     // cold-junction temperature from the CJC sensor
    Ecj_mV   : REAL;
    Ehot_mV  : REAL;
    Thot_C   : REAL;
END_VAR

Ecj_mV  := LinInterp11(X := Tcj_C, XTab := CjTempC, YTab := CjMv);      // temperature to voltage
Ehot_mV := Vmeas_mV + Ecj_mV;                                            // add in the voltage domain
Thot_C  := LinInterp11(X := Ehot_mV, XTab := HotMv, YTab := HotTempC);   // voltage to temperature
// Result is about 300.06 C for the example values
END_PROGRAM
```

**Output:** With the example values the result is about 300.06 °C. [Inference] Linear interpolation over 100 °C segments introduces a small residual error that varies along the range; the size is not quantified here and should be checked against reference tables before any real use. Negative temperatures require extended tables.

### Thermocouple Faults, Noise, and Accuracy

#### Open-Circuit (Burnout) Detection

A broken thermocouple presents an open circuit, and an unterminated high-impedance input can float to arbitrary values. Modules typically inject a tiny bias current or use a detection circuit to force a defined reading and set a diagnostic bit when a wire is broken. Common configurable responses (names vary):

- **Upscale burnout**: the reading is driven to the top of range.
- **Downscale burnout**: the reading is driven to the bottom of range.
- **Last value / none**: the value is held or not forced, relying on diagnostic flags.

Choose the burnout direction to match the process fail-safe direction (for example, upscale to trip a high-temperature alarm on a heater). Note that the bias current can introduce a small error when the thermocouple has long, high-resistance leads.

#### Noise Considerations

Thermocouple signals are tiny. With a sensitivity of roughly 41 µV/°C for Type K, a noise voltage of just 10 µV corresponds to about 0.24 °C. Countermeasures include:

- **Twisted, shielded thermocouple extension cable**, with the shield grounded at one point only (commonly at the module end), unless the manufacturer specifies otherwise.
- **Differential, isolated input channels** to reject common-mode voltage and ground-loop currents.
- **Module line-frequency rejection filter** (50/60 Hz) and the appropriate update-rate setting.
- **Routing away from power, VFD, and motor cables.**
- **Ungrounded junctions** on electrically noisy or grounded processes.
- Avoiding additional junctions and terminals that can generate thermal emfs.

#### Resolution and Range Example

A module with a ±78.125 mV input range and a 16-bit converter has a step of about $\frac{156.25\ \text{mV}}{65536} \approx 2.4\ \mu\text{V}$, which for Type K corresponds to about $\frac{2.4}{41} \approx 0.06\ °C$. The reported resolution (often 0.1 °C or 1 °C) is typically coarser than this and is set by the module's data format.

#### Sensor Tolerance and Error Sources

- **Sensor tolerance classes** are defined by standards. As an example of published limits for Type K, standard-grade wire is commonly quoted as ±2.2 °C or ±0.75 % of reading (whichever is greater), and special-grade wire as ±1.1 °C or ±0.4 % of reading; the IEC 60584 classes use different numeric limits. Confirm values in the applicable standard.
- **Inhomogeneity and decalibration**: thermocouple wire drifts with prolonged exposure to high temperature, contamination, or mechanical strain, and a thermocouple that passes through a steep temperature gradient can produce errors if the wire has changed in that region.
- **Stem conduction and immersion error**: heat conducted along the sheath to or from the process makes the junction read low or high when immersion depth is inadequate.
- **Shunting**: insulation resistance falls at high temperature, and leakage can create errors, especially with fine wire.
- **Module error**: reference accuracy, CJC accuracy, and linearization.
- **Response time**: junction size and sheath diameter cause lag.

The total measurement error is the combination of sensor tolerance, extension wire, CJC error, module accuracy, and installation effects (see the error-budget approach of combining independent contributions in quadrature).

### RTD Fundamentals

#### Principle and Types

An RTD is a resistor whose resistance increases with temperature. **Platinum** is the standard material due to its stability, repeatability, and wide range. Common variants:

| RTD | Resistance at 0 °C | Typical use |
| --- | --- | --- |
| Pt100 | 100 Ω | Industry standard; most PLC RTD modules support it |
| Pt500, Pt1000 | 500 Ω, 1000 Ω | Higher sensitivity; lower relative lead-resistance error |
| Ni100, Ni120 | 100 Ω, 120 Ω | Nickel elements; HVAC and some legacy applications; different temperature coefficient |
| Cu10 and others | 10 Ω | Motor winding and niche applications |

Constructions: **wire-wound** (very stable, broader range, more vibration-sensitive) and **thin-film** (lower cost, more compact, generally somewhat narrower range).

#### Resistance–Temperature Relationship (Callendar–Van Dusen)

For platinum RTDs conforming to IEC 60751 (temperature coefficient $\alpha = 0.00385\ °C^{-1}$):

For $T \ge 0\ °C$:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right)$$

For $T < 0\ °C$:

$$R(T) = R_0\left[1 + A\,T + B\,T^2 + C\,(T - 100)\,T^3\right]$$

with the standard coefficients:

$$A = 3.9083\times10^{-3}, \quad B = -5.775\times10^{-7}, \quad C = -4.183\times10^{-12}$$

Other temperature coefficients exist (for example $\alpha = 0.003916$ or $0.00392$ in some older or regional specifications), so the module's configured RTD type must match the sensor.

**Pt100 reference values (IEC 60751, $\alpha = 0.00385$):**

| Temperature (°C) | Resistance (Ω) |
| --- | --- |
| −50 | 80.31 |
| 0 | 100.00 |
| 50 | 119.40 |
| 100 | 138.51 |
| 150 | 157.33 |
| 200 | 175.86 |
| 250 | 194.10 |
| 300 | 212.05 |

The average sensitivity is about 0.385 Ω/°C for Pt100 (about 3.85 Ω/°C for Pt1000), and it decreases slightly as temperature rises because of the negative $B$ term.

#### Tolerance Classes (IEC 60751)

| Class | Tolerance (°C), with $t$ in °C | Example at 100 °C |
| --- | --- | --- |
| AA (1/3 DIN) | ±(0.10 + 0.0017·|t|) | ±0.27 |
| A | ±(0.15 + 0.002·|t|) | ±0.35 |
| B | ±(0.30 + 0.005·|t|) | ±0.80 |
| C | ±(0.60 + 0.010·|t|) | ±1.60 |

The valid temperature range for each class depends on the element construction (wire-wound versus thin-film); check the sensor data sheet.

#### Lead-Wire Configurations

The module measures the total resistance in the circuit, which includes the resistance of the lead wires. The wiring scheme determines how the lead resistance is handled.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 290" width="800" height="290" font-family="Arial, sans-serif" font-size="11">
<title>RTD Wiring Configurations (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="15" font-weight="bold">RTD Wiring Configurations (svg_diagram)</text>

<text x="130" y="52" text-anchor="middle" font-weight="bold" font-size="13">2-wire</text>

<rect x="30" y="70" width="14" height="140" fill="`#d4edda`" stroke="#333" />

<text x="37" y="64" text-anchor="middle">Module</text>

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="44,100 190,100 190,110" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="44,180 190,180 190,170" />

<rect x="170" y="110" width="40" height="60" fill="`#fff3cd`" stroke="#333" />

<text x="190" y="144" text-anchor="middle">RTD</text>

<text x="110" y="94" text-anchor="middle">RL1</text>

<text x="110" y="196" text-anchor="middle">RL2</text>

<text x="130" y="240" text-anchor="middle">Lead resistance adds</text>

<text x="130" y="254" text-anchor="middle">directly to the reading</text>

<text x="400" y="52" text-anchor="middle" font-weight="bold" font-size="13">3-wire</text>

<rect x="300" y="70" width="14" height="140" fill="`#d4edda`" stroke="#333" />

<text x="307" y="64" text-anchor="middle">Module</text>

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="314,90 460,90 460,110" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="314,100 460,100" />

<circle cx="460" cy="100" r="3" fill="#333" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="314,180 460,180 460,170" />

<rect x="440" y="110" width="40" height="60" fill="`#fff3cd`" stroke="#333" />

<text x="460" y="144" text-anchor="middle">RTD</text>

<text x="380" y="240" text-anchor="middle">Lead resistance measured and</text>

<text x="380" y="254" text-anchor="middle">subtracted; assumes matched leads</text>

<text x="670" y="52" text-anchor="middle" font-weight="bold" font-size="13">4-wire</text>

<rect x="570" y="70" width="14" height="140" fill="`#d4edda`" stroke="#333" />

<text x="577" y="64" text-anchor="middle">Module</text>

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="584,90 730,90 730,110" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="584,100 730,100" />

<circle cx="730" cy="100" r="3" fill="#333" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="584,180 730,180" />

<circle cx="730" cy="180" r="3" fill="#333" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2" points="584,190 730,190 730,170" />

<rect x="710" y="110" width="40" height="60" fill="`#fff3cd`" stroke="#333" />

<text x="730" y="144" text-anchor="middle">RTD</text>

<text x="600" y="86" text-anchor="start">I+</text>

<text x="600" y="115" text-anchor="start">S+</text>

<text x="600" y="176" text-anchor="start">S-</text>

<text x="600" y="206" text-anchor="start">I-</text>

<text x="670" y="240" text-anchor="middle">Current leads (I) and sense leads (S)</text>

<text x="670" y="254" text-anchor="middle">remove lead resistance (Kelvin)</text>

</svg>

| Configuration | Method | Lead-resistance behavior | Typical use |
| --- | --- | --- | --- |
| **2-wire** | One pair carries current and senses voltage | Total lead resistance is added to the RTD resistance and appears as temperature error | Very short runs, Pt1000, or low-accuracy needs |
| **3-wire** | Two leads on one side allow the module to measure lead resistance; it is subtracted | Compensated exactly only if all lead resistances are equal | Most common industrial choice |
| **4-wire** | Separate current and voltage-sense pairs | Lead resistance essentially eliminated | Highest accuracy, laboratory and calibration work |

**2-wire error:** The error in temperature is:

$$\Delta T \approx \frac{R_{lead,total}}{\alpha R_0}$$

For Pt100, $\alpha R_0 \approx 0.385\ \Omega/°C$. With two leads of 0.5 Ω each ($R_{lead,total} = 1.0\ \Omega$), the error is about $\frac{1.0}{0.385} \approx 2.6\ °C$. For a Pt1000 ($\alpha R_0 \approx 3.85\ \Omega/°C$) the same leads produce only about 0.26 °C.

**3-wire residual error:** If the lead resistances differ by $\Delta R_{lead}$, the residual error is about $\frac{\Delta R_{lead}}{\alpha R_0}$. A 0.1 Ω mismatch on Pt100 gives about 0.26 °C. Use identical conductors of equal length and gauge for all three leads, and keep the connections and terminations equivalent.

#### Excitation and Self-Heating

The module drives a small, precise excitation current through the RTD and measures the voltage (often ratiometrically against a precision reference resistor so that excitation drift cancels). The current also dissipates power in the element, causing **self-heating**:

$$P = I^2 R_T, \qquad \Delta T_{self} = \frac{P}{\delta}$$

where $\delta$ is the sensor's dissipation constant (power per °C rise), which depends strongly on construction and the surrounding medium (better in moving liquid than in still air).

**Example (illustrative):** With $I = 1\ \text{mA}$ and $R_T = 138.5\ \Omega$ (100 °C), $P \approx 0.14\ \text{mW}$. If $\delta = 5\ \text{mW/°C}$ in a particular installation, $\Delta T_{self} \approx 0.028\ °C$. Modules often use currents from a fraction of a milliamp to about 1 mA; verify the value in the data sheet and check the sensor's self-heating specification, especially in still air, gas, or with thin-film elements.

#### RTD Linearization

The module solves the Callendar–Van Dusen relation for temperature. For $T \ge 0\ °C$, the quadratic can be inverted directly:

$$T = \frac{-A + \sqrt{A^2 - 4B\left(1 - \dfrac{R}{R_0}\right)}}{2B}$$

Temperatures below 0 °C include the cubic and quartic terms and are usually handled by iteration or a polynomial approximation.

```iecst
FUNCTION Pt100_ResToTemp : REAL       // valid for R >= R0 (T >= 0 C), IEC 60751 coefficients
VAR_INPUT
    R  : REAL;                        // measured resistance in ohms
    R0 : REAL := 100.0;               // 100.0 for Pt100, 1000.0 for Pt1000
END_VAR
VAR CONSTANT
    A : REAL := 3.9083E-3;
    B : REAL := -5.775E-7;
END_VAR
VAR
    c    : REAL;
    disc : REAL;
END_VAR

c    := 1.0 - R / R0;
disc := A * A - 4.0 * B * c;
IF disc < 0.0 THEN
    Pt100_ResToTemp := -999.0;        // outside the valid domain: flag as invalid
ELSE
    Pt100_ResToTemp := (-A + SQRT(disc)) / (2.0 * B);
END_IF;
END_FUNCTION
```

For example, $R = 138.51\ \Omega$ gives about 100 °C. Most PLC RTD modules perform this conversion internally, so program-level conversion is needed only when the module returns raw resistance.

#### RTD Faults

- **Open circuit** in the sensor or a lead drives the measured resistance very high, and the module reports over-range and a wire-break diagnostic.
- **Short circuit** produces a very low resistance and an under-range indication.
- **3-wire and 4-wire modules** can distinguish which lead is open, on modules that provide that diagnostic.
- Moisture ingress, insulation breakdown, and mechanical damage at high vibration are common causes of erratic RTD readings.

### Thermistors (Brief)

Negative-temperature-coefficient (NTC) thermistors change resistance by large amounts over a narrow range and are highly non-linear, typically modeled with the Steinhart–Hart equation or the simpler beta model. PLC temperature modules seldom accept thermistors directly (some support them or generic resistance inputs); they are more common in embedded devices, HVAC sensors, and OEM equipment. Because the resistance is high, lead-wire resistance is normally negligible.

### Direct Inputs Versus Transmitters

| Approach | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **Dedicated PLC temperature module** | Sensor wires connect directly to the module | Lower per-point cost; digital linearization; multiple types per module | Sensitive to noise on long runs; TC needs extension wire; sensor type and range configured in the PLC |
| **Head-mounted transmitter (4–20 mA, optionally HART)** | Transmitter mounted at the sensor converts to a current loop | Noise immunity; long distances; CJC at the sensor head; sensor linearization and burnout handled in the transmitter | Additional device to configure and calibrate; PLC treats the signal as a standard analog input |
| **Rail- or panel-mounted signal conditioner** | Conditioner in the panel converts the sensor to 4–20 mA or 0–10 V | Isolation; can drive multiple devices | Extra hardware; another calibration point |
| **Digital fieldbus temperature device** | The sensor electronics send digital values | Avoids analog wiring errors | Requires fieldbus infrastructure and configuration |

When a transmitter is used, its configured range (LRV/URV) defines the temperature associated with 4 mA and 20 mA, and the PLC scaling must use the same range; the raw-to-EU scaling then follows the standard linear 4–20 mA approach.

### PLC Temperature Module Configuration

Typical per-channel parameters (names and options vary by vendor and module):

| Parameter | Options / notes |
| --- | --- |
| Sensor type | TC type (K, J, T, E, N, R, S, B, others), RTD type (Pt100, Pt1000, Ni, others), or raw millivolt/ohm mode |
| RTD wiring | 2-, 3-, or 4-wire |
| RTD temperature coefficient | 0.00385 (IEC) versus other standards; must match the sensor |
| Temperature units | °C, °F, or K |
| Data format | Temperature in tenths of a degree (or other resolution), raw counts, or millivolts/ohms |
| Filter / update rate | Line-frequency rejection (50/60 Hz) and averaging; slower settings reduce noise but increase update time |
| Burnout / open-wire response | Upscale, downscale, or none, plus diagnostic flags |
| CJC source | Built-in terminal block sensor, external channel, or fixed value |
| CJC offset / channel offset | Trim for known terminal or sensor offsets |
| Channel enable | Disable unused channels to speed update and avoid spurious faults |
| Diagnostics | Wire break, over-range, under-range, CJC failure |

#### Data Format and Fault Codes

Many modules present temperature as a **signed 16-bit integer scaled by a fixed factor** (for example 1000 representing 100.0 °C with a factor of 10), and several platforms use special integer values (such as 32767 and −32768) to indicate overflow, open wire, or underflow. These conventions differ between vendors and even between module families, so **confirm the data format, decimal position, and fault codes in the module documentation** rather than assuming them.

**Structured Text: Temperature input handling (illustrative conventions)**

```iecst
FUNCTION_BLOCK FB_TempInput
VAR_INPUT
    RawIn       : INT;               // module value, e.g., tenths of a degree
    Divisor     : REAL := 10.0;      // 10.0 when the value is in tenths of a degree
    CodeHigh    : INT  := 32767;     // overflow / open-wire code (module dependent)
    CodeLow     : INT  := -32768;    // underflow code (module dependent)
    MinPlausC   : REAL := -50.0;     // plausibility window for this application
    MaxPlausC   : REAL := 400.0;
    TrimC       : REAL := 0.0;       // calibrated offset correction in degrees
    Ts          : REAL := 0.1;       // execution interval in seconds
    Tau         : REAL := 2.0;       // filter time constant in seconds (<= 0 disables)
END_VAR
VAR_OUTPUT
    TempC       : REAL;              // filtered, last-good temperature
    Fault       : BOOL;              // TRUE when the input is not trustworthy
END_VAR
VAR
    Tmp         : REAL;
    Alpha       : REAL;
    Primed      : BOOL;
END_VAR

Fault := (RawIn = CodeHigh) OR (RawIn = CodeLow);

IF NOT Fault THEN
    Tmp   := INT_TO_REAL(RawIn) / Divisor + TrimC;
    Fault := (Tmp < MinPlausC) OR (Tmp > MaxPlausC);
END_IF;

IF NOT Fault THEN
    IF (Tau <= 0.0) OR (Ts <= 0.0) THEN
        Alpha := 1.0;
    ELSE
        Alpha := Ts / (Tau + Ts);
    END_IF;
    IF NOT Primed THEN
        TempC  := Tmp;
        Primed := TRUE;
    ELSE
        TempC := TempC + Alpha * (Tmp - TempC);
    END_IF;
END_IF;
// When Fault is TRUE, TempC holds the last good value; downstream logic must check Fault
END_FUNCTION_BLOCK
```

#### Update Time and Filtering

- Temperature modules usually use high-resolution **sigma-delta** converters with digital filtering, so a channel update commonly takes tens to hundreds of milliseconds, and the whole module cycle grows with the number of enabled channels.
- Process temperatures change slowly compared with these update times, so heavy filtering is usually acceptable; excess filtering, however, adds lag to control loops.
- Select **line-frequency rejection** to match local mains, and disable unused channels.

#### Isolation

Use modules with **channel-to-channel** and **channel-to-backplane isolation** when thermocouples with grounded junctions, multiple sensors on a common metal structure, or different ground potentials are involved. Non-isolated (common-reference) modules are sensitive to these effects.

### Installation Practice

#### Sensor and Thermowell

- **Immersion depth:** Insert the sensing element far enough to minimize stem-conduction error. A commonly quoted guideline is an immersion depth of about ten times the sheath diameter or more, though the requirement depends on the sensor, medium, and thermowell. [Inference] Verify against the manufacturer's guidance for the specific installation.
- **Thermowells** protect the sensor and permit replacement under process conditions but add thermal mass and lag; consider their effect on response time.
- Use **thermal-contact aids** (for example a spring-loaded tip or thermal compound, where permitted) to reduce the air gap between the sensor and the well.
- Locate the sensor where the fluid is well mixed and representative, avoiding dead legs and areas of poor flow.
- Ensure the thermowell and process connection match the pressure, temperature, and flow ratings (including vibration-induced stress on the well).

#### Cabling

- **Thermocouples:** Use matched extension wire from the sensor to the module with correct polarity; avoid intermediate copper splices or unmatched terminals; keep runs away from power and VFD cables.
- **RTDs:** Use three or four **identical conductors** (same gauge, length, and material), preferably in a shielded, twisted multi-conductor cable.
- Ground the cable shield at **one point** (commonly at the panel or module) unless the manufacturer specifies otherwise, and keep shield continuity through junction boxes.
- Protect terminations from moisture and vibration; loose or corroded connections create noise, offsets, and intermittent faults.

#### Panel and Module

- Mount thermocouple input modules **away from heat sources and drafts** so the cold-junction sensor represents the terminal temperature.
- Use the **vendor's terminal block or connector** and keep any cover or thermal shield in place.
- Allow the module to **warm up** before precision measurement or calibration.

### Program-Level Considerations

#### Sensor Response Time

Temperature sensors and their wells behave approximately as first-order lags. The **time constant** depends on the sheath diameter, thermowell, fill, and the medium (much shorter in fast-moving liquid than in still air). A thermowell can add several seconds to tens of seconds of lag. The sensor lag appears inside any temperature control loop and should be considered during PID tuning; using a slower sensor than the process requires limits achievable control performance no matter how accurate the reading is.

#### Plausibility and Rate Checks

- Check for **rate-of-change** limits consistent with physical reality; an implausible jump indicates a wiring fault, a loose connection, or noise.
- Compare **redundant sensors** and alarm on deviation to detect drift or failure.
- Combine **module diagnostics** (open wire, overflow, CJC fault) with program-level checks and route them to alarms and the control response (hold last value, switch to manual, trip to a safe state).

**Structured Text: Average of three sensors with faulted-sensor exclusion**

```iecst
Sum := 0.0;  Cnt := 0;
IF NOT FaultA THEN Sum := Sum + TempA; Cnt := Cnt + 1; END_IF;
IF NOT FaultB THEN Sum := Sum + TempB; Cnt := Cnt + 1; END_IF;
IF NOT FaultC THEN Sum := Sum + TempC; Cnt := Cnt + 1; END_IF;

IF Cnt > 0 THEN
    TempAvg   := Sum / INT_TO_REAL(Cnt);
    AvgFault  := FALSE;
ELSE
    AvgFault  := TRUE;              // no valid sensor: hold last value or take safe action
END_IF;
DegradedAlarm := (Cnt > 0) AND (Cnt < 3);
```

Safety-related temperature functions must follow the applicable functional-safety design rules (voting, diagnostics, proof tests), which are more demanding than the simple averaging shown here.

#### Control and Alarm Behavior

- Add **hysteresis and on-delay** to temperature alarms to prevent chatter from noise.
- Use **derivative filtering** in PID loops on temperature signals.
- For fast heater-control applications, consider fast-response sensors and module settings that give a suitable update rate.

### Calibration and Verification

#### Thermocouple Inputs

1. **Electrical simulation:** Use a thermocouple calibrator that sources a voltage corresponding to the temperature for the configured type, connected with the correct **thermocouple-type connector or wire** (or with the calibrator's own compensation) so the module's cold-junction compensation works as in service. Sourcing millivolts through copper leads can produce errors unless the calibrator compensates for the terminal temperature.
2. **Physical comparison:** Place the sensor and a reference thermometer in a dry-block calibrator or a stirred bath and compare readings at several points across the range.
3. Check **CJC accuracy** by comparing the module's reported cold-junction temperature (if accessible) to a reference reading at the terminals.
4. Test the **burnout response** by disconnecting the sensor and verifying the diagnostic and the configured upscale/downscale behavior.

#### RTD Inputs

1. **Electrical simulation:** Use a decade resistance box or RTD simulator set to the Pt100 resistance at each test temperature (for example 100.00 Ω for 0 °C, 138.51 Ω for 100 °C). Connect it using the **same 3-wire or 4-wire arrangement** as in service, and account for lead resistance in the test connection.
2. **Physical comparison:** Compare against a calibrated reference thermometer in a bath or dry block.
3. Test **open and short conditions** to confirm diagnostics.

#### Example: RTD Loop Check

| Test point (°C) | Simulator resistance (Ω) | Expected reading (°C) | Module reading (°C) | Error (°C) |
| --- | --- | --- | --- | --- |
| 0 | 100.00 | 0.0 | 0.1 | +0.1 |
| 100 | 138.51 | 100.0 | 100.1 | +0.1 |
| 200 | 175.86 | 200.0 | 200.3 | +0.3 |
| 300 | 212.05 | 300.0 | 300.4 | +0.4 |

The error grows with temperature, suggesting a small gain error; compare with the tolerance requirement (for example ±0.5 °C) and follow the module's calibration procedure, or investigate lead resistance, terminal connections, and simulator settings before adjusting anything. Record **as-found** and **as-left** data.

**Key Points**

- Loop checks with simulators verify the module, wiring, and scaling but **not the sensor**; sensor verification requires a physical comparison with a reference.
- For thermocouples, **drift is often at the sensor**, so periodic replacement or comparison against a reference is common practice in high-temperature service.
- Document any offset trim applied for CJC or channel offsets.

### Signal Processing Chain in a Thermocouple Channel

```mermaid
flowchart LR
    A[Thermocouple emf plus noise] --> B[Input protection and filtering]
    B --> C[Amplifier and ADC]
    D[CJC sensor on terminal block] --> E[Cold-junction temperature]
    E --> F[Convert to compensation voltage]
    C --> G[Add compensation voltage]
    F --> G
    G --> H[Linearization: polynomial or table]
    H --> I[Digital filter and scaling to units]
    I --> J[Diagnostics: open wire, range, CJC]
    J --> K[Value and status to the PLC]
```

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| TC reading pinned high or low, or diagnostic flag set | Open thermocouple, broken wire, loose terminal, burnout setting | Check continuity and terminations; verify the burnout configuration |
| TC reading offset by a few degrees | CJC error, terminal gradients, wrong TC type configured, wrong extension wire or polarity | Verify the configured type; check wire type and polarity; shield the terminals from heat and drafts; allow warm-up |
| TC reading changes when panel door opens or heat load changes | Terminal block temperature gradients | Relocate the module away from heat sources; add thermal shielding; use a remote CJC or transmitter |
| TC reading wrong by an amount that varies with temperature | Wrong thermocouple type selected or non-standard alloy | Confirm the type; check the sensor tag and wire color code (mind ANSI versus IEC) |
| Erratic or noisy TC values | EMI, grounded junction on a noisy process, ground loop, poor shielding | Use an ungrounded junction or isolated channel; improve shielding and grounding; enable the 50/60 Hz filter |
| Multiple TCs interfere or read incorrectly | Grounded junctions on a common vessel with non-isolated inputs | Use isolated channels or ungrounded junctions |
| RTD reading too high by a fixed offset | Lead resistance in 2-wire connection, wrong wiring mode configured | Use 3- or 4-wire; verify the module wiring configuration |
| RTD reading drifts slightly with cable temperature | Mismatched lead resistances in 3-wire | Use identical leads of equal length; check terminations |
| RTD reading pegged high | Open sensor or lead | Check continuity of each lead; verify sensor resistance at a known temperature |
| RTD reading pegged low or negative | Short circuit or wrong RTD type configured | Measure resistance; check wiring and configuration |
| RTD reading wrong across the range | Wrong temperature coefficient (for example 0.00392 versus 0.00385) or wrong R0 | Configure the correct RTD type |
| RTD reading slightly high in still air | Self-heating | Reduce excitation current if configurable; improve thermal contact or use a sensor with a better dissipation constant |
| Values jump between two levels | Loose connection, intermittent open, corroded terminals | Re-terminate and inspect connections |
| Slow response, sluggish control | Thermowell lag, large sheath, heavy filtering | Use a smaller sheath or better thermal contact; reduce filtering; retune the control loop |
| Values stuck after a channel is reconfigured | Filter state or held last-good value in program | Reset filters after configuration changes and after fault recovery |
| Module reports CJC fault | CJC sensor failure or terminal block problem | Reseat or replace the terminal block; check for damage |

### Design Best Practices

- Choose the **sensor type from the range, accuracy, stability, response time, and environment** rather than defaulting to one type everywhere.
- Prefer **RTDs (3- or 4-wire) for accuracy and stability** at moderate temperatures, and **thermocouples for high temperature, fast response, or rugged service**.
- For thermocouples, use **matched extension wire and connectors**, honor polarity, and treat the **terminal block as an isothermal instrument**, shielded from heat sources and drafts.
- Use **isolated input channels** or ungrounded junctions when grounded processes and multiple sensors are involved.
- For long or noisy runs, use **head-mounted transmitters** to convert to 4–20 mA near the sensor.
- Use **three or four identical leads** for RTDs, and keep lead resistance low relative to the sensor resistance (Pt1000 reduces the effect).
- **Match the configured sensor type, wiring mode, temperature coefficient, units, and burnout direction** to the actual installation.
- Confirm the module's **data format, decimal scaling, and fault codes** from the documentation and handle them explicitly in the program.
- Combine module diagnostics with **plausibility, rate-of-change, and redundancy checks**.
- Account for **sensor and thermowell response time** in control design and loop tuning.
- Verify performance with **loop checks and physical comparison**, record as-found and as-left data, and track drift for interval decisions.
- Keep unused channels **disabled** and label each channel with its sensor type and range.

### Common Pitfalls

- Adding the cold-junction temperature to the converted temperature instead of compensating in the voltage domain.
- Using copper extension wire, unmatched connectors, or reversed polarity on thermocouples.
- Mounting a thermocouple module next to a heat source or in a draft, creating cold-junction errors.
- Selecting the wrong thermocouple type or RTD coefficient in the module configuration.
- Using 2-wire RTD connections over significant distance without lead-resistance correction.
- Using leads of unequal length or gauge on a 3-wire RTD.
- Grounded thermocouple junctions on non-isolated inputs with a grounded process.
- Assuming an integer output is in whole degrees when it is scaled in tenths (or the reverse), or misinterpreting special fault codes as temperatures.
- Ignoring sensor and thermowell lag when tuning a temperature control loop.
- Calibrating a thermocouple loop by injecting millivolts through copper leads without accounting for cold-junction handling.
- Relying on a single sensor for a critical function without diagnostics or redundancy.
- Applying heavy filtering that hides real temperature excursions or delays alarm and trip actions.

### Conclusion

Thermocouples and RTDs both turn temperature into small electrical quantities that require specialized input electronics. Thermocouples offer wide range, rugged construction, and fast response but demand correct wire, careful cold-junction compensation, and low-noise wiring. RTDs offer higher accuracy and stability but require the right lead-wire configuration, controlled excitation, and attention to self-heating. Reliable results come from selecting the sensor for the application, configuring the module to match the sensor and wiring exactly, installing the sensor and cabling with attention to thermal and electrical detail, handling module data formats and diagnostics explicitly in the program, and verifying the complete loop with appropriate references over its life.

**Related Topics**

- Cold-junction compensation and isothermal terminal design
- NIST ITS-90 thermocouple reference functions and polynomial linearization
- Thermowell selection, immersion depth, and process connections
- Head-mounted temperature transmitters and HART configuration
- Signal filtering and noise reduction for low-level analog inputs
- PID control and tuning for temperature loops and heater control
- Analog input calibration and error budgets
- Redundant sensing, voting, and sensor validation
- Hazardous-area temperature measurement (intrinsic safety and barriers)
- Thermistor and other resistance-based sensing