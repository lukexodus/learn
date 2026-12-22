## Industrial Firewalls and Gateways


### Introduction and Motivation

In Cyber-Physical Systems (CPS) and Industry 4.0 environments, Operational Technology (OT) such as PLCs, RTUs, drives, HMIs, and safety controllers exchanges data with Information Technology (IT) systems such as ERP, analytics platforms, and cloud services. Two classes of devices mediate this exchange.

- **Industrial firewalls** enforce which devices may talk to which, over which protocols, in which direction. They can also inspect industrial protocol content.
- **Gateways** translate, aggregate, relay, or one-way-replicate data between networks and protocols. They include protocol converters, IIoT edge gateways, remote access gateways, and unidirectional gateways (data diodes).

Industrial deployments differ from enterprise ones in ways that shape product selection and configuration:

- **Availability and safety first:** A false-positive block can stop a process. A firewall reboot can trip a production line.
- **Harsh environments:** Cabinets, outdoor enclosures, substations, and vehicles impose temperature, vibration, EMC, and power constraints.
- **Long lifecycles and weak protocols:** Controllers run for decades, and many industrial protocols (Modbus/TCP, DNP3, S7comm, classic EtherNet/IP) lack authentication and encryption, so the network boundary compensates for endpoints that cannot protect themselves.
- **Determinism:** Cyclic I/O traffic may tolerate only milliseconds of delay or interruption. Some traffic is Layer 2 only.
- **Brownfield constraints:** IP addresses are often hard-coded, and changes require revalidation.

This topic covers the architecture, deployment modes, inspection capabilities, performance and availability engineering, rule design, gateway security, and operations of industrial firewalls and gateways.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Industrial firewall** | A network security device built for OT use. It typically has a ruggedized form factor, supports industrial protocol inspection, and offers OT-friendly deployment modes such as transparent bridging. |
| **Stateful inspection** | Tracking the state of each connection or flow (for example, TCP handshake, UDP pseudo-sessions) so that return traffic is permitted only for flows that were allowed in the originating direction. |
| **Deep Packet Inspection (DPI)** | Parsing application-layer payloads, such as industrial protocol function codes, rather than only IP addresses and ports. |
| **Allow-list (default deny)** | A policy model in which only explicitly described traffic is permitted and everything else is dropped. |
| **Zone (IEC 62443)** | A grouping of assets with common security requirements. |
| **Conduit (IEC 62443)** | A defined communication path between zones, with its own security controls. Firewalls and gateways are the usual enforcement points for conduits. |
| **Purdue Model** | A hierarchical reference architecture that arranges systems from the physical process (Level 0) through control (Levels 1 to 2), operations (Level 3), and business (Levels 4 to 5). |
| **Industrial DMZ (IDMZ)** | A buffer network, commonly at Purdue Level 3.5, where IT/OT data exchange is brokered so that no session passes directly between IT and OT. |
| **Transparent (bridge) mode** | The firewall forwards Ethernet frames at Layer 2 with no IP renumbering, acting as a "bump in the wire". |
| **Routed mode** | The firewall acts as a Layer 3 hop between subnets and requires distinct addressing per interface. |
| **NAT / 1:1 NAT** | Address translation. In OT, 1:1 NAT is commonly used to integrate identically addressed machines or skids into a plant network. |
| **Protocol gateway** | A device that converts between protocols or media (for example, Modbus RTU to Modbus/TCP, or Modbus to OPC UA). |
| **Edge gateway** | A device near the process that collects, normalizes, filters, and publishes data to higher tiers (for example, over MQTT or OPC UA). |
| **Unidirectional gateway (data diode)** | A hardware-enforced one-way link, typically with an optical transmit-only path on one side and receive-only on the other. |
| **Fail-open / fail-closed** | The behavior of an inline device when it loses power or its inspection engine fails. Fail-open passes traffic uninspected. Fail-closed blocks it. |
| **Bump-in-the-wire** | A small security appliance placed directly in front of a single controller or machine to protect it without changing the device. |

### Taxonomy: Firewalls

#### Generations of Firewall Technology

| Type | Operates At | Strengths | Limitations in OT |
| --- | --- | --- | --- |
| **Stateless packet filter / ACL** | L3 to L4 | Very fast, simple, deterministic | No connection awareness, so return traffic and UDP need broad rules. No payload visibility. |
| **Stateful firewall** | L3 to L4 | Connection tracking, tight return-path control | Cannot distinguish a Modbus read from a Modbus write on the same port. |
| **Application-aware / industrial firewall** | L3 to L7 | Parses industrial protocols, enforces function-code or service allow-lists, can handle protocols with dynamic ports | Higher latency and cost, requires protocol-parser coverage, and encrypted protocols limit visibility. |
| **Next-Generation Firewall (NGFW)** | L3 to L7 | User and application identity, IPS, TLS inspection, threat intelligence | Enterprise-oriented. ICS protocol coverage and ruggedization vary by model. |
| **IPS (inline) / IDS (passive)** | L2 to L7 | Signature and anomaly detection | Passive sensors do not enforce. Inline IPS must be sized and tested for fail behavior. |
| **Host-based / microsegmentation firewall** | L3 to L7 at the endpoint | Per-asset policy | Many OT endpoints (PLCs) cannot run agents, so a bump-in-the-wire appliance is often used instead. |

#### Industrial Hardware Characteristics

Typical (not universal) characteristics of ruggedized industrial firewalls:

- Fanless, DIN-rail or rack mount, wide operating temperature range (commonly extended ranges such as -40 to +75 °C, model-dependent).
- Redundant DC power inputs, relay (alarm) outputs, and sometimes bypass relays.
- Copper and fiber (SFP) ports, with optional cellular, serial, or Wi-Fi interfaces.
- Compliance profiles that depend on the vertical: IEC 61850-3 and IEEE 1613 for substations, EN 50121 and EN 50155 for rail, and ATEX, IECEx, or Class I Div 2 approvals for hazardous areas.
- Security certification of the product itself, for example **IEC 62443-4-2** (technical security requirements for components) and **IEC 62443-4-1** (secure product development lifecycle). Verify the exact certificate scope and version with the vendor, because "tested to" and "certified" are not equivalent.

Product families commonly seen in industrial environments include Moxa EDR, Siemens SCALANCE S, Phoenix Contact mGuard, Belden/Hirschmann (including Tofino), Cisco industrial security appliances, and ruggedized models from Fortinet, Palo Alto Networks, and Check Point. This list is illustrative only, not an endorsement, and capabilities change between firmware releases.

### Taxonomy: Gateways

| Gateway Type | Function | Typical Placement | Key Security Concern |
| --- | --- | --- | --- |
| **Protocol converter** | Translates Modbus RTU/ASCII to Modbus/TCP, PROFIBUS to PROFINET, DNP3 serial to IP, Modbus to OPC UA | Level 1 to 2, cell edge | Often has no authentication and bridges a trusted serial bus to an IP network. |
| **IIoT / edge gateway** | Collects tags from controllers, normalizes them, publishes via MQTT, MQTT Sparkplug B, or OPC UA | Level 2 to 3, or edge of cell | Holds credentials for both sides and is a prime pivot point. |
| **Brokering gateway (DMZ)** | OPC UA aggregation, MQTT broker, historian replica | Level 3.5 | Must be hardened and segmented internally. |
| **Remote access gateway** | Terminates VPN or TLS sessions, enforces MFA, brokers and records sessions | Level 3.5 | Primary target for external attackers, and appliance vulnerabilities are a recurring risk. |
| **Cellular / WAN gateway** | Connects remote sites over LTE/5G or MPLS, usually with IPsec | Remote sites | Unmanaged cellular routers can bypass central policy. |
| **Unidirectional gateway** | Replicates data one way, typically OT to IT | Between OT and IDMZ or IT | Needs proxy software for protocols requiring handshakes. Misuse of a "return" path undermines the guarantee. |
| **Security gateway (bump-in-the-wire)** | Filters, encrypts, or authenticates traffic for a single legacy device | In front of a PLC or RTU | Operational complexity at scale. |

### Illustration: Placement of Firewalls and Gateways

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img">
<title>Firewall and Gateway Placement (svg_diagram)</title>
<rect width="760" height="520" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Firewall and Gateway Placement (svg_diagram)</text>
<rect x="20" y="44" width="720" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise IT (Purdue Levels 4 and 5)</text>
<rect x="20" y="96" width="720" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Perimeter firewall pair (HA, IT-facing)</text>
<rect x="20" y="126" width="720" height="50" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="380" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 3.5 Industrial DMZ</text>
<rect x="30" y="148" width="220" height="22" rx="3" fill="#ffffff" stroke="#b45309" />
<text x="140" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA / MQTT broker</text>
<rect x="270" y="148" width="220" height="22" rx="3" fill="#ffffff" stroke="#b45309" />
<text x="380" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote access gateway</text>
<rect x="510" y="148" width="220" height="22" rx="3" fill="#ffffff" stroke="#b45309" />
<text x="620" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Historian replica</text>
<rect x="20" y="184" width="720" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">OT core firewall pair (HA, industrial protocol inspection)</text>
<rect x="20" y="214" width="720" height="40" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3 Site Operations (historian, MES, engineering workstations)</text>
<rect x="20" y="264" width="350" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="195" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Cell A firewall (routed, allow-list)</text>
<rect x="390" y="264" width="350" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="565" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Cell B firewall (transparent mode)</text>
<rect x="20" y="294" width="350" height="58" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="195" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell A: Levels 0 to 2</text>
<text x="195" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLCs, drives, I/O, HMI, protocol converter</text>
<rect x="390" y="294" width="350" height="58" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="565" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell B: Levels 0 to 2</text>
<text x="565" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Legacy PLC behind bump-in-the-wire appliance</text>
<rect x="20" y="368" width="350" height="70" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="195" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Remote site or substation</text>
<text x="195" y="411" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ruggedized firewall + IPsec/cellular gateway</text>
<text x="195" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Terminates at IDMZ, never directly into Level 3</text>
<rect x="390" y="368" width="350" height="70" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6 4" />
<text x="565" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Unidirectional gateway (data diode)</text>
<text x="565" y="411" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OT historian to IDMZ replica, one-way in hardware</text>
<text x="565" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Used for high-consequence data flows</text>
<text x="380" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Red bars = firewall enforcement points (conduits). Each boundary is default deny with logged exceptions.</text>
<text x="380" y="488" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Placement and mode vary by site risk assessment, protocol behavior, and availability needs.</text>
</svg>

### Deployment Modes

#### Routed Mode

The firewall is a Layer 3 hop. Each interface has its own subnet, and policy is expressed per zone pair.

- **Advantages:** Clean zone boundaries, supports NAT, VPN, routing protocols, and the widest feature set.
- **Costs:** Requires addressing changes. Layer 2 protocols and multicast do not cross the boundary unless explicitly routed or relayed.
- **Best fit:** New builds, DMZ boundaries, site-to-site boundaries, and cell uplinks where addresses can be planned.

#### Transparent (Bridge) Mode

The firewall forwards frames at Layer 2 and filters them without being an IP hop.

- **Advantages:** No IP changes, so it is well suited to brownfield retrofits and to isolating a single machine or cell quickly.
- **Costs:** Must be configured with an explicit decision for every Layer 2 protocol that transits it, and spanning tree and redundancy rings need careful design.
- **Common Layer 2 protocols to decide on explicitly:**

| EtherType / Protocol | Notes |
| --- | --- |
| `0x0800` IPv4, `0x0806` ARP, `0x86DD` IPv6 | Baseline traffic |
| `0x8100` / `0x88A8` VLAN tags (802.1Q / 802.1ad) | VLAN-aware filtering is model-dependent |
| `0x88CC` LLDP | Device discovery, often useful to allow |
| `0x8892` PROFINET (RT, DCP) | Real-time cyclic data. Latency and jitter sensitive. |
| `0x88F7` PTP (IEEE 1588) | Time sync. A firewall in the path may degrade accuracy unless it is PTP-aware (transparent clock behavior). |
| `0x88B8` GOOSE, `0x88BA` Sampled Values (IEC 61850) | Substation protection traffic. Typically must not be delayed or blocked. |
| BPDUs (STP/RSTP/MSTP) | Passing or blocking them changes loop behavior, so plan deliberately. |

#### Other Modes and Features

- **NAT / 1:1 NAT:** Lets identical machine templates (for example, many skids all using 192.168.1.10) coexist behind a firewall that presents unique outside addresses. Some protocols embed IP addresses in their payloads, and NAT can break them. Behavior varies by protocol and device, so test each integration.
- **Tap / SPAN (passive):** Mirrors traffic to an IDS for monitoring. This is non-intrusive but enforces nothing.
- **Inline IPS:** Actively drops malicious or policy-violating traffic and introduces a fail-open/fail-closed decision.
- **High Availability (HA):** Active/standby or active/active pairs, using protocols such as VRRP or vendor-specific state synchronization.
- **VPN:** IPsec, TLS, or WireGuard site-to-site and client tunnels, which terminate in the IDMZ in segmented architectures.

#### Illustration: Choosing a Deployment Mode

```mermaid
flowchart TD
    A["Boundary to protect"] --> B{"Can IP addressing change?"}
    B -- "Yes" --> C{"Layer 2 real-time traffic crosses the boundary?"}
    B -- "No" --> D{"Identical addresses across machines?"}
    C -- "No" --> E["Routed mode with zone-pair allow-lists"]
    C -- "Yes" --> F["Keep L2 domain intact, place firewall at the L2 uplink only"]
    D -- "Yes" --> G["Firewall with 1:1 NAT per machine"]
    D -- "No" --> H["Transparent mode with L2 and L3 filters"]
    E --> I{"Availability critical at this boundary?"}
    F --> I
    G --> I
    H --> I
    I -- "Yes" --> J["HA pair or ring redundancy, validated failover time"]
    I -- "No" --> K["Single device with spare and config backup"]
    J --> L{"Inline failure policy"}
    K --> L
    L -- "Safety or high consequence" --> M["Fail-closed plus redundancy"]
    L -- "Production continuity prioritized" --> N["Fail-open bypass with alarm and compensating monitoring"]
```

### Inspection Capabilities

#### Processing Pipeline

An industrial firewall typically evaluates each packet through successive stages. The order and naming vary by product.

```mermaid
flowchart LR
    P["Packet or frame in"] --> L2{"L2 checks: EtherType, VLAN, MAC allow-list"}
    L2 -- "fail" --> X1["Drop and log"]
    L2 -- "pass" --> ST{"Session table lookup"}
    ST -- "known flow" --> DPI
    ST -- "new flow" --> ACL{"L3/L4 zone-pair rule match"}
    ACL -- "no match or deny" --> X2["Drop and log"]
    ACL -- "allow" --> NEW["Create session entry"]
    NEW --> DPI{"Protocol parser: function code and field allow-list"}
    DPI -- "violation" --> X3["Drop, reset, or alert, then log"]
    DPI -- "pass" --> IPS{"IPS signature and anomaly checks"}
    IPS -- "match" --> X4["Drop or alert, then log"]
    IPS -- "clean" --> NAT["NAT and routing or bridging"]
    NAT --> OUT["Forward"]
```

#### Industrial Protocol Awareness

| Protocol | Common Ports / Layer | What a Firewall Can Typically Enforce | Notes |
| --- | --- | --- | --- |
| **Modbus/TCP** | TCP 502 | Function code allow-lists (block writes), unit ID and address range restrictions, MBAP header validation | No authentication, so DPI gives meaningful risk reduction. |
| **EtherNet/IP and CIP** | TCP/UDP 44818 (explicit), UDP 2222 (implicit I/O) | CIP service and object filtering (for example, restricting Set_Attribute_Single, Reset), connection tracking for I/O | I/O traffic is often multicast. Verify IGMP and multicast routing behavior. |
| **S7comm / ISO-on-TCP** | TCP 102 | Job function filtering (for example, block write, block download/upload, PLC stop) | Newer S7 protocol generations and secure-communication options reduce what passive DPI can parse, and support varies. |
| **IEC 61850 MMS** | TCP 102 | MMS service filtering | Shares the TCP port with ISO-on-TCP protocols, so parsers must classify correctly. |
| **IEC 61850 GOOSE / SV** | L2 multicast | Generally allowed or blocked by EtherType and VLAN, not routed | Sensitive to latency. Delay in the path can compromise protection functions. |
| **DNP3** | TCP/UDP 20000 | Function code filtering (restrict write, restart, file operations, direct operate, enable/disable unsolicited) | Common in utilities. Supports both master/outstation rules. |
| **IEC 60870-5-104** | TCP 2404 | ASDU type and command filtering | Used for telecontrol in power systems. |
| **OPC UA** | TCP 4840 (default) | Endpoint, port, and direction control. With sign-and-encrypt security modes, payload is opaque to DPI. | Prefer client-initiated or Reverse Connect (see below). |
| **OPC Classic (DA/HDA)** | TCP 135 plus dynamic RPC ports | Requires RPC/DCOM awareness or an OPC tunneler | Dynamic port ranges make allow-lists broad otherwise. Migration to OPC UA is generally recommended. |
| **PROFINET** | L2 RT (EtherType 0x8892), UDP 34962 to 34964 for non-RT | Filter non-RT RPC and engineering traffic. Do not interpose in RT cyclic paths unless designed for it. | RT classes are not routable. |
| **BACnet/IP** | UDP 47808 | Broadcast management, BBMD control | Building automation. |
| **MQTT** | TCP 1883 (plain) / 8883 (TLS) | Topic- and client-level controls at the broker, since TLS hides payload from the firewall | Enforcement is usually in the broker ACLs. |

**Important behavior notes:**

- DPI engines can only enforce what their parsers understand. Parser coverage, version support, and handling of malformed or fragmented traffic differ across vendors and firmware.
- Encrypted protocols (OPC UA with encryption, TLS-wrapped MQTT, IPsec) protect confidentiality and integrity but limit in-path inspection. Enforcement then moves to endpoints, brokers, or application gateways that terminate the session.
- Stateful UDP handling depends on connection-tracking timeouts. If a timeout is shorter than the interval of a legitimate, infrequent UDP flow, the firewall may drop it, so tune and test.

#### OPC UA Reverse Connect

A firewall conduit that allows inbound connections to OT creates an inbound path into the OT zone. OPC UA **Reverse Connect** lets the OT-side server initiate the TCP connection to the client, after which the normal OPC UA secure channel is established over it. The firewall then needs only an outbound rule from OT, and no inbound rule into OT. Support depends on the OPC UA stack and product versions, so verify in the documentation of both endpoints.

```mermaid
sequenceDiagram
    participant S as OPC UA Server (OT zone)
    participant FW as OT Firewall
    participant C as OPC UA Client (DMZ)
    S->>FW: TCP connect to DMZ client port (outbound from OT)
    FW->>C: Permit by rule (OT to DMZ only)
    S->>C: ReverseHello message (server identity and endpoint)
    C->>S: OpenSecureChannel request
    S-->>C: OpenSecureChannel response
    C->>S: CreateSession, ActivateSession (authenticated)
    C->>S: Read or Subscribe (permitted by server access control)
    Note over S,C: No inbound firewall rule into the OT zone is required
```

### Performance, Latency, and Availability Engineering

#### Throughput and Packet Rate

Industrial traffic consists of many small, frequent packets, so **packets per second (pps)** often limits a firewall before bandwidth does. Throughput is:

$$T = pps \times S \times 8$$

where $S$ is the average frame size in bytes and $T$ is in bits per second.

**Example:** 10,000 pps at an average of 128 bytes gives:

$$T = 10{,}000 \times 128 \times 8 = 10.24 \text{ Mbit/s}$$

This is a trivial bandwidth figure, but at small packet sizes a device's rated throughput (usually measured with large frames) may not represent its pps ceiling. Check the vendor's small-packet or pps specification and whether it was measured with DPI and logging enabled.

#### Latency Budget

Added end-to-end delay per firewall hop is approximately:

$$L_{fw} = L_{ser} + L_{proc} + L_{queue}$$

The serialization delay for a frame of $S$ bytes on a link of rate $R$ bits per second is:

$$L_{ser} = \frac{8S}{R}$$

For a 128-byte frame on a 100 Mbit/s link, $L_{ser} = 1024 / 10^8 = 10.24 \text{ µs}$. Store-and-forward devices add this delay once per hop. Processing and queuing delay depend on the device, rule set, and enabled inspection engines, and must be measured. DPI generally adds more delay than stateless filtering [Inference: typical orders of magnitude differ by platform, so benchmark with representative traffic].

#### Failover Time versus Application Timeouts

Many industrial connections fail if packets stop arriving for too long. For example, a cyclic EtherNet/IP I/O connection is established with a Requested Packet Interval (RPI) and a timeout derived from a multiplier:

$$T_{timeout} = RPI \times m$$

Here $m$ is the connection timeout multiplier (in CIP this is selected from a set of powers-of-two multiples, commonly starting at 4). The firewall's HA failover time $T_{failover}$ must satisfy:

$$T_{failover} < T_{timeout}$$

**Example:** RPI = 10 ms and $m$ = 4 gives $T_{timeout} = 40 \text{ ms}$. An HA pair that takes 1 to 3 seconds to fail over would drop the I/O connection and may fault the controller or the process.

**Design implications:**

- Do not put an HA firewall in the path of tight cyclic real-time I/O. Place firewalls at the cell uplink (between the cell and Level 3), and keep time-critical I/O inside the cell's Layer 2 domain.
- Where an inline element is unavoidable, use designs with sub-timeout recovery, such as hardware bypass or Layer 2 redundancy (ring protocols, PRP/HSR), and validate the actual failover time under load.
- Boundary devices at Level 3 and Level 3.5, which carry supervisory and brokered traffic, can typically tolerate multi-second failover, though this also needs verification per application.

#### Fail-Open versus Fail-Closed

| Policy | Behavior on Fault | Appropriate When | Risk |
| --- | --- | --- | --- |
| **Fail-closed** | Traffic is blocked | Safety zones, high-consequence boundaries | A device failure becomes a process outage unless redundancy is in place. |
| **Fail-open (bypass)** | Traffic passes uninspected | Production continuity outweighs inspection, with compensating passive monitoring | An attacker who can crash the inspection engine gains an unfiltered path. |

Inline IPS queueing mechanisms may also carry their own default. For example, in Linux NFQUEUE the `bypass` flag accepts packets if no userspace process is listening, which is a fail-open behavior. Make this choice deliberately and document it.

#### Connection Table Sizing

Estimate concurrent sessions as:

$$N_{sessions} \approx D \times s$$

where $D$ is the number of devices and $s$ is the average concurrent sessions per device. For $D = 400$ and $s = 5$, $N \approx 2{,}000$, which is small for most platforms. Multicast and broadcast-heavy designs, scanning activity, and misbehaving devices can inflate table usage, so monitor utilization.

### Rule Design and Policy Engineering

#### Principles

1. **Default deny** between all zones, with explicit allows.
2. **Specific sources and destinations:** use device groups or objects, not subnets, wherever the set is known.
3. **Direction matters:** prefer OT-initiated connections, and allow return traffic via state.
4. **Protocol-aware rules:** where DPI is available, restrict by function code, service, or command (for example, read-only for monitoring paths).
5. **Separate management paths:** administer firewalls from a dedicated management network with MFA, and do not reuse IT credentials.
6. **Log denies and critical allows** with enough context for incident response, and send them to a collector in the IDMZ or IT.
7. **Document every rule:** owner, business justification, review date, and the flow-matrix line it implements.
8. **Pre-stage containment rules:** keep disabled "quarantine" rule sets ready, so a compromised cell can be isolated quickly during an incident.

#### Example Rule Matrix for a Production Cell

| # | Source | Destination | Service | Action | Purpose |
| --- | --- | --- | --- | --- | --- |
| 1 | SCADA server | Cell PLC group | TCP 44818 | Allow | CIP explicit messaging (read/write tags) |
| 2 | Cell PLC group | SCADA server | UDP 2222 | Allow | Implicit I/O or produced tags, unicast |
| 3 | SCADA server | Power meter | TCP 502, read-only function codes | Allow with DPI | Energy monitoring |
| 4 | Engineering workstation | Cell PLC group | TCP 44818 | Allow (approved access only) | Programming and diagnostics |
| 5 | Cell devices | NTP server | UDP 123 | Allow | Time synchronization |
| 6 | Any | Safety zone | Any | Deny and alert | Safety isolation |
| 7 | Any | Any | Any | Deny and log (rate-limited) | Default deny |

**Example:** nftables policy for a routed cell firewall. Interface names, addresses, and ports are illustrative. Syntax support varies by nftables and kernel version, so test before production use.

```text
table inet cell_fw {

    set plcs    { type ipv4_addr; elements = { 192.168.10.11, 192.168.10.12 } }
    set scada   { type ipv4_addr; elements = { 192.168.30.20 } }
    set eng_ws  { type ipv4_addr; elements = { 192.168.30.31 } }
    set meters  { type ipv4_addr; elements = { 192.168.10.51 } }
    set ntp     { type ipv4_addr; elements = { 192.168.30.5 } }

    chain input {
        type filter hook input priority 0; policy drop;
        iifname "lo" accept
        ct state established,related accept
        iifname "eth_mgmt" ip saddr 10.99.0.0/24 tcp dport 22 accept
    }

    chain forward {
        type filter hook forward priority 0; policy drop;
        ct state established,related accept
        ct state invalid drop

        # SCADA to PLCs: CIP explicit messaging
        iifname "eth_ops" oifname "eth_cell" ip saddr @scada ip daddr @plcs tcp dport 44818 accept comment "scada-to-plc-cip"

        # PLCs to SCADA: implicit I/O (unicast only; multicast stays inside the cell)
        iifname "eth_cell" oifname "eth_ops" ip saddr @plcs ip daddr @scada udp dport 2222 accept comment "plc-to-scada-io"

        # Engineering workstation to PLCs
        iifname "eth_ops" oifname "eth_cell" ip saddr @eng_ws ip daddr @plcs tcp dport 44818 accept comment "eng-to-plc"

        # Modbus/TCP to power meter: hand to Suricata (NFQUEUE) for function-code enforcement.
        # Note: 'bypass' accepts traffic if no inspector is listening (fail-open).
        iifname "eth_ops" oifname "eth_cell" ip saddr @scada ip daddr @meters tcp dport 502 queue num 0 bypass comment "modbus-dpi"

        # Time sync from OT time server
        iifname "eth_cell" oifname "eth_ops" ip daddr @ntp udp dport 123 accept comment "ntp"

        # Rate-limited logging, then drop
        limit rate 5/minute log prefix "cell-drop: "
        counter drop
    }
}
```

nftables itself matches on addresses, ports, and connection state. Function-code enforcement for Modbus requires an application-layer engine, here Suricata in inline mode.

**Example:** Suricata inline IPS configuration and rules for Modbus function-code enforcement. Keyword availability and exact syntax depend on the Suricata version, so verify against the documentation of the installed release.

```text
# suricata.yaml (excerpt)
app-layer:
  protocols:
    modbus:
      enabled: yes
      detection-ports:
        dp: 502
      stream-depth: 0

# local.rules
drop  modbus any any -> $CELL_METERS any (msg:"OT Modbus write blocked"; modbus: access write; sid:9000001; rev:1;)
alert modbus any any -> any any (msg:"OT Modbus diagnostics function seen"; modbus: function 8; sid:9000002; rev:1;)
```

The `drop` action only takes effect when Suricata runs inline (for example, via NFQUEUE). In IDS mode the rule alerts but cannot block.

#### Function-Code Filtering Logic (Illustrative Parser)

The following Python script demonstrates what a Modbus-aware DPI engine does conceptually: validate the MBAP header, then enforce a function-code allow-list. It is a teaching sketch for request frames only, not a production filter.

```python
import struct

READ_FCS = {0x01, 0x02, 0x03, 0x04}
# Writes and mixed read/write: 0x05, 0x06, 0x0F, 0x10, 0x16, 0x17
# Diagnostics / device identification: 0x08, 0x2B

def inspect(frame: bytes, allowed=READ_FCS):
    """Return (verdict, reason) for a Modbus/TCP request frame."""
    if len(frame) < 8:
        return "DROP", "frame shorter than MBAP+FC"
    tid, pid, length, uid, fc = struct.unpack(">HHHBB", frame[:8])
    if pid != 0:
        return "DROP", "protocol id != 0"
    if length != len(frame) - 6:
        return "DROP", "MBAP length mismatch"
    if fc not in allowed:
        return "DROP", f"function 0x{fc:02X} not permitted"
    return "ALLOW", f"function 0x{fc:02X} permitted"

FRAMES = {
    "read holding regs (FC03)": bytes.fromhex("00010000000601030000000A"),
    "write single reg (FC06)":  bytes.fromhex("0002000000060106000100FF"),
    "length mismatch":          bytes.fromhex("00030000000901030000000A"),
    "diagnostics (FC08)":       bytes.fromhex("000400000006010800001234"),
    "non-zero protocol id":     bytes.fromhex("00050001000601030000000A"),
    "truncated frame":          bytes.fromhex("000600000006"),
}

for name, frame in FRAMES.items():
    verdict, reason = inspect(frame)
    print(f"{name} | {verdict} | {reason}")
```

**Output**

```text
read holding regs (FC03) | ALLOW | function 0x03 permitted
write single reg (FC06) | DROP | function 0x06 not permitted
length mismatch | DROP | MBAP length mismatch
diagnostics (FC08) | DROP | function 0x08 not permitted
non-zero protocol id | DROP | protocol id != 0
truncated frame | DROP | frame shorter than MBAP+FC
```

A real engine must also handle TCP stream reassembly, multiple Modbus frames per segment, responses, exception codes, and rate limits.

### Gateway Design and Security

#### Protocol Gateways

Protocol converters bridge media and protocol families. Typical risks and controls:

- **Trust translation:** A serial bus that relied on physical access control becomes reachable over IP. Place the gateway in the correct zone, and restrict which IP clients may reach it.
- **Function exposure:** If a gateway maps remote writes onto a field bus, it extends write capability to anything that can reach it. Configure read-only mappings where write is not needed.
- **Authentication gaps:** Many legacy gateways have shared passwords, no TLS, and limited logging. Compensate with a bump-in-the-wire firewall or placement behind an industrial firewall.
- **Single point of failure:** Specify redundancy, spares, and configuration backups when the gateway carries critical data.

#### IIoT and Edge Gateways

An edge gateway typically reads from controllers (OPC UA, Modbus, EtherNet/IP), normalizes data, and publishes it north over MQTT or OPC UA PubSub, with local buffering for connectivity loss.

Recommended design patterns:

- **Outbound-only connectivity:** The gateway initiates connections to the broker in the IDMZ or cloud. No inbound rule opens into OT.
- **Mutual authentication:** Use X.509 client certificates (TLS or OPC UA) and per-device identities, not shared credentials.
- **Least-privilege data access:** Use read-only service accounts toward controllers, with write-back disabled unless explicitly required and separately authorized.
- **Topic and namespace governance:** Enforce broker ACLs so a gateway can publish only to its own topic tree.
- **Hardening:** Minimal services, signed firmware, secure boot where supported, disabled default accounts, and patch processes.
- **Store-and-forward limits:** Cap local buffers to avoid storage exhaustion during long outages.

#### Unidirectional Gateways (Data Diodes)

A unidirectional gateway uses a hardware path that can physically carry data only one way, typically OT to IT. Software on each side replicates servers and protocols (for example, an OT-side agent reads a historian, and an IT-side agent presents a replica).

| Aspect | Firewall | Unidirectional Gateway |
| --- | --- | --- |
| Return traffic | Permitted by state when allowed | Not possible at the hardware level |
| Enforcement basis | Configurable policy (software) | Physical transmission direction |
| Protocol handling | Pass-through with inspection | Proxy and replicate, since handshakes cannot cross |
| Flexibility | High | Lower. Each protocol requires a supported connector. |
| Typical use | General conduits | High-consequence data export |
| Residual risk | Policy errors, software vulnerabilities | Out-of-band paths, replica-side attacks, misapplied configuration |

Important constraints: a diode blocks network-borne commands into OT, but it does not by itself protect against compromised data content, insiders, removable media, or a second connection that bypasses the diode. Many designs combine a diode for telemetry export with a separate, tightly brokered path for remote administration.

#### Remote Access and VPN Gateways

- Terminate VPN and remote sessions in the IDMZ rather than inside OT zones.
- Require MFA, per-user identities, time-bound approvals, and session recording.
- Allow only specific target hosts and protocols (for example, RDP or SSH to named engineering workstations).
- Treat the VPN appliance itself as high-risk infrastructure. Internet-facing edge appliances have repeatedly been targeted through software vulnerabilities, so patch promptly and restrict management interfaces.
- Manage cellular and third-party routers centrally. An unmanaged modem inside an OT network bypasses every boundary.

#### Bump-in-the-Wire Protection of Legacy Devices

A small transparent firewall or security gateway placed directly in front of a PLC or RTU can:

- Allow-list which hosts may connect, and on which ports.
- Restrict industrial protocol commands via DPI.
- Provide logging for devices that cannot log.
- Optionally encrypt or authenticate traffic between two such appliances to protect cleartext protocols over untrusted links (for example, IPsec between appliances).

Operational cost grows with device count, so use it for high-value or high-risk legacy assets, and manage rules and firmware centrally.

### Security Standards and Reference Controls

- **IEC 62443-3-3** defines system security requirements, including **SR 5.1 (network segmentation)** and **SR 5.2 (zone boundary protection)**. Firewalls and gateways are primary means of meeting them.
- **IEC 62443-3-2** defines the zone and conduit risk assessment process that assigns a target security level to each conduit. Firewall rule strictness and monitoring depth should scale with that level.
- **IEC 62443-4-2** defines component requirements, which are the basis for assessing a firewall or gateway product's own security.
- **NIST SP 800-82 Rev. 3** discusses OT firewall placement, DMZ architectures, and unidirectional gateways.
- **NIST SP 800-41** covers firewall policy design and management.
- **NERC CIP-005** (for applicable power-sector entities) requires Electronic Security Perimeters with controlled access points and inbound/outbound access permissions.

As a simplified illustration, residual risk after a boundary control can be modeled as:

$$R_{res} = L \times I \times (1 - E)$$

where $L$ is the likelihood of compromise, $I$ is the impact, and $E$ is the control effectiveness between 0 and 1. The value of $E$ is a judgment, not a measured quantity, so use this model for relative prioritization only.

### Operations and Lifecycle Management

#### Commissioning Procedure

1. **Capture current flows passively** (SPAN/TAP) to build the communication matrix before introducing the device.
2. **Prototype in a lab or digital twin,** replaying captured traffic (for example, with `tcpreplay`) and testing redundancy, multicast behavior, and failover.
3. **Deploy in monitor or permit-and-log mode,** then compare observed flows against the intended rule set.
4. **Enforce progressively,** starting with the most critical or most exposed boundaries, during maintenance windows with rollback plans.
5. **Validate** with authorized test traffic from each zone that blocked flows are blocked and allowed flows work.
6. **Hand over** with documentation: rule rationale, zone and conduit diagram, backup of configuration, and a recovery runbook.

Some vendors provide a "learning mode" that proposes rules from observed traffic. Treat the result as a draft, because it will also learn malicious or accidental traffic that happened during the learning window.

#### Management and Monitoring

- **Management plane:** Dedicated management network, role-based administration with MFA, centralized AAA (RADIUS or TACACS+), and SNMPv3 or API access restricted to management stations.
- **Configuration management:** Version-controlled configuration backups, automated drift detection, and peer-reviewed changes.
- **Logging:** Forward firewall, IPS, and VPN logs to a collector in the IDMZ or IT SIEM. Alert on new talkers, denied traffic into Level 1 or safety zones, and policy changes.
- **Time:** Synchronize all devices to a trusted time source so logs correlate.
- **Updates:** Establish a process to test and apply firmware and signature updates, including offline or staged delivery for air-gapped or restricted networks. Plan maintenance windows with HA pairs to preserve availability.
- **Rule lifecycle:** Periodic recertification, removal of unused rules (using hit counters), and elimination of overly broad rules.
- **Resilience tests:** Periodically verify behavior during firewall failover, loss of IT connectivity, and loss of the log collector. Production should continue without IT availability.

### Common Pitfalls

- **Placing HA firewalls in the cyclic I/O path** without verifying that failover time is below the connection timeout.
- **Ignoring Layer 2 protocols** (multicast, PROFINET RT, PTP, GOOSE) when inserting a transparent firewall, causing cell outages.
- **Relying on a stateful firewall alone** for protocols that carry both reads and writes on the same port.
- **Overly broad "temporary" rules** (any-to-any between zones) that become permanent.
- **Unmanaged bypass paths,** such as cellular routers, dual-homed engineering laptops, or vendor-installed VPN boxes.
- **Assuming encryption equals visibility.** Encrypted industrial protocols require endpoint or gateway-based enforcement.
- **Default fail-open inspection settings** applied without a risk decision.
- **Unpatched boundary devices.** Firewalls, VPN gateways, and edge gateways are themselves high-value attack targets.
- **Shared credentials and shared management planes** between IT and OT infrastructure.
- **NAT breakage** for protocols that embed addresses in payloads, discovered only in production.
- **No rule documentation or ownership,** leading to fear of removing rules and uncontrolled growth.
- **Treating the diode as a complete solution** while leaving other paths into OT.

**Key Points**

- Industrial firewalls enforce conduits between zones using default-deny allow-lists, and in OT they add ruggedization, transparent deployment, and industrial protocol DPI.
- Gateways translate, aggregate, or one-way-replicate data. Each is a trust-translation point and needs hardening, authentication, and least-privilege mapping.
- Choose the deployment mode (routed, transparent, 1:1 NAT) based on whether addressing can change, whether Layer 2 real-time traffic crosses the boundary, and availability requirements.
- Packet rate, added latency, and HA failover time must be engineered against application timeouts. Keep time-critical cyclic I/O inside a cell's Layer 2 domain and place firewalls at cell uplinks.
- DPI enforcement is only as good as parser coverage. Encrypted protocols shift enforcement to endpoints, brokers, or terminating gateways.
- Prefer OT-initiated outbound connections (for example, OPC UA Reverse Connect, MQTT publish) so that no inbound path into OT is required.
- Make fail-open and fail-closed decisions deliberately per boundary.
- Unidirectional gateways provide hardware-enforced one-way flow for high-consequence exports, at the cost of protocol flexibility.
- Operate the boundary as a lifecycle: passive discovery, lab validation, monitor mode, progressive enforcement, logging, rule recertification, and patching.

**Conclusion**

Industrial firewalls and gateways are the enforcement points where zone-and-conduit designs become real controls. Their effectiveness depends on choosing the right device class for each boundary, deploying it in a mode that respects industrial protocol behavior and availability needs, and writing narrow, protocol-aware, documented rules. Gateways extend this boundary into protocol translation, IIoT data flow, remote access, and one-way export, and each must be treated as a privileged, hardened component. Sustained value comes from lab validation, progressive enforcement, monitoring, and disciplined lifecycle management of the boundary devices themselves. Performance, failover, and inspection behavior vary by product and configuration, so benchmark and test in representative conditions before deployment.

**Related Topics**

- IEC 62443 zone and conduit risk assessment and security level assignment
- Industrial protocol deep packet inspection: Modbus, CIP, DNP3, S7comm, IEC 61850
- Unidirectional gateway deployment patterns and replication connectors
- OPC UA security model, certificates, Reverse Connect, and application-layer gateways
- MQTT and Sparkplug B broker security and topic access control
- Secure remote access architectures and privileged session management for OT
- Microsegmentation and software-defined perimeter approaches in OT
- Layer 2 redundancy (RSTP, MRP, DLR, PRP/HSR) and its interaction with inline security devices
- Passive OT network monitoring and anomaly detection at conduits
- Firewall rule lifecycle management, change control, and configuration-as-code for OT
- Incident response: network isolation and containment playbooks for OT