## Automotive Ethernet and In-Vehicle Networks


### Overview

**Automotive Ethernet** is the family of IEEE 802.3 physical layers, IEEE 802.1 bridging and time-sensitive extensions, and higher-layer protocols that adapt switched Ethernet to the electrical, cost, weight, safety, and security constraints of road vehicles. It carries the traffic of an **in-vehicle network (IVN)**, the set of communication links between a vehicle's electronic control units (ECUs), sensors, and actuators.

Vehicles historically used several specialized buses, each with its own wiring, protocol, and tooling:

- **LIN** for low-cost body switches and motors
- **CAN and CAN FD** for powertrain, chassis, and body control
- **FlexRay** for time-triggered chassis functions
- **MOST and LVDS-based links** for infotainment and camera video

Ethernet replaces or supplements these as the vehicle backbone. It provides high bandwidth, a switched topology, IP-based diagnostics and software updates, and one protocol family for control, media, and sensor data.

In Cyber-Physical Systems (CPS) and Industry 4.0, the vehicle is a mobile cyber-physical system with hard real-time control loops, safety integrity requirements, and an external attack surface. The same concepts used in factory networks (deterministic Ethernet, time synchronization, redundancy, segmentation) apply, but with automotive-specific physical layers, a static topology, and cost sensitivity at the scale of millions of units.

### Drivers for Ethernet in Vehicles

| Driver | Explanation |
| --- | --- |
| Sensor bandwidth | Cameras, radar, lidar, and high-definition displays produce data rates far beyond CAN FD's capacity |
| Centralized compute | High-performance computers consume data from many sensors and need a high-bandwidth fabric |
| Software-defined vehicle | Over-the-air updates and service-oriented software need IP networking |
| Diagnostics and flashing | Flashing an ECU image over CAN FD is slow, and over Ethernet it is much faster |
| Cabling cost and weight | A single unshielded twisted pair (UTP) per link can reduce cable cost and weight versus shielded or coaxial alternatives [Unverified: savings figures quoted by industry groups vary by study] |
| Standard ecosystem | Commodity switching, tooling, and security building blocks are reused from IT networking |
| Convergence | Control, media, and diagnostics share one infrastructure with traffic isolation |

**Example**

Uncompressed video bandwidth is $B=W\cdot H\cdot b\cdot f$ for width $W$, height $H$, bits per pixel $b$, and frame rate $f$.

- 1080p at 30 frames/s with 16 bit/pixel (YUV 4:2:2): $1920\times1080\times16\times30\approx 995.3$ Mb/s. This does not fit in a 1 Gb/s link once framing overhead is added.
- 2160p at 30 frames/s with the same format: about 3.98 Gb/s, which needs a multi-gigabit link or compression.

Vehicles therefore either compress video, for example with H.264 or MJPEG at tens of Mb/s, or use multi-gigabit links for raw sensor data.

### Evolution of E/E Architecture

The **electrical/electronic (E/E) architecture** is the arrangement of ECUs, networks, and power distribution in a vehicle. It has moved through four stages.

```mermaid
flowchart LR
    A["Distributed: one ECU per function, many CAN and LIN buses"] --> B["Domain: powertrain, chassis, body, infotainment domain controllers"]
    B --> C["Zonal: zone ECUs by physical location, Ethernet backbone"]
    C --> D["Centralized: few high-performance computers, zonal I/O aggregation"]
```

| Stage | Characteristics | Network implication |
| --- | --- | --- |
| Distributed | Dozens to over a hundred function-specific ECUs | Many separate CAN and LIN buses, a central gateway |
| Domain | Domain controllers aggregate functions | Ethernet backbone between domains, CAN inside domains |
| Zonal | Zone ECUs sit near the physical sensors and actuators, and aggregate their I/O | Ethernet backbone between zones and compute, short local links to I/O |
| Centralized | Few high-performance computers host most software | Multi-gigabit Ethernet backbone, TSN for deterministic traffic |

A **zonal gateway** (zone ECU) is a device that collects signals from nearby sensors and actuators using local buses (CAN FD, LIN, 10BASE-T1S) and forwards them over Ethernet to the central compute. The wiring harness gets shorter because I/O is wired to the nearest zone ECU instead of to a central location.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Zonal In-Vehicle Network Architecture (svg_diagram)</text>
<rect x="270" y="46" width="220" height="56" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Central Compute</text>
<text x="380" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Service-oriented software</text>
<line x1="380" y1="102" x2="380" y2="150" stroke="#15803d" stroke-width="3" />
<line x1="105" y1="150" x2="660" y2="150" stroke="#15803d" stroke-width="3" />
<line x1="105" y1="150" x2="105" y2="200" stroke="#15803d" stroke-width="3" />
<line x1="290" y1="150" x2="290" y2="200" stroke="#15803d" stroke-width="3" />
<line x1="475" y1="150" x2="475" y2="200" stroke="#15803d" stroke-width="3" />
<line x1="660" y1="150" x2="660" y2="200" stroke="#15803d" stroke-width="3" />
<text x="395" y="142" font-family="sans-serif" font-size="11" fill="#15803d">Backbone 1 to 10 Gb/s (1000BASE-T1, multi-gig T1)</text>
<rect x="40" y="200" width="130" height="50" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="105" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Zone ECU 1</text>
<text x="105" y="239" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Zonal gateway</text>
<rect x="225" y="200" width="130" height="50" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="290" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Zone ECU 2</text>
<text x="290" y="239" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Zonal gateway</text>
<rect x="410" y="200" width="130" height="50" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="475" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Zone ECU 3</text>
<text x="475" y="239" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Zonal gateway</text>
<rect x="595" y="200" width="130" height="50" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="660" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Zone ECU 4</text>
<text x="660" y="239" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Zonal gateway</text>
<line x1="105" y1="250" x2="105" y2="310" stroke="#c2410c" stroke-width="2.5" />
<line x1="290" y1="250" x2="290" y2="310" stroke="#c2410c" stroke-width="2.5" />
<line x1="475" y1="250" x2="475" y2="310" stroke="#c2410c" stroke-width="2.5" />
<line x1="660" y1="250" x2="660" y2="310" stroke="#c2410c" stroke-width="2.5" />
<text x="112" y="285" font-family="sans-serif" font-size="11" fill="#c2410c">1000BASE-T1</text>
<text x="297" y="285" font-family="sans-serif" font-size="11" fill="#c2410c">CAN FD / LIN</text>
<text x="482" y="285" font-family="sans-serif" font-size="11" fill="#c2410c">10BASE-T1S</text>
<text x="667" y="285" font-family="sans-serif" font-size="11" fill="#c2410c">100BASE-T1</text>
<rect x="40" y="310" width="130" height="52" rx="6" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="105" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Camera, radar</text>
<text x="105" y="349" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(sensor streams)</text>
<rect x="225" y="310" width="130" height="52" rx="6" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="290" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Body ECUs</text>
<text x="290" y="349" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(door, seat, lamp)</text>
<rect x="410" y="310" width="130" height="52" rx="6" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="475" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sensors, actuators</text>
<text x="475" y="349" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(multidrop bus)</text>
<rect x="595" y="310" width="130" height="52" rx="6" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="660" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Diagnostic port</text>
<text x="660" y="349" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(DoIP), telematics</text>
<text x="380" y="394" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Green: Ethernet backbone. Orange: zonal edge links. Zone ECUs bridge Ethernet, CAN FD, and LIN.</text>
</svg>

### In-Vehicle Network Landscape

| Technology | Nominal bit rate | Max payload per frame | Medium | Typical use |
| --- | --- | --- | --- | --- |
| LIN | up to 20 kb/s | 8 bytes | Single wire | Mirrors, seats, window lifters |
| CAN (classical) | up to 1 Mb/s | 8 bytes | Twisted pair | Powertrain, chassis, body |
| CAN FD | typically up to 5 Mb/s data phase, up to 8 Mb/s in some implementations | 64 bytes | Twisted pair | Powertrain, gateways |
| CAN XL | 10 Mb/s and above | 2048 bytes | Twisted pair | Bridge between CAN FD and Ethernet |
| FlexRay | 10 Mb/s | 254 bytes | Twisted pair | Time-triggered chassis, now declining |
| MOST150 | 150 Mb/s | Stream and packet channels | Optical or electrical | Infotainment, legacy |
| SerDes links (LVDS, GMSL, FPD-Link, ASA Motion Link) | Multi-Gb/s | Pixel and control streams | Coax or shielded pair | Camera and display |
| 10BASE-T1S | 10 Mb/s | 1500 bytes | Single UTP, multidrop | Sensors, actuators, zonal edge |
| 100BASE-T1 | 100 Mb/s | 1500 bytes | Single UTP | ECU links, cameras |
| 1000BASE-T1 | 1 Gb/s | 1500 bytes | Single UTP | Backbone, high-end cameras |
| 2.5/5/10GBASE-T1 | 2.5 to 10 Gb/s | 1500 bytes (jumbo optional) | Single UTP | Backbone, central compute |

[Unverified: CAN XL, CAN FD maximum rates and SerDes technology names and capabilities vary by transceiver and standard edition.]

The technologies coexist. CAN FD and LIN remain dominant for low-cost, safety-proven control and edge I/O. Ethernet takes over the backbone, camera, and software-update paths.

### Automotive Ethernet Physical Layers

Automotive Ethernet departs from the 4-pair (8-wire) commercial Ethernet physical layers. It uses **single-pair** transmission with full-duplex operation on one pair, using hybrid circuits and echo cancellation to separate transmit and receive signals.

#### IEEE 802.3 Standards

| Name | Standard | Rate | Medium and reach | Key features |
| --- | --- | --- | --- | --- |
| 100BASE-T1 | IEEE 802.3bw | 100 Mb/s | 1 UTP, about 15 m link segment | PAM3, full duplex |
| 1000BASE-T1 | IEEE 802.3bp | 1 Gb/s | 1 UTP, about 15 m (Type A), up to 40 m (Type B, higher grade cable) | PAM3, forward error correction |
| 2.5/5/10GBASE-T1 | IEEE 802.3ch | 2.5, 5, 10 Gb/s | 1 UTP, about 15 m | Multi-gig, backbone use |
| 10BASE-T1S | IEEE 802.3cg | 10 Mb/s | Multidrop mixing segment, about 25 m with up to 8 nodes, or point-to-point | PLCA collision avoidance |
| 10BASE-T1L | IEEE 802.3cg | 10 Mb/s | Point-to-point, up to about 1000 m | Long reach for industrial and building use |
| PoDL | IEEE 802.3bu | Not applicable | Same pair as data | Power over data lines |
| 1000BASE-RH | IEEE 802.3bv | 1 Gb/s | Plastic optical fiber | Optical, EMC-immune |
| Higher-speed automotive electrical and optical | IEEE 802.3cy, 802.3cz | 25 Gb/s and multi-gig optical | Shielded pair, optical fiber | [Unverified: scope, rates, and publication status should be checked] |

[Unverified: link segment lengths, node counts, and inline connector limits depend on cable type, connector count, and the specific clause. Check the standard for the exact link segment definitions.]

#### Signaling

- **100BASE-T1** uses **PAM3** (three-level pulse amplitude modulation: levels −1, 0, +1) at about 66.667 MBd. With about 1.5 information bits per ternary symbol, the data rate is:

$$R\approx 66.667\ \text{MBd}\times 1.5\ \text{bit/symbol}=100\ \text{Mb/s}$$

- **1000BASE-T1** uses PAM3 at about 750 MBd. The nominal symbol capacity is about 1125 Mb/s, which carries the 1000 Mb/s MAC stream plus line coding and forward error correction overhead. [Unverified: exact overhead composition]
- **10BASE-T1S** uses a 4B/5B code and differential Manchester-style encoding, at about 12.5 MBd. [Unverified: confirm in IEEE 802.3cg Clause 147]

PAM3 carries $\log_2 3\approx 1.585$ bits per symbol at most, compared with 1 bit per symbol for binary signaling. This lowers the symbol rate and therefore the required channel bandwidth, which helps the EMC behavior over unshielded cable.

#### Cabling and Environment

| Concern | Automotive requirement |
| --- | --- |
| Cable | Unshielded (UTP) or shielded (STP) single twisted pair, nominal 100 Ω differential impedance |
| Connectors | Compact automotive connectors, up to several inline connectors per link |
| Temperature | Operation across wide ranges, typically −40 °C up to 105 °C or higher at the component |
| EMC | Emission and immunity measured according to automotive standards such as CISPR 25 and ISO 11452 |
| Common-mode noise | Common-mode chokes and low-skew pairs reduce conversion of noise to differential signals |
| Lifetime | Vibration, moisture, and corrosion resistance over the vehicle's lifetime |

PHY transceivers commonly provide a **signal quality indicator (SQI)** and **time-domain reflectometry (TDR)** cable diagnostics. SQI reports link margin so degradation can be detected before a link drops. TDR locates opens, shorts, and impedance discontinuities.

#### 10BASE-T1S and PLCA

10BASE-T1S can operate as a **multidrop** bus, where several nodes share one twisted pair. To avoid collisions, the standard defines the **Physical Layer Collision Avoidance (PLCA)** reconciliation sublayer:

- Nodes get fixed IDs from 0 to $N-1$. Node 0 is the coordinator and sends a **beacon** that starts each cycle.
- Each node then has one **transmit opportunity** in ID order. A node with data sends a frame, and a node without data lets its slot expire after a short timeout.
- Access is bounded and deterministic, with no random backoff.

A node sends at most one frame per cycle, so the worst-case cycle length is bounded by the sum of the maximum frame times of all nodes:

$$T_{cycle,max}\approx T_{beacon}+\sum_{n=0}^{N-1}\left(t_{frame,n}+t_{gap}\right)$$

**Example**

Eight nodes each send one frame with 100 bytes of payload. With 42 bytes of framing overhead, each frame takes $142\times8/10^7=113.6\ \mu s$. The cycle is bounded by about $8\times113.6=908.8\ \mu s$ plus the beacon and per-node gaps. A node's worst-case access delay is therefore under about 1 ms. A message that needs a shorter bound requires fewer nodes, smaller frames, or a faster link.

**Key Points**

- 10BASE-T1S replaces the classic CAN bus topology (many nodes on one pair) with an Ethernet-compatible multidrop segment, avoiding a gateway to CAN for simple sensors and actuators.
- PLCA gives bounded access time but a much lower bandwidth than switched point-to-point links. [Inference: it suits small-payload periodic traffic.]

#### Link Roles, Wake-Up, and Power

- **Master and slave roles.** In automotive single-pair PHYs, one end is the master, which provides the reference clock for the link, and the other is the slave. The role is typically configured by hardware strapping or software rather than negotiated. [Unverified: auto-negotiation support differs by speed grade]
- **Sleep and wake-up.** Parked vehicles must draw very little current. The OPEN Alliance TC10 specification defines how a PHY wakes from a wake-up signal or a local wake pin and how switches propagate wake-up to selected ports (partial networking). [Unverified: confirm the specification version used]
- **PoDL (IEEE 802.3bu).** Supplies DC power to a device over the data pair, which removes a separate power wire for small sensors. A coupling network (inductors and capacitors) separates power from data. [Unverified: power classes and voltage ranges should be checked in the standard]

### Network Topology and Switching

Automotive Ethernet networks are **switched**. Each ECU connects point-to-point to a port of an Ethernet switch, which is often integrated inside an ECU (a zone ECU or a gateway).

| Design choice | Typical automotive practice |
| --- | --- |
| Topology | Static, designed offline, usually a tree or a star-of-stars, with some ring or redundant paths for safety-critical links |
| Spanning tree | Usually not run. The topology is engineered to be loop-free [Inference: dynamic reconfiguration protocols add nondeterminism] |
| MAC address table | Often configured statically or learned with limits, to avoid flooding |
| VLANs | Segregate domains (powertrain, ADAS, infotainment, diagnostics) and map traffic to priorities |
| Multicast | Used for service discovery and media. Controlled with static group membership or IGMP snooping |
| Forwarding | Store-and-forward is common, and cut-through is used by some devices for latency |
| Firewalling and ACLs | Switch hardware filters traffic by MAC, VLAN, or IP header to enforce domain boundaries |

The latency of one store-and-forward hop is the sum of frame serialization, processing, and any queuing delay:

$$t_{hop}=\frac{8\,S}{R}+t_{proc}+d_{queue}$$

**Example**

For a 1542 byte frame, serialization takes 123.4 µs at 100 Mb/s, 12.3 µs at 1 Gb/s, and 1.2 µs at 10 Gb/s. A maximum-size, non-preemptable low-priority frame can block a high-priority frame for that time at every hop, which motivates speed upgrades and frame preemption on safety-relevant paths.

### Protocol Stack

```mermaid
flowchart TD
    A["Application: control functions, perception, diagnostics, OTA"] --> B["Service layer: SOME/IP, DDS, DoIP/UDS, XCP, IEEE 1722 AVTP"]
    B --> C["Transport: UDP, TCP, TLS or DTLS"]
    C --> D["Network: IPv4 or IPv6, Service Discovery multicast"]
    D --> E["Link: VLAN 802.1Q, MACsec 802.1AE, TSN shapers, gPTP"]
    E --> F["PHY: 100BASE-T1, 1000BASE-T1, 10BASE-T1S, multi-gig T1"]
```

#### Service-Oriented Communication with SOME/IP

**SOME/IP** (Scalable service-Oriented MiddlewarE over IP) is the protocol standardized by AUTOSAR for service-oriented communication. A **service** is a collection of methods (request/response calls), events (publish/subscribe notifications), and fields (readable and writable attributes). Instead of fixed signals on a bus, ECUs offer and consume services over IP.

The SOME/IP header is 16 bytes:

| Field | Size | Meaning |
| --- | --- | --- |
| Service ID | 16 bits | Identifies the service |
| Method or Event ID | 16 bits | Identifies the method, or the event (high bit set) |
| Length | 32 bits | Bytes following this field (8 bytes of remaining header plus payload) |
| Client ID | 16 bits | Identifies the calling client |
| Session ID | 16 bits | Distinguishes requests from the same client |
| Protocol Version | 8 bits | Fixed at 1 |
| Interface Version | 8 bits | Version of the service interface |
| Message Type | 8 bits | Request `0x00`, request-no-return `0x01`, notification `0x02`, response `0x80`, error `0x81` |
| Return Code | 8 bits | `0x00` means OK |

**SOME/IP Service Discovery (SOME/IP-SD)** lets ECUs find each other at runtime. It uses UDP, commonly port 30490, with multicast. The main entries are:

- `FindService`: a client looks for a service.
- `OfferService`: a server announces a service, with a time-to-live.
- `StopOfferService`: a server withdraws a service.
- `SubscribeEventgroup` and `SubscribeEventgroupAck`: a client subscribes to events.

Offers follow a phased timing scheme (an initial wait, a repetition phase, and a main phase) so that start-up of many ECUs does not flood the network. [Unverified: default timing parameters are configured per project.]

**SOME/IP-TP** segments messages larger than the UDP payload limit, because automotive stacks avoid IP fragmentation. [Inference: IP fragmentation is avoided because it complicates filtering and determinism.]

Other middleware also appears: **DDS** (Data Distribution Service) on high-performance computers, and **MQTT** or HTTP towards cloud services.

#### AUTOSAR Software Platforms

| Platform | Typical ECUs | Ethernet-related elements |
| --- | --- | --- |
| Classic Platform | Real-time, resource-constrained ECUs | Ethernet interface and driver, TCP/IP stack, socket adapter, SOME/IP transformer, service discovery, DoIP, time synchronization (EthTSyn), Secure Onboard Communication (SecOC), end-to-end (E2E) protection |
| Adaptive Platform | High-performance computers on POSIX operating systems | `ara::com` with SOME/IP and DDS bindings, diagnostics, platform health management, persistency, cryptography |

[Unverified: module names and availability vary by AUTOSAR release.]

#### Diagnostics over IP (DoIP)

**DoIP** (Diagnostics over Internet Protocol, ISO 13400) carries the diagnostic protocol **UDS** (Unified Diagnostic Services, ISO 14229) over TCP/IP. It replaces slower CAN-based diagnostics for flashing and reading data.

- UDP port 13400 is used for vehicle discovery, and TCP port 13400 for diagnostic sessions.
- The DoIP header consists of a protocol version, its bitwise inverse, a 16-bit payload type, and a 32-bit payload length.
- A test tool broadcasts a **vehicle identification request** and the vehicle answers with its VIN, logical address, and EID. The tool then opens a TCP connection and sends a **routing activation request**. After activation, UDS requests travel in **diagnostic message** payloads.
- The vehicle usually enables the Ethernet diagnostic port only when an **activation line** signal is present. [Unverified: pin assignment and behavior are manufacturer-specific.]

```mermaid
sequenceDiagram
    participant T as Diagnostic tester
    participant G as DoIP gateway
    participant E as Target ECU
    T->>G: Vehicle identification request via UDP port 13400
    G-->>T: Vehicle announcement with VIN, logical address, EID
    T->>G: TCP connect to port 13400
    T->>G: Routing activation request with tester source address
    G-->>T: Routing activation response, success
    T->>G: Diagnostic message carrying UDS request
    G->>E: UDS request over internal network
    E-->>G: UDS response
    G-->>T: Diagnostic message with UDS response
```

#### Signal Gateways and Legacy Bus Integration

ECUs on CAN and LIN reach Ethernet through a **gateway** that converts between signal-based and service-based communication.

- **Signal-to-service gateway:** receives CAN signals and publishes them as SOME/IP events, and the reverse.
- **Tunneling:** IEEE 1722 defines an **AVTP Control Format (ACF)** to carry CAN and LIN frames inside Ethernet frames, preserving the original frames for a remote bus interface. [Unverified: exact ACF message types]
- **CAN XL** is designed to bridge the gap in payload size between CAN FD and Ethernet. [Inference: it can simplify gateways because large frames map more directly to Ethernet payloads.]

#### Media and Streaming (AVB Heritage)

Audio and video streaming uses IEEE 1722 **AVTP**, which sits over Ethernet's Audio Video Bridging (AVB) mechanisms: gPTP time synchronization and the credit-based shaper. Formats include audio (AAF) and compressed video (CVF, for H.264 and MJPEG). IEEE 1722.1 (AVDECC) enumerates and connects streams. Camera links also use RTP-based streaming or proprietary lightweight protocols. [Unverified: usage varies by vendor]

### Time-Sensitive Networking in Vehicles

**Time-Sensitive Networking (TSN)** is the IEEE 802.1 family of standards that adds bounded latency, time synchronization, and reliability to Ethernet bridges. A TSN stream is a unidirectional flow from a talker to listeners, with declared timing and size requirements.

| Standard | Mechanism | Automotive role |
| --- | --- | --- |
| IEEE 802.1AS (gPTP) | Time synchronization with a profile of IEEE 1588 | Common time for sensor fusion, logging, scheduled traffic |
| IEEE 802.1Qav | Credit-based shaper | Smooths audio and video classes |
| IEEE 802.1Qbv | Time-aware shaper (gate control lists) | Deterministic control traffic |
| IEEE 802.1Qbu, IEEE 802.3br | Frame preemption | Shortens blocking of express traffic |
| IEEE 802.1Qci | Per-stream filtering and policing | Contains faulty or compromised senders |
| IEEE 802.1CB | Frame replication and elimination for reliability (FRER) | Seamless redundancy for safety-relevant streams |
| IEEE 802.1Qcr | Asynchronous traffic shaping | Bounded latency without network-wide schedules |
| IEEE 802.1DG | TSN profile for automotive in-vehicle Ethernet | Selects and constrains the above for vehicles [Unverified: publication status and content should be checked] |

Industrial automation uses a related profile, IEC/IEEE 60802. The automotive profile differs in its static topology, tight cost targets, and safety and security regulation.

**Time-aware shaper refresher.** The **time-aware shaper (TAS)** assigns each egress queue a gate that opens and closes in a repeating schedule. Control traffic gets a protected window in each cycle, in which no other class may transmit. This requires all bridges to share a time base, which is why gPTP accompanies the shaper.

**Synchronization accuracy.** In a chain of bridges, each hop adds time error. A conservative engineering estimate for the error after $n$ hops is:

$$\epsilon_{n}\le n\,\epsilon_{hop}$$

[Inference: this linear bound ignores error-reducing effects such as filtering, and real accumulation depends on the implementation.] Scheduled windows must include a margin for $\epsilon_n$, so the window usable for traffic is smaller than the nominal window.

#### Traffic Classes

A vehicle's traffic mix typically contains classes with distinct requirements. The mapping to 802.1Q Priority Code Point (PCP) values is a design decision, shown here as a common pattern, not a standard assignment. [Unverified]

| Class | Examples | Requirement | Mechanism |
| --- | --- | --- | --- |
| Time synchronization and network control | gPTP, SOME/IP-SD, wake-up | Highest priority, low volume | Strict priority |
| Scheduled control | Chassis, powertrain, steering commands | Bounded latency and jitter | TAS windows, possibly FRER |
| Streaming media | Camera, audio | Bandwidth guarantees, tolerance for small jitter | Credit-based shaper |
| Event traffic | Diagnostics events, notifications | Moderate latency | Priority queue |
| Best effort | Software download, logs, infotainment data | No guarantee | Lowest priority |

### Security

An Ethernet-based vehicle exposes more IP-capable ECUs, external interfaces (cellular, Wi-Fi, USB, the diagnostic port), and cloud connectivity than a pure CAN design. Security needs layered controls.

| Layer | Mechanism | Purpose |
| --- | --- | --- |
| Regulation and process | ISO/SAE 21434, UNECE R155 (cybersecurity management), UNECE R156 (software updates) | Risk management and type-approval requirements |
| Hardware root of trust | Hardware security module, secure boot | Authentic software and protected keys |
| Message authentication | AUTOSAR **SecOC**: a truncated message authentication code plus a freshness value in selected PDUs | Authenticity and replay protection for control messages |
| Link-layer security | **MACsec** (IEEE 802.1AE): hop-by-hop authenticated encryption, commonly AES-GCM | Protects frames on a link, including from physical tap attacks |
| Transport security | TLS and DTLS, IPsec | End-to-end protection across gateways, mandatory for cloud links |
| Network segmentation | VLANs, switch ACLs, firewalls in the gateway | Limits lateral movement between domains |
| Policing | IEEE 802.1Qci | Limits flooding from a compromised sender |
| Diagnostic access control | DoIP activation line, UDS security access, authenticated diagnostic sessions | Protects flashing and calibration |
| Monitoring | Intrusion detection and logging | Detects anomalies, supports updates |

**Trade-offs.**

- Cryptographic processing adds latency and jitter, which must be budgeted. Hardware acceleration is usual at high data rates.
- MACsec protects each link but terminates in every switch, so the switches must be trusted. End-to-end security is still needed above MACsec.
- SecOC authenticators are truncated to save bandwidth. The truncation length trades payload size against the forgery probability, which is roughly $2^{-L}$ for an $L$-bit authenticator. [Inference: it assumes an ideal MAC and ignores replay handling.]

### Functional Safety and Reliability

**ISO 26262** defines functional safety for road vehicles, with Automotive Safety Integrity Levels (ASIL A to D). Safety-related communication over Ethernet uses:

- **End-to-end (E2E) protection:** a CRC, a counter, and a data ID within the application message, detecting corruption, loss, repetition, and misordering independent of the network.
- **Redundancy:** IEEE 802.1CB FRER over disjoint paths, or redundant ring topologies. FRER numbers each frame, sends copies over separate paths, and discards duplicates at the receiver.
- **Freedom from interference:** policing, shaping, and VLAN separation so that a quality-managed (QM) function cannot starve an ASIL function.
- **Diagnostics:** SQI, link-down counters, and watchdog timeouts tied to a safe state.

The residual loss of a two-path replicated stream with independent path loss probabilities $p_1$ and $p_2$ is $p_1 p_2$. Correlated failures, such as a shared power supply, a shared switch, or the same software fault, raise the true value.

### Conformance, Test, and Validation

| Activity | Description |
| --- | --- |
| OPEN Alliance conformance | PHY, switch, and ECU tests (for example TC8 for ECU and switch conformance) [Unverified: specification names and versions] |
| EMC testing | Emissions and immunity to CISPR 25 and ISO 11452 limits |
| Link and cable qualification | Return loss, insertion loss, and mode conversion tests on the channel |
| Protocol analysis | Wireshark has dissectors for SOME/IP, SOME/IP-SD, DoIP, gPTP, and AVTP |
| Latency measurement | Hardware-timestamped capture in line with the network, verified against the computed bounds |
| Interoperability testing | Plug-fests between suppliers for PHYs and stacks |
| Fault injection | Cable disconnect, link flap, frame corruption, and traffic flooding to verify safe states |

### Practical Implementation Examples

#### Linux Configuration

```bash
# Create a VLAN interface for the ADAS domain (VLAN 20) and map socket priority 5 to PCP 5
ip link add link eth0 name eth0.20 type vlan id 20 egress-qos-map 0:0 5:5
ip addr add 10.20.0.11/24 dev eth0.20
ip link set eth0.20 up

# gPTP time synchronization with the automotive profile shipped with linuxptp
# (use the master file on the grandmaster and the slave file on other nodes)
ptp4l -i eth0 -f /etc/linuxptp/automotive-slave.cfg -m

# Capture SOME/IP service discovery and DoIP traffic
tcpdump -i eth0.20 -nn udp port 30490
tcpdump -i eth0 -nn port 13400
```

[Unverified: configuration file paths differ between distributions, and automotive-specific timing parameters are given in the profile files.]

#### SOME/IP Header and Bandwidth Calculator

```python
import struct

def build_someip(service_id, method_id, client_id, session_id, payload,
                 msg_type=0x00, return_code=0x00, proto_ver=1, iface_ver=1):
    length = 8 + len(payload)  # bytes after the Length field
    header = struct.pack(">HHIHHBBBB", service_id, method_id, length,
                         client_id, session_id, proto_ver, iface_ver,
                         msg_type, return_code)
    return header + payload

def parse_someip(raw):
    (service_id, method_id, length, client_id, session_id,
     proto_ver, iface_ver, msg_type, return_code) = struct.unpack(">HHIHHBBBB", raw[:16])
    return {"service": service_id, "method": method_id, "length": length,
            "client": client_id, "session": session_id, "proto": proto_ver,
            "iface": iface_ver, "type": msg_type, "rc": return_code,
            "payload": raw[16:]}

raw = build_someip(0x1234, 0x0001, 0x0001, 0x0042, bytes([1, 2, 3, 4]))
msg = parse_someip(raw)
print("raw:", raw.hex(" ", 4))
print(f"service={msg['service']:#06x} method={msg['method']:#06x} length={msg['length']} "
      f"client={msg['client']:#06x} session={msg['session']:#06x} "
      f"type={msg['type']:#04x} rc={msg['rc']:#04x} payload={msg['payload'].hex()}")

# Bandwidth and latency model
OVERHEAD = 8 + 14 + 4 + 12 + 4   # preamble/SFD, MAC header, FCS, IFG, 802.1Q tag = 42 B
SOMEIP_HDR, UDP_HDR, IP_HDR = 16, 8, 20
MAX_WIRE_BITS = (1500 + OVERHEAD) * 8

def wire_bits(l2_payload):
    return (max(l2_payload, 42) + OVERHEAD) * 8   # 42 B minimum payload with a VLAN tag

flows = [
    ("brake_cmd",     16 + SOMEIP_HDR + UDP_HDR + IP_HDR, 5e-3),
    ("radar_objects", 400 + SOMEIP_HDR + UDP_HDR + IP_HDR, 50e-3),
    ("camera_stream", 1500, 0.5e-3),
]

for name, l2, period in flows:
    print(f"{name:14s} wire {wire_bits(l2) // 8:5d} B  {wire_bits(l2) / period / 1e6:8.3f} Mb/s")

for rate in (100e6, 1e9):
    total = sum(wire_bits(l2) / period for _, l2, period in flows)
    print(f"{rate / 1e6:6.0f} Mb/s: load {total / 1e6:.3f} Mb/s, "
          f"utilization {100 * total / rate:.2f} %")

def worst_latency_us(frame_bits, rate, hops, t_proc=5e-6, cable_m=15):
    t_tx = frame_bits / rate
    t_block = MAX_WIRE_BITS / rate     # one max-size lower-priority frame, no preemption
    t_prop = cable_m * 5e-9
    return hops * (t_tx + t_block + t_proc + t_prop) * 1e6

brake_bits = wire_bits(flows[0][1])
for rate in (100e6, 1e9):
    print(f"brake_cmd, 3 hops at {rate / 1e6:.0f} Mb/s: "
          f"{worst_latency_us(brake_bits, rate, 3):.1f} us")

def raw_video_mbps(w, h, bits_per_pixel, fps):
    return w * h * bits_per_pixel * fps / 1e6

print(f"Raw 1080p30 YUV422: {raw_video_mbps(1920, 1080, 16, 30):.3f} Mb/s")
print(f"Raw 2160p30 YUV422: {raw_video_mbps(3840, 2160, 16, 30):.3f} Mb/s")
```

**Output**

```text
raw: 12340001 0000000c 00010042 01010000 01020304
service=0x1234 method=0x0001 length=12 client=0x0001 session=0x0042 type=0x00 rc=0x00 payload=01020304
brake_cmd      wire   102 B     0.163 Mb/s
radar_objects  wire   486 B     0.078 Mb/s
camera_stream  wire  1542 B    24.672 Mb/s
   100 Mb/s: load 24.913 Mb/s, utilization 24.91 %
  1000 Mb/s: load 24.913 Mb/s, utilization 2.49 %
brake_cmd, 3 hops at 100 Mb/s: 409.8 us
brake_cmd, 3 hops at 1000 Mb/s: 54.7 us
Raw 1080p30 YUV422: 995.328 Mb/s
Raw 2160p30 YUV422: 3981.312 Mb/s
```

**Interpretation**

- The 20-byte SOME/IP message has a Length field of 12: 8 bytes of remaining header plus the 4-byte payload.
- The brake command is a tiny frame, but at 100 Mb/s the 123.4 µs blocking term per hop from a maximum-size best-effort frame dominates its worst-case latency, so the bound is about 410 µs over three hops. The same path at 1 Gb/s gives about 55 µs. Frame preemption or a time-aware window can reduce this further.
- The result ignores interference from other flows of the same priority. A full analysis, for example with network calculus, must add it.
- Mean utilization is low (about 25% at 100 Mb/s) and still does not guarantee latency. Worst-case blocking and burst alignment decide the bound.

### Migration and Design Considerations

| Concern | Guidance |
| --- | --- |
| Choice of link speed | Use 100BASE-T1 for ECU links and moderate sensors, 1000BASE-T1 for backbones and cameras, multi-gig for central compute, 10BASE-T1S for low-rate edge nodes |
| Compression versus bandwidth | Weigh compression latency and quality loss against the cost of a faster link |
| Static design | Define topology, VLANs, priorities, and schedules at design time, and version them with the vehicle software |
| Gateway latency | Include the signal-to-service conversion time and queuing in the end-to-end budget |
| Legacy buses | Keep CAN FD and LIN for cost-optimized nodes behind zone ECUs, and avoid unnecessary migration |
| Variants | Use configuration management for vehicle variants, because options change the set of ECUs and flows |
| Power management | Plan wake-up, partial networking, and the quiescent current of switches and PHYs |
| Thermal limits | High-speed PHYs and switches dissipate significant heat in sealed ECUs |
| Software updates | Segment traffic so that a large download cannot disturb control traffic, and authenticate every image |
| Verification | Validate bounds by measurement under worst-case load, including fault cases and degraded links |
| Lifecycle | Plan for security patches and protocol updates over a vehicle life of 10 to 15 years [Unverified] |

**Key Points**

- Automotive Ethernet adapts Ethernet to vehicles through single-pair PHYs (100BASE-T1, 1000BASE-T1, multi-gig T1, 10BASE-T1S), automotive EMC and temperature limits, and a static, engineered topology.
- Zonal architectures use Ethernet as the backbone between zone ECUs and central compute, with CAN FD, LIN, and 10BASE-T1S at the edge.
- SOME/IP and DDS provide service-oriented communication. DoIP provides diagnostics and flashing. AVTP carries audio and video.
- TSN supplies the real-time mechanisms (gPTP, time-aware shaping, policing, FRER), and latency must be verified as a worst-case bound, not as an average.
- Security combines hardware roots of trust, SecOC, MACsec, TLS, segmentation, and policing, and is regulated by UNECE R155 and R156.
- Functional safety uses E2E protection, redundancy, and freedom from interference between ASIL and QM traffic.

**Conclusion**

Automotive Ethernet turns the vehicle network from a collection of purpose-built buses into a converged, switched, IP-based infrastructure that can carry sensor streams, real-time control, diagnostics, and software updates together. It succeeds through physical layers designed for single-pair cabling in harsh environments, zonal architectures that shorten harnesses, and TSN mechanisms that bound latency. It also brings challenges: worst-case latency analysis, security of an IP-connected vehicle, functional safety assurance, and decade-long lifecycle management. Practical designs mix technologies by cost and need, using CAN FD and LIN at the edge, 10BASE-T1S for simple multidrop nodes, 100/1000BASE-T1 for most links, and multi-gigabit links for the compute backbone.

**Related Topics**

- IEEE 802.1DG TSN profile for automotive in-vehicle Ethernet
- IEEE 802.1AS gPTP and AUTOSAR time synchronization (StbM, EthTSyn)
- Network calculus for in-vehicle latency analysis
- IEEE 802.1CB FRER design for safety-critical streams
- 10BASE-T1S PLCA tuning and OPEN Alliance TC6 MAC-PHY serial interface
- CAN XL and CAN-to-Ethernet gateway design
- SOME/IP and SOME/IP-SD timing configuration
- AUTOSAR Adaptive Platform `ara::com` and DDS bindings
- DoIP and UDS flashing, and over-the-air update architectures
- MACsec, SecOC, and vehicle PKI design
- ISO 26262 E2E protection profiles and freedom from interference
- Automotive SerDes technologies and ASA Motion Link
- IEEE 1722 AVTP for audio and video in vehicles
- Zonal E/E architecture power distribution and wiring harness design