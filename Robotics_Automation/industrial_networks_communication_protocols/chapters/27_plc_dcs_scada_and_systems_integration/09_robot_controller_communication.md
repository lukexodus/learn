## Robot Controller Communication


### Introduction and Scope

An industrial **robot controller** is a dedicated real-time computer that runs the robot program, plans and interpolates motion, closes the servo loops of the manipulator axes, and enforces robot-level safety. It rarely works alone. In a production cell it exchanges data with several other systems:

- A **PLC** (Programmable Logic Controller) or **DCS** (Distributed Control System) that sequences the cell.
- **SCADA** (Supervisory Control and Data Acquisition), **MES** (Manufacturing Execution System), and historian systems that supervise and record production.
- Vision systems, force/torque sensors, conveyors, grippers, and other peripherals.
- Safety devices such as emergency stops, light curtains, and safety PLCs.
- Engineering and offline-programming tools.

Robot controller communication covers every channel these systems use: hardwired signals, fieldbus I/O, message and socket interfaces, real-time external motion interfaces, and vertical integration protocols.

**Key Points**

- Robot communication is layered: hardwired safety and handshake signals, cyclic fieldbus I/O, acyclic or message data, real-time external motion streams, and supervisory protocols. Each layer has a different timing and risk profile.
- The robot controller is usually the **device (adapter/slave)** of the PLC, but it can also act as **controller (scanner/master)** for peripherals. Check the role before configuring.
- Vendor interfaces differ (FANUC, KUKA, ABB, Yaskawa, Universal Robots). Their **concepts** map to each other even though the names, options, and ports do not.
- Pose data is the largest source of integration bugs. Units, Euler-angle conventions, frame definitions, and byte order differ between vendors and between PLC platforms.
- Safety functions must not depend on the standard communication channel. Real-time external motion must be bounded by the robot's own limits and watchdogs.
- Timings, option names, ports, and cycle times in this material are indicative. They depend on controller generation, software version, installed options, and licensing, so verify them against vendor documentation.

---

### Robot Controller Architecture

A modern robot controller typically contains the following functional blocks:

| Block | Function | Communication Relevance |
| --- | --- | --- |
| Communication/I/O interface | Fieldbus stacks, Ethernet sockets, discrete I/O | Entry point for PLC, vision, and SCADA data |
| Program interpreter | Executes vendor language (TP/KAREL, KRL, RAPID, INFORM, URScript) | Reads inputs, writes outputs, opens sockets, calls handlers |
| Motion planner / interpolator | Trajectory generation, inverse kinematics, blending | Accepts target poses or external corrections |
| Servo and axis control | Current, velocity, and position loops for each joint | Closed inside the controller; not normally exposed to the network |
| Safety controller | Emergency stop, safeguard stops, speed and position monitoring | Hardwired and safety-network inputs and outputs |
| Teach pendant / HMI | Manual operation, mode selection, diagnostics | Mode switch (manual/automatic) gates which channels may command motion |

The robot's servo loops are normally closed entirely inside the controller, at a much higher rate than any external interface. External systems therefore supply **setpoints, corrections, or program-level commands**, not current or velocity loop references.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 490" width="760" height="490" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Robot Controller Communication Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="490" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Robot Controller Communication Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="380" y="66" text-anchor="middle" fill="#111111" font-weight="bold">SCADA / MES / Historian / Analytics</text>
<text x="380" y="84" text-anchor="middle" fill="#111111" font-size="12">OPC UA, MQTT, REST (non real-time)</text>
<rect x="40" y="124" width="320" height="60" rx="6" fill="#e6f4ea" stroke="#2b8a3e" />
<text x="200" y="149" text-anchor="middle" fill="#111111" font-weight="bold">PLC / DCS Cell Controller</text>
<text x="200" y="168" text-anchor="middle" fill="#111111" font-size="12">Sequencing, interlocks, job requests</text>
<rect x="400" y="124" width="320" height="60" rx="6" fill="#fff4e5" stroke="#e8590c" />
<text x="560" y="149" text-anchor="middle" fill="#111111" font-weight="bold">Vision / Sensor / External Motion PC</text>
<text x="560" y="168" text-anchor="middle" fill="#111111" font-size="12">Offsets, corrections, streamed targets</text>
<line x1="200" y1="94" x2="200" y2="124" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<line x1="560" y1="94" x2="560" y2="124" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<rect x="40" y="214" width="680" height="40" rx="20" fill="#fff9db" stroke="#f08c00" />
<text x="380" y="231" text-anchor="middle" fill="#111111" font-weight="bold">Cell network</text>
<text x="380" y="247" text-anchor="middle" fill="#111111" font-size="12">PROFINET | EtherNet/IP | EtherCAT | Modbus TCP | UDP/TCP sockets | OPC UA</text>
<line x1="200" y1="184" x2="200" y2="214" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<line x1="560" y1="184" x2="560" y2="214" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<rect x="40" y="284" width="680" height="130" rx="8" fill="#f8f9fa" stroke="#495057" stroke-width="2" />
<text x="60" y="303" fill="#111111" font-weight="bold">Robot Controller</text>
<rect x="52" y="316" width="124" height="80" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="114" y="344" text-anchor="middle" fill="#111111" font-weight="bold">Comms Interface</text>
<text x="114" y="364" text-anchor="middle" fill="#111111" font-size="11">Fieldbus, UDP/TCP</text>
<rect x="186" y="316" width="124" height="80" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="248" y="344" text-anchor="middle" fill="#111111" font-weight="bold">Interpreter</text>
<text x="248" y="364" text-anchor="middle" fill="#111111" font-size="11">Vendor program</text>
<rect x="320" y="316" width="124" height="80" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="382" y="344" text-anchor="middle" fill="#111111" font-weight="bold">Motion Planner</text>
<text x="382" y="364" text-anchor="middle" fill="#111111" font-size="11">Interpolation, IK</text>
<rect x="454" y="316" width="124" height="80" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="516" y="344" text-anchor="middle" fill="#111111" font-weight="bold">Servo Control</text>
<text x="516" y="364" text-anchor="middle" fill="#111111" font-size="11">Axis loops, drives</text>
<rect x="588" y="316" width="124" height="80" rx="6" fill="#ffe3e3" stroke="#c92a2a" />
<text x="650" y="344" text-anchor="middle" fill="#111111" font-weight="bold">Safety Logic</text>
<text x="650" y="364" text-anchor="middle" fill="#111111" font-size="11">E-stop, limits, SLS</text>
<line x1="380" y1="254" x2="380" y2="284" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<rect x="40" y="444" width="150" height="34" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="115" y="466" text-anchor="middle" fill="#111111">Teach Pendant</text>
<rect x="215" y="444" width="200" height="34" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="315" y="466" text-anchor="middle" fill="#111111">Manipulator + Encoders</text>
<rect x="440" y="444" width="130" height="34" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="505" y="466" text-anchor="middle" fill="#111111">Tool / Gripper I/O</text>
<rect x="595" y="444" width="125" height="34" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="657" y="466" text-anchor="middle" fill="#111111">E-stop / Guarding</text>
<line x1="115" y1="414" x2="115" y2="444" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<line x1="315" y1="414" x2="315" y2="444" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<line x1="505" y1="414" x2="505" y2="444" stroke="#444444" stroke-width="2" marker-end="url(#rarr)" />
<line x1="657" y1="414" x2="657" y2="444" stroke="#c92a2a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#rarr)" />
<text x="380" y="486" text-anchor="middle" fill="#333333" font-size="11">Dashed red: safety circuit, independent of the standard network channel.</text>
</svg>

---

### Communication Layers

| Layer | Mechanism | Typical Update (indicative) | Typical Use |
| --- | --- | --- | --- |
| L0 Hardwired | Dry contacts, 24 V DC I/O, safety relays | Limited by contact and scan time | E-stop, guard stop, enable, last-resort interlocks |
| L1 Cyclic fieldbus I/O | PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, DeviceNet, PROFIBUS | 2–32 ms | Job select, start/stop, status, small data blocks |
| L2 Acyclic / explicit data | CIP explicit messages, PROFINET record data, Modbus registers, SDO | 10 ms to seconds | Parameters, recipes, position registers |
| L3 Message / socket | Custom TCP or UDP | 1–100 ms | Vision offsets, dynamic targets, ASCII or XML commands |
| L4 Real-time external motion | ABB EGM, KUKA RSI, FANUC Stream Motion, UR RTDE/servoj | 2–16 ms cycle | Sensor-guided motion, path correction, offline-planned streaming |
| L5 Vertical integration | OPC UA, MQTT, REST/HTTPS | 100 ms to seconds | Dashboards, MES, analytics, remote monitoring |

The design question is which layer is appropriate for each data item. A common rule: **commands that affect safety or machine state go on L0/L1 with explicit handshakes, bulky or non-critical data goes on L2/L3, and analytics go on L5.**

---

### Discrete Signals and Handshake Interfaces

#### Standard Cell Interface Signals

Most robot cells exchange a minimal set of signals regardless of vendor. The names below are generic.

| Direction | Signal | Meaning |
| --- | --- | --- |
| PLC → Robot | Enable / Drives enable | Permission to power the drives and move |
| PLC → Robot | Start / Cycle start | Starts or resumes program execution |
| PLC → Robot | Stop / Hold | Controlled pause |
| PLC → Robot | Fault reset | Clears resettable faults (rising edge) |
| PLC → Robot | Job number + strobe | Selects the program or task |
| PLC → Robot | Heartbeat | Toggling bit proving PLC is alive |
| Robot → PLC | Ready / Command enabled | Robot can accept commands |
| Robot → PLC | Running / Busy | Program or job is executing |
| Robot → PLC | Fault / Warning | Error or warning present |
| Robot → PLC | At home | Robot is in the home position |
| Robot → PLC | Job ack / Done | Handshake feedback |
| Robot → PLC | Mode (manual/auto) | Operating mode and pendant state |
| Robot → PLC | Heartbeat | Toggling bit proving robot is alive |

#### Example: FANUC UOP Signals

FANUC controllers expose a **UOP** (User Operator Panel) signal set, mapped to fieldbus I/O, which lets a PLC drive the robot as if it were an operator panel. Signals marked with `*` are active-low (normally closed) and must be held TRUE for operation.

| Inputs (PLC → Robot) | Meaning |
| --- | --- |
| `*IMSTP` | Immediate stop |
| `*HOLD` | Hold (pause) |
| `*SFSPD` | Safe speed |
| `CSTOPI` | Cycle stop |
| `FAULT_RESET` | Reset faults |
| `START` | Start program |
| `HOME` | Return to home |
| `ENBL` | Enable motion |
| `RSR1–RSR8` / `PNS1–PNS8` | Robot service request / Program number select |
| `PNSTROBE` | Strobe for PNS |
| `PROD_START` | Production start |

| Outputs (Robot → PLC) | Meaning |
| --- | --- |
| `CMDENBL` | Command enabled |
| `SYSRDY` | System ready |
| `PROGRUN` | Program running |
| `PAUSED` | Program paused |
| `HELD` | Hold active |
| `FAULT` | Fault present |
| `ATPERCH` | At perch (home) position |
| `TPENBL` | Teach pendant enabled |
| `BATALM` | Battery alarm |
| `BUSY` | Busy |
| `ACK1–ACK8` / `SNO1–SNO8` | Acknowledge / Selected program number |
| `SNACK` | Signal-number acknowledge |

Details depend on controller generation and system configuration. In particular, the pendant enable switch and the controller's remote-mode configuration determine whether UOP commands are accepted.

#### Four-Phase Handshake

A **four-phase (return-to-zero) handshake** is the most robust pattern for job selection because each edge is acknowledged:

1. The PLC places the job number on the data bits and raises **Strobe**.
2. The robot latches the job number, clears any stale Done flag, and raises **Ack**.
3. The PLC sees Ack and drops **Strobe**.
4. The robot sees Strobe low and drops **Ack**, then executes the job and raises **Done** on completion.

```mermaid
sequenceDiagram
    participant P as PLC
    participant R as Robot Controller
    P->>R: Job number valid, Strobe = 1
    R->>R: Latch job number, clear Done
    R-->>P: Ack = 1, Busy = 1
    P->>R: Strobe = 0
    R-->>P: Ack = 0
    R->>R: Execute job program
    R-->>P: Done = 1, Busy = 0
    P->>R: Execute request removed
    R-->>P: Done = 0 on next job accept
```

**Handshake latency estimate.** Each signal edge must pass through the sender's scan, the network update, and the receiver's scan. A worst-case estimate is:

$$T_{hs} \approx n_{edges}\,\left(T_{scan,tx} + T_{net} + T_{scan,rx}\right)$$

**Example**

With a PLC scan of 10 ms, a network update of 8 ms, and a robot logic scan of 8 ms, each edge costs about 26 ms in the worst case. Four edges give $T_{hs} \approx 104$ ms. This is acceptable for job selection but should be included in cycle time calculations for fast pick-and-place.

#### Robot Operating State Model

```mermaid
stateDiagram-v2
    [*] --> PoweredOff
    PoweredOff --> MotorsOff : Controller boot complete
    MotorsOff --> Ready : Enable + no fault + auto mode
    Ready --> Running : Start with program loaded
    Running --> Held : Hold or cycle stop
    Held --> Running : Start or resume
    Running --> Ready : Program complete
    Running --> Faulted : Fault detected
    Held --> Faulted : Fault detected
    Ready --> Faulted : Fault detected
    Running --> EStop : Emergency stop
    Held --> EStop : Emergency stop
    Ready --> EStop : Emergency stop
    EStop --> MotorsOff : E-stop released + reset
    Faulted --> MotorsOff : Fault reset
```

---

### Fieldbus and Industrial Ethernet Integration

#### Roles

| Role | Description | Typical Use |
| --- | --- | --- |
| Robot as device (adapter / slave) | PLC is the master or scanner and exchanges a fixed I/O image with the robot | Most common: job select, status, small data |
| Robot as controller (scanner / master) | Robot reads and writes remote I/O modules and devices directly | Grippers, tool changers, vision triggers, remote I/O islands |
| Dual role | Robot is a device toward the PLC and a controller toward peripherals | Complex cells with local peripherals |
| Internal bus | Vendor-internal bus between controller and drives | Not normally exposed; some controllers use EtherCAT internally [vendor dependent] |

#### Protocol Summary

| Protocol | Robot Interface | Configuration File | Notes |
| --- | --- | --- | --- |
| PROFINET | Robot as I/O device (and in some options as controller) | GSDML | Typical update 4–32 ms for RT. PROFIsafe available for safe I/O |
| EtherNet/IP | Robot as adapter (Class 1 implicit I/O) or scanner | EDS | Configure RPI (Requested Packet Interval) and assembly instances. Multicast needs IGMP snooping |
| EtherCAT | Robot as slave through an option or gateway, or as master for peripherals [vendor dependent] | ESI | Highly deterministic; suited to tight machine integration |
| Modbus TCP | Robot as server (register map) or client | None, vendor register map | Simple and universal, no real-time guarantee |
| CC-Link IE | Robot as station on the network | CSP+ | Common with Mitsubishi and Asian-market controllers |
| DeviceNet / PROFIBUS DP | Legacy fieldbus modules | EDS / GSD | Found on older installations, often via embedded modules (for example Anybus-based) |
| OPC UA | Robot as server | Information model | Vertical integration, not cyclic cell I/O |

#### Cyclic Data Design

- **Keep the image small and fixed.** A typical robot I/O image is 16–128 bytes in each direction. Group bits into status/control words and numeric values into registers.
- **Reserve space.** Allocate spare words so future signals do not change the layout and force re-validation.
- **Consistent data.** Multi-word values (for example a 32-bit REAL position) must be read atomically. Use the platform's consistency mechanism or add a handshake and a counter.
- **Byte and word order.** Siemens platforms are big-endian. Rockwell and many robot controllers are little-endian. Some Modbus devices swap the 16-bit words of 32-bit values. Verify the layout with a known test value, such as `1.0` in IEEE 754, which is `0x3F800000`.
- **Heartbeat.** Include a toggling bit or counter in each direction, and monitor it on both sides with a timeout.
- **Separate safe and standard data.** Use a distinct safety connection (PROFIsafe, CIP Safety, FSoE) for safety functions.

**Example**

For an EtherNet/IP robot with a 20 ms RPI and a timeout multiplier of 4, the connection times out after $20 \times 4 = 80$ ms without packets. The robot then applies its configured communication-loss reaction. Set the multiplier from the process need, not the default.

#### PROFINET Specifics

- Assign the device name before the IO controller can find the robot. The name must match the engineered configuration.
- The robot's GSDML defines modules and submodules (for example 16-byte input and 16-byte output). The modules in the PLC project must match the robot's configured I/O size.
- Update time is the product of the send clock and the reduction ratio. Choose a value the robot can sustain, because robot controllers often scan I/O more slowly than a servo drive.

#### EtherNet/IP Specifics

- The PLC opens a Class 1 implicit connection to the robot's Assembly instances (input, output, configuration).
- Use **unicast** where supported, or enable IGMP snooping with a querier for multicast.
- Explicit messaging (CIP get/set) is appropriate for occasional parameter access, not cyclic data.

---

### Vendor Interfaces

Names and options vary by controller generation and licensing. The table shows representative interfaces.

| Vendor | Controller Examples | Programming Language | Cyclic I/O | Message / Socket | External Motion | Remote Management |
| --- | --- | --- | --- | --- | --- | --- |
| FANUC | R-30iB Plus family | TP, KAREL | EtherNet/IP, PROFINET, DeviceNet, CC-Link | Socket Messaging, KAREL sockets | Stream Motion, Remote Motion Interface (RMI) | Web server, OPC UA option |
| KUKA | KR C4, KR C5 | KRL | PROFINET, EtherNet/IP, EtherCAT (options) | EKI (Ethernet KRL Interface) | RSI (Robot Sensor Interface), mxAutomation | OPC UA option, WorkVisual |
| ABB | IRC5, OmniCore | RAPID | PROFINET, EtherNet/IP, DeviceNet | RAPID sockets (PC Interface option) | EGM (Externally Guided Motion) | Robot Web Services (REST), PC SDK, OPC UA option |
| Yaskawa | YRC1000 family | INFORM | EtherNet/IP, PROFINET, MECHATROLINK | HSES (High-Speed Ethernet Server, UDP) | MotoPlus applications | MotoCom SDK |
| Universal Robots | CB3, e-Series, UR20/UR30 | URScript, PolyScope | Modbus TCP, EtherNet/IP, PROFINET (e-Series) | URScript sockets, Dashboard Server | RTDE, `servoj`, External Control URCap | Dashboard Server, RTDE, XML-RPC |

Other vendors (Mitsubishi MELFA, Denso, Stäubli, Kawasaki, Epson, Comau, and others) provide equivalent categories: fieldbus options, Ethernet socket or command interfaces, and an SDK or real-time interface for external control.

#### ABB

- **RAPID sockets** (`SocketCreate`, `SocketBind`, `SocketListen`, `SocketAccept`, `SocketSend`, `SocketReceive`) let a RAPID task act as a TCP server or client. They require the PC Interface option.
- **EGM** exchanges UDP messages encoded with Google Protocol Buffers. Typical modes are position guidance, path correction, and stream-only monitoring. Update periods down to a few milliseconds are typical [controller dependent].
- **Robot Web Services (RWS)** is a REST API. IRC5 controllers use RWS 1.x and OmniCore uses RWS 2.0 over HTTPS, so the endpoint paths and authentication differ between the two. The API can read and write RAPID data, manage controller state, and subscribe to events.
- **PC SDK** is a .NET library for IRC5 PC-side applications.

#### KUKA

- **EKI** is an XML-oriented Ethernet interface callable from KRL. Each connection is defined in an XML configuration file, and KRL functions read and write structured data.
- **RSI** is a cyclic, XML-over-UDP exchange. The robot sends its state, including an interpolation-cycle counter `IPOC`. The server must reply within the cycle with corrections and the same `IPOC`. The cycle is typically 4 ms or 12 ms depending on controller and configuration.
- **mxAutomation** lets a PLC command the robot through function blocks without writing KRL for each move, which suits PLC-centric architectures.

#### FANUC

- **Socket Messaging** maps TP program messages to server and client tags. **KAREL** programs can also open sockets for custom protocols.
- **Stream Motion** (the J519 UDP protocol) streams joint targets at a fixed cycle, typically 8 ms [verify per controller and software version].
- **RMI** provides a TCP/JSON-style remote command interface for motion instructions.
- UOP signals (see above) remain the primary PLC-to-robot interface for production start and program selection.

#### Yaskawa

- **HSES** uses UDP (command port commonly 10040, file port commonly 10041) for reading and writing variables, controlling servo power, and starting jobs.
- **MotoPlus** allows C applications to run on the controller for custom real-time interfaces. **MotoCom** provides PC-side libraries.

#### Universal Robots

| Interface | Port | Purpose |
| --- | --- | --- |
| Dashboard Server | TCP 29999 | Text commands: power on, brake release, load/play/stop program, safety status |
| Primary interface | TCP 30001 | Robot state stream and URScript input |
| Secondary interface | TCP 30002 | Robot state stream and URScript input |
| Real-time interface | TCP 30003 | Legacy real-time state and script input |
| RTDE | TCP 30004 | Registered variable exchange; up to 125 Hz (CB3) or 500 Hz (e-Series) |
| Interpreter mode | TCP 30020 | Statement-by-statement URScript execution [software-version dependent] |

The Dashboard Server has no authentication in its default configuration. Restrict access by network design (see Cybersecurity).

---

### Real-Time External Motion Control

#### Concept

External motion interfaces let an outside computer influence the robot path **cyclically**. Typical use cases:

- Vision-guided correction (weld seam tracking, adhesive dispensing, conveyor tracking).
- Force-controlled or compliant tasks (polishing, insertion).
- Streaming trajectories from an external planner, such as ROS, a CAM system, or a digital twin.

The robot controller remains responsible for the servo loops, dynamics limits, and safety. The external system provides targets or corrections at each cycle.

| Mode | External Provides | Robot Provides | Example |
| --- | --- | --- | --- |
| Position streaming | Absolute joint or Cartesian target each cycle | State feedback | EGM position guidance, Stream Motion, `servoj` |
| Path correction | Offset relative to a programmed path | State feedback | EGM path correction, RSI `RKorr` |
| State streaming only | Nothing (read-only) | Actual pose, joint, I/O data | RTDE read, RSI monitor |

```mermaid
sequenceDiagram
    participant S as External Server or Vision PC
    participant C as Robot Communication Task
    participant M as Motion Interpolator
    participant D as Servo Drives
    C->>S: State packet (pose, joints, cycle counter)
    S->>S: Compute correction or next target
    S-->>C: Command packet (target or offset, same counter)
    C->>M: Apply within limits and filter
    M->>D: Interpolated joint setpoints
    Note over C,S: If no valid packet in the deadline, the robot stops or holds per configuration
```

#### Latency, Jitter, and Stability

The round trip includes server processing, network transit, and the robot's communication task. A latency $\tau$ at Cartesian speed $v$ produces a dynamic position error:

$$\Delta x = v\,\tau$$

**Example (conveyor tracking)**

With a conveyor at $v = 0.3$ m/s and 50 ms of uncompensated vision latency, the error is $\Delta x = 0.3 \times 0.05 = 15$ mm. The standard remedy is to **latch an encoder value at image capture** and compute the pick position from the encoder delta, rather than relying on message timing.

For a corrective loop that treats the robot as a velocity-commanded axis, $\dot{x}(t) = K\,\big(r - x(t-\tau)\big)$, the loop is stable only if:

$$K\,\tau < \frac{\pi}{2}$$

With $\tau = 40$ ms, the proportional gain must stay below $\pi/(2 \times 0.04) \approx 39\ \text{s}^{-1}$, and a practical design uses a much smaller value. This simplified model ignores robot dynamics and filtering.

**Bandwidth.** A 250 Hz stream with 200-byte packets in each direction needs $250 \times 200 \times 8 = 400$ kbit/s per direction. Bandwidth is rarely the limiting factor. **Jitter and packet loss are.**

#### Protection Measures for External Motion

- **Watchdog and deadline.** The robot should stop or hold if packets are missing or late. Configure the allowed number of missed cycles.
- **Correction limits.** Bound the maximum correction per cycle and cumulatively, for example in mm and degrees.
- **Filtering.** Apply low-pass or rate limiting in the controller so noisy sensor data does not produce jerk.
- **Frame validation.** Check that the target frame and tool definition match between the robot and the external system.
- **Speed limits.** Use reduced speed during commissioning, and keep the robot's safety speed monitoring active.
- **Determinism of the host.** The external PC should run a real-time-capable scheduler or a dedicated process. A general-purpose OS can produce jitter spikes [Inference: magnitude depends on load and configuration].
- **Dedicated network path.** Use a dedicated NIC or VLAN for the stream and keep supervisory traffic off it.

---

### Vertical Integration: SCADA, MES, and DCS

**SCADA and MES.** Supervisory systems should read robot data through the PLC or a dedicated gateway rather than polling the robot directly in a tight loop. Typical data includes:

- Operating state and mode.
- Fault codes and alarm history.
- Cycle counts and cycle time.
- Program name, tool and payload data.
- Axis loads, temperatures, and energy for condition monitoring.

**OPC UA.** Several vendors offer OPC UA servers as options, and availability varies by controller and licence. The **OPC UA Companion Specification for Robotics** (OPC 40010-1, Vertical Integration) defines a standard information model for robot identity, state, and events. A further part covering a control interface has been in development [Unverified: release status and vendor support]. Using a standard model reduces custom mapping for each vendor.

**MQTT and REST.** For IIoT and analytics, edge gateways typically translate robot data into MQTT topics (with TLS) or consume vendor REST APIs. Keep these on the supervisory side of a firewall.

**DCS.** Robots appear in DCS environments mainly in packaging, palletizing, and laboratory automation. The robot is typically integrated as a **packaged unit** with a standard I/O image (start, stop, mode, fault, job) mapped into a DCS control module with interlocks and alarms. Time-stamped sequence-of-events data helps correlate robot faults with process events.

**Time synchronization.** Use NTP or PTP so robot logs, PLC events, and SCADA alarms share a common time base for troubleshooting.

---

### ROS and ROS 2 Integration

ROS (Robot Operating System) and ROS 2 provide drivers and motion-planning tools (for example MoveIt) that are often used for flexible cells, research, and vision-guided applications.

| Element | Description |
| --- | --- |
| Driver | A vendor- or community-supplied node that translates ROS messages to the robot's interface (for example RTDE or `servoj` for UR, EGM for ABB, RSI for KUKA, a MotoPlus-based driver for Yaskawa, Stream Motion for FANUC). Maturity varies by vendor and driver |
| `ros2_control` | Hardware abstraction layer with controllers that send joint commands to a hardware interface at a fixed rate |
| Joint trajectory controller | Receives a trajectory and streams interpolated setpoints |
| MoveIt | Motion planning, collision checking, inverse kinematics |
| DDS middleware | Publish/subscribe transport used by ROS 2; discovery and QoS settings affect network behavior |

**Integration guidance**

- Treat the ROS PC as an **external motion server** (see above), with the same watchdog, limit, and network considerations.
- ROS 2 DDS discovery can generate multicast traffic. Constrain it with domain IDs, QoS, and VLANs so it does not flood the cell network.
- The PLC should retain control of **cell sequencing and safety**. The ROS system requests tasks and reports results through a defined handshake.
- ROS does not provide functional safety. Safety remains in the robot safety controller and the safety PLC.

---

### Data Representation

#### Pose Conventions

| Vendor | Position Units | Orientation Representation |
| --- | --- | --- |
| FANUC | mm | W, P, R in degrees (rotations about X, Y, Z) |
| KUKA | mm | A, B, C in degrees (A about Z, B about Y, C about X) |
| ABB | mm | Quaternion $q_1..q_4$ (Euler conversion available in RAPID) |
| Yaskawa | mm (or pulse in some variable types) | Rx, Ry, Rz in degrees (type and convention depend on variable format) |
| Universal Robots | m | Rotation vector (axis-angle) $r_x, r_y, r_z$ in radians |

Conventions depend on controller software and configuration. Confirm them with a known pose before using them in production.

#### Rotation Mathematics

The KUKA ABC convention composes rotations as:

$$R = R_z(A)\,R_y(B)\,R_x(C)$$

A UR rotation vector $\mathbf{r}$ has angle $\theta = \lVert \mathbf{r} \rVert$ and axis $\hat{\mathbf{k}} = \mathbf{r}/\theta$. The rotation matrix follows from the Rodrigues formula:

$$R = I + \sin\theta\,[\hat{\mathbf{k}}]_\times + (1-\cos\theta)\,[\hat{\mathbf{k}}]_\times^{2}$$

where $[\hat{\mathbf{k}}]_\times$ is the skew-symmetric cross-product matrix of $\hat{\mathbf{k}}$.

**Example**

For $\mathbf{r} = [0,\ \pi,\ 0]$, the angle is $\theta = \pi$ about the Y axis, so $R = \mathrm{diag}(-1,\ 1,\ -1)$. The tool Z axis (third column) becomes $[0,\ 0,\ -1]$, pointing straight down in the base frame. This is a common "tool pointing down" orientation for UR robots.

#### Frame Chains

The pose of a workpiece feature in the robot base frame is the product of homogeneous transforms:

$${}^{B}T_{P} = {}^{B}T_{C}\,{}^{C}T_{P}$$

where $B$ is the robot base frame, $C$ is the camera (or fixture) frame, and $P$ is the part feature. Wrong or stale hand-eye calibration, tool center point (TCP), or user-frame data is a common cause of consistent offsets in vision-guided cells.

#### Other Data Details

- **Units:** agree on mm vs m and degrees vs radians for every interface, and document them in the interface specification.
- **Scaling:** fieldbus integer registers often carry scaled values (for example 0.01 mm per count). Keep scaling factors in one place.
- **Joint conventions:** joint zero positions and sign conventions can differ between the robot and offline simulation models.
- **Strings and arrays:** check encoding, null termination, and maximum length for recipe or message exchange.

---

### Functional Safety and Standards

**Standards.** Robot and cell safety draws on several families of standards:

- **ISO 10218-1** (robots) and **ISO 10218-2** (robot systems and integration). The revised editions were published in 2025 and incorporate requirements for collaborative operation that were previously in ISO/TS 15066 [verify edition and scope against the current standard].
- **ISO 13849-1** and **IEC 62061** for safety-related control system performance (Performance Level, SIL).
- **IEC 61508** for functional safety of electrical/electronic/programmable electronic systems.
- **IEC 62443** for industrial cybersecurity.

**Collaborative operation modes** commonly referenced: safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting.

**Robot safety functions** are implemented in vendor safety controllers, for example FANUC DCS (Dual Check Safety), KUKA SafeOperation, ABB SafeMove, Yaskawa FSU, and the UR safety system. Typical functions are axis and Cartesian position limits, speed limits, tool orientation limits, and safe stop reactions.

**Safety communication.**

| Protocol | Network | Use |
| --- | --- | --- |
| PROFIsafe | PROFINET, PROFIBUS | Robot as F-Device exchanging safe signals with an F-CPU |
| CIP Safety | EtherNet/IP | Safe connections between safety controllers and the robot |
| FSoE | EtherCAT | Safe container in process data |
| Hardwired dual-channel | Terminals | Emergency stop, guard door, enabling device |

**Design rules**

- Treat emergency stop and guard interlocks as **independent of the standard network**. Hardwired dual-channel circuits remain common.
- Use safe communication for functions such as safeguard stop, safely limited speed requests, and zone selection when the safety architecture requires it.
- Validate safety parameters, addresses, watchdog times, and checksums. Changes require re-validation and documentation.
- External motion streams must not bypass robot safety limits. Test that speed and position limits still trigger when the external system sends an out-of-range target.
- Account for **reaction time**: safety network watchdog, robot stop time, and stopping distance form part of the risk assessment. Verify them by measurement, not by calculation alone.

---

### Network Design

- **Dedicated cell network.** Place the robot, PLC, vision, and peripherals on a managed, segmented network. Connect it to the plant network through a firewall or industrial DMZ.
- **Addressing.** Use a fixed IP plan. Reserve ranges for robots, PLCs, vision, HMIs, and engineering ports. Avoid DHCP for real-time devices.
- **Topology.** Line, star, or ring depending on the protocol. Use **MRP** (PROFINET) or **DLR** (EtherNet/IP) ring redundancy where continuity matters, and verify that recovery time is shorter than the robot's communication watchdog.
- **QoS.** Use IEEE 802.1p/DSCP priorities for real-time traffic. PROFINET RT frames use VLAN priority 6 by default.
- **Multicast.** Enable IGMP snooping and a querier for EtherNet/IP implicit connections and ROS 2 DDS discovery.
- **Cabling.** Use industrial shielded Ethernet cable and connectors, and keep it away from servo motor power cables. Robot cabling in dress packs and drag chains needs flex-rated cable and strain relief, because intermittent faults often come from cable fatigue.
- **Switch selection.** Use managed industrial switches with port mirroring, LLDP, and SNMP diagnostics.

**Common Ports and Frame Types** (defaults; verify in vendor documentation)

| Protocol | Transport |
| --- | --- |
| EtherNet/IP | TCP 44818 (explicit), UDP 2222 (implicit I/O) |
| PROFINET | EtherType 0x8892 (RT), UDP 34962–34964 (acyclic, RPC) |
| LLDP | EtherType 0x88CC |
| EtherCAT | EtherType 0x88A4 |
| Modbus TCP | TCP 502 |
| OPC UA | TCP 4840 (binary) |
| MQTT | TCP 1883 / 8883 (TLS) |
| UR Dashboard / RTDE | TCP 29999 / 30004 |
| Yaskawa HSES | UDP 10040 / 10041 |
| ABB EGM, KUKA RSI, FANUC Stream Motion | User- or vendor-configured UDP port |

---

### Cybersecurity

Robot controllers combine unauthenticated legacy interfaces with high physical risk, so network architecture is the primary defense.

- Apply **IEC 62443** zones and conduits. Place the robot cell in its own zone and allow only the required flows through a firewall (for example PLC → robot on the fieldbus port, SCADA gateway → robot OPC UA port).
- **Disable unused services**: remote file transfer, web servers, and demo ports. Change default credentials.
- Protect unauthenticated command interfaces such as the UR Dashboard Server and RTDE with network isolation, since they allow an attacker on the network to power on and start the robot.
- Use **OPC UA with signing and encryption** and certificate management rather than anonymous access.
- Control remote access (VPN with multi-factor authentication, session logging) and restrict who can switch operating mode.
- Maintain an inventory of controller software versions, options, and installed third-party applications. Apply patches under change control and test them on a spare or simulation system first.
- Back up programs, I/O configuration, and safety configuration, and store checksums so unauthorized modification can be detected.
- Physically protect switch ports and pendant ports. Mode keys and passwords matter because physical access can bypass network controls.

---

### Code Examples

#### PLC Side: Job Handshake Function Block (IEC 61131-3 Structured Text)

This function block implements the four-phase handshake. Signal names must be mapped to the robot's real I/O image.

```iecst
FUNCTION_BLOCK FB_RobotJob
VAR_INPUT
    xExecute    : BOOL;                 // Request level; rising edge starts a job
    iJobNo      : INT;                  // Requested job number
    xRbReady    : BOOL;                 // From robot: ready to accept a job
    xRbAck      : BOOL;                 // From robot: job number latched
    xRbDone     : BOOL;                 // From robot: job completed
    xRbFault    : BOOL;                 // From robot: fault active
    tHsTimeout  : TIME := T#2S;         // Handshake timeout (strobe/ack phases)
    tJobTimeout : TIME := T#60S;        // Maximum job duration
END_VAR
VAR_OUTPUT
    xBusy       : BOOL;
    xDone       : BOOL;
    xError      : BOOL;
    iErrorId    : INT;                  // 1 not ready, 2 ack timeout, 3 ack release timeout,
                                        // 4 robot fault, 5 job timeout
    iJobOut     : INT;                  // To robot: job number
    xStrobe     : BOOL;                 // To robot: job strobe
END_VAR
VAR
    eState      : INT := 0;
    rtExecute   : R_TRIG;
    fbTonHs     : TON;
    fbTonJob    : TON;
END_VAR

rtExecute(CLK := xExecute);
fbTonHs(IN := (eState = 10) OR (eState = 20), PT := tHsTimeout);
fbTonJob(IN := (eState = 30), PT := tJobTimeout);

CASE eState OF
    0:  // Idle: outputs are cleared once the request is removed
        xBusy := FALSE;
        xStrobe := FALSE;
        IF NOT xExecute THEN
            xDone := FALSE;
            xError := FALSE;
            iErrorId := 0;
        END_IF;
        IF rtExecute.Q THEN
            IF xRbReady AND NOT xRbFault THEN
                iJobOut := iJobNo;       // Data valid before strobe
                xStrobe := TRUE;
                xBusy := TRUE;
                eState := 10;
            ELSE
                xError := TRUE; iErrorId := 1; eState := 90;
            END_IF;
        END_IF;

    10: // Wait for acknowledge
        IF xRbAck THEN
            xStrobe := FALSE;
            eState := 20;
        ELSIF fbTonHs.Q THEN
            xStrobe := FALSE; xError := TRUE; iErrorId := 2; eState := 90;
        END_IF;

    20: // Wait for acknowledge to be released
        IF NOT xRbAck THEN
            eState := 30;
        ELSIF fbTonHs.Q THEN
            xError := TRUE; iErrorId := 3; eState := 90;
        END_IF;

    30: // Wait for completion
        IF xRbFault THEN
            xError := TRUE; iErrorId := 4; eState := 90;
        ELSIF xRbDone THEN
            xDone := TRUE; xBusy := FALSE; eState := 40;
        ELSIF fbTonJob.Q THEN
            xError := TRUE; iErrorId := 5; eState := 90;
        END_IF;

    40: // Done: hold result until the request is removed
        IF NOT xExecute THEN eState := 0; END_IF;

    90: // Error: hold until the request is removed
        xBusy := FALSE;
        xStrobe := FALSE;
        IF NOT xExecute THEN eState := 0; END_IF;
END_CASE;
```

**Notes**

- The robot must clear its `Done` output when it accepts a new job (at `Ack`). Otherwise a stale `Done` from the previous job can complete the new job immediately.
- The block evaluates `xRbDone` only in state 30, which guards against stale flags that were set before the handshake finished.
- A heartbeat monitor should run outside this block and force the cell into a safe state when the robot or PLC stops updating its counter.
- Production code also needs job-specific parameter exchange (for example a recipe number) and an abort path.

#### Robot Side: RAPID Socket Server (ABB)

This RAPID module accepts a TCP connection and executes numbered jobs on request. It requires the PC Interface option. Syntax is shown for IRC5/OmniCore RAPID and must be adapted to the project.

```rapid
MODULE SocketServer
    VAR socketdev serverSock;
    VAR socketdev clientSock;
    VAR string rxStr;
    VAR num nJob;
    VAR num iEq;
    VAR num iSemi;
    VAR bool bOk;

    PROC main()
        SocketCreate serverSock;
        SocketBind serverSock, "192.168.125.1", 5000;
        SocketListen serverSock;
        WHILE TRUE DO
            SocketAccept serverSock, clientSock, \Time:=WAIT_MAX;
            ServeClient;
            SocketClose clientSock;
        ENDWHILE
    ENDPROC

    PROC ServeClient()
        WHILE TRUE DO
            ! Protocol: "JOB=<n>;"  Reply: "ACK=<n>;" then "DONE=<n>;"
            SocketReceive clientSock \Str:=rxStr \Time:=5;
            iEq := StrFind(rxStr, 1, "=");
            iSemi := StrFind(rxStr, 1, ";");
            IF iEq < StrLen(rxStr) AND iSemi <= StrLen(rxStr) AND iSemi > iEq THEN
                bOk := StrToVal(StrPart(rxStr, iEq + 1, iSemi - iEq - 1), nJob);
            ELSE
                bOk := FALSE;
            ENDIF
            IF NOT bOk THEN
                SocketSend clientSock \Str:="ERR=BAD_FORMAT;";
            ELSE
                SocketSend clientSock \Str:="ACK=" + ValToStr(nJob) + ";";
                TEST nJob
                CASE 1:
                    Job1;
                CASE 2:
                    Job2;
                DEFAULT:
                    SocketSend clientSock \Str:="ERR=UNKNOWN_JOB;";
                    nJob := 0;
                ENDTEST
                IF nJob > 0 THEN
                    SocketSend clientSock \Str:="DONE=" + ValToStr(nJob) + ";";
                ENDIF
            ENDIF
        ENDWHILE
    ERROR
        IF ERRNO = ERR_SOCK_TIMEOUT OR ERRNO = ERR_SOCK_CLOSED THEN
            ! Communication lost: return so main closes the socket and re-accepts
            RETURN;
        ELSE
            RAISE;
        ENDIF
    ENDPROC

    PROC Job1()
        ! Motion and I/O for job 1 (stub)
    ENDPROC

    PROC Job2()
        ! Motion and I/O for job 2 (stub)
    ENDPROC
ENDMODULE
```

**Notes**

- The 5-second receive timeout acts as a simple application-level watchdog. A client that goes silent is dropped.
- The program must also handle a connection loss during motion (stop, hold, or complete the move) according to the cell's risk assessment.
- Parsing of free-form strings is a common source of defects. Use a fixed message grammar, validate every field, and reject unknown commands.

#### PC Side: Universal Robots Dashboard and URScript (Python)

This script powers on a UR robot through the Dashboard Server and sends a single reduced-speed linear move through the secondary interface. For e-Series robots, remote control mode must be enabled for the Dashboard to accept commands that start programs. Command names and replies can vary by software version.

```python
import socket
import time


class URDashboard:
    """Minimal client for the UR Dashboard Server (TCP 29999)."""

    def __init__(self, host: str, port: int = 29999, timeout: float = 5.0):
        self.sock = socket.create_connection((host, port), timeout=timeout)
        self.banner = self._readline()

    def _readline(self) -> str:
        buf = bytearray()
        while not buf.endswith(b"\n"):
            chunk = self.sock.recv(1)
            if not chunk:
                raise ConnectionError("Dashboard connection closed")
            buf += chunk
        return buf.decode("ascii", errors="replace").strip()

    def command(self, text: str) -> str:
        self.sock.sendall((text + "\n").encode("ascii"))
        return self._readline()

    def wait_for_mode(self, wanted: str, timeout: float = 30.0) -> None:
        deadline = time.monotonic() + timeout
        while time.monotonic() < deadline:
            reply = self.command("robotmode")        # e.g. "Robotmode: IDLE"
            if reply.split(":")[-1].strip() == wanted:
                return
            time.sleep(0.5)
        raise TimeoutError(f"Robot did not reach mode {wanted}")

    def close(self) -> None:
        self.sock.close()


def send_urscript(host: str, script: str, port: int = 30002) -> None:
    with socket.create_connection((host, port), timeout=5.0) as s:
        s.sendall((script.rstrip("\n") + "\n").encode("ascii"))


if __name__ == "__main__":
    HOST = "192.168.0.10"
    dash = URDashboard(HOST)
    try:
        print(dash.command("safetystatus"))
        print(dash.command("power on"))
        dash.wait_for_mode("IDLE")
        print(dash.command("brake release"))
        dash.wait_for_mode("RUNNING")
        # Position in metres, rotation vector in radians; reduced speed for first tests
        send_urscript(HOST, "movel(p[0.40, -0.10, 0.30, 0.0, 3.14159, 0.0], a=0.2, v=0.05)")
    finally:
        dash.close()
```

**Output** (illustrative)

```text
Safetystatus: NORMAL
Powering on
Brake releasing
```

**Notes**

- Sending a script to the secondary interface can interrupt the running program [behavior varies by software version]. For production, prefer a loaded program that reads commands through RTDE registers or a socket server.
- The Dashboard Server has no authentication in its default configuration, so isolate it as described in Cybersecurity.
- Always run first motions at low speed with the emergency stop within reach.

#### Real-Time Message Example: KUKA RSI (Illustrative XML)

In an RSI exchange, the robot sends state each cycle and the server replies with a correction and the same cycle counter. The tag names depend on the RSI configuration, so this is **illustrative**.

Robot to server:

```xml
<Rob Type="KUKA">
  <RIst X="1250.000" Y="0.000" Z="980.000" A="0.000" B="90.000" C="0.000"/>
  <RSol X="1250.000" Y="0.000" Z="980.000" A="0.000" B="90.000" C="0.000"/>
  <Delay D="0"/>
  <IPOC>123456789</IPOC>
</Rob>
```

Server to robot:

```xml
<Sen Type="ImFree">
  <EStr>Correction</EStr>
  <RKorr X="0.150" Y="-0.020" Z="0.000" A="0.000" B="0.000" C="0.000"/>
  <IPOC>123456789</IPOC>
</Sen>
```

The server must echo `IPOC` unchanged and respond within the cycle. A late or mismatched reply triggers the robot's communication-loss handling. Correction magnitudes are limited by the RSI configuration.

---

### Commissioning Workflow

```mermaid
flowchart TD
    A["Define interface specification: signals, units, frames, timing"] --> B["Design network: addressing, VLANs, QoS, redundancy"]
    B --> C["Import device description: GSDML, EDS, ESI"]
    C --> D["Configure robot I/O image and roles"]
    D --> E["Verify link, device name or IP, and cyclic data exchange"]
    E --> F["Test signals in manual mode with robot motion disabled"]
    F --> G["Test handshakes and watchdogs: heartbeat, comm loss, fault reset"]
    G --> H["Validate frames and TCP using known poses at low speed"]
    H --> I["Validate safety functions and stop reactions"]
    I --> J["Production trial with monitoring and logging"]
    J --> K["Back up configuration, record versions, and document"]
```

**Step details**

1. **Interface specification.** Document each signal with direction, data type, units, scaling, valid range, and timeout behavior. This avoids most integration defects.
2. **Network design.** Allocate addresses, device names, VLANs, and redundancy before connecting hardware.
3. **Signal test with motion disabled.** Force each signal from the PLC and confirm the robot's I/O view, and the reverse. Keep drives off or the robot in manual mode.
4. **Fault reaction tests.** Remove the network cable, stop the PLC, and stop the external motion server, and verify that each produces the intended robot reaction.
5. **Frame validation.** Command a known pose or jog to a calibrated fixture. Compare the commanded and measured positions before enabling production motion.
6. **Safety validation.** Test emergency stop, guard door, mode switch, and speed limits in each operating mode, and record the results.
7. **Version control.** Store PLC project, robot backup, network configuration, safety checksum, and firmware versions together.

---

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Robot not found by PLC | Wrong device name or IP, GSDML/EDS mismatch, switch or VLAN issue | Verify names and addresses, LLDP neighbors, I/O size match |
| Cyclic connection drops intermittently | Cable fatigue, EMI, RPI too aggressive, overloaded network, ring recovery time | Check port error counters, replace flexing cable, relax RPI or update time |
| Wrong values in 32-bit data | Byte or word order mismatch | Send a known test value such as 1.0 and compare |
| Robot does not start in automatic | Remote mode not selected, enable bits inactive-low, pendant enabled, fault active | Check mode, UOP or equivalent signals, safety chain |
| Handshake hangs | Stale Done flag, robot not clearing Ack, strobe dropped too early | Capture the signal sequence, verify the robot clears Done at job accept |
| Consistent offset in vision-guided picks | Frame or TCP error, unit mismatch, hand-eye calibration error | Verify with known poses, check mm/m and degree/radian conversion |
| Jerky motion in external control | Jitter, packet loss, noisy sensor data, missing filtering | Measure round-trip time, increase filtering, use a real-time host |
| External motion stops unexpectedly | Missed-packet watchdog, correction limit exceeded, frame mismatch | Review controller log, raise limits cautiously, inspect packet timing |
| Safety signal flickers | Safe network watchdog too tight, wiring, F-parameter mismatch | Review safety diagnostics and watchdog configuration |
| SCADA shows stale robot data | Polling too slow, PLC mapping not updating, OPC UA subscription failure | Check timestamps, subscription state, and PLC logic |

**Tools**

- **Wireshark** with PROFINET, EtherNet/IP/CIP, Modbus, and EtherCAT dissectors for protocol-level capture.
- Robot controller logs and signal monitors, and PLC trace or watch tables.
- Network TAPs or switch port mirroring for non-intrusive capture.
- An oscilloscope or logic analyzer on critical hardwired signals when timing is in question.

---

### Design Checklist and Common Pitfalls

**Selection guide**

| Requirement | Suggested Approach |
| --- | --- |
| Simple cell: job select, start, status | Cyclic fieldbus I/O with a four-phase handshake and heartbeat |
| PLC-centric motion with no robot language | Vendor PLC integration library (for example mxAutomation) or PLCopen-style function blocks |
| Vision-guided offsets | Socket or fieldbus data with encoder-latched positions |
| Sensor-guided or continuously corrected path | Vendor real-time external motion interface (EGM, RSI, Stream Motion, RTDE/`servoj`) |
| Flexible planning, research, bin picking | ROS 2 with a vendor driver, behind a defined PLC handshake |
| Plant analytics and MES reporting | OPC UA or MQTT through a gateway, outside the cell network |
| Collaborative operation | Robot-integrated safety functions with safe communication per the risk assessment |

**Design checklist**

- Write an interface specification with signal list, units, scaling, frames, and timeouts.
- Decide which system owns each decision: sequencing, motion, safety, and error recovery.
- Define a heartbeat and communication-loss reaction in both directions.
- Keep emergency stop and guard interlocks independent of the standard network.
- Validate frames, TCP, and payload data before commissioning motion.
- Segment the cell network and restrict flows through a firewall.
- Plan for backup, restore, and version control of robot, PLC, and safety configuration.

**Common pitfalls**

- Relying on a single status bit with no heartbeat, so a frozen partner goes unnoticed.
- Skipping the handshake and using level signals, which causes missed or repeated jobs.
- Stale `Done` or `Ack` flags that complete the next job early.
- Mixing units (mm vs m, degrees vs radians) or Euler conventions between systems.
- Ignoring byte and word order when exchanging 32-bit values.
- Streaming external motion over a shared, congested network without a deadline watchdog.
- Using the unauthenticated robot command ports on a flat plant network.
- Leaving default communication-loss reactions in place without matching them to the process risk.
- Letting multicast or ROS 2 discovery traffic flood the cell network.
- Changing the I/O image without updating both the robot and the PLC project.

---

**Conclusion**

Robot controller communication is the practical interface between a robot and the rest of the automation system. A sound design assigns each data item to the right layer: hardwired circuits and safe communication for safety, cyclic fieldbus I/O with explicit handshakes for cell sequencing, message interfaces for variable data, real-time external motion interfaces for sensor-guided paths, and OPC UA or MQTT for supervisory and analytics use. Success depends on documenting the interface precisely (units, frames, byte order, timing), protecting every channel with watchdogs and limits, isolating the cell network, and validating fault behavior before production.

**Related Topics**

- Safety PLC integration with PROFIsafe, CIP Safety, and FSoE for robot cells
- Vision-guided robotics: hand-eye calibration, conveyor tracking, and encoder latching
- ABB EGM, KUKA RSI, and FANUC Stream Motion configuration in depth
- PLCopen Motion Control and PLC-based robot kinematics (Part 4 coordinated motion)
- OPC UA Robotics companion specification and information modeling
- ROS 2 `ros2_control`, MoveIt, and real-time host tuning for robot drivers
- Collaborative robot safety: ISO 10218 and power and force limiting validation
- Industrial Ethernet segmentation, VLANs, QoS, and IEC 62443 zone design for robot cells
- Digital twin and offline programming synchronization with robot controllers
- Condition monitoring and predictive maintenance from robot controller data
- Mobile manipulators and AGV/AMR integration with robot cell controllers
- Palletizing and packaging line integration through PackML and PLC-robot interfaces