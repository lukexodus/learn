## Analog Signal Fundamentals: Voltage and Current Loops


An **analog signal** is a continuously variable electrical quantity, typically a voltage or a current, that represents a physical process variable such as temperature, pressure, level, flow, speed, or position. Unlike a discrete (on/off) signal, an analog signal can take any value within a defined range, and its magnitude is proportional to the measured or commanded quantity. A Programmable Logic Controller (PLC) reads analog signals through **analog input modules**, which convert the signal to a digital number using an analog-to-digital converter (ADC), and drives analog signals through **analog output modules**, which convert a digital number to a voltage or current using a digital-to-analog converter (DAC). The two dominant signal types in industrial control are **voltage signals** (for example, 0 to 10 V) and **current loop signals** (for example, 4 to 20 mA). Selecting, wiring, and configuring these signals correctly determines measurement accuracy, noise immunity, and diagnostic capability.

Standard ranges, module specifications, terminal designations, and configuration methods vary by manufacturer, module model, and firmware version. Always verify against the datasheet and installation manual for the specific module and field device in use. Analog signals used for process measurement do not replace hardwired safety circuits or certified safety-rated devices.

### Concept Overview

```mermaid
flowchart TD
    A[Analog Signal Fundamentals] --> B[Signal Types]
    A --> C[Signal Path]
    A --> D[Wiring and Loop Topologies]
    A --> E[Accuracy and Noise]
    A --> F[Diagnostics]
    B --> B1[Voltage: 0-10 V, +/-10 V, 1-5 V]
    B --> B2[Current: 4-20 mA, 0-20 mA]
    C --> C1[Sensor / Transmitter]
    C --> C2[Wiring]
    C --> C3[Input module: ADC]
    C --> C4[PLC program: scaling]
    D --> D1[2-wire loop-powered]
    D --> D2[3-wire]
    D --> D3[4-wire externally powered]
    E --> E1[Resolution]
    E --> E2[Shielding and grounding]
    E --> E3[Filtering]
    F --> F1[Live zero]
    F --> F2[Wire break detection]
    F --> F3[Over/under-range flags]
```

### The Analog Signal Chain

A typical analog measurement passes through several stages, and an error at any stage appears in the final value.

```mermaid
flowchart LR
    P[Process variable] --> S[Sensor]
    S --> T[Transmitter / signal conditioner]
    T --> W[Field wiring]
    W --> M[Analog input module: filter, ADC]
    M --> R[Raw counts in PLC memory]
    R --> SC[Scaling to engineering units]
    SC --> L[Control logic, alarms, HMI]
```

| Stage | Function | Typical error sources |
| --- | --- | --- |
| Sensor | Converts a physical quantity to an electrical effect | Sensor accuracy, drift, installation |
| Transmitter | Conditions and converts to a standard signal | Calibration, temperature effects |
| Wiring | Carries the signal to the PLC | Voltage drop, noise pickup, leakage |
| Input module | Filters and digitizes the signal | Resolution, conversion error, input impedance |
| Scaling | Converts counts to engineering units | Incorrect range, integer truncation |

### Voltage Signals

A **voltage signal** encodes the process variable as a voltage level. The receiving device measures the voltage across a high input impedance.

| Range | Type | Common use |
| --- | --- | --- |
| 0 to 10 V | Unipolar | Very common general-purpose range; drives, valve positioners, potentiometer-style sensors |
| 0 to 5 V | Unipolar | Some sensors and older equipment |
| 1 to 5 V | Unipolar, live zero | Often produced by dropping a 4 to 20 mA signal across a 250 ohm resistor |
| -10 to +10 V | Bipolar | Servo velocity/torque commands, bidirectional signals |
| -5 to +5 V | Bipolar | Some measurement equipment |
| 0 to 1 V, 0 to 100 mV | Low level | Some sensors and thermocouple-type inputs (thermocouples usually need dedicated modules) |

**Characteristics**

- The receiving input has high impedance, commonly in the range of hundreds of kilo-ohms to megohms. [Unverified] Exact input impedance varies by module.
- A voltage signal is measured with respect to a reference (common). The voltage that arrives at the input is affected by any voltage drop along the wire.
- Voltage signals are simple and inexpensive to generate and read.

#### Voltage Drop and Loading Errors

If a source has output resistance $R_s$, the cable has resistance $R_w$, and the input has impedance $R_{in}$, the voltage at the module is:

$$V_{in} = V_{s}\cdot\frac{R_{in}}{R_{s} + R_{w} + R_{in}}$$

The resulting error fraction is approximately:

$$\varepsilon \approx \frac{R_s + R_w}{R_{in}}$$

**Example**

A transmitter outputs 10.000 V with $R_s = 100\ \Omega$, a cable resistance $R_w = 20\ \Omega$ (round trip), and an input impedance $R_{in} = 1\ \text{M}\Omega$:

$$V_{in} = 10 \cdot \frac{1{,}000{,}000}{1{,}000{,}120} \approx 9.9988\ \text{V}$$

The error is about $0.012\%$, negligible for most applications.

**Limitations of voltage signals**

- Susceptible to electrical noise, because a high-impedance input picks up interference easily.
- Signal degrades over long cable runs due to resistance and capacitance.
- Ground potential differences between the source and the PLC add error (the common-mode problem, discussed below).
- A broken wire on a 0 to 10 V input can produce a floating or unpredictable reading, and 0 V is also a valid measurement, so a fault may be indistinguishable from a true zero. [Unverified] Behavior of an open input depends on the module's design.

### Current Loop Signals

A **current loop** encodes the process variable as a current that flows through the entire series circuit. Because current is the same at every point of a series loop, the value is not affected by wire resistance, provided the source can drive the total loop resistance.

| Range | Live zero | Common use |
| --- | --- | --- |
| 4 to 20 mA | Yes (4 mA = 0 percent) | Industry standard for process measurement and control |
| 0 to 20 mA | No | Some drives, older devices, and general-purpose analog I/O |
| 10 to 50 mA | Yes | Legacy systems |

**Key Points**

- The 4 to 20 mA standard is the dominant analog signal in process automation.
- The **live zero** of 4 mA means a healthy loop always carries at least 4 mA. A reading near 0 mA indicates an open circuit, a failed transmitter, or a lost power supply, so the fault is distinguishable from a legitimate zero measurement.
- Current signals are relatively immune to noise and to voltage drop, so long cable runs (hundreds of meters) are practical. [Unverified] Practical maximum lengths depend on the loop supply voltage, wire gauge, and environment.
- Some transmitters using the NAMUR NE43 convention signal failures with out-of-range currents (for example, below 3.6 mA or above 21 mA). [Unverified] Confirm the failure levels in the device documentation.

#### Current-to-Voltage Conversion

A PLC current input converts the loop current to a voltage across a precision **sense (shunt) resistor** $R_{sh}$ inside the module:

$$V = I \cdot R_{sh}$$

With a $250\ \Omega$ resistor:

| Current | Voltage across 250 ohm |
| --- | --- |
| 4 mA | 1.0 V |
| 12 mA | 3.0 V |
| 20 mA | 5.0 V |

The ADC then digitizes this voltage. Some modules use a different internal resistance (for example, 100 ohm or 500 ohm), so the voltage range differs. [Unverified] Confirm from the module datasheet.

#### Loop Compliance and Maximum Loop Resistance

A current source has a limited **compliance voltage**: the maximum voltage it can produce to force the current through the loop. The total loop resistance must satisfy:

$$R_{loop,max} = \frac{V_{supply} - V_{min,tx}}{I_{max}}$$

where $V_{supply}$ is the loop supply voltage, $V_{min,tx}$ is the minimum voltage the transmitter needs to operate, and $I_{max}$ is 20 mA (or 22 mA to 25 mA if the transmitter can signal alarm currents above 20 mA).

**Example**

A 2-wire transmitter needs at least 12 V at its terminals. The loop supply is 24 V and the maximum current is 20 mA:

$$R_{loop,max} = \frac{24 - 12}{0.020} = 600\ \Omega$$

The sum of the input module's sense resistance, cable resistance, and any other series devices (indicators, isolators, barriers) must remain below 600 ohms. With a 250 ohm module resistance and 30 ohm of cable, the total is 280 ohm, which is within the limit.

**Key Points**

- Every device added in series (a panel indicator, a signal isolator, an intrinsic-safety barrier) adds voltage drop and reduces the margin.
- Always check the transmitter's load-versus-supply-voltage curve on its datasheet, because the minimum operating voltage varies by model.

### Voltage vs. Current: Comparison

| Attribute | Voltage (for example, 0 to 10 V) | Current (4 to 20 mA) |
| --- | --- | --- |
| Noise immunity | Lower (high impedance input) | Higher (low impedance loop) |
| Cable length | Short to moderate | Long distances practical |
| Effect of wire resistance | Causes error (small at high input impedance) | Largely irrelevant within compliance |
| Fault detection | Difficult (0 V is a valid value) | Easy with live zero (below about 3.6 mA suggests fault) |
| Loop powering | Not applicable | 2-wire devices can be powered by the loop |
| Multiple receivers | Easy in parallel (each adds load) | Series connection; each receiver adds voltage drop |
| Cost and simplicity | Simple, low cost | Slightly more complex |
| Typical application | Short runs inside cabinets, drive speed references | Field instruments, long runs, harsh environments |
| Ground potential differences | Sensitive | Less sensitive (with proper isolation) |

**Key Points**

- Use current loops for field transmitters and long distances. Use voltage for short, in-cabinet connections and where a device only offers a voltage interface.
- Never connect a current source to a voltage input (or the reverse) without confirming the module configuration and the wiring.

### Transmitter Wiring Topologies

The number of wires describes how the transmitter is powered and how its signal returns.

```mermaid
flowchart LR
    subgraph TWO[2-wire loop-powered]
        PS1[24 V DC +] --> TX1[Transmitter] --> AI1[PLC AI +]
        AI1 --> AIC1[Sense resistor to common] --> PSC1[24 V DC -]
    end
```

| Topology | Description | Connections | Typical use |
| --- | --- | --- | --- |
| **2-wire (loop-powered)** | The transmitter draws its operating power from the same two wires that carry the 4 to 20 mA signal | Supply +, transmitter, input, back to supply - | Most process transmitters (pressure, temperature) |
| **3-wire** | Separate power wire, signal wire, and a common shared between power and signal return | +V, signal out, common | Transmitters with higher power needs, some voltage-output sensors |
| **4-wire (externally powered)** | Two wires for power, two wires for the signal | +V, -V, signal +, signal - | Power-hungry devices such as magnetic flowmeters and analyzers; isolated outputs |

#### 2-Wire Loop-Powered Transmitters

The transmitter acts as a variable current regulator, controlling the loop current according to the measurement. The loop supply can be external (24 V DC supply) or provided by the PLC module (in which case the module is called a **loop-powered input** or a module with an internal loop supply).



```
Loop wiring (external supply):

  +24V ---> [Transmitter +]--[Transmitter -] ---> [PLC AI +]
|
                                              [ R_sense inside module ]
|
  0V   <---------------------------------------- [PLC AI - / common]
```

Current flows from +24 V through the transmitter, then through the module's sense resistor, and back to 0 V. The transmitter regulates the current between 4 mA and 20 mA.

#### 3-Wire and 4-Wire Devices

- **3-wire** devices share a common between the supply return and the signal return. A voltage drop in the shared common conductor can introduce error, so use a heavy enough conductor for the return.
- **4-wire** devices provide separate power and signal circuits. Their outputs are either **active** (the transmitter supplies the signal current itself) or **passive** (the transmitter needs an external loop supply to drive the signal). Active and passive outputs need different input wiring, so confirm the type.

**Key Points**

- Confirm whether the PLC module input is **passive** (expects the transmitter to source the current, with the loop supplied externally) or **active** (the module supplies the loop power). Wiring an active transmitter to an active input, or a passive transmitter to a passive input with no supply, results in no current and a reading near zero.
- Follow the manufacturer's terminal diagram exactly, because terminal labels (for example, `I+`, `I-`, `V+`, `COM`, `L+`) vary.

### Single-Ended vs. Differential Inputs

| Input type | Description | Noise behavior |
| --- | --- | --- |
| **Single-ended** | One wire measured relative to a common reference (often shared among channels) | More susceptible to noise and ground shifts; uses fewer terminals |
| **Differential** | Measures the voltage between two dedicated wires | Rejects common-mode noise; better for long runs and noisy environments |
| **Isolated** | Each channel electrically separated from others and from the backplane | Prevents ground loops and shields against fault voltage |

**Common-mode voltage** is a voltage that appears on both signal wires with respect to ground. A differential input rejects much of it, described by the **common-mode rejection ratio (CMRR)**:

$$\text{CMRR (dB)} = 20\log_{10}\left(\frac{A_d}{A_{cm}}\right)$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain. A higher CMRR means better rejection. [Unverified] Typical module CMRR values differ by model; consult the datasheet.

**Key Points**

- The input module's specified common-mode voltage range must not be exceeded, or readings become erroneous or the module can be damaged.
- Channel-to-channel isolation prevents current from flowing between loops that are referenced to different grounds.
- Where the module has non-isolated channels sharing a common, mixing signals from devices with different ground references can create errors.

### Analog-to-Digital Conversion Basics

The input module digitizes the signal into an integer count.

#### Resolution

For an $n$-bit ADC, the number of discrete levels is:

$$N = 2^{n}$$

and the smallest distinguishable change (one **least significant bit**, LSB) over a span $S$ is:

$$\text{LSB} = \frac{S}{2^{n}}$$

| Resolution | Levels | Resolution over 0 to 10 V | Resolution over 4 to 20 mA (16 mA span) |
| --- | --- | --- | --- |
| 12 bit | 4,096 | about 2.44 mV | about 3.9 microamps |
| 14 bit | 16,384 | about 0.61 mV | about 0.98 microamps |
| 16 bit | 65,536 | about 0.153 mV | about 0.244 microamps |

Some modules present the count in a 16-bit word with the value left-justified or with a fixed range, such as 0 to 27,648 for a nominal range on Siemens modules or 0 to 32,767 on many others. [Unverified] The count range and any overrange headroom depend on the manufacturer and module.

**Key Points**

- Resolution is not accuracy. A 16-bit module can still be inaccurate because of offset, gain error, temperature drift, and noise. Accuracy is specified separately, typically as a percentage of full scale.
- Effective resolution is often lower than the nominal bit count because of noise. [Unverified] Confirm effective resolution in the datasheet.

#### Sampling and Update Time

The module's **conversion time** or **update rate** determines how quickly a change reaches the PLC. Many modules use per-channel filtering, and the update time for all channels can be the sum of the individual conversion times. Modules often offer a choice of filter settings (for example, 50 Hz or 60 Hz rejection) that trade speed for noise rejection.

The **Nyquist criterion** requires sampling at more than twice the highest frequency of interest to avoid aliasing:

$$f_s > 2 f_{max}$$

Analog input filtering (a hardware low-pass filter and firmware averaging) is used to limit high-frequency noise before sampling.

### Mapping Signal to Counts and Engineering Units

For a 4 to 20 mA signal mapped to a counts range and then to engineering units, the linear relationship is:

$$\text{EU} = \text{EU}_{\min} + \frac{I - 4}{16}\,(\text{EU}_{\max} - \text{EU}_{\min})$$

where $I$ is the current in mA.

**Example**

A pressure transmitter spans 0 to 10 bar over 4 to 20 mA. At a loop current of 12 mA:

$$P = 0 + \frac{12 - 4}{16}\,(10 - 0) = 5.0\ \text{bar}$$

For a voltage signal, the same form applies with volts:

$$\text{EU} = \text{EU}_{\min} + \frac{V - V_{\min}}{V_{\max} - V_{\min}}\,(\text{EU}_{\max} - \text{EU}_{\min})$$

**Example (Counts to current)**

A module reports 6,400 counts at 4 mA and 32,000 counts at 20 mA. A reading of 19,200 counts corresponds to:

$$I = 4 + \frac{19200 - 6400}{32000 - 6400}\times 16 = 4 + \frac{12800}{25600}\times 16 = 12\ \text{mA}$$

[Unverified] The count values in the example are illustrative. Use the count range from the specific module's documentation.

### Diagnostics and Fault Detection

| Fault | Signal condition | Typical indication |
| --- | --- | --- |
| Wire break (open loop) | Current falls to about 0 mA | Under-range flag or wire-break diagnostic (current inputs) |
| Short circuit | Current or voltage beyond range, or supply collapse | Over-range flag, module diagnostic |
| Transmitter failure | Current outside 4 to 20 mA (for example, NAMUR levels) | Under-range or over-range flag |
| Loop supply lost | Current about 0 mA | Under-range flag |
| Signal out of range | Value below minimum or above maximum | Under-range or over-range bit |
| Noise or unstable reading | Rapidly fluctuating counts | Filter and grounding review |

**Example (Fault logic in Structured Text)**



```
(* Raw counts for 4-20 mA: 6400 to 32000 (illustrative) *)
wire_break := (ai_raw < 5000);          (* well below 4 mA equivalent *)
over_range := (ai_raw > 33000);
signal_ok  := NOT wire_break AND NOT over_range;

IF signal_ok THEN
    pv := FC_Scale(ai_raw, 6400.0, 32000.0, 0.0, 10.0);
ELSE
    pv_fault := TRUE;                   (* hold last good value or go to safe state per design *)
END_IF;
```

**Key Points**

- Use the module's diagnostic channel status bits where provided, in addition to threshold checks in the program.
- Decide the fail-safe response for a bad signal (hold last value, use a default, or trip to a safe state) as part of the process design.
- A voltage input has no live zero, so add plausibility checks or use a signal with live zero (1 to 5 V) where fault detection matters.

### Noise, Shielding, and Grounding

Common noise sources include variable frequency drives, contactors, switching power supplies, radio transmitters, and parallel runs of power cables.

| Practice | Purpose |
| --- | --- |
| Use shielded, twisted-pair cable | Twisting cancels magnetic pickup; the shield blocks electric-field interference |
| Ground the shield at one end only (typically the PLC/cabinet end) | Prevents ground loops; specific practice depends on the installation standard and the frequency of interference |
| Separate analog cables from power and motor cables | Reduces coupling; cross at right angles where crossing is unavoidable |
| Keep analog cables away from VFD output cables | VFD output has fast edges that couple strongly |
| Use signal isolators or isolated modules | Breaks ground loops and protects against fault voltages |
| Choose current signaling for long or noisy runs | Better noise immunity |
| Apply filtering in the module and in the program | Reduces high-frequency noise; adds lag |
| Provide a clean, stable loop power supply | Supply noise can appear on the signal |

A **ground loop** occurs when the signal circuit is grounded at two points with different potentials, causing a circulating current that adds error voltage.

**Key Points**

- Shield termination practice varies by standard and application (for example, one-end versus both-ends grounding). [Unverified] Follow the module manufacturer's and the site's installation guidelines.
- Do not use the shield as a signal or power conductor.
- Terminate shields properly and keep unshielded lengths at the terminals short.

### Analog Outputs

An analog output module produces a voltage or current in response to a numeric value from the program, controlling devices such as valve positioners, variable frequency drives, and proportional valves.

| Output type | Range | Notes |
| --- | --- | --- |
| Voltage | 0 to 10 V, -10 to +10 V | Drive speed references, servo commands |
| Current | 4 to 20 mA, 0 to 20 mA | Valve positioners and long distances |

**Key Points**

- A **current output** drives current into a load whose resistance must stay below the module's maximum load resistance (compliance limit). Exceeding it prevents the module from reaching full-scale current.
- A **voltage output** has a minimum load resistance (maximum current capability); a load that draws too much current pulls the voltage down.
- Define the output's behavior on a fault or when the PLC stops (hold last value, go to zero, or go to a configured substitute value). Many modules allow this to be configured. [Unverified] Options vary by module.
- The relationship from engineering value to output uses the same linear equation in reverse, and the value must be clamped to the valid range before writing.

**Example**



```
(* 0-100 % valve command to 0-27648 counts *)
IF cmd_pct < 0.0 THEN cmd_pct := 0.0; END_IF;
IF cmd_pct > 100.0 THEN cmd_pct := 100.0; END_IF;
ao_raw := REAL_TO_INT(cmd_pct / 100.0 * 27648.0);
```

### HART and Digital Signals Over the Loop

The **HART** (Highway Addressable Remote Transducer) protocol superimposes a digital signal on the 4 to 20 mA analog signal using frequency-shift keying. The analog value continues to carry the primary variable, while the digital channel carries diagnostics, configuration, and additional variables. [Unverified] Some modules pass through HART data; others only measure the analog current, and a HART-compatible module or external interface is needed to read the digital data.

**Key Points**

- The HART signal averages to zero, so it does not disturb the analog measurement.
- A minimum loop resistance (commonly around 230 to 250 ohm) is generally required for reliable HART communication. [Unverified] Confirm the requirement in the device documentation.

### Configuring Analog Modules

Typical configuration parameters include:

| Parameter | Options and purpose |
| --- | --- |
| Signal type | Voltage or current; unipolar or bipolar |
| Range | 0 to 10 V, 4 to 20 mA, and so on |
| Filter / update time | Balance between speed and noise rejection |
| Data format | Raw integer, scaled engineering units, or percentage |
| Wire-break and range diagnostics | Enable or disable, with limits |
| Channel enable | Disabled channels can shorten scan/update time |
| Fault output behavior (outputs) | Hold, zero, or substitute value |
| Hardware settings | Jumpers or DIP switches on some modules for voltage/current selection |

**Key Points**

- A mismatch between the software configuration and the physical wiring or switch setting is a common cause of wrong readings.
- Some modules select voltage or current by terminal choice, others by configuration only, and others by hardware switch. Confirm the method for the module in use.
- Unused inputs should be configured off or terminated as recommended, to avoid floating readings and false diagnostics.

### Commissioning and Calibration

1. **Verify wiring** against the terminal diagram, including polarity, active or passive type, and shield termination.
2. **Confirm module configuration** for signal type and range.
3. **Simulate the signal** with a loop calibrator or a signal source to inject known values (for example, 4, 8, 12, 16, and 20 mA) and check the PLC reading at each point.
4. **Check the linearity and endpoints** and compare the scaled value with the expected engineering value.
5. **Test fault conditions**, such as disconnecting the wire, and confirm the diagnostic and program response.
6. **Calibrate the field device** at zero and span against a reference standard where required.
7. **Record the results** in a calibration or commissioning record.

**Example (Check Points)**

| Injected current | Expected EU (0 to 10 bar) |
| --- | --- |
| 4 mA | 0.0 bar |
| 8 mA | 2.5 bar |
| 12 mA | 5.0 bar |
| 16 mA | 7.5 bar |
| 20 mA | 10.0 bar |

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Reading stuck near zero (current input) | Open loop, no loop power, or active/passive mismatch | Check wiring, supply, and input type |
| Reading stuck at maximum | Short circuit, wrong range, or transmitter fault | Verify range setting and wiring; check transmitter |
| Reading unstable or noisy | Poor shielding, ground loop, or noisy supply | Improve shielding and grounding; separate cables; enable filtering |
| Reading off by fixed offset | Wrong scaling, sense resistor error, or zero calibration | Recheck range and counts; calibrate |
| Reading off by a proportional amount | Span error or wrong module range | Verify span and configuration |
| Voltage input reads wrong value | Cable drop, low input impedance, or reference issue | Check wiring and input impedance; use a differential connection |
| Value jumps when other equipment starts | Electrical interference from drives or contactors | Reroute cables, add filtering, use isolation |
| Loop will not reach 20 mA | Loop resistance too high or supply voltage too low | Recalculate loop compliance; reduce series resistance or raise supply |
| Module reports range fault | Signal outside configured range or wire break | Check the signal and the diagnostic settings |
| Wrong values after a module replacement | Configuration or switch position not reproduced | Restore configuration and hardware settings |
| Two channels interact | Non-isolated channels with different grounds | Use isolators or isolated modules |
| Floating reading on unused channel | Unconnected input | Disable the channel or terminate per manual |

### Best Practices

- Prefer 4 to 20 mA current loops for field instruments and long or noisy runs, and use voltage signals for short, in-cabinet connections.
- Use live-zero signals (4 to 20 mA or 1 to 5 V) where detection of open-circuit faults matters.
- Verify loop compliance: the supply voltage must cover the transmitter's minimum voltage plus the drop across all series resistance at maximum current.
- Confirm active or passive wiring for both the transmitter and the input module before connecting.
- Use shielded twisted-pair cable, separate analog cables from power and drive wiring, and follow the module manufacturer's shield grounding guidance.
- Choose isolated or differential inputs where ground potential differences or noise are expected.
- Match the module configuration (signal type, range, filter, diagnostics) to the physical device and document it.
- Enable wire-break and range diagnostics, and program a defined response to a bad signal.
- Scale in floating point or with careful integer math, and clamp outputs to valid ranges.
- Calibrate and test with a loop calibrator at several points, including fault conditions, and keep a record.
- Never rely on an analog process signal alone for safety functions; use certified safety devices and hardwired circuits as required by the risk assessment.

**Conclusion**

Analog signals connect the PLC to continuously varying process quantities, and voltage and current loops are the two standard means of transmitting them. Voltage signals are simple and suited to short, in-cabinet connections, while 4 to 20 mA current loops offer superior noise immunity, tolerance of long cable runs, loop powering of two-wire transmitters, and a live zero for fault detection. Reliable analog measurement depends on correct wiring topology (2-, 3-, or 4-wire, active or passive), adequate loop compliance, appropriate input type and isolation, sound shielding and grounding, correct module configuration, sufficient resolution and filtering, and diagnostic handling in the program. Because module specifications, terminal layouts, count ranges, and configuration methods differ across vendors, engineers should confirm platform-specific details in the documentation and verify each loop by injection testing during commissioning.

**Related Topics**

- Analog input and output module configuration and resolution
- Scaling and engineering unit conversion instructions
- Signal filtering and noise reduction techniques
- Sensors and transmitters: pressure, temperature, level, and flow
- RTD and thermocouple input modules
- HART and smart transmitter communications
- Grounding, shielding, and electromagnetic compatibility (EMC)
- Signal isolators, barriers, and intrinsically safe loops
- PID control and analog output behavior
- Calibration procedures and loop checking