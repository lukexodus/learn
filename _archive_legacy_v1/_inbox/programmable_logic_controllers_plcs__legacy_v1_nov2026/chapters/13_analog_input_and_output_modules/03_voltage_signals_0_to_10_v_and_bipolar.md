## Voltage Signals (0 to 10 V and bipolar)


### Overview

A **voltage analog signal** encodes a process variable or command as the potential difference between two conductors. A PLC analog input (AI) channel measures that voltage with an analog-to-digital converter (ADC), and an analog output (AO) channel generates it with a digital-to-analog converter (DAC). Voltage signals are the second major family of standardized analog signals in industrial control, alongside 4–20 mA current loops.

Two structural categories exist:

- **Unipolar** signals, which stay on one side of zero (for example 0–10 V, 0–5 V, 1–5 V, 2–10 V).
- **Bipolar** signals, which swing positive and negative about zero (for example ±10 V, ±5 V, ±2.5 V, ±1 V).

Voltage signals are common for variable frequency drive (VFD) speed references, servo and motion command signals, HVAC actuators, potentiometer-style setpoints, short-distance sensor connections inside a control cabinet, and legacy instruments.

**Key Points**

- Voltage inputs have **high input impedance**, so they draw almost no current from the source, and several receivers can be connected in parallel to one source.
- Voltage signals are more sensitive to noise, ground potential differences, and source or cable resistance than current loops, so they suit **short runs in low-noise environments**.
- **0–10 V has no live zero**: a reading near 0 V can mean a true 0% value, a broken wire, or a failed source. Live-zero ranges such as 2–10 V or 1–5 V make wire-break detection possible.
- **Bipolar** signals represent direction (forward/reverse, positive/negative deviation) and typically produce signed integer counts in the PLC.
- Ranges, count mappings, input impedance, and wiring options are module-specific. Always confirm them in the manufacturer's datasheet.

### Taxonomy of Voltage Signals

```mermaid
flowchart TD
    A["Voltage Analog Signals"] --> B["Unipolar"]
    A --> C["Bipolar"]
    A --> D["Low-level millivolt"]
    B --> B1["0-10 V"]
    B --> B2["0-5 V"]
    B --> B3["1-5 V live zero"]
    B --> B4["2-10 V live zero"]
    C --> C1["+/-10 V"]
    C --> C2["+/-5 V"]
    C --> C3["+/-2.5 V"]
    C --> C4["+/-1 V"]
    D --> D1["+/-50 mV, +/-100 mV"]
    D --> D2["Thermocouple and bridge inputs"]
```

### Common Voltage Ranges

| Range | Category | Live Zero | Typical Use |
| --- | --- | --- | --- |
| 0–10 V | Unipolar | No | VFD speed reference, general-purpose transmitters, HVAC |
| 0–5 V | Unipolar | No | Legacy instruments, some sensors |
| 1–5 V | Unipolar | Yes | Voltage equivalent of 4–20 mA across 250 Ω |
| 2–10 V | Unipolar | Yes | Same as 4–20 mA across 500 Ω; wire-break detectable |
| ±10 V | Bipolar | No | Servo drives, bidirectional VFD references, differential measurements |
| ±5 V | Bipolar | No | Less common bipolar sensors |
| ±2.5 V, ±1 V | Bipolar | No | Specialized sensors, module-specific ranges |
| ±50 mV to ±500 mV | Bipolar, low-level | No | Load cells, shunts, thermocouple-style inputs on specialized modules |

Some sources also describe 0–1 V, 0–2 V, or ±20 V variations. Availability is module-specific.

### Electrical Characteristics

#### Source and Receiver Model

A voltage source has an internal (output) impedance $R_s$. The wiring adds a series resistance $R_c$, and the receiver presents an input impedance $R_{in}$ to ground or to a reference. The voltage actually seen by the ADC is the result of a voltage divider:

$$V_{in} = V_s \cdot \frac{R_{in}}{R_{in} + R_s + R_c}$$

The relative error is:

$$\varepsilon = \frac{V_s - V_{in}}{V_s} = \frac{R_s + R_c}{R_{in} + R_s + R_c}$$

**Example**

A transmitter has an output impedance of 100 Ω. Cable resistance (both conductors) is 10 Ω. The AI module input impedance is 1 MΩ.

$$\varepsilon = \frac{100 + 10}{1{,}000{,}000 + 110} \approx 1.1 \times 10^{-4} = 0.011\%$$

The loading error is negligible. If a poorly specified input with $R_{in} = 10\ \text{k}\Omega$ were used instead:

$$\varepsilon = \frac{110}{10{,}110} \approx 1.09\%$$

which is significant. Input impedance therefore matters, and typical voltage input modules specify values from about 100 kΩ to several MΩ (module-dependent).

#### Output Load Limits (Analog Outputs)

A voltage output stage can deliver only a limited current. The module datasheet specifies a **minimum load resistance** (for example ≥ 1 kΩ, ≥ 2 kΩ, or ≥ 5 kΩ). The output current at full scale is:

$$I_{out} = \frac{V_{out}}{R_{load}}$$

**Example**

A ±10 V output with a minimum load of 1 kΩ must supply up to:

$$I_{out} = \frac{10}{1000} = 10\ \text{mA}$$

Connecting a load below the minimum resistance, or paralleling too many receivers, can cause the output voltage to sag, overload the output stage, or trigger a module diagnostic.

#### Parallel Connection of Multiple Receivers

Because voltage inputs are high impedance, one voltage source can feed several receivers (for example a drive input and a PLC monitoring input). The combined load is the parallel combination:

$$R_{total} = \left(\sum_i \frac{1}{R_{in,i}}\right)^{-1}$$

The total load must remain above the source's minimum load resistance.

### Wiring Configurations

#### Single-Ended Input

A single-ended input measures the voltage of one signal terminal relative to a **common reference** (often analog ground) shared with other channels.

- Simple and economical, with more channels per terminal count.
- Any ground offset or common-mode noise between the source reference and the module reference adds directly to the measurement.
- Best for short cables and sources that share the PLC ground.

#### Differential Input

A differential input measures the voltage **between two signal terminals** (+ and −) and rejects voltage common to both. The ability to reject common-mode voltage is described by the **common-mode rejection ratio (CMRR)**:

$$\text{CMRR (dB)} = 20 \log_{10}\left(\frac{A_d}{A_{cm}}\right)$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain.

- Rejects ground offsets and common-mode interference within the module's specified **common-mode voltage range**.
- Uses two terminals per channel.
- Preferred for longer runs, floating sources, and noisy environments.

#### Comparison

| Property | Single-Ended | Differential |
| --- | --- | --- |
| Terminals per channel | 1 signal + shared common | 2 signals (+ and −) |
| Noise and ground-offset rejection | Low | High (within common-mode range) |
| Channel density | Higher | Lower |
| Typical use | Short cabinet runs | Longer runs, noisy sites, floating or bridge sources |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Single-Ended versus Differential Voltage Input (svg_diagram)</title>
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Single-Ended versus Differential Voltage Input (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Single-Ended</text>
<rect x="30" y="80" width="90" height="70" fill="#e8f6ec" stroke="#1e7b3a" stroke-width="2" />
<text x="75" y="110" text-anchor="middle" font-size="12" fill="#111111">Voltage</text>
<text x="75" y="126" text-anchor="middle" font-size="12" fill="#111111">Source</text>
<rect x="240" y="80" width="110" height="110" fill="#fdf3e1" stroke="#b9770e" stroke-width="2" />
<text x="295" y="125" text-anchor="middle" font-size="12" fill="#111111">AI Module</text>
<text x="295" y="141" text-anchor="middle" font-size="11" fill="#111111">ADC</text>
<polyline points="120,95 240,95" fill="none" stroke="#111111" stroke-width="2" />
<polyline points="120,135 180,135 180,175 240,175" fill="none" stroke="#111111" stroke-width="2" />
<text x="180" y="88" text-anchor="middle" font-size="11" fill="#111111">Signal (+)</text>
<text x="150" y="195" text-anchor="middle" font-size="11" fill="#111111">Shared common (GND)</text>
<text x="525" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Differential</text>
<rect x="400" y="80" width="90" height="70" fill="#e8f6ec" stroke="#1e7b3a" stroke-width="2" />
<text x="445" y="110" text-anchor="middle" font-size="12" fill="#111111">Voltage</text>
<text x="445" y="126" text-anchor="middle" font-size="12" fill="#111111">Source</text>
<rect x="590" y="80" width="90" height="110" fill="#fdf3e1" stroke="#b9770e" stroke-width="2" />
<text x="635" y="125" text-anchor="middle" font-size="12" fill="#111111">AI Module</text>
<text x="635" y="141" text-anchor="middle" font-size="11" fill="#111111">Diff. ADC</text>
<polyline points="490,95 590,95" fill="none" stroke="#111111" stroke-width="2" />
<polyline points="490,135 540,135 540,160 590,160" fill="none" stroke="#111111" stroke-width="2" />
<text x="540" y="88" text-anchor="middle" font-size="11" fill="#111111">Input (+)</text>
<text x="540" y="180" text-anchor="middle" font-size="11" fill="#111111">Input (−)</text>
<text x="350" y="260" text-anchor="middle" font-size="11" fill="#111111">Differential inputs reject voltage common to both conductors within the module's common-mode range.</text>
</svg>

#### Source Types and Grounding

| Source Type | Description | Wiring Guidance |
| --- | --- | --- |
| Grounded (referenced) source | One side is tied to the same ground as the PLC | Single-ended input may be acceptable; avoid additional ground connections |
| Floating source | No ground reference (battery-powered or isolated sensor) | Provide a bias or reference path per module guidelines; differential input is recommended |
| Ground-offset source | Source ground differs from PLC ground | Use differential or isolated inputs to avoid ground-loop errors |

Floating sources connected to some differential inputs may drift outside the common-mode range unless a bias path to the module reference is provided. Follow the manufacturer's guidance.

### Unipolar Voltage Signals

#### 0–10 V

The most common unipolar standard. A reading of 0 V represents 0% and 10 V represents 100% of span.

$$EU = EU_{min} + \frac{V}{10}\left(EU_{max} - EU_{min}\right)$$

**Example**

A VFD speed reference scaled for 0–60 Hz receives 7.5 V:

$$f = 0 + \frac{7.5}{10}(60) = 45\ \text{Hz}$$

**Limitation:** 0 V is indistinguishable from an open circuit, a shorted source, or a lost supply, so the PLC cannot automatically detect certain faults.

#### Live-Zero Voltage (1–5 V and 2–10 V)

A live-zero range offsets 0% to a nonzero voltage:

$$EU = EU_{min} + \frac{V - V_{low}}{V_{high} - V_{low}}\left(EU_{max} - EU_{min}\right)$$

| Range | $V_{low}$ | $V_{high}$ | Span |
| --- | --- | --- | --- |
| 1–5 V | 1 V | 5 V | 4 V |
| 2–10 V | 2 V | 10 V | 8 V |

**Example**

A 2–10 V signal reads 6 V on a 0–100 °C scale:

$$T = 0 + \frac{6 - 2}{10 - 2}(100) = 50\ ^\circ\text{C}$$

A reading well below 2 V (for example near 0 V) indicates a fault condition such as a wire break or lost source.

#### Relationship to 4–20 mA

A precision shunt resistor converts a current loop to a voltage:

$$V = I \cdot R$$

| Shunt | 4 mA | 20 mA | Resulting Range |
| --- | --- | --- | --- |
| 250 Ω | 1 V | 5 V | 1–5 V |
| 500 Ω | 2 V | 10 V | 2–10 V |

### Bipolar Voltage Signals

A bipolar signal swings symmetrically about 0 V. Typical uses include servo velocity or torque commands, bidirectional VFD speed references, differential pressure or position deviation signals, and AC-coupled or zero-centered sensors.

#### Mapping

For a ±10 V range, −10 V is the minimum, 0 V is the midpoint, and +10 V is the maximum.

$$EU = EU_{min} + \frac{V - V_{min}}{V_{max} - V_{min}}\left(EU_{max} - EU_{min}\right)$$

For a symmetric engineering range $\pm EU_{fs}$ and $\pm 10$ V, this reduces to:

$$EU = EU_{fs} \cdot \frac{V}{10}$$

**Example**

A bidirectional drive reference is configured as ±10 V = ±1500 rpm. A measured voltage of −4 V corresponds to:

$$n = 1500 \cdot \frac{-4}{10} = -600\ \text{rpm}$$

#### Dead Band and Zero Offset

Bipolar signals commonly need a **dead band** around zero to avoid motion or output jitter from noise or offset drift:

```iecst
IF ABS(Eu) < DeadBand THEN
    Eu := 0.0;
END_IF;
```

Zero offset can arise from module offset error, source offset, or thermal drift. Plan for a calibration or auto-zero procedure when zero stability matters.

#### Signed Count Representation

Bipolar inputs typically return **signed** integer counts. The nominal range maps to a symmetric count range, with additional counts reserved for overrange and underrange detection on some platforms.

### Resolution and Accuracy

#### Quantization Step

An $N$-bit converter spanning a voltage range $V_{span}$ has an approximate step size:

$$LSB = \frac{V_{span}}{2^N}$$

| Range | Span | 12-bit LSB | 16-bit LSB |
| --- | --- | --- | --- |
| 0–10 V | 10 V | 2.44 mV | 0.153 mV |
| ±10 V | 20 V | 4.88 mV | 0.305 mV |
| 2–10 V | 8 V | 1.95 mV | 0.122 mV |
| ±5 V | 10 V | 2.44 mV | 0.153 mV |

[Inference] Some modules reserve part of the count range for underrange and overrange headroom, so the effective counts across the nominal range can be lower than $2^N$, and the effective step size larger than the table values.

#### Accuracy Contributors

Total measurement accuracy depends on more than bit depth:

- Gain error and offset error (often given as % of full scale or of reading)
- Linearity (integral and differential nonlinearity)
- Temperature drift (ppm/°C)
- Noise and filtering
- Source and cable impedance effects
- Input leakage and bias current across source resistance

Consult the module's "accuracy at 25 °C" and "temperature coefficient" specifications.

### Raw Counts and Scaling

The mapping from voltage to counts is manufacturer- and module-specific. Two common examples:

| Platform Convention (Examples) | Unipolar 0–10 V | Bipolar ±10 V |
| --- | --- | --- |
| Siemens SIMATIC (common analog modules) | 0 to 27648 | −27648 to +27648 |
| Generic 12-bit or 16-bit modules | 0 to 4095 or 0 to 65535 | −2048 to 2047, or −32768 to 32767 |

Verify the nominal range, overrange margin, and diagnostic bits in the module documentation.

#### Unipolar Scaling Formula

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\left(EU_{max} - EU_{min}\right)$$

**Example**

A module maps 0–10 V to 0–27648. A pressure sensor outputs 0–10 V for 0–25 bar. A raw value of 11059 gives:

$$P = 0 + \frac{11059 - 0}{27648 - 0}(25) \approx 10.0\ \text{bar}$$

The corresponding voltage is $\frac{11059}{27648} \times 10 \approx 4.0$ V.

#### Bipolar Scaling Formula

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\left(EU_{max} - EU_{min}\right)$$

with $Raw_{min} = -27648$ and $Raw_{max} = +27648$ for the example mapping.

**Example**

A ±10 V input maps ±27648 counts, and the signal represents ±1500 rpm. A raw value of −9216 gives:

$$n = -1500 + \frac{-9216 - (-27648)}{27648 - (-27648)}\left(1500 - (-1500)\right) = -1500 + \frac{18432}{55296} \times 3000 = -500\ \text{rpm}$$

Check by voltage: $\frac{-9216}{27648} \times 10 = -3.33$ V, and $1500 \times \frac{-3.33}{10} = -500$ rpm.

#### Count Reference Table (0–27648 and ±27648 Mappings)

| Voltage (0–10 V) | Counts | Voltage (±10 V) | Counts |
| --- | --- | --- | --- |
| 0 V | 0 | −10 V | −27648 |
| 2.5 V | 6912 | −5 V | −13824 |
| 5 V | 13824 | 0 V | 0 |
| 7.5 V | 20736 | +5 V | 13824 |
| 10 V | 27648 | +10 V | 27648 |

### Structured Text Examples

#### Unipolar Input Scaling with Range Check

**Example**

```iecst
FUNCTION_BLOCK FB_AI_Volt_Unipolar
VAR_INPUT
    Raw      : INT;             // Raw counts from the AI channel
    RawMin   : INT   := 0;      // Counts at 0 V (or at the low end of range)
    RawMax   : INT   := 27648;  // Counts at 10 V
    EuMin    : REAL  := 0.0;    // Engineering value at low end
    EuMax    : REAL  := 25.0;   // Engineering value at high end
    OverLim  : INT   := 29000;  // Counts above which overrange is flagged
    UnderLim : INT   := -500;   // Counts below which underrange is flagged
END_VAR
VAR_OUTPUT
    Eu       : REAL;
    OverRng  : BOOL;
    UnderRng : BOOL;
    Valid    : BOOL;
END_VAR
VAR
    Span : REAL;
END_VAR

OverRng  := Raw > OverLim;
UnderRng := Raw < UnderLim;
Valid    := NOT (OverRng OR UnderRng);

IF Valid THEN
    Span := INT_TO_REAL(RawMax - RawMin);
    IF Span <> 0.0 THEN
        Eu := EuMin + (INT_TO_REAL(Raw - RawMin) / Span) * (EuMax - EuMin);
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Raw | Valid | Eu (bar) |
| --- | --- | --- |
| 0 | TRUE | 0.0 |
| 13824 | TRUE | 12.5 |
| 27648 | TRUE | 25.0 |
| −800 | FALSE | held (not updated) |
| 30000 | FALSE | held (not updated) |

Output variables retain their last value between scans in typical IEC 61131-3 implementations. Confirm retention behavior on the target platform.

#### Bipolar Input Scaling with Dead Band

**Example**

```iecst
FUNCTION_BLOCK FB_AI_Volt_Bipolar
VAR_INPUT
    Raw      : INT;             // Signed raw counts
    RawMax   : INT   := 27648;  // Counts at +full scale (-RawMax at -full scale)
    EuFs     : REAL  := 1500.0; // Engineering value at +full scale
    DeadBand : REAL  := 5.0;    // Zero dead band in engineering units
END_VAR
VAR_OUTPUT
    Eu       : REAL;
END_VAR
VAR
    Tmp : REAL;
END_VAR

Tmp := (INT_TO_REAL(Raw) / INT_TO_REAL(RawMax)) * EuFs;

IF ABS(Tmp) < DeadBand THEN
    Eu := 0.0;
ELSE
    Eu := Tmp;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Raw | Eu (rpm) |
| --- | --- |
| 27648 | 1500.0 |
| −9216 | −500.0 |
| 40 | 0.0 (inside dead band) |
| −27648 | −1500.0 |

#### Bipolar Output Scaling with Clamping

**Example**

```iecst
FUNCTION_BLOCK FB_AO_Volt_Bipolar
VAR_INPUT
    Eu      : REAL;              // Desired engineering value (e.g., rpm)
    EuFs    : REAL  := 1500.0;   // Engineering value at +10 V
    CntMax  : INT   := 27648;    // Output counts at +10 V
END_VAR
VAR_OUTPUT
    Cnt     : INT;               // Value written to AO channel
END_VAR
VAR
    Ratio : REAL;
END_VAR

IF EuFs <> 0.0 THEN
    Ratio := Eu / EuFs;
ELSE
    Ratio := 0.0;
END_IF;

IF Ratio >  1.0 THEN Ratio :=  1.0; END_IF;
IF Ratio < -1.0 THEN Ratio := -1.0; END_IF;

Cnt := REAL_TO_INT(Ratio * INT_TO_REAL(CntMax));
END_FUNCTION_BLOCK
```

For $Eu = -600$ rpm: $Ratio = -0.4$, $Cnt = -11059$ (about −4 V).

#### Digital Filtering

A first-order low-pass filter reduces noise on voltage inputs:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the sample time and $T_f$ is the filter time constant. Excessive filtering delays response to real process changes, so match it to process dynamics. Many modules also provide hardware or firmware filtering and integration-time settings (for example 50/60 Hz rejection).

### Noise, Grounding, and Shielding

Voltage signals are vulnerable to several error mechanisms:

| Mechanism | Description | Mitigation |
| --- | --- | --- |
| Capacitive coupling | Nearby AC conductors couple voltage into high-impedance signal wires | Shielded cable, increased spacing, lower source impedance |
| Inductive coupling | Magnetic fields from motor or VFD cables induce voltages in loops | Twisted pairs, tight conductor routing, separate cable trays |
| Ground offset | Different ground potentials add to a single-ended measurement | Differential or isolated inputs |
| Ground loops | Multiple ground paths create circulating currents | Single-point grounding, isolators |
| Cable resistance and source impedance | Divider error with the input impedance | Keep cables short, use low-impedance sources, use high-impedance inputs |
| Leakage and contamination | Moisture or dirt creates parasitic paths | Proper terminal and enclosure practices |

Practices:

- Use **shielded twisted-pair** cable for analog voltage signals.
- Terminate the shield at **one end only** (commonly the PLC or cabinet end) unless the site standard states otherwise.
- Route analog cables away from power conductors, VFD motor leads, and relay wiring. Cross at right angles when unavoidable.
- Keep cable lengths short. Many manufacturers recommend limiting voltage signal runs (often to tens of meters at most, depending on environment). Check the module and installation guidelines.
- Use **signal isolators** to break ground loops or to convert voltage to current for longer transmission.
- Do not float unused differential or single-ended inputs. Disable them or terminate them as the manufacturer instructs, since floating inputs can read noise or drift.

#### Voltage versus Current Decision Flow

```mermaid
flowchart TD
    A["Choose analog signal type"] --> B{"Cable run long or environment noisy?"}
    B -- "Yes" --> C["Use 4-20 mA current loop"]
    B -- "No" --> D{"Need bidirectional signal?"}
    D -- "Yes" --> E["Use bipolar voltage, e.g. +/-10 V"]
    D -- "No" --> F{"Need wire-break detection?"}
    F -- "Yes" --> G["Use live-zero 2-10 V or 4-20 mA"]
    F -- "No" --> H["0-10 V acceptable for short, clean runs"]
```

### Fault Detection with Voltage Signals

| Signal | Open Circuit Reading | Short Reading | Detection Method |
| --- | --- | --- | --- |
| 0–10 V | About 0 V (or floating, noisy) | 0 V | Not detectable from the value alone; use supplementary checks |
| 2–10 V or 1–5 V | About 0 V (below live zero) | 0 V | Value below the live-zero threshold |
| ±10 V | Near 0 V or floating (looks like a valid zero) | 0 V | Not detectable from the value alone |

Supplementary measures for ranges without a live zero:

- Check module diagnostic bits for wire-break or underrange on modules that support them.
- Add a plausibility check (for example, a feedback signal or process value that should change when the output changes).
- Use a rate-of-change check or a watchdog on signals that normally fluctuate.
- Where fault detection is a requirement, select a live-zero or current-loop signal.

### Analog Output Channels (Voltage Outputs)

| Parameter | Consideration |
| --- | --- |
| Output range | 0–10 V, ±10 V, 1–5 V, 2–10 V, sometimes with overrange margin |
| Minimum load resistance | Module-specific (commonly 1 kΩ or higher; verify the datasheet) |
| Resolution | Typically 12 to 16 bit; bipolar ranges spend one bit on the sign or midpoint |
| Output impedance | Low; cable and load resistance cause minimal divider error with a high-impedance receiver |
| Fault behavior | Often configurable as hold last value, substitute value, or 0 V on CPU stop |
| Short-circuit protection | Many modules limit output current, but long-term shorts may still trigger diagnostics or damage |

**Safe-state planning:** a 0 V output on stop is usually safest for 0–10 V drive references, but not always. For a bipolar output driving a servo or valve, 0 V means a neutral command. For a 2–10 V actuator, 0 V is outside the live range and might be interpreted as a fault. Choose the stop and fault behavior that drives the actuator to a safe condition.

### Typical Applications

| Application | Signal | Reason |
| --- | --- | --- |
| VFD speed reference | 0–10 V (sometimes 4–20 mA) | Widely supported drive input |
| Bidirectional drive reference | ±10 V | Sign represents direction |
| Servo velocity or torque command | ±10 V | Standard motion-control analog interface |
| HVAC damper or valve actuator | 0–10 V or 2–10 V | Common building-automation interface |
| Potentiometer setpoint | 0–10 V (excitation-derived) | Simple operator adjustment |
| Short-distance sensor in a cabinet | 0–5 V, 0–10 V | Convenient and low cost |
| Load cell or shunt | ±mV ranges | Low-level specialized input |

### Commissioning and Loop Checking

```mermaid
flowchart TD
    A["Verify wiring, polarity, and shield termination"] --> B["Confirm module range and input type configuration"]
    B --> C["Measure source voltage at the terminals with a multimeter"]
    C --> D["Inject 0, 2.5, 5, 7.5, 10 V or bipolar test points"]
    D --> E["Compare PLC counts and scaled values to expected"]
    E --> F{"Within tolerance?"}
    F -- "Yes" --> G["Document and sign off"]
    F -- "No" --> H["Check range config, scaling, grounding, input mode"]
    H --> D
```

**Procedure notes:**

- Measure voltage **in parallel** across the signal terminals (the opposite of current-loop measurement, which is in series).
- Use a calibrated voltage source or loop calibrator in source-voltage mode to inject test values.
- Check the zero point and the span, plus the midpoint for bipolar signals.
- Record as-found and as-left values.
- Check for drift or offset with the field device disconnected and the input shorted or terminated according to the manufacturer's instructions.

### Troubleshooting

| Symptom | Possible Cause | Check |
| --- | --- | --- |
| Reading stays at 0 V | Open or shorted signal, source off, wrong terminals | Measure at the field device and the PLC terminals |
| Reading drifts or jumps with nothing connected | Floating input | Terminate or disable unused channels; check connections |
| Reading offset by a constant | Ground offset, calibration drift, wrong range | Verify with a calibrator; use differential or isolated input |
| Reading noisy | EMI from VFD or motor cables, poor shield, high source impedance | Improve shielding and routing, add filtering, shorten the cable |
| Reading low by a few percent | Excess source or cable resistance, low input impedance, loaded source | Calculate divider error; measure with a high-impedance meter |
| Bipolar value has wrong sign | Reversed polarity wiring or signal inversion | Swap + and − or invert in scaling |
| Value saturates at one limit | Wrong range type configured (for example 0–10 V versus ±10 V), over-range | Verify module range configuration and counts |
| Negative counts on a unipolar signal | Offset or underrange | Check zero calibration, wiring, and module range |
| Output does not reach full voltage | Load below the minimum resistance, current limiting, wrong range | Measure at terminals with the load disconnected, check load resistance |
| Drive speed creeps at zero reference | Zero offset on bipolar or unipolar output | Add a dead band, calibrate offset in the drive and the PLC |

### Design Checklist

1. Choose voltage signaling only where cable runs are short and the environment is reasonably quiet. Choose current loops otherwise.
2. Select unipolar or bipolar according to whether direction or sign must be represented.
3. Prefer live-zero ranges (2–10 V, 1–5 V) when wire-break detection matters.
4. Confirm the module's input impedance, common-mode range, and isolation, and verify the source impedance is much lower than the input impedance.
5. Use differential or isolated inputs for ground-offset-prone installations and for floating sources.
6. Verify the count mapping, overrange margin, and diagnostic options in the module documentation.
7. Implement scaling, clamping, filtering, dead bands, and fault handling in the PLC program.
8. Observe minimum load resistance on analog outputs and the number of parallel receivers.
9. Use shielded twisted-pair cable with single-point shield termination, and separate it from power wiring.
10. Define the safe output state on CPU stop or communication loss, and document loop checks.

**Conclusion**

Voltage signals offer simple, low-cost, high-impedance analog interfaces that are widely supported by drives, building-automation actuators, servo controllers, and cabinet-level sensors. Unipolar ranges such as 0–10 V suit one-directional quantities, live-zero ranges such as 2–10 V add wire-break detection, and bipolar ranges such as ±10 V represent direction and deviation. Their susceptibility to noise, ground offsets, and impedance effects limits cable length and demands careful grounding, shielding, and often differential or isolated inputs. Reliable use depends on matching the signal range and input mode to the field device, applying correct scaling and signed-count handling, planning fault detection, and observing module-specific limits stated in the manufacturer's documentation.

**Related Topics**

- Current loop signals (4–20 mA) and comparison with voltage signals
- Single-ended versus differential analog inputs
- Analog-to-digital conversion: resolution, sampling, and quantization
- Digital-to-analog conversion and analog output module design
- Analog scaling and normalization in PLC programs
- Common-mode rejection and common-mode voltage range
- Ground loops, galvanic isolation, and signal isolators
- Voltage-to-current and current-to-voltage signal conversion
- Load cell, strain gauge, and millivolt inputs
- VFD analog speed references and servo analog interfaces
- Analog filtering and noise reduction
- Analog calibration and loop checking procedures