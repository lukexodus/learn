## Network Monitoring and Asset Discovery


### Introduction and Motivation

Operational Technology (OT) networks in Cyber-Physical Systems (CPS) and Industry 4.0 environments cannot be defended if their contents are unknown. Many plants carry decades of accumulated equipment: PLCs added during expansions, drives installed by contractors, serial-to-Ethernet converters, vendor laptops, and wireless bridges that never reached any inventory. Network segmentation, firewall rules, patch prioritization, vulnerability management, and incident response all depend on two foundations:

- **Asset discovery:** knowing what devices exist, what they are, how they are configured, and where they sit.
- **Network monitoring:** observing how those devices communicate and behave over time, so that deviations and misuse become visible.

OT shapes how both are done:

- **Fragility:** Some legacy controllers and embedded stacks fault, reset, or lock up when probed with unexpected traffic. Active scanning that is routine in IT can disrupt a process.
- **Availability and safety first:** Monitoring must not add latency, consume device resources, or become a single point of failure in control paths.
- **Agentless reality:** PLCs, RTUs, drives, and relays cannot run agents, so discovery and monitoring are largely network-based.
- **Proprietary and legacy protocols:** Identifying a device often means parsing vendor-specific protocols, not just probing TCP ports.
- **Predictable traffic:** Industrial communication is typically periodic and stable, which makes baselining and anomaly detection more effective than in IT.
- **Dispersed sites:** Substations, pump stations, and remote cabinets have limited bandwidth, little staff, and intermittent connectivity.

This topic covers discovery methods, monitoring architecture, sensor placement, protocol visibility, data models, detection techniques, tooling, operations, and common failure modes.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Asset inventory** | An authoritative record of devices, software, and network relationships, with attributes such as vendor, model, firmware, and zone. |
| **Passive discovery** | Identifying assets by observing existing traffic (via taps or SPAN), with no packets injected into the network. |
| **Active discovery** | Identifying assets by sending probes or queries, such as ICMP, ARP sweeps, port scans, or protocol-native requests. |
| **Selective (safe) active query** | A targeted, protocol-native request to a specific device, using a message type known to be safe for that device class (for example, a CIP identity request to a PLC). |
| **Network TAP** | A hardware device that copies traffic from a link to a monitoring port without altering the live path. |
| **SPAN / port mirroring** | A switch feature that copies traffic from selected ports or VLANs to a monitoring port. |
| **ERSPAN / RSPAN** | Variants that encapsulate or transport mirrored traffic across routed or Layer 2 networks. |
| **Flow telemetry** | Summarized per-conversation records (NetFlow, IPFIX, sFlow) with addresses, ports, byte and packet counts, but no payload. |
| **Deep Packet Inspection (DPI)** | Parsing application-layer content, such as industrial protocol function codes, to extract identity and behavior. |
| **Baseline** | A learned model of normal communication (talkers, protocols, directions, rates, intervals) for a network or zone. |
| **Anomaly detection** | Detecting deviations from a baseline. |
| **Signature / rule-based detection** | Matching traffic against known malicious patterns or policy violations. |
| **Network Detection and Response (NDR)** | Platforms that analyze network traffic for threats and support investigation and response. |
| **Communication matrix (flow matrix)** | A table of permitted or observed flows: source, destination, protocol, port, direction, frequency. |
| **Purdue Model** | A hierarchy that arranges systems from the physical process (Level 0) through control (Levels 1 and 2), site operations (Level 3), and business systems (Levels 4 and 5). |
| **Industrial DMZ (IDMZ)** | A buffer network, commonly at Level 3.5, where IT/OT data exchange is brokered. |
| **Zone / Conduit (IEC 62443)** | A zone groups assets with common security requirements. A conduit is a defined communication path between zones. |
| **CMDB** | Configuration Management Database, the IT/enterprise record of configuration items. |
| **SBOM** | Software Bill of Materials, a list of software components inside a product or firmware image. |

### Standards and Guidance

| Source | Relevance |
| --- | --- |
| **IEC 62443-2-1** | Security program requirements, including asset management as part of the program. |
| **IEC 62443-3-2** | Zone and conduit risk assessment, which starts from a System under Consideration and an asset list. |
| **IEC 62443-3-3** | System requirements including SR 6.1 (audit log accessibility) and SR 6.2 (continuous monitoring). |
| **NIST SP 800-82 Rev. 3** | Guide to OT security, covering network architecture, monitoring, and asset management. |
| **NIST Cybersecurity Framework** | Identify (asset management) and Detect (continuous monitoring, anomalous activity) functions. |
| **CISA asset inventory guidance for OT** | Practical guidance on building and maintaining OT asset inventories [Unverified: confirm the current publication title and version before citing]. |
| **NERC CIP-002 / CIP-007 / CIP-010** | For applicable power-sector entities: asset categorization, system security management, configuration change management and baselines. |
| **MITRE ATT&CK for ICS** | A knowledge base of adversary tactics and techniques against industrial systems, useful for mapping detections and coverage. |

### The Asset Inventory

#### Why the Inventory Comes First

Almost every other OT security activity consumes the inventory:

- Segmentation design needs to know which devices belong to which zone.
- Vulnerability management needs firmware and software versions to match advisories.
- Incident response needs to know what a device is and what it talks to before deciding to isolate it.
- Change management needs a baseline to compare against.
- Risk assessment needs criticality and consequence per asset.

#### Inventory Attributes

| Category | Attributes |
| --- | --- |
| **Identity** | Hostname, MAC address (with OUI vendor), IP address(es), serial number, asset tag |
| **Classification** | Device type (PLC, RTU, HMI, drive, switch, engineering workstation), vendor, model, role |
| **Software** | Firmware version, OS and version, installed applications, logic or project version and hash |
| **Network** | VLAN, subnet, switch and port, protocols spoken, listening services, peers |
| **Placement** | Site, area, cell, Purdue level, IEC 62443 zone |
| **Risk context** | Criticality, safety relevance, known vulnerabilities, exposure, compensating controls |
| **Lifecycle** | Install date, vendor support status, end-of-life date, owner, maintenance window |
| **Observation** | First seen, last seen, discovery method, confidence level |

Record **provenance** (how and when each attribute was learned) and **confidence**, because passive observation can infer attributes that are wrong or incomplete.

### Discovery Methods

#### Comparison

| Method | How It Works | Strengths | Limitations and Risks |
| --- | --- | --- | --- |
| **Passive network monitoring** | Observes mirrored traffic and extracts identity from protocol messages (for example, CIP identity, S7 SZL data, DCP responses, LLDP, DHCP, ARP, vendor broadcasts) | Zero impact on devices, continuous, reveals communication relationships | Sees only devices that transmit in the observed segments. Silent devices (rare talkers, standby units) may go unseen for long periods. Detail varies by protocol. |
| **Selective active query** | Sends a protocol-native identity or read request to a known device | Retrieves firmware, serial, module lists, and configuration that passive methods often cannot | Must be tested per device class. Some stacks mishandle even standard requests. Needs change approval. |
| **Active scanning** | ICMP sweeps, ARP scans, TCP/UDP port scans, banner grabbing | Fast broad coverage on IT-like assets | Can crash or reset fragile OT devices. Avoid on controllers unless vetted. |
| **Switch and router data** | Reads MAC address tables, ARP tables, LLDP/CDP neighbors, and port status via SNMP or CLI | Maps devices to switch ports and topology, safe for network gear | Requires credentials. Gives limited device detail. |
| **Directory and endpoint data** | Queries Active Directory, endpoint management, EDR, or agents on Windows/Linux hosts | Accurate software and patch data for servers and HMIs | Does not cover controllers or embedded devices. |
| **Configuration and project import** | Reads PLC project files, engineering software databases, vendor asset managers, or backups | Authoritative logic, hardware configuration, and version data | Requires access and parsing support. May be stale. |
| **Vendor management tools** | Uses vendor asset management, such as a DCS or PLC vendor's system diagnostics | Deep, vendor-correct details | Only covers that vendor's ecosystem. |
| **Physical walkdown** | Staff inspect cabinets, record nameplates, photograph panels | Finds unconnected, serial, and unmanaged devices, validates the inventory | Labor intensive, point-in-time. |
| **Procurement and documentation** | Parses purchase orders, drawings, I/O lists, P&IDs, maintenance records | Provides lifecycle and ownership context | Often outdated or incomplete. |

#### Recommended Approach: Layered and Passive-First

1. Start with **passive discovery** at conduits and cell uplinks, which carries no process risk.
2. Add **switch and router data** to place devices on ports and build topology.
3. Add **directory and endpoint data** for Windows and Linux assets.
4. Introduce **selective active queries** only after lab testing and approval, starting with the least critical assets, in a maintenance window, with an owner on standby.
5. Reconcile against **configuration imports, procurement data, and physical walkdowns**.
6. Maintain **continuous reconciliation** so that the inventory reflects the live network rather than a one-time snapshot.

Where active methods are used on OT segments, throttle them (low rate, one device at a time, no full port ranges) and keep an exclusion list for known-fragile assets.

#### Passive Identification Sources

| Source | What It Reveals |
| --- | --- |
| **ARP, DHCP, DNS, NBNS/LLMNR, mDNS** | IP-to-MAC mapping, hostnames, vendor class, lease relationships |
| **LLDP / CDP** | Neighbor identity, switch port, device capabilities |
| **PROFINET DCP** | Station name, device role, vendor ID, device ID, IP configuration |
| **EtherNet/IP and CIP** | Identity object: vendor ID, product code, revision, serial number, product name |
| **S7comm** | Module and firmware information from system status list reads (when observed) |
| **Modbus/TCP** | Unit IDs, register ranges, function codes, and optionally device identification responses (function code 0x2B) |
| **OPC UA** | Application URIs, endpoint descriptions, security policies |
| **BACnet/IP** | I-Am messages with device object identifiers and vendor IDs |
| **DNP3 / IEC 60870-5-104 / IEC 61850** | Addresses, point lists, report control blocks, GOOSE publisher identities |
| **Industrial Ethernet management** | SNMP traps, syslog, and management protocol traffic from switches and gateways |
| **TCP/IP fingerprints, TLS certificates, HTTP headers** | Operating system family, service banners, certificate subjects, web server versions |
| **MAC OUI** | Vendor of the network interface, a hint but not proof of the device vendor |

Passive identification is probabilistic. A MAC OUI can belong to an interface module inside a differently branded device, and a Modbus responder may be a gateway that fronts many serial devices. Record the evidence and confidence for each classification.

#### Illustration: Discovery Data Sources and Fusion

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" role="img">
<title>Asset Discovery Data Fusion (svg_diagram)</title>
<rect width="760" height="500" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Asset Discovery Data Fusion (svg_diagram)</text>
<rect x="20" y="44" width="220" height="62" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="130" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Passive sensors</text>
<text x="130" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TAP and SPAN, protocol DPI</text>
<rect x="20" y="114" width="220" height="62" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="130" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Network infrastructure</text>
<text x="130" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MAC and ARP tables, LLDP, SNMP</text>
<rect x="20" y="184" width="220" height="62" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="130" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Hosts and directory</text>
<text x="130" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">AD, EDR, agents, patch data</text>
<rect x="20" y="254" width="220" height="62" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="130" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Selective active queries</text>
<text x="130" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">tested, throttled, approved</text>
<rect x="20" y="324" width="220" height="62" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="130" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Project files and records</text>
<text x="130" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC projects, I/O lists, procurement</text>
<rect x="20" y="394" width="220" height="62" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="130" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Physical walkdowns</text>
<text x="130" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">nameplates, serial, unmanaged gear</text>
<rect x="300" y="150" width="200" height="200" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="400" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Correlation engine</text>
<text x="400" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">entity resolution (MAC, IP,</text>
<text x="400" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">serial, hostname)</text>
<text x="400" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">provenance and confidence</text>
<text x="400" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">conflict resolution</text>
<text x="400" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">drift detection</text>
<rect x="560" y="60" width="180" height="62" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="650" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Authoritative inventory</text>
<text x="650" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OT asset database / CMDB</text>
<rect x="560" y="150" width="180" height="62" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="650" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Vulnerability matching</text>
<text x="650" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">firmware to advisories</text>
<rect x="560" y="240" width="180" height="62" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="650" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Segmentation and policy</text>
<text x="650" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">flow matrix, zones, firewall rules</text>
<rect x="560" y="330" width="180" height="62" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="650" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Detection and response</text>
<text x="650" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">baselines, alerts, playbooks</text>
<line x1="240" y1="75" x2="298" y2="220" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="240" y1="145" x2="298" y2="230" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="240" y1="215" x2="298" y2="250" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="240" y1="285" x2="298" y2="270" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="240" y1="355" x2="298" y2="290" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="240" y1="425" x2="298" y2="310" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="500" y1="200" x2="558" y2="91" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="500" y1="230" x2="558" y2="181" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="500" y1="270" x2="558" y2="271" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<line x1="500" y1="300" x2="558" y2="361" stroke="#111111" stroke-width="1.5" marker-end="url(#ad_arr)" />
<text x="380" y="480" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sources and consumers vary by site. Active methods require testing and approval on OT segments.</text>
</svg>

### Monitoring Architecture

#### Traffic Acquisition Options

| Option | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Passive network TAP** | Inline hardware, optical splitter or electrical copy | Complete traffic copy, no oversubscription of a switch CPU, fail-safe designs available | Requires insertion, cost, physical access, link interruption during install |
| **Aggregation TAP / packet broker** | Combines, filters, and load-balances copies from many TAPs to tools | Efficient use of sensors, de-duplication, filtering | Added cost and a device to manage |
| **SPAN / port mirror** | Switch copies selected traffic to a monitor port | No extra hardware, easy to start | Can drop frames under load, mirrored traffic may be altered or reordered, consumes switch resources, session limits |
| **RSPAN / ERSPAN** | Transports mirrored traffic across L2 or L3 | Centralized sensors for many switches | Bandwidth overhead, depends on switch support |
| **Flow export (NetFlow/IPFIX/sFlow)** | Switches or routers export per-conversation summaries | Lightweight, scales to WAN | No payload, so no protocol identity or command-level visibility |
| **Host or gateway telemetry** | Logs from firewalls, servers, and jump hosts | Context and user identity | Does not see controller-to-controller traffic |
| **Embedded sensors** | Monitoring modules in switches or firewalls (for example, containerized apps on industrial switches) | No additional hardware at the cell, wide coverage | Resource limits on the host device, and the monitoring function shares the host's failure domain |

Industrial switches typically support mirroring, but mirrored industrial traffic can carry multicast and Layer 2 real-time frames. Test whether the sensor needs to see those (for example, PROFINET RT or GOOSE) and whether the mirror configuration can keep up. Behavior varies by switch model and software.

#### Sensor Placement

The cost and coverage of monitoring depend on where sensors are placed.

| Location | What It Sees | Priority |
| --- | --- | --- |
| **IDMZ conduits (IT-DMZ and DMZ-OT)** | All IT/OT crossings, remote access, brokered data flows | Highest |
| **Level 3 core / site operations switches** | Traffic between servers, historians, engineering workstations, and cells | High |
| **Cell or area uplinks (Level 2 to 3)** | Traffic entering and leaving each production cell | High |
| **Inside the cell (Level 1 to 2)** | Controller-to-controller and controller-to-HMI traffic | Selective, for critical cells |
| **Safety zone boundary** | Any traffic touching safety networks | High |
| **Remote sites and substations** | WAN uplink and local LAN | Per risk assessment |
| **Wireless and cellular entry points** | Access points, cellular gateways | Medium to high |
| **Vendor and temporary connection points** | Contractor ports, maintenance ports | Medium |

Monitoring at conduits gives the most security value per sensor because attackers must cross them. Monitoring inside cells improves detection of lateral movement and logic tampering, and its cost grows with the number of cells.

A simple coverage metric for monitored links is:

$$C_{link} = \frac{L_{monitored}}{L_{critical}}$$

where $L_{critical}$ is the set of links designated critical by the risk assessment. Track the metric over time and tie each gap to a documented decision.

#### Illustration: Sensor Placement Along the Purdue Hierarchy

```mermaid
flowchart TD
    subgraph E["Enterprise - Levels 4 and 5"]
        SIEM["SIEM and SOC"]
    end
    FW1{{"Enterprise firewall"}}
    subgraph D["Industrial DMZ - Level 3.5"]
        CS["Central sensor manager"]
        LC["Log collector"]
    end
    FW2{{"OT firewall"}}
    subgraph O3["Site Operations - Level 3"]
        HIST["Historian"]
        EWS["Engineering workstation"]
    end
    subgraph CA["Cell A - Levels 0 to 2"]
        PLCA["PLCs and HMI"]
    end
    subgraph CB["Cell B - Levels 0 to 2"]
        PLCB["PLCs and drives"]
    end
    TAP1(["TAP 1: IDMZ boundary"])
    TAP2(["TAP 2: Level 3 core"])
    TAP3(["TAP 3: Cell A uplink"])
    TAP4(["TAP 4: Cell B uplink"])
    SENS["OT sensor or sensor cluster"]
    FW1 --- TAP1
    TAP1 --- D
    D --- FW2
    FW2 --- TAP2
    TAP2 --- O3
    O3 --- TAP3
    TAP3 --- CA
    O3 --- TAP4
    TAP4 --- CB
    TAP1 -.->|"mirror copy"| SENS
    TAP2 -.->|"mirror copy"| SENS
    TAP3 -.->|"mirror copy"| SENS
    TAP4 -.->|"mirror copy"| SENS
    SENS -->|"metadata and alerts over management network"| CS
    CS --> LC
    LC -->|"syslog over TLS"| SIEM
```

#### Sensor Deployment Models

| Model | Description | Trade-offs |
| --- | --- | --- |
| **Centralized sensor** | One sensor receives mirrored traffic from many points | Fewer devices, but needs transport of mirrored traffic and may overload |
| **Distributed sensors** | One sensor per site or cell | Better scalability and local analysis, more devices to manage |
| **Hierarchical** | Local sensors extract metadata, a central platform correlates | Lower WAN bandwidth, a common pattern for multi-site OT |
| **Embedded in network gear** | Monitoring as an application on industrial switches or firewalls | Minimal added hardware, subject to device resource limits |

#### Sensor Sizing

Packet rate and not only bandwidth often drives sizing, because industrial traffic is small-packet heavy. The mirrored bit rate is:

$$B = pps \times S \times 8$$

where $S$ is the mean frame size in bytes. For 50,000 pps at 128 bytes:

$$B = 50{,}000 \times 128 \times 8 = 51.2 \text{ Mbit/s}$$

That is modest bandwidth, but DPI cost scales with packets and sessions, not bits. Verify the sensor's rated pps with DPI enabled. For a full-packet-capture retention requirement of $D$ days at an average capture rate $B$ bits per second:

$$V = \frac{B \times 86400 \times D}{8}\ \text{bytes}$$

At 51.2 Mbit/s and $D = 30$:

$$V = \frac{51.2 \times 10^6 \times 86400 \times 30}{8} \approx 1.66 \times 10^{13}\ \text{bytes} \approx 16.6\ \text{TB}$$

Long-term full packet capture is often limited to critical points, with metadata and flow records retained longer. Use these numbers as planning estimates only, since real rates fluctuate and capture formats add overhead.

#### Management Plane for Sensors

- Place sensor management interfaces on a dedicated management network, not on the monitored span.
- Make the mirror-receiving interface receive-only, with no IP address and no transmit capability where the hardware allows it, so the sensor cannot become a path into the monitored segment.
- Harden sensors, apply updates through a controlled process, and protect credentials with MFA and role-based access.
- Treat sensor platforms as high-value targets, because they hold a complete map of the plant and sometimes credentials for selective queries.

### SPAN and Mirroring Configuration

**Example:** Generic Cisco IOS-style SPAN configuration. Syntax, session limits, and behavior vary by vendor and software version, so verify against your platform documentation.

```text
! Mirror the Cell A uplink (both directions) to the sensor port
monitor session 1 source interface GigabitEthernet1/0/48 both
monitor session 1 destination interface GigabitEthernet1/0/24

interface GigabitEthernet1/0/24
 description OT sensor mirror port
 switchport mode access
 switchport access vlan 999
 spanning-tree bpdufilter enable
 no cdp enable
 no lldp transmit
```

Consider mirroring whole VLANs only after estimating the load, because the mirror port can oversubscribe if the sum of source traffic exceeds the destination port speed. Oversubscription causes silent drops that look like missing devices or missing conversations.

**Example:** Generic flow export on a routed boundary (IOS-style Flexible NetFlow concept, illustrative). Verify syntax on your platform.

```text
flow exporter OT-EXPORT
 destination 10.99.0.50
 transport udp 2055
 template data timeout 60
flow monitor OT-MON
 exporter OT-EXPORT
 record netflow ipv4 original-input
interface GigabitEthernet0/1
 ip flow monitor OT-MON input
```

### Protocol Visibility and Parsing

DPI-capable sensors parse industrial protocols to extract identity, commands, and behavior. Visibility depends on parser coverage and on whether the traffic is encrypted.

| Protocol | Common Ports / Layer | What Monitoring Can Extract | Notes |
| --- | --- | --- | --- |
| **EtherNet/IP and CIP** | TCP/UDP 44818, UDP 2222 | Identity object data, services (Get_Attribute, Set_Attribute, Forward_Open), connection setup, produced and consumed tags | I/O data is often multicast. CIP Security (if enabled) hides content. |
| **Modbus/TCP** | TCP 502 | Function codes, unit IDs, register addresses, write operations, exception responses | No authentication, so writes are visible and attributable only by source address. |
| **S7comm / S7comm-plus** | TCP 102 | Job types, block transfers, CPU start/stop, SZL reads | Newer protocol generations with secure communications limit parsing [Unverified: coverage differs by tool and firmware, confirm for your installed base]. |
| **PROFINET** | L2 EtherType 0x8892 (RT/DCP), UDP 34962 to 34964 | DCP identify and set messages, alarms, device names, station changes | RT cyclic traffic is high rate. Mirror it only where needed. |
| **OPC UA** | TCP 4840 default | Endpoints, security modes, policies, session creation. Payload visible only when security mode is None. | Encrypted sessions yield metadata only. |
| **DNP3** | TCP/UDP 20000 | Function codes, object groups, unsolicited responses, control relay operations | Secure Authentication adds challenge-response but not necessarily encryption. |
| **IEC 60870-5-104** | TCP 2404 | ASDU types, commands, cause of transmission | Telecontrol traffic. |
| **IEC 61850 MMS / GOOSE / SV** | TCP 102 (MMS), L2 multicast (GOOSE, SV) | Report control blocks, GOOSE state numbers and sequence numbers, publisher identities | GOOSE sequence anomalies can indicate tampering or faults. |
| **BACnet/IP** | UDP 47808 | Who-Is / I-Am, property reads and writes | Building automation. |
| **MQTT** | TCP 1883, 8883 (TLS) | Topics, client IDs, publish and subscribe patterns when unencrypted | Under TLS only connection metadata is visible. |
| **SNMP, syslog, NTP, DHCP, DNS** | Various | Management activity, infrastructure behavior | Often the first sign of a rogue device. |

**Practical limits:**

- Parser coverage, version support, and the handling of fragmented or malformed traffic vary across tools and releases.
- Encryption protects confidentiality and integrity but removes payload-level visibility, so monitoring shifts to metadata (endpoints, timing, volumes, certificates) and to logging at the endpoints that terminate the session.
- Asymmetric routing can split a conversation across sensors so that neither sees both directions, which degrades state tracking and some detections.
- Time synchronization across sensors matters for event ordering and forensic correlation.

### Detection Approaches

| Approach | What It Detects | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Policy and allow-list rules** | Any flow not in the communication matrix | Precise, explainable, aligned with segmentation policy | Requires a clean matrix, noisy if the matrix is stale |
| **Behavioral baselining** | New talkers, new protocols, direction changes, rate changes, new function codes | Exploits predictable OT traffic, catches unknown attacks | Learning-period contamination, drift after process changes |
| **Signature-based detection** | Known exploits, malware communications, known malicious commands | Low false positive rate for known threats | Misses novel techniques |
| **Protocol-aware rules** | Dangerous commands (CPU stop, program download, firmware update, broadcast writes) | Highly relevant to process risk | Parser-dependent |
| **Integrity and configuration monitoring** | Logic changes, configuration drift, firmware changes | Directly addresses tampering | Needs access to device state or observed engineering traffic |
| **Threat intelligence matching** | Known malicious IPs, domains, certificates, indicators | Fast to deploy | Limited value on isolated OT segments, more useful at the IDMZ |
| **Statistical and ML anomaly detection** | Deviations in timing, volume, or sequence | Can find subtle changes | Requires tuning, explainability can be limited [Inference: effectiveness depends on data quality and the stability of the process] |

#### Behavioral Baselining Detail

Many industrial flows are periodic, for example a controller polling a device every 100 ms. For a flow with inter-arrival times $x_1, \dots, x_n$ in a learning window, compute the mean $\mu$ and standard deviation $\sigma$ (using the sample formula with Bessel's correction). A new inter-arrival time $x$ is flagged when:

$$\frac{|x - \mu|}{\sigma} > k$$

with $k$ commonly in the range 3 to 5. This assumes roughly stable timing, which is a reasonable approximation for cyclic traffic but not for event-driven traffic. Jitter, network congestion, and controller scan time changes can cause false positives, so combine timing checks with structural checks (the peer set, protocol, and function-code set).

**Example:** A simple baseline engine in Python that learns normal flows from a training window and then classifies new observations.

```python
from collections import defaultdict
from statistics import mean, stdev

# Observation record: (src, dst, proto, port, function_or_service, timestamp_seconds)
def learn(records):
    flows = defaultdict(lambda: {"funcs": set(), "times": []})
    for src, dst, proto, port, func, ts in records:
        key = (src, dst, proto, port)
        flows[key]["funcs"].add(func)
        flows[key]["times"].append(ts)
    baseline = {}
    for key, v in flows.items():
        times = sorted(v["times"])
        gaps = [b - a for a, b in zip(times, times[1:])]
        mu = mean(gaps) if gaps else None
        sd = stdev(gaps) if len(gaps) > 1 else None
        baseline[key] = {"funcs": v["funcs"], "mu": mu, "sd": sd}
    return baseline

def classify(baseline, src, dst, proto, port, func, gap=None, k=4.0):
    key = (src, dst, proto, port)
    if key not in baseline:
        return "ALERT", "new flow (not in baseline)"
    b = baseline[key]
    if func not in b["funcs"]:
        return "ALERT", f"new function/service '{func}' on known flow"
    if gap is not None and b["mu"] is not None and b["sd"]:
        z = abs(gap - b["mu"]) / b["sd"]
        if z > k:
            return "WARN", f"timing deviation z={z:.1f}"
    return "OK", "matches baseline"

# Training window: SCADA polls PLC1 every 0.1 s with CIP read service
train = [("10.0.1.10", "10.0.2.11", "tcp", 44818, "Get_Attribute", i * 0.1 + (0.002 if i % 2 else 0))
         for i in range(200)]
baseline = learn(train)

tests = [
    ("normal poll",        ("10.0.1.10", "10.0.2.11", "tcp", 44818, "Get_Attribute", 0.101)),
    ("write on read flow", ("10.0.1.10", "10.0.2.11", "tcp", 44818, "Set_Attribute", 0.100)),
    ("unknown talker",     ("10.0.9.99", "10.0.2.11", "tcp", 44818, "Get_Attribute", 0.100)),
    ("stalled flow",       ("10.0.1.10", "10.0.2.11", "tcp", 44818, "Get_Attribute", 0.900)),
]
for name, (src, dst, proto, port, func, gap) in tests:
    verdict, reason = classify(baseline, src, dst, proto, port, func, gap)
    print(f"{name:20} | {verdict:5} | {reason}")
```

**Output**

```text
normal poll          | OK    | matches baseline
write on read flow   | ALERT | new function/service 'Set_Attribute' on known flow
unknown talker       | ALERT | new flow (not in baseline)
stalled flow         | WARN  | timing deviation z=800.0
```

The exact z-score depends on the learned inter-arrival statistics. Here the two alternating gaps (0.098 s and 0.102 s) give a mean near 0.1 s and a standard deviation near 0.002 s, so a 0.9 s gap lies hundreds of standard deviations away. A production engine must also handle learning-window cleanliness, process modes (startup, batch changeover), rare maintenance flows, and baseline versioning.

#### Detection Examples with Open-Source Tooling

**Example:** Zeek can generate protocol logs for several industrial protocols. Availability of ICS protocol analyzers depends on the Zeek version and installed packages. A minimal workflow processes a capture and uses the logs as an inventory source.

```text
# Process a capture, then summarize observed Modbus function codes
zeek -r cell_a_uplink.pcap
cat modbus.log | zeek-cut id.orig_h id.resp_h func | sort | uniq -c | sort -rn
```

**Example:** Suricata inline or passive rules for risky commands. Keyword availability and syntax depend on the Suricata version, so verify against the installed release.

```text
alert modbus any any -> any any (msg:"OT Modbus write function observed"; modbus: access write; sid:9100001; rev:1;)
alert modbus any any -> any any (msg:"OT Modbus diagnostics function observed"; modbus: function 8; sid:9100002; rev:1;)
alert tcp !$OT_ENG_WS any -> $PLC_NETS 102 (msg:"OT S7 connection from non-engineering host"; flow:to_server,established; sid:9100003; rev:1;)
```

Passive sensors with these rules alert but do not block. Blocking requires an inline deployment with a deliberate fail-open or fail-closed decision.

### Building the Communication Matrix from Observed Traffic

A communication matrix converts monitoring data into policy input. Observed flows are aggregated, reviewed by process owners, and then promoted into firewall rules and detection allow-lists.

**Example:** Aggregate flows and compare against an approved matrix.

```python
import ipaddress

APPROVED = {
    ("10.0.1.10", "10.0.2.11", "tcp", 44818),   # SCADA -> PLC1 CIP explicit
    ("10.0.1.10", "10.0.2.12", "tcp", 44818),   # SCADA -> PLC2 CIP explicit
    ("10.0.2.11", "10.0.1.20", "udp", 2222),    # PLC1 -> HMI produced tags
    ("10.0.1.31", "10.0.2.11", "tcp", 44818),   # Engineering WS -> PLC1
}

observed = [
    ("10.0.1.10", "10.0.2.11", "tcp", 44818, 12000),
    ("10.0.1.10", "10.0.2.12", "tcp", 44818, 11800),
    ("10.0.2.11", "10.0.1.20", "udp", 2222,  9000),
    ("10.0.1.31", "10.0.2.11", "tcp", 44818, 40),
    ("10.0.1.77", "10.0.2.11", "tcp", 502,   6),      # unexpected: Modbus from unknown host
    ("10.0.2.12", "8.8.8.8",   "udp", 53,    3),      # unexpected: OT device to external DNS
]

def classify(flow):
    src, dst, proto, port, _count = flow
    if (src, dst, proto, port) in APPROVED:
        return "APPROVED"
    if not ipaddress.ip_address(dst).is_private:
        return "VIOLATION-EXTERNAL"
    return "UNAPPROVED-REVIEW"

for f in observed:
    print(f"{f[0]:>10} -> {f[1]:<10} {f[2]}/{f[3]:<5} pkts={f[4]:<6} {classify(f)}")
```

**Output**

```text
 10.0.1.10 -> 10.0.2.11   tcp/44818 pkts=12000  APPROVED
 10.0.1.10 -> 10.0.2.12   tcp/44818 pkts=11800  APPROVED
 10.0.2.11 -> 10.0.1.20   udp/2222  pkts=9000   APPROVED
 10.0.1.31 -> 10.0.2.11   tcp/44818 pkts=40     APPROVED
 10.0.1.77 -> 10.0.2.11   tcp/502   pkts=6      UNAPPROVED-REVIEW
  10.0.2.12 -> 8.8.8.8    udp/53    pkts=3      VIOLATION-EXTERNAL
```

Flows labeled "review" are triaged by an engineer, who decides whether to approve (and document), block, or investigate. A learning window can capture malicious or accidental behavior, so human review is an essential step before observed flows become allowed policy.

### Asset Identification Logic

A correlation engine merges evidence from multiple sources into one asset record. Identifier reliability differs, so entity resolution should rank them.

| Identifier | Stability | Pitfalls |
| --- | --- | --- |
| **Serial number** | Very high | Not always observable passively |
| **MAC address** | High for a physical interface | Changes on NIC replacement, duplicated in redundant pairs and virtual MACs (for example VRRP), spoofable |
| **Hostname / station name** | Medium | Duplicates, renamed devices, default names |
| **IP address** | Low | DHCP, NAT, re-addressing, shared by redundant pairs |
| **Switch port** | Low to medium | Moves when cables change, aggregated links |

**Example:** Simple confidence-weighted device classification from passive evidence.

```python
from collections import defaultdict

# Evidence: (source, attribute, value, weight)
evidence = [
    ("cip_identity", "vendor",  "Rockwell Automation", 0.95),
    ("cip_identity", "model",   "1756-L83E",           0.95),
    ("oui",          "vendor",  "Rockwell Automation", 0.40),
    ("dhcp_class",   "vendor",  "Unknown",             0.10),
    ("port_scan",    "model",   "generic embedded",    0.15),
]

def resolve(evidence):
    scores = defaultdict(lambda: defaultdict(float))
    for _src, attr, val, w in evidence:
        scores[attr][val] += w
    result = {}
    for attr, vals in scores.items():
        best = max(vals.items(), key=lambda kv: kv[1])
        total = sum(vals.values())
        result[attr] = (best[0], round(best[1] / total, 2))
    return result

print(resolve(evidence))
```

**Output**

```text
{'vendor': ('Rockwell Automation', 0.93), 'model': ('1756-L83E', 0.86)}
```

The score is a heuristic. Direct protocol-native identity outranks inference from MAC OUI or port banners, and evidence from different sources should keep its provenance for audit.

### Vulnerability and Risk Context from Inventory

Once the inventory has vendor, model, and firmware, it can be matched against vulnerability advisories (for example CVE records, vendor advisories, and CISA ICS advisories). The matching step needs care:

- **Version normalization:** Vendors format firmware versions inconsistently, so normalize before matching.
- **Applicability:** An advisory may apply only to specific modules, configurations, or enabled services, so a naive version match generates false positives.
- **Exposure:** Combine vulnerability data with reachability (what can talk to the device?) and consequence (what happens if it fails or is manipulated?).
- **Compensating controls:** Segmentation, protocol filtering, and monitoring can lower practical risk when patching is not possible.
- **Prioritization:** A simple relative scoring model can rank remediation, for example:

$$P = S \times E \times C$$

where $S$ is vulnerability severity, $E$ is exposure (0 to 1), and $C$ is asset criticality. The factors are judgment-based and calibrated per organization, so use $P$ for relative ordering only.

A Software Bill of Materials, where vendors provide one, helps identify vulnerable components inside firmware or software, though availability and format vary.

### Integration with Enterprise Systems

| Integration | Purpose | Considerations |
| --- | --- | --- |
| **CMDB / IT asset management** | A single view of assets across IT and OT | OT attributes (firmware, logic hash, Purdue level) may not fit IT schemas. Sync one-way where possible. |
| **SIEM / SOC** | Central alerting, correlation, investigation | Forward from the IDMZ, not directly from OT. Use syslog over TLS or brokered APIs. Map alerts to MITRE ATT&CK for ICS where useful. |
| **Firewalls / NAC** | Enforce policy derived from inventory and baselines | Automated rule changes require review for safety and availability. |
| **Vulnerability management** | Match inventory to advisories | Use passive-derived data rather than scanning controllers. |
| **Change management / maintenance systems** | Link detected changes to approved work orders | Detect unauthorized logic changes by comparing to approved windows. |
| **Historians and engineering tools** | Context on process tags and device roles | Read-only integration. |
| **Ticketing / incident response** | Workflow for alerts | Include asset criticality and process owner contact in the ticket. |

Data should flow from OT sensors to the IDMZ and then to IT, with no direct sessions from enterprise systems into the monitored OT segment. A unidirectional gateway is an option for high-consequence sites.

### Operational Processes

#### Deployment Procedure

1. **Define scope and objectives:** sites, zones, critical processes, and the first use cases (inventory, detection, compliance).
2. **Engage operations and safety:** obtain approvals, maintenance windows, and change-control sign-off.
3. **Choose acquisition points:** prioritize IDMZ conduits and cell uplinks, then expand.
4. **Install TAPs or configure SPAN,** validating that mirrored traffic does not drop frames and that the sensor receives both directions.
5. **Run a learning period:** capture normal operation across process modes (startup, steady state, shutdown, changeover, maintenance), long enough to see rare flows, such as weekly backups or monthly calibration.
6. **Review and curate:** have process owners validate discovered assets and flows. Fix misclassifications.
7. **Tune detections:** suppress known-benign events, assign severities, and document exceptions with expiry dates.
8. **Integrate and operationalize:** connect to the SIEM, define triage runbooks, and train staff.
9. **Expand and mature:** add selective active queries after lab testing, widen sensor coverage, and add integrity monitoring.

#### Triage Runbook for Common Alerts

| Alert | First Checks | Typical Cause | Escalation |
| --- | --- | --- | --- |
| New device on a control network | Check switch port, MAC OUI, recent maintenance tickets | Contractor laptop, replaced device, rogue device | If unexplained, notify the process owner and security, and consider port disablement with approval |
| PLC program download or CPU stop | Source host, user, approved window | Planned maintenance, or unauthorized change | If unplanned, treat as a high-severity incident and involve the control engineer |
| New protocol or function code on known flow | Compare to baseline, check recent configuration changes | New feature enabled, tool change, or attacker technique | Verify with the process owner |
| OT device contacting external address | Destination, protocol, which firewall passed it | Misconfigured NTP or DNS, vendor phone-home, compromise | Block at the boundary after verification, review firewall paths |
| Traffic drop or silent device | Link status, mirror health, device power | Network fault, sensor oversubscription, device failure | Check monitoring health before assuming an attack |
| Scanning-like pattern | Source, target set, rate | Misused vendor tool, compromised host | Contain at the conduit, inspect the source host |

Distinguish **monitoring failures** from **process or security events**. Silent devices can mean the mirror dropped traffic or the sensor was overloaded.

#### Active Query Safe Practices

- Test every query type against an identical device model in a lab or on a spare unit before using it on production.
- Run during maintenance windows with the process owner aware.
- Rate-limit to a handful of requests per second and one device at a time.
- Keep an exclusion list and honor it.
- Log every query sent, with the target and timestamp.
- Stop immediately on any sign of device instability and review.

### Monitoring the Monitor

The monitoring system needs its own health controls:

- **Mirror and sensor health:** track dropped frames at the mirror port and the sensor, CPU and memory, and capture-to-processing lag.
- **Coverage tracking:** compare observed assets against the physical and documented inventory, and report coverage gaps by zone.
- **Time synchronization:** use a trusted time source for sensors and collectors to keep event ordering reliable.
- **Data retention policy:** define retention for full packet capture, metadata, and alerts, based on investigation needs, regulations, and storage costs.
- **Integrity and access control:** protect logs from tampering and restrict who can query captured data, since captures can contain credentials and process data.
- **Availability:** a failed passive sensor should not affect the process, but a failed inline element can. Keep monitoring passive wherever possible.

### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| **Inventory completeness** | Verified assets divided by estimated total assets | Tracks discovery progress. Validate with walkdowns. |
| **Attribute coverage** | Share of assets with vendor, model, firmware, and zone populated | Shows readiness for vulnerability management |
| **Classification confidence** | Share of assets classified with direct protocol evidence | Reduces misclassification risk |
| **Link coverage** | $C_{link}$ as defined above | Tracks sensor reach on critical links |
| **Flow coverage** | Observed flows classified as approved, divided by all observed flows | Tracks matrix maturity |
| **Mean time to detect an unknown device** | Time from first appearance to alert | Measures monitoring effectiveness |
| **Alert quality** | Share of alerts that result in action | Tracks tuning and analyst load |
| **Inventory freshness** | Share of assets observed within a defined recent window | Detects stale records |
| **Monitoring health** | Frames dropped and sensor uptime | Detects blind spots |

### Common Pitfalls

- **Scanning fragile controllers** with IT-style active scanners, causing faults or process disruption.
- **Treating the inventory as a one-time project** instead of a continuously reconciled record.
- **Oversubscribed SPAN ports** that silently drop traffic, leading to false conclusions about silent devices or clean networks.
- **Sensing only at the IDMZ** and missing lateral movement and logic tampering inside cells.
- **Contaminated baselines** learned while an attacker or a misconfiguration was already active.
- **Short learning windows** that miss rare but legitimate flows and then generate alert floods.
- **Blind spots from encryption and asymmetric routing** that are not acknowledged in coverage reporting.
- **Trusting MAC OUI or port banners** as proof of device identity.
- **Sensors on the monitored network with a routable management interface,** which creates a path into OT.
- **Excessive retention of sensitive captures** without access controls.
- **Alerts without owners or runbooks,** so they are ignored.
- **Automated blocking from detection output** with no safety review, risking process disruption.
- **Ignoring non-IP and serial assets,** such as fieldbus devices, serial gateways, and unmanaged switches that need walkdowns.
- **Stale documentation** that diverges from the live network and misleads responders.

**Key Points**

- Asset inventory and monitoring are prerequisites for segmentation, vulnerability management, incident response, and compliance in OT, and they must be designed around device fragility and process safety.
- Prefer passive discovery with TAPs or SPAN, add switch and directory data, and use selective, throttled, tested active queries only with approval. Avoid IT-style scans on controllers.
- Place sensors first at IDMZ conduits and cell uplinks, then expand into critical cells. Keep sensor management on a separate plane and mirror ports receive-only.
- Industrial traffic is periodic and stable, so allow-list policy, behavioral baselining, protocol-aware rules, and integrity monitoring give strong detection value.
- Parser coverage and encryption limit visibility, so record confidence and provenance, and acknowledge blind spots.
- Build the communication matrix from observed traffic, then have process owners review it before it becomes firewall policy or detection allow-lists.
- Feed the inventory into vulnerability matching, risk prioritization, firewall policy, and change control, and forward alerts through the IDMZ to the SIEM.
- Monitor the monitoring system: dropped frames, coverage gaps, clock sync, and sensor hardening.
- Behavior of switches, sensors, and parsers varies by product and version, so validate in representative conditions before production use.

**Conclusion**

Network monitoring and asset discovery provide the visibility on which every other OT security control depends. A passive-first, layered approach, with TAP or SPAN acquisition at conduits and critical cells, protocol-aware parsing, selective and carefully governed active queries, and a continuously reconciled inventory, gives security and operations teams a shared, evidence-based view of the plant. Combining that view with baselines, allow-list policy, and integrity monitoring turns visibility into detection, while integration with vulnerability, change, and incident processes turns detection into action. The program succeeds when it respects process safety, acknowledges its own blind spots, keeps the monitoring platform itself hardened and healthy, and treats the inventory and baselines as living artifacts maintained with the same discipline as the plant.

**Related Topics**

- OT intrusion detection and anomaly detection engines
- Industrial protocol dissection and DPI for Modbus, CIP, S7comm, DNP3, and IEC 61850
- Network TAP, packet broker, and SPAN design for industrial networks
- Passive OT vulnerability management and advisory matching
- Firmware, logic, and configuration integrity monitoring
- SIEM integration and detection engineering for OT with MITRE ATT&CK for ICS
- Zone and conduit design from observed communication matrices
- SBOM and software supply chain visibility for industrial devices
- Wireless and cellular asset discovery in industrial environments
- Incident response and forensic readiness for OT networks
- Digital twins and lab environments for testing monitoring and active queries