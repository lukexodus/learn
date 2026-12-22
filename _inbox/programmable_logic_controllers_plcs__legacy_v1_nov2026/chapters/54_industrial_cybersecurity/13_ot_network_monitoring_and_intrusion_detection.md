## OT Network Monitoring and Intrusion Detection


### Overview

**OT network monitoring** is the continuous, passive observation of traffic in industrial control system (ICS) networks to maintain visibility, build behavioral baselines, and detect security and operational anomalies. **Intrusion detection** is the analysis of that observed traffic and related telemetry to identify malicious or unauthorized activity. In a PLC-based environment, these capabilities watch the communications between engineering workstations (EWS), HMIs, SCADA servers, historians, PLCs, drives, and remote I/O.

Monitoring is a **detective** control. It does not stop an attack on its own, but it shortens the time between compromise and response. This is particularly important in OT, where preventive controls such as patching are frequently delayed or impossible.

| Term | Meaning |
| --- | --- |
| IDS | Intrusion Detection System: analyzes traffic and raises alerts without blocking |
| IPS | Intrusion Prevention System: sits inline and can drop traffic. Rarely used inside control networks because a false positive can interrupt the process |
| NDR | Network Detection and Response: analytics-driven detection plus investigation and response workflows |
| NSM | Network Security Monitoring: collection, detection, and analysis of network data (logs, flows, packets) |
| DPI | Deep Packet Inspection: decoding application-layer industrial protocols (not just IP and port) |
| SPAN / TAP | Switch port mirroring / dedicated hardware tap for copying traffic to a sensor |
| Baseline | A recorded model of normal assets, communications, and behavior |
| Signature-based detection | Matching known patterns (exploit strings, malicious commands) |
| Anomaly-based detection | Flagging deviations from a learned or defined baseline |
| Specification-based detection | Flagging traffic that violates a defined protocol or policy specification |
| IOC | Indicator of Compromise: observable artifact such as an IP address, hash, or domain |
| TTP | Tactics, Techniques, and Procedures: adversary behavior patterns |
| SOC | Security Operations Center |
| False positive / false negative | Benign activity flagged as malicious / malicious activity missed |

**Key Points**

- OT monitoring is **passive-first**: sensors copy traffic and send nothing to controllers, so they do not add load or risk to fragile devices.
- Industrial traffic is usually **deterministic and repetitive** (cyclic polling between a fixed set of hosts), which makes anomaly and allow-list detection more effective than in enterprise IT.
- Detection must cover both **cyber events** (malware, unauthorized access) and **operational events** (a PLC mode change, a logic download, a communication failure), because these may be the same incident or an indicator of one.
- Monitoring depends on a reliable asset inventory, correct sensor placement, and tuned alert rules. A poorly placed or untuned sensor produces blind spots or alert fatigue.

### Why OT Monitoring Differs from IT Monitoring

| Aspect | Enterprise IT | Industrial Control Systems (OT) |
| --- | --- | --- |
| Traffic pattern | Highly variable, user-driven | Mostly cyclic, machine-to-machine, predictable |
| Protocols | HTTP, TLS, SMB, DNS | Modbus/TCP, EtherNet/IP and CIP, PROFINET, S7comm, OPC UA, DNP3, IEC 60870-5-104, IEC 61850, BACnet |
| Endpoint agents | Common (EDR) | Often impossible on PLCs and legacy HMIs, so network-based monitoring dominates |
| Active scanning | Routine | Can disrupt fragile network stacks, so avoided or tightly controlled |
| Inline blocking | Common | Rare in control levels; detection-only is the default |
| Alert consequence | Investigate and contain | Investigation must consider safety and production impact |
| Encryption | Pervasive | Many industrial protocols are cleartext (an advantage for visibility, a weakness for security); newer secured variants reduce payload visibility |
| Key events | Malware, data exfiltration | Unauthorized logic changes, mode changes, firmware updates, unusual write commands, loss of communication |
| Skills | IT security analysts | Needs combined process, controls, and security knowledge |

### Threat Context for PLC Networks

Monitoring requirements follow from what adversaries do in industrial environments. The MITRE ATT&CK for ICS knowledge base organizes these behaviors by tactic.

| ATT&CK for ICS tactic | Example behavior on PLC networks | Detection opportunity |
| --- | --- | --- |
| Initial Access | Compromise of an internet-exposed device, or entry through remote access or a vendor connection | Connections from unexpected external addresses; new remote-access sessions |
| Execution | Running unauthorized programs on an EWS; use of a native API or command-line interface | Host logs; new processes; unexpected engineering-protocol sessions |
| Persistence | Modified program or project file; new account | Logic hash changes; configuration change events |
| Discovery | Network sweeps, device enumeration | Scanning patterns, protocol identification requests from unusual hosts |
| Lateral Movement | Pivoting from the IT network or between zones | New conversations across conduits; unusual use of remote desktop or file shares |
| Collection | Reading tags, program uploads | Program upload commands from non-engineering hosts |
| Command and Control | Beaconing to external hosts | Periodic outbound connections; DNS anomalies |
| Inhibit Response Function | Disabling alarms, blocking reporting messages, causing denial of service | Alarm configuration changes; loss of expected reports |
| Impair Process Control | Unauthorized write commands, setpoint changes, mode changes | Write function codes from unexpected sources; changes in the CPU mode |
| Impact | Loss of view or control, damage to equipment | Communication loss; process values outside normal ranges |

Publicly documented ICS-targeted malware families (such as Industroyer/CrashOverride, TRITON/TRISIS, Industroyer2, Pipedream/INCONTROLLER, and FrostyGoop) illustrate recurring behaviors: abuse of native industrial protocols, manipulation of controller logic or configuration, and attacks on safety systems. Monitoring programs often use public reports on these to create detection content.

### Architecture of an OT Monitoring Deployment

A typical deployment contains passive sensors, a central management and analytics platform, integrations with enterprise security tooling, and defined response workflows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>OT Monitoring Architecture (svg_diagram)</title>
<rect width="780" height="470" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OT Monitoring Architecture (svg_diagram)</text>
<rect x="30" y="45" width="330" height="56" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="195" y="68" text-anchor="middle" font-weight="bold" fill="#111111">Levels 4-5: Enterprise</text>
<text x="195" y="86" text-anchor="middle" fill="#111111">IT SOC, SIEM, ticketing</text>
<rect x="30" y="125" width="330" height="56" rx="6" fill="#fff4e0" stroke="#aa7722" />
<text x="195" y="148" text-anchor="middle" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="195" y="166" text-anchor="middle" fill="#111111">Central monitoring console, log forwarder</text>
<rect x="30" y="205" width="330" height="56" rx="6" fill="#e6f4ea" stroke="#2f7d4a" />
<text x="195" y="228" text-anchor="middle" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="195" y="246" text-anchor="middle" fill="#111111">SCADA, historian, EWS</text>
<rect x="30" y="285" width="330" height="56" rx="6" fill="#fce8e6" stroke="#b3382c" />
<text x="195" y="308" text-anchor="middle" font-weight="bold" fill="#111111">Levels 1-2: Control</text>
<text x="195" y="326" text-anchor="middle" fill="#111111">PLCs, HMIs, drives, remote I/O</text>
<line x1="195" y1="101" x2="195" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="195" y1="181" x2="195" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="195" y1="261" x2="195" y2="285" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="440" y="205" width="150" height="56" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="515" y="228" text-anchor="middle" font-weight="bold" fill="#111111">Sensor A</text>
<text x="515" y="246" text-anchor="middle" fill="#111111">TAP / SPAN at Level 3</text>
<rect x="440" y="285" width="150" height="56" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="515" y="308" text-anchor="middle" font-weight="bold" fill="#111111">Sensor B</text>
<text x="515" y="326" text-anchor="middle" fill="#111111">TAP at control network</text>
<rect x="620" y="125" width="130" height="56" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="685" y="148" text-anchor="middle" font-weight="bold" fill="#111111">Analytics</text>
<text x="685" y="166" text-anchor="middle" fill="#111111">Baselines, alerts</text>
<line x1="440" y1="233" x2="360" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="440" y1="313" x2="360" y2="313" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="590" y1="233" x2="685" y2="181" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="590" y1="313" x2="685" y2="181" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="620" y1="153" x2="360" y2="153" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<text x="390" y="395" text-anchor="middle" fill="#333333">Sensors copy traffic out-of-band; management traffic uses a separate, protected path</text>
<text x="390" y="415" text-anchor="middle" fill="#333333">Alerts flow to the DMZ console and onward to the SIEM through a controlled conduit</text>
</svg>

#### Component Roles

| Component | Function |
| --- | --- |
| Passive sensor | Receives mirrored traffic, decodes industrial protocols, extracts metadata, applies detection logic, and forwards results |
| TAP or SPAN source | Supplies a copy of traffic. Hardware TAPs avoid packet loss and are preferred on critical links |
| Central console | Aggregates sensor data, maintains the asset inventory, correlates alerts, and manages rules |
| Log and flow collectors | Receive syslog, NetFlow, IPFIX, and device logs |
| SIEM | Correlates OT alerts with IT logs and supports long-term storage and investigation |
| Packet capture store | Retains full or selective packets for forensics |
| Response tooling | Ticketing, orchestration, firewall rule change workflows |

#### Data Flow

```mermaid
flowchart LR
    N["OT network traffic"] --> T["TAP or SPAN"]
    T --> S["Passive sensor"]
    S --> D["Protocol decoding (DPI)"]
    D --> A["Asset and communication model"]
    D --> R["Detection engines: signatures, anomaly, specification"]
    A --> R
    R --> E["Alert enrichment: asset, zone, criticality, ATT&CK for ICS"]
    E --> C["Central console"]
    C --> SI["SIEM and SOC"]
    SI --> IR["Triage, investigation, response"]
    IR -->|"Tune rules, update baseline"| R
```

### Data Sources for Monitoring

No single source provides complete coverage. A mature program combines several.

| Source | Value | Limitations |
| --- | --- | --- |
| Full packet capture and DPI | Richest data; protocol commands, function codes, and payload values | Storage heavy; encrypted traffic limits payload visibility |
| Flow records (NetFlow, IPFIX, sFlow) | Lightweight conversation records for long retention | No application-layer detail |
| Protocol logs (for example, Zeek logs) | Structured, searchable protocol metadata | Depends on available parsers |
| Switch and firewall logs | Policy violations, link events, port security events | Limited context |
| Syslog and event logs from HMIs, servers, EWS | Authentication, process execution, and service events | Not available from most PLCs |
| PLC and controller diagnostics | Mode changes, program downloads, module faults, access attempts | Availability and detail vary by vendor and model |
| Authentication and remote-access logs | Who connected, when, from where | Requires integration with jump hosts and VPN gateways |
| Process data (historian) | Values outside expected ranges can signal manipulation | Needs process engineering context |
| Physical and environmental sensors | Cabinet door or tamper events | Rarely integrated |

### Sensor Placement and Traffic Acquisition

#### Placement Principles

1. **Monitor every conduit.** Mirror the links between zones, especially IT-to-OT crossings, remote-access paths, and connections to vendors or third parties.
2. **Monitor critical zones internally.** Zone-boundary monitoring does not see east-west traffic inside a zone, such as an EWS speaking to a PLC on the same VLAN.
3. **Prioritize by consequence.** Safety zones and high-impact process areas receive the earliest coverage.
4. **Cover remote sites.** Distributed sites need local sensors or a defined way to ship metadata to a central point.
5. **Plan capacity.** Mirrored traffic must not exceed the sensor's inspection throughput, and mirroring must not degrade the switch.

#### SPAN versus TAP

| Property | SPAN (port mirror) | Network TAP |
| --- | --- | --- |
| Cost | No extra hardware | Dedicated hardware |
| Packet fidelity | Can drop packets under load and may omit errors | Copies all frames |
| Impact on switch | Uses switch CPU and resources | Independent of the switch |
| Failure behavior | Depends on switch configuration | Passive TAPs keep the link up if power is lost |
| Best use | Non-critical segments, rapid deployment | Critical links where loss is unacceptable |

**Example**

Cisco-style SPAN configuration (syntax varies by platform and software release):

```text
monitor session 1 source interface GigabitEthernet1/0/1 both
monitor session 1 destination interface GigabitEthernet1/0/24
```

Verify that industrial traffic is visible on the sensor interface:

```bash
sudo tcpdump -i eth1 -nn -c 100 'tcp port 102 or tcp port 502 or tcp port 44818 or udp port 2222'
```

**Output**

```text
10:15:02.114 IP 10.20.30.10.51022 > 10.20.40.11.102: Flags [P.], length 71
10:15:02.116 IP 10.20.40.11.102 > 10.20.30.10.51022: Flags [P.], length 85
10:15:02.350 IP 10.20.40.21.50210 > 10.20.40.11.44818: Flags [P.], length 54
```

#### Ring and Redundant Topologies

Industrial networks frequently use ring protocols such as Media Redundancy Protocol (MRP), Device Level Ring (DLR), or Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR). In these:

- Mirror from points that see both ring directions, or use TAPs on ring links, so traffic is not missed after a topology change.
- For PRP, place sensors to see both LANs, and decide how duplicate frames are handled by the sensor [Inference: duplicate handling varies by product].
- Confirm that mirroring does not alter redundancy behavior before production use.

### Detection Methods

#### Signature-Based Detection

Signature detection matches known malicious patterns: exploit payloads, known malware network behavior, and rules for specific vulnerabilities. It performs well against known threats and generates few false positives, but it does not detect novel attacks. Open-source engines such as Suricata and Snort, together with commercial rule sets, provide ICS-related signatures.

**Example**

Suricata rules for suspicious industrial activity (keyword availability depends on the Suricata version and enabled application-layer parsers; variables such as `$ENG_WS` and `$PLC_NET` must be defined in `suricata.yaml`):

```text
alert modbus !$ENG_WS any -> $PLC_NET 502 (msg:"OT Modbus write from non-engineering host"; modbus: access write; flow:to_server,established; sid:9000001; rev:1;)

alert tcp !$ENG_WS any -> $PLC_NET 102 (msg:"OT S7comm connection to PLC from non-engineering host"; flow:to_server,established; flowbits:set,s7_nonEWS; sid:9000002; rev:1;)

alert enip any any -> $PLC_NET any (msg:"OT EtherNet/IP request to PLC network"; flow:to_server,established; sid:9000003; rev:1;)
```

The second and third rules are intentionally broad examples that must be refined with source, destination, and command criteria after baselining; a broad rule can produce many alerts.

#### Anomaly-Based Detection

Anomaly detection compares observed behavior to a baseline. In OT, baselines are especially useful because behavior is stable. Typical anomaly classes:

| Anomaly class | Example |
| --- | --- |
| New asset | A device with an unknown MAC address appears on a control VLAN |
| New communication pair | A host never seen before communicates with a PLC |
| New protocol or port | S7comm traffic appears on a segment that only used Modbus |
| Changed function code | A read-only HMI now issues write commands |
| Frequency or volume change | Polling interval shifts from 500 ms to 50 ms, or traffic volume spikes |
| Timing anomaly | Cyclic message arrives late or stops |
| Value anomaly | A setpoint or measured value outside the historical range |
| Time-of-day anomaly | Engineering sessions during an unusual hour |

Methods range from learned allow-lists to statistical models and machine learning. A statistical example for a cyclic traffic metric $x_t$ (for example, packets per minute between an HMI and a PLC) is a z-score:

$$z_t = \frac{x_t - \mu}{\sigma}$$

where $\mu$ and $\sigma$ are the mean and standard deviation from a baseline window. An alert is raised when $|z_t| > k$, with $k$ commonly chosen between 3 and 4 [Inference: threshold choice is environment-specific and requires tuning].

For slow drifts, an exponentially weighted moving average (EWMA) can be used:

$$S_t = \lambda x_t + (1 - \lambda) S_{t-1}, \quad 0 < \lambda \le 1$$

Anomaly detection must be trained during known-good operating periods. If malicious activity is present during training, it becomes part of the baseline.

#### Specification-Based and Allow-List Detection

Specification-based detection defines what is permitted and alerts on everything else. It fits OT well because permitted communications are knowable.

| Rule type | Example |
| --- | --- |
| Protocol conformance | Malformed Modbus frame, invalid CIP service, or unexpected PROFINET DCP set request |
| Communication allow-list | Only EWS-01 may use program upload and download on controllers |
| Function-code allow-list | HMIs may read tags but not write to safety-related addresses |
| Mode-change control | Alert on any CPU run or stop transition outside a maintenance window |
| Segmentation policy check | Alert on any flow that crosses a conduit and is not in the approved communication matrix |

#### Behavioral and Threat-Hunting Analytics

Correlated detections raise confidence. For example, a sequence of (1) a new remote-access session, (2) a scan of the control VLAN, (3) a program upload from an unfamiliar host, and (4) a CPU stop command is a strong indicator of a hostile operation even if each event individually looks minor.

```mermaid
flowchart TD
    A["Remote access session from new source"] --> B["Discovery: identify requests across PLC VLAN"]
    B --> C["Program upload from non-engineering host"]
    C --> D["Logic download or firmware change"]
    D --> E["CPU mode change to STOP"]
    A -.->|"Single event: low severity"| X["Correlation engine"]
    B -.-> X
    C -.-> X
    D -.-> X
    E -.-> X
    X --> H["Single high-severity incident with kill-chain context"]
```

#### Comparison of Detection Methods

| Method | Detects | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Signature | Known exploits and malware | Precise, low false positives | Misses novel and tailored attacks |
| Anomaly | Deviations from normal | Finds unknown behaviors | Needs a clean baseline; false positives on legitimate change |
| Specification / allow-list | Any non-permitted action | Strong in deterministic OT | Requires accurate policy and maintenance |
| Behavioral correlation | Multi-step attack chains | Reduces noise, adds context | Needs rich data and tuning |
| Threat intelligence matching | Known IOCs | Fast and simple | IOCs age quickly |

### Protocol Visibility and Detection Use Cases

| Protocol | Common port(s) | Useful fields | Detection use cases |
| --- | --- | --- | --- |
| Modbus/TCP | TCP 502 | Unit ID, function code, register address, value | Write function codes (5, 6, 15, 16) from unexpected hosts; diagnostics function (8) used for restart or listen-only mode; broadcast unit ID writes |
| EtherNet/IP and CIP | TCP/UDP 44818, UDP 2222 | CIP service, class, instance, identity | Program or firmware services from unexpected hosts; reset service; tag writes |
| Siemens S7comm / S7comm-plus | TCP 102 | Function (read, write, upload, download, CPU start/stop) | CPU stop, program download, block upload from non-engineering hosts |
| PROFINET | Layer 2 (DCP), UDP 34964, RT frames | Station name, IP, role | DCP "Set" requests that rename or re-address devices |
| OPC UA | TCP 4840 (typical) | Endpoints, security mode, certificates | Connections using security mode "None"; unexpected clients; certificate changes |
| DNP3 | TCP/UDP 20000 | Function code, object groups | Cold or warm restart, disable unsolicited responses, file transfer, unauthorized control |
| IEC 60870-5-104 | TCP 2404 | Type ID, cause of transmission | Unexpected commands; interrogation from unauthorized hosts |
| IEC 61850 | MMS TCP 102; GOOSE and Sampled Values on Layer 2 | Publishers, subscribers, datasets | New GOOSE publisher; sequence number anomalies; spoofed messages |
| BACnet | UDP 47808 | Object and device instances | Unauthorized WriteProperty, device reinitialization |
| SNMP | UDP 161/162 | Community string or SNMPv3 user, OID | Writes (set requests); use of default community strings |

**Example**

A Modbus function-code monitor written with Scapy. It reads a capture file and reports write operations by source. It is a teaching example for offline analysis, not a replacement for a production sensor.

```python
#!/usr/bin/env python3
"""Report Modbus/TCP write function codes in a capture, grouped by source."""
import sys
from collections import Counter

from scapy.all import IP, TCP, Raw, rdpcap

WRITE_CODES = {5: "Write Single Coil", 6: "Write Single Register",
               15: "Write Multiple Coils", 16: "Write Multiple Registers"}
ALLOWED_WRITERS = {"10.20.30.10"}  # engineering workstation


def main(path):
    writes = Counter()
    for pkt in rdpcap(path):
        if IP in pkt and TCP in pkt and Raw in pkt and pkt[TCP].dport == 502:
            data = bytes(pkt[Raw].load)
            # MBAP header is 7 bytes; function code follows
            if len(data) >= 8:
                func = data[7]
                if func in WRITE_CODES:
                    writes[(pkt[IP].src, pkt[IP].dst, WRITE_CODES[func])] += 1

    for (src, dst, name), n in sorted(writes.items(), key=lambda x: -x[1]):
        flag = "OK" if src in ALLOWED_WRITERS else "ALERT"
        print(f"[{flag}] {src} -> {dst}: {name} x{n}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: modbus_writes.py capture.pcapng")
    main(sys.argv[1])
```

**Output**

```text
[OK] 10.20.30.10 -> 10.20.40.11: Write Multiple Registers x4
[ALERT] 10.20.30.99 -> 10.20.40.11: Write Single Coil x1
```

The script assumes one Modbus message per TCP segment and does not reassemble streams, so treat it as a simplified illustration.

### Building and Maintaining Baselines

A baseline captures normal assets, communications, and process behavior.

1. **Learn during a known-good period.** Use a representative window covering normal production cycles, shift changes, batch changes, and planned maintenance. Include rare events such as end-of-month jobs if they exist.
2. **Review the learned model with operations and controls engineers.** A human must approve what the system considers normal.
3. **Convert to enforceable policy.** Promote stable relationships into allow-list rules.
4. **Version and protect the baseline.** Treat it as controlled configuration.
5. **Update through management of change.** Approved changes (new device, new recipe, replaced PLC) update the baseline at the same time.
6. **Re-baseline periodically** after significant changes.

**Example**

A baseline communication allow-list expressed in YAML (the format is an example, not a standard):

```yaml
baseline_version: "2026-11-18"
zone: Line2-Control
allowed_flows:
  - {src: EWS-01,        dst: PLC-LINE2-01, proto: s7comm, port: 102,
     functions: [read, write, upload, download, cpu_control], window: maintenance}
  - {src: HMI-LINE2-01,  dst: PLC-LINE2-01, proto: s7comm, port: 102,
     functions: [read, write], period_ms: 500}
  - {src: HIST-01,       dst: PLC-LINE2-01, proto: opcua,  port: 4840,
     functions: [read, subscribe], period_ms: 1000}
alert_on:
  - new_asset
  - new_flow_not_in_allowed_flows
  - function_not_listed
  - cpu_mode_change_outside_window
```

### Alert Prioritization and Triage

OT alerts require context about **what the asset does** and **what could happen**.

| Enrichment field | Why it matters |
| --- | --- |
| Asset type and role | A write to a safety controller is more serious than a write to a lighting controller |
| Zone and criticality | Determines the consequence of compromise |
| Safety relationship | Triggers immediate involvement of operations and safety |
| Process state | Whether the line is running, in maintenance, or shut down |
| Change records | Whether a maintenance ticket explains the activity |
| Threat intelligence | Whether the source or behavior matches known campaigns |
| ATT&CK for ICS mapping | Provides standard vocabulary and links to related techniques |

#### Example Severity Model

A prioritization score combining signals can be computed as follows. The weights are illustrative and must be tuned [Inference: weights are not standardized]:

$$S = 0.35\,C + 0.25\,T + 0.20\,E + 0.20\,U$$

where $C$ is asset criticality (0 to 1), $T$ is technique severity (for example, logic modification or safety manipulation near 1.0, discovery near 0.3), $E$ is evidence confidence (0 to 1), and $U$ is the lack of a matching approved change (1 if no ticket, 0 if matched).

| Alert | $C$ | $T$ | $E$ | $U$ | $S$ | Priority |
| --- | --- | --- | --- | --- | --- | --- |
| Program download to safety PLC, no change ticket | 1.0 | 1.0 | 0.9 | 1.0 | 0.98 | Critical |
| New HMI read on production PLC, matches ticket | 0.7 | 0.3 | 0.8 | 0.0 | 0.48 | Medium |
| Broadcast scan from unknown host on control VLAN | 0.6 | 0.4 | 0.9 | 1.0 | 0.69 | High |

Calculation for the first row: $0.35(1.0) + 0.25(1.0) + 0.20(0.9) + 0.20(1.0) = 0.35 + 0.25 + 0.18 + 0.20 = 0.98$.

#### Triage Workflow

```mermaid
flowchart TD
    A["Alert received"] --> B["Enrich with asset, zone, criticality"]
    B --> C{"Matches approved change or maintenance?"}
    C -->|Yes| D["Close as authorized and update baseline if needed"]
    C -->|No| E{"Safety or process impact possible?"}
    E -->|Yes| F["Notify operations and safety immediately"]
    E -->|No| G["Investigate with packet capture and logs"]
    F --> G
    G --> H{"Confirmed malicious or unauthorized?"}
    H -->|No| I["Tune rule or baseline; document false positive"]
    H -->|Yes| J["Contain per incident response plan"]
    J --> K["Eradicate, recover, and review lessons learned"]
```

**Key Points**

- Containment actions in OT (isolating a segment, blocking a port) can themselves stop the process, so they must be coordinated with operations.
- Maintain pre-approved response playbooks for common scenarios so decisions during an incident are fast and safe.

### Open-Source Tooling Example: Zeek and Suricata

Open-source tools can provide strong visibility with engineering effort. Zeek produces structured logs from decoded protocols, and Suricata provides signature and protocol-aware detection. CISA's Malcolm distribution packages these (with Arkime for packet search) and includes ICS protocol parsers [Unverified: verify current feature set and parser list in the project documentation].

```mermaid
flowchart LR
    TAP["TAP or SPAN"] --> NIC["Capture NIC"]
    NIC --> Z["Zeek: protocol logs"]
    NIC --> SU["Suricata: signatures and app-layer rules"]
    NIC --> PC["Packet capture store"]
    Z --> L["Log pipeline"]
    SU --> L
    L --> ES["Search and dashboards"]
    PC --> ES
    ES --> SOC["SOC analysts"]
```

**Example**

Run Zeek and Suricata offline against a capture file for testing:

```bash
zeek -C -r line2_capture.pcapng
suricata -r line2_capture.pcapng -l ./suricata_out -S ./ot.rules
```

Summarize which hosts talk to a PLC on industrial ports from Zeek's connection log:

```bash
cat conn.log | zeek-cut id.orig_h id.resp_h id.resp_p proto | \
  awk '$3==102 || $3==502 || $3==44818' | sort | uniq -c | sort -nr | head
```

**Output**

```text
   1198 10.20.30.21  10.20.40.11  102    tcp
    604 10.20.40.21  10.20.40.11  44818  tcp
     12 10.20.30.10  10.20.40.11  102    tcp
```

Test the rule file against a capture, then inspect alerts:

```bash
jq -c 'select(.event_type=="alert") | {ts:.timestamp, sig:.alert.signature, src:.src_ip, dst:.dest_ip}' \
  ./suricata_out/eve.json
```

**Output**

```text
{"ts":"2026-11-18T10:15:44.201+0000","sig":"OT Modbus write from non-engineering host","src":"10.20.30.99","dst":"10.20.40.11"}
```

(Values are illustrative.)

#### Minimal Suricata Configuration Fragment

```yaml
vars:
  address-groups:
    ENG_WS: "[10.20.30.10]"
    PLC_NET: "[10.20.40.0/24]"

app-layer:
  protocols:
    modbus:
      enabled: yes
      detection-ports:
        dp: 502
    enip:
      enabled: yes
    dnp3:
      enabled: yes

rule-files:
  - ot.rules

outputs:
  - eve-log:
      enabled: yes
      filetype: regular
      filename: eve.json
      types:
        - alert
        - modbus
        - enip
        - dnp3
```

Available parsers and keys differ between Suricata releases, so check the documentation for the installed version.

### Commercial and Platform Landscape

Product names are examples only; capabilities and licensing change, so verify current vendor documentation.

| Category | Examples | Notes |
| --- | --- | --- |
| Passive OT monitoring and NDR platforms | Claroty, Nozomi Networks, Dragos, Armis, Forescout, Microsoft Defender for IoT, Tenable OT Security | Industrial DPI, asset discovery, vulnerability correlation, threat detection |
| Network-vendor integrated sensors | Industrial firewalls and switches with built-in inspection | Convenient; capability varies |
| Open-source NSM | Zeek, Suricata, Snort, Arkime, Malcolm, Security Onion | Flexible, low license cost, require engineering and tuning |
| SIEM and log analytics | Splunk, Microsoft Sentinel, Elastic, others | Correlate OT and IT data |
| Packet analysis | Wireshark, tshark | Manual investigation |
| Industrial firewalls with DPI | Vendor industrial firewalls | Can enforce protocol-level policy at conduits |

### Integration with the Wider Security Program

| Integration | Purpose |
| --- | --- |
| Asset inventory | Monitoring both feeds and consumes the inventory, enabling "new asset" detection |
| Vulnerability management | Observed firmware and software versions are matched to advisories; detection rules can serve as virtual-patching signals |
| Segmentation | Monitoring verifies that conduit policies are enforced and reveals unapproved flows |
| SIEM and SOC | Correlates OT alerts with identity, endpoint, and IT events |
| Incident response | Provides evidence (packet captures, logs) and scope |
| Change management | Suppresses alerts for approved changes and flags unapproved ones |
| Backup and recovery | Logic hash comparison detects divergence from trusted backups |

#### Forwarding Alerts to a SIEM

Example `rsyslog` rule that forwards sensor alerts to a collector over TLS (certificate configuration is required and omitted here):

```text
module(load="imfile")
input(type="imfile" File="/var/log/suricata/eve.json" Tag="ot-ids" Severity="info")
action(type="omfwd" Target="siem.dmz.example" Port="6514" Protocol="tcp"
       StreamDriver="gtls" StreamDriverMode="1" StreamDriverAuthMode="x509/name")
```

#### Timing and Log Integrity

Reliable detection and forensics require **synchronized time** across sensors, servers, firewalls, and controllers (for example, NTP or PTP). Without consistent timestamps, event ordering during an investigation becomes unreliable. Logs should also be protected against tampering, for instance through write-once storage or forwarding to a separate system.

### Monitoring Safety Systems and Controller Integrity

Safety instrumented systems (SIS) require extra care. Attacks on safety controllers can have severe consequences, as publicly documented in the TRITON incident.

- Place safety controllers in dedicated zones and monitor their conduits closely.
- Alert on any engineering session, mode change (for example, from RUN to PROGRAM), or download involving a safety controller.
- Observe the physical key switch position where the controller exposes it.
- Coordinate monitoring changes with functional safety management of change.

**Logic integrity monitoring** complements network detection by checking the controller program itself against a trusted baseline:

```bash
# Nightly comparison of exported project against baseline hash
sha256sum /exports/line2_plc01.project | diff - /baseline/line2_plc01.project.sha256 \
  && echo "Logic matches baseline" || echo "ALERT: logic differs from baseline"
```

**Output**

```text
ALERT: logic differs from baseline
```

A hash difference can mean an authorized change that was not recorded, or unauthorized modification. In either case, it requires investigation.

### Monitoring Remote Access and Third-Party Connections

Remote access is a leading initial access path. Monitor and constrain it:

| Control or detection | Description |
| --- | --- |
| Route all remote access through a jump host in the DMZ | Creates a single, observable chokepoint |
| Multifactor authentication | Reduces credential-theft risk |
| Session recording | Provides evidence and supports review of vendor activity |
| Time-limited, approved access windows | Alert on sessions outside approved windows |
| Source allow-listing | Alert on connections from unapproved networks |
| Direct-to-PLC connection detection | Alert when a remote session reaches controllers without passing through the jump host |

### Wireless, Serial, and Non-Ethernet Considerations

- **Wireless networks** (Wi-Fi, WirelessHART, ISA100.11a, proprietary radios) require RF monitoring and rogue access point detection in addition to wired sensors.
- **Serial links** (Modbus RTU, legacy proprietary links) are invisible to Ethernet sensors. Place monitoring on serial-to-Ethernet gateways, use serial taps where feasible, or rely on gateway logs.
- **Fieldbus and real-time Ethernet** (PROFINET IRT, EtherCAT, and similar) may use mechanisms that are difficult to mirror without impacting timing. Monitor at the controller or aggregation boundary and check vendor guidance.

### Tuning, False Positives, and Alert Fatigue

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Alert flood after deployment | Baseline not yet reviewed; broad rules | Run in learning mode; start with high-fidelity rules; promote rules gradually |
| Alerts on legitimate maintenance | Changes not communicated | Integrate with change tickets; use maintenance windows |
| Missed detections | Sensor blind spots, encrypted traffic, rules not enabled | Verify coverage; monitor sensor health; test with simulated events |
| Duplicate alerts | Multiple sensors see the same flow | Deduplicate at the console; define sensor roles |
| Stale baseline | Plant changes not recorded | Tie baseline updates to management of change |
| Sensor overload or packet loss | Mirrored traffic exceeds capacity | Size appropriately; filter irrelevant traffic; use TAPs and load-balancing |

Track the quality of detection using the standard measures:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

where $TP$, $FP$, and $FN$ are true positives, false positives, and false negatives. Because the real number of missed attacks is unknown, recall is typically estimated using exercises or simulated adversary activity.

### Validating the Monitoring Program

| Technique | Description | Caution |
| --- | --- | --- |
| Replay of recorded attack captures | Play malicious captures into a lab sensor to confirm rules fire | Do in a lab or isolated test segment |
| Test bench with representative PLCs | Perform benign "attack-like" actions (a program download, a mode change) and confirm detection | Use test hardware, not production |
| Tabletop exercises | Walk through detection and response decisions with operations | Include safety and management |
| Purple-team exercises | Coordinated simulated adversary activity with defenders watching | Requires careful scoping and approval in OT |
| Sensor health checks | Confirm sensors see traffic, are time-synchronized, and have free capacity | Monitor continuously |

**Example**

Replay a capture into a lab sensor interface (lab only):

```bash
sudo tcpreplay --intf1=eth1 --mbps=1 test_attack_capture.pcap
```

### Privacy, Security, and Governance of the Monitoring System

- **Protect the monitoring platform.** Sensors and consoles hold network maps, firmware versions, and traffic content, which makes them attractive targets. Harden, patch, and restrict access to them.
- **Use out-of-band management.** Keep sensor management traffic separate from monitored data paths, and place the management plane in a protected zone.
- **Place sensors as zone assets.** Under IEC 62443, include monitoring components in the zone and conduit model with their own requirements (FR 6 Timely response to events).
- **Define data retention.** Balance forensic needs against storage and policy requirements. A common pattern is long retention of metadata and short retention of full packets [Inference: periods are organization-specific].
- **Respect regulations.** Packet content may include personal or contractual data, so check legal requirements.
- **Define roles.** Establish who owns sensors, who triages alerts, who approves rule changes, and who can authorize response actions.

### Standards and Guidance Relevant to Monitoring

| Source | Relevance |
| --- | --- |
| IEC 62443-3-3 | FR 6 (Timely response to events): SR 6.1 Audit log accessibility, SR 6.2 Continuous monitoring; also SR 2.8 Auditable events and SR 2.11 Timestamps |
| IEC 62443-2-1 | Asset owner security program, including monitoring and incident handling |
| NIST SP 800-82 (Rev. 3) | OT security guidance, including monitoring and logging recommendations |
| NIST Cybersecurity Framework 2.0 | Detect function (continuous monitoring, adverse event analysis) |
| NIST SP 800-92 | Guide to computer security log management |
| NERC CIP-007 and CIP-015 | Security event monitoring; CIP-015 addresses internal network security monitoring for the bulk electric system, with phased applicability [Unverified: confirm the current effective dates and scope] |
| MITRE ATT&CK for ICS | Behavior taxonomy for detection engineering and coverage mapping |
| MITRE D3FEND | Knowledge base of defensive techniques, useful to map detection controls |

### Metrics and Reporting

| Metric | Description |
| --- | --- |
| Network visibility coverage | Share of zones and conduits monitored by at least one sensor |
| Protocol decoding coverage | Share of observed traffic decoded by industrial parsers |
| Asset identification rate | Share of observed devices with vendor, model, and firmware identified |
| Mean time to detect (MTTD) | Average time from event start to detection |
| Mean time to respond (MTTR) | Average time from detection to containment |
| Alert precision | $TP / (TP + FP)$ by rule or category |
| Sensor health | Packet drop rate, uptime, and time-sync status |
| ATT&CK for ICS technique coverage | Share of relevant techniques with at least one tested detection |
| Open critical alerts and age | Backlog quality measure |

$$\text{MTTD} = \frac{1}{n}\sum_{i=1}^{n}\left(t_{detected,i} - t_{start,i}\right)$$

Because the true start time of an intrusion is often discovered after the fact, report how it was determined and treat early estimates with caution.

### Implementation Roadmap

**Phase 1: Plan**

1. Define objectives and scope (sites, zones, conduits, protocols).
2. Review the asset inventory, network diagrams, and zone and conduit model.
3. Identify stakeholders (operations, controls, IT, safety, vendors, SOC).
4. Choose architecture and tools, and decide on the data retention policy.

**Phase 2: Pilot**

1. Deploy sensors in one representative zone with a TAP or SPAN.
2. Verify protocol decoding and traffic completeness.
3. Run in learning mode and review the discovered assets and flows with plant staff.

**Phase 3: Expand**

1. Add sensors at conduits, remote-access paths, and critical zones.
2. Integrate with SIEM, ticketing, and change management.
3. Enable detection rule sets progressively, starting with high-fidelity alerts.

**Phase 4: Operate**

1. Establish triage, escalation, and response playbooks, including operations and safety contacts.
2. Review and tune rules on a regular schedule.
3. Update baselines through management of change.

**Phase 5: Improve**

1. Run validation exercises and measure detection performance.
2. Add new detection content from threat intelligence and incident lessons.
3. Reassess coverage after plant changes, new zones, and new protocols.

### Common Pitfalls and Best Practices

**Pitfalls**

- Monitoring only the perimeter and missing east-west traffic inside control zones
- Relying on a SPAN port for critical links and assuming it is lossless
- Learning a baseline while compromised or during an unrepresentative period
- Enabling all rules at once and overwhelming analysts
- Deploying inline blocking in control networks without extensive testing
- Treating OT alerts like IT alerts without operations and safety input
- Ignoring non-Ethernet, wireless, and remote-site traffic
- Leaving sensors unpatched, unmonitored, or on an unprotected management network
- Not synchronizing time across devices
- Failing to link detections to change management, which creates noise from authorized work

**Best Practices**

- Start passive, with a clear scope and a reviewed asset inventory
- Combine signature, anomaly, and allow-list detection to cover different threat types
- Monitor every conduit and the highest-consequence zones internally
- Use TAPs on critical links and verify sensor capacity and health
- Enrich alerts with asset criticality, zone, and process context
- Integrate with the SIEM, incident response, and change management
- Pre-define response playbooks that account for process safety
- Validate detections in a lab and through exercises
- Harden and segment the monitoring infrastructure itself
- Review and tune on a schedule, and report coverage gaps openly

**Conclusion**

OT network monitoring and intrusion detection give asset owners visibility into industrial communications and an early warning of malicious or unauthorized activity, without risking the stability of PLCs and other sensitive devices. An effective program places passive sensors at conduits and critical zones, decodes industrial protocols, builds reviewed baselines, and combines signature, anomaly, and allow-list detection. Alerts become actionable when they are enriched with asset and process context and tied to change management and response playbooks that account for safety. Because device behavior, protocol parsers, and product capabilities vary, validate every deployment in a lab, follow vendor guidance, and tune continuously.

**Related Topics**

- Asset Inventory and Network Discovery
- Network Segmentation with Zones and Conduits
- Industrial Protocol Security (Modbus, EtherNet/IP, PROFINET, S7comm, OPC UA)
- Detection Engineering with MITRE ATT&CK for ICS
- Security Information and Event Management for OT
- Industrial Incident Response and Recovery Planning
- PLC Logic Integrity and Change Detection
- Secure Remote Access for Industrial Systems
- Threat Intelligence for Industrial Environments
- Purple Teaming and Security Testing in OT
- Time Synchronization and Log Management in ICS
- IEC 62443 Framework