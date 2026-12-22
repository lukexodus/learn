## FOUNDATION Fieldbus HSE


### Overview

**FOUNDATION Fieldbus HSE (High Speed Ethernet)** is the Ethernet-based member of the FOUNDATION Fieldbus family, maintained by FieldComm Group. It carries the FF application model, including function blocks, device descriptions, and system management, over standard IEEE 802.3 Ethernet and the IP suite (IP, UDP, and in places TCP). HSE is not a field-level bus. It is the **backbone and integration network** that joins:

- **Linking devices** that bridge to multiple H1 segments, the 31.25 kbit/s intrinsically-safe-capable FF bus for field instruments
- **HSE-native field devices** such as discrete and analog I/O subsystems and controllers
- **Host systems**: operator stations, engineering stations, historians, and asset-management tools
- **Gateways** to other protocols and plant systems

HSE lets a plant run FF control-in-the-field across many H1 segments. It also gives hosts high-speed, standards-based access to every H1 device through the linking devices.

**Key Points**

- HSE reuses commodity Ethernet, with copper, fiber, and managed switches, so the infrastructure is COTS rather than fieldbus-specific.
- HSE is **not intrinsically safe** by itself. Hazardous-area protection is applied at the H1 segments or by installing HSE equipment in rated enclosures or safe areas.
- Three communication models are supported: **Client/Server**, **Publisher/Subscriber**, and **Report Distribution**.
- Redundancy is provided by a **LAN Redundancy** mechanism that uses two independent Ethernet networks.
- Time is distributed with **SNTP**, which supports time-stamped events and cross-segment scheduling alignment.
- HSE is standardized in the IEC 61158 series (Type 5) and appears in IEC 61784-1 as communication profile CP 1/2 of CPF 1.

### Standards and Positioning

| Item | H1 | HSE |
| --- | --- | --- |
| IEC 61158 protocol type | Type 1 | Type 5 |
| IEC 61784-1 profile | CP 1/1 | CP 1/2 |
| Data rate | 31.25 kbit/s | 100 Mbit/s typical (Fast Ethernet); higher rates are product-dependent |
| Topology | Bus, tree, daisy-chain with spurs | Switched star, with ring or dual-LAN options |
| Medium | Shielded twisted pair, bus-powered | Cat5e/Cat6 copper (up to 100 m per link), multimode or single-mode fiber for longer runs |
| Power over the medium | Yes (typically 9–32 V DC) | No (powered separately) |
| Intrinsic safety on the medium | Yes (FISCO/FNICO or entity concept) | Not native |
| Addressing | Node address (per segment) | IP address, device ID, PD Tag |
| Typical role | Instrument-level communication | Controller-to-controller, host-to-linking-device, I/O subsystem integration |

**Note:** Specification numbers, mandatory features, and default parameter values vary between specification editions. Confirm details against the FieldComm Group document set and the product documentation.

### System Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 580" width="760" height="580" font-family="Arial, sans-serif" font-size="12">
<title>HSE Plant Topology with Dual LAN Redundancy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="580" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111">HSE Plant Topology with Dual LAN Redundancy (svg_diagram)</text>
<line x1="105" y1="100" x2="105" y2="172" stroke="#1a5fb4" stroke-width="2" />
<line x1="125" y1="100" x2="125" y2="217" stroke="#26a269" stroke-width="2" />
<line x1="275" y1="100" x2="275" y2="172" stroke="#1a5fb4" stroke-width="2" />
<line x1="295" y1="100" x2="295" y2="217" stroke="#26a269" stroke-width="2" />
<line x1="445" y1="100" x2="445" y2="172" stroke="#1a5fb4" stroke-width="2" />
<line x1="465" y1="100" x2="465" y2="217" stroke="#26a269" stroke-width="2" />
<line x1="615" y1="100" x2="615" y2="172" stroke="#1a5fb4" stroke-width="2" />
<line x1="635" y1="100" x2="635" y2="217" stroke="#26a269" stroke-width="2" />
<line x1="135" y1="172" x2="135" y2="290" stroke="#1a5fb4" stroke-width="2" />
<line x1="155" y1="217" x2="155" y2="290" stroke="#26a269" stroke-width="2" />
<line x1="365" y1="172" x2="365" y2="290" stroke="#1a5fb4" stroke-width="2" />
<line x1="385" y1="217" x2="385" y2="290" stroke="#26a269" stroke-width="2" />
<line x1="595" y1="172" x2="595" y2="290" stroke="#1a5fb4" stroke-width="2" />
<line x1="615" y1="217" x2="615" y2="290" stroke="#26a269" stroke-width="2" />
<rect x="30" y="160" width="700" height="24" rx="4" fill="#dbe8fb" stroke="#1a5fb4" />
<text x="380" y="176" text-anchor="middle" fill="#111">LAN A: managed Ethernet switch(es), 100 Mbit/s</text>
<rect x="30" y="205" width="700" height="24" rx="4" fill="#dcf3e4" stroke="#26a269" />
<text x="380" y="221" text-anchor="middle" fill="#111">LAN B: independent managed Ethernet switch(es), 100 Mbit/s</text>
<rect x="40" y="50" width="150" height="50" rx="6" fill="#f3e8ff" stroke="#333" />
<text x="115" y="72" text-anchor="middle" fill="#111">Engineering</text>
<text x="115" y="88" text-anchor="middle" fill="#111">Station</text>
<rect x="210" y="50" width="150" height="50" rx="6" fill="#f3e8ff" stroke="#333" />
<text x="285" y="72" text-anchor="middle" fill="#111">Operator</text>
<text x="285" y="88" text-anchor="middle" fill="#111">Station</text>
<rect x="380" y="50" width="150" height="50" rx="6" fill="#f3e8ff" stroke="#333" />
<text x="455" y="72" text-anchor="middle" fill="#111">HSE Host /</text>
<text x="455" y="88" text-anchor="middle" fill="#111">Controller</text>
<rect x="550" y="50" width="150" height="50" rx="6" fill="#fff4e0" stroke="#333" />
<text x="625" y="72" text-anchor="middle" fill="#111">SNTP</text>
<text x="625" y="88" text-anchor="middle" fill="#111">Time Server</text>
<rect x="60" y="290" width="170" height="56" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="145" y="313" text-anchor="middle" fill="#111">Linking Device 1</text>
<text x="145" y="331" text-anchor="middle" fill="#111">dual HSE ports + H1 port</text>
<rect x="290" y="290" width="170" height="56" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="375" y="313" text-anchor="middle" fill="#111">Linking Device 2</text>
<text x="375" y="331" text-anchor="middle" fill="#111">dual HSE ports + H1 port</text>
<rect x="520" y="290" width="170" height="56" rx="6" fill="#fff4e0" stroke="#333" />
<text x="605" y="313" text-anchor="middle" fill="#111">HSE Field Device</text>
<text x="605" y="331" text-anchor="middle" fill="#111">(Ethernet-native I/O)</text>
<rect x="30" y="372" width="470" height="190" rx="8" fill="none" stroke="#c01c28" stroke-width="2" stroke-dasharray="8,5" />
<text x="40" y="552" fill="#111">Hazardous area: H1 segments (FISCO / entity concept)</text>
<line x1="145" y1="346" x2="145" y2="430" stroke="#333" stroke-width="2" />
<line x1="60" y1="430" x2="230" y2="430" stroke="#333" stroke-width="4" />
<text x="60" y="420" font-size="11" fill="#111">H1 segment 1</text>
<line x1="100" y1="430" x2="100" y2="470" stroke="#333" stroke-width="2" />
<line x1="190" y1="430" x2="190" y2="470" stroke="#333" stroke-width="2" />
<rect x="60" y="470" width="80" height="44" rx="5" fill="#e6f7e6" stroke="#333" />
<text x="100" y="489" text-anchor="middle" font-size="11" fill="#111">Pressure Tx</text>
<text x="100" y="504" text-anchor="middle" font-size="11" fill="#111">(AI)</text>
<rect x="150" y="470" width="80" height="44" rx="5" fill="#e6f7e6" stroke="#333" />
<text x="190" y="489" text-anchor="middle" font-size="11" fill="#111">Temp Tx</text>
<text x="190" y="504" text-anchor="middle" font-size="11" fill="#111">(AI)</text>
<line x1="375" y1="346" x2="375" y2="430" stroke="#333" stroke-width="2" />
<line x1="290" y1="430" x2="460" y2="430" stroke="#333" stroke-width="4" />
<text x="290" y="420" font-size="11" fill="#111">H1 segment 2</text>
<line x1="330" y1="430" x2="330" y2="470" stroke="#333" stroke-width="2" />
<line x1="420" y1="430" x2="420" y2="470" stroke="#333" stroke-width="2" />
<rect x="290" y="470" width="80" height="44" rx="5" fill="#e6f7e6" stroke="#333" />
<text x="330" y="489" text-anchor="middle" font-size="11" fill="#111">Valve</text>
<text x="330" y="504" text-anchor="middle" font-size="11" fill="#111">(PID + AO)</text>
<rect x="380" y="470" width="80" height="44" rx="5" fill="#e6f7e6" stroke="#333" />
<text x="420" y="489" text-anchor="middle" font-size="11" fill="#111">Flow Tx</text>
<text x="420" y="504" text-anchor="middle" font-size="11" fill="#111">(AI)</text>

<text x="520" y="440" fill="#111" font-weight="bold">Legend</text>

<line x1="520" y1="456" x2="560" y2="456" stroke="`#1a5fb4`" stroke-width="2" />

<text x="568" y="460" fill="#111">LAN A link</text>

<line x1="520" y1="476" x2="560" y2="476" stroke="`#26a269`" stroke-width="2" />

<text x="568" y="480" fill="#111">LAN B link</text>

<line x1="520" y1="496" x2="560" y2="496" stroke="#333" stroke-width="4" />

<text x="568" y="500" fill="#111">H1 fieldbus segment</text>

</svg>

### Device Roles

| Device | Function |
| --- | --- |
| **HSE host** | Engineering, operator, historian, or asset-management application. Uses Client/Server to configure and read devices, and subscribes to published data and reports. |
| **Linking device (LD)** | Bridges one or more H1 segments to HSE. It typically acts as the H1 Link Active Scheduler (LAS) for its segments, publishes H1 data onto HSE, and exposes H1 devices to HSE hosts through the **Field Device Access (FDA)** agent. |
| **HSE field device** | Ethernet-native device, such as a discrete or analog I/O subsystem or a controller, that hosts function blocks directly on HSE. |
| **Gateway** | Maps non-FF protocols into HSE, or maps HSE to enterprise systems. |
| **Ethernet switch / router** | Layer 2/3 infrastructure. Managed, industrial-grade switches are used in practice. |

### Protocol Stack

HSE follows an Ethernet/IP-based stack with FF-specific application services on top.

| Layer | Content |
| --- | --- |
| Application | FF **Fieldbus Message Specification (FMS)** services (Read, Write, Information Report, Event Notification, Get Object Dictionary), function-block application, **FDA** agent |
| Management | **System Management (SM)** agent (device identity, PD Tag, address assignment, time), **Network Management (NM)** agent (statistics and diagnostics) |
| Session / access sublayer | HSE sessions: Client/Server, Publisher/Subscriber, Report Distribution |
| Transport / network | UDP over IP (multicast for publish and report distribution). TCP registrations also exist for the same well-known ports. |
| Redundancy | **LAN Redundancy Entity (LRE)** between the session layer and the two Ethernet interfaces |
| Data link / physical | IEEE 802.3 Ethernet (copper or fiber) |

#### Registered Port Numbers

| Port | IANA name | Typical use |
| --- | --- | --- |
| 1089 | `ff-annunc` | FF annunciation (report distribution) |
| 1090 | `ff-fms` | FF Fieldbus Message Specification |
| 1091 | `ff-sm` | FF System Management |
| 3622 | `ff-lr-port` | FF LAN Redundancy |

These are IANA-registered numbers. Verify them against the current registry and the product documentation, since firewall rules should be derived from the actual product configuration.

### Communication Models

| Model | Direction | Cast | Confirmation | Typical use |
| --- | --- | --- | --- | --- |
| **Client/Server** | Bidirectional | Unicast | Confirmed (request/response) | Configuration, parameter read/write, diagnostics, operator commands, DD-driven access |
| **Publisher/Subscriber** | Unidirectional | Multicast (unicast possible) | Unconfirmed | Cyclic process data between linking devices and controllers (value plus status) |
| **Report Distribution** | Unidirectional | Multicast | Unconfirmed | Alarms, events, and trend reports to hosts |

The three models match the traffic shape. Cyclic process data is unconfirmed and multicast, so one publisher serves many subscribers with no per-subscriber load. Configuration traffic is confirmed and unicast, so every write is acknowledged.

#### Process Data Format

Process values are typically exchanged as a floating-point value with a one-byte status, commonly called **DS-65** (4-byte IEEE 754 float plus 1-byte status). The status carries quality (Good, Uncertain, Bad), substatus, and limit bits. Subscribers use this status for fault propagation, such as freezing outputs or switching to a fail-safe state.

#### Cross-Segment Publish/Subscribe

```mermaid
sequenceDiagram
    participant AI as AI Block on H1 Segment 1
    participant LD1 as Linking Device 1
    participant NET as HSE LAN (multicast)
    participant LD2 as Linking Device 2
    participant PID as PID Block on H1 Segment 2
    AI->>LD1: Scheduled publish of OUT (H1 compel data)
    LD1->>NET: HSE publish (value + status, UDP multicast)
    NET->>LD2: Delivered to subscribing LD
    LD2->>PID: Scheduled republish on H1 Segment 2
    PID->>PID: Execute control algorithm in its macrocycle slot
```

The sequence shows the general intent of cross-segment links. The exact bridging mechanism, including which device hosts the bridging blocks, differs between linking-device products [Inference].

#### Host Access to H1 Devices (FDA)

```mermaid
sequenceDiagram
    participant H as HSE Host
    participant LD as Linking Device (FDA agent)
    participant D as H1 Field Device
    H->>LD: FMS Read request (Client/Server over HSE)
    LD->>D: Equivalent H1 client/server request
    D-->>LD: Parameter value
    LD-->>H: FMS Read response
    Note over LD,D: H1 scheduled traffic continues unaffected
    D-->>LD: Alarm on H1 segment
    LD-->>H: Report Distribution (multicast alarm/event)
```

On H1, acyclic client/server traffic is carried in the unscheduled portion of the macrocycle, so host access does not disturb scheduled loops. The H1 LAS arbitrates this traffic.

### Linking Devices in Detail

A linking device typically provides:

- **H1 interface(s)**: commonly 1, 2, 4, or 8 ports, each acting as an independent segment with its own LAS and macrocycle.
- **HSE interface**: usually two Ethernet ports for dual-LAN redundancy.
- **FDA agent**: translates between HSE Client/Server requests and H1 device access.
- **Publisher/Subscriber bridge**: mirrors H1 published data onto HSE and the reverse.
- **Optional function blocks**: some linking devices host control blocks, so a loop can run in the linking device instead of the field device.

Cross-segment control is the primary reason to use HSE with H1. The following relation gives a conservative worst-case latency for a loop that spans two segments (AI on segment 1, PID and AO on segment 2):

$$T_{worst} \approx T_{mc,1} + T_{LD} + T_{HSE} + T_{mc,2}$$

where $T_{mc,1}$ and $T_{mc,2}$ are the macrocycle periods of the two H1 segments, $T_{LD}$ is the linking-device processing and republish delay, and $T_{HSE}$ is the Ethernet transit time. This is a planning estimate only. Actual latency depends on how the schedules align and on the product implementation.

**Example**

Illustrative values, not vendor data:

- $T_{mc,1} = 500\ \text{ms}$
- $T_{mc,2} = 500\ \text{ms}$
- $T_{LD} = 20\ \text{ms}$
- $T_{HSE} = 1\ \text{ms}$

$$T_{worst} \approx 500 + 20 + 1 + 500 = 1021\ \text{ms}$$

**Output**

The cross-segment loop sees roughly one second of worst-case latency. The H1 macrocycles dominate, not the Ethernet network. Tightening a cross-segment loop means shortening the H1 macrocycles or hosting the control block closer to the instrument. Upgrading the Ethernet switches does not help.

### Function Blocks on HSE

HSE devices host standard FF function blocks (such as AI, AO, DI, DO, PID, and arithmetic blocks) and the **Flexible Function Block (FFB)**. The FFB is a programmable block, commonly programmed with IEC 61131-3 languages, used for discrete, sequential, and hybrid control that fixed standard blocks do not cover. Each block is described by a Device Description and a Capabilities File, so engineering tools configure HSE devices the same way as H1 devices.

### Addressing and System Management

- **Identity.** Every device has a **Device ID** and a **PD Tag** (physical device tag) that are unique on the system.
- **IP addressing.** Each HSE device carries IP address information. In a dual-LAN design, each Ethernet interface sits on its own network. The exact scheme, including whether one or two IP addresses are used per device, is implementation- and edition-dependent [Inference].
- **Assignment.** System Management provides tag and address assignment services, so an engineering tool can find a device by PD Tag and assign its configuration without a pre-existing IP plan.
- **Network Management.** The NM agent exposes statistics such as session counters and redundancy status. Access is SNTP/SNMP-style management-oriented, and the exact mechanism should be verified against the specification edition [Unverified].

**Example**

An illustrative, vendor-neutral plan:

```yaml
# Illustrative only: not a vendor configuration format
plant_hse:
  lan_a: { subnet: 192.168.10.0/24 }
  lan_b: { subnet: 192.168.20.0/24 }
  devices:
    - pd_tag: LD-101
      lan_a_ip: 192.168.10.11
      lan_b_ip: 192.168.20.11
      h1_segments: [SEG-1]
    - pd_tag: LD-102
      lan_a_ip: 192.168.10.12
      lan_b_ip: 192.168.20.12
      h1_segments: [SEG-2]
    - pd_tag: HOST-ENG-01
      lan_a_ip: 192.168.10.101
      lan_b_ip: 192.168.20.101
    - pd_tag: TIME-01
      lan_a_ip: 192.168.10.5
      lan_b_ip: 192.168.20.5
```

### Time Synchronization

HSE distributes time using **SNTP**. Devices synchronize to a designated time server, such as a host or linking device that holds the master clock. Accurate time provides:

- Consistent timestamps for alarms and events across the whole system (sequence-of-events analysis)
- A common time base that linking devices use when they distribute time onto H1 segments
- Alignment of schedules between devices

SNTP gives millisecond-class synchronization on a well-behaved LAN, but it is not a hard-real-time mechanism and is not comparable to IEEE 1588 hardware-assisted synchronization [Inference]. Applications needing sub-millisecond coordination should not rely on it.

### LAN Redundancy

HSE redundancy is built on **two physically independent Ethernet networks** (LAN A and LAN B). Each redundant device has two ports, and the **LAN Redundancy Entity (LRE)** manages them.

```mermaid
flowchart LR
    subgraph DEVX["Device X"]
        APPX["Session / application layer"] --> LREX["LAN Redundancy Entity"]
        LREX --> PAX["Port 1 to LAN A"]
        LREX --> PBX["Port 2 to LAN B"]
    end
    subgraph DEVY["Device Y"]
        APPY["Session / application layer"] --> LREY["LAN Redundancy Entity"]
        LREY --> PAY["Port 1 to LAN A"]
        LREY --> PBY["Port 2 to LAN B"]
    end
    PAX --- SWA["Switch network LAN A"]
    PAY --- SWA
    PBX --- SWB["Switch network LAN B"]
    PBY --- SWB
```

**Operating principle.** Each device periodically sends diagnostic messages and monitors what it receives from every peer on each LAN. It maintains per-peer status and shifts traffic to the healthy LAN if the preferred path stops responding. The session layer above does not see the switchover. Whether time-critical data is sent on both LANs simultaneously or only on the preferred one, the diagnostic interval, and the number of missed messages that triggers failover are implementation- and configuration-dependent [Unverified]. Failover is typically sub-second to a few seconds, depending on those settings.

**Rules for redundant designs:**

- Keep LAN A and LAN B **physically and logically separate**. Bridging them creates loops and broadcast storms and defeats the redundancy.
- Use separate switches, separate power sources, and separate cable routes for the two networks wherever practical.
- Combine with **redundant linking devices** (primary and standby pairs) and redundant hosts so that no single point of failure remains.

Ring protocols such as RSTP or the IEC 62439 family can add resiliency inside one LAN. Their interaction with LRE failover must be validated per product, because two recovery mechanisms acting at once can produce unexpected traffic behavior [Inference].

### Network Design and Capacity Planning

#### Frame Time and Utilization

A frame of $L$ bytes occupies the wire for:

$$t_{frame} = \frac{8L}{R}$$

where $R$ is the link rate in bit/s. Utilization from $N$ cyclic publishers, each sending one frame of $L$ on-wire bytes every $T$ seconds, is:

$$U = \frac{N \cdot L \cdot 8}{T \cdot R}$$

**Example**

Assume the following values:

- $N = 200$ publications
- $T = 0.1\ \text{s}$
- $R = 100 \times 10^{6}\ \text{bit/s}$
- On-wire frame size $L = 128$ bytes, made up of 66 bytes of Ethernet/IP/UDP overhead (preamble and SFD 8, Ethernet header 14, IP header 20, UDP header 8, FCS 4, interframe gap 12) plus an assumed 62 bytes of HSE headers and payload

$$t_{frame} = \frac{8 \cdot 128}{100 \times 10^{6}} = 10.24\ \mu\text{s}$$



$$U = \frac{200 \cdot 128 \cdot 8}{0.1 \cdot 100 \times 10^{6}} = 0.02048 \approx 2.05\%$$

**Output**

A 200-publication system updating every 100 ms uses about 2% of a 100 Mbit/s link. Bandwidth is rarely the limit in an HSE control network. Multicast handling, buffer behavior in switches, and failover design matter more.

#### Design Guidelines

| Topic | Guideline |
| --- | --- |
| Switches | Managed industrial switches with full-duplex links, adequate multicast support, and a documented firmware version |
| Multicast | Enable IGMP snooping and a querier, or confine multicast to a flat VLAN, so cyclic publications are not flooded to every port |
| QoS | Prioritize FF traffic (IEEE 802.1p / DSCP) where the network is shared with other traffic. Better, keep the control network isolated. |
| Broadcast domains | Keep the control VLAN small, and avoid routing multicast control traffic between subnets unless the design requires it |
| Addressing | Use static, documented addresses. Avoid address conflicts between LAN A and LAN B plans. |
| Cabling | Copper to 100 m per link, fiber for longer runs, in noisy areas, or where electrical isolation is needed |
| Wireless | Avoid Wi-Fi in the control path |
| Capacity | Budget for steady-state traffic, alarm bursts, and host polling. Alarm storms stress report distribution. |

### Security Considerations

- Treat the HSE network as an industrial control zone and apply **IEC 62443** concepts: zones, conduits, and controlled boundaries to the enterprise network.
- The base protocol should not be assumed to provide strong cryptographic authentication or encryption in typical deployments [Inference]. Protection is mainly provided by network architecture.
- Segment engineering stations and remote-access paths, restrict switch management interfaces, disable unused ports, and monitor traffic for unexpected sources.
- Derive firewall rules from the actual configured sessions and ports, and review them whenever devices are added.

### Hazardous Area Considerations

HSE equipment and H1 equipment relate to hazardous areas differently:

| Item | Hazardous-area treatment |
| --- | --- |
| H1 field segment | Can be intrinsically safe (FISCO/FNICO or entity concept) with barriers or IS-capable power conditioners and segment protectors |
| Linking device | Normally in the safe area or in a suitably rated enclosure (for example, a Zone 2 / Division 2 installation). Its H1 ports provide the interface to the hazardous-area segment. |
| Ethernet switch / host | Normally in the safe area, or in rated enclosures if placed in the field |
| Ethernet copper into hazardous areas | Requires appropriately certified equipment and installation. It is not intrinsically safe by default. |
| Fiber | Often used to cross zone boundaries, subject to applicable optical-radiation limits (IEC 60079-28) and certification of the equipment at each end |

The practical consequence is that the **boundary between HSE and the hazardous area is the linking device**. The Ethernet network stays in non-hazardous areas or rated enclosures, and the intrinsically safe segment is on the H1 side.

**Ethernet-APL** (Advanced Physical Layer, based on IEEE 802.3cg 10BASE-T1L) is a separate, emerging two-wire Ethernet physical layer for process plants, designed to support intrinsically safe field-level Ethernet. How FF concepts map onto it is outside the scope of the classic HSE backbone described here [Inference].

### Engineering and Commissioning Workflow

1. **Plan the network.** Define LAN A/B subnets, VLANs, multicast approach, and the address plan.
2. **Install and test infrastructure.** Verify links, switch configuration, redundancy isolation, and SNTP reachability.
3. **Assign identity.** Set PD Tags and addresses for linking devices and HSE devices through System Management or vendor tools.
4. **Load descriptions.** Install the Device Descriptions and Capabilities Files for each device and revision into the engineering tool.
5. **Configure H1 segments.** Set up LAS, macrocycles, and scheduled communication on each segment.
6. **Define links.** Configure function-block links, including cross-segment publisher/subscriber links across HSE.
7. **Download and verify.** Download the configuration, check block modes and status, confirm that published data is received with Good status.
8. **Test redundancy.** Fail LAN A, then LAN B, and a primary linking device, and confirm control continuity.
9. **Document.** Record addresses, versions, switch configurations, and test results.

### Troubleshooting

| Symptom | Likely Cause | Typical Resolution |
| --- | --- | --- |
| Host cannot find a linking device | Wrong subnet or VLAN, address conflict, firewall blocking FF ports | Verify address plan, VLAN membership, and port filtering |
| Subscriber shows Bad or stale status | Multicast filtered or mis-snooped, publisher not running, congestion | Check IGMP snooping and querier, publisher mode, and switch counters |
| Intermittent loss across segments | Misaligned schedules, overloaded linking device, link flapping | Review macrocycles, linking-device load, and physical links |
| Redundancy never switches, or flaps | LAN A and LAN B bridged, mismatched diagnostic settings | Separate the LANs, and align LRE settings across devices |
| Wrong alarm timestamps | SNTP source unreachable or drifting | Restore time server reachability and verify time-master configuration |
| Broadcast or multicast storm | Network loop, bridged redundant LANs | Remove loops and verify spanning-tree or ring configuration |
| Device unknown to the engineering tool | Missing Device Description or Capabilities File for that revision | Install the matching files |

**Note:** Behavior varies by product, firmware version, and specification edition.

### Best Practices

- Keep LAN A and LAN B strictly independent, including power and routing.
- Standardize on a small set of validated switch models and firmware versions.
- Isolate the control network, and place a controlled boundary between it and the enterprise network.
- Document every multicast group, port, and address so firewall and switch rules can be audited.
- Test failover during factory acceptance and again after commissioning.
- Match engineering effort to the loop: keep fast, safety-relevant loops within one H1 segment or one linking device where possible, and use cross-segment links for non-critical coordination.
- Version-control device descriptions and configuration files, and manage changes formally.

**Conclusion**

FOUNDATION Fieldbus HSE extends the FF application model onto switched Ethernet. It joins H1 segments, I/O subsystems, controllers, and hosts into one system. Client/Server, Publisher/Subscriber, and Report Distribution cover configuration, cyclic data, and event traffic respectively. Dual-LAN redundancy, SNTP time, and system and network management complete the architecture. HSE itself stays outside the hazardous area, and the linking device is the boundary between the Ethernet backbone and the intrinsically safe H1 segments. Careful network separation, multicast control, and redundancy testing determine whether an HSE installation performs reliably.

**Related Topics**

- FOUNDATION Fieldbus H1 physical layer, FISCO, and FNICO
- Link Active Scheduler, macrocycles, and scheduled communication
- Linking device architecture and redundant linking devices
- FF function blocks and the Flexible Function Block (IEC 61131-3)
- Device Descriptions and Capabilities Files
- IEC 62443 zone and conduit design for control networks
- Ethernet redundancy protocols (RSTP, IEC 62439, PRP/HSR) and interaction with LAN redundancy
- Ethernet-APL and intrinsically safe field-level Ethernet
- FieldComm Group device registration and interoperability testing