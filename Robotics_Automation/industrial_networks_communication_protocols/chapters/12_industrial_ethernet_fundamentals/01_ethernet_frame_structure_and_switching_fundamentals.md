## Ethernet Frame Structure and Switching Fundamentals


### Overview

Standard Ethernet, as defined by IEEE 802.3, forms the physical and data-link foundation underlying every industrial Ethernet protocol covered elsewhere in this material — EtherNet/IP, HART-IP, Foundation Fieldbus HSE, and the broader Time-Sensitive Networking extensions discussed in later chapters. Understanding conventional Ethernet's frame structure and switch-based forwarding behavior is a necessary prerequisite before examining how industrial protocols adapt, extend, or impose additional determinism guarantees on top of this foundation, since industrial Ethernet protocols largely inherit standard Ethernet's frame format unchanged and layer their real-time or deterministic behavior above or alongside it rather than replacing it outright.

### Ethernet Frame Structure

An IEEE 802.3 Ethernet frame consists of a fixed set of fields, each serving a distinct addressing, typing, or integrity-checking function:

| Field | Size (bytes) | Purpose |
| --- | --- | --- |
| Preamble | 7 | Alternating 1/0 pattern allowing receiver clock synchronization before the frame proper begins |
| Start Frame Delimiter (SFD) | 1 | Fixed pattern (10101011) marking the start of the actual frame content |
| Destination MAC Address | 6 | Hardware address of the intended recipient (or a multicast/broadcast address) |
| Source MAC Address | 6 | Hardware address of the transmitting device |
| EtherType / Length | 2 | Identifies the encapsulated protocol (e.g., IPv4, IPv6, VLAN tag) or, in older usage, indicates frame payload length |
| Payload (Data) | 46-1500 | The actual encapsulated data; padded to a minimum of 46 bytes if the higher-layer payload is shorter |
| Frame Check Sequence (FCS) | 4 | CRC-32 checksum for detecting transmission errors |

```mermaid
flowchart LR
    A["Preamble<br/>7 bytes"] --> B["SFD<br/>1 byte"]
    B --> C["Dest MAC<br/>6 bytes"]
    C --> D["Src MAC<br/>6 bytes"]
    D --> E["EtherType<br/>2 bytes"]
    E --> F["Payload<br/>46-1500 bytes"]
    F --> G["FCS<br/>4 bytes"]
```

The minimum total frame size (excluding preamble/SFD) is 64 bytes and the maximum is 1518 bytes (1522 with a VLAN tag), constraints that directly influence industrial Ethernet protocol design — a protocol needing to fit its data within a single standard frame must work within this 1500-byte payload ceiling, similar in spirit to how CAN's 8-byte (or CAN FD's 64-byte) payload ceiling shapes CAN-based protocol design, though at a vastly larger scale.

### MAC Addressing

Every Ethernet-connected device possesses a globally unique 48-bit Media Access Control (MAC) address, structured as a 24-bit Organizationally Unique Identifier (OUI) assigned to the manufacturer, followed by a 24-bit device-specific identifier assigned by that manufacturer:

| MAC Address Component | Bits | Content |
| --- | --- | --- |
| OUI (Organizationally Unique Identifier) | 24 | Manufacturer-specific prefix, assigned by IEEE |
| Device Identifier | 24 | Manufacturer-assigned, unique per device within that OUI |

This globally unique addressing scheme is a foundational difference from many industrial fieldbuses covered elsewhere, where addresses (CAN Node-ID, DeviceNet MAC ID, AS-Interface address) are locally significant, small integer values assigned at commissioning time rather than globally unique identifiers burned into the device at manufacture — a distinction with practical implications for network diagnostics and device replacement procedures.

### VLAN Tagging (IEEE 802.1Q)

An optional 4-byte VLAN tag can be inserted between the Source MAC Address and EtherType fields, enabling logical network segmentation (Virtual LANs) and carrying priority information relevant to Quality of Service handling:

| VLAN Tag Sub-field | Size (bits) | Purpose |
| --- | --- | --- |
| Tag Protocol Identifier (TPID) | 16 | Fixed value (0x8100) identifying this as a VLAN tag |
| Priority Code Point (PCP) | 3 | 802.1p priority level (0-7), used for traffic prioritization |
| Drop Eligible Indicator (DEI) | 1 | Marks a frame as eligible for dropping under congestion |
| VLAN Identifier (VID) | 12 | Identifies which VLAN (0-4094) the frame belongs to |

The PCP priority field is particularly significant for industrial Ethernet applications requiring traffic prioritization on shared network infrastructure — real-time control traffic can be tagged with a higher priority value than best-effort traffic (file transfers, diagnostic queries), influencing how switches queue and forward competing frames, a mechanism that later Time-Sensitive Networking standards build upon more extensively.

### Ethernet Switching Fundamentals

Modern Ethernet networks use **switches** rather than the original shared-medium hubs, fundamentally changing the network's collision and bandwidth characteristics. A switch maintains a **MAC address table** (also called a forwarding table or CAM table) mapping which MAC addresses are reachable through which physical port, learned dynamically by observing incoming frames' source addresses:

```mermaid
sequenceDiagram
    participant A as Device A (Port 1)
    participant SW as Switch
    participant B as Device B (Port 2)
    participant C as Device C (Port 3)
    A->>SW: Frame (Source=A, Dest=B)
    SW->>SW: Learn: A is on Port 1<br/>Check table for B's port
    alt B's port known
        SW->>B: Forward frame to Port 2 only
    else B's port unknown
        SW->>B: Flood frame to all ports except Port 1
        SW->>C: (also floods to Port 3)
    end
```

This **learning and forwarding** behavior means a switch, once it has learned a destination's port from prior traffic, delivers a unicast frame only to the specific port where that destination resides, rather than broadcasting it to every connected device as a hub would — a critical distinction for industrial networks, since this selective forwarding prevents unrelated traffic from consuming bandwidth on segments where it is not needed, directly benefiting the bandwidth predictability that real-time industrial applications depend on.

### Full-Duplex Operation and Collision Elimination

Switched Ethernet connections operating in **full-duplex** mode (simultaneous bidirectional transmission on separate physical wire pairs or fiber strands) eliminate the possibility of collisions entirely on that link, since each device has a dedicated, non-shared transmission path to the switch:

| Mode | Collision Possibility | Typical Context |
| --- | --- | --- |
| Half-duplex (legacy, shared medium/hub) | Possible; requires CSMA/CD collision detection and backoff | Largely obsolete in modern installations |
| Full-duplex (switched, point-to-point) | Eliminated | Standard for virtually all modern Ethernet deployments, including industrial Ethernet |

The elimination of collisions in full-duplex switched Ethernet is foundational to industrial Ethernet's viability for real-time control applications: unlike CSMA/CD's inherently probabilistic collision-and-backoff behavior (which cannot guarantee bounded worst-case delivery latency), a full-duplex switched link's point-to-point nature removes this specific source of non-determinism, though switching and queuing delay within the switch itself remains a separate factor that industrial Ethernet protocols and Time-Sensitive Networking standards address through additional mechanisms.

### Switch Forwarding Latency and Store-and-Forward versus Cut-Through

Switches introduce forwarding latency as frames pass through them, with the exact latency depending on the switch's internal forwarding architecture:

| Switching Method | Behavior | Latency Characteristic |
| --- | --- | --- |
| Store-and-Forward | Switch receives the entire frame, validates its FCS checksum, then forwards it | Higher latency (proportional to frame length) but guarantees only valid frames are forwarded |
| Cut-Through | Switch begins forwarding as soon as the destination address is read, before the full frame is received | Lower latency, but a corrupted frame may be partially forwarded before an error is detected |

For industrial Ethernet applications where cumulative latency across multiple switch hops directly affects real-time control loop timing, the choice between store-and-forward and cut-through switching (and the number of switch hops a message must traverse) becomes a meaningful network design consideration, distinct from but complementary to the higher-layer protocol mechanisms (scheduling, prioritization) that industrial Ethernet protocols add on top of standard switching behavior. [Inference: specific latency figures for either switching method depend on the switch hardware, frame size, and network load, and should be evaluated against the specific equipment's datasheet for precise timing budget calculations in a given industrial application.]

### Broadcast and Multicast Handling

| Traffic Type | Destination MAC Pattern | Switch Behavior |
| --- | --- | --- |
| Unicast | Specific device MAC address | Forwarded only to the learned port for that address |
| Multicast | Reserved multicast address range | Forwarded to ports with registered multicast group members (via IGMP snooping) or flooded if group membership is unknown |
| Broadcast | All-1s address (FF:FF:FF:FF:FF:FF) | Flooded to every port on the switch (and, without additional segmentation, every switch in the broadcast domain) |

Multicast handling is particularly relevant to industrial Ethernet protocols using producer-consumer-style data distribution (such as EtherNet/IP's UDP/IP multicast for Implicit Messaging, discussed elsewhere in this material) — without proper multicast management (IGMP snooping) at the switch level, multicast traffic intended for a small subset of consuming devices may instead be flooded network-wide, consuming bandwidth on links where no consumer actually exists and potentially degrading real-time performance on a heavily loaded network.

### Why Standard Ethernet Alone Is Insufficient for Hard Real-Time Control

Despite full-duplex switching's elimination of collisions, standard Ethernet as described here still lacks several properties that hard-real-time industrial control applications require:

| Missing Property | Consequence Without It |
| --- | --- |
| Guaranteed maximum latency bound | Switch queuing delay under variable network load can introduce unpredictable jitter, unsuitable for tightly synchronized motion control |
| Network-wide time synchronization | Without a shared time reference, coordinating simultaneous actions across multiple devices (as ControlNet's Moderator or Foundation Fieldbus's LAS provide) is not natively possible |
| Traffic scheduling / bandwidth reservation | Standard Ethernet forwards traffic on a best-effort basis (with basic priority-based queuing at most via 802.1p); it does not natively guarantee a specific traffic class an assured bandwidth allocation or delivery window |

These gaps are precisely what industrial Ethernet protocols (EtherNet/IP's CIP Motion extensions, PROFINET, EtherCAT) and Time-Sensitive Networking standards address through additional mechanisms layered on top of this standard Ethernet foundation — the frame structure, MAC addressing, and switching fundamentals described here remain unchanged underneath, while scheduling, synchronization, and bandwidth-reservation capabilities are added as extensions or complementary standards rather than replacements.

**Key Points**

- The standard IEEE 802.3 Ethernet frame structure (MAC addressing, EtherType, 1500-byte payload ceiling, CRC-32 FCS) underlies every industrial Ethernet protocol discussed in this material, largely unchanged at the frame-format level.
- Switch-based learning and forwarding, combined with full-duplex operation, eliminates the shared-medium collision problem that constrained legacy hub-based Ethernet, providing a necessary but not sufficient foundation for industrial real-time use.
- VLAN tagging's Priority Code Point field provides basic traffic prioritization capability that more sophisticated industrial Ethernet and Time-Sensitive Networking mechanisms build upon.
- Standard Ethernet alone lacks guaranteed latency bounds, network-wide time synchronization, and bandwidth reservation — the specific gaps that dedicated industrial Ethernet protocols and TSN standards are designed to fill.

### Related Topics

- EtherNet/IP and CIP over Standard Ethernet
- PROFINET Architecture and Real-Time Classes
- EtherCAT Processing-on-the-Fly Architecture
- Time-Sensitive Networking (TSN) and Deterministic Ethernet Scheduling
- HART-IP and Ethernet Integration
- Foundation Fieldbus High Speed Ethernet