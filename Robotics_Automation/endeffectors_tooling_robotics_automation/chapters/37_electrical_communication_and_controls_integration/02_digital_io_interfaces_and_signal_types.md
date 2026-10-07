## Digital I/O Interfaces and Signal Types


### Overview

**Digital I/O** (input/output) is the most common way a robot controller exchanges simple on/off information with an end-effector and with the rest of a cell. A **digital signal** carries one of two states, conventionally called logic 0 (low, off, false) and logic 1 (high, on, true), represented by voltage or current levels within defined bands. On a tool, digital I/O typically carries commands such as "close gripper", "open gripper", "vacuum on", and "blow-off", and feedback such as "part present", "jaw open", "jaw closed", "tool locked", and "fault".

A digital interface is defined by more than voltage. It includes the **signal type** (a discrete level, a pulse, a pulse train, a differential pair), the **electrical topology** (sourcing or sinking, single-ended or differential, isolated or non-isolated), the **logic polarity** (normally open or normally closed, active high or active low), the **timing** (response time, debounce, scan period), and the **fault behavior** (what the state means when a wire breaks or power is lost).

**Key Points**

- A digital signal is only meaningful relative to an agreed electrical convention. Sourcing versus sinking mismatches are among the most common integration errors.
- Standard digital I/O carries **process information**. It is not safety-rated unless the components, wiring, diagnostics, and logic are designed and verified for a required Performance Level (PL) or Safety Integrity Level (SIL).
- A wire-break or power-loss condition should map to a **safe or detectable state**. Choose signal polarity and contact type deliberately, so that a fault does not look like a valid "OK" signal.
- Timing matters. Scan time, filter time, driver delay, and actuator response add up and bound how fast the tool reacts.
- Limits, voltage bands, and terminology vary by standard edition, controller model, and device. Verify against current standards and manufacturer datasheets before relying on any figure in this reference.

---

### Normative and Reference Context

| Document | Relevance |
| --- | --- |
| IEC 61131-2 | Programmable controller equipment requirements, including input and output types, voltage and current ranges, and 24 V DC digital I/O characteristics [verify current edition] |
| IEC 60947-5-2 | Proximity switches, including DC output types and polarity conventions [verify edition] |
| IEC 60947-5-1 | Control circuit devices, including contact ratings and utilization categories |
| IEC 60204-1 | Electrical equipment of machines, including control circuit voltages and wiring conventions |
| IEC 61000-6-2 / IEC 61000-6-4 | EMC immunity and emission for industrial environments [verify edition] |
| IEC 60529 | Ingress protection of connectors and enclosures |
| IEC 61076-2-101 | M12 circular connectors [Unverified: confirm the connector family and pin assignments for the device in use] |
| ISO 13849-1 / IEC 62061 | Functional safety, relevant when a digital signal forms part of a safety function |
| ISO 10218-1 / ISO 10218-2 | Robot and robot-system safety, including interaction with tool signals [Unverified: confirm current edition] |

*These documents describe methods and ranges. The robot manual and the tool datasheet are the authority on voltage levels, current limits, and pin assignments for a specific product.*

---

### Signal Types

| Signal type | Description | Typical tool use |
| --- | --- | --- |
| Discrete level (static) | A steady high or low state | Open/close command, part-present, lock-engaged |
| Pulse or edge-triggered | A short transition that triggers an action | A trigger pulse for a camera or a counter increment |
| Pulse train (frequency) | A sequence of pulses encoding a rate or a count | Encoder output, step-and-direction commands, speed feedback |
| Pulse-width modulated (PWM) | A pulse train with variable duty cycle, carrying an analog-like value | Motor drive, valve proportional control, dimming of a light |
| Quadrature (A/B) | Two pulse trains 90° out of phase for position and direction | Incremental encoders on gripper jaws or rotary tools |
| Differential digital (for example RS-422 style) | A signal as the voltage difference between two lines | Encoders and fast links in noisy environments |
| Encoded parallel | Multiple digital lines forming a binary code | Tool ID, program selection, recipe number |
| Serial digital | Bits sent over time on a shared line pair | Not simple I/O, but often carried on the same connector (see related topics) |

Most tool signals are **discrete levels**. Pulse, PWM, and quadrature signals need inputs and outputs designed for the frequency involved, and they are not suitable for slow, filtered standard I/O channels.

---

### Voltage Standards and Logic Levels

#### 24 V DC Industrial Logic

The dominant tool-level standard is 24 V DC. IEC 61131-2 defines input types with defined "on" and "off" threshold ranges. A commonly cited pattern for a type 1 DC input is approximately:

| Region | Approximate input voltage (24 V DC nominal) |
| --- | --- |
| Guaranteed off | about −3 V to +5 V |
| Undefined (transition) | about 5 V to 15 V |
| Guaranteed on | about 15 V to 30 V |

[Unverified: the exact thresholds depend on the input type and the standard edition. Confirm in the controller's datasheet.]

The undefined band is not a safe operating region. A signal that sits between the thresholds, caused by a voltage drop, a high-resistance contact, or a weak driver, can read as either state, or can chatter.

#### Other Logic Families

| Level | Typical context | Notes |
| --- | --- | --- |
| 24 V DC | Industrial controllers, sensors, tools | Noise margin is large, and wire runs of meters are routine |
| 12 V or 5 V | Some tool electronics and legacy devices | Smaller noise margin |
| 3.3 V or 5 V CMOS/TTL | On-board microcontroller logic | Not intended for long cables or noisy environments without conditioning |
| RS-422/RS-485 differential levels | Encoders and serial links | Differential receivers reject common-mode noise |
| Open collector / open drain | Shared lines, level translation | Needs a pull-up resistor to define the high state |

Connecting a 24 V output directly to a 3.3 V or 5 V input can destroy it. Level shifting or an optocoupler is needed between families.

#### Logic Polarity

| Convention | Meaning |
| --- | --- |
| Active high | The function is asserted when the line is high |
| Active low | The function is asserted when the line is low |
| Normally open (NO) contact | The circuit is open when the sensor is not actuated |
| Normally closed (NC) contact | The circuit is closed when the sensor is not actuated |

Polarity should be chosen so that a **broken wire or lost supply reads as the safe or alarming state**. A part-present sensor that goes high when a part is present gives a false "no part" on wire break, which may be safe. A "gripper closed and holding" signal that goes high when holding gives a false "not holding" on wire break, which may also be the more conservative reading. The correct choice depends on which false reading is more dangerous in the application, and it should come from the risk assessment.

---

### Electrical Topologies: Sourcing and Sinking

The terms **sourcing** and **sinking** describe the direction of conventional current relative to the device that switches it.

| Term | Behavior |
| --- | --- |
| Sourcing output | Switches the **positive** supply to the load. Current flows out of the output into the load, and the load returns to 0 V |
| Sinking output | Switches the **0 V (ground)** side of the load. Current flows from the positive supply through the load and into the output |
| Sourcing input | Supplies current to an external device. The input provides the positive rail, and the device pulls the line toward 0 V to activate |
| Sinking input | Draws current from an external device. The device drives the line to the positive rail to activate |

In sensor terminology, a **PNP** output sources (switches positive), and an **NPN** output sinks (switches 0 V). A PNP sensor connects to a **sinking** input, and an NPN sensor connects to a **sourcing** input. Many controllers use sinking (positive-logic) inputs, which pair with PNP sensors, but both conventions exist across regions and products [Unverified: confirm the input type of the specific controller, since some offer configurable or bidirectional inputs].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="12">
<title>PNP and NPN Sensor Wiring (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold">PNP and NPN Sensor Wiring (svg_diagram)</text>

<text x="170" y="52" text-anchor="middle" font-weight="bold">PNP (sourcing output)</text>
<rect x="30" y="70" width="110" height="60" fill="#9bc" stroke="#333" />
<text x="85" y="95" text-anchor="middle">PNP sensor</text>
<text x="85" y="113" text-anchor="middle">switches +24 V</text>
<rect x="230" y="70" width="110" height="60" fill="#ddd" stroke="#333" />
<text x="285" y="95" text-anchor="middle">Sinking input</text>
<text x="285" y="113" text-anchor="middle">referenced to 0 V</text>
<line x1="140" y1="90" x2="230" y2="90" stroke="#d00" stroke-width="2" />
<text x="185" y="82" text-anchor="middle" fill="#d00">signal (+24 V when on)</text>
<line x1="140" y1="120" x2="230" y2="120" stroke="#333" stroke-width="2" />
<text x="185" y="136" text-anchor="middle">0 V common</text>

<text x="520" y="52" text-anchor="middle" font-weight="bold">NPN (sinking output)</text>
<rect x="380" y="70" width="110" height="60" fill="#9bc" stroke="#333" />
<text x="435" y="95" text-anchor="middle">NPN sensor</text>
<text x="435" y="113" text-anchor="middle">switches 0 V</text>
<rect x="580" y="70" width="110" height="60" fill="#ddd" stroke="#333" />
<text x="635" y="95" text-anchor="middle">Sourcing input</text>
<text x="635" y="113" text-anchor="middle">referenced to +24 V</text>
<line x1="490" y1="90" x2="580" y2="90" stroke="#1a5fb4" stroke-width="2" />
<text x="535" y="82" text-anchor="middle" fill="#1a5fb4">signal (0 V when on)</text>
<line x1="490" y1="120" x2="580" y2="120" stroke="#d00" stroke-width="2" />
<text x="535" y="136" text-anchor="middle">+24 V common</text>

<text x="350" y="190" text-anchor="middle">PNP pairs with a sinking input. NPN pairs with a sourcing input.</text>
<text x="350" y="212" text-anchor="middle">Mixing the pair types produces no valid signal and may stress the output.</text>
<text x="350" y="250" text-anchor="middle" fill="#080">Check the controller datasheet for the actual input type before choosing a sensor.</text>
</svg>

#### Output Types

| Output type | Behavior | Strengths | Limitations |
| --- | --- | --- | --- |
| Transistor, sourcing (PNP) | Switches +24 V to the load | Fast, no contact wear, common in modern controllers | Limited current (often a fraction of an amp per channel), needs a flyback clamp for inductive loads |
| Transistor, sinking (NPN) | Switches the 0 V side | Fast, no contact wear | Same limits, and the load stays at +24 V when off, which matters for ground-fault detection |
| Relay (electromechanical) | A dry contact, isolated from the controller | Switches higher currents and mixed voltages, galvanically isolated | Slower, contact wear, bounce, and limited cycle life |
| Solid-state relay | Semiconductor switch with isolation | Fast, no mechanical wear | On-state voltage drop, leakage current when off |
| Push-pull | Actively drives both high and low | Fast edges, no pull-up needed | Cannot share a line with other drivers |
| Open collector / open drain | Drives low only, high through a pull-up | Allows wired-OR sharing and level translation | Slower rising edge, depends on pull-up value |

**Leakage current**

Solid-state outputs and some proximity sensors pass a small current when "off". A high-impedance input will read this as an off state, but a low-impedance load (an indicator lamp or a small relay coil) can be held partly on. If a load seems to glow or stay engaged when it should be off, check the leakage and add a bleed resistor sized to keep the voltage below the off threshold.

---

### Digital Inputs

#### Input Circuit

A typical 24 V DC input is a series resistor, a current limiter, and an optocoupler, with a filter before the logic. The input draws a few milliamps, and the circuit isolates the field wiring from the controller logic.

| Property | Meaning |
| --- | --- |
| Input current | The current the input draws when on, which loads the sensor and the cable |
| On and off thresholds | Voltage levels that define the transition |
| Input filter time | A delay (often settable from microseconds to milliseconds) that rejects noise and bounce, and also slows the response |
| Isolation | Galvanic separation between the field side and the controller logic |
| Common (grouping) | How channels share a reference. Some controllers group inputs on a common terminal |

#### Sensor Types Feeding Digital Inputs

| Sensor | Output | Notes |
| --- | --- | --- |
| Inductive proximity switch | PNP or NPN, NO or NC | Detects metal. Used for jaw position, changer lock, part presence |
| Capacitive proximity switch | PNP or NPN | Detects non-metals and liquids, and is sensitive to humidity and contamination |
| Magnetic reed or Hall-effect sensor | Contact or transistor | Common on pneumatic cylinder bodies and gripper jaws |
| Photoelectric sensor (through-beam, retro-reflective, diffuse) | PNP or NPN | Part presence. Sensitive to dust and ambient light |
| Mechanical limit switch | Dry contact | Robust, but wears and bounces |
| Pressure switch | Dry contact or transistor | Vacuum or air-pressure thresholds |
| Push button or key switch | Dry contact | Operator input |

#### Two-Wire and Three-Wire Sensors

A **three-wire** sensor has separate supply (+), supply (0 V), and signal lines. A **two-wire** sensor is wired in series with the load and draws a small residual current when off, and it drops some voltage when on. Two-wire sensors need a compatible input, and they are more affected by leakage and minimum load current.

---

### Digital Outputs

#### Driving Loads

| Load | Considerations |
| --- | --- |
| Solenoid valve coil | Inductive. Needs a clamp across the coil. Check the inrush and holding current against the output's rating |
| Relay coil | Inductive. Needs a clamp |
| Indicator LED | Low current. Check leakage |
| Small DC motor or brake | High start-up current. Needs an output rated for the current or an external driver |
| Another controller input | Very low current. Check logic compatibility |

Output ratings include the **per-channel current**, the **total per group or module current**, and the **inductive load capability**. The sum of simultaneously active channels can exceed the group limit even when each channel is within its own rating.

**Example**

```python
# Illustrative check of per-channel and group current for a digital output module.
# Values are for explanation only. Use datasheet figures in real designs.

channel_limit_A = 0.5     # A per channel
group_limit_A = 2.0       # A total for a group of 8 channels

# (name, steady A, inrush A)
loads = [
    ("Gripper close valve",  0.12, 0.30),
    ("Gripper open valve",   0.12, 0.30),
    ("Vacuum generator",     0.20, 0.45),
    ("Blow-off valve",       0.12, 0.30),
    ("Status lamp",          0.04, 0.04),
]

group_steady = sum(s for _, s, _ in loads)
group_worst = sum(i for _, _, i in loads)

for name, steady, inrush in loads:
    print(f"{name}: inrush within channel limit = {inrush <= channel_limit_A}")

print(f"Group steady current = {group_steady:.2f} A")
print(f"Group worst-case (all inrush at once) = {group_worst:.2f} A")
print(f"Steady within group limit: {group_steady <= group_limit_A}")
print(f"Worst-case within group limit: {group_worst <= group_limit_A}")
```

**Output**



```
Gripper close valve: inrush within channel limit = True
Gripper open valve: inrush within channel limit = True
Vacuum generator: inrush within channel limit = True
Blow-off valve: inrush within channel limit = True
Status lamp: inrush within channel limit = True
Group steady current = 0.60 A
Group worst-case (all inrush at once) = 1.39 A
Steady within group limit: True
Worst-case within group limit: True
```

Each channel and the group pass in this example, with margin. In practice, valves rarely energize together, but the check shows how to confirm the module is not overloaded when several switch in the same scan.

**Conclusion**: Check both per-channel and group ratings, and include inrush for the worst case in which loads switch together.

#### Inductive Kickback

When current through a coil is interrupted, the stored energy

$$E = \tfrac{1}{2} L I^2$$

produces a voltage spike that can damage the output and couple noise into nearby wiring. Use a flyback diode, a diode with a Zener or TVS, an RC snubber, or an output with built-in clamping. A plain flyback diode slows the release of the coil, so a valve takes longer to drop out, and the effect on timing should be measured [Inference: the delay depends on the coil and the clamp type].

---

### Signal Timing

A digital signal's usefulness depends on how quickly it reaches its destination and how reliably it is read.

| Delay element | Typical source |
| --- | --- |
| Sensor response time | Internal switching and detection frequency of the sensor |
| Input filter | Debounce and noise filter in the input circuit |
| Controller scan or cycle time | The period at which inputs are read and outputs are written |
| Program execution | Time to evaluate logic and set outputs |
| Output driver delay | Switching time of a transistor or relay |
| Actuator response | Valve opening, air fill time, motor acceleration, mechanical travel |

The total response time from a stimulus to the physical effect is the sum of these elements:

$$t_{response} = t_{sensor} + t_{filter} + t_{scan} + t_{logic} + t_{driver} + t_{actuator}$$

**Example**

```python
# Illustrative response-time budget, in milliseconds.
t_sensor   = 0.5    # inductive sensor response
t_filter   = 3.0    # input filter setting
t_scan     = 8.0    # worst-case controller cycle contribution
t_logic    = 2.0    # program execution
t_driver   = 0.1    # transistor output
t_actuator = 25.0   # pneumatic valve and cylinder start of motion

t_total = t_sensor + t_filter + t_scan + t_logic + t_driver + t_actuator
print(f"Total response time = {t_total:.1f} ms")

v = 0.25  # m/s, approach speed of the tool
travel_mm = v * (t_total / 1000.0) * 1000.0
print(f"Travel during the response time at {v} m/s = {travel_mm:.1f} mm")
```

**Output**



```
Total response time = 38.6 ms
Travel during the response time at 0.25 m/s = 9.7 mm
```

During the response time the robot keeps moving, so the tool travels about 10 mm at that speed before the effect appears. For functions that depend on fast reaction, this distance must be included in the design, and the worst-case scan time must be used and not the average. The time contributed by a standard I/O path is not guaranteed in a way that supports a safety function unless the components and their timing are specified for that purpose.

#### Debounce and Filtering

Mechanical contacts bounce for a short time when they change state, and noise can create brief false transitions. A filter ignores changes shorter than a set time. Longer filter times give better noise rejection and add delay. Choose the shortest filter that gives reliable operation, and verify it with the real wiring.

#### Pulse Width and Missed Events

An input only sees a pulse if the pulse is longer than both the filter time and the controller's sampling period. A pulse of 1 ms read by a controller that samples every 8 ms may be missed. For short events, use a high-speed input, a hardware counter, or a latching function.

---

### Handshaking and Interlocking Patterns

Simple digital signals can implement reliable command and feedback sequences if designed carefully.

#### Command with Feedback

A command output and a confirming input form a closed loop. The program issues "close", then waits for "closed confirmed" within a timeout, and treats a missing confirmation as a fault.

```mermaid
sequenceDiagram
    participant R as Robot controller
    participant T as Tool
    R->>T: Output: CLOSE = 1
    Note over T: Valve energizes, jaws move
    T-->>R: Input: CLOSED = 1
    R->>R: Start move (grip confirmed)
    alt No confirmation before timeout
        R->>R: Raise fault, hold motion, do not retry blindly
    end
    R->>T: Output: CLOSE = 0, OPEN = 1
    T-->>R: Input: OPEN = 1
```

#### Dual-Signal State Encoding

Using two inputs to describe the jaw state avoids ambiguity.

| Open sensor | Closed sensor | Interpretation |
| --- | --- | --- |
| 1 | 0 | Fully open |
| 0 | 1 | Closed (on part or fully closed) |
| 0 | 0 | In transit, or sensor fault, or part dimension out of range |
| 1 | 1 | Impossible. Indicates a sensor or wiring fault |

The impossible state is a diagnostic: it detects wiring errors and failed sensors that a single sensor cannot reveal. The in-transit state should be bounded by a timeout.

#### Mutually Exclusive Commands

If a tool has separate OPEN and CLOSE outputs (a double-solenoid valve), both asserted at once is an invalid command. Program the logic so that only one can be active, and define what the tool does if both are asserted by a fault (some valves hold the last position, others go to a default).

#### Single Versus Double Solenoid

| Valve type | Behavior on loss of electrical signal | Implication |
| --- | --- | --- |
| Single solenoid, spring return | Returns to a default position | Predictable fail state, defined by the spring |
| Double solenoid (bistable) | Holds the last position | Retains the grip on power loss, and retains the clamping force on anything trapped |

The choice determines what the gripper does when the signal or the power is lost, and it should follow the analysis of dropped-part versus trapped-person hazards.

---

### Fault Behavior and Diagnostics

| Fault | Effect on a standard digital signal | Detection approach |
| --- | --- | --- |
| Wire break on a signal line | Input floats or reads off | Use a normally closed arrangement, or a dual-sensor encoding, or a line-monitored input |
| Short to 24 V | Input reads on | Dual-signal checks, output current monitoring |
| Short to 0 V | Input reads off | Same as above |
| Cross-connection between two signals | Wrong signal state | Dual-channel comparison, unique signal timing patterns |
| Loss of sensor supply | All sensor inputs read off | Monitor the sensor supply voltage, or include a signal that is always on when healthy |
| Stuck output (welded relay or shorted transistor) | Load stays on | Output read-back, feedback sensor |
| Contact bounce or noise | Spurious transitions | Filtering, shielding, separation of wiring |
| Ground offset between devices | Shifted thresholds | Common reference, isolated inputs |

**Wire-break detection**

A normally closed arrangement, or a pair of complementary signals, turns a wire break into a state change instead of a silent failure. With a plain normally open signal, a broken wire looks identical to "not active", and a fault can go undetected for a long time.

**Open-circuit detection with a resistor network**

An end-of-line resistor in a dry-contact circuit lets a monitoring input distinguish three states: contact closed (low resistance), contact open (the resistor value), and wire break or short (out-of-range values). This is a common technique, and the monitoring device must be designed for it.

#### Standard I/O Versus Safety-Rated I/O

| Aspect | Standard digital I/O | Safety-rated I/O |
| --- | --- | --- |
| Channels | Single | Typically dual-channel with comparison |
| Diagnostics | Limited | Cross-fault detection, test pulses, discrepancy time monitoring |
| Certification | Not applicable | Certified to a PL or SIL, with stated conditions |
| Use | Process control, status | Emergency stop, safe stop, enabling, guard interlocks, certified tool safety functions |

A standard digital output switching a standard valve is not a safety function. If a hazard analysis relies on a tool signal to prevent injury, the complete chain (sensor, input, logic, output, wiring) must be designed and verified for the required integrity, and it is set by the risk assessment [Unverified: the required PL or SIL depends on the application and the applicable standard].

---

### Noise, Grounding, and Wiring Practices

| Practice | Reason |
| --- | --- |
| Separate signal wiring from motor and valve power conductors | Reduces coupling of switching noise |
| Use shielded cable where runs are long or noisy, with a defined shield termination | Diverts interference |
| Keep supply and return conductors together | Reduces loop area |
| Use isolated inputs or optocouplers where grounds may differ | Avoids ground-loop currents |
| Suppress inductive loads at the coil | Limits spikes at the source |
| Use pull-up or pull-down resistors on open-collector or floating lines | Defines the state when no device drives the line |
| Match cable flex and torsion rating to the arm's motion | Prevents conductor fatigue |
| Label every conductor and keep a signal list | Enables maintenance and fault finding |
| Protect the signal supply with a fuse or current limiter | A short on a sensor supply should not disable the whole tool |

The leads of a switched inductive load, long parallel runs next to PWM motor cables, and shared returns are frequent sources of false signals. If a signal shows spurious transitions that correlate with a motor or valve switching, measure the line with an oscilloscope before adding filters, so the fix addresses the real cause.

---

### Signal Mapping and Documentation

A signal list is the definitive record of what each wire means.

| Field | Content |
| --- | --- |
| Signal name | A clear name, for example `GRIP_CLOSE_CMD` |
| Direction | Controller to tool (output) or tool to controller (input) |
| Type | Discrete level, pulse, PWM, quadrature |
| Voltage and topology | 24 V DC, sourcing or sinking, PNP or NPN |
| Polarity | Active high or low, NO or NC |
| Connector pin and wire color | Terminal and conductor identification |
| Controller address | I/O channel number |
| Normal and fault state | What the signal reads at rest, on wire break, and on power loss |
| Timing | Expected response and filter time |
| Notes | Dependencies, interlocks, safety relevance |

**Example**

| Name | Dir | Type | Level | Polarity | Pin | Address | Idle / fault state |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `GRIP_CLOSE_CMD` | Out | Level | 24 V PNP | Active high | 2 | DO3 | 0 at rest, valve returns to default |
| `GRIP_OPEN_FB` | In | Level | 24 V PNP | NO | 4 | DI5 | 0 if wire broken, read with `GRIP_CLOSED_FB` |
| `GRIP_CLOSED_FB` | In | Level | 24 V PNP | NO | 5 | DI6 | 0 if wire broken, 0/0 means in transit or fault |
| `PART_PRESENT` | In | Level | 24 V PNP | NO | 6 | DI7 | 0 on wire break reads as no part |
| `TOOL_LOCKED` | In | Level | 24 V PNP | NC | 7 | DI8 | 0 on wire break reads as unlocked |

The idle and fault column is the part that engineers often skip, and it is the part that matters when something fails.

---

### Design Workflow

```mermaid
flowchart TD
    A[List tool functions: commands and feedback] --> B[Classify each signal: type, direction, speed]
    B --> C[Choose electrical convention: voltage, sourcing or sinking, isolation]
    C --> D[Select sensors and outputs: ratings, leakage, inrush, clamps]
    D --> E[Define polarity and fail state for wire break and power loss]
    E --> F[Budget timing: sensor, filter, scan, driver, actuator]
    F --> G[Plan wiring: shielding, separation, grounding, strain relief]
    G --> H{Any signal part of a safety function?}
    H -- Yes --> I[Use safety-rated components and architecture<br/>verify PL or SIL for full chain]
    H -- No --> J[Standard I/O with diagnostics]
    I --> K[Document signal list]
    J --> K
    K --> L[Validate on the real tool: levels, timing, faults]
    L --> M[Define re-assessment triggers]
```

1. **List functions**: commands to the tool and feedback from it.
2. **Classify signals**: static level, pulse, pulse train, PWM, or differential.
3. **Choose the electrical convention**: voltage, sourcing or sinking, and isolation, consistent across the controller, the tool, and the sensors.
4. **Select devices**: sensors and outputs with ratings that cover the load, leakage, inrush, and clamp needs.
5. **Define polarity and fail state**: decide what each signal reads on wire break and on power loss, and tie it to the hazard analysis.
6. **Build the timing budget**: use worst-case values and include travel during the response time.
7. **Plan wiring**: shield, separate, ground, and strain-relieve.
8. **Assess safety relevance**: identify any signal that forms part of a safety function and treat it separately.
9. **Document the signal list**.
10. **Validate**: measure voltage levels, timing, and fault behavior on the real tool.
11. **Define re-assessment triggers**.

---

### Worked Example: Signal Design for a Pneumatic Gripper with Part Detection

**Scenario**: A pneumatic parallel gripper uses a single-solenoid, spring-return valve (closes when energized, opens on loss of signal), two magnetic sensors on the jaws (open and closed positions), and a photoelectric sensor that detects a part in the pick position. The controller has 24 V DC sinking inputs and sourcing transistor outputs. The risk assessment requires the gripper to release the part on loss of electrical signal, with the part supported by a nest, and it requires that a wire break on feedback signals not be mistaken for a healthy state.

**Step 1: Signal list**

| Signal | Direction | Device | Type |
| --- | --- | --- | --- |
| `GRIP_CLOSE_CMD` | Output | Valve coil | PNP sourcing output |
| `JAW_OPEN_FB` | Input | Magnetic sensor | PNP, NO |
| `JAW_CLOSED_FB` | Input | Magnetic sensor | PNP, NO |
| `PART_PRESENT` | Input | Photoelectric sensor | PNP, light-on |
| `SENSOR_SUPPLY_OK` | Input | Monitoring contact on the sensor supply | PNP |

**Step 2: Compatibility**

PNP sensors with a sinking input are a valid pairing. The valve coil is inductive, so a flyback clamp is fitted at the coil, and the release time is measured.

**Step 3: Fail states**

- On loss of the output signal, the spring returns the valve, and the jaws open. This matches the risk assessment.
- A wire break on either jaw sensor makes that input read 0. The state table treats `0/0` as "in transit or fault" and starts a timeout, so a broken wire is detected within the timeout instead of being accepted as a healthy state.
- `SENSOR_SUPPLY_OK` goes to 0 if the sensor supply fails, which explains simultaneous `0` readings on all sensors.

**Step 4: Handshake logic**

1. Check that `PART_PRESENT = 1` and `JAW_OPEN_FB = 1`.
2. Set `GRIP_CLOSE_CMD = 1`.
3. Wait for `JAW_CLOSED_FB = 1` and `JAW_OPEN_FB = 0` within a defined timeout.
4. If the timeout expires, stop motion, raise a fault, and do not retry without a deliberate reset.
5. Start the move only after a confirmed grip.
6. At the place position, set `GRIP_CLOSE_CMD = 0`, and confirm `JAW_OPEN_FB = 1` before retreating.
7. Treat `JAW_OPEN_FB = 1` and `JAW_CLOSED_FB = 1` together as a wiring or sensor fault.

**Step 5: Timing**

The response-time budget includes sensor response, an input filter of a few milliseconds, controller scan, valve switching, and cylinder travel. The worst-case figures are measured on the real gripper, and the travel during the response is included in the clearance check.

**Step 6: Validation**

- Measure the voltage at the controller input in the on and off states, and confirm that on-state voltage clears the on threshold with margin.
- Disconnect each signal in turn and confirm the controller detects it through the state table or the timeout.
- Remove the output signal and confirm the jaws open, with a surrogate part in the nest.
- Check the valve release time with the clamp fitted.
- Measure signal noise at the inputs while the arm moves and the valve switches.

**Conclusion**: The signal set is simple, but the design is deliberate: polarity, dual-sensor encoding, timeouts, and a spring-return valve define what each fault looks like. The standard I/O supports process control and diagnostics. If a hazard depends on the grip state, the safety function needs components and wiring rated for it.

---

### Common Mistakes

1. **Mismatching PNP/NPN with sinking/sourcing inputs**: the sensor never produces a valid signal.
2. **Ignoring the undefined voltage band**: a drooping supply or a leaky output yields chattering inputs.
3. **No fail-state analysis**: a wire break reads as "off" and goes unnoticed.
4. **Single sensor for a critical state**: no way to distinguish a fault from a valid state.
5. **Overloading a module group**: per-channel limits pass while the group total fails.
6. **Missing clamp on inductive loads**: voltage spikes damage outputs and disturb neighbors.
7. **Using a slow filtered input for a fast pulse**: events are missed.
8. **Underestimating response time**: scan time, filter, and actuator delay add up.
9. **Leakage current ignored**: loads stay partly on, and inputs read wrongly.
10. **Treating standard I/O as safety-rated**: a certified function needs a verified chain.
11. **Undocumented signals**: wiring errors and maintenance mistakes follow.
12. **Retrying blindly after a missing confirmation**: the cause may be a hazardous condition.
13. **Mixing logic families without level conversion**: low-voltage inputs are damaged by 24 V.
14. **Assuming a bistable valve fails open**: it holds the last state.

---

### Design Checklist

**Electrical convention**

- [ ] Voltage level defined for every signal, with no unprotected mixing of logic families
- [ ] Sourcing and sinking topology consistent between controller, sensors, and outputs
- [ ] Input thresholds and on-state voltage margins checked at minimum supply
- [ ] Isolation requirements identified

**Signals and devices**

- [ ] Signal types classified (level, pulse, PWM, quadrature, differential)
- [ ] Output channel and group ratings checked, including inrush
- [ ] Inductive loads clamped, and release time measured where it matters
- [ ] Leakage current checked on low-impedance loads
- [ ] Fast signals routed to inputs and outputs designed for the frequency

**Fault behavior**

- [ ] Polarity chosen so that wire break and power loss map to a safe or detectable state
- [ ] Dual-sensor or complementary encoding used for critical states
- [ ] Timeouts on commanded transitions, with a defined fault response
- [ ] Valve type chosen for the required fail state

**Timing**

- [ ] Worst-case response time computed from sensor, filter, scan, logic, driver, and actuator
- [ ] Travel during the response time included in clearance and stopping analysis
- [ ] Pulse widths exceed filter time and sampling period

**Safety relevance**

- [ ] Signals that form part of a safety function identified from the risk assessment
- [ ] Safety-rated components, dual-channel wiring, and diagnostics used for those signals
- [ ] Standard I/O not relied on for safety integrity

**Wiring and documentation**

- [ ] Signal, power, and safety wiring separated, with defined shield termination
- [ ] Cable flex and torsion rating suitable for the arm motion
- [ ] Signal list complete, with idle and fault states
- [ ] Conductors labeled at both ends

**Verification**

- [ ] Voltage levels, timing, and noise measured on the real tool
- [ ] Fault injection performed (wire break, short, loss of sensor supply, power loss)
- [ ] Re-assessment triggers defined for tool, wiring, controller, or firmware changes

---

### Related Topics

**Next Steps**

- Analog I/O interfaces and signal conditioning (0 to 10 V, 4 to 20 mA)
- Serial communication for tools (RS-485, Modbus RTU)
- Industrial fieldbus and Ethernet integration for tools (EtherCAT, PROFINET, EtherNet/IP)
- IO-Link smart sensor and actuator integration
- Encoder interfaces and pulse counting
- Safety-rated I/O, dual-channel wiring, and cross-fault monitoring
- Tool flange connector pinouts and tool I/O configuration
- Inductive load suppression and driver protection
- EMC design and troubleshooting for robot cells
- Gripper fail-safe behavior on power and air loss