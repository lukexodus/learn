## Single Ended and Differential Inputs


### Overview

Analog input modules connect to field signals in one of two fundamental ways: **single-ended** or **differential**. The distinction concerns how the module measures a voltage. A single-ended input measures the voltage of one signal wire relative to a common reference shared by the module (often called analog common or ground). A differential input measures the voltage *difference* between two signal wires, neither of which is required to be at the module's reference potential.

The choice affects noise immunity, wiring cost, channel count, accuracy, and the likelihood of ground loop problems. Differential inputs reject disturbances that appear equally on both conductors, while single-ended inputs treat any disturbance between the signal wire and the common as part of the signal.

**Key Points**

- Single-ended: one wire per channel plus a shared common; measures $V_{in}$ relative to common.
- Differential: two wires per channel (positive and negative); measures $V_{+} - V_{-}$.
- Differential inputs reject common-mode noise and tolerate ground potential differences within a specified range.
- Single-ended inputs offer higher channel density and lower wiring cost, but are more susceptible to noise and ground offsets.
- Many modules allow per-channel or per-module selection between the two modes, either by jumpers, switches, or software configuration.

### Foundations: Signals, Reference, and Noise

#### Voltage Is a Difference

Every voltage measurement is the difference between two points. In a single-ended measurement, one of those points is the module's analog common. In a differential measurement, both points are signal conductors. This leads to two distinct signal components:

- **Differential-mode (normal-mode) signal:** the voltage between the two signal conductors. This is the desired information.
- **Common-mode voltage:** the voltage that appears equally on both conductors relative to the module's reference. This is typically unwanted and arises from ground potential differences, induced noise, or a bias in the sensor.

For two conductors with voltages $V_{+}$ and $V_{-}$ relative to the module reference:

$$V_{diff} = V_{+} - V_{-}$$



$$V_{cm} = \frac{V_{+} + V_{-}}{2}$$

**Example**

A sensor outputs a 2.000 V differential signal while sitting at a ground potential 3.0 V above the module's common. The two conductors are at 4.0 V and 2.0 V relative to the module common.

$$V_{diff} = 4.0 - 2.0 = 2.0\ \text{V}$$



$$V_{cm} = \frac{4.0 + 2.0}{2} = 3.0\ \text{V}$$

A differential input resolves the 2.0 V signal despite the 3.0 V common-mode offset, provided 3.0 V is within the module's common-mode range. A single-ended input referenced to the module common would misread the signal because of the ground offset.

#### Sources of Common-Mode Voltage

| Source | Description |
| --- | --- |
| Ground potential differences | Separate ground points in a plant can differ by volts due to fault currents or return currents |
| Capacitive coupling | Electric fields from power wiring couple equally into both conductors |
| Inductive coupling | Magnetic fields from heavy current conductors induce similar voltages in nearby conductors |
| Sensor bias | Bridge and thermocouple sensors may sit at a DC offset |
| Switching transients | Variable frequency drives and relay coils inject high-frequency noise |

#### Floating, Grounded, and Referenced Sources

The type of signal source determines the correct input configuration.

| Source type | Definition | Examples |
| --- | --- | --- |
| Grounded (referenced) source | One side of the source is tied to a building or machine ground | Many transmitters with grounded output, grounded thermocouple junction, sensor sharing the PLC panel ground |
| Floating (non-referenced) source | Neither side is tied to ground; the source has no fixed relationship to the module reference | Battery-powered sensors, isolated transmitters, ungrounded thermocouples, transformer-coupled signals |

[Inference] Floating sources connected to a differential input generally require a bias return path, such as a high-value resistor from each input to analog common, so the input stays within the amplifier's common-mode range. Consult the module documentation for the recommended arrangement.

### Single-Ended Inputs

#### Concept

In a single-ended configuration, each channel has one signal terminal, and all channels share one common terminal (or each channel has its own return terminal internally tied to the same common). The module measures:

$$V_{measured} = V_{in} - V_{common}$$

The module's common is assumed to be the same potential as the signal's reference. When the signal source ground and the module common differ, the difference adds directly to the measurement.

```mermaid
flowchart LR
    subgraph Field["Field device"]
        S["Signal source"]
    end
    subgraph Module["Analog input module"]
        CH1["Channel input + (to ADC via multiplexer)"]
        COM["Shared analog common"]
    end
    S -->|"Signal wire"| CH1
    S -->|"Return wire to common"| COM
```

#### Error from Ground Offset

If the source ground sits at $V_{g}$ relative to the module common, the reading becomes:

$$V_{measured} = V_{signal} + V_{g}$$

**Example**

A 0-10 V transmitter output reads 5.00 V at the source. The transmitter ground is 0.2 V above the module common because of return current in a shared ground conductor.

$$V_{measured} = 5.00 + 0.20 = 5.20\ \text{V}$$

This is a 2 percent of full-scale error that no calibration of the module can remove, because it originates in the installation.

#### Advantages

- Highest channel density: with $N$ channels, only $N + 1$ terminals are needed (or $N$ terminals plus a shared common).
- Lower module cost and lower wiring cost.
- Simple wiring when sensors are close to the module and share a clean ground.
- Suitable for high-level signals (for example 0-10 V) in low-noise cabinets.

#### Limitations

- Susceptible to noise picked up on the signal wire and on the common return.
- Susceptible to ground potential differences between the sensor and the module.
- Shared common conductor can couple signals between channels (return current from one channel creates a voltage drop seen by others).
- Less suitable for low-level signals (millivolt range), long cable runs, or noisy environments.
- Poor performance with floating or bridge-type sensors unless carefully referenced.

#### Typical Applications

- 0-10 V sensors and potentiometers in the same cabinet as the PLC
- Short runs to local indicators and operator panel analog controls
- Cost-sensitive applications with high-level signals

### Differential Inputs

#### Concept

A differential input uses two terminals per channel, an IN+ and an IN-. The module's input amplifier (an instrumentation amplifier or difference amplifier) amplifies the voltage between them and attempts to reject whatever is common to both:

$$V_{out} = A_d \left(V_{+} - V_{-}\right) + A_{cm} V_{cm}$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain, ideally zero.

```mermaid
flowchart LR
    subgraph Field["Field device"]
        S["Signal source: V+ and V-"]
    end
    subgraph Module["Analog input module"]
        P["Channel IN+"]
        N["Channel IN-"]
        AMP["Differential amplifier"]
        ADC["ADC"]
    end
    S -->|"Wire 1"| P
    S -->|"Wire 2"| N
    P --> AMP
    N --> AMP
    AMP --> ADC
```

#### Common-Mode Rejection Ratio (CMRR)

The ability of the amplifier to reject common-mode signals is quantified by the CMRR:

$$CMRR = \frac{A_d}{A_{cm}}$$

Expressed in decibels:

$$CMRR_{dB} = 20 \log_{10}\left(\frac{A_d}{A_{cm}}\right)$$

The input-referred error caused by a common-mode voltage is:

$$V_{error} = \frac{V_{cm}}{CMRR}$$

**Example**

A module has a CMRR of 80 dB (a ratio of 10,000:1). A 5 V common-mode voltage produces an input-referred error of:

$$V_{error} = \frac{5\ \text{V}}{10000} = 0.5\ \text{mV}$$

On a 0-10 V range, this equals 0.005 percent of full scale. At 60 dB (1000:1), the same common-mode voltage would produce 5 mV, or 0.05 percent of full scale.

[Unverified] CMRR typically degrades at higher frequencies and with imbalance between the source impedances of the two conductors. Datasheets specify CMRR at particular frequencies (often DC and 50/60 Hz); consult the module documentation for the applicable figure.

#### Common-Mode Voltage Range

The amplifier operates correctly only if both inputs stay within a specified range relative to the module reference. Exceeding it causes clipping, distortion, or damage:

$$V_{cm,min} \le V_{+} \le V_{cm,max} \quad \text{and} \quad V_{cm,min} \le V_{-} \le V_{cm,max}$$

In addition, the signal peak must remain within the input range:

$$\left|V_{cm}\right| + \frac{\left|V_{diff}\right|}{2} \le V_{cm,max}$$

**Example**

A module has a common-mode range of ±11 V and a differential range of ±10 V. A source with 8 V of common-mode offset and a 10 V peak-to-peak differential signal gives:

$$8 + \frac{10}{2} = 13\ \text{V}$$

This exceeds the 11 V limit, so the input would clip even though the differential signal is within its own range. A module with larger common-mode tolerance, a signal isolator, or a corrected grounding scheme is required.

#### Input Impedance and Bias Currents

Differential amplifiers draw small bias currents through the input terminals. If the source is floating, those currents have no return path, and the inputs can drift to the supply rails (often appearing as a saturated or erratic reading). A bias path is provided by connecting a resistor from each input to the module's analog common.

| Bias resistor value | Effect |
| --- | --- |
| Too low (for example a few hundred ohms) | Loads the source and reduces differential accuracy |
| Moderate (for example 10 kΩ to 1 MΩ range) | Gives bias path with limited loading, typical starting range |
| Too high | Bias current may still drive the input out of range |

[Unverified] The best resistor value depends on the amplifier's bias current, the source impedance, and the module design. Verify against the module manual.

For a thermocouple on a differential input, a single resistor from the negative input to common (commonly in the megohm range) is sometimes used, which also serves a burnout-detection function on certain modules.

#### Advantages

- Rejects common-mode noise and ground potential differences within the specified range.
- Better accuracy with low-level signals (thermocouples, bridge sensors, millivolt sources).
- Eliminates the shared-common coupling problem between channels.
- Works well with long cables and noisy industrial environments.
- Supports measurement of floating sources with proper biasing.

#### Limitations

- Requires two terminals per channel, so roughly half the channel density for the same module size.
- More expensive per channel.
- Rejection is imperfect and degrades with source impedance imbalance and frequency.
- Requires bias resistors for floating sources.
- Common-mode range is limited; excessive common-mode voltage can saturate or damage the inputs.

### Comparison

| Feature | Single-ended | Differential |
| --- | --- | --- |
| Terminals per channel | 1 plus shared common | 2 |
| Measured quantity | $V_{in}$ relative to module common | $V_{+} - V_{-}$ |
| Common-mode noise rejection | None (noise on signal or common is measured) | Strong within CMRR and range |
| Ground offset tolerance | Poor | Good within common-mode range |
| Channel density | Highest | About half |
| Cost per channel | Lowest | Higher |
| Suitability for low-level signals | Poor | Good |
| Cable length tolerance | Short | Longer |
| Channel crosstalk through common | Possible | Reduced |
| Floating source handling | Needs reference | Needs bias path |

### Pseudo-Differential Inputs

Some modules use a **pseudo-differential** (or single-ended with remote sense) arrangement. All channels share one common sense input (for example, a "COM" or "AIGND" terminal), and the module measures each channel relative to that sense terminal rather than relative to the module's internal ground. This rejects ground offsets and noise that appear on the shared return, but because the negative side is shared among channels, it cannot reject noise that differs between channels.

```mermaid
flowchart TD
    A["Input configuration"] --> B["Single-ended: measured against module internal ground"]
    A --> C["Pseudo-differential: measured against shared sense terminal"]
    A --> D["True differential: each channel has its own IN+ and IN-"]
    B --> E["Highest density, lowest noise rejection"]
    C --> F["Rejects shared return offsets, moderate density"]
    D --> G["Best noise rejection, lowest density"]
```

### Choosing Between Single-Ended and Differential

#### Decision Factors

| Factor | Favors single-ended | Favors differential |
| --- | --- | --- |
| Signal level | High (several volts) | Low (millivolts) |
| Cable length | Short (within panel) | Long (tens or hundreds of meters) |
| Electrical environment | Quiet | Noisy (drives, welders, contactors) |
| Ground reference | Common, clean ground | Separate or uncertain grounds |
| Sensor type | Simple 0-10 V sources | Bridges, thermocouples, floating sources |
| Channel count | Many channels needed | Fewer channels, higher fidelity |
| Cost | Primary constraint | Performance is primary |

#### Decision Process

```mermaid
flowchart TD
    A["Identify signal and source"] --> B{"Signal level below about 100 mV?"}
    B -->|"Yes"| D["Use differential input"]
    B -->|"No"| C{"Long cable or noisy environment?"}
    C -->|"Yes"| D
    C -->|"No"| E{"Sensor ground shared with PLC common?"}
    E -->|"No or uncertain"| D
    E -->|"Yes"| F{"Need maximum channel count?"}
    F -->|"Yes"| G["Single-ended acceptable"]
    F -->|"No"| D
    D --> H["Check common-mode range and add bias path for floating source"]
    G --> I["Keep wiring short, separate from power cables"]
```

### Current Inputs (4-20 mA) and Their Configuration

Current inputs convert the loop current into a voltage across a shunt resistor, and the module then measures that voltage. The shunt placement determines how the channel behaves electrically.

$$V_{shunt} = I \times R_{shunt}$$

- **Single-ended current input:** one end of the shunt is connected internally to analog common. The loop return connects to that common. All channels using a common return share it, so a ground offset or return current from other devices can cause error.
- **Differential current input:** the shunt sits between IN+ and IN-, and the differential amplifier measures the voltage across it. The loop is isolated from the module common (within the common-mode range), which improves rejection of ground offsets. Many modules also provide galvanic isolation between channels.

**Example**

A 4-20 mA signal across a 250 Ω shunt gives a differential voltage of 1 V to 5 V. With a 5 V common-mode offset between the field ground and the module reference, a differential input with 80 dB CMRR reads the signal with an additional error of:

$$\frac{5}{10000} = 0.5\ \text{mV}$$

which is about 0.0125 percent of the 4 V span. A single-ended input with the same offset would add up to 5 V of error, making the reading unusable.

[Unverified] Many modules internally tie current-input channels in ways that differ from the voltage-input configuration. Always check how the manual describes shunt placement and the allowed wiring for current inputs on each channel.

### Isolation and Its Relationship to Differential Inputs

Differential and isolated inputs are related but distinct concepts:

| Concept | Meaning |
| --- | --- |
| Differential input | Measures the voltage between two conductors; tolerates common-mode voltage up to a limited range (typically a few volts to a few tens of volts) |
| Galvanic isolation | Breaks the electrical connection between field and logic side using transformers, optocouplers, or capacitive barriers; tolerates much higher potential differences (hundreds of volts or more) |

A differential input that is not isolated is still electrically connected to the module's reference through the amplifier's input stage and has a finite common-mode range. Isolated channels remove that restriction and also eliminate ground loops entirely. Isolation can be:

- **Channel-to-backplane:** separates all field circuits from the PLC logic.
- **Channel-to-channel:** each channel isolated from every other channel.
- **Group isolation:** a group of channels shares a reference but the group is isolated from the backplane.

[Inference] Channel-to-channel isolation is especially valuable when connecting multiple loop-powered or grounded sensors at different potentials, since non-isolated shared references can create unintended current paths between channels.

### Wiring and Installation Practices

#### General

- Use shielded twisted-pair cable for analog signals. Twisting makes induced noise appear nearly equally on both conductors, which a differential input rejects.
- Terminate the shield at one end only, typically at the PLC panel end, unless the manufacturer specifies otherwise, to avoid ground loop currents.
- Separate analog cabling from power, motor, and VFD cables. Cross at right angles where necessary.
- Keep unshielded conductor length at the terminals as short as possible.
- Use the correct terminal for each function (IN+, IN-, analog common, shield).

#### Single-Ended Wiring

- Run the signal and its return as a twisted pair back to the specific signal and common terminals.
- Avoid daisy-chaining returns from many sensors on a single thin common conductor; the voltage drop on the common corrupts other channels.
- Connect all analog commons at one point to avoid ground loops.
- Keep wiring short.

#### Differential Wiring

- Connect both conductors of a twisted pair to IN+ and IN-, preserving polarity.
- For grounded sources, connect the source's ground side to IN- (or follow the module's wiring diagram) so the common-mode voltage stays within range.
- For floating sources, add bias resistors from IN+ and IN- to analog common (or follow the manufacturer's recommended method).
- Do not connect analog common to a noisy ground simply to force the signal into range; address the grounding issue directly.

#### Example: Floating Thermocouple on a Differential Channel

1. Connect the thermocouple positive lead to IN+ and the negative lead to IN-.
2. Provide a bias path, such as a resistor (value per the manufacturer) from IN- to analog common.
3. Shield the cable and terminate the shield at the module end only.
4. Configure the channel as differential and select the thermocouple type in the module settings.

### Configuration in the PLC

#### Typical Configuration Parameters

| Parameter | Options |
| --- | --- |
| Input mode | Single-ended, differential, or pseudo-differential (platform dependent) |
| Signal type | Voltage (for example ±10 V, 0-10 V, 1-5 V) or current (4-20 mA, 0-20 mA) |
| Range | Selected per channel or per module |
| Channel enable | Enabled or disabled |
| Filter | Notch frequency selection for 50/60 Hz or faster settings |
| Data format | Integer counts, floating point, or engineering units |
| Diagnostics | Wire-break, underrange, overrange enable |

[Unverified] Option names, jumpers, and DIP switch settings differ among vendors and module families. Some modules fix the mode in hardware for each channel group.

#### Channel Count Impact

Switching from single-ended to differential inputs on a module halves the usable channel count if two input terminals are consumed per channel.

$$N_{diff} = \frac{N_{terminals}}{2}$$

**Example**

A module with 16 input terminals provides 16 single-ended channels or 8 differential channels in software-selectable designs.

### Programming Examples

#### Detecting Out-of-Range Readings and Possible Common-Mode Violations

```iecst
FUNCTION_BLOCK FB_AnalogCheck
VAR_INPUT
    RawIn      : INT;
    OverRange  : BOOL;     // module diagnostic
    UnderRange : BOOL;     // module diagnostic
    WireBreak  : BOOL;     // module diagnostic where supported
    LowLimit   : INT := -200;
    HighLimit  : INT := 27800;
END_VAR
VAR_OUTPUT
    Valid      : BOOL;
    Fault      : BOOL;
    Reason     : INT;      // 0 OK, 1 over, 2 under, 3 wire break, 4 raw out of limits
END_VAR

Fault := FALSE;
Reason := 0;

IF WireBreak THEN
    Fault := TRUE; Reason := 3;
ELSIF OverRange THEN
    Fault := TRUE; Reason := 1;
ELSIF UnderRange THEN
    Fault := TRUE; Reason := 2;
ELSIF (RawIn < LowLimit) OR (RawIn > HighLimit) THEN
    Fault := TRUE; Reason := 4;
END_IF;

Valid := NOT Fault;
END_FUNCTION_BLOCK
```

A saturated reading (stuck at an extreme) often indicates a floating input with no bias path or a common-mode violation, as well as sensor failure.

#### Differential Offset Compensation (Zero Trim)

When a small constant offset remains after proper installation, a zero trim in the program can compensate, though calibrating the module is preferable where possible:

```iecst
FUNCTION_BLOCK FB_ZeroTrim
VAR_INPUT
    Eu        : REAL;       // engineering unit value
    ZeroRef   : BOOL;       // TRUE while the input is at known zero
    Trigger   : BOOL;       // rising edge captures the offset
END_VAR
VAR_OUTPUT
    EuTrimmed : REAL;
END_VAR
VAR
    offset    : REAL := 0.0;
    prevTrig  : BOOL;
END_VAR

IF Trigger AND NOT prevTrig AND ZeroRef THEN
    offset := Eu;
END_IF;
prevTrig := Trigger;

EuTrimmed := Eu - offset;
END_FUNCTION_BLOCK
```

Software trimming corrects only static offsets. It does not remove time-varying common-mode noise.

#### Computing Expected Common-Mode Error

```iecst
FUNCTION CmError : REAL
VAR_INPUT
    Vcm      : REAL;     // common-mode voltage in volts
    CmrrDb   : REAL;     // CMRR in dB
END_VAR
VAR
    ratio : REAL;
END_VAR

ratio := EXPT(10.0, CmrrDb / 20.0);
CmError := Vcm / ratio;
END_FUNCTION
```

**Output**

| Vcm (V) | CMRR (dB) | Error (V) |
| --- | --- | --- |
| 5.0 | 60 | 0.005 |
| 5.0 | 80 | 0.0005 |
| 5.0 | 100 | 0.00005 |

### Graphical Summary

The following illustration contrasts how single-ended and differential inputs treat noise that appears on the signal conductors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Single-Ended versus Differential Measurement (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Single-Ended versus Differential Measurement (svg_diagram)</text>

<text x="195" y="56" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Single-ended</text>

<rect x="40" y="80" width="90" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="85" y="115" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Source</text>

<line x1="130" y1="100" x2="270" y2="100" stroke="`#d9480f`" stroke-width="2" />

<line x1="130" y1="125" x2="230" y2="125" stroke="`#2f9e44`" stroke-width="2" />

<rect x="270" y="80" width="90" height="140" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="315" y="150" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Module</text>

<text x="315" y="166" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">IN vs COM</text>

<line x1="230" y1="125" x2="230" y2="200" stroke="`#2f9e44`" stroke-width="2" />

<line x1="230" y1="200" x2="270" y2="200" stroke="`#2f9e44`" stroke-width="2" />

<text x="195" y="250" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Noise on either wire or common</text>

<text x="195" y="266" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">is measured as signal</text>

<text x="585" y="56" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Differential</text>

<rect x="430" y="80" width="90" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="475" y="115" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Source</text>

<line x1="520" y1="95" x2="660" y2="95" stroke="`#d9480f`" stroke-width="2" />

<line x1="520" y1="125" x2="660" y2="125" stroke="`#1971c2`" stroke-width="2" />

<rect x="660" y="80" width="90" height="140" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="705" y="150" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Module</text>

<text x="705" y="166" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">IN+ minus IN-</text>

<text x="585" y="250" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Noise appearing equally on both wires</text>

<text x="585" y="266" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">cancels in the subtraction</text>

<text x="390" y="310" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Orange: signal conductor | Green: shared common | Blue: second signal conductor</text>

<text x="390" y="328" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Cancellation is limited by the module CMRR and common-mode voltage range</text>

</svg>

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Reading is stuck at an extreme (rail) | Floating source on a differential input without a bias path, or common-mode range exceeded | Add bias resistors to analog common; measure common-mode voltage at the terminals |
| Constant offset that varies with machine operation | Ground potential difference or return current in a shared common (single-ended) | Switch to differential or isolated inputs; use a dedicated heavy return conductor |
| Readings of one channel change when another channel's load changes | Shared common impedance coupling in single-ended wiring | Separate returns; use differential or pseudo-differential mode |
| 50/60 Hz ripple on the reading | Capacitive or inductive pickup on the signal wires | Use shielded twisted pair, a 50/60 Hz notch filter, and better cable routing |
| Noise is worse when the VFD runs | High-frequency common-mode noise exceeds CMRR capability | Use shielded cable terminated correctly, add VFD output filters, or use isolated inputs |
| Reading is correct with one sensor but erratic with another | Grounded versus floating source mismatch | Check source type and wire accordingly (bias path for floating sources) |
| Channel count lower than expected after configuration | Differential mode consumes two terminals per channel | Confirm channel mapping in the hardware configuration and wiring diagram |
| Module damaged or channels fail after commissioning | Common-mode or overvoltage beyond the specified limit | Check maximum input ratings; add isolators or barriers |
| Measured value shifts when the shield is connected | Shield connected to a noisy ground or both ends grounded | Terminate the shield at one end only, at the recommended point |

#### Measuring Common-Mode Voltage

1. Use a multimeter or oscilloscope with the sensor connected and operating.
2. Measure from IN+ to analog common and from IN- to analog common.
3. Compute the average of the two readings to estimate the common-mode voltage, and compare it with the module's common-mode range.
4. Where possible, measure AC components as well as DC, since noise may exceed the DC offset.

[Inference] When using an oscilloscope referenced to earth ground, be aware that the probe ground connection can itself create a ground loop and alter the behavior of the circuit under test. A battery-powered or isolated instrument reduces this risk.

### Common Pitfalls

- **Using single-ended inputs for millivolt-level signals** such as thermocouples or bridge sensors.
- **Wiring a floating source to a differential input without a bias path**, leading to saturated or erratic readings.
- **Exceeding the common-mode voltage range** even though the differential signal itself is in range.
- **Assuming differential inputs are galvanically isolated.** Differential and isolated are separate properties.
- **Daisy-chaining returns** to a single thin common conductor in single-ended wiring.
- **Grounding the shield at both ends**, creating ground loop currents.
- **Connecting an analog common to a power ground** to "fix" an offset, which can introduce more noise.
- **Overlooking the halved channel count** when selecting differential mode.
- **Ignoring source impedance imbalance**, which reduces effective CMRR at line frequency.
- **Mixing module wiring diagrams across vendors**, since terminal labeling and internal shunt arrangements differ.
- **Relying on software filtering** to repair a problem that originates in grounding or wiring.

**Conclusion**

Single-ended inputs measure a signal relative to a shared module common and offer the highest channel density and lowest cost, making them suitable for high-level signals over short, clean wiring runs. Differential inputs measure the voltage between two conductors and reject disturbances common to both, which gives superior noise immunity, tolerance to ground potential differences, and suitability for low-level signals and long cables, at the cost of additional terminals and, in some cases, bias resistors for floating sources. Pseudo-differential inputs offer an intermediate option. Reliable analog measurement depends on matching the input configuration to the source type (grounded or floating), observing the module's common-mode range and CMRR, using shielded twisted-pair cable with correct shield termination, and choosing isolated channels when ground potential differences or noise levels exceed what a non-isolated differential input can handle.

**Related Topics**

- Common-mode rejection ratio, instrumentation amplifiers, and input stage design
- Galvanic isolation techniques for analog inputs (transformer, optical, capacitive)
- Ground loops, shielding, and grounding strategies for analog signals
- Thermocouple and RTD input modules and low-level signal conditioning
- Bridge and load cell inputs and excitation
- Two-wire, three-wire, and four-wire transmitters and 4-20 mA loops
- Resolution, accuracy, and sampling rate of analog modules
- Signal isolators, loop repeaters, and surge protection for analog circuits
- Anti-aliasing and digital filtering of analog inputs
- Analog output modules and voltage versus current output configuration