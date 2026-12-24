## Safety Protocols: FSoE, PROFIsafe and CIP Safety


Safety protocols let a safety controller and safety devices (emergency stops, light curtains, safety laser scanners, safe drives, safe I/O) exchange safety-relevant data over the same cable and network as standard automation traffic. The three most widely deployed protocols are:

- **FSoE** (Fail Safe over EtherCAT, also called Safety over EtherCAT), from the EtherCAT Technology Group (ETG).
- **PROFIsafe**, from PROFIBUS & PROFINET International (PI).
- **CIP Safety**, from ODVA, carried over EtherNet/IP and other CIP networks.

All three use the **black channel principle**: the safety layer sits on top of an unmodified, non-safety transport and detects every transport fault itself.

This document covers:

- the functional safety context and standards;
- the black channel and residual error budgeting;
- the architecture, frame formats, state machines, and timing of each protocol;
- frame efficiency and response time calculations;
- a protocol comparison, system architecture and gateway guidance, and commissioning and validation;
- an executable educational model of a safety layer, plus diagnostics and pitfalls.

Descriptions follow the published specifications at a conceptual level. Field layouts, command codes, bit assignments, and parameter ranges can differ by specification version and vendor implementation, so verify them against the current normative documents, device safety manuals, and certification reports before design freeze. Nothing here replaces a certified implementation or a formal safety assessment.

**Key Points**

- Safety protocols are **application-layer protocols that ride on any transport**. The network hardware and standard stack need no safety certification, but the safety layer at both endpoints must be certified.
- The safety layer defends against corruption, repetition, loss, insertion, resequencing, delay, masquerade, and misaddressing using CRCs, sequence numbers, watchdogs, and unique connection identities.
- FSoE, PROFIsafe, and CIP Safety are standardized in IEC 61784-3 (functional safety fieldbuses) as communication profiles, and all three support claims up to SIL 3 (IEC 61508) and PL e (ISO 13849-1) at the device and system level.
- The **safe state** is normally de-energized or zero. When communication fails, devices output fail-safe values (**passivation**).
- Safety communication adds overhead (CRC, identifiers, sequence data), watchdog-bound latency, and engineering effort. Response time must be budgeted for the entire safety function, not only the network.
- Safety protocols protect against random and systematic faults, **not against malicious attack**. Cybersecurity needs separate measures (IEC 62443).
- Crossing from one safety protocol to another requires a certified safety gateway or a safety controller that implements both stacks. A standard protocol converter cannot do this.

---

### Functional Safety Context

#### Standards Landscape

| Standard | Scope |
| --- | --- |
| IEC 61508 | Generic functional safety of electrical, electronic, and programmable electronic systems. Defines Safety Integrity Levels SIL 1 to 4. |
| ISO 13849-1 and -2 | Safety-related parts of machinery control systems. Defines Performance Levels PL a to e and categories (B, 1 to 4). |
| IEC 62061 | Machinery functional safety, using SIL claim limits (SIL CL). |
| IEC 61784-3 | Functional safety fieldbuses: general rules and profile definitions for safety communication layers. |
| IEC 61800-5-2 | Safety functions of power drive systems (STO, SS1, SS2, SLS, SOS, SDI, SLP, SBC, and others). |
| ISO 10218-1 and -2, ISO/TS 15066 | Industrial robot safety and collaborative robot operation. |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts (safety distances). |
| IEC 62443 | Industrial cybersecurity, applied alongside safety and not replaced by it. |

Profile assignments in IEC 61784-3 (parts differ per protocol; verify numbering in the current edition):

| Protocol | IEC 61784-3 part | Communication Profile Family |
| --- | --- | --- |
| CIP Safety | 61784-3-2 | CPF 2 |
| PROFIsafe | 61784-3-3 | CPF 3 |
| FSoE | 61784-3-12 | CPF 12 |

#### Integrity Metrics

For high-demand or continuous-mode safety functions, integrity is expressed as the average frequency of dangerous failure per hour (PFH).

| SIL | PFH range (per hour) | PL | PFH range (per hour) |
| --- | --- | --- | --- |
| SIL 1 | $\ge 10^{-6}$ to $< 10^{-5}$ | a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| SIL 2 | $\ge 10^{-7}$ to $< 10^{-6}$ | b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| SIL 3 | $\ge 10^{-8}$ to $< 10^{-7}$ | c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| SIL 4 | $\ge 10^{-9}$ to $< 10^{-8}$ | d | $\ge 10^{-7}$ to $< 10^{-6}$ |
|  |  | e | $\ge 10^{-8}$ to $< 10^{-7}$ |

A safety function is a chain of subsystems (sensor, input device, logic, communication, output device, actuator), and the PFH values add:

$$PFH_{SF} = PFH_{sensor} + PFH_{input} + PFH_{logic} + PFH_{comm} + PFH_{output} + PFH_{actuator}$$

#### Safety Functions in Robotics and Automation

Typical networked safety functions in a robot cell:

- **Emergency stop and protective stop** from field devices to the safety logic.
- **Guard door and interlock monitoring.**
- **Area protection** with light curtains and safety laser scanners (zone selection and violation signals).
- **Drive-based functions** such as Safe Torque Off (STO), Safe Stop 1 (SS1), Safely Limited Speed (SLS), and Safe Direction (SDI), commanded or monitored over the safety network.
- **Collaborative operation** per ISO/TS 15066: safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting.
- **Enabling devices and mode selectors** for teach and automatic modes.

---

### The Black Channel Principle

#### Concept

Under the black channel principle (defined in IEC 61784-3), the safety communication layer (SCL) treats everything below it (cables, PHYs, MACs, switches, the standard network stack, even the non-safe parts of the devices) as an unreliable channel that may fail in any way. The safety layer must therefore contain its own complete set of error detection measures. This has three practical consequences:

- Standard network components can be used without safety certification.
- A safety layer can be ported to different transports, which is why the same safety layer concept exists on several networks.
- The safety layer's integrity does not depend on network quality. Poor quality only causes more safe-state trips and lower availability.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Black Channel Principle (svg_diagram)</text>
<text x="130" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">F-Host / safety controller</text>
<text x="770" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">F-Device (sensor, drive, I/O)</text>
<rect x="30" y="70" width="200" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="130" y="100" text-anchor="middle" font-size="12" fill="#111111">Safety application logic</text>
<rect x="30" y="130" width="200" height="50" fill="#ffe5b4" stroke="#b26a00" />
<text x="130" y="160" text-anchor="middle" font-size="12" fill="#111111">Safety layer (certified)</text>
<rect x="30" y="190" width="200" height="50" fill="#eeeeee" stroke="#777777" />
<text x="130" y="220" text-anchor="middle" font-size="12" fill="#111111">Standard stack and PHY</text>
<rect x="670" y="70" width="200" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="770" y="100" text-anchor="middle" font-size="12" fill="#111111">Safety function and I/O</text>
<rect x="670" y="130" width="200" height="50" fill="#ffe5b4" stroke="#b26a00" />
<text x="770" y="160" text-anchor="middle" font-size="12" fill="#111111">Safety layer (certified)</text>
<rect x="670" y="190" width="200" height="50" fill="#eeeeee" stroke="#777777" />
<text x="770" y="220" text-anchor="middle" font-size="12" fill="#111111">Standard stack and PHY</text>
<rect x="260" y="70" width="380" height="170" fill="#dddddd" stroke="#555555" stroke-dasharray="6,4" />
<text x="450" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Black channel (untrusted)</text>
<text x="450" y="120" text-anchor="middle" font-size="11" fill="#111111">Cables, PHYs, switches, gateways, network master</text>
<text x="450" y="206" text-anchor="middle" font-size="11" fill="#111111">May corrupt, repeat, lose, delay, reorder, insert, misroute</text>
<line x1="232" y1="155" x2="668" y2="155" stroke="#333333" stroke-width="2" marker-start="url(#bc1)" marker-end="url(#bc1)" />
<text x="450" y="148" text-anchor="middle" font-size="11" fill="#111111">Safety PDUs (end-to-end protection)</text>
<rect x="30" y="270" width="14" height="14" fill="#ffe5b4" stroke="#b26a00" />
<text x="50" y="282" font-size="11" fill="#111111">Safety-relevant, certified, detects all channel errors</text>
<rect x="400" y="270" width="14" height="14" fill="#eeeeee" stroke="#777777" />
<text x="420" y="282" font-size="11" fill="#111111">Standard, not safety-certified</text>
<text x="450" y="314" text-anchor="middle" font-size="11" fill="#111111">Both endpoints run the safety layer. The network between them is never trusted.</text>
</svg>

#### Threats and Countermeasures

IEC 61784-3 enumerates the communication errors a safety layer must handle. Protocols implement these defenses using different mechanisms:

| Threat | Description | Typical countermeasure |
| --- | --- | --- |
| Corruption | Bits altered in transit or in a switch buffer | CRC over data and header |
| Unintended repetition | An old message is delivered again | Sequence number or time stamp |
| Incorrect sequence | Messages arrive out of order | Sequence number |
| Loss | A message never arrives | Sequence number plus timeout |
| Unacceptable delay | A message arrives too late to be valid | Watchdog or time expectation |
| Insertion | A message from an unintended source appears | Connection identity plus sequence |
| Masquerade | A standard message is mistaken for a safety message | Unique identity and CRC protection that standard traffic cannot produce correctly |
| Addressing error | A message reaches the wrong receiver | Source and destination identity bound into the CRC |
| Memory failure in switches | Stale or duplicated frames reappear | CRC, sequence, and time checks |

#### Residual Error Rate Budget

A residual error is a corrupted message that passes all checks. IEC 61784-3 defines the safety communication contribution as the residual error probability per message $R(p)$ (evaluated under a worst-case assumption for the channel bit error probability) multiplied by the number of safety messages per hour $v$:

$$\lambda_{SC} = R(p)\times v$$

The allocation rule commonly applied is that all safety communication in a system should consume no more than about 1 percent of the PFH upper limit of the claimed SIL (verify the allocation rules in IEC 61784-3 and in the protocol's certification report). For SIL 3, this gives:

$$\lambda_{SC} \le 0.01\times10^{-7} = 10^{-9}\ \text{per hour}$$

**Example**

A safety connection exchanges one message per direction every 4 ms.

- Messages per hour per direction: $3600\,\text{s} / 0.004\,\text{s} = 900{,}000$.
- Both directions: $v = 1.8\times10^{6}$ messages per hour.
- Required bound: $R(p) \le 10^{-9} / 1.8\times10^{6} \approx 5.6\times10^{-16}$.

**Output**

```text
v          = 1.8e6 messages/hour
lambda_SC  <= 1e-9 /hour
R(p)       <= about 5.6e-16 per message
```

A single short CRC cannot reach this bound by itself under a worst-case channel model. Real protocols meet it through the combination of CRC polynomial choice, bound-in identity, sequence protection, and timing supervision, and certification reports state the resulting figures. Faster message rates (larger $v$) tighten the requirement on $R(p)$.

---

### Common Safety Communication Concepts

| Concept | Meaning |
| --- | --- |
| **Safety master / F-Host / originator** | The safety controller side that initiates and supervises safety connections. |
| **Safety slave / F-Device / target** | The safety device (sensor, drive, I/O block). |
| **Safety connection** | A supervised, logical 1:1 (or 1:n in CIP Safety multicast) relationship with its own identity, timing, and state. |
| **Safety PDU** | The safety protocol data unit, embedded in the process data of the underlying transport. |
| **Safe state** | The state in which the device poses no hazard, usually outputs off or zero. |
| **Fail-safe values** | The data delivered by the safety layer to the application when the connection is not valid (usually zero). |
| **Passivation** | Substituting fail-safe values for process data after an error or before startup completes. |
| **Watchdog** | A timer that declares a connection failed if no valid message arrives in time. |
| **Codename / unique identity** | Addresses and identifiers bound into the CRC so that a message is valid only for one specific connection. |
| **Safe parameters** | Configuration data transferred to the device with its own integrity check, so that a device cannot run with wrong safety settings. |
| **Reintegration** | The controlled return to data exchange after a fault, sometimes requiring operator acknowledgment. |

Mechanism summary per protocol:

| Mechanism | FSoE | PROFIsafe | CIP Safety |
| --- | --- | --- | --- |
| Identity | FSoE slave address and Connection ID (ConnID) | F_Source_Add and F_Dest_Add (codename) | Safety Network Number (SNN) plus node address forming the Unique Node Identifier (UNID) |
| Sequence protection | Sequence number included in CRC but not transmitted | Consecutive number, with toggle bits as feedback | Time stamp and ping counter with time coordination |
| Timing supervision | Watchdog in master and slave | F_WD_Time watchdog | Expected Packet Interval, timeout multiplier, and network time expectation |
| Data integrity | 16-bit CRC per 2-byte data block | 24-bit or 32-bit CRC | Multiple CRCs plus redundant (complemented) data |
| Parameter integrity | Parameter state during connection setup | F-Parameters with parameter CRC, optional iPar CRC | Safety configuration ID (SCID) validated at connection open |

---

### FSoE (Fail Safe over EtherCAT)

#### Transport Refresher

EtherCAT is an Industrial Ethernet protocol in which a master sends a frame that passes through every slave, and each slave reads its output data and inserts its input data on the fly. FSoE is carried as ordinary process data (PDO) in this frame, so it needs no changes to EtherCAT hardware and is independent of cycle time. The protocol is specified by the ETG (document ETG.5100) and standardized as IEC 61784-3-12. Slave-to-slave and master-to-slave routing works across EtherCAT because the safety frames are plain process data.

#### Architecture

- **FSoE Master:** a function in a safety controller or in a logic device. It owns one FSoE connection per safety slave (and one per remote FSoE master, when peer-to-peer safety communication is used).
- **FSoE Slave:** a function in a safety-capable device such as safe I/O, a safe drive, or a safe encoder.
- **Safety logic:** the application that evaluates safe inputs and drives safe outputs. It sits above the FSoE layer and is not part of the protocol. It may run in a dedicated safety controller, inside a standard controller with an isolated safety runtime, or in a device.
- **Connection model:** every connection is a master-to-slave pair. One FSoE frame is carried in the EtherCAT outputs (master to slave), and one in the EtherCAT inputs (slave to master).
- **Network master independence:** the standard EtherCAT master has no safety role. It only moves bytes.

#### Frame Format

The FSoE frame is built from a command byte, one or more safe data blocks that each have their own CRC, and a connection identifier.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="300" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Safety PDU Layouts (svg_diagram)</text>
<text x="20" y="58" font-size="12" font-weight="bold" fill="#111111">FSoE (2 safe data blocks shown)</text>
<rect x="20" y="66" width="60" height="40" fill="#d4edda" stroke="#2e7d32" />
<text x="50" y="90" text-anchor="middle" font-size="11" fill="#111111">Cmd 1 B</text>
<rect x="85" y="66" width="130" height="40" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="150" y="90" text-anchor="middle" font-size="11" fill="#111111">SafeData_0 2 B</text>
<rect x="220" y="66" width="100" height="40" fill="#ffe5b4" stroke="#b26a00" />
<text x="270" y="90" text-anchor="middle" font-size="11" fill="#111111">CRC_0 2 B</text>
<rect x="325" y="66" width="130" height="40" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="390" y="90" text-anchor="middle" font-size="11" fill="#111111">SafeData_1 2 B</text>
<rect x="460" y="66" width="100" height="40" fill="#ffe5b4" stroke="#b26a00" />
<text x="510" y="90" text-anchor="middle" font-size="11" fill="#111111">CRC_1 2 B</text>
<rect x="565" y="66" width="50" height="40" fill="#eeeeee" stroke="#777777" stroke-dasharray="4,3" />
<text x="590" y="90" text-anchor="middle" font-size="11" fill="#111111">...</text>
<rect x="620" y="66" width="110" height="40" fill="#d4edda" stroke="#2e7d32" />
<text x="675" y="90" text-anchor="middle" font-size="11" fill="#111111">ConnID 2 B</text>
<text x="20" y="138" font-size="12" font-weight="bold" fill="#111111">PROFIsafe (V2 style)</text>
<rect x="20" y="146" width="330" height="40" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="185" y="170" text-anchor="middle" font-size="11" fill="#111111">F-User data (1..12 B with 3 B CRC, 13..123 B with 4 B CRC)</text>
<rect x="355" y="146" width="150" height="40" fill="#d4edda" stroke="#2e7d32" />
<text x="430" y="170" text-anchor="middle" font-size="11" fill="#111111">Status/Control 1 B</text>
<rect x="510" y="146" width="170" height="40" fill="#ffe5b4" stroke="#b26a00" />
<text x="595" y="170" text-anchor="middle" font-size="11" fill="#111111">CRC 3 B or 4 B</text>
<text x="20" y="218" font-size="12" font-weight="bold" fill="#111111">CIP Safety (conceptual, simplified)</text>
<rect x="20" y="226" width="150" height="40" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="95" y="250" text-anchor="middle" font-size="11" fill="#111111">Safety data</text>
<rect x="175" y="226" width="90" height="40" fill="#d4edda" stroke="#2e7d32" />
<text x="220" y="250" text-anchor="middle" font-size="11" fill="#111111">Mode byte</text>
<rect x="270" y="226" width="150" height="40" fill="#cfe2ff" stroke="#1f4e8c" stroke-dasharray="4,3" />
<text x="345" y="250" text-anchor="middle" font-size="11" fill="#111111">Redundant data</text>
<rect x="425" y="226" width="100" height="40" fill="#ffe5b4" stroke="#b26a00" />
<text x="475" y="250" text-anchor="middle" font-size="11" fill="#111111">CRC(s)</text>
<rect x="530" y="226" width="110" height="40" fill="#d4edda" stroke="#2e7d32" />
<text x="585" y="250" text-anchor="middle" font-size="11" fill="#111111">Time stamp</text>
<rect x="645" y="226" width="100" height="40" fill="#ffe5b4" stroke="#b26a00" />
<text x="695" y="250" text-anchor="middle" font-size="11" fill="#111111">CRC(s)</text>
<text x="20" y="290" font-size="10" fill="#111111">Field order and sizes are simplified for illustration. Consult ETG.5100, the PROFIsafe specification, and ODVA CIP Networks Library Volume 5 for normative layouts.</text>
</svg>

For a safe data length of $n$ bytes (even $n$, two-byte blocks), the frame length is:

$$L_{FSoE}(n) = 1 + \frac{n}{2}\times(2+2) + 2 = 3 + 2n$$

A one-byte safe data frame is 6 bytes (command, data, CRC_0, ConnID). A two-byte frame is 7 bytes.

#### Commands

| Command | Code (verify in ETG.5100) | Purpose |
| --- | --- | --- |
| Reset | 0x2A | Return to the Reset state; carries an error code when triggered by a fault |
| Session | 0x4E | Establish a session identity (in protocol versions that define it) |
| Connection | 0x64 | Agree on the connection identity |
| Parameter | 0x52 | Transfer watchdog time and application parameters |
| FailSafeData | 0x36 | Frame carrying zero (fail-safe) data while the application data is not yet valid |
| ProcessData | 0x12 | Frame carrying valid safe process data |

#### CRC and Sequence Handling

- Each two-byte safe data block carries a 16-bit CRC. The CRC computation covers the command, the data, and connection-identifying values such as the ConnID and the slave address.
- Master and slave each keep a **sequence number** per direction. The number is **not transmitted**. Both ends include their expected value in the CRC calculation, so a repeated, lost, or reordered frame produces a CRC mismatch and is detected.
- Later blocks in a frame are chained to the CRC of the preceding block, which also protects against swapped or truncated blocks (verify the exact chaining in the specification version).

#### Connection Establishment

```mermaid
sequenceDiagram
    participant M as FSoE Master
    participant S as FSoE Slave
    Note over M,S: Both sides start in the Reset state
    M->>S: Reset command
    S-->>M: Reset command
    M->>S: Session command
    S-->>M: Session command
    M->>S: Connection command with ConnID and slave address
    S-->>M: Connection command
    M->>S: Parameter command with watchdog time and application parameters
    S-->>M: Parameter command echoed after checking
    M->>S: FailSafeData command
    S-->>M: FailSafeData command
    M->>S: ProcessData command with safe outputs
    S-->>M: ProcessData command with safe inputs
    Note over M,S: Any error returns both sides to Reset and triggers the safe state
```

State naming and the use of a session identity depend on the protocol version [Unverified]. The general pattern is stable: Reset, then identity agreement, then parameter verification, then data exchange.

#### Watchdog, Fail-safe Behavior, and Errors

- The master configures a **watchdog time** per connection in the Parameter state. Master and slave both supervise the arrival of valid frames within their watchdog.
- On any detected error (CRC mismatch, wrong command in the current state, timeout, parameter mismatch), the detecting side sends a Reset command carrying an error code. Both sides drop to Reset, the slave outputs its safe state, and the master reports fail-safe data to the logic.
- The error code is delivered through the safe layer. The standard EtherCAT diagnostic channel can additionally report diagnosis for maintenance, but that information is not safety-rated.
- Because FSoE frames are ordinary process data, the FSoE cycle is not tied to the EtherCAT cycle. A safe slave can update its frame in every EtherCAT cycle or less often, and the watchdog must be sized for the actual refresh behavior.

#### Safe Data Mapping and Drive Functions

- Safe data for a connection is mapped as bit fields or short integers (for example, safe digital inputs, a safe position or speed value, or safety function request and status bits).
- For drives, the safety functions of IEC 61800-5-2 (STO, SS1, SLS, SDI, and others) are commanded and monitored through safe data mapped into the FSoE frame. Time-critical monitoring (for example, speed limit supervision) is executed inside the drive, and the network carries only requests and status.

#### Tooling and Ecosystem

- Safety project engineering tools assign each slave a unique FSoE address, define connections, map safe data into the logic, and generate a project checksum for verification. Specific tools and address assignment methods (rotary or DIP switch, or tool-based) are vendor-specific.
- Conformance and certification involve ETG test tools and a notified body assessment (for example TÜV) for the safety layer implementation.

---

### PROFIsafe

#### Transport Refresher

PROFINET IO is an Industrial Ethernet protocol in which an IO-Controller exchanges cyclic data with IO-Devices over real-time Ethernet, and acyclic data (records and alarms) alongside. PROFIsafe was originally defined for PROFIBUS DP and is carried on PROFINET IO today. It is specified by PI and standardized as IEC 61784-3-3. The safety PDU is placed in a dedicated slot or submodule of the device alongside standard I/O, so safe and standard data can be in the same cyclic frame.

#### Versions

- **V1 mode:** the original PROFIsafe PDU with a 16-bit CRC and a limited data length.
- **V2 mode:** an improved PDU with 24-bit or 32-bit CRCs, a longer data range, and a stronger consecutive number scheme. V2 is the basis of current implementations (a V2.6.x line is in wide use, but verify the current version [Unverified]).
- Devices can support both. The mode is selected through the F-parameter version, and the host and device must agree.

#### Architecture

- **F-Host:** the safety controller (an F-CPU or a safety function inside a standard CPU).
- **F-Device:** a safety device with a PROFIsafe layer. It can contain F-I/O channels or a safe drive function.
- **F-Module / F-Submodule:** the representation of the PROFIsafe data in the device configuration (GSDML description), including the F-Parameters.
- **Peer-to-peer:** F-Host to F-Host (or F-CPU to F-CPU) communication is also defined, using the same safety layer between two controllers.

#### Safety PDU

| Element | Size | Role |
| --- | --- | --- |
| F-User data | 1 to 12 bytes (CRC 3 bytes) or 13 to 123 bytes (CRC 4 bytes) | Safe input or output data |
| Status/Control byte | 1 byte | Control in the output direction, status in the input direction |
| CRC | 3 or 4 bytes | Integrity of data, status/control, consecutive number, and codename |

The **consecutive number** is a counter maintained by both sides. Only its low-order bits are visible in the PDU (through the toggle bits and flags), while its full value is covered by the CRC [Unverified: exact widths depend on version].

#### F-Parameters

F-Parameters are configured in the engineering tool and sent to the F-Device at startup.

| Parameter | Purpose |
| --- | --- |
| F_Source_Add | Address of the F-Host (part of the codename) |
| F_Dest_Add | Address of the F-Device, which must match the address set on the device |
| F_WD_Time | Watchdog time in milliseconds |
| F_SIL | Claimed SIL for the safety connection |
| F_CRC_Length | Selects the CRC length (3 or 4 bytes in V2) |
| F_Par_Version | Selects the PROFIsafe version and mode |
| F_Check_SeqNr, F_Check_iPar | Enable consecutive-number and iPar-CRC checks |
| F_Passivation | Passivation and reintegration behavior |
| F_Par_CRC | CRC over the F-Parameters so that the device can verify them |
| F_iPar_CRC | CRC over device-specific safe parameters (iParameters), such as filter and discrepancy times |
| F_Block_ID | Indicates the parameter block structure (for example, presence of iPar CRC) |

#### Control and Status Bits

| Direction | Bit | Name | Meaning |
| --- | --- | --- | --- |
| Host to device (control) | 0 | iPar_EN | Enable iParameter assignment |
|  | 1 | OA_Req | Operator acknowledgment request |
|  | 2 | R_cons_nr | Reset the consecutive number |
|  | 3 | Use_TO2 | Use the alternate timeout |
|  | 4 | activate_FV | Activate fail-safe values |
|  | 5 | Toggle_h | Host toggle bit (liveness) |
| Device to host (status) | 0 | iPar_OK | iParameters accepted |
|  | 1 | Device_Fault | Device detected a fault |
|  | 2 | CE_CRC | CRC error detected by the device |
|  | 3 | WD_timeout | Watchdog expired in the device |
|  | 4 | FV_activated | Fail-safe values are active |
|  | 5 | Toggle_d | Device toggle bit |
|  | 6 | cons_nr_R | Consecutive number reset acknowledged |

Bit positions and names can vary by version, so always use the specification for the version in use.

#### Startup, Passivation, and Reintegration

```mermaid
flowchart TD
    A["Power-on: F-Device outputs fail-safe values"] --> B["PROFINET connection established: F-Parameters assigned"]
    B --> C{"F_Par_CRC valid and F_Dest_Add matches device address?"}
    C -->|"No"| D["Parameter error: stay passivated and report Device_Fault"]
    C -->|"Yes"| E["F-Host sends PDUs with activate_FV and R_cons_nr set"]
    E --> F["F-Device acknowledges: consecutive number and toggle bits aligned"]
    F --> G["F-Host clears activate_FV: valid process data flows"]
    G --> H{"Fault: CRC, sequence, watchdog, or device fault?"}
    H -->|"No"| G
    H -->|"Yes"| I["Passivation: fail-safe values output and status flags set"]
    I --> J["Cause removed: reintegration, optionally with operator acknowledgment"]
    J --> E
```

Key behaviors:

- During startup and after any error, the F-Device delivers fail-safe values, and the F-Host delivers fail-safe values to its application for that device (**passivation** on both sides).
- Reintegration can be automatic or can require an **operator acknowledgment** from the application. The choice is a safety design decision, and it depends on the hazard.
- The F-Device compares its own configured address against F_Dest_Add. This prevents a correctly built PDU intended for another device from being accepted.

#### Timing

- The F-Host and F-Device each supervise the arrival of valid PDUs within F_WD_Time.
- F_WD_Time must be at least the worst-case round-trip time from the host, through the device, and back, including the host's safety task cycle, the network cycle, and any device processing. Setting it too short causes nuisance trips, and setting it too long increases the worst-case reaction time.

---

### CIP Safety

#### Transport Refresher

The Common Industrial Protocol (CIP) is an object-oriented application protocol that runs on several networks, most prominently EtherNet/IP (CIP over standard Ethernet with TCP/UDP) and DeviceNet (CIP over CAN). Devices expose objects, and connections between devices are set up with a Forward_Open service and then carry produced and consumed data (implicit messaging) at a configured rate. CIP Safety is defined by ODVA (CIP Networks Library Volume 5) and standardized as IEC 61784-3-2. It extends the standard CIP connection model with additional safety objects and a safety message format, and it is also available on other CIP transports such as CIP over Sercos. Safe and standard devices share the same network, controllers, and engineering model.

#### Safety Objects

| Object | Role |
| --- | --- |
| **Safety Supervisor** (class 0x39) | Manages the device's safety state, configuration ownership, safety reset, and exception handling |
| **Safety Validator** (class 0x3A) | Implements the safety connection endpoint: sequence, time, CRC, and consumer and producer supervision. It exists as a client type (originator side) and a server type (target side) |
| **Safety I/O point and group objects** | Safe discrete and analog I/O models (single channel, dual channel, groups), including discrepancy handling |

Class codes are stated from the specification as commonly published, so verify them against the current Volume 5.

#### Identifiers and Configuration Integrity

- **Safety Network Number (SNN):** a 48-bit identifier assigned per safety subnet, either time-based (generated from date and time by the tool) or manually entered.
- **Unique Node Identifier (UNID):** the SNN combined with the device's node address (for EtherNet/IP, its IP address), giving a network-wide unique device identity.
- **Target UNID (TUNID) and Originator UNID (OUNID):** the identities bound into the connection request, so that a connection can only be established to the intended device.
- **Safety Configuration ID (SCID):** a signature of the device's safety configuration. The originator presents the expected SCID during connection opening, and the device refuses the connection if its stored configuration differs.
- **Configuration ownership and lock:** the device remembers who configured it and can be locked against changes.

Using a unique SNN per subnet also lets safety messages cross routers between subnets without identity collisions.

#### Message Mechanisms

- **Data formats:** a base format for short safety data (up to 2 bytes) and an extended format for longer data (up to 250 bytes). Layouts and CRC sizes are defined in Volume 5 [verify exact field sizes].
- **Redundancy:** the message carries a redundant copy of the data (in complemented form) and several CRCs over different message parts, so that common-mode corruption patterns are caught.
- **Mode byte:** carries state information such as run and idle status and ping count.
- **Time stamps and time coordination:** the producer stamps each message, and a time coordination exchange between consumer and producer lets the consumer judge the **age** of each message. If a message is older than the configured network time expectation, the consumer treats it as a fault. The time stamp is a free-running 16-bit counter with a resolution on the order of 128 µs [Unverified, verify in Volume 5].
- **Multicast:** a safety producer can serve several consumers with one message stream, up to a configured maximum number of consumers. This suits a safe sensor shared by several controllers.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant T as Engineering Tool
    participant O as Safety Controller as Originator
    participant D as Safety Device as Target
    T->>D: Assign Safety Network Number and set configuration owner
    T->>D: Download safety configuration and compute SCID
    O->>D: Forward_Open with Safety Network Segment carrying TUNID, OUNID, SCID and timing multipliers
    D->>D: Validate TUNID and SCID
    D-->>O: Forward_Open reply, connection established
    loop Every EPI
        O->>D: Safety output message with time stamp
        D-->>O: Safety input message with time stamp
        D->>O: Time coordination exchange
    end
```

#### Timing Parameters

| Parameter | Meaning |
| --- | --- |
| Expected Packet Interval (EPI) | Nominal production interval of safety messages (shown as RPI in some tools) |
| Time Coordination Msg Min Multiplier | Minimum time coordination message interval, as a multiple of EPI |
| Ping Interval EPI Multiplier | Maximum interval between ping messages used for time coordination |
| Network Time Expectation (NTE) Multiplier | Maximum acceptable message age (transport delay) |
| Timeout Multiplier | Number of EPIs without valid data before the connection times out |
| Max Consumer Number | Number of consumers served in a multicast connection |
| Max Fault Number | Fault count limit for the connection's fault handling |

Names and presentation in vendor tools vary. The tool normally computes a **connection reaction time limit** from these values, which is the figure used in the response time budget.

#### Safety Supervisor States

```mermaid
stateDiagram-v2
    [*] --> Self_Testing
    Self_Testing --> Idle : Self test passed and configured
    Self_Testing --> Waiting_for_TUNID : Self test passed and not configured
    Self_Testing --> Self_Test_Exception : Self test failed
    Waiting_for_TUNID --> Configuring : Network number and TUNID set
    Configuring --> Idle : Configuration complete
    Idle --> Executing : Safety connections established
    Executing --> Idle : Connections closed
    Executing --> Abort : Recoverable fault
    Idle --> Abort : Recoverable fault
    Abort --> Idle : Reset
    Executing --> Critical_Fault : Unrecoverable fault
    Self_Test_Exception --> Critical_Fault : Unrecoverable fault
```

The diagram is simplified. The specification defines exact transition conditions, and outputs are held in the safe state in every state other than Executing.

---

### Frame Overhead and Data Efficiency

Safety information consumes bandwidth. Using the PDU layouts above, the safe payload efficiency (safe data bytes divided by safety PDU bytes) is:

$$\eta = \frac{n}{L_{PDU}}$$

PROFIsafe PDU length is $L = n + 1 + L_{CRC}$ with $L_{CRC}$ of 3 bytes for up to 12 data bytes, or 4 bytes for longer data.

| Safe data $n$ (bytes) | FSoE PDU (bytes) | FSoE efficiency | PROFIsafe PDU (bytes) | PROFIsafe efficiency |
| --- | --- | --- | --- | --- |
| 2 | 7 | 28.6% | 6 | 33.3% |
| 8 | 19 | 42.1% | 12 | 66.7% |
| 12 | 27 | 44.4% | 16 | 75.0% |
| 20 | 43 | 46.5% | 25 | 80.0% |

These values are derived from the layouts above [Inference] and exclude the transport headers and the per-device standard data. CIP Safety is omitted because its overhead depends on the data format and redundancy options. In practice, the overhead matters most for many small safe devices, and it is usually negligible compared with the safety task cycle and watchdog contributions to latency.

---

### Response Time and Watchdog Budgeting

#### Safety Function Response Time

The time from a hazardous event at a sensor to the actuator reaching its safe state is the sum of the whole chain:

$$T_{SFRT} = T_{sensor} + T_{in} + T_{net,1} + T_{logic} + T_{net,2} + T_{out} + T_{actuator}$$

where $T_{net,i}$ are the worst-case network and device-layer delays for each direction, and $T_{logic}$ is the worst-case safety logic latency (commonly two logic cycles for an asynchronous task).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="900" height="230" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="230" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Safety Function Response Time Chain (svg_diagram)</text>
<rect x="20" y="60" width="100" height="56" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="70" y="84" text-anchor="middle" font-size="11" fill="#111111">Sensor</text>
<text x="70" y="100" text-anchor="middle" font-size="11" fill="#111111">response</text>
<rect x="125" y="60" width="100" height="56" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="175" y="84" text-anchor="middle" font-size="11" fill="#111111">F-input</text>
<text x="175" y="100" text-anchor="middle" font-size="11" fill="#111111">device</text>
<rect x="230" y="60" width="120" height="56" fill="#ffe5b4" stroke="#b26a00" />
<text x="290" y="84" text-anchor="middle" font-size="11" fill="#111111">Network leg 1</text>
<text x="290" y="100" text-anchor="middle" font-size="11" fill="#111111">worst case</text>
<rect x="355" y="60" width="140" height="56" fill="#d4edda" stroke="#2e7d32" />
<text x="425" y="84" text-anchor="middle" font-size="11" fill="#111111">Safety logic</text>
<text x="425" y="100" text-anchor="middle" font-size="11" fill="#111111">worst case 2 cycles</text>
<rect x="500" y="60" width="120" height="56" fill="#ffe5b4" stroke="#b26a00" />
<text x="560" y="84" text-anchor="middle" font-size="11" fill="#111111">Network leg 2</text>
<text x="560" y="100" text-anchor="middle" font-size="11" fill="#111111">worst case</text>
<rect x="625" y="60" width="100" height="56" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="675" y="84" text-anchor="middle" font-size="11" fill="#111111">F-output</text>
<text x="675" y="100" text-anchor="middle" font-size="11" fill="#111111">device</text>
<rect x="730" y="60" width="150" height="56" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="805" y="84" text-anchor="middle" font-size="11" fill="#111111">Actuator or drive</text>
<text x="805" y="100" text-anchor="middle" font-size="11" fill="#111111">reaction (STO, brake)</text>
<line x1="20" y1="140" x2="880" y2="140" stroke="#333333" stroke-width="2" />
<line x1="20" y1="132" x2="20" y2="148" stroke="#333333" stroke-width="2" />
<line x1="880" y1="132" x2="880" y2="148" stroke="#333333" stroke-width="2" />
<text x="450" y="162" text-anchor="middle" font-size="12" fill="#111111">T_SFRT: from hazardous event to start of safe-state reaction</text>
<text x="450" y="190" text-anchor="middle" font-size="12" fill="#111111">Machine stopping time follows, then total stop time T = T_SFRT + T_stop feeds the safety distance S = K x T + C</text>
<text x="450" y="212" text-anchor="middle" font-size="11" fill="#111111">Use vendor safety manual formulas for each leg, since worst cases depend on the protocol, cycle, and watchdog configuration</text>
</svg>

#### Watchdog Sizing

The watchdog of a safety connection must cover the worst-case round-trip time of one message exchange, including the host logic cycle, the network cycle, device processing, and jitter, plus a margin for tolerated disturbances:

$$T_{WD} \ge T_{RT,max} + T_{margin}$$

A too-small watchdog causes spurious safe-state trips, and a too-large one adds directly to the worst-case reaction time. Many vendor safety manuals express the worst-case network delay as a function of the configured watchdog [Inference], so the watchdog is often the dominant tuning parameter.

**Example**

Assumptions: EtherCAT-style cycle of 1 ms, safety logic task of 4 ms, device frame updated every cycle.

- Waiting for the logic task to pick up and send: up to 4 ms.
- Outbound network cycle: 1 ms.
- Device processing: 1 ms.
- Inbound network cycle: 1 ms.
- Host pickup of the reply: up to 4 ms.

$$T_{RT,max} \approx 4 + 1 + 1 + 1 + 4 = 11\ \text{ms}$$

Choosing roughly 1.5 times this value gives $T_{WD} = 16$ ms. All numbers are illustrative assumptions [Inference].

#### Safety Distance Example (Robot Cell Light Curtain)

ISO 13855 gives the minimum distance between a detection device and the hazard as:

$$S = K\times T + C$$

where $K$ is the approach speed (1600 mm/s for distances above 500 mm, 2000 mm/s otherwise), $T$ is the total stopping time of the system, and $C$ is the intrusion distance. For a light curtain with detection capability $d \le 40$ mm, $C = 8\,(d - 14)$.

**Example**

- Light curtain detection capability $d = 30$ mm, so $C = 8\times16 = 128$ mm.
- Response chain (assumed): sensor 10 ms, input device 2 ms, network leg 1 of 4 ms, logic 8 ms, network leg 2 of 4 ms, output device 2 ms, actuator reaction 20 ms.
- $T_{SFRT} = 10 + 2 + 4 + 8 + 4 + 2 + 20 = 50$ ms.
- Robot stopping time after the safe-state reaction starts (assumed): 250 ms.
- $T = 0.050 + 0.250 = 0.300$ s.

$$S = 1600\times0.300 + 128 = 608\ \text{mm}$$

**Output**

```text
T_SFRT = 50 ms
T      = 300 ms
C      = 128 mm
S      = 608 mm (K = 1600 mm/s applies since S > 500 mm)
```

Reducing the network and logic contributions shortens $S$ directly, and the same relation applies to safety laser scanner protective fields. Verify the formula variants and parameter rules in the current edition of ISO 13855.

---

### Comparison

| Aspect | FSoE | PROFIsafe | CIP Safety |
| --- | --- | --- | --- |
| Steward | EtherCAT Technology Group | PROFIBUS & PROFINET International | ODVA |
| IEC 61784-3 part | 3-12 | 3-3 | 3-2 |
| Typical transport | EtherCAT | PROFINET IO (also PROFIBUS DP) | EtherNet/IP, DeviceNet, others |
| Communication model | Master and slave connections | F-Host and F-Device connections, plus host-to-host | Producer and consumer connections, unicast and multicast |
| Identity | Slave address and ConnID | F_Source_Add and F_Dest_Add codename | SNN plus node address (UNID), TUNID, OUNID |
| Integrity | 16-bit CRC per 2-byte block | 24-bit or 32-bit CRC | Multiple CRCs, redundant data |
| Sequence and timing | Hidden sequence number in CRC, watchdogs | Consecutive number, toggle bits, F_WD_Time | Time stamps, time coordination, EPI and multipliers |
| Safe data per connection | Configurable in 2-byte steps up to the protocol maximum | Up to 123 bytes | Up to 250 bytes (extended format) |
| Parameter integrity | Parameter state at connection setup | F_Par_CRC and optional F_iPar_CRC | SCID checked at connection open |
| Safe peer-to-peer | FSoE master-to-master connections | Host-to-host PROFIsafe | Controller-to-controller safety connections |
| Claims | Up to SIL 3 and PL e | Up to SIL 3 and PL e | Up to SIL 3 and PL e |
| Commonly associated ecosystems | Beckhoff, many drive vendors | Siemens and the PI ecosystem | Rockwell Automation and ODVA members |

All entries describe the protocol capability. The achievable SIL or PL for a given system depends on the certified devices, the logic, and the complete safety function design.

---

### System Architecture and Design Guidance

#### Architecture Options

- **Dedicated safety controller:** a separate safety CPU (hardware-isolated) connected to the network as master or host. This gives the clearest separation of safety and standard programs.
- **Integrated safety controller:** one controller platform with a safety runtime and safety program certified separately from the standard program. It reduces hardware but needs strict access control and project separation.
- **Distributed safety:** safety logic executes in field devices (for example, safe drives with embedded functions, or logic terminals). The network carries only requests and status, which reduces latency-critical network traffic.
- **Safe peer-to-peer:** several safety controllers exchange safe data directly (FSoE master-to-master, PROFIsafe host-to-host, CIP Safety controller-to-controller). This allows safety zones, each with its own controller, to coordinate (for example, an area-clear signal between cells).

#### Protocol Selection

```mermaid
flowchart TD
    A["Start: choose safety communication"] --> B{"Which control platform and network is fixed?"}
    B -->|"PROFINET"| C["PROFIsafe"]
    B -->|"EtherCAT"| D["FSoE"]
    B -->|"EtherNet/IP"| E["CIP Safety"]
    B -->|"Not fixed"| F{"Dominant requirement?"}
    F -->|"Existing PLC and device ecosystem"| G["Follow the PLC vendor native safety protocol"]
    F -->|"Very short cycles and distributed motion"| H["FSoE on EtherCAT"]
    F -->|"Large safe data blocks or multicast safe sensors"| I["CIP Safety or PROFIsafe"]
    C --> J{"Cross-network safety data needed?"}
    D --> J
    E --> J
    G --> J
    H --> J
    I --> J
    J -->|"Yes"| K["Use a certified safety gateway or a safety controller with both stacks"]
    J -->|"No"| L["Single protocol and one safety controller"]
```

Practical drivers beyond protocol features:

- **Controller and network ecosystem:** the standard network usually decides the protocol, because the safety layer must be supported by the controller, the engineering tools, and the available safe devices.
- **Device availability:** confirm that the required safe sensors, scanners, drives, and I/O exist with certified implementations of the chosen protocol.
- **Tooling and verification effort:** compare how each toolchain handles addressing, project checksums, and device replacement.
- **Lifecycle:** account for long-term support of specification versions and for certification maintenance.

#### Robot Cell Reference Architecture

A collaborative robot cell with a safety controller connected to:

- a safe robot controller or safe drives (STO, SS1, SLS over the safety network);
- a safety laser scanner with safe zone-switching inputs and safe zone-violation outputs;
- a light curtain or door interlock on the cell perimeter;
- emergency stop and enabling devices (teach pendant);
- a safe mode selector (teach or automatic).

Design notes:

- Keep time-critical supervision (for example, speed limit monitoring) in the drive or robot controller, and send only requests and status over the network.
- Group safe I/O so that a single connection serves devices that share a safety zone, and avoid very large connections that become entirely passivated by one device fault.
- Partition cells into separate safety connections or safety controllers, so that one fault does not stop unrelated areas.

#### Gateways and Protocol Bridging

A standard gateway cannot carry safety data between networks, because safety PDUs are end-to-end protected between the two endpoint safety layers. Valid options are:

- a **certified safety gateway** that terminates the safety layer on each side and passes safe data through a certified internal path;
- a **safety controller that implements both protocols** and exchanges safe data in its safety logic;
- hardwired safe signals at a boundary, when data exchange is simple.

#### Safety and Security

- The safety layer detects random corruption and misconfiguration. It does not authenticate or encrypt, and it does not resist a deliberate attacker who can build valid messages.
- Apply network segmentation, controller access control, protected safety project storage, and password or lock features of the safety configuration.
- Treat security and safety as coupled concerns, and review how a security event could influence a safety function (IEC 62443, and the framework of IEC TR 63069).

---

### Commissioning and Validation

| Phase | FSoE | PROFIsafe | CIP Safety |
| --- | --- | --- | --- |
| Identity assignment | Unique FSoE address per slave (switch or tool) | Unique F_Dest_Add per device (switch or tool), F_Source_Add per host | Safety Network Number per subnet and node address |
| Connection parameters | Watchdog time, safe data mapping | F_WD_Time, F_CRC_Length, F_SIL, iParameters | EPI, timeout and network time multipliers, consumer counts |
| Logic and compile | Safety project in the logic tool | Safety program compiled with a collective signature | Safety program with a safety signature |
| Configuration signature | Project checksum verified on the device | F_Par_CRC and F_iPar_CRC checked by the device | SCID checked at Forward_Open |
| Device replacement | Re-assign address and re-verify safe parameters | Re-assign F_Dest_Add and confirm parameters | Re-assign SNN and TUNID, re-verify configuration |
| Acceptance | Confirm checksums, test each safety function | Confirm signatures, test each safety function | Confirm signatures and lock, test each safety function |

General validation steps:

1. Verify the device certificates, safety manuals, and the PFH or PL data of each element.
2. Calculate the safety function response time and the watchdog or timeout values.
3. Check the checksums or signatures against the documented values after download.
4. Test each safety function end to end: trip the sensor, observe the actuator reaction and the measured stop time.
5. Test fault behavior: disconnect a cable, power-cycle a device, and confirm safe-state entry and the defined reintegration behavior.
6. Document the final configuration, addresses, signatures, and firmware versions, and place the safety project under change control.

---

### Educational Safety Layer Model

The following Python model illustrates the black channel receiver logic: identity check, CRC with a hidden sequence number, watchdog, and passivation. It uses a generic CRC-16 and a simple frame (`data | CRC | ConnID`) that is **not** the format or polynomial of FSoE, PROFIsafe, or CIP Safety, and it is not suitable for safety use.

**Example**

```python
import binascii
import struct

def crc16(data: bytes, seed: int) -> int:
    return binascii.crc_hqx(data, seed & 0xFFFF)

def build_frame(conn_id: int, seq: int, payload: bytes) -> bytes:
    """Frame layout: payload | CRC (2 B) | ConnID (2 B).
    The sequence number is not transmitted, it only seeds the CRC."""
    header = struct.pack(">H", conn_id)
    crc = crc16(header + payload, seed=seq)
    return payload + struct.pack(">H", crc) + header

class SafetyReceiver:
    def __init__(self, conn_id: int, watchdog_ms: int, payload_len: int = 2):
        self.conn_id = conn_id
        self.watchdog_ms = watchdog_ms
        self.expected_seq = 1
        self.last_valid_ms = 0
        self.state = "FAILSAFE"
        self.outputs = bytes(payload_len)       # fail-safe values (zeros)

    def _fault(self, reason: str, now_ms: int) -> str:
        self.state = "FAILSAFE"
        self.outputs = bytes(len(self.outputs))  # passivation
        return f"t={now_ms} ms  FAULT: {reason} -> state={self.state} data={self.outputs.hex()}"

    def on_frame(self, frame: bytes, now_ms: int) -> str:
        if self.state == "FAILSAFE" and self.expected_seq != 1:
            return f"t={now_ms} ms  ignored (reset required)"
        payload = frame[:-4]
        crc_rx = struct.unpack(">H", frame[-4:-2])[0]
        conn_rx = struct.unpack(">H", frame[-2:])[0]
        if conn_rx != self.conn_id:
            return self._fault("ConnID mismatch", now_ms)
        crc_calc = crc16(frame[-2:] + payload, seed=self.expected_seq)
        if crc_calc != crc_rx:
            return self._fault("CRC or sequence mismatch", now_ms)
        seq = self.expected_seq
        self.expected_seq += 1
        self.last_valid_ms = now_ms
        self.state = "OPERATIONAL"
        self.outputs = payload
        return (f"t={now_ms} ms  accepted seq={seq} "
                f"data={payload.hex()} state={self.state}")

    def poll(self, now_ms: int) -> str:
        if self.state == "OPERATIONAL" and now_ms - self.last_valid_ms > self.watchdog_ms:
            return self._fault("watchdog expired", now_ms)
        return f"t={now_ms} ms  ok state={self.state}"

if __name__ == "__main__":
    f1 = build_frame(0x0101, 1, b"\x01\x02")
    f2 = build_frame(0x0101, 2, b"\x01\x03")

    rx = SafetyReceiver(conn_id=0x0101, watchdog_ms=10)
    print(rx.on_frame(f1, now_ms=4))
    print(rx.on_frame(f2, now_ms=8))
    print(rx.on_frame(f2, now_ms=12))      # replayed frame, sequence now stale

    rx2 = SafetyReceiver(conn_id=0x0101, watchdog_ms=10)
    print(rx2.on_frame(f1, now_ms=4))
    print(rx2.poll(now_ms=20))             # no valid frame for 16 ms
```

**Output**

```text
t=4 ms  accepted seq=1 data=0102 state=OPERATIONAL
t=8 ms  accepted seq=2 data=0103 state=OPERATIONAL
t=12 ms  FAULT: CRC or sequence mismatch -> state=FAILSAFE data=0000
t=4 ms  accepted seq=1 data=0102 state=OPERATIONAL
t=20 ms  FAULT: watchdog expired -> state=FAILSAFE data=0000
```

The replayed frame is a structurally valid message from the correct connection, but it was built for sequence 2 while the receiver expects 3. Because the sequence number only seeds the CRC, the mismatch is detected without transmitting the counter. Real protocols add authenticated identity, parameter verification, defined reintegration, timing on both sides, and certified implementations.

---

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Connection will not leave startup | Address mismatch, wrong parameters, signature or checksum mismatch | Compare device address, configured address, and parameter or configuration CRC values |
| Frequent nuisance trips | Watchdog too short, network jitter, overloaded safety task, EMC problems | Review round-trip time, safety task cycle, network error counters, cabling and shield |
| Device refuses connection after replacement | Configuration not matching, SNN or address not set, configuration locked | Re-assign identity, compare configuration signature, check lock state |
| Outputs stay in safe state after fault clears | Reintegration requires acknowledgment | Check passivation and reintegration settings, issue operator acknowledgment |
| Safe data appears stale | Passivated connection, wrong mapping, update interval slower than expected | Check connection status bits, mapped addresses, and device refresh rate |
| Long response times | Large watchdog or timeout multipliers, slow logic task, long update intervals | Recompute $T_{SFRT}$, reduce multipliers within the tolerance of the network |
| Cross-subnet safety connection fails (CIP Safety) | Duplicate or unset SNN, routing not permitting the connection | Check unique SNN per subnet and router configuration |
| Diagnostic shows CRC errors only intermittently | Marginal cable, EMC burst, port or switch fault | Inspect port error counters, test with a different cable, review noise sources |

Useful tools:

- The safety controller's diagnostic buffer and connection status words, which report safe-layer errors and codes.
- Standard network diagnostics (port counters, topology views) to find the physical cause behind safety trips.
- Protocol analyzers with FSoE, PROFIsafe, and CIP Safety dissectors, used only to observe network behavior, since a capture does not prove safety.

---

### Common Pitfalls

- Treating the safety protocol as a guarantee of safety. The complete safety function (sensor, logic, actuator, response time) must be validated, not just the communication.
- Setting watchdog or timeout values by guesswork, which causes nuisance trips or unacceptably long reaction times.
- Reusing a safety address or Safety Network Number across devices or subnets, which defeats identity protection.
- Placing large numbers of safe devices on a single connection or logic zone, so that one fault passivates unrelated functions.
- Relying on a standard (non-safe) gateway or converter to carry safety data between networks.
- Ignoring reintegration design, so that devices restart automatically in situations where an operator should confirm.
- Skipping device replacement testing, and finding at the first real replacement that identity or parameters are not restored correctly.
- Assuming network capture or standard diagnostics are safety-rated information.
- Mixing specification versions or modes (for example, PROFIsafe V1 and V2) without confirming both endpoints support the same mode.
- Overlooking cybersecurity, so that an unprotected safety project or controller can be changed without authorization.
- Taking vendor-advertised reaction times as design values without calculating them for the actual configuration.

**Conclusion**

FSoE, PROFIsafe, and CIP Safety solve the same problem in the same way: a certified safety layer at each endpoint protects safety data end to end across a transport that is assumed to be unreliable. They differ in identity models, CRC and sequence mechanisms, timing supervision, data sizes, and tooling, and these differences matter less than the ecosystem fit and the quality of the system-level design. Good designs partition safety functions into well-scoped connections, size watchdogs against measured round-trip times, calculate the full response time chain against the safety distance requirements, keep time-critical monitoring in devices, and validate every safety function and fault behavior on the real system. Protocol choice normally follows the controller and network, and safety data crosses network boundaries only through certified gateways or multi-protocol safety controllers.

**Related Topics**

- IEC 61508 and ISO 13849-1 safety lifecycle and verification
- IEC 61784-3 communication profile definitions
- IEC 61800-5-2 drive safety functions (STO, SS1, SLS, SDI)
- openSAFETY and IO-Link Safety
- Safety laser scanners, light curtains, and zone switching
- ISO 10218 and ISO/TS 15066 collaborative robot safety
- ISO 13855 safety distance calculation
- Safety controller architectures and certified safety gateways
- IEC 62443 industrial cybersecurity and safety-security interaction
- Safety communication over Time-Sensitive Networking and OPC UA Safety (evolving)
- EtherCAT, PROFINET, and EtherNet/IP transport behavior
- Safety project change management and functional safety audits

**Next Steps**

- Build a worksheet that computes $T_{SFRT}$, the watchdog value, and the ISO 13855 safety distance for a target robot cell using vendor-supplied device delays.
- Compare the safety manuals of one controller and one device per protocol, and extract the worst-case reaction time formulas.
- Practice device replacement and signature verification on a lab safety system for each protocol.
- Review a certified safety gateway datasheet and map which safe data paths it supports.
- Study the residual error rate calculation in IEC 61784-3 and the certification report of one safety layer implementation.