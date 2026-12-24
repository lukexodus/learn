## DeviceNet and ControlNet


### Overview

**DeviceNet** and **ControlNet** are two industrial networks managed by ODVA that implement the **Common Industrial Protocol (CIP)**. CIP is an object-oriented application-layer protocol that models devices as classes, instances, attributes, and services, independent of the underlying medium. Because both networks share CIP, devices on either can be described with the same object model (Identity, Assembly, Connection Manager, and so on) and can be bridged to EtherNet/IP by a CIP router.

| Network | Primary Role | Medium | Data Link Basis | Standard |
| --- | --- | --- | --- | --- |
| **DeviceNet** | Device-level network for sensors, actuators, drives, and simple I/O | Four-wire cable (two signal, two power) | CAN (ISO 11898) | IEC 61158 / IEC 61784-1 (CPF 2/1 is ControlNet; DeviceNet is CPF 2/3) |
| **ControlNet** | Control-level network for deterministic controller-to-controller and controller-to-I/O communication | Coaxial (RG-6) or fiber | CTDMA (Concurrent Time Domain Multiple Access) | IEC 61158 / IEC 61784-1 (CPF 2/1) |

**Key Points**

- DeviceNet is a CAN-based, bus-powered network optimized for low-cost device connectivity at 125, 250, or 500 kbit/s.
- ControlNet is a 5 Mbit/s time-scheduled network offering determinism and repeatability.
- Both use the **producer/consumer** model with **EDS (Electronic Data Sheet)** files for device description.
- Both are mature technologies; new designs commonly use EtherNet/IP, but large installed bases of DeviceNet and ControlNet remain in service.

### Position Within the CIP Family

```mermaid
flowchart TD
    A[CIP: Objects, Services, Device Profiles] --> B[DeviceNet - CAN]
    A --> C[ControlNet - CTDMA]
    A --> D[EtherNet/IP - TCP/UDP/IP]
    A --> E[CompoNet - Time Slot]
    B --> F[Physical: 4-wire trunk, 24 V DC power]
    C --> G[Physical: Coax RG-6 / Fiber]
    D --> H[Physical: Ethernet]
```

### DeviceNet

#### Characteristics

| Parameter | Value |
| --- | --- |
| Data rates | 125, 250, 500 kbit/s |
| Max nodes | 64 (MAC IDs 0–63) |
| Max payload per CAN frame | 8 bytes (fragmentation used for larger messages) |
| Topology | Trunk-line/drop-line (linear bus with short branches) |
| Power | Network supplies 24 V DC to devices via the cable |
| Medium | Thick, thin, or flat cable (four conductors: V+, V-, CAN_H, CAN_L, plus shield/drain) |
| Access method | CAN CSMA/NBA (bitwise arbitration, non-destructive) |

CAN arbitration gives lower CAN identifiers priority. DeviceNet builds its CAN identifier from a connection ID and MAC ID, so message priority is determined by message group.

#### Cable Length vs. Data Rate

| Data Rate | Thick Cable Trunk | Thin Cable Trunk | Flat Cable Trunk |
| --- | --- | --- | --- |
| 125 kbit/s | 500 m | 100 m | 420 m |
| 250 kbit/s | 250 m | 100 m | 200 m |
| 500 kbit/s | 100 m | 100 m | 75 m |

Drop-line limits also apply (typically up to 6 m per drop, with a cumulative drop-length budget that depends on the data rate). Values are commonly cited; verify against the ODVA DeviceNet cable planning guidelines for a specific installation.

#### Wiring and Termination

| Wire Color | Signal |
| --- | --- |
| Red | V+ (24 V DC) |
| Black | V- (0 V) |
| White | CAN_H |
| Blue | CAN_L |
| Bare | Shield / drain |

- Terminate both ends of the trunk with **121 Ω, 1%, 1/4 W** resistors between CAN_H and CAN_L.
- Do not terminate at drop-line ends or in the middle of the trunk.
- Ground the shield at a single point (usually near the power supply) to avoid ground loops.
- Keep power supply capacity, voltage drop, and current limits (commonly about 8 A on thick cable) within the design budget.

**Example: Simplified power budget check**

$$V_{drop} = I_{segment} \times R_{cable} \times L$$

where $I_{segment}$ is the current drawn downstream, $R_{cable}$ is the cable resistance per unit length (per conductor pair), and $L$ is the run length. Each device must still see at least its minimum supply voltage (commonly 11 V DC minimum for DeviceNet nodes). Use the vendor's power-planning tables for accuracy.

#### Addressing

Each node has a **MAC ID** from 0 to 63, set by rotary switches, DIP switches, or software. MAC ID 63 is often the default from the factory for unconfigured devices, so it should be changed before commissioning. Duplicate MAC IDs are detected during the **Duplicate MAC ID check** at power-up, and the offending device goes offline.

#### Messaging Groups and Connection Types

DeviceNet maps CIP messaging onto CAN identifiers in four **message groups**.

| Group | Use | Priority |
| --- | --- | --- |
| **Group 1** | I/O messages (cyclic, change-of-state, strobe, poll) | Highest |
| **Group 2** | Explicit messages, master/slave connection setup, I/O poll/strobe commands | Medium |
| **Group 3** | Additional explicit messaging and unconnected message manager | Lower |
| **Group 4** | Offline/network management (duplicate MAC check) | Lowest |

**I/O connection types:**

| Type | Behavior |
| --- | --- |
| **Poll** | The scanner sends output data individually to each slave, which responds with input data |
| **Strobe** | The scanner broadcasts a single strobe request; up to 64 slaves respond with a small (≤8 byte) status |
| **Change of State (COS)** | Data is sent only when it changes, plus a heartbeat |
| **Cyclic** | Data is sent at a configured interval |
| **Explicit messaging** | Request/response for configuration and diagnostics |

**Predefined Master/Slave Connection Set:** A scanner allocates connections to slaves by sending an *Allocate_Master/Slave_Connection_Set* request to the DeviceNet Object, which reduces setup overhead compared with the full Forward_Open process. Devices may also support the **UCMM** (Unconnected Message Manager) for dynamic connection setup.

#### Fragmentation

CAN frames carry at most 8 data bytes. For larger CIP messages, DeviceNet uses a fragmentation protocol: the first byte of each frame in a fragmented message carries a fragment type and count, leaving up to 7 bytes of payload per fragment.

#### DeviceNet Scanner Operation

```mermaid
sequenceDiagram
    participant S as Scanner (Master)
    participant A as Slave A (MAC 5)
    participant B as Slave B (MAC 6)
    S->>A: Allocate Master/Slave Connection Set (Group 2 Explicit)
    A-->>S: Allocation OK
    S->>B: Allocate Master/Slave Connection Set
    B-->>S: Allocation OK
    loop Each scan
        S->>A: Poll command (output data)
        A-->>S: Poll response (input data)
        S->>B: Poll command
        B-->>S: Poll response
    end
```

#### Approximate Scan Time

A rough estimate for poll connections:

$$T_{scan} \approx \sum_{i=1}^{n} \left( T_{cmd,i} + T_{resp,i} \right) + T_{overhead}$$

where each transmission time depends on frame length and bit rate. For 500 kbit/s, an 8-byte CAN frame takes roughly 0.1–0.2 ms including bit stuffing and interframe spacing. Actual performance depends on the scanner, number of nodes, and traffic mix.

#### Network Status LEDs

| Indicator | State | Meaning |
| --- | --- | --- |
| **Module Status (MS)** | Green | Device operational |
|  | Flashing green | Device needs commissioning or standby |
|  | Red / flashing red | Unrecoverable / recoverable fault |
| **Network Status (NS)** | Off | Not online / no power |
|  | Flashing green | Online, no connections established |
|  | Solid green | Online with connections |
|  | Flashing red | Connection timeout |
|  | Solid red | Critical link failure (duplicate MAC ID, bus off) |

#### Typical DeviceNet Fault Causes

| Symptom | Likely Cause |
| --- | --- |
| Node not visible | Wrong baud rate, incorrect MAC ID, missing power (V+), reversed CAN_H/CAN_L |
| Bus-off / intermittent errors | Missing or extra terminators, cable too long for the baud rate, electrical noise |
| Duplicate MAC ID fault | Two devices share the same address |
| Devices reset under load | Insufficient 24 V supply or excessive voltage drop |

### ControlNet

#### Characteristics

| Parameter | Value |
| --- | --- |
| Data rate | 5 Mbit/s |
| Max nodes | 99 (node addresses 1–99; address 0 is reserved for configuration tools) |
| Medium | RG-6 quad-shield coaxial cable (BNC connectors), fiber optic (via repeaters) |
| Topology | Trunk-line/tap (bus), star, tree via repeaters; redundant media supported |
| Access method | CTDMA (scheduled and unscheduled time slots) |
| Segment length | Up to 1000 m with two taps; reduced with more taps (about 250 m at 48 taps); extended with repeaters |

Segment length figures are typical; the exact limit depends on the number of taps and repeater usage.

#### Network Update Time (NUT)

ControlNet divides time into repeating intervals called the **Network Update Time (NUT)**, configurable from about 2 ms to 100 ms. Each NUT has three parts.

| Portion | Purpose |
| --- | --- |
| **Scheduled** | Time-guaranteed slots for critical I/O and controller-to-controller data; each scheduled node is given a slot |
| **Unscheduled** | Shared time for explicit messaging, configuration, and non-time-critical transfers, accessed in a round-robin manner |
| **Guardband** | Reserved time for network maintenance, moderator frame transmission, and sync |

```mermaid
flowchart LR
    A[NUT Start - Moderator Frame] --> B[Scheduled Portion: Node slots with guaranteed data]
    B --> C[Unscheduled Portion: Round-robin explicit messages]
    C --> D[Guardband: Maintenance and sync]
    D --> A
```

The **moderator** is the lowest-addressed active node and sends the **moderator frame** that synchronizes timing at the start of each NUT; if it fails, another node takes over automatically.

The scheduled data guarantee is expressed as:

$$T_{sched} \leq NUT - T_{unsched,min} - T_{guardband}$$

meaning the total transmission time of all scheduled slots must fit within the interval left after unscheduled and guardband allocations. Configuration tools calculate the schedule and warn if the NUT is too short.

#### Determinism and Repeatability

- **Deterministic:** Scheduled data is transmitted at a guaranteed time within each NUT.
- **Repeatable:** Transmission time does not vary with the addition or removal of nodes in the unscheduled portion, nor with other traffic.

#### Physical Installation

- **Taps:** Each node connects through a tap (with a 1 m drop cable) to the trunk; unused tap locations must be terminated and should not be left open.
- **Terminators:** 75 Ω terminators at the ends of each segment.
- **Redundant media:** Two independent coax cables (channels A and B) can be used, and nodes transmit on both while receiving on the better channel.
- **Repeaters:** Extend length or convert to fiber for longer distance, noise immunity, and electrical isolation between areas. Repeaters are used within topology limits set by the specification (commonly cited as a maximum of five repeaters in series, verify per vendor).
- **Grounding:** Ground the shield at one point per segment as specified.

#### Connections and Data Types

| Type | Description |
| --- | --- |
| **Scheduled I/O** | Cyclic, guaranteed-time data via connections configured in the scheduling tool (e.g., RSNetWorx for ControlNet in Rockwell environments) |
| **Unscheduled I/O** | Data in the unscheduled portion when timing is less critical |
| **Explicit (unscheduled) messaging** | Configuration and diagnostics, including controller-to-controller MSG transfers |
| **Peer-to-peer (produced/consumed)** | Controllers share tags with multiple consumers via multicast |

The **Requested Packet Interval (RPI)** for a scheduled connection is a multiple of the NUT (in powers of two in typical implementations), so the controller updates data in step with the schedule.

#### Scheduling Workflow

1. **Configure the hardware** in the controller project (ControlNet modules, adapters, I/O).
2. **Set the NUT** and node addresses.
3. **Run the scheduling tool** to compute the schedule and download it (the **keeper** function stores the network parameters).
4. **Verify** that all scheduled connections are running and that the guardband is adequate.

#### Keeper

The **keeper** is a node (typically a ControlNet-capable controller or communication module) that stores and distributes the network schedule and attributes such as NUT and maximum scheduled address. Some systems require a keeper to be present and valid for scheduled connections to operate. Redundant keepers can be configured for availability.

#### Status Indicators

| Indicator | State | Meaning |
| --- | --- | --- |
| **Channel A/B LEDs** | Off | Channel disabled |
|  | Steady green | Normal operation |
|  | Alternating red/green | Self-test |
|  | Flashing green/off | Temporary error or node not configured to go online |
|  | Flashing red/off | Media fault or no other nodes present |
| **Module Status LED** | Green / red patterns | Similar semantics to CIP module status |

Indicator patterns vary by product; consult the module's manual.

### Comparison: DeviceNet vs. ControlNet vs. EtherNet/IP

| Feature | DeviceNet | ControlNet | EtherNet/IP |
| --- | --- | --- | --- |
| Primary level | Device | Control / cell | Control / plant / enterprise |
| Data link | CAN | CTDMA | Ethernet |
| Speed | 125–500 kbit/s | 5 Mbit/s | 10 Mbit/s – 10 Gbit/s |
| Nodes | 64 | 99 | Effectively limited by IP addressing and switching |
| Payload per frame | 8 bytes (fragmentation for larger) | Up to 510 bytes (typical figure) | Up to 1500-byte Ethernet payload |
| Determinism | Priority-based (CAN arbitration) | Time-scheduled (CTDMA) | Switched with QoS; deterministic behavior depends on design |
| Bus power | Yes (24 V DC) | No | No (PoE possible in some devices) |
| Redundancy | Limited | Redundant media | DLR, PRP, RSTP |
| Typical use today | Legacy / low-cost sensors | Legacy process and discrete control | Current standard for new installations |

### Integration Example

**Example: Bridging DeviceNet devices to a PLC via a gateway**

A common architecture connects a DeviceNet scanner module (or an EtherNet/IP-to-DeviceNet linking device) to a PLC.

```mermaid
flowchart LR
    PLC[PLC on EtherNet/IP] --> GW[EtherNet/IP to DeviceNet Gateway / Scanner]
    GW -- DeviceNet 250 kbit/s --> D1[Sensor Block MAC 4]
    GW -- DeviceNet --> D2[VFD MAC 10]
    GW -- DeviceNet --> D3[Valve Manifold MAC 12]
    ENG[Engineering Workstation] --> PLC
```

**Commissioning workflow:**

1. **Set the baud rate** on all nodes (all devices must match).
2. **Assign unique MAC IDs** (e.g., scanner at 0, devices at 4, 10, 12).
3. **Install EDS files** for each device in the configuration tool.
4. **Build the scan list** in the scanner configuration: add each device, choose the connection type (poll, strobe, or COS), and set the I/O sizes.
5. **Map scanner memory to controller tags**, noting the byte offsets for each node.
6. **Download the configuration** and verify that scanner status shows each node as active.

**Example: Structured Text reading mapped scanner data**

```iecst
VAR
    Scanner_In   : ARRAY[0..15] OF BYTE;   (* Input image from scanner *)
    Scanner_Out  : ARRAY[0..15] OF BYTE;   (* Output image to scanner *)
    Node4_OK     : BOOL;                   (* Scanner-reported node status *)
    ProxSensor   : BOOL;
    ValveCmd     : BOOL;
END_VAR

(* Node 4 inputs mapped at byte 0, Node 12 outputs mapped at byte 4 (example mapping) *)
ProxSensor := Scanner_In[0].0;

IF Node4_OK AND ProxSensor THEN
    Scanner_Out[4].0 := TRUE;
    ValveCmd := TRUE;
ELSE
    Scanner_Out[4].0 := FALSE;
    ValveCmd := FALSE;
END_IF;
```

The byte offsets, status array format, and bit-access syntax depend on the scanner and PLC platform.

### Explicit Messaging on CIP Networks

Because both networks use CIP, the same explicit service structure applies.

**Example: Get_Attribute_Single for the Identity Object Vendor ID**

```text
Service:        0x0E (Get_Attribute_Single)
Path:           20 01 24 01 30 01   (Class 0x01, Instance 1, Attribute 1)
Request bytes:  0E 03 20 01 24 01 30 01
Reply service:  0x8E (0x0E OR 0x80) followed by status byte and data
```

On DeviceNet, this request travels in explicit message frames (Group 2 or Group 3 CAN identifiers), with fragmentation if it exceeds 8 bytes. On ControlNet, it travels in the unscheduled portion of the NUT.

### Design Best Practices

**DeviceNet**

- Keep the baud rate as low as the required scan time allows, since lower rates allow longer trunks.
- Follow trunk/drop limits; avoid excessive cumulative drop length.
- Use a well-sized, properly fused 24 V supply; place it near the load center for large networks.
- Terminate correctly (two 121 Ω resistors only).
- Change default MAC IDs and record the address map.
- Separate cabling from power conductors and drives to reduce noise.

**ControlNet**

- Choose the NUT to balance scheduled data needs against unscheduled messaging capacity.
- Terminate all unused taps and segment ends.
- Use repeaters and fiber for long distances or noisy environments.
- Use redundant media where availability demands it.
- Keep the schedule valid; rerun the scheduling tool after any change to scheduled connections.

### Troubleshooting Summary

| Symptom | Network | Actions |
| --- | --- | --- |
| Nodes drop off randomly | DeviceNet | Measure bus voltage (24 V, minimum ~11 V at the farthest node), check terminators (≈60 Ω between CAN_H and CAN_L with power off), inspect for shield/ground issues |
| Scanner shows node inactive | DeviceNet | Verify MAC ID, baud rate, EDS/scan-list I/O sizes, and electronic keying |
| Connection timeouts | ControlNet | Check the NUT/schedule, cable quality, taps, and terminators; review the keeper status |
| Channel LED flashing red | ControlNet | Inspect coax integrity, connectors, missing terminators, or tap faults |
| Electronic keying mismatch | Both | Compare Vendor ID, Product Type, Product Code, and Revision to the configured device |

Behavior varies by vendor, firmware, and installation. Consult ODVA specifications and the equipment manufacturer's documentation for authoritative limits.

### Migration Considerations

- **Gateways/linking devices:** Retain existing DeviceNet or ControlNet field devices while moving the controller network to EtherNet/IP.
- **EDS reuse:** Device EDS files generally carry over, so much of the configuration data can be reused.
- **Phased approach:** Replace scanner modules and controller links first, then field devices as they reach end of life.
- **Diagnostics differences:** Network diagnostics, alarms, and tools change when moving to Ethernet-based systems; retrain maintenance staff accordingly.
- **Availability of spare parts:** [Inference] Support and spare-part availability for legacy networks may decline over time, so lifecycle planning is advisable; check vendor lifecycle announcements.

### Conclusion

DeviceNet and ControlNet apply the CIP object model to two different requirements: DeviceNet offers a low-cost, bus-powered, CAN-based network for device connectivity, while ControlNet provides a deterministic, time-scheduled 5 Mbit/s network for control-level data exchange. Understanding MAC IDs, connection types, cable and power design for DeviceNet, and NUT scheduling, keeper roles, and tap-based installation for ControlNet allows reliable maintenance and migration of these widely installed systems.

**Related Topics**

- CAN bus fundamentals and CAN arbitration
- EtherNet/IP and CIP object model
- EDS files and electronic keying
- CIP Safety over DeviceNet
- CompoNet
- ControlNet scheduling tools and keeper configuration
- Gateways and protocol converters between fieldbuses and Ethernet
- Migration strategies from legacy fieldbuses to EtherNet/IP and PROFINET
- Industrial network troubleshooting with analyzers