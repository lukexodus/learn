## Safety Networks (PROFIsafe, CIP Safety, FSoE)


### Overview

A **safety network** carries safety-related data (emergency stop states, guard door status, safe torque off commands, safe outputs) between a safety controller and distributed safety I/O or drives over a fieldbus or industrial Ethernet. It replaces dedicated safety wiring with a **safety communication protocol** that adds error detection and fail-safe reaction on top of the ordinary network.

Three protocols dominate machine safety:

| Protocol | Maintained By | Typical Transport | Typical Ecosystem |
| --- | --- | --- | --- |
| **PROFIsafe** | PROFIBUS & PROFINET International (PI) | PROFINET IO, PROFIBUS DP | Siemens, Phoenix Contact, Pilz, many drive and I/O vendors |
| **CIP Safety** | ODVA | EtherNet/IP, DeviceNet | Rockwell Automation and many third-party devices |
| **FSoE** (Fail Safe over EtherCAT) | EtherCAT Technology Group (ETG) | EtherCAT | Beckhoff TwinSAFE, Omron, many drive and I/O vendors |

All three use the **black channel principle**: the standard network is not assumed to be safe, and the safety layer at each endpoint detects every relevant communication error.

> Educational note: Safety network design must be performed by competent persons using the manufacturer's safety manuals, certification reports, the protocol specification and a documented risk assessment. Parameter names, limits and behavior vary by vendor, product and firmware version.

### Standards and Certification Framework

| Standard / Specification | Relevance |
| --- | --- |
| IEC 61508 | Generic functional safety basis; defines SIL 1 to 4 and PFH limits |
| IEC 61784-3 | Functional safety fieldbus profiles: general rules, error model and the communication profile family (CPF) parts |
| IEC 61784-3-2 | CPF 2: CIP Safety |
| IEC 61784-3-3 | CPF 3: PROFIsafe |
| IEC 61784-3-12 | CPF 12: FSoE |
| IEC 61158 / IEC 61784-1, -2 | Standard (non-safety) fieldbus and real-time Ethernet profiles forming the black channel |
| ISO 13849-1 / IEC 62061 | Machinery safety system level: PL and SIL achievement for the complete safety function |
| IEC 61131-6 | Functional safety requirements for PLCs |
| IEC 62443 | Industrial cybersecurity (safety protocols do not replace security measures) |
| PROFIsafe profile spec, ODVA CIP Networks Library (Safety volume), ETG.5100 | Normative protocol specifications of the three technologies |

Other parts of IEC 61784-3 cover additional profiles such as openSAFETY, CC-Link IE Safety and INTERBUS Safety.

**Key Points**

- A device is "safety-capable" only when its safety layer implementation is **certified** by an independent body (e.g., TÜV, exida) and conforms to the profile.
- All three protocols support up to **SIL 3 / PL e / Category 4** when implemented in certified devices.
- Network components between the endpoints (switches, cables, standard stacks, gateways) normally do not need safety certification under the black channel principle. Their availability and timing still matter.

### Black Channel Principle

A **black channel** is any transmission path whose failure behavior is not assumed or analyzed. All safety-relevant verification occurs in the **safety layer** (also called safety communication layer, SCL) at each end. This allows a safety controller to use ordinary network infrastructure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="100%" role="img" aria-labelledby="bcT bcD">
<title id="bcT">Black Channel Principle (svg_diagram)</title>
<desc id="bcD">Two endpoint stacks, each with safety application, safety layer and standard stack, connected through a standard network that is not assumed safe. An end-to-end safety link joins the two safety layers.</desc>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Black Channel Principle (svg_diagram)</text>
<text x="120" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">F-Host / Safety Controller</text>
<text x="640" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">F-Device / Safety I/O or Drive</text>
<rect x="20" y="62" width="200" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="120" y="89" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety application</text>
<rect x="20" y="118" width="200" height="44" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="120" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety layer</text>
<text x="120" y="153" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">CRC, sequence, address, watchdog</text>
<rect x="20" y="174" width="200" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="120" y="201" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Standard comm stack</text>
<rect x="540" y="62" width="200" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="640" y="89" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety function</text>
<rect x="540" y="118" width="200" height="44" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="640" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety layer</text>
<text x="640" y="153" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">CRC, sequence, address, watchdog</text>
<rect x="540" y="174" width="200" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="640" y="201" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Standard comm stack</text>
<rect x="260" y="62" width="240" height="156" rx="8" fill="#e5e7eb" stroke="#4b5563" stroke-dasharray="6,4" />
<text x="380" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Black channel</text>
<text x="380" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(not assumed safe)</text>
<text x="380" y="193" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Switches, cables, gateways,</text>
<text x="380" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">standard fieldbus / Ethernet</text>
<line x1="120" y1="106" x2="120" y2="118" stroke="#333333" stroke-width="2" />
<line x1="120" y1="162" x2="120" y2="174" stroke="#333333" stroke-width="2" />
<line x1="640" y1="106" x2="640" y2="118" stroke="#333333" stroke-width="2" />
<line x1="640" y1="162" x2="640" y2="174" stroke="#333333" stroke-width="2" />
<line x1="222" y1="196" x2="258" y2="196" stroke="#333333" stroke-width="2" marker-start="url(#bcArr)" marker-end="url(#bcArr)" />
<line x1="502" y1="196" x2="538" y2="196" stroke="#333333" stroke-width="2" marker-start="url(#bcArr)" marker-end="url(#bcArr)" />
<line x1="222" y1="140" x2="538" y2="140" stroke="#b45309" stroke-width="3" marker-start="url(#bcArrA)" marker-end="url(#bcArrA)" />
<text x="380" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#92400e">End-to-end safety protection</text>
<text x="380" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#92400e">CRC | sequence | address | watchdog</text>
<text x="380" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Only the two safety layers are certified to an IEC 61784-3 profile.</text>
<text x="380" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">The network between them can be any standard transport.</text>
<text x="380" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Corruption, loss, delay, repetition, insertion and misrouting are detected at the receiving safety layer.</text>
</svg>

### Communication Error Model and Countermeasures

IEC 61784-3 defines the set of communication errors that a safety layer must handle. Each protocol uses a different combination of mechanisms to cover the same list.

| Error Type | Description | Generic Countermeasure |
| --- | --- | --- |
| Corruption | Bits altered in transit | CRC (data integrity check), sometimes redundant or inverted data copy |
| Unintended repetition | An old telegram is delivered again | Sequence number or time stamp |
| Incorrect sequence | Telegrams arrive out of order | Sequence number or time stamp |
| Loss | A telegram never arrives | Sequence number plus watchdog/timeout |
| Unacceptable delay | Telegram arrives too late to be valid | Watchdog/timeout, time expectation |
| Insertion | Foreign telegram inserted into the stream | Connection authentication (unique address or ID in CRC), sequence |
| Masquerade | A non-safety message imitates a safety message | Authenticity check via address/ID and CRC |
| Addressing error | A safety telegram reaches the wrong receiver | Unique safety address or connection identity |
| Fail-safe failure in network components | A component repeats or corrupts data in a systematic way | Defense in depth: CRC, sequence, time, and redundancy checks combined |

#### Protocol-Specific Mapping (Simplified)

| Mechanism | PROFIsafe | CIP Safety | FSoE |
| --- | --- | --- | --- |
| Data integrity | CRC over data, status/control and parameters (length depends on version and data size) | Several CRCs (CRC-S variants) and, in some formats, a complemented copy of data | 16-bit CRC for each 2-byte data block |
| Sequence monitoring | Consecutive number included in CRC | Time stamp with sequence/time coordination | Sequence number included in CRC |
| Timing monitoring | F_WD_Time watchdog | Time expectation using RPI, timeout and network delay parameters | Per-connection FSoE watchdog time |
| Authenticity / addressing | F_Source_Add, F_Dest_Add, parameter CRC | UNID (SNN plus node address), configuration signature | FSoE (slave) address, Connection ID, session handling |
| Parameter integrity | F_Par_CRC (and iPar CRC for device parameters) | Safety configuration ID (SCID) | Safe parameters transferred and verified in the Parameter state |

This table is simplified. Exact field layouts, polynomials and options are defined in the respective profile specifications and can differ between protocol versions.

### Residual Error Rate and Integrity Budget

The safety communication layer contributes to the PFH of the complete safety function. The standard defines the **residual error rate** as the rate at which an undetected erroneous message is accepted:

$$\Lambda = R(P_e) \cdot \nu$$

Here $R(P_e)$ is the residual error probability (the probability that a message with errors passes all checks, given a bit error probability $P_e$) and $\nu$ is the message rate in messages per hour. The profile definitions in IEC 61784-3 commonly assign only a small fraction (often around 1 %) of the SIL limit to each safety communication channel. For SIL 3, whose limit is below $10^{-7}$ per hour, this corresponds to roughly $10^{-9}$ per hour. Confirm the actual allocation in the profile's certification report.

For orientation only, an ideal $n$-bit CRC misses a purely random corruption with probability about $2^{-n}$:

| CRC Length | Approximate $2^{-n}$ |
| --- | --- |
| 16 bit | $1.5 \times 10^{-5}$ |
| 24 bit | $6 \times 10^{-8}$ |
| 32 bit | $2.3 \times 10^{-10}$ |

The certified residual error calculation is more detailed, because it considers error weights, the Hamming distance of the chosen polynomial, message length and a worst-case bit error assumption. Do not use the table above as a substitute for the values in the device safety manual.

**Key Points**

- The integrator normally does not recalculate the communication residual error rate. The vendor's PFH or PFD values in the safety manual and certificate account for the protocol, and the integrator uses them in a tool such as SISTEMA.
- Check whether the stated PFH of an F-device already includes its communication share. Safety manuals state this explicitly.
- Increasing the message rate does not make the protocol less safe in a properly certified implementation, but the limits in the safety manual (maximum update rates, maximum data size) must be respected.

### Common Concepts Across Safety Protocols

| Concept | Definition |
| --- | --- |
| **Producer / Consumer** | Each safety telegram has a sender and a receiver. Bidirectional safety links consist of two safe data flows with acknowledgement behavior. |
| **Safety address / connection identity** | A unique identifier ensures telegrams reach the intended partner (F_Source_Add / F_Dest_Add in PROFIsafe, UNID in CIP Safety, FSoE address and Connection ID in FSoE). |
| **Safety parameters** | Parameters that affect the safety function (watchdog time, SIL, discrepancy settings) are protected by their own CRC or signature and verified at connection start. |
| **Watchdog / time expectation** | If no valid telegram arrives within the monitoring time, the receiver reacts safely. |
| **Passivation** | **Passivation** replaces process values with **fail-safe values** (normally 0) when a safety link or I/O channel fails. Safe inputs read as FALSE in the safety program, and safe outputs de-energize. |
| **Reintegration** | After a fault clears, the link and I/O return to normal operation. Many configurations require an explicit acknowledgement before the module is reintegrated, so that automatic restart cannot occur unnoticed. |
| **Safe state** | The defined state (normally de-energized) in which a failed safety function leaves the machine. |
| **Safety layer ownership** | One controller (the F-host, safety master or originator) owns the safety connection to each device. |

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Parameterize : Link up and addresses match
    Parameterize --> Cyclic : Parameters verified
    Parameterize --> Passivated : Parameter or address mismatch
    Cyclic --> Passivated : CRC error / timeout / sequence error / device fault
    Passivated --> WaitAck : Communication restored and valid telegrams received
    WaitAck --> Cyclic : Acknowledgement (automatic or operator)
    WaitAck --> Passivated : New error
```

### PROFIsafe

#### Architecture

PROFIsafe (IEC 61784-3-3) places a **safety PDU** inside the cyclic process data of a standard PROFINET IO or PROFIBUS DP module. The controller side is the **F-Host** (for example an F-CPU), and the device side is the **F-Device** with **F-Modules** (F-DI, F-DO, safe drive functions). The PROFIsafe layer in each partner wraps and checks the data, while the standard PROFINET/PROFIBUS stack carries the telegrams as ordinary cyclic data.

The telegram exchange follows a **ping-pong** principle: the F-Host sends a safety output telegram, and the F-Device answers with a safety input telegram that confirms the received sequence. Each side expects a new valid telegram from its partner within the watchdog time.

#### Safety PDU Structure

| Field | Purpose |
| --- | --- |
| F-User data (process data) | Safe inputs or outputs. Length is device-specific and limited by the profile version. |
| Status byte (device to host) / Control byte (host to device) | Flags for acknowledgement requests, fail-safe value activation, device faults, timeout indication, parameter enable and consecutive number handling |
| CRC | Protects data, status/control, addresses, parameters and sequence information. The CRC length depends on version and data length (for example 24-bit for short data and 32-bit for longer data in the V2 family). |

In PROFIsafe V1 a short consecutive number was transmitted. In V2 a longer counter is included in the CRC calculation without being fully transmitted. Version details vary, and V1 and V2 devices are not directly interchangeable.

Typical flag meanings (names vary slightly by spec version and tool):

| Direction | Flag | Meaning |
| --- | --- | --- |
| Host to device | Activate_FV | Host requests the device to output fail-safe values |
| Host to device | OA_C | Operator acknowledgement request from the host side (reintegration) |
| Host to device | iPar_EN | Enables device-parameter (iParameter) change |
| Device to host | Device_Fault | Device reports an internal fault |
| Device to host | CE_CRC | Device detected a communication CRC error |
| Device to host | WD_timeout | Device watchdog expired |
| Device to host | FV_activated | Device is currently outputting fail-safe values |

#### F-Parameters

| F-Parameter | Purpose |
| --- | --- |
| F_Source_Add | PROFIsafe source address (identifies the F-Host or the connection owner) |
| F_Dest_Add | PROFIsafe destination address (identifies the F-Device or module) |
| F_WD_Time | Watchdog time in milliseconds within which a valid telegram must arrive |
| F_SIL | Maximum SIL class accepted for the module |
| F_CRC_Length | Length of the CRC used (version and data length dependent) |
| F_Par_Version | PROFIsafe version used |
| F_Par_CRC | CRC over the F-Parameters, checked at startup to catch parameter corruption |
| F_iPar_CRC | CRC over the individual device parameters (iParameters), used when device parameters exist |

The F_Dest_Add must be unique within the PROFIsafe domain addressed by the F-Host. Many devices set it with DIP switches or via a software assignment with a local confirmation step. A mismatch between the configured and the actual address prevents the module from entering cyclic safe operation.

#### Siemens-Style F-I/O Data Block Tags

Siemens safety programs usually access passivation and reintegration through a generated F-I/O data block per module. Names below follow that style and may differ in other platforms.

| Tag | Direction | Meaning |
| --- | --- | --- |
| QBAD | Output | 1 means the module is passivated and fail-safe values are in use |
| PASS_ON | Input | Request to passivate the module from the safety program |
| PASS_OUT | Output | Indicates that passivation is active |
| ACK_NEC | Parameter | Acknowledgement is required for reintegration |
| ACK_REI | Input | Acknowledgement for reintegration |
| ACK_REQ | Output | Module requests an acknowledgement |
| IPAR_EN / IPAR_OK | Input / Output | Device parameter (iParameter) assignment handshake |
| DISABLE | Input | Disables the module (substitute values) |
| DIAG | Output | Diagnostic information |

#### PROFIsafe Configuration Notes

- Set **F_WD_Time** from a response time analysis. It must be large enough to tolerate legitimate update time variation, F-CPU cycle contributions and device processing time, yet small enough to keep the fault reaction within the budget.
- On PROFINET, the IO update time (reduction ratio and send clock) strongly affects the minimum workable watchdog.
- Replacing an F-Device requires the correct F_Dest_Add and parameter set, and typically a verification that the safety program signature or checksum is unchanged.
- PROFIsafe is also used for safe drive functions (for example STO, SS1, SLS) in drives that implement PROFIsafe telegrams together with PROFIdrive.

### CIP Safety

#### Architecture

CIP Safety (IEC 61784-3-2) extends the Common Industrial Protocol with safety objects and a safety layer. It runs on **EtherNet/IP** and **DeviceNet**. Safety data is exchanged over standard CIP implicit I/O connections that are established with a safety-specific connection setup. Non-safety traffic (standard I/O, explicit messaging, HMI traffic) uses the same infrastructure.

Key CIP objects include the **Safety Supervisor Object** (device-level safety state, reset, configuration lock and ownership) and the **Safety Validator Object** (per-connection validation of safety telegrams). Roles are client and server, usually mapped to originator (controller) and target (device).

#### Identity: SNN and UNID

| Element | Description |
| --- | --- |
| **Safety Network Number (SNN)** | A 6-byte number that identifies a safety subnet. It is generated by the engineering tool (time-based) or entered manually. SNNs must be unique among all safety networks that can be bridged or routed together. |
| **Node ID** | The network address of the device (IP address on EtherNet/IP, MAC ID on DeviceNet) |
| **UNID (Unique Node ID)** | SNN combined with the node ID. It uniquely identifies the device on the safety network and is checked by the safety layer. |
| **SCID (Safety Configuration ID)** | A signature of the device's safety configuration (CRC plus time stamp). It is verified when the connection is opened. |

Changing a device's IP address or moving it to a different safety network changes its UNID and normally requires reconfiguration and re-verification. Replacement devices must be set to the correct SNN and node address, and the SCID must match what the controller expects. Exact procedures depend on the tool and product.

#### Message Formats

CIP Safety defines a **short format** for small data (1 to 2 bytes) and a **long format** for larger data (up to 250 bytes). Each format combines the safety data with a mode byte, several CRCs and time-related fields. Newer revisions add an extended format. Support for formats and exact field order depend on the specification revision and the device. Consult the specification and the device documentation.

#### Timing Parameters

CIP Safety uses a **time expectation** mechanism. The consumer sends time coordination information back to the producer so that the producer can verify that its data is being received with an acceptable delay. Typical engineering parameters (Studio 5000 style names, which vary by tool):

| Parameter | Purpose |
| --- | --- |
| Requested Packet Interval (RPI) | Producer update rate for the safety connection |
| Timeout Multiplier | Number of RPIs after which the connection is considered timed out |
| Network Delay Multiplier | Allowed network transport delay relative to the RPI |
| Connection Reaction Time Limit (CRTL) | Maximum time between an input change and the corresponding output reaction over this connection. The tool calculates it from the settings above. |
| Max Observed Network Delay | Measured value that helps in tuning. It must not replace worst-case analysis. |

The precise formula that links these values to the CRTL is tool and revision specific. Use the controller's safety reference manual for the exact calculation.

```mermaid
sequenceDiagram
    participant E as Engineering tool
    participant C as Safety controller (originator)
    participant D as Safety device (target)
    E->>D: Assign SNN to out-of-box device
    E->>D: Download device safety configuration
    D-->>E: Report SCID (configuration signature)
    E->>C: Download program, connection settings, expected UNID and SCID
    C->>D: Safety Forward_Open (UNID, SCID, timing parameters)
    D-->>C: Connection accepted
    loop Every RPI
        C->>D: Safety output data with time stamp and CRCs
        D-->>C: Safety input data and time coordination
    end
    Note over C,D: Timeout, CRC or UNID error leads to passivation
```

#### CIP Safety Notes

- **Multicast:** Safety connections can be configured as multicast for multiple consumers. On EtherNet/IP, multicast traffic should be controlled using IGMP snooping and querier configuration in managed switches.
- **Ownership and lock:** A safety device is owned by a single originator at a time. The device configuration can be locked, and an unconfigured or reset device accepts a new SNN.
- **Safety I/O tags:** Safety input modules typically expose point data and status tags such as connection fault status and run mode indicators. Names vary by module profile.
- **Drives:** CIP Safety is also used for safe drive functions (for example safe torque off or safe speed functions) on supporting servo and AC drives.

### FSoE (Fail Safe over EtherCAT)

#### Architecture

FSoE (IEC 61784-3-12, protocol specification ETG.5100) is a master/slave safety protocol carried in the **process data** of EtherCAT. The **FSoE Master** (typically a safety logic controller or safety PLC) establishes a **FSoE connection** with each **FSoE Slave** (safe I/O, drive). The EtherCAT master and slave controllers forward the safety frames as part of ordinary PDO data without interpreting them.

A single device can act as an FSoE slave towards one controller and as an FSoE master towards others, which supports cascaded safety logic (for example TwinSAFE logic terminals that exchange data with other logic and I/O).

#### FSoE Frame Structure

| Field | Size | Purpose |
| --- | --- | --- |
| Command | 1 byte | Identifies the frame type: Reset, Session, Connection, Parameter, FailSafeData or ProcessData |
| Safe data | 2-byte blocks (1 byte allowed for the smallest frame) | Safety payload |
| CRC | 2 bytes per data block | Protects the block. The calculation also covers connection and sequence information. |
| Connection ID | 2 bytes | Identifies the connection within the safety network |

A frame carrying larger data is built from repeated blocks of 2 bytes of data plus a 2-byte CRC, followed by the Connection ID. The sequence number is maintained by both partners and used in the CRC calculation, but it is not sent in the frame. Exact frame layouts depend on the data size and specification revision.

#### FSoE Connection Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Reset
    Reset --> Session : Master and slave ready
    Session --> Connection : Session established
    Connection --> Parameter : Address and Connection ID accepted
    Parameter --> Data : Safe parameters accepted
    Data --> Reset : Error, watchdog timeout or reset command
    Session --> Reset : Error
    Connection --> Reset : Error
    Parameter --> Reset : Error
```

During the **Parameter** state the master transmits the safe parameters (for example watchdog time and application parameters such as input discrepancy times). The slave verifies them and only then enters the **Data** state. In the **Data** state, the master sends process data frames and the slave answers with its own frames. Any error returns the connection to **Reset** and the slave outputs fail-safe values.

#### FSoE Configuration Notes

- Each FSoE slave has a unique **FSoE address**, usually set by DIP switches or a configuration tool. Each connection has a **Connection ID** assigned by the engineering tool.
- The **watchdog time** per connection must exceed the EtherCAT cycle time contribution, the logic cycle time and expected jitter, while respecting the fault reaction budget.
- Beckhoff TwinSAFE projects are verified using a **project CRC**. After download, the displayed CRC is compared against the validated project value, and activation requires appropriate user rights. Details vary by TwinCAT version.
- FSoE safe drive functions use a drive-side FSoE slave implementation with safe motion telegrams. Support depends on the drive vendor.

### Protocol Comparison

| Aspect | PROFIsafe | CIP Safety | FSoE |
| --- | --- | --- | --- |
| Specification body | PI | ODVA | ETG |
| IEC 61784-3 part | -3-3 (CPF 3) | -3-2 (CPF 2) | -3-12 (CPF 12) |
| Typical transport | PROFINET, PROFIBUS | EtherNet/IP, DeviceNet | EtherCAT |
| Maximum rating | SIL 3 / PL e | SIL 3 / PL e | SIL 3 / PL e |
| Communication model | F-Host and F-Device, ping-pong | Producer/consumer, originator and target | Master and slave, with cascading |
| Identity mechanism | F_Source_Add and F_Dest_Add | SNN plus node address (UNID) | FSoE address and Connection ID |
| Configuration verification | F_Par_CRC and iPar CRC | SCID | Safe parameter exchange and project CRC |
| Timing mechanism | F_WD_Time | RPI, timeout and network delay multipliers, CRTL | Per-connection watchdog |
| Typical engineering tools | TIA Portal and similar | Studio 5000 Logix Designer and similar | TwinCAT, Sysmac Studio and similar |
| Typical failure result | Passivation of the F-module | Connection fault and passivation | Connection returns to Reset and slave goes to fail-safe values |

The protocols are not interoperable with each other. A safety controller can only communicate with devices that implement the profile it supports. Some products add several protocol stacks, and gateway or multi-protocol devices exist. Their certification scope must be checked individually.

### Response Time and Fault Reaction Time

Two timing quantities must be distinguished:

- **Response time:** The time from a demand at the sensor (for example an e-stop actuation) to the safe state at the actuator when the network works correctly.
- **Fault reaction time:** The time to reach a safe state after a communication fault, which is dominated by the watchdog or timeout value.

A generic worst-case budget for a networked safety function is:

$$T_{resp} = T_{sensor} + T_{F\text{-}DI} + T_{net,in} + T_{F\text{-}CPU} + T_{net,out} + T_{F\text{-}DO} + T_{actuator}$$

The network terms $T_{net,in}$ and $T_{net,out}$ must reflect the real worst case, which includes the update interval, queuing in switches, bus cycle alignment and possible retransmission or jitter. $T_{F\text{-}CPU}$ typically includes more than one safety cycle because an input change may just miss the start of a cycle.

**Example**

| Contribution | Illustrative Value |
| --- | --- |
| Light curtain OSSD response | 15 ms |
| F-DI input filter and internal processing | 5 ms |
| Network, device to controller (2 × 4 ms update time) | 8 ms |
| Safety CPU (2 × 10 ms cycle) | 20 ms |
| Network, controller to device (2 × 4 ms update time) | 8 ms |
| F-DO internal processing | 5 ms |
| Contactor release | 30 ms |
| **Total $T_{resp}$** | **91 ms** |

All values are illustrative. Use datasheet and safety manual figures from the exact products, and confirm with measurement. The resulting time feeds the safety distance calculation for the protective device.

Selecting the watchdog or timeout setting:

- [Inference] A common rule of thumb is to set the watchdog to a multiple of the worst-case end-to-end telegram time, so that a single delayed telegram does not cause a nuisance trip, then verify with network measurements. Vendor tools provide minimum permissible values and should take priority over rule-of-thumb choices.
- A larger watchdog increases the worst-case time to react to a communication fault. Recalculate the fault reaction and the safety distance after every change.
- Network events that interrupt traffic (ring reconfiguration, switch restart, cable reseat) can exceed the watchdog and cause passivation. Recovery times of redundancy protocols such as MRP or DLR must be shorter than the safety watchdog if passivation during reconfiguration is to be avoided.

### Network Design Considerations

| Topic | Guidance |
| --- | --- |
| **Bandwidth and determinism** | Keep safety traffic within the real-time classes offered by the base network (PROFINET RT, EtherNet/IP with QoS, EtherCAT cyclic frames). Avoid overloaded segments. |
| **Switches** | Use managed industrial switches with storm control, appropriate QoS and VLAN configuration as recommended by the protocol organization. Store-and-forward latency adds to $T_{net}$. |
| **Multicast control** | For CIP Safety multicast connections, use IGMP snooping with a querier. Unfiltered multicast floods lower-speed links. |
| **Redundancy** | Ring protocols can be used, but their recovery time must be compatible with the watchdog. |
| **Topology changes** | Device replacement, address changes and IP changes affect safety identity and must be handled in change management. |
| **EMC and cabling** | CRC errors usually indicate poor cabling, shielding or connectors. Follow installation guidelines for the network and keep safety data cabling separate from power cabling. |
| **Segmentation** | Separate safety zones and cells with VLANs or routing where possible. Do not route safety connections through networks with uncontrolled traffic. |
| **Firmware and versions** | Keep protocol version and device firmware consistent with the validated configuration. A firmware update can change safety behavior and certification scope. |
| **Mixing standard and safety I/O** | Standard and safe modules can share a node, but safety modules have separate addresses and are handled by the safety layer only. |

### Commissioning Workflow

```mermaid
flowchart TD
    A["Define safety functions and response time requirements"] --> B["Select certified F-host and F-devices with matching protocol and version"]
    B --> C["Plan addressing: PROFIsafe addresses / SNN and node IDs / FSoE addresses and Connection IDs"]
    C --> D["Set device addresses and parameters"]
    D --> E["Configure connections and watchdog / timeout values"]
    E --> F["Compile safety program, record signature or CRC"]
    F --> G["Download and verify identity, parameters and signature"]
    G --> H{"All connections healthy?"}
    H -- "No" --> I["Check diagnostics: address, parameters, version, cabling"]
    I --> D
    H -- "Yes" --> J["Functional tests, network fault tests and response time measurement"]
    J --> K{"Acceptance criteria met?"}
    K -- "No" --> E
    K -- "Yes" --> L["Document final signature, parameters and test records"]
```

Step notes:

1. Verify that device certificates cover the protocol version, firmware revision and operating mode in use.
2. Assign unique safety addresses before the devices are connected to the live network, so that an unconfigured or mis-addressed device cannot join a running system.
3. Document the address plan together with the cause-and-effect matrix.
4. After download, check that the controller reports the expected signature and that every connection reports a healthy state without manual forcing.

### Configuration Reference Tables

#### Illustrative PROFIsafe Module Setup

| Item | Example Setting | Comment |
| --- | --- | --- |
| F_Source_Add | 1 | Unique per F-Host domain |
| F_Dest_Add | 120 | Must match the address set on the F-Device |
| F_WD_Time | Derived from response time analysis | Do not copy defaults without analysis |
| Passivation behavior | Channel-level or module-level | Per risk assessment and application |
| Reintegration | Acknowledgement required | Typical default where restart risk exists |

#### Illustrative CIP Safety Connection Setup

| Item | Example Setting | Comment |
| --- | --- | --- |
| SNN | Generated time-based value | Unique across all connected safety networks |
| Device IP address | 192.168.1.20 | Part of the UNID. Changes require re-verification |
| RPI | 10 ms | Based on required response time |
| Timeout Multiplier | Per tool defaults, tuned by analysis | Affects the CRTL |
| Configuration ownership | Locked to the safety controller | Prevents unauthorized changes |

#### Illustrative FSoE Connection Setup

| Item | Example Setting | Comment |
| --- | --- | --- |
| FSoE address | 1001 | Unique per slave |
| Connection ID | Assigned by the engineering tool | Unique per connection |
| Watchdog time | Per response time analysis | Must exceed expected cycle and jitter |
| Application parameters | Input discrepancy, filter, test pulse settings | Transferred in the Parameter state |
| Project CRC | Recorded at validation | Compare after every download |

### Standard-Side Diagnostics Example

The standard (non-safety) program may read status from the safety system for HMI and maintenance. It must never make safety decisions or force safe data. An operator acknowledgement may be routed to the safety program only as a request that the safety program validates through its own certified logic or a safety-qualified input.

**Example**

```pascal
(* ILLUSTRATIVE ONLY - non-safety diagnostics.
   Tag names are generic. Safety decisions remain in the safety program. *)
PROGRAM Diag_SafetyNetwork
VAR
    // One-way status from the safety program (non-safe use)
    Safe_ConnOK     : BOOL;   // safety connection healthy
    Safe_Passivated : BOOL;   // module or connection passivated
    Safe_AckRequest : BOOL;   // safety program requests acknowledgement

    // HMI interface
    HMI_AckPB       : BOOL;   // operator acknowledge button
    HMI_AckLamp     : BOOL;
    HMI_AlarmCode   : INT;

    // Request to the safety program (a request only; the safety program decides)
    Req_Ack         : BOOL;

    AckEdge         : R_TRIG;
    PassivTimer     : TON;
    PassivAlarm     : BOOL;
END_VAR

HMI_AckLamp := Safe_AckRequest;

AckEdge(CLK := HMI_AckPB AND Safe_AckRequest);
Req_Ack := AckEdge.Q;               // one-scan pulse

PassivTimer(IN := Safe_Passivated, PT := T#2s);
PassivAlarm := PassivTimer.Q;

IF NOT Safe_ConnOK THEN
    HMI_AlarmCode := 100;           // safety connection lost
ELSIF PassivAlarm THEN
    HMI_AlarmCode := 110;           // passivated, waiting for cause removal
ELSE
    HMI_AlarmCode := 0;
END_IF;
END_PROGRAM
```

**Output**

| Condition | Result |
| --- | --- |
| Connection healthy, no passivation | Alarm code 0, no acknowledgement lamp |
| Cable unplugged | Safety layer passivates the module, `Safe_ConnOK` is FALSE, alarm 100 |
| Cable restored, acknowledgement required | `Safe_AckRequest` becomes TRUE and the lamp lights |
| Operator presses acknowledge | `Req_Ack` pulses once, the safety program evaluates it and may reintegrate the module |

Behavior depends on the platform. In some platforms the acknowledgement must come through a safety-qualified path, and in others a standard HMI request is allowed under defined conditions. Follow the safety manual and the risk assessment.

### Passivation and Reintegration in Networked Systems

- **Passivation scope:** A communication error normally passivates the entire module or connection, while a local channel fault (for example a discrepancy fault) may passivate only the affected channel, depending on configuration.
- **Input handling:** The safety program receives FALSE (or another defined fail-safe value) for passivated inputs. Safe logic must be written so that FALSE leads to the safe state.
- **Output handling:** A passivated output module de-energizes its outputs, independent of the controller state, once its watchdog expires or it receives a fail-safe command.
- **Reintegration requirement:** Require an acknowledgement when automatic restart after a communication fault could create a hazard. The risk assessment decides.
- **Restart behavior:** Reintegration is not a machine restart. Hazardous motion still requires a separate, deliberate start command.

### Diagnostics and Troubleshooting

| Symptom | Probable Causes | Typical Remedy |
| --- | --- | --- |
| F-module stays passivated after power-up | Wrong F_Dest_Add, parameter CRC mismatch, protocol version mismatch | Compare addresses and parameters, correct and acknowledge |
| CIP Safety connection will not open | SNN mismatch, device not reset to out-of-box state, SCID mismatch, wrong IP address | Reset the device, assign the SNN, re-download configuration and verify the SCID |
| FSoE connection stays in Reset or Session | Duplicate or wrong FSoE address, wrong Connection ID, safe parameter mismatch | Check the address plan and parameter set, re-download the project |
| CRC error counters increase | EMC problems, damaged cable or connector, poor shield termination | Inspect cabling, replace faulty parts, improve shielding and routing |
| Intermittent watchdog timeouts | Network overload, switch queuing, jitter, ring reconfiguration, watchdog too short | Analyze traffic, review QoS and multicast control, recalculate the watchdog |
| Passivation after switch or ring event | Redundancy recovery time longer than the watchdog | Align the recovery time and the watchdog or change the topology |
| Signature or CRC mismatch after replacing a device | Wrong address, parameters or firmware on the replacement | Reconfigure and verify, then re-validate affected safety functions |
| Reintegration does not occur | Acknowledgement missing, stop demand still active, device fault | Check acknowledgement logic, input states and device diagnostics |
| Sporadic faults after a network change | Changed IP address, VLAN or multicast configuration | Review change records, restore the validated settings |

Diagnostic codes and tag names are vendor specific. Use the platform's diagnostic documentation.

### Validation and Testing

| Test | Purpose |
| --- | --- |
| Cable pull on each safety link | Confirms passivation, fail-safe outputs and reintegration behavior |
| Device power loss | Confirms outputs de-energize and the controller reacts |
| Controller stop or fault | Confirms devices reach the safe state through their watchdog |
| Address and identity checks | Confirms every safety address, SNN or Connection ID matches the plan and is unique |
| Parameter verification | Confirms the downloaded parameters and signatures match the validated record |
| Response time measurement | Compares measured worst-case timing with the calculated value used for the safety distance |
| Network load and disturbance test | Confirms no nuisance passivation under realistic load and topology changes |
| Device replacement test | Confirms the replacement procedure restores the validated configuration |
| Acknowledgement behavior | Confirms reintegration cannot occur without the required acknowledgement |

Document the tests, results, protocol versions, firmware revisions and signatures. Re-validate affected functions after any change to the network, devices or safety program.

### Cybersecurity Considerations

- Safety protocols detect accidental communication errors, and they are **not** designed to withstand a deliberate attacker. Do not treat the safety layer as a security measure.
- Protect engineering access to safety controllers and devices with passwords, role-based access and physical or mode-switch locks, consistent with IEC 62443.
- Use network segmentation, firewalls and controlled remote access to reduce the exposure of safety traffic.
- Monitor for unauthorized configuration changes by comparing the running signature or CRC with the validated value.

### Common Mistakes and Best Practices

**Common mistakes**

- Using the default watchdog or timeout values without analyzing the real network
- Duplicating safety addresses, SNNs or Connection IDs between machines
- Forgetting that changing an IP address, device or firmware version affects safety identity and validation
- Allowing automatic reintegration where the risk assessment requires acknowledgement
- Routing standard signals into safety logic as if they were safe data
- Ignoring redundancy recovery times and multicast control
- Replacing safety devices without verifying address, parameters and signature
- Not recalculating response time and safety distance after network changes

**Best practices**

- Keep a maintained address plan and cause-and-effect matrix
- Use certified devices with documented protocol versions, and record firmware revisions
- Measure network timing in the real installation, and keep margin between worst-case timing and the watchdog
- Use managed switches with proper multicast and QoS configuration
- Separate safety network zones and protect engineering access
- Include network fault tests in every validation
- Define a controlled procedure for device replacement and re-validation

**Key Points**

- Safety networks implement safety communication as a certified layer over a standard network (black channel), covering corruption, loss, delay, repetition, insertion, masquerade and addressing errors.
- PROFIsafe, CIP Safety and FSoE reach SIL 3 / PL e using different but comparable mechanisms: CRC, sequence or time monitoring, unique identity, parameter protection and watchdogs.
- Correct configuration of identities and timing parameters is as important as the protocol choice. Mismatches usually lead to passivation instead of operation.
- Response time and fault reaction time must be calculated from real network and device values and verified by measurement.
- Passivation, fail-safe values and acknowledged reintegration define the system's reaction to network faults.
- Every change to addresses, parameters, firmware or topology must go through change management and re-validation.

**Conclusion**

Safety networks let machine builders distribute safety functions across standard industrial networks without compromising integrity. PROFIsafe, CIP Safety and FSoE all use the black channel principle with an end-to-end safety layer, but they differ in identity handling, timing parameters, tooling and configuration verification. A robust implementation combines certified devices, unique and documented addressing, realistic timing analysis, controlled reintegration and thorough validation, including network fault tests. Together these make the safety function reliable and keep the validated configuration unchanged over the machine's lifetime.

**Related Topics**

- Safety PLC programming and certified function blocks
- Performance Level and SIL verification with SISTEMA
- Safe drive functions (STO, SS1, SLS, SDI) over PROFIsafe, CIP Safety and FSoE
- PROFINET, EtherNet/IP and EtherCAT network design and diagnostics
- Network redundancy (MRP, DLR, RSTP, EtherCAT cable redundancy) and recovery time
- Other safety protocols: openSAFETY, CC-Link IE Safety, SafetyNET p, OPC UA Safety, IO-Link Safety, ASi Safety
- Safety response time and safety distance calculation (ISO 13855)
- Safety device replacement and change management procedures
- Industrial cybersecurity for safety systems (IEC 62443)
- Safety validation test planning and documentation templates