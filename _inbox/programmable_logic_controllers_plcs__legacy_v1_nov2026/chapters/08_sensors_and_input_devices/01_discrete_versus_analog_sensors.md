## Discrete Versus Analog Sensors


### Overview

Every sensor connected to a Programmable Logic Controller (PLC) ultimately delivers one of two kinds of information: a **discrete** (binary) state or an **analog** (continuous) value. This distinction drives nearly every downstream decision, including which I/O module is purchased, how the signal is wired, how the PLC program interprets it, what diagnostics are available, how much the system costs, and how the process is controlled.

- A **discrete sensor** reports one of two states: ON/OFF, TRUE/FALSE, 1/0, present/absent, open/closed.
- An **analog sensor** reports a value that varies continuously within a range, such as temperature, pressure, level, flow, position, or speed. The signal is a proportional voltage, current, or digital data stream.

Related terms:

- **Digital** is often used loosely as a synonym for discrete, but in industrial instrumentation "digital" can also describe a numeric value transmitted over a serial or fieldbus link (for example, a temperature value sent over IO-Link or Modbus). This article uses "discrete" for two-state signals and "digital communication" for numeric data on a network.
- **Quantization** is the conversion of a continuous analog quantity into a finite set of integer counts inside the PLC analog input module.

**Key Points**

- Discrete sensors answer a yes/no question, such as "Is the part present?" Analog sensors answer a how-much question, such as "How hot is the oven?"
- Discrete inputs are read by digital input modules. Analog inputs require analog input modules with an analog-to-digital converter (ADC).
- The same physical phenomenon can often be measured both ways (for example, a pressure switch versus a pressure transmitter), and the choice depends on the control objective.
- Analog systems provide richer information and diagnostics, but they require scaling, filtering, calibration, and more careful wiring.

### Conceptual Comparison

```mermaid
flowchart LR
    subgraph D["Discrete Sensor Path"]
        D1["Physical event: part present"] --> D2["Switch or sensor output: ON or OFF"]
        D2 --> D3["Digital input module"]
        D3 --> D4["Single bit in input image table"]
    end
    subgraph A["Analog Sensor Path"]
        A1["Physical quantity: temperature"] --> A2["Transmitter: 4-20 mA or 0-10 V"]
        A2 --> A3["Analog input module with ADC"]
        A3 --> A4["Integer or REAL value in memory"]
    end
```

| Characteristic | Discrete Sensor | Analog Sensor |
| --- | --- | --- |
| Information content | 1 bit (two states) | Many values across a range |
| Typical signals | 24 VDC on/off, relay contact, 120 VAC | 4–20 mA, 0–10 V, ±10 V, RTD/thermocouple, digital bus |
| PLC module | Digital input (DI) | Analog input (AI) |
| Memory representation | BOOL | INT, DINT, or REAL |
| Programming effort | Low (contacts and coils) | Higher (scaling, filtering, comparison, PID) |
| Typical uses | Presence, limit, interlock, alarm, safety stop | Measurement, closed-loop control, trending, analytics |
| Diagnostics | Limited (wire break may be undetectable on simple contacts) | Broad (live zero, out-of-range, sensor health) |
| Resolution | N/A (binary) | Set by ADC bit depth |
| Cost per point | Generally lower | Generally higher |
| Noise sensitivity | Low (large noise margin) | Higher (small errors change the value) |

### Discrete Sensors

#### Principle of Operation

A discrete sensor compares a physical quantity to a threshold (fixed or adjustable) and changes its output state when the threshold is crossed. The threshold may be mechanical (a switch actuated at a given force or position), electrical (a comparator inside an electronic sensor), or optical.

#### Common Discrete Sensor Types

| Type | Detects | Notes |
| --- | --- | --- |
| Limit switch (mechanical) | Position or contact | Robust, simple, subject to wear |
| Pushbutton, selector switch | Operator command | Human interface device |
| Inductive proximity | Metal targets | Non-contact, short range |
| Capacitive proximity | Metals and non-metals, liquids | Sensitive to buildup and material |
| Photoelectric (through-beam, retro-reflective, diffuse) | Object presence | Long range, affected by dust and ambient light |
| Magnetic reed / Hall effect | Magnet position | Common on pneumatic cylinders |
| Pressure switch | Pressure above/below a setpoint | Mechanical or electronic |
| Temperature switch / thermostat | Temperature threshold | Often bimetallic |
| Float or level switch | Liquid level at a point | See level measurement |
| Flow switch | Flow present or absent | Paddle or thermal |

#### Output Configurations

**Contact outputs (dry contact)**

- **Normally Open (NO)**: the circuit is open in the resting state and closes when actuated.
- **Normally Closed (NC)**: the circuit is closed in the resting state and opens when actuated.
- Mechanical contacts have no polarity and are compatible with any input type.

**Solid-state outputs (transistor, three-wire DC sensors)**

- **PNP (sourcing)**: the sensor switches the positive supply to the load. The PLC input sinks current.
- **NPN (sinking)**: the sensor switches the load to the 0 V rail. The PLC input sources current.
- Mixing the wrong polarity with a PLC input module is a very common wiring error. Match the sensor type to the module type (sinking or sourcing) as specified by the PLC manufacturer.

```mermaid
flowchart LR
    subgraph PNP["PNP (sourcing) sensor to sinking-style input"]
        P1["+24 V"] --> P2["Sensor transistor"]
        P2 --> P3["PLC input terminal"]
        P3 --> P4["0 V common"]
    end
    subgraph NPN["NPN (sinking) sensor to sourcing-style input"]
        N1["+24 V"] --> N2["PLC input terminal"]
        N2 --> N3["Sensor transistor"]
        N3 --> N4["0 V"]
    end
```

The exact naming convention (sinking vs. sourcing input modules) differs by vendor, so always verify against the module datasheet.

#### Discrete Input Module Electrical Characteristics

Typical 24 VDC input modules define thresholds for the logic state. Exact values vary by product:

- **ON state**: roughly 15 to 30 V (often 11 V minimum on some families).
- **OFF state**: roughly 0 to 5 V (some modules allow up to about 5 V).
- **Input current**: commonly 2 to 10 mA per point when ON.
- **Filter time**: configurable input filters (for example, 0.1 ms to 20 ms) to suppress contact bounce and noise.

The datasheet values for the specific module govern, and the sensor's leakage current in the OFF state must remain below the module's OFF-state current threshold. Two-wire electronic sensors in particular have residual (leakage) current that can falsely turn an input on. A bleeder resistor across the input is a common remedy.

#### Advantages and Limitations

**Advantages**

- Simple, inexpensive, and fast to wire and troubleshoot.
- High noise immunity due to wide voltage margins.
- Easy programming with ladder contacts.
- Very reliable for safety circuits when designed properly (NC logic, redundancy).

**Limitations**

- No information about *how far* the process is from the threshold.
- Cannot support smooth, proportional control by themselves.
- Setpoint changes may require physical adjustment at the sensor.
- A stuck-closed or welded contact can fail silently unless diagnosed.

### Analog Sensors

#### Principle of Operation

An analog sensor converts a physical quantity into an electrical signal that varies in proportion to it. This often takes two stages:

1. **Sensing element**: the transducer (for example, RTD, strain gauge, piezoresistive diaphragm, thermocouple, potentiometer, LVDT).
2. **Signal conditioning / transmitter**: amplification, linearization, temperature compensation, and conversion to a standardized output.

Some elements, such as thermocouples and RTDs, can be wired directly to specialized PLC input modules, which perform the conditioning internally.

#### Standard Analog Signal Types

| Signal | Range | Characteristics |
| --- | --- | --- |
| Current loop | 4–20 mA | Industry standard. Noise-resistant, long cable runs, live zero for fault detection |
| Current loop | 0–20 mA | No live zero, so a break cannot be distinguished from 0% |
| Voltage | 0–10 V, 1–5 V, ±10 V, 0–5 V | Simple, but susceptible to voltage drop and noise over long cables |
| Direct RTD | Resistance (for example, Pt100) | Needs 2-, 3-, or 4-wire connection, with lead compensation |
| Direct thermocouple | Millivolts | Needs cold-junction compensation |
| Digital communication | HART, IO-Link, PROFIBUS PA, Modbus, Ethernet-based | Numeric values plus diagnostics |

**Why 4–20 mA is dominant**

- **Live zero**: 4 mA represents 0% of the measurement. A reading of 0 mA indicates a wire break or power loss, so faults are distinguishable from a valid minimum value.
- **Noise immunity**: current is the same at every point in a series loop, so voltage drops along the wire do not change the signal.
- **Two-wire power**: a loop-powered transmitter obtains its operating power from the same two wires that carry the signal (typically a 24 VDC loop supply).
- **Long distances**: practical for hundreds of meters, subject to the loop's total resistance and supply voltage.

The maximum permissible loop resistance can be estimated from:

$$R_{max} = \frac{V_{supply} - V_{min,tx}}{I_{max}}$$

For example, with a 24 V supply, a transmitter minimum operating voltage of 12 V, and 20 mA maximum current:

$$R_{max} = \frac{24 - 12}{0.020} = 600\ \Omega$$

This 600 Ω budget must cover the input module's sense resistor (commonly 250 Ω), cable resistance, and any other devices in the loop.

#### Analog Wiring Configurations

| Configuration | Description | Notes |
| --- | --- | --- |
| 2-wire loop-powered | Transmitter powered from the loop | Most common 4–20 mA field device |
| 3-wire | Separate supply, signal, and common | Shares a common between power and signal |
| 4-wire active | Separate power supply and signal wires | Higher-power devices, such as some analyzers |
| Single-ended voltage | Signal referenced to a common ground | More noise-prone |
| Differential input | Two inputs measured against each other | Rejects common-mode noise, and is preferred where available |

#### Analog Input Module: ADC and Resolution

The module's ADC converts the analog signal into integer counts. For an $n$-bit ADC the number of discrete levels is $2^{n}$, and the smallest detectable change (resolution) over a span is:

$$\text{Resolution} = \frac{\text{Span}}{2^{n}}$$

| ADC bits | Number of counts | Resolution as % of span |
| --- | --- | --- |
| 8 | 256 | 0.39% |
| 12 | 4,096 | 0.024% |
| 14 | 16,384 | 0.0061% |
| 16 | 65,536 | 0.0015% |

Manufacturers often present the usable range in a normalized form. A common example is a 0 to 27648 count range for 4–20 mA on some PLC families. Other families use 0 to 32000, 0 to 4095, or 0 to 65535. Always consult the specific module manual to determine the count range for 4 mA and 20 mA.

Other module properties that affect accuracy:

- **Update (conversion) time**: the time to refresh each channel, which matters for fast loops.
- **Input filtering**: a hardware or software filter that rejects mains-frequency noise (50/60 Hz).
- **Overall accuracy**: includes gain error, offset error, linearity, and temperature drift. It is not equal to the resolution.
- **Channel isolation**: electrical separation between channels and from the backplane.

#### Scaling

Scaling converts raw counts into engineering units (EU). For a linear sensor:

$$EU = EU_{min} + \frac{x - x_{min}}{x_{max} - x_{min}}\,(EU_{max} - EU_{min})$$

where $x$ is the raw count, $x_{min}$ and $x_{max}$ correspond to 4 mA and 20 mA respectively, and $EU_{min}$/$EU_{max}$ are the process values assigned to those points.

To convert a loop current directly to a process value:

$$PV = PV_{min} + \frac{I - 4}{16}\,(PV_{max} - PV_{min})$$

**Worked Example**

A pressure transmitter is ranged 0 to 10 bar for 4–20 mA. The PLC measures 14.4 mA.

$$PV = 0 + \frac{14.4 - 4}{16}\,(10 - 0) = 0.65 \times 10 = 6.5\ \text{bar}$$

If the module uses a 0–27648 count range, 14.4 mA corresponds to $0.65 \times 27648 = 17971$ counts.

### Example: Reading a Discrete Sensor

#### Ladder Logic (Textual Representation)

```plaintext
|---[ ProxSensor ]-----------------( Conveyor_PartDetected )---|
```

#### Structured Text (IEC 61131-3)

```iecst
PROGRAM PRG_PartDetect
VAR
    bProxSensor      : BOOL;   // Mapped to digital input (PNP, NO)
    bPartDetected    : BOOL;
    tonDebounce      : TON;
END_VAR

// Debounce for 50 ms to reject electrical noise and contact chatter
tonDebounce(IN := bProxSensor, PT := T#50ms);
bPartDetected := tonDebounce.Q;
END_PROGRAM
```

**Output** (behavior summary): `bPartDetected` becomes TRUE only after the sensor has been continuously ON for 50 ms. It falls to FALSE immediately when the sensor turns OFF, since the TON timer output resets with its input.

#### Edge Detection and Counting

```iecst
PROGRAM PRG_PartCounter
VAR
    bSensor  : BOOL;
    rtPart   : R_TRIG;
    iCount   : INT;
    bReset   : BOOL;
END_VAR

rtPart(CLK := bSensor);
IF rtPart.Q THEN
    iCount := iCount + 1;
END_IF
IF bReset THEN
    iCount := 0;
END_IF
END_PROGRAM
```

Rising-edge detection counts each object once, rather than counting every scan in which the sensor is ON. Note that the sensor pulse must last longer than the PLC scan time (or the module's input filter) to be reliably seen. For faster events, use high-speed counter inputs or interrupt/hardware-timer-driven inputs.

### Example: Reading an Analog Sensor

#### Scaling and Fault Detection in Structured Text

```iecst
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    iRaw      : INT;             // Raw counts from analog module
    rRawMin   : REAL := 0.0;     // Counts at 4 mA (module-specific)
    rRawMax   : REAL := 27648.0; // Counts at 20 mA (module-specific)
    rEUMin    : REAL := 0.0;     // Engineering units at 4 mA
    rEUMax    : REAL := 10.0;    // Engineering units at 20 mA
    rFaultLo  : REAL := -1382.0; // Counts indicating under-range / wire break (module-specific)
    rFaultHi  : REAL := 29030.0; // Counts indicating over-range (module-specific)
END_VAR
VAR_OUTPUT
    rValue    : REAL;            // Scaled engineering value
    bFault    : BOOL;
END_VAR
VAR
    rRawReal  : REAL;
END_VAR

rRawReal := INT_TO_REAL(iRaw);

// Out-of-range check using the 4-20 mA live zero
bFault := (rRawReal < rFaultLo) OR (rRawReal > rFaultHi);

IF NOT bFault THEN
    rValue := rEUMin + (rRawReal - rRawMin) / (rRawMax - rRawMin) * (rEUMax - rEUMin);
END_IF
// When bFault is TRUE, rValue holds its previous value, so consuming logic must check bFault.
END_FUNCTION_BLOCK
```

The fault thresholds shown correspond to roughly 3.6 mA and 21 mA in a 0–27648 count scheme, in line with NAMUR NE43 signaling. Exact count values depend on the module, so use the vendor's documented under-range and over-range values.

#### Analog Comparison with Hysteresis (Turning an Analog Value into a Discrete Decision)

```iecst
PROGRAM PRG_TankHighAlarm
VAR
    fbLevel     : FB_AnalogIn;
    iLevelRaw   : INT;
    rHighOn     : REAL := 8.0;   // Alarm ON above this value
    rHighOff    : REAL := 7.5;   // Alarm OFF below this value
    bHighAlarm  : BOOL;
END_VAR

fbLevel(iRaw := iLevelRaw, rEUMax := 10.0);

IF NOT fbLevel.bFault THEN
    IF fbLevel.rValue >= rHighOn THEN
        bHighAlarm := TRUE;
    ELSIF fbLevel.rValue <= rHighOff THEN
        bHighAlarm := FALSE;
    END_IF
END_IF
END_PROGRAM
```

The 0.5 unit hysteresis (dead band) prevents the alarm from chattering when the value hovers near the setpoint. This shows how a PLC can derive discrete behavior from an analog sensor, with a setpoint that can be changed in software.

#### Filtering Noisy Analog Signals

A simple first-order low-pass (exponential) filter:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{\tau + T_s}$$

where $T_s$ is the sample (scan) time, $\tau$ is the filter time constant, $x_k$ the new sample, and $y_k$ the filtered output. Larger $\tau$ gives smoother values but a slower response, so $\tau$ must remain short enough not to hide real process changes.

### Choosing Between Discrete and Analog

```mermaid
flowchart TD
    A["Define the control need"] --> B{"Need only a threshold event?"}
    B -- Yes --> C{"Threshold fixed and rarely changed?"}
    B -- No --> G["Use analog sensor"]
    C -- Yes --> D{"Safety or hard-wired interlock?"}
    C -- No --> G
    D -- Yes --> E["Discrete sensor, NC logic, independent of PLC if required"]
    D -- No --> F["Discrete sensor is usually sufficient"]
    G --> H{"Need diagnostics or trending?"}
    H -- Yes --> I["Analog with HART, IO-Link, or fieldbus"]
    H -- No --> J["Standard 4-20 mA transmitter"]
```

| Factor | Favors Discrete | Favors Analog |
| --- | --- | --- |
| Control objective | ON/OFF control, interlocks, counting, presence | Proportional or PID control, ratio, cascade |
| Need for trends or analytics | None | Required |
| Setpoint adjustability | Fixed | Software adjustable |
| Cost and simplicity | Priority | Secondary to information |
| Diagnostics | Basic | Detailed, predictive |
| Response time | Often very fast (microseconds for photoelectric or proximity sensors) | Limited by ADC conversion and filtering |
| Safety function | Common with safety-rated switches | Possible with safety-certified transmitters |

#### Hybrid Approach

Many designs combine both. For example, a tank may have a continuous level transmitter for control and trending, plus an independent high-level switch wired to a trip circuit for overfill protection. The discrete switch provides a simple, independent safeguard if the analog channel fails.

### Intermediate and Smart Sensors

The boundary between the two types is increasingly blurred.

- **IO-Link sensors** are connected point-to-point and can operate in standard I/O (SIO) mode as a simple discrete sensor, or in communication mode where they provide process data (for example, a distance value), parameters, and diagnostics through the same three- or five-wire cable.
- **Smart transmitters (HART)** superimpose a digital signal on the 4–20 mA loop. The analog value is used for control, and the digital channel provides configuration, device status, and secondary variables.
- **Fieldbus sensors** (PROFINET, EtherNet/IP, PROFIBUS PA, FOUNDATION Fieldbus, Modbus) send process values in numeric form directly over the network, which removes analog conversion error.
- **Analog sensors with switching outputs** provide both a continuous output and one or two configurable discrete outputs.

### Wiring, Noise, and Grounding Practices

**Discrete**

- Separate low-voltage DC signals from AC power and motor cables where possible.
- Use shielded cable for long runs or noisy environments, and ground the shield at one end unless the manufacturer specifies otherwise.
- Add surge or flyback suppression to inductive loads near the input wiring.

**Analog**

- Use **twisted-pair shielded cable**, with the shield grounded at a single point (typically the PLC/control cabinet end) to avoid ground loops.
- Keep analog cables physically separated from power wiring and variable frequency drive (VFD) output cables, and cross them at 90° where crossing is unavoidable.
- Use isolated or differential inputs when sensors are at different ground potentials.
- Terminate unused analog input channels as the module manual specifies, because floating inputs can read random values.
- Verify the loop with a loop calibrator or milliammeter during commissioning.

### Fault Modes and Diagnostics

| Fault | Discrete Sensor | Analog Sensor |
| --- | --- | --- |
| Wire break | May be undetected with an NO contact, and appears as OFF. NC wiring makes it appear as an alarm | 4–20 mA drops to about 0 mA, which is detectable |
| Short circuit | Appears as constant ON | Current rises above range (detectable with over-range limits) |
| Sensor drift | Not applicable (threshold only) | Gradual offset or gain error, which needs calibration |
| Stuck output | Contact welded or transistor shorted, often not detected without redundancy | Reading frozen, and a rate-of-change check can detect it |
| Noise | Spurious pulses, mitigated by filters and debounce | Jitter in value, mitigated by shielding and filtering |
| Wrong polarity or type | Input never turns on or always on | Reading negative or reversed |

**Fail-safe design principle**: wire critical discrete sensors (stops, trips, low-level and high-level safety devices) so that loss of power or a broken wire drives the system to a safe state, for example by using NC contacts and treating a TRUE input as "healthy."

### Calibration and Maintenance

**Discrete**

- Verify the switching point (setpoint) and hysteresis against a reference.
- Test the function periodically (proof testing for safety devices).
- Clean optical lenses and check mechanical alignment.

**Analog**

- Perform a **zero and span** calibration against a traceable reference at several points (for example, 0%, 25%, 50%, 75%, 100%).
- Check the full signal path, from sensor through the loop to the HMI reading, with a loop calibrator.
- Record "as-found" and "as-left" values and document calibration intervals.
- Watch for long-term drift, particularly in pressure and temperature elements.

### Summary Comparison

| Aspect | Discrete | Analog |
| --- | --- | --- |
| Output | Two states | Continuous range |
| PLC data type | BOOL | INT, DINT, REAL |
| Typical module | DI | AI |
| Key programming tasks | Debounce, edge detection, interlocks | Scaling, filtering, alarms, PID |
| Strength | Simplicity, speed, robustness | Information, flexibility, diagnostics |
| Weakness | No magnitude information | Cost, complexity, noise sensitivity |
| Typical standards | 24 VDC, PNP/NPN, IEC 60947-5-2 (proximity) | 4–20 mA, 0–10 V, NAMUR NE43, HART |

Specifications, voltage thresholds, count ranges, and diagnostic behavior vary by manufacturer and product family. Verify each against the datasheet and manual of the actual devices in use.

**Conclusion**

Discrete and analog sensors serve complementary roles in PLC systems. Discrete sensors deliver fast, robust, low-cost yes/no information suited to presence detection, limits, interlocks, and safety functions. Analog sensors deliver proportional information needed for measurement, closed-loop control, trending, and diagnostics, at the cost of additional scaling, filtering, calibration, and wiring care. Effective designs choose the sensor type according to the control objective, apply the correct wiring and fail-safe practices, and frequently combine both so that each covers the other's weaknesses.

**Related Topics**

- Proximity Sensors: Inductive, Capacitive, and Magnetic
- Photoelectric Sensors and Sensing Modes
- PNP vs. NPN Wiring and Sinking vs. Sourcing Inputs
- Analog Input Modules and ADC Resolution
- 4–20 mA Loops and HART Communication
- Analog Scaling and Signal Filtering Techniques
- IO-Link and Smart Sensor Integration
- Thermocouples, RTDs, and Temperature Input Modules
- Encoders and High-Speed Counter Inputs
- Fail-Safe Wiring and Safety-Rated Input Devices