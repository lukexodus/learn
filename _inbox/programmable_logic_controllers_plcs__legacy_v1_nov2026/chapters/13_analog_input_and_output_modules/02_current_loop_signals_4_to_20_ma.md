## Current Loop Signals (4 to 20 mA)


### Overview

A **4–20 mA current loop** is the dominant analog signaling standard in industrial automation. A transmitter, positioner, or controller regulates the current flowing through a series circuit so that the current magnitude is proportional to a process variable (pressure, temperature, flow, level) or to a command (valve position, drive speed). The receiver, typically a PLC analog input (AI) channel, measures the current by passing it through a precision resistor (a **shunt**) and digitizing the resulting voltage with an analog-to-digital converter (ADC).

The signal maps linearly: **4 mA = 0% of span** and **20 mA = 100% of span**. The 4 mA offset is called the **live zero**. It lets the system distinguish a legitimate 0% reading from a broken wire, a dead transmitter, or a loss of loop power, all of which drive the current to about 0 mA.

**Key Points**

- Current is the same at every point in a series loop (Kirchhoff's current law), so wire resistance does not alter the signal as long as the source stays within its voltage compliance.
- The live zero provides built-in wire-break and power-loss detection.
- Two-wire loop-powered transmitters receive both power and signal over a single twisted pair.
- Low-impedance receivers reject induced noise better than high-impedance voltage inputs.
- Ranges, counts, fault thresholds, and wiring terminals are module-specific. Always confirm them in the manufacturer's datasheet.

### Why Current Rather Than Voltage

| Factor | Current Loop (4–20 mA) | Voltage Signal (0–10 V) |
| --- | --- | --- |
| Effect of wire resistance | Negligible (series current is constant) | Voltage drop and divider error with source impedance |
| Noise immunity | High (low-impedance receiver) | Lower (high-impedance receiver picks up noise) |
| Cable length | Hundreds of meters to kilometers (limited by compliance) | Short runs recommended |
| Wire-break detection | Yes (live zero) | Not with 0–10 V; yes with 2–10 V |
| Two-wire power and signal | Yes | No |
| Multiple receivers | Series connection (each adds burden) | Parallel connection (high impedance) |
| Ground-loop sensitivity | Lower, but isolation still advisable | Higher |

### Fundamental Principle

A transmitter contains a **current regulator**. It adjusts the loop current to represent the measured value regardless of the loop's total resistance, within limits set by the supply voltage.

```mermaid
flowchart LR
    A["Process Variable"] --> B["Sensor"]
    B --> C["Transmitter electronics: signal conditioning + current regulator"]
    C --> D["4-20 mA loop current"]
    D --> E["Shunt resistor in AI module"]
    E --> F["Voltage V = I x R"]
    F --> G["ADC"]
    G --> H["Raw counts in PLC"]
    H --> I["Scaling to engineering units"]
```

#### Loop Equations

The voltage developed across a shunt resistor $R_s$ is:

$$V = I \cdot R_s$$

A **250 Ω** shunt converts 4–20 mA into 1–5 V:

| Current | Voltage across 250 Ω |
| --- | --- |
| 4 mA | 1.0 V |
| 12 mA | 3.0 V |
| 20 mA | 5.0 V |

A **500 Ω** shunt yields 2–10 V. Many PLC modules use an internal shunt of 250 Ω or less, and some use much smaller values to reduce burden. Confirm the actual input resistance in the datasheet.

#### Percent-of-Span and Engineering Unit Conversion

$$\%\text{Span} = \frac{I - 4}{16} \times 100$$



$$EU = EU_{min} + \frac{I - 4}{16}\left(EU_{max} - EU_{min}\right)$$

The inverse (engineering unit to current, for outputs):

$$I = 4 + 16 \cdot \frac{EU - EU_{min}}{EU_{max} - EU_{min}}$$

**Example**

A level transmitter spans 0–5 m. The loop current reads 14 mA.

$$EU = 0 + \frac{14 - 4}{16}(5 - 0) = 3.125\ \text{m}$$



$$\%\text{Span} = \frac{14 - 4}{16} \times 100 = 62.5\%$$

### Loop Wiring Topologies

The wiring topology determines which device supplies power and which device sources the loop current. Mismatching topologies is the most common commissioning error.

#### Definitions

- **Source (active):** the device that supplies the loop power and drives current into the loop.
- **Sink (passive):** the device that only regulates or receives current and relies on an external supply.

#### 2-Wire Transmitter (Loop-Powered)

The transmitter draws its operating power from the loop and regulates the current. A loop supply (typically 24 VDC) is required. The supply may be built into the PLC module or external.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, Helvetica, sans-serif">
<title>2-Wire Loop-Powered Transmitter Circuit (svg_diagram)</title>
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">2-Wire Loop-Powered Transmitter Circuit (svg_diagram)</text>
<rect x="40" y="110" width="110" height="90" fill="#eaf2fb" stroke="#1f4e79" stroke-width="2" />
<text x="95" y="150" text-anchor="middle" font-size="13" fill="#111111">24 VDC</text>
<text x="95" y="168" text-anchor="middle" font-size="13" fill="#111111">Supply</text>
<rect x="250" y="45" width="140" height="55" fill="#e8f6ec" stroke="#1e7b3a" stroke-width="2" />
<text x="320" y="68" text-anchor="middle" font-size="13" fill="#111111">2-Wire Transmitter</text>
<text x="320" y="86" text-anchor="middle" font-size="11" fill="#111111">regulates loop current</text>
<rect x="250" y="220" width="140" height="55" fill="#fdf3e1" stroke="#b9770e" stroke-width="2" />
<text x="320" y="243" text-anchor="middle" font-size="13" fill="#111111">PLC AI Channel</text>
<text x="320" y="261" text-anchor="middle" font-size="11" fill="#111111">shunt + ADC</text>
<polyline points="95,110 95,72 250,72" fill="none" stroke="#111111" stroke-width="2" />
<polyline points="390,72 530,72 530,247 390,247" fill="none" stroke="#111111" stroke-width="2" />
<polyline points="250,247 95,247 95,200" fill="none" stroke="#111111" stroke-width="2" />
<line x1="530" y1="105" x2="530" y2="150" stroke="#c0392b" stroke-width="2" marker-end="url(#a2)" />
<text x="540" y="130" font-size="12" fill="#c0392b">I = 4–20 mA</text>
<text x="104" y="66" font-size="12" fill="#111111">+</text>
<text x="104" y="240" font-size="12" fill="#111111">−</text>
</svg>

Current path: supply (+) → transmitter → PLC input (shunt) → supply (−).

#### 3-Wire Transmitter

Separate wires for power (+V), signal output, and a shared common. The transmitter draws operating current from the supply and sources or sinks the signal current.

#### 4-Wire Transmitter (Self-Powered, Active)

The device has a dedicated power supply (for example 24 VDC or mains AC) on two wires and provides an output current signal on two additional wires. The device either **sources** the loop current itself (active output) or **sinks** current from an external supply (passive output, depending on the model).

#### Comparison of Topologies

| Topology | Wires | Power Source for Device | Who Supplies Loop Voltage | Typical Devices |
| --- | --- | --- | --- | --- |
| 2-wire | 2 | Loop itself | External or PLC-provided 24 V | Pressure, temperature, and level transmitters |
| 3-wire | 3 | Separate power conductor | Supply feeds device and signal | Certain analyzers and sensors |
| 4-wire (active output) | 4 | Separate power supply | Transmitter output sources current | Magnetic flowmeters, analyzers |
| 4-wire (passive output) | 4 | Separate power supply | External loop supply | Some flowmeters and analyzers |

#### PLC Input Channel Connection Types

PLC AI modules commonly support one or more of these connection styles, depending on the model and terminal wiring:

| Module Connection | Description | Used With |
| --- | --- | --- |
| 2-wire input | Module supplies loop power to a loop-powered transmitter | 2-wire transmitters |
| 4-wire input (passive) | Module only measures current; an external source drives the loop | Active 4-wire transmitters, external loop supplies |
| Isolated or non-isolated | Whether channels are galvanically isolated from each other and the backplane | Depends on ground-loop risk |

Some modules choose between 2-wire and 4-wire behavior by terminal assignments, jumpers, or software configuration. Others support only one style. Verify before wiring.

### Loop Power and Compliance

#### Compliance Voltage

The loop supply must provide enough voltage so that the transmitter's current regulator can maintain the desired current at the highest current (20 mA) while overcoming all series resistances.

$$V_{supply} \ge V_{tx,min} + I_{max} \cdot R_{loop}$$

where $R_{loop}$ is the sum of the shunt resistance, cable resistance, barriers, isolators, indicators, and any other series elements. Solving for the maximum loop resistance:

$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

**Example**

A loop uses a 24 V supply. The transmitter requires a minimum of 10.5 V at its terminals. The loop contains a 250 Ω PLC shunt, 40 Ω of cable resistance, and a 20 Ω local indicator.

$$R_{loop} = 250 + 40 + 20 = 310\ \Omega$$



$$R_{loop,max} = \frac{24 - 10.5}{0.020} = 675\ \Omega$$

Since $310\ \Omega \le 675\ \Omega$, the loop is within compliance. The voltage across the transmitter at 20 mA is:

$$V_{tx} = 24 - (0.020 \times 310) = 17.8\ \text{V}$$

which exceeds the 10.5 V minimum.

Loop-powered transmitters often specify minimum operating voltage (commonly roughly 10 V to 12 V, device-dependent) and may require more voltage when HART communication or alarm current (for example 21–23 mA) is in use. Check the transmitter datasheet.

#### Cable Resistance Estimate

$$R_{cable} = \rho_{\Omega/m} \cdot 2L$$

For 1.5 mm² copper conductor, resistance is roughly 0.0121 Ω/m (about 12.1 Ω/km per conductor at 20 °C). A 500 m run (two conductors, out and back) adds approximately:

$$R_{cable} \approx 0.0121 \times 2 \times 500 \approx 12.1\ \Omega$$

This is small compared with typical shunt values, which is why 4–20 mA tolerates long cable runs.

### Signal Range and Fault Signaling

#### Nominal and Extended Regions

```mermaid
flowchart LR
    A["0 to 3.6 mA: Fail-low / wire break"] --> B["3.6 to 3.8 mA: Under-range zone"]
    B --> C["3.8 to 4 mA: Slight under-range"]
    C --> D["4 to 20 mA: Live measurement 0 to 100 percent"]
    D --> E["20 to 20.5 mA: Slight over-range"]
    E --> F["20.5 to 21 mA: Over-range zone"]
    F --> G["Above 21 mA: Fail-high alarm"]
```

#### NAMUR NE43

NAMUR NE43 is a widely adopted recommendation for failure information from 4–20 mA transmitters. Commonly cited values:

| Region | Current |
| --- | --- |
| Fail-low (failure information) | ≤ 3.6 mA |
| Valid measurement and overrange margin | 3.8 mA to 20.5 mA |
| Fail-high (failure information) | ≥ 21 mA |

Transmitters are typically configurable for fail-low or fail-high alarm direction. Exact levels (for example 3.6 mA, 3.75 mA, 21 mA, 22.5 mA, 23 mA) vary by manufacturer and configuration. Verify the transmitter's alarm values and make sure the PLC module and program recognize them.

#### Fault Diagnosis from Loop Current

| Observed Current | Likely Meaning |
| --- | --- |
| ≈ 0 mA | Open circuit, no loop power, blown fuse, reversed polarity, dead transmitter |
| 3.6 mA or below | Transmitter fail-low alarm, or loop fault |
| 4 mA | Process at 0% of span |
| 20 mA | Process at 100% of span |
| 21 mA or above | Transmitter fail-high alarm, sensor failure, or loop short on some topologies |
| Stuck at a fixed value | Transmitter in fixed-current (loop test) mode, or frozen output |

### Resolution and Accuracy

#### Quantization Step

An $N$-bit converter spanning the 16 mA measurement range has a step size of approximately:

$$LSB = \frac{16\ \text{mA}}{2^N}$$

| ADC Resolution | Number of Levels | Approx. Step over 16 mA |
| --- | --- | --- |
| 12-bit | 4096 | 3.9 µA |
| 13-bit | 8192 | 1.95 µA |
| 14-bit | 16384 | 0.98 µA |
| 15-bit | 32768 | 0.49 µA |
| 16-bit | 65536 | 0.24 µA |

In engineering terms for a 0–100 bar transmitter and a 12-bit input mapped across the full 16 mA span, one step represents approximately $100/4096 \approx 0.024$ bar.

Actual accuracy depends on more than bit depth, including gain and offset error, temperature drift, linearity, shunt tolerance, noise, filtering, and the transmitter's own accuracy. Total system accuracy is typically dominated by the transmitter and by calibration quality, not by the ADC bit count. Consult module specifications for "accuracy at 25 °C" and "temperature coefficient" figures.

#### Shunt Resistor Effects

The measurement relies on the actual shunt resistance. A shunt with tolerance $\pm 0.1\%$ and a temperature coefficient of $\pm 25$ ppm/°C introduces a systematic error that is usually part of the specified module accuracy.

### Raw Counts and Scaling

After conversion, the PLC stores an integer raw value. The mapping is manufacturer- and module-specific.

| Platform Convention (Examples) | Nominal 4–20 mA Mapping |
| --- | --- |
| Siemens SIMATIC (common analog modules) | 4 mA = 0, 20 mA = 27648 (with overrange up to about 32511) |
| Many 12-bit or 16-bit generic modules | 4 mA = 0 (or 819), 20 mA = 4095 (or 4095 scaled) or 65535 (varies) |
| Modules with direct engineering units | Value reported in mA×1000 or in a configured unit |

[Inference] Some modules map 0–20 mA to the full-scale count, which places 4 mA at roughly 20% of full scale (for example 819 of 4095), so using the wrong mapping gives incorrect scaling. Always confirm the range type configured for the channel (4–20 mA versus 0–20 mA) and the corresponding count values.

#### General Scaling Formula

$$EU = EU_{min} + \frac{Raw - Raw_{4mA}}{Raw_{20mA} - Raw_{4mA}}\left(EU_{max} - EU_{min}\right)$$

**Example**

A module maps 4 mA to 0 and 20 mA to 27648. A pressure transmitter spans 0–16 bar.

| Current | Raw Counts | Pressure |
| --- | --- | --- |
| 4 mA | 0 | 0 bar |
| 8 mA | 6912 | 4 bar |
| 12 mA | 13824 | 8 bar |
| 16 mA | 20736 | 12 bar |
| 20 mA | 27648 | 16 bar |

For a raw value of 10000:

$$EU = 0 + \frac{10000 - 0}{27648 - 0}(16 - 0) \approx 5.787\ \text{bar}$$

Counts corresponding to the NE43 thresholds on this mapping:

- 3.6 mA: $\frac{3.6 - 4}{16} \times 27648 \approx -691$
- 3.8 mA: $\frac{3.8 - 4}{16} \times 27648 \approx -346$
- 20.5 mA: $\frac{20.5 - 4}{16} \times 27648 = 28512$
- 21 mA: $\frac{21 - 4}{16} \times 27648 = 29376$

Whether the module reports counts below 4 mA or above 20 mA, or clamps and flags them with diagnostic bits, varies by product.

### Structured Text Examples

#### Input Scaling with Fault Detection

**Example**

```iecst
FUNCTION_BLOCK FB_AI_4_20mA
VAR_INPUT
    Raw       : INT;             // Raw counts from the AI channel
    Raw4mA    : INT   := 0;      // Counts at 4 mA
    Raw20mA   : INT   := 27648;  // Counts at 20 mA
    EuMin     : REAL  := 0.0;    // Engineering value at 4 mA
    EuMax     : REAL  := 16.0;   // Engineering value at 20 mA
    WireBrkLo : INT   := -691;   // ~3.6 mA threshold in counts
    WireBrkHi : INT   := 29376;  // ~21 mA threshold in counts
END_VAR
VAR_OUTPUT
    Eu        : REAL;            // Scaled value (held on fault)
    PctSpan   : REAL;            // Percent of span
    FaultLo   : BOOL;            // Below fail-low threshold
    FaultHi   : BOOL;            // Above fail-high threshold
    Valid     : BOOL;            // TRUE when signal is usable
END_VAR
VAR
    Span : REAL;
END_VAR

FaultLo := Raw < WireBrkLo;
FaultHi := Raw > WireBrkHi;
Valid   := NOT (FaultLo OR FaultHi);

IF Valid THEN
    Span := INT_TO_REAL(Raw20mA - Raw4mA);
    IF Span <> 0.0 THEN
        PctSpan := INT_TO_REAL(Raw - Raw4mA) / Span * 100.0;
        Eu      := EuMin + (PctSpan / 100.0) * (EuMax - EuMin);
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Raw | FaultLo | FaultHi | Valid | Eu (bar) | PctSpan |
| --- | --- | --- | --- | --- | --- |
| 0 | FALSE | FALSE | TRUE | 0.0 | 0.0 |
| 13824 | FALSE | FALSE | TRUE | 8.0 | 50.0 |
| 27648 | FALSE | FALSE | TRUE | 16.0 | 100.0 |
| −900 | TRUE | FALSE | FALSE | held | held |
| 30000 | FALSE | TRUE | FALSE | held | held |

The function block retains its output values between scans on fault because output variables keep their last value in typical IEC 61131-3 implementations. Confirm retention behavior on your platform.

#### Output Scaling (Engineering Units to Counts)

**Example**

```iecst
FUNCTION_BLOCK FB_AO_4_20mA
VAR_INPUT
    Eu        : REAL;            // Desired engineering value
    EuMin     : REAL  := 0.0;    // Value at 4 mA
    EuMax     : REAL  := 100.0;  // Value at 20 mA
    Cnt4mA    : INT   := 0;      // Output counts for 4 mA
    Cnt20mA   : INT   := 27648;  // Output counts for 20 mA
END_VAR
VAR_OUTPUT
    Cnt       : INT;             // Value written to AO channel
END_VAR
VAR
    Pct : REAL;
END_VAR

IF EuMax <> EuMin THEN
    Pct := (Eu - EuMin) / (EuMax - EuMin);
ELSE
    Pct := 0.0;
END_IF;

// Clamp to 0..1
IF Pct < 0.0 THEN Pct := 0.0; END_IF;
IF Pct > 1.0 THEN Pct := 1.0; END_IF;

Cnt := REAL_TO_INT(INT_TO_REAL(Cnt4mA) +
                   Pct * INT_TO_REAL(Cnt20mA - Cnt4mA));
END_FUNCTION_BLOCK
```

#### Signal Filtering (First-Order Low-Pass)

Analog inputs often need filtering to reduce noise before use in control logic. A discrete first-order filter is:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the scan or sample time and $T_f$ is the filter time constant.

**Example**

```iecst
// Run at a fixed cycle time (e.g., in a cyclic interrupt OB or periodic task)
Alpha := Ts / (Tf + Ts);
Y     := Y + Alpha * (X - Y);
```

For $T_s = 0.1$ s and $T_f = 0.9$ s, $\alpha = 0.1$. Excessive filtering delays response to real process changes, so match it to process dynamics.

### Analog Output Channels (Current Outputs)

A PLC **current output** module acts as a controlled current source. It drives a **load** (for example a valve positioner input, an I/P converter, or a drive's analog input) with a current proportional to the digital value.

| Parameter | Typical Consideration |
| --- | --- |
| Output range | 4–20 mA, 0–20 mA, sometimes with underrange and overrange margins |
| Maximum load resistance | Module-specific compliance limit (commonly several hundred ohms; verify datasheet) |
| Resolution | Typically 12 to 16 bit |
| Fault behavior | Often configurable as hold last value, substitute value, or de-energize (0 mA) on CPU stop or communication loss |
| Wire-break detection | Many modules diagnose an open output loop |

**Output compliance:**

$$R_{load,max} = \frac{V_{out,max}}{I_{max}}$$

For a module with 12 V maximum output compliance, 20 mA, the maximum load is:

$$R_{load,max} = \frac{12}{0.020} = 600\ \Omega$$

Exceeding the allowed load resistance prevents the module from reaching 20 mA.

**Safe-state planning:** choose stop and fault behavior that drives the actuator to a safe condition. For example, a fail-closed valve typically moves to its spring-return position when the current falls to 0 mA, but actual behavior depends on positioner design and configuration.

### HART Communication on the Loop

**HART** (Highway Addressable Remote Transducer) superimposes a digital signal on the 4–20 mA analog signal.

| Parameter | Value |
| --- | --- |
| Modulation | Frequency-shift keying (Bell 202 standard) |
| Logic 1 (mark) | 1200 Hz |
| Logic 0 (space) | 2200 Hz |
| Signal amplitude | Approximately ±0.5 mA |
| Data rate | 1200 bps |
| DC effect | Averages to zero, so the analog value is undisturbed |

HART supports remote configuration, diagnostics, and multi-variable access over the same pair of wires. A standard analog input module reads only the analog component and ignores the HART signal, though the loop must meet minimum impedance requirements (commonly a loop resistance of roughly 230–600 Ω is recommended for HART communication; verify the specification). HART-capable AI modules, external HART multiplexers, or gateways are needed to read the digital data from a PLC.

[Inference] Very low-impedance receivers or certain loop-powered isolators may attenuate the HART signal. Check HART compatibility when adding components to the loop.

### Isolation, Grounding, and Shielding

#### Isolation Types

| Type | Description | Use |
| --- | --- | --- |
| Non-isolated channel | Channels share a common reference with the module or backplane | Simple, low-cost, short and clean installations |
| Channel-to-backplane isolation | Field side isolated from the PLC logic | Standard on many modules |
| Channel-to-channel isolation | Each channel isolated from every other | Prevents interactions among loops with different ground potentials |
| External signal isolator | Separate isolator between field device and PLC | Breaks ground loops, adds galvanic separation, or converts signals |

#### Ground Loop Risk

When two points of a loop are grounded at different potentials, a circulating current can add an error to the signal. Mitigations include:

- Ground the loop at **one point only**.
- Use isolated input channels or external signal isolators.
- Avoid sharing a single loop supply common among loops that connect to differently grounded devices unless the module is isolated.

#### Cable and Shield Practices

- Use **shielded twisted-pair** cable.
- Terminate the cable shield at **one end only** (typically the cabinet or PLC end) unless the site standard dictates otherwise.
- Separate analog cabling from power cables, VFD motor leads, and relay wiring. Cross at right angles when unavoidable.
- Keep conductor pairs twisted as close as possible to the terminals.
- Use ferrules and properly torqued terminals to avoid intermittent contact.

### Hazardous Areas and Protection

In potentially explosive atmospheres, 4–20 mA loops use **intrinsically safe (IS)** design: **Zener barriers** or **galvanic isolators** (isolated barriers) limit the energy that can reach the hazardous area.

| Barrier Type | Behavior |
| --- | --- |
| Zener barrier | Shunt-diode limiter with a required high-integrity safety ground; adds series resistance to the loop |
| Galvanic isolator | Provides galvanic isolation, often powers the loop, and does not need a dedicated safety ground |

Barriers add series resistance and voltage drop, so they must be included in the compliance calculation. Intrinsic safety installations must follow the applicable standards and entity parameters (for example IEC 60079 series, depending on region), and device certificates must match the barrier.

### Commissioning and Loop Checking

```mermaid
flowchart TD
    A["Verify wiring and polarity"] --> B["Confirm loop power present"]
    B --> C["Measure loop current with calibrator or multimeter in series"]
    C --> D["Inject 4, 8, 12, 16, 20 mA"]
    D --> E["Compare PLC reading to expected values"]
    E --> F{"Within tolerance?"}
    F -- "Yes" --> G["Document and sign off"]
    F -- "No" --> H["Check range config, shunt, scaling, wiring"]
    H --> D
```

#### Five-Point Check

Typical loop calibration uses 0%, 25%, 50%, 75%, and 100% of span.

| % Span | Current | Expected PLC Counts (0–27648 map) |
| --- | --- | --- |
| 0% | 4 mA | 0 |
| 25% | 8 mA | 6912 |
| 50% | 12 mA | 13824 |
| 75% | 16 mA | 20736 |
| 100% | 20 mA | 27648 |

**Procedure notes:**

- To measure current with a multimeter, place the meter **in series** with the loop (never across the supply). Select the mA range and use the correct meter jacks.
- Many transmitters provide a test diode or test terminals that permit measurement without breaking the loop.
- A loop calibrator can source or simulate a transmitter and provide precise currents.
- Record as-found and as-left values for calibration records.

### Troubleshooting

| Symptom | Possible Cause | Check |
| --- | --- | --- |
| PLC reads about 0 mA | Open loop, no power, blown fuse, reversed polarity, dead transmitter | Measure loop voltage at the supply and at the transmitter; verify continuity |
| Reading near 3.6 mA or below | Transmitter fail-low alarm, damaged sensor | Read HART diagnostics or transmitter display |
| Reading above 21 mA | Transmitter fail-high alarm, wiring fault | Check alarm configuration and sensor integrity |
| Reading at 4 mA, process not at zero | Transmitter range misconfigured or in fixed-output test mode | Verify transmitter range and output mode |
| Reading does not reach 20 mA | Insufficient loop voltage or excess loop resistance | Perform a compliance calculation; measure supply and terminal voltages |
| Noisy or jumping reading | Poor shielding, EMI from a VFD, loose terminal, ground loop | Inspect shield, check terminals, add filtering or isolation |
| Constant offset error | Calibration drift, wrong range type (0–20 mA vs 4–20 mA), scaling mistake | Compare against calibrator injection; verify module range |
| Value negative at 4 mA | Count mapping or range configuration mismatch | Review module configuration and scaling constants |
| Interference when two receivers are in series | Added burden or shared ground | Review series resistance and grounding |
| Analog output not moving actuator | Load exceeds compliance, wrong range, no loop power for passive output | Measure output current at terminals; verify configuration and load resistance |

### Design Checklist

1. Identify each device's topology (2-wire, 3-wire, 4-wire, active or passive) and match the AI module connection style.
2. Verify the minimum transmitter voltage and compute the loop compliance with all series elements.
3. Confirm the module's configured range type (4–20 mA versus 0–20 mA) and count mapping.
4. Define fault thresholds based on NAMUR NE43 or the transmitter's actual alarm levels.
5. Choose isolated channels or external isolators where grounding differences are possible.
6. Use shielded twisted-pair cable and a single-point shield termination.
7. Account for intrinsic safety barriers and HART requirements in the resistance budget.
8. Implement scaling, clamping, filtering, and fault handling in the PLC program.
9. Plan loop checks at five points and document calibration results.
10. Define safe output behavior for CPU stop or communication failure on analog outputs.

**Conclusion**

The 4–20 mA current loop remains the preferred signaling method for industrial analog measurement and control. Its constant-current behavior, live-zero fault detection, support for two-wire loop-powered devices, long-distance capability, and superior noise immunity make it robust. Reliable operation depends on matching the loop topology to the PLC module, meeting loop compliance requirements, configuring the correct range and scaling, handling fault conditions in software, and applying sound grounding and shielding practices. Specific counts, ranges, thresholds, and wiring options are product-specific, so always verify them against manufacturer documentation.

**Related Topics**

- Voltage analog signals (0–10 V, ±10 V) and comparison with current signals
- Analog-to-digital conversion: resolution, sampling, and quantization
- Digital-to-analog conversion and analog output module design
- Analog scaling and normalization in PLC programs
- HART protocol, WirelessHART, and smart transmitter diagnostics
- Intrinsic safety barriers and hazardous-area loops
- Ground loops, galvanic isolation, and signal isolators
- NAMUR NE43 and NE107 diagnostic standards
- Loop calibration, loop calibrators, and as-found/as-left records
- Analog filtering and noise-reduction techniques
- Single-ended versus differential analog inputs
- Valve positioners, I/P converters, and VFD analog references