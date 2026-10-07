## Intrusion Detection and Anomaly Detection for ICS


### Overview

Intrusion detection in industrial control systems (ICS) is the continuous observation of network traffic, host activity, and process behavior to identify malicious actions, policy violations, misconfigurations, and abnormal conditions. Because most ICS endpoints cannot run security agents and many protocols were designed without authentication, detection in OT relies heavily on **passive network monitoring** with deep packet inspection (DPI) of industrial protocols, complemented by host-based sensors where supported and by process-level (physics-aware) monitoring.

Two broad detection philosophies are used together:

| Approach | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Signature / rule-based (misuse detection)** | Match traffic or events against known-bad patterns | Precise, explainable, low false-positive rate for known threats | Misses novel attacks; needs continuous rule updates |
| **Specification / allow-list (policy) detection** | Alert on anything outside an explicitly defined set of allowed devices, flows, protocols, and function codes | Excellent fit for deterministic OT networks; detects novel attacks that violate policy | Requires accurate baseline; maintenance burden after changes |
| **Anomaly / behavioral detection** | Learn normal behavior statistically or with machine learning; alert on deviation | Can detect unknown attacks and failing equipment | Tuning effort, false positives, explainability challenges |
| **Process-aware (physics-based) detection** | Model process variables and control logic; detect values or command sequences inconsistent with the physical process | Detects attacks that use valid protocol messages | Needs process expertise; model fidelity limits accuracy |

Relevant standards and guidance:

- **IEC 62443-3-3**: system security requirements, including SR 6.1 (audit log accessibility) and SR 6.2 (continuous monitoring), and SR 2.8/2.9 (auditable events, audit storage).
- **IEC 62443-2-1 / 2-4**: security program and service-provider requirements, including monitoring and incident handling.
- **NIST SP 800-82 Rev. 3**: Guide to OT Security (monitoring and detection guidance).
- **NIST SP 800-94**: Guide to Intrusion Detection and Prevention Systems.
- **NIST Cybersecurity Framework**: Detect function (DE.AE, DE.CM).
- **MITRE ATT&CK for ICS**: knowledge base of adversary tactics and techniques used for detection engineering and coverage mapping.
- **NERC CIP-007 (security event monitoring)** and **CIP-008 (incident reporting)** for North American bulk electric systems.
- **SANS ICS Five Critical Controls** (including ICS network visibility and monitoring).

**Key Points**

- Detection is only as good as visibility. Asset inventory, sensor placement, and protocol coverage determine what can be seen.
- OT networks are comparatively deterministic (fixed devices, fixed flows, periodic polling), which makes allow-list and baseline approaches unusually effective compared with IT.
- IDS (detect and alert) is the default in OT. IPS (inline blocking) risks disrupting the process, so it is applied selectively and tested carefully.
- Alert quality matters more than alert volume. An untuned deployment can bury operators in noise.
- Detection must connect to response: defined triage, escalation, and coordination between IT security, OT engineering, and operations.
- Tool behavior, protocol coverage, and detection accuracy vary by product and version. Validate in your environment.

---

### Threat Landscape and Detection Objectives

ICS threats range from commodity malware to targeted, process-aware attacks. Public case studies illustrate the detection challenge:

| Incident | Relevant Behaviors | Detection Opportunities |
| --- | --- | --- |
| **Stuxnet (2010)** | Removable-media propagation, Windows exploits, malicious PLC logic download, manipulated process values | Unexpected engineering-station-to-PLC code downloads, new SMB/RPC activity, process anomalies |
| **Ukraine grid attacks (2015, 2016)** | Remote access abuse, credential theft, HMI manipulation, firmware attacks on serial gateways, IEC 101/104 and IEC 61850 command abuse (Industroyer) | New remote sessions, unusual master-to-RTU commands, mass breaker operations, protocol-level anomalies |
| **TRITON/TRISIS (2017)** | Compromise of an engineering workstation, proprietary protocol used to reprogram safety controllers | Unauthorized safety-controller programming traffic, engineering workstation behavior changes |
| **PIPEDREAM/INCONTROLLER (disclosed 2022)** | Modular toolkit with protocol-specific modules (OPC UA, Modbus, CODESYS and others) | Scanning and enumeration of ICS protocols, unexpected function codes, new OPC UA sessions |
| **Ransomware affecting OT-adjacent networks** | Lateral movement, encryption of Windows servers and HMIs | Anomalous SMB, credential use, mass file operations, DNS/C2 beaconing |

Detection objectives typically include:

1. **Unauthorized access and lateral movement** across zone boundaries and into Level 2–3 systems.
2. **Unauthorized device presence** (new MAC/IP, rogue laptops, rogue gateways).
3. **Reconnaissance** (port scans, protocol enumeration, broadcast discovery abuse).
4. **Illegitimate control actions** (write/stop/download commands, firmware or logic changes, mode changes).
5. **Policy violations** (cleartext legacy protocols, direct IT-to-Level 1 traffic, vendor sessions outside windows).
6. **Malware and C2** (known indicators, DNS anomalies, beaconing).
7. **Misconfigurations and device faults** that affect availability and safety, a frequent practical benefit of OT monitoring.

---

### Detection Architecture

#### Data Sources

| Source | Visibility | Notes |
| --- | --- | --- |
| **Network traffic (SPAN/TAP)** | Device communications, protocol commands, flows | Primary OT source; passive and safe |
| **Flow records** (NetFlow/IPFIX/sFlow) | Metadata only | Scalable but shallow; no protocol content |
| **Firewall and conduit logs** | Allowed/denied connections between zones | Essential for zone boundary monitoring |
| **Host logs** (Windows Event Log, Sysmon, auditd) | Process, logon, and file activity on servers and workstations | Available on HMIs, historians, engineering stations |
| **Controller and device logs** | Diagnostic buffers, audit trails, mode changes, program downloads | Vendor-specific; often under-collected |
| **Authentication infrastructure** | RADIUS/TACACS+, AD, VPN, jump-host logs | Key for remote access detection |
| **Process historian and control data** | Setpoints, measurements, alarms | Basis for process-aware detection |
| **Physical and environmental** | Door access, cabinet sensors, key-switch position | Correlates with cyber events |
| **Threat intelligence** | Indicators and techniques (STIX/TAXII feeds, ICS-specific reports) | Needs filtering for OT relevance |

#### Sensor Placement

Place sensors where they see cross-zone and critical-device traffic:

- **Level 3.5 / industrial DMZ boundary**: IT-to-OT conduit, the highest-value location for intrusion detection.
- **Level 3 to Level 2 and Level 2 to Level 1 conduits**: control-network traffic between supervisory and controller layers.
- **Remote access paths**: VPN concentrators, jump hosts, vendor access gateways.
- **Critical cells and safety networks**: engineering-workstation-to-controller paths.
- **Access-layer visibility** where east-west traffic never reaches an uplink (use TAPs or access-switch mirrors).
- **Remote sites**: lightweight sensors or switch-integrated monitoring forwarding metadata to a central platform.

```mermaid
flowchart TD
    subgraph L4[Enterprise IT - Level 4/5]
        SIEM[SIEM / SOC]
    end
    subgraph DMZ[Industrial DMZ - Level 3.5]
        FW1[Zone firewall]
        JH[Jump host / remote access]
        S1[IDS sensor 1]
    end
    subgraph L3[Operations - Level 3]
        HIST[Historian]
        EWS[Engineering workstation]
        S2[IDS sensor 2]
    end
    subgraph L2[Supervisory - Level 2]
        HMI[HMI / SCADA]
        S3[IDS sensor 3]
    end
    subgraph L1[Control - Level 1]
        PLC[PLCs / RTUs]
        SIS[Safety controllers]
    end
    FW1 -. mirror .-> S1
    L3 -. mirror .-> S2
    L2 -. mirror .-> S3
    S1 --> MGMT[OT security platform]
    S2 --> MGMT
    S3 --> MGMT
    MGMT --> SIEM
    HMI --> PLC
    EWS --> PLC
    EWS --> SIS
```

#### Sensor and Platform Design Points

- Use **receive-only capture interfaces** so sensors cannot inject traffic.
- Size for sustained packet rate and DPI depth. Dropped packets create blind spots and false anomalies, so monitor capture-loss counters.
- Forward **metadata and alerts** centrally rather than raw packets across constrained WAN links.
- Time-synchronize sensors and log sources (NTP/PTP) so events correlate accurately.
- Place sensors and the platform in a dedicated **management zone** with controlled conduits to IT.
- Harden sensors themselves, since they hold sensitive knowledge of the network.

(svg_diagram) in the diagram title below marks the raw SVG source.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>ICS Detection Pipeline (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">ICS Detection Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="140" height="150" rx="8" fill="#e8f1ff" stroke="#2b5db3" stroke-width="2" />
<text x="90" y="95" text-anchor="middle" font-weight="bold">Data Sources</text>
<text x="90" y="120" text-anchor="middle" font-size="12">Mirrored traffic</text>
<text x="90" y="140" text-anchor="middle" font-size="12">Firewall logs</text>
<text x="90" y="160" text-anchor="middle" font-size="12">Host / device logs</text>
<text x="90" y="180" text-anchor="middle" font-size="12">Historian / process</text>
<text x="90" y="200" text-anchor="middle" font-size="12">Threat intel</text>
<rect x="200" y="70" width="140" height="150" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="270" y="95" text-anchor="middle" font-weight="bold">Parsing</text>
<text x="270" y="120" text-anchor="middle" font-size="12">Protocol DPI</text>
<text x="270" y="140" text-anchor="middle" font-size="12">Asset context</text>
<text x="270" y="160" text-anchor="middle" font-size="12">Normalization</text>
<text x="270" y="180" text-anchor="middle" font-size="12">Enrichment</text>
<rect x="380" y="70" width="150" height="150" rx="8" fill="#e6f7e9" stroke="#2e8b3d" stroke-width="2" />
<text x="455" y="95" text-anchor="middle" font-weight="bold">Detection Engines</text>
<text x="455" y="120" text-anchor="middle" font-size="12">Signatures / rules</text>
<text x="455" y="140" text-anchor="middle" font-size="12">Allow-list policy</text>
<text x="455" y="160" text-anchor="middle" font-size="12">Behavioral baseline</text>
<text x="455" y="180" text-anchor="middle" font-size="12">Process-aware checks</text>
<rect x="570" y="70" width="100" height="150" rx="8" fill="#f3e8ff" stroke="#6a3db3" stroke-width="2" />
<text x="620" y="95" text-anchor="middle" font-weight="bold">Triage</text>
<text x="620" y="120" text-anchor="middle" font-size="12">Correlate</text>
<text x="620" y="140" text-anchor="middle" font-size="12">Score</text>
<text x="620" y="160" text-anchor="middle" font-size="12">Deduplicate</text>
<rect x="700" y="70" width="80" height="150" rx="8" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="740" y="95" text-anchor="middle" font-weight="bold">Respond</text>
<text x="740" y="120" text-anchor="middle" font-size="12">Playbook</text>
<text x="740" y="140" text-anchor="middle" font-size="12">Escalate</text>
<text x="740" y="160" text-anchor="middle" font-size="12">Contain</text>
<line x1="160" y1="145" x2="200" y2="145" stroke="#333" stroke-width="2" marker-end="url(#c)" />
<line x1="340" y1="145" x2="380" y2="145" stroke="#333" stroke-width="2" marker-end="url(#c)" />
<line x1="530" y1="145" x2="570" y2="145" stroke="#333" stroke-width="2" marker-end="url(#c)" />
<line x1="670" y1="145" x2="700" y2="145" stroke="#333" stroke-width="2" marker-end="url(#c)" />
<text x="400" y="280" text-anchor="middle" font-size="12">Feedback loop: tuning, new rules, updated baselines, lessons learned</text>
<path d="M740 220 L740 260 L90 260 L90 220" fill="none" stroke="#333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#c)" />
</svg>

---

### Signature-Based Detection

Signature detection matches known malicious patterns. In ICS it includes:

- **Exploit signatures** for vulnerabilities in industrial devices and Windows hosts.
- **Malware and C2 indicators** (hashes, domains, IP addresses, TLS fingerprints such as JA3/JA4).
- **Protocol misuse rules** (for example, a Modbus write to a coil from an unauthorized source, or a CIP service that stops a controller).
- **Tool signatures** for known attack frameworks and scanners.
- **Virtual patching rules** that block or alert on exploit traffic for a vulnerability that cannot yet be patched.

#### Suricata Rule Examples

Alert on any Modbus write-type function code from outside the authorized master list:

```text
alert modbus !$MODBUS_MASTERS any -> $PLC_NET 502 (msg:"ICS Modbus write from unauthorized source"; modbus: function 5; sid:3000001; rev:1;)
alert modbus !$MODBUS_MASTERS any -> $PLC_NET 502 (msg:"ICS Modbus write multiple registers from unauthorized source"; modbus: function 16; sid:3000002; rev:1;)
```

Alert on EtherNet/IP/CIP traffic to a PLC from a host that is not a known engineering workstation or HMI:

```text
alert enip !$ENIP_AUTHORIZED any -> $PLC_NET 44818 (msg:"ICS EtherNet/IP session from unauthorized host"; sid:3000010; rev:1;)
```

Alert on DNP3 control commands (select/operate) from outside the master list:

```text
alert dnp3 !$DNP3_MASTERS any -> $OUTSTATION_NET any (msg:"ICS DNP3 control command from unauthorized master"; dnp3_func:select; sid:3000020; rev:1;)
```

Define the variables in `suricata.yaml`:

```text
vars:
  address-groups:
    MODBUS_MASTERS: "[10.20.1.10,10.20.1.11]"
    PLC_NET: "10.20.2.0/24"
    ENIP_AUTHORIZED: "[10.20.1.10,10.20.1.20]"
    DNP3_MASTERS: "[10.30.1.5]"
    OUTSTATION_NET: "10.30.2.0/24"
```

Keyword and protocol-parser availability differs across Suricata versions. Verify rule syntax against the version in use and test rules offline against sample captures before deployment.

#### Snort Equivalent (Illustrative)

```text
alert tcp !$MODBUS_MASTERS any -> $PLC_NET 502 (msg:"ICS Modbus access from non-master"; flow:to_server,established; sid:3000100; rev:1;)
```

#### Limitations of Signatures

- They detect only what is already known, so targeted, custom, or living-off-the-land attacks may pass.
- Proprietary and encrypted protocols have limited signature coverage.
- Rules that assume specific payload layouts break when firmware or protocol variants change. [Inference]

---

### Specification and Allow-List (Policy) Detection

Because OT communications are largely static, an explicit model of what is allowed is often the most reliable detection method. The model is typically built from a passive baseline, an asset inventory, and engineering documentation (I/O lists, network diagrams, firewall rules).

Elements of an allow-list policy:

| Element | Example Policy |
| --- | --- |
| **Device allow-list** | Only inventory-registered MAC/IP pairs may appear on Level 1 VLANs |
| **Flow allow-list** | HMI-01 may connect to PLC-A over TCP 44818; no other hosts may |
| **Protocol allow-list** | Only EtherNet/IP and PROFINET permitted on the cell VLAN |
| **Function-code allow-list** | Historian may issue Modbus reads (0x03, 0x04) but not writes |
| **Directionality** | PLCs do not initiate outbound connections to other zones |
| **Time/context rules** | Engineering downloads only during approved maintenance windows |
| **Mode rules** | Controller mode changes (RUN/PROGRAM) or logic downloads outside change windows raise a high-severity alert |

Representative high-value policy alerts:

- New device appears on a Level 1/2 network.
- Known device begins using a new protocol, port, or function code.
- Engineering workstation communicates with a controller outside a maintenance window.
- Controller logic download, firmware update, or CPU stop command observed.
- Direct connection from IT or the internet zone into Level 1/2.
- Cleartext remote administration (Telnet, FTP, HTTP) to an OT device.
- Device communicating with a previously unseen external address.

Policy detection reflects the **zones and conduits** model of IEC 62443-3-2: the conduit rules enforced by firewalls become the baseline against which monitoring flags violations, including those that bypass or misconfigure the firewall.

---

### Anomaly Detection

#### Network Behavior Baselining

Anomaly detection learns normal patterns and flags deviations. Features commonly extracted for ICS:

| Feature Class | Examples |
| --- | --- |
| **Topology** | Set of communicating pairs, new edges in the communication graph |
| **Volume and rate** | Packets/bytes per flow, request frequency, polling interval |
| **Timing** | Inter-arrival times, cycle periodicity (for example, 100 ms polling), jitter |
| **Protocol semantics** | Function codes, services, object classes, register/tag ranges accessed |
| **Payload values** | Setpoints, measurement ranges, command parameters |
| **Session behavior** | Connection duration, connection counts, retransmissions, resets |
| **Host behavior** | Process starts, logons, USB insertion, software installation |

Many ICS links carry **periodic traffic** with highly regular timing, so even simple statistical methods are effective.

#### Statistical Methods

Z-score thresholding for a metric $x$ (such as request rate per minute) with baseline mean $\mu$ and standard deviation $\sigma$:

$$z = \frac{x - \mu}{\sigma}$$

An alert fires when $|z| > k$, commonly with $k$ between 3 and 4, tuned against false positives. This assumes approximately stationary, roughly normal behavior, which does not always hold.

For slowly drifting metrics, an exponentially weighted moving average (EWMA) smooths the baseline:

$$\hat{x}_t = \alpha x_t + (1 - \alpha)\hat{x}_{t-1}$$

with smoothing factor $0 < \alpha \le 1$. Deviations from $\hat{x}_t$ beyond a threshold signal anomalies.

For small persistent shifts, the CUSUM statistic accumulates deviations from a target $\mu_0$ with allowance $k$:

$$S_t = \max\left(0,\; S_{t-1} + (x_t - \mu_0 - k)\right)$$

An alert triggers when $S_t$ exceeds a threshold $h$. CUSUM is well suited to detecting gradual process manipulation that a single-sample threshold would miss.

**Periodicity monitoring.** For a polling cycle with expected period $T$, flag intervals outside $T \pm \delta$:

$$|\Delta t_i - T| > \delta$$

A missed cycle can indicate a failed device, a blocked path, or a denial-of-service condition. A new periodicity can indicate a new or injected master.

#### Machine Learning Approaches

| Technique | Use | Notes |
| --- | --- | --- |
| **Isolation Forest** | Unsupervised outlier detection on flow or feature vectors | Fast; good starting point |
| **One-class SVM** | Learn the boundary of normal behavior | Sensitive to kernel and scaling choices |
| **Clustering (k-means, DBSCAN)** | Group devices or sessions by behavior; flag members of no cluster | Requires meaningful features |
| **Autoencoders** | Reconstruction error as anomaly score on traffic or process data | Needs sufficient clean training data |
| **LSTM / sequence models** | Detect abnormal command sequences or time-series patterns | Training and tuning cost; explainability challenges |
| **Markov / n-gram models of command sequences** | Model normal ordering of protocol operations | Interpretable; good fit for deterministic workflows |
| **Graph analytics** | Detect new communication edges and lateral movement paths | Complements flow baselines |

Example: an Isolation Forest over per-device flow features (illustrative sketch):

```python
import pandas as pd
from sklearn.ensemble import IsolationForest

# Each row: one device over one 5-minute window
features = ["pkts_out", "bytes_out", "distinct_peers", "write_cmds", "mean_iat_ms", "iat_std_ms"]
df = pd.read_csv("baseline_windows.csv")

model = IsolationForest(n_estimators=200, contamination=0.001, random_state=42)
model.fit(df[features])

live = pd.read_csv("live_windows.csv")
live["score"] = model.decision_function(live[features])
alerts = live[model.predict(live[features]) == -1]
```

The `contamination` parameter, window size, and feature set strongly affect results and should be tuned against labeled or reviewed data. Models trained on an incomplete baseline will flag legitimate rare events, so training data should span full operating cycles including maintenance and startup/shutdown modes. [Inference]

#### Challenges of Anomaly Detection in OT

- **Concept drift**: process changes, seasonal production, recipes, and new equipment shift normal behavior.
- **Rare operating modes**: startups, shutdowns, batch changeovers, and maintenance generate legitimate "anomalies."
- **Training data contamination**: if the baseline period already contains an intrusion, it becomes part of "normal."
- **Explainability**: operators need to know why an alert fired and what to do. Black-box scores without context are hard to act on.
- **Evaluation difficulty**: labeled attack data from real plants is scarce, so published detection accuracies often come from simulated or testbed data and may not transfer. [Unverified]
- **Adversarial adaptation**: a patient attacker may stay within learned bounds ("low and slow").

---

### Process-Aware (Physics-Based) Detection

Network-level detection can miss attacks that send protocol-valid messages with malicious intent. Process-aware detection compares reported or commanded values against expectations from process knowledge.

Approaches:

- **Range and rate-of-change limits**: a tank level cannot rise faster than the inflow allows, and a temperature cannot jump instantly.
- **Cross-sensor consistency**: redundant or physically related sensors should agree (for example, flow, pressure, and valve position).
- **Control-logic invariants**: conditions that must hold during normal operation (for example, a pump command implies increased downstream flow within a time bound). Invariants can be derived from engineering knowledge or learned from data.
- **State-estimation and residual analysis**: a model predicts the expected measurement $\hat{y}_t$, and the residual $r_t = y_t - \hat{y}_t$ is monitored. Large or persistent residuals suggest sensor spoofing, actuator manipulation, or faults.
- **Command validation**: compare operator or controller commands with the actual plant state and safety interlocks.
- **Logic and configuration integrity monitoring**: detect changes to PLC programs by hashing or comparing logic and configuration against a known-good baseline.

Residual-based detection with a Kalman-style or regression model flags when:

$$|r_t| > \tau$$

for threshold $\tau$ chosen from the residual distribution of normal operation (often a multiple of its standard deviation).

Process-aware methods require close collaboration between OT engineers and security analysts, and models must be validated against real operating data. They detect attacks that "look legitimate" on the wire, including those that fool historians by replaying normal data. Replay detection may require checks such as embedded watermarks or independent sensor paths. [Inference]

---

### Host-Based Detection in OT

Where endpoints support it (HMIs, SCADA servers, historians, engineering workstations, domain controllers), host-based monitoring adds visibility the network cannot provide:

- **Application allow-listing** with alerting on blocked executables.
- **File integrity monitoring** of project files, PLC logic backups, and configuration directories.
- **Sysmon / endpoint telemetry**: process creation, network connections, registry changes, DLL loads.
- **Windows Event Log forwarding** to a collector (logons, privilege use, service installation, USB activity).
- **Removable-media events**, relevant to Stuxnet-style propagation and maintenance laptops.
- **PLC program and mode monitoring** through engineering software integration or vendor-provided audit logs.

Use vendor-approved agents on control-system hosts, because some DCS and SCADA vendors restrict or qualify third-party software. Resource consumption should be validated in a test environment.

---

### Correlation, Triage, and Alert Management

#### Event Correlation

Single events are often ambiguous. Correlation across sources raises confidence:

- A new device on Level 2 combined with a Modbus write to a PLC from that device.
- A vendor VPN login followed by an engineering download outside a maintenance window.
- Port scanning from a jump host followed by a new SMB session to a historian.
- A firewall deny followed by a new allowed path after an unrecorded rule change.

Map detections to **MITRE ATT&CK for ICS** techniques to understand coverage across tactics (initial access, execution, persistence, lateral movement, collection, command and control, inhibit response function, impair process control, impact). Coverage mapping highlights gaps, such as limited visibility into "Unauthorized Command Message" or "Modify Controller Tasking."

#### Severity and Context Scoring

A simple prioritization model weights asset criticality, detection confidence, and impact:

$$Score = C_{asset} \times P_{confidence} \times I_{impact}$$

where each factor is normalized between 0 and 1. A high-confidence command to a safety controller ranks above a low-confidence scan of a historian. Weights are organization-defined, so treat this as an illustrative heuristic. [Inference]

#### Alert Tuning Workflow

1. **Learning period**: observe and log without alerting, covering full operating cycles.
2. **Classify alerts**: true positive, benign true positive (policy violation that is acceptable), false positive.
3. **Tune**: whitelist known maintenance tools and windows, adjust thresholds, disable low-value rules.
4. **Document exceptions** with owner and expiry.
5. **Review metrics** regularly and retire rules that never produce actionable results.

#### Key Metrics

| Metric | Definition |
| --- | --- |
| Detection coverage | Share of relevant ATT&CK for ICS techniques with at least one tested detection |
| True positive rate (recall) | $TPR = \frac{TP}{TP + FN}$ |
| Precision | $\frac{TP}{TP + FP}$ |
| False positive rate | $FPR = \frac{FP}{FP + TN}$ |
| Mean time to detect (MTTD) | Average time from malicious action to alert |
| Mean time to acknowledge/respond (MTTA/MTTR) | Time to triage and contain |
| Capture loss | Percentage of packets dropped by sensors |
| Asset visibility | Share of known assets observed by sensors in the recent window |

Because attacks are rare in a given plant, the base-rate effect makes precision hard to keep high. Even a detector with a low false positive rate can produce mostly false alarms if true attacks are infrequent, so tuning and correlation are as important as raw detection capability.

---

### IDS vs IPS in OT

| Aspect | IDS (passive, out-of-band) | IPS (inline, blocking) |
| --- | --- | --- |
| Operational risk | Very low | Higher; false positives can block legitimate control traffic |
| Latency | None added | Adds latency and a failure point |
| Typical OT use | Default for monitoring | Selected boundaries (IT/OT DMZ), tested virtual patching, deterministic allow-list enforcement |
| Failure mode | Loses visibility | Fail-open or fail-closed decision with process consequences |

Guidance:

- Prefer **detect-and-alert** inside control zones. Use **blocking** primarily at well-understood conduits (such as the industrial DMZ) and for rules with very high confidence.
- Deploy IPS first in **monitor mode** and review hypothetical blocks before enforcement.
- Design inline devices with **hardware bypass** and tested failure behavior. Verify that deterministic and real-time traffic (PROFINET RT, EtherNet/IP implicit, GOOSE) is not disturbed. Some inline inspection is unsuitable for time-critical Layer 2 protocols.

---

### Open-Source and Commercial Tooling

| Tool | Role |
| --- | --- |
| **Zeek** with ICS parsers (for example, the CISA ICSNPP collection) | Structured protocol logs for Modbus, ENIP/CIP, DNP3, S7comm, BACnet, PROFINET and more |
| **Suricata** | Signature IDS/IPS with ICS protocol parsers and EVE JSON output |
| **Snort** | Signature IDS/IPS |
| **Wireshark / tshark** | Packet analysis and rule validation |
| **Malcolm** | Integrated Zeek, Suricata, Arkime, and dashboards |
| **Security Onion** | Network security monitoring distribution with Zeek, Suricata, and analysis tooling |
| **Wazuh / OSSEC** | Host-based detection and file integrity monitoring |
| **Elastic Stack / OpenSearch / Splunk** | Log storage, search, correlation, and dashboards |
| **MISP / OpenCTI** | Threat intelligence management |
| **Sigma rules** | Vendor-neutral log detection rules convertible to SIEM queries |

Commercial OT detection platforms (for example, Claroty, Nozomi Networks, Dragos, Armis, Microsoft Defender for IoT, Forescout, Tenable OT, and others) combine asset discovery, ICS protocol DPI, threat and vulnerability intelligence, anomaly detection, and integrations with SIEM and firewalls. Protocol coverage, detection content, and deployment models vary, so evaluate them against your protocol mix and operating constraints.

#### Zeek Example: Detecting Modbus Writes

Zeek's Modbus logs record function codes. A starting query to find write function codes by source:

```text
cat modbus.log | zeek-cut id.orig_h id.resp_h func | grep -E "WRITE" | sort | uniq -c | sort -rn
```

Function-name strings depend on the analyzer and version, so confirm the exact values in your logs.

A Zeek notice-style policy sketch (illustrative; adapt to your Zeek version and analyzer):

```text
@load base/frameworks/notice

module ICS;

export {
    redef enum Notice::Type += { Unauthorized_Modbus_Write };
    const authorized_masters: set[addr] = { 10.20.1.10, 10.20.1.11 } &redef;
}

event modbus_message(c: connection, headers: ModbusHeaders, is_orig: bool)
    {
    # Inspect function code and raise a notice if c$id$orig_h is not in authorized_masters
    }
```

Event names and signatures differ between the built-in Zeek Modbus analyzer and external ICS parsers, so check the documentation for the installed package.

---

### Deployment Methodology

1. **Establish visibility foundations.** Complete asset inventory and passive discovery so detections have context.
2. **Define detection requirements.** Identify critical assets, likely attack paths (threat modeling), and regulatory obligations.
3. **Plan sensor placement.** Prioritize the IT/OT boundary, remote access, and critical cells, then extend inward.
4. **Deploy in passive mode.** Validate that traffic is mirrored correctly, check capture loss, and confirm no operational impact.
5. **Baseline.** Observe through full operating cycles and build the allow-list and statistical profiles.
6. **Enable rules in stages.** Start with high-fidelity, high-severity detections (new devices, unauthorized commands, logic downloads), then add broader anomaly detection.
7. **Integrate.** Forward alerts to the SIEM or SOC with asset context, and link to ticketing and the incident response process.
8. **Define response playbooks.** Specify who triages, who can authorize containment, and how operations is involved before any action that could affect the process.
9. **Test.** Run purple-team exercises or replay known attack captures in a lab, and verify the alerts that fire.
10. **Operate and improve.** Review metrics, tune, update baselines after change control, and ingest new threat intelligence.

---

### Practical Examples

#### Example 1: Rogue Engineering Laptop

1. A sensor sees a new MAC and IP on a Level 1 VLAN.
2. The device sends S7comm "read SZL" and then "upload block" requests to a PLC.
3. The policy engine raises two alerts: unknown device, and unauthorized engineering-protocol access.
4. Correlation increases severity because the target is a critical controller.
5. The analyst checks the change calendar and the switch port, then involves the area engineer. If unauthorized, the port is disabled and incident response begins.

#### Example 2: Process Manipulation with Valid Commands

An attacker with access to an HMI changes a setpoint within protocol-legal bounds, but outside the safe operating envelope.

- Signature rules do not fire, because the commands are valid.
- A process-aware rule detects that the setpoint exceeds an engineering limit and that it changed outside a scheduled recipe change.
- The alert includes the operator account, the HMI source, and the tag affected, giving operations enough context to verify and restore the value.

#### Example 3: Beaconing from a Historian

A Windows historian in Level 3 begins making DNS requests to an unfamiliar domain every 60 seconds.

- A periodicity detector flags the regularity of the interval.
- Threat intelligence shows no match, but a policy rule flags that the historian never previously contacted external hosts.
- Firewall logs reveal that the outbound path was allowed by an overly broad rule, so both the host and the rule are remediated.

#### Example 4: Detecting a Failed Device (Operational Benefit)

A polling cycle that normally runs every 100 ms starts missing responses from one RTU. The anomaly detector flags a missed periodicity and rising retransmissions. Engineering finds a failing network interface before it causes a control loss. This is an operational finding rather than an intrusion, and a common value of OT monitoring.

---

### Common Pitfalls

- **Deploying sensors without asset context**, which yields alerts that cannot be prioritized.
- **Ignoring packet loss** from oversubscribed SPAN ports, creating false confidence.
- **Training the baseline on a compromised or incomplete period.**
- **Alert flood** from untuned generic IT rules ported into OT.
- **No response ownership**: alerts reach a SOC that cannot act on OT assets, or operations staff who lack security context.
- **Over-reliance on machine learning** without explainability, validation, or fallback rules.
- **Treating monitoring as set-and-forget**, so baselines become stale after process changes.
- **Inline blocking without bypass design or testing.**
- **Blind spots at encrypted or tunneled links**, including TLS and VPN paths between zones.
- **Overlooking Level 0–1 and serial networks**, where visibility is limited and compromise would be most serious.
- **Insecure sensor management**, which can create a new path into the control network.
- **Reporting metrics only as alert counts**, which rewards noise rather than detection quality.

---

### Emerging Trends

- **Digital twin-assisted detection**, comparing live behavior to simulation. Fidelity depends on model quality. [Unverified]
- **Federated and edge analytics** that process data at the site and share only models or alerts.
- **ATT&CK for ICS coverage mapping** and automated detection engineering pipelines (detection as code, Sigma-style rules).
- **SBOM and VEX integration** so that detections consider known component vulnerabilities.
- **Encrypted-protocol adoption** (OPC UA security, secure DNP3, TLS for management), which shifts detection toward endpoint, certificate, and metadata analysis.
- **Convergence of IT and OT SOC workflows** with OT-specific playbooks and shared threat intelligence.
- **LLM-assisted triage and rule authoring**, which needs careful validation because generated rules and summaries can be wrong. [Speculation]

**Conclusion**

ICS intrusion and anomaly detection combines passive protocol-aware network monitoring, allow-list policy enforcement, statistical and machine learning anomaly detection, host telemetry, and process-aware checks. The deterministic nature of industrial networks makes policy and baseline methods especially effective, while process-aware detection covers attacks that look legitimate on the wire. Success depends on solid asset visibility, sensor placement at conduits and critical cells, careful tuning, mapping to MITRE ATT&CK for ICS, and a response process that joins security and operations. Detection that is explainable, validated against real operating cycles, and integrated with incident response delivers the most value.

**Related Topics**

- Asset inventory and passive discovery
- MITRE ATT&CK for ICS and detection engineering
- Industrial firewalls, zones, and conduits (IEC 62443-3-2)
- ICS protocol security (Modbus, DNP3, EtherNet/IP, PROFINET, OPC UA, IEC 61850)
- Zeek, Suricata, Snort, and Malcolm for OT traffic analysis
- Security information and event management (SIEM) for OT
- Process-aware and physics-based attack detection
- Incident response and forensics in OT
- Honeypots and deception technology for ICS
- Threat intelligence for industrial environments
- Secure remote access and jump-host monitoring
- Purple teaming and OT security testing