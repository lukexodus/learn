## Signal Isolation and Conditioning


### Overview

Signal isolation and signal conditioning are the processes that prepare a raw field signal for reliable measurement by a PLC analog input module, and that prepare a PLC analog output for reliable delivery to a field device. A field signal may be too small, too noisy, at the wrong voltage or current level, referenced to a different ground potential, or electrically hazardous to the controller. Isolation and conditioning solve these problems before the signal reaches the analog-to-digital converter (ADC), or after it leaves the digital-to-analog converter (DAC).

- **Signal conditioning** modifies a signal so that it matches the input requirements of the receiving device. Typical operations are amplification, attenuation, filtering, linearization, level shifting, excitation, and conversion between signal types (for example, voltage to current).
- **Signal isolation** breaks the direct electrical (galvanic) connection between two circuits while still transferring the information. It prevents ground loops, blocks hazardous voltages, and protects the controller from field faults.

The two functions are frequently combined in a single device, such as an isolated signal conditioner, a loop isolator, or an input module with built-in channel isolation. Many PLC analog modules integrate both functions; others rely on external DIN-rail conditioners.

**Key Points**

- Conditioning adapts *what* the signal looks like (level, shape, noise content, type).
- Isolation changes *how* the signal is connected (no shared conductive path).
- Isolation does not remove noise by itself, and conditioning does not break ground loops by itself; many installations need both.
- Isolation ratings, accuracy, bandwidth, and response time vary by product and must be checked against the datasheet.

```mermaid
flowchart LR
    A["Field sensor or transmitter"] --> B["Surge and overvoltage protection"]
    B --> C["Isolation barrier"]
    C --> D["Conditioning: scaling, filtering, linearization"]
    D --> E["ADC in analog input module"]
    E --> F["PLC CPU and program"]
    F --> G["DAC in analog output module"]
    G --> H["Isolation and output driver"]
    H --> I["Field actuator: valve, drive, positioner"]
```

### Why Isolation Is Needed

#### Ground Potential Differences

In a plant, different ground points can sit at different potentials because of return currents, fault currents, long conductors, and electrical equipment such as drives. When a sensor is grounded at one location and the PLC is grounded at another, the potential difference drives a current through any conductor that connects them, including the signal cable shield or the signal common. This current is a **ground loop**.

$$I_{loop} = \frac{V_{gnd}}{R_{loop}}$$

where $V_{gnd}$ is the potential difference between the two ground points and $R_{loop}$ is the total resistance of the loop path.

**Example**

A 2 V ground potential difference exists between a remote tank and the control panel. A signal return conductor of 5 Ω forms the only low-impedance path between the two grounds.

$$I_{loop} = \frac{2}{5} = 0.4\ \text{A}$$

The resulting voltage drop along the signal return adds directly to the measurement. With a 250 Ω shunt in the module, the effect of even a small fraction of a volt can be a significant fraction of the 1 to 5 V span. Isolation removes the conductive path, so the ground loop current cannot flow through the measurement circuit.

#### Common-Mode Voltage

A differential input rejects common-mode voltage only within its specified range and with finite common-mode rejection ratio (CMRR). Large DC offsets or high-frequency common-mode transients can exceed the range or overwhelm the rejection. An isolation barrier tolerates a much higher potential difference (commonly hundreds of volts or more, depending on the product) between field and logic sides.

#### Protection of the Controller

Isolation provides protection against:

- Accidental contact between field wiring and higher-voltage conductors
- Lightning-induced and switching surges (in combination with surge protective devices)
- Faults in field devices that place line voltage on the signal wires
- Large transients from nearby motors, drives, and welders

#### Channel Interaction

When several channels share a common reference, current from one loop flows through a shared conductor and creates a voltage drop that appears in other channels. Channel-to-channel isolation removes this interaction and allows grounded and floating sensors of different potentials to be connected to the same module.

### Isolation Technologies

An isolation barrier transfers information across a gap while preventing conductive current flow. Three methods are common in industrial products.

| Technology | Principle | Typical characteristics |
| --- | --- | --- |
| Optical (optocoupler) | An LED on one side and a photodetector on the other | Good isolation, widely used for digital signals; analog linearity and aging of the LED need compensation |
| Magnetic (transformer) | A modulated signal is coupled through a transformer; the signal is demodulated on the far side | High accuracy, bandwidth depends on modulation frequency; often used with a chopper or modulator and an isolated power supply |
| Capacitive | The signal is coupled through a small capacitor using a high-frequency carrier | Compact, good speed, used in integrated isolated amplifiers and digital isolators |

[Inference] Many integrated isolation amplifiers digitize or modulate the signal before crossing the barrier and rebuild it on the other side. Such parts can deliver high accuracy and good common-mode transient immunity, although specifics depend on the product.

#### Isolated Power

An isolation barrier for the signal is not enough on its own. The field-side circuitry also needs power that does not create a conductive path to the logic side. Isolated modules therefore include an isolated DC-DC converter, typically using a transformer, or they use loop power or an externally supplied field-side power.

#### Isolation Ratings

| Specification | Meaning |
| --- | --- |
| Working voltage | Continuous voltage that may be present across the barrier during operation |
| Withstand (dielectric test) voltage | Voltage applied for a short test duration (for example one minute) without breakdown |
| Surge or impulse rating | Ability to survive short high-energy transients |
| Creepage and clearance | Physical distances along and through air that prevent arcing |
| Insulation class | Basic, supplementary, double, or reinforced, as defined by safety standards |
| Common-mode transient immunity (CMTI) | Ability to ignore fast changes in common-mode voltage without producing errors |

[Unverified] Rating values and the applicable test standards (for example IEC 61010 or IEC 60664 for insulation coordination, and IEC 61131-2 for PLC equipment) differ by product and region. Confirm the rating against the datasheet and the applicable standard for the installation.

A withstand test voltage is not a working voltage. A barrier with a 1500 V test rating may be limited to a much lower continuous working voltage.

### Isolation Topologies in PLC Modules

| Topology | Description | Typical use |
| --- | --- | --- |
| Non-isolated (shared reference) | All channels share the logic ground | Low-cost modules, short runs in clean cabinets |
| Group isolation | Channels in a group share a reference; the group is isolated from the backplane | Moderate-cost modules, same-potential sensors |
| Channel-to-backplane isolation | Each channel is isolated from the logic side, but channels may share a field-side reference | General industrial use |
| Channel-to-channel isolation | Every channel is isolated from every other channel and from the backplane | Mixed grounded sensors, thermocouples, noisy environments |
| Three-way isolation (input, output, power) | Signal input, signal output, and power supply are all isolated from each other | External DIN-rail signal conditioners and isolators |

```mermaid
flowchart TD
    A["Isolation topology choice"] --> B{"Sensors at different ground potentials?"}
    B -->|"Yes"| C["Channel-to-channel isolation"]
    B -->|"No"| D{"Noisy environment or long cables?"}
    D -->|"Yes"| E["Channel-to-backplane or group isolation at minimum"]
    D -->|"No"| F{"Cost-limited and cabinet-local signals?"}
    F -->|"Yes"| G["Non-isolated module may be acceptable"]
    F -->|"No"| E
    C --> H["Confirm working voltage and CMTI ratings"]
    E --> H
    G --> I["Keep wiring short and single-point grounded"]
```

### Signal Conditioning Functions

#### Amplification and Attenuation

Low-level signals such as thermocouple or strain gauge outputs are in the microvolt or millivolt range and must be amplified to use the ADC range efficiently. High-voltage signals must be attenuated to fit within the input range.

Voltage gain:

$$A_v = \frac{V_{out}}{V_{in}}$$

**Example**

A strain-gauge bridge outputs 0 to 20 mV, and the ADC accepts 0 to 5 V. The required gain is:

$$A_v = \frac{5\ \text{V}}{0.020\ \text{V}} = 250$$

A resistive divider reduces a higher voltage to a lower one:

$$V_{out} = V_{in}\frac{R_2}{R_1 + R_2}$$

**Example**

A 0 to 50 V signal is divided down to a 0 to 10 V range:

$$\frac{R_2}{R_1 + R_2} = \frac{10}{50} = 0.2$$

Choosing $R_1 = 40\ \text{k}\Omega$ and $R_2 = 10\ \text{k}\Omega$ yields this ratio. The divider loads the source with $R_1 + R_2 = 50\ \text{k}\Omega$, so the source must be able to drive that impedance without significant error, and resistor tolerance and temperature coefficient contribute to gain error.

#### Level Shifting and Offset

Offset adjustment moves the signal so that its minimum corresponds to the converter's lower limit. Converting a bipolar ±10 V signal to a unipolar range for a unipolar ADC is an example.

#### Filtering

Filters remove frequency components that are not part of the useful signal.

| Filter type | Passes | Typical use |
| --- | --- | --- |
| Low-pass | Low frequencies | Noise reduction, anti-aliasing before the ADC |
| High-pass | High frequencies | Removing DC offset or slow drift |
| Band-pass | A band of frequencies | Vibration and specific-frequency measurements |
| Notch (band-reject) | All except a narrow band | Rejecting 50 Hz or 60 Hz line interference |

A first-order RC low-pass filter has a cutoff frequency of:

$$f_c = \frac{1}{2\pi RC}$$

and attenuates by about 20 dB per decade above the cutoff.

**Example**

With $R = 10\ \text{k}\Omega$ and $C = 1\ \mu\text{F}$:

$$f_c = \frac{1}{2\pi \times 10000 \times 10^{-6}} \approx 15.9\ \text{Hz}$$

The time constant is $\tau = RC = 10$ ms, and a step change settles to about 99 percent after roughly $5\tau = 50$ ms. Stronger filtering reduces noise but adds delay, so the cutoff must stay above the highest frequency of interest.

Anti-aliasing filters must remove content above half the sampling frequency before conversion, as described by the Nyquist criterion:

$$f_s > 2 f_{max}$$

Digital filtering inside the module and software filtering in the PLC program can supplement analog filtering, but cannot remove aliased components after sampling.

#### Linearization

Many sensors have a nonlinear relationship between the measured quantity and the electrical output. Examples include thermocouples, RTDs, and flow measurement using differential pressure (square-root relationship). Linearization uses polynomial equations, lookup tables, or analog circuits to convert the output into a value proportional to the measured variable.

For a differential-pressure flow transmitter, flow is proportional to the square root of the differential pressure:

$$Q = K\sqrt{\Delta P}$$

**Example**

A differential-pressure transmitter spans 0 to 100 percent differential pressure, with 100 percent corresponding to a flow of 500 m³/h. At a 4-20 mA output of 8 mA:

$$\Delta P\% = \frac{8 - 4}{16} \times 100 = 25\%$$



$$Q = 500 \times \sqrt{0.25} = 250\ \text{m}^3\text{/h}$$

Note that a 25 percent signal represents 50 percent flow.

#### Excitation

Some sensors need an external source of power to produce an output signal. Excitation is typically a regulated voltage or current.

| Sensor | Excitation type | Notes |
| --- | --- | --- |
| RTD | Constant current source (for example about 0.1 to 1 mA) | Keep low to limit self-heating |
| Strain gauge / load cell bridge | Regulated DC voltage (for example 5 V or 10 V) | Ratiometric measurement reduces excitation error |
| Potentiometer (position) | Regulated reference voltage | Ratiometric measurement cancels reference drift |
| LVDT | AC excitation at a defined frequency and amplitude | Requires demodulation |

[Unverified] Typical excitation values vary by sensor and module; consult the sensor and module datasheets.

For a bridge sensor with sensitivity expressed in millivolts per volt of excitation (mV/V), the output is:

$$V_{out} = S \times V_{exc} \times \frac{Load}{Load_{rated}}$$

**Example**

A load cell rated 2 mV/V with 10 V excitation at full load produces:

$$V_{out} = 2 \times 10 = 20\ \text{mV}$$

At half load, the output is 10 mV. A **ratiometric** measurement uses the excitation voltage as the ADC reference so that variations in excitation cancel in the result.

#### Cold Junction Compensation and Lead Compensation

Thermocouple conditioning measures the temperature at the terminal block and adds the equivalent thermocouple voltage (cold junction compensation). RTD conditioning compensates for lead-wire resistance using three-wire or four-wire connections. These functions are commonly integrated in dedicated temperature input modules.

#### Signal Type Conversion

| Conversion | Common function |
| --- | --- |
| Voltage to current | Drive a 4-20 mA loop from a voltage output |
| Current to voltage | Shunt resistor to convert 4-20 mA into 1-5 V |
| Frequency to analog | Convert a pulse train to a proportional voltage or current |
| Analog to digital | ADC or comparator-based trip amplifiers |
| Resistance to current/voltage | Convert RTD or potentiometer signals |
| Thermocouple or RTD to 4-20 mA | Head-mounted or rail-mounted temperature transmitters |

The conversion from current to voltage across a shunt resistor follows:

$$V = I \times R_{shunt}$$

**Example**

A 4-20 mA signal across a 250 Ω shunt produces 1 to 5 V. Across a 500 Ω shunt it produces 2 to 10 V.

#### Limiting and Clamping

Limiting circuits restrict the signal to the safe input range of the following stage. Zener diodes, transient voltage suppressors (TVS), and series resistors protect the input from overvoltage.

### Types of External Signal Conditioners

| Device | Function | Typical use |
| --- | --- | --- |
| Signal isolator (loop isolator) | Isolates and optionally re-scales an analog signal, 4-20 mA to 4-20 mA | Break ground loops, share a signal between two systems |
| Loop-powered isolator | Powers itself from the input loop | Simple installations with limited power availability [Inference: adds series voltage drop, check the loop budget] |
| Isolated converter | Converts between signal types (for example 4-20 mA to 0-10 V) with isolation | Interface to drives or third-party equipment |
| Temperature transmitter | Converts thermocouple or RTD to 4-20 mA | Long runs, standardizing I/O |
| Intrinsic safety barrier / isolator | Limits energy to hazardous area circuits | Hazardous (classified) areas |
| Signal splitter / duplicator | Copies one input to several isolated outputs | Feeding a PLC, a recorder, and a local indicator |
| Trip amplifier / alarm module | Provides relay or digital outputs based on analog thresholds | Independent alarm or interlock |
| Potentiometer or bridge conditioner | Excites and amplifies resistive sensors | Load cells, position sensors |
| Frequency/pulse converter | Converts frequency to analog and the reverse | Flow meters and speed sensors |
| Surge protector | Diverts overvoltages away from the signal | Outdoor and long cable runs |

#### Loop Isolator Wiring Concept

```mermaid
flowchart LR
    subgraph Field["Field side"]
        TX["Transmitter 4-20 mA"]
    end
    subgraph ISO["Isolator (three-way isolation)"]
        IN["Input circuit"]
        BAR["Isolation barrier"]
        OUT["Output circuit"]
        PWR["Isolated power supply"]
    end
    subgraph PLC["PLC side"]
        AI["Analog input module"]
    end
    TX --> IN
    IN --> BAR
    BAR --> OUT
    OUT --> AI
    PWR -.-> IN
    PWR -.-> OUT
```

Typical connections for a loop-powered field transmitter feeding an isolator:

1. The isolator provides loop power to the field transmitter (if the transmitter is two-wire).
2. The isolator measures the loop current and transfers it across the barrier.
3. The output side reproduces the signal as a current source (active) or a current sink (passive), depending on the model.
4. The PLC input receives the isolated signal as if it came from a standard transmitter.

[Unverified] Whether the output stage is active or passive and what power source it requires differs by model. Verify against the isolator datasheet to avoid placing two voltage sources in the same loop.

### Isolation in PLC Analog Modules

#### Analog Input Modules

Typical isolation arrangements in analog input modules:

- **Channel-to-backplane isolation** is standard in industrial modules. It protects the CPU and bus from field faults.
- **Channel-to-channel isolation** is available on higher-end modules and is common on thermocouple, RTD, and universal input modules.
- **Non-isolated channels** (shared reference) are common on low-cost modules, particularly for voltage inputs in small PLCs.

[Unverified] Isolation voltage values, channel grouping, and whether the field power supply is also isolated vary by manufacturer and module series.

#### Analog Output Modules

Analog outputs have similar isolation needs. A non-isolated current output driving a remote actuator can inject ground loops into the control system and can be vulnerable to faults or surges on the field wiring. Isolated outputs allow the actuator, such as a control valve positioner, a variable frequency drive reference input, or a chart recorder, to be at a different ground potential.

For current outputs, the compliance voltage defines the maximum load resistance:

$$R_{load,max} = \frac{V_{compliance}}{I_{max}}$$

**Example**

An analog current output module with a 12 V compliance and a maximum current of 20 mA:

$$R_{load,max} = \frac{12}{0.020} = 600\ \Omega$$

The total series resistance (actuator input, wiring, any isolator) must stay below this value for the output to reach 20 mA. [Unverified] Compliance voltage and load limits are product-specific.

#### Isolation and Power

Some analog modules use a field-side power supply that is itself isolated from the backplane. In others, loop power for transmitters is generated within the module. The way power is shared influences ground-loop behavior, so the wiring diagrams must be followed carefully.

### Grounding and Shielding

Isolation addresses conductive coupling but not all coupling mechanisms. Capacitive and inductive noise coupling still need cable-level protection.

- Use **twisted-pair shielded cable** for analog signals. Twisting makes the induced noise appear almost equally on both conductors.
- Terminate the shield at one end only (commonly at the panel end) in most installations, so shield current does not flow along the cable. In high-frequency environments, a hybrid method (one end solidly grounded, the other grounded through a small capacitor) is sometimes used. [Unverified] Follow site grounding standards and the manufacturer's recommendation.
- Keep analog cable separate from power cables, motor leads, and VFD outputs. Where crossing is unavoidable, cross at 90 degrees.
- Use a single-point analog ground within the panel.
- Do not connect analog common to a noisy power ground simply to eliminate an offset.
- Provide appropriate cable entry and shield termination hardware to maintain shield integrity at terminals.

#### Capacitance Across the Isolation Barrier

Every isolation barrier has a small residual capacitance, typically picofarads to nanofarads. High-frequency common-mode noise (for example from a VFD) can couple through this capacitance. Good products specify high CMTI and low barrier capacitance, and shielding between the primary and secondary sides is sometimes used. Isolation therefore reduces, but does not eliminate, high-frequency common-mode coupling.

### Surge and Overvoltage Protection

Field wiring, particularly outdoor and long cable runs, is exposed to lightning-induced and switching surges. Protective devices are typically installed at the cabinet entry.

| Device | Function |
| --- | --- |
| Gas discharge tube (GDT) | Diverts high-energy surges; slow response |
| Metal oxide varistor (MOV) | Clamps voltage; degrades with repeated surges |
| TVS diode | Fast clamping of low-energy transients |
| Series impedance | Limits surge current |
| Combined multi-stage protectors | Coarse, medium, and fine protection in series |

Surge protectors add series resistance and capacitance, which must be accounted for in the loop voltage budget and signal bandwidth. Proper grounding of the protector's ground terminal is essential for it to be effective.

### Hazardous Areas and Intrinsic Safety

In classified hazardous areas, signals pass through intrinsic safety barriers or isolators that limit the energy available in the field circuit.

| Type | Description |
| --- | --- |
| Zener barrier | Limits voltage and current using Zener diodes and resistors; requires a high-integrity safety ground |
| Galvanic isolator (isolating barrier) | Isolated energy limitation; does not depend on a dedicated safety ground |

Both add series resistance and consume part of the available loop voltage:

$$V_{supply} \geq V_{tx,min} + I_{max}\left(R_{shunt} + R_{wire} + R_{barrier}\right)$$

**Example**

A 24 V supply drives a two-wire transmitter with a 10.5 V minimum operating voltage, a maximum current of 22 mA, a 250 Ω shunt, 10 Ω of wire, and a 300 Ω barrier:

$$V_{required} = 10.5 + 0.022 \times (250 + 10 + 300) = 10.5 + 12.32 = 22.82\ \text{V}$$

This is less than 24 V, so the loop operates with a 1.18 V margin. Adding a surge protector or indicator may exhaust the margin, so the calculation must be repeated.

[Unverified] Intrinsic safety installations must follow the applicable standards (for example the IEC 60079 series or national electrical code hazardous location rules) and the manufacturer's control drawings and entity parameters. Do not substitute components without a documented compatibility check.

### Accuracy, Bandwidth, and Response Time of Isolators and Conditioners

Isolators and conditioners are additional elements in the measurement chain. Their specifications add to the overall error and delay.

| Specification | Description |
| --- | --- |
| Accuracy | Gain and offset error, usually as percent of span |
| Linearity | Deviation from a straight-line response |
| Temperature drift | Change in accuracy with temperature (ppm/°C or % per °C) |
| Bandwidth | Frequency at which the response falls by 3 dB |
| Response time | Time to reach a stated percentage (often 90 or 99 percent) of a step change |
| Ripple / noise | Residual noise on the output |
| Input and output impedance | Influence on loading and drive capability |
| Isolation voltage | Rated working and test voltages |

When several devices are in series, the total error can be estimated using worst-case or RSS combination:

$$E_{RSS} = \sqrt{E_1^2 + E_2^2 + E_3^2 + \dots}$$

**Example**

A transmitter (±0.075 percent), an isolator (±0.1 percent), and an input module (±0.1 percent) combine as:

$$E_{RSS} = \sqrt{0.075^2 + 0.1^2 + 0.1^2} \approx \pm 0.16\ \text{percent of span}$$

The worst-case sum is ±0.275 percent. An isolator that adds a few milliseconds of delay may matter for fast loops, while for slow temperature loops the delay is usually negligible.

### Selection Guidelines

1. **Define the signal type, range, and source.** Voltage, current, thermocouple, RTD, bridge, frequency, or a custom sensor.
2. **Identify grounding and potential differences.** Is the sensor grounded or floating? Are ground points shared? Are there ground loops?
3. **Check the electrical environment.** Presence of drives, welders, contactors, and long cable runs.
4. **Choose the isolation level.** Non-isolated, group, channel-to-backplane, channel-to-channel, or three-way.
5. **Verify ratings.** Working voltage, CMTI, test voltage, and applicable safety standards.
6. **Account for accuracy and speed.** Total error budget and response time including conditioners.
7. **Check power requirements.** Loop-powered versus separately powered devices, and power consumption of isolators.
8. **Consider hazardous-area requirements.** Barrier or isolator type and entity parameter matching.
9. **Plan for maintenance.** Standardizing on a few models and keeping spares simplifies maintenance. Consider diagnostics, such as line-fault detection and output indicators.

### Programming Considerations

Conditioning in hardware does not remove the need for sound handling in the program. Typical software tasks include scaling, filtering, and fault detection.

#### Scaling a Conditioned Signal

```iecst
FUNCTION_BLOCK FB_ScaleConditioned
VAR_INPUT
    RawIn   : INT;
    RawMin  : REAL := 0.0;
    RawMax  : REAL := 27648.0;
    EuMin   : REAL := 0.0;
    EuMax   : REAL := 100.0;
    UnderLimit : INT := -500;     // below live zero: likely wire break
END_VAR
VAR_OUTPUT
    EuOut  : REAL;
    Fault  : BOOL;
END_VAR

Fault := RawIn < UnderLimit;

IF NOT Fault THEN
    EuOut := EuMin + (INT_TO_REAL(RawIn) - RawMin) / (RawMax - RawMin) * (EuMax - EuMin);
END_IF;
END_FUNCTION_BLOCK
```

#### Square-Root Extraction for Differential-Pressure Flow

```iecst
FUNCTION_BLOCK FB_SqrtFlow
VAR_INPUT
    DpPercent : REAL;                 // 0.0 to 100.0
    FlowMax   : REAL := 500.0;        // m3/h at 100 percent DP
    CutoffPct : REAL := 1.0;          // low-flow cutoff in percent DP
END_VAR
VAR_OUTPUT
    Flow : REAL;
END_VAR

IF DpPercent < CutoffPct THEN
    Flow := 0.0;
ELSE
    Flow := FlowMax * SQRT(DpPercent / 100.0);
END_IF;
END_FUNCTION_BLOCK
```

A low-flow cutoff avoids large relative error and noise-driven readings near zero, where the square-root curve is very steep.

**Output**

| DP (percent) | Flow (m³/h) |
| --- | --- |
| 0.5 | 0.0 (below cutoff) |
| 4 | 100.0 |
| 25 | 250.0 |
| 100 | 500.0 |

#### Limit and Rate-of-Change Fault Detection

```iecst
FUNCTION_BLOCK FB_SignalMonitor
VAR_INPUT
    Eu        : REAL;
    LoLimit   : REAL := -5.0;
    HiLimit   : REAL := 105.0;
    MaxRate   : REAL := 20.0;       // engineering units per second
    Ts        : REAL := 0.1;        // call period in seconds
END_VAR
VAR_OUTPUT
    OutOfRange : BOOL;
    RateFault  : BOOL;
END_VAR
VAR
    prev : REAL;
    init : BOOL := FALSE;
    rate : REAL;
END_VAR

OutOfRange := (Eu < LoLimit) OR (Eu > HiLimit);

IF init THEN
    rate := ABS(Eu - prev) / Ts;
    RateFault := rate > MaxRate;
ELSE
    init := TRUE;
    RateFault := FALSE;
END_IF;
prev := Eu;
END_FUNCTION_BLOCK
```

A rate-of-change check can detect intermittent connections or induced noise that is not caught by static limits. Call the block from a cyclic task so that `Ts` is constant.

### Graphical Summary

The following illustration shows how a ground potential difference creates a measurement error in a non-isolated connection, and how an isolator removes it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Ground Loop and Isolation (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Ground Loop and Isolation (svg_diagram)</text>

<text x="195" y="56" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Non-isolated connection</text>

<rect x="30" y="80" width="90" height="70" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="75" y="120" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Sensor</text>

<rect x="270" y="80" width="90" height="70" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="315" y="120" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">PLC input</text>

<line x1="120" y1="100" x2="270" y2="100" stroke="`#d9480f`" stroke-width="2" />

<line x1="120" y1="130" x2="270" y2="130" stroke="`#d9480f`" stroke-width="2" />

<line x1="75" y1="150" x2="75" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="315" y1="150" x2="315" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="55" y1="230" x2="95" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="295" y1="230" x2="335" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="75" y1="260" x2="315" y2="260" stroke="`#c92a2a`" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="195" y="282" text-anchor="middle" font-size="11" font-family="sans-serif" fill="`#c92a2a`">Ground loop current</text>

<text x="195" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Offset adds to the measured signal</text>

<text x="585" y="56" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Isolated connection</text>

<rect x="430" y="80" width="90" height="70" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="475" y="120" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Sensor</text>

<rect x="540" y="80" width="80" height="70" fill="none" stroke="`#1971c2`" stroke-width="2" />

<text x="580" y="112" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Isolator</text>

<line x1="580" y1="80" x2="580" y2="150" stroke="`#1971c2`" stroke-width="1.5" stroke-dasharray="3,3" />

<rect x="670" y="80" width="90" height="70" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="715" y="120" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">PLC input</text>

<line x1="520" y1="100" x2="540" y2="100" stroke="`#d9480f`" stroke-width="2" />

<line x1="520" y1="130" x2="540" y2="130" stroke="`#d9480f`" stroke-width="2" />

<line x1="620" y1="100" x2="670" y2="100" stroke="`#2f9e44`" stroke-width="2" />

<line x1="620" y1="130" x2="670" y2="130" stroke="`#2f9e44`" stroke-width="2" />

<line x1="475" y1="150" x2="475" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="715" y1="150" x2="715" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="455" y1="230" x2="495" y2="230" stroke="currentColor" stroke-width="1.5" />

<line x1="695" y1="230" x2="735" y2="230" stroke="currentColor" stroke-width="1.5" />

<text x="585" y="282" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">No conductive path between grounds</text>

<text x="585" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Ground loop current cannot flow through the signal</text>

<text x="390" y="338" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Orange: field side | Green: PLC side | Blue dashed: isolation barrier</text>

</svg>

### Commissioning and Testing

1. **Verify wiring against the drawing.** Confirm polarity, terminal assignment, and shield termination.
2. **Check loop power and compliance.** Measure supply voltage at the transmitter terminals and confirm the voltage budget.
3. **Confirm isolator configuration.** Input range, output range, active or passive output, and any jumper or DIP switch settings.
4. **Inject test signals.** Use a calibrator to apply 0, 25, 50, 75, and 100 percent of span at the field end where practical, and compare the PLC reading at each point.
5. **Check linearity and hysteresis.** Step up and down across the range.
6. **Check the response to disturbance.** Start and stop nearby drives and observe the reading for noise.
7. **Test fault behavior.** Open the loop and confirm the wire-break diagnostic and the program's fault response.
8. **Measure isolation-related conditions.** Check that no unintended connection exists between field and logic grounds (for example, continuity checks with power off, following the manufacturer's procedure).
9. **Document results.** Record calibration data, settings, and as-found/as-left values.

[Unverified] Insulation resistance or dielectric testing of isolated circuits can damage electronics if performed on connected modules. Follow the manufacturer's instructions and do not apply high-voltage tests to connected electronic equipment unless specifically permitted.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Reading offset that changes with machine operation | Ground loop or shared return voltage drop | Add isolation, use channel-isolated inputs, separate returns |
| 50/60 Hz noise on the reading | Capacitive or inductive pickup, inadequate shielding | Use shielded twisted pair, a notch filter, and better routing |
| Noise appears only when a drive runs | High-frequency common-mode noise coupling across the barrier | Use high-CMTI isolators, install VFD output filters, improve shield termination |
| Reading is 0 mA | Open loop, reversed polarity, missing loop power at isolator | Check supply, polarity, isolator power and configuration |
| Reading too low at high end of span | Insufficient loop voltage (barrier, isolator, surge protector adding resistance) | Recompute the voltage budget and reduce series resistance |
| Output current does not reach 20 mA | Load resistance exceeds output compliance | Check total loop resistance against $R_{load,max}$ |
| Two active devices in one loop produce erratic readings | Both the isolator output and the module input supply loop voltage | Configure one side as passive or remove the extra supply |
| Gain or offset error in the chain | Cumulative accuracy or calibration drift | Calibrate each element; check for temperature drift |
| Slow response | Heavy analog or digital filtering, slow isolator | Review filter settings and isolator response time |
| Intermittent readings after surges | Failed surge protector or damaged input | Replace protector, inspect and test the input channel |
| Reading saturated at an extreme | Floating differential input without bias path, common-mode range exceeded | Add bias resistors or an isolator, check the common-mode voltage |
| Safety or intrinsic-safety fault indication | Mismatched barrier or entity parameters, high ground impedance on Zener barrier | Verify control drawing and grounding integrity |

### Common Pitfalls

- **Assuming isolation removes all noise.** Isolation breaks conductive paths but does not stop noise that is already on the signal, and high-frequency noise can couple through barrier capacitance.
- **Confusing differential inputs with isolated inputs.** A differential input has a limited common-mode range; isolation tolerates a much larger potential difference.
- **Mistaking test voltage for working voltage.** The rated continuous working voltage is generally much lower than the dielectric test voltage.
- **Ignoring loop voltage budget** when adding isolators, barriers, indicators, and surge protectors.
- **Placing two loop supplies in series or in parallel** by mixing active and passive devices.
- **Grounding shields at both ends** and creating ground loop currents.
- **Applying software filtering to cure a wiring problem.** Fix grounding and shielding at the source.
- **Over-filtering,** which slows the response and hides real process changes.
- **Neglecting accuracy and drift of the conditioner** in the error budget.
- **Using a non-isolated module with multiple grounded sensors** at different potentials.
- **Skipping surge protection** on outdoor or long cable runs.
- **Substituting barriers or isolators in hazardous areas** without verifying entity parameters.
- **Forgetting that isolated power supplies have limits** on how many channels or loop-powered devices they can drive.

**Conclusion**

Signal isolation and conditioning protect the measurement and the controller while making field signals suitable for conversion and use. Conditioning functions such as amplification, attenuation, filtering, linearization, excitation, and type conversion match the signal to the converter and improve its quality. Isolation, implemented with optical, magnetic, or capacitive barriers and isolated power, removes conductive paths to prevent ground loops, tolerate large potential differences, and protect the PLC from field faults. Effective design requires selecting the appropriate isolation topology and ratings, accounting for accuracy, bandwidth, and loop voltage budget of every element in the chain, using proper shielding and single-point grounding, adding surge and intrinsic-safety protection where the environment demands it, and implementing scaling, filtering, and fault detection in the PLC program.

**Related Topics**

- Galvanic isolation technologies: optocouplers, digital isolators, and isolation amplifiers
- Ground loops, shielding, and single-point grounding strategies
- Single-ended and differential analog inputs and common-mode rejection
- Two-wire, three-wire, and four-wire transmitters and 4-20 mA loops
- Thermocouple and RTD input modules and low-level signal conditioning
- Bridge, load cell, and strain gauge conditioning
- Intrinsic safety barriers and galvanic isolators for hazardous areas
- Surge protective devices and lightning protection for instrumentation
- Anti-aliasing filters, digital filtering, and sampling considerations
- Analog output modules, compliance voltage, and actuator interfacing
- Calibration, measurement uncertainty, and error budget analysis