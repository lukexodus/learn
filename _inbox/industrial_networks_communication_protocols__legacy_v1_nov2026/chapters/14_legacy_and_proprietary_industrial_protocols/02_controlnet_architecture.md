## ControlNet Architecture


### Overview and Historical Context

ControlNet is an open, deterministic, repeatable control-level network developed by Allen-Bradley (Rockwell Automation) and introduced in the mid-1990s. It is managed as an open standard by ControlNet International (now part of ODVA) and is one of the three networks that implement the Common Industrial Protocol (CIP). The other two are DeviceNet and EtherNet/IP.

ControlNet was designed to fill a gap between the device-level bus (DeviceNet) and the information-level network (Ethernet). Its design goals were:

- **Determinism:** the time at which data is delivered is guaranteed and bounded, not statistical.
- **Repeatability:** the delivery time stays constant regardless of node additions, removals, or other traffic.
- **Dual function:** a single medium carries both time-critical I/O and interlocking data, and non-time-critical messaging and programming traffic, without one disturbing the other.
- **Producer/consumer model:** data is produced once and consumed by many nodes at the same time, instead of being polled point to point.
- **Redundancy:** an optional second channel provides media redundancy at the physical layer.

It is widely deployed as a legacy and installed-base network in process, packaging, and discrete plants, often as a backbone between ControlLogix, PLC-5C, FlexLogix, and drives, and as a remote I/O link. New Rockwell designs generally use EtherNet/IP, and ControlNet product availability varies by catalog number, so check vendor lifecycle notices before specifying spares.

**Key Points**

- ControlNet is a CIP network that uses a time-slotted, scheduled access method called Concurrent Time Domain Multiple Access (CTDMA).
- Network time is divided into repeating intervals called Network Update Times (NUT), each with scheduled, unscheduled, and guardband portions.
- Data on the wire is exchanged using the producer/consumer model, with multicast delivery.
- The data rate is fixed at 5 Mbit/s, using Manchester encoding on coax (RG-6 quad shield) or fiber.
- Up to 99 node addresses (1–99) are supported on a network, with address 0 reserved for the network-configuration tool (programming terminal).
- Network scheduling is configured and stored by a keeper device, and the schedule is configured with RSNetWorx for ControlNet.

### Layered Architecture

ControlNet follows a simplified OSI mapping through CIP and its own data link and physical layers.

```mermaid
flowchart TD
    A["Application layer: CIP objects, device profiles, Electronic Data Sheets"]
    B["CIP services and messaging: explicit messaging and implicit I/O, connection management"]
    C["ControlNet transport: connection IDs, producer/consumer, packet handling"]
    D["ControlNet data link: CTDMA, MAC frames, 16-bit CRC, NUT scheduling"]
    E["Physical signaling: Manchester encoding, 5 Mbit/s"]
    F["Media: RG-6 coax with taps, fiber, repeaters"]
    A --> B --> C --> D --> E --> F
```

| Layer | Function in ControlNet |
| --- | --- |
| Application | CIP object model: Identity, Message Router, Connection Manager, ControlNet object, Keeper object, Scheduling object, Assembly objects, and device-specific objects |
| Transport | Connection-based communications using Connection IDs (CIDs). Producing and consuming applications are bound to connections |
| Data link | CTDMA medium access, frame format, error detection (CRC-16), lpacket (LPacket) structure, and MAC ID addressing |
| Physical | Manchester encoding, 5 Mbit/s, coax and fiber media, taps and terminators |

### Physical Layer

#### Signaling and Data Rate

- **Data rate:** fixed at 5 Mbit/s, so a bit lasts $1/5{,}000{,}000 = 200\ \text{ns}$.
- **Encoding:** Manchester, which embeds the clock in the data and ensures a transition in every bit cell.
- **Medium:** RG-6 quad-shield 75-ohm coaxial cable is the standard trunk, using BNC connectors and dedicated taps. Fiber (multimode and single-mode) is used for long distance, electrical isolation, and noise immunity.

#### Coax Topology: Trunk and Taps

A ControlNet segment is a trunk cable with passive or active taps at each node. Each node connects through a short tap drop (typically 1 m).

| Property | Typical value |
| --- | --- |
| Max segment length (coax) | 1000 m with 2 taps, decreasing toward 250 m with 48 taps |
| Max nodes per segment | 48 (taps) |
| Max nodes per network | 99 (addresses 1–99, plus address 0 for a programming terminal) |
| Terminators | 75-ohm terminators at both ends of each segment |
| Drop cable length | About 1 m, supplied with the tap |
| Cable type | RG-6 quad shield |

The relationship between segment length and tap count can be approximated by the rule of thumb:

$$L_{max} \approx 1000\ \text{m} - 16.3\ \text{m} \times (N_{taps} - 2)$$

[Inference: this linear approximation reproduces the vendor figure of about 250 m at 48 taps. Use the vendor's installation manual tables for design.]

#### Repeaters and Extending the Network

Repeaters regenerate the signal and let the network exceed the single-segment limits. Repeaters do not have a MAC ID and are transparent to the protocol, but they add propagation delay.

| Item | Rule (typical) |
| --- | --- |
| Repeater types | Coax-to-coax, coax-to-fiber (short, medium, long distance), fiber-to-fiber |
| Max repeaters in series | 5 repeaters in series (6 segments between any two nodes) |
| Max total network length | About 6 km on coax with repeaters, and much longer with fiber [Unverified: depends on repeater type and delay budget] |
| Topologies | Bus (trunk-drop), star (with repeater hubs), tree, and combinations |
| Loops | Not allowed (no ring topology on a single channel) |

Network propagation delay across repeaters and cable must be entered in the network scheduling software (the "Maximum Scheduled Node" and "Media Configuration" settings) because it influences the NUT.

#### Media Redundancy

ControlNet supports two independent channels (Channel A and Channel B). Each node can have two connectors. In redundant media operation:

- Every packet is transmitted on both channels at the same time.
- The receiving node picks the better channel based on signal quality and error status.
- A cable break, a missing terminator, or a damaged tap on one channel does not interrupt communications. It is reported as a diagnostic.
- Redundancy covers the media only. Redundant controllers and redundant power are separate design decisions.

```mermaid
flowchart LR
    N1["Node 1 (Ch A + Ch B)"] --- TA1["Tap A1"]
    N1 --- TB1["Tap B1"]
    N2["Node 2 (Ch A + Ch B)"] --- TA2["Tap A2"]
    N2 --- TB2["Tap B2"]
    TA1 --- TA2
    TB1 --- TB2
    TA2 --- TAT["Terminator A"]
    TB2 --- TBT["Terminator B"]
```

### Data Link Layer: CTDMA

#### Why CTDMA

Classic Token Passing and polling cause variable delays and wasted overhead. ControlNet's Concurrent Time Domain Multiple Access divides time into fixed repeating slots. Each node knows when it may transmit, based on a shared network clock, and transmits only in its own slot. Because the slot assignments are deterministic, every scheduled transmission is delivered on time, independent of how many other nodes are on the network.

#### Network Update Time (NUT)

The Network Update Time is the repeating interval in which every scheduled connection gets at least one opportunity to send. It is configurable from 2 ms to 100 ms, and is typically set in the 5 to 10 ms range for I/O-heavy networks.

Each NUT is divided into three consecutive parts:

```mermaid
flowchart LR
    S["Scheduled: guaranteed I/O and interlocking, with moderator frame at the start"] --> U["Unscheduled: messaging, programming, peer data, uses a rotating token"]
    U --> G["Guardband: network maintenance, moderator frame, and time sync"]
    G --> S
```

| Portion | Content | Access method |
| --- | --- | --- |
| Scheduled | Time-critical I/O and interlock data, delivered in repeatable fixed time slots | Time-slotted, each connection owns its slot |
| Unscheduled | Explicit messaging, program upload/download, HMI/SCADA data, diagnostics | Round-robin with a rotating node address (token-like, with the "lowest unscheduled node" moving each NUT) |
| Guardband | Network maintenance: the moderator transmits a moderator frame that resyncs all node clocks and carries scheduling data | One node (the moderator) transmits |

**Key behavior:** scheduled traffic always has priority and always completes first. Unscheduled traffic uses only time that remains. When the unscheduled portion is overloaded, some unscheduled nodes may wait for a later NUT but scheduled traffic is unaffected.

#### The Moderator Node

The node with the lowest MAC ID on the network acts as the moderator, sending the moderator frame at the end of the guardband. The frame serves two purposes:

- It synchronizes the clocks in all nodes to a common time base.
- It carries the current NUT and the Scheduled Maximum Node, Unscheduled Maximum Node, and slot-time parameters.

If the moderator fails, the node with the next lowest MAC ID takes over, so the function is automatically redundant.

#### Scheduled Portion

Within the scheduled portion, each node that has a scheduled connection transmits in order of its MAC ID. The scheduling tool assigns the time slots from the connection requests. The key design parameters are:

| Parameter | Meaning |
| --- | --- |
| NUT | Repeating interval of the whole cycle |
| Requested Packet Interval (RPI) | How often an I/O connection wants new data. RPI is rounded to an integer multiple of the NUT (a power-of-2 multiple, such as 1, 2, 4, 8, … × NUT) |
| SMAX | Scheduled Maximum Node address: the highest MAC ID given a slot in the scheduled portion |
| UMAX | Unscheduled Maximum Node address: the highest MAC ID given a slot in the unscheduled portion |
| Slot time | Time allotted for a node's transmission (depends on media and repeater delay) |

[Inference: the exact slot-time parameters depend on the configuration and the selected media length. They are calculated by the scheduling software.]

#### Unscheduled Portion

Any node with an address up to UMAX may transmit in the unscheduled portion. The right to transmit rotates among nodes each NUT, starting from a different node each cycle, so every node gets a chance to send over successive NUTs. Each node may send at most one packet per turn, and the time it uses is limited by the remaining NUT time.

Practical design consequences:

- Set UMAX no larger than needed. Unused addresses between the highest node and UMAX waste time during each rotation.
- Programming terminals are given address 0 (or a temporary address within UMAX) so their traffic does not disturb scheduled connections.
- Heavy messaging, such as upload and download of large programs, slows down only the unscheduled traffic.

#### Frame Format

A ControlNet MAC frame is built from the following fields (conceptual layout):

| Field | Description |
| --- | --- |
| Preamble | Synchronization pattern for the receiver |
| Start Delimiter | Marks the start of the frame |
| Source MAC ID | Address of the transmitting node (1 byte) |
| LPackets | One or more link packets, each with a size, control byte, and data. LPackets are either fixed-tag (I/O connection data identified by a Connection ID) or generic-tag (explicit messages, with a source/destination address) |
| CRC | 16-bit CRC for each lpacket and the frame check sequence |
| End Delimiter | Marks the end of the frame |

LPacket types are:

- **Fixed-tag lpackets:** carry I/O data, tagged with a connection ID (CID) that identifies a specific producer connection. Consumers filter by CID. The packet is sent once and received by all consumers (multicast).
- **Unconnected and generic-tag lpackets:** carry explicit messages and connection setup requests.
- **Null lpackets:** sent by a node that has nothing to send in its turn, to keep the schedule alive.

[Inference: exact bit-level layouts are defined in the ControlNet specification, available from ODVA to members. Use the specification for protocol analyzers or custom stacks.]

Maximum data payload per lpacket is on the order of a few hundred bytes (up to 510 bytes of data in a single packet), with larger transfers fragmented at the CIP layer [Unverified: vendor-specific limits may apply].

### CIP Layer on ControlNet

ControlNet carries the Common Industrial Protocol, so an object model, services, and device profiles are shared with DeviceNet and EtherNet/IP.

#### Messaging Types

| Type | Purpose | Delivery |
| --- | --- | --- |
| Implicit (I/O) messaging | Cyclic exchange of process and control data between producer and consumers | Scheduled, multicast, connection-based, with no per-message overhead in the data field |
| Explicit messaging | Request/response for configuration, diagnostics, and tag access | Unscheduled, connection-based or unconnected |
| Unconnected Message Manager (UCMM) | Used to open connections with devices that support it | Unscheduled |

#### Producer/Consumer Model

A producer sends data once and any number of consumers accept it, based on the connection ID in the lpacket. This reduces traffic compared with a master/slave model, where each recipient would require its own poll or command.

```mermaid
sequenceDiagram
    participant P as Producer (Controller A)
    participant N as ControlNet wire
    participant C1 as Consumer 1 (Controller B)
    participant C2 as Consumer 2 (HMI)
    participant C3 as Consumer 3 (Drive)
    P->>N: Fixed-tag lpacket, CID = 0x1234 (scheduled slot)
    N-->>C1: Accepts data by CID
    N-->>C2: Accepts data by CID
    N-->>C3: Accepts data by CID
    Note over C1,C3: One transmission serves all consumers
```

This is a key benefit for interlocking: one controller can send a status tag to many peers with a single scheduled transmission, and all consumers receive it within the same NUT.

#### Connection Types in Logix Systems

In a ControlLogix architecture, a ControlNet communication module (1756-CNB or 1756-CNBR, with the "R" version supporting redundant media) acts as a bridge between the backplane and the network. Common connections are:

- **I/O connection (scheduled):** one controller owns a connection to a remote I/O adapter, such as 1756 chassis I/O through a 1756-CNB, 1794-ACN15 (Flex I/O), or 1738-ACNR (ArmorPoint).
- **Produced/consumed tag connection (scheduled):** one controller produces a tag, and other controllers consume it.
- **MSG connection (unscheduled):** message instructions for reading or writing data in other controllers or devices.

Each module supports a limited number of connections (on the order of 64 per 1756-CNB), and the limit is lower for older modules [Unverified: check the module datasheet].

#### Key Objects

| Object | Class code (decimal / hex) | Role |
| --- | --- | --- |
| Identity | 1 / 0x01 | Vendor, product type, revision, serial number |
| Message Router | 2 / 0x02 | Routes explicit messages to target objects |
| Connection Manager | 6 / 0x06 | Opens and closes connections |
| ControlNet | 244 / 0xF4 | Network-specific parameters (NUT, MAC ID, link status) |
| Keeper | 245 / 0xF5 | Stores and distributes network schedule information |
| Scheduling | 246 / 0xF6 | Used by configuration tools to calculate and download schedules |
| Connection Configuration | 243 / 0xF3 | Object that holds connection parameters |
| ControlNet Diagnostics | 250 / 0xFA | Statistics and error counters |

### Network Configuration and the Keeper

#### The Keeper

The keeper is a device (typically a ControlLogix controller or a 1756-CNB with the keeper function, a PLC-5C, or a dedicated 1747-KFC15 interface) that stores the network's scheduling data, including the NUT, SMAX, UMAX, media settings, and the connection schedule. A keeper:

- Holds the master copy of the schedule.
- Distributes the active parameters to the nodes at network start.
- Can be redundant: multiple keepers can exist, with one active and others as backups. A keeper signature (a checksum of the schedule) lets the nodes detect mismatches.

Key behavior: if the keeper information of two keepers does not match, the network will flag a keeper mismatch, and the network may not start I/O connections until the conflict is resolved by choosing a master keeper and updating the others.

#### Scheduling with RSNetWorx for ControlNet

Engineers configure the network offline or online using RSNetWorx for ControlNet:

1. Create or browse the network and add devices with their EDS files.
2. Set the network parameters (NUT, SMAX, UMAX, media redundancy, and repeater counts).
3. Configure each I/O connection in the controller project (RSLogix 5000 or Studio 5000 Logix Designer).
4. Run **Edits Enabled**, then **Optimize and Re-write Schedule for all Connections** (or a similar menu command), so the software computes the schedule and saves it into the keepers.
5. Save the project to commit it.

The scheduler allocates bandwidth. It reports the percentage of the NUT used by the scheduled portion, which should leave headroom for the unscheduled traffic and for future expansion.

**Example**

Scheduling capacity check for a network with:

- NUT = 5 ms
- 20 scheduled I/O connections, each producing 32 bytes at an RPI equal to the NUT
- Network at 5 Mbit/s

A rough estimate of the time for scheduled data per NUT uses the bit time of 200 ns, plus about 20 bytes of overhead per scheduled frame:

$$T_{frame} = \frac{(32 + 20)\ \text{bytes} \times 8\ \text{bits}}{5 \times 10^{6}\ \text{bit/s}} = 83.2\ \mu s$$



$$T_{sched} = 20 \times 83.2\ \mu s = 1.664\ \text{ms}$$

**Output**

The scheduled portion uses roughly 1.66 ms of 5 ms (about 33%), leaving about 3.3 ms for the unscheduled portion and the guardband. [Inference: this estimate ignores the slot gap, preamble, and propagation delay, and the real percentage will be higher. Use the scheduler's reported values for design.]

#### RPI Selection Rules

- RPI is a multiple of the NUT. Selecting an RPI of exactly the NUT gives the fastest update, and an RPI of 2×, 4×, or 8× the NUT reduces bandwidth.
- Using a very small NUT with few devices wastes capacity on overhead, and using too large a NUT slows all connections.
- Different RPIs can coexist, and the scheduler arranges them so that heavy connections do not all fall into the same NUT.

### Addressing and Node Identification

- **MAC ID:** the node address from 1 to 99, set by two rotary switches or thumbwheels (the setting is read at power-up) or by software on some products. The address is decimal and must be unique.
- **Address 0:** reserved for a programming terminal or a temporary device. Nodes at address 0 cannot own scheduled connections.
- **Address 99 limit:** the top address 99 is a maximum, not a node count limit. The practical node count depends on the segment rules.
- **Lowest address = moderator:** because the lowest MAC ID acts as the moderator, give the most reliable and always-powered node the lowest address.
- **UMAX effect on addressing:** nodes with an address above UMAX cannot send unscheduled messages. Set UMAX at least as high as the highest node that needs messaging.

### Typical System Architecture

```mermaid
flowchart TD
    ENET["Plant EtherNet/IP network: HMI, SCADA, engineering stations"] --- L1["ControlLogix chassis A: Controller 1 + 1756-ENBT + 1756-CNB (Node 1, keeper)"]
    L1 --- CNET["ControlNet trunk, 5 Mbit/s, coax with taps"]
    CNET --- L2["ControlLogix chassis B: Controller 2 + 1756-CNB (Node 2, keeper)"]
    CNET --- FLEX["Flex I/O: 1794-ACN15 (Node 3)"]
    CNET --- DRV["PowerFlex drive with ControlNet adapter (Node 4)"]
    CNET --- PV["PanelView with ControlNet interface (Node 5)"]
    CNET --- PC["Engineering PC with 1784-PCC or 1784-U2CN (Node 0 or 6)"]
```

Typical roles:

- Controllers interlock with each other through produced/consumed tags in the scheduled portion.
- Remote I/O adapters send inputs and receive outputs at the RPI.
- Drives and operator terminals exchange control words and status through the I/O connection, or messages through the unscheduled portion.
- Gateways connect ControlNet to EtherNet/IP and other networks so that HMI and SCADA can reach the controllers.

### Bridging and Routing

- **CIP routing:** CIP messages can cross network boundaries. A message from a PC on EtherNet/IP can reach a drive on ControlNet through a ControlLogix chassis that has an EtherNet/IP module and a ControlNet module. The path is built from port-and-address pairs through the backplane, for example `1, 2, 2, 5` (backplane port, slot of the CNB, port 2 = ControlNet, node 5).
- **Programming through the network:** a workstation with an RSLinx driver for EtherNet/IP can go online with a controller on a remote ControlNet link through the bridge.
- **Legacy bridging:** 1756-CNB and PLC-5C processors can share data with PLC-5 and SLC 500 devices on other networks through PCCC-over-CIP message translation [Inference: availability depends on device and firmware].

### Performance and Determinism Analysis

#### Latency

For a scheduled connection, the worst-case time from the producer's application to the consumer's application can be bounded by:

$$T_{worst} \le RPI + NUT + T_{app,prod} + T_{app,cons}$$

where $T_{app,prod}$ and $T_{app,cons}$ are the processing delays in the producing and consuming devices (such as controller scan time and backplane transfer). [Inference: this is a design approximation, and actual figures vary with the device and the position of its slot in the NUT.]

Because scheduled transmissions occur in fixed slots, jitter on the wire is small, typically less than a few microseconds of clock error, with the controller scan time as the bigger contributor to the application's overall jitter.

#### Throughput

The maximum raw data rate is 5 Mbit/s. Useful throughput is lower because of frame overhead, guardband, and unscheduled allocation. Throughput increases with larger packet sizes and with longer NUTs, and decreases with many small packets and very short NUTs.

#### Design Guidelines

- Choose the NUT from the fastest RPI required (commonly 5 to 10 ms for mixed networks).
- Keep scheduled usage below roughly 50 to 70% of the NUT so that messaging and programming remain responsive [Unverified: vendor guidance varies, but sizing headroom is standard practice].
- Set SMAX and UMAX to the highest actual node addresses, and leave a few spare addresses if expansion is planned.
- Do not place programming-heavy workstations at addresses that raise UMAX unnecessarily.
- Use produced/consumed tags for controller-to-controller interlocking, and MSG instructions only for non-time-critical data.
- Keep the number of repeaters low, and document the longest-path propagation delay.

### Comparison with Other Industrial Networks

| Attribute | ControlNet | DeviceNet | EtherNet/IP | PROFIBUS DP |
| --- | --- | --- | --- | --- |
| Data link access | CTDMA (scheduled time slots) | CAN CSMA/NBA | Ethernet CSMA/CD or switched full-duplex | Master token passing with polled slaves |
| Data rate | 5 Mbit/s fixed | 125, 250, 500 kbit/s | 10/100/1000 Mbit/s | 9.6 kbit/s to 12 Mbit/s |
| Determinism | Strong, built into the protocol | Moderate (priority-based) | Depends on switched design and QoS | Strong with a single master cycle |
| Max nodes | 99 | 64 | Effectively limited by the IP subnet and device ports | 126 addresses (32 per segment) |
| Media redundancy | Yes (dual channel) | No | Ring protocols such as DLR | Through external redundancy |
| Application layer | CIP | CIP | CIP | DP-V0/V1/V2 |
| Communication model | Producer/consumer, scheduled and unscheduled | Master/slave, polled, strobed, change of state | Producer/consumer over UDP multicast and TCP explicit | Master/slave cyclic, acyclic exchange |

### Diagnostics and Troubleshooting

#### Status Indicators

ControlNet modules have network status LEDs for channels A and B. Typical indications are (check the module manual because patterns differ by product):

| LED pattern | Typical meaning |
| --- | --- |
| Off | Channel disabled or no power |
| Steady green | Normal operation on this channel |
| Flashing green and off (alternating) | Temporary errors or node is configured but not yet communicating |
| Flashing red and off | Node is not receiving, or fault in the cable or terminator |
| Alternating red and green | Self-test or invalid link configuration |
| Alternating red/off on both channels | Incorrect node configuration (such as a duplicate address) |

#### Common Faults and Remedies

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Node does not appear on the network | Wrong MAC ID, missing power, damaged tap, missing terminator | Check the address switches, the LEDs, the tap connection, and the terminators with a meter |
| Duplicate MAC ID | Two nodes with the same address | Compare addresses; the network may show alternating red/green LEDs |
| Keeper mismatch or schedule error | Different schedule versions in the keepers or a node replaced without the schedule | Use RSNetWorx to select the master keeper, re-save the schedule, and update all keepers |
| I/O connection times out | Cable fault, tap failure, power loss to the adapter, NUT too small, repeater overload | Check module diagnostics and the connection status in the controller |
| High error counters | Noise, bad connectors, mismatched cable impedance, too many taps, or an over-length trunk | Check cable routing, grounding, and BNC connectors |
| Network cannot be scheduled | Scheduled bandwidth exceeds the NUT | Increase the NUT, raise RPIs, or reduce connection sizes |
| Slow messaging or program download | UMAX too large, high scheduled load | Reduce UMAX, extend the NUT, or balance scheduled use |
| Intermittent operation after adding repeaters | Delay budget exceeded or incorrect media settings | Re-enter the repeater count and cable lengths in the scheduling software |

#### Tools

- **RSNetWorx for ControlNet:** configuration, scheduling, and network health diagnostics, including per-node error counters (for example, the number of CRC errors, noise hits, and aborted frames).
- **ControlNet analyzers and monitoring tools:** 1788-CNC monitor/analyzer cards or software-based analyzers. Third-party analyzers can decode lpackets and show the NUT activity.
- **Physical checks:** a time-domain reflectometer (TDR) or a signal meter on the coax, as well as terminator and tap resistance checks.
- **Controller faults:** I/O fault codes in the Logix controller (for example, a connection request error or a connection timeout) correspond to ControlNet issues, and the Logix documentation lists the extended error codes.

### Installation Best Practices

- Use only specified RG-6 quad-shield cable and approved taps and connectors.
- Terminate every trunk end with a 75-ohm terminator and do not leave unused taps open without a terminator on their drop.
- Keep coax away from power cables and noisy equipment (VFD outputs, contactors) and cross power cables at right angles.
- Ground the shield per the vendor's guidelines, normally at one point, and use isolators or fiber between buildings with different ground potentials.
- Label each node with its MAC ID and keep an as-built record of taps and cable lengths.
- Use redundant media in critical areas and route channels A and B along separate paths.
- Back up the RSNetWorx project and the controller projects, since the schedule is part of the system's configuration.

### Security Considerations

- ControlNet has no authentication or encryption at the data link layer. Any device attached to the medium can transmit lpackets, and CIP explicit messages can be used to read and write controller data.
- Security depends on physical access control, segmentation through firewalls and industrial DMZs, and controller-level protections such as keyswitch position, project passwords, and CIP Security where available on the Ethernet side.
- Restrict access to the network scheduling and programming tools, and monitor for unknown nodes or schedule changes.
- A rogue device that occupies the moderator address or generates excessive traffic can disrupt the network [Inference: the effect depends on the product implementation and the device's position in the schedule].

### Migration Considerations

- **ControlNet to EtherNet/IP:** both use CIP, so the object model and many EDS files carry over. Typical migration replaces 1756-CNB with 1756-EN2T or similar modules, replaces ControlNet adapters with EtherNet/IP adapters, and re-maps the connections. Scheduling is replaced by RPIs on the Ethernet side, and the network design shifts to switch configuration, VLANs, and QoS.
- **Hybrid operation:** a ControlLogix chassis with both ControlNet and EtherNet/IP modules can run both networks during a staged migration.
- **Lifecycle:** check the status of 1756-CNB, 1794-ACN15, and similar products with the vendor before planning replacements [Unverified: availability changes over time].
- **Retained benefits:** if media redundancy and strict scheduling are valued, evaluate Device Level Ring (DLR), CIP Sync/Motion, and Parallel Redundancy Protocol (PRP) options on EtherNet/IP.

### Common Pitfalls

- Setting UMAX or SMAX much higher than the highest node address, wasting bandwidth.
- Giving the programming terminal a permanent address within the scheduled range, which can raise UMAX and complicate scheduling.
- Forgetting to re-save the schedule after changing connections, which leaves the keepers out of sync.
- Exceeding the tap count or segment length for the selected cable, which causes intermittent faults that are hard to trace.
- Replacing a failed node without matching the MAC ID, the electronic key, or the configuration.
- Ignoring noise and ground problems in coax runs, leading to rising error counters.
- Assuming that dual media provide redundancy for the controller or the power supply as well.
- Using a very short NUT because it looks faster, which leaves too little time for unscheduled traffic.

### Review Questions

1. Explain how the NUT is divided and why scheduled traffic is unaffected by heavy unscheduled traffic.
2. A ControlNet network has nodes 1, 2, 3, 4, and 40, with 40 being a laptop used only for programming. What setting would reduce wasted time in the unscheduled portion, and what other addressing choice would help?
3. Calculate the scheduled frame time for 30 connections with 16 bytes of data each, assuming 20 bytes of overhead per frame and a 5 Mbit/s data rate.
4. Why must the lowest MAC ID node be chosen carefully, and what happens if that node fails?
5. Describe the difference between a keeper mismatch and a duplicate MAC ID, including the symptoms.

**Conclusion**

ControlNet architecture combines a time-slotted medium access method (CTDMA), a producer/consumer data model, and the CIP object layer into a deterministic and repeatable control network. Its defining ideas are the NUT with its scheduled, unscheduled, and guardband portions, the moderator and keeper roles, and optional media redundancy. Understanding these elements allows engineers to design schedules with enough headroom, diagnose network faults, and plan staged migration of installed ControlNet systems to EtherNet/IP. Specific limits, defaults, and indicator patterns vary by module and firmware, so verify them against the vendor documentation before modifying a live network.

**Related Topics**

- Common Industrial Protocol (CIP) object model and services
- ControlNet scheduling and RSNetWorx workflow in detail
- Produced/consumed tags in Logix controllers
- ControlLogix communication modules (1756-CNB, 1756-CNBR, 1756-EN2T)
- Media redundancy on ControlNet vs. Device Level Ring (DLR) on EtherNet/IP
- ControlNet fiber repeaters and long-distance design
- DeviceNet architecture and CAN-based CIP networks
- EtherNet/IP architecture and CIP over Ethernet
- Migration from ControlNet to EtherNet/IP
- Industrial network security and segmentation for legacy systems