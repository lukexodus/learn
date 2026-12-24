## Wiring Analog Sensors and 4-20mA Current Loops


### Overview

An **analog sensor** (or transmitter) converts a continuously varying physical quantity, such as pressure, temperature, level, flow, or position, into a continuously varying electrical signal. A Programmable Logic Controller (PLC) reads this signal through an **analog input module**, which uses an Analog-to-Digital Converter (ADC) to produce an integer count that the program scales into engineering units.

The **4-20 mA current loop** is the dominant analog signaling standard in industrial automation. The measured variable is encoded as a DC current between 4 mA (0% of span) and 20 mA (100% of span). Current signaling is preferred over voltage signaling for field wiring because the current in a series loop is the same at every point in the circuit, so it is largely unaffected by wire resistance, moderate cable length, and many types of induced noise.

This topic covers signal types, loop architecture, 2-, 3-, and 4-wire transmitter wiring, loop power and burden calculations, single-ended versus differential inputs, shielding and grounding, HART overlay, scaling, commissioning, and troubleshooting. Terminal designations, input ranges, impedance values, and module behavior vary by manufacturer and module family; the module datasheet and transmitter manual are the authoritative references.

**Key Points**

- The 4-20 mA signal carries measurement information in current, making it robust against voltage drops in long cables.
- The 4 mA "live zero" allows the system to distinguish a valid 0% reading from a broken wire or failed transmitter.
- Transmitters are classified as 2-wire (loop-powered), 3-wire, or 4-wire based on how they are powered and how they output the signal.
- The loop must supply enough voltage to overcome the transmitter's minimum operating voltage plus all voltage drops in the loop.
- Correct shielding, single-point grounding, and separation from power wiring are essential for stable readings.

---

### Analog Signal Fundamentals

#### Common Industrial Analog Signal Types

| Signal Type | Range | Typical Use | Characteristics |
| --- | --- | --- | --- |
| Current loop | 4-20 mA | Process transmitters, valve positioners | Best noise immunity, long cable runs, live zero |
| Current (legacy/alternate) | 0-20 mA | Some drives, older instruments | No live zero; a broken wire and 0% read the same |
| Voltage | 0-10 V DC | Short runs, drives, panel-mounted devices | Sensitive to voltage drop and noise |
| Voltage (bipolar) | ±10 V DC | Motion control, servo references | Signed values, short distances |
| Voltage (low-level) | 1-5 V DC | Derived from 4-20 mA across a 250 Ω resistor | Common in DCS and some PLC modules |
| Millivolt / thermocouple | mV range | Temperature sensing | Requires cold-junction compensation, special modules |
| Resistance (RTD) | Ω range | Temperature sensing | 2-, 3-, or 4-wire connection with lead compensation |

#### The 4-20 mA Standard

The current is linearly related to the process variable:

$$I = 4 + 16 \cdot \frac{PV - PV_{min}}{PV_{max} - PV_{min}} \text{ mA}$$

where $PV$ is the measured process variable and $PV_{min}$, $PV_{max}$ define the calibrated span. The inverse relationship used by the controller is:

$$PV = PV_{min} + \frac{I - 4}{16} \cdot (PV_{max} - PV_{min})$$

**Example**

A pressure transmitter is calibrated for 0 to 10 bar. The loop current reads 12 mA.

$$PV = 0 + \frac{12 - 4}{16} \cdot (10 - 0) = \frac{8}{16} \cdot 10 = 5 \text{ bar}$$

**Output**

The pressure is 5 bar, which is 50% of span, corresponding to the midpoint of the current range.

#### Why 4 mA Is the "Live Zero"

Because 0% of span corresponds to 4 mA rather than 0 mA:

- A reading near 0 mA indicates a fault (open circuit, failed transmitter, or lost power), not a valid measurement.
- The transmitter's internal electronics can be powered from the loop itself using the 4 mA baseline current (this is the basis of 2-wire transmitters).

#### NAMUR NE43 Signal Levels

The NAMUR NE43 recommendation defines out-of-range and fault signaling for 4-20 mA devices. Commonly used values are:

| Condition | Typical Current |
| --- | --- |
| Normal measurement range | 3.8 to 20.5 mA (linear region) |
| Downscale failure | 3.6 mA or below |
| Upscale failure | 21 mA or above |

[Inference] Exact thresholds and whether a device uses NE43 defaults are configurable on many transmitters and vary by manufacturer; confirm in the device documentation.

### Anatomy of a 4-20 mA Current Loop

A basic current loop contains four elements in series:

1. **Power supply** (commonly 24 V DC)
2. **Transmitter** (regulates the loop current in proportion to the measurement)
3. **Receiver** (PLC analog input, indicator, recorder, or other device presenting a low-resistance path)
4. **Wiring** (conductors with resistance)

```mermaid
flowchart LR
    PS[+24 V DC Supply] --> TX[Transmitter: regulates 4-20 mA]
    TX --> RX[Receiver: PLC Analog Input with Shunt Resistor]
    RX --> PSN[0 V DC Supply Return]
    subgraph LOOP[Series Loop - same current everywhere]
        TX
        RX
    end
```

The key property of a series loop is that the current $I$ is identical at every point, so long cable runs and connector resistances do not change the signal as long as the supply can still drive the required current.

### Receiver (Input Module) Concepts

An analog current input module typically converts the loop current to a voltage across a precision **shunt (sense) resistor**, which is then digitized by the ADC:

$$V_{sense} = I_{loop} \cdot R_{shunt}$$

Common shunt values are 250 Ω (giving 1 to 5 V for 4 to 20 mA) or 100 Ω (giving 0.4 to 2 V). The input impedance of the module is the effective resistance the loop sees, called the **burden**.

**Example**

A module uses a 250 Ω shunt. At 4 mA and 20 mA:

$$V_{4mA} = 0.004 \times 250 = 1.0 \text{ V}$$



$$V_{20mA} = 0.020 \times 250 = 5.0 \text{ V}$$

**Output**

The ADC sees 1 V to 5 V across the span. This 1-5 V equivalent is a widely used convention in process control.

#### ADC Resolution and Counts

An ADC with $N$ bits provides $2^N$ discrete levels. The resolution of a 4-20 mA span is:

$$\text{Resolution} = \frac{16 \text{ mA}}{2^N - 1} \text{ (approximate, for a full 0-20 mA range use 20 mA)}$$

Many PLC modules map the 4-20 mA signal to an integer range such as 0 to 27648 (Siemens convention), 6242 to 31208 (Allen-Bradley 1756-series scaled-for-PID variants, depending on module and configuration), or 0 to 4095 (12-bit raw). [Unverified] Raw-count ranges are module-specific; consult the module manual to determine the exact mapping and whether under-range and over-range headroom is included.

### Transmitter Wiring Configurations

Transmitters are classified by how many wires connect to them and how they are powered.

#### 2-Wire (Loop-Powered) Transmitters

The transmitter draws all of its operating power from the same two wires that carry the signal. It acts as a variable current regulator that never allows the loop current to fall below about 4 mA, and the 4 mA baseline powers its internal electronics.

```mermaid
flowchart LR
    P[+24 V DC] --> R[PLC Analog Input: + terminal]
    R --> SH[Internal Shunt Resistor]
    SH --> RN[PLC Analog Input: - terminal]
    RN --> TXP[Transmitter + terminal]
    TXP --> TXN[Transmitter - terminal]
    TXN --> Z[0 V DC]
```

There are two common physical arrangements for a 2-wire transmitter with a PLC:

**Arrangement A: External loop supply.** The +24 V supply connects to the transmitter's + terminal, the transmitter's - terminal connects to the PLC input's + terminal, and the PLC input's - (return) terminal connects to the supply 0 V.

**Arrangement B: PLC-supplied loop power.** Some analog input modules provide a 24 V loop supply on a dedicated terminal. The module's supply terminal feeds the transmitter + terminal; the transmitter - terminal returns to the module's signal input terminal.

**Example**

Wiring a 2-wire pressure transmitter to a module with an external 24 V DC supply:

1. Connect +24 V DC to the transmitter's + (supply) terminal.
2. Connect the transmitter's - (signal) terminal to the PLC analog input terminal IN+.
3. Connect the PLC analog input terminal IN- (or COM/return) to 0 V DC.
4. Connect the cable shield to the designated shield terminal at the panel end only.

**Output**

The transmitter regulates the current in the series loop between 4 and 20 mA according to pressure. The PLC input reads the resulting voltage across its internal shunt and converts it to a count.

**Key Points**

- The supply, transmitter, and PLC input are all in a single series path; there is no separate power wire to the transmitter.
- Polarity matters: reversing the connections generally stops the loop from working, and some transmitters have reverse-polarity protection while others can be damaged.
- Two-wire transmitters are the most common choice for pressure, temperature, and level measurement because they minimize cabling.

#### 3-Wire Transmitters

A 3-wire device has separate connections for **supply (+V)**, **common (0 V)**, and **signal output**. The signal current flows from the output terminal to the common, and the same common carries the supply return current, so the supply current and signal current share a return path.

```mermaid
flowchart LR
    P[+24 V DC] --> TXS[Transmitter Supply Terminal]
    TXS --> TXO[Transmitter Signal Output]
    TXO --> RIN[PLC Analog Input IN+]
    RIN --> SHT[Shunt Resistor to PLC COM]
    SHT --> COM[PLC Common tied to 0 V]
    P0[0 V DC] --> TXC[Transmitter Common]
    TXC --> COM
```

**Key Points**

- The transmitter's supply return current and signal current both flow through the common wire, so any resistance in the common conductor can introduce a small error, and the common must be shared with the input module's common.
- Three-wire devices need a supply of the correct voltage in addition to the loop, and the input must accept a sourcing signal (the transmitter provides the current; the PLC input sinks it).
- Verify with the transmitter manual whether the output is a **current-sourcing** or **current-sinking** type.

#### 4-Wire Transmitters

A 4-wire device has **two wires for power** (which may be AC or DC depending on the model) and **two wires for the signal output**. The power and signal circuits are separate, and the signal output is often galvanically isolated from the supply.

```mermaid
flowchart TD
    subgraph POWER[Separate Power Circuit]
        PW1[Supply + or L] --> TXP[Transmitter Power Terminals]
        TXP --> PW2[Supply - or N]
    end
    subgraph SIGNAL[Signal Circuit]
        TXO[Transmitter Signal + and -] --> INP[PLC Analog Input IN+ and IN-]
    end
```

Two variants of the 4-wire output exist:

- **Active (sourcing) output:** The transmitter drives its own loop current and requires no external loop power. It should connect to a passive input.
- **Passive (sinking) output:** The transmitter's output stage needs an external loop supply, similar to a 2-wire device, and connects in series with a supply and the receiver.

**Key Points**

- Powering options range from 24 V DC to 120/230 V AC; verify the supply type before energizing.
- Isolation between power and signal makes 4-wire devices suitable for noisy environments and ground-loop-prone installations.
- Typical devices include magnetic flowmeters, some analyzers, and vortex flowmeters.

#### Comparison of Transmitter Types

| Feature | 2-Wire | 3-Wire | 4-Wire |
| --- | --- | --- | --- |
| Power source | From the loop | Separate supply wire | Separate power wires |
| Number of conductors | 2 | 3 | 4 |
| Available power to device | Limited (about 3.5 mA minimum baseline) | Ample | Ample (up to hundreds of mA or more) |
| Typical devices | Pressure, temperature, level transmitters | Some analyzers, industrial sensors | Flowmeters, analyzers, power-hungry instruments |
| Output isolation | Depends on device | Often shares common | Frequently isolated |
| Cabling cost | Lowest | Moderate | Highest |
| Ground-loop susceptibility | Moderate | Higher | Lower (if isolated) |

### PLC Analog Input Module Types and Wiring

#### Single-Ended vs. Differential Inputs

| Type | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Single-ended | Each channel measured relative to a common reference shared by channels | More channels per module, lower cost | Susceptible to common-mode noise and ground potential differences |
| Differential | Each channel measured between its own + and - terminals | Rejects common-mode noise, better for long runs and noisy environments | Fewer channels per module, requires both wires per channel |

#### Isolated vs. Non-Isolated Channels

- **Non-isolated:** Channels share a common reference with the module logic or with each other. Sharing a common supply among transmitters can create unintended current paths.
- **Channel-to-channel isolated:** Each channel is isolated from the others and from the backplane. This is the preferred option when using multiple 2-wire transmitters from different supplies or when ground potential differences are likely.

**Key Points**

- With a non-isolated module, connecting a transmitter with its own grounded 0 V to a different common can create a ground loop and measurement error.
- Isolation adds cost but simplifies design with mixed grounding practices.

#### Active and Passive Input Wiring

Some analog input modules offer terminals for both **passive** (loop-powered, module supplies the 24 V loop power) and **active** (transmitter has its own power, module only measures current) wiring, selected by which terminal pair is used or by a configuration jumper.

| Mode | Loop Power Source | Typical Transmitter |
| --- | --- | --- |
| Passive input (module powers the loop) | PLC module | 2-wire transmitter |
| Active input (transmitter powers the loop) | Transmitter | 4-wire active output, isolated signal conditioner |

### Loop Power and Burden Calculations

The supply must overcome all voltage drops in the loop while leaving enough voltage across the transmitter to operate. The general condition is:

$$V_{supply} \ge V_{TX,min} + I_{max} \cdot (R_{shunt} + R_{wire} + R_{other})$$

where:

- $V_{TX,min}$ is the transmitter's minimum operating terminal voltage (commonly around 10 to 12 V for many 2-wire devices)
- $I_{max}$ is the maximum loop current (20 mA nominal, 22 to 25 mA when alarm current is considered)
- $R_{shunt}$ is the receiver input resistance
- $R_{wire}$ is the total round-trip conductor resistance
- $R_{other}$ includes indicators, barriers, and protection components in the loop

The **maximum allowable loop resistance** for a given supply is:

$$R_{loop,max} = \frac{V_{supply} - V_{TX,min}}{I_{max}}$$

**Example**

A 2-wire transmitter with $V_{TX,min} = 12$ V is powered from a 24 V DC supply. The PLC input has a 250 Ω shunt. Assume $I_{max} = 22$ mA for alarm-level margin.

$$R_{loop,max} = \frac{24 - 12}{0.022} = \frac{12}{0.022} \approx 545 \ \Omega$$

Available resistance for wiring after the shunt:

$$R_{wire,max} = 545 - 250 = 295 \ \Omega$$

**Output**

Up to about 295 Ω of round-trip wire resistance is permissible. Using 1.0 mm² copper (approximately 17.2 Ω/km per conductor), this allows a round-trip length equivalent to roughly:

$$L_{round-trip} = \frac{295}{17.2} \text{ km} \approx 17 \text{ km}$$

which corresponds to over 8 km one-way. In practice, the supply headroom rarely limits cable length; noise, shielding, and other loop components are more restrictive. [Inference] Real installations should also allow for intrinsic safety barriers, surge protectors, and indicators that add series resistance.

#### Wire Resistance Estimation

$$R_{wire} = \rho \cdot \frac{2L}{A}$$

where $\rho \approx 1.72 \times 10^{-8}\ \Omega\cdot$m (copper at 20 °C), $L$ is the one-way length, $A$ is the cross-sectional area, and the factor 2 covers supply and return conductors.

**Example**

A 200 m cable of 0.75 mm² copper:

$$R_{wire} = 1.72 \times 10^{-8} \cdot \frac{2 \times 200}{0.75 \times 10^{-6}} \approx 9.2 \ \Omega$$

**Output**

The loop drop at 20 mA is $0.02 \times 9.2 \approx 0.18$ V, which is negligible.

#### Minimum Supply Voltage Check Procedure

1. Read the transmitter's minimum operating voltage from its datasheet.
2. Identify the largest loop current including any failure alarm level.
3. Sum the resistance of the receiver, wiring, and any series devices.
4. Compute the required supply voltage using the inequality above.
5. Verify the actual supply voltage under load, including tolerance and ripple.

### Wiring Series Devices in the Loop

Multiple devices can share one loop by connecting in series, provided the total resistance stays within limits.

```mermaid
flowchart LR
    PS[24 V DC +] --> TX[2-Wire Transmitter]
    TX --> IND[Local Loop Indicator]
    IND --> PLC[PLC Analog Input]
    PLC --> REC[Chart Recorder]
    REC --> RET[0 V DC]
```

**Key Points**

- Every device in the series must be rated for 4-20 mA operation.
- The sum of all device burdens must satisfy the loop power inequality.
- Removing or opening any device in the series loop interrupts the signal for all devices; use shorting terminal blocks or bypass links when servicing loop-connected instruments.
- Loop-powered indicators introduce a voltage drop (commonly 2 to 5 V) that must be included in the calculation.

### Signal Conditioners, Isolators, and Barriers

| Device | Function | Typical Use |
| --- | --- | --- |
| Loop isolator / signal isolator | Provides galvanic isolation between input and output; can supply loop power | Breaking ground loops, sharing a signal between systems |
| Signal splitter | Duplicates a 4-20 mA signal to two isolated outputs | Feeding a PLC and a DCS simultaneously |
| Loop-powered isolator | Powered from the loop, no extra supply | Simple isolation with small voltage burden |
| Intrinsic safety barrier (zener or galvanic isolator) | Limits energy into hazardous areas | Hazardous-area transmitters |
| Surge protector (loop-rated) | Clamps transients on long runs | Outdoor and lightning-prone installations |
| Current-to-voltage converter | Converts 4-20 mA to 0-10 V or 1-5 V | Interfacing to voltage-input equipment |

**Key Points**

- Hazardous-area wiring must follow the applicable standards (for example IEC 60079, NEC/CEC hazardous location articles) and the certified barrier or transmitter documentation. Installation requirements are jurisdiction- and certification-dependent.
- Isolators add a small accuracy error and voltage burden; include them in the loop calculation.

### Shielding, Grounding, and Noise Management

#### Cable Selection

- Use **shielded twisted-pair (STP)** cable for analog signals. Twisting pairs cancels magnetic-field coupling, and the shield reduces electric-field coupling.
- Use individually shielded pairs in multi-pair cables where signal crosstalk or different signal types are present.
- Typical conductor sizes are 0.5 to 1.5 mm² (22 to 16 AWG).

#### Shield Grounding Rules

| Practice | Rationale |
| --- | --- |
| Ground the shield at **one end only** (typically the PLC/panel end) | Prevents ground loop currents from flowing on the shield |
| Ground at both ends only where the design calls for it and equipotential bonding is ensured | Used in some high-frequency or RF-heavy installations; may require capacitive coupling at one end |
| Do not use the shield as a signal or power conductor | The shield is for interference control only |
| Maintain shield continuity through junction boxes | Prevents breaks in the noise barrier |
| Keep exposed (unshielded) sections as short as possible | Minimizes noise pickup |

```mermaid
flowchart LR
    subgraph FIELD[Field Side]
        TX[Transmitter]
        SH1[Shield - left floating / insulated]
    end
    subgraph PANEL[Panel Side]
        IN[PLC Analog Input]
        SH2[Shield connected to Shield Ground Terminal]
    end
    TX -- twisted pair --> IN
    SH1 -. shield foil .- SH2
```

#### Routing and Separation

- Route analog cables separately from AC power, motor cables, VFD output cables, and contactor wiring. Maintain spacing in accordance with the installation standard (a common rule of thumb is at least 200 to 300 mm from power cabling, greater for high-power runs). [Inference] Actual spacing depends on cable type, shielding, and local code.
- Cross power cables at 90 degrees where they must intersect.
- Use separate ducts or metal-divided trays for signal and power.

#### Ground Loops

A ground loop occurs when a signal circuit is grounded at more than one point with a potential difference between them, driving unwanted current through the signal path. Symptoms include offset errors, 50/60 Hz noise, and drifting readings.

Mitigation:

- Use isolated input channels or signal isolators.
- Use single-point grounding of the signal common.
- Ensure equipotential bonding between grounding points.

#### Noise Sources and Filtering

- Variable frequency drives, switching power supplies, welders, and relay coils are common noise sources.
- Enable the module's input filter (for example, 50/60 Hz rejection or averaging) where available, understanding that filtering trades noise reduction for response time.
- Keep wiring short and tight in the panel; avoid loops in signal wiring.

### HART Communication over 4-20 mA

**HART (Highway Addressable Remote Transducer)** superimposes a digital signal on the 4-20 mA loop using Frequency Shift Keying (FSK) at 1200 Hz (representing a logic 1) and 2200 Hz (representing a logic 0), at an amplitude of about ±0.5 mA. Because the FSK signal averages to zero, it does not affect the analog reading.

**Key Points**

- HART enables configuration, calibration, and diagnostics of smart transmitters using a handheld communicator or software over the same wiring.
- The loop must present adequate resistance for HART communication, commonly a minimum of about 230 to 250 Ω total in the loop, and the loop capacitance and cable length must stay within limits. [Inference] Exact limits depend on the device class and cable type; consult the HART specification and the device manual.
- Some PLC analog modules include HART pass-through or filters that prevent the FSK signal from disturbing the measurement.
- Multidrop mode reduces the loop to a fixed 4 mA current per device with digital-only communication, and is not used when the analog signal is the primary process variable.

### Scaling Analog Values in the PLC

The raw integer from the analog module must be converted to engineering units by the program.

#### Linear Scaling Formula

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})} \cdot (EU_{max} - EU_{min})$$

where $Raw_{min}$ and $Raw_{max}$ are the counts corresponding to 4 mA and 20 mA, and $EU_{min}$, $EU_{max}$ define the engineering-unit span.

**Example**

A level transmitter measures 0 to 5 m. The module maps 4-20 mA to 0-27648 counts. The PLC reads a raw value of 13824.

$$EU = 0 + \frac{13824 - 0}{27648 - 0} \cdot (5 - 0) = 0.5 \cdot 5 = 2.5 \text{ m}$$

**Output**

The level is 2.5 m, which is 50% of span, corresponding to 12 mA.

#### Structured Text Scaling Example



```
(* Scale raw analog count to engineering units *)
(* Raw_In: INT (0 to 27648 = 4 to 20 mA), Level_m: REAL *)

Level_m := REAL_TO_REAL(Raw_In) / 27648.0 * (EU_Max - EU_Min) + EU_Min;

(* Fault detection: below 3.8 mA or above 20.5 mA equivalents *)
Wire_Break := Raw_In < Raw_Fault_Low;      (* e.g., approx. -1 to -1000 counts, module dependent *)
Over_Range := Raw_In > Raw_Fault_High;
```

[Inference] Many vendor platforms provide built-in scaling instructions (for example, SCP, NORM_X and SCALE_X, or module configuration in the tag properties). The syntax above is illustrative; adjust to the target platform and to the module's under-range and over-range count conventions.

#### Fault Detection in Software

Use the live-zero characteristic to detect loop faults:

| Reading | Interpretation | Typical PLC Action |
| --- | --- | --- |
| Below approx. 3.6 mA | Broken wire, failed transmitter, or downscale alarm | Set fault bit, raise alarm, hold or default value |
| 3.8 to 20.5 mA | Valid measurement | Use value |
| Above approx. 21 mA | Upscale alarm or over-range | Set fault bit, take fail-safe action |

Add filtering (averaging or first-order lag) and a small hysteresis on alarm thresholds to avoid nuisance trips from noise.

### Analog Output Wiring (Driving 4-20 mA Devices)

PLC analog output modules generate a 4-20 mA (or voltage) signal to drive devices such as control valve positioners, variable frequency drive speed references, and recorders.

- The output typically **sources** loop current, driving the load with a compliance voltage.
- The load resistance must not exceed the module's maximum load specification (commonly 500 to 750 Ω for current outputs).
- Wire the module output + to the device input +, and the device input - back to the module output return.

The maximum load is limited by the module's compliance voltage:

$$R_{load,max} = \frac{V_{compliance}}{I_{max}}$$

**Example**

An analog output module has a compliance voltage of 12 V and drives 20 mA.

$$R_{load,max} = \frac{12}{0.020} = 600 \ \Omega$$

**Output**

The total load, including the device input resistance and wiring, must not exceed 600 Ω for the output to reach 20 mA.

**Key Points**

- Use shielded twisted pair, grounded at one end, for the same noise reasons as inputs.
- Configure the module's behavior on CPU stop or fault (hold last value, output a defined safe value) to suit the process.
- Valve positioners are commonly loop-powered from the 4-20 mA signal and present a low burden (often 4 to 10 V drop).

### Voltage Signals and Comparison

| Aspect | 4-20 mA Current | 0-10 V Voltage |
| --- | --- | --- |
| Noise immunity | High | Lower |
| Cable length | Long (hundreds of meters to kilometers) | Short (typically under about 10 to 30 m) |
| Effect of wire resistance | Negligible | Adds voltage-divider error at the input |
| Fault detection | Yes (live zero) | Difficult (0 V can be valid) |
| Powering device | 2-wire loop-powered possible | Requires separate power |
| Typical use | Field transmitters | Drives, panel-mounted sensors, potentiometers |

A 250 Ω precision resistor across the input converts 4-20 mA to 1-5 V for voltage-input equipment. When adding an external shunt, use a low-temperature-coefficient resistor (0.1% or better) and mount it close to the input terminals.

$$V = I \cdot R = 0.020 \times 250 = 5.0 \text{ V at full scale}$$

### Complete Example: Tank Level Loop

**Example**

A 2-wire ultrasonic level transmitter monitors a tank (span 0 to 4 m). It connects to a channel of a differential, channel-isolated analog input module. A 24 V DC supply powers the loop through a fuse.

Loop parameters:

- $V_{supply} = 24$ V
- $V_{TX,min} = 12$ V
- $R_{shunt} = 250 \ \Omega$
- Cable: 150 m of 0.75 mm² shielded twisted pair, $R_{wire} \approx 6.9 \ \Omega$
- $I_{max} = 22$ mA (alarm level)

Headroom check:

$$V_{required} = 12 + 0.022 \times (250 + 6.9) \approx 12 + 5.65 = 17.65 \text{ V}$$

Since $17.65 \text{ V} < 24 \text{ V}$, the loop has about 6.35 V of margin.

Wiring steps:

1. Install a 0.5 A fuse on the +24 V feed to the loop.
2. Connect +24 V (after the fuse) to the transmitter + terminal.
3. Connect the transmitter - terminal to the module input IN+.
4. Connect the module input IN- to 0 V DC.
5. Terminate the shield at the panel shield ground terminal only; leave the field-end shield insulated inside the junction box.
6. Configure the module channel for 4-20 mA with a 50/60 Hz filter and wire-break diagnostics enabled.
7. Scale in the program: raw 0 to 27648 maps to 0 to 4 m.

**Output**

| Liquid Level | Loop Current | Raw Count (0-27648) |
| --- | --- | --- |
| 0.0 m (0%) | 4.0 mA | 0 |
| 1.0 m (25%) | 8.0 mA | 6912 |
| 2.0 m (50%) | 12.0 mA | 13824 |
| 3.0 m (75%) | 16.0 mA | 20736 |
| 4.0 m (100%) | 20.0 mA | 27648 |

A reading near 0 mA (or a raw value indicating under-range) triggers the wire-break diagnostic, distinguishing a failed loop from an empty tank at 4 mA.

### Commissioning and Loop Checking

1. **Visual and documentation check:** Compare terminations against loop diagrams; verify tag numbers, polarity, and shield connections.
2. **De-energized checks:** Verify continuity of each conductor and shield, and check insulation to ground where the installation standard requires it.
3. **Power-up checks:** Measure supply voltage at the transmitter terminals (expect above $V_{TX,min}$ at 20 mA).
4. **Current measurement:** Break the loop with a series milliammeter or measure across a test point (a 1 Ω or 10 Ω test resistor with a sense voltage) to read the actual current without disconnecting wiring where possible.
5. **Simulation:** Use a calibrator to inject 4, 8, 12, 16, and 20 mA at the transmitter end (or a loop simulator at the PLC end) and verify the PLC scaled value at each point.
6. **Live measurement:** Apply real process values (for example, known pressure with a deadweight tester or a calibrated reference) and compare.
7. **Fault testing:** Open the loop and confirm the wire-break alarm activates; short the loop and confirm behavior is acceptable.
8. **Documentation:** Record as-found and as-left values on the loop check sheet.

**Key Points**

- Never open a 4-20 mA loop of a safety-critical or running process without permission and awareness of consequences: opening the loop drops the signal to 0 mA, which the control system may interpret as a low reading or a fault.
- Use a loop calibrator with source and simulate modes to test transmitter and receiver independently.
- Confirm that transmitter damping, ranging, and any square-root extraction (common for differential-pressure flow) are set correctly and match the PLC scaling.

### Troubleshooting 4-20 mA Loops

| Symptom | Likely Cause | Diagnostic Action |
| --- | --- | --- |
| Reading at 0 mA (or module under-range fault) | Open loop, blown fuse, no supply, reversed polarity, failed transmitter | Measure supply voltage at transmitter, check fuse, check continuity and polarity |
| Reading stuck at about 3.6 mA or 21+ mA | Transmitter in failure/alarm mode | Check transmitter diagnostics (HART), sensor connection, process condition |
| Reading stuck at 4 mA | Sensor at zero, transmitter miscalibrated, or process at minimum | Verify process value independently and re-range |
| Reading saturated at 20 mA | Over-range, incorrect span, failed sensor | Check process conditions and transmitter ranging |
| Reading lower than expected | Incorrect scaling, shunt resistor mismatch, supply insufficient (loop cannot reach 20 mA) | Measure loop current, check supply voltage and burden |
| Noisy or fluctuating reading | Poor shielding, ground loop, nearby VFD/power cable, loose terminal | Verify shield grounding at one end, reroute cable, tighten terminals, enable filtering |
| Offset error (constant difference) | Ground loop, leakage, calibration drift, wrong shunt value | Check grounding, calibrate transmitter, verify module calibration |
| Reading changes when nearby equipment starts | Electromagnetic interference | Improve separation and shielding, add ferrites or isolators |
| Channel damaged after wiring | Voltage applied across a current input, reversed supply, or surge | Replace module, add protection and verify wiring before energizing |
| HART communication fails | Insufficient loop resistance, excessive capacitance, module filter | Verify loop resistance (about 230 to 600 Ω range), use a HART-compatible input or add a resistor |
| Intermittent readings | Corroded terminals, water in junction box, damaged cable | Inspect terminations, measure insulation resistance |

### Common Mistakes to Avoid

- Applying a voltage source directly across a current input, which can damage the shunt resistor.
- Wiring a 2-wire transmitter as though it were self-powered, producing no loop current.
- Connecting an active (sourcing) transmitter to an active (module-powered) input, creating two supplies fighting each other.
- Grounding the shield at both ends without equipotential bonding, creating a ground loop.
- Ignoring the transmitter's minimum operating voltage when adding barriers, indicators, or long cables.
- Running analog signal cables in the same tray as VFD output or power cables.
- Mixing up 0-20 mA and 4-20 mA configuration on the module, producing incorrect scaling and losing the live-zero fault detection.
- Sharing a non-isolated common across multiple transmitters with separate grounds.
- Forgetting to configure the module's channel type (current vs. voltage) in the hardware configuration or with jumpers/DIP switches.
- Neglecting unit conversion and square-root extraction requirements for flow measurement with differential pressure transmitters.

### Design Best Practices Summary

| Practice | Benefit |
| --- | --- |
| Use 4-20 mA with live-zero detection for all field transmitters | Robust, fault-detectable signaling |
| Prefer 2-wire loop-powered transmitters where power demand allows | Minimum wiring, simple installation |
| Use channel-isolated analog input modules in mixed-grounding environments | Eliminates ground-loop errors |
| Run shielded twisted pair, shield grounded at one end | Best noise rejection |
| Separate analog and power wiring | Reduces interference |
| Verify loop supply voltage margin at maximum current | Ensures the loop can reach 20 mA and alarm levels |
| Add fuses and surge protection on long or outdoor runs | Protects modules and instruments |
| Enable wire-break and over-range diagnostics in the module and program | Faster fault identification and safer failure behavior |
| Document loops with tag, range, units, terminal, and cable data | Faster commissioning and maintenance |
| Perform a five-point loop check at commissioning | Confirms the entire chain from sensor to HMI |

**Conclusion**

Wiring analog sensors and 4-20 mA current loops correctly requires understanding the transmitter type (2-, 3-, or 4-wire), the receiving module's input configuration (active or passive, single-ended or differential, isolated or non-isolated), and the loop's electrical budget of supply voltage, burden, and wiring resistance. The current-loop standard's strengths, including noise immunity, tolerance of long cable runs, and live-zero fault detection, are realized only when the wiring is polarity-correct, shielded and grounded properly, separated from power circuits, and validated during commissioning. Software scaling and fault detection complete the measurement chain by translating counts into engineering units and by acting on out-of-range conditions. Specific module ranges, count mappings, impedances, and transmitter voltage requirements differ by manufacturer, so the datasheets and installation manuals of the devices actually used are the definitive references.

**Related Topics**

- Analog input and output module architecture (ADC, DAC, resolution, sampling)
- Scaling and engineering-unit conversion in PLC programs
- HART protocol and smart transmitter configuration
- RTD and thermocouple wiring and signal conditioning
- Signal isolators, splitters, and intrinsic safety barriers
- Grounding, bonding, and EMC in control panels
- Ground loops: causes and mitigation
- Discrete input and output device wiring
- Loop check procedures and instrument calibration
- Differential pressure flow measurement and square-root extraction