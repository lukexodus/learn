## Anatomy of an Automated System


### Definition and Purpose

An **automated system** is a combination of hardware, software, and communication infrastructure that operates a machine or process with minimal human intervention. It repeatedly performs four functions:

1. **Sense**: measure the state of the process (position, level, temperature, presence, speed).
2. **Decide**: compare the measured state to the desired state using programmed logic.
3. **Act**: drive physical equipment (motors, valves, heaters, cylinders) to change the process.
4. **Report**: tell humans and higher-level systems what is happening.

A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that performs the "decide" function. It executes a user program cyclically, reading inputs and writing outputs in a deterministic way. Every automated system is built around this cycle, whether it is a single conveyor or an entire bottling plant.

A useful analogy maps each block to a part of the human body:

| System Block | Human Analogy | Role |
| --- | --- | --- |
| Sensors | Eyes, ears, skin | Gather information about the process |
| PLC (controller) | Brain | Processes information and makes decisions |
| Actuators | Muscles | Perform physical work |
| Communication networks | Nervous system | Carry signals between components |
| Power system | Heart and blood supply | Distributes energy to every component |
| HMI / SCADA | Speech and hearing | Interface between the machine and people |
| Safety system | Reflexes | Forces a safe state faster than deliberate thought |

---

### System Block Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" font-family="sans-serif" font-size="13" role="img">
<title>Automated System Functional Block Diagram (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Automated System Functional Block Diagram (svg_diagram)</text>
<rect x="40" y="45" width="220" height="45" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="73" text-anchor="middle" fill="currentColor">HMI / SCADA (Operator)</text>
<rect x="40" y="200" width="220" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="238" text-anchor="middle" font-weight="bold" fill="currentColor">PLC (Controller)</text>
<text x="150" y="258" text-anchor="middle" fill="currentColor">Inputs → CPU → Outputs</text>
<rect x="360" y="110" width="200" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="460" y="140" text-anchor="middle" font-weight="bold" fill="currentColor">Actuators</text>
<text x="460" y="160" text-anchor="middle" fill="currentColor">Motors, valves, contactors</text>
<rect x="640" y="200" width="220" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="750" y="238" text-anchor="middle" font-weight="bold" fill="currentColor">Process / Machine</text>
<text x="750" y="258" text-anchor="middle" fill="currentColor">Material, energy, motion</text>
<rect x="360" y="310" width="200" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="460" y="340" text-anchor="middle" font-weight="bold" fill="currentColor">Sensors</text>
<text x="460" y="360" text-anchor="middle" fill="currentColor">Switches, transmitters</text>
<path d="M80,90 L80,198" fill="none" stroke="currentColor" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="90" y="150" fill="currentColor" font-size="11">Commands ↓</text>
<text x="90" y="166" fill="currentColor" font-size="11">Status/alarms ↑</text>
<path d="M150,200 L150,145 L358,145" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="165" y="135" fill="currentColor" font-size="11">Output signals (DO/AO)</text>
<path d="M560,145 L750,145 L750,198" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="575" y="135" fill="currentColor" font-size="11">Physical action</text>
<path d="M750,290 L750,345 L562,345" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="585" y="335" fill="currentColor" font-size="11">Process variables</text>
<path d="M360,345 L150,345 L150,292" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="165" y="335" fill="currentColor" font-size="11">Input signals (DI/AI)</text>
<path d="M830,70 L830,198" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="840" y="62" text-anchor="end" fill="currentColor" font-size="11">Disturbances</text>
<text x="450" y="405" text-anchor="middle" fill="currentColor" font-size="11">Closed loop: Sense → Decide → Act → Process → Sense</text>
</svg>

**Key Points**

- The central loop (PLC → Actuators → Process → Sensors → PLC) is the **feedback loop** that defines closed-loop automation.
- Disturbances (load changes, ambient temperature, material variation) act on the process and must be detected by sensors and corrected by the controller.
- The HMI/SCADA path is a supervisory path. It exchanges setpoints, commands, status, and alarms, but it is not part of the real-time control loop.

---

### Control Concepts: Open Loop vs. Closed Loop

#### Open-Loop Control

The controller issues outputs without checking the result. An example is a timer-driven conveyor that runs for 10 seconds regardless of whether a package actually arrived. It is simple but cannot compensate for disturbances.

#### Closed-Loop (Feedback) Control

The controller continuously compares a measured value with a desired value. The **error** is:

$$e(t)=r(t)-y(t)$$

where $r(t)$ is the setpoint (reference) and $y(t)$ is the measured process variable.

**Discrete (on/off) control** uses logic such as "if level is below low, run the pump." **Continuous (modulating) control** commonly uses a Proportional-Integral-Derivative (PID) algorithm:

$$u(t)=K_pe(t)+K_i\int_0^t e(\tau)\,d\tau+K_d\frac{de(t)}{dt}$$

where $u(t)$ is the controller output and $K_p$, $K_i$, $K_d$ are the proportional, integral, and derivative gains.

---

### Hierarchy of an Automated Enterprise

Automated systems are organized in layers. The ISA-95 / Purdue reference model separates them by time scale and function.

```mermaid
flowchart TD
    L4["Level 4: Business Planning - ERP, scheduling, logistics"]
    L3["Level 3: Manufacturing Operations - MES, historian, batch management"]
    L2["Level 2: Supervisory Control - SCADA, HMI, alarm management"]
    L1["Level 1: Basic Control - PLC, DCS controllers, drives"]
    L0["Level 0: Physical Process - sensors, actuators, machinery"]
    L4 <--> L3
    L3 <--> L2
    L2 <--> L1
    L1 <--> L0
```

| Level | Typical Equipment | Typical Time Scale |
| --- | --- | --- |
| 4 | ERP, planning software | Days to months |
| 3 | MES, historians, recipe/batch systems | Minutes to hours |
| 2 | SCADA servers, operator HMIs | Seconds to minutes |
| 1 | PLCs, drives, safety controllers | Milliseconds to seconds |
| 0 | Sensors, actuators, motors | Continuous or real-time |

The PLC sits at Level 1. It receives signals from Level 0, executes control logic, and exchanges data with Level 2.

---

### Component-by-Component Anatomy

#### 1. The Process or Machine (Controlled System)

This is the physical thing being automated: a packaging machine, a pump station, a robot cell, a furnace, or a conveyor line. Its characteristics shape the entire design:

- **Dynamics**: how fast it responds (a pneumatic cylinder in milliseconds, a large furnace in minutes).
- **Process type**: discrete (countable parts), continuous (flows and temperatures), or batch (recipe-driven sequences).
- **Hazards**: moving parts, pressure, high temperature, electrical energy, or hazardous materials.

#### 2. Sensors and Input Devices

Sensors convert physical quantities into electrical signals the PLC can read.

**Discrete (digital) sensors** give an ON/OFF state:

| Device | Detects | Notes |
| --- | --- | --- |
| Pushbutton / selector switch | Operator intent | Normally open (NO) or normally closed (NC) |
| Limit switch | Mechanical contact or end of travel | Robust, requires physical contact |
| Inductive proximity sensor | Metal objects | Non-contact, short range |
| Capacitive proximity sensor | Metals, plastics, liquids | Sensitive to environment |
| Photoelectric sensor | Objects interrupting or reflecting light | Through-beam, retro-reflective, diffuse types |
| Pressure / flow / level switch | Threshold crossing | Fixed setpoint |
| Magnetic reed / Hall sensor | Piston position, magnetic targets | Common on pneumatic cylinders |

**Analog sensors** give a continuously varying value:

| Signal | Typical Sources |
| --- | --- |
| 4–20 mA current loop | Pressure, level, flow, and temperature transmitters |
| 0–10 V voltage | Potentiometers, some position and speed signals |
| RTD (e.g., Pt100) | Temperature, direct resistance input |
| Thermocouple (J, K, T types) | High-temperature measurement, millivolt signal |
| Strain gauge / load cell | Weight and force, millivolt signal via bridge |

The **4–20 mA** standard is widely used because its **live zero** (4 mA = 0% of range) distinguishes a valid minimum reading from a broken wire (about 0 mA). Current loops are also less sensitive to electrical noise and voltage drop over long cable runs than voltage signals.

Scaling a 4–20 mA signal to engineering units (EU):

$$EU=EU_{min}+\frac{I-4}{16}\times\left(EU_{max}-EU_{min}\right)$$

where $I$ is the loop current in mA.

**Example**: a level transmitter spans 0 m to 10 m. At $I=12$ mA:

$$EU=0+\frac{12-4}{16}\times(10-0)=5\ \text{m}$$

#### 3. The Controller (PLC)

A modular PLC contains these elements:

```mermaid
flowchart LR
    PS["Power Supply"] --> BP["Backplane / Bus"]
    BP --> CPU["CPU: processor + memory"]
    BP --> DI["Digital Input Modules"]
    BP --> DO["Digital Output Modules"]
    BP --> AI["Analog Input Modules"]
    BP --> AO["Analog Output Modules"]
    BP --> COM["Communication Modules"]
    CPU --- MEM["Program memory / data memory / retentive memory"]
```

| Element | Function |
| --- | --- |
| Power supply | Converts line voltage (or 24 VDC) to the logic voltages the module bus requires |
| CPU | Executes the user program, manages memory and diagnostics, and handles communications |
| Memory | Stores the program, I/O image tables, tags, and retentive data |
| Input modules | Condition and isolate field signals (typically with optical isolation) |
| Output modules | Drive field devices (relay, transistor, or triac outputs) |
| Communication ports/modules | Ethernet, serial, and fieldbus interfaces |
| Backplane | Carries data and power between modules |

**Form factors**: compact/fixed (CPU, I/O, and power in one housing), modular (rack- or rail-mounted individual modules), and distributed (remote I/O stations connected by a network).

**Programming languages (IEC 61131-3)**: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and Instruction List (IL, deprecated in the third edition of the standard). Language availability varies by vendor.

**Alternatives and relatives**: Distributed Control Systems (DCS) for large continuous processes, Programmable Automation Controllers (PAC) and industrial PCs for combined control and data handling, and hard-wired relay logic in legacy or very simple systems.

##### The PLC Scan Cycle

A PLC executes its program in a repeating cycle:

```mermaid
flowchart TD
    A["Start of scan"] --> B["Read physical inputs into input image table"]
    B --> C["Execute user program using the input image"]
    C --> D["Write results from output image table to physical outputs"]
    D --> E["Communications and housekeeping: diagnostics, HMI, network"]
    E --> A
```

The scan time is the sum of its parts:

$$T_{scan}=T_{input}+T_{logic}+T_{output}+T_{overhead}$$

The worst-case delay from a physical input change to the corresponding output response is approximately:

$$T_{response,max}\approx T_{filter}+2T_{scan}+T_{output}$$

Here $T_{filter}$ is the input module filter delay and $T_{output}$ is the output module switching delay. The factor of two arises because an input may change just after the input-reading phase and is then only seen on the following scan.

**Note**: Scan times range from well under a millisecond to tens of milliseconds or more, depending on the platform, program size, and configured tasks [Inference: values are indicative only and vary by vendor, CPU model, and program]. Many platforms also support periodic or interrupt-driven tasks for time-critical logic, and behavior may vary by vendor.

#### 4. Actuators and Output Devices

Actuators convert controller outputs into physical action.

| Category | Devices | Controlled By |
| --- | --- | --- |
| Electrical | Contactors, motor starters, solid-state relays | Digital output (usually via an interposing relay) |
| Motor drives | Variable Frequency Drives (VFD), soft starters, servo drives | Digital output, analog output, or network command |
| Fluid power | Solenoid valves (pneumatic or hydraulic), proportional valves | Digital or analog output |
| Process | Control valves with positioners, dampers | 4–20 mA analog output or network |
| Thermal | Heater elements (via SSR or contactor) | Digital or PWM output |
| Indication | Pilot lights, beacons, horns | Digital output |

**Practical note**: PLC output modules have current limits. Large loads such as motor coils or heaters should be switched through contactors or relays rather than directly, and inductive loads typically need suppression (flyback diode or RC snubber).

#### 5. Power Distribution and Protection

A control panel typically contains:

- **Main disconnect**: isolates the entire panel for maintenance (lockout/tagout).
- **Short-circuit and overload protection**: circuit breakers, fuses, and motor protection devices.
- **Control power transformer or DC power supply**: commonly 24 VDC for PLC, sensors, and I/O; 120/230 VAC for some control circuits.
- **Grounding and bonding**: protective earth and noise-reduction practices.
- **Surge and noise protection**: suppressors and filters.

Industrial 24 VDC supplies are commonly sized with spare capacity (often around 20–25% above calculated load) [Inference: a common design practice, not a universal requirement]:

$$I_{supply}\geq\left(\sum I_{loads}\right)\times 1.25$$

#### 6. Human-Machine Interface (HMI)

The HMI lets people operate and observe the system:

- **Local operator panels**: touchscreens or text displays on the machine.
- **Pushbuttons, selector switches, and lamps**: basic hard-wired operator controls.
- **SCADA workstations**: plant-wide visualization, trending, and alarm handling.

Good HMI practice includes consistent alarm priorities, minimal nuisance alarms, clear state indication, and role-based access control.

#### 7. Industrial Communication Networks

| Category | Examples | Typical Use |
| --- | --- | --- |
| Serial / legacy fieldbus | Modbus RTU, PROFIBUS, DeviceNet, CANopen | Device-level and legacy integration |
| Industrial Ethernet | EtherNet/IP, PROFINET, Modbus TCP, EtherCAT, POWERLINK | Controller-to-I/O, drive, and HMI links |
| Sensor-level digital link | IO-Link | Point-to-point smart sensor and actuator parameterization |
| Information-level / interoperability | OPC UA, MQTT | Data exchange with SCADA, MES, and cloud systems |

Network design considerations include determinism (guaranteed timing), topology (star, line, ring), segmentation, bandwidth, and cybersecurity.

#### 8. Safety System

Safety functions protect people and equipment and are treated separately from ordinary control logic. Typical elements:

- Emergency stop devices and safety relays
- Safety light curtains, laser scanners, and interlocked guard switches
- Safety PLCs or safety-rated I/O
- Safe torque off (STO) functions in drives

Relevant standards include IEC 60204-1 (electrical equipment of machines), ISO 13850 (emergency stop), ISO 13849-1 (performance levels), IEC 62061 and IEC 61508 (functional safety, SIL), and regional machinery regulations. Applicable requirements vary by jurisdiction and application.

**Fail-safe design principle**: wire stop and safety devices so that a broken wire or lost power produces a stop. For example, stop buttons use NC contacts, so the PLC input reads TRUE when healthy and FALSE when pressed or when the circuit is broken.

#### 9. Supervisory, Data, and Enterprise Layers

- **SCADA**: Supervisory Control and Data Acquisition systems provide wide-area or plant-wide monitoring and control.
- **Historian**: time-series database for process data, trends, and analysis.
- **MES**: Manufacturing Execution System, coordinating production orders, traceability, and quality.
- **ERP**: Enterprise Resource Planning, for business and logistics.

---

### I/O Signal Types Summary

| I/O Type | Abbreviation | Signal | Example |
| --- | --- | --- | --- |
| Digital input | DI | ON/OFF voltage (e.g., 24 VDC) | Proximity sensor, pushbutton |
| Digital output | DO | ON/OFF switched output | Contactor coil, pilot lamp |
| Analog input | AI | Continuous (4–20 mA, 0–10 V, RTD, TC) | Pressure transmitter |
| Analog output | AO | Continuous (4–20 mA, 0–10 V) | Valve positioner, VFD speed reference |
| Specialty / high-speed | HSC, PTO, etc. | Pulse counting, pulse trains | Encoder input, stepper command |

**Sinking vs. sourcing**: DC I/O modules are either sinking (current flows into the terminal) or sourcing (current flows out of it). Field devices (PNP or NPN sensors) must be matched to the module type, or the signal will not register.

---

### Worked Example: Tank Filling Station

#### Scenario

A water storage tank is filled by a pump. The operator presses START to enable automatic operation. The pump runs when the level falls below the low-level switch and stops when the high-level switch is reached. An emergency stop, motor overload, and STOP button must each shut down the pump.

#### Anatomy Mapping

| Block | Components in This System |
| --- | --- |
| Process | Storage tank, piping, pump |
| Sensors | Low-level float switch, high-level float switch, analog level transmitter (4–20 mA, 0–10 m) |
| Controller | Compact PLC with 8 DI, 8 DO, 2 AI |
| Actuators | Motor contactor for pump, run lamp, fault lamp |
| Safety | Emergency stop with safety relay (one healthy-state contact to PLC) |
| Protection | Motor overload relay with auxiliary contact, circuit breaker, 24 VDC power supply |
| HMI | START and STOP pushbuttons, lamps, optional touch panel showing level |
| Communications | Ethernet link from PLC to HMI and SCADA |

#### I/O List

| Tag | Address | Type | Description | Logic Convention |
| --- | --- | --- | --- | --- |
| Start_PB | %IX0.0 | DI | Start pushbutton | NO; TRUE when pressed |
| Stop_PB | %IX0.1 | DI | Stop pushbutton | NC; TRUE when healthy |
| EStop_OK | %IX0.2 | DI | Safety relay healthy contact | TRUE when safe |
| LowLevel_LS | %IX0.3 | DI | Low-level float switch | TRUE when liquid at or above low level |
| HighLevel_LS | %IX0.4 | DI | High-level float switch | TRUE when liquid at or above high level |
| Overload_OK | %IX0.5 | DI | Overload relay auxiliary contact | NC; TRUE when healthy |
| Level_Raw | %IW0 | AI | Level transmitter, 4–20 mA | Raw counts |
| Pump_Contactor | %QX0.0 | DO | Pump motor contactor coil | TRUE = run |
| Run_Lamp | %QX0.1 | DO | Green run lamp | TRUE = on |
| Fault_Lamp | %QX0.2 | DO | Red fault lamp | TRUE = on |

#### Control Program (Structured Text)

```pascal
PROGRAM TankFill
VAR
    // Field inputs
    Start_PB       AT %IX0.0 : BOOL;
    Stop_PB        AT %IX0.1 : BOOL;   // NC wiring: TRUE = healthy
    EStop_OK       AT %IX0.2 : BOOL;   // TRUE = safe
    LowLevel_LS    AT %IX0.3 : BOOL;   // TRUE = level at/above low
    HighLevel_LS   AT %IX0.4 : BOOL;   // TRUE = level at/above high
    Overload_OK    AT %IX0.5 : BOOL;   // NC wiring: TRUE = healthy
    Level_Raw      AT %IW0   : INT;

    // Field outputs
    Pump_Contactor AT %QX0.0 : BOOL;
    Run_Lamp       AT %QX0.1 : BOOL;
    Fault_Lamp     AT %QX0.2 : BOOL;

    // Internal logic
    Permissive     : BOOL;
    Auto_Mode      : BOOL;
    Fill_Demand    : BOOL;
    Level_m        : REAL;

    // Scaling constants (module-dependent raw counts for 4 mA and 20 mA)
    RAW_MIN        : REAL := 6400.0;
    RAW_MAX        : REAL := 32000.0;
    EU_MIN         : REAL := 0.0;
    EU_MAX         : REAL := 10.0;
END_VAR

// 1. Permissive conditions: all safety and stop devices healthy
Permissive := EStop_OK AND Stop_PB AND Overload_OK;

// 2. Auto mode latch
IF NOT Permissive THEN
    Auto_Mode := FALSE;
ELSIF Start_PB THEN
    Auto_Mode := TRUE;
END_IF;

// 3. Fill demand with hysteresis between low and high switches
IF NOT LowLevel_LS THEN
    Fill_Demand := TRUE;
ELSIF HighLevel_LS THEN
    Fill_Demand := FALSE;
END_IF;

// 4. Pump command
Pump_Contactor := Auto_Mode AND Fill_Demand AND NOT HighLevel_LS AND Permissive;

// 5. Indication
Run_Lamp   := Pump_Contactor;
Fault_Lamp := NOT (EStop_OK AND Overload_OK);

// 6. Analog scaling to engineering units
Level_m := EU_MIN + (INT_TO_REAL(Level_Raw) - RAW_MIN) / (RAW_MAX - RAW_MIN) * (EU_MAX - EU_MIN);
```

**Note**: The raw count values (6400 to 32000) are an example of a common 4–20 mA representation on some platforms. The actual raw range depends on the module and vendor, and must be taken from the module datasheet. Address syntax, variable declaration style, and function names (such as `INT_TO_REAL`) may differ between programming environments.

#### Example Output (Behavior Trace)

| Event | Start_PB | Permissive | LowLevel_LS | HighLevel_LS | Auto_Mode | Fill_Demand | Pump_Contactor |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Power-up, tank half full | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| Operator presses START | 1 | 1 | 1 | 0 | 1 | 0 | 0 |
| Level drops below low | 0 | 1 | 0 | 0 | 1 | 1 | 1 |
| Level rises past low switch | 0 | 1 | 1 | 0 | 1 | 1 | 1 |
| Level reaches high switch | 0 | 1 | 1 | 1 | 1 | 0 | 0 |
| E-stop pressed | 0 | 0 | 1 | 0 | 0 | 0 | 0 |

The hysteresis (Fill_Demand latching between the low and high switches) prevents the pump from rapidly cycling on and off around a single switch point.

---

### Documentation Set of an Automated System

A complete system is described by a coordinated set of documents:

| Document | Purpose |
| --- | --- |
| Functional design specification | Describes required behavior, modes, interlocks, and sequences |
| P&ID (Piping and Instrumentation Diagram) | Shows process equipment, instruments, and control loops |
| Electrical schematics | Show power and control wiring, protection, and terminals |
| I/O list | Maps every field signal to a PLC address and tag name |
| Network architecture diagram | Shows devices, IP addressing, protocols, and segmentation |
| Panel layout and bill of materials | Physical arrangement and parts list |
| Software documentation and backups | Program, comments, versions, and configuration |
| Safety validation records | Evidence that safety functions meet their targets |
| Operation and maintenance manual | Procedures for operators and technicians |

---

### Design Considerations

- **Determinism and timing**: the scan time and network update rates must match process dynamics.
- **Reliability and availability**: use industrial-grade components, redundancy where justified, and graceful failure behavior.
- **Environment**: temperature, vibration, moisture, dust, and electromagnetic interference determine enclosure rating (IP/NEMA) and wiring practices.
- **Scalability**: reserve spare I/O and network capacity for expansion.
- **Maintainability**: use clear tag names, labels, diagnostics, and modular architecture.
- **Cybersecurity**: network segmentation, access control, patching policy, and secure remote access, with guidance such as the IEC 62443 series.
- **Standards compliance**: electrical codes, machinery safety rules, and industry-specific regulations vary by region and application.

---

### Troubleshooting by Layer

| Symptom | Likely Layer | Typical Checks |
| --- | --- | --- |
| Input never changes | Sensor / wiring / input module | Sensor LED, supply voltage, wiring, sinking/sourcing match |
| Output logic is ON but device does not move | Output module / actuator / power | Output LED, fuse, contactor coil, supply to load |
| Analog value is erratic | Sensor / wiring / shielding | Shield grounding, loop power, scaling, noise sources |
| Program behaves unexpectedly | Controller logic | Online monitoring, forced values, scan order |
| HMI shows stale data | Communications | Cable, switch port, IP configuration, protocol settings |
| Random controller faults | Power / environment | Supply ripple, grounding, temperature, EMI |
| Nuisance machine stops | Safety / interlocks | Guard switch alignment, safety relay diagnostics |

---

### Common Pitfalls

1. **Mixing up NO and NC logic**: wiring a stop device as NO removes fail-safe behavior.
2. **Ignoring scan time**: fast events (e.g., high-speed pulses) can be missed by standard scan-based logic.
3. **Driving heavy loads directly from outputs**: exceeds module ratings and causes failures.
4. **Poor documentation**: undocumented I/O and wiring dramatically increase downtime.
5. **Treating safety as ordinary logic**: safety functions normally require safety-rated components and validated design.
6. **Skipping scaling and range checks**: unvalidated analog values can hide a broken sensor.
7. **No fault handling**: logic should define behavior at power loss, communication loss, and sensor failure.

---

**Key Points**

- An automated system consists of a process, sensors, a controller (usually a PLC), actuators, power, an HMI, communication networks, and a safety system.
- The core of automation is the closed loop: sense, decide, act, and feedback.
- The PLC runs a deterministic scan cycle: read inputs, execute logic, write outputs, and perform communications and diagnostics.
- Discrete devices give ON/OFF signals, while analog devices give continuous signals such as 4–20 mA, which can be scaled with $EU=EU_{min}+\frac{I-4}{16}\times(EU_{max}-EU_{min})$.
- Safety circuits are designed to fail safe and are treated separately from standard control logic.
- Automation is layered (field devices, control, supervision, operations, and enterprise), and each layer has its own time scale and technologies.
- Good documentation (I/O list, schematics, functional specification) is part of the system's anatomy, not an afterthought.

**Conclusion**

Understanding the anatomy of an automated system provides the mental model used for every later PLC task, including selecting hardware, wiring I/O, writing programs, commissioning, and troubleshooting. The two ideas to retain are that every component belongs to a defined functional block, and that the blocks communicate through well-defined signals in a closed loop. Specific components, ratings, and standards vary by vendor, industry, and region, so datasheets and applicable codes should always be consulted.

**Related Topics**

- PLC hardware architecture and I/O module selection
- Discrete and analog signal conditioning and wiring (sinking/sourcing, shielding, grounding)
- The PLC scan cycle, task types, and execution timing
- IEC 61131-3 programming languages (Ladder Diagram, Structured Text, Function Block Diagram, Sequential Function Chart)
- Industrial networks and protocols (EtherNet/IP, PROFINET, Modbus, OPC UA)
- HMI and SCADA design and alarm management
- Motor control, VFDs, and servo systems
- Machine safety and functional safety (ISO 13849, IEC 62061, IEC 61508)
- PID control and loop tuning
- Industrial cybersecurity (IEC 62443) and the Purdue model
- Control panel design, documentation, and commissioning practices