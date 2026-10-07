## ICS Aware Intrusion Detection Systems


### Purpose and Scope

An **ICS-aware intrusion detection system (ICS-aware IDS)** is a monitoring system that understands industrial protocols, industrial asset behavior, and (in more advanced products) process context, so that it can distinguish legitimate engineering and control activity from malicious or erroneous activity. It differs from a conventional enterprise network IDS in three fundamental ways:

1. **Protocol comprehension.** It decodes industrial protocols at the application layer (function codes, object identifiers, register addresses, commands, program transfers) instead of treating them as opaque TCP or UDP payloads on port 502, 102, 44818, or 20000.
2. **Behavioral model of a deterministic environment.** Industrial networks are highly regular: a small, stable set of peers exchange a small, stable set of messages at predictable intervals. This makes learned baselines and explicit allowlists unusually effective and makes deviation meaningful.
3. **Operational safety orientation.** The system is deployed to be **non-disruptive** (passive by default), tolerant of legacy devices and constrained bandwidth, and integrated with operational context such as change windows, process states, and maintenance activity.

ICS-aware IDS is a core capability in IEC 62443-3-3 (SR 6.2 continuous monitoring and related requirements), NIST SP 800-82 Rev. 3 (intrusion detection in OT), NERC CIP-005 and CIP-007 R4 (electronic access and security event monitoring), and it maps directly onto the MITRE ATT&CK for ICS knowledge base. The term overlaps with related market categories (OT network detection and response, ICS anomaly detection, industrial cybersecurity monitoring platforms). This item focuses on the **detection engineering and architecture of the IDS function itself**, distinct from the traffic-acquisition and asset-discovery concerns of passive monitoring generally.

**Key Points**

- An ICS-aware IDS combines **four detection models**: signature (known bad), anomaly (deviation from learned normal), specification/policy (deviation from stated intent), and process-aware (deviation from physical plausibility).
- **Deployment form** (passive out-of-band sensor, inline IPS, host-based, or embedded) determines both the detection depth and the operational risk.
- **False positives are an operational cost**, not just an analyst annoyance: an alert that triggers an unnecessary plant response can itself cause a disruption, so tuning and context correlation are central.
- Detection quality is bounded by **visibility** (traffic acquisition, encryption, protocol coverage) and by **response readiness** (playbooks that are safe in a process environment).
- ICS-aware IDS complements, and does not replace, segmentation, hardening, access control, integrity monitoring, and physical security.

### How an ICS-Aware IDS Differs From an IT IDS

| Dimension | Enterprise IT IDS/IPS | ICS-Aware IDS |
| --- | --- | --- |
| Protocol coverage | HTTP, DNS, SMB, TLS, email; industrial protocols largely opaque | Modbus, DNP3, EtherNet/IP and CIP, S7comm, PROFINET, IEC 61850, IEC 104, OPC UA, BACnet, and vendor-specific protocols decoded to function level |
| Traffic character | Diverse, bursty, user-driven | Regular, periodic, machine-to-machine |
| Primary detection basis | Signatures for exploits and malware; reputation feeds | Function-level policy, behavioral baselines, integrity events, plus signatures |
| Notion of "normal" | Hard to define; large variance | Well-defined and learnable |
| Attack semantics | Exploit, malware, exfiltration | Also legitimate-function abuse: program download, mode change, setpoint write, firmware update |
| Deployment risk tolerance | Inline blocking common | Passive default; inline blocking used selectively with fail-safe design |
| Endpoint assumption | Agents on hosts | Endpoints (PLCs, RTUs, IEDs) usually cannot run agents |
| Response norm | Block, quarantine, reimage | Safe-state considerations, coordination with operations, avoid actions that disturb the process |
| Time sensitivity | Seconds to hours | Some attacks and process deviations need near-real-time awareness |
| Context sources | Directory, EDR, vulnerability scanners | Change tickets, work permits, operating mode, asset criticality, process historian |

### Detection Models

#### 1. Signature-Based Detection

Signatures match known malicious patterns:

- **Exploit signatures** for vulnerabilities in ICS software and devices (for example, vulnerable HMI web servers, engineering software services, legacy Windows flaws, protocol parsing bugs).
- **Malware and tooling signatures** for known ICS-specific frameworks and campaigns (for example, network behaviors associated with Industroyer/CrashOverride, TRITON/TRISIS, INCONTROLLER/PIPEDREAM, and Havex-style OPC scanning), plus commodity ransomware and worms that reach OT networks.
- **Indicator-of-compromise (IOC) matching:** IP addresses, domains, TLS fingerprints (JA3/JA4), URLs, and file hashes from advisories.
- **Protocol anomaly signatures:** malformed frames, illegal function codes, oversized fields, and invalid state transitions that indicate fuzzing or exploitation.

Strengths: precise, explainable, low false-positive rate for well-crafted rules. Limits: cannot detect novel or bespoke attacks; ICS-specific signature coverage lags IT coverage; many ICS attacks use legitimate functions that no signature describes.

#### 2. Anomaly-Based (Behavioral) Detection

The IDS learns the normal communication model and alerts on deviations.

Typical learned features:

- **Communication graph:** which hosts talk to which, on which ports and protocols.
- **Function profile per pair:** which function codes and object types each relationship uses.
- **Timing profile:** polling interval, jitter, and burst characteristics.
- **Volume profile:** message sizes and rates.
- **Value profile:** ranges of setpoints and measurements, where the platform inspects values.
- **Session profile:** connection counts, durations, and direction of initiation.

The **learning period** must span representative operating modes (startup, steady state, shutdown, batch changeover, maintenance). A statistical illustration for timing deviation on a polling relationship uses a z-score:

$$z = \frac{x - \mu}{\sigma}$$

where $x$ is the observed inter-arrival time, $\mu$ the learned mean, and $\sigma$ the learned standard deviation; an alert fires when $|z|$ exceeds a threshold calibrated to the relationship's natural jitter. More sophisticated approaches include Markov models of command sequences, clustering, one-class classifiers, and time-series models. [Unverified] The performance of any specific machine-learning approach depends on the data, environment, and tuning, and published detection-rate claims should be validated in the target environment rather than assumed.

Strengths: detects novel activity and insider misuse; adapts to the site. Limits: sensitivity to baseline quality (poisoning if malicious activity exists during learning), drift after legitimate change, and alert volume if the environment is not truly regular.

#### 3. Specification-Based (Policy/Allowlist) Detection

Explicit rules encode the intended design:

- Only named engineering workstations may issue program download, firmware update, or mode-change functions.
- Only the SCADA master may write to specified RTU points.
- Safety network traffic may only originate from designated safety engineering hosts.
- No OT-zone host may initiate connections to the internet.
- Only approved protocol versions and security modes are allowed (for example, OPC UA with signing and encryption required).

Specification-based detection is deterministic and explainable and effectively **verifies segmentation and architecture intent** continuously. It requires accurate architectural knowledge and change discipline: policy that lags reality produces false alerts, and policy that is too permissive misses attacks.

#### 4. Process-Aware Detection

Process-aware detection goes beyond network semantics to ask whether commands and measurements are **physically and operationally plausible**:

- **Setpoint and command validation:** Alert when a commanded value falls outside the engineered operating envelope (for example, a temperature setpoint above the design limit, a valve command inconsistent with the current process state).
- **Consistency checks between related signals:** Compare correlated measurements (for example, flow, pressure, and valve position) to detect spoofed or manipulated reporting.
- **Sequence and state logic:** Detect commands that violate the expected operational sequence (for example, opening a downstream valve before an upstream permissive is satisfied).
- **Historian and controller data correlation:** Combine network events with process data from historians or controllers to identify manipulation that appears legitimate on the wire.
- **Physics-based or model-based detection:** Use process models to predict expected values and detect residuals. [Inference] This approach offers the strongest defense against attacks that mimic normal traffic but requires engineering input and process knowledge, so it is typically deployed on the highest-consequence loops.

Strengths: catches manipulation using perfectly valid protocol messages, the class of attack that other models struggle with. Limits: requires process expertise, model maintenance, and access to process data; harder to scale across a whole plant.

#### 5. Integrity and Change Detection

The IDS observes and records program downloads, firmware transfers, configuration writes, and mode changes, and can correlate them with approved change tickets and authorized sources. It may also compare observed or retrieved logic and configuration hashes against baselines. This capability turns the IDS into an **independent witness** of controller modification, addressing attacks such as malicious logic injection and firmware tampering.

#### Comparison of Detection Models

| Model | Detects | Weakness | Best Suited For |
| --- | --- | --- | --- |
| Signature | Known exploits, malware, IOCs | Novel attacks, legitimate-function abuse | Commodity threats, known ICS tooling, vulnerability-specific virtual patching |
| Anomaly | New peers, new functions, timing and volume changes | Baseline quality, drift, noise | Insider misuse, novel intrusion, lateral movement |
| Specification/policy | Violations of intended architecture and function rules | Requires accurate policy and upkeep | Segmentation verification, engineering-function control |
| Process-aware | Physically implausible commands or measurements | Needs process knowledge and data | High-consequence loops, manipulation using valid messages |
| Integrity/change | Unauthorized logic, firmware, or config change | Depends on visibility and correlation with tickets | Detecting Stuxnet/TRITON-class tampering |

### Deployment Architectures

| Architecture | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **Passive network sensor (out-of-band)** | Receives mirrored traffic from TAP or SPAN; no transmit path toward production | Safest; no availability impact; broad visibility | Blind to unmirrored segments and encrypted payloads; detection only, no prevention |
| **Inline IPS / industrial firewall with IDS/IPS functions** | Sits in the traffic path and can block | Prevention and virtual patching; enforces policy | Adds latency and a failure point; must be tested for determinism and fail-safe behavior (fail-open versus fail-closed decision per process risk) |
| **Host-based IDS/EDR on Level 2 and 3 systems** | Agents on Windows/Linux HMIs, servers, engineering workstations | Rich endpoint telemetry (process, file, registry) | Vendor support and performance constraints; not applicable to PLCs and RTUs |
| **Network device-embedded detection** | Detection features in industrial switches, firewalls, or gateways | Distributed coverage, fewer boxes | Feature depth varies; management overhead across devices |
| **Controller-embedded or PLC-resident security features** | Vendor-provided integrity checks, secure logging, or anomaly features | Closest to the asset | Limited availability and depth; vendor-specific |
| **Distributed sensor with central management** | Many sensors across sites feed a central console | Scale across plants, unified policy and view | Bandwidth and management-plane security; site autonomy during WAN loss |
| **Unidirectional-fed monitoring** | Mirrored data forwarded through a one-way gateway to a higher-trust zone | Strong isolation guarantee | Requires planning for management and updates without a return path |

**Placement principles**

- Monitor the **Level 3 to Level 2** and **Level 2 to Level 1** conduits, the **industrial DMZ**, remote-access entry points, and inside **critical cells**.
- Place sensors where **east-west** movement inside plant networks is visible, not only at the perimeter.
- Include **vendor and remote-access paths** in coverage.
- Use **inline enforcement only where tested and justified**, often at the IT/OT boundary and DMZ rather than deep within Level 1 control networks.
- Consider **redundancy protocols** (PRP/HSR duplicates, ring failover) when choosing capture points.

### Reference Architecture and Data Flow

```mermaid
flowchart LR
    subgraph OT[OT Network Levels 0 to 3]
        A[PLC / RTU / IED]
        B[HMI / SCADA / Historian]
        C[Engineering Workstation]
    end
    A --- S[Industrial Switches<br/>TAP and SPAN sources]
    B --- S
    C --- S
    S -->|Mirrored traffic| P[Packet Broker<br/>Aggregate, filter, dedup]
    P --> D[ICS-aware IDS Sensor<br/>DPI, baselines, policy, signatures]
    D -->|Events, metadata| M[Management Console<br/>Industrial DMZ]
    H[Host sensors / EDR<br/>Level 2 and 3] --> M
    T[Change tickets, work permits] --> M
    Q[Process historian / operating mode] --> M
    M -->|Normalized alerts| X[SIEM / SOAR]
    X --> Y[SOC and OT Engineering<br/>Joint triage and response]
    U[Threat intelligence and advisories] --> M
```

===

### Detection Content Engineering

Detection content (rules, baselines, allowlists, and thresholds) is software and should be managed with an engineering lifecycle.

**Content types**

- **Vendor-supplied signatures and behavioral models.**
- **Custom policy rules** encoding site architecture and function restrictions.
- **Baselines** (communication and value profiles).
- **Correlation rules** in the SIEM that combine IDS alerts with identity, change, and physical access data.
- **Hunting queries** for retrospective analysis.
- **Response playbooks** linked to alert types.

**Lifecycle**

1. **Requirement:** derive from threat models, ATT&CK for ICS techniques, asset criticality, and incident lessons.
2. **Development:** write and document rules with rationale, expected true-positive behavior, and known benign triggers.
3. **Lab test:** replay representative captures and safe simulated attack traffic; measure false positives and performance.
4. **Staged deployment:** enable in alert-only mode first, then promote severity or enforcement after a soak period.
5. **Change control:** version rules, record approvals, and track changes to baselines and allowlists as configuration items.
6. **Review and retire:** periodically reassess rule value, suppress or remove noisy or obsolete content, and re-learn baselines after approved architecture changes.

Illustrative Suricata-style rule concepts (syntax and protocol keyword availability depend on the version and build; test before use):

```text
# Concept 1: alert on Modbus write functions (5, 6, 15, 16) from hosts outside the approved master list
alert modbus !$APPROVED_MODBUS_MASTERS any -> $PLC_NET 502 (
  msg:"OT policy: Modbus write from non-approved source";
  modbus: function 6;
  classtype:policy-violation; sid:2000101; rev:2;
)

# Concept 2: alert on any Modbus diagnostics function (8), rarely used in normal operation
alert modbus any any -> $PLC_NET 502 (
  msg:"OT anomaly: Modbus diagnostics function observed";
  modbus: function 8;
  classtype:protocol-command-decode; sid:2000102; rev:1;
)
```

Illustrative Zeek-style script concept detecting new communication pairs against a learned allowlist (simplified; production platforms handle learning, persistence, and scale):

```zeek
# Concept: flag first-seen originator/responder pairs on OT industrial ports
global known_pairs: set[addr, addr, port] &create_expire=30days;
const ot_ports: set[port] = { 502/tcp, 44818/tcp, 102/tcp, 20000/tcp } &redef;

event connection_state_remove(c: connection)
    {
    if ( c$id$resp_p in ot_ports && [c$id$orig_h, c$id$resp_h, c$id$resp_p] !in known_pairs )
        {
        print fmt("NEW_OT_PAIR %s -> %s:%s", c$id$orig_h, c$id$resp_h, c$id$resp_p);
        add known_pairs[c$id$orig_h, c$id$resp_h, c$id$resp_p];
        }
    }
```

Illustrative correlation rule combining IDS events with change management (pseudo-SIGMA style):

```yaml
title: ICS IDS Program Download Not Matched To Approved Change
logsource:
  product: ics_ids_and_itsm
detection:
  observed:
    ids_event: [program_download, firmware_update, cpu_mode_change]
  authorized:
    ticket_state: [approved, in_progress]
    ticket_ci: same_as_target_asset
    source_host: in_ticket_authorized_list
    time: within_ticket_window
  condition: observed and not authorized
level: high
description: Raises a high-severity alert for controller modification activity lacking a matching approved change, from an authorized source, within the approved window.
```

### MITRE ATT&CK for ICS Coverage

| ATT&CK for ICS Technique (illustrative) | ICS-Aware IDS Detection Approach |
| --- | --- |
| Program Download / Modify Controller Tasking | Policy rule on download function; change-ticket correlation; logic hash comparison |
| Change Operating Mode | Detect mode transitions outside approved windows |
| Unauthorized Command Message | Function-level allowlist per source-destination pair; value envelope checks |
| Modify Parameter / Set Point Manipulation | Process-aware value validation; rate-of-change limits |
| Spoof Reporting Message / Manipulation of View | Cross-signal consistency; anomaly on reporting patterns |
| Block Command Message / Block Reporting Message | Detect abnormal drops, resets, or missing periodic messages |
| Denial of Service | Rate and protocol-error anomaly detection |
| Network Sniffing / Network Connection Enumeration / Remote System Discovery | Scan detection, broadcast enumeration, unusual discovery protocol use |
| Remote Services / Valid Accounts | Unexpected RDP, SSH, VPN sessions into OT zones |
| Lateral Tool Transfer / Exploitation of Remote Services | SMB transfers, exploit signatures, cross-zone service access |
| Firmware Modification / System Firmware | Firmware transfer functions and unexpected update channels |
| Data Historian Compromise | Anomalous flows from historians and DMZ servers |

[Unverified] Technique names and identifiers change between ATT&CK for ICS releases; confirm against the current matrix when documenting coverage.

**Coverage practice:** Build a **detection coverage matrix** mapping each relevant technique to the data source, detection rule, test evidence, and last validation date. Identify **coverage gaps** and decide whether to close them with additional sensors, rules, host telemetry, or compensating controls.

### Alert Triage and Response in OT Context

OT alert handling differs from IT because **response actions can affect the physical process**.

**Enrichment for triage**

- Asset context: role, criticality, zone, Purdue level, safety relevance, owner.
- Operational context: current operating mode, active change tickets, maintenance windows, work permits.
- Identity context: which user or workstation, authentication events, PAM sessions.
- Physical context: badge events, cabinet access, tamper alarms.
- Threat context: matching advisories, KEV entries, or known campaign indicators.

**Triage workflow**

```mermaid
flowchart TD
    A[Alert generated by ICS-aware IDS] --> B[Auto-enrich: asset, zone, criticality, change tickets, identity]
    B --> C{Matches approved change or known benign pattern?}
    C -->|Yes| D[Close as benign with rationale; tune if recurring]
    C -->|No or unclear| E[Joint triage: SOC analyst plus OT engineer]
    E --> F{Potential process or safety impact?}
    F -->|Yes| G[Notify operations and safety; prepare safe-state and manual-operation options]
    F -->|No| H[Investigate: PCAP, logs, host telemetry, baselines]
    G --> H
    H --> I{Confirmed malicious or unauthorized?}
    I -->|No| J[Document root cause: misconfiguration, undocumented change, error; fix process]
    I -->|Yes| K[Contain using operations-approved actions: isolate conduit, restrict access, block source]
    K --> L[Eradicate and recover from known-good baselines]
    L --> M[Post-incident review: detection gaps, playbook updates]
    D --> M
    J --> M
```

===

**Response principles**

- **Operations owns the process decision.** Containment options are pre-agreed with operations and safety so responders do not improvise actions that could trip a unit.
- Prefer **reversible, scoped actions** (blocking a specific source at a boundary firewall, disabling a remote access session, isolating a non-critical segment) over broad ones.
- **Avoid unvalidated automated blocking** inside control networks; where automation is used, restrict it to well-understood, low-risk enforcement points such as the IT/OT boundary.
- Preserve evidence: retain PCAP, logs, and controller and workstation state snapshots.
- Recover from **verified baselines and offline backups**, and re-verify integrity after restoration.

### Evaluation and Selection Criteria

When assessing ICS-aware IDS products or open-source assemblies, evaluate with evidence, not brochures.

| Criterion | Questions |
| --- | --- |
| **Protocol coverage and depth** | Are your specific protocols and vendor dialects decoded to function and object level? How are unknown protocols handled? |
| **Detection breadth** | Which detection models are supported (signature, anomaly, policy, process-aware, integrity)? Are ATT&CK for ICS mappings documented and testable? |
| **Baseline and tuning experience** | How is learning managed? Can baselines be reviewed, versioned, and edited? How does the system handle drift after legitimate change? |
| **Deployment safety** | Is deployment passive by default? What is the performance impact? For inline modes, what are fail-open and fail-closed behaviors and measured latency? |
| **Scalability and architecture** | Throughput per sensor, number of sensors per console, multi-site management, behavior during WAN loss |
| **Integration** | SIEM/SOAR, ITSM and change management, CMDB, PAM, threat intelligence, vulnerability management, asset inventory export |
| **Data handling** | PCAP and metadata retention, storage sizing, encryption at rest and in transit, access control |
| **Security of the product itself** | Hardening, vulnerability disclosure history, patch cadence, authentication and RBAC, supply-chain assurance (SBOM), secure management network design |
| **Operational fit** | Alert quality, triage workflow, OT-friendly language, role-based views for engineers and SOC |
| **Vendor and product support** | Support for legacy protocols, timeliness of new signatures, roadmap, references in similar environments |
| **Total cost** | Licensing, sensors, TAPs and brokers, storage, integration, and staffing |
| **Certification and assurance** | Relevant certifications or evaluations (for example, IEC 62443-4-1 process and 4-2 component assessments where applicable) |

**Proof-of-value guidance:** Run a pilot on representative traffic. Measure decoding accuracy, packet loss, alert volume and quality, detection of safe simulated attacks, and resource use. Involve operations in reviewing baselines and alert relevance.

### Testing and Validation of Detection

Detection that is not tested is an assumption.

- **Replay testing:** Replay recorded captures (normal and attack samples) in a lab through the IDS and verify expected alerts and absence of spurious ones.
- **Safe attack simulation:** In a lab or isolated test cell, generate benign-but-detectable versions of techniques (for example, an unauthorized Modbus write, a simulated program download using a test PLC, a scan from an unapproved host) using open-source or vendor-provided tools.
- **Purple-team exercises:** Coordinate red and blue teams with operations, using scoped, pre-approved scenarios and rollback plans. Avoid uncontrolled testing on production controllers.
- **Regression tests for rules:** Maintain a suite of test captures so rule and baseline changes do not silently degrade detection.
- **Detection latency measurement:** Record time from event occurrence to alert generation and to analyst acknowledgment.
- **Failure-mode testing:** Verify behavior on sensor failure, packet loss, and management-plane loss, including that inline devices fail as designed.

Illustrative scapy-style lab traffic generator concept (for an isolated lab only, never for production; behavior depends on library versions):

```python
# LAB ONLY: generate a benign Modbus/TCP write request toward a lab PLC simulator to test policy alerting.
from scapy.all import IP, TCP, Raw, send

mbap_pdu = bytes.fromhex(
    "0001"      # Transaction ID
    "0000"      # Protocol ID
    "0006"      # Length
    "01"        # Unit ID
    "06"        # Function: Write Single Register
    "0104"      # Register address
    "0FA0"      # Value
)
pkt = IP(src="192.0.2.50", dst="192.0.2.10") / TCP(dport=502, flags="PA", seq=1, ack=1) / Raw(load=mbap_pdu)
send(pkt, verbose=False)   # Expect: "Modbus write from non-approved source" alert on the lab sensor
```

### Limitations and Failure Modes

| Limitation | Effect | Mitigation |
| --- | --- | --- |
| **Encrypted industrial traffic** | Payload invisible; only metadata | Endpoint and application logs, certificate monitoring, metadata analytics, monitoring at decryption-capable gateways where appropriate |
| **Unmonitored segments and serial links** | Blind spots | Additional sensors, serial-aware taps, gateway logging, physical security |
| **Baseline poisoning and drift** | Missed attacks or noisy alerts | Governed learning periods, operations review, versioned baselines, deliberate re-learning |
| **Alert fatigue** | Ignored true positives | Tuning, prioritization by criticality, correlation with change and identity, metrics-driven noise reduction |
| **Legitimate-function abuse without process context** | Valid commands look normal | Process-aware rules for critical loops, independent safety systems, operator awareness |
| **Signature lag for ICS threats** | Novel tooling undetected | Behavioral and policy detection, threat intelligence, threat hunting |
| **Sensor compromise** | Blinded or misled detection | Hardened, segmented management network, PAM, integrity monitoring of detection content, monitoring the monitors |
| **Adversary evasion** | Slow-and-low activity, mimicry of baseline, fragmentation and protocol ambiguities | Long-window analytics, policy rules, robust reassembly, hunting |
| **Performance limits** | Packet loss under high throughput | Packet broker filtering, right-sized sensors, loss monitoring |
| **Human factors** | Skills gap between IT security and OT engineering | Cross-training, joint playbooks, shared dashboards |

### Regulatory and Framework Mapping

| Framework | Relevance |
| --- | --- |
| **IEC 62443-3-3** | SR 6.1 (audit log accessibility), SR 6.2 (continuous monitoring), and related detection and response requirements |
| **IEC 62443-2-1** | Monitoring and incident handling within the security management system |
| **NIST SP 800-82 Rev. 3** | OT intrusion detection and monitoring guidance |
| **NIST SP 800-53 (SI-4, AU-6, IR, CA-7)** | System monitoring, audit review, incident response, continuous monitoring |
| **NERC CIP-005, CIP-007 R4, CIP-008, CIP-015** | Electronic access monitoring, security event monitoring, incident response, and (where applicable) internal network security monitoring; verify current requirements and effective dates |
| **NIS2 and sector regulations** | Detection and incident-reporting obligations for essential entities |
| **MITRE ATT&CK for ICS** | Technique taxonomy for coverage assessment and detection engineering |
| **CISA and joint advisories** | Indicators, TTPs, and recommended detections for ICS threats |

**Note:** Verify the current text, applicability, and effective dates of each framework and regulation.

### Metrics

- **Coverage:** Percentage of critical zones, conduits, and remote-access paths monitored; percentage of relevant ATT&CK for ICS techniques with tested detections.
- **Data quality:** Packet-drop rate, protocol decode rate, percentage of traffic classified unknown.
- **Alert quality:** True-positive rate, false-positive rate, alerts per analyst per shift, percentage of alerts auto-closed with justified context.
- **Timeliness:** Mean time to detect (in exercises), mean time to acknowledge, mean time to triage, mean time to contain.
- **Change correlation:** Percentage of controller-modifying events matched to approved changes; count of unmatched events and their resolution.
- **Baseline health:** Baseline age, drift alerts, re-learning events, reviewed-versus-unreviewed deviations.
- **Content management:** Number of rules under change control, rules reviewed in the last period, noisy-rule retirement rate.
- **Sensor health:** Uptime, resource utilization, forwarding success.
- **Exercise results:** Detection rate and response quality in purple-team and tabletop exercises.
- **Hygiene reduction:** Trend in cleartext protocol use, unexpected cross-zone flows, and unauthorized devices discovered.

### Common Pitfalls

- **Buying a product before defining detection requirements,** resulting in mismatched protocol coverage or unusable alert volume.
- **Treating the IDS as plug-and-play,** skipping the learning review with operations and the tuning phase.
- **Enabling inline blocking inside control networks** without lab validation, latency testing, and fail-safe design.
- **Monitoring only the IT/OT boundary,** missing lateral movement and cell-level activity.
- **No integration with change management,** so authorized engineering appears malicious and unauthorized change hides in noise.
- **Ignoring value and process context** for critical loops, leaving manipulation with valid commands undetected.
- **Assuming vendor signatures equal coverage,** without mapping to ATT&CK for ICS and testing.
- **Leaving default rules untouched,** creating alert fatigue and eroding trust.
- **Sending alerts to a SOC without OT context or escalation paths,** producing wrong or unsafe responses.
- **Neglecting the security of the IDS itself** (weak management authentication, flat network placement, unpatched sensors).
- **Not testing detection,** relying on assumptions that rules would fire.
- **Failing to re-baseline after approved architecture changes,** causing recurring false positives that mask real events.
- **Underestimating skills needs,** with no shared training between OT engineers and security analysts.
- **Using alert counts as the success metric** rather than detection coverage, quality, and response effectiveness.

**Example**

A regional water utility deploys an ICS-aware IDS to monitor its treatment plants and remote pump stations.

1. **Requirements:** The utility defines goals: detect unauthorized controller changes, unapproved remote access, and lateral movement from the business network; provide evidence for regulatory reporting; and avoid any process impact.
2. **Architecture:** Passive sensors receive TAP and SPAN feeds at each plant's IT/OT boundary, the SCADA-to-PLC conduit, and the remote-access DMZ. Pump-station sites use small sensors forwarding metadata over the utility's private WAN to a central console in the industrial DMZ. Sensor management is brokered through PAM over an out-of-band network. Inline enforcement is limited to the corporate-to-DMZ firewall.
3. **Content:** The team enables vendor signatures for relevant vulnerabilities and commodity malware, then encodes policy rules: only two engineering workstations may issue program download and mode-change functions; only the SCADA front-end may write to RTUs; the historian may not initiate connections into the control zone; OPC UA sessions must use signing and encryption.
4. **Baseline:** After a four-week learning period that includes a seasonal pumping-mode change and a planned maintenance visit, operations reviews the learned communication model and approves it, adding a rare monthly calibration flow as a documented pattern.
5. **Process-aware rules:** For the chlorine dosing loop, engineers define the allowable setpoint envelope and maximum rate of change; the IDS alerts on commands outside that envelope.
6. **Integration:** IDS events flow to the SIEM with asset criticality, and a correlation rule compares controller-modification events with approved change tickets and PAM sessions.
7. **Detection in action:** A vendor technician's remote session, authorized for troubleshooting, is used to push a program download to a pump-station RTU outside the permitted window. The IDS alerts (unmatched change), the SOC and on-shift controls engineer triage jointly, the session is terminated through PAM, the RTU logic is compared with the approved baseline (a minor unapproved modification is found and reverted), and the vendor's access process is tightened.
8. **Validation and improvement:** Quarterly purple-team exercises using safe simulated techniques in a lab test cell verify detection coverage, and results feed rule updates and analyst training. The coverage matrix shows which ATT&CK for ICS techniques remain gaps and what compensating controls address them.

**Output**

The utility maintains a documented monitoring architecture and data-flow diagram, a versioned repository of detection content (signatures, policy rules, baselines, correlation rules) under change control, alert records enriched with asset and change context, a detection coverage matrix mapped to ATT&CK for ICS with test evidence, sensor health and acquisition quality reports, incident records with root causes, and metrics on alert quality, detection timeliness, and response effectiveness, alongside a register of visibility gaps and the compensating controls that address them.

**Conclusion**

An ICS-aware IDS delivers value by understanding industrial protocols and the regularity of industrial behavior, then applying complementary detection models: signatures for known threats, anomaly detection for novelty, specification rules for architectural intent, process-aware checks for physically implausible manipulation, and integrity monitoring for unauthorized logic and firmware change. Its effectiveness rests on sound visibility, well-managed detection content, tight integration with change management, identity, and process context, and response procedures that put operational safety first. Because encrypted traffic, unmonitored segments, serial links, and valid-command abuse limit what any network sensor can see, the IDS must operate alongside segmentation, hardening, access control, endpoint telemetry, and physical security, and it must itself be protected as critical infrastructure. Product behavior, protocol parsing accuracy, and performance vary by vendor, version, and environment, so every deployment should be validated against representative traffic in a lab, introduced through management of change, and continuously tested.

**Related Topics**

- Passive network monitoring architecture, TAPs, SPAN, and packet brokers for OT
- Deep packet inspection of industrial protocols (Modbus, DNP3, CIP, S7comm, IEC 61850, OPC UA)
- Behavioral baselining and anomaly detection models for deterministic networks
- Process-aware and physics-based anomaly detection for critical control loops
- Suricata and Zeek rule and script development for OT environments
- Detection engineering and coverage mapping with MITRE ATT&CK for ICS
- Correlating ICS IDS alerts with change management, PAM, and physical access data
- OT-safe incident response playbooks and containment decision authority
- Purple-team exercise design and safe attack simulation for ICS
- Hardening and monitoring the monitoring infrastructure (sensor security and content integrity)