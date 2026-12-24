## LonWorks and LonTalk


### Overview

LonWorks (Local Operating Network) is a control networking platform originally developed by Echelon Corporation in the late 1980s and early 1990s for distributed building, industrial, transportation, and utility control. Its communication protocol is **LonTalk**, standardized as ANSI/CEA-709.1 (also published as EN 14908-1, ISO/IEC 14908-1, and IEEE 1473-L for rail). Related standards cover twisted pair (CEA-709.2/ISO/IEC 14908-2), power line (CEA-709.2 power line signaling, ISO/IEC 14908-3), IP tunneling (CEA-852, ISO/IEC 14908-4), and the network management and Interoperable Self-Installation (ISI) profiles (ISO/IEC 14908-5).

**Key Points**

- LonWorks is a peer-to-peer, event-driven, fully distributed control network with no required master.
- LonTalk implements all seven OSI layers in a single protocol stack, executed on a dedicated processor (Neuron Chip) or a host-based stack.
- Interoperability is defined through **standard network variable types (SNVTs)**, **functional profiles**, and **LonMark** certification.
- Devices are identified physically by a 48-bit **Neuron ID** and logically by a **domain/subnet/node** address.
- Installed base remains large in commercial buildings, street lighting, and transit, but new deployments are increasingly BACnet, Modbus, or IP-based. Product availability and support vary by vendor. [Inference: long-term support depends on individual manufacturers.]

### Historical and Standards Context

| Item | Description |
| --- | --- |
| Creator | Echelon Corporation (founded 1988) |
| Original hardware | Neuron Chip (Motorola and Toshiba silicon), later FT 5000 and Neuron 5000 processors |
| Core protocol | LonTalk, ANSI/CEA-709.1-B |
| IP tunneling | CEA-852 (LonTalk over IP, "LonTalk/IP") |
| International standards | ISO/IEC 14908-1 through 14908-4 (control network protocol family) |
| European standard | EN 14908 series |
| Interoperability body | LonMark International |
| Building automation link | BACnet Annex H defined tunneling of BACnet over LonTalk; usage is uncommon |

### Architecture

#### Layered Protocol Model

LonTalk covers all seven OSI layers, though in a compact form suited to small embedded devices.

| OSI Layer | LonTalk Function |
| --- | --- |
| 7 Application | Network variables, explicit messages, application objects |
| 6 Presentation | Network variable typing, foreign frame support, data interpretation |
| 5 Session | Request/response services |
| 4 Transport | Acknowledged, unacknowledged, repeated, and unacknowledged-repeated delivery; duplicate detection |
| 3 Network | Domain/subnet/node addressing, routing, and group addressing |
| 2 Data Link | Predictive p-persistent CSMA, priority slots, collision avoidance |
| 1 Physical | Twisted pair, power line, RF, fiber, coax, IP (via tunneling) |

```mermaid
flowchart TD
    APP[Application: Network Variables and Explicit Messages] --> PRES[Presentation: SNVT/UNVT Typing]
    PRES --> SESS[Session: Request/Response]
    SESS --> TRANS[Transport: Delivery Services and Duplicate Detection]
    TRANS --> NET[Network: Domain/Subnet/Node Addressing and Routing]
    NET --> DL[Data Link: Predictive p-persistent CSMA]
    DL --> PHY[Physical: TP/FT-10, PL-20, RF, IP-852]
```

#### The Neuron Chip Model

The classic Neuron Chip contains three 8-bit CPUs:

| CPU | Role |
| --- | --- |
| Media access control (MAC) processor | Layers 1 and 2 |
| Network processor | Layers 3 to 6 |
| Application processor | Runs the user application written in Neuron C |

Each chip carries a unique 48-bit **Neuron ID** assigned at manufacture. Later devices (for example the FT 5000 family) offered higher clock speeds, more memory, and a 32-bit core. Host-based implementations (for example the **LonTalk stack on an embedded microprocessor via the ISO/IEC 14908-1 host stack**) let a general-purpose processor run the protocol with a separate transceiver. Specific product families and their availability vary by supplier.

### Addressing

#### Logical Addressing Hierarchy

| Level | Range | Description |
| --- | --- | --- |
| Domain | Up to 2^48 (domain ID length 0, 1, 3, or 6 bytes) | Administrative boundary; devices only communicate within a shared domain |
| Subnet | 1 to 255 per domain | Group of nodes on one channel side of a router |
| Node | 1 to 127 per subnet | Individual device |
| Group | 0 to 255 per domain | Multicast set spanning subnets |
| Broadcast | Subnet-wide or domain-wide | Sent to all nodes in scope |

A domain supports up to about 32385 nodes (255 subnets × 127 nodes). A device can belong to up to two domains, which permits gateways and inter-domain integration.

#### Addressing Formats

| Format | Use |
| --- | --- |
| Neuron ID (48-bit) | Physical unique identity; used during installation and commissioning |
| Subnet/node | Standard unicast addressing |
| Group | Multicast to defined membership |
| Broadcast | All devices on a subnet or domain |
| Unassigned | Device has no configured address until commissioned |

Group membership is limited by acknowledged-service capacity: acknowledged group messaging supports up to 64 members in classic implementations, while unacknowledged has no such limit. [Unverified: exact limits may differ across chip generations and stack versions.]

### Media Access and Physical Layer

#### Predictive p-Persistent CSMA

LonTalk uses **predictive p-persistent CSMA** with optional priority slots:

1. A node with a pending message waits for the channel to be idle.
2. The node picks a random delay slot from a range of $W$ slots, where $W$ is set from an estimate of channel backlog (default $W_{base}=16$).
3. Each node tracks the *predicted* backlog $B$, updated as messages are heard, and scales the randomizing window as:

$$W = B \times W_{base}$$

4. If the channel becomes busy before its slot, the node defers; collisions are detected and retried.

This lets the channel maintain throughput under load without a bus master, at the cost of latency variation. [Inference: latency is non-deterministic and typically unsuitable for hard real-time loops.]

Priority slots reserve a few early slots for high-priority nodes, giving bounded advantage to critical messages.

#### Transceiver and Channel Types

| Channel | Media / Signaling | Typical Rate | Topology | Notes |
| --- | --- | --- | --- | --- |
| **TP/FT-10** | Free-topology twisted pair | 78 kbit/s | Bus, star, loop, or mixed | Most widely deployed; up to 500 m total wire in free topology, longer in bus topology |
| **TP/XF-1250** | Twisted pair, doubly terminated bus | 1.25 Mbit/s | Bus | Used as high-speed backbone, up to about 125 m |
| **TP/RS485** | RS-485 differential | Up to about 39 kbit/s (depends on configuration) | Bus | Legacy option |
| **PL-20** | Power line carrier | Up to about 5.4 kbit/s (PL-20N); varies by band | Existing mains wiring | Requires suitable coupling and band planning |
| **RF** | 900 MHz and other bands | Low kbit/s | Wireless | Vendor specific |
| **IP-852** | LonTalk over UDP/IP | Network-dependent | IP LAN/WAN | Tunneling for backbone use |
| **Fiber / coax** | Vendor transceivers | Varies | Point-to-point or bus | Niche |

**TP/FT-10 wiring limits** (representative; consult transceiver datasheets):

| Topology | Maximum Total Wire | Maximum Node-to-Node | Termination |
| --- | --- | --- | --- |
| Free topology | 500 m | 400 m | One terminator (52.3 ohm) anywhere on segment |
| Doubly terminated bus | 2700 m | n/a | Two terminators (105 ohm each) at bus ends |

Up to 64 nodes per FT-10 channel segment is the usual guideline, extendable by repeaters and routers.

### Channels, Routers, and Topology

A **channel** is a physical segment of shared media. Devices in the same channel hear each other's transmissions. **Routers** join channels and forward messages selectively based on subnet and group tables, while **repeaters** simply extend a channel electrically and forward everything.

| Device | Function | Configuration |
| --- | --- | --- |
| Repeater | Regenerates signal, extends physical limits | None; same subnet on both sides |
| Bridge | Forwards all messages between channels | None; same subnet on both sides |
| Learning router | Learns topology, forwards selectively | Automatic |
| Configured router | Uses explicit routing tables | Set via network management tool |
| Smart router | Filters by subnet and group, reducing traffic | Table-driven |
| IP-852 router | Connects channels across an IP network | Channel membership and IP configuration |

```mermaid
flowchart LR
    subgraph CH1[Channel 1: FT-10 - Subnet 1]
        N1[Node 1.1]
        N2[Node 1.2]
    end
    subgraph CH2[Channel 2: FT-10 - Subnet 2]
        N3[Node 2.1]
        N4[Node 2.2]
    end
    subgraph BB[Backbone: IP-852]
        IPR[IP-852 Router]
    end
    R1[Router A]
    R2[Router B]
    CH1 --- R1
    R1 --- IPR
    IPR --- R2
    R2 --- CH2
```

Design considerations:

- Keep each channel under recommended node counts and traffic loads.
- Place high-traffic groups on the same channel to limit routed traffic.
- Use IP-852 as a backbone rather than long FT-10 runs.

### Application Model: Network Variables and Messaging

#### Network Variables (NVs)

The core LonWorks programming abstraction is the **network variable**, a typed data item that one device outputs and others consume. Applications read and write NVs, and the protocol propagates changes according to **bindings** created during installation.

| Concept | Description |
| --- | --- |
| Output NV (`nvo`) | Value published by a device |
| Input NV (`nvi`) | Value received by a device |
| Binding (connection) | Association of an output NV with one or more input NVs of compatible type |
| Polled NV | Consumer requests the current value on demand |
| Update service | Producer pushes the value, with optional acknowledgment and repetition |

Because binding is configured after the device firmware is built, the same device can be integrated into different systems without recompiling.

#### Standard Types

| Type Family | Meaning |
| --- | --- |
| **SNVT** | Standard Network Variable Type, defined by LonMark (for example `SNVT_temp_p` for temperature) |
| **UNVT** | User-defined network variable type (proprietary) |
| **SCPT** | Standard Configuration Property Type |
| **UCPT** | User-defined configuration property type |
| **SFPT** | Standard Functional Profile Template |

Examples of well-known SNVTs (units per the SNVT master list):

| SNVT | Meaning | Unit / Range Note |
| --- | --- | --- |
| `SNVT_temp_p` | Temperature | Degrees Celsius, 0.01 resolution |
| `SNVT_lev_percent` | Level percentage | Percent, 0.005 resolution |
| `SNVT_switch` | Switch with value and state | Value 0 to 100 percent plus state field |
| `SNVT_count` | Unsigned count | 0 to 65535 |
| `SNVT_occupancy` | Occupancy state | Enumeration |
| `SNVT_hvac_mode` | HVAC mode | Enumeration |

#### Explicit Messages

For data that does not fit NV semantics (file transfer, configuration, diagnostics), applications use **explicit messages** with application-defined codes. Explicit messaging also supports network management commands, foreign-frame encapsulation for other protocols, and the LonTalk **Network Management (NM)** and **Network Diagnostics (ND)** services.

#### Message Delivery Services

| Service | Behavior | Typical Use |
| --- | --- | --- |
| **Acknowledged** | Sender retries until acknowledgment or retry limit | Reliable unicast control |
| **Repeated** | Sender transmits N times without acknowledgment | Group or broadcast where acks are impractical |
| **Unacknowledged** | Single transmission, no reliability | Periodic status updates |
| **Request/Response** | Explicit request with reply payload | Queries, configuration reads |

Duplicate detection at the transport layer discards repeated copies of the same message when retries or repeats occur.

### Functional Profiles and LonMark Interoperability

**LonMark International** defines interoperability guidelines and certifies devices:

- **Functional profiles** group NVs and configuration properties into a standard object (for example a *Space Comfort Controller*, *Lamp Actuator*, *Variable Speed Motor Drive*).
- **Device resource files** (`.XIF` external interface files and resource files) describe a device's NVs, types, and profile membership so tools can bind devices without running them.
- **LonMark certification** verifies conformance to the guidelines, though it does not guarantee application-level equivalence between vendors.

Functional block anatomy:

| Element | Purpose |
| --- | --- |
| Mandatory NVs | Required inputs and outputs of the profile |
| Optional NVs | Additional features |
| Configuration properties | Setpoints, limits, timing parameters stored in the device |
| Manufacturer-specific NVs | Vendor extensions allowed by the profile |

### Network Management and Commissioning

#### Commissioning Lifecycle

```mermaid
flowchart TD
    A[Design: Select Devices and Define Functional Blocks] --> B[Install: Wire Channels and Routers]
    B --> C[Discover: Read Neuron IDs via Service Pin or Query]
    C --> D[Assign: Domain, Subnet, Node Addresses]
    D --> E[Bind: Connect Output NVs to Input NVs]
    E --> F[Configure: Write Configuration Properties]
    F --> G[Test: Verify Values, Alarms, and Traffic]
    G --> H[Operate and Monitor]
```

Key operations:

| Operation | Description |
| --- | --- |
| Service pin | Hardware button (or command) making a node broadcast its Neuron ID for discovery |
| Address assignment | Network management tool sets domain, subnet, and node address |
| Binding | Tool writes address table and NV selector entries so updates route to correct targets |
| Configuration | Tool writes configuration properties (setpoints, delays) |
| Application state | Node can be online, offline, or unconfigured |
| Wink | Test command causing a device to signal (for example flash an LED) for identification |

#### Network Tools

| Tool Class | Purpose | Examples (availability varies) |
| --- | --- | --- |
| Network management tool | Commission and bind devices | LonMaker-style tools, vendor engineering tools |
| Protocol analyzer | Capture and decode LonTalk packets | Analyzer hardware and software, LonScanner-style tools |
| Gateways / integration servers | Expose LON data to other protocols | i.LON-class servers, vendor gateways |
| Development kits | Build devices | Neuron C compilers, host-stack SDKs |

**Self-installation**: ISI (Interoperable Self-Installation, ISO/IEC 14908-5) lets compatible devices form connections automatically without a tool, aimed at consumer and small commercial applications.

### Neuron C Programming Example

Neuron C is an ANSI C derivative with extensions for network variables, timers, events, and I/O. The following is an illustrative temperature-reporting device.

```c
#pragma scheduler_reset

#include <snvt_lev.h>
#include <snvt_temp.h>

// Output network variable: temperature
network output SNVT_temp_p nvoTemp;

// Input network variable: enable flag
network input SNVT_switch nviEnable;

// Configuration property: update interval (seconds)
network input config SNVT_time_sec cpUpdateInterval = 30;

// I/O: analog input on IO_4 (illustrative)
IO_4 input ontime clock(1.0) io_temp;

mtimer repeating report_timer;

when (reset)
{
    report_timer = cpUpdateInterval * 1000;
}

when (timer_expires(report_timer))
{
    if (nviEnable.state == 1)
    {
        // Convert I/O reading to SNVT_temp_p units (0.01 C per count)
        nvoTemp = (SNVT_temp_p)(io_temp / 10);
    }
}

when (nv_update_occurs(nviEnable))
{
    // React immediately when enable changes
    if (nviEnable.state == 0)
    {
        nvoTemp = 0;
    }
}
```

Actual header names, I/O declarations, and unit conversions depend on the compiler version and hardware. The example is conceptual.

### LonTalk over IP (CEA-852)

CEA-852 tunnels LonTalk packets over UDP/IP, allowing IP networks to act as a LON backbone.

| Element | Description |
| --- | --- |
| **IP-852 channel** | Logical channel formed by IP-852 routers or devices |
| **Configuration server** | Distributes the list of member devices |
| **Channel membership** | Lists of IP addresses and ports for peer devices |
| **Encapsulation** | LonTalk packet embedded in a UDP datagram with a CEA-852 header |
| **Time synchronization** | Timestamps limit delayed packets to prevent stale duplicates |
| **Authentication** | Optional MD5-based message authentication in the protocol, considered weak by modern standards |

```text
[ IP header ][ UDP header ][ CEA-852 header ][ LonTalk packet ]
```

Considerations:

- IP latency and jitter affect acknowledged-service timing; tune transaction timers on routed paths.
- Firewalls need rules for the IP-852 UDP port and peer addresses.
- CEA-852 authentication is limited, so segment the traffic with VLANs or VPNs. [Inference: modern deployments should treat IP-852 as unauthenticated unless protected externally.]

### Security

| Feature | Description |
| --- | --- |
| **Classic authentication** | Optional challenge-response using a shared 48-bit key, known to be weak by current standards |
| **Domain separation** | Devices ignore messages from other domains |
| **Physical access** | TP and power line channels are often reachable by anyone with cable access |
| **Service pin exposure** | Physical pin or message can reveal Neuron IDs |
| **Gateway exposure** | Gateways and IP-852 routers can expose LON to IT networks |
| **Later standards** | ISO/IEC 14908 revisions and vendor products add stronger options; deployment varies. [Unverified: adoption of enhanced authentication in field devices is limited.] |

Recommended practice: isolate LON segments, protect IP-852 links with VPNs or dedicated VLANs, restrict access to network management tools, and monitor for unexpected management messages.

### Integration with Other Protocols

| Integration Path | Method | Notes |
| --- | --- | --- |
| LON to BACnet | Gateway or router mapping NVs to BACnet objects | Semantic mapping requires tag or profile tables |
| LON to Modbus | Gateway exposing NVs as registers | Loses type metadata unless documented |
| LON to OPC | OPC server for LonWorks (for example via network interface libraries) | Enables SCADA and historian connectivity |
| LON to web services | Integration server with SOAP/XML or REST interfaces (product dependent) | Common in energy management |
| LON to MQTT | Gateway or edge device publishing NV changes | Requires custom mapping [Inference] |

Mapping considerations:

- Choose a naming convention that preserves functional block and NV names.
- Convert units and scaling explicitly, since SNVT resolution differs from target protocols.
- Decide between polling and subscription-style updates, as NV update rates and bound updates can flood a gateway.

### Performance Considerations

- **Throughput**: at 78 kbit/s, an FT-10 channel supports on the order of tens to a few hundred packets per second depending on packet size, overhead, and collisions. Exact capacity depends on configuration.
- **Packet overhead**: small application payloads (typically up to about 11 bytes for an NV update) plus headers give short packets, and efficiency falls as channels become congested.
- **Loading guideline**: many designers target channel utilization at roughly a third or less of nominal capacity to keep latency acceptable. [Inference: rule of thumb, not a specification.]
- **Heartbeats and send timers**: `send heartbeat` and `throttle` settings limit periodic traffic; poorly tuned values cause floods after power restoration.
- **Bindings**: group-bound acknowledged updates multiply traffic, so use repeated or unacknowledged service for large fan-out.
- **Routers**: place learning or configured routers to keep local traffic off backbones.

A simple channel load estimate:

$$U = \frac{\sum_i (r_i \times t_i)}{1}$$

where $r_i$ is the message rate (messages per second) for source $i$ and $t_i$ is the channel time per message (seconds), including preamble, header, payload, and inter-packet gap. Keeping $U$ well below 1 preserves headroom for bursts.

### Design Guidelines

1. **Partition into channels** by function or location, with routers isolating traffic.
2. **Limit node count** per FT-10 channel to vendor guidance, typically 64 or fewer.
3. **Use correct termination** for the chosen topology; misterminated FT-10 is a leading cause of intermittent errors.
4. **Prefer SNVTs and LonMark profiles** to maximize multi-vendor interoperability.
5. **Reserve address space**: plan subnets and groups for growth and document the assignment scheme.
6. **Tune send and heartbeat timers** to avoid traffic spikes after power loss or reboots.
7. **Back up the network database** (the network management tool database) since it holds bindings and addresses not stored centrally in the field.
8. **Plan for IP-852 security and latency** when using IP as a backbone.
9. **Inventory device firmware and XIF versions** so replacements retain compatible interfaces.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Node unresponsive to commissioning | Wrong domain, node is unconfigured or offline, wiring fault | Verify Neuron ID via service pin, check channel wiring and termination |
| Intermittent messages | Misterminated cable, exceeding topology limits, electrical noise | Inspect termination, measure total wire length, review analyzer error counts |
| Bound NV not updating | Binding missing or wrong, router filtering, service type mismatch | Read address tables, verify router tables, check delivery service |
| High retry counts | Channel congestion, weak signal, collisions | Measure channel loading, examine node count and heartbeat settings |
| Traffic storms after power restore | Simultaneous heartbeats or updates | Stagger timers, use throttle settings |
| IP-852 devices fail to join | Configuration server unreachable, UDP blocked, time skew | Check ports, firewall, and time synchronization |
| Device replacement loses bindings | Neuron ID changed, tool database stale | Use replace-device feature in the management tool, restore address and bindings |

Protocol analyzers decode LonTalk headers, address types, service types, and transaction IDs, which helps separate wiring problems from configuration issues.

### Comparison with BACnet

| Attribute | LonWorks / LonTalk | BACnet |
| --- | --- | --- |
| Model | Network variables and functional profiles | Objects, properties, and services |
| Architecture | Peer-to-peer, event driven, no master required | Client/server over multiple data links |
| Standard | ANSI/CEA-709.1, ISO/IEC 14908-1 | ANSI/ASHRAE 135, ISO 16484-5 |
| Addressing | Domain/subnet/node with 48-bit Neuron ID | Network number plus MAC; device instance |
| Media | FT-10, PL, RF, IP-852 | MS/TP, IP, Ethernet, SC |
| Configuration | Binding by installer tool | Client-side polling, COV, and scheduling |
| Interoperability | LonMark certification, SNVTs | BTL listing, BIBBs, device profiles |
| Security | Limited native options | BACnet/SC with TLS 1.3 |
| Market trend | Installed base large, few new designs | Dominant in new building automation |

### Migration and Lifecycle

Owners of LonWorks systems face choices between maintenance, integration, and replacement.

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| Maintain and extend | Continue using FT-10 devices and tools | Depends on spare parts and tool support |
| Gateway to BACnet or IP | Integrate LON through a gateway or integration server | Fast and low disruption; adds a translation layer |
| IP-852 backbone modernization | Replace legacy backbone with IP-852 routers | Improves scalability; retains field devices |
| Phased device replacement | Swap LON devices for BACnet or other protocol devices during renovations | Cleaner architecture; higher cost and rewiring |
| Full replacement | Remove LON entirely | Highest upfront effort |

Practical steps: export the network database and XIF files, document bindings and functional blocks, identify critical single points such as configuration servers, and build a point mapping table before migration.

### Common Pitfalls

- Exceeding FT-10 wire length or node count limits, or missing terminators.
- Losing the network management database, which makes bindings hard to reconstruct.
- Duplicate or overlapping subnet plans across routers.
- Binding incompatible NV types or relying on UNVTs that other vendors cannot interpret.
- Overusing acknowledged group messaging, causing congestion.
- Leaving all devices at default heartbeat timers, producing post-outage storms.
- Assuming LonMark certification guarantees plug-and-play behavior at the application level.
- Exposing IP-852 or gateways to IT networks without segmentation.
- Ignoring clock or tool version compatibility when replacing devices.

**Conclusion**

LonWorks and LonTalk provide a distributed, peer-to-peer control network in which small typed data items, network variables, are bound between devices over a compact seven-layer protocol running on media from free-topology twisted pair to IP. Its strengths are flexible topology, self-contained device interfaces described by functional profiles, and a mature installed base. Its limitations include modest bandwidth, non-deterministic CSMA timing, weak native security, and a shrinking pool of new products and tools. Effective work with LON systems combines careful channel design, disciplined network database management, secure IP-852 backbones, and clear integration or migration plans. Behavior and limits vary by device, stack version, and vendor, so consult product documentation for specifics.

**Related Topics**

- Neuron C and host-based LonTalk stack development
- LonMark functional profiles and resource files
- FT-10 transceiver wiring and channel design
- IP-852 router configuration and channel management
- LON network management tools and database backup
- ISI (Interoperable Self-Installation)
- LON to BACnet gateway point mapping
- Power line communication (PL-20) network planning
- Security hardening for legacy control networks
- Migrating LonWorks installations to BACnet/SC or IP-based systems