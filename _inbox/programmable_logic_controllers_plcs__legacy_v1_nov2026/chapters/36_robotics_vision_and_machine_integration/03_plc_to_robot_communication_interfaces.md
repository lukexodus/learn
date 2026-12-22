## PLC to Robot Communication Interfaces


### Overview

A PLC and an industrial robot controller each run their own real-time program. The PLC usually owns the cell sequence: part presence, fixtures, conveyors, process equipment, operator interaction, and the production schedule. The robot controller owns motion: kinematics, trajectory planning, tool control, and servo loops. The **communication interface** is the contract between them. It defines which signals and data cross the boundary, in which direction, in what format, how fast, and what both sides do when the link fails.

This reference covers:

- Interface families: hardwired I/O, fieldbus and industrial Ethernet, sockets, OPC UA, and motion-streaming interfaces.
- Protocol specifics for PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, and Modbus TCP.
- Data mapping, scaling, byte and word order, and data consistency.
- Handshake patterns, timing and latency analysis, and watchdogs.
- The boundary between standard and safety-rated communication.
- Network engineering, cybersecurity, commissioning, and troubleshooting.
- Illustrative IEC 61131-3 Structured Text and pseudo-code.

Option names, ports, message limits, and defaults vary by controller generation, firmware, and option package. Behavior may vary by platform. Confirm all vendor-specific details against the current manuals of both the PLC and the robot.

### Roles and Division of Responsibility

| Concern | Typically owned by the PLC | Typically owned by the robot controller |
| --- | --- | --- |
| Cell sequence and part flow | Yes | Executes requested jobs |
| Motion planning and servo control | No | Yes |
| Recipe and part-type selection | Selects and transmits | Loads the matching program or parameters |
| Process interlocks (fixture clamped, door closed, part present) | Evaluates and releases | Waits for the release |
| Vision, scanning, and sensor results | Brokers or forwards | Consumes target offsets |
| Alarms and operator messages | Aggregates and displays | Reports fault codes |
| Safety-rated functions | Safety PLC, if one is used | Integrated robot safety controller |

Two roles appear in every network-based interface:

- **Controller / client / scanner / master:** the side that initiates cyclic exchange or requests. This is usually the PLC.
- **Device / server / adapter / slave:** the side that responds. This is usually the robot controller.

A reversed arrangement exists, for example a robot acting as the Modbus client polling a PLC. The same data-design rules apply either way.

### Interface Families

| Interface | Medium | Timing character | Typical update | Typical payload | Strengths | Limits |
| --- | --- | --- | --- | --- | --- | --- |
| Hardwired discrete I/O | 24 V DC wiring | Deterministic apart from input filter and scan | 1 to 10 ms plus filter | 1 bit per wire | Simple, fast, robust, easy to test | Wiring cost, few signals, no numeric data |
| PROFINET IO (RT) | Ethernet, Layer 2 | Cyclic, deterministic within class | 1 to 16 ms typical | Up to about 1440 bytes per frame | Native in Siemens systems, built-in diagnostics | Needs GSDML, naming discipline |
| EtherNet/IP implicit I/O | Ethernet, UDP | Cyclic at the Requested Packet Interval (RPI) | 2 to 20 ms typical | About 500 bytes per standard connection | Native in Rockwell systems, rich tag model | Multicast handling, assembly sizes must match |
| EtherCAT | Ethernet, processing on the fly | Highly deterministic | 0.1 to 1 ms | Process data per slave | Fastest cyclic option, distributed clocks | Robot support is less common, often via gateway or option [Unverified for specific controllers] |
| CC-Link IE Field / TSN | Ethernet | Cyclic link devices (RX/RY bits, RWr/RWw words) | 1 to 10 ms | Link-device ranges | Native in Mitsubishi systems | Narrower vendor support |
| Modbus TCP | Ethernet, TCP port 502 | Request/response, non-deterministic | 10 to 100 ms typical | Up to 125 registers read or 123 written per request | Simple, ubiquitous, easy to debug | No built-in supervision, polling only |
| TCP/UDP sockets | Ethernet | Application-defined | Event-driven | Variable-length | Flexible text or binary messages | Custom protocol, framing and error handling are your job |
| OPC UA | Ethernet, TCP | Client/server or pub/sub, not hard real-time | 50 ms and slower | Structured information models | Vertical integration, security, semantics | Not for tight handshakes or motion |
| Vendor streaming (UDP) | Ethernet, UDP | Fixed cycle, typically 4 to 12 ms [Unverified] | Per cycle | Setpoints and feedback | External motion correction and guidance | Needs a dedicated option, strict jitter limits |
| PROFIBUS DP / DeviceNet | RS-485 / CAN | Cyclic, slower | 2 to 20 ms | Small | Legacy installed base | Obsolescent for new designs |

#### Selection Flow

```mermaid
flowchart TD
    A["Need to exchange data with the robot"] --> B{"Is the signal safety-related?"}
    B -- Yes --> C["Safety-rated path: dual-channel hardwired or PROFIsafe, CIP Safety, FSoE"]
    B -- No --> D{"Hard real-time motion streaming needed?"}
    D -- Yes --> E["Vendor streaming interface over UDP, or PLC-integrated kinematics on a deterministic bus"]
    D -- No --> F{"Cyclic status and handshakes with updates under about 20 ms?"}
    F -- Yes --> G["Fieldbus: PROFINET, EtherNet/IP, EtherCAT or CC-Link IE"]
    F -- No --> H{"Variable-length or text data?"}
    H -- Yes --> I["TCP/UDP sockets or OPC UA"]
    H -- No --> J["Modbus TCP or discrete I/O"]
```

A common production design combines three layers:

1. **Cyclic fieldbus** for commands, status, job numbers, and small numeric data.
2. **Hardwired signals** for anything that must be independent of the network (permissives, camera trigger, encoder pulses).
3. **A separate safety path** for protective functions.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 950 570" width="950" height="570" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PLC to Robot Communication Architecture (svg_diagram)</title>
<rect width="950" height="570" fill="#ffffff" />
<text x="475" y="26" text-anchor="middle" font-size="16" font-weight="bold">PLC to Robot Communication Architecture (svg_diagram)</text>
<text x="475" y="44" text-anchor="middle" font-size="11" fill="#555555">Schematic, not to scale</text>
<line x1="90" y1="100" x2="90" y2="180" stroke="#6c3483" stroke-width="2" />
<line x1="220" y1="225" x2="385" y2="225" stroke="#1f6fb2" stroke-width="3" />
<line x1="565" y1="225" x2="730" y2="225" stroke="#1f6fb2" stroke-width="3" />
<line x1="475" y1="250" x2="475" y2="330" stroke="#1f6fb2" stroke-width="2" />
<line x1="130" y1="270" x2="130" y2="330" stroke="#7f8c8d" stroke-width="2" />
<line x1="820" y1="270" x2="820" y2="330" stroke="#d68910" stroke-width="2.5" />
<polyline points="180,180 180,140 820,140 820,180" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="6 4" />
<polyline points="130,390 130,470 715,470 715,250 730,250" fill="none" stroke="#c0392b" stroke-width="2.5" stroke-dasharray="8 5" />
<rect x="40" y="56" width="180" height="44" rx="4" fill="#f3e8fb" stroke="#6c3483" />
<text x="130" y="74" text-anchor="middle" font-weight="bold">MES / SCADA</text>
<text x="130" y="90" text-anchor="middle" font-size="11">Orders, recipes, KPIs</text>
<rect x="40" y="180" width="180" height="90" rx="4" fill="#e8f1fa" stroke="#1f4e79" />
<text x="130" y="200" text-anchor="middle" font-weight="bold">Standard PLC</text>
<text x="130" y="218" text-anchor="middle" font-size="11">Fieldbus controller / scanner</text>
<text x="130" y="234" text-anchor="middle" font-size="11">Cell sequence + handshakes</text>
<text x="130" y="250" text-anchor="middle" font-size="11">Heartbeat + fault logic</text>
<rect x="385" y="200" width="180" height="50" rx="4" fill="#eef7ee" stroke="#2e7d32" />
<text x="475" y="221" text-anchor="middle" font-weight="bold">Industrial switch</text>
<text x="475" y="237" text-anchor="middle" font-size="11">Managed, VLAN, IGMP, QoS</text>
<rect x="730" y="180" width="180" height="90" rx="4" fill="#fdf2e3" stroke="#b9770e" />
<text x="820" y="200" text-anchor="middle" font-weight="bold">Robot controller</text>
<text x="820" y="218" text-anchor="middle" font-size="11">Fieldbus device / adapter</text>
<text x="820" y="234" text-anchor="middle" font-size="11">Job executor + motion</text>
<text x="820" y="250" text-anchor="middle" font-size="11">Integrated safety controller</text>
<rect x="40" y="330" width="180" height="60" rx="4" fill="#fdecea" stroke="#c0392b" />
<text x="130" y="355" text-anchor="middle" font-weight="bold">Safety PLC</text>
<text x="130" y="373" text-anchor="middle" font-size="11">E-stop, gates, safe outputs</text>
<rect x="385" y="330" width="180" height="60" rx="4" fill="#ecf0f1" stroke="#34495e" />
<text x="475" y="355" text-anchor="middle" font-weight="bold">Vision controller</text>
<text x="475" y="373" text-anchor="middle" font-size="11">Camera, target offsets</text>
<rect x="730" y="330" width="180" height="60" rx="4" fill="#fef5e7" stroke="#d68910" />
<text x="820" y="355" text-anchor="middle" font-weight="bold">EOAT / IO-Link master</text>
<text x="820" y="373" text-anchor="middle" font-size="11">Gripper, tool changer</text>
<text x="98" y="140" font-size="11">OPC UA</text>
<text x="500" y="132" text-anchor="middle" font-size="11">Hardwired 24 V: encoder pulses, camera trigger, permissives</text>
<text x="302" y="214" text-anchor="middle" font-size="11">Cyclic I/O</text>
<text x="302" y="242" text-anchor="middle" font-size="11">PROFINET / EtherNet/IP</text>
<text x="647" y="214" text-anchor="middle" font-size="11">Cyclic I/O</text>
<text x="647" y="242" text-anchor="middle" font-size="11">+ sockets (TCP/UDP)</text>
<text x="483" y="294" font-size="11">TCP / UDP</text>
<text x="483" y="308" font-size="11">(results, trigger ack)</text>
<text x="138" y="304" font-size="11">Status</text>
<text x="828" y="304" font-size="11">Tool I/O</text>
<text x="420" y="462" text-anchor="middle" font-size="11" fill="#c0392b">Safety: PROFIsafe / CIP Safety / FSoE, or dual-channel hardwired</text>
<g font-size="11">
<line x1="40" y1="510" x2="80" y2="510" stroke="#1f6fb2" stroke-width="3" />
<text x="88" y="514">Cyclic fieldbus / industrial Ethernet</text>
<line x1="330" y1="510" x2="370" y2="510" stroke="#6c3483" stroke-width="2" />
<text x="378" y="514">OPC UA / MES link (non-real-time)</text>
<line x1="640" y1="510" x2="680" y2="510" stroke="#d68910" stroke-width="2.5" />
<text x="688" y="514">Tool-side I/O</text>
<line x1="40" y1="535" x2="80" y2="535" stroke="#555555" stroke-width="2" stroke-dasharray="6 4" />
<text x="88" y="539">Hardwired 24 V</text>
<line x1="330" y1="535" x2="370" y2="535" stroke="#c0392b" stroke-width="2.5" stroke-dasharray="8 5" />
<text x="378" y="539">Safety path</text>
<line x1="640" y1="535" x2="680" y2="535" stroke="#7f8c8d" stroke-width="2" />
<text x="688" y="539">Standard/safety status link</text>
</g>
</svg>

*Figure: a typical layered interface. Cyclic fieldbus carries commands and status, hardwired signals carry timing-critical or independent signals, and the safety path is separate from the standard network.*

### Discrete (Hardwired) I/O

Hardwired I/O remains the simplest and most transparent interface. It is also the best fallback when fieldbus options are not licensed.

#### Typical Signals

| Direction | Signal | Notes |
| --- | --- | --- |
| PLC → Robot | Start / resume | Level or pulse, depending on the robot's input configuration |
| PLC → Robot | Hold / pause request | Wire as active-high "run permit" so that a broken wire produces a hold |
| PLC → Robot | Fault reset | Pulse |
| PLC → Robot | Program select bits + strobe | See group-I/O encoding below |
| PLC → Robot | Part present, fixture clamped, zone clear | Process permissives |
| Robot → PLC | Ready, in cycle, at home, fault | Status |
| Robot → PLC | Program done / acknowledge | Handshake |
| Robot → PLC | Zone request, gripper closed | Coordination |

#### Group I/O Encoding for Program Select

A group of $n$ bits selects up to $2^n - 1$ programs (value 0 is conventionally "none"). Four bits address programs 1 to 15, and eight bits address 1 to 255. Safe practice for a strobe-based select:

1. Place the binary program number on the group.
2. Wait a settling time longer than the robot's input filter and scan, plus margin.
3. Assert the strobe (select request) so the robot reads stable data.
4. Wait for the robot's acknowledge before changing the group or dropping the strobe.

Adding a parity bit lets the robot reject a corrupted code (for example, a transient during a bit change).

#### Wiring and Electrical Considerations

- Match sourcing (PNP) and sinking (NPN) conventions between PLC and robot I/O. Mismatches are a frequent commissioning issue.
- Use shielded cable for long runs and keep signal wiring away from servo power cables.
- Check input filter times on both sides. A 10 ms filter blocks pulses shorter than 10 ms.
- Where signals must be independent of the PLC and network (for example, a camera trigger synchronized to a conveyor encoder), use dedicated hardwired channels rather than the fieldbus.

### Fieldbus and Industrial Ethernet

#### PROFINET IO

- **Roles:** the PLC is the IO controller and the robot is the IO device. The robot's capabilities are described in a GSDML file, which is imported into the engineering tool.
- **Addressing:** each device has a name (assigned through the Discovery and Configuration Protocol, DCP) and an IP address. A mismatch between the configured name and the device's stored name is a leading cause of connection failure.
- **Data model:** modules and submodules define input and output data areas. Each submodule's data is accompanied by status bytes (IOPS/IOCS) that indicate whether the provider's data is valid, which is useful for qualifying robot data in PLC logic.
- **Update time:** the cyclic refresh interval is derived from the send clock and the reduction ratio:

$$T_{upd} = SendClockFactor \times ReductionRatio \times 31.25\,\mu s$$

For example, a send clock factor of 32 gives a 1 ms send clock. With a reduction ratio of 8, $T_{upd} = 32 \times 8 \times 31.25\,\mu s = 8$ ms.

- **Supervision:** the data hold time is a multiple of the update time, so with a data hold factor of 3 and $T_{upd} = 8$ ms the link is declared lost after about 24 ms without valid frames.
- **Classes:** RT (real-time, standard Ethernet hardware) suits cell integration. IRT (isochronous real-time) requires special hardware and is used for tight motion synchronization.
- **Related features:** media redundancy (MRP ring), shared device, PROFIsafe for safety data on the same cable.

#### EtherNet/IP

- **Roles:** the PLC is the scanner (originator) and the robot is the adapter (target). The PLC opens a connection to the robot with a Forward_Open request that references an **output assembly** (PLC → robot), an **input assembly** (robot → PLC), and optionally a configuration assembly.
- **Transport:** implicit (cyclic I/O) messaging uses UDP port 2222, and explicit (configuration and diagnostics) messaging uses TCP/UDP port 44818.
- **Requested Packet Interval (RPI):** the cyclic period the scanner requests. The connection timeout is a configurable multiple of the RPI.
- **Configuration:** import the robot's EDS file or Add-On Profile, or use a generic Ethernet module with the assembly instance numbers and sizes from the robot manual. The sizes must match exactly, or the connection is rejected.
- **Multicast vs. unicast:** the robot's input data can be sent as multicast or point-to-point. Without IGMP snooping on the switch, multicast traffic floods all ports, so prefer unicast on small cells or enable snooping.
- **Related features:** Device Level Ring (DLR) redundancy, CIP Safety for safety data.

#### EtherCAT

- A master sends one frame that passes through every slave, each of which reads its outputs and inserts its inputs on the fly. The slave configuration is described by ESI XML files.
- Cycle times in the 100 µs to 1 ms range are common, with distributed clocks providing nanosecond-level synchronization.
- Safety over EtherCAT (FSoE) carries safe data.
- Robot controllers more commonly use EtherCAT internally for drives than as a slave toward the PLC. External EtherCAT slave functionality, where offered, is often an option board or gateway [Unverified for specific controllers].

#### CC-Link IE

- Data is exchanged through cyclic link devices: **RX/RY** are bit areas (remote input/output), and **RWr/RWw** are word areas (remote register read/write).
- It is common on Mitsubishi platforms. Robot controllers from that vendor can also be driven through dedicated robot CPUs [Unverified for specific models].

#### Modbus TCP

Modbus TCP wraps the Modbus request/response model in a TCP connection (default port 502). The Modbus Application Protocol (MBAP) header carries a transaction ID (2 bytes), protocol ID (2 bytes, always 0), a length (2 bytes), and a unit ID (1 byte), followed by the function code and data.

| Function code | Purpose | Notes |
| --- | --- | --- |
| 0x01 / 0x05 / 0x0F | Read coils / write single coil / write multiple coils | Bit data |
| 0x03 | Read holding registers | Up to 125 registers per request |
| 0x04 | Read input registers | Read-only registers |
| 0x06 | Write single register | One 16-bit register |
| 0x10 | Write multiple registers | Up to 123 registers per request |
| 0x17 | Read/write multiple registers | Combined exchange in one transaction |

Practical points:

- Registers are 16 bits. A 32-bit value occupies two registers, and the **word order** is not standardized, so both ends must agree.
- Address conventions differ. Some tools number registers from 1 (for example 40001), others from 0 on the wire. An off-by-one error is a common first-day fault.
- The protocol is polling-based and has no event notification. The PLC must poll at a rate that suits the handshake timing.
- It provides no application-level supervision, so implement a heartbeat.

**Example**

Write the 32-bit integer 123456 (hex `0001E240`, high word first) into two holding registers starting at address 0, with unit ID 1 and transaction ID 1:

```plaintext
Request  : 00 01 | 00 00 | 00 0B | 01 | 10 | 00 00 | 00 02 | 04 | 00 01 E2 40
           trans   proto   length  unit  fc   start   qty    bytes  data
Response : 00 01 | 00 00 | 00 06 | 01 | 10 | 00 00 | 00 02
```

**Output**

The request is 17 bytes. The length field of 0x0B (11) counts the unit ID, function code, start address, quantity, byte count, and the four data bytes. The response echoes the start address and quantity.

#### Legacy Fieldbuses and Serial

- **PROFIBUS DP:** RS-485 at up to 12 Mbit/s, configured with GSD files. Found on older robot controllers and cells.
- **DeviceNet:** CAN-based at 125, 250, or 500 kbit/s, with small message sizes.
- **Serial RS-232/485:** ASCII protocols or Modbus RTU, still found on older equipment and some peripheral devices.

New designs generally use Ethernet-based interfaces. Gateways can bridge legacy devices.

#### Configuration Artifacts by PLC Platform

| PLC platform | Typical configuration artifact | Notes |
| --- | --- | --- |
| Siemens TIA Portal | GSDML import, PROFINET IO device with modules | Modbus TCP is typically done with library blocks such as MB_CLIENT/MB_SERVER, and EtherNet/IP usually through gateways or libraries [Unverified for all CPU families] |
| Rockwell Studio 5000 | EDS, Add-On Profile, or generic Ethernet module with assembly instances | RPI per connection, produced/consumed tags |
| Beckhoff TwinCAT 3 | EtherCAT ESI, plus EtherNet/IP and PROFINET supplements | Native ADS for PC-based integration |
| Mitsubishi GX Works3 | CC-Link IE network configuration, device profiles | Link-device (RX/RY/RWr/RWw) mapping |
| Omron Sysmac Studio | EtherNet/IP tag data links via EDS, EtherCAT ESI | Tag sets define exchanged variables |
| CODESYS-based controllers | Imported device descriptions (EDS, GSDML, ESI), socket libraries | Protocol stacks may be separate licensed options |

### Socket-Based and Message Interfaces

When data is variable-length, text-like, or event-driven (for example, a vision system returning a list of targets), a socket interface is more natural than fixed cyclic I/O.

#### Design Rules

- **TCP is a byte stream, not a message stream.** One send can arrive as several chunks, and several sends can arrive as one chunk. Define message boundaries with a terminator (such as CR LF), a length prefix, or fixed-size records, and reassemble in a buffer.
- **Choose server and client roles deliberately.** The side that is always running (typically the PLC or the robot controller's server option) listens, and the other connects and reconnects automatically.
- **Define a complete telegram set:** request, acknowledge (ACK), negative acknowledge (NAK) with reason code, completion, and an error telegram.
- **Include a sequence number** in every request and echo it in every reply so late or duplicate messages can be detected.
- **Set timeouts** for connect, request-to-ACK, and ACK-to-completion, and define the retry policy.
- **Use fixed formats for numbers.** Locale differences (decimal comma vs. point) and floating-point text formatting cause parse errors. Scaled integers avoid both.
- **Use UDP only where lost or reordered datagrams are acceptable** or are handled by the application, such as streaming setpoints at a fixed rate.

#### Illustrative Telegram Set

| Direction | Telegram | Fields |
| --- | --- | --- |
| PLC → Robot | Job request | `JOB;seq;cmd;x;y;z;rz` followed by CR LF (x, y, z in 0.01 mm, rz in 0.001 deg, as integers) |
| Robot → PLC | Acknowledge | `ACK;seq` followed by CR LF |
| Robot → PLC | Reject | `NAK;seq;reason` followed by CR LF |
| Robot → PLC | Completion | `DONE;seq;result` followed by CR LF |
| Either | Keep-alive | `PING;n` / `PONG;n` |

#### Structured Text Examples

The send and receive function blocks are platform-specific (for example TSEND_C/TRCV_C on Siemens, the Tc2_TcpIp library on Beckhoff, or the CODESYS SysSocket libraries). Only the string handling below is plain IEC 61131-3.

```iecst
(* Build a job telegram from scaled integers. String functions follow IEC 61131-3;
   numeric-to-string formatting and maximum string lengths vary by platform. *)
FUNCTION F_BuildJobTelegram : STRING(120)
VAR_INPUT
    uiSeq, uiCmd        : UINT;
    diX, diY, diZ, diRz : DINT;
END_VAR
VAR
    sMsg : STRING(120);
END_VAR

sMsg := 'JOB;';
sMsg := CONCAT(sMsg, UINT_TO_STRING(uiSeq));   sMsg := CONCAT(sMsg, ';');
sMsg := CONCAT(sMsg, UINT_TO_STRING(uiCmd));   sMsg := CONCAT(sMsg, ';');
sMsg := CONCAT(sMsg, DINT_TO_STRING(diX));     sMsg := CONCAT(sMsg, ';');
sMsg := CONCAT(sMsg, DINT_TO_STRING(diY));     sMsg := CONCAT(sMsg, ';');
sMsg := CONCAT(sMsg, DINT_TO_STRING(diZ));     sMsg := CONCAT(sMsg, ';');
sMsg := CONCAT(sMsg, DINT_TO_STRING(diRz));
sMsg := CONCAT(sMsg, '$R$N');                  // CR LF terminator
F_BuildJobTelegram := sMsg;
```

```iecst
(* Receive framing: accumulate chunks, then extract complete CR LF-terminated lines *)
sRxBuffer := CONCAT(sRxBuffer, sRxChunk);       // sRxChunk is the latest received data
iPos := FIND(sRxBuffer, '$R$N');                // position of first terminator, 0 if none
WHILE iPos > 0 DO
    sLine     := LEFT(sRxBuffer, iPos - 1);
    sRxBuffer := DELETE(sRxBuffer, iPos + 1, 1); // remove the line and its 2-byte terminator
    fbParser(sIn := sLine);                      // parse ACK / NAK / DONE and match the sequence number
    iPos := FIND(sRxBuffer, '$R$N');
END_WHILE;
IF LEN(sRxBuffer) > 200 THEN
    sRxBuffer := '';                             // discard on overflow so garbage cannot accumulate
END_IF;
```

**Output**

For `uiSeq = 7`, `uiCmd = 2`, `diX = 123456`, `diY = -2500`, `diZ = 30000`, `diRz = 90000`, the builder produces:

```plaintext
JOB;7;2;123456;-2500;30000;90000<CR><LF>
```

The framing loop handles a buffer that holds a partial line (left in the buffer until the terminator arrives) or several complete lines (extracted one per loop pass).

### OPC UA and Enterprise Integration

OPC UA is a client/server (and pub/sub) information-modeling standard with built-in security (authentication, signing, encryption). It suits:

- Recipe and order download from MES to PLC.
- Status, KPI, and condition-monitoring data from PLC and robot to supervisory systems.
- Browsing a structured robot information model.

An OPC UA companion specification for robotics (OPC 40010-1, vertical integration) defines a standard information model for robot controllers, axes, and operating state. Controller support varies by vendor.

OPC UA is generally **not** used for tight PLC-to-robot handshakes or motion synchronization, because its update behavior and latency are less deterministic than cyclic fieldbus I/O. OPC UA FX (Field eXchange), combined with Time-Sensitive Networking (TSN), aims to extend OPC UA to controller-to-device cyclic exchange, but product availability and adoption vary [Unverified].

### Motion Streaming and PLC-Integrated Robot Control

Beyond job-level commands, two architectures give the PLC finer control of robot motion.

**Real-time streaming interfaces.** A vendor option lets an external system send setpoints or corrections to the robot controller at a fixed cycle (typically a few milliseconds) over UDP, and receive actual positions in return. Examples include ABB Externally Guided Motion (EGM), KUKA Robot Sensor Interface (RSI), and FANUC Stream Motion [Unverified for current option names and cycle times]. Requirements are strict: bounded jitter, a dedicated network segment, deterministic sending tasks, and a defined behavior when packets are late or lost.

**PLC-integrated kinematics.** The PLC's motion runtime commands the robot directly, using PLCopen Motion Control coordinated-motion function blocks and a kinematic model of the robot. Examples include Beckhoff TwinCAT kinematics, vendor libraries from robot manufacturers for Siemens, Rockwell, or Beckhoff PLCs (such as KUKA mxAutomation or Yaskawa MotoLogix), and PLC-native robot control from B&R and others [Unverified for current product names and supported robot models]. The robot controller acts largely as a drive and safety platform.

| Aspect | Job-level (command/status) interface | Streaming or PLC-integrated motion |
| --- | --- | --- |
| Programming of motion | Robot program (vendor language) | PLC program or external application |
| Coupling | Loose, tolerant of milliseconds of delay | Tight, jitter-sensitive |
| Typical use | Pick and place, machine tending, palletizing | Sensor-guided motion, synchronized processes, unified programming |
| Risk | Handshake errors | Jitter, packet loss, controller mode and limit handling |

### Vendor Interface Notes

This table summarizes common options. Confirm every item for your controller generation and installed software options.

| Robot family | Common fieldbus options | Native signal concepts | Programmatic interfaces |
| --- | --- | --- | --- |
| FANUC (R-30iB family) | PROFINET, EtherNet/IP, DeviceNet, CC-Link, PROFIBUS | DI/DO, GI/GO, RI/RO, UI/UO (UOP system signals), PNS/RSR program selection | Socket Messaging, Stream Motion option, KAREL [Unverified for option names] |
| ABB (IRC5, OmniCore) | PROFINET, EtherNet/IP, DeviceNet, PROFIBUS | DI/DO, GI/GO, AI/AO, System Inputs/Outputs mapped to controller actions | RAPID socket instructions, EGM, Robot Web Services (REST) [Unverified for option packaging] |
| KUKA (KRC4, KRC5) | PROFINET, EtherNet/IP | $IN/$OUT variables mapped in the engineering tool | EthernetKRL (XML over TCP/UDP), RSI, PLC function-block libraries [Unverified] |
| Yaskawa (YRC1000) | EtherNet/IP, PROFINET, PROFIBUS, DeviceNet, CC-Link | Universal and dedicated I/O | Ethernet server commands, MotoPlus SDK, MotoLogix [Unverified] |
| Universal Robots | Modbus TCP, EtherNet/IP, PROFINET | Digital, analog, and configurable I/O | Dashboard server (TCP port 29999), RTDE (port 30004), script interfaces on ports 30001 to 30003 [Unverified] |
| Mitsubishi (MELFA) | CC-Link IE, Ethernet, EtherNet/IP | Dedicated robot I/O | Direct control from a PLC with a robot CPU [Unverified for models] |
| Others (DENSO, EPSON, Stäubli, Comau, Kawasaki, Nachi, Omron) | Typically one or more of the above | Vendor-specific | Consult manuals |

#### System Signal Sets (Example: FANUC UOP)

Many controllers offer a predefined set of **system signals** for remote operation. In the FANUC UOP convention, inputs include the immediate stop (`*IMSTP`), hold (`*HOLD`), safety speed (`*SFSPD`), cycle stop (`CSTOPI`), fault reset, start, and program-select codes (RSR/PNS) with `PROD_START`. Outputs include command enabled (`CMDENBL`), system ready (`SYSRDY`), program running (`PROGRUN`), paused, fault, at-perch (`ATPERCH`), and acknowledge/selected-number signals. These are standard-I/O signals unless the manufacturer's documentation states a rated safety function. Do not treat a system stop input as a replacement for the safety-rated stop channels.

### Data Mapping Design

#### Principles

- Define the interface as a **versioned document**: byte offset, type, scaling, unit, valid range, direction, and meaning of every item.
- Group related data into fixed structures. Add a version or checksum word if the structure may change.
- Keep command data and status data in separate blocks per direction.
- Reserve spare bytes for growth, so future additions do not shift existing offsets.
- Use identical names in the PLC tags and the robot signal list wherever the tools allow.

#### Illustrative Wire Layout

**PLC → Robot (24 bytes)**

| Byte | Bit / type | Name | Notes |
| --- | --- | --- | --- |
| 0 | bit 0 | MotorsOnReq | Level |
| 0 | bit 1 | FaultReset | Pulse, at least the minimum pulse width |
| 0 | bit 2 | HoldReq | Level, 1 = hold |
| 0 | bit 3 | PartPresent | Process permissive |
| 0 | bit 4 | FixtureClamped | Process permissive |
| 0 | bit 5 | ZoneGrant | Shared-zone grant |
| 0 | bit 6 | PlcHeartbeat | Toggles every heartbeat period |
| 0 | bit 7 | Spare |  |
| 1 | BYTE | Padding |  |
| 2 | UINT | JobCommand | Command code |
| 4 | UINT | JobSequence | Changes to trigger a job, 0 = none |
| 6 | UINT | RecipeNo | Part-type selection |
| 8 | DINT | TargetX | 0.01 mm |
| 12 | DINT | TargetY | 0.01 mm |
| 16 | DINT | TargetZ | 0.01 mm |
| 20 | DINT | TargetRz | 0.001 deg |

**Robot → PLC (24 bytes)**

| Byte | Bit / type | Name | Notes |
| --- | --- | --- | --- |
| 0 | bits 0 to 7 | Ready, MotorsOn, InCycle, AtHome, Fault, AutoMode, JobBusy, JobDone | Status bits |
| 1 | bit 0 | ZoneRequest | Shared-zone request |
| 1 | bit 1 | GripperClosed | Tool state |
| 1 | bit 2 | RobotHeartbeat | Toggles every heartbeat period |
| 1 | bits 3 to 7 | Spare |  |
| 2 | UINT | FaultCode | 0 = no fault |
| 4 | UINT | JobCommandEcho | Latched command |
| 6 | UINT | JobSequenceEcho | Latched sequence |
| 8 | UINT | JobResult | 0 = success |
| 10 | UINT | Spare |  |
| 12 | DINT | ActualX | 0.01 mm |
| 16 | DINT | ActualY | 0.01 mm |
| 20 | DINT | ActualZ | 0.01 mm |

```iecst
TYPE T_PlcToRobot :
STRUCT
    // NOTE: some platforms pack consecutive BOOL members into bits, others align each to a byte.
    // Confirm the physical layout on your platform, or map through a WORD to guarantee it.
    MotorsOnReq    : BOOL;   // byte 0, bit 0
    FaultReset     : BOOL;   // bit 1
    HoldReq        : BOOL;   // bit 2
    PartPresent    : BOOL;   // bit 3
    FixtureClamped : BOOL;   // bit 4
    ZoneGrant      : BOOL;   // bit 5
    PlcHeartbeat   : BOOL;   // bit 6
    Spare7         : BOOL;   // bit 7
    Pad1           : BYTE;   // byte 1
    JobCommand     : UINT;   // byte 2
    JobSequence    : UINT;   // byte 4
    RecipeNo       : UINT;   // byte 6
    TargetX        : DINT;   // byte 8,  0.01 mm
    TargetY        : DINT;   // byte 12, 0.01 mm
    TargetZ        : DINT;   // byte 16, 0.01 mm
    TargetRz       : DINT;   // byte 20, 0.001 deg
END_STRUCT
END_TYPE

TYPE T_RobotToPlc :
STRUCT
    Ready, MotorsOn, InCycle, AtHome, Fault, AutoMode, JobBusy, JobDone : BOOL;  // byte 0
    ZoneRequest, GripperClosed, RobotHeartbeat : BOOL;                           // byte 1 bits 0 to 2
    Spare3, Spare4, Spare5, Spare6, Spare7 : BOOL;                               // byte 1 bits 3 to 7
    FaultCode       : UINT;   // byte 2
    JobCommandEcho  : UINT;   // byte 4
    JobSequenceEcho : UINT;   // byte 6
    JobResult       : UINT;   // byte 8
    Spare10         : UINT;   // byte 10
    ActualX, ActualY, ActualZ : DINT;  // bytes 12, 16, 20 in 0.01 mm
END_STRUCT
END_TYPE
```

#### Data Types and Scaling

| Data | Recommended wire type | Reason |
| --- | --- | --- |
| Flags and states | BOOL bits in a byte or word | Compact, atomic per bit |
| Counters, codes, job IDs | UINT / WORD (16-bit) | Atomic across most fieldbus and controller reads |
| Positions and offsets | DINT with fixed scaling (0.01 mm, 0.001 deg) | Exact, avoids float format and word-order issues |
| Speeds and percentages | INT or UINT with scaling | Simple range check |
| Floating-point values | REAL (IEEE 754, 32-bit) only when both sides document byte and word order | Prone to order mismatches |

**Example (scaling)**

A position of 1234.56 mm is sent as $\text{round}(1234.56 \times 100) = 123456$ (hex `0001E240`). A 16-bit signed integer holds only ±327.67 mm at this scaling, so positions need a 32-bit DINT. A DINT covers ±21,474,836 mm at 0.01 mm resolution, which is far more than any cell requires.

#### Byte and Word Order

Platforms differ in how multi-byte values are laid out. Siemens PROFINET data is typically big-endian on the wire, many other platforms use little-endian internally, and Modbus transmits each 16-bit register big-endian but does not define the order of the two registers of a 32-bit value.

**Example (REAL 123.5)**

The IEEE 754 single-precision encoding is sign 0, exponent $127 + 6 = 133$ (`10000101`), mantissa `11101110000000000000000`, giving `0x42F70000`.

| Word order | Register 1 | Register 2 |
| --- | --- | --- |
| High word first | `0x42F7` | `0x0000` |
| Low word first (swapped) | `0x0000` | `0x42F7` |

If the receiver reads the swapped order as high-first, it interprets `0x000042F7` as the float 2.4e-41 (a denormal near zero) instead of 123.5. A known test value (such as 123.5 or 123456) should be transmitted during commissioning to confirm the agreed order.

```iecst
(* Split a DINT into two 16-bit words with selectable word order.
   Bit-pattern preservation for negative values in DINT_TO_DWORD is platform-dependent;
   verify with a test value of -1, which should yield 16#FFFF FFFF. *)
FUNCTION F_DintToWords : BOOL
VAR_INPUT
    diValue    : DINT;
    xSwapWords : BOOL;
END_VAR
VAR_OUTPUT
    wFirst  : WORD;
    wSecond : WORD;
END_VAR
VAR
    dwRaw : DWORD;
    wHigh : WORD;
    wLow  : WORD;
END_VAR

dwRaw := DINT_TO_DWORD(diValue);
wHigh := DWORD_TO_WORD(SHR(dwRaw, 16));
wLow  := DWORD_TO_WORD(dwRaw AND 16#0000FFFF);

IF xSwapWords THEN
    wFirst := wLow;   wSecond := wHigh;
ELSE
    wFirst := wHigh;  wSecond := wLow;
END_IF;
F_DintToWords := TRUE;
```

**Output**

For `diValue = 123456` with `xSwapWords = FALSE`, `wFirst = 16#0001` and `wSecond = 16#E240`. With `xSwapWords = TRUE`, the two words are exchanged.

#### Data Consistency

A multi-word block is not necessarily read atomically by the robot. If the PLC updates a target position while the robot is sampling it, the robot can read a mix of old and new words ("torn" data). Defend against this with the following rules:

1. **Write the payload first, then change the trigger.** Place the trigger (a sequence number or request bit) in a later scan, or after a short settle time, than the payload.
2. **Latch on the robot side.** The robot copies the payload into private variables when it accepts the trigger and uses only the copy.
3. **Validate ranges** on the robot side before moving. Reject out-of-range or non-numeric values with a defined result code.
4. **Use a checksum or a second copy** of critical data where torn reads would be unacceptable.

### Handshake Design Patterns

| Pattern | Description | Advantages | Risks |
| --- | --- | --- | --- |
| Level command | A bit stays set while the condition holds (for example, HoldReq) | Simple, naturally recovers after a lost message | Not suited to events |
| Pulse command | A bit is set briefly (for example, FaultReset) | Edge-style trigger without clearing logic | Pulse can be missed if it is shorter than the sampling chain |
| Four-phase request/acknowledge | Request set → acknowledge set → request cleared → acknowledge cleared | Robust, easy to reason about | Four link crossings between consecutive jobs |
| Sequence-number with echo | The PLC changes a sequence value to trigger, and the robot echoes the value to acknowledge | Never misses a trigger, survives reconnects, two crossings per job | Needs a wrap rule and an initial-state rule |
| Toggle / heartbeat | A bit inverts on each event or each period | Detects stale data and link loss | A missed toggle is silent unless counted |
| Mailbox with job ID | A command block plus a status block queue multiple jobs | Supports job queues and tracking | More design effort and testing |

**Rules for pulses.** A pulse must last long enough to be sampled by the slowest link in the chain. The PLC must hold the output for at least one scan, the network must carry it for at least one update, and the robot must sample it at least once:

$$t_{pulse} \ge 2\,(T_{net} + T_{rob})$$

where $T_{net}$ is the network update time and $T_{rob}$ is the robot's input scan or task period. The factor of 2 is a design margin for jitter [Inference]. With $T_{net} = 8$ ms and $T_{rob} = 8$ ms, $t_{pulse} \ge 32$ ms, so use 50 ms.

#### Sequence-with-Echo Handshake

```mermaid
sequenceDiagram
    participant P as PLC job logic
    participant R as Robot controller
    P->>P: Write command and target data
    P->>P: Wait one scan or a short settle time
    P->>R: JobSequence = N (new value)
    R->>R: Latch command and data, lastSeq = N
    R->>P: SeqEcho = N, Busy = 1, Done = 0
    R->>R: Execute job
    R->>P: JobResult set, then Busy = 0, Done = 1
    P->>P: Read result, release request
    Note over P,R: Done stays set until the robot accepts the next sequence value
```

#### PLC-Side Job Function Block

```iecst
TYPE E_JobState :
(
    JS_IDLE := 0,
    JS_SETTLE,
    JS_WAIT_ACK,
    JS_WAIT_DONE,
    JS_DONE,
    JS_ERROR
);
END_TYPE

FUNCTION_BLOCK FB_RobotJob
VAR_INPUT
    xExecute     : BOOL;                // rising edge starts a job, keep TRUE until Done or Error
    uiCommand    : UINT;
    diX, diY, diZ, diRz : DINT;
    tAckTimeout  : TIME := T#2S;
    tDoneTimeout : TIME := T#60S;
    xCommOk      : BOOL;                // from the heartbeat watchdog
END_VAR
VAR_OUTPUT
    xBusy     : BOOL;
    xDone     : BOOL;
    xError    : BOOL;
    uiResult  : UINT;                   // robot result code, 0 = success
    uiErrorId : UINT;                   // 1 not ready, 2 no acknowledge, 3 job timeout, 4 robot fault, 5 comm lost
END_VAR
VAR_IN_OUT
    Out : T_PlcToRobot;
    In  : T_RobotToPlc;
END_VAR
VAR
    eState    : E_JobState := JS_IDLE;
    rtExec    : R_TRIG;
    tonSettle : TON;
    tonAck    : TON;
    tonDone   : TON;
    uiSeq     : UINT := 0;
END_VAR

rtExec(CLK := xExecute);
tonSettle(IN := (eState = JS_SETTLE),    PT := T#20MS);
tonAck   (IN := (eState = JS_WAIT_ACK),  PT := tAckTimeout);
tonDone  (IN := (eState = JS_WAIT_DONE), PT := tDoneTimeout);

// Abort conditions while a job is active
IF (eState = JS_SETTLE) OR (eState = JS_WAIT_ACK) OR (eState = JS_WAIT_DONE) THEN
    IF NOT xCommOk THEN
        uiErrorId := 5;  eState := JS_ERROR;
    ELSIF In.Fault THEN
        uiErrorId := 4;  eState := JS_ERROR;
    END_IF;
END_IF;

CASE eState OF
    JS_IDLE:
        xBusy := FALSE;  xDone := FALSE;  xError := FALSE;
        IF rtExec.Q THEN
            uiResult := 0;  uiErrorId := 0;
            IF NOT (xCommOk AND In.Ready AND In.AutoMode AND NOT In.Fault) THEN
                uiErrorId := 1;  eState := JS_ERROR;
            ELSE
                // Payload first, trigger later
                Out.JobCommand := uiCommand;
                Out.TargetX := diX;   Out.TargetY := diY;
                Out.TargetZ := diZ;   Out.TargetRz := diRz;
                xBusy  := TRUE;
                eState := JS_SETTLE;
            END_IF;
        END_IF;

    JS_SETTLE:
        IF tonSettle.Q THEN
            IF uiSeq >= 65535 THEN uiSeq := 1; ELSE uiSeq := uiSeq + 1; END_IF;  // skip 0
            Out.JobSequence := uiSeq;                                            // trigger
            eState := JS_WAIT_ACK;
        END_IF;

    JS_WAIT_ACK:
        IF (In.JobSequenceEcho = uiSeq) AND (In.JobBusy OR In.JobDone) THEN
            eState := JS_WAIT_DONE;
        ELSIF tonAck.Q THEN
            uiErrorId := 2;  eState := JS_ERROR;
        END_IF;

    JS_WAIT_DONE:
        IF (In.JobSequenceEcho = uiSeq) AND In.JobDone THEN
            uiResult := In.JobResult;
            eState   := JS_DONE;
        ELSIF tonDone.Q THEN
            uiErrorId := 3;  eState := JS_ERROR;
        END_IF;

    JS_DONE:
        xBusy := FALSE;  xDone := TRUE;
        IF NOT xExecute THEN eState := JS_IDLE; END_IF;

    JS_ERROR:
        xBusy := FALSE;  xError := TRUE;
        // On error, the calling program should also request a hold or stop of the robot job.
        IF NOT xExecute THEN eState := JS_IDLE; END_IF;
END_CASE;
```

#### Robot-Side Pseudo-Code

The following is illustrative pseudo-code, not a specific vendor language. On a real controller, the communication logic typically runs as a background task or a cyclic task that is independent of the motion program.

```plaintext
lastSeq := 0
LOOP every 8 ms (communication task)
    Status.RobotHeartbeat := toggle every 250 ms
    IF PlcHeartbeat unchanged for 1000 ms THEN CommLost := TRUE ELSE CommLost := FALSE

    IF Cmd.JobSequence <> lastSeq AND Cmd.JobSequence <> 0 AND Ready AND NOT CommLost THEN
        job := COPY(Cmd.JobCommand, Cmd.TargetX, Cmd.TargetY, Cmd.TargetZ, Cmd.TargetRz)   // private copy
        lastSeq := Cmd.JobSequence
        Status.JobDone := FALSE
        Status.JobSequenceEcho := lastSeq
        Status.JobBusy := TRUE
        IF job is out of range THEN
            result := ERR_RANGE
        ELSE
            result := RunJob(job)         // starts the motion program, non-blocking for this task
        END
        Status.JobResult := result         // result first
        Status.JobBusy := FALSE
        Status.JobDone := TRUE             // held until a new sequence value is accepted
    END
END
```

**Output**

Under normal operation the PLC changes `JobSequence`, the robot echoes it with `JobBusy = 1`, then returns `JobResult` and `JobDone = 1`. The PLC sees the echo and `JobDone` match its sequence value and completes. If the robot never echoes, the block reports error 2 after 2 s. If the link drops during the job, it reports error 5.

### Timing and Latency Analysis

Fieldbus links add delay and jitter in every stage. For a signal change travelling from PLC logic to the robot's program, the worst-case one-way latency is approximately:

$$L_{max} = T_{PLC} + T_{net} + T_{rob}$$

- $T_{PLC}$ is the PLC task period (output image update) in which the logic runs.
- $T_{net}$ is the network update time (PROFINET update time or EtherNet/IP RPI).
- $T_{rob}$ is the robot's input scan or communication task period.

Each stage samples asynchronously, so the worst case is the sum of the periods and the average is roughly half of it.

A handshake that must cross the link $n$ times before the next job can start has a worst-case overhead of:

$$T_{hs,max} = n \cdot L_{max}$$

**Example**

With $T_{PLC} = 10$ ms, $T_{net} = 8$ ms, and $T_{rob} = 8$ ms:

- $L_{max} = 10 + 8 + 8 = 26$ ms.
- A four-phase handshake gates consecutive jobs with $n = 4$ crossings (request, acknowledge, request release, acknowledge release): $T_{hs,max} = 4 \times 26 = 104$ ms.
- A sequence-with-echo handshake adds $n = 2$ crossings between jobs (command out, completion back), because the acknowledgement overlaps with robot motion: $T_{hs,max} = 2 \times 26 = 52$ ms.
- A cycle with 12 such handshakes gains up to $12 \times 104 = 1248$ ms of worst-case overhead with four-phase and $12 \times 52 = 624$ ms with sequence-with-echo.

**Output**

The same signals and the same network, but a different handshake design, can change the cell cycle time by hundreds of milliseconds. The average overhead is lower than the worst case, but the worst case sets the throughput guarantee.

#### Bandwidth

Bandwidth is rarely the limiting factor in a robot cell. For a minimum-size Ethernet frame (64 bytes) plus preamble and inter-frame gap (20 bytes), sent every $T_{upd}$:

$$BW = \frac{(64 + 20) \times 8}{T_{upd}}$$

At $T_{upd} = 8$ ms, $BW = 672 / 0.008 = 84$ kbit/s per direction per device, about 0.08% of a 100 Mbit/s link. Latency and jitter, not bandwidth, are the real constraints.

#### Reducing Latency and Jitter

- Run handshake logic in a **periodic (cyclic) task** with a guaranteed period, not in a variable-time main scan.
- Reduce the update time (RPI or reduction ratio) only as far as the controllers and network can sustain, since faster updates raise CPU and network load.
- Keep large, rarely used data blocks (for example, a recipe table) off the fast cyclic connection and move them to a separate slower connection or an explicit message.
- Use hardwired signals for timing-critical events (camera trigger, encoder).

### Heartbeat, Watchdog, and Failure Behavior

A link can appear healthy while one side's program has stopped. Cyclic connection supervision detects network loss but not an application hang, so add an **application-level heartbeat**: each side toggles a bit at a fixed period, and the other side raises a fault if the bit stops changing.

$$T_{timeout} = N \cdot T_{hb}, \qquad T_{timeout} > L_{max} + J$$

- $T_{hb}$ is the heartbeat toggle period, and $N$ is the number of missed periods tolerated (typically 3 or more).
- $J$ is jitter margin.
- To avoid missing toggles, $T_{hb}$ should exceed the receiver's effective sampling interval, roughly $T_{net} + T_{rob}$.

**Example**

With $T_{hb} = 250$ ms and $N = 4$, $T_{timeout} = 1$ s, which comfortably exceeds the $L_{max} = 26$ ms of the earlier example.

```iecst
FUNCTION_BLOCK FB_CommWatchdog
VAR_INPUT
    xRobotHbBit : BOOL;                 // heartbeat received from the robot
    tPeriod     : TIME := T#250MS;      // toggle period of our own heartbeat
    tTimeout    : TIME := T#1S;         // loss timeout
END_VAR
VAR_OUTPUT
    xPlcHbBit : BOOL;                   // heartbeat sent to the robot
    xCommOk   : BOOL;
END_VAR
VAR
    tonPeriod : TON;
    tonLoss   : TON;
    xLast     : BOOL;
    xChanged  : BOOL;
END_VAR

// Self-resetting timer toggles our heartbeat
tonPeriod(IN := NOT tonPeriod.Q, PT := tPeriod);
IF tonPeriod.Q THEN
    xPlcHbBit := NOT xPlcHbBit;
END_IF;

// Loss detection: any change of the robot's heartbeat restarts the loss timer
xChanged := (xRobotHbBit <> xLast);
xLast    := xRobotHbBit;
tonLoss(IN := NOT xChanged, PT := tTimeout);
xCommOk  := NOT tonLoss.Q;
```

For a complete link-health decision, also include the fieldbus device status (for example, the IO device's "connected" diagnostic bit), and qualify the robot's data with the provider-status information when the protocol supplies it.

#### Defined Behavior on Communication Loss

Decide and document the response of both sides:

| Event | PLC response | Robot response |
| --- | --- | --- |
| Fieldbus connection lost | Stop issuing jobs, raise alarm, hold dependent equipment | Configurable: hold the program, finish the current motion and stop, or continue to a safe park point |
| Heartbeat lost, link up | Treat as robot application failure, raise alarm | Treat as PLC application failure, refuse new jobs |
| Reconnect | Require a manual or explicit recovery step, never an automatic restart of motion | Do not resume motion on reconnect alone |
| Power cycle of either side | Re-establish state from status data, never from stale internal memory | Report state honestly, clear stale Done/Busy |

PLC platforms differ in what a failed I/O device does to the PLC program (for example, some require an organization block or fault handler for rack or station failure, and behavior when it is missing varies). Check this behavior on your platform and design the fault handler deliberately.

### Safety Communication Boundary

Standard communication, even on the same cable as safety data, must never be the sole means of implementing a protective function. Safety protocols such as PROFIsafe, CIP Safety, and Safety over EtherCAT (FSoE) follow the **black channel** principle: they add a safety layer (CRC, consecutive-number counter, watchdog timeout, and address authentication) on top of any standard transport, so that corruption, repetition, incorrect sequence, loss, delay, insertion, masquerade, and addressing errors are detected by the safety endpoints regardless of the transport's quality.

| Carried on standard communication | Carried on a safety-rated path |
| --- | --- |
| Job commands, recipes, targets | Emergency stop status |
| Operating-state status, fault codes | Protective (safeguard) stop requests |
| Handshakes, heartbeats | Enabling-device state |
| Process interlocks that protect equipment only | Safe standstill, safe speed or zone status used to release guards |

Practical rules:

- The robot's integrated safety controller and the cell's safety PLC exchange safety data through hardwired dual-channel signals or a certified safety protocol, not through standard I/O bytes.
- A standard PLC may **request** a safety-related action (for example, "request guard unlock"), but the safety logic decides, using safe inputs.
- Document which signals are safety-rated and which are not. Mislabeling a standard signal as safe is a serious integration error.

### Network Engineering

#### Topology and Components

- Use a **managed industrial switch** with VLAN support, IGMP snooping (if EtherNet/IP multicast is used), port mirroring for diagnostics, and loop protection.
- Common topologies are star (simplest to diagnose), line (cheap, but a break isolates downstream devices), and ring (MRP, DLR, or RSTP for redundancy, with defined recovery times).
- Keep the cell's control network separate from the plant network by a firewall or router. Do not share a control subnet with office traffic.
- Segregate Quality-of-Service: PROFINET RT cyclic frames commonly use a high VLAN priority (6 by default), and managed switches should honor it.

#### Illustrative Addressing Plan

| Device | IP address | Role |
| --- | --- | --- |
| Switch management | 192.168.10.2 | Management |
| PLC | 192.168.10.10 | IO controller / scanner / client |
| Safety PLC (if separate) | 192.168.10.11 | Safety logic |
| Robot controller | 192.168.10.20 | IO device / adapter / server |
| Vision controller | 192.168.10.30 | Socket server |
| HMI | 192.168.10.40 | Operator interface |

Reserve address ranges, document every address, and prevent duplicates. For PROFINET, document device names alongside IP addresses.

#### Cabling

- Use industrial Ethernet cabling with M12 (D-coded) or RJ45 industrial connectors, within the 100 m copper limit.
- Cable routed through the robot's dress pack must be **flex- and torsion-rated**, and cable length and routing must allow full axis travel without strain.
- Keep Ethernet cables away from servo power cables and cross them at right angles.
- Ground shields according to the manufacturer's and the plant's EMC guidance.
- Where signals must pass through a tool changer, use connectors rated for the tool-side interface, and treat the tool-side bus (for example IO-Link) as a separate segment.
- Avoid wireless links for control and handshake data. If unavoidable, evaluate latency, roaming, and loss behavior and add robust supervision.

### Cybersecurity

Industrial protocols such as Modbus TCP and EtherNet/IP provide no authentication by default, and any device on the segment can send commands.

- Apply the IEC 62443 model of **zones and conduits**: place the robot cell in its own zone, and restrict communication with other zones to defined, firewalled conduits.
- Allow only required ports and peer addresses (see table below), and disable unused services on the robot and PLC (FTP, Telnet, web servers, remote-access options).
- Change default passwords and user accounts, and restrict engineering access.
- Where OPC UA is used, enable signing and encryption, certificate-based authentication, and role-based authorization.
- Keep backups of PLC and robot configurations, and compare against a known baseline after maintenance.
- Log access and configuration changes.

| Protocol | Transport / port |
| --- | --- |
| EtherNet/IP explicit messaging | TCP and UDP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 |
| Modbus TCP | TCP 502 |
| OPC UA (binary) | TCP 4840 (default) |
| PROFINET RT and DCP | Layer 2, EtherType 0x8892 |
| PROFINET connection and record data (RPC) | UDP 34964 (endpoint mapper), then dynamic ports |
| EtherCAT | Layer 2, EtherType 0x88A4 |

### Commissioning Procedure

1. **Document the interface.** Freeze the signal and data list, scaling, byte order, handshake patterns, timeouts, and fault responses, and review it with both the PLC and robot programmers.
2. **Prepare the network.** Assign addresses and names, verify link lights, speed and duplex, and run a continuity and loopback check. Confirm switch settings (VLAN, IGMP, QoS).
3. **Import and configure.** Load the GSDML, EDS, or ESI file, or build the generic module with the exact assembly or module sizes, and set the update time or RPI.
4. **Bring up the link without motion.** Confirm the device is connected, status bits are valid, and the heartbeat toggles in both directions.
5. **Loopback and force tests.** Toggle each bit and write each register with known test values (for example, 123456 and -1 for DINT, 123.5 for REAL), and confirm they appear correctly at the far end, including the endianness.
6. **Dry-run the handshakes** with the robot in a no-motion or simulation mode, or in a restricted reduced-speed manual mode with the appropriate safeguards active.
7. **Inject faults.** Unplug the cable, stop the heartbeat on each side, send out-of-range targets, power-cycle each controller, and verify the documented behavior (hold, alarm, no automatic restart).
8. **Measure timing.** Record actual update times, worst-case latency, and handshake durations, and compare them with the cycle-time budget.
9. **Run production-speed tests** in the approved operating mode, and then back up all configurations and record version numbers and checksums.

### Diagnostics and Troubleshooting

#### Tools

- The PLC's diagnostic buffer and device status, and the robot's signal monitor and communication log.
- A network analyzer (for example Wireshark with PROFINET, EtherNet/IP/CIP, and Modbus dissectors, using display filters such as `pn_rt`, `enip`, `cip`, `modbus`) on a mirrored switch port.
- The switch's port counters (CRC errors, drops) and topology view.
- Temporary test tags that echo received values back.

#### Common Faults

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Device not found or "not connected" | Name or IP mismatch, wrong subnet, duplicate IP, GSDML/EDS version mismatch | Compare configured and actual names, scan the network, check link and cabling |
| Connection rejected or times out | Assembly or module size mismatch, RPI too fast, multicast problems | Compare configured sizes with the robot manual, relax the RPI, check IGMP snooping |
| Values shifted by one byte or word | Offset error, padding or alignment difference | Use known test patterns, compare the layout tables on both sides |
| Values wrong by a constant factor | Scaling mismatch | Compare scale factors and units |
| Float values garbage or near zero | Byte or word order mismatch | Send 123.5 and compare `0x42F70000` versus `0x000042F7` |
| Robot ignores a PLC pulse | Pulse shorter than the sampling chain, input filter too long | Lengthen the pulse, use a sequence-with-echo pattern |
| Wrong program selected | Group bits not settled when the strobe was read, parity not checked | Add a settling delay, parity, and acknowledge |
| Robot starts unexpectedly after reconnect | Level-type start signal left asserted, no edge or reset requirement | Require a deliberate re-arm and edge-triggered start after any fault or reconnect |
| Done never clears or an old Done is read | Done not cleared on accepting a new job, sequence not compared | Clear on accept, compare echo with the current sequence |
| Random drops | EMC, damaged cable, switch overload, duplicate IP, firmware issue | Check port error counters, cable condition, shield grounding, isolate with a direct link |
| Socket messages merge or split | No framing | Implement a terminator or length-prefix buffer |
| Modbus off by one register | 0-based versus 1-based addressing | Test with a known register |

### Common Design Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Using standard I/O for a protective function | Not safety-rated, a fault can go undetected | Use a safety-rated path, keep standard signals for coordination only |
| Four-phase handshake everywhere on a slow link | Cycle time loss | Use sequence-with-echo, move timing-critical signals to hardwired I/O |
| No application heartbeat | A frozen program goes unnoticed on a healthy link | Add a bidirectional heartbeat with a documented timeout |
| Triggering before the payload is stable | Torn data, wrong position | Write payload first, trigger later, latch on the receiver |
| Undocumented scaling and byte order | Hard-to-find numeric errors | Maintain a versioned interface document and test with known values |
| Automatic restart of motion on reconnect or reset | Unexpected motion | Require a deliberate, edge-triggered restart after any fault |
| Pulse widths based on guesswork | Missed events | Calculate from $T_{net}$ and $T_{rob}$ and verify by test |
| Shared flat network with office traffic | Jitter, security exposure | Segment the cell, use a firewall and managed switches |
| Default passwords and open services | Unauthorized access | Harden configuration, restrict ports and users |
| Large cyclic blocks at the fastest rate | Unnecessary load and jitter | Separate fast control data from slow bulk data |
| Not testing communication failure | Unknown behavior in the field | Fault-inject every failure mode during commissioning |

**Key Points**

- The interface is a contract: define every signal and datum with offset, type, scaling, unit, direction, valid range, and fault behavior, and keep it versioned.
- Layer the interfaces: cyclic fieldbus for commands and status, hardwired I/O for timing-critical and independent signals, a separate safety-rated path for protective functions, and OPC UA or sockets for non-real-time data.
- Prefer scaled integers (DINT) over floating-point on the wire, and confirm byte and word order with known test values.
- Write payload data before the trigger, latch it on the receiving side, and validate ranges.
- A sequence-number-with-echo handshake is robust against missed pulses and halves the link crossings per job compared with four-phase request/acknowledge.
- Estimate $L_{max} = T_{PLC} + T_{net} + T_{rob}$, size pulses and timeouts from it, and measure the real values at commissioning.
- Add an application-level heartbeat on both sides and define a documented, tested behavior for link loss, with no automatic motion restart.
- Standard communication never replaces safety-rated functions, even on the same cable.
- Segment and harden the network, since common industrial protocols have no built-in authentication.

**Conclusion**

PLC-to-robot communication succeeds when the interface is designed as a whole: the right physical and protocol choice for each class of signal, a clear data contract, handshakes that tolerate asynchronous sampling and lost events, timing budgets backed by measurement, supervision that detects both network and application failures, and a strict separation between coordination data and safety functions. Most integration problems come from ambiguity (unclear scaling, byte order, or handshake ownership), not from protocol limits. A documented, versioned interface specification, a tested set of failure behaviors, and disciplined commissioning make the cell predictable, diagnosable, and maintainable.

**Related Topics**

- PROFINET configuration, device naming, and IRT planning
- EtherNet/IP assembly design, RPI tuning, and CIP Safety
- EtherCAT master configuration and distributed clocks
- Modbus TCP register-map design and gateways
- PLCopen Motion Control coordinated-motion function blocks
- Robot streaming interfaces (EGM, RSI, Stream Motion) and jitter budgeting
- OPC UA information models for robotics and OPC UA FX with TSN
- Vision-guided robotics: coordinate frames, calibration, and result exchange
- Conveyor tracking and encoder sharing
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE) and black-channel concepts
- Industrial network segmentation and IEC 62443 zones and conduits
- Robot cell commissioning, backup, and configuration management