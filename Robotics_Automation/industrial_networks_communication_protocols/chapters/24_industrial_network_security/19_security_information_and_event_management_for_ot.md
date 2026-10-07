## Security Information and Event Management for OT


### Overview

Security Information and Event Management (SIEM) is a platform category that collects, normalizes, stores, correlates, and alerts on security-relevant data from many sources, and supports investigation, reporting, and response. In operational technology (OT), a SIEM is the **aggregation and correlation layer** that sits above sensors and log sources such as OT network detection platforms, industrial firewalls, Windows HMIs and servers, remote access gateways, and authentication systems. Its distinctive value in OT is joining three worlds: IT security telemetry, OT network and protocol telemetry, and operational context (assets, process areas, maintenance windows, change records).

A SIEM does not replace OT-native detection. Protocol-aware sensors generate high-quality detections from mirrored traffic, and the SIEM correlates those detections with identity, remote access, endpoint, and change data, then drives triage, case management, and response coordination.

Relevant standards and guidance:

- **IEC 62443-3-3**: SR 2.8 (auditable events), SR 2.9 (audit storage capacity), SR 2.10 (response to audit processing failures), SR 2.11 (timestamps), SR 2.12 (non-repudiation), SR 6.1 (audit log accessibility), SR 6.2 (continuous monitoring).
- **IEC 62443-2-1 / 2-4**: security program and service-provider requirements for monitoring and incident handling.
- **NIST SP 800-92**: Guide to Computer Security Log Management.
- **NIST SP 800-82 Rev. 3**: Guide to OT Security.
- **NIST SP 800-61**: Computer Security Incident Handling Guide.
- **NIST Cybersecurity Framework**: Detect (DE.CM, DE.AE) and Respond (RS.AN) functions.
- **NERC CIP-007 R4** (security event monitoring, log retention) and **CIP-008** (incident reporting) for bulk electric systems.
- **MITRE ATT&CK for ICS**: technique taxonomy for detection mapping and coverage analysis.
- **Open data models**: Elastic Common Schema (ECS), OCSF, CEF, LEEF, STIX/TAXII for threat intelligence exchange.

**Key Points**

- OT SIEM value comes from **context and correlation**, not from raw log volume. Ingest what supports a detection, investigation, or compliance requirement.
- Most OT field devices produce few or no logs. Visibility comes mainly from network sensors, firewalls, host logs, and authentication infrastructure.
- Data flows from OT to IT should be **one-directional or tightly controlled**. The SIEM must not become a path into the control network.
- Asset context (criticality, zone, owner, process area) is what turns an alert into a prioritized one.
- Operations must be part of the response process. Containment actions in OT can affect safety and production.
- Product capabilities, parsers, and licensing models vary by vendor and version. Validate in your environment.

---

### Why a SIEM in OT

| Need | How the SIEM Contributes |
| --- | --- |
| Cross-domain correlation | Link a VPN login, a jump-host session, and an engineering download into one incident |
| Centralized visibility | Single view across sites, plants, and IT/OT boundaries |
| Detection engineering | Central place to author, test, and version detection logic |
| Investigation | Searchable, time-synchronized history across sources |
| Compliance evidence | Retention, access control, and reporting for IEC 62443, NERC CIP, and similar regimes |
| Operational insight | Correlating device faults, communication loss, and configuration changes |
| Metrics | MTTD, MTTR, coverage, and trend reporting for leadership |

Limits and trade-offs:

- IT-centric SIEM content (for example, generic Windows or malware rules) does not cover industrial protocols or process manipulation without OT-specific parsers and rules.
- Cost often scales with ingest volume, and OT sensors can generate high volumes of metadata.
- Without defined ownership, alerts reach analysts who cannot interpret OT context, or operators who lack security context.

---

### Architecture

#### Reference Architecture

```mermaid
flowchart TD
    subgraph L0_2[Control Zones - Levels 0-2]
        PLC[PLCs / RTUs / Safety]
        HMI[HMI / SCADA clients]
    end
    subgraph L3[Operations - Level 3]
        HIST[Historian]
        EWS[Engineering workstation]
        DC[Local AD / RADIUS]
        COL[Local log collector / forwarder]
        NDR[OT network detection sensor]
    end
    subgraph DMZ[Industrial DMZ - Level 3.5]
        FW[Zone firewall]
        JH[Jump host / remote access]
        AGG[Aggregation collector / log relay]
        SIEMOT[OT SIEM or site node]
    end
    subgraph IT[Enterprise / SOC - Level 4-5]
        SIEM[Enterprise SIEM]
        SOAR[SOAR / ticketing]
        TI[Threat intel platform]
        CMDB[CMDB / asset inventory]
    end
    HMI --> COL
    HIST --> COL
    EWS --> COL
    DC --> COL
    NDR --> COL
    FW --> AGG
    JH --> AGG
    COL --> AGG
    AGG --> SIEMOT
    SIEMOT --> SIEM
    SIEM --> SOAR
    TI --> SIEM
    CMDB --> SIEM
    PLC -. mirrored traffic .-> NDR
```

#### Deployment Models

| Model | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **Enterprise SIEM only** | OT logs forwarded to the corporate SIEM | Single platform, existing SOC skills | Requires secure one-way or filtered conduit; OT context must be added; WAN bandwidth |
| **Dedicated OT SIEM / site node** | Local collection and storage at plant or DMZ, forwarding summarized events upward | Resilient to WAN loss, keeps data local, supports data sovereignty | Another platform to run; integration effort |
| **Hybrid (tiered)** | Site-level collection and short-term retention, with correlation and long-term retention in the enterprise SIEM | Balances resilience and central visibility | Needs consistent schemas and de-duplication |
| **Managed detection and response (MDR) for OT** | Provider operates monitoring and triage | Fills skills gaps | Contractual access, data handling, and response authority must be defined |
| **Cloud SIEM** | SaaS analytics platform | Elastic scale | Data egress policies, latency, regulatory limits; outbound-only connectivity from OT |

#### Segmentation and Secure Data Flow

The collection path must preserve the zone and conduit model of IEC 62443-3-2:

- Collectors inside OT zones **initiate outbound connections** to the DMZ aggregator. No inbound connection from IT into control zones is needed for log delivery.
- Where the risk assessment demands it, use a **data diode** or unidirectional gateway for event export. Protocols that rely on acknowledgments (TCP-based syslog, agent check-ins) need diode-aware proxies or UDP-based, store-and-forward arrangements.
- Encrypt in transit (TLS syslog, mutual TLS agent channels) where devices support it.
- Place collectors in a **management zone** with strict firewall rules, and restrict analyst and administrator access with multifactor authentication.
- Keep SIEM-to-OT **response integrations** (for example, firewall block actions) on separate, tightly controlled and logged paths with an approval step.

---

### Data Sources for OT SIEM

| Source | Typical Events | Collection Method | Value |
| --- | --- | --- | --- |
| **OT network detection / monitoring platform** | Asset discovery events, protocol anomalies, policy violations, unauthorized commands, vulnerability findings | Syslog (CEF/LEEF/JSON), REST API, Kafka | Primary OT-specific detections |
| **Zeek / Suricata sensors** | Protocol logs, IDS alerts, flow metadata | JSON via Filebeat, Fluent Bit, Kafka | Open-source protocol visibility |
| **Industrial and zone firewalls** | Allow/deny, rule hits, policy changes, VPN events | Syslog | Conduit enforcement evidence |
| **Remote access and jump hosts** | Session start/stop, user, source, target, session recordings metadata | Syslog, API | Vendor and engineer access oversight |
| **Windows HMIs, servers, engineering stations** | Logons, privilege use, service installs, process creation, USB activity | Windows Event Forwarding, Sysmon, agent | Host compromise indicators |
| **Domain controllers / RADIUS / TACACS+** | Authentication success/failure, account changes | Syslog, WEF | Identity correlation |
| **Managed switches** | Port security violations, 802.1X failures, topology changes, configuration changes | Syslog, SNMP traps | Physical and L2 events |
| **Controllers and devices** | Mode changes, program downloads, diagnostic buffer, audit trails | Vendor-specific (syslog, SNMP, OPC UA events, engineering tool export) | Highest-value but often limited |
| **SCADA / DCS application logs** | Operator actions, alarm changes, configuration edits, setpoint changes | Application logs, vendor interfaces | Process-impacting actions |
| **Historian / process data** | Tag values, alarms | Historian APIs, OPC UA | Process-aware correlation |
| **Endpoint and application allow-listing** | Blocked executables, policy changes | Agent or syslog | Malware and unauthorized software |
| **Backup and configuration management tools** | Configuration drift, backup failures, logic hash changes | API, syslog | Integrity monitoring |
| **Physical security** | Badge, door, cabinet alarms | API, syslog | Cyber-physical correlation |
| **Threat intelligence** | Indicators, advisories, ICS-specific reports | STIX/TAXII, MISP, CSAF feeds | Contextual matching |
| **Asset inventory / CMDB** | Criticality, owner, zone, maintenance windows | API, scheduled import | Enrichment |

Prioritize in this order for a first deployment: **(1)** the IT/OT boundary (firewalls, jump hosts, remote access), **(2)** authentication infrastructure, **(3)** the OT network detection platform, **(4)** Windows hosts in Levels 2 and 3, **(5)** switches and infrastructure, **(6)** controllers and applications where available. [Inference] This sequence reflects common practice for maximizing early value per unit of integration effort, and the right order depends on the site.

#### Log Collection Mechanisms

| Mechanism | Notes |
| --- | --- |
| **Syslog (UDP 514, TCP 514, TLS 6514)** | Ubiquitous; UDP offers no delivery guarantee; prefer TCP/TLS where supported |
| **Windows Event Forwarding (WEF/WEC)** | Agentless collection from Windows hosts using subscriptions and GPO; reduces agent footprint on control hosts |
| **Agents (Beats, Wazuh, NXLog, Splunk UF, vendor agents)** | Rich telemetry; require vendor approval and testing on control-system hosts |
| **SNMP traps / polling** | Common on switches and some devices; use SNMPv3 where available |
| **API pull** | For platforms with REST APIs (OT detection tools, firewalls, cloud services) |
| **File and database collection** | For applications that write logs locally |
| **Message bus (Kafka, MQTT)** | Scalable transport between sites and central platforms |
| **Netflow / IPFIX / sFlow** | Flow telemetry from network equipment |

Collection principles:

- Do not install unqualified agents on DCS or SCADA hosts. Check the supplier's support statement first.
- Prefer **agentless** methods (WEF, syslog forwarding) on sensitive hosts.
- Buffer events locally at the collector so that WAN or DMZ outages do not lose data. Size the buffer for the longest expected outage.
- Monitor **log source health** (silent sources, dropped events, parsing failures), because loss of logging is itself a security signal and a compliance issue.

---

### Normalization, Parsing, and Enrichment

#### Common Schema

Map vendor-specific events to a common data model so that rules work across sources. An OT-oriented extension to a schema such as ECS or OCSF typically adds fields for:

| Field | Example |
| --- | --- |
| `ot.asset.id`, `ot.asset.role` | `PLC-A12`, `plc` |
| `ot.zone`, `ot.purdue_level` | `cell-4`, `1` |
| `ot.process_area` | `packaging-line-2` |
| `ot.criticality` | `high` |
| `ot.protocol`, `ot.function` | `modbus`, `write_multiple_registers` |
| `ot.command.target_tag` | `TANK1_SP` |
| `ot.change_window` | `true` or `false` |
| `ot.safety_related` | `true` |

#### Example Normalization (Logstash-style, illustrative)

```text
filter {
  if [event][module] == "zeek" and [event][dataset] == "zeek.modbus" {
    mutate {
      add_field => { "[ot][protocol]" => "modbus" }
      rename   => { "[zeek][modbus][func]" => "[ot][function]" }
    }
  }
  translate {
    source      => "[source][ip]"
    target      => "[ot][asset][role]"
    dictionary_path => "/etc/siem/asset_roles.yml"
    fallback    => "unknown"
  }
}
```

Field names, plugin options, and syntax vary by pipeline tool and version. Test parsers with sample events before deployment.

#### Enrichment Sources

- **Asset inventory**: role, owner, criticality, zone, Purdue level.
- **Change management / MOC**: approved maintenance windows and work orders, so that engineering activity within a window can be distinguished from activity outside it.
- **Identity**: user to role mapping (operator, engineer, vendor), and vendor contract status.
- **Threat intelligence**: indicator matches and ATT&CK for ICS mappings.
- **Vulnerability data**: known vulnerabilities per asset, to raise priority when a targeted device has an exploitable flaw.
- **GeoIP and reputation** for external addresses.

#### Time Handling

- Synchronize all sources with NTP or PTP and store events in **UTC**, retaining the original timestamp and timezone.
- Record both **event time** and **ingest time**. The gap between them reveals delays and clock problems.
- Time skew across sources corrupts correlation windows. Alert on devices whose timestamps drift beyond a tolerance.

---

### Detection Content and Correlation

#### Use Case Categories

| Category | Example Detections |
| --- | --- |
| **Boundary and remote access** | Vendor VPN login outside contract window; remote session to a Level 1 device without a ticket; new jump-host user |
| **Unauthorized change** | Controller logic download or CPU mode change outside a change window; firmware update outside MOC; configuration drift |
| **Unauthorized device or flow** | New MAC/IP on an OT VLAN; new communication path between zones; direct IT-to-Level 1 traffic |
| **Credential abuse** | Repeated failed logons on HMIs; shared account use from a new host; privileged logon from an unusual source |
| **Malware and ransomware indicators** | Mass file modification on a Windows server; shadow-copy deletion; blocked executables; SMB lateral movement |
| **Reconnaissance** | Protocol enumeration (CIP list identity sweeps, S7 SZL reads, Modbus unit ID scans); port scans |
| **Process impact** | Setpoint changes outside engineering limits; unusual write volume to critical tags; alarm suppression or disabling |
| **Availability and health** | Missed polling cycles; communication loss; port flapping; log source silence |
| **Policy and hygiene** | Cleartext remote administration; default credential use; USB activity on Level 2 hosts |

#### Correlation Example

A correlated detection joins events across sources within a time window. In pseudo-logic:

```text
WHEN   remote_access.session_start (user=vendorA, target_zone=cell-4)
AND    within 30 minutes
       ot_network.event (type="controller_logic_download", dest.role="plc", ot.change_window=false)
THEN   raise incident severity=high
       enrich with asset criticality, recent vulnerabilities, active tickets
```

#### Sigma Rule Example (Host Event on an HMI)

Sigma provides a vendor-neutral format that converts to many SIEM query languages:

```text
title: New Service Installed on OT Windows Host
id: 7a1c3f2e-0000-4000-8000-000000000001
status: experimental
logsource:
  product: windows
  service: system
detection:
  selection:
    EventID: 7045
  filter_known:
    ServiceName|startswith:
      - 'VendorSCADA'
      - 'HistorianSvc'
  condition: selection and not filter_known
fields:
  - ServiceName
  - ImagePath
  - Computer
level: high
tags:
  - attack.persistence
```

Because rule keywords and backend support differ, validate each converted rule against test data in the target SIEM.

#### Example Query (Splunk SPL, illustrative)

```text
index=ot_detection sourcetype=ot:alerts alert_type="controller_logic_download"
| lookup change_windows asset_id OUTPUT window_active
| where window_active!="true"
| stats count min(_time) as first max(_time) as last values(src_ip) as sources by dest_asset, user
```

#### Example Query (Elastic KQL / EQL, illustrative)

```text
event.dataset : "ot.alerts" and ot.function : "download_logic" and not ot.change_window : true
```

Query languages, field names, and lookups differ by platform and schema. Adapt to your environment.

#### Detection Engineering Lifecycle

1. **Define the threat or scenario** (for example, an unauthorized controller download).
2. **Map to ATT&CK for ICS** and identify required data sources.
3. **Write the detection** (rule, query, or analytic) and its expected response.
4. **Test** with replayed captures, lab simulations, or purple-team activity.
5. **Tune** exclusions, thresholds, and enrichment.
6. **Deploy with version control** (detection-as-code in a repository, reviewed and promoted through stages).
7. **Measure** precision, volume, and time to triage.
8. **Retire or revise** rules that no longer provide value.

#### ATT&CK for ICS Coverage Mapping

Maintain a matrix of techniques versus tested detections and data sources. Typical gaps to inspect include "Unauthorized Command Message," "Modify Controller Tasking," "Program Download," "Change Operating Mode," "Block Reporting Message," and "Manipulation of View." Mark each cell as detected, partially detected, not visible, or not applicable, and prioritize closing gaps relevant to the plant's threat model. Coverage claims should reflect tested detections rather than theoretical ones. [Inference]

---

### Alert Triage, Case Management, and Response

#### Triage Model

```mermaid
flowchart TD
    A[Alert generated] --> B[Enrich with asset, zone, criticality, change window]
    B --> C{Matches approved activity?}
    C -- Yes --> D[Close as benign; update exception]
    C -- No --> E{Safety or production critical asset?}
    E -- Yes --> F[Notify OT operations and OT security lead immediately]
    E -- No --> G[SOC analyst investigation]
    F --> H[Joint triage: confirm with area engineer]
    G --> H
    H --> I{Confirmed malicious or unsafe?}
    I -- No --> J[Tune detection; document]
    I -- Yes --> K[Invoke OT incident response playbook]
    K --> L[Contain with operations approval]
    L --> M[Eradicate, recover, lessons learned]
```

#### Severity Scoring

A composite priority score:

$$P = w_1 \cdot C_{asset} + w_2 \cdot D_{confidence} + w_3 \cdot I_{impact} + w_4 \cdot E_{exposure}$$

where each factor is normalized to the range 0 to 1 and the weights satisfy $\sum_i w_i = 1$. $C_{asset}$ is asset criticality, $D_{confidence}$ is detection confidence, $I_{impact}$ is potential process or safety impact, and $E_{exposure}$ reflects reachability from untrusted zones. Weights are organization-defined, so treat this as an illustrative heuristic. [Inference]

#### Case Management and SOAR

- Link alerts into **cases** with timeline, evidence, asset context, and actions taken.
- Use SOAR playbooks for **safe, reversible, low-risk actions** such as enrichment, ticket creation, evidence collection, and notification.
- Treat **containment actions** that can affect the process (blocking a controller path, disabling a switch port, isolating an HMI) as **human-approved steps** with operations sign-off. Automated blocking of control traffic can cause a safety or production event.
- Maintain **OT-specific playbooks**: unauthorized controller download, ransomware on an HMI, compromised vendor access, rogue device on a control VLAN, loss of logging.
- Define escalation contacts and decision authority in advance, including who may order a shutdown or switch to manual operation.

#### Example Playbook Outline: Unauthorized Controller Download

| Step | Action |
| --- | --- |
| 1 | Verify alert details: source host, user, target controller, time, project hash |
| 2 | Check the change calendar and ticketing system for an approved work order |
| 3 | Contact the area engineer and OT operations to confirm whether activity was expected |
| 4 | If unconfirmed, restrict the source (for example, suspend the jump-host session) with operations approval |
| 5 | Compare the controller logic and configuration to the known-good baseline backup |
| 6 | Capture evidence: network capture window, host logs, session records |
| 7 | If tampering is confirmed, escalate to incident response, consider restoring the baseline logic during a safe window |
| 8 | Post-incident: update detections, access controls, and procedures |

---

### Sizing, Retention, and Performance

#### Ingest Estimation

Estimated daily ingest volume:

$$V_{day} = \sum_{s} E_s \cdot \bar{b}_s \cdot 86400$$

where $E_s$ is the average events per second for source type $s$ and $\bar{b}_s$ is the average event size in bytes. For example, 500 events per second at 400 bytes each gives:

$$V_{day} = 500 \times 400 \times 86400 \approx 17.3 \text{ GB per day}$$

before compression and indexing overhead. Real volumes depend heavily on sensor verbosity, so measure a pilot before sizing. Protocol metadata from network sensors (for example, Zeek connection and protocol logs) can dominate volume, so consider filtering or sampling low-value records, and keeping full metadata in a cheaper storage tier.

#### Retention

Typical drivers:

| Driver | Example |
| --- | --- |
| Regulatory | NERC CIP-007 requires retention of security event logs for a defined period, with specific minimums (check the current standard) |
| Investigative | Intrusions are often discovered long after initial access, so many organizations keep months to a year or more of searchable data |
| Operational | Trend analysis and baselining |
| Legal and contractual | Evidence preservation and insurance requirements |

Use **tiered storage**: hot (recent, fast search), warm (reduced cost), cold or archive (object storage, compressed, immutable). Protect log integrity with write-once or hash-chained storage, restricted administrative access, and separation of duties between those who manage systems and those who manage logs.

#### Performance and Resilience

- Monitor ingest rate, indexing lag, queue depth, and dropped events.
- Plan for **burst conditions** during incidents or scans, when event rates spike.
- Provide high availability for collectors and storage proportionate to the monitoring objective. Loss of the SIEM must not affect control operations, because the monitoring path is out-of-band.
- Test **backup and restore** of SIEM configuration, detection content, and critical data.

---

### Log Source Health and Integrity

Loss or tampering of logs is an attack technique (ATT&CK "Indicator Removal"-style behavior) and a compliance exposure. Implement:

- **Heartbeat monitoring**: alert if an expected source is silent beyond its normal interval.
- **Volume baselines**: alert on sudden drops or spikes per source.
- **Parser error tracking**: alert when events fail normalization.
- **Clock drift checks** against a reference time source.
- **Integrity controls**: forward logs off-host quickly, restrict deletion rights, hash archived data, and alert on log clearing (for example, Windows Event ID 1102 for the Security log and 104 for System).
- **Collector redundancy** and local buffering.

Example heartbeat logic (pseudo-query):

```text
for each source in expected_sources:
    if now - last_event_time(source) > expected_interval(source) * 3:
        raise alert "log source silent" with source, site, owner
```

---

### Governance, Roles, and Process

| Role | Responsibilities |
| --- | --- |
| **SIEM / SOC analysts** | Monitor, triage, investigate, escalate |
| **OT security engineers** | OT detection content, sensor tuning, OT playbooks, asset context |
| **OT operations / control engineers** | Validate activity, advise on process impact, approve containment |
| **IT infrastructure** | Platform operations, network conduits, identity systems |
| **Safety / compliance** | Regulatory reporting, change and risk oversight |
| **Vendors and integrators** | Support for device logging, advisories, and incident assistance |

Process elements:

- **Logging policy** defining which events must be logged for each asset class, aligned with IEC 62443-3-3 SR 2.8 and organizational risk.
- **Data classification** for logs, since packet-derived data may contain credentials or sensitive operational information.
- **Access control** for the SIEM with role-based permissions, multifactor authentication, and audit of analyst queries.
- **Exception management** for tuned-out detections, with owner and expiry.
- **Training and exercises**: joint IT/OT tabletop exercises and purple-team tests to validate detections and response.
- **Reporting**: periodic reports on coverage, detection quality, and incidents for leadership and regulators.

---

### Metrics and Continuous Improvement

| Metric | Definition |
| --- | --- |
| Log source coverage | Monitored OT assets and sources divided by in-scope total |
| Log source health | Share of sources reporting within their expected interval |
| Detection coverage | Tested detections mapped to relevant ATT&CK for ICS techniques |
| Mean time to detect (MTTD) | Time from malicious action to alert |
| Mean time to triage / respond (MTTA / MTTR) | Time to acknowledge, to contain |
| Alert precision | $\frac{TP}{TP + FP}$ |
| Alert volume per analyst | Alerts handled per analyst per shift |
| Enrichment rate | Share of alerts with asset, zone, and criticality context |
| Playbook execution rate | Incidents handled by a defined OT playbook |
| Parser failure rate | Events failing normalization |

Report **trends and quality** rather than raw alert counts, which reward noise. Review detections periodically and retire rules with no actionable output.

---

### Practical Examples

#### Example 1: Vendor Remote Access Followed by a Logic Download

1. The remote access gateway logs a vendor session to the jump host at 02:10.
2. The OT network sensor reports a PLC logic download from the jump host's address at 02:25.
3. The SIEM joins the events, finds no active work order in the change system, and raises a high-severity incident.
4. The analyst contacts the area engineer, who confirms no maintenance was scheduled.
5. With operations approval, the session is terminated, the PLC logic is compared with the baseline, and the vendor account is suspended pending review.

#### Example 2: Ransomware Precursors on a Historian

1. Windows events show a new service installed and shadow-copy deletion on the Level 3 historian.
2. The firewall logs show the historian contacting an external address not seen before.
3. Correlation raises critical severity. The playbook isolates the historian from the network at the switch port after operations confirms that redundant data collection is available.
4. Recovery uses a clean backup, and the firewall rule that allowed the outbound path is corrected.

#### Example 3: Silent Log Source

The heartbeat monitor reports that the Level 2 Windows event collector at one site has sent no events for several hours. Investigation finds a failed NIC on the collector. Without health monitoring, the site would have had a monitoring blind spot of unknown length, which would also have been a compliance finding.

#### Example 4: Correlating Port Security with Device Inventory

A switch reports a port security violation on a cell VLAN, and the OT sensor reports an unknown MAC with the same switch port. The SIEM enriches the event with the port's expected device (from inventory) and the change calendar, which shows a planned I/O module replacement. The alert is closed as benign, and the inventory record is updated.

---

### Common Pitfalls

- **Ingesting everything** without a use case, driving cost and noise without improving detection.
- **Relying on generic IT rules** that ignore industrial protocols, process context, and maintenance patterns.
- **No asset context**, which makes it impossible to prioritize an alert on a safety controller above one on a test laptop.
- **Poor time synchronization**, breaking correlation and complicating forensic timelines.
- **Insecure collection paths** that introduce inbound connections to control zones or place the SIEM inside the control network.
- **Installing unqualified agents** on DCS and SCADA hosts.
- **Automated blocking without operational review**, risking process disruption.
- **Ignoring log source health**, leaving silent blind spots.
- **No ownership of OT alerts**, so they bounce between SOC and operations without resolution.
- **Stale baselines and rules** after process or network changes.
- **Weak SIEM security**: the platform holds a map of the environment and sensitive evidence, so it needs hardening, access control, and monitoring.
- **Over-reliance on vendor default content**, without testing against local protocols and configurations.
- **Treating compliance retention as detection capability**, since storing logs does not equal detecting threats.

---

### Emerging Trends

- **Detection-as-code**: version-controlled rules, automated testing, and CI/CD promotion for detection content, increasingly using Sigma and similar formats.
- **Data lake and security analytics architectures**, separating cheap long-term storage from query and analytics engines, often with open schemas such as OCSF.
- **OT-specific SIEM content packs** and integrations from OT security vendors with major SIEM platforms.
- **Unified IT/OT SOC operations** with shared tooling, and OT playbooks and escalation paths.
- **Unidirectional gateway integrations** for SIEM export from high-assurance zones.
- **SBOM and VEX enrichment**, so that incident prioritization considers known component vulnerabilities.
- **AI-assisted triage and summarization**, which can speed analysis but requires validation because generated explanations and rules can be incorrect. [Speculation]
- **Digital twin and process-model integration** for process-aware correlation. [Unverified] Practical maturity varies widely across vendors.

**Conclusion**

A SIEM for OT is the correlation, retention, and response-coordination layer that unites OT network detections, firewall and remote access telemetry, host and identity logs, and operational context such as asset criticality and change windows. Effective deployments start with the IT/OT boundary and authentication sources, preserve zone and conduit security through outbound-only or unidirectional collection, normalize data to a common model enriched with OT context, and build detections mapped to ATT&CK for ICS and validated through testing. Because containment in OT can affect safety and production, response workflows join SOC analysts with operations through defined playbooks and approval steps. Monitoring log source health, controlling retention and integrity, and measuring detection quality keep the program reliable and auditable over time.

**Related Topics**

- Intrusion detection and anomaly detection for ICS
- Asset inventory and passive discovery
- MITRE ATT&CK for ICS and detection engineering
- Incident response and forensics in OT
- Secure remote access architecture for vendors and engineers
- Industrial firewalls, zones, and conduits (IEC 62443-3-2)
- Unidirectional gateways and data diodes
- SOAR playbooks for industrial environments
- Log management standards (NIST SP 800-92) and retention planning
- Sigma, OCSF, and Elastic Common Schema for detection content
- Windows Event Forwarding and Sysmon in OT hosts
- Threat intelligence for industrial environments (STIX/TAXII, CSAF)