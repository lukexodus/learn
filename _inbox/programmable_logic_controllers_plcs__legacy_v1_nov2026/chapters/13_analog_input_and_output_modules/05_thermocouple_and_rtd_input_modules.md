## Thermocouple and RTD Input Modules


### Overview

Thermocouple and RTD input modules are specialized analog input modules that measure temperature directly from low-level sensors, without requiring an external transmitter. Where a standard 4-20 mA or 0-10 V analog input module expects a conditioned, high-level signal, a temperature input module accepts the sensor's native output (a millivolt-level voltage for a thermocouple, or a resistance for an RTD) and performs the signal conditioning, linearization, and conversion internally.

Each sensor type presents a different measurement challenge:

- A **thermocouple** produces a very small voltage (tens of microvolts per degree Celsius) that depends on the *difference* between the measuring junction and the reference (cold) junction. The module must amplify this tiny signal, measure the reference junction temperature, apply compensation, and linearize the result.
- An **RTD** (Resistance Temperature Detector) changes its electrical resistance with temperature. The module must pass a known excitation current through the sensor, measure the resulting voltage, and account for lead-wire resistance.

The module's output to the PLC is usually a scaled integer (for example, tenths of a degree) or a floating-point value in engineering units, along with diagnostic status bits such as open-circuit, underrange, and overrange.

**Key Points**

- Thermocouples are voltage sources and require cold junction compensation (CJC).
- RTDs are passive resistive sensors and require excitation current and lead-wire compensation.
- Dedicated temperature modules include amplification, filtering, linearization, and diagnostics that standard analog modules lack.
- Module selection depends on sensor type, accuracy, isolation, channel density, and environment.

### Temperature Sensor Fundamentals

#### Why Dedicated Modules Are Used

| Reason | Explanation |
| --- | --- |
| Very low signal level | Thermocouple outputs are in the microvolt to millivolt range, which a standard 0-10 V input cannot resolve |
| Nonlinear response | Both thermocouples and RTDs deviate from a straight line, requiring polynomial or lookup-table linearization |
| Reference junction handling | Thermocouples need a measured reference temperature to produce an absolute reading |
| Lead resistance effects | RTD lead wires add resistance that must be compensated or canceled |
| Open-sensor detection | Burnout detection must be built into the input circuit |
| Noise sensitivity | Low-level signals require strong filtering and common-mode rejection |

#### Signal Path of a Temperature Input Module

```mermaid
flowchart LR
    A["Thermocouple or RTD in the field"] --> B["Terminal block with CJC sensor"]
    B --> C["Input protection and filtering"]
    C --> D["Multiplexer and programmable gain amplifier"]
    D --> E["Analog-to-digital converter: sigma-delta"]
    E --> F["Digital linearization and compensation"]
    F --> G["Scaling, diagnostics, and averaging"]
    G --> H["Backplane or network to PLC CPU"]
```

### Thermocouples

#### Principle of Operation (Seebeck Effect)

When two dissimilar metals are joined at two junctions held at different temperatures, a small voltage develops that depends on the temperature difference between the junctions. This is the Seebeck effect. A first-order approximation of the output is:

$$V \approx S \times (T_{meas} - T_{ref})$$

where $S$ is the Seebeck coefficient (microvolts per degree), $T_{meas}$ is the measuring junction temperature, and $T_{ref}$ is the reference junction temperature. In practice, $S$ is not constant over temperature, so real devices use higher-order polynomial tables (for example, those published in the IEC 60584 and NIST ITS-90 thermocouple references).

Key consequence: a thermocouple does not measure absolute temperature. It measures a temperature *difference*, so the absolute reading requires knowing the temperature at the reference junction.

#### Common Thermocouple Types

| Type | Materials (positive / negative) | Approximate useful range | Approximate sensitivity | Typical notes |
| --- | --- | --- | --- | --- |
| J | Iron / Constantan | -210 to 760 °C | ~50 µV/°C | Common in older plants; iron leg oxidizes at high temperature |
| K | Chromel / Alumel | -200 to 1260 °C | ~41 µV/°C | Most common general-purpose type |
| T | Copper / Constantan | -200 to 370 °C | ~43 µV/°C | Good for low temperatures and moisture |
| E | Chromel / Constantan | -200 to 900 °C | ~68 µV/°C | Highest output among common types |
| N | Nicrosil / Nisil | -200 to 1300 °C | ~39 µV/°C | Better stability than K at high temperature |
| R | Platinum-13% Rhodium / Platinum | 0 to 1480 °C | ~10 µV/°C | High temperature, expensive, low signal |
| S | Platinum-10% Rhodium / Platinum | 0 to 1480 °C | ~10 µV/°C | High temperature, expensive, low signal |
| B | Platinum-30% Rhodium / Platinum-6% Rhodium | 600 to 1700 °C | ~6 µV/°C | Very high temperature; very low output at low temperature |

[Unverified] Ranges and sensitivities are approximate and vary by wire gauge, tolerance class, standard, and manufacturer. Consult the applicable standard and the sensor datasheet for exact limits.

#### Cold Junction Compensation (CJC)

At the module's terminal block, the thermocouple wires connect to copper conductors, forming additional junctions. These terminals act as the reference junction. The module must therefore:

1. Measure the temperature of the terminal block, usually with a thermistor or other sensor embedded in or near the terminals.
2. Convert that temperature to the equivalent thermocouple voltage for the selected type.
3. Add that voltage to the measured thermocouple voltage.
4. Convert the total voltage back to temperature using the thermocouple linearization table.

The compensation is expressed as:

$$V_{total} = V_{measured} + V_{CJC}(T_{ref})$$



$$T_{meas} = f^{-1}(V_{total})$$

where $V_{CJC}(T_{ref})$ is the thermocouple voltage corresponding to the cold junction temperature and $f^{-1}$ is the inverse linearization function.

**Example**

A type K thermocouple is connected to a module whose terminal block is at 25 °C. The module measures 8.137 mV across the input.

- Type K voltage at 25 °C relative to 0 °C: approximately 1.000 mV
- Total voltage: $8.137 + 1.000 = 9.137$ mV
- Type K temperature corresponding to 9.137 mV (referenced to 0 °C): approximately 223 °C

Without compensation, the module would have computed a temperature near 200 °C, yielding an error of roughly 25 °C, which equals the terminal temperature.

[Unverified] The voltage values are rounded for illustration; consult the ITS-90 tables for precision.

#### CJC Implementation Methods

| Method | Description | Typical use |
| --- | --- | --- |
| Internal CJC sensor | Thermistor or semiconductor sensor built into the terminal block | Standard method on most modules |
| External CJC sensor | A separate sensor placed at the terminals and connected to a dedicated input | Remote terminal boxes or special wiring arrangements |
| Isothermal terminal block | Block constructed from high-thermal-conductivity material to equalize temperatures across terminals | Reduces CJC error when terminals have a temperature gradient |
| Fixed reference (ice bath or reference chamber) | Reference junction held at a known temperature | Laboratory and calibration work |

Accuracy of the CJC depends on how well the sensor represents the actual temperature of all terminals. Drafts, nearby heat sources (such as power supplies or drives), and temperature gradients across the terminal block degrade accuracy.

#### Thermocouple Wire and Extension Cable

Thermocouple measuring junctions are often far from the PLC panel. Two cable categories apply:

- **Thermocouple wire:** made of the same alloys as the sensor, which preserves the thermoelectric properties along the entire run.
- **Extension (or compensating) cable:** made of less expensive alloys that match the thermocouple's output over a limited temperature range (usually near ambient). Used for runs from the sensor head to the panel.

Key rules:

- Extension cable must match the thermocouple type and be connected with correct polarity. Reversed polarity causes the reading to move in the wrong direction as temperature changes.
- Color codes differ between standards (for example ANSI/ASTM versus IEC), and mixing them is a frequent source of errors. For example, in the ANSI code the negative lead is red, while in IEC color codes red is typically used for the negative lead of some types but with different overall jacket colors [Unverified: verify the color code for the applicable standard and region].
- Do not splice thermocouple wire with copper conductors in the field, since each transition adds an unintended junction.
- Use thermocouple-rated connectors and terminals made of the matching alloy.

#### Thermocouple Junction Styles

| Junction style | Description | Characteristics |
| --- | --- | --- |
| Grounded | Junction welded to the sheath | Fast response; vulnerable to ground loops and electrical noise |
| Ungrounded | Junction isolated from the sheath | Slower response; better electrical isolation and noise immunity |
| Exposed | Junction protrudes from the sheath | Fastest response; unprotected from process media |

Grounded junctions can create a ground loop when the PLC input is not isolated from ground. Isolated input channels or ungrounded junctions mitigate this problem.

#### Thermocouple Error Sources

- Cold junction measurement error
- Lead wire and connector junctions made of incorrect alloys
- Polarity reversal
- Wire inhomogeneity caused by aging, contamination, or heating in temperature gradients
- Electrical noise (power lines, VFDs, welders)
- Ground loops from grounded junctions
- Shunting: insulation breakdown at high temperature that creates an unintended junction along the wire
- Linearization table mismatch (wrong sensor type selected in the module)
- Sensor tolerance class (manufacturing tolerance of the thermocouple itself)

#### Burnout and Open-Circuit Detection

Thermocouple modules detect an open circuit by injecting a small bias current into the input. If the sensor wire breaks, the bias current drives the input to a full-scale upscale or downscale value. Many modules let the user select the burnout direction:

- **Upscale:** the reading goes to the maximum of the range, which is typically the safe indication for over-temperature protection.
- **Downscale:** the reading goes to the minimum of the range.
- **Last state or fault status only:** depends on the module.

The module also typically sets an open-wire status bit, which the PLC program should use instead of relying on an extreme temperature reading alone.

### RTDs (Resistance Temperature Detectors)

#### Principle of Operation

An RTD's resistance rises with temperature. Platinum is the most common material because of its stability, repeatability, and near-linear response. For platinum, the Callendar-Van Dusen equation describes resistance for temperatures at or above 0 °C:

$$R(T) = R_0 \left(1 + A T + B T^2\right)$$

For temperatures below 0 °C, an additional cubic term is included:

$$R(T) = R_0 \left(1 + A T + B T^2 + C (T - 100) T^3\right)$$

where $R_0$ is the resistance at 0 °C, and $A$, $B$, and $C$ are constants defined by the applicable standard (IEC 60751 for industrial platinum RTDs).

For a standard industrial platinum RTD (alpha = 0.00385 per °C), commonly cited constants are:

- $A = 3.9083 \times 10^{-3}$
- $B = -5.775 \times 10^{-7}$
- $C = -4.183 \times 10^{-12}$

**Example**

A Pt100 sensor ($R_0 = 100\ \Omega$) at 100 °C:

$$R = 100\left(1 + 3.9083\times 10^{-3} \times 100 - 5.775\times 10^{-7} \times 100^2\right)$$



$$R = 100\left(1 + 0.39083 - 0.005775\right) = 138.51\ \Omega$$

This matches the commonly published Pt100 value of 138.51 Ω at 100 °C.

A rough linear approximation near 0 to 100 °C is:

$$\Delta R \approx 0.385\ \Omega/{}^\circ\text{C} \quad (\text{for Pt100})$$

#### Common RTD Types

| Type | Nominal resistance at 0 °C | Typical alpha | Notes |
| --- | --- | --- | --- |
| Pt100 | 100 Ω | 0.00385 | Most common industrial RTD |
| Pt200 | 200 Ω | 0.00385 | Higher resistance, reduced lead-wire sensitivity |
| Pt500 | 500 Ω | 0.00385 | Lower relative lead-wire error |
| Pt1000 | 1000 Ω | 0.00385 | Very low lead-wire sensitivity; common in building automation |
| Pt100 (US) | 100 Ω | 0.00392 | Older US standard; verify before connecting |
| Ni100 / Ni120 | 100 Ω / 120 Ω | ~0.00618 | Nickel RTDs; narrower range, higher sensitivity |
| Cu10 | 10 Ω | ~0.00427 | Copper; used in motor winding temperature monitoring |

[Unverified] Alpha values and standard designations differ by region and manufacturer. The module's sensor type configuration must match the actual RTD curve.

#### Wiring Configurations

Because RTDs have a low resistance (for example, 100 Ω with a sensitivity of 0.385 Ω/°C), the resistance of the lead wires can introduce a significant error. Three wiring configurations address this problem.

##### Two-Wire RTD

The excitation current and the voltage measurement share the same two conductors. The module measures the sensor resistance plus the total resistance of both leads.

$$R_{measured} = R_{RTD} + 2R_{lead}$$

**Example**

A Pt100 connected with 2 Ω of resistance per lead (4 Ω total):

- Resistance error: 4 Ω
- Temperature error: $4 / 0.385 \approx 10.4$ °C

Two-wire connections are acceptable only for short leads or lower-accuracy applications, or when a manual lead-resistance offset is configured.

##### Three-Wire RTD

A third conductor allows the module to measure the lead resistance and subtract it. The method assumes that all three leads have equal resistance.

In a typical implementation, the module measures voltage drops across two different lead combinations and calculates the lead contribution:

$$R_{RTD} = R_{measured} - R_{lead}$$

Three-wire configurations are the most common in industrial applications. They cancel the lead resistance error as long as the leads are matched in length, gauge, and temperature. Residual error remains if the leads have unequal resistance.

##### Four-Wire RTD

Two conductors carry the excitation current, and two separate conductors sense the voltage across the RTD (a Kelvin connection). Since negligible current flows through the sensing leads, the voltage drop across them is nearly zero, and the lead resistance has no effect on the measurement.

$$R_{RTD} = \frac{V_{sense}}{I_{excitation}}$$

Four-wire connections provide the highest accuracy and are used in laboratory measurements and critical processes.

```mermaid
flowchart TD
    subgraph W2["Two-wire"]
        A1["Excitation + sense on same pair"] --> A2["Lead resistance adds directly to reading"]
    end
    subgraph W3["Three-wire"]
        B1["Third wire senses lead resistance"] --> B2["Module subtracts lead contribution; assumes matched leads"]
    end
    subgraph W4["Four-wire"]
        C1["Separate excitation and sense pairs"] --> C2["Lead resistance eliminated from measurement"]
    end
```

| Configuration | Conductors | Lead error compensation | Accuracy | Typical use |
| --- | --- | --- | --- | --- |
| Two-wire | 2 | None (or fixed offset) | Lowest | Short runs, low accuracy needs |
| Three-wire | 3 | Good if leads are matched | Good | Standard industrial |
| Four-wire | 4 | Complete | Highest | Precision and laboratory work |

#### Excitation Current and Self-Heating

The module passes a small current through the RTD to measure its resistance. This current dissipates power in the sensor and raises its temperature above the process temperature. This effect is called self-heating:

$$P = I^2 R$$



$$\Delta T_{self} = \frac{P}{\delta}$$

where $\delta$ is the dissipation constant of the sensor (in mW per °C), which depends on the sensor construction and the surrounding medium.

**Example**

A Pt100 at 100 °C ($R = 138.51\ \Omega$) with 1 mA excitation:

$$P = (0.001)^2 \times 138.51 = 0.1385\ \text{mW}$$

If the dissipation constant is 10 mW/°C in moving fluid, the self-heating error is about 0.014 °C. In still air, the dissipation constant is much lower and the error is larger. [Inference: the exact dissipation constant depends on the sensor and the medium; consult the manufacturer's data.]

Typical module excitation currents range from a few tens of microamps up to about 1 mA, and some modules offer selectable values. Higher excitation improves the signal-to-noise ratio but increases self-heating. Higher-resistance RTDs (Pt500 and Pt1000) produce larger signals for the same current but also dissipate more power for a given current.

#### RTD Element Construction

| Construction | Description | Characteristics |
| --- | --- | --- |
| Thin-film | Platinum film deposited on a ceramic substrate | Low cost, fast response, good vibration resistance; narrower range than wire-wound |
| Wire-wound | Platinum wire wound on a ceramic or glass core | Wide range and high stability; higher cost |
| Coil element | Wire coil in a ceramic tube | High accuracy and stability; used in higher-grade sensors |

#### RTD Tolerance Classes

IEC 60751 defines tolerance classes for platinum RTDs. Commonly referenced classes include:

| Class | Tolerance (°C) |
| --- | --- |
| AA | ±(0.1 + 0.0017 |t|) |
| A | ±(0.15 + 0.002 |t|) |
| B | ±(0.3 + 0.005 |t|) |
| C | ±(0.6 + 0.01 |t|) |

where $|t|$ is the absolute value of the temperature in °C. [Unverified] Verify the formulas and applicable ranges against the current edition of the standard and the sensor datasheet.

#### RTD Error Sources

- Lead-wire resistance (especially in two-wire and mismatched three-wire connections)
- Self-heating
- Wrong sensor type or alpha value configured in the module
- Moisture ingress that creates leakage paths
- Mechanical strain on thin-film or wire-wound elements
- Noise pickup on long unshielded leads
- Thermal conduction along the sheath (immersion error)
- Sensor tolerance class

### Thermocouple Versus RTD

| Characteristic | Thermocouple | RTD |
| --- | --- | --- |
| Output | Voltage (µV to mV) | Resistance change |
| Typical range | Very wide, up to above 1700 °C | About -200 to 850 °C (platinum, typical) |
| Accuracy | Moderate (often ±1 to ±2 °C or more) | High (often ±0.1 to ±0.5 °C) |
| Stability | Moderate; drift with aging | Excellent |
| Response time | Fast (especially small, exposed junction) | Slower (thin-film types are faster) |
| Linearity | Nonlinear | Nearly linear |
| Cost | Low (base metal) | Higher |
| Excitation | None | Required |
| Cold junction compensation | Required | Not required |
| Lead wire effects | Requires matching extension wire | Lead resistance compensation required |
| Robustness | Rugged; tolerant of vibration and high temperature | Fragile elements; limited by maximum temperature |
| Self-heating | None | Present |

[Inference] These characteristics are generalizations. Individual sensors and installations can differ.

### Module Architecture and Features

#### Analog-to-Digital Conversion

Most thermocouple and RTD modules use sigma-delta ADCs because of their high resolution and strong rejection of line-frequency noise. Resolution is often specified as an effective number of bits (such as 16 bits or 24 bits) or as a temperature resolution (such as 0.1 °C or 0.01 °C).

#### Filtering and Update Time

Digital filtering rejects 50 Hz or 60 Hz power line interference. A longer filter time rejects more noise but slows the update rate. Typical module settings include selectable filter frequencies that notch out 50 Hz, 60 Hz, or both.

The channel update time depends on the filter setting and the number of enabled channels, since channels are typically sampled in sequence through a multiplexer:

$$t_{update} \approx N_{enabled} \times t_{channel}$$

where $N_{enabled}$ is the number of enabled channels and $t_{channel}$ is the conversion time per channel including settling. Disabling unused channels shortens the update cycle.

**Example**

A module needs 60 ms per channel at a 60 Hz filter setting. With 8 channels enabled:

$$t_{update} \approx 8 \times 60 = 480\ \text{ms}$$

With only 4 channels enabled, the update time is about 240 ms. [Inference: actual timing depends on the module design; consult the datasheet.]

#### Isolation

Isolation prevents ground loops and protects the PLC from field-side faults. Modules provide one or more of these:

| Isolation type | Description |
| --- | --- |
| Channel-to-backplane | Separates all field circuits from the PLC logic side |
| Channel-to-channel | Each channel isolated from the others; best for grounded thermocouples at different potentials |
| Group isolation | Channels share a common reference but the group is isolated from the backplane |

Channel-to-channel isolation is valuable when multiple grounded thermocouples are located at different ground potentials, or when sensors are attached to equipment at different voltages.

#### Input Ranges and Sensor Selection

Modules typically accept several sensor types selectable by software configuration:

- Multiple thermocouple types (J, K, T, E, N, R, S, B, and sometimes C)
- Several RTD types (Pt100, Pt200, Pt500, Pt1000, Ni, Cu)
- Raw millivolt inputs (for custom sensors or non-standard thermocouples)
- Raw resistance or ohm inputs (for potentiometers or custom RTDs)

Some modules are dedicated to one family only (thermocouple-only or RTD-only), while others provide universal inputs.

#### Output Data Formats

The module returns data to the PLC in one of several formats. The available options depend on the platform:

| Format | Description |
| --- | --- |
| Engineering units × 10 | Integer where 1 count equals 0.1 °C or 0.1 °F |
| Engineering units × 100 | Integer where 1 count equals 0.01 degree |
| Raw/proportional counts | Full-scale integer range mapped to the sensor range |
| Floating point | Direct real value in engineering units |
| Raw millivolts or ohms | Unlinearized data for custom processing |

**Example**

If a module reports in tenths of a degree and returns the integer 2315, the temperature is:

$$T = \frac{2315}{10} = 231.5\ ^\circ\text{C}$$

#### Temperature Scale Selection

Most modules allow selection of °C or °F. Some also allow Kelvin. The selected scale affects the integer returned to the PLC and any scaling in the program.

#### Diagnostics

| Diagnostic | Description |
| --- | --- |
| Open circuit / wire break | Detected through bias current or lead resistance check |
| Underrange | Measured value is below the sensor or module minimum |
| Overrange | Measured value exceeds the maximum |
| Short circuit | Typically for RTDs when resistance falls near zero |
| CJC fault | Cold junction sensor failure or out-of-range |
| Reference/calibration error | Internal self-calibration problem |
| Power supply fault | Module power outside tolerance |

The PLC program should read these diagnostic bits and respond appropriately (alarm, fallback value, shutdown), rather than treat an extreme temperature reading as valid.

#### Calibration

Many modules perform periodic or continuous autocalibration, measuring internal references to correct offset and gain drift. Some also support user calibration for channel offsets, which is useful to trim out sensor or installation errors. The manufacturer defines recommended calibration intervals and procedures.

### Configuration in the PLC

#### Typical Configuration Parameters

| Parameter | Options |
| --- | --- |
| Sensor type | Thermocouple type or RTD type |
| Temperature units | °C, °F, K |
| Data format | Integer (×10 or ×100), floating point, raw |
| Filter frequency | 10 Hz, 50 Hz, 60 Hz, 250 Hz, and others (varies) |
| Channel enable | Enabled or disabled per channel |
| Wire configuration (RTD) | 2-wire, 3-wire, or 4-wire |
| Burnout direction (TC) | Upscale, downscale, or none |
| Alarm limits | High, low, high-high, low-low (platform dependent) |
| Rate-of-change alarm | Optional on some modules |
| CJC source | Internal or external |

[Unverified] Parameter names, available options, and defaults differ among vendors and module models.

#### Configuration Workflow

```mermaid
flowchart TD
    A["Identify sensor type, range, and wiring"] --> B["Select module with matching sensor support and isolation"]
    B --> C["Install module and wire sensors per the module wiring diagram"]
    C --> D["Add module to hardware configuration in engineering software"]
    D --> E["Set sensor type, units, filter, and wire configuration per channel"]
    E --> F["Download configuration and check module status LEDs"]
    F --> G["Verify readings against a reference thermometer or simulator"]
    G --> H["Add diagnostics handling and scaling in the PLC program"]
```

### Programming Examples

#### Reading a Temperature and Converting to Engineering Units

Assume the module returns an integer in tenths of a degree Celsius.

```iecst
FUNCTION_BLOCK FB_TempInput
VAR_INPUT
    RawTemp    : INT;      // module value, tenths of degree C
    OpenWire   : BOOL;     // module diagnostic bit
    OverRange  : BOOL;
    UnderRange : BOOL;
END_VAR
VAR_OUTPUT
    TempC      : REAL;     // degrees C
    Valid      : BOOL;
    Fault      : BOOL;
END_VAR

Fault := OpenWire OR OverRange OR UnderRange;
Valid := NOT Fault;

IF Valid THEN
    TempC := INT_TO_REAL(RawTemp) / 10.0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| RawTemp | OpenWire | Result TempC | Valid |
| --- | --- | --- | --- |
| 231 | FALSE | 23.1 | TRUE |
| 2315 | FALSE | 231.5 | TRUE |
| 32767 | TRUE | Holds last value | FALSE |

#### Temperature Alarm with Hysteresis

```iecst
FUNCTION_BLOCK FB_TempAlarm
VAR_INPUT
    TempC     : REAL;
    HighLimit : REAL := 80.0;
    Hyst      : REAL := 2.0;
    Valid     : BOOL;
END_VAR
VAR_OUTPUT
    HighAlarm : BOOL;
    Fault     : BOOL;
END_VAR

Fault := NOT Valid;

IF Valid THEN
    IF TempC >= HighLimit THEN
        HighAlarm := TRUE;
    ELSIF TempC <= (HighLimit - Hyst) THEN
        HighAlarm := FALSE;
    END_IF;
ELSE
    HighAlarm := TRUE;   // fail-safe choice: treat invalid sensor as alarm
END_IF;
END_FUNCTION_BLOCK
```

The hysteresis prevents the alarm from chattering when the temperature hovers near the setpoint. Whether an invalid sensor should force an alarm is a design decision that depends on the process's safe state.

#### Averaging for Noise Reduction

When the module filter alone is insufficient, a moving average in the PLC program can further smooth the value at the cost of added lag:

```iecst
FUNCTION_BLOCK FB_MovingAvg
VAR_INPUT
    In : REAL;
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    buf : ARRAY[0..7] OF REAL;
    idx : INT := 0;
    i   : INT;
    sum : REAL;
    init: BOOL := FALSE;
END_VAR

IF NOT init THEN
    FOR i := 0 TO 7 DO
        buf[i] := In;
    END_FOR;
    init := TRUE;
END_IF;

buf[idx] := In;
idx := (idx + 1) MOD 8;

sum := 0.0;
FOR i := 0 TO 7 DO
    sum := sum + buf[i];
END_FOR;
Out := sum / 8.0;
END_FUNCTION_BLOCK
```

#### Software Linearization of Raw RTD Resistance

When a module returns raw resistance, the PLC can compute temperature. For a Pt100 above 0 °C, solving the quadratic Callendar-Van Dusen equation gives:

$$T = \frac{-A + \sqrt{A^2 - 4B\left(1 - \frac{R}{R_0}\right)}}{2B}$$

```iecst
FUNCTION Pt100_Temp : REAL
VAR_INPUT
    R : REAL;   // measured resistance in ohms
END_VAR
VAR CONSTANT
    R0 : REAL := 100.0;
    A  : REAL := 3.9083E-3;
    B  : REAL := -5.775E-7;
END_VAR
VAR
    disc : REAL;
END_VAR

disc := A*A - 4.0*B*(1.0 - R/R0);
IF disc >= 0.0 THEN
    Pt100_Temp := (-A + SQRT(disc)) / (2.0*B);
ELSE
    Pt100_Temp := 0.0;
END_IF;
END_FUNCTION
```

This applies only for resistances corresponding to 0 °C and above. Below 0 °C, an iterative or polynomial approximation must be used. [Unverified] Always verify the result against reference tables.

**Example**

For $R = 138.51\ \Omega$:

$$1 - \frac{138.51}{100} = -0.3851$$



$$T = \frac{-0.0039083 + \sqrt{(0.0039083)^2 - 4(-5.775\times10^{-7})(-0.3851)}}{2(-5.775\times10^{-7})} \approx 100\ ^\circ\text{C}$$

### Graphical Summary

The following illustration contrasts the three RTD wiring configurations and their lead-resistance handling.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>RTD Wiring Configurations (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">RTD Wiring Configurations (svg_diagram)</text>

<text x="125" y="58" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Two-wire</text>

<rect x="30" y="80" width="50" height="170" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="55" y="170" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Module</text>

<line x1="80" y1="110" x2="170" y2="110" stroke="`#d9480f`" stroke-width="2" />

<line x1="80" y1="220" x2="170" y2="220" stroke="`#d9480f`" stroke-width="2" />

<rect x="170" y="110" width="30" height="110" fill="none" stroke="`#1971c2`" stroke-width="2" />

<text x="185" y="170" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">RTD</text>

<text x="125" y="275" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Lead error included</text>

<text x="380" y="58" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Three-wire</text>

<rect x="285" y="80" width="50" height="170" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="310" y="170" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Module</text>

<line x1="335" y1="100" x2="425" y2="100" stroke="`#d9480f`" stroke-width="2" />

<line x1="335" y1="160" x2="425" y2="160" stroke="`#2f9e44`" stroke-width="2" />

<line x1="335" y1="230" x2="425" y2="230" stroke="`#d9480f`" stroke-width="2" />

<line x1="425" y1="100" x2="425" y2="160" stroke="`#d9480f`" stroke-width="2" />

<rect x="425" y="160" width="30" height="70" fill="none" stroke="`#1971c2`" stroke-width="2" />

<text x="440" y="200" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">RTD</text>

<text x="380" y="275" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Lead error subtracted</text>

<text x="635" y="58" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Four-wire</text>

<rect x="540" y="80" width="50" height="170" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="565" y="170" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Module</text>

<line x1="590" y1="100" x2="680" y2="100" stroke="`#d9480f`" stroke-width="2" />

<line x1="590" y1="130" x2="680" y2="130" stroke="`#2f9e44`" stroke-width="2" />

<line x1="590" y1="200" x2="680" y2="200" stroke="`#2f9e44`" stroke-width="2" />

<line x1="590" y1="230" x2="680" y2="230" stroke="`#d9480f`" stroke-width="2" />

<line x1="680" y1="100" x2="680" y2="130" stroke="`#d9480f`" stroke-width="2" />

<line x1="680" y1="200" x2="680" y2="230" stroke="`#d9480f`" stroke-width="2" />

<rect x="680" y="130" width="30" height="70" fill="none" stroke="`#1971c2`" stroke-width="2" />

<text x="695" y="170" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">RTD</text>

<text x="635" y="275" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Lead error eliminated</text>

<text x="380" y="310" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Orange: current-carrying leads | Green: voltage-sensing leads</text>

</svg>

### Installation and Wiring Best Practices

#### General

- Use shielded twisted-pair cable for thermocouple and RTD signals. Use shielded cable with matched conductors for 3-wire and 4-wire RTDs.
- Ground the shield at one end only, usually at the panel, unless the manufacturer specifies otherwise.
- Keep sensor cables separated from power cables, motor leads, and VFD outputs. Cross them at right angles where unavoidable.
- Keep wire lengths as short as practical, particularly for 2-wire RTDs.
- Protect terminal blocks from drafts and nearby heat sources, which affect CJC accuracy on thermocouple modules.
- Allow the module to reach thermal equilibrium after power-up before expecting full accuracy. A warm-up period of tens of minutes is commonly recommended [Unverified: confirm in the module documentation].

#### Thermocouple-Specific

- Match the extension wire to the thermocouple type and observe polarity.
- Use thermocouple-grade connectors, not standard copper connectors.
- Avoid unnecessary junctions or splices.
- Consider ungrounded junctions or isolated input channels when electrical noise or ground loops are a concern.

#### RTD-Specific

- Use identical wire gauge, length, and material for all leads in a 3-wire connection.
- Do not connect a 3-wire or 4-wire sensor to a 2-wire channel without checking how the module handles the extra conductors and jumper requirements.
- Verify the RTD type and alpha value before configuring the module.
- Where the sensor and module support it, keep excitation current low enough to avoid self-heating errors.

#### Alternative: Head-Mounted Temperature Transmitters

Instead of wiring the raw sensor to the PLC, a head-mounted or DIN-rail temperature transmitter can be installed near the sensor to convert the thermocouple or RTD signal into a 4-20 mA current. The PLC then uses a standard analog current input module. This arrangement offers benefits such as improved noise immunity over long distances, HART diagnostics, and standardization of the I/O hardware, but adds the cost and maintenance of the transmitters.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Reading at maximum or minimum of range | Open sensor or broken wire | Check continuity at the sensor and terminals; read open-circuit diagnostic |
| Thermocouple reads too low or too high by a roughly constant offset | CJC error, drafts at terminal block, wrong thermocouple type configured | Verify CJC sensor, shield the terminals from air flow, confirm type setting |
| Thermocouple reading moves opposite to the real temperature | Reversed polarity | Check polarity at all terminals and connectors |
| Temperature reading is off by a large percentage | Wrong sensor type configured | Confirm sensor type in module settings and in hardware |
| RTD reads consistently high | Lead-wire resistance in a 2-wire or mismatched 3-wire connection | Switch to 3-wire or 4-wire, use matched leads, or enter an offset |
| RTD reads very low or negative | Short circuit in the sensor or wiring | Check resistance with a multimeter with the sensor disconnected |
| Reading jumps or fluctuates | Electrical noise, poor shield termination, loose connection | Improve shielding and grounding, retighten terminals, increase filter time |
| Reading drifts slowly over time | Sensor aging, moisture, thermocouple inhomogeneity | Replace or recalibrate the sensor; check for moisture ingress |
| Several thermocouples on one module disturb each other | Grounded junctions at different potentials on a non-isolated module | Use ungrounded junctions or channel-isolated modules |
| Update time is too slow | Too many channels enabled or filter time too long | Disable unused channels, shorten filter time within noise limits |

#### Bench Verification Methods

- **Thermocouple:** Use a calibrated thermocouple simulator or a precision millivolt source to inject a known voltage with the correct CJC handling. Compare the PLC reading with the expected temperature.
- **RTD:** Substitute a precision resistor decade box for the sensor and compare readings at several points (for example 100 Ω, 138.51 Ω, and 175.86 Ω for a Pt100, corresponding to roughly 0 °C, 100 °C, and 200 °C).
- **In situ:** Compare the reading to a calibrated reference thermometer placed next to the sensor in a stable temperature environment such as a dry-block calibrator.

### Selection Guidelines

1. **Temperature range.** Above roughly 850 °C, thermocouples are generally the only practical option; below that, RTDs are strong candidates.
2. **Accuracy and stability.** RTDs are usually preferred when high accuracy and long-term stability are required.
3. **Response time.** Small-diameter thermocouples respond faster than most RTDs.
4. **Environment.** Thermocouples tolerate vibration and high temperature better than most RTD elements.
5. **Distance to the PLC.** For long runs, consider a head-mounted transmitter or a high-resistance RTD (Pt500 or Pt1000) with a 3-wire or 4-wire connection.
6. **Number of channels and cost.** Modules with higher channel density are economical for many sensors; per-channel isolation raises cost but is valuable for grounded sensors.
7. **Isolation needs.** Select channel-to-channel isolation where grounded thermocouples or electrically noisy environments are expected.
8. **Hazardous areas.** Intrinsically safe barriers or isolators may be required between the sensors and the module; they introduce additional error and series resistance that must be accounted for.
9. **Compatibility.** Ensure the module supports the exact sensor curves (for example Pt100 at alpha 0.00385 versus 0.00392) used in the plant.

### Common Pitfalls

- **Selecting the wrong sensor type or alpha curve** in the module configuration.
- **Ignoring CJC effects** by placing the terminal block near heat sources or in drafty locations.
- **Using copper wire for thermocouple runs**, which introduces unintended reference junctions.
- **Reversing thermocouple polarity** or mixing color codes between standards.
- **Using 2-wire RTD connections over long runs** without compensation.
- **Using mismatched leads in 3-wire RTD connections**, leaving residual error.
- **Grounding both ends of the shield**, producing ground loops.
- **Treating open-wire readings as valid temperatures** instead of checking diagnostic bits.
- **Enabling all channels when only a few are used**, unnecessarily slowing the update time.
- **Setting excessive averaging or filtering** that delays the response to real temperature changes in control loops.
- **Not verifying the module's output data format** (for example tenths of a degree versus whole degrees), leading to a tenfold scaling error.
- **Expecting full accuracy immediately after power-up**, before the module and terminal block reach thermal equilibrium.

**Conclusion**

Thermocouple and RTD input modules provide direct, cost-effective temperature measurement by handling the signal conditioning that low-level temperature sensors require. For thermocouples, the module amplifies microvolt-level signals, measures the cold junction temperature, and applies compensation and linearization. For RTDs, it supplies excitation current, compensates for lead-wire resistance according to the 2-wire, 3-wire, or 4-wire connection, and linearizes the resistance-to-temperature relationship. Reliable results depend on correct sensor type configuration, proper wire and extension cable selection, appropriate isolation, careful installation and shielding, and diagnostic handling in the PLC program. Choosing between thermocouples and RTDs depends on the required temperature range, accuracy, stability, response time, and environment, while head-mounted transmitters offer an alternative when long distances or standardization favor a 4-20 mA interface.

**Related Topics**

- Two-wire, three-wire, and four-wire transmitters and 4-20 mA loop-powered temperature transmitters
- Analog-to-digital conversion, resolution, and sigma-delta converters
- Analog input scaling, engineering units, and linearization in PLC programs
- Thermistor inputs and NTC/PTC sensor characteristics
- Signal isolators, intrinsic safety barriers, and loop isolation
- Noise filtering, shielding, and grounding for low-level analog signals
- Calibration procedures and traceability for temperature measurement systems
- PID temperature control loops and autotuning
- Alarm management, rate-of-change monitoring, and sensor fault handling
- Temperature measurement standards: IEC 60584, IEC 60751, and ITS-90
- Wireless and fieldbus temperature sensors (IO-Link, HART, WirelessHART)