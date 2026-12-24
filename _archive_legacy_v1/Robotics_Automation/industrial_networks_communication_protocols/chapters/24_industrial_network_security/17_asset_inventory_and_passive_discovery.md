## Asset Inventory and Passive Discovery


### Overview

An asset inventory is an authoritative, continuously maintained record of every device, host, application, and network element in an industrial control system (ICS), together with the attributes needed to manage its security and operation. **Passive discovery** builds that record by observing network traffic (and, where possible, offline artifacts) rather than transmitting probes to the devices. In operational technology (OT), passive discovery is the preferred starting point because many controllers, drives, and legacy embedded devices have fragile network stacks that can fault, reset, or hang when they receive unexpected or high-rate traffic.

Asset inventory is a prerequisite for nearly every other control: segmentation design (zones and conduits), vulnerability and patch management, anomaly detection, incident response, backup and recovery, and compliance reporting.

Relevant standards and guidance:

- **IEC 62443-2-1**: security program requirements, including asset inventory as part of the asset owner's program.
- **IEC 62443-3-2**: security risk assessment and system design, which depends on identifying assets to partition into zones and conduits.
- **IEC 62443-3-3**: system security requirements (for example, SR 7.8 control system component inventory).
- **NIST SP 800-82 Rev. 3**: Guide to OT Security.
- **NIST Cybersecurity Framework (ID.AM)**: Asset Management category.
- **NERC CIP-002** (BES Cyber System categorization) and **CIP-010** (baseline configurations) for bulk electric systems.
- **CIS Critical Security Controls**: Control 1 (Inventory and Control of Enterprise Assets) and Control 2 (Software Assets).
- **CISA** guidance on OT asset inventory and the foundations of OT cybersecurity.

**Key Points**

- You cannot protect, patch, or monitor what you do not know exists. Inventory quality bounds the quality of every downstream security process.
- Passive discovery has near-zero operational risk, but it only sees what communicates across the monitored link. Silent, serial, or air-gapped assets require complementary methods.
- No single method yields a complete inventory. Mature programs fuse passive monitoring, safe queries, host agents, configuration and backup parsing, and physical walkdowns.
- An inventory is a living dataset. Its value decays quickly without automated updates and reconciliation.
- Tool behavior, protocol coverage, and fingerprinting accuracy vary by vendor and version. Validate results against ground truth in your environment.

---

### Why Inventory Matters in OT

| Use Case | How Inventory Contributes |
| --- | --- |
| Risk assessment | Identifies critical assets, their exposure, and interdependencies |
| Segmentation | Provides the device and flow data needed to define zones and conduits |
| Vulnerability management | Matches firmware and software versions to advisories (CVE, CSAF/VEX) |
| Patch management | Establishes patch levels, support status, and maintenance windows |
| Anomaly detection | Establishes the baseline of "known good" devices and communications |
| Incident response | Speeds scoping (what is affected, what talks to it, who owns it) |
| Recovery | Identifies spares, backups, and configuration sources |
| Compliance | Evidence for CIP-002/010, IEC 62443, and insurance or audit requirements |
| Lifecycle planning | Tracks end-of-life dates and supports replacement budgeting |

---

### Inventory Data Model

#### Core Attributes

| Category | Attributes |
| --- | --- |
| **Identity** | Asset ID, hostname, vendor, product family, model, hardware revision, serial number |
| **Network** | IPv4/IPv6 addresses, MAC address(es), VLAN, switch/port, subnet, zone/conduit membership |
| **Software/Firmware** | OS and version, firmware version, installed applications, libraries, patch level, SBOM reference |
| **Function** | Role (PLC, RTU, HMI, historian, engineering workstation, gateway, switch), Purdue level, process area |
| **Communication** | Open ports and services, protocols observed, peers and flows (who talks to whom) |
| **Criticality** | Safety relevance, production impact, regulatory classification |
| **Lifecycle** | Install date, support/end-of-life status, vendor support contract |
| **Ownership** | Business owner, technical owner, maintenance window, vendor contact |
| **Security** | Known vulnerabilities, hardening status, exposed credentials or default settings, last-seen timestamp |
| **Provenance** | Source of each attribute (passive, query, agent, manual) and confidence level |

Recording provenance and a last-seen timestamp per attribute matters: it lets the reconciliation logic prefer a recent authoritative source and lets analysts judge how far to trust a field.

#### Asset Classes

- **Level 0–1 devices**: sensors, actuators, drives, PLCs, RTUs, safety controllers, remote I/O.
- **Level 2 systems**: HMIs, SCADA servers, DCS operator stations, engineering workstations.
- **Level 3 systems**: historians, MES, patch and AV servers, domain controllers in the OT zone.
- **Network infrastructure**: managed and unmanaged switches, industrial firewalls, routers, wireless access points, protocol gateways, serial-to-Ethernet converters.
- **Virtual assets**: VMs, hypervisors, containers, virtual PLCs and soft controllers.
- **Software and data assets**: engineering project files, PLC logic, configuration backups, licenses.
- **Logical assets**: user accounts, certificates, remote access paths.

---

### Discovery Methods Compared

| Method | Mechanism | Operational Risk | Coverage | Typical Detail |
| --- | --- | --- | --- | --- |
| **Passive network monitoring** | Analyze mirrored traffic (SPAN/RSPAN/TAP) with DPI | None | Devices that communicate on monitored links | IP/MAC, vendor, protocol, role, sometimes model/firmware |
| **Passive log and flow analysis** | NetFlow/IPFIX/sFlow, DHCP, DNS, syslog, switch MAC tables | None | Broad but shallow | Addresses, ports, flow volumes |
| **Native protocol queries (safe active)** | Vendor-supported reads (S7 identification, CIP identity, SNMP, OPC UA browse, Modbus device ID) at low rate | Low–Medium | Targeted | Model, firmware, serial, module list |
| **Host agents / credentialed collection** | Software on Windows/Linux hosts | Low–Medium | Servers, workstations | Full OS, patches, software, users |
| **Configuration and backup parsing** | Analyze controller projects, switch configs, backups | None | Assets with available configs | Detailed configuration and versions |
| **Switch/infrastructure queries** | SNMP, CLI, or API to read CAM, ARP, LLDP/CDP neighbor tables | Low | Network-adjacent devices | Topology, port-to-MAC mapping |
| **Physical walkdown** | Visual inspection, nameplate and barcode capture | None | Non-networked and serial assets | Model, serial, location |
| **Generic active scanning** | Nmap-like sweeps, vulnerability scanners | Medium–High | Broad | Open ports, banners |

**Principle:** start passive, add targeted safe queries only after lab validation, and avoid generic scanning of live controllers.

---

### Passive Discovery Architecture

#### Traffic Acquisition

Passive tools need a copy of traffic. Common acquisition points:

| Method | Description | Considerations |
| --- | --- | --- |
| **SPAN / port mirroring** | Switch copies traffic from source ports/VLANs to a monitor port | Uses switch resources; may drop frames under load; can alter timing on weak hardware; configuration changes require change control |
| **RSPAN / ERSPAN** | Mirrors traffic across switches or encapsulated over routed paths | Adds bandwidth load on uplinks; ERSPAN uses GRE encapsulation |
| **Network TAP (passive or active)** | Inline hardware that copies traffic without loading switch CPU | Gives complete, accurate copies; installation may require a brief outage |
| **Aggregation / packet broker** | Consolidates multiple TAP/SPAN feeds, filters, and load-balances | Useful at scale and for multi-sensor deployments |
| **Virtual TAP / vSwitch mirroring** | Mirrors traffic inside hypervisors | Needed for east-west traffic between VMs |

Design guidance:

- Prioritize mirroring on **uplinks and aggregation points** (Level 2/3 boundaries, cell/area gateways) to see many assets with few sensors, then add **access-layer** visibility where device-to-device traffic stays within a switch.
- Mirror both directions (RX and TX) and include relevant VLANs.
- Mind the oversubscription ratio. If mirrored ports carry more than the monitor port can accept, frames are dropped and discovery becomes incomplete.
- Ring and redundancy topologies (RSTP, MRP, DLR, PRP/HSR) can cause traffic to take different paths after failover. Plan mirror points that remain valid in each state.
- Use out-of-band management for sensors, and keep sensors in a dedicated management zone.

#### Sensor and Platform Architecture

(svg_diagram) in the diagram title marks the raw SVG source below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Passive Discovery Architecture (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Passive Discovery Architecture (svg_diagram)</text>
<rect x="20" y="60" width="150" height="70" rx="8" fill="#e8f1ff" stroke="#2b5db3" stroke-width="2" />
<text x="95" y="90" text-anchor="middle" font-weight="bold">Level 0-1</text>
<text x="95" y="110" text-anchor="middle" font-size="12">PLCs, RTUs, I/O</text>
<rect x="20" y="150" width="150" height="70" rx="8" fill="#e8f1ff" stroke="#2b5db3" stroke-width="2" />
<text x="95" y="180" text-anchor="middle" font-weight="bold">Level 2</text>
<text x="95" y="200" text-anchor="middle" font-size="12">HMI, SCADA, EWS</text>
<rect x="20" y="240" width="150" height="70" rx="8" fill="#e8f1ff" stroke="#2b5db3" stroke-width="2" />
<text x="95" y="270" text-anchor="middle" font-weight="bold">Level 3</text>
<text x="95" y="290" text-anchor="middle" font-size="12">Historian, MES</text>
<rect x="250" y="130" width="150" height="110" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="325" y="160" text-anchor="middle" font-weight="bold">Managed Switch</text>
<text x="325" y="182" text-anchor="middle" font-size="12">SPAN / RSPAN</text>
<text x="325" y="202" text-anchor="middle" font-size="12">or inline TAP</text>
<text x="325" y="222" text-anchor="middle" font-size="12">(uplink mirror)</text>
<rect x="480" y="130" width="140" height="110" rx="8" fill="#e6f7e9" stroke="#2e8b3d" stroke-width="2" />
<text x="550" y="160" text-anchor="middle" font-weight="bold">Passive Sensor</text>
<text x="550" y="182" text-anchor="middle" font-size="12">DPI, fingerprinting</text>
<text x="550" y="202" text-anchor="middle" font-size="12">Receive-only NIC</text>
<rect x="660" y="130" width="120" height="110" rx="8" fill="#f3e8ff" stroke="#6a3db3" stroke-width="2" />
<text x="720" y="160" text-anchor="middle" font-weight="bold">Inventory</text>
<text x="720" y="182" text-anchor="middle" font-size="12">Platform / CMDB</text>
<text x="720" y="202" text-anchor="middle" font-size="12">Correlation, API</text>
<line x1="170" y1="95" x2="250" y2="165" stroke="#333" stroke-width="2" marker-end="url(#b)" />
<line x1="170" y1="185" x2="250" y2="185" stroke="#333" stroke-width="2" marker-end="url(#b)" />
<line x1="170" y1="275" x2="250" y2="205" stroke="#333" stroke-width="2" marker-end="url(#b)" />
<line x1="400" y1="185" x2="480" y2="185" stroke="#333" stroke-width="2" marker-end="url(#b)" />
<text x="440" y="175" text-anchor="middle" font-size="11">mirror</text>
<line x1="620" y1="185" x2="660" y2="185" stroke="#333" stroke-width="2" marker-end="url(#b)" />
<rect x="480" y="290" width="140" height="50" rx="8" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="550" y="312" text-anchor="middle" font-weight="bold">Mgmt Network</text>
<text x="550" y="330" text-anchor="middle" font-size="12">Out-of-band, isolated</text>
<line x1="550" y1="240" x2="550" y2="290" stroke="#333" stroke-width="1.5" stroke-dasharray="5,4" />
</svg>

Sensor design points:

- Use a **receive-only capture interface** (no IP address bound, transmit disabled, or a TAP that physically prevents transmit) so the sensor cannot inject traffic.
- Size CPU, RAM, and storage for sustained packet rate and DPI depth. Dropped packets reduce discovery accuracy.
- Deploy **distributed sensors** at sites and aggregate metadata centrally to avoid hauling raw packets across WAN links.
- Time-synchronize sensors (NTP/PTP) so events correlate across sources.
- Retain metadata (flows, asset attributes, protocol transactions) long term and raw packet captures for a shorter window, subject to storage and privacy policy.

---

### How Passive Identification Works

#### Layer 2 and Layer 3 Evidence

- **MAC address and OUI**: the first 24 bits of the MAC (Organizationally Unique Identifier) map to a manufacturer, which is a strong first hint of vendor (for example, a Siemens, Rockwell, or Schneider OUI). Locally administered or virtual MACs, and rebranded NICs, can mislead.
- **ARP**: reveals IP-to-MAC bindings and the existence of silent-but-responsive devices.
- **DHCP**: client hostname, vendor class identifier (option 60), and parameter request list give OS or device fingerprints.
- **LLDP / CDP / PROFINET DCP**: self-advertised system name, description, capabilities, and port IDs. PROFINET DCP identify responses reveal device names, roles, and vendor IDs.
- **STP / RSTP BPDUs**: reveal switches and bridge IDs.
- **Multicast and broadcast discovery**: for example, EtherNet/IP ListIdentity, BACnet Who-Is/I-Am, and SSDP/mDNS.

#### Protocol-Level Evidence (Deep Packet Inspection)

DPI parses industrial protocol payloads to extract identity and function. Examples:

| Protocol | Passively Observable Information |
| --- | --- |
| **Modbus/TCP** (TCP 502) | Unit IDs, function codes, register ranges; master/slave roles. Device identification (function 0x2B/0x0E) if observed |
| **EtherNet/IP and CIP** (TCP/UDP 44818, UDP 2222) | Identity object (vendor ID, device type, product code, revision, serial), ListIdentity responses, connected-messaging peers |
| **PROFINET** (EtherType 0x8892; DCP, RT, DCE/RPC) | Station name, vendor/device ID, IO controller/device relationships, module configuration |
| **S7comm / S7comm-plus** (TCP 102) | CPU type, module order numbers, firmware, project and block operations (where visible and unencrypted) |
| **DNP3** (TCP/UDP 20000) | Source/destination addresses, master/outstation roles, function codes |
| **IEC 60870-5-104** (TCP 2404) | Common address of ASDU, point lists, master/RTU roles |
| **IEC 61850** (MMS TCP 102, GOOSE EtherType 0x88B8, SV 0x88BA) | IED names, data sets, GOOSE publishers/subscribers |
| **OPC UA** (TCP 4840) | Application URIs, endpoint descriptions, security modes, server product info |
| **OPC Classic (DCOM)** | Servers, hosts, and RPC activity |
| **BACnet/IP** (UDP 47808) | Device instance, vendor ID, object lists |
| **SNMP** (UDP 161/162) | sysDescr, sysName, interface tables (traps and polls observed in transit) |
| **HTTP/HTTPS, FTP, Telnet, SSH** | Web banners, server headers, certificate subjects, cleartext credentials in legacy services (a finding in its own right) |

Encrypted protocols (OPC UA with SignAndEncrypt, TLS, S7comm-plus with integrity protection, MACsec) limit what passive inspection can extract. Metadata such as endpoints, certificates, and flow patterns often remains visible, but payload-derived attributes may not be.

#### Fingerprinting Techniques

- **TCP/IP stack fingerprinting** (passive): initial TTL, TCP window size, options order, and MSS patterns suggest an OS family (the p0f approach).
- **Banner and certificate extraction** from observed handshakes.
- **Behavioral profiling**: a device that only answers read requests and never initiates is likely a slave/server (PLC or RTU), while one that polls many peers is likely an HMI, SCADA server, or master.
- **Traffic signature libraries** maintained by vendors, mapping observed patterns to device types.

Fingerprint confidence should be recorded. [Inference] Behavioral role classification is a heuristic and can misclassify dual-role devices such as gateways or soft controllers.

#### Confidence Scoring

A common approach is to combine independent evidence sources into a confidence estimate. A simple illustration, if each independent evidence source $i$ identifies the correct asset type with probability $p_i$ and evidence is assumed independent:

$$P_{correct} = 1 - \prod_{i=1}^{n}(1 - p_i)$$

For example, an OUI match ($p = 0.6$) and a CIP identity response ($p = 0.95$) give $1 - (0.4)(0.05) = 0.98$. Real evidence sources are correlated, so this overstates confidence. Treat it as an illustrative heuristic rather than a calibrated measure. [Inference]

---

### Passive Discovery in Practice

#### Capturing and Inspecting Traffic

Capture on a mirror port (read-only), rotating files to bound storage:

```text
tcpdump -i eth1 -nn -s 0 -w /var/captures/ot-%Y%m%d-%H%M%S.pcap -G 3600 -z gzip
```

Enumerate hosts and MAC/IP bindings from a capture with Wireshark/tshark:

```text
tshark -r ot-capture.pcap -T fields -e eth.src -e ip.src -Y "ip" | sort -u
tshark -r ot-capture.pcap -Y "arp" -T fields -e arp.src.hw_mac -e arp.src.proto_ipv4 | sort -u
```

Extract EtherNet/IP identity information and PROFINET DCP names:

```text
tshark -r ot-capture.pcap -Y "cip.class == 0x01" -T fields -e ip.src -e cip.id.vendor_id -e cip.id.product_name
tshark -r ot-capture.pcap -Y "pn_dcp" -T fields -e eth.src -e pn_dcp.suboption_device_nameofstation
```

Field names depend on the Wireshark version and dissector, so verify them with `tshark -G fields | grep -i cip` before relying on them.

List conversations (who talks to whom) and protocol hierarchy:

```text
tshark -r ot-capture.pcap -q -z conv,ip
tshark -r ot-capture.pcap -q -z io,phs
```

#### Open-Source Passive Tooling

| Tool | Purpose |
| --- | --- |
| **Zeek** (with ICS protocol analyzers such as those in the CISA ICSNPP collection) | Generates structured logs (conn, modbus, enip, cip, dnp3, s7comm, bacnet, etc.) from traffic |
| **Wireshark / tshark** | Packet dissection and ad hoc analysis |
| **Suricata** | IDS/IPS with protocol parsers (Modbus, DNP3, ENIP) and EVE JSON metadata |
| **p0f** | Passive OS fingerprinting |
| **ntopng** | Flow and host visibility |
| **Arkime** | Large-scale packet capture indexing and search |
| **Malcolm** | Integrated stack combining Zeek, Suricata, Arkime, and dashboards for network traffic analysis |
| **GRASSMARLIN** | NSA-originated passive ICS network mapper (archived, no longer actively maintained) |
| **NetBox / Snipe-IT / GLPI** | Inventory and CMDB targets for reconciled data |

Commercial OT visibility platforms (for example, from Claroty, Nozomi Networks, Dragos, Armis, Microsoft Defender for IoT, Forescout, Tenable OT, and others) bundle sensors, ICS protocol DPI, vulnerability matching, and inventory. Capabilities, protocol coverage, and licensing differ, so evaluate them against your device and protocol mix.

#### Example: Zeek Logs as an Inventory Source

Zeek `conn.log` and protocol logs can be reduced to an asset list. For example, using `zeek-cut` to list unique Modbus servers and the clients that contact them:

```text
cat modbus.log | zeek-cut id.orig_h id.resp_h func | sort | uniq -c | sort -rn
```

A simple role heuristic: hosts that appear predominantly as `id.resp_h` on port 502 are Modbus servers (PLC/RTU/gateway), and hosts that appear as `id.orig_h` toward many servers are masters (HMI/SCADA/historian).

Zeek script sketch to record newly seen hosts (illustrative; adapt to your Zeek version):

```text
@load base/frameworks/notice

event connection_established(c: connection)
    {
    # Feed c$id$orig_h / c$id$resp_h into an inventory or "known hosts" tracker
    }
```

Zeek ships `policy/protocols/conn/known-hosts` and `known-services` scripts that log first-seen hosts and services without custom code.

---

### Active and Hybrid Techniques (Used with Care)

Where passive visibility leaves gaps, add controlled queries:

- **Vendor-supported identity requests**: read-only queries that the device is designed to answer (for example, a CIP Identity object read or S7 SZL identification read). Poll at low rates and cap concurrency.
- **SNMP** read-only polling of switches, routers, and capable devices using SNMPv3 where supported. Avoid SNMPv1/v2c community strings in cleartext when possible.
- **Switch table harvesting**: pull CAM, ARP, and LLDP neighbor tables to find devices and map them to physical ports.
- **Credentialed OS queries** on Windows/Linux (WMI, WinRM, SSH) with approved service accounts.
- **Engineering software integration**: export hardware configuration and firmware versions from vendor tools (TIA Portal, Studio 5000, EcoStruxure, etc.), which gives authoritative data without touching the live network.

Safe-query rules:

1. Validate each query type in a lab against the specific device model and firmware.
2. Apply rate limits and an exclusion list of known-fragile assets.
3. Run during approved windows with operations aware and able to abort.
4. Prefer queries the supplier documents as safe.
5. Log every query for traceability.

Behavior varies by device and firmware, and even documented read operations have caused faults on some legacy products. [Unverified] Treat any active technique as requiring local validation.

---

### Building and Maintaining the Inventory

#### Reconciliation and Deduplication

Multiple sources describe the same asset differently (one by MAC, another by IP, another by hostname). Reconciliation logic should:

- Use a **stable unique key**, such as serial number, then MAC, then a composite key, and avoid IP alone because DHCP and re-addressing change it.
- Maintain a **source precedence** per attribute (for example, firmware version from a controller backup or CIP query outranks a passive guess).
- Handle **multi-homed devices** (several MACs/IPs, one asset) and **virtual MACs/IPs** (redundant pairs sharing a floating address, VRRP/HSRP, PRP).
- Detect **asset change**: same IP with a new MAC may indicate a replaced device, a spoofer, or a failover.
- Keep **history** so analysts can see when attributes changed.

```mermaid
flowchart TD
    A[Passive sensors: DPI, flows] --> R[Reconciliation engine]
    B[Safe active queries: CIP, S7, SNMP] --> R
    C[Host agents: OS, software, patches] --> R
    D[Config and backup parsing] --> R
    E[Switch tables: CAM, ARP, LLDP] --> R
    F[Manual walkdown and procurement data] --> R
    R --> G{Match existing asset?}
    G -- Yes --> H[Update attributes with provenance and timestamp]
    G -- No --> I[Create new asset, flag as unverified]
    I --> J[Owner validation workflow]
    H --> K[(Inventory / CMDB)]
    J --> K
    K --> L[Vulnerability matching]
    K --> M[Segmentation and policy design]
    K --> N[Anomaly detection baseline]
    K --> O[Reporting and audit]
```

#### Enrichment

- **Criticality and zone tagging** by process area, Purdue level, and safety function, usually added by engineers because it cannot be derived from traffic.
- **Vulnerability mapping** using product, version, and component data against CVE/CSAF/VEX sources.
- **Lifecycle data** (end-of-support dates) from supplier lifecycle notices.
- **Ownership and contacts**, plus the maintenance window.
- **SBOM linkage** where the supplier provides one.

#### Keeping It Current

- Treat new, changed, or vanished assets as **events** that trigger review workflows (for example, an unknown MAC on a Level 1 VLAN).
- Set a **last-seen threshold** (for example, 30 days of silence) to flag assets that may be decommissioned, intermittent, or failed.
- Distinguish **intermittent communicators** (engineering workstations, laptops, maintenance tools) from continuous ones. Capture windows must be long enough to observe them, often weeks, to catch periodic traffic like shift-change or monthly reporting jobs.
- Run periodic **ground-truth audits** (physical walkdown samples) and compute coverage metrics.
- Integrate with **MOC** so planned changes update the inventory and unplanned changes raise alerts.

---

### Blind Spots and Limitations of Passive Discovery

| Blind Spot | Cause | Complementary Method |
| --- | --- | --- |
| Silent devices | Never transmit or only respond to polls the sensor cannot see | Safe queries, switch tables, walkdown |
| Serial/fieldbus assets (Modbus RTU, PROFIBUS DP, HART, Foundation Fieldbus) | Not on Ethernet | Gateway data, engineering tools, physical inspection |
| Traffic not mirrored | Sensor placement gaps; intra-switch traffic invisible on uplink mirrors | Add access-layer mirrors or TAPs |
| Encrypted payloads | TLS, OPC UA security, MACsec, IPsec | Certificate/metadata analysis, endpoint-based collection |
| Asymmetric routing and redundancy paths | Only one direction or path observed | Mirror both paths, use TAPs at convergence points |
| Short capture windows | Periodic or rare traffic missed | Extend observation, import maintenance schedules |
| Firmware not advertised on the wire | Many protocols do not expose firmware version | Engineering software export, backup parsing, safe query |
| Embedded sub-components | Modules behind a controller (I/O cards, drives, smart sensors) | Hardware configuration export, PROFINET/CIP module lists |
| Spoofed or cloned identities | Attacker mimics a known device | Correlate with port security, 802.1X, behavioral baselines |
| Wireless and out-of-band links | Cellular modems, undocumented Wi-Fi, USB networking | RF surveys, physical walkdown, switch-port audits |

[Inference] A passive-only inventory typically undercounts assets and understates firmware detail, so report coverage and confidence rather than presenting the list as complete.

---

### Coverage and Quality Metrics

| Metric | Definition |
| --- | --- |
| Discovery coverage | Assets in the inventory divided by estimated true asset population (from audits or procurement) |
| Attribute completeness | Fraction of assets with required fields populated (vendor, model, firmware, owner, zone) |
| Firmware visibility | Assets with known firmware/OS version divided by total assets |
| Freshness | Percentage of assets seen within the defined last-seen window |
| Unowned assets | Assets lacking a named business and technical owner |
| Unverified assets | Discovered devices not yet confirmed by an owner |
| Mean time to detect new asset | Delay between a device first appearing and its recording/alerting |

Coverage can be estimated from a sampled walkdown:

$$C = \frac{N_{found}}{N_{found} + N_{missed}} \times 100\%$$

where $N_{found}$ is the number of physically observed assets already present in the inventory and $N_{missed}$ is the number observed but absent. Extrapolate to the whole population only if the sample is representative, which is hard to guarantee in practice. [Inference]

---

### Implementation Methodology

1. **Define scope and objectives.** Decide which sites, zones, and Purdue levels are covered, and what the inventory must support (vulnerability management, segmentation, compliance).
2. **Engage stakeholders.** Involve operations, engineering, safety, IT security, and suppliers. Agree on change control for SPAN/TAP configuration.
3. **Collect existing records.** Import procurement data, network diagrams, I/O lists, engineering project files, and prior audits as a starting hypothesis.
4. **Plan sensor placement.** Select uplink and aggregation points that cover the most traffic, define mirror configurations, and verify switch capacity.
5. **Deploy passively.** Install sensors in a receive-only configuration, validate that traffic is arriving, and confirm no impact on the network.
6. **Baseline over time.** Observe for at least one full operating cycle (including shift changes, batch cycles, and maintenance activities) before declaring the baseline.
7. **Reconcile and validate.** Compare passive findings with existing records, resolve conflicts, and have owners confirm unknown devices.
8. **Fill gaps safely.** Add safe queries, config parsing, host agents, and walkdowns for silent and serial assets.
9. **Enrich.** Add criticality, zone, ownership, lifecycle, and vulnerability data.
10. **Integrate.** Feed the inventory into the CMDB, vulnerability management, SIEM, and segmentation tooling through APIs.
11. **Operate.** Review new-asset alerts, run audits, track metrics, and update procedures as the plant changes.

---

### Practical Examples

#### Example 1: Discovering an Undocumented Device

A passive sensor on a cell uplink reports a new MAC and IP exchanging EtherNet/IP implicit messaging with a drive.

1. DPI extracts the CIP identity: vendor ID, product name, revision.
2. The OUI agrees with the CIP vendor ID, raising confidence.
3. Reconciliation finds no matching asset, so it creates an "unverified" record and notifies the area engineer.
4. The engineer confirms it as a temporary replacement HMI panel installed during maintenance and records the owner and zone.
5. The inventory now flags the device for firmware review, and a vulnerability check finds an applicable advisory.

#### Example 2: Detecting an Address Conflict or Possible Spoofing

The same IP address appears with two different MACs in ARP traffic.

- Possible causes: a replaced NIC, a redundant pair using a floating address, a misconfiguration, or an attacker spoofing a PLC address.
- Investigation: check switch port bindings, ARP timing, whether both MACs respond simultaneously, and recent MOC records.
- Response: if benign, update the asset record and mark the redundancy mapping. If unexplained, escalate to incident response.

#### Example 3: Mapping Communications for Segmentation

An organization wants to partition a flat Level 1–2 network into zones. The passive baseline over six weeks yields a flow matrix showing which HMIs talk to which PLCs over which protocols and ports. That matrix drives conduit firewall rules (allow-list per flow), while unexplained flows are reviewed before being blocked.

| Source Role | Destination Role | Protocol/Port | Direction | Action |
| --- | --- | --- | --- | --- |
| HMI group | PLC group | EtherNet/IP 44818 | HMI initiates | Allow |
| Historian | PLC group | OPC UA 4840 / Modbus 502 (read) | Historian initiates | Allow (restrict to read) |
| Engineering workstation | PLC group | S7comm 102 | Initiates | Allow only in maintenance window |
| Unknown laptop | PLC group | Any | Initiates | Deny and alert |

---

### Common Pitfalls

- **Mirroring too little or too late.** One uplink mirror misses traffic that stays within an access switch.
- **Oversubscribed SPAN sessions** drop frames silently, so discovery looks complete but is not.
- **Declaring victory after a short capture.** Periodic devices and maintenance tools appear only occasionally.
- **Trusting the vendor from the OUI alone.** OEM relabeling, virtual MACs, and spoofing make OUI-only classification unreliable.
- **Using IP as the primary key.** Re-addressing and DHCP break asset continuity.
- **No ownership assignment.** Discovered assets with no owner never get patched, monitored, or retired.
- **Ignoring non-IP and serial assets**, which often sit beneath the most critical processes.
- **Running generic active scans** to "fill gaps" on live networks.
- **Letting the inventory go stale** because updates depend on manual effort.
- **Treating the tool's output as ground truth** without validation, especially for firmware versions and device roles.
- **Sensor security neglected.** Sensors hold sensitive network knowledge and sit near the control network, so they need hardening, access control, patching, and an isolated management path.
- **Privacy and policy conflicts** when packet captures contain credentials or personal data. Define retention and access rules.

---

### Security and Operational Considerations for the Inventory Itself

- The inventory is a **high-value target** because it describes the entire attack surface. Restrict access by role, encrypt data at rest and in transit, and log access.
- Keep sensors and the platform in a **dedicated management zone** with one-way or tightly controlled conduits to IT systems.
- Where data must flow to IT, prefer **data diodes or strictly filtered, outbound-initiated connections** from the OT side.
- Align retention of packet data with legal, safety, and incident-response needs.
- Plan for **sensor failure behavior**: a TAP in fail-open or fail-closed state determines whether the monitored link survives a sensor outage. Passive TAPs do not interrupt the link, which is generally preferred.

**Conclusion**

Asset inventory and passive discovery establish the factual foundation of OT security. Passive monitoring gives safe, continuous visibility into communicating devices, protocols, and relationships without risking the process, but it has predictable blind spots around silent, serial, encrypted, and unmirrored assets. A reliable inventory fuses passive evidence with safe queries, host data, configuration parsing, and physical audits, reconciles them with provenance and confidence, enriches them with criticality and ownership, and keeps them current through change control and automated alerts. The resulting dataset drives vulnerability prioritization, segmentation, anomaly detection, and incident response.

**Related Topics**

- Network segmentation, zones, and conduits (IEC 62443-3-2)
- Vulnerability and patch management in OT
- OT network monitoring and anomaly detection
- ICS protocol dissection (Modbus, EtherNet/IP, PROFINET, DNP3, S7comm, OPC UA, IEC 61850)
- SPAN, TAP, and packet broker design for industrial networks
- Zeek, Suricata, and Malcolm for ICS traffic analysis
- Software Bill of Materials (SBOM), VEX, and CSAF
- Configuration management and baseline monitoring
- Port security, 802.1X, and network access control
- CMDB integration and asset lifecycle management
- Purdue model and reference architectures
- Incident response and forensics in OT