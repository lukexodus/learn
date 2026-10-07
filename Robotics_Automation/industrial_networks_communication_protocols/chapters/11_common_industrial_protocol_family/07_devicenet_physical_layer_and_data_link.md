## DeviceNet Physical Layer and Data Link


### Overview

DeviceNet is the CIP adaptation for Controller Area Network (CAN). It is specified by ODVA in the DeviceNet volume of the CIP specification (Volume 3) and standardized in IEC 61158 (Type 2 within the fieldbus family) and IEC 62026-3 (low-voltage controlgear device interface). Volume and standard numbering can change between editions, so verify against the current publications.

DeviceNet occupies the following OSI layers:

| OSI Layer | DeviceNet Realization |
| --- | --- |
| Application | CIP objects, services, device profiles |
| Session/Transport | CIP connections, fragmentation protocol, transport classes |
| Data Link | CAN data link (ISO 11898-1), with DeviceNet-defined use of the 11-bit identifier |
| Physical | DeviceNet-specific media, connectors, topology, and power (based on ISO 11898-2 signaling with additions) |

**Refresher, CAN:** Controller Area Network is a multi-master serial bus in which frames are identified by an arbitration ID and bus access is resolved by non-destructive bitwise arbitration. Dominant bits (logic 0) overwrite recessive bits (logic 1), so lower identifiers win arbitration.

A distinguishing feature of DeviceNet is that the **physical layer carries both data and 24 V device power** in one cable, and that DeviceNet **restricts CAN to 11-bit identifiers and classical CAN data frames (up to 8 data bytes)**. DeviceNet does not use CAN FD or 29-bit extended identifiers. [Inference: consistent with the classical DeviceNet specification; confirm in the edition in use]

### Physical Layer

#### Topology

DeviceNet uses a **linear (trunk-drop) bus topology**: a main trunk with drops (branches) to devices.

```mermaid
flowchart LR
    T1[120 ohm Terminator] --- TR[Trunk line] --- T2[120 ohm Terminator]
    TR --- D1[Drop 1: Node A]
    TR --- D2[Drop 2: Node B]
    TR --- TAP[Tap / Multiport]
    TAP --- D3[Node C]
    TAP --- D4[Node D]
    PS[24 VDC Power Supply] --- TR
```

| Element | Description |
| --- | --- |
| Trunk | Main backbone between the two terminators |
| Drop (branch) | Short cable from a tap to a device |
| Tap | Connection point between trunk and drop (open-style, sealed, or multiport) |
| Terminator | 120 Ω resistor across CAN_H and CAN_L at each end of the trunk |
| Power tap | Point where the 24 V supply is connected to the trunk |
| Daisy chain | Device wired in series along the trunk (allowed for some device connectors) |

Only the two ends of the trunk are terminated. Terminators must never be placed at the end of a drop.

#### Conductors and Cable Types

The DeviceNet cable is a shielded cable with **five conductors**:

| Conductor | Color | Function |
| --- | --- | --- |
| V+ | Red | +24 VDC bus power |
| CAN_H | White | CAN high signal |
| Drain | Bare | Shield/drain wire |
| CAN_L | Blue | CAN low signal |
| V− | Black | 0 V power return |

There are two signal pairs of twisted conductors: the data pair (CAN_H and CAN_L) and the power pair (V+ and V−). The whole cable is shielded by an overall foil and braid, and the drain wire provides a shield connection point.

| Cable Class | Typical Use | Conductor Gauge (approximate) | Nominal Outer Diameter (approximate) |
| --- | --- | --- | --- |
| Thick cable | Trunk lines | Power pair 15 AWG, data pair 18 AWG | About 12.2 mm |
| Thin cable | Drops, short trunks | Power pair 22 AWG, data pair 24 AWG | About 6.9 mm |
| Flat cable | Unsealed, open installations (for example, inside enclosures or on cable trays) | Special four-conductor or five-conductor flat profile | Flat profile |

Gauge and diameter values are commonly cited approximations and vary by manufacturer. Use ODVA-approved cable for conformant installations. [Unverified: exact dimensions vary by product]

#### Data Rates and Maximum Lengths

DeviceNet supports three fixed data rates. All devices on one network must use the same rate.

| Data Rate | Max Trunk (Thick) | Max Trunk (Thin) | Max Trunk (Flat) | Maximum Drop Length | Cumulative Drop Length |
| --- | --- | --- | --- | --- | --- |
| 125 kbit/s | 500 m | 100 m | 420 m | 6 m | 156 m |
| 250 kbit/s | 250 m | 100 m | 200 m | 6 m | 78 m |
| 500 kbit/s | 100 m | 100 m | 75 m | 6 m | 39 m |

Notes:

- The maximum trunk length applies to thick cable alone. When a network mixes thick and thin cable, the allowed lengths are reduced, and the combined length must be computed with a formula from the specification.
- A frequently cited approach for mixed cable at 125 kbit/s is:

$$L_{thick} + 5 \times L_{thin} \le 500\ \text{m}$$

- The specification also states equivalent limits for 250 and 500 kbit/s. Use the ODVA planning rules for other rates. [Unverified: the mixed-cable formula is cited from commonly published planning guides; confirm the exact coefficients per rate in the specification]
- The **cumulative drop length** is the sum of all drop lengths on the network and is limited separately from the trunk length, because drops add stubs that cause reflections.
- Flat cable maximum lengths are given for ODVA-specified flat cable and vary with vendor.

Because bit timing must permit signals to propagate end to end and back within the propagation segment, the trade-off between length and rate follows the general CAN relation:

$$t_{PropSeg} \ge 2 \cdot (t_{bus} + t_{transceiver} + t_{controller})$$

Longer buses require slower bit rates, which is why 125 kbit/s reaches 500 m while 500 kbit/s reaches only 100 m.

#### Node Count and Addressing

| Parameter | Value |
| --- | --- |
| Maximum nodes per network | 64 |
| MAC ID range | 0 to 63 |
| Default MAC ID for unconfigured devices | Vendor dependent (many use 63) |
| Node address selection | Rotary switches, DIP switches, software (through the DeviceNet Object), or a combination |

The MAC ID is the node address and appears in the CAN identifier. It must be unique on the network. Duplicate MAC IDs are detected by the **Duplicate MAC ID Check** during power-up (see Data Link).

#### Signal Levels

DeviceNet uses CAN differential signaling. Its physical layer follows the ISO 11898-2 style of dominant and recessive states, with DeviceNet-specific electrical requirements for transceivers, isolation, and common-mode range.

| State | CAN_H | CAN_L | Differential |
| --- | --- | --- | --- |
| Recessive (logic 1) | About 2.5 V | About 2.5 V | About 0 V |
| Dominant (logic 0) | About 3.5 V | About 1.5 V | About 2 V |

The DeviceNet specification expands the allowable common-mode voltage range, because the V− conductor can carry substantial current and create a ground potential difference along the trunk.

$$V_{cm} = \frac{V_{CAN\_H} + V_{CAN\_L}}{2} - V_{V-}$$

The transceiver must tolerate the resulting common-mode offset. DeviceNet also requires **optical or transformer isolation** of the transceiver from the device's internal logic in many device classes, so that the bus power domain is separated from device power domains (isolation is required for devices powered from the bus in some categories, and optional in others). [Unverified: isolation requirements depend on device class; check the specification]

#### Bus Power

DeviceNet distributes 24 VDC to power simple devices such as sensors and transceivers.

| Parameter | Typical Specification |
| --- | --- |
| Nominal bus voltage | 24 VDC |
| Voltage range at device | 11 V to 25 V (device must operate over this range) |
| Maximum current on thick trunk | 8 A (with proper protection and supply) |
| Maximum current on thin trunk | 3 A |
| Maximum current per drop | Limited by cable and connector rating (about 3 A for thin) |
| Supply behavior | Current-limited, with fusing or foldback |

Values are commonly cited; confirm exact limits (including derating for cable length) against the specification and the power supply datasheet. [Unverified: current ratings vary with temperature and cable class]

**Voltage drop calculation.** The voltage at a device depends on the current drawn and the cable resistance along the path:

$$V_{device} = V_{supply} - I \cdot R_{cable}$$

with $R_{cable}$ covering the round trip through V+ and V−. Because V− is shared, voltage drop on the return conductor raises the local ground potential of downstream nodes.

**Example.** A thick trunk 100 m long with a power pair resistance of about 0.0033 Ω/m per conductor (illustrative) and a load current of 4 A gives a loop resistance of about $2 \times 100 \times 0.0033 = 0.66\ \Omega$ and a drop of about $4 \times 0.66 = 2.64\ \text{V}$. A 24 V supply then leaves about 21.4 V at the far end, which is inside the operating range. [Inference: resistance figure is illustrative and depends on the cable]

Design practice includes:

1. Compute worst-case current per trunk segment, using device datasheet currents at start-up.
2. Verify voltage at the last device stays above the minimum.
3. Place the power supply near the middle of the trunk when loads are distributed, which reduces the maximum voltage drop.
4. Use multiple power taps and power supplies when a single supply cannot satisfy limits, and include a **V+ blocking diode** in the power tap so that supplies do not back-feed one another.
5. Connect V− to earth ground at **exactly one** point (typically at the supply) to avoid ground loops.
6. Connect the shield/drain to earth at one point only, usually at the same location as the V− ground.

#### Grounding and Shielding

| Rule | Reason |
| --- | --- |
| Ground the network at a single point only | Avoids ground loops and circulating currents |
| Ground point at or near the power supply, bonded to V− and the drain | Provides a defined reference |
| Keep the drain wire continuous through taps | Maintains shield continuity |
| Do not ground the shield at devices | Prevents multiple ground paths (device connectors typically leave the shield not grounded, or capacitively coupled) |
| Route away from power cables and drives | Reduces induced noise |

#### Connectors

| Connector | Typical Application | Notes |
| --- | --- | --- |
| Open-style (screw terminal, five-pin pluggable) | Inside enclosures, IP20 devices | Color-coded terminals |
| Mini-style (M18, 7/8"-16UN) | Sealed, IP67 devices (thick cable and some thin) | Five-pin, rugged |
| Micro-style (M12) | Sealed, IP67 sensors and thin cable | Five-pin, A-coded |
| Flat-cable connectors (insulation displacement) | Flat media | Piercing contacts |

Open-style connector pin colors follow the conductor colors: red V+, white CAN_H, bare drain, blue CAN_L, black V−.

Typical micro-style (M12) pin assignment:

| Pin | Signal |
| --- | --- |
| 1 | Drain (shield) |
| 2 | V+ |
| 3 | V− |
| 4 | CAN_H |
| 5 | CAN_L |

Mini-style and micro-style pin numbering conventions vary by connector and gender. Check the connector drawing in the specification. [Unverified: pin numbering for each connector variant]

#### Termination

| Requirement | Detail |
| --- | --- |
| Value | 121 Ω, 1%, at least 1/4 W (commonly 120 Ω nominal) |
| Location | Across CAN_H and CAN_L at both trunk ends only |
| Verification (power off) | About 60 Ω between CAN_H and CAN_L measured anywhere on the network |
| Common errors | Missing terminator (about 120 Ω measured), three or more terminators (about 40 Ω or less), terminator at a drop |

Some devices provide an internal terminator selected by a switch or jumper. Verify by measurement rather than trusting labeling.

### Data Link Layer

#### CAN Frame Use

DeviceNet uses CAN **standard data frames with an 11-bit identifier**. The frame carries 0 to 8 data bytes.

```plaintext
SOF | 11-bit Identifier | RTR | IDE | r0 | DLC (4b) | Data (0-8 B) | CRC (15b) | CRC Delim | ACK | ACK Delim | EOF (7b) | IFS (3b)
```

The RTR (remote transmission request) feature is not used for normal DeviceNet operation. [Inference: DeviceNet defines its own connection-based messaging and does not use remote frames]

#### Identifier Allocation: Message Groups

The 11-bit CAN identifier is divided into **Message Groups** that determine priority and function. Lower identifier values have higher priority.

| Message Group | Identifier Range (hex) | Bits 10..0 Pattern | Purpose |
| --- | --- | --- | --- |
| Group 1 | 0x000 to 0x3FF | `0 GGGG MMMMMM` (group 1 message ID in bits 9..6, source MAC ID in bits 5..0) | High-priority I/O messages from a slave to the master (poll response, COS/cyclic, bit-strobe response) |
| Group 2 | 0x400 to 0x5FF | `10 MMMMMM GGG` (MAC ID in bits 8..3, group 2 message ID in bits 2..0) | Explicit messaging on the predefined master/slave connection set, and master-to-slave I/O commands |
| Group 3 | 0x600 to 0x7BF | `110 GGG MMMMMM` (group 3 message ID in bits 8..6, source MAC ID in bits 5..0) | Unconnected explicit messages, UCMM, and other group 3 services |
| Group 4 | 0x7C0 to 0x7EF | `11111 GGGGGG` | Reserved for network management (offline connection set, for example Communication Faulted and Offline Ownership Response) |
| Invalid | 0x7F0 to 0x7FF |  | Not used |

Group definitions and bit fields as commonly published; confirm against the specification. [Unverified: exact bit-field assignments are cited from commonly published references]

```mermaid
flowchart TD
    ID[11-bit CAN Identifier] --> G1{Bit 10 = 0?}
    G1 -- Yes --> GR1[Group 1: 0x000-0x3FF<br/>Message ID bits 9-6, MAC ID bits 5-0]
    G1 -- No --> G2{Bits 10-9 = 10?}
    G2 -- Yes --> GR2[Group 2: 0x400-0x5FF<br/>MAC ID bits 8-3, Message ID bits 2-0]
    G2 -- No --> G3{Bits 10-9 = 11 and not 0x7C0+?}
    G3 -- Yes --> GR3[Group 3: 0x600-0x7BF<br/>Message ID bits 8-6, MAC ID bits 5-0]
    G3 -- No --> GR4[Group 4: 0x7C0-0x7EF<br/>Network management]
```

The identifier layout puts the message group first so that arbitration favors Group 1 (I/O data from slaves) over Group 2 and Group 3 traffic. Within a group, the message ID and MAC ID determine priority.

#### Group 1 Message IDs

| Message ID (bits 9..6) | Identifier Formula | Message |
| --- | --- | --- |
| 0x0 to 0x9 (grouped) | `0x000 + (msg << 6) + MAC` | Various group 1 messages |
| 0xA | `0x280 + MAC` | Slave I/O Multicast Poll Response |
| 0xB | `0x2C0 + MAC` | Slave I/O Change of State or Cyclic Message |
| 0xC | `0x300 + MAC` | Slave I/O Bit-Strobe Response Message |
| 0xD | `0x340 + MAC` | Slave I/O Poll Response or COS/Cyclic Acknowledge Message |

Here `MAC` is the source (slave) MAC ID. The IDs shown are the commonly published assignments for the predefined master/slave connection set. [Unverified: verify the values against the specification, because different references list the message IDs in slightly different notation]

#### Group 2 Message IDs

| Message ID (bits 2..0) | Identifier Formula | Message |
| --- | --- | --- |
| 0 | `0x400 + (MAC << 3) + 0` | Master I/O Bit-Strobe Command (broadcast) or Slave I/O Multicast Poll Response, according to the connection set definition |
| 1 | `0x400 + (MAC << 3) + 1` | Master and slave I/O poll command or COS/Cyclic acknowledge (Group 2 Only) |
| 2 | `0x400 + (MAC << 3) + 2` | Master I/O Poll Command, or Master COS/Cyclic Acknowledge, or Slave I/O Multicast Poll Response |
| 3 | `0x400 + (MAC << 3) + 3` | Slave Explicit Response |
| 4 | `0x400 + (MAC << 3) + 4` | Master Explicit Request |
| 5 | `0x400 + (MAC << 3) + 5` | Master I/O Poll Command or COS/Cyclic Acknowledge |
| 6 | `0x400 + (MAC << 3) + 6` | Duplicate MAC ID Check (in use) |
| 7 | `0x400 + (MAC << 3) + 7` | Unconnected Explicit Request (Group 2 Only Unconnected Explicit Request Port) |

The commonly used ones are:

| Identifier | Meaning |
| --- | --- |
| `0x400 + (MAC << 3) + 3` | Slave's explicit response message |
| `0x400 + (MAC << 3) + 4` | Master's explicit request message |
| `0x400 + (MAC << 3) + 5` | Master's I/O poll command |
| `0x400 + (MAC << 3) + 6` | Group 2 Only Unconnected Explicit Request |
| `0x400 + (MAC << 3) + 7` | Duplicate MAC ID Check message |

[Unverified: the message ID to function mapping in this table follows commonly published references but differs between summaries. Consult the Predefined Master/Slave Connection Set table in the specification for the authoritative mapping.]

#### Group 3 Message IDs

| Message ID (bits 8..6) | Identifier Formula | Message |
| --- | --- | --- |
| 5 | `0x600 + (5 << 6) + MAC` = `0x740 + MAC` | Unconnected Explicit Response Message |
| 6 | `0x780 + MAC` | Unconnected Explicit Request Message |
| 7 | `0x7C0 + MAC` region | Reserved (Group 3 boundary), overlaps with Group 4 start |

Group 3 message IDs 1 to 4 address dynamically established connections (Group 3 explicit and I/O connections created through UCMM) and vary with the connection set in use.

Because DeviceNet Group 3 messages such as UCMM allow a device to establish connections dynamically (through Forward_Open), Group 3 is used by devices that do not use the predefined connection set.

#### Group 4 Messages

| Identifier | Message |
| --- | --- |
| 0x7C3 | Communication Faulted Response |
| 0x7C4 | Communication Faulted Request / Offline Ownership Request |
| 0x7C5 | Offline Ownership Response |
| 0x7C6 | Duplicate MAC ID related offline messages |

The offline connection set is used when a device is faulted in communication (for example, after a duplicate MAC ID detection) so that a configuration tool can recover it. [Unverified: exact identifiers for the offline connection set]

#### Arbitration Behavior

Lower numeric identifiers win arbitration. The resulting priority order across groups is:

$$Group\ 1 > Group\ 2 > Group\ 3 > Group\ 4$$

Within Group 1, a lower message ID gives higher priority. Within Group 2, a lower MAC ID (which occupies the upper bits after the group prefix) gives higher priority, so node 0 wins over node 63. Within Group 3, the message ID has priority over the MAC ID.

A practical consequence is that slaves with low MAC IDs win arbitration in group 2 and group 1 contention. Network designers often assign low MAC IDs to devices with tight timing needs and MAC ID 0 to the master or scanner, which is a common convention. [Inference: common convention; not required by the specification]

### Bit Timing

DeviceNet fixes three bit rates with prescribed bit timing to guarantee interoperability.

| Data Rate | Bit Time | Typical Sample Point |
| --- | --- | --- |
| 125 kbit/s | 8 µs | About 87.5% |
| 250 kbit/s | 4 µs | About 87.5% |
| 500 kbit/s | 2 µs | About 87.5% |

Bit-time segment allocations (time quanta per segment, SJW) are defined in the specification for each rate. Controllers must be configured to match. Use the general CAN relation for a bit time:

$$t_{bit} = t_{SyncSeg} + t_{PropSeg} + t_{PhaseSeg1} + t_{PhaseSeg2}$$



$$f_{bit} = \frac{f_{clk}}{BRP \times (1 + TSEG1 + TSEG2)}$$

**Example.** A controller with an 8 MHz clock targeting 500 kbit/s can use BRP = 1 and 16 time quanta per bit, which gives $8\ \text{MHz} / (1 \times 16) = 500\ \text{kbit/s}$. With sample point at quantum 14 of 16, the sample point is $14/16 = 87.5\%$. The segment split is 1 (Sync) + 8 (TSEG1 including propagation) + ... The exact split used by an implementation must satisfy both the specification and the controller's register constraints. [Inference: illustrative configuration]

Because oscillator tolerance affects resynchronization, DeviceNet requires oscillators of adequate accuracy. Devices commonly use crystals rather than ceramic resonators. [Unverified: DeviceNet oscillator tolerance requirement value]

### Network Access and Power-Up

#### Duplicate MAC ID Check

Before a device joins the network, it must verify that its MAC ID is unique.

```mermaid
sequenceDiagram
    participant N as New Node (MAC = X)
    participant B as Bus (other nodes)
    N->>N: Power up, enter Online/Offline transition
    N->>B: Duplicate MAC ID Check Request (Group 2 msg ID 7, carries vendor ID and serial number)
    Note over N,B: Wait about 1 second
    N->>B: Duplicate MAC ID Check Request (second transmission)
    alt Another node with MAC X replies (same message)
        B-->>N: Duplicate MAC ID Check message from existing node
        N->>N: Enter Communication Faulted state, stay offline
    else No reply
        N->>N: Enter Online state, connection set available
    end
```

Key details:

- The Duplicate MAC ID Check message carries the device's **Vendor ID and serial number**, so a node can tell whether the message came from itself (retransmission) or from another device.
- A device sends the message twice, spaced by about one second, and joins the network only if no conflicting message is received.
- A device that detects a duplicate enters the **Communication Faulted** state and signals through its network status LED (steady red), and it may respond to the offline connection set.
- If a device receives a Duplicate MAC ID Check message with its own MAC ID from a device with a different Vendor ID or serial number, it also enters the faulted state.

The exact message identifiers and message data fields are defined in the specification. [Unverified: identifier value used for the Duplicate MAC ID Check; commonly cited as Group 2 message ID 7]

#### Device Startup and Connection State

| State | Description |
| --- | --- |
| Nonexistent | No power or not participating |
| Offline | Device has power but has not completed the duplicate MAC ID check |
| Online, not allocated | On the network, predefined connection set not yet allocated by a master |
| Online, allocated | A master has allocated the predefined connection set |
| Communication Faulted | Duplicate MAC ID or bus-off condition |

### Predefined Master/Slave Connection Set

DeviceNet's low-cost devices use the **Predefined Master/Slave Connection Set**, in which the master allocates fixed connections through the **Allocate** service (Group 2 Only devices) rather than through the full Forward_Open (used by UCMM-capable devices).

| Connection Type | Description |
| --- | --- |
| Explicit Messaging | Request/response for configuration and diagnostics |
| Polled I/O | Master sends outputs; slave responds with inputs, one exchange per slave per scan |
| Bit-Strobe I/O | Master broadcasts an 8-byte strobe (one bit per MAC ID); each addressed slave replies with up to 8 bytes |
| Change of State (COS) | Slave sends when data changes, with an acknowledge from the master |
| Cyclic | Slave sends at a configured time interval, with an optional acknowledge |

Because each connection uses fixed CAN identifiers derived from the MAC ID and message group, no CID negotiation is required. This reduces implementation complexity for simple devices and makes device data rates predictable.

**Refresher, explicit versus implicit messaging:** explicit messages carry a service code and object path in each message, while implicit (I/O) messages carry only data whose meaning is fixed when the connection is created.

### Fragmentation Protocol

Because a CAN frame carries at most 8 bytes, DeviceNet defines a **fragmentation protocol** to carry longer explicit or I/O messages.

| Mechanism | Description |
| --- | --- |
| Fragment header | The first byte of each fragment carries a fragmentation type and a fragment count |
| Fragment types | First, Middle, Last, and Acknowledge |
| Fragment count | A modulo counter that allows detection of lost or out-of-order fragments |
| Acknowledgment | The receiver acknowledges fragments (for explicit messages) so the sender can continue |
| Payload per fragment | Up to 7 bytes of data per frame after the header byte |

Header layout as commonly published: bits 7..6 hold the fragment type (0 = first, 1 = middle, 2 = last, 3 = acknowledge), and bits 5..0 hold the fragment count. [Unverified: bit assignments per commonly published references]

The number of frames needed for a message of $n$ data bytes carried in 7-byte fragments is:

$$N_{frames} = \left\lceil \frac{n}{7} \right\rceil$$

**Example.** A 20-byte I/O payload requires $\lceil 20/7 \rceil = 3$ fragments (7, 7, and 6 bytes) plus the header byte in each frame.

For I/O connections, fragmentation is used when the produced or consumed data exceeds 8 bytes. It increases latency and bus load, so designers typically keep I/O data at or below 8 bytes per connection where possible. For explicit messaging, fragmentation is always available.

The **Explicit Messaging** header in the first data byte also holds the connection-specific fields such as the **fragment flag** and an **XID (transaction identifier)** bit field. The XID is a counter used by the requester to match responses to requests. [Unverified: layout of the first byte for explicit messages]

### Bus Load and Timing

#### Frame Length

For classical CAN with an 11-bit identifier, the frame length in bits before bit stuffing is:

$$n_{bits} = 44 + 8 \cdot DLC$$

and the interframe space adds 3 bits. Worst-case bit stuffing adds up to:

$$n_{stuff,max} = \left\lfloor \frac{34 + 8 \cdot DLC - 1}{4} \right\rfloor$$

**Example.** For an 8-byte frame, $n_{bits} = 44 + 64 = 108$, worst-case stuffing $\lfloor (34 + 64 - 1)/4 \rfloor = 24$, and the interframe space is 3, giving about 135 bits. At 500 kbit/s each frame occupies about 270 µs in the worst case; at 125 kbit/s about 1.08 ms.

#### Poll Cycle Estimate

For a polled connection, each slave costs two frames per scan (a master poll command and a slave response). For $N$ slaves with frames of $b$ worst-case bits:

$$T_{scan} \approx \frac{2 \cdot N \cdot b}{f_{bit}}$$

**Example.** For 20 slaves with 8-byte frames (135 bits worst case) at 500 kbit/s: $2 \times 20 \times 135 / 500{,}000 = 10.8\ \text{ms}$, plus scanner processing time and any explicit traffic. At 125 kbit/s, the same scan takes about 43 ms. [Inference: estimates exclude scanner and device processing time]

Guidelines for bus load:

- COS and cyclic connections use less bandwidth than polling for slowly changing data.
- Bit-strobe connections are efficient for many simple sensors, since one 8-byte master frame addresses up to 64 devices (one bit per MAC ID).
- Keep sustained load moderate to leave room for explicit messaging and error recovery. [Inference: design practice rather than a specification limit]

### Error Handling and Fault Confinement

DeviceNet inherits the CAN error detection and fault confinement mechanisms (bit, stuff, CRC, form, and ACK errors, plus error active, error passive, and bus-off states).

| CAN State | Condition | DeviceNet Consequence |
| --- | --- | --- |
| Error Active | TEC and REC below 128 | Normal operation |
| Error Passive | TEC or REC at or above 128 | Device continues but signals errors passively |
| Bus-Off | TEC above 255 | Device stops communicating; the DeviceNet Object attribute for bus-off handling determines whether the device stays off or attempts recovery |

The **DeviceNet Object (class 0x03)** exposes attributes that support diagnostics, including:

| Attribute | Name | Purpose |
| --- | --- | --- |
| 1 | MAC ID | Node address |
| 2 | Baud Rate | Data rate selection (0 = 125 kbit/s, 1 = 250 kbit/s, 2 = 500 kbit/s) |
| 3 | Bus-Off Interrupt (BOI) | Behavior on bus-off |
| 4 | Bus-Off Counter | Number of bus-off events |
| 5 | Allocation Information | Choice of master allocation and master's MAC ID |
| 6 | MAC ID Switch Changed | Indicates a switch change since power-up |
| 7 | Baud Rate Switch Changed | Same for baud rate |
| 8 | MAC ID Switch Value | Current switch value |
| 9 | Baud Rate Switch Value | Current switch value |

Attribute numbering as commonly published; verify in the DeviceNet Object definition. [Unverified: attribute list and numbering]

Baud rate selection methods include switches, software (through the DeviceNet Object), and **autobaud**, in which a device that has no configured rate listens on the bus and adopts the rate it detects. Autobaud requires at least one device on the network already communicating at the correct rate.

### Indicators (LEDs)

DeviceNet defines a **Module Status** LED and a **Network Status** LED.

| Network Status LED | Meaning |
| --- | --- |
| Off | Not powered, or not online (duplicate MAC ID check in progress) |
| Flashing green | Online, no connections established |
| Steady green | Online, connections established |
| Flashing red | One or more I/O connections timed out |
| Steady red | Critical link failure (duplicate MAC ID or bus-off) |
| Alternating red/green | Communication faulted, and device received an Identify Communication Faulted request |

| Module Status LED | Meaning |
| --- | --- |
| Off | No power |
| Steady green | Operating normally |
| Flashing green | Standby or device needs commissioning |
| Flashing red | Minor recoverable fault |
| Steady red | Unrecoverable fault |
| Alternating red/green | Self-test |

LED behavior is defined per device class, and some vendors add features. Confirm against the device manual. [Unverified: state-to-pattern mapping may vary by product]

### Installation and Commissioning Practices

**Key Points**

- Decide the data rate first, using the required trunk length and the thick/thin cable mix, and set every node to the same rate.
- Verify termination with the network powered down: expect about 60 Ω between CAN_H and CAN_L.
- Verify continuity and short-free wiring between each conductor pair and to shield.
- Measure V+ to V− at every device or tap under load: it must stay within the device operating range (11 V to 25 V).
- Ground V− and the shield at one point only.
- Assign unique MAC IDs and record them; avoid changing MAC ID switches while powered, because some devices only read them at power-up.
- Keep drop lengths within limits and check the cumulative drop budget for the rate in use.
- Separate DeviceNet cable from high-voltage cables, drives, and motor leads, and cross them at right angles where unavoidable.

#### Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Cable class, lengths, drops, and cumulative drop length against the table for the selected rate |
| 2 | Terminators at both trunk ends, and resistance about 60 Ω |
| 3 | Power supply capacity, voltage drop calculation, single ground point |
| 4 | Address plan: unique MAC IDs, baud rate identical on every node |
| 5 | Power-up: verify Module and Network Status LEDs |
| 6 | Scan the network with the configuration tool, verify each node is listed |
| 7 | Verify EDS registration and configure I/O connections |
| 8 | Record bus load and scan time |

### Diagnostic Tools

| Tool | Use |
| --- | --- |
| Digital multimeter | Termination resistance, bus voltage, power at devices |
| Oscilloscope with CAN decoding | Signal amplitude, edges, reflections, bit timing, error frames |
| DeviceNet analyzer or CAN interface with DeviceNet decoder | Message group, MAC ID, connection set traffic, fragmentation, error frames |
| Configuration software (for example, network configurators from scanner vendors) | Node scan, EDS-based configuration, allocation status |
| Bus health tools (for example, DeviceNet-specific handheld testers) | Bus power, signal quality, and common wiring faults, in a single instrument |

For a raw CAN capture, the DeviceNet identifier formulas above allow decoding by hand. A Linux system with a CAN interface and the can-utils package can monitor a DeviceNet network at a fixed rate.

```bash
sudo ip link set can0 type can bitrate 500000 listen-only on berr-reporting on
sudo ip link set up can0
candump -ta can0
```

Use listen-only mode so the analyzer does not acknowledge frames or influence the network.

### Practical Example: Decoding a CAN Identifier

```python
def decode_devicenet_id(can_id: int):
    """Classify an 11-bit DeviceNet identifier into group, MAC ID, and message ID."""
    if can_id < 0x400:
        msg_id = (can_id >> 6) & 0xF
        mac = can_id & 0x3F
        return ("Group 1", msg_id, mac)
    if can_id < 0x600:
        mac = (can_id >> 3) & 0x3F
        msg_id = can_id & 0x7
        return ("Group 2", msg_id, mac)
    if can_id < 0x7C0:
        msg_id = (can_id >> 6) & 0x7
        mac = can_id & 0x3F
        return ("Group 3", msg_id, mac)
    if can_id < 0x7F0:
        return ("Group 4", can_id & 0x3F, None)
    return ("Invalid", None, None)

for cid in (0x2C5, 0x42B, 0x44C, 0x7C4, 0x745):
    print(hex(cid), decode_devicenet_id(cid))
```

Sample output (illustrative, based on the bit layouts above):

```plaintext
0x2c5 ('Group 1', 11, 5)
0x42b ('Group 2', 3, 5)
0x44c ('Group 2', 4, 9)
0x7c4 ('Group 4', 4, None)
0x745 ('Group 3', 5, 5)
```

Interpretation (using the commonly published assignments): `0x2C5` is a Group 1 message ID 11 from MAC 5, which corresponds to a slave change-of-state or cyclic message. `0x42B` is Group 2 message ID 3 for MAC 5 (a slave explicit response), and `0x44C` is Group 2 message ID 4 for MAC 9 (a master explicit request). The mapping of message IDs to functions depends on the connection set tables in the specification. [Unverified: function mapping]

#### Example: Computing Network Limits

```python
LIMITS = {  # rate: (thick trunk m, thin trunk m, max drop m, cumulative drop m)
    125_000: (500, 100, 6, 156),
    250_000: (250, 100, 6, 78),
    500_000: (100, 100, 6, 39),
}

def check(rate, trunk_m, drops_m, cable="thick"):
    thick, thin, max_drop, cum_drop = LIMITS[rate]
    trunk_limit = thick if cable == "thick" else thin
    issues = []
    if trunk_m > trunk_limit:
        issues.append(f"trunk {trunk_m} m exceeds {trunk_limit} m")
    if any(d > max_drop for d in drops_m):
        issues.append(f"a drop exceeds {max_drop} m")
    if sum(drops_m) > cum_drop:
        issues.append(f"cumulative drop {sum(drops_m)} m exceeds {cum_drop} m")
    return issues or ["within limits"]

print(check(250_000, 180, [3, 4, 5, 6, 2]))
print(check(500_000, 120, [3, 4, 5]))
```

The limit table is illustrative and follows the values cited earlier in this reference. Confirm with the specification and the cable manufacturer's derating data. [Unverified: limit values]

### Troubleshooting

| Symptom | Probable Causes | Actions |
| --- | --- | --- |
| No nodes visible | Wrong data rate, no power on the bus, missing terminators, reversed CAN_H and CAN_L | Check V+ and V−, resistance (about 60 Ω), and rate on every node |
| Some nodes missing | Address conflict, broken drop, node baud rate mismatch, low voltage at far end | Measure voltage at the node, check MAC ID uniqueness, check drop wiring |
| Network Status LED steady red | Duplicate MAC ID or bus-off | Change MAC ID; check wiring, termination, and baud rate |
| Network Status LED flashing red | I/O connection timeout | Check scan configuration, bus load, cable quality, and device power |
| Intermittent errors under load | Voltage drop, shield or ground problems, noise from drives | Recompute the voltage budget, verify single-point ground, re-route cable |
| Errors at 500 kbit/s but not at 125 kbit/s | Length, drop, or reflection issue | Compare against the limits table; shorten drops; correct termination |
| Devices reset randomly | Bus power sag, supply overcurrent limiting | Add a power supply or a power tap; check inrush current |
| Bus-off events increment | Wiring fault, ground offset, wrong bit timing | Inspect common-mode voltage, isolation, connectors, and terminators |
| Slow scan cycle | Many polled slaves at a low rate, fragmentation, heavy explicit traffic | Increase the data rate if length permits, use COS or cyclic, reduce I/O data size |
| Autobaud device does not join | No traffic present to detect | Set the rate manually or start another device first |

**Key Points**

- Physical faults (termination, power, grounding, drop lengths) cause most DeviceNet network problems. [Inference: commonly reported in practice; not quantified here]
- Always verify data rate, MAC ID uniqueness, and bus voltage before investigating software or configuration.
- Compare the trunk and cumulative drop lengths against the table for the data rate in use, rather than assuming a working installation at a lower rate will hold at a higher rate.

### Comparison with Other CAN-Based Protocols

| Aspect | DeviceNet | CANopen | SAE J1939 |
| --- | --- | --- | --- |
| Identifier | 11-bit, message-group structure | 11-bit, function code plus node ID (COB-ID) | 29-bit, priority, PGN, source address |
| Data rates | 125, 250, 500 kbit/s | 10 kbit/s to 1 Mbit/s | 250 or 500 kbit/s |
| Max nodes | 64 | 127 | Up to 253 addresses |
| Bus power in cable | Yes (24 V, five-conductor cable) | Optional (CiA 303-1 defines connector and cable options) | No standard power conductors |
| Application layer | CIP | CANopen object dictionary | J1939 PGN and SPN definitions |
| Device description | EDS | EDS/DCF | J1939 Digital Annex or DBC |

The physical layer requirements, addressing model, and message group identifier scheme are what distinguish DeviceNet from other CAN higher-layer protocols.

### Design Guidelines

**Key Points**

- Use thick cable for the trunk and thin cable for drops when the layout requires long runs or high current.
- Select the lowest data rate that meets the scan time requirement, since it gives the longest trunk and the most tolerance to installation errors.
- Reserve MAC ID 0 for the scanner and assign low MAC IDs to time-critical devices, since lower MAC IDs win arbitration.
- Keep I/O data to 8 bytes or fewer per connection where possible to avoid fragmentation.
- Use COS or cyclic connections for slowly changing data and polling only for devices that need per-scan updates.
- Calculate voltage drop for worst-case current, and add power supplies with proper blocking diodes when needed.
- Ground the network at exactly one point and keep the shield continuous.
- Include spare capacity in power, address space, and bus load for future expansion.
- Document cable lengths, drop lengths, power calculations, and MAC ID assignments as part of the commissioning record.

### Conclusion

The DeviceNet physical layer and data link combine standard CAN signaling with an application-specific media definition: a five-conductor trunk-drop cable that carries data and 24 V power, three fixed data rates with corresponding length limits, a 64-node address space, and strict rules for termination, grounding, and drop lengths. The data link uses classical 11-bit CAN frames whose identifier is partitioned into four message groups so that arbitration prioritizes I/O traffic and supports the Predefined Master/Slave Connection Set, UCMM-based dynamic connections, and offline recovery messages. A duplicate MAC ID check at power-up, a fragmentation protocol for messages longer than 8 bytes, and CAN's built-in fault confinement complete the design. Successful DeviceNet installations depend on respecting the length and power budgets, verifying termination and grounding, choosing addresses and data rates deliberately, and using identifier-level decoding to interpret bus traffic during troubleshooting.

**Related Topics**

- DeviceNet Predefined Master/Slave Connection Set and the Allocate service
- DeviceNet Object (class 0x03) attributes and services
- UCMM and Forward_Open on DeviceNet
- DeviceNet EDS (`[IO_Info]`, `[DeviceNet Class]`) and scanner configuration
- CAN bit timing, oscillator tolerance, and sample point tuning
- DeviceNet power design, bus power taps, and multi-supply topologies
- CIP Safety over DeviceNet
- DeviceNet troubleshooting with analyzers and handheld testers
- Migration paths from DeviceNet to EtherNet/IP