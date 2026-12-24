## SIEM Integration with OT Log Sources


### Overview

Security Information and Event Management (SIEM) platforms aggregate, normalize, correlate, and alert on log data from across an enterprise. Integrating them with Operational Technology (OT) environments (PLCs, RTUs, HMIs, historians, engineering workstations, industrial firewalls, and network sensors) extends security visibility into networks that traditionally had no centralized monitoring.

OT integration differs from IT integration in several fundamental ways:

| Aspect | IT Log Integration | OT Log Integration |
| --- | --- | --- |
| Primary priority | Confidentiality | Availability and safety |
| Agent installation | Common, expected | Often impossible or prohibited by vendor support |
| Log richness | Verbose, standardized (Syslog, Windows Event Log) | Sparse, proprietary, or absent on field devices |
| Protocols | Syslog, HTTPS, WEF | Modbus/TCP, DNP3, EtherNet/IP (CIP), S7comm, OPC UA, IEC 61850, BACnet |
| Patch and change cadence | Days to weeks | Months to years, gated by maintenance windows |
| Network posture | Flat or segmented by function | Purdue-model layered, with conduits between zones |
| Time sync | NTP, generally reliable | Mixed: NTP, PTP (IEEE 1588), GPS, or none |
| Retention needs | Compliance-driven | Compliance plus forensic and safety-incident reconstruction |

**Key Points**

- Most field-level OT devices cannot forward logs directly. Visibility usually comes from network-derived telemetry (passive sensors), not from device-native logs.
- Integration must never degrade process availability. Passive collection (SPAN/TAP) is preferred over active polling in Levels 0-2.
- Data must flow through defined conduits, typically via the Level 3.5 industrial DMZ, rather than directly from the control network to the enterprise SIEM.
- Normalization and enrichment (asset role, criticality, process context) determine whether alerts are actionable to OT operators.

### Reference Architecture

The Purdue Enterprise Reference Architecture (PERA) and IEC 62443 zones-and-conduits model define where telemetry is generated and how it may travel.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 640" width="100%" font-family="Arial, Helvetica, sans-serif">
<title>SIEM Integration Architecture across Purdue Levels (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold">SIEM Integration Architecture across Purdue Levels (svg_diagram)</text>
<rect x="20" y="50" width="860" height="80" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" rx="6" />
<text x="35" y="72" font-size="13" font-weight="bold" fill="#1a56db">Level 4-5: Enterprise Zone</text>
<rect x="330" y="82" width="240" height="38" fill="#ffffff" stroke="#1a56db" rx="4" />
<text x="450" y="106" text-anchor="middle" font-size="13">Central SIEM / SOC Platform</text>
<rect x="20" y="145" width="860" height="80" fill="#fff4e5" stroke="#d97706" stroke-width="2" rx="6" />
<text x="35" y="167" font-size="13" font-weight="bold" fill="#b45309">Level 3.5: Industrial DMZ</text>
<rect x="120" y="177" width="200" height="38" fill="#ffffff" stroke="#d97706" rx="4" />
<text x="220" y="201" text-anchor="middle" font-size="12">Log Forwarder / Relay</text>
<rect x="360" y="177" width="200" height="38" fill="#ffffff" stroke="#d97706" rx="4" />
<text x="460" y="201" text-anchor="middle" font-size="12">Data Diode / Firewall</text>
<rect x="600" y="177" width="200" height="38" fill="#ffffff" stroke="#d97706" rx="4" />
<text x="700" y="201" text-anchor="middle" font-size="12">OT Sensor Manager</text>
<rect x="20" y="240" width="860" height="80" fill="#eafaf1" stroke="#15803d" stroke-width="2" rx="6" />
<text x="35" y="262" font-size="13" font-weight="bold" fill="#15803d">Level 3: Site Operations</text>
<rect x="80" y="272" width="180" height="38" fill="#ffffff" stroke="#15803d" rx="4" />
<text x="170" y="296" text-anchor="middle" font-size="12">Historian / Domain Ctrl</text>
<rect x="290" y="272" width="180" height="38" fill="#ffffff" stroke="#15803d" rx="4" />
<text x="380" y="296" text-anchor="middle" font-size="12">Jump Host / Patch Server</text>
<rect x="500" y="272" width="180" height="38" fill="#ffffff" stroke="#15803d" rx="4" />
<text x="590" y="296" text-anchor="middle" font-size="12">Engineering Workstation</text>
<rect x="710" y="272" width="150" height="38" fill="#ffffff" stroke="#15803d" rx="4" />
<text x="785" y="296" text-anchor="middle" font-size="12">Passive OT Sensor</text>
<rect x="20" y="335" width="860" height="80" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" rx="6" />
<text x="35" y="357" font-size="13" font-weight="bold" fill="#7e22ce">Level 2: Area Supervisory Control</text>
<rect x="120" y="367" width="200" height="38" fill="#ffffff" stroke="#7e22ce" rx="4" />
<text x="220" y="391" text-anchor="middle" font-size="12">HMI / SCADA Server</text>
<rect x="360" y="367" width="200" height="38" fill="#ffffff" stroke="#7e22ce" rx="4" />
<text x="460" y="391" text-anchor="middle" font-size="12">Industrial Firewall</text>
<rect x="600" y="367" width="200" height="38" fill="#ffffff" stroke="#7e22ce" rx="4" />
<text x="700" y="391" text-anchor="middle" font-size="12">Managed Switch (SPAN/TAP)</text>
<rect x="20" y="430" width="860" height="80" fill="#fdecec" stroke="#b91c1c" stroke-width="2" rx="6" />
<text x="35" y="452" font-size="13" font-weight="bold" fill="#b91c1c">Level 1: Basic Control</text>
<rect x="200" y="462" width="200" height="38" fill="#ffffff" stroke="#b91c1c" rx="4" />
<text x="300" y="486" text-anchor="middle" font-size="12">PLC / RTU / Safety Controller</text>
<rect x="500" y="462" width="200" height="38" fill="#ffffff" stroke="#b91c1c" rx="4" />
<text x="600" y="486" text-anchor="middle" font-size="12">DCS Controller</text>
<rect x="20" y="525" width="860" height="70" fill="#f3f4f6" stroke="#4b5563" stroke-width="2" rx="6" />
<text x="35" y="547" font-size="13" font-weight="bold" fill="#374151">Level 0: Physical Process</text>
<text x="450" y="577" text-anchor="middle" font-size="12">Sensors, Actuators, Drives, Instruments</text>
<line x1="450" y1="177" x2="450" y2="120" stroke="#1a56db" stroke-width="2" marker-end="url(#a)" />
<line x1="785" y1="272" x2="700" y2="215" stroke="#15803d" stroke-width="2" />
<line x1="700" y1="367" x2="785" y2="310" stroke="#7e22ce" stroke-width="2" stroke-dasharray="5,3" />
<line x1="170" y1="272" x2="220" y2="215" stroke="#15803d" stroke-width="2" />
<text x="600" y="632" text-anchor="middle" font-size="11" fill="#555">Solid lines: log/telemetry flow. Dashed: mirrored (SPAN/TAP) traffic.</text>
</svg>

### OT Log Source Taxonomy

OT log sources fall into four categories based on how telemetry is obtained.

**1. Host-based sources (Levels 2-3)**

Windows- and Linux-based systems in the OT environment produce familiar logs:

- HMI and SCADA servers (Windows Event Log: Security, System, Application; vendor application logs)
- Engineering workstations (login events, project download/upload events, USB insertion)
- Historians (OSIsoft/AVEVA PI, Wonderware, Ignition audit logs)
- Domain controllers and jump hosts (authentication, Kerberos, RDP)

**2. Network infrastructure sources (Levels 2-3.5)**

- Industrial and perimeter firewalls (allow/deny, session logs, application identification)
- Managed switches (port up/down, MAC changes, configuration changes, syslog and SNMP traps)
- Wireless controllers and VPN concentrators
- Remote access gateways (session start/stop, user, target asset)

**3. Device-native sources (Levels 0-1)**

Field devices usually offer limited native logging. Capabilities vary by vendor and firmware version:

- PLC diagnostic buffers (Siemens S7 diagnostic buffer, Rockwell controller event log)
- Protection relay event records and sequence-of-events (SOE) logs (IEC 61850 GOOSE and MMS reporting)
- Safety system trip and bypass records
- Some modern controllers support Syslog or OPC UA audit events [Inference: support depends on model and firmware and must be verified per device]

**4. Network-derived (passive) sources**

A passive OT network sensor decodes mirrored traffic and generates security telemetry without touching the devices:

- Asset discovery and inventory events
- Protocol-aware events (Modbus write-to-coil, DNP3 unsolicited response, S7 CPU stop, CIP program download)
- Baseline deviation and new-communication-pair alerts
- Vulnerability and firmware-version detection
- File transfers and firmware update attempts

**Key Points**

- Category 4 is frequently the highest-value source, since it provides visibility into devices that generate no logs themselves.
- Commercial OT monitoring platforms (Claroty, Dragos, Nozomi Networks, Microsoft Defender for IoT) and open-source options (Zeek with ICS protocol parsers, Suricata with ICS rulesets, Malcolm) all fall into this category.

### Collection Methods

| Method | Description | Typical Use | Considerations |
| --- | --- | --- | --- |
| Syslog (UDP/TCP/TLS) | Push-based text logs, RFC 5424 / RFC 3164 | Firewalls, switches, Linux hosts, sensors | UDP is unreliable and unauthenticated; prefer TCP with TLS (RFC 5425) |
| Windows Event Forwarding (WEF/WEC) | Agentless subscription-based collection | HMIs, servers, EWS | Requires domain or certificate trust; use a collector inside the OT zone |
| Agent-based | SIEM or endpoint agent on host | Windows and Linux OT servers | Requires vendor-supported change control; test for CPU/memory impact |
| SNMP traps/polling | Device and infrastructure health events | Switches, UPS, network gear | Use SNMPv3; polling adds load and should be rate-limited |
| API/REST | Query-based collection | OT monitoring platforms, cloud services | Store credentials in a secrets vault; respect rate limits |
| Database/ODBC | Pull audit tables | Historians, SCADA SQL backends | Read-only accounts; avoid heavy queries on production databases |
| File-based | Flat-file, CSV, or JSON log tailing | Legacy applications, vendor logs | Requires log rotation handling and integrity checks |
| Passive network capture | SPAN/TAP mirrored traffic to a sensor | Levels 1-3 | Zero impact on devices; requires sensor placement planning |
| Protocol-native (OPC UA, IEC 61850) | Subscription to audit or event streams | Modern controllers and substations | Configure security policies and certificates carefully |

#### Passive versus active collection

**Passive collection** analyzes mirrored traffic and sends no packets into the control network. It is the default choice for Levels 0-2.

**Active collection** queries devices (for example, SNMP polling, Modbus reads, or vendor-specific asset queries). Some legacy devices respond poorly to unexpected queries, and the behavior may vary by device and firmware, so active methods should only be used after vendor validation and in approved windows.

### Log Forwarding Topologies

#### Topology A: Sensor plus collector in the DMZ

Field-side sources send logs to an OT-local collector (Syslog relay, WEC server, or OT monitoring platform). The collector forwards a filtered, normalized subset through the Level 3.5 DMZ to the enterprise SIEM.

#### Topology B: Unidirectional gateway (data diode)

For high-consequence environments, a hardware data diode enforces one-way flow. A sender agent in the OT zone transmits log data over an optical or hardware-enforced link, and a receiver in the IT zone reconstructs it. This eliminates any return path from IT to OT.

- Protocols carried are typically Syslog, file transfer, and database replication.
- Because no acknowledgments flow back, the design must handle loss detection (sequence numbers, periodic heartbeat, and reconciliation reports).

#### Topology C: Local OT SIEM with federation

A site-level SIEM or OT security platform retains full-fidelity data locally, and only aggregated alerts and selected events are forwarded to the central SIEM. This reduces bandwidth, protects sensitive process data, and keeps site operations independent of WAN availability.

```mermaid
flowchart LR
    subgraph L0_2["Levels 0-2: Control Zone"]
        PLC["PLC / RTU"]
        HMI["HMI / SCADA"]
        SW["Managed Switch"]
        SNS["Passive OT Sensor"]
        SW -- "SPAN/TAP mirror" --> SNS
    end
    subgraph L3["Level 3: Site Operations"]
        WEC["WEC / Syslog Collector"]
        HIST["Historian"]
    end
    subgraph DMZ["Level 3.5: Industrial DMZ"]
        FWD["Log Forwarder"]
        DIODE["Unidirectional Gateway"]
    end
    subgraph ENT["Levels 4-5: Enterprise"]
        SIEM["Central SIEM"]
        SOC["SOC Analysts"]
    end
    HMI -- "WEF / Syslog" --> WEC
    SW -- "Syslog / SNMP trap" --> WEC
    SNS -- "Alerts via API/Syslog" --> WEC
    HIST -- "Audit tables (read-only)" --> WEC
    WEC -- "TLS Syslog" --> FWD
    FWD --> DIODE
    DIODE -- "One-way" --> SIEM
    SIEM --> SOC
    PLC -. "Traffic observed only" .-> SW
```

### Parsing and Normalization

OT log data arrives in heterogeneous formats. Normalization maps vendor-specific fields to a common schema so that correlation rules can operate uniformly.

#### Common schemas

- **CEF (Common Event Format)**: pipe-delimited header plus key=value extensions, widely supported.
- **LEEF (Log Event Extended Format)**: used by IBM QRadar.
- **ECS (Elastic Common Schema)**: used by Elastic Security.
- **OCSF (Open Cybersecurity Schema Framework)**: an emerging vendor-neutral schema.
- **ASIM (Advanced Security Information Model)**: used by Microsoft Sentinel.

#### Example: CEF-formatted OT sensor alert

**Example**

```text
CEF:0|ExampleOT|ICSMonitor|4.2|MODBUS_WRITE_MULTIPLE|Unauthorized Modbus Write|8|src=10.20.4.15 dst=10.20.1.22 dpt=502 proto=TCP cs1Label=FunctionCode cs1=16 cs2Label=AssetRole cs2=PLC-Boiler-Feed cs3Label=PurdueLevel cs3=1 cs4Label=Zone cs4=Utilities act=alert rt=1730000000000
```

#### Example: Regex-based Syslog parser (Python)

```python
import re
from datetime import datetime, timezone

# Parses an RFC 5424-style firewall log from an industrial firewall
PATTERN = re.compile(
    r'<(?P<pri>\d+)>1 (?P<ts>\S+) (?P<host>\S+) (?P<app>\S+) '
    r'(?P<pid>\S+) (?P<msgid>\S+) (?P<sd>\[.*?\]|-) '
    r'action=(?P<action>\w+) src=(?P<src>\S+) dst=(?P<dst>\S+) '
    r'proto=(?P<proto>\w+) dport=(?P<dport>\d+)'
)

def normalize(line: str) -> dict | None:
    m = PATTERN.match(line)
    if not m:
        return None
    g = m.groupdict()
    return {
        "@timestamp": datetime.fromisoformat(g["ts"].replace("Z", "+00:00"))
                              .astimezone(timezone.utc).isoformat(),
        "event": {"action": g["action"], "category": "network"},
        "source": {"ip": g["src"]},
        "destination": {"ip": g["dst"], "port": int(g["dport"])},
        "network": {"transport": g["proto"].lower()},
        "observer": {"hostname": g["host"], "type": "firewall"},
    }

sample = ('<134>1 2025-01-15T08:22:10Z FW-L3 fwd 811 ID47 - '
          'action=deny src=10.30.5.9 dst=10.20.1.22 proto=TCP dport=502')
print(normalize(sample))
```

**Output**

```text
{'@timestamp': '2025-01-15T08:22:10+00:00', 'event': {'action': 'deny', 'category': 'network'}, 'source': {'ip': '10.30.5.9'}, 'destination': {'ip': '10.20.1.22', 'port': 502}, 'network': {'transport': 'tcp'}, 'observer': {'hostname': 'FW-L3', 'type': 'firewall'}}
```

### Time Synchronization and Timestamp Integrity

Correlation across IT and OT sources fails silently when clocks disagree. Some OT devices have no real-time clock, and others drift substantially.

**Recommendations**

- Synchronize OT servers and network gear to a local, hardened NTP source or GPS-disciplined time server placed in the OT zone.
- Use PTP (IEEE 1588) where sub-millisecond accuracy is required, for example in substation SOE and protection systems.
- Record both the event time (as reported by the source) and the ingest time (as recorded by the collector). Alert on large deltas.
- Normalize all timestamps to UTC at the collector or parser stage. Preserve the original time zone offset in a separate field.
- For devices with no clock, rely on sensor-assigned timestamps from the passive monitoring platform.

The clock skew for a given source can be tracked as:

$$\Delta t_{skew} = t_{ingest} - t_{event}$$

A persistent $\Delta t_{skew}$ above a defined threshold (for example, 60 seconds) should raise a data-quality alert for that source.

### Data Enrichment

Raw OT events are often meaningless to a generalist SOC analyst. Enrichment adds context that supports triage and prioritization.

| Enrichment | Source | Benefit |
| --- | --- | --- |
| Asset identity and role | CMDB or OT asset inventory | Distinguishes a safety PLC from a test bench |
| Purdue level and zone | Network architecture records | Flags cross-level or cross-zone traffic |
| Process criticality | Operations/engineering input | Prioritizes alerts on safety-relevant processes |
| Vulnerability exposure | Vulnerability scanner or passive OT detection | Elevates alerts on known-vulnerable assets |
| Change-window status | Change management or maintenance calendar | Suppresses expected engineering changes |
| Identity context | Active Directory, PAM | Attributes actions to a person or service account |
| Threat intelligence | ICS-focused feeds (for example, ICS-CERT advisories, MITRE ATT&CK for ICS mappings) | Links behavior to known adversary techniques |

**Key Points**

- A `Write Multiple Registers` command to a chiller PLC during a scheduled maintenance window from a known engineering workstation is routine. The same command from an unknown host at 03:00 is not. Enrichment makes the difference computable.
- Risk scoring can combine severity, asset criticality, and exposure, for example:

$$R = S \times C_{asset} \times E_{exposure}$$

where $S$ is event severity, $C_{asset}$ is asset criticality, and $E_{exposure}$ is an exposure factor. The specific weighting scheme is organization-dependent [Inference: no universal standard formula exists].

### Detection Use Cases and Correlation Rules

#### Priority OT detection use cases

1. **Unauthorized control commands**: write, stop, or program-download operations from non-engineering hosts.
2. **New device or new communication pair**: asset appears that is not in inventory, or an existing asset talks to a new peer.
3. **Controller mode changes**: PLC switched from RUN to PROGRAM or STOP outside a change window.
4. **Firmware or logic changes**: hash of controller logic differs from the approved baseline.
5. **Cross-zone violations**: enterprise-to-control traffic that bypasses the DMZ.
6. **Authentication anomalies**: failed logons, new service accounts, or interactive logon on HMI by an unexpected user.
7. **Remote access abuse**: vendor VPN session outside an approved window or to unexpected assets.
8. **Protocol anomalies**: malformed Modbus/DNP3/S7 frames, function codes outside the baseline.
9. **Reconnaissance**: scanning or enumeration inside the control network.
10. **Log source health**: silence from a source that normally reports continuously (possible tampering or failure).

#### Example: Sigma-style rule for PLC mode change

**Example**

```yaml
title: PLC Mode Change Outside Approved Window
id: 6b1f2a5e-9f10-4d3f-8c77-0a1c5d9e7a21
status: experimental
description: Detects a controller switched to PROGRAM or STOP mode outside a change window
logsource:
  product: ot_sensor
  category: ics_protocol
detection:
  selection:
    event.action:
      - cpu_stop
      - mode_change_program
  filter_change_window:
    change_window.active: true
  condition: selection and not filter_change_window
fields:
  - source.ip
  - destination.ip
  - asset.role
  - asset.purdue_level
falsepositives:
  - Emergency maintenance not recorded in the change system
level: high
tags:
  - attack.impair_process_control
  - attack.t0858
```

#### Example: Correlation query in SPL-style pseudocode

```text
index=ot_sensor event_type="modbus_write" 
| lookup engineering_workstations ip AS src_ip OUTPUT is_ews
| where isnull(is_ews)
| lookup change_windows asset AS dest_asset OUTPUT window_active
| where window_active!="true"
| stats count min(_time) AS first max(_time) AS last values(function_code) by src_ip dest_ip dest_asset
| where count > 3
```

**Output**

```text
src_ip      dest_ip     dest_asset        count  first                last                 function_code
10.30.5.9   10.20.1.22  PLC-Boiler-Feed   14     2025-01-15 03:01:12  2025-01-15 03:04:55  6,16
```

#### Mapping to MITRE ATT&CK for ICS

Detections should carry a technique tag from the MITRE ATT&CK for ICS matrix so that analysts and reporting tools share a vocabulary. Representative mappings:

| Observed behavior | ATT&CK for ICS technique (example) |
| --- | --- |
| Unauthorized Modbus/DNP3 write | Unauthorized Command Message |
| Controller stop command | Change Operating Mode |
| Logic download from unknown host | Program Download |
| Network scan of PLC subnet | Remote System Discovery |
| Modified controller firmware | Modify Controller Tasking / System Firmware |

Technique identifiers should be verified against the current matrix version before deployment, as identifiers and names are revised over time.

### Implementation Walkthrough

#### Step 1: Inventory and classify log sources

Build a register that captures, for each source: asset name, Purdue level, vendor and firmware, supported log formats, transport, expected volume, criticality, and owner. Identify sources with no native logging and plan passive coverage for them.

#### Step 2: Design network placement

- Place passive sensors at aggregation points (Level 2 and Level 3 switches, and inter-zone firewalls).
- Configure SPAN or install network TAPs. TAPs are preferred for critical links because they do not drop frames under load and cannot be reconfigured remotely to hide traffic.
- Place a collector or forwarder in the Level 3 or 3.5 zone.

#### Step 3: Configure log sources

**Example: Cisco IOS-style switch syslog to an OT collector**

```text
logging host 10.20.3.50 transport tcp port 6514
logging trap informational
logging source-interface Vlan100
service timestamps log datetime msec show-timezone
ntp server 10.20.3.10
```

**Example: Windows Event Forwarding subscription (excerpt) for HMI security events**

```xml
<Subscription xmlns="http://schemas.microsoft.com/2006/03/windows/events/subscription">
  <SubscriptionId>OT-HMI-Security</SubscriptionId>
  <SubscriptionType>SourceInitiated</SubscriptionType>
  <Description>Forward security-relevant events from OT HMIs</Description>
  <Enabled>true</Enabled>
  <Query><![CDATA[
    <QueryList>
      <Query Id="0" Path="Security">
        <Select Path="Security">*[System[(EventID=4624 or EventID=4625 or EventID=4672 or EventID=4720 or EventID=4732 or EventID=1102)]]</Select>
      </Query>
      <Query Id="1" Path="Microsoft-Windows-PowerShell/Operational">
        <Select Path="Microsoft-Windows-PowerShell/Operational">*[System[(EventID=4104)]]</Select>
      </Query>
    </QueryList>
  ]]></Query>
  <ConfigurationMode>Custom</ConfigurationMode>
  <Delivery Mode="Push">
    <Batching><MaxItems>50</MaxItems><MaxLatencyTime>30000</MaxLatencyTime></Batching>
  </Delivery>
  <ContentFormat>RenderedText</ContentFormat>
</Subscription>
```

**Example: Zeek ICS-aware logging with JSON output for SIEM ingestion**

```text
# local.zeek (excerpt)
@load policy/tuning/json-logs
@load base/protocols/modbus
@load base/protocols/dnp3
# Third-party parsers such as the CISA ICSNPP packages provide
# additional protocol coverage (for example EtherNet/IP, S7comm, BACnet).
# Verify package names and versions against current documentation.
redef LogAscii::use_json = T;
```

#### Step 4: Ship, parse, and index

**Example: Filebeat input for Zeek and sensor JSON logs**

```yaml
filebeat.inputs:
  - type: filestream
    id: zeek-ot
    paths:
      - /opt/zeek/logs/current/modbus.log
      - /opt/zeek/logs/current/dnp3.log
      - /opt/zeek/logs/current/conn.log
    parsers:
      - ndjson:
          target: ""
          add_error_key: true
    fields:
      log_source: ot_sensor
      purdue_level: 2
      site: plant_a
    fields_under_root: true

output.logstash:
  hosts: ["10.20.3.50:5044"]
  ssl.enabled: true
  ssl.certificate_authorities: ["/etc/pki/ca.pem"]
```

**Example: Logstash filter adding asset context**

```text
filter {
  translate {
    source => "[source][ip]"
    target => "[asset][role]"
    dictionary_path => "/etc/logstash/dictionaries/ot_assets.yml"
    fallback => "unknown"
  }
  if [asset][role] == "unknown" {
    mutate { add_tag => ["unmanaged_asset"] }
  }
}
```

#### Step 5: Build detections and dashboards

Start with a small set of high-fidelity detections (for example, controller stop, program download, new communicating asset) and expand. Provide OT-specific dashboards showing asset inventory coverage, log source health, and protocol activity by zone.

#### Step 6: Test and tune

- Validate in a lab or test environment with replayed PCAP files.
- Run detections in alert-only or "log-only" mode against production for a baseline period before enabling response workflows.
- Involve OT engineers in triage of initial alerts to build allowlists of legitimate behavior.

#### Step 7: Operationalize

Define roles (SOC tier 1 versus OT specialist), escalation paths, and playbooks that account for safety. An SOC analyst must never take an automated containment action on a control-system asset without OT operations approval.

### Secure Transport and Integrity

- **Encryption in transit**: TLS for Syslog (RFC 5425), TLS for HTTPS/API, and IPsec or MACsec on inter-site links.
- **Authentication**: mutual TLS between forwarders and collectors where supported.
- **Integrity**: hash and sign log batches at the collector; enable write-once (WORM) storage or immutability features for retained evidence.
- **Buffering**: configure disk-backed queues at each hop so that WAN or SIEM outages do not lose data.
- **Least privilege**: collection accounts should be read-only, scoped to specific hosts, and stored in a privileged access management or secrets vault.
- **Segmentation**: restrict the collector's outbound connections to the DMZ forwarder only, and permit no inbound connections from IT to the control zone other than those explicitly defined in the conduit policy.

### Volume, Retention, and Cost Planning

Estimate ingestion by summing events per second (EPS) across sources:

$$EPS_{total} = \sum_{i=1}^{n} EPS_i$$

Daily storage in gigabytes can be approximated as:

$$S_{daily} = \frac{EPS_{total} \times \bar{b} \times 86400}{10^9}$$

where $\bar{b}$ is the average event size in bytes.

**Example**

For 2,000 EPS at an average of 500 bytes per event:

$$S_{daily} = \frac{2000 \times 500 \times 86400}{10^9} = 86.4 \text{ GB/day}$$

**Key Points**

- Network-derived telemetry from passive sensors can dominate volume if full connection logs are forwarded. Forward alerts and summarized flow records to the enterprise SIEM, and keep full detail locally or in cheaper storage tiers.
- Tier retention: hot (recent, searchable), warm (months), and cold (archive) to satisfy regulatory and forensic requirements.
- Regulatory and standards guidance influences retention (for example, NERC CIP for bulk electric systems, IEC 62443-2-1 and 62443-3-3 for industrial security programs, NIST SP 800-82 for ICS security, NIST SP 800-92 for log management). Specific retention durations depend on jurisdiction and sector and should be confirmed against the applicable requirement.

### Operational Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| Devices with no logging | Use passive network monitoring; log at the nearest upstream switch/firewall |
| Vendor restrictions on agents or changes | Agentless collection (WEF, syslog, passive); coordinate with vendor on approved methods |
| Bandwidth-constrained links (radio, satellite, serial gateways) | Local aggregation and filtering; forward alerts, not raw logs; use compression |
| Time drift or no clock | Local NTP/PTP source; sensor-assigned timestamps |
| Alert fatigue | Baseline tuning, allowlists, change-window integration, risk scoring |
| Encrypted protocols (for example, OPC UA with Sign&Encrypt, secured IEC 62351) | Rely on metadata, endpoint logs, and application-layer audit events since payload inspection is not possible |
| Skill gap between IT SOC and OT operations | Joint runbooks, OT-aware dashboards, cross-training, and OT liaison role |
| Data sovereignty and confidentiality of process data | Filter sensitive tags and values before forwarding; keep raw data in the plant |
| Legacy serial protocols | Capture at protocol gateways or terminal servers; consider serial-to-Ethernet tap solutions |

### Validation and Testing

1. **Source coverage test**: confirm every registered log source is delivering events, and measure the ratio of expected to received sources.
2. **End-to-end latency**: inject a test event at the source and measure time to searchable in the SIEM.
3. **Parser accuracy**: replay sample logs and PCAPs, verifying field extraction and normalization.
4. **Detection tests**: use atomic tests or PCAP replay of known ICS attack patterns (for example, an unauthorized Modbus write or an S7 CPU stop) in an isolated environment.
5. **Failure-mode test**: disconnect the WAN link or SIEM to verify buffering and backfill behavior.
6. **Tabletop exercises**: rehearse escalation from SOC alert to OT operations decision.

**Warning**

Never run active attack simulations against production control systems. Use isolated test beds, digital twins, or replayed traffic. Behavior of specific devices under malformed traffic may vary and can cause unsafe process states.

### Common Pitfalls

- Forwarding all OT logs directly to a cloud SIEM without a DMZ or filtering stage.
- Treating an OT alert with the same automated-response playbook as an IT alert.
- Ignoring log source silence, which can indicate compromise or failure.
- Failing to record which timestamp (event versus ingest) is authoritative.
- Deploying sensors on a SPAN port that drops frames under load, resulting in false negatives.
- Using the same credentials or domain trust for OT collectors and enterprise systems.
- Neglecting to include physical access and safety system events in correlation.

### Conclusion

Effective SIEM integration with OT log sources depends on three principles: collect passively and safely, normalize and enrich with process context, and route data through architected conduits that preserve the availability and safety of the control system. Network-derived telemetry fills the gaps left by devices that cannot log, while host, firewall, and remote access logs provide identity and change context. Success is measured less by log volume than by the fidelity of detections, the accuracy of asset context, and the ability of analysts and OT engineers to act together on an alert.

**Related Topics**

- Passive OT network monitoring and SPAN/TAP design
- MITRE ATT&CK for ICS detection engineering
- Unidirectional gateways and data diode architecture
- Asset discovery and inventory in OT networks
- IEC 62443 zones, conduits, and security levels
- Anomaly-based versus signature-based ICS detection
- OT incident response playbooks and safety-aware containment
- Log integrity, retention, and forensic readiness
- OPC UA and IEC 61850 security and audit logging
- Threat hunting in ICS environments