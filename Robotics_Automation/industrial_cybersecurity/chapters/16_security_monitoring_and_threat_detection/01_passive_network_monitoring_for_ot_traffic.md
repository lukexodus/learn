## Passive Network Monitoring for OT Traffic


### Purpose and Scope

Passive network monitoring is the practice of **observing copies of network traffic** in an industrial environment, decoding it, and analyzing it for asset visibility, communication baselining, vulnerability context, and threat detection, **without transmitting packets toward the monitored devices**. It is the foundational detection technology for Operational Technology (OT) because it satisfies the constraints that make OT different from IT:

- **Availability and safety come first.** Controllers, protection relays, and legacy embedded devices can have fragile network stacks. A sensor that never sends traffic to them cannot destabilize them.
- **Endpoint agents are frequently impossible.** PLCs, RTUs, IEDs, drives, and smart instruments cannot host security agents, and many Level 2 systems are vendor-locked against third-party software.
- **Network behavior is highly deterministic.** Industrial networks carry a small, stable set of protocols between a known set of peers at predictable intervals, which makes behavioral baselining and anomaly detection unusually effective compared with enterprise IT.
- **Legitimate functions are the attack surface.** Many ICS attacks use valid protocol operations (program download, mode change, coil write, firmware update). Only deep protocol visibility with context can tell these apart from routine engineering.

In the Purdue Model, passive monitoring is typically deployed at the **Level 3 to Level 2 conduit, the Level 2 to Level 1 conduit, the industrial DMZ (Level 3.5), and inside critical cells**. In IEC 62443 terms, sensors are placed to observe **conduits** between **zones** and the internal traffic of high-criticality zones. Relevant guidance includes NIST SP 800-82 Rev. 3 (OT monitoring and detection), IEC 62443-3-3 (SR 6.1 audit log accessibility and SR 6.2 continuous monitoring), NERC CIP-007 R4 and CIP-005 (monitoring of electronic access and security events), and the MITRE ATT&CK for ICS knowledge base for detection mapping.

**Key Points**

- Passive monitoring provides **asset discovery, communication mapping, protocol-aware detection, and forensic evidence** from a single data source.
- **Sensor placement and traffic acquisition quality** (TAP versus SPAN, packet loss, VLAN visibility) determine the value of everything downstream.
- Detection combines **signatures** (known malicious patterns), **behavioral baselining** (deviation from learned normal), **policy rules** (allowlists of who may talk to whom and with which functions), and **integrity monitoring** (logic and firmware changes observed on the wire).
- Passive sensors are **blind to encrypted payloads, unmirrored segments, serial fieldbuses, and silent devices**, so they must be complemented by host logs, configuration management, and physical controls.
- The monitoring platform is itself a **high-value target** and must be segmented, hardened, and access-controlled.

### Traffic Acquisition Methods

Getting a complete and trustworthy copy of the traffic is the first design decision.

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Network TAP (passive optical or copper)** | Inline device that copies traffic from both directions of a link to a monitor port | Lossless, full-duplex copy, no dependence on switch CPU, passive optical TAPs need no power and cannot fail the link | Requires a brief link interruption to install, cost per link, cabling work |
| **Active (powered) TAP / bypass TAP** | Powered TAP, often with fail-open or bypass behavior | Supports inline tools and aggregation; regeneration | Power dependency; verify fail-safe behavior for the link |
| **SPAN / port mirroring** | Switch copies traffic from selected ports or VLANs to a monitor port | No new hardware or downtime, quick to enable | Can drop packets under load, shares switch resources, may alter timing, can mishandle VLAN tags or errors, oversubscription hides loss |
| **RSPAN / ERSPAN** | Mirrored traffic carried across switches or routed to a remote sensor | Centralized sensor placement | Added configuration, consumes trunk bandwidth, encapsulation overhead |
| **Packet broker (network packet broker)** | Aggregates, filters, load-balances, and deduplicates traffic from many TAPs and SPANs before delivery to sensors | Scales to many links, reduces sensor load, enables filtering (for example, drop bulk video or backup traffic) | Additional device to secure and monitor |
| **Unidirectional gateway feed** | Mirrored data forwarded across a hardware-enforced one-way boundary to sensors in a higher-trust zone | Strong isolation guarantee | Cost and complexity; sensor management must be planned without return paths |
| **Flow telemetry (NetFlow, IPFIX, sFlow)** | Summaries of conversations without payloads | Low overhead, wide coverage from existing switches | No deep protocol decoding, cannot see function codes or logic changes |
| **Infrastructure and log ingestion** | DHCP leases, ARP and MAC tables, firewall logs, syslog, authentication logs | Enriches identity and context | Not packet-level; depends on device logging support |

**Acquisition design guidance**

- Prefer **TAPs for critical conduits** (for example, the boundary between supervisory and control zones) and **SPAN for lower-criticality or hard-to-reach access-layer switches**, while monitoring SPAN health.
- Mirror **both directions** (ingress and egress) to preserve conversation symmetry; asymmetric capture breaks session reconstruction and produces false alerts.
- Mirror **trunk ports or uplinks** where practical to see inter-VLAN traffic, and include **VLAN tags** in the mirrored stream.
- Watch for **oversubscription**: mirroring several 1 Gbps ports to one 1 Gbps monitor port can drop packets during bursts. Track dropped-packet counters on the SPAN destination and sensor interfaces.
- Industrial ring and redundancy protocols (RSTP, MRP, DLR, PRP, HSR) affect where traffic flows. Capture points must account for **failover paths**, and PRP/HSR duplicates must be deduplicated to avoid double-counting.
- **Multicast and layer-2 protocols** (GOOSE, PROFINET RT, EtherNet/IP implicit I/O, LLDP) only appear on the segments where they flow; place sensors inside the relevant VLAN or switch domain.
- Note that **timestamp accuracy** matters for correlation. Use hardware timestamping on TAPs or NICs where available and synchronize sensor clocks with authenticated NTP or PTP.
- Do **not** assume that a sensor on the enterprise side sees plant-floor east-west traffic; it does not.

### Reference Architecture

===

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 520" width="920" height="520" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Passive OT Monitoring Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="920" height="520" fill="#ffffff" stroke="#333333" />
<text x="460" y="24" text-anchor="middle" font-size="15" font-weight="bold">Passive OT Monitoring Reference Architecture (svg_diagram)</text>
<rect x="20" y="42" width="880" height="86" fill="#eef4fb" stroke="#4a6fa5" stroke-dasharray="6,3" />
<text x="30" y="58" font-weight="bold" fill="#2c4a75">Enterprise IT / Security Operations</text>
<rect x="40" y="70" width="180" height="46" fill="#ffffff" stroke="#2c4a75" />
<text x="130" y="90" text-anchor="middle">SIEM / SOAR</text>
<text x="130" y="106" text-anchor="middle">(Correlation, Cases)</text>
<rect x="250" y="70" width="180" height="46" fill="#ffffff" stroke="#2c4a75" />
<text x="340" y="90" text-anchor="middle">SOC Analysts</text>
<text x="340" y="106" text-anchor="middle">(Triage, Response)</text>
<rect x="460" y="70" width="200" height="46" fill="#ffffff" stroke="#2c4a75" />
<text x="560" y="90" text-anchor="middle">CMDB / ITSM</text>
<text x="560" y="106" text-anchor="middle">(Change Ticket Correlation)</text>
<rect x="690" y="70" width="190" height="46" fill="#ffffff" stroke="#2c4a75" />
<text x="785" y="90" text-anchor="middle">Threat Intelligence</text>
<text x="785" y="106" text-anchor="middle">(Advisories, IOCs)</text>
<rect x="20" y="148" width="880" height="86" fill="#fff6e5" stroke="#b7791f" stroke-dasharray="6,3" />
<text x="30" y="164" font-weight="bold" fill="#8a5a0a">Industrial DMZ (Level 3.5)</text>
<rect x="40" y="176" width="220" height="46" fill="#ffffff" stroke="#8a5a0a" />
<text x="150" y="196" text-anchor="middle">Central Monitoring Console</text>
<text x="150" y="212" text-anchor="middle">(Management, Analytics)</text>
<rect x="290" y="176" width="200" height="46" fill="#ffffff" stroke="#8a5a0a" />
<text x="390" y="196" text-anchor="middle">Log Collector / Syslog</text>
<text x="390" y="212" text-anchor="middle">(Forward to SIEM)</text>
<rect x="520" y="176" width="180" height="46" fill="#ffffff" stroke="#8a5a0a" />
<text x="610" y="196" text-anchor="middle">PAM / Jump Host</text>
<text x="610" y="212" text-anchor="middle">(Sensor Admin Access)</text>
<rect x="730" y="176" width="150" height="46" fill="#ffffff" stroke="#8a5a0a" />
<text x="805" y="196" text-anchor="middle">Time Source</text>
<text x="805" y="212" text-anchor="middle">(NTP / PTP)</text>
<rect x="20" y="254" width="880" height="120" fill="#eaf7ee" stroke="#2f855a" stroke-dasharray="6,3" />
<text x="30" y="270" font-weight="bold" fill="#22643f">Monitoring Plane (Out-of-Band Management Network)</text>
<rect x="40" y="284" width="200" height="60" fill="#ffffff" stroke="#22643f" />
<text x="140" y="308" text-anchor="middle">Sensor A</text>
<text x="140" y="326" text-anchor="middle">(L3 to L2 Conduit)</text>
<rect x="270" y="284" width="200" height="60" fill="#ffffff" stroke="#22643f" />
<text x="370" y="308" text-anchor="middle">Sensor B</text>
<text x="370" y="326" text-anchor="middle">(Cell / Area Switch SPAN)</text>
<rect x="500" y="284" width="200" height="60" fill="#ffffff" stroke="#22643f" />
<text x="600" y="308" text-anchor="middle">Packet Broker</text>
<text x="600" y="326" text-anchor="middle">(Aggregate, Filter, Dedup)</text>
<rect x="730" y="284" width="150" height="60" fill="#ffffff" stroke="#22643f" />
<text x="805" y="308" text-anchor="middle">PCAP Storage</text>
<text x="805" y="326" text-anchor="middle">(Forensics)</text>
<rect x="20" y="394" width="880" height="110" fill="#fdeeee" stroke="#c53030" stroke-dasharray="6,3" />
<text x="30" y="410" font-weight="bold" fill="#8b1f1f">Monitored OT Network (Levels 0 to 3)</text>
<rect x="40" y="424" width="190" height="60" fill="#ffffff" stroke="#8b1f1f" />
<text x="135" y="448" text-anchor="middle">SCADA / HMI / Historian</text>
<text x="135" y="466" text-anchor="middle">(Level 2 to 3)</text>
<rect x="260" y="424" width="190" height="60" fill="#ffffff" stroke="#8b1f1f" />
<text x="355" y="448" text-anchor="middle">Industrial Switches</text>
<text x="355" y="466" text-anchor="middle">(TAP / SPAN Sources)</text>
<rect x="480" y="424" width="190" height="60" fill="#ffffff" stroke="#8b1f1f" />
<text x="575" y="448" text-anchor="middle">PLC / DCS / RTU</text>
<text x="575" y="466" text-anchor="middle">(Level 1)</text>
<rect x="700" y="424" width="180" height="60" fill="#ffffff" stroke="#8b1f1f" />
<text x="790" y="448" text-anchor="middle">Safety Systems / Drives</text>
<text x="790" y="466" text-anchor="middle">(Level 0 to 1)</text>
<line x1="355" y1="424" x2="140" y2="344" stroke="#555" />
<line x1="355" y1="424" x2="370" y2="344" stroke="#555" />
<line x1="140" y1="284" x2="150" y2="222" stroke="#555" />
<line x1="370" y1="284" x2="150" y2="222" stroke="#555" />
<line x1="390" y1="222" x2="130" y2="116" stroke="#555" />
<line x1="150" y1="222" x2="560" y2="116" stroke="#555" />
</svg>

===

The sensors receive mirrored copies from TAPs and SPAN sources in the monitored OT network, send analysis results and logs over a dedicated out-of-band management network to a console and log collector in the industrial DMZ, and forward normalized events to the enterprise SIEM. Sensor management access is brokered through PAM.

### Protocol Visibility and Deep Packet Inspection

OT-aware sensors implement **deep packet inspection (DPI)** parsers for industrial protocols so that detection logic can reason about **functions, objects, and values** rather than only IP addresses and ports.

| Protocol Family | Examples | Security-Relevant Fields and Functions |
| --- | --- | --- |
| **General industrial Ethernet** | Modbus/TCP, EtherNet/IP with CIP, PROFINET (DCP, RT, IO), S7comm, OMRON FINS, MELSEC, BACnet | Function codes (read, write, program download, stop CPU), object identifiers, device identity, mode changes |
| **Utility and grid** | DNP3, IEC 60870-5-104, IEC 61850 MMS and GOOSE/SV, ICCP/TASE.2 | Control commands (select-before-operate, direct operate), file transfer, restart commands, GOOSE message spoofing indicators |
| **Unified architecture and middleware** | OPC UA, OPC Classic (DCOM), MQTT, AMQP | Security mode and policy, session creation, method calls, browse and write operations, topic and payload anomalies |
| **Building and other** | BACnet, LonWorks, KNX gateways | Object writes, device discovery, priority arrays |
| **IT protocols within OT** | SMB, RDP, SSH, HTTP/HTTPS, DNS, LDAP, Kerberos, NTP, SNMP, syslog | Lateral movement, credential use, remote access, exfiltration, time manipulation |

**Illustrative dissection of a Modbus/TCP write request** (concept: what a DPI parser extracts):

```text
TCP 10.20.4.11:49712 -> 10.20.4.31:502
MBAP Header:
  Transaction ID: 0x0A3F
  Protocol ID:    0x0000
  Length:         6
  Unit ID:        1
PDU:
  Function Code:  0x06 (Write Single Register)
  Register Addr:  0x0104 (40261)
  Value:          0x0FA0 (4000)
Derived event:
  src_role=HMI, dst_role=PLC, function=write_single_register,
  target_object=holding_register:40261, value=4000,
  first_seen_for_pair=false, within_baseline=false (value exceeds learned range 0-1500)
```

**Deep parsing benefits**

- Distinguish **read from write** and **operational from engineering** functions.
- Identify **program download, firmware update, mode change (RUN/PROGRAM), and CPU stop** operations.
- Extract **device identity** (vendor, model, firmware) for asset inventory and vulnerability mapping.
- Track **process values and setpoints** in some platforms, enabling detection of out-of-range or implausible commands (a lightweight form of process-aware monitoring).

**Limitations**

- **Proprietary or undocumented protocols** may appear as "unknown" and are visible only as flows.
- **Encrypted protocols** (TLS-protected OPC UA, secured DNP3, IPsec/MACsec tunnels, HTTPS) reduce visibility to metadata (endpoints, timing, volume, certificate details) unless decryption is legitimately arranged. Encryption is desirable for security, so monitoring design should shift toward **endpoint logs, certificate monitoring, and metadata analytics** for those links.
- **Parser correctness** varies by vendor and protocol version; test with representative captures. [Unverified] Coverage depth and accuracy for specific vendor dialects differ across monitoring products and should be validated in a lab.

### Detection Techniques

Effective OT detection layers multiple techniques because each has different strengths.

#### 1. Asset Discovery and Inventory

Sensors passively build a device inventory from observed traffic: MAC OUI and vendor, IP addresses, protocols, roles (PLC, HMI, engineering workstation), firmware and model when present in protocol exchanges, and communication peers. New device appearance is itself a detection event (rogue device or unplanned addition). This inventory feeds vulnerability and patch management, and its accuracy is discussed in the passive-versus-active discovery context.

#### 2. Communication Baselining and Anomaly Detection

The sensor learns normal behavior over a **learning period** (commonly days to weeks, spanning operating modes, shifts, and maintenance cycles) and then alerts on deviations:

- **New communication pair:** a host that never spoke to a PLC now does.
- **New protocol or function code** between a known pair.
- **Changed periodicity:** polling interval shifts or bursts.
- **Volume anomalies:** unusual data transfer sizes.
- **New engineering activity:** program download or mode change from an unusual source or time.
- **Value anomalies:** setpoints or commands outside learned ranges, where the platform supports value inspection.

Baselines should be **versioned and reviewed**, and re-learned deliberately after approved architecture changes. [Inference] Learning during an abnormal period (for example, an incident or unusual outage) can bake malicious behavior into the baseline, so learning windows should be validated by operations.

A simple statistical illustration for periodicity anomaly detection uses a z-score over inter-arrival times of a polling relationship:

$$z = \frac{x - \mu}{\sigma}$$

where $x$ is the observed interval, $\mu$ the learned mean, and $\sigma$ the learned standard deviation. An alert is raised when $|z|$ exceeds a threshold tuned to the relationship's jitter. Real platforms use richer models, but the principle is the same: deterministic industrial traffic makes small deviations statistically visible.

#### 3. Policy and Allowlist Rules

Explicit rules encode the intended architecture, independent of learned behavior:

- Only approved engineering workstations may issue program download or firmware update functions.
- Only the SCADA master may write to specific RTU points.
- No traffic may cross from the supervisory zone to the safety zone except defined flows.
- No connections from OT zones to the internet.

Policy rules are the passive counterpart to firewall policy and provide a **verification of the segmentation actually in effect** (detecting rules that are too permissive or bypassed).

#### 4. Signature and Indicator-Based Detection

- **IDS-style signatures** for known exploits, malware families, and ICS-specific tooling (for example, network patterns associated with published frameworks such as INCONTROLLER/PIPEDREAM, Industroyer, or TRITON-related communications).
- **Indicators of compromise** from advisories (IP addresses, domains, file hashes, JA3/JA4 TLS fingerprints, user-agent strings).
- **Vulnerability-specific detections** (virtual-patching-style rules) for unpatchable assets.
- Open-source rule ecosystems (Suricata and Snort rules, Zeek scripts and packages) and commercial signature feeds can be used, subject to OT testing for false positives and performance.

#### 5. Integrity and Change Detection

Because passive sensors see program downloads and firmware transfers, they can:

- Flag **logic or firmware changes** and correlate them with approved change tickets and authorized sources.
- Track **controller mode changes** (RUN to PROGRAM) and **CPU stop** commands.
- In some platforms, compare **program hashes or configuration snapshots** obtained through observed transfers to baselines.

#### 6. Security Posture and Hygiene Findings

Passive analysis also surfaces weaknesses: cleartext protocols (Telnet, FTP, HTTP, SNMPv1/v2c), default or weak authentication exchanges, expired certificates, deprecated protocol versions (SMBv1, TLS 1.0), unencrypted management sessions, and dual-homed devices bridging zones. These become hygiene findings feeding remediation and compensating control decisions.

#### 7. Threat Hunting and Retrospective Analysis

Retained metadata and selective packet capture support hunting: searching historical traffic for newly published indicators, tracing lateral movement, and reconstructing incidents.

### Mapping to MITRE ATT&CK for ICS

Passive monitoring provides direct detection opportunities for many ATT&CK for ICS techniques.

| Technique (ATT&CK for ICS) | Passive Monitoring Detection Idea |
| --- | --- |
| Program Download / Modify Program | Alert on program download functions from unapproved sources or outside change windows |
| Change Operating Mode | Detect CPU mode transitions (RUN to PROGRAM/STOP) not tied to approved work |
| Unauthorized Command Message / Modify Parameter | Detect write commands to controllers from non-baselined hosts or with out-of-range values |
| Manipulation of View / Spoof Reporting Message | Detect anomalies in reporting message patterns and inconsistencies between related data streams (where supported) |
| Remote Services / Valid Accounts (in IT/OT boundary) | Detect RDP, SSH, or VPN sessions into OT zones from unexpected sources |
| Network Sniffing / Network Connection Enumeration | Detect scanning behavior, broadcast enumeration, and unusual discovery protocol use |
| Firmware Modification | Detect firmware transfer functions and unexpected update traffic |
| Denial of Service / Block Command Message | Detect flooding, repeated resets, and protocol errors against controllers |
| Lateral Tool Transfer / Exploitation of Remote Services | Detect SMB file transfers, exploit patterns, and unusual service access across zones |
| Data Historian Compromise / Exfiltration | Detect anomalous data flows from historians and DMZ servers |

[Unverified] Technique names and identifiers are revised across ATT&CK for ICS releases; confirm against the current matrix when building detection mappings.

### Data Handling: Metadata, PCAP, and Storage

| Data Type | Use | Storage Considerations |
| --- | --- | --- |
| **Full packet capture (PCAP)** | Forensics, deep investigation, protocol research | High storage cost; retain in a ring buffer with triggered longer retention for alerts; protect because payloads may contain credentials and process data |
| **Protocol metadata / logs (for example, Zeek-style logs)** | Baselines, hunting, correlation | Compact; retain for months to years per policy |
| **Alerts and events** | Triage and reporting | Forward to SIEM with enrichment |
| **Asset inventory records** | CMDB and vulnerability mapping | Sync with CMDB; version changes |
| **Flow records** | Long-term communication trend analysis | Very compact |

Storage sizing can be approximated from sustained throughput and retention:

$$Storage_{PCAP} \approx Throughput \times Retention \times (1 + Overhead)$$

where throughput is the average captured rate (in bytes per second), retention is the desired duration in seconds, and overhead accounts for indexing and metadata. Industrial networks are often low-bandwidth (tens to hundreds of Mbps at aggregation points), which makes multi-week PCAP retention feasible at reasonable cost, in contrast to many enterprise networks. [Inference] Sites with video or high-volume historian replication on the monitored links should filter such traffic at the packet broker to preserve storage for control traffic.

**Retention and legal considerations:** Align retention with regulatory requirements (for example, NERC CIP-007 R4 log retention expectations where applicable, verify current values), incident response needs, and privacy or labor rules (packet captures can contain personal data). Protect captures with encryption at rest, access control, and integrity protection.

### Illustrative Open-Source Building Blocks

Many programs prototype or complement commercial platforms with open-source tools. Behavior varies by version and configuration; validate in a lab.

**Zeek** provides protocol analyzers and structured logs, with community ICS protocol packages for several industrial protocols. Example of extracting Modbus function-code activity from Zeek logs:

```bash
# List Modbus function-code usage per source/destination pair (Zeek modbus.log, if the analyzer is enabled)
zcat modbus.*.log.gz | zeek-cut id.orig_h id.resp_h func \
| sort | uniq -c | sort -nr | head -20
```

**Suricata** can apply signatures and, for some protocols, application-layer parsing (Modbus and DNP3 parsers are available in Suricata builds). Illustrative rule concept alerting on Modbus write functions from a non-approved source (adapt to the deployed version and syntax; test for false positives):

```text
# Suricata-style concept: alert on Modbus write requests from sources not in the approved list
alert modbus !$APPROVED_MODBUS_MASTERS any -> $PLC_NET 502 (
  msg:"OT Modbus write from non-approved source";
  modbus: function 6;   # Write Single Register (also consider functions 5, 15, 16)
  classtype:policy-violation; sid:1000001; rev:1;
)
```

**Correlation with change management** (pseudo-SIGMA style):

```yaml
title: Controller Program Download Without Approved Change
logsource:
  product: ot_network_monitoring_and_itsm
detection:
  observed:
    event_type: [program_download, firmware_update, cpu_mode_change]
  authorized:
    ticket_state: [approved, in_progress]
    ticket_ci: same_as_target_asset
    source_host: in_ticket_authorized_list
    time: within_ticket_window
  condition: observed and not authorized
level: high
description: Flags controller modification activity observed on the network that does not match an approved, in-window change from an authorized source.
```

### Deployment Methodology

```mermaid
flowchart TD
    A[Define objectives and scope: visibility, detection, compliance] --> B[Map network architecture, zones, conduits, criticality]
    B --> C[Select acquisition points: TAPs for critical conduits, SPAN elsewhere]
    C --> D[Design sensor and management architecture: out-of-band, PAM, segmentation]
    D --> E[Lab or pilot: validate parsers, load, false positives on representative traffic]
    E --> F[Phased rollout: DMZ and conduits first, then cells and critical zones]
    F --> G[Learning period: baseline with operations review]
    G --> H[Tune: policy rules, allowlists, alert thresholds, suppress known-benign]
    H --> I[Integrate: SIEM, ticketing, CMDB, PAM, threat intel]
    I --> J[Operationalize: playbooks, roles, shift coverage, escalation to operations]
    J --> K[Continuously improve: detection coverage review, purple-team tests, baseline re-learning after change]
    K --> C
```

===

**Phase guidance**

1. **Objectives and scope:** Define whether the priority is asset inventory, detection, compliance evidence, or all three; identify crown-jewel zones.
2. **Architecture review:** Document zones, conduits, switch topology, redundancy protocols, and existing logging. Identify the **highest-value observation points** (conduits and choke points).
3. **Acquisition design:** Choose TAP or SPAN per link, verify that mirrored streams include required VLANs and both directions, and size sensors for peak throughput plus decoding overhead.
4. **Management plane:** Use a dedicated **out-of-band management network**. Sensors must not create new routable paths between zones. Restrict sensor administration to PAM-brokered sessions with MFA, and forward events one way where policy requires.
5. **Pilot and validation:** Deploy to a representative segment in a lab or low-criticality area, verify protocol parsing accuracy, packet loss, CPU and memory use, and alert quality before wide deployment.
6. **Rollout:** Start with the DMZ and inter-zone conduits, then extend into cell and area networks and critical zones. Coordinate switch configuration changes (SPAN sessions, TAP installation) through change management, since even passive acquisition changes touch network infrastructure.
7. **Learning and tuning:** Run the learning period across operating modes. Review baselines with operations to identify legitimate but rare events (quarterly maintenance, batch changeovers). Tune alert severity, suppress benign patterns with documented justification, and convert repeated true positives into policy rules.
8. **Integration:** Send alerts to the SIEM with asset context (criticality, owner, zone, Purdue level), link to ticketing and CMDB, and enrich with threat intelligence.
9. **Operational readiness:** Define who monitors alerts (SOC, OT engineers, shift supervisors), escalation paths, and **joint IT-OT playbooks** specifying safe response actions (for example, avoid automated containment that could interrupt a process).
10. **Continuous improvement:** Review detection coverage against ATT&CK for ICS, run purple-team exercises using safe simulation, and revalidate after architecture changes.

### Security of the Monitoring Infrastructure

Sensors and consoles hold sensitive data and see the entire OT network, so they are attractive targets and potential pivot points.

- **Sensors' capture interfaces should be receive-only** (no IP address, no transmit capability where hardware allows, or configured to drop any transmitted frames). Confirm that a TAP or SPAN monitor port cannot inject traffic back into the production network.
- **Segment the management network** and restrict it with firewall allowlists; no direct internet access from sensors.
- **Harden and patch** sensor operating systems and applications under change control; disable unused services; use signed updates delivered through the DMZ.
- **Strong authentication** (MFA via PAM), role-based access, and audit logging for console access.
- **Encrypt** sensor-to-console and console-to-SIEM communications, and encrypt stored PCAP and configuration data.
- **Protect detection content integrity:** rules, baselines, and allowlists are configuration items under change control, since an attacker who can edit them can blind the system.
- **Monitor the monitors:** alert on sensor health failures, packet-drop spikes, stopped log forwarding, and configuration changes.
- **Resilience:** Plan for sensor failure without production impact (passive TAPs fail safely; verify that SPAN misconfiguration cannot degrade switch performance), and maintain spare sensors and configuration backups.

### Limitations and Complementary Controls

| Limitation | Impact | Complement |
| --- | --- | --- |
| Encrypted traffic | Payload invisible | Endpoint and application logs, certificate monitoring, metadata analytics, decryption at approved gateways where lawful and safe |
| Unmonitored segments | Blind spots | Additional sensors, flow telemetry from switches, architecture reviews |
| Serial and non-Ethernet fieldbuses | Invisible to network sensors | Serial-aware taps, gateway logging, physical security, protocol converters with logging |
| Silent or standby devices | Not discovered | Authenticated queries during maintenance, engineering exports, walk-downs |
| Host-level compromise details | Limited to network effects | Host EDR where supported, allowlisting logs, FIM, Windows event logs on Level 2 and 3 systems |
| Process-level manipulation via valid values | Hard to judge without process context | Process-aware monitoring, historian analytics, safety system independence, operator alarms |
| Baseline poisoning and alert fatigue | Reduced trust | Governance of learning, tuning discipline, metrics |
| Packet loss from oversubscribed SPAN | False negatives | TAPs, packet brokers, loss monitoring |
| Physical attacks | Not seen on the network | Physical access controls and tamper detection |

### Regulatory and Framework Mapping

| Framework | Relevance |
| --- | --- |
| **IEC 62443-3-3** | SR 6.1 (audit log accessibility) and SR 6.2 (continuous monitoring) requirements at system level |
| **IEC 62443-2-1** | Security monitoring processes within the security management system |
| **NIST SP 800-82 Rev. 3** | OT monitoring, logging, and anomaly detection guidance |
| **NIST SP 800-53 (AU, SI, CA families)** | AU-6 (audit review), SI-4 (system monitoring), CA-7 (continuous monitoring) |
| **NERC CIP-005, CIP-007 R4, CIP-015** | Electronic access monitoring, security event monitoring, and (where applicable) internal network security monitoring for BES Cyber Systems; verify current requirements and effective dates |
| **NIS2 and sector rules** | Detection and incident-handling obligations for essential entities |
| **MITRE ATT&CK for ICS** | Adversary technique taxonomy for detection engineering and coverage assessment |
| **CISA guidance and joint advisories** | Recommendations on OT monitoring, indicators, and hunting |

**Note:** Verify the current text, applicability, and effective dates of each framework and regulation.

### Metrics

- **Visibility coverage:** Percentage of critical zones and conduits monitored; percentage of assets observed at least once in a defined period.
- **Acquisition quality:** Packet-drop rate at SPAN and sensor interfaces; percentage of critical links on TAPs.
- **Protocol decode rate:** Share of traffic decoded by DPI versus classified as unknown.
- **Detection performance:** Alert volume, true-positive rate, false-positive rate, and time to triage (mean time to acknowledge) and to resolve.
- **Baseline health:** Age of last baseline review; number of unresolved baseline deviations.
- **Change correlation:** Percentage of observed controller changes matched to approved tickets; count of unmatched changes.
- **Hygiene findings:** Number of cleartext management protocols, default-credential indicators, and unexpected cross-zone flows, with remediation trend.
- **Detection coverage:** Percentage of relevant ATT&CK for ICS techniques with at least one tested detection.
- **Sensor availability and health:** Uptime and alert-forwarding success.
- **Exercise results:** Detection rate in purple-team tests.

### Common Pitfalls

- **Deploying sensors without validating traffic acquisition,** then trusting a system that is silently dropping or never receiving key traffic.
- **Oversubscribed SPAN sessions** that cause packet loss and false confidence.
- **Monitoring only the IT/OT boundary,** missing east-west movement inside plant-floor networks.
- **Skipping the learning-period review with operations,** producing noisy alerts or baselining malicious activity.
- **Alert overload from untuned default rules,** leading operators and SOC analysts to ignore the system.
- **Treating unknown protocols as benign** rather than tracking them as visibility gaps.
- **Automatic blocking or containment actions** triggered by unvalidated alerts on production networks, risking process disruption.
- **Leaving the sensor management interface on the production network** or exposed to IT with weak authentication.
- **Failing to secure and back up detection content,** allowing tampering or loss.
- **Ignoring encrypted links,** assuming encryption means safety without alternate visibility.
- **No integration with change management,** so every legitimate engineering activity looks suspicious and true unauthorized change is hidden in the noise.
- **Not staffing or training for OT context:** SOC analysts lacking process knowledge may misinterpret alerts; OT engineers lacking security context may dismiss real signals.
- **Underestimating storage and retention needs** or retaining sensitive PCAP without protection.
- **Assuming passive monitoring replaces other controls** rather than complementing segmentation, hardening, and access control.

**Example**

A chemical plant deploys passive monitoring across its control network.

1. **Design:** Passive optical TAPs are installed on the two redundant uplinks between the Level 3 operations network and the Level 2 supervisory network, and on the aggregation links of three critical process-unit switch stacks. SPAN sessions cover lower-criticality utility switches. A packet broker aggregates and deduplicates traffic (removing PRP duplicates and filtering out historian backup replication) before delivery to two sensors. A dedicated out-of-band management network connects sensors to a console in the industrial DMZ, and administrative access flows through the PAM jump host with MFA.
2. **Validation:** In a lab replay of representative captures, the team verifies decoding for CIP, S7comm, Modbus, OPC UA, and DNP3, and identifies that a vendor-specific protocol on one reactor cell is classified unknown. That gap is recorded as an accepted visibility limitation with compensating monitoring at the cell's firewall.
3. **Learning period:** Operations reviews baselines gathered over three weeks spanning a batch changeover and a maintenance shift, adding rare quarterly calibration traffic as an approved pattern.
4. **Policy rules:** The team encodes that only two engineering workstations may issue program download and mode-change functions, and only during approved change windows tied to open tickets.
5. **Detection in action:** Weeks later, the platform alerts on a CPU stop command and a program download sent to a packaging-line PLC from a contractor laptop that had been connected to an unused switch port. The alert correlates with no change ticket, is triaged jointly by the SOC and the on-shift controls engineer, the port is disabled, the laptop is quarantined for forensic review, and the controller logic is compared against the approved baseline and restored. The event is documented, and 802.1X port security is added to the remaining unused ports.
6. **Improvement:** A purple-team exercise using safe simulated Modbus writes validates detection coverage, and the results drive additional rules for setpoint out-of-range detection.

**Output**

The plant maintains a documented monitoring architecture, a validated inventory of observed assets with roles and firmware, versioned baselines and policy rules, alert records correlated with change tickets, retained protocol metadata and triggered PCAP for investigations, health metrics for acquisition quality and sensors, and reports showing coverage of critical conduits and ATT&CK for ICS techniques, along with a register of visibility gaps and their compensating measures.

**Conclusion**

Passive network monitoring gives OT defenders a safe, continuous, and context-rich view of industrial communications without adding risk to fragile devices. Its value depends on disciplined engineering: complete and reliable traffic acquisition through well-chosen TAPs and SPANs, accurate protocol decoding, layered detection that blends baselines, policy rules, signatures, and integrity monitoring, tight integration with change management and asset inventory, and joint IT-OT operational processes that respond safely. Because passive sensors cannot see encrypted payloads, unmirrored segments, serial links, or host internals, they must be complemented by endpoint logging, configuration management, segmentation, access control, and physical security, and the monitoring infrastructure itself must be hardened as a critical asset. Protocol coverage, alert behavior, and platform performance vary by product, version, and environment, so parsers, rules, and acquisition designs should be validated against representative traffic in a lab and introduced through management of change.

**Related Topics**

- Network TAP, SPAN, and packet broker design for industrial networks
- Deep packet inspection of industrial protocols (CIP, S7comm, Modbus, DNP3, IEC 61850, OPC UA)
- Baselining and behavioral anomaly detection for deterministic OT traffic
- Suricata and Zeek for OT network security monitoring
- MITRE ATT&CK for ICS detection engineering and coverage mapping
- Correlating OT network alerts with change management and ITSM tickets
- Process-aware and value-based anomaly detection for setpoint manipulation
- SIEM integration and OT-specific correlation rules
- Threat hunting with retained protocol metadata and PCAP in OT
- Joint IT-OT incident response playbooks and safe containment actions