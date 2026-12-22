## History of Industrial Control Systems


Industrial control is the practice of using devices, circuits, and software to regulate machines and processes with little or no continuous human intervention. Its history is the convergence of three technical lineages:

- **Discrete and sequential logic:** relays, timers, and stepping switches that evolved into the Programmable Logic Controller (PLC).
- **Continuous process control:** governors, pneumatic controllers, and analog electronics that evolved into the Distributed Control System (DCS).
- **Computing:** punched media, numerical control, minicomputers, microprocessors, and eventually networked and virtualized software.

Dates and attributions in historical accounts vary between sources. Treat specific years and priority claims as approximate and verify them against primary documentation when precision matters.

**Key Points**

- Feedback control was formalized mathematically in the 19th century, long before electronic or digital controllers existed.
- Relay logic dominated discrete manufacturing for roughly 70 years, and the ladder diagram format comes directly from relay wiring schematics.
- The PLC was created in the late 1960s to replace hardwired relay panels in automotive manufacturing, not to replace general-purpose computers.
- The DCS and the PLC grew from different industries (process vs. discrete manufacturing) and have been converging since the 1990s.
- Many "modern" PLC conventions (scan cycle, ladder logic, retentive memory, modular I/O, 24 VDC field wiring) are direct inheritances from early design requirements.

---

### Scope and Terminology

| Term | Definition |
| --- | --- |
| Control system | A set of devices that manages the behavior of other devices or processes. |
| Open-loop control | The controller output does not depend on measured results (e.g., a timer-driven conveyor). |
| Closed-loop (feedback) control | The controller compares a measured Process Variable (PV) to a Setpoint (SP) and adjusts the output to reduce the error $e(t) = SP - PV$. |
| Discrete control | On/off, sequential, and event-driven logic (e.g., stamping, packaging, assembly). |
| Continuous (process) control | Regulation of analog quantities such as temperature, pressure, flow, and level. |
| Scan cycle | The repeating PLC execution sequence of reading inputs, executing the program, and writing outputs. |
| Hardwired logic | Control behavior defined by physical wiring between components rather than by stored instructions. |

---

### Era 0: Mechanical and Self-Regulating Devices (Antiquity to 1800s)

#### Early Feedback Mechanisms

- **Float-regulated water clocks (c. 3rd century BC):** Ctesibius of Alexandria is traditionally credited with using a float valve to hold a constant water level, which is an early example of self-regulation.
- **Hellenistic automata (1st century AD):** Heron of Alexandria documented automatic devices using pneumatic and hydraulic principles.
- **Windmill regulators (1700s):** Edmund Lee's fantail (1745) kept windmill sails facing the wind, and centrifugal governors were used to adjust millstone gaps.
- **Watt's flyball governor (c. 1788):** James Watt applied the centrifugal governor to steam engine speed regulation. It is widely regarded as the first broadly deployed industrial feedback controller.

#### Programmable Media Before Electronics

- **Perforated paper and punched cards (1725–1804):** Basile Bouchon (1725), Jean-Baptiste Falcon (1728), and Joseph Marie Jacquard (1804–1805) used punched media to automate loom patterns. Jacquard's loom stored a repeatable "program" in a replaceable medium, a concept central to later numerical control and programmable controllers.
- **Cam-driven automatic machines (late 1800s):** Automatic screw machines and lathes encoded motion sequences in rotating cams. Changing the product meant physically replacing or regrinding cams.

#### Mathematical Foundations

- **Maxwell, "On Governors" (1868):** James Clerk Maxwell analyzed governor stability using linearized differential equations, which established the mathematical basis of control theory.
- **Routh (1877) and Hurwitz (1895):** These stability criteria determine whether all roots of the characteristic polynomial have negative real parts without solving the polynomial explicitly. A linear system is stable if every root $s_i$ of its characteristic equation satisfies:

$$\mathrm{Re}(s_i) < 0$$

- **Lyapunov (1892):** Lyapunov provided a general stability framework for nonlinear systems.

| Innovation | Approx. Date | Significance |
| --- | --- | --- |
| Float-valve water clock | c. 3rd century BC | Earliest self-regulation concept |
| Fantail windmill | 1745 | Automatic orientation to the wind |
| Watt flyball governor | c. 1788 | First widespread speed feedback controller |
| Jacquard loom | 1804–1805 | Replaceable stored "program" medium |
| Maxwell, "On Governors" | 1868 | Formal stability analysis |
| Routh–Hurwitz criteria | 1877 / 1895 | Algebraic stability tests |

---

### Era 1: Electrification and Relay Logic (1880s–1960s)

#### Drivers of the Transition

Factories historically used a central steam engine to drive a **line shaft**, with belts distributing power to machines. Cheap electric motors enabled **unit drive**, where each machine has its own motor. Individually powered machines needed a way to be started, stopped, interlocked, and sequenced, and that need produced the industrial control panel.

#### Key Building Blocks

- **Electromagnetic relay:** Joseph Henry demonstrated the underlying principle in 1835, and the relay was used in telegraph repeaters in the 1830s–1840s.
- **Contactor and motor starter:** A heavy-duty relay that switches motor power, usually paired with a thermal overload relay.
- **Stepping switches and telephone exchange equipment:** Almon Strowger's automatic exchange (patented 1891) popularized electromechanical sequencing hardware.
- **Timing relays:** Pneumatic dashpot, motor-driven, and thermal timers provided delay functions.
- **Drum sequencers (cam timers):** A rotating drum with adjustable cams or pegs closed contacts in a fixed sequence.
- **Pushbuttons, limit switches, pressure switches, and float switches:** These served as the input devices.

#### The Ladder Diagram Heritage

Relay control schematics were drawn with two vertical power rails and horizontal "rungs" of series and parallel contacts ending in a coil or load. Electricians and maintenance technicians learned to read this format. The same visual convention was later reproduced in PLC programming so that plant personnel could transition without learning a new notation.

#### Strengths and Weaknesses of Relay Panels

| Aspect | Characteristic |
| --- | --- |
| Robustness | Excellent tolerance of electrical noise and industrial environments |
| Transparency | Logic is visible in the wiring and easy to trace with a meter |
| Modification | Requires rewiring, which is labor-intensive and error-prone |
| Panel size | Grows with logic complexity, and large panels contained hundreds to thousands of relays |
| Reliability | Contacts wear out, and coils fail |
| Troubleshooting | Slow on large panels without good documentation |
| Data capability | Essentially none, with no counters, math, or data logging beyond simple hardware |
| Model changeovers | Particularly costly in automotive plants, where annual model-year retooling meant redesigning large relay panels |

**Example**

A classic three-wire motor start/stop circuit with a seal-in (latching) contact. The physical wiring uses a normally open START pushbutton, a normally closed STOP pushbutton, a normally closed overload contact, and an auxiliary contact on the motor contactor M1 wired in parallel with START:

```plaintext
 L1 |--+--[ START_PB ]--+--[/ STOP_PB ]--[/ OL_TRIP ]--( MOTOR_M1 )--| L2
|  |                |
|  +--[ MOTOR_M1 ]--+
```

**Output**

| Step | Event | MOTOR_M1 coil |
| --- | --- | --- |
| 1 | Idle, no buttons pressed | De-energized |
| 2 | START pressed | Energized, and the auxiliary contact closes (seal-in) |
| 3 | START released | Remains energized through the seal-in contact |
| 4 | STOP pressed | De-energized, and the seal-in is broken |
| 5 | Overload trips while running | De-energized, and the motor stays off until reset |

---

### Era 2: Pneumatic and Analog Process Control (1910s–1970s)

#### Development of PID Control

- **Autopilots (1910s onward):** Sperry's gyroscope-based ship steering systems demonstrated automatic feedback steering.
- **Minorsky (1922):** Nicolas Minorsky published a theoretical analysis of ship steering that formalized proportional, integral, and derivative action.
- **1930s controllers:** Instrument manufacturers (including Foxboro and Taylor Instrument) introduced controllers with reset (integral) and pre-act or rate (derivative) action.
- **Ziegler and Nichols (1942):** Their tuning rules gave practitioners an empirical method for choosing controller parameters.

The ideal continuous PID control law is:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $u(t)$ is the controller output, $e(t)$ is the error, and $K_p$, $K_i$, $K_d$ are the proportional, integral, and derivative gains.

#### Pneumatic Instrumentation

Pneumatic controllers used compressed air as both signal and power source. A **nozzle-flapper** mechanism converted small mechanical displacements into air pressure changes, which a relay amplified. Air was attractive because it was intrinsically safe in flammable atmospheres, and the instruments were mechanically simple.

The standard pneumatic signal range is **3–15 psi** (approximately 20–100 kPa), where 3 psi represents 0% and 15 psi represents 100%. The mapping is:

$$\%\text{ of span} = \frac{P - 3}{12}\times 100$$

#### Electronic Analog Signals

Electronic transmitters and controllers later replaced pneumatics in many applications, and signal standards emerged:

- **10–50 mA DC** was an early electronic current standard.
- **4–20 mA DC** became the dominant standard, formalized by ISA-50.00.01 (first issued in the mid-1970s [verify exact year]).

The 4–20 mA loop has several advantages:

- A **live zero:** 4 mA represents 0% of span, so a reading of about 0 mA indicates a broken wire or failed transmitter rather than a valid measurement.
- Current signals are largely unaffected by wire resistance, which supports long cable runs.
- Two-wire loop-powered transmitters can receive their power and send their signal on the same pair.

Scaling from loop current to engineering units is:

$$PV = PV_{min} + \left(PV_{max}-PV_{min}\right)\cdot\frac{I-4}{16}$$

where $I$ is the loop current in mA.

**Example**

A temperature transmitter is ranged 0–200 °C and outputs 12 mA, and a pneumatic transmitter outputs 9 psi.

**Output**

For the electronic signal:

$$PV = 0 + (200-0)\cdot\frac{12-4}{16} = 100\ \text{°C}$$

For the pneumatic signal:

$$\%\text{ of span} = \frac{9-3}{12}\times 100 = 50\%$$

Both signals represent the midpoint of their respective ranges.

#### Control Room Practice

Process plants adopted **central control rooms** with panel-mounted single-loop controllers, indicators, recorders, and alarm annunciators. Each control loop was a separate physical instrument, so adding or changing loops meant adding or changing hardware and tubing or wiring.

---

### Era 3: Servomechanisms, Numerical Control, and Early Computers (1940s–1960s)

#### Servomechanisms and Numerical Control

- **WWII servomechanisms:** Wartime work on gun directors and radar pointing advanced feedback design, and the MIT Servomechanisms Laboratory became a center of this work.
- **Early NC concepts (1940s):** John T. Parsons and Frank Stulen developed methods to drive machine positions from computed coordinates for helicopter rotor blade templates.
- **MIT NC milling demonstration (1952):** A three-axis milling machine was controlled from punched paper tape.
- **APT language (late 1950s):** The Automatically Programmed Tool language, developed at MIT, allowed part geometry to be described symbolically and converted to machine instructions.

Numerical control showed that machine behavior could be defined by data rather than by mechanical cams or hardwired logic.

#### Computers in Process Control

- **1959:** A computer-based system (Ramo-Wooldridge RW-300) was installed at the Texaco Port Arthur refinery. It is widely cited as one of the first computer-supervised process installations.
- **1962:** Imperial Chemical Industries (ICI) at Fleetwood, UK, used a Ferranti Argus computer for **Direct Digital Control (DDC)**, in which the computer replaced analog controllers and computed control outputs directly.
- **Supervisory control:** The computer adjusts setpoints of existing analog loops rather than driving final elements itself.

#### Limitations of Early Computer Control

- Mainframes and early minicomputers (e.g., the PDP series introduced in the 1960s) were expensive, required controlled environments, and needed specialist programmers.
- A single computer failure could stop an entire plant unless expensive redundancy was provided.
- The computing industry was not oriented toward electricians and maintenance technicians.

#### Solid-State (Static) Logic

Transistor- and diode-based logic modules offered relay-like functions without moving parts. They were faster and more compact, but they were still hardwired. Changing logic still meant rewiring, and many early modules were not rugged enough for noisy factory environments [Inference: ruggedness varied by manufacturer and product generation].

---

### Era 4: Birth of the PLC (1968–1980)

#### The General Motors Specification

In 1968, the Hydra-Matic Division of General Motors issued a specification for a standard machine controller to replace relay panels, which had to be redesigned for each annual model change. Commonly cited requirements (wording varies by source) included:

| Requirement | Rationale |
| --- | --- |
| Solid-state design | Remove moving parts that wear out |
| Programmable and re-programmable in the plant | Avoid rewiring during changeovers |
| Easy to maintain, with modular, plug-in construction and status indicators | Reduce downtime |
| Smaller than relay panels | Save floor space |
| Able to report data to a central collection system | Early production data capture |
| Cost competitive with relays and solid-state logic | Economic justification |
| Direct interface to 120 VAC inputs and 120 VAC outputs at around 2 A | Connect to existing field devices |
| Expandable memory (commonly cited as at least 4K words) | Allow growth |
| Survive the industrial environment | Heat, dust, vibration, electrical noise |

#### Early Products and Pioneers

- **Bedford Associates (Massachusetts):** Founders and engineers including Richard "Dick" Morley, Michael Greenberg, Tom Boissevain, Jonas Landau, and George Schwenk responded to the specification. The 84th project of the firm became the **Modicon 084** (Modular Digital Controller), delivered around 1969. Morley is often called the "father of the PLC."
- **Allen-Bradley (Milwaukee):** Developed an independent programmable controller (the Bulletin 1774, around 1970) and is credited with popularizing the term "Programmable Logic Controller." The earlier term was "programmable controller" (PC), which later conflicted with "personal computer." Attribution of the term varies by source.
- **Other vendors:** Several other manufacturers introduced controllers in the early 1970s, and European vendors followed in the early-to-mid 1970s.

#### Design Philosophy

The early PLC deliberately mimicked the relay world:

- **Ladder diagram programming:** Electricians could read and modify programs with little retraining.
- **Rugged I/O modules:** Optically isolated, filtered inputs and outputs designed for industrial voltages.
- **Deterministic scan cycle:** The processor repeatedly reads inputs, executes the user program from top to bottom, then updates outputs. Total scan time is approximately:

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{comm}$$

- **Retentive memory:** Battery-backed or non-volatile storage preserved programs and selected data through power loss.
- **Dedicated programming terminals:** Early programming was done with specialized devices, and handheld programmers and later cathode-ray-tube terminals were common.

**Example**

Illustrative scan time using made-up values: input update 0.5 ms, program execution 2.0 ms, output update 0.5 ms, communications service 1.0 ms. Actual values depend on hardware, program size, and configuration.

**Output**

$$T_{scan} = 0.5 + 2.0 + 0.5 + 1.0 = 4.0\ \text{ms}$$

The controller therefore re-evaluates its logic about 250 times per second.

#### Technology Progression Within the Decade

- **Discrete-logic CPUs** (TTL integrated circuits) gave way to **microprocessor-based** designs in the mid-to-late 1970s.
- Microprocessors made arithmetic, counters, data movement, comparison, PID instructions, and communications more practical to include.
- **Memory** technology moved toward semiconductor RAM with battery backup and EPROM storage.
- **Modbus (1979)** was introduced by Modicon as a serial master/slave protocol, and it remains widely used.

#### The Parallel Evolution of the DCS

In 1975, Honeywell (TDC 2000) and Yokogawa (CENTUM) introduced microprocessor-based **Distributed Control Systems**. A DCS distributes control functions across multiple controllers connected by a communication network, with operator consoles replacing wall-sized instrument panels. The DCS targeted continuous process industries, such as refining, chemicals, and power, while the PLC targeted discrete manufacturing.

---

### Era 5: Networking, PCs, and Standardization (1980s–1990s)

#### Communications and Fieldbuses

| Technology | Approx. Date | Notes |
| --- | --- | --- |
| Proprietary vendor networks (e.g., Allen-Bradley Data Highway) | 1980s | Vendor-specific PLC-to-PLC links |
| HART | 1980s | Digital signal superimposed on 4–20 mA analog |
| Interbus | 1984 | Serial I/O network |
| CAN (Bosch) | 1986 | Foundation for several automation protocols |
| MAP (Manufacturing Automation Protocol) | 1980s | General Motors-driven attempt at a standard factory network |
| PROFIBUS | 1989 | German-originated fieldbus, later standardized internationally |
| DeviceNet | 1994 | CAN-based device-level network |
| Foundation Fieldbus | 1990s | Process-oriented digital fieldbus |

Fieldbus adoption was fragmented, and the competition among incompatible standards is often called the "fieldbus wars."

#### PCs, HMIs, and SCADA

- IBM-compatible PCs became programming terminals for PLCs in the late 1980s, replacing dedicated hardware.
- Graphical **Human-Machine Interface (HMI)** and **Supervisory Control and Data Acquisition (SCADA)** software, such as Wonderware InTouch (late 1980s), moved operator displays from push-button panels to computer screens.
- **OPC (OLE for Process Control, 1996)** standardized data exchange between devices and Windows-based applications, reducing the need for custom drivers. It was based on Microsoft COM/DCOM technology.
- **Soft PLCs and PC-based control:** Control logic ran on industrial PCs under real-time extensions. The CoDeSys programming system (1994) later became widely embedded in third-party controllers.

#### Standardization of PLC Programming: IEC 61131

Each vendor originally had its own instruction set and programming environment, which made skills and programs non-portable. The International Electrotechnical Commission developed the IEC 61131 series (published initially as IEC 1131 before renumbering in the late 1990s):

| Part | Subject | Approx. First Publication |
| --- | --- | --- |
| Part 1 | General information | 1992 |
| Part 2 | Equipment requirements and tests | 1992 |
| Part 3 | Programming languages | 1993 (2nd ed. 2003, 3rd ed. 2013) |
| Part 4 | User guidelines | 1995 |
| Part 5 | Communications | 2000 |
| Part 8 | Guidelines for language implementation | 2003 |

IEC 61131-3 defines five languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL), and Sequential Function Chart (SFC). The third edition added object-oriented extensions and deprecated Instruction List. Vendor implementations typically cover only part of the standard, and dialect differences remain.

**Example**

The same motor start/stop logic from the relay era, expressed in three IEC 61131-3 forms. The field wiring assumes START_PB is a normally open contact and STOP_PB and OL_OK are wired normally closed. This makes the inputs read TRUE when healthy, so a broken wire de-energizes the motor (a fail-safe convention).

Ladder Diagram:

```plaintext
|--+--[ START_PB ]--+--[ STOP_PB ]--[ OL_OK ]--( MOTOR_M1 )--|
|  |                |
|  +--[ MOTOR_M1 ]--+
```

Structured Text:

```iecst
MOTOR_M1 := (START_PB OR MOTOR_M1) AND STOP_PB AND OL_OK;
```

Instruction List (deprecated in the third edition, but common in legacy code):

```plaintext
LD   START_PB
OR   MOTOR_M1
AND  STOP_PB
AND  OL_OK
ST   MOTOR_M1
```

**Output**

The three forms are functionally equivalent. On each scan, `MOTOR_M1` becomes TRUE if START is pressed (or the motor is already running) while STOP and overload inputs are healthy, and it becomes FALSE when either safety input drops. Behavior of the seal-in depends on the program's execution order and the platform's scan implementation.

---

### Era 6: Industrial Ethernet, Safety, and Security (2000s)

#### Industrial Ethernet

Commercial Ethernet hardware matured, and automation vendors adapted it to deterministic or near-deterministic control:

- Modbus TCP (c. 1999) and EtherNet/IP (c. 2000)
- PROFINET (early 2000s)
- EtherCAT (2003), Ethernet POWERLINK, and SERCOS III for motion and high-speed applications

#### PACs and Convergence

The term **Programmable Automation Controller (PAC)**, popularized by ARC Advisory Group in the early 2000s, described controllers combining PLC ruggedness with PC-like capabilities, such as multi-domain control (discrete, process, motion), larger memory, and open networking. In practice, the PAC/PLC boundary is mostly a marketing distinction [Inference]. Modern PLCs and DCS products also overlap more each year.

#### Functional Safety

- **IEC 61508 (1998–2000, 2nd ed. 2010):** The generic functional safety standard, defining Safety Integrity Levels (SIL).
- **IEC 61511 (2003):** Process industry functional safety.
- **ISO 13849-1 (1999) and IEC 62061 (2005):** Machinery safety standards.
- **Safety PLCs:** Dedicated or integrated safety controllers with redundancy, diagnostics, and certified function blocks emerged to replace hardwired safety relay networks.

#### Plant Architecture and Integration Models

- **Purdue Enterprise Reference Architecture (1990s):** A hierarchical model (field, control, supervisory, operations, business) that became the reference for network segmentation.
- **ISA-95 (2000 onward):** A framework for integrating enterprise and control systems.

#### Cybersecurity

Control systems were historically isolated and relied on obscurity. Increased connectivity changed the threat model. In 2010, the **Stuxnet** malware was discovered. It targeted Siemens Step 7 engineering software and S7 PLCs, and it demonstrated that PLC logic could be altered by malicious software. This accelerated adoption of the **ISA/IEC 62443** security standards series.

#### OPC UA

**OPC Unified Architecture** was released in the late 2000s and later standardized as IEC 62541. It is platform-independent, provides a rich information model, and includes built-in security mechanisms, replacing the Windows-only DCOM dependence of classic OPC.

---

### Era 7: Industry 4.0, Edge, and Software-Defined Control (2010s–Present)

| Trend | Description |
| --- | --- |
| Industry 4.0 | The term was publicized at Hannover Messe in 2011 and refers to cyber-physical production, connected machines, and data-driven manufacturing. |
| Industrial IoT | Sensors and devices publish data to edge gateways and cloud platforms, often with MQTT (originally 1999, OASIS standard 2014) and Sparkplug-style payload conventions. |
| Time-Sensitive Networking (TSN) | IEEE 802.1 extensions aim to provide deterministic Ethernet behavior for converged networks. |
| OPC UA PubSub and field-level OPC UA | Standardized data models extend down toward the device level. |
| IEC 61499 | Event-driven function blocks (first published 2005) for distributed control applications. |
| Open and Linux-based controllers | Controllers running Linux or real-time operating systems with support for multiple languages and containers; open-source runtimes such as OpenPLC. |
| Virtual PLCs and software-defined automation | Control logic runs in virtual machines or containers on industrial servers. Real-time guarantees depend on configuration and hardware. |
| Open Process Automation | The Open Process Automation Forum (formed 2016) works toward the interoperable, standards-based O-PAS reference architecture for process control. |
| Advanced analytics and AI at the edge | Machine learning for predictive maintenance and quality, typically running outside the hard real-time control loop. |
| Digital twins and simulation | Virtual commissioning allows control code to be tested against simulated plants before deployment. |
| Cybersecurity maturity | Defense-in-depth, network segmentation, secure remote access, and software supply-chain management. |

---

### Visualizing the Evolution

#### Convergence of Technology Lineages

```mermaid
flowchart TD
    subgraph S1["Discrete / Sequential Lineage"]
        R1["Telegraph and telephone relays"] --> R2["Relay control panels"]
        R2 --> R3["Solid-state logic modules"]
    end
    subgraph S2["Continuous / Process Lineage"]
        P1["Mechanical governors"] --> P2["Pneumatic PID controllers"]
        P2 --> P3["Electronic analog 4-20 mA loops"]
    end
    subgraph S3["Computing Lineage"]
        C1["Punched media and NC machines"] --> C2["Minicomputers and DDC"]
        C2 --> C3["Microprocessors"]
    end
    R3 --> PLC["PLC (1968-1970)"]
    C3 --> PLC
    P3 --> DCS["DCS (1975)"]
    C3 --> DCS
    PLC --> NET["Networked PLC, SCADA, and HMI"]
    DCS --> NET
    NET --> I4["Industrial Ethernet, OPC UA, IIoT, edge, and virtualized control"]
```

#### Milestone Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1130 400" width="100%" role="img" aria-label="Timeline of industrial control milestones (svg_diagram)">
<title>Industrial Control Milestones Timeline (svg_diagram)</title>
<text x="565" y="30" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">Industrial Control Milestones Timeline (svg_diagram)</text>
<line x1="40" y1="200" x2="1100" y2="200" stroke="#888888" stroke-width="3" />
<line x1="70" y1="200" x2="70" y2="150" stroke="#888888" />
<circle cx="70" cy="200" r="6" fill="#2b7bd6" />
<text x="70" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1788</text>
<text x="70" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Watt flyball</text>
<text x="70" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">governor</text>
<line x1="136" y1="200" x2="136" y2="250" stroke="#888888" />
<circle cx="136" cy="200" r="6" fill="#2b7bd6" />
<text x="136" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1804</text>
<text x="136" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Jacquard loom</text>
<text x="136" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">punched cards</text>
<line x1="202" y1="200" x2="202" y2="150" stroke="#888888" />
<circle cx="202" cy="200" r="6" fill="#2b7bd6" />
<text x="202" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1868</text>
<text x="202" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Maxwell:</text>
<text x="202" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">On Governors</text>
<line x1="268" y1="200" x2="268" y2="250" stroke="#888888" />
<circle cx="268" cy="200" r="6" fill="#2b7bd6" />
<text x="268" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1922</text>
<text x="268" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Minorsky PID</text>
<text x="268" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">theory</text>
<line x1="334" y1="200" x2="334" y2="150" stroke="#888888" />
<circle cx="334" cy="200" r="6" fill="#2b7bd6" />
<text x="334" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1942</text>
<text x="334" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Ziegler-Nichols</text>
<text x="334" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">tuning rules</text>
<line x1="400" y1="200" x2="400" y2="250" stroke="#888888" />
<circle cx="400" cy="200" r="6" fill="#2b7bd6" />
<text x="400" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1952</text>
<text x="400" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">MIT numerical</text>
<text x="400" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">control demo</text>
<line x1="466" y1="200" x2="466" y2="150" stroke="#888888" />
<circle cx="466" cy="200" r="6" fill="#2b7bd6" />
<text x="466" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1959</text>
<text x="466" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Computer-based</text>
<text x="466" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">process control</text>
<line x1="532" y1="200" x2="532" y2="250" stroke="#888888" />
<circle cx="532" cy="200" r="8" fill="#d6492b" />
<text x="532" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1969</text>
<text x="532" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Modicon 084</text>
<text x="532" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">first PLC</text>
<line x1="598" y1="200" x2="598" y2="150" stroke="#888888" />
<circle cx="598" cy="200" r="6" fill="#2b7bd6" />
<text x="598" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1975</text>
<text x="598" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">First DCS</text>
<text x="598" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">products</text>
<line x1="664" y1="200" x2="664" y2="250" stroke="#888888" />
<circle cx="664" cy="200" r="6" fill="#2b7bd6" />
<text x="664" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1979</text>
<text x="664" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Modbus</text>
<text x="664" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">protocol</text>
<line x1="730" y1="200" x2="730" y2="150" stroke="#888888" />
<circle cx="730" cy="200" r="6" fill="#2b7bd6" />
<text x="730" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1993</text>
<text x="730" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">IEC 61131-3</text>
<text x="730" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">languages</text>
<line x1="796" y1="200" x2="796" y2="250" stroke="#888888" />
<circle cx="796" cy="200" r="6" fill="#2b7bd6" />
<text x="796" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1996</text>
<text x="796" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">OPC (classic)</text>
<text x="796" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">interoperability</text>
<line x1="862" y1="200" x2="862" y2="150" stroke="#888888" />
<circle cx="862" cy="200" r="6" fill="#2b7bd6" />
<text x="862" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">c. 2000</text>
<text x="862" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Industrial</text>
<text x="862" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Ethernet</text>
<line x1="928" y1="200" x2="928" y2="250" stroke="#888888" />
<circle cx="928" cy="200" r="6" fill="#2b7bd6" />
<text x="928" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">c. 2008</text>
<text x="928" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">OPC UA</text>
<text x="928" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">released</text>
<line x1="994" y1="200" x2="994" y2="150" stroke="#888888" />
<circle cx="994" cy="200" r="6" fill="#2b7bd6" />
<text x="994" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">2010</text>
<text x="994" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Stuxnet</text>
<text x="994" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">discovered</text>
<line x1="1060" y1="200" x2="1060" y2="250" stroke="#888888" />
<circle cx="1060" cy="200" r="6" fill="#2b7bd6" />
<text x="1060" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">2011</text>
<text x="1060" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Industry 4.0</text>
<text x="1060" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">coined</text>

<text x="565" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Spacing is not to scale. The red marker denotes the first PLC.</text>

</svg>

---

### Comparison of Control Technology Generations

| Generation | Logic Implemented By | How Logic Is Changed | Diagnostics | Typical Limitation |
| --- | --- | --- | --- | --- |
| Mechanical (cams, governors) | Physical shapes and linkages | Replace or reshape parts | Visual inspection | Fixed function and wear |
| Relay panels | Wired electromechanical contacts | Rewire the panel | Meter and trace wiring | Size, labor, and no data handling |
| Pneumatic and analog controllers | Air or analog circuits | Adjust settings or replace instruments | Gauges and recorders | One instrument per loop |
| Solid-state logic modules | Hardwired electronic gates | Rewire modules | Limited indicators | Still hardwired |
| Early computer control | Stored program on a large computer | Software change by specialists | Computer diagnostics | Cost, fragility, and specialist dependence |
| PLC | Stored program in a rugged controller | Edit program, often online | Status LEDs, forcing, and monitoring | Vendor-specific platforms and limited early math |
| DCS | Distributed controllers with a shared database | Engineering configuration tools | Integrated alarms and trends | Historically closed and expensive |
| Networked PLC/SCADA | Programs plus supervisory software | Engineering software and downloads | Network-wide diagnostics | Security and integration complexity |
| Edge and virtualized control | Software on general-purpose or Linux platforms | CI/CD-style deployment and orchestration | Rich telemetry | Real-time assurance, lifecycle, and security management |

---

### Enduring Design Legacies

| Modern Convention | Historical Origin |
| --- | --- |
| Ladder diagram | Relay schematics familiar to electricians |
| Normally open and normally closed contact symbols | Relay and pushbutton contact types |
| Seal-in/latching logic | Relay start/stop circuits |
| Scan cycle execution model | Sequential hardware-limited processors that evaluated logic in a repeating loop |
| Modular I/O with optical isolation | Requirements to survive noisy plant environments and permit fast replacement |
| 24 VDC field power and 120/240 VAC I/O options | Compatibility with existing field device voltages |
| 4–20 mA analog signals | Electronic instrumentation standards derived from pneumatic practice |
| Online edit and force functions | Maintenance practice of testing circuits live in relay panels |
| Retentive memory | Need to resume process state after power loss |
| Long installed lifecycles | Capital equipment expected to operate for decades; legacy systems of 20–30 years in service are common [Inference: lifecycle varies widely by industry] |

---

### Common Misconceptions

- **"PLCs were invented to replace computers."** They were designed to replace relay and hardwired logic panels, and the target users were plant electricians and technicians.
- **"Ladder logic is obsolete."** Ladder remains widely used because of maintainability and workforce familiarity, even though other IEC 61131-3 languages and general-purpose languages are used alongside it.
- **"The DCS and PLC are entirely different technologies."** Their origins differ, but modern products overlap substantially in capability, and the difference is increasingly one of architecture and application rather than basic technology.
- **"Control systems were always networked."** Early systems were isolated, and security designs based on isolation do not transfer to connected environments.
- **"Newer always means replacing the old."** Brownfield plants often integrate several generations of equipment simultaneously, so gateways, protocol converters, and phased migrations are standard practice.

---

### Practical Takeaways for Engineers

- Understanding relay logic helps when reading legacy schematics and reverse-engineering older machines that are being migrated to PLCs.
- Knowledge of 4–20 mA and pneumatic ranges helps when commissioning or troubleshooting older instrumentation that coexists with modern I/O.
- Recognizing vendor-specific legacy protocols (for example, serial Modbus and proprietary highway networks) is necessary for integration projects.
- Awareness of IEC 61131-3 edition differences helps when porting code between platforms, because dialect and edition differences can change behavior.
- Historical security assumptions (isolation, trust, and obscurity) should be re-examined for any system that has been connected to wider networks.

---

**Conclusion**

Industrial control evolved from mechanical self-regulation, through electrical relay logic and pneumatic/analog process instruments, to programmable digital controllers that merged the strengths of each lineage. The PLC emerged from a concrete manufacturing need: replacing relay panels that were costly to modify. It succeeded by adopting familiar conventions (ladder logic, rugged modular I/O) while offering reprogrammability and diagnostics. Subsequent decades added networking, standardized programming languages, safety and security frameworks, and software-defined architectures. Many conventions from earlier eras persist in current practice, which is why historical knowledge remains practical for design, maintenance, and migration work. Specific behaviors, features, and dates may vary by vendor, product generation, and source.

**Related Topics**

- Relay Ladder Logic and Electrical Schematic Reading
- PLC Hardware Architecture and the Scan Cycle
- IEC 61131-3 Programming Languages
- Distributed Control Systems vs. PLCs
- SCADA and HMI Fundamentals
- Fieldbus and Industrial Ethernet Protocols
- Analog Signals and Instrumentation Standards (4–20 mA, HART)
- PID Control Fundamentals and Tuning Methods
- Functional Safety and Safety PLCs
- Industrial Cybersecurity (ISA/IEC 62443)
- OPC UA and Industrial Data Integration
- Industry 4.0, Edge Computing, and Virtual PLCs
- Legacy System Migration Strategies