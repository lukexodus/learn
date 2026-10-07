## Closing the Visibility Gap Across the IT and OT Boundary


### Overview

The **IT/OT visibility gap** is the set of blind spots that exist where enterprise information technology (IT) networks meet operational technology (OT) networks. It arises because the two domains evolved separately, with different owners, tools, protocols, priorities, and data models. Security teams that can see the enterprise clearly often see almost nothing below the industrial DMZ, while OT engineers who understand the process often have no view into how an adversary could reach it.

Most publicly documented OT intrusions cross this boundary. An adversary who gains a foothold in the enterprise network typically moves toward OT by abusing credentials, remote access, shared services, or dual-homed systems. Detecting that movement requires telemetry, context, and correlation that span both sides.

**Key Points**

- The boundary is not a single firewall. It is a collection of conduits: the industrial DMZ, remote access paths, shared identity infrastructure, data replication links, patch and update channels, vendor connections, and removable media workflows.
- Visibility must answer four questions: **what exists** (assets), **who talks to whom** (communications), **who is acting** (identities and sessions), and **what changed** (configuration, logic, and firmware).
- Closing the gap requires technology, architecture, process, and people. A tool deployment alone does not produce a shared operating picture.
- Visibility efforts must never reduce availability or safety. Passive collection is the default in control-level networks.

### Anatomy of the Visibility Gap

#### Why the gap exists

| Root Cause | Description | Consequence |
| --- | --- | --- |
| **Organizational separation** | IT security and OT engineering report to different leaders with different KPIs (confidentiality versus availability and safety) | Duplicate or conflicting tooling, unclear ownership of the boundary |
| **Protocol diversity** | OT uses Modbus/TCP, DNP3, EtherNet/IP (CIP), S7comm, PROFINET, OPC UA, IEC 61850, and proprietary protocols that IT tools do not decode | IT network monitoring sees opaque traffic on unfamiliar ports |
| **Device constraints** | PLCs, RTUs, and legacy HMIs often cannot run agents or generate rich logs | No host telemetry from a large share of assets |
| **Architectural blind spots** | Traffic within a switch, serial links, wireless links, and out-of-band vendor access paths bypass central monitors | Lateral movement and remote sessions go unrecorded |
| **Identity fragmentation** | Local accounts, shared credentials, vendor accounts, and separate directories for OT | Actions cannot be attributed to individuals |
| **Data model mismatch** | IT tools model hosts and users; OT models tags, processes, and control loops | Alerts lack process meaning for operators |
| **Change control mismatch** | OT changes are gated by maintenance windows and safety review; IT changes are frequent | Baselines drift without documentation |
| **Sensitivity and trust** | OT teams may distrust IT tooling touching production networks | Deployments stall or are limited to the perimeter |

#### Categories of blind spots

1. **Asset blind spots**: Unknown or undocumented devices, shadow connections, rogue wireless access points, and cellular gateways.
2. **Network blind spots**: East-west traffic inside control zones, traffic within a single switch or virtual environment, encrypted tunnels, and serial-to-Ethernet gateways.
3. **Identity blind spots**: Shared engineering accounts, vendor credentials, service accounts spanning IT and OT, and local administrator use on HMIs.
4. **Process blind spots**: Changes to controller logic, setpoints, alarm limits, and safety system configurations that occur without any network-visible security event.
5. **Supply-chain and third-party blind spots**: Vendor remote sessions, integrator laptops, and update packages.
6. **Temporal blind spots**: Missing or unsynchronized timestamps that prevent event correlation across domains.

### The Boundary as a Set of Conduits

The Purdue model and IEC 62443 zones-and-conduits model both frame the boundary as controlled communication paths. Each conduit is a place where telemetry should be captured.

```mermaid
flowchart TB
    subgraph IT["Enterprise IT (Levels 4-5)"]
        AD["Active Directory / IdP"]
        ERP["ERP / MES / Business apps"]
        SIEM["SIEM / SOC"]
        EDR["EDR / XDR console"]
        VULN["Vulnerability management"]
    end
    subgraph DMZ["Industrial DMZ (Level 3.5)"]
        JH["Jump / bastion hosts"]
        PAT["Patch and update relay"]
        HREP["Historian replica"]
        RAG["Remote access gateway"]
        FW1["IT/DMZ firewall"]
        FW2["DMZ/OT firewall"]
    end
    subgraph OT["OT Network (Levels 0-3)"]
        EWS["Engineering workstations"]
        HMI["HMI / SCADA"]
        HIST["Primary historian"]
        PLC["PLC / RTU / DCS"]
        OTS["Passive OT sensor"]
    end
    ERP -- "Conduit 1: data exchange" --> HREP
    AD -- "Conduit 2: identity / Kerberos / LDAP" --> JH
    VULN -- "Conduit 3: scanning (restricted)" --> FW1
    RAG -- "Conduit 4: vendor / remote access" --> JH
    PAT -- "Conduit 5: patch and update" --> EWS
    JH -- "Conduit 6: administrative RDP/SSH" --> EWS
    HIST -- "Conduit 7: replication" --> HREP
    OTS -. "SPAN/TAP on conduits" .-> FW2
    FW1 -. "logs" .-> SIEM
    FW2 -. "logs" .-> SIEM
    OTS -. "alerts, asset data" .-> SIEM
    JH -. "session recordings, auth logs" .-> SIEM
```

#### Conduit inventory and telemetry requirements

| Conduit | Typical Protocols | Minimum Telemetry Needed |
| --- | --- | --- |
| **Data replication** (historian to enterprise) | OPC UA, OPC DA over DCOM, database replication, PI-to-PI | Flow logs, connection start/stop, replication account authentication |
| **Identity and directory** | Kerberos, LDAP/S, NTLM, RADIUS, TACACS+ | Authentication logs, ticket requests, group changes, trust changes |
| **Remote access** | RDP, SSH, VPN, vendor remote tools, cellular gateways | Session start/stop, user, source, destination, session recording, MFA outcome |
| **Patch and update** | WSUS, SCCM/MECM, vendor update servers, file transfer | Package approval and delivery logs, hash validation, target list |
| **Vulnerability and asset scanning** | SNMP, WMI, SMB, custom vendor queries | Scan schedule, scan source, targets, scan profile |
| **File and media transfer** | SMB, SFTP, removable media | File hashes, source, destination, malware scan results |
| **Monitoring and management** | Syslog, SNMP, agent traffic, NTP | Configuration change logs, management session logs |
| **Physical and out-of-band** | Cellular modems, serial gateways, direct vendor lines | Device inventory, connection records (where available), physical access logs |

**Key Points**

- Every conduit should have an owner, a documented purpose, allowed sources and destinations, and defined telemetry.
- Undocumented conduits (for example, an engineer's cellular hotspot connected to a control network) are among the most serious gaps and must be discovered through scanning, inventory reconciliation, and wireless surveys.

### Visibility Pillars

Closing the gap is easier to plan when broken into pillars. Each pillar answers a different question and uses different data sources.

| Pillar | Question | Primary Data Sources |
| --- | --- | --- |
| **Asset visibility** | What devices exist, and what are they? | Passive discovery, active queries (where safe), CMDB, engineering records, switch tables |
| **Network visibility** | Who talks to whom, over which protocols? | SPAN/TAP sensors, NetFlow/IPFIX, firewall logs, protocol logs |
| **Identity visibility** | Which person or service performed an action? | Directory logs, PAM/session recordings, VPN and remote access logs, HMI login logs |
| **Endpoint visibility** | What is happening on Windows/Linux OT hosts? | Windows Event Forwarding, Sysmon, EDR (where supported), application logs |
| **Process and configuration visibility** | What changed on controllers and in the process? | Controller change detection, project-file hashing, historian analytics, alarm and event logs |
| **Vulnerability and exposure visibility** | Where are we weak? | Passive detection of firmware versions, vendor advisories, safe authenticated scans |
| **Threat visibility** | Who is targeting us, and how? | Threat intelligence, detection content, hunting results |

### Passive Network Visibility Across the Boundary

#### Sensor placement

Passive monitoring captures mirrored traffic and decodes industrial protocols without sending packets into the control network.

**Placement priorities**

1. **At the DMZ/OT firewall or the switch behind it**: Captures all IT-to-OT and OT-to-IT flows, which is the highest-value single location.
2. **On the inter-zone switches at Level 3 and Level 2**: Captures east-west traffic between supervisory systems, historians, and engineering workstations.
3. **Near critical process areas** (for example, a safety or turbine control network): Captures controller-level protocol activity.
4. **At remote-site aggregation points**: Sites connected over WAN, cellular, or radio need local sensors with summarized data forwarded to a central platform.

**SPAN versus TAP**

| Feature | SPAN / Port Mirror | Network TAP |
| --- | --- | --- |
| Cost | Low (switch feature) | Higher (hardware) |
| Frame loss under load | Possible; mirrored traffic is lower priority than production | None for passive TAPs |
| Configuration risk | Misconfiguration or remote change may alter mirrored data | Physical and tamper-resistant |
| Visibility of errors and physical-layer frames | Often filtered | Full fidelity |
| Suitable for | Non-critical segments, initial pilots | Critical links, forensic-grade capture |

**Example**

A minimal switch SPAN configuration (Cisco IOS-style, illustrative; syntax varies by platform and version):

```text
monitor session 1 source interface Gi1/0/1 - 4 both
monitor session 1 destination interface Gi1/0/24
```

#### What passive sensors provide

- **Asset discovery**: Vendor, model, firmware, MAC/IP, protocol roles, and Purdue level inferred from traffic.
- **Communication baselines**: Which hosts communicate with which controllers, over which function codes, and how frequently.
- **Protocol-aware detections**: Program downloads, CPU stop commands, unauthorized writes, and unusual function codes.
- **Vulnerability context**: Firmware version identification matched against advisories.
- **Cross-boundary flow mapping**: A visual and queryable map of all IT-to-OT conduits.

#### Limitations

- Encrypted protocols (for example, OPC UA with Sign & Encrypt, IEC 62351, or VPN tunnels) hide payload content. Detection then relies on metadata, endpoint logs, and application audit events.
- Traffic that never crosses a monitored switch (serial links, direct cabling, and same-switch traffic without mirroring) is invisible.
- Sensor capacity must match mirrored traffic volume to avoid packet loss, which produces false negatives.
- Passive discovery may miss silent devices that never transmit, so it should be complemented with safe, approved active methods and engineering records.

### Endpoint and Log Visibility

#### Windows-based OT hosts

HMIs, SCADA servers, engineering workstations, and historians typically run Windows and can generate rich logs.

**Recommended event sources**

| Source | Examples | Notes |
| --- | --- | --- |
| Windows Security log | 4624/4625 logon, 4648 explicit credentials, 4672 privileged logon, 4688 process creation, 4720/4732 account and group changes, 1102 log cleared | Enable command-line auditing for 4688 where feasible |
| Sysmon | Process creation, network connections, image loads, registry changes | Requires testing on legacy or resource-constrained hosts |
| PowerShell logging | Script block logging (4104) | Useful for detecting living-off-the-land activity |
| Application logs | Vendor engineering software logs, SCADA audit logs, historian audit tables | Often unstructured and vendor-specific |
| USB and removable media events | Device insertion and mass storage activity | Critical for detecting media-borne threats |

**Collection via Windows Event Forwarding** avoids agents on hosts that cannot support them, and the WEC server can be placed within the OT zone with a controlled forward to the enterprise SIEM.

#### Endpoint detection where supported

Some OT-safe endpoint tools operate in a low-impact or monitor-only mode. Deployment should follow vendor guidance, testing on non-production systems, and OT vendor compatibility statements [Inference: compatibility with specific SCADA and DCS software differs by vendor and version and must be verified].

For hosts that cannot support agents, application allowlisting (a preventive control) and periodic integrity checks can substitute, with results reported into the SIEM.

### Identity Visibility Across the Boundary

Identity is often the connective tissue for IT-to-OT intrusions. Visibility should include:

- **Authentication events** for accounts that can reach OT (for example, jump host logons, remote access VPN sessions, and RDP/SSH to engineering workstations).
- **Privileged access management (PAM)** session brokering and recording for administrative access into OT.
- **Multi-factor authentication (MFA)** logs on remote access and jump hosts.
- **Account lifecycle events**: creations, group membership changes, password resets, and dormant account use.
- **Service account inventory** with scope and owner, especially accounts used by replication, patching, and scanning tools across the boundary.
- **Shared or local accounts** on HMIs and controllers, which should be identified, minimized, and monitored through compensating controls such as physical access logs and session recording.

**Key Points**

- Separate identity domains for OT reduce blast radius, but a separate domain still needs central log visibility.
- Any authentication crossing the boundary (IT identity used on an OT system, or the reverse) is a high-value correlation point.
- Vendor and contractor accounts deserve special monitoring, including time-bound access and session recording.

### Unified Asset Inventory

A shared, trusted asset inventory is the foundation for meaningful correlation.

#### Sources to reconcile

| Source | Strength | Weakness |
| --- | --- | --- |
| Passive OT sensor discovery | Continuous, agentless, protocol-aware | May miss silent or offline devices |
| Active queries (vendor-approved) | Detailed configuration and firmware | Risk of impact if not validated |
| Engineering records and P&IDs | Authoritative for design intent | Often outdated |
| CMDB / IT asset system | Enterprise integration | Rarely models controllers or process context |
| Network infrastructure tables (ARP, MAC, DHCP, switch port maps) | Ground truth for network presence | Requires collection and parsing |
| Vulnerability scanner output | Vulnerability detail on scannable hosts | Limited or unsafe for many OT devices |
| Physical walk-downs | Finds undocumented devices | Labor-intensive |

#### Recommended inventory attributes

- Unique asset ID, hostname, IP/MAC, and network zone
- Purdue level and process area
- Vendor, model, firmware, and operating system
- Protocols and ports in use
- Criticality and safety relevance
- Owner (IT, OT, vendor) and support contact
- Connectivity to the boundary (direct, via jump host, or isolated)
- Last seen, first seen, and change history

#### Reconciliation example

**Example**

A Python sketch to merge two inventory sources and flag discrepancies:

```python
import csv
from collections import defaultdict

def load(path, key="mac"):
    with open(path, newline="") as fh:
        return {row[key].lower(): row for row in csv.DictReader(fh)}

sensor = load("ot_sensor_assets.csv")     # passive discovery export
cmdb   = load("cmdb_assets.csv")          # enterprise CMDB export

findings = defaultdict(list)

for mac, s in sensor.items():
    if mac not in cmdb:
        findings["seen_on_network_not_in_cmdb"].append((s["ip"], s["vendor"], s["role"]))
    else:
        c = cmdb[mac]
        if s["ip"] != c["ip"]:
            findings["ip_mismatch"].append((mac, s["ip"], c["ip"]))
        if s.get("firmware") and c.get("firmware") and s["firmware"] != c["firmware"]:
            findings["firmware_mismatch"].append((c["name"], c["firmware"], s["firmware"]))

for mac, c in cmdb.items():
    if mac not in sensor and c.get("zone", "").startswith("OT"):
        findings["in_cmdb_not_seen_on_network"].append((c["name"], c["ip"]))

for category, items in findings.items():
    print(f"[{category}] {len(items)}")
    for it in items[:5]:
        print("  ", it)
```

**Output**

```text
[seen_on_network_not_in_cmdb] 3
   ('10.20.1.77', 'ExampleVendor', 'plc')
   ('10.20.2.14', 'UnknownVendor', 'workstation')
   ('10.20.4.99', 'ExampleVendor', 'hmi')
[ip_mismatch] 1
   ('00:1a:2b:3c:4d:5e', '10.20.1.31', '10.20.1.30')
[firmware_mismatch] 2
   ('PLC-Boiler-01', '2.4.1', '2.3.9')
   ('PLC-Chiller-02', '5.1.0', '5.0.7')
[in_cmdb_not_seen_on_network] 2
   ('HMI-Old-04', '10.20.2.40')
   ('RTU-North-07', '10.20.5.7')
```

Discrepancies drive follow-up actions: investigate unknown devices, correct the inventory, verify retired assets, and confirm firmware records before vulnerability decisions are made.

### Data Integration Architecture

Bringing IT and OT telemetry together involves collection, transport, normalization, storage, and analytics.

#### Collection and transport patterns

| Pattern | Description | Best For |
| --- | --- | --- |
| **Local aggregation with DMZ forwarding** | OT collectors gather logs and sensor data locally and forward a filtered subset through the DMZ to the enterprise SIEM | Most sites; balances visibility with segmentation |
| **Unidirectional gateway** | Hardware-enforced one-way transfer from OT to IT | High-consequence sites requiring strict separation |
| **Federated analytics** | Site-level platforms retain full-fidelity data, and only alerts and summaries go to the central SIEM | Bandwidth-limited or geographically distributed sites |
| **API integration between platforms** | OT monitoring platform pushes alerts and asset data to the SIEM through APIs | Enriching enterprise correlation with OT context |
| **Data lake with OT/IT schemas** | Shared storage of normalized events for hunting and analytics | Mature programs with data engineering capacity |

#### Normalization

Adopt a common schema (ECS, OCSF, CEF, or ASIM) across IT and OT sources so that fields such as `source.ip`, `user.name`, `event.action`, and `asset.role` mean the same thing everywhere. Add OT-specific fields such as `ot.purdue_level`, `ot.zone`, `ot.protocol`, `ot.function_code`, and `ot.process_area`.

**Example**

A normalized event record combining IT and OT context:

```json
{
  "@timestamp": "2025-01-15T03:01:12.518Z",
  "event": {"category": "network", "action": "modbus_write_multiple_registers", "severity": 8},
  "source": {"ip": "10.30.5.9", "user": {"name": "jdoe"}, "asset": {"name": "LAPTOP-4471", "zone": "enterprise"}},
  "destination": {"ip": "10.20.1.22", "port": 502, "asset": {"name": "PLC-Boiler-Feed", "zone": "ot-utilities"}},
  "network": {"transport": "tcp", "protocol": "modbus"},
  "ot": {"purdue_level": 1, "process_area": "boiler", "function_code": 16, "criticality": 5},
  "correlation": {"crossed_boundary": true, "change_window_active": false}
}
```

#### Time alignment

Correlation across domains fails without consistent time. Establish authoritative time sources in both domains, and record both event time and ingest time. Where devices lack accurate clocks, prefer sensor-assigned timestamps and track skew with:

$$\Delta t_{skew} = t_{ingest} - t_{event}$$

Persistent skew above a defined threshold should raise a data-quality alert for that source.

### Cross-Domain Correlation and Detection

The greatest value of closing the gap is the ability to detect multi-stage activity that no single domain can see.

#### Example detection scenarios

| Scenario | IT-Side Signal | OT-Side Signal | Correlated Conclusion |
| --- | --- | --- | --- |
| **Credential theft leading to OT access** | Impossible-travel or anomalous logon for a service account | Same account authenticates to a jump host, then to an engineering workstation | Likely account compromise pivoting into OT |
| **Phishing to engineering workstation** | Suspicious process spawn from an email client on a dual-homed laptop | That laptop later connects to controllers with engineering protocols | Enterprise foothold reaching control assets |
| **Remote access abuse** | VPN login from unusual geography | RDP session to an OT jump host outside the maintenance window, followed by program download | Unauthorized vendor or attacker session |
| **Ransomware precursor** | Mass file rename or shadow copy deletion on an enterprise server | Increased SMB traffic and failed authentications toward the historian replica | Lateral movement toward OT data systems |
| **Reconnaissance across the boundary** | Internal scanning from an enterprise host | Same host enumerating OT subnets through the DMZ | Adversary mapping the industrial network |
| **Unauthorized logic change** | No IT alert | Program download from a host not in the engineering allowlist during no change window | Possible malicious controller modification |

#### Example correlation query

**Example** (SPL-style pseudocode)

```text
(index=auth event_action="logon_success" host_zone="ot_jump")
| join type=inner user [
    search index=auth event_action="logon_failure" host_zone="enterprise" earliest=-1h
| stats count AS fail_count by user
| where fail_count > 10
  ]
| join type=left src_ip [
    search index=ot_sensor event_action IN ("program_download","cpu_stop","modbus_write*")
| stats values(event_action) AS ot_actions min(_time) AS first_ot_action by src_ip
  ]
| table _time user src_ip fail_count ot_actions first_ot_action
| where isnotnull(ot_actions)
```

**Output**

```text
_time                 user   src_ip       fail_count  ot_actions                        first_ot_action
2025-01-15 02:58:40   jdoe   10.30.5.9    37          program_download,modbus_write_16  2025-01-15 03:01:12
```

This pattern (brute-force activity in the enterprise, followed by a successful OT jump host logon, followed by control actions) is a strong candidate for high-priority escalation.

#### Sigma-style rule spanning both domains

**Example**

```yaml
title: Enterprise Credential Attack Followed by OT Jump Host Access
id: b7c3f1e2-5a8d-4c19-9e64-2a1d0f8b3c77
status: experimental
description: Detects a user with excessive failed enterprise logons who then authenticates to an OT jump host
logsource:
  category: correlation
detection:
  ent_failures:
    event.category: authentication
    event.outcome: failure
    host.zone: enterprise
  ot_success:
    event.category: authentication
    event.outcome: success
    host.zone: ot_jump
  timeframe: 1h
  condition: ent_failures | count(user.name) by user.name > 10 and ot_success by user.name
falsepositives:
  - Legitimate administrator returning from an extended absence with forgotten credentials
level: high
tags:
  - attack.credential_access
  - attack.lateral_movement
```

Sigma has no native correlation-rule syntax in every backend, so the exact formulation depends on the SIEM and the Sigma correlation specification version in use [Inference].

### Contextual Enrichment for Shared Understanding

Both SOC analysts and OT engineers must be able to interpret the same alert. Enrichment supplies the missing context for each audience.

| Enrichment | Benefit to the SOC | Benefit to OT Operations |
| --- | --- | --- |
| Asset role and criticality | Prioritizes based on importance | Confirms the alert relates to real equipment |
| Purdue level and zone | Highlights boundary crossings | Links alert to network architecture |
| Process area and consequence description | Explains why the alert matters | Frames the alert in operational terms |
| Change-window status | Suppresses expected changes | Cross-checks against maintenance schedules |
| Identity and role | Attributes activity to a person | Confirms authorization |
| Vulnerability and exposure state | Adjusts urgency | Guides compensating controls |
| Runbook link | Speeds triage | Defines safe response |

A consequence-oriented risk score can combine these values, for example:

$$R = S \times C_{asset} \times E_{exposure} \times B_{boundary}$$

where $S$ is event severity, $C_{asset}$ is asset criticality, $E_{exposure}$ is exposure or vulnerability factor, and $B_{boundary}$ is a multiplier applied when the activity crosses the IT/OT boundary. The weighting is organization-specific and no standard formula exists [Inference].

### Governance, Roles, and Operating Model

Technology alone does not close the gap. Clear ownership and shared processes are equally important.

#### Recommended roles

| Role | Responsibility |
| --- | --- |
| **OT security lead / OT security architect** | Owns OT security strategy, sensor placement, and conduit design |
| **SOC analysts** | Perform initial triage of correlated IT/OT alerts |
| **OT engineers and operators** | Provide process context, confirm legitimate activity, approve response actions |
| **Network engineering (IT and OT)** | Maintain SPAN/TAP, segmentation, and firewall rules |
| **Identity and access management team** | Governs accounts, PAM, and MFA across the boundary |
| **Vendor and third-party manager** | Coordinates vendor access and contractual security requirements |
| **Incident commander** | Coordinates cross-domain response with safety authority |

#### Shared processes

- **Joint incident response playbooks** with explicit decision points for OT operations, including who can authorize isolation of an OT asset.
- **Change management integration**: Feed maintenance and change schedules into the SIEM so approved activity can be distinguished from unauthorized activity.
- **Regular joint tabletop exercises** that simulate an IT-originated intrusion reaching OT.
- **Common terminology and severity definitions** so that "critical" means the same thing to IT and OT stakeholders.
- **Data-sharing agreements** clarifying what OT data can be sent to central systems, and what stays local.

### Safety-Aware Implementation

Any visibility project on a production OT network must follow safety-first principles.

1. **Passive first**: Prefer SPAN/TAP and log collection over active scanning in Levels 0-2.
2. **Test in a lab or staging environment** before production rollout, since behavior of legacy devices under unexpected traffic varies [Inference].
3. **Follow Management of Change (MOC)** for adding sensors, configuring mirror ports, or altering firewall rules.
4. **Use read-only credentials and least privilege** for any collection account.
5. **Rate-limit and schedule active checks** to approved maintenance windows.
6. **Avoid automated containment on control assets** without OT operations approval.
7. **Verify sensor health continuously** so that a failed sensor is treated as a visibility incident.
8. **Protect the visibility infrastructure itself**: Sensors, collectors, and SIEM connectors are attractive targets and must be hardened, patched, and monitored.

**Warning**

Never run vulnerability scans or active discovery tools against live controllers or safety systems without vendor-validated procedures and operations sign-off. Some controllers and legacy stacks may fault, restart, or drop communications when they receive unexpected requests.

### Implementation Roadmap

```mermaid
flowchart LR
    P1["Phase 1<br/>Discover and document<br/>conduits, assets, owners"] --> P2["Phase 2<br/>Instrument the boundary<br/>DMZ sensors, firewall and<br/>jump host logging"]
    P2 --> P3["Phase 3<br/>Extend inward<br/>Level 2-3 sensors, WEF,<br/>identity integration"]
    P3 --> P4["Phase 4<br/>Correlate and enrich<br/>shared schema, asset context,<br/>change-window feeds"]
    P4 --> P5["Phase 5<br/>Operationalize<br/>joint playbooks, exercises,<br/>metrics"]
    P5 --> P6["Phase 6<br/>Optimize<br/>hunting, deception,<br/>automation with safeguards"]
    P6 -. "feedback" .-> P1
```

#### Phase 1: Discover and document

- Enumerate all known conduits between IT and OT, including remote access, data replication, identity, patching, and vendor paths.
- Identify undocumented paths using network scans of the enterprise side (for example, looking for dual-homed hosts), wireless surveys, and interviews with operations and vendors.
- Assign an owner and a purpose to each conduit.

#### Phase 2: Instrument the boundary

- Enable logging on the DMZ firewalls, remote access gateways, and jump hosts.
- Deploy a passive OT sensor at the DMZ/OT boundary.
- Forward logs to the SIEM with time synchronization and a common schema.

#### Phase 3: Extend inward

- Add sensors at Level 3 and Level 2 aggregation points.
- Configure Windows Event Forwarding from HMIs, engineering workstations, and historians.
- Integrate OT directory and PAM logs.

#### Phase 4: Correlate and enrich

- Build the unified asset inventory and load it into the SIEM as a lookup or data source.
- Ingest change-management and maintenance-window data.
- Develop cross-domain correlation rules and validate them against test data.

#### Phase 5: Operationalize

- Write joint IT/OT playbooks and train responders.
- Establish shared dashboards for the SOC and OT operations.
- Run tabletop exercises and refine.

#### Phase 6: Optimize

- Add threat hunting, threat intelligence integration, and deception technology.
- Automate low-risk enrichment and ticketing, keeping human approval for actions on control assets.
- Continuously measure and report visibility metrics.

### Measuring Visibility Coverage

| Metric | Definition | Target Direction |
| --- | --- | --- |
| **Conduit coverage** | Percentage of documented IT/OT conduits with defined telemetry flowing to the SIEM | Toward 100% |
| **Asset visibility ratio** | Assets confirmed in inventory divided by assets estimated to exist | Increasing |
| **Unknown asset count** | Devices seen on the network but not in the inventory | Decreasing |
| **Log source health** | Percentage of expected sources reporting within their expected interval | High and stable |
| **Sensor packet-loss rate** | Fraction of mirrored traffic not analyzed | Near zero |
| **Cross-domain identity attribution rate** | Percentage of OT actions attributable to a named individual | Increasing |
| **Mean time to detect boundary-crossing activity** | Time from first suspicious boundary crossing to alert | Decreasing |
| **Mean time to context** | Time for an analyst to obtain asset, process, and identity context for an alert | Decreasing |
| **Correlation rule coverage** | Number of ATT&CK for ICS techniques with at least one validated detection | Increasing |
| **Exercise findings closed** | Proportion of tabletop and purple-team gaps remediated | Increasing |

Coverage can be expressed as a simple ratio:

$$V_{coverage} = \frac{N_{monitored}}{N_{total}}$$

where $N_{monitored}$ is the number of conduits (or assets) with validated telemetry and $N_{total}$ is the total number known. Because $N_{total}$ is itself uncertain until discovery is complete, coverage figures should be reported with the confidence in the denominator.

### Validation and Testing

1. **Telemetry validation**: Generate known benign events at each conduit (a test logon, a permitted read request, a small file transfer) and confirm they appear in the SIEM with correct time, identity, and asset context.
2. **Blind-spot testing**: Attempt approved out-of-band connections (in a test environment) to confirm whether unmonitored paths exist.
3. **Detection testing**: Replay recorded traffic or use atomic tests in an isolated lab to validate correlation rules.
4. **Failure-mode testing**: Disable a sensor or forwarder in a controlled way and confirm that the health alert fires and that buffering prevents data loss.
5. **Purple-team exercises**: Have a red team move from enterprise to OT under agreed rules of engagement and measure which steps produced alerts.
6. **Tabletop exercises**: Rehearse an IT-originated incident spreading to OT and verify that roles, decision points, and communication paths work.

### Common Pitfalls

- **Perimeter-only monitoring**: Instrumenting the DMZ but ignoring internal OT segments leaves lateral movement invisible.
- **Tool sprawl without integration**: Separate IT and OT consoles with no correlation reproduce the gap rather than closing it.
- **Ignoring undocumented paths**: Cellular modems, vendor laptops, and legacy dial-up or serial links often bypass all monitoring.
- **Alerts without process context**: IT analysts escalate benign engineering activity, and OT teams dismiss real threats as noise.
- **Unsynchronized time**: Mismatched clocks break correlation and undermine forensic timelines.
- **Assuming encryption blocks all visibility**: Metadata, endpoint logs, and session recording can still provide substantial detection value.
- **Sensor oversubscription**: SPAN ports dropping frames create silent false negatives.
- **Neglecting visibility infrastructure security**: Compromise of a sensor or SIEM connector can provide an adversary a path across the boundary.
- **Blanket automation**: Automatic isolation of OT assets from SOAR playbooks without operations approval risks process disruption.
- **No ownership of the boundary**: Conduits owned by no one accumulate exceptions and stale firewall rules.

### Conclusion

Closing the visibility gap across the IT and OT boundary requires treating the boundary as an inventory of conduits, each with an owner, a purpose, and defined telemetry. Passive network sensing, endpoint and identity logging, a reconciled asset inventory, and a shared data schema together give both SOC analysts and OT engineers a common operating picture. Correlation across domains reveals multi-stage intrusions that neither side can detect alone, while enrichment with asset, process, and change-window context makes alerts actionable. Because availability and safety take priority, every step should follow passive-first collection, management-of-change discipline, and joint IT/OT response procedures. Progress should be measured through coverage, health, and detection metrics and validated continually through testing and exercises.

**Related Topics**

- SIEM integration with OT log sources
- Passive OT network monitoring and SPAN/TAP design
- IEC 62443 zones, conduits, and security levels
- Remote access security and PAM for OT
- OT asset discovery and inventory management
- Cross-domain incident response and tabletop exercises
- Unidirectional gateways and data diodes
- MITRE ATT&CK for ICS detection engineering
- Identity and access management across IT and OT
- Deception technology and OT honeypots