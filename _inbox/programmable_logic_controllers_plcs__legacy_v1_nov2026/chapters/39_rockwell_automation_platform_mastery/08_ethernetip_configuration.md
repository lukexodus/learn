## EtherNet/IP Configuration


### Overview

EtherNet/IP (Ethernet Industrial Protocol) is an industrial application-layer protocol that carries the Common Industrial Protocol (CIP) over standard Ethernet, TCP, and UDP. In Rockwell Automation systems, EtherNet/IP is the primary network for connecting Logix controllers, distributed I/O, drives, HMIs, safety devices, and third-party CIP devices. The ODVA organization maintains the specification.

Configuring EtherNet/IP covers several linked disciplines:

- IP addressing and network design
- Device-level setup (BOOTP/DHCP, hardware switches, embedded web pages, Logix Designer)
- I/O module and adapter configuration in the Logix Designer I/O tree
- Connection parameters such as the Requested Packet Interval (RPI) and connection types
- Controller-to-controller data exchange (produced/consumed tags, explicit messaging)
- Network infrastructure (managed switches, VLANs, IGMP snooping, QoS)
- Redundancy (Device Level Ring, parallel redundancy, linear topologies)
- Diagnostics and security

**Key Points**

- EtherNet/IP uses **TCP port 44818** for explicit (encapsulation) messaging and **UDP port 2222** for implicit (I/O) messaging. Port 44818 is also used over UDP for device discovery (ListIdentity).
- Implicit I/O (Class 1) runs cyclically at the RPI. Explicit messaging (Class 3 and UCMM) runs on demand.
- Every device needs a unique IP address on its subnet. Duplicate IP addresses are among the most common causes of intermittent communication faults.
- Multicast I/O traffic requires IGMP snooping (and a querier) on managed switches, or it floods every port.
- The controller, communication module, and adapter each have finite connection capacity. Plan connection counts before commissioning.
- Behavior, menu names, and defaults vary across Studio 5000 Logix Designer versions, module firmware, and hardware families. Verify against the specific product documentation.

### Protocol Architecture

#### Layered Model

EtherNet/IP places CIP above the standard TCP/IP stack. CIP defines the object model and services; the encapsulation layer maps CIP onto TCP and UDP.

| Layer | Component |
| --- | --- |
| Application | CIP (objects, services, device profiles) |
| Encapsulation | EtherNet/IP encapsulation (commands such as ListIdentity, RegisterSession, SendRRData, SendUnitData) |
| Transport | TCP (explicit), UDP (implicit I/O, discovery) |
| Network | IP (unicast and multicast) |
| Data Link / Physical | Ethernet (IEEE 802.3) |

#### Ports and Traffic Types

| Traffic | Transport | Port | Notes |
| --- | --- | --- | --- |
| Explicit messaging (MSG, RSLinx/FactoryTalk Linx, web access to CIP) | TCP | 44818 | Session-based, unscheduled |
| Implicit I/O (cyclic connected data) | UDP | 2222 | Multicast or unicast, scheduled at the RPI |
| Device discovery (ListIdentity) | UDP/TCP | 44818 | Used by browsing tools |
| Time sync (CIP Sync / IEEE 1588) | UDP | 319, 320 | Used when CIP Sync is enabled |

#### Connection Classes

- **Class 1 (implicit I/O)**: Connected, cyclic, UDP-based, with a sequence count. Used for I/O modules and produced/consumed tags.
- **Class 3 (explicit connected)**: TCP-based request/response, used by connected `MSG` instructions.
- **UCMM (unconnected explicit)**: A one-off request without a persistent connection.

#### Transport Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-label="EtherNet/IP Protocol Stack (svg_diagram)">
<title>EtherNet/IP Protocol Stack (svg_diagram)</title>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">EtherNet/IP Protocol Stack (svg_diagram)</text>
<rect x="60" y="50" width="640" height="46" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">CIP: Objects, Services, Device Profiles</text>
<rect x="60" y="106" width="640" height="46" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="380" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">EtherNet/IP Encapsulation</text>
<rect x="60" y="162" width="310" height="46" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="215" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">TCP 44818</text>
<text x="215" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Explicit messaging</text>
<rect x="390" y="162" width="310" height="46" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="545" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">UDP 2222 / 44818</text>
<text x="545" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Implicit I/O and discovery</text>
<rect x="60" y="218" width="640" height="40" rx="6" fill="#e2e8f0" stroke="#334155" stroke-width="1.5" />
<text x="380" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">IP (unicast / multicast)</text>
<rect x="60" y="266" width="640" height="40" rx="6" fill="#f1f5f9" stroke="#334155" stroke-width="1.5" />
<text x="380" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Ethernet (IEEE 802.3)</text>
</svg>

### IP Addressing and Network Planning

#### Addressing Fundamentals

Each EtherNet/IP device requires:

| Parameter | Purpose |
| --- | --- |
| IP address | Unique identifier on the subnet |
| Subnet mask | Defines the local subnet (for example `255.255.255.0`) |
| Default gateway | Router for traffic leaving the subnet (leave blank or valid if no routing is needed) |
| Hostname / DNS (optional) | Name-based access, where supported |

Rockwell devices typically ship in a factory-default state that depends on the product. Some use BOOTP/DHCP enabled, and others have hardware rotary switches or a preset default address. Confirm in the device manual.

#### Address Planning Guidelines

- Reserve an address block per machine or cell, and document it in a central register.
- Keep controllers, I/O, drives, and HMIs in a predictable pattern (for example, controllers `.1–.20`, I/O adapters `.21–.99`, drives `.100–.149`, HMIs `.150–.199`).
- Avoid `192.168.1.x` defaults when connecting to a corporate network, because default addresses on laptops and consumer routers often collide with it.
- Use a separate subnet or VLAN for the control network, and use a firewall or industrial DMZ between control and enterprise networks.

Subnet sizing follows:

$$N_{hosts} = 2^{(32-p)} - 2$$

where $p$ is the prefix length. A `/24` mask (`255.255.255.0`) gives $2^{8} - 2 = 254$ usable host addresses.

#### Network Address Translation

For machine builders who deliver identical machines with identical internal IP plans, a NAT device (for example a 1:1 NAT router) maps internal machine addresses to unique plant addresses. Note that some features, particularly multicast I/O and certain discovery functions, may need extra consideration across a NAT boundary. [Inference] Unicast I/O connections and explicit messages traverse 1:1 NAT more predictably than multicast.

### Setting Device IP Addresses

#### Methods Overview

| Method | Typical Use | Notes |
| --- | --- | --- |
| Rotary/thumbwheel switches | Last octet, set on the device | Often 001–254; device uses a fixed network prefix. Cycle power after changes |
| BOOTP/DHCP server | Commissioning new devices | Matches device MAC address to an IP. Use a server utility, then disable BOOTP/DHCP afterward |
| FactoryTalk Linx / RSLinx Classic | Browse and set via the Ethernet driver | Available for devices that support CIP-based address setting |
| Logix Designer (module properties) | Sets IP used by the project, and in some cases writes to the device | Behavior depends on module and version |
| Embedded web server | Configure through a browser | Available on many modules and drives |
| Device keypad or HMI | Drives and smart devices | Parameters such as IP, mask, and gateway |
| Rockwell IP address utilities | Initial assignment | Utilities and names change across versions; verify in current documentation |

#### BOOTP/DHCP Workflow

1. Connect the device to the same Layer 2 network as the BOOTP/DHCP server (or ensure the switch forwards the broadcast).
2. Power on a device with BOOTP/DHCP enabled. It broadcasts requests that contain its MAC address.
3. The server matches the MAC address (printed on the device label) and returns an IP address, mask, and gateway.
4. Assign the address in the tool, then **disable BOOTP/DHCP** on the device so the address becomes static and survives a power cycle.

Leaving BOOTP/DHCP enabled on a production device means that if the server changes or is unreachable at boot, the device may come up with a different address or none, so the I/O connection fails.

#### Example Address Plan

**Example**

Scenario: A packaging machine with one controller, two remote I/O adapters, one drive, and one HMI on `192.168.10.0/24`.

| Device | IP Address | Subnet Mask | Gateway |
| --- | --- | --- | --- |
| ControlLogix EtherNet/IP module (slot 2) | `192.168.10.10` | `255.255.255.0` | `192.168.10.1` |
| Remote I/O adapter A | `192.168.10.21` | `255.255.255.0` | `192.168.10.1` |
| Remote I/O adapter B | `192.168.10.22` | `255.255.255.0` | `192.168.10.1` |
| PowerFlex drive | `192.168.10.101` | `255.255.255.0` | `192.168.10.1` |
| HMI | `192.168.10.151` | `255.255.255.0` | `192.168.10.1` |

### Configuring Logix Controllers for EtherNet/IP

#### ControlLogix

ControlLogix controllers use a separate communication module in the chassis (for example, a 1756-EN2T family or 1756-EN4TR module) to reach the Ethernet network. The module sits in the I/O tree under the controller's backplane (`1756 Backplane`).

Setup steps in Studio 5000 Logix Designer:

1. Right-click **1756 Backplane** in the **Controller Organizer** and choose **New Module**.
2. Select the Ethernet module and click **Create**.
3. Enter a **Name**, the **Slot** number, and the **IP address**.
4. Choose the module's **Electronic Keying** setting and the **Revision**.
5. Download the project, then confirm the module status indicators show an established link and a configured network address.

#### CompactLogix

CompactLogix 5370 and 5380 controllers have embedded EtherNet/IP ports. In the I/O tree, the embedded port appears as an Ethernet port entry under the controller, and the IP address is set in the controller's properties (for example, in the **Internet Protocol** tab of **Controller Properties** or the port configuration). Some models have two ports that can operate as a switch in linear or DLR topologies. Others offer dual-IP mode, which separates device-level and enterprise traffic onto two independent addresses. Capabilities vary by controller family, so check the specific model.

#### Dual-IP and Dual-Port Concepts

| Mode | Behavior |
| --- | --- |
| Single IP (linear/DLR) | Both ports act as an embedded switch sharing one IP address |
| Dual IP | Each port has its own IP address and subnet, which isolates device-level and plant networks |

Dual-IP mode is available on some controllers and firmware versions. [Inference] It does not make the controller a router, so traffic is not forwarded between the two ports.

### Adding and Configuring I/O Modules and Adapters

#### Adding an Ethernet I/O Adapter

1. Right-click the Ethernet module (or embedded port) in the I/O tree.
2. Choose **New Module**, and select the adapter or device (for example, a 1734-AENT POINT I/O adapter, a 1738 ArmorPOINT adapter, or a 5000 I/O EtherNet/IP adapter).
3. Enter the **Name**, **IP Address**, and **Module Definition** (revision, electronic keying, and connection type).
4. Under the adapter, add its I/O modules in **slot order** to match the physical layout.

#### Module Definition Parameters

| Parameter | Description |
| --- | --- |
| Series / Revision | Hardware series and firmware revision for keying |
| Electronic Keying | Compatible Module, Exact Match, or Disable Keying |
| Connection | Data, Listen Only, Input Only, or similar options |
| Data Format | Integer, Float, or other module-specific formats |
| Chassis Size (for rack-optimized adapters) | Number of slots |
| Comm Format | Rack Optimization, Direct, or other format |

#### Electronic Keying

Electronic keying compares the module identity in the project with the physical module, using vendor, product type, product code, and major/minor revision.

| Keying Option | Behavior |
| --- | --- |
| Exact Match | All keying attributes must match, including major and minor revision |
| Compatible Module | The physical module can replace a module with the same or higher minor revision, with the same major revision [Inference: some modules follow stricter or looser rules] |
| Disable Keying | No identity checks; risky because an incorrect module may be accepted |

Use **Compatible Module** for most production systems. Use **Exact Match** where regulatory or validation requirements demand it. Avoid **Disable Keying** except for temporary troubleshooting.

#### Communication Format (Rack Optimization vs. Direct)

| Format | Description | Trade-off |
| --- | --- | --- |
| Rack Optimization | The adapter combines data from many modules into one connection | Fewer connections, one RPI for the rack, less per-module diagnostic detail |
| Direct (per module) | One connection per module | Per-module RPI and full module diagnostics, but uses more connections |

Many modern I/O families use a Direct format by default, which gives per-module tags such as `Adapter:3:I` and `Adapter:3:O` and the configuration tag `Adapter:3:C`.

### Requested Packet Interval (RPI)

The RPI is the period at which the controller and the I/O device exchange cyclic data over a Class 1 connection. It is configured per connection (per module, or per rack when Rack Optimization is used).

#### Selecting an RPI

- A lower RPI gives fresher data and higher network and CPU load.
- A higher RPI conserves bandwidth but increases data latency.
- An RPI shorter than the controller's task period gains little for ladder logic that only reads the data once per scan.

Rough guidance (starting points, not rules):

| Application | Typical RPI Range |
| --- | --- |
| General discrete I/O | 10–20 ms |
| Standard analog | 20–100 ms |
| Drives (speed and status) | 10–20 ms |
| Motion (CIP Motion) | Matched to the coordinated system time and set by the motion group |
| Slowly changing/diagnostic data | 100 ms or greater |

[Unverified] These ranges are general field practice and are not guaranteed to suit a particular application. Validate by measuring actual I/O response and network load.

#### Network Load Estimation

For a rough estimate of packets per second on the network from cyclic connections:

$$PPS = \sum_{i=1}^{n} \frac{2 \times 1000}{RPI_i\,(\text{ms})}$$

where $n$ is the number of connections, and the factor of 2 accounts for a producing packet in each direction (input and output). Bandwidth then depends on packet size, which varies by module. Rockwell Automation provides capacity tools for verifying designs, and the estimated numbers from them should be preferred for production planning.

#### Connection Timeout and Watchdog

The connection timeout is derived from the RPI multiplied by a timeout multiplier (and a network-dependent adjustment). If a number of consecutive packets are missed, the connection times out and the module is reported as faulted. Increasing the RPI also lengthens the timeout period.

$$T_{timeout} = RPI \times M_{timeout}$$

where $M_{timeout}$ is the connection timeout multiplier. The default and allowed values depend on the module and software version.

### Unicast vs. Multicast

| Mode | Behavior | Considerations |
| --- | --- | --- |
| Unicast | Producer sends packets directly to each consumer | No IGMP dependency; more bandwidth if several consumers need the same data |
| Multicast | One packet sent to a group address, received by all subscribers | Requires IGMP snooping to avoid flooding; efficient for one-to-many |

Many I/O input connections default to multicast, while newer products and firmware often allow unicast selection through the module's connection settings. Use **unicast** where a single consumer exists, and **multicast** for produced tags with several consumers, with IGMP snooping configured on managed switches.

#### Multicast Address Range

The multicast group addresses are assigned by the producer from an address block. The allocation is controlled in the Ethernet module configuration (the **Advanced** or **Port Configuration** area) in some versions. [Inference] The default allocation hashes the producer's address into the multicast range, so two producers can occasionally share a group address.

### Produced and Consumed Tags

Produced and consumed tags exchange controller data cyclically between Logix controllers without using `MSG` instructions.

#### Rules

- A **produced** tag must have **Controller scope** and a **Produced** type in its Tag Properties.
- The data type must be one that supports produce/consume (DINT, REAL, arrays, and user-defined types built from them; no BOOL tags directly and no strings by default).
- The **consumed** tag in the receiving controller must have the **identical data type** and must refer to the producer controller by its I/O tree entry, with the **Remote Tag Name** matching the produced tag name.
- Each consumer opens a connection to the producer, so the producer's connection count rises with the number of consumers.
- Set the **RPI** in the consumed tag configuration.

#### Setup Example

**Example**

Controller A (producer) tags:

```text
Line_Status : Produced, DINT[10], Max Consumers = 2
```

Controller B (consumer):

1. Add Controller A to the I/O tree under its Ethernet module as a `1756-L8x` or relevant controller entry.
2. Create a tag `From_A_Status` with type `DINT[10]`, **Consumed**, with **Producer** `ControllerA` and **Remote Tag Name** `Line_Status`.
3. Set **RPI** to `20 ms`.

The consumer shows the producer's connection state in the `From_A_Status` connection status members (for example `.ConnectionFaulted`).

#### Produced/Consumed vs. MSG

| Criteria | Produced/Consumed | MSG |
| --- | --- | --- |
| Timing | Scheduled at an RPI | On demand |
| Setup effort | Lower for continuous data | Per-message path and logic |
| Connection use | Continuous | Only while messaging or cached |
| Best for | Interlocks and shared status | Occasional or bulk transfers |

### Connection Capacity Planning

Each communication module, adapter, and controller supports a limited number of simultaneous CIP connections. Exceeding the limit prevents new connections and shows up as a connection resource error.

#### Connection Count Components

- Each Direct I/O module consumes one connection (Rack Optimization groups modules under one).
- Each consumed tag uses one connection on the producer and the consumer.
- Each cached or active connected `MSG` uses a connection.
- Each HMI/SCADA data server or FactoryTalk Linx connection to the controller consumes explicit connections.
- Each drive, scanner, or other target with its own connection adds to the count.

#### Planning Process

```mermaid
flowchart TD
    A[List all devices and connections per controller] --> B[Count I/O, produced/consumed, MSG, HMI/SCADA]
    B --> C[Check totals against controller and module connection limits]
    C --> D{Within limits?}
    D -->|Yes| E[Apply headroom margin and document]
    D -->|No| F[Use Rack Optimization, serialize MSGs, add Ethernet modules, or split controllers]
    F --> B
```

Keep headroom for online edits, future expansion, and temporary tool connections. Typical connection limits are published in the module and controller specifications and vary by model.

### Network Infrastructure

#### Switch Selection

- Use **managed industrial switches** that support IGMP snooping, VLANs, QoS, port mirroring, and SNMP.
- Avoid unmanaged office switches for production I/O, especially with multicast traffic.
- Ensure switches support the required speeds (10/100/1000 Mbps), full duplex, and auto-negotiation.

#### Duplex and Speed

Mismatched duplex settings (one side half-duplex, the other full-duplex) cause collisions, retransmissions, and intermittent timeouts. Either leave both sides on auto-negotiation, or hard-set both sides identically. Verify through the port diagnostics in the module web page or Logix Designer.

#### VLANs

VLANs segment broadcast domains and isolate traffic. Common design patterns:

| VLAN | Purpose |
| --- | --- |
| Control/I/O VLAN | Controllers, I/O, drives |
| Safety VLAN | CIP Safety devices (where segmentation is desired) |
| HMI/Supervisory VLAN | HMIs, SCADA, engineering stations |
| Management VLAN | Switch management and diagnostics |

Routing between VLANs requires a Layer 3 device. Because multicast I/O does not cross routers unless multicast routing is configured, keep I/O producers and consumers on the same VLAN or enable proper multicast routing and TTL settings. The default multicast TTL for EtherNet/IP I/O on some modules is 1, which stops packets at a router. Adjust only after reviewing module documentation.

#### IGMP Snooping and Querier

Without IGMP snooping, a Layer 2 switch floods multicast frames to all ports. With snooping, the switch forwards multicast traffic only to ports that have joined the group. A **querier** (an IGMP router or a switch acting as querier) periodically asks hosts to report group membership; without one, snooping entries can age out and multicast traffic stops.

| Requirement | Detail |
| --- | --- |
| Enable IGMP snooping | On all switches in the control VLAN |
| Provide exactly one querier per VLAN | Typically the core or distribution switch |
| Use consistent IGMP version | Match across devices (commonly IGMPv2 or v3) |

#### Quality of Service (QoS)

EtherNet/IP devices can mark packets with DSCP (Differentiated Services Code Point) values so switches can prioritize I/O above other traffic. Common field practice sets implicit I/O to a higher DSCP value than explicit messaging. Configure QoS consistently on all switches in the path, and [Unverified] confirm the specific DSCP values used by your devices, since defaults depend on the module and firmware revision.

### Network Topologies

#### Star

Each device connects to a central switch. It is simple, scalable, and easy to troubleshoot, but a switch failure takes down every device on it, and each device uses a dedicated cable run.

#### Linear (Daisy Chain)

Devices with embedded dual-port switching connect in a line. It saves cabling and switches, but a break or a power loss in a device can isolate everything downstream. Latency increases with each hop.

#### Device Level Ring (DLR)

DLR is an ODVA-defined single-ring redundancy protocol for EtherNet/IP devices with embedded switch technology. One device acts as the **ring supervisor**, which blocks one of its ports during normal operation to prevent a loop. If the ring breaks, the supervisor unblocks the port and traffic reroutes, typically within a few milliseconds (recovery time depends on ring size and configuration).

| DLR Role | Description |
| --- | --- |
| Active ring supervisor | Controls ring state, sends beacons, and handles faults |
| Backup supervisor | Takes over if the active supervisor fails |
| Ring node | Standard device participating in the ring |

DLR setup notes:

- Enable ring supervisor functionality on at least one device (a capable switch or module), and consider a backup supervisor for resiliency.
- Connect all ring nodes with their two ring ports (not their uplinks).
- Do not mix DLR rings with non-DLR-aware switches inside the ring path.
- Use a ring-capable switch or module to connect the ring to the rest of the network (a redundant gateway design is possible with supported devices).

#### Parallel Redundancy Protocol (PRP)

PRP duplicates traffic over two independent networks (LAN A and LAN B) with no switchover time. Devices need either PRP-capable ports or a RedBox. It suits applications that cannot tolerate any recovery time but costs double the infrastructure.

#### Topology Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Device Level Ring Topology (svg_diagram)">
<title>Device Level Ring Topology (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">Device Level Ring Topology (svg_diagram)</text>
<ellipse cx="380" cy="190" rx="250" ry="120" fill="none" stroke="#334155" stroke-width="3" />
<rect x="320" y="50" width="120" height="48" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Ring Supervisor</text>
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">(blocks one port)</text>
<rect x="570" y="120" width="120" height="44" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="630" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">I/O Adapter A</text>
<rect x="570" y="230" width="120" height="44" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="630" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">PowerFlex Drive</text>
<rect x="320" y="290" width="120" height="44" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="380" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Controller</text>
<rect x="70" y="230" width="120" height="44" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="130" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">I/O Adapter B</text>
<rect x="70" y="120" width="120" height="44" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="130" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">HMI Panel</text>

<text x="380" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">Normal: one supervisor port blocked</text>

<text x="380" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">Fault: supervisor unblocks, traffic reroutes</text>

</svg>

### Module Properties and Diagnostics in Logix Designer

#### Ethernet Module / Port Properties

| Tab | Typical Content |
| --- | --- |
| General | Name, description, slot, IP address |
| Connection | RPI, inhibit, major fault on connection failure |
| Internet Protocol / Port Configuration | IP settings, DNS, domain name, Ethernet link speed and duplex |
| Network | Topology and DLR-related settings |
| Advanced | Multicast and other device-specific settings, where available |
| Module Info | Identity, firmware revision, status |
| Diagnostics | Packet counters, connection statistics |

#### Connection-Related Controls

- **Inhibit Module**: Stops the connection while keeping the module in the project. Useful during maintenance.
- **Major Fault on Controller If Connection Fails While in Run Mode**: A safety net for critical I/O, because a lost connection then faults the controller instead of continuing with stale data. Use deliberately, and not by default.
- **Unicast / Multicast** (where offered): Chooses the transport for the connection.

#### Module Status Tags

For each module, the controller provides connection fault and status data in the module-defined tags. For example:

```text
Rack1_Slot3:I.ConnectionFaulted   // BOOL: 1 if the I/O connection is down
Rack1_Slot3:I.Fault               // Module fault word or bits (module-dependent)
```

Alarm and interlock logic should monitor `ConnectionFaulted` (or the equivalent for the device family) so the process reacts to a lost device.

#### Reading Module Status with GSV

GSV and SSV instructions read and set controller and module object attributes. For example, `GSV` with the `Module` class and a module name returns `EntryStatus`, `FaultCode`, and `FaultInfo` attributes, which make useful inputs for diagnostics and HMI display. Available attributes vary by module type and firmware.

### Web Diagnostics and Tools

Many Rockwell EtherNet/IP modules and drives provide an embedded diagnostics web server. Typical pages show:

- Network settings and link status
- Port speed, duplex, and error counters
- Connection counts and CPU/bandwidth utilization
- DLR status and topology
- Multicast group membership
- Firmware and identity information

Other tools commonly used during configuration and troubleshooting:

| Tool | Use |
| --- | --- |
| FactoryTalk Linx / RSLinx Classic | Browse the network, set up drivers (EtherNet/IP driver or Ethernet Devices driver), update firmware |
| Studio 5000 Logix Designer | Configure the I/O tree, connections, RPI, and view module status |
| Rockwell IP/BOOTP utilities | Assign addresses to new devices |
| Wireshark with an EtherNet/IP and CIP dissector | Packet-level analysis (use a mirrored port) |
| Switch management interfaces | IGMP, VLAN, port statistics, error counters |
| `ping` and `arp` | Basic reachability and duplicate-IP detection |

### Commissioning Procedure

The following workflow outlines typical steps for bringing up a new EtherNet/IP system.

1. **Plan**: Create the IP address plan, connection budget, VLAN layout, and topology drawing.
2. **Prepare the infrastructure**: Configure managed switches (VLANs, IGMP snooping and querier, QoS, DLR if used, port speeds).
3. **Assign IP addresses** to each device, then disable BOOTP/DHCP on devices that were commissioned with it.
4. **Verify the physical layer**: Check link LEDs, cable categories, speed and duplex, and use `ping` to confirm reachability.
5. **Configure the I/O tree** in Logix Designer with matching module definitions, keying, and RPIs.
6. **Download** the project, and verify that each module shows a running connection and no faults.
7. **Verify performance**: Check controller CPU, communication module utilization, and connection counts in diagnostics.
8. **Test faults**: Disconnect cables, power-cycle adapters, and break the DLR ring (if used) to confirm detection and recovery logic.
9. **Document**: Record the final IP plan, firmware revisions, switch configurations, and baseline diagnostic readings.

```mermaid
flowchart LR
    A[Plan addresses and topology] --> B[Configure switches]
    B --> C[Assign device IPs]
    C --> D[Verify link and ping]
    D --> E[Build I/O tree and RPIs]
    E --> F[Download and check connections]
    F --> G[Measure load and test faults]
    G --> H[Document baseline]
```

### Security Considerations

- **Network segmentation**: Separate control networks from enterprise IT with firewalls and an industrial DMZ.
- **Disable unused services**: Turn off unneeded web servers, SNMP, or other services on devices where policy allows.
- **CIP Security**: Supported on newer devices, it provides device authentication, integrity, and encryption for EtherNet/IP communication. Configuration involves certificates and security profiles. Availability depends on device and firmware.
- **Controller security**: Use controller mode-switch positions, source protection, and FactoryTalk Security authorization where applicable.
- **Port and address hardening**: Use switch features such as port security, disabling unused ports, and DHCP snooping where appropriate.
- **Change management**: Control firmware and configuration changes, and keep offline backups of projects and switch configurations.

### Common Problems and Troubleshooting

#### Symptom Table

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Module shows connection fault after download | Wrong IP, keying mismatch, device offline, wrong slot | Verify IP, check keying and revision, confirm device and chassis layout |
| Intermittent connection timeouts | Duplex mismatch, bad cable, duplicate IP, overloaded network | Check port error counters, replace cables, scan for duplicate addresses, reduce RPI load |
| Multicast I/O stops or floods the network | IGMP snooping missing or no querier | Enable snooping and configure a querier |
| Devices unreachable across a router | Wrong gateway, routing, or multicast TTL | Verify gateway settings; keep I/O devices in one subnet or configure multicast routing |
| New device not found by browse tools | Different subnet, switch filtering, driver not configured | Configure a driver for the correct subnet, or set the address from a computer on the same segment |
| High controller CPU after adding I/O | Too many connections at a short RPI | Increase RPI, apply Rack Optimization, or split the load |
| Keying error on replacement module | Module revision incompatible | Use a module with compatible revision or update firmware; avoid defaulting to Disable Keying |
| DLR ring flapping | Faulty node, bad cable, non-DLR switch in the ring | Check ring node status in the diagnostics, inspect connections |
| Duplicate IP warning | Two devices share an address | Find the conflicting device with ARP tables or switch MAC tables and reassign |

#### Duplicate IP Detection

Compare the MAC address in the ARP table with the expected device:

```text
ping 192.168.10.21
arp -a | find "192.168.10.21"
```

If the MAC address does not match the device label, another node holds the address.

#### Diagnostic Flow

```mermaid
flowchart TD
    A[Module or device shows fault] --> B{Link LED and ping OK?}
    B -->|No| C[Check cable, port, switch, power, IP settings]
    B -->|Yes| D{Keying and revision match?}
    D -->|No| E[Correct keying, revision, or replace module]
    D -->|Yes| F{Connection or resource limit reached?}
    F -->|Yes| G[Reduce connections, raise RPI, use Rack Optimization]
    F -->|No| H{Multicast issue suspected?}
    H -->|Yes| I[Check IGMP snooping and querier, or switch to unicast]
    H -->|No| J[Capture packets, check duplex, errors, and duplicate IPs]
```

### Best Practices

- Use static IP addresses on all control devices, and keep an up-to-date address register.
- Disable BOOTP/DHCP on devices after commissioning.
- Use managed industrial switches with IGMP snooping and one querier per VLAN.
- Set unicast connections where there is a single consumer, and reserve multicast for true one-to-many data.
- Choose RPIs based on process needs rather than the lowest value allowed.
- Use **Compatible Module** keying in most production systems.
- Use Rack Optimization where per-module diagnostics are not needed, and Direct connections where they are.
- Monitor `ConnectionFaulted` (or equivalent) tags and alarm on loss of communication.
- Keep firmware revisions of controllers, communication modules, and I/O consistent and documented.
- Test redundancy behavior (DLR or PRP) under real fault conditions before release.
- Segment control networks from IT networks, and use CIP Security where supported.
- Capture baseline diagnostics (CPU, utilization, packet counts) at commissioning so degradation is visible later.

**Conclusion**

Configuring EtherNet/IP combines network engineering and controls engineering. A successful configuration assigns unique static IP addresses, defines the I/O tree with correct keying and RPIs, budgets connections against module and controller limits, and builds the infrastructure (managed switches, IGMP, VLANs, QoS, and a suitable topology) to carry implicit and explicit traffic reliably. Diagnostics, documented baselines, and deliberate security controls complete the work and make faults quicker to locate. Defaults, menu locations, and limits differ by hardware family and software version, so confirm specifics in the documentation for the products in use.

**Related Topics**

- Message Instruction Usage (`MSG`) for explicit messaging
- Produced and Consumed Tags in depth
- CIP Security Configuration and Certificates
- Device Level Ring (DLR) Design and Supervisor Setup
- Parallel Redundancy Protocol (PRP) and High Availability Networks
- IGMP Snooping, VLANs, and QoS Switch Configuration
- CIP Motion and CIP Sync Network Requirements
- FactoryTalk Linx Driver Configuration
- GSV/SSV Instructions for Module and Controller Diagnostics
- Network Capacity Planning and Connection Budgeting
- Wireshark Analysis of EtherNet/IP and CIP Traffic