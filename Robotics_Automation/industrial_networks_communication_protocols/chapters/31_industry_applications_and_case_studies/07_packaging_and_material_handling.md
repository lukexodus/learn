## Packaging and Material Handling


### Prerequisites

Packaging and material handling is an application domain of industrial networking. It adds nothing new to the protocols themselves. Before the domain makes sense, these building blocks are needed:

| Prerequisite | One-line refresher |
| --- | --- |
| **Cyclic (implicit) I/O** | A controller and device exchange fixed-size process data at a fixed period (for example every 2 ms) without per-message requests. |
| **Acyclic (explicit) messaging** | On-demand request/response used for parameters, diagnostics and recipes. |
| **Determinism and jitter** | Determinism means a message arrives within a bounded time. Jitter is the variation in that time. |
| **PLC scan cycle** | A PLC repeats read inputs, execute logic, write outputs. Network update time and scan time together determine reaction time. |
| **Incremental (quadrature) encoder** | A sensor that emits pulses proportional to shaft rotation, used to measure conveyor position and speed. |
| **Safety network layer** | A "black channel" protocol layer (CIP Safety, PROFIsafe, FSoE) that detects corruption, delay, loss, repetition and misrouting on a standard network. |

**Checkpoint:** If a message arrives on average in 1 ms but sometimes in 6 ms, which quantity matters more for a labeler: the average or the worst case? The worst case (jitter), because position error scales with the largest delay.

### Domain Overview

**Packaging** places a product into its protective or marketing container. **Material handling** moves, stores, buffers and sorts products and loads. In practice the two form one continuous flow:

| Packaging level | Example | Typical equipment |
| --- | --- | --- |
| Primary | Bottle, blister, pouch | Filler, capper, form-fill-seal |
| Secondary | Carton, tray, shrink-wrapped multipack | Cartoner, case packer, wrapper |
| Tertiary | Pallet load | Palletizer, stretch wrapper, pallet labeler |
| Intralogistics | Storage and transport | Conveyors, sorters, AS/RS, AGV/AMR |

### Concrete Example Before Principles

Follow one beverage bottle through a line running at 600 bottles/min:

1. **Depalletizer and unscrambler** feed empty bottles at 10 bottles/s.
2. **Filler** (rotary, synchronized to the capper by a shared virtual master axis) fills each bottle.
3. **Capper** applies the cap.
4. **Inspection vision** checks fill level and cap. A failed bottle must be ejected a fixed distance downstream.
5. **Labeler** applies a label aligned to a registration mark.
6. **Case packer** (delta robots with vision tracking) places 24 bottles in a case.
7. **Palletizer** (articulated robot) builds layers on a pallet.
8. **Stretch wrapper and pallet labeler** apply an SSCC label.
9. **Warehouse conveyors and AS/RS** route the pallet by a warehouse system's command.

The network faces four different demands in this flow:

- **Motion synchronization** at microsecond-to-sub-millisecond jitter (filler/capper).
- **Position-critical triggering** at millisecond level (reject, labeler, vision).
- **Coordination and state management** at tens-to-hundreds of milliseconds (line controller).
- **Business integration** at seconds (warehouse/MES).

### Core Principles

**Key Points**

- **Match the protocol class to the timing class.** Do not use a supervisory protocol for motion, or a motion fieldbus for enterprise integration.
- **Position, not time, is the real unit.** On a moving conveyor, every millisecond of latency is a distance error: $\Delta x = v \cdot t_{latency}$.
- **Machines are modular.** Machines from different OEMs must be commanded and monitored uniformly (PackML).
- **Safety is networked.** Light curtains, E-stops and robot cells share the network through safety protocols.
- **Flow is a control problem.** Buffers (accumulation) decouple machines of different speeds and availability.

### Timing Classes and Protocol Selection

| Timing class | Typical requirement | Typical function | Candidate technologies |
| --- | --- | --- | --- |
| Hard motion sync | Cycle ≤ 1 ms, jitter ≤ 1 µs (EtherCAT, PROFINET IRT), often < 1 µs (varies by implementation) | Filler/capper, cams, gearing, robot axes | EtherCAT, PROFINET IRT, SERCOS III, POWERLINK, CIP Motion over EtherNet/IP, CC-Link IE TSN |
| Fast I/O | 1–10 ms | Sensors, reject gates, valves | PROFINET RT, EtherNet/IP, EtherCAT, IO-Link |
| Safety | Safety response time budgeted per risk assessment | E-stop, guards, light curtains | PROFIsafe, CIP Safety, FSoE |
| Line coordination | 50–500 ms | State, mode, speed command, counts | PackML over OPC UA, EtherNet/IP, PROFINET |
| Basic discrete conveyor I/O | 5–10 ms | Zone sensors, motorized rollers | AS-Interface, IO-Link, EtherNet/IP I/O blocks |
| Supervisory/IIoT | 0.1–10 s | OEE, alarms, recipes | OPC UA, MQTT/Sparkplug B |
| Business | Seconds–minutes | Orders, pallet destinations, serialization | REST/SOAP/MQTT, database links, WMS/WCS interfaces |

[Unverified] Exact cycle and jitter figures vary by vendor hardware, topology, and configuration. Verify against device datasheets.

### Network Architecture

(svg_diagram) below shows a typical layered architecture for a packaging line.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 530" width="900" height="530" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="900" height="530" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Packaging Line Network Architecture (svg_diagram)</text>
<rect x="20" y="36" width="860" height="86" fill="#eef3fb" stroke="#7a8fb3" />
<text x="30" y="52" font-weight="bold" fill="#1d3557">Enterprise and Operations (Purdue Levels 4 and 3)</text>
<rect x="50" y="62" width="150" height="48" fill="#ffffff" stroke="#1d3557" />
<text x="125" y="90" text-anchor="middle" fill="#111111">ERP</text>
<rect x="250" y="62" width="150" height="48" fill="#ffffff" stroke="#1d3557" />
<text x="325" y="90" text-anchor="middle" fill="#111111">MES / WMS</text>
<rect x="450" y="62" width="150" height="48" fill="#ffffff" stroke="#1d3557" />
<text x="525" y="90" text-anchor="middle" fill="#111111">OEE / Historian</text>
<rect x="650" y="62" width="200" height="48" fill="#ffffff" stroke="#1d3557" />
<text x="750" y="90" text-anchor="middle" fill="#111111">Serialization L3 Server</text>
<rect x="20" y="140" width="860" height="86" fill="#eef8f0" stroke="#6f9c7a" />
<text x="30" y="156" font-weight="bold" fill="#1b4332">Line Supervision (Purdue Level 2) - OPC UA / MQTT</text>
<rect x="50" y="166" width="150" height="48" fill="#ffffff" stroke="#1b4332" />
<text x="125" y="186" text-anchor="middle" fill="#111111">Line Controller</text>
<text x="125" y="202" text-anchor="middle" fill="#111111">(PackML master)</text>
<rect x="250" y="166" width="150" height="48" fill="#ffffff" stroke="#1b4332" />
<text x="325" y="195" text-anchor="middle" fill="#111111">SCADA / HMI</text>
<rect x="450" y="166" width="150" height="48" fill="#ffffff" stroke="#1b4332" />
<text x="525" y="195" text-anchor="middle" fill="#111111">WCS</text>
<rect x="650" y="166" width="200" height="48" fill="#ffffff" stroke="#1b4332" />
<text x="750" y="186" text-anchor="middle" fill="#111111">AMR Fleet Manager</text>
<text x="750" y="202" text-anchor="middle" fill="#111111">(VDA 5050 over MQTT)</text>
<rect x="20" y="242" width="860" height="30" fill="#fff4e0" stroke="#b9822f" />
<text x="450" y="262" text-anchor="middle" fill="#111111">Managed Industrial Ethernet Backbone (ring: MRP / DLR / RSTP; IEC 62443 zones and conduits)</text>
<rect x="20" y="290" width="860" height="94" fill="#f6eefb" stroke="#8a6aa8" />
<text x="30" y="306" font-weight="bold" fill="#3b2457">Machine Control (Purdue Level 1)</text>
<rect x="40" y="316" width="150" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="115" y="340" text-anchor="middle" fill="#111111">Filler / Capper</text>
<text x="115" y="356" text-anchor="middle" fill="#111111">PLC + motion</text>
<rect x="210" y="316" width="150" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="285" y="340" text-anchor="middle" fill="#111111">Labeler /</text>
<text x="285" y="356" text-anchor="middle" fill="#111111">Inspection PLC</text>
<rect x="380" y="316" width="150" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="455" y="340" text-anchor="middle" fill="#111111">Case Packer</text>
<text x="455" y="356" text-anchor="middle" fill="#111111">Delta Robot Ctrl</text>
<rect x="550" y="316" width="150" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="625" y="340" text-anchor="middle" fill="#111111">Palletizer</text>
<text x="625" y="356" text-anchor="middle" fill="#111111">Robot Controller</text>
<rect x="720" y="316" width="150" height="56" fill="#ffffff" stroke="#3b2457" />
<text x="795" y="340" text-anchor="middle" fill="#111111">Conveyor / AS-RS</text>
<text x="795" y="356" text-anchor="middle" fill="#111111">Controller</text>
<rect x="20" y="402" width="860" height="110" fill="#fdecec" stroke="#b36a6a" />
<text x="30" y="418" font-weight="bold" fill="#5c1a1a">Field Level (Purdue Level 0)</text>
<rect x="40" y="428" width="150" height="70" fill="#ffffff" stroke="#5c1a1a" />
<text x="115" y="452" text-anchor="middle" fill="#111111">Servo drives</text>
<text x="115" y="468" text-anchor="middle" fill="#111111">EtherCAT / PROFINET IRT</text>
<text x="115" y="484" text-anchor="middle" fill="#111111">Encoders</text>
<rect x="210" y="428" width="150" height="70" fill="#ffffff" stroke="#5c1a1a" />
<text x="285" y="452" text-anchor="middle" fill="#111111">IO-Link masters</text>
<text x="285" y="468" text-anchor="middle" fill="#111111">Photoeyes, valves,</text>
<text x="285" y="484" text-anchor="middle" fill="#111111">smart sensors</text>
<rect x="380" y="428" width="150" height="70" fill="#ffffff" stroke="#5c1a1a" />
<text x="455" y="452" text-anchor="middle" fill="#111111">Vision cameras</text>
<text x="455" y="468" text-anchor="middle" fill="#111111">GigE Vision +</text>
<text x="455" y="484" text-anchor="middle" fill="#111111">hardware trigger</text>
<rect x="550" y="428" width="150" height="70" fill="#ffffff" stroke="#5c1a1a" />
<text x="625" y="452" text-anchor="middle" fill="#111111">Safety I/O</text>
<text x="625" y="468" text-anchor="middle" fill="#111111">Light curtains, E-stops</text>
<text x="625" y="484" text-anchor="middle" fill="#111111">PROFIsafe / CIP Safety / FSoE</text>
<rect x="720" y="428" width="150" height="70" fill="#ffffff" stroke="#5c1a1a" />
<text x="795" y="452" text-anchor="middle" fill="#111111">Motorized rollers</text>
<text x="795" y="468" text-anchor="middle" fill="#111111">AS-Interface / ENIP</text>
<text x="795" y="484" text-anchor="middle" fill="#111111">Barcode / RFID readers</text>
<line x1="450" y1="122" x2="450" y2="140" stroke="#444444" stroke-width="2" />
<line x1="450" y1="226" x2="450" y2="242" stroke="#444444" stroke-width="2" />
<line x1="450" y1="272" x2="450" y2="290" stroke="#444444" stroke-width="2" />
<line x1="450" y1="384" x2="450" y2="402" stroke="#444444" stroke-width="2" />
</svg>

**Topology choices**

| Topology | Use | Redundancy standard | Notes |
| --- | --- | --- | --- |
| Line (daisy chain) | Within a machine (EtherCAT, PROFINET with embedded switches) | None | Cheapest. A single cable break splits the network. |
| Ring | Machine-to-machine backbone | MRP (IEC 62439-2), DLR (ODVA), RSTP (IEEE 802.1D/802.1w) | RSTP recovery is typically much slower than MRP or DLR. |
| Star | Cabinet to remote I/O | Optional dual-homing | Easy diagnostics. |
| Parallel redundant (PRP/HSR) | Critical zero-recovery needs | IEC 62439-3 | Duplicates frames, so no recovery time but double the cabling. |

[Unverified] MRP supports configurable recovery profiles (the standard profile is commonly 200 ms, with faster profiles down to the ~10 ms range). Actual values depend on device support and ring size.

**Layer 2/4 identifiers worth knowing for troubleshooting**

| Protocol | Transport |
| --- | --- |
| PROFINET RT/IRT | EtherType `0x8892` (Layer 2) |
| EtherCAT | EtherType `0x88A4` (Layer 2) |
| EtherNet/IP explicit | TCP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 (unicast or multicast) |
| Modbus TCP | TCP 502 |
| OPC UA binary | TCP 4840 (default) |
| MQTT | TCP 1883 (plain), 8883 (TLS) |

### Worked Timing and Throughput Calculations

#### Position Error from Latency

$$\Delta x = v \cdot t_{latency}$$

**Example:** conveyor speed $v = 0.5\ \text{m/s}$, total reaction latency (sensor filter + network + PLC scan + output update) $t = 10\ \text{ms}$:

$$\Delta x = 0.5 \times 0.010 = 0.005\ \text{m} = 5\ \text{mm}$$

At a 600 bottles/min line, product pitch is $60/600 = 0.1\ \text{s}$ per bottle. If the product pitch on the conveyor is 100 mm, the 5 mm error is 5% of the pitch. That is acceptable for a reject gate but poor for label placement. Position-critical functions are therefore latched in hardware (encoder capture) instead of timed through the network.

#### Encoder Resolution

Roller diameter 100 mm, encoder 1024 PPR, quadrature ×4 decoding:

$$\text{counts/rev} = 1024 \times 4 = 4096$$



$$\text{resolution} = \frac{\pi \times 100\ \text{mm}}{4096} \approx 0.0767\ \text{mm/count}$$

A reject station 800 mm downstream of the inspection point corresponds to:

$$\frac{800}{0.0767} \approx 10{,}430\ \text{counts}$$

#### Frame Time and Network Utilization

A minimum Ethernet frame is 64 bytes plus 8 bytes preamble and 12 bytes inter-frame gap, which is 84 bytes (672 bits) on the wire. At 100 Mbit/s:

$$t_{frame} = \frac{672}{100 \times 10^6} = 6.72\ \mu s$$

For 50 devices each exchanging one minimum-size frame in each direction per cycle (a simplification; real cyclic frames, switch latency and non-real-time traffic add overhead):

$$t_{cycle,load} = 100 \times 6.72\ \mu s = 672\ \mu s$$

With a 4 ms update cycle the cyclic load is $672/4000 \approx 16.8\%$ of link capacity at the busiest segment.

#### Accumulation Buffer Sizing (Little's Law)

$$L = \lambda \cdot W$$

where $L$ is the number of items in the buffer, $\lambda$ the arrival rate and $W$ the time held.

**Example:** product rate 300/min ($\lambda = 5\ \text{items/s}$), required ride-through of a 120 s downstream stoppage:

$$L = 5 \times 120 = 600\ \text{items}$$

With a 100 mm pitch on a single lane, that is 60 m of accumulation conveyor, or an equivalent buffer using multiple lanes. This explains why buffer conveyors report fill level to the line controller, which then slows upstream machines.

#### Overall Equipment Effectiveness

$$OEE = A \times P \times Q$$

**Example:** availability 90%, performance 95%, quality 99%:

$$OEE = 0.90 \times 0.95 \times 0.99 \approx 0.846 = 84.6\%$$

Network quality affects $A$ (stops from communication faults, long recovery), $P$ (slow-downs from lost sync), and $Q$ (misplaced labels, missed rejects).

### PackML: Standardized Machine State and Mode Control

**PackML** (from the OMAC packaging working group; documented in ISA-TR88.00.02) defines a common **state model**, **unit modes**, and a **tag set** for packaging machines, so a line controller can command and monitor machines from different suppliers uniformly. The standard builds on the ISA-88 batch control concepts.

**State model (17 states)**: Aborted, Aborting, Clearing, Complete, Completing, Execute, Held, Holding, Idle, Resetting, Starting, Stopped, Stopping, Suspended, Suspending, Unholding, Unsuspending. States are either **Acting** (transient, ends automatically when its work is done, for example Starting) or **Wait** (stable until a command, for example Idle).

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting : Reset
    Resetting --> Idle : State Complete
    Idle --> Starting : Start
    Starting --> Execute : State Complete
    Execute --> Completing : State Complete
    Completing --> Complete : State Complete
    Complete --> Resetting : Reset
    Execute --> Holding : Hold
    Holding --> Held : State Complete
    Held --> Unholding : Unhold
    Unholding --> Execute : State Complete
    Execute --> Suspending : Suspend
    Suspending --> Suspended : State Complete
    Suspended --> Unsuspending : Unsuspend
    Unsuspending --> Execute : State Complete
    Execute --> Stopping : Stop
    Stopping --> Stopped : State Complete
    Execute --> Aborting : Abort
    Aborting --> Aborted : State Complete
    Aborted --> Clearing : Clear
    Clearing --> Stopped : State Complete
```

The diagram shows representative transitions only. In the standard, Stop is accepted from most states and Abort from any state.

**Unit modes**: The model commonly uses Producing, Maintenance and Manual, and permits user-defined modes (for example Clean-in-Place or Setup). Each mode may enable a different subset of states.

**PackTags** (representative structure; exact names and data types vary by version and vendor implementation):

| Group | Direction | Examples |
| --- | --- | --- |
| Command | Line controller → machine | `Cmd.UnitMode`, `Cmd.CntrlCmd`, `Cmd.MachSpeed` |
| Status | Machine → line controller | `Stat.UnitModeCurrent`, `Stat.StateCurrent`, `Stat.MachSpeed` |
| Admin | Machine → line controller | Stop reason, alarm lists, produced/defective counts |

**Why this matters for networks:** PackML turns a machine into a small, fixed-interface object. The interface can be exposed through Logix/EtherNet/IP tags, PROFINET shared data, or OPC UA. An OPC Foundation companion specification for PackML exists. Confirm the current version and information model in the OPC Foundation documentation before implementing.

**Example: reading PackML state over OPC UA (Python, `asyncua`)**

```python
import asyncio
from asyncua import Client

# Node IDs are illustrative; real identifiers depend on the vendor's information model.
URL = "opc.tcp://192.168.10.20:4840"
STATE_NODE = "ns=2;s=Filler.Status.StateCurrent"
SPEED_NODE = "ns=2;s=Filler.Status.MachSpeed"

PACKML_STATES = {
    1: "Clearing", 2: "Stopped", 3: "Starting", 4: "Idle", 5: "Suspended",
    6: "Execute", 7: "Stopping", 8: "Aborting", 9: "Aborted", 10: "Holding",
    11: "Held", 12: "Unholding", 13: "Suspending", 14: "Unsuspending",
    15: "Resetting", 16: "Completing", 17: "Complete",
}  # Numeric mapping follows a commonly used convention; verify against the target machine.

async def main():
    async with Client(url=URL) as client:
        state = await client.get_node(STATE_NODE).read_value()
        speed = await client.get_node(SPEED_NODE).read_value()
        print(f"State={PACKML_STATES.get(state, state)}  Speed={speed} units/min")

asyncio.run(main())
```

**Output** (example)

```text
State=Execute  Speed=600.0 units/min
```

### Motion Synchronization

Many packaging machines are **electronic line shafts**. A virtual master axis generates a reference position, and slave axes follow it through **electronic gearing** or **electronic cams**.

| Function | Mechanism | Network requirement |
| --- | --- | --- |
| Filler/capper gearing | Slave axes follow the master at a fixed ratio | Axis commands in every cycle with low jitter |
| Flying shear / cut-to-length | Cam profile referenced to material position | Registration mark latched, then position compensation |
| Flow wrapper (form-fill-seal) | Film feed, jaw and knife axes cam-coordinated | Synchronous drives, precise registration |
| Print-and-apply labeler | Label speed matches product speed at application | Encoder-referenced profile |

**Distributed clocks / time synchronization.** EtherCAT uses distributed clocks, PROFINET IRT uses a synchronized cycle with reserved time slots, and TSN-based variants use IEEE 802.1AS time synchronization. These mechanisms keep all drives acting on the same time reference.

**Registration (touch-probe) latching.** A sensor edge (for example a print mark or product leading edge) triggers a hardware input on the drive. The drive stores the exact axis position at the edge, independent of network latency. The controller reads this latched position in the next cycle and corrects the profile. This is the standard technique for removing latency from position-critical tasks.

### Fast Discrete I/O and Smart Sensors

**IO-Link (IEC 61131-9)** is a point-to-point, 3-wire (plus optional extra wires) digital interface between a master and a sensor or actuator. Key facts:

- Cable length up to 20 m, standard unshielded 3- or 5-wire cable.
- Transmission rates: COM1 4.8 kbaud, COM2 38.4 kbaud, COM3 230.4 kbaud.
- Carries cyclic process data and acyclic parameters and diagnostics.
- Supports **automatic device replacement** (the master reloads parameters to a new sensor).

In packaging, IO-Link supports format changeover (the recipe sets sensor windows, thresholds and valve parameters) and condition monitoring (contamination or temperature warnings).

**AS-Interface (ASi)** is a two-wire bus carrying data and power for simple devices, widely used on conveyors:

- ASi-3 supports up to 31 standard slaves (5 ms cycle) or 62 slaves with A/B addressing (10 ms cycle).
- ASi-5 is a newer generation with faster cycle and larger data per slave [Unverified: confirm figures against the current ASi specification].

### Safety

Packaging and material handling hazards include crushing at infeed/outfeed, rotating machinery, robot motion, and pallet access. Safety functions run on networked safety protocols that share the standard cabling.

| Concept | Description |
| --- | --- |
| Safety black channel | The safety protocol detects errors regardless of the underlying network. |
| Safety protocols | CIP Safety (EtherNet/IP), PROFIsafe (PROFINET), FSoE (EtherCAT) |
| Performance metrics | Performance Level (ISO 13849-1) or SIL (IEC 62061, IEC 61508) |
| Relevant standards (representative) | ISO 12100 (risk assessment), ISO 13849-1, IEC 62061, ISO 13855 (approach speeds and positioning of protective equipment), EN 415 series and ANSI/PMMI B155.1 (packaging machinery), EN 619 (continuous handling equipment), ISO 10218 and ISO/TS 15066 (robots and collaborative operation), ISO 3691-4 and ANSI/RIA R15.08 (driverless trucks and mobile robots) |

**Safety distance for a light curtain** (ISO 13855 form):

$$S = K \cdot T + C$$

where $S$ is the minimum distance from the hazard (mm), $K$ is the approach speed (2000 mm/s, or 1600 mm/s when $S > 500$ mm), $T$ is the total stopping time (s), and $C$ is an additional distance depending on detection capability. For detection capability $d \le 40$ mm, $C = 8(d - 14)$.

**Example** (illustrative): $d = 30$ mm, $T = 0.3$ s, where $T$ includes light curtain response, safety network response, safety logic, and drive stopping time.

$$C = 8(30 - 14) = 128\ \text{mm}$$

First attempt with $K = 2000$:

$$S = 2000 \times 0.3 + 128 = 728\ \text{mm}$$

Since $S > 500$ mm, recalculate with $K = 1600$:

$$S = 1600 \times 0.3 + 128 = 608\ \text{mm}$$

The key networking insight is that every millisecond of safety network response adds $1.6$ mm to $2$ mm of required distance. Choose safety network update and watchdog times accordingly. Always verify with the current standard and a competent safety assessment.

### Vision and Product Tracking

**Vision-guided picking** (for example a delta robot picking products from a moving conveyor):

1. A camera is **hardware-triggered** by a photoeye or encoder-derived signal.
2. At the trigger instant, the controller **latches the encoder count**.
3. The vision system returns object coordinates in the camera frame after processing (for example 20 ms).
4. The controller computes the object's current position as the detected position plus the encoder distance traveled since the latched count.

Without latching, an uncompensated 20 ms vision latency at 0.6 m/s gives $0.6 \times 0.020 = 12$ mm of error. With latching, the processing time becomes irrelevant to position accuracy because distance is derived from the encoder, not the clock.

Cameras commonly use GigE Vision (with GenICam) for image transfer. The image stream should run on a segregated VLAN or a dedicated network interface so that large traffic bursts do not disturb real-time control frames.

**Example: encoder-based reject tracking (IEC 61131-3 Structured Text)**

```iecst
// Reject tracking with a position queue. Behavior (for example counter wrap-around)
// depends on the target runtime; verify on the actual PLC.
VAR
    encCounts       : DINT;                       // free-running count from encoder input
    encLatched      : DINT;                       // hardware-latched count at inspection trigger
    inspTrig        : BOOL;                       // inspection photoeye
    inspFail        : BOOL;                       // vision result: reject this item
    rejectQueue     : ARRAY[0..63] OF DINT;       // target counts for rejection
    qHead, qTail    : USINT;
    RejectDistCnt   : DINT := 10430;              // 800 mm / 0.0767 mm per count
    trigEdge        : R_TRIG;
    fire            : BOOL;
    tpReject        : TP;
    rejectOut       : BOOL;
END_VAR

trigEdge(CLK := inspTrig);
IF trigEdge.Q AND inspFail THEN
    rejectQueue[qTail] := encLatched + RejectDistCnt;
    qTail := (qTail + 1) MOD 64;
END_IF

fire := FALSE;
IF qHead <> qTail THEN
    // Signed subtraction handles counter roll-over on two's-complement runtimes.
    IF (encCounts - rejectQueue[qHead]) >= 0 THEN
        fire  := TRUE;
        qHead := (qHead + 1) MOD 64;
    END_IF
END_IF

tpReject(IN := fire, PT := T#40MS);
rejectOut := tpReject.Q;
```

### Material Handling Systems and Communication

#### Conveyors and Sortation

**Zone-controlled accumulation conveyors** use zone sensors and motorized rollers (typically 24 VDC) controlled either by a central PLC or by distributed controllers on each zone. Common interfaces include AS-Interface, EtherNet/IP, PROFINET, or vendor-specific networks. Zone logic uses "singulation release" (a zone releases only when the next zone is clear) to prevent product contact.

**Sorters** (tilt-tray, cross-belt, sliding-shoe, pop-up wheel) combine:

- Induction with scan tunnel (barcode scanners).
- Tracking with encoders and photoeyes.
- Diverts triggered by a computed future encoder count (the same principle as the reject tracking above).

A sorter controller typically requests the destination from the WCS using a read-ID, then tracks the item until the divert point. Lost messages to the WCS lead to "no-read" or recirculation, so WCS communication needs timeout and default-destination handling.

#### Identification

| Technology | Standard/format | Notes |
| --- | --- | --- |
| 1D/2D barcode | GS1-128, GS1 DataMatrix, SSCC (18 digits) | Camera-based or laser scanners, output over EtherNet/IP, PROFINET, or TCP/serial |
| HF RFID | ISO/IEC 15693 | Short range, tote-level use |
| UHF RFID | EPC Gen2 (ISO/IEC 18000-63) | Pallet-level, portal reads |

#### Warehouse Control Chain

```mermaid
flowchart LR
    ERP["ERP"] --> WMS["WMS"]
    WMS -->|"Pallet move orders"| WCS["WCS"]
    WCS -->|"Destination, route"| PLC["Conveyor PLC"]
    PLC --> DRV["Rollers, diverters, lifts"]
    PLC -->|"Position, faults"| WCS
    SCAN["Scanners / RFID"] -->|"Read events"| WCS
    WCS -->|"Task status"| WMS
```

The WMS decides what to do, the WCS decides how to route it, and the PLC executes motion in real time. Keeping these three roles separate limits the effect of a WMS outage: the PLC layer should continue to run in a defined degraded mode.

#### AS/RS and Shuttle Systems

Automated storage and retrieval systems (cranes, shuttles, lifts) use drives and positioning systems (laser distance measurement, absolute encoders, barcode-position readers) with safety-rated communication for personnel access. Typical network traffic is cyclic control inside each crane or shuttle, plus order messages from the WCS.

#### AGVs and AMRs

Autonomous guided and mobile robots communicate with a fleet manager over wireless links.

| Concern | Detail |
| --- | --- |
| Interoperability | **VDA 5050** defines a JSON-over-MQTT interface between a master control and AGVs (message types: order, instantActions, state, visualization, connection, factsheet) |
| Roaming | Fast BSS transition (IEEE 802.11r) reduces handover time between access points |
| Safety | Onboard safety lidar scanners provide local protection and do not depend on the wireless link |
| Alternative radio | Private 5G is used in some deployments [Inference: based on industry trends rather than a single verifiable benchmark] |

**Example: simplified VDA 5050 order message** (illustrative; consult the specification for mandatory fields and current version)

```json
{
  "headerId": 1,
  "timestamp": "2026-10-05T08:30:00.000Z",
  "version": "2.0.0",
  "manufacturer": "ExampleRobotics",
  "serialNumber": "AMR-017",
  "orderId": "ORD-20261005-0042",
  "orderUpdateId": 0,
  "nodes": [
    {
      "nodeId": "PICKUP_STATION_A",
      "sequenceId": 0,
      "released": true,
      "nodePosition": { "x": 12.5, "y": 4.0, "mapId": "warehouse1" },
      "actions": [
        { "actionType": "pick", "actionId": "a1", "blockingType": "HARD" }
      ]
    },
    {
      "nodeId": "DROP_STATION_B",
      "sequenceId": 2,
      "released": true,
      "nodePosition": { "x": 40.0, "y": 18.5, "mapId": "warehouse1" },
      "actions": [
        { "actionType": "drop", "actionId": "a2", "blockingType": "HARD" }
      ]
    }
  ],
  "edges": [
    {
      "edgeId": "E1",
      "sequenceId": 1,
      "released": true,
      "startNodeId": "PICKUP_STATION_A",
      "endNodeId": "DROP_STATION_B",
      "actions": []
    }
  ]
}
```

MQTT topics follow a structure such as `interfaceName/majorVersion/manufacturer/serialNumber/topic`.

### IIoT and Data Integration

| Technology | Role | Notes |
| --- | --- | --- |
| OPC UA client/server | Browse and read machine information models | Good for PackML, machine data, recipes |
| OPC UA PubSub (optionally over TSN) | Publish data to many subscribers | Reduces polling load |
| MQTT with Sparkplug B | Lightweight telemetry with birth/death state management | Topic namespace `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`, message types such as NBIRTH, NDATA, DBIRTH, DDATA, NDEATH |
| Weihenstephan-style data conventions | Common names for machine states and counters (OEE) | Defined by OMAC / Weihenstephan community |

**Serialization (regulated products, for example pharmaceuticals)** typically uses a level model: L1 device (printer, camera), L2 line controller, L3 site server, L4 enterprise, L5 regulatory/partner network. Aggregation links items to cases and cases to pallets. Network design priorities are never losing a printed code, verifying every print, and buffering data locally if the L3 link fails. Requirements vary by regulation (for example DSCSA in the US, EU FMD in Europe) and should be checked for the target market.

### Cybersecurity and Segmentation

The IEC 62443 model organizes assets into **zones** and controls traffic between them via **conduits**.

| Practice | Packaging/material handling application |
| --- | --- |
| Segment by function | Separate VLANs for motion, safety I/O, vision, supervisory, and wireless |
| DMZ | Place historian, remote access gateways, and serialization servers in a DMZ between IT and OT |
| Remote OEM access | Use a controlled gateway with authenticated, logged sessions instead of open VPN into the machine network |
| Secure protocols | Prefer OPC UA security modes (sign and encrypt) and MQTT over TLS |
| Hardening | Disable unused ports, change default credentials, back up PLC projects, lock USB ports |

Multicast control (IGMP snooping and querier) is a recurring need on lines using EtherNet/IP multicast I/O or GigE Vision multicast. Without it, multicast traffic floods every port.

### Common Failure Modes and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Random reject misses | Latency in the trigger path, or encoder noise | Use hardware latch, check encoder shielding and grounding, check counter wrap handling |
| Labels drift off registration | Unfiltered jitter, speed ramp mismatch, slip | Verify touch-probe latching and cam profile; check roller slip |
| Intermittent drive faults on a ring | Cable or connector degradation, ring reconfiguration | Check switch event logs, port error counters, topology change counts |
| Line "stutters" at high speed | Buffer too small, slow-down signal late | Recompute buffer using Little's Law, review PackML speed commands |
| PackML machine stuck in Held or Suspended | Material interlock or upstream/downstream condition | Read Admin stop reason, check material interlock tags |
| Whole network slows when cameras run | Multicast or large image traffic not segregated | Separate VLAN or physical network for vision, enable IGMP snooping |
| AMR pauses while roaming | Slow handover, weak coverage | Site survey, enable 802.11r, verify access-point overlap |
| Safety trip with no visible cause | Safety watchdog timeout from network disturbance | Review safety diagnostic buffer, check cabling and network load |

### Design Checklist

1. Classify each function by timing class (motion, fast I/O, safety, coordination, supervisory).
2. Choose one real-time fieldbus per machine family and avoid mixing bridging layers unnecessarily.
3. Use hardware latching for any position-critical event.
4. Compute worst-case latency and convert to distance for every position-dependent function.
5. Include safety network response time in all safety-distance calculations.
6. Standardize machine interfaces with PackML (or a documented equivalent).
7. Size accumulation buffers with Little's Law and verify the line controller uses fill level for speed control.
8. Define a degraded mode for WMS, WCS and serialization server outages.
9. Segment the network into zones and apply IEC 62443 principles.
10. Document IP plans, device names, VLANs, ring masters and recovery expectations before commissioning.

### Commissioning Workflow

1. **Cabling and topology verification**: test links, label ports, confirm ring closure and master election.
2. **Device naming and addressing**: assign unique names/IPs, load GSD/EDS/ESI files.
3. **I/O checkout**: verify each sensor and actuator individually.
4. **Safety validation**: test every safety function and record measured stopping times.
5. **Motion tuning**: commission axes, then electronic gearing and cams at low speed.
6. **State machine testing**: exercise each PackML state transition and mode.
7. **Line integration**: run material through the line, tune buffers and speed matching.
8. **Throughput and OEE verification**: run a controlled production test and compare to the design target.

### Knowledge Checkpoints

1. **Why is hardware latching preferred over network-timed triggers for rejection?** It removes latency and jitter from the position calculation because the position is captured at the physical event.
2. **A line runs at 400 products/min with a 90 s ride-through requirement. What buffer capacity is needed?** $\lambda = 400/60 = 6.67\ \text{items/s}$, so $L = 6.67 \times 90 = 600\ \text{items}$.
3. **Why does a longer safety network response time force a larger guard distance?** Because $S = K \cdot T + C$, and $T$ includes the network response time. Each added millisecond increases $S$ by $K/1000$ mm.
4. **What is the benefit of PackML to a line integrator?** A uniform state model, mode set and tag interface across machines from different suppliers.

**Conclusion**

Packaging and material handling combine the full range of industrial networking demands in one product flow: microsecond-class motion synchronization, millisecond-class position-critical triggers, safety-rated communication, state-machine-based line coordination, and business-level integration. The consistent design method is to classify each function by timing requirement, convert latency into distance, use hardware capture where position matters, standardize interfaces with PackML and OPC UA, and isolate real-time traffic from supervisory, vision and wireless traffic.

**Related Topics**

- PackML tag mapping to PLC platforms (Logix UDTs, TIA Portal data blocks)
- EtherCAT distributed clocks and cam profiling
- PROFINET IRT planning and topology engineering
- CIP Motion and CIP Sync (IEEE 1588 PTP)
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv) in machine networks
- OPC UA for Machinery and PackML companion specification
- Functional safety design for robot cells and palletizers (ISO 13849-1, ISO 10218)
- Robot-vision calibration and conveyor tracking
- Pharmaceutical serialization architecture (L1–L5)
- VDA 5050 and MassRobotics interoperability for AMR fleets
- Private 5G and Wi-Fi 6 for intralogistics
- IEC 62443 zone and conduit design for OT networks
- OEE analytics and Weihenstephan-style data models