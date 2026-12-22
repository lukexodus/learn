## Analog Signal Types

### Overview

An **analog signal** is a continuously variable electrical quantity (voltage, current, resistance, or a small thermoelectric EMF) whose magnitude is proportional to a physical process variable such as temperature, pressure, flow, level, position, or weight. A PLC **analog input (AI) module** digitizes these signals with an analog-to-digital converter (ADC). An **analog output (AO) module** converts digital values to analog signals with a digital-to-analog converter (DAC) to drive actuators such as control valves, variable frequency drives (VFDs), and I/P converters.

Choosing the correct signal type determines wiring, accuracy, noise immunity, cable length limits, fault detection capability, and which module and configuration parameters must be used.

**Key Points**

- Analog signals fall into two broad families: **standardized process signals** (voltage and current, usually from transmitters) and **direct sensor signals** (thermocouple, RTD, resistance, strain gauge bridge) that need specialized input modules.
- **Current loops (4–20 mA)** are the dominant industrial standard because they resist noise and cable resistance and provide a "live zero" for fault detection.
- **Voltage signals (0–10 V)** are simple and low cost but suit short, low-noise runs.
- Ranges, resolution, and raw-count encodings are manufacturer- and module-specific. Always confirm them against the module datasheet.

### Taxonomy of Analog Signal Types

```mermaid
flowchart TD
    A["PLC Analog Signals"] --> B["Standardized Process Signals"]
    A --> C["Direct Sensor Signals"]
    A --> D["Digital Overlay on Analog"]
    B --> B1["Voltage"]
    B --> B2["Current"]
    B1 --> B1a["Unipolar: 0-10 V, 0-5 V, 1-5 V, 2-10 V"]
    B1 --> B1b["Bipolar: +/-10 V, +/-5 V"]
    B2 --> B2a["4-20 mA live zero"]
    B2 --> B2b["0-20 mA"]
    B2 --> B2c["+/-20 mA"]
    C --> C1["Thermocouple mV"]
    C --> C2["RTD resistance"]
    C --> C3["Thermistor resistance"]
    C --> C4["Resistance / Potentiometer"]
    C --> C5["Strain gauge / load cell mV/V"]
    D --> D1["HART over 4-20 mA"]
```

### Voltage Signals

Voltage signals encode the process variable as a voltage level between two conductors.

#### Common Voltage Ranges

| Range | Type | Notes |
| --- | --- | --- |
| 0–10 V | Unipolar | Most common voltage range; no live zero |
| 0–5 V | Unipolar | Legacy and instrumentation use |
| 1–5 V | Unipolar, live zero | Equivalent to 4–20 mA across a 250 Ω resistor |
| 2–10 V | Unipolar, live zero | Allows detection of a broken wire (0 V reading) |
| ±10 V | Bipolar | Used for servo/drive references and bidirectional quantities |
| ±5 V | Bipolar | Less common |
| ±50 mV, ±100 mV, ±1 V | Low-level | Typically via a specialized or multi-range module |

#### Characteristics

- **Input impedance:** voltage inputs present a high impedance (commonly in the range of hundreds of kΩ to several MΩ, module-dependent), so they draw negligible current from the source.
- **Parallel connection:** one voltage source can feed multiple high-impedance inputs in parallel, for example a drive and a PLC monitoring the same signal.
- **Susceptibility:** voltage signals are affected by cable resistance (when the source impedance is non-negligible), electromagnetic interference (EMI), and ground potential differences.
- **Fault detection:** 0–10 V cannot distinguish a true 0% reading from an open circuit or failed device, because both read about 0 V. Live-zero voltage ranges (1–5 V, 2–10 V) avoid this ambiguity.

**Output**: the voltage divider effect of source impedance $R_s$, cable resistance $R_c$, and module input impedance $R_{in}$:

$$V_{in} = V_s \cdot \frac{R_{in}}{R_{in} + R_s + R_c}$$

With $R_{in}$ much larger than $R_s + R_c$, the error is small. The dominant real-world errors are usually noise pickup and ground offsets, not cable resistance.

**Typical applications:** VFD speed references (0–10 V), short runs inside a control cabinet, potentiometer-style setpoints, and some HVAC actuators.

### Current Signals

Current signals encode the process variable as the magnitude of a current flowing through a series loop. The loop current is the same at every point in the circuit, regardless of series resistance (within the source's compliance limit).

#### Common Current Ranges

| Range | Live Zero | Notes |
| --- | --- | --- |
| 4–20 mA | Yes | Industry standard for transmitters and valve positioners |
| 0–20 mA | No | Used where fault discrimination is not required |
| ±20 mA | No | Bidirectional, less common |

#### Why 4–20 mA Dominates

1. **Live zero:** 4 mA represents 0% of span, so a reading near 0 mA means a wire break, a power failure, or a dead transmitter, not a valid measurement.
2. **Two-wire power and signal:** a loop-powered transmitter takes both its power and its signal path from the same two wires, typically from a 24 VDC loop supply.
3. **Noise immunity:** current is largely unaffected by series wire resistance, and low-impedance receivers shunt induced noise voltages.
4. **Long cable runs:** distance is limited by loop compliance (supply voltage minus voltage drops), not by signal degradation, so runs of hundreds of meters are common.
5. **Standardization:** it is supported by virtually all transmitters, positioners, and indicators. The related international standards are the IEC 60381 series and ANSI/ISA-50.00.01 (verify the current edition for your project).

#### 4–20 mA Loop Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" width="640" height="290" font-family="Arial, Helvetica, sans-serif">
<title>4–20 mA Two-Wire Current Loop (svg_diagram)</title>
<rect width="640" height="290" fill="#ffffff" />
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">4–20 mA Two-Wire Current Loop (svg_diagram)</text>
<rect x="40" y="110" width="110" height="80" fill="#eaf2fb" stroke="#1f4e79" stroke-width="2" />
<text x="95" y="145" text-anchor="middle" font-size="13" fill="#111111">24 VDC</text>
<text x="95" y="163" text-anchor="middle" font-size="13" fill="#111111">Loop Supply</text>
<rect x="250" y="40" width="140" height="50" fill="#e8f6ec" stroke="#1e7b3a" stroke-width="2" />
<text x="320" y="62" text-anchor="middle" font-size="13" fill="#111111">2-Wire Transmitter</text>
<text x="320" y="79" text-anchor="middle" font-size="11" fill="#111111">(loop-powered)</text>
<rect x="250" y="215" width="140" height="50" fill="#fdf3e1" stroke="#b9770e" stroke-width="2" />
<text x="320" y="236" text-anchor="middle" font-size="13" fill="#111111">PLC AI Module</text>
<text x="320" y="253" text-anchor="middle" font-size="11" fill="#111111">shunt, e.g. 250 Ω</text>
<polyline points="95,110 95,65 250,65" fill="none" stroke="#111111" stroke-width="2" />
<polyline points="390,65 520,65 520,150" fill="none" stroke="#111111" stroke-width="2" />
<polyline points="520,150 520,240 390,240" fill="none" stroke="#111111" stroke-width="2" marker-start="none" />
<line x1="520" y1="95" x2="520" y2="125" stroke="#c0392b" stroke-width="2" marker-end="url(#arr)" />
<polyline points="250,240 95,240 95,190" fill="none" stroke="#111111" stroke-width="2" />
<text x="530" y="112" font-size="12" fill="#c0392b">I = 4–20 mA</text>
<text x="105" y="58" font-size="12" fill="#111111">+</text>
<text x="105" y="232" font-size="12" fill="#111111">−</text>
<text x="232" y="58" font-size="12" fill="#111111">+</text>
<text x="232" y="232" font-size="12" fill="#111111">+</text>
</svg>

#### Loop Wiring Variants

| Variant | Power Source | Wires | Typical Use |
| --- | --- | --- | --- |
| 2-wire (loop-powered, "passive") | External loop supply drives the transmitter | 2 | Most field transmitters |
| 3-wire | Separate power conductor; signal and power share a common return | 3 | Some analyzers and active sensors |
| 4-wire (active, "sourcing") | Device has its own power and sources the loop current | 4 | Flow meters, analyzers, and devices with a separate power supply |

PLC AI channels are commonly offered as **2-wire** (the module supplies loop power), **4-wire** (the module expects an active source), or both through different terminals or configuration. Mixing up sourcing and sinking topologies is a common commissioning error, so verify against the module datasheet.

#### Loop Compliance and Maximum Resistance

The loop must keep enough voltage across the transmitter at the maximum current (20 mA):

$$R_{max} = \frac{V_{supply} - V_{min,tx}}{0.020\,\text{A}}$$

**Example**

A loop uses a 24 V supply. The transmitter requires at least 12 V at its terminals. The loop contains a 250 Ω shunt and 20 Ω of total cable resistance.

$$R_{max} = \frac{24 - 12}{0.020} = 600\,\Omega$$



$$R_{loop} = 250 + 20 = 270\,\Omega \le 600\,\Omega$$

The voltage across the transmitter at 20 mA is $24 - (0.020 \times 270) = 18.6$ V, which exceeds 12 V, so the loop is within compliance.

#### Current-to-Engineering-Units Scaling

For a 4–20 mA signal spanning an engineering range:

$$EU = EU_{min} + \frac{I - 4}{16}\left(EU_{max} - EU_{min}\right)$$

**Example**

A pressure transmitter spans 0–10 bar. The measured loop current is 12 mA.

$$EU = 0 + \frac{12 - 4}{16}(10 - 0) = 5\,\text{bar}$$

#### NAMUR NE43 Fault Signaling

NAMUR NE43 is a widely used recommendation for 4–20 mA devices. Commonly cited values are:

| Region | Current |
| --- | --- |
| Fail-low (alarm) | ≤ 3.6 mA |
| Measurement range (valid) | 3.8 mA to 20.5 mA |
| Fail-high (alarm) | ≥ 21 mA |

Verify the exact thresholds the transmitter and the PLC module support, as implementations vary.

#### Current Signal Resolution

The resolution of a converter with $N$ bits across a 16 mA span (4–20 mA) is approximately:

$$LSB \approx \frac{16\,\text{mA}}{2^N}$$

| ADC Resolution | Approx. Step Over 16 mA Span |
| --- | --- |
| 12-bit | 3.9 µA |
| 14-bit | 0.98 µA |
| 16-bit | 0.24 µA |

Effective accuracy also depends on module specifications (linearity, temperature drift, noise), not just bit depth.

#### HART Overlay

**HART** (Highway Addressable Remote Transducer) superimposes a low-amplitude frequency-shift-keyed (FSK) digital signal on the 4–20 mA loop. It uses approximately 1200 Hz for a logical 1 and 2200 Hz for a logical 0, at roughly ±0.5 mA. Because the FSK signal averages to zero, the DC analog value is not disturbed. This allows device configuration and diagnostics over the same two wires. Standard PLC analog modules read only the analog component. HART-capable modules or external HART multiplexers/gateways are needed to access the digital data.

### Direct Sensor Signals

Some sensors connect directly to specialized PLC analog input modules without a transmitter. The module supplies excitation (when required), conditions the very small signal, and linearizes it.

#### Thermocouple (TC) Inputs

A **thermocouple** consists of two dissimilar metals joined at a measuring junction. The Seebeck effect produces a millivolt-level EMF proportional to the temperature difference between the measuring junction and the reference ("cold") junction.

| Type | Positive / Negative Materials | Approx. Range (°C) | Notes |
| --- | --- | --- | --- |
| J | Iron / Constantan | −210 to 1200 | Common in older installations; iron oxidizes at high temperature |
| K | Chromel / Alumel | −270 to 1372 | General-purpose, most popular |
| T | Copper / Constantan | −270 to 400 | Good at low temperatures and cryogenics |
| E | Chromel / Constantan | −270 to 1000 | High output per °C |
| N | Nicrosil / Nisil | −270 to 1300 | Improved stability over K at high temperature |
| R | Pt-13%Rh / Pt | −50 to 1768 | High temperature, low output |
| S | Pt-10%Rh / Pt | −50 to 1768 | High temperature, low output |
| B | Pt-30%Rh / Pt-6%Rh | approx. 0 (practical ≥ 250) to 1820 | Very low output at low temperatures |

(Ranges are nominal values from common reference tables such as IEC 60584. Actual usable limits depend on wire gauge, insulation, and the module.)

**Key characteristics:**

- **Output level:** a few tens of µV per °C. Type K is approximately 41 µV/°C near room temperature.
- **Cold-junction compensation (CJC):** the module measures the temperature at its own terminal block (usually with an internal sensor) and adds the equivalent EMF so the result reflects the true measuring-junction temperature.
- **Wire:** use matching thermocouple or extension-grade wire all the way to the terminals. Copper wire introduces additional junctions and errors. Color codes differ between standards (for example, ANSI and IEC).
- **Burnout detection:** modules commonly provide configurable upscale or downscale behavior on open thermocouple detection.
- **Isolation:** grounded junctions can create ground loops. Isolated channels or ungrounded junctions mitigate this.

**Example**

A type K thermocouple measures a furnace at 100 °C, and the module's terminals are at 25 °C. The thermocouple's EMF relative to a 0 °C reference at 100 °C is about 4.096 mV, and at 25 °C it is about 1.00 mV.

- Voltage actually appearing at the terminals ≈ 4.096 − 1.00 = 3.096 mV
- The module adds the CJC equivalent (≈ 1.00 mV) to get ≈ 4.096 mV
- It then converts this to 100 °C using the type K reference polynomial or table

#### RTD Inputs

A **Resistance Temperature Detector (RTD)** is a metal element whose resistance rises predictably with temperature. The most common is the platinum **Pt100** (100 Ω at 0 °C) with the IEC 60751 temperature coefficient $\alpha = 0.00385\,\Omega/\Omega/°C$. Variants include Pt1000, Ni120, and Cu10.

For $T \ge 0\,°C$ the Callendar–Van Dusen equation simplifies to:

$$R(T) = R_0\left(1 + AT + BT^2\right)$$

with $A = 3.9083 \times 10^{-3}$ and $B = -5.775 \times 10^{-7}$. For $T < 0\,°C$ an additional term applies:

$$R(T) = R_0\left[1 + AT + BT^2 + C(T - 100)T^3\right]$$

with $C = -4.183 \times 10^{-12}$.

**Example**

| Temperature | Pt100 Resistance |
| --- | --- |
| 0 °C | 100.00 Ω |
| 100 °C | 138.51 Ω |
| 200 °C | 175.86 Ω |

Sensitivity is roughly 0.385 Ω/°C near 0 °C.

**Wiring configurations:**

| Config | Lead Compensation | Notes |
| --- | --- | --- |
| 2-wire | None | Lead resistance adds directly to the reading |
| 3-wire | Partial (assumes equal leads) | Most common industrial choice |
| 4-wire | Full | Highest accuracy, separate current and sense pairs |

**Example (2-wire lead error)**

Two leads of 0.5 Ω each add 1.0 Ω to the measured resistance:

$$\Delta T \approx \frac{1.0\,\Omega}{0.385\,\Omega/°C} \approx 2.6\,°C$$

RTD modules apply a small excitation current, typically on the order of 1 mA or less (module-dependent), to limit self-heating.

#### Thermistor Inputs

**Thermistors** are semiconductor devices with large, nonlinear resistance changes. Negative Temperature Coefficient (NTC) types are the most common. The Steinhart–Hart equation models their behavior:

$$\frac{1}{T} = a + b\ln R + c(\ln R)^3$$

where $T$ is in kelvin and $a$, $b$, $c$ are device-specific coefficients. They offer high sensitivity over narrow ranges, but are less standardized than RTDs. Support depends on the module, and many general-purpose PLC modules do not support thermistors natively.

#### Resistance and Potentiometer Inputs

Some modules measure resistance directly (for example 0–150 Ω, 0–600 Ω, or higher ranges). These support position sensors, potentiometric level senders, and slidewire feedback.

#### Millivolt and Strain Gauge / Load Cell Inputs

Low-level millivolt ranges (for example ±25 mV, ±50 mV, ±100 mV) support shunts, load cells, and other low-output sensors. A **load cell** is a Wheatstone bridge whose output scales with the excitation voltage:

$$V_{out} = S \cdot V_{exc} \cdot \frac{W}{W_{FS}}$$

where $S$ is the sensitivity (mV/V), $V_{exc}$ is the excitation voltage, and $W/W_{FS}$ is the fraction of full-scale load.

**Example**

A load cell has $S = 2\,\text{mV/V}$ and $V_{exc} = 10\,\text{V}$, so full-scale output is 20 mV. At 50% load, $V_{out} = 10$ mV. This requires a module or signal conditioner with a suitable mV range and stable excitation (or a ratiometric measurement).

### Analog Outputs

Analog output channels generate the same standardized signal types:

| Output Type | Typical Ranges | Load Requirement |
| --- | --- | --- |
| Voltage output | 0–10 V, ±10 V, 1–5 V | Minimum load resistance (for example ≥ 1 kΩ, module-dependent) |
| Current output | 4–20 mA, 0–20 mA | Maximum load resistance (compliance), module-dependent |

Typical applications are control valve positioners (4–20 mA), VFD speed references (0–10 V or 4–20 mA), and analog meters or recorders. Many modules configure an output substitute value for CPU stop or fault conditions, such as hold last value or a defined fallback.

### Signal Range Regions of a 4–20 mA Input

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 210" width="640" height="210" font-family="Arial, Helvetica, sans-serif">
<title>4–20 mA Signal Regions and Fault Thresholds (svg_diagram)</title>
<rect width="640" height="210" fill="#ffffff" />
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">4–20 mA Signal Regions and Fault Thresholds (svg_diagram)</text>
<rect x="40" y="80" width="18" height="40" fill="#e74c3c" stroke="#111111" />
<rect x="58" y="80" width="12" height="40" fill="#f5b041" stroke="#111111" />
<rect x="70" y="80" width="471" height="40" fill="#58d68d" stroke="#111111" />
<rect x="541" y="80" width="30" height="40" fill="#f5b041" stroke="#111111" />
<rect x="571" y="80" width="29" height="40" fill="#e74c3c" stroke="#111111" />
<text x="305" y="105" text-anchor="middle" font-size="14" fill="#111111">Live measurement range (0–100% of span)</text>
<line x1="49" y1="80" x2="49" y2="55" stroke="#111111" />
<text x="49" y="48" text-anchor="middle" font-size="11" fill="#111111">Fail-low ≤ 3.6 mA</text>
<line x1="64" y1="120" x2="64" y2="150" stroke="#111111" />
<text x="64" y="164" text-anchor="start" font-size="11" fill="#111111">Under-range 3.6–4 mA</text>
<line x1="556" y1="120" x2="556" y2="150" stroke="#111111" />
<text x="556" y="164" text-anchor="end" font-size="11" fill="#111111">Over-range 20–21 mA</text>
<line x1="585" y1="80" x2="585" y2="55" stroke="#111111" />
<text x="585" y="48" text-anchor="middle" font-size="11" fill="#111111">Fail-high ≥ 21 mA</text>
<text x="70" y="190" text-anchor="middle" font-size="12" fill="#111111">4 mA = 0%</text>
<text x="541" y="190" text-anchor="middle" font-size="12" fill="#111111">20 mA = 100%</text>
</svg>

### Digital Representation of Analog Values

After the ADC, the PLC stores a raw integer (counts) in an input word. The encoding is manufacturer- and module-specific, so confirm the nominal range, overrange behavior, and data format in the module datasheet. As one common example, Siemens SIMATIC analog modules map the nominal range to 0 to 27648 counts for unipolar ranges and −27648 to 27648 for bipolar ranges, with an over/underrange margin beyond that. Other platforms use different conventions (for example, 0 to 32767, 0 to 65535, or scaled engineering units).

General raw-to-engineering-unit scaling is:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\left(EU_{max} - EU_{min}\right)$$

**Example**

Using a 4–20 mA module whose nominal range maps 4 mA to 0 counts and 20 mA to 27648 counts, with a 0–10 bar transmitter:

| Current | Counts | Pressure |
| --- | --- | --- |
| 4 mA | 0 | 0 bar |
| 8 mA | 6912 | 2.5 bar |
| 12 mA | 13824 | 5 bar |
| 20 mA | 27648 | 10 bar |

Fault thresholds in counts (using the NE43 values on this mapping):

- 3.6 mA: $\frac{3.6 - 4}{16} \times 27648 \approx -691$
- 21 mA: $\frac{21 - 4}{16} \times 27648 = 29376$

Whether a module reports values below 4 mA or above 20 mA, or clamps them, varies by product.

### Example: Scaling and Fault Detection in Structured Text

**Example**

```iecst
FUNCTION_BLOCK FB_Analog420
VAR_INPUT
    Raw      : INT;            // Raw counts from the AI channel
    RawMin   : INT := 0;       // Counts at 4 mA
    RawMax   : INT := 27648;   // Counts at 20 mA
    EuMin    : REAL := 0.0;    // Engineering value at 4 mA
    EuMax    : REAL := 10.0;   // Engineering value at 20 mA
    FailLow  : INT := -691;    // ~3.6 mA on a 0..27648 mapping
    FailHigh : INT := 29376;   // ~21 mA on a 0..27648 mapping
END_VAR
VAR_OUTPUT
    Eu    : REAL;              // Scaled engineering value
    Fault : BOOL;              // TRUE on wire break or over-range alarm
END_VAR

Fault := (Raw < FailLow) OR (Raw > FailHigh);

IF NOT Fault THEN
    Eu := EuMin + (INT_TO_REAL(Raw - RawMin) /
                   INT_TO_REAL(RawMax - RawMin)) * (EuMax - EuMin);
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Raw | Fault | Eu (bar) |
| --- | --- | --- |
| 0 | FALSE | 0.0 |
| 13824 | FALSE | 5.0 |
| 27648 | FALSE | 10.0 |
| −800 | TRUE | holds last value (not updated) |
| 30000 | TRUE | holds last value (not updated) |

Behavior depends on the PLC platform. Function block variable retention and data types vary, so adapt the code to your target runtime.

### Comparison of Signal Types

| Property | 0–10 V | 1–5 V / 2–10 V | 4–20 mA | 0–20 mA | Thermocouple | RTD |
| --- | --- | --- | --- | --- | --- | --- |
| Quantity | Voltage | Voltage | Current | Current | mV (EMF) | Resistance |
| Live zero | No | Yes | Yes | No | N/A | N/A |
| Noise immunity | Low–moderate | Low–moderate | High | High | Low (small signal) | Moderate |
| Wire-break detection | No | Yes | Yes | No | Burnout detect | Open/short detect |
| Practical distance (guideline) | Short | Short–moderate | Long | Long | Moderate (needs TC wire) | Moderate–long |
| Loop powering | Separate | Separate | Possible (2-wire) | Possible | N/A | Excitation by module |
| Typical use | Drives, HVAC | Legacy instruments | Process transmitters | Special cases | Furnaces, ovens | Process temperature |

### Choosing a Signal Type

1. **Distance and environment:** prefer 4–20 mA for long runs, noisy plants, or near VFDs and motors.
2. **Fault diagnostics:** choose live-zero signals (4–20 mA, 2–10 V) where detecting a broken wire matters.
3. **Interfacing:** match the signal to the device. VFD references are often 0–10 V, while valve positioners are usually 4–20 mA.
4. **Temperature measurement:** thermocouples for high temperatures, RTDs for accuracy and stability, and a temperature transmitter (converted to 4–20 mA) when the sensor is far from the PLC or when standard AI modules are used.
5. **Isolation requirements:** use isolated channels or external signal isolators where ground loops, shared grounds, or hazardous-area barriers are present.
6. **Resolution and accuracy:** select a module bit depth and accuracy class that suit the application, not just the nominal resolution.

### Wiring and Noise Practices

- Use **shielded twisted-pair** cable. Terminate the shield at one end only, usually the PLC or cabinet end, to avoid ground loops. Follow your site standard.
- Route analog cables away from power, VFD output, and relay wiring. Cross power conductors at right angles when crossing is unavoidable.
- Use **thermocouple extension wire** of the correct type, and maintain polarity.
- Keep RTD lead wires of equal gauge and length in 3-wire configurations.
- Use **signal isolators** to break ground loops or to convert between signal types.
- Configure unused channels as disabled or terminate them according to the manufacturer's instructions, since floating inputs can read noise.
- Configure the module's range and filter settings in software to match the field device.

### Troubleshooting

| Symptom | Possible Cause | Check |
| --- | --- | --- |
| 4–20 mA input reads about 0 mA | Open loop, blown fuse, no loop power, wiring reversed | Measure loop voltage and series current with a multimeter or loop calibrator |
| Reading stuck at maximum | Transmitter in alarm, wrong range, or short | Confirm NE43 alarm state and module range |
| Reading offset or unstable | Ground loop, poor shield, EMI | Verify shield termination, use isolation, add filtering |
| 0–10 V input reads erratic | Floating input, source impedance, noise | Check connection and common reference |
| Thermocouple reads room temperature | Shorted junction or incorrect CJC | Inspect wiring, measure mV, verify sensor type |
| Thermocouple reads wrong by tens of degrees | Wrong thermocouple type configured | Match module sensor type to the actual TC |
| RTD reads high by a few degrees | Lead resistance in 2-wire setup | Use 3- or 4-wire connection or compensate |
| Analog output does not move the actuator | Wrong output range, load too high or low, no loop power | Check output configuration, measure at terminals |

**Conclusion**

Analog signal types fall into three practical groups: standardized voltage signals for short, simple connections, standardized current signals (especially 4–20 mA) for robust industrial transmission, and direct sensor signals (thermocouples, RTDs, resistance, and bridge inputs) that need specialized modules. Correctly matching the signal type, the module configuration, wiring, and scaling to the field device is the foundation of reliable analog measurement and control. Behavior, ranges, and counts are module-specific, so always consult the manufacturer's documentation.

**Related Topics**

- Analog-to-digital conversion: resolution, sampling rate, and quantization
- Digital-to-analog conversion and output module characteristics
- Analog scaling and normalization in PLC programs
- Single-ended versus differential and isolated analog inputs
- Analog filtering and noise reduction
- Thermocouple cold-junction compensation and linearization
- RTD wiring methods and lead compensation
- HART protocol and smart transmitters
- Signal isolators, converters, and intrinsically safe barriers
- Analog calibration and loop checking procedures
- Analog diagnostics and wire-break detection