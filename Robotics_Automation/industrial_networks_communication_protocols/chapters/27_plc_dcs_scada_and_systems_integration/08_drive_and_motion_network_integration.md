## Drive and Motion Network Integration


### Introduction and Scope

Drive and motion network integration connects variable frequency drives (VFDs), servo drives, stepper drives, and DC drives to the control hierarchy of an industrial plant. A **PLC** (Programmable Logic Controller) executes deterministic control logic in scan cycles. A **DCS** (Distributed Control System) coordinates continuous or batch process control across distributed controllers. **SCADA** (Supervisory Control and Data Acquisition) provides plant-wide supervision, alarming, and data collection. Drives sit at the boundary between these layers and the physical process: they take setpoints and commands from the controller, close fast loops locally, and return feedback and diagnostics.

Integration spans four concerns:

- **Interface semantics**: what the network carries (torque, velocity, position, or a raw speed reference) and which device closes each control loop.
- **Network determinism**: cycle time, jitter, and clock synchronization.
- **Profile and state-machine compliance**: standardized drive state machines and object dictionaries such as CiA 402 and PROFIdrive.
- **System concerns**: safety, redundancy, cybersecurity, EMC, commissioning, and diagnostics.

**Key Points**

- Motion networks are judged by determinism (bounded latency and jitter) and synchronization accuracy, not by raw bandwidth.
- The architectural question is where the position, velocity, and current loops close: in the controller or in the drive.
- Standardized drive profiles (CiA 402, PROFIdrive, CIP Motion, Sercos IDNs) make drives from different vendors behave consistently at the application layer.
- Drives for pumps, fans, and conveyors usually need only a speed reference and status over a non-isochronous network. Coordinated multi-axis machines need isochronous real-time Ethernet with distributed clocks.
- Safety (for example STO) must never depend solely on the standard communication channel.
- All timing figures in this material are indicative. Actual values depend on hardware, firmware, topology, and vendor implementation.

---

### Drive and Motion Control Fundamentals

#### Drive Categories

| Drive Type | Typical Motor | Control Method | Feedback | Typical Network Interface |
| --- | --- | --- | --- | --- |
| General-purpose VFD | AC induction | V/Hz or sensorless vector | None or tachometer/encoder | Modbus, PROFINET RT, EtherNet/IP, PROFIBUS DP |
| Servo drive | PMSM, linear motor | Field-oriented control (FOC) | High-resolution encoder or resolver | EtherCAT, PROFINET IRT, Sercos III, CIP Motion, POWERLINK |
| Stepper drive | Stepper motor | Microstepping, optionally closed-loop | Open-loop or encoder | Pulse/direction, CANopen, EtherCAT |
| DC drive | DC motor | Armature/field thyristor control | Tachometer or encoder | PROFIBUS, Modbus, EtherNet/IP |
| Multi-axis common-DC-bus system | PMSM | FOC with shared DC bus and regeneration | Encoder | Real-time Ethernet |

#### Cascaded Control Loops

A servo axis is typically controlled by three nested loops, with the innermost running fastest:

1. **Current (torque) loop**: regulates motor current, since torque $T = K_t I$. Typical update period is on the order of 31.25–125 µs.
2. **Velocity loop**: regulates speed from derived or measured velocity, typically 125–500 µs.
3. **Position loop**: regulates position error, typically 250 µs–2 ms.

The position loop output with velocity feedforward is commonly expressed as:

$$\omega_{cmd} = K_v(\theta_{cmd} - \theta_{act}) + K_{ff}\,\omega_{ff}$$

Here $K_v$ is the position loop gain (1/s), $\theta$ is position, and $K_{ff}$ is the feedforward gain between 0 and 1. For constant velocity $v$, the steady-state following error is:

$$e_{ss} = \frac{(1 - K_{ff})\,v}{K_v}$$

**Example**

For $v = 500$ mm/s, $K_v = 100\ \text{s}^{-1}$, and no feedforward ($K_{ff} = 0$), the following error is $e_{ss} = 500/100 = 5$ mm. With $K_{ff} = 0.95$, it falls to $0.25$ mm. Feedforward matters in networked systems because it lets the controller supply velocity and torque hints with each command.

#### Interface Levels: Where the Loop Closes

| Interface Level | Network Carries | Loops in Controller | Loops in Drive | Examples |
| --- | --- | --- | --- | --- |
| Speed reference only | Speed %, run/stop | None | Velocity, current | VFD on Modbus or PROFINET telegram 1 |
| Torque / current setpoint | Torque command | Position, velocity | Current | CiA 402 CST (mode 10) |
| Velocity setpoint | Velocity command | Position | Velocity, current | CiA 402 CSV (mode 9), PROFIdrive speed-setpoint interface |
| Position setpoint (cyclic synchronous) | Target position + offsets | Interpolation, trajectory generation | Position, velocity, current | CiA 402 CSP (mode 8), Sercos position mode |
| Drive-based motion | Target position, profile parameters, trigger | Sequencing only | Trajectory, position, velocity, current | CiA 402 PP/PV, PROFIdrive positioning, indexers |

Moving the position loop into the drive reduces network timing sensitivity. Keeping it in the controller allows tighter multi-axis coordination (interpolation, gearing, cams, kinematics) at the cost of requiring a deterministic network.

---

### Reference Architecture

The following diagram shows a typical layered architecture, from supervisory systems down to drives and motors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Drive and Motion Network Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Drive and Motion Network Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="56" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="380" y="68" text-anchor="middle" fill="#111111" font-weight="bold">SCADA / MES / Historian / DCS Supervisory Layer</text>
<text x="380" y="88" text-anchor="middle" fill="#111111" font-size="12">OPC UA, MQTT, Modbus TCP (non real-time: tens of ms to seconds)</text>
<rect x="40" y="130" width="430" height="70" rx="6" fill="#e6f4ea" stroke="#2b8a3e" />
<text x="255" y="156" text-anchor="middle" fill="#111111" font-weight="bold">PLC / Motion Controller / Soft-Motion IPC</text>
<text x="255" y="178" text-anchor="middle" fill="#111111" font-size="12">IEC 61131-3 + PLCopen Motion: interpolation, cam, gear</text>
<rect x="490" y="130" width="230" height="70" rx="6" fill="#fff4e5" stroke="#e8590c" />
<text x="605" y="156" text-anchor="middle" fill="#111111" font-weight="bold">Safety Controller</text>
<text x="605" y="178" text-anchor="middle" fill="#111111" font-size="12">STO, SS1, SLS via safe fieldbus</text>
<line x1="255" y1="100" x2="255" y2="130" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="232" width="680" height="44" rx="22" fill="#fff9db" stroke="#f08c00" />
<text x="380" y="251" text-anchor="middle" fill="#111111" font-weight="bold">Real-time motion network (determinism + distributed clocks)</text>
<text x="380" y="268" text-anchor="middle" fill="#111111" font-size="12">EtherCAT | PROFINET IRT | Sercos III | CIP Motion | POWERLINK | MECHATROLINK</text>
<line x1="255" y1="200" x2="255" y2="232" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="605" y1="200" x2="605" y2="232" stroke="#e8590c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<rect x="40" y="310" width="155" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="117" y="334" text-anchor="middle" fill="#111111" font-weight="bold">Servo Drive 1</text>
<text x="117" y="352" text-anchor="middle" fill="#111111" font-size="12">CSP / CSV / CST</text>
<rect x="215" y="310" width="155" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="292" y="334" text-anchor="middle" fill="#111111" font-weight="bold">Servo Drive 2</text>
<text x="292" y="352" text-anchor="middle" fill="#111111" font-size="12">Gear / cam sync</text>
<rect x="390" y="310" width="155" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="467" y="334" text-anchor="middle" fill="#111111" font-weight="bold">VFD</text>
<text x="467" y="352" text-anchor="middle" fill="#111111" font-size="12">Speed ref + status</text>
<rect x="565" y="310" width="155" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="642" y="334" text-anchor="middle" fill="#111111" font-weight="bold">Remote I/O</text>
<text x="642" y="352" text-anchor="middle" fill="#111111" font-size="12">Sensors, actuators</text>
<line x1="117" y1="276" x2="117" y2="310" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="292" y1="276" x2="292" y2="310" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="467" y1="276" x2="467" y2="310" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="642" y1="276" x2="642" y2="310" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="400" width="155" height="44" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="117" y="427" text-anchor="middle" fill="#111111">Motor + Encoder</text>
<rect x="215" y="400" width="155" height="44" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="292" y="427" text-anchor="middle" fill="#111111">Motor + Encoder</text>
<rect x="390" y="400" width="155" height="44" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="467" y="427" text-anchor="middle" fill="#111111">Induction Motor</text>
<rect x="565" y="400" width="155" height="44" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="642" y="427" text-anchor="middle" fill="#111111">Process I/O</text>
<line x1="117" y1="366" x2="117" y2="400" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="292" y1="366" x2="292" y2="400" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="467" y1="366" x2="467" y2="400" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="642" y1="366" x2="642" y2="400" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="462" text-anchor="middle" fill="#333333" font-size="11">Dashed orange: safety channel (black-channel protocol). A hardwired STO circuit typically runs in parallel.</text>
</svg>

The same relationships can be expressed as a text-based flow:

```mermaid
flowchart LR
    SCADA["SCADA / MES / Historian"] -->|"OPC UA, Modbus TCP"| PLC["PLC / Motion Controller"]
    DCS["DCS Controller"] -->|"PROFINET, EtherNet/IP"| VFD["Process VFD"]
    PLC -->|"Real-time Ethernet"| SERVO["Servo Drives"]
    PLC -->|"Fieldbus or Ethernet"| VFD
    SAFE["Safety PLC"] -->|"FSoE, PROFIsafe, CIP Safety"| SERVO
    SERVO --> MOTOR["Motor + Encoder"]
    VFD --> MOTOR2["Induction Motor"]
```

---

### Network Requirements for Motion

| Requirement | Description | Why It Matters |
| --- | --- | --- |
| Cycle time | Period of the cyclic process-data exchange | Bounds control bandwidth and trajectory resolution |
| Jitter | Variation of cycle start or arrival time | Converts directly to position error at speed |
| Synchronization accuracy | Time offset between nodes' local clocks | Determines multi-axis coordination quality |
| Latency | Delay from setpoint generation to drive application | Adds phase lag to the position loop |
| Bandwidth | Payload throughput per cycle | Limits axis count per segment |
| Topology and scalability | Line, ring, star, tree | Cabling cost and redundancy options |
| Diagnostics | Per-port error counters, topology detection | Fast fault localization |
| Safety transport | Black-channel safe communication | Consolidated wiring |

A timing error $t_j$ (jitter or synchronization offset) at velocity $v$ produces a position error:

$$\Delta x = v \cdot t_j$$

**Example**

With a linear axis at $v = 2$ m/s and $t_j = 1$ µs, $\Delta x = 2$ µm. At $t_j = 100$ µs, which is realistic for non-isochronous Ethernet with standard switches, $\Delta x = 200$ µm. This is why coordinated motion uses distributed clocks or equivalent time synchronization.

**Indicative application classes** (values vary by implementation):

| Application | Network Cycle | Synchronization Need | Typical Axis Count |
| --- | --- | --- | --- |
| Pumps, fans, conveyors | 10 ms – 1 s | None | 1–100s |
| Material handling, indexing | 1–4 ms | ~ms level | 2–20 |
| Packaging, printing, converting | 250 µs – 2 ms | ≤ 1 µs | 10–100 |
| CNC and machine tools | 62.5–250 µs | < 1 µs | 3–32 |
| Robotics | 125 µs – 1 ms | < 1 µs | 6–12 |
| Semiconductor, laser | 31.25–125 µs | Sub-µs | Few |

---

### Protocol Landscape

| Protocol | IEC 61784 CPF | Principle | Indicative Minimum Cycle | Synchronization | Typical Drive Profile |
| --- | --- | --- | --- | --- | --- |
| EtherCAT | CPF 12 | Single frame processed on the fly by each node | ~62.5–125 µs (hardware dependent) | Distributed Clocks (64-bit ns system time) | CiA 402 over CoE, Sercos over EtherCAT (SoE) |
| PROFINET IRT | CPF 3 | Time-sliced cycle with reserved IRT phase | 31.25 µs send clock | PTCP (Precision Transparent Clock Protocol) | PROFIdrive |
| Sercos III | CPF 16 | Master Data Telegram (MDT) and Acknowledge Telegram (AT) per cycle | 31.25 µs | Master-driven, hardware timestamps | Sercos IDN drive profile |
| EtherNet/IP with CIP Motion | CPF 2 | Time-stamped cyclic connections | Typically ≥ 250 µs to several ms (drive-dependent) | CIP Sync (IEEE 1588 PTP) | CIP Motion Axis Object |
| POWERLINK | CPF 13 | Master-polled slot communication | ~100–200 µs | SoC frame | CiA 402 |
| MECHATROLINK-III / -4 | Association specification | Master-slave with synchronous frames | ~125 µs (-III); ~62.5 µs (-4) | Master-driven | MECHATROLINK profile |
| CC-Link IE TSN | CPF 8 | TSN-based with time-aware scheduling | Vendor-dependent [Unverified for specific products] | IEEE 802.1AS | CLPA profile |
| CANopen | CPF 1 | CAN bus with SYNC object | ~1 ms (practical) | SYNC message | CiA 402 |
| Modbus RTU/TCP | — | Request/response | 10 ms – seconds | None | Vendor register maps |

Cycle-time figures are typical published capabilities. Achievable values depend on node count, payload, slave hardware, and master implementation.

---

### Drive Profiles and Application Layers

A drive profile defines a standard control interface: a state machine, a command word and status word, operating modes, and a parameter set. The IEC 61800-7 series (generic interface and use of profiles for power drive systems) standardizes this idea across several network technologies.

#### CiA 402 Drive Profile

CiA 402, used over CANopen, EtherCAT (CoE), and POWERLINK, models a drive through an **object dictionary** and a **device state machine**.

**Key objects**

| Index | Name | Type | Purpose |
| --- | --- | --- | --- |
| 0x6040 | Controlword | UINT16 | Commands the state machine |
| 0x6041 | Statusword | UINT16 | Reports state and flags |
| 0x6060 | Modes of operation | INT8 | Selects operating mode |
| 0x6061 | Modes of operation display | INT8 | Reports active mode |
| 0x607A | Target position | INT32 | Position setpoint |
| 0x6064 | Position actual value | INT32 | Position feedback |
| 0x60FF | Target velocity | INT32 | Velocity setpoint |
| 0x606C | Velocity actual value | INT32 | Velocity feedback |
| 0x6071 | Target torque | INT16 | Torque setpoint |
| 0x6077 | Torque actual value | INT16 | Torque feedback |
| 0x60B1 / 0x60B2 | Velocity / torque offset | INT32 / INT16 | Feedforward terms |
| 0x6081 / 0x6083 / 0x6084 | Profile velocity / acceleration / deceleration | UINT32 | Profile-mode parameters |
| 0x6098 | Homing method | INT8 | Homing procedure |
| 0x60C2 | Interpolation time period | RECORD | Time base for interpolated modes |
| 0x603F | Error code | UINT16 | Last error |
| 0x6502 | Supported drive modes | UINT32 | Capability bitmask |

**Modes of operation**

| Value | Mode | Abbreviation |
| --- | --- | --- |
| 1 | Profile Position | PP |
| 3 | Profile Velocity | PV |
| 4 | Profile Torque | TQ |
| 6 | Homing | HM |
| 7 | Interpolated Position | IP |
| 8 | Cyclic Synchronous Position | CSP |
| 9 | Cyclic Synchronous Velocity | CSV |
| 10 | Cyclic Synchronous Torque | CST |

**Controlword commands**

| Command | Controlword (typical) | Notes |
| --- | --- | --- |
| Shutdown | 0x0006 | Bits 1 and 2 set, bit 0 clear |
| Switch on | 0x0007 |  |
| Enable operation | 0x000F |  |
| Disable voltage | 0x0000 | Bit 1 clear |
| Quick stop | 0x0002 | Bit 2 clear |
| Fault reset | 0x0080 | Rising edge of bit 7 |

**Statusword state decoding**

| State | Mask | Value |
| --- | --- | --- |
| Not ready to switch on | 0x004F | 0x0000 |
| Switch on disabled | 0x004F | 0x0040 |
| Ready to switch on | 0x006F | 0x0021 |
| Switched on | 0x006F | 0x0023 |
| Operation enabled | 0x006F | 0x0027 |
| Quick stop active | 0x006F | 0x0007 |
| Fault reaction active | 0x004F | 0x000F |
| Fault | 0x004F | 0x0008 |

Other statusword bits include bit 4 (voltage enabled), bit 7 (warning), bit 10 (target reached), bit 11 (internal limit active), and bits 12–13 (mode-specific, for example "drive follows command value" in CSP).

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled : automatic
    SwitchOnDisabled --> ReadyToSwitchOn : Shutdown 0x06
    ReadyToSwitchOn --> SwitchedOn : Switch on 0x07
    SwitchedOn --> OperationEnabled : Enable operation 0x0F
    OperationEnabled --> SwitchedOn : Disable operation 0x07
    OperationEnabled --> ReadyToSwitchOn : Shutdown 0x06
    SwitchedOn --> ReadyToSwitchOn : Shutdown 0x06
    ReadyToSwitchOn --> SwitchOnDisabled : Disable voltage 0x00
    SwitchedOn --> SwitchOnDisabled : Disable voltage 0x00
    OperationEnabled --> SwitchOnDisabled : Disable voltage 0x00
    OperationEnabled --> QuickStopActive : Quick stop 0x02
    QuickStopActive --> SwitchOnDisabled : Stop complete or disable voltage
    OperationEnabled --> FaultReactionActive : Fault detected
    FaultReactionActive --> Fault : Reaction complete
    Fault --> SwitchOnDisabled : Fault reset 0x80
```

#### PROFIdrive

PROFIdrive is the PROFIBUS/PROFINET drive profile. Cyclic data is organized into **standard telegrams** made of PZD (process data) words. Acyclic parameter access uses the PROFIdrive parameter channel through record data (index 47 on PROFIBUS DP-V1, 0xB02E on PROFINET).

| Telegram | Typical Use | Setpoint Words (controller → drive) | Actual Words (drive → controller) |
| --- | --- | --- | --- |
| 1 | Speed control, 16-bit | STW1, NSOLL_A | ZSW1, NIST_A |
| 2 | Speed control, 32-bit, 1 position encoder | STW1, NSOLL_B, STW2, G1_STW | ZSW1, NIST_B, ZSW2, G1_ZSW, G1_XIST1, G1_XIST2 |
| 3 | Speed control, 32-bit with encoder interface | as above, plus G2 words | as above, plus G2 words |
| 5 | Speed setpoint with DSC (Dynamic Servo Control) | Telegram 3 plus XERR, KPC | as telegram 3 |
| 7, 9 | Basic positioner (drive-based positioning) | Positioning control and MDI words | Positioning status words |

Application class assignments are simplified here. Consult the current PROFIdrive profile specification for the authoritative mapping.

Key conventions:

- **STW1/ZSW1** are the control and status words. Bit 0 is ON/OFF1, bit 1 is OFF2 (coast stop), bit 2 is OFF3 (quick stop), bit 3 is enable operation, bit 7 is fault acknowledge, and bit 10 is control by PLC.
- **Normalization**: the 16-bit speed word is normalized so 0x4000 equals 100 % of the configured reference speed. The 32-bit word uses 0x40000000 for 100 %.
- **DSC** places the fast position loop gain in the drive and lets the controller send a position error plus gain. This reduces the effect of network latency on loop stability.
- **Parameter channel**: parameters such as P922 (telegram selection), P964 (drive unit identification), and P965 (profile number) are readable through acyclic requests.

#### CIP Motion and ODVA Drive Objects

- **CIP Motion** runs over EtherNet/IP with **CIP Sync** (IEEE 1588 PTP). The controller and drives share a common time base. Command data (position, velocity, acceleration, torque) carries time stamps, so the drive can interpolate and extrapolate at its own fast loop rate.
- The **Motion Axis Object** (class 0x42) represents each axis and defines control modes, attributes, and services.
- A **Coarse Update Period** governs the controller-to-drive cyclic exchange, while the drive runs fine interpolation at a much higher rate.
- For simpler speed-controlled drives, ODVA defines the **Motor Data Object** (0x28), **Control Supervisor Object** (0x29), and **AC/DC Drive Object** (0x2A). These are exposed through **Assembly objects**:

| Assembly | Direction | Instance | Content |
| --- | --- | --- | --- |
| Basic Speed Control Output | Controller → drive | 20 | Byte 0: bit 0 Run Forward, bit 2 Fault Reset; bytes 2–3: Speed Reference |
| Extended Speed Control Output | Controller → drive | 21 | Adds Run Reverse, Net Control, Net Reference bits |
| Basic Speed Control Input | Drive → controller | 70 | Byte 0: bit 0 Faulted, bit 2 Running Forward; bytes 2–3: Speed Actual |
| Extended Speed Control Input | Drive → controller | 71 | Adds Warning, Running Reverse, Ready, Ref From Net |

Speed units are RPM by default and are adjustable through the drive's speed scale attribute. Behavior varies by vendor.

#### Sercos IDNs

Sercos parameters are addressed by **IDN** (Identification Number). Standard IDNs use the form `S-0-xxxx` and product-specific ones use `P-0-xxxx`. Examples include `S-0-0001` (control unit cycle time), `S-0-0002` (communication cycle time), `S-0-0036` (velocity command), `S-0-0047` (position command), `S-0-0051` (position feedback 1), `S-0-0134` (master control word), and `S-0-0135` (drive status word). Verify IDN assignments against the vendor's parameter manual.

#### PLCopen Motion Control

PLCopen Motion Control (IEC 61131-3 function block library) abstracts the network and drive behind a vendor-neutral API, so the same logic can run on different fieldbuses.

| Part | Scope | Representative Function Blocks |
| --- | --- | --- |
| Part 1 | Single-axis | MC_Power, MC_Reset, MC_Home, MC_Stop, MC_Halt, MC_MoveAbsolute, MC_MoveRelative, MC_MoveVelocity, MC_TorqueControl, MC_ReadActualPosition, MC_ReadAxisError |
| Part 2 | Multi-axis | MC_GearIn, MC_GearOut, MC_CamIn, MC_CamOut, MC_Phasing, MC_CombineAxes |
| Part 4 | Coordinated motion | MC_MoveLinearAbsolute, MC_MoveCircularAbsolute, MC_GroupEnable |
| Part 5 | Homing | Homing procedure function blocks |

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill : MC_Power Enable
    Standstill --> Homing : MC_Home
    Homing --> Standstill : Homing done
    Standstill --> DiscreteMotion : MC_MoveAbsolute or MC_MoveRelative
    DiscreteMotion --> Standstill : Target reached
    Standstill --> ContinuousMotion : MC_MoveVelocity
    Standstill --> SynchronizedMotion : MC_GearIn or MC_CamIn
    DiscreteMotion --> Stopping : MC_Stop
    ContinuousMotion --> Stopping : MC_Stop
    SynchronizedMotion --> Stopping : MC_Stop
    Stopping --> Standstill : Stopped and Execute cleared
    Standstill --> ErrorStop : Error
    DiscreteMotion --> ErrorStop : Error
    ErrorStop --> Standstill : MC_Reset with power on
    ErrorStop --> Disabled : MC_Reset with power off
```

---

### EtherCAT Integration

#### Operating Principle

In EtherCAT, the master sends one Ethernet frame that passes through all slaves. Each **EtherCAT Slave Controller (ESC)** reads outputs addressed to it and inserts inputs into the datagram while the frame is still in transit. The frame returns to the master after traversing the logical ring. This keeps overhead very low and makes cycle time nearly independent of the node count.

**Frame structure**

| Field | Size | Notes |
| --- | --- | --- |
| Ethernet header | 14 B | Destination MAC (broadcast), source MAC, EtherType 0x88A4 |
| EtherCAT header | 2 B | 11-bit length, 4-bit type (1 = EtherCAT commands) |
| Datagram header | 10 B | Command, index, address (4 B), length/flags, IRQ |
| Datagram data | Up to ~1486 B | Process data or register data |
| Working Counter (WKC) | 2 B | Incremented by each slave that processes the datagram |
| FCS | 4 B | Ethernet CRC |

Common commands: APRD/APWR (auto-increment addressing), FPRD/FPWR (configured station address), BRD/BWR (broadcast), LRD/LWR/LRW (logical addressing for process data), and ARMW/FRMW (read from one slave, write to others, used for clock distribution).

**Working counter** increments by 1 for a successful read, 2 for a successful write, and 3 for a successful read-write. The master compares the WKC to its expected value. A mismatch indicates a missing or failing slave.

#### Process Data Mapping

- **FMMU** (Fieldbus Memory Management Unit) maps logical addresses to physical ESC memory.
- **SyncManagers** guard buffers: SM0/SM1 for mailbox (write/read), SM2 for process data outputs, SM3 for process data inputs.
- **PDO** (Process Data Object) mapping assigns objects to RxPDOs (0x1600+, master → slave) and TxPDOs (0x1A00+, slave → master). SM assignment is configured through 0x1C12 (outputs) and 0x1C13 (inputs).
- A PDO mapping entry is encoded as `index \<\< 16 | subindex << 8 | bit length`. For example, Controlword 0x6040:0 as 16 bits is `0x60400010`.
- **ESI** (EtherCAT Slave Information) XML describes device capabilities. **ENI** (EtherCAT Network Information) XML describes a specific configured network for the master.

**Mailbox protocols**: CoE (CANopen over EtherCAT, used for CiA 402 objects), SoE (Sercos over EtherCAT), FoE (file access, firmware), EoE (Ethernet tunneling), AoE (ADS over EtherCAT).

**Communication states**: INIT (0x01), PRE-OP (0x02), BOOT (0x03), SAFE-OP (0x04), OP (0x08). In SAFE-OP, inputs are valid and outputs are in a safe state. In OP, the drive follows commanded outputs.

#### Distributed Clocks

- The first DC-capable slave is the **reference clock**.
- The master measures propagation delays by latching receive times (ESC registers around 0x0900) and writes per-slave offsets and delays (around 0x0920 and 0x0928).
- Periodic reference-time distribution (for example ARMW) compensates crystal drift.
- Each slave generates a **SYNC0** event (period at register ~0x09A0) that triggers its local control loop and latches feedback at a common instant. Verify register addresses against the ESC datasheet in use.

The master must transmit before the SYNC0 event with enough margin:

$$t_{send} + t_{network} + t_{margin} < t_{SYNC0}$$

```mermaid
sequenceDiagram
    participant M as Master Task
    participant F as EtherCAT Frame
    participant D as Drive ESC and Control Loop
    M-\>\>F: Send frame with outputs (controlword, target position)
    F->>D: On-the-fly read of outputs
    D-->>F: Insert inputs (statusword, actual position)
    F-->>M: Frame returns, WKC checked
    Note over D: SYNC0 event latches feedback and applies new setpoint
    M->>M: Compute next setpoints
```

#### Cycle Time Estimation

The wire time of a frame carrying $N$ data bytes at 100 Mbit/s is approximately:

$$t_{frame} = \frac{8\,(N + 52)}{10^8}\ \text{s}$$

where 52 bytes accounts for preamble (8), Ethernet header (14), EtherCAT header (2), datagram header (10), WKC (2), FCS (4), and interframe gap (12). Total cycle time is approximately:

$$T_{cycle,min} \approx t_{frame} + N_{nodes}\,t_{fwd} + t_{prop} + t_{master}$$

where $t_{fwd}$ is the per-node forwarding delay (on the order of 1 µs round trip per node for 100BASE-TX [Inference, device-dependent]), $t_{prop}$ is cable propagation (~5 ns/m each way), and $t_{master}$ is master processing time.

**Example**

Twelve servo axes, each with an RxPDO of 13 bytes (controlword 2, target position 4, velocity offset 4, torque offset 2, mode 1) and a TxPDO of 14 bytes (statusword 2, position 4, velocity 4, torque 2, error code 2), plus 16 bytes of digital I/O:

- Data: $12 \times 27 + 16 = 340$ bytes
- Wire time: $t_{frame} = 8 \times (340 + 52)/10^8 = 31.4$ µs
- Network estimate for 16 nodes at ~1 µs each and 160 m total cable (≈1.6 µs round trip): about 49 µs
- At $T_{cycle} = 250$ µs, wire utilization is $31.4/250 \approx 12.5\%$, leaving room for acyclic mailbox traffic and master processing.

---

### PROFINET IRT Integration

PROFINET divides each cycle into phases:

- **Red phase**: reserved bandwidth for IRT (Isochronous Real-Time) frames, scheduled per the engineered topology.
- **Green phase**: standard RT and non-real-time (TCP/IP) traffic.
- **PTCP** (Precision Transparent Clock Protocol) distributes time with per-hop delay compensation.

**Timing parameters**

$$T_{send} = SCF \times 31.25\ \mu s \qquad T_{update} = T_{send} \times RR$$

where $SCF$ is the send clock factor and $RR$ is the reduction ratio.

| SCF | Send Clock | Typical Use |
| --- | --- | --- |
| 1 | 31.25 µs | Ultra-fast IRT |
| 8 | 250 µs | Servo motion |
| 32 | 1 ms | Standard RT default |
| 128 | 4 ms | Slow I/O |

**Integration characteristics**

- IRT scheduling is topology-aware. Cabling must match the engineered topology (device names, port neighbors via LLDP), and IRT segments need IRT-capable switches or device ports.
- **Dynamic Frame Packing (DFP)** can combine IRT frames to improve efficiency in line topologies [vendor-dependent support].
- **Isochronous mode** synchronizes the application cycle, input sampling, and output application to the network cycle, which is critical for coordinated axes.
- Device descriptions use **GSDML** files. The PROFIdrive module/submodule structure in the GSDML selects the telegram.
- **Conformance classes** (A, B, C) define capabilities. IRT corresponds to Class C.
- **MRP** (Media Redundancy Protocol, IEC 62439-2) provides ring redundancy for RT traffic. For IRT, planned-duplication redundancy (MRPD) is used where supported.

---

### Sercos III, POWERLINK, MECHATROLINK, and CANopen

**Sercos III**

- Line or ring topology with automatic ring-to-line fallback.
- Cycle: Master Data Telegram (MDT) carries setpoints, and Acknowledge Telegram (AT) carries feedback. Cycle times range from 31.25 µs up to 65 ms.
- A non-real-time channel shares the cycle for standard IP traffic.
- **Communication phases** CP0–CP4: ring verification, address and topology assignment, parameterization, transition check, and operation.
- Supports **cross-communication** between devices and controller-to-controller exchange.

**POWERLINK**

- Master-polled: the Managing Node sends a Start of Cycle (SoC), polls each Controlled Node with PReq/PRes, then provides an asynchronous phase (SoA/ASnd).
- Uses CANopen-style object dictionaries (CiA 402 for drives).
- Open-source stacks such as openPOWERLINK exist.

**MECHATROLINK-III / -4**

- Master-slave Ethernet-based motion bus, with a profile covering common drive commands and monitor data.
- Common in compact servo systems from its originating ecosystem.

**CANopen (CAN)**

- Classic CAN at up to 1 Mbit/s with 8-byte frames. A SYNC object triggers synchronous PDO exchange.
- NMT manages node state, SDOs handle parameters, and heartbeat monitors nodes.
- Suitable for small servo systems and retrofits. Limited bandwidth restricts axis count at short cycle times.

---

### VFD Integration for Process and Utility Drives

Process drives (pumps, fans, compressors, conveyors) typically need only run/stop, speed reference, and status. Timing is relaxed (10 ms to seconds), but robustness and fault handling are critical.

**Integration checklist**

- **Control source**: set the drive's command and reference source to fieldbus. Configure Local/Remote behavior deliberately.
- **Speed scaling**: understand normalization (PROFIdrive 0x4000 = 100 %), RPM scaling (CIP assemblies), or vendor register scaling (Modbus).
- **Ramps and limits**: configure acceleration/deceleration, minimum/maximum speed, and current limits in the drive. Do not rely on the controller to shape ramps over a slow network.
- **Communication-loss action**: configure the fieldbus watchdog and its reaction (ramp stop, coast, hold last speed, or fixed speed). Choose per process risk.
- **Fault handling**: map drive faults and warnings into controller alarms. Define fault-reset logic with a rising edge.
- **Parameter writes**: never write non-volatile parameters cyclically. Flash/EEPROM endurance is finite. Use RAM-only or volatile parameters for cyclic writes where the drive supports them.
- **DCS integration**: for DCS environments, drives are typically exposed as devices with a standard telegram and mapped into a control module (motor or pump object) with interlocks, permissives, and sequence-of-events time stamping.

**Example: Modbus RTU polling cost**

Write Multiple Registers (function 0x10) for two registers:

| Frame | Fields | Bytes |
| --- | --- | --- |
| Request | Address (1), Function 0x10 (1), Start (2), Quantity (2), Byte count (1), Data (4), CRC (2) | 13 |
| Response | Address (1), Function (1), Start (2), Quantity (2), CRC (2) | 8 |

At 19200 baud with 11 bits per character, the 21 bytes take $21 \times 11/19200 \approx 12.0$ ms. Adding two 3.5-character silent intervals (~2 ms each) and a drive turnaround of several milliseconds [vendor-dependent], one transaction costs roughly 20–26 ms. Polling 10 drives serially takes about 200–260 ms. This is acceptable for speed control of pumps but unsuitable for coordinated motion. Register maps are vendor-specific.

---

### TSN and Converged Networks

Time-Sensitive Networking (TSN) is a set of IEEE 802.1 and 802.3 standards that add deterministic behavior to standard Ethernet:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization (gPTP) |
| IEEE 802.1Qbv | Time-aware shaper (scheduled gates per traffic class) |
| IEEE 802.1Qbu / 802.3br | Frame preemption |
| IEEE 802.1Qci | Per-stream filtering and policing |
| IEEE 802.1CB | Frame replication and elimination for redundancy (FRER) |
| IEEE 802.1Qcc | Stream reservation and centralized configuration |

End-to-end latency for a stream across $n$ hops can be modeled as:

$$L = \sum_{i=1}^{n}\left(t_{tx,i} + t_{prop,i} + t_{proc,i} + t_{queue,i}\right), \qquad t_{tx} = \frac{8\,L_{frame}}{R}$$

where $L_{frame}$ is the frame length in bytes and $R$ is the link rate. TSN's scheduled gates bound $t_{queue}$.

Industrial protocols adopting TSN include PROFINET over TSN, CC-Link IE TSN, and OPC UA FX (controller-to-controller and potentially field-level exchange). Adoption maturity, device availability, and interoperability vary by vendor and are still evolving [Unverified for specific product combinations].

---

### Integration with PLC, DCS, and SCADA Layers

**Controller-centric motion (soft-motion)**: the PLC or industrial PC runs the motion runtime (trajectory generation, cams, gears, kinematics) and drives operate in CSP/CSV/CST. This gives the tightest coordination but demands a deterministic network and a real-time-capable controller.

**Drive-centric motion**: drives host the trajectory generator and positioning logic (PP, PV, PROFIdrive positioning). The PLC sequences and triggers moves. This tolerates slower networks and simplifies distributed machines.

**Hybrid**: critical coordinated axes are controller-centric, while peripheral axes are drive-centric.

**DCS integration**: drives are integrated through the DCS controller's fieldbus interface using standard telegrams or assemblies. Device management tools (FDT/DTM, EDDL/FDI) support parameterization and asset monitoring.

**SCADA integration**: SCADA is not part of the real-time loop. It consumes status, alarms, energy, and condition data through OPC UA, Modbus TCP, or gateways, typically through the PLC rather than directly from drives. Keep supervisory polling off the real-time motion network.

**Gateway considerations**

- Protocol gateways (for example PROFINET to EtherNet/IP) add latency and break isochronous behavior.
- Do not route real-time motion protocols through routers or firewalls. EtherCAT and PROFINET IRT are Layer 2 protocols.
- Use dual network interfaces on the controller: one for the motion network, one for plant/supervisory traffic.
- For CIP implicit I/O using multicast, enable IGMP snooping on managed switches to prevent multicast flooding.

---

### Synchronization and Latency Engineering

**Choosing cycle times.** The network cycle should be an integer multiple of the drive's position-loop update (or vice versa through interpolation). A common starting point is:

$$T_{net} \ge t_{ctrl} + t_{wire} + t_{drive,latch} + t_{margin}$$

where $t_{ctrl}$ is controller task execution time and $t_{margin}$ is design margin [Inference: 20–30 % margin is a common rule of thumb, not a standard].

**Latency compensation.** An uncompensated transport delay $\tau$ produces a dynamic position error of approximately $v\tau$ and adds phase lag that can reduce loop stability. Mitigations include distributed clocks with time-stamped setpoints, drive-side extrapolation, and DSC-style drive-side position loops.

**Interpolation and quantization.** When the controller cycle ($T_{net}$) is slower than the drive's internal loops, the drive interpolates between setpoints (CiA 402 uses 0x60C2 for the interpolation period). Derived velocity from position commands has quantization noise:

$$\Delta v = \frac{q}{T_{net}}$$

For a 20-bit encoder, one count is $1/1{,}048{,}576$ rev. At $T_{net} = 1$ ms, $\Delta v \approx 9.5 \times 10^{-4}$ rev/s, about 0.057 rpm. Good scaling and feedforward terms reduce visible ripple.

**Aliasing.** If the controller and drive cycles are not integer-related and not synchronized, beat patterns cause periodic velocity ripple. Synchronize via SYNC0, IRT isochronous mode, or CIP Sync.

**Multi-axis synchronization.** The synchronization offset $\Delta t_{sync}$ between axes produces a relative position error $\Delta x = v\,\Delta t_{sync}$. Distributed-clock systems typically achieve sub-microsecond offsets [vendor and topology-dependent].

---

### Axis Scaling and Units

Controllers work in engineering units (mm, degrees), while drives work in encoder counts. The conversion uses encoder resolution, gearbox ratio, and mechanical feed:

$$\text{units per count} = \frac{\text{feed per output revolution}}{\text{counts per motor revolution} \times \text{gear ratio}}$$

**Example**

For a 20-bit encoder (1,048,576 counts/rev), a 5:1 gearbox, and a ball screw with a 10 mm lead:

$$\frac{10\ \text{mm}}{1{,}048{,}576 \times 5} \approx 1.907 \times 10^{-6}\ \text{mm/count} \approx 1.9\ \text{nm/count}$$

Practical scaling points:

- Set modulo (rotary) axes for continuous rotation, for example 0–360°.
- Configure software limits in both controller and drive.
- Use absolute encoders (with multi-turn battery or mechanical multi-turn) to avoid homing after power loss, or perform a homing procedure (CiA 402 mode 6 or MC_Home).
- Keep units consistent between telegram scaling and the controller axis configuration.

---

### Functional Safety Integration

Drive safety functions are defined in IEC 61800-5-2:

| Function | Description | Stop Category (IEC 60204-1) |
| --- | --- | --- |
| STO (Safe Torque Off) | Removes torque-producing energy | 0 |
| SS1 (Safe Stop 1) | Controlled decel, then STO | 1 |
| SS2 (Safe Stop 2) | Controlled decel, then safe operating stop | 2 |
| SOS (Safe Operating Stop) | Monitors standstill while torque is held | — |
| SLS (Safely-Limited Speed) | Monitors speed limit | — |
| SDI (Safe Direction) | Prevents motion in one direction | — |
| SLP (Safely-Limited Position) | Monitors position window | — |
| SBC (Safe Brake Control) | Safe brake actuation | — |

**Safety over the network (black-channel principle)**: the safe protocol layer adds sequence counters, time-stamps or watchdogs, and CRCs on top of a standard transport, so the standard network is not itself safety-certified.

| Protocol | Network | Notes |
| --- | --- | --- |
| FSoE (Safety over EtherCAT) | EtherCAT | Safe container inside process data |
| PROFIsafe | PROFIBUS, PROFINET | F-parameters include watchdog time and source/destination addresses |
| CIP Safety | EtherNet/IP, DeviceNet | Safety connections with timestamp and CRC |
| openSAFETY | POWERLINK, others | Network-independent |
| CC-Link IE Safety | CC-Link IE |  |

**Design rules**

- Treat STO as an independent function. Hardwired STO (dual-channel terminals) remains common and does not depend on network health.
- Safe reaction time must account for the safety watchdog and the drive's internal response: $T_{reaction} \approx T_{watchdog} + T_{drive}$ plus controller processing.
- Safety parameters (addresses, watchdog times) must be validated and documented. Changes require re-validation.
- Verify achievable SIL/PL, PFH, and proof-test intervals in the drive and safety controller documentation.

---

### Redundancy and Availability

| Mechanism | Standard | Typical Recovery | Notes |
| --- | --- | --- | --- |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | 10 ms to 500 ms (profile-dependent) | PROFINET RT rings; not suitable for IRT-synchronized axes |
| MRPD | PROFINET IRT | Bumpless where supported | Planned duplication for IRT |
| DLR (Device Level Ring) | ODVA | Milliseconds range [Unverified exact figure] | EtherNet/IP ring |
| EtherCAT cable redundancy | ETG | Bumpless on single break | Requires second master port |
| Sercos III ring | Sercos | Automatic ring-to-line fallback |  |
| HSR / PRP | IEC 62439-3 | Zero recovery time | Duplicate frames on two paths |

Design guidance:

- Match recovery time to the process. A 200 ms ring recovery may trip drives' communication-loss watchdogs. Set watchdogs longer than ring recovery.
- Controller redundancy requires bumpless transfer of axis state and consistent drive watchdog handling.
- Redundancy protocols do not replace safe-state design for the machine.

---

### Installation and EMC Practices

Drive systems are strong EMI sources: fast switching edges (high dv/dt) on motor cables couple noise into signal and network cables.

- Use shielded motor cables with 360° shield termination at both the drive and the motor.
- Separate power cables from network and encoder cables. Cross at right angles where unavoidable.
- Use industrial shielded Ethernet cable (S/FTP, Cat 5e or better) and industrial connectors (M12 D-coded or shielded RJ45). Respect the 100 m limit per 100BASE-TX segment.
- Provide low-impedance bonding between drive, motor, and panel. Follow the equipotential bonding plan to avoid ground loops through shields.
- Consider output filters (dv/dt or sine filters) for long motor cables, and mitigate bearing currents where relevant.
- Use only network components compatible with the protocol. IRT and EtherCAT segments require protocol-aware devices and must not include unmanaged commercial switches in the real-time path.
- Document and label the topology. PROFINET IRT and EtherCAT depend on it for configuration.

---

### Commissioning Workflow

```mermaid
flowchart TD
    A["Define motion architecture and axis requirements"] --> B["Select network, topology, and cycle time"]
    B --> C["Import device description files: ESI, GSDML, EDS, XDD"]
    C --> D["Assign device names or addresses"]
    D --> E["Configure PDOs, telegrams, or assemblies"]
    E --> F["Configure axis scaling, limits, and modes"]
    F --> G["Verify network states and WKC or connection health"]
    G --> H["Test drive enable, direction, and homing at low speed"]
    H --> I["Tune current, velocity, and position loops"]
    I --> J["Validate safety functions and watchdog reactions"]
    J --> K["Back up configurations and document revisions"]
```

**Step details**

1. **Description files**: ESI (EtherCAT), GSDML (PROFINET), EDS (CIP), XDD (POWERLINK).
2. **Naming and addressing**: PROFINET device names (and IP), EtherNet/IP IP addresses and RPI, EtherCAT automatic addressing or fixed aliases.
3. **First motion**: enable with reduced torque/current limits, short travel, and the emergency stop path verified.
4. **Tuning**: tune current loop first, then velocity, then position, with feedforward last. Measure with the drive's scope or a controller trace.
5. **Fault testing**: pull a cable, remove a device, and power-cycle the controller to verify the configured watchdog and fault reactions.
6. **Version control**: store project, drive parameter sets, firmware versions, and safety checksums together.

---

### Code Examples

#### PLCopen Motion Sequence in Structured Text

This example shows an IEC 61131-3 sequence for power, home, and absolute move. Function block input names follow the PLCopen standard, but library names and extra inputs vary by runtime (for example CODESYS SM3, TwinCAT Tc2_MC2).

```iecst
PROGRAM PRG_Axis1
VAR
    Axis1      : AXIS_REF;
    fbPower    : MC_Power;
    fbReset    : MC_Reset;
    fbHome     : MC_Home;
    fbMove     : MC_MoveAbsolute;
    fbStop     : MC_Stop;

    xEnable    : BOOL;
    xStop      : BOOL;

    rPosition  : LREAL := 250.0;     // mm
    rVelocity  : LREAL := 500.0;     // mm/s
    rAccel     : LREAL := 5000.0;    // mm/s^2
    rDecel     : LREAL := 5000.0;    // mm/s^2
    rJerk      : LREAL := 50000.0;   // mm/s^3

    eState     : INT := 0;
END_VAR

// State machine: set commands first, then call function blocks
CASE eState OF
    0:  // Enable power stage
        xEnable := TRUE;
        IF fbPower.Status THEN
            eState := 10;
        END_IF;

    10: // Home axis
        fbHome.Execute := TRUE;
        IF fbHome.Done THEN
            fbHome.Execute := FALSE;
            eState := 20;
        END_IF;

    20: // Absolute move
        fbMove.Execute := TRUE;
        IF fbMove.Done THEN
            fbMove.Execute := FALSE;
            eState := 30;
        END_IF;

    30: // Idle
        ;

    90: // Error recovery
        fbReset.Execute := TRUE;
        IF fbReset.Done THEN
            fbReset.Execute := FALSE;
            eState := 0;
        END_IF;
END_CASE;

IF fbPower.Error OR fbHome.Error OR fbMove.Error THEN
    eState := 90;
END_IF;

// Function block calls (every scan)
fbPower(Axis := Axis1, Enable := xEnable,
        Enable_Positive := TRUE, Enable_Negative := TRUE);
fbReset(Axis := Axis1);
fbHome(Axis := Axis1, Position := 0.0);
fbMove(Axis := Axis1, Position := rPosition, Velocity := rVelocity,
       Acceleration := rAccel, Deceleration := rDecel, Jerk := rJerk);
fbStop(Axis := Axis1, Execute := xStop, Deceleration := rDecel, Jerk := rJerk);
```

#### EtherCAT Master with SOEM: CiA 402 CSP Drive

This C example uses SOEM (Simple Open EtherCAT Master) to configure a single CiA 402 drive in Cyclic Synchronous Position mode with Distributed Clocks. API names correspond to SOEM 1.4.x. Newer major versions may differ [Unverified]. It is a demonstration only: it has no following-error supervision, travel limits, or safety logic.

```c
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <sched.h>
#include <signal.h>
#include "ethercat.h"   /* SOEM */

#define CYCLE_NS      1000000       /* 1 ms cycle */
#define SYNC_SHIFT_NS 250000        /* SYNC0 shift after frame arrival (tune) */
#define NSEC_PER_SEC  1000000000L
#define VMAX_CNT      50.0          /* counts per cycle */
#define AMAX_CNT      0.05          /* counts per cycle^2 */

#pragma pack(push, 1)
typedef struct {
    uint16_t controlword;       /* 0x6040:0 */
    int32_t  target_position;   /* 0x607A:0 */
    int8_t   modes_of_op;       /* 0x6060:0 */
} rx_pdo_t;

typedef struct {
    uint16_t statusword;        /* 0x6041:0 */
    int32_t  actual_position;   /* 0x6064:0 */
    int8_t   modes_display;     /* 0x6061:0 */
} tx_pdo_t;
#pragma pack(pop)

static char IOmap[4096];
static volatile sig_atomic_t running = 1;

static void on_sigint(int s) { (void)s; running = 0; }

static int sdo_u8(uint16 s, uint16 i, uint8 sub, uint8_t v)
{ return ec_SDOwrite(s, i, sub, FALSE, sizeof(v), &v, EC_TIMEOUTRXM); }
static int sdo_i8(uint16 s, uint16 i, uint8 sub, int8_t v)
{ return ec_SDOwrite(s, i, sub, FALSE, sizeof(v), &v, EC_TIMEOUTRXM); }
static int sdo_u16(uint16 s, uint16 i, uint8 sub, uint16_t v)
{ return ec_SDOwrite(s, i, sub, FALSE, sizeof(v), &v, EC_TIMEOUTRXM); }
static int sdo_u32(uint16 s, uint16 i, uint8 sub, uint32_t v)
{ return ec_SDOwrite(s, i, sub, FALSE, sizeof(v), &v, EC_TIMEOUTRXM); }

/* Called by SOEM during PRE-OP -> SAFE-OP transition */
static int drive_setup(uint16 slave)
{
    /* RxPDO 0x1600: controlword, target position, mode of operation */
    sdo_u8 (slave, 0x1600, 0, 0);
    sdo_u32(slave, 0x1600, 1, 0x60400010);
    sdo_u32(slave, 0x1600, 2, 0x607A0020);
    sdo_u32(slave, 0x1600, 3, 0x60600008);
    sdo_u8 (slave, 0x1600, 0, 3);

    /* TxPDO 0x1A00: statusword, actual position, mode display */
    sdo_u8 (slave, 0x1A00, 0, 0);
    sdo_u32(slave, 0x1A00, 1, 0x60410010);
    sdo_u32(slave, 0x1A00, 2, 0x60640020);
    sdo_u32(slave, 0x1A00, 3, 0x60610008);
    sdo_u8 (slave, 0x1A00, 0, 3);

    /* SyncManager assignment */
    sdo_u8 (slave, 0x1C12, 0, 0);
    sdo_u16(slave, 0x1C12, 1, 0x1600);
    sdo_u8 (slave, 0x1C12, 0, 1);
    sdo_u8 (slave, 0x1C13, 0, 0);
    sdo_u16(slave, 0x1C13, 1, 0x1A00);
    sdo_u8 (slave, 0x1C13, 0, 1);

    /* Interpolation time period: 1 x 10^-3 s */
    sdo_u8 (slave, 0x60C2, 1, 1);
    sdo_i8 (slave, 0x60C2, 2, -3);

    /* Enable SYNC0 on the drive */
    ec_dcsync0(slave, TRUE, CYCLE_NS, SYNC_SHIFT_NS);
    return 1;
}

/* Maps a CiA 402 statusword to the next controlword */
static uint16_t next_controlword(uint16_t sw)
{
    if ((sw & 0x004F) == 0x0040) return 0x0006;  /* switch on disabled -> shutdown   */
    if ((sw & 0x006F) == 0x0021) return 0x0007;  /* ready to switch on -> switch on  */
    if ((sw & 0x006F) == 0x0023) return 0x000F;  /* switched on -> enable operation  */
    if ((sw & 0x006F) == 0x0027) return 0x000F;  /* operation enabled -> stay        */
    if ((sw & 0x004F) == 0x0008) return 0x0080;  /* fault -> reset (rising edge)     */
    return 0x0000;
}

static void add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

int main(int argc, char *argv[])
{
    if (argc < 2) { printf("Usage: %s <ifname>\n", argv[0]); return 1; }
    signal(SIGINT, on_sigint);

    if (!ec_init(argv[1])) { printf("ec_init failed on %s\n", argv[1]); return 1; }
    if (ec_config_init(FALSE) <= 0) { printf("No slaves found\n"); ec_close(); return 1; }

    ec_slave[1].PO2SOconfig = drive_setup;   /* hook before SAFE-OP */
    ec_config_map(&IOmap);
    ec_configdc();
    ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);

    int expectedWKC = (ec_group[0].outputsWKC * 2) + ec_group[0].inputsWKC;
    printf("Slaves: %d, expected WKC: %d\n", ec_slavecount, expectedWKC);

    rx_pdo_t *rx = (rx_pdo_t *)ec_slave[1].outputs;
    tx_pdo_t *tx = (tx_pdo_t *)ec_slave[1].inputs;

    /* Valid outputs must be sent before requesting OP */
    memset(rx, 0, sizeof(*rx));
    ec_send_processdata();
    ec_receive_processdata(EC_TIMEOUTRET);

    ec_slave[0].state = EC_STATE_OPERATIONAL;
    ec_writestate(0);
    for (int i = 0; i < 200 && ec_slave[0].state != EC_STATE_OPERATIONAL; i++) {
        ec_send_processdata();
        ec_receive_processdata(EC_TIMEOUTRET);
        ec_statecheck(0, EC_STATE_OPERATIONAL, 50000);
    }
    if (ec_slave[0].state != EC_STATE_OPERATIONAL) {
        printf("OP not reached\n"); ec_close(); return 1;
    }

    /* Real-time scheduling (requires privileges; PREEMPT_RT recommended) */
    struct sched_param sp = { .sched_priority = 80 };
    sched_setscheduler(0, SCHED_FIFO, &sp);

    double pos_cmd = (double)tx->actual_position;
    double vel = 0.0;
    rx->modes_of_op = 8;                     /* CSP */
    rx->target_position = tx->actual_position;

    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);

    while (running) {
        add_ns(&t, CYCLE_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &t, NULL);

        ec_send_processdata();
        int wkc = ec_receive_processdata(EC_TIMEOUTRET);
        if (wkc < expectedWKC) continue;     /* skip cycle on WKC mismatch */

        uint16_t sw = tx->statusword;
        rx->controlword = next_controlword(sw);

        if ((sw & 0x006F) == 0x0027) {       /* operation enabled */
            if (vel < VMAX_CNT) vel += AMAX_CNT;
            pos_cmd += vel;
            rx->target_position = (int32_t)pos_cmd;
        } else {                             /* track actual to avoid a jump on enable */
            vel = 0.0;
            pos_cmd = (double)tx->actual_position;
            rx->target_position = tx->actual_position;
        }
    }

    ec_slave[0].state = EC_STATE_INIT;
    ec_writestate(0);
    ec_close();
    return 0;
}
```

**Output** (illustrative)

```text
Slaves: 1, expected WKC: 3
```

During operation, a statusword such as 0x1637 (operation enabled, target reached) is typical. The exact bits vary by drive.

**Notes**

- In CSP, set the target position equal to the actual position before enabling operation to avoid a position jump.
- A fault reset needs a rising edge on bit 7. Production code should return to 0x0000 between reset attempts and limit retries.
- Real masters also handle slave state recovery, lost-link detection, and DC drift monitoring.
- Link against SOEM (for example `-lsoem`). Run with the privileges required for raw sockets and real-time scheduling.

---

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| WKC mismatch, slaves fall to SAFE-OP | Cable or connector fault, EMI, mapping mismatch, power loss at a node | ESC error counters (RX error ~0x0300+, lost link ~0x0310); compare ENI to the actual topology; replace suspect cable |
| Velocity ripple or jerky motion | Network jitter, command quantization, unsynchronized cycles, poor feedforward | Scope the SYNC0 or isochronous timing; enable interpolation; synchronize controller and drive cycles |
| Following-error fault | Wrong scaling, insufficient torque limit, tuning, mechanical binding, command latency | Verify scaling; review feedforward; check torque limit and trace |
| Axis jumps on enable (CSP) | Target position not initialized to actual position | Initialize setpoint before enabling operation |
| Distributed-clock sync loss | Reference clock issue, topology change, cable errors | Review DC registers and system time difference; check cable quality |
| PROFINET IRT sync lost or topology mismatch | Port wiring differs from engineered topology, non-IRT device in IRT path | Compare LLDP neighbors to the plan; verify device names |
| CIP connection timeouts | RPI too aggressive, overloaded network, multicast flooding | Check RPI and timeout multiplier; enable IGMP snooping; review bandwidth |
| Drive faults on startup | Communication watchdog active before cyclic data starts | Adjust watchdog timing; verify state sequence |
| Position drift after power cycle | Incremental encoder without homing, absolute encoder battery or multi-turn issue | Verify homing; check encoder battery or reference |

**Tools**

- **Wireshark** with EtherCAT and PROFINET dissectors for frame-level analysis.
- Vendor engineering tools for oscilloscope/trace (TwinCAT Scope, Studio 5000 motion analyzers, TIA Portal trace, drive commissioning software).
- Hardware tools: Ethernet TAPs for passive capture, and an oscilloscope on encoder or SYNC signals.

Behavior and register addresses vary by device and firmware. Confirm them in the vendor documentation.

---

### Cybersecurity and Segmentation

Real-time motion protocols such as EtherCAT and PROFINET IRT lack native authentication and operate at Layer 2. Protect them through architecture:

- Isolate the motion network physically. Do not connect it directly to plant or enterprise networks.
- Apply **IEC 62443** zones and conduits. Place the controller's second network port in a supervisory zone with a firewall or industrial DMZ between zones.
- Disable unused services on drives and controllers (web servers, FTP, SNMP defaults), and change default credentials.
- Prefer secured protocols at supervisory level: OPC UA with signing and encryption. Modbus has no built-in authentication.
- PROFINET defines security classes for authenticated and secured communication [Unverified for deployed device support]. Check device capability before relying on it.
- Control firmware updates, validate image integrity, and keep an inventory of drive and controller firmware versions.
- Restrict physical access to switch ports and use port security where supported.

---

### Design Checklist and Common Pitfalls

**Selection guide**

| Requirement | Suggested Approach |
| --- | --- |
| Pump, fan, or conveyor speed control | VFD with standard telegram (PROFINET telegram 1), CIP assemblies, or Modbus TCP, non-isochronous |
| Multi-axis synchronized machine | EtherCAT, PROFINET IRT, Sercos III, or CIP Motion with CSP, or drive-based sync with cams |
| CNC or robot kinematics | Sub-250 µs real-time Ethernet with distributed clocks |
| Retrofit with legacy drives | CANopen, analog plus encoder, or protocol gateway |
| Single vendor ecosystem | Align with controller vendor's native network (for example CIP Motion for EtherNet/IP controllers, PROFINET IRT for PROFINET controllers, EtherCAT for EtherCAT-native controllers) |

**Design checklist**

- Define which device closes position, velocity, and current loops.
- Calculate cycle time, jitter budget, and bandwidth with margin.
- Confirm drive support for the required profile mode (CSP/CSV/CST, telegram, or assembly).
- Plan topology, redundancy, and cable lengths.
- Define the safety architecture (hardwired STO plus safe network functions).
- Configure and test communication-loss reactions.
- Segment the motion network from plant networks and plan secure remote access.
- Plan parameter backup, firmware management, and spare-part strategy.

**Common pitfalls**

- Using unmanaged or non-compliant switches in an IRT or EtherCAT real-time path.
- Mixing real-time and bulk traffic without prioritization or segmentation.
- Mismatched cycle times between controller task, network, and drive loop causing aliasing.
- Forgetting to initialize position setpoints before enabling operation.
- Writing non-volatile drive parameters cyclically.
- Relying on the standard network channel for safety.
- Leaving comm-loss watchdogs at defaults without matching them to ring recovery time.
- Poor shield termination and grounding causing intermittent frame errors.

---

**Conclusion**

Drive and motion network integration combines control architecture, deterministic communication, and standardized drive behavior. Successful designs start by deciding where each control loop closes. They then select a network whose determinism and synchronization match the application, adopt a drive profile (CiA 402, PROFIdrive, CIP Motion, or Sercos) to standardize behavior, and treat safety, redundancy, installation quality, and security as part of the design rather than afterthoughts. Process drives need robust speed-reference interfaces with well-defined fault behavior. Coordinated machines need isochronous real-time networks with distributed clocks or equivalent time synchronization.

**Related Topics**

- CiA 402 object dictionary in depth (homing methods, touch probe, profile modes)
- EtherCAT master development and real-time Linux tuning (PREEMPT_RT, IgH, SOEM, commercial stacks)
- PROFINET IRT engineering (topology planning, GSDML, PTCP analysis)
- CIP Motion axis configuration and Logix motion instruction sets
- PLCopen Motion Control Parts 2–5 (gearing, camming, coordinated motion, homing)
- Electronic cam and gear design for converting and packaging machines
- Servo tuning methodology (current, velocity, position loop tuning and feedforward)
- IEC 61800-5-2 safe motion functions and safety network design
- Time-Sensitive Networking configuration and OPC UA FX
- Industrial Ethernet switch selection, VLANs, QoS, and multicast management
- Motor and drive EMC design and cable shielding practice
- Predictive maintenance and condition monitoring from drive data using OPC UA and MQTT