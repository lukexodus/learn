## Packet Analysis of Industrial Protocols


### Overview

Packet analysis of industrial protocols is the practice of capturing, decoding, and interpreting network traffic between industrial devices (PLCs, RTUs, HMIs, SCADA servers, engineering workstations, historians, and gateways) to understand normal behavior, troubleshoot faults, build asset inventories, validate segmentation, and detect anomalous or unauthorized activity. Unlike enterprise traffic, industrial traffic is often highly periodic, uses compact binary protocols with little or no built-in authentication or encryption, and carries commands that directly influence physical processes.

**Key Points**

- Passive capture is the default and safest method in OT. Capturing mirrored traffic does not alter device behavior, while active probing can disrupt fragile controllers.
- Analysis is defensive when performed on your own lab, on captures you are authorized to hold, or on public datasets. Never capture or probe networks you do not own or have written authorization to assess.
- Industrial traffic is predictable. Deviations from a known baseline (new talkers, new function codes, changed polling intervals) are among the most valuable detection signals.
- Protocol dissectors, port assignments, and vendor behaviors vary by version. [Unverified] Confirm dissector support and field names against the current Wireshark or Zeek documentation for your installed version.

### Capture Methods and Placement

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| SPAN / port mirror | Switch copies traffic from ports or VLANs to a monitor port | Easy, no extra hardware | Can drop packets under load, may alter timing, consumes switch resources |
| Network TAP | Hardware device duplicating traffic on a link | Lossless, passive, independent of switch config | Cost, requires inline installation during an outage window |
| Aggregation TAP or packet broker | Combines multiple links to monitoring tools | Scales to many segments | Cost, added complexity |
| Host-based capture | tcpdump or Wireshark on an endpoint | No network change | Sees only that host's traffic, adds load to legacy systems, often not permitted on control hosts |
| Serial capture | Protocol analyzers or serial taps for RS-232/485 links | Covers legacy fieldbus | Specialized hardware needed |
| Public PCAP datasets | Recorded ICS traffic from labs and research | Safe, repeatable | May not reflect your environment |

#### Placement Strategy

| Location | What It Reveals |
| --- | --- |
| Between SCADA/HMI and PLCs (Level 2 to Level 1) | Polling, commands, setpoint writes |
| Between operations zone and DMZ | Historian replication, remote access, patch traffic |
| Between enterprise and DMZ | IT-to-OT conduits, unexpected routes |
| Inside a control cell | Peer-to-peer controller communication, safety network traffic |
| Engineering workstation uplink | Logic downloads and uploads, firmware operations |

**Key Points**

- Capture at conduit boundaries first, since they carry the traffic most relevant to segmentation and threat detection.
- Verify capture completeness: check for dropped packets, timestamp accuracy, and oversubscribed mirror ports.
- Store captures securely. Industrial captures contain sensitive architecture and process information and may include credentials in cleartext protocols.

### Tooling

| Tool | Role | Notes |
| --- | --- | --- |
| Wireshark | GUI dissection, filtering, statistics | Dissectors exist for many industrial protocols |
| tshark | Command-line Wireshark for scripting | Field extraction, batch analysis |
| tcpdump / dumpcap | Lightweight capture | Suitable for long-running captures |
| Zeek | Protocol logging framework | ICS protocol analyzers available through packages. [Unverified] Confirm current package status |
| Suricata | Signature and protocol-aware IDS | Supports several industrial protocol parsers |
| Malcolm, Security Onion | Integrated capture, indexing, and analysis stacks | Combine Zeek, Suricata, and search dashboards |
| GRASSMARLIN-style and commercial passive discovery tools | Asset and topology mapping | Availability and maintenance vary |
| Scapy, pyshark | Python packet parsing | Custom analysis and lab traffic generation on owned lab systems |
| tcpreplay | Replays PCAPs in a lab | For testing detection tools on your own isolated lab |

### Fundamentals of Industrial Traffic

| Characteristic | Typical Pattern | Analytical Implication |
| --- | --- | --- |
| Periodicity | Fixed-interval polling or cyclic I/O | Interval changes and gaps indicate faults or manipulation |
| Small packets | Tens to hundreds of bytes | Byte-level decoding is practical |
| Fixed communication pairs | A limited set of masters and slaves | New pairs are high-signal events |
| Cleartext | Many protocols lack encryption or authentication | Contents are readable and can be forged by anyone with network access |
| Function or service codes | Small vocabulary of read, write, control, diagnostic operations | Write and control codes deserve focused monitoring |
| Mixed transport | TCP, UDP, multicast, raw Ethernet | Some traffic never reaches IP-layer tools |

A quick way to characterize periodic polling is the mean and variability of the inter-arrival time $\Delta t_k = t_k - t_{k-1}$:

$$\bar{\Delta t} = \frac{1}{N}\sum_{k=1}^{N}\Delta t_k \qquad \sigma_{\Delta t} = \sqrt{\frac{1}{N-1}\sum_{k=1}^{N}\left(\Delta t_k - \bar{\Delta t}\right)^2}$$

A low coefficient of variation $CV = \sigma_{\Delta t}/\bar{\Delta t}$ indicates highly regular polling, and a sudden rise in $CV$ can signal network problems, overloaded devices, or a new or competing master.

### Analysis Workflow

```mermaid
flowchart TD
    A[Define question: inventory, baseline, fault, or detection] --> B[Choose capture point and duration]
    B --> C[Capture passively, verify no drops]
    C --> D[Identify conversations and protocols]
    D --> E[Decode application layer]
    E --> F[Establish baseline: talkers, codes, timing, volumes]
    F --> G[Compare against expected architecture and policy]
    G --> H{Deviation found?}
    H -- Yes --> I[Investigate: legitimate change, fault, or suspicious]
    H -- No --> J[Document baseline and monitoring rules]
    I --> K[Report and feed into detection or change control]
    J --> K
```

#### Step Details

1. **Define the question**: inventory, troubleshooting, segmentation validation, baseline creation, or detection tuning.
2. **Capture**: long enough to include full process cycles (shift changes, batch cycles, backup windows, maintenance activities).
3. **Triage with statistics**: use conversation and protocol hierarchy views to see who talks to whom and over which protocols.
4. **Decode**: examine application-layer fields for operations, addresses, and values.
5. **Baseline**: record normal masters, slaves, function codes, register ranges, and timing.
6. **Compare**: check against network diagrams and policies. Unexpected flows are findings.
7. **Report**: document with filters, timestamps, and evidence references.

### Protocol Reference

The sections below describe structure and analysis focus for widely used protocols. Field names, ports, and behavior can vary by vendor and version.

#### Modbus/TCP

| Item | Detail |
| --- | --- |
| Transport | TCP, commonly port 502 |
| Structure | MBAP header (transaction ID, protocol ID, length, unit ID) followed by function code and data |
| Common function codes | 1 read coils, 2 read discrete inputs, 3 read holding registers, 4 read input registers, 5 write single coil, 6 write single register, 15 write multiple coils, 16 write multiple registers |
| Security | No native authentication or encryption in the base protocol |
| Analysis focus | Master-to-slave pairs, write function codes, register address ranges, exception responses, unit IDs behind gateways |

Wireshark display filter examples:

```plaintext
mbtcp
mbtcp && modbus.func_code >= 5
modbus.func_code == 16
tcp.port == 502 && !(ip.src == 10.10.40.10)
```

**Example**

A capture shows a SCADA server (10.10.40.10) polling PLC 10.10.40.21 with function code 3 every 500 ms, reading 10 holding registers starting at address 0. One afternoon a new source, 10.10.30.55, sends function code 16 to the same PLC. Analysis steps:

1. Confirm 10.10.30.55 is not in the approved communication matrix.
2. Check whether an engineer or a change ticket explains it.
3. Inspect the written register range against the process tag database to see which values were altered.
4. Check firewall logs to see which conduit permitted the flow.
5. Escalate as an unauthorized write if no approval exists.

In a lab, this scenario can be reproduced with your own simulated master and PLC.

#### DNP3

| Item | Detail |
| --- | --- |
| Transport | TCP or UDP, commonly port 20000, also serial |
| Structure | Data link, transport, and application layers, with objects and variations |
| Key operations | Read, write, select, operate, direct operate, cold and warm restart, enable and disable unsolicited responses |
| Security | Base protocol lacks authentication. DNP3 Secure Authentication exists as an optional extension |
| Analysis focus | Control operations (select/operate), restart commands, unsolicited response configuration, time synchronization, event and class polling |

Wireshark filter examples:

```plaintext
dnp3
dnp3.al.func == 3 || dnp3.al.func == 4 || dnp3.al.func == 5
dnp3.al.func == 13 || dnp3.al.func == 14
```

Restart and control function codes are high-value events. Their appearance outside planned maintenance warrants investigation.

#### EtherNet/IP and CIP

| Item | Detail |
| --- | --- |
| Transport | TCP 44818 for explicit messaging, UDP 2222 for implicit (I/O) messaging, UDP 44818 for discovery |
| Structure | Encapsulation header, Common Industrial Protocol (CIP) services and object paths |
| Key operations | List identity, register session, get/set attribute, forward open, read/write tag, program download and firmware update services |
| Security | Base protocol has no authentication. CIP Security is an optional extension |
| Analysis focus | Identity responses (vendor, product, firmware), connection establishment, tag writes, changes to controller mode, logic downloads |

Wireshark filter examples:

```plaintext
enip
cip
enip.command == 0x0063
cip.service == 0x4d || cip.service == 0x4e
```

Identity discovery responses are useful for passive inventory, since they list device type and firmware revision when devices broadcast or respond.

#### Siemens S7comm and S7CommPlus

| Item | Detail |
| --- | --- |
| Transport | TCP port 102 (ISO-on-TCP, RFC 1006) |
| Structure | TPKT, COTP, then S7 protocol data |
| Key operations | Read variable, write variable, download and upload blocks, PLC stop and start, setup communication |
| Security | Classic S7comm has little native protection. Newer S7CommPlus versions add integrity and encryption features that vary by firmware and configuration |
| Analysis focus | Block downloads, CPU stop/start commands, write operations, source of engineering traffic |

Wireshark filter examples:

```plaintext
s7comm
tcp.port == 102
s7comm.header.rosctr == 1 && s7comm.param.func == 0x05
```

Stop, start, and download functions from any host other than an approved engineering workstation should be treated as high priority. [Unverified] Function code values and dissector field names differ between dissector versions, so check the field list in your installed Wireshark.

#### OPC UA

| Item | Detail |
| --- | --- |
| Transport | TCP, commonly port 4840 (binary), also HTTPS |
| Structure | Secure channel with configurable security modes and policies, sessions, and services |
| Security | Supports signing, encryption, certificates, and user authentication. Configuration choice determines actual protection |
| Analysis focus | Security mode in use (None, Sign, SignAndEncrypt), policy strength, endpoint discovery, certificate handling, browse and write services |

Because encrypted OPC UA payloads are not readable in captures, analysis emphasizes metadata: endpoints, connection patterns, security modes negotiated, and message sizes and timing. A session negotiated with security mode None indicates cleartext operation that may violate policy.

```plaintext
opcua
tcp.port == 4840
```

#### IEC 60870-5-104

| Item | Detail |
| --- | --- |
| Transport | TCP, commonly port 2404 |
| Structure | APCI header (I, S, U frames) and ASDU with type ID, cause of transmission, and information objects |
| Key operations | Interrogation, single and double commands, set-point commands, clock synchronization, reset process |
| Security | Base standard lacks authentication. IEC 62351 defines security extensions |
| Analysis focus | Command type IDs, cause of transmission, STARTDT and STOPDT frames, spontaneous events, time sync sources |

```plaintext
iec60870_104
iec60870_asdu.typeid >= 45 && iec60870_asdu.typeid <= 51
```

#### IEC 61850 (MMS, GOOSE, Sampled Values)

| Item | Detail |
| --- | --- |
| Transport | MMS over TCP port 102. GOOSE and Sampled Values use raw Ethernet multicast (Layer 2, Ethertypes 0x88B8 and 0x88BA) |
| Key concept | GOOSE carries fast, event-driven status and trip signals between protection devices. Sequence and state numbers track changes |
| Security | Base standard has limited protection. IEC 62351 addresses authentication and integrity |
| Analysis focus | GOOSE state number and sequence number behavior, unexpected publishers, retransmission patterns, MMS control operations |

```plaintext
goose
sv
mms
eth.type == 0x88b8
```

Layer 2 multicast traffic is not visible to IP-only sensors or across routed boundaries. Capture must be placed within the same VLAN or Ethernet segment.

#### PROFINET

| Item | Detail |
| --- | --- |
| Transport | Ethernet Layer 2 for real-time (Ethertype 0x8892), UDP and TCP for non-real-time services |
| Key components | DCP for discovery and configuration, cyclic I/O data, alarms, RPC |
| Analysis focus | DCP set and identify requests (name and IP assignment), unexpected device replacement or renaming, cyclic data interruptions |

```plaintext
pn_dcp
pn_rt
eth.type == 0x8892
```

DCP set commands can change device names and addresses, so unexpected DCP set traffic warrants review.

#### BACnet, HART-IP, and Others

- **BACnet/IP**: UDP port 47808 (0xBAC0), common in building automation. Analyze Who-Is/I-Am discovery, WriteProperty, and reinitialize-device services.
- **HART-IP**, **CC-Link**, **EtherCAT**, **POWERLINK**, **MELSEC/SLMP**, **OMRON FINS**, **GE-SRTP**: each has its own structure and dissector availability. [Unverified] Coverage in Wireshark and Zeek varies, so confirm before relying on it.

### Protocol Quick Comparison

| Protocol | Typical Port or Layer | Authentication Native | Key Analytic Signals |
| --- | --- | --- | --- |
| Modbus/TCP | TCP 502 | No | Write codes, new masters, register ranges |
| DNP3 | TCP/UDP 20000 | Optional extension | Control operations, restarts, unsolicited config |
| EtherNet/IP and CIP | TCP 44818, UDP 2222 | Optional extension | Forward open, tag writes, downloads |
| S7comm | TCP 102 | Limited | Block downloads, CPU stop/start |
| OPC UA | TCP 4840 | Yes (configurable) | Security mode, endpoint discovery |
| IEC 104 | TCP 2404 | Extension available | Command type IDs, time sync |
| IEC 61850 GOOSE | Ethernet 0x88B8 | Extension available | State and sequence numbers, new publishers |
| PROFINET | Ethernet 0x8892 | Limited | DCP set commands, cyclic interruptions |

### Practical Analysis Techniques

#### Building an Asset Inventory Passively

1. Use Wireshark's Conversations and Endpoints views to list all IP and MAC addresses.
2. Use MAC OUI prefixes to identify hardware vendors.
3. Extract identity data from protocols that reveal it (for example, CIP identity responses, S7 SZL responses when observed, BACnet I-Am, PROFINET DCP identify replies).
4. Build a communication matrix of source, destination, protocol, port, and function.
5. Compare the matrix with network diagrams and firewall policy.

Command-line example using tshark to summarize Modbus function codes per conversation:

```plaintext
tshark -r capture.pcap -Y "mbtcp" \
  -T fields -e ip.src -e ip.dst -e modbus.func_code \
| sort | uniq -c | sort -nr
```

#### Baselining

Record for each conversation pair:

| Attribute | Example Baseline |
| --- | --- |
| Initiator and responder | SCADA 10.10.40.10 to PLC 10.10.40.21 |
| Protocol and port | Modbus/TCP 502 |
| Function codes observed | 3 only |
| Address ranges | Holding registers 0 to 9 |
| Polling interval | 500 ms, low jitter |
| Packet size | Consistent request and response sizes |
| Time-of-day pattern | Continuous |

A statistical alert threshold for a monitored rate $x$ (for example, write commands per minute) can use a baseline mean $\mu$ and standard deviation $\sigma$:

$$z = \frac{x - \mu}{\sigma}$$

with an alert when $|z|$ exceeds a chosen threshold. [Inference] Industrial rates are often not normally distributed, so percentile or rule-based thresholds tend to give fewer false positives than a simple z-score, and thresholds should be tuned on your own data.

#### Detecting Anomalies (Defensive Indicators)

| Indicator | Possible Explanation |
| --- | --- |
| New source communicating with a controller | New engineering laptop, unauthorized device, misrouted traffic |
| Write or control function code from an unexpected host | Unauthorized change, misconfigured HMI, test activity |
| Restart, stop, or download commands outside maintenance windows | Planned work not communicated, or malicious activity |
| Sudden change in polling interval | Network congestion, overloaded device, new competing master |
| Increase in exception or error responses | Misconfiguration, reads to invalid addresses, probing |
| Broadcast or discovery storms | Device scanning, misbehaving software, network fault |
| TCP resets and retransmissions on control links | Network quality problems or device stress |
| Cleartext credentials or unencrypted sessions | Policy violation, security mode misconfiguration |
| IT protocols in the control zone (SMB, RDP, HTTP) | Unplanned remote access, patching, or lateral movement |
| Internet-bound traffic from OT hosts | Policy violation, misconfiguration, or compromise |

**Key Points**

- Correlate network observations with change tickets and maintenance schedules before concluding a event is malicious. Many anomalies are legitimate but undocumented changes.
- A single anomaly is a lead, not a verdict. Corroborate with logs, controller audit trails, and physical process data.

### Working with Wireshark Efficiently

| Task | Approach |
| --- | --- |
| Protocol overview | Statistics, Protocol Hierarchy |
| Who talks to whom | Statistics, Conversations and Endpoints |
| Timing analysis | Statistics, I/O Graphs, and the frame.time_delta_displayed field |
| Follow a session | Follow TCP Stream for cleartext protocols |
| Custom columns | Add columns for function code, register address, and unit ID |
| Coloring rules | Highlight write and control operations |
| Decode-as | Use Analyze, Decode As to force a dissector on non-standard ports |
| Expert information | Review retransmissions, malformed packets, and dissector warnings |
| Export | Export specified packets, or field data to CSV for further analysis |

**Example**

Investigating a suspected polling interval change:

```plaintext
Display filter:  mbtcp && ip.src == 10.10.40.10 && ip.dst == 10.10.40.21
Add column:      frame.time_delta_displayed
Sort:            by delta time descending
Look for:        intervals far above 500 ms (gaps) or below (extra master)
Follow-up:       I/O Graph filtered on the same conversation to view rate
```

### Handling Timing and Timestamps

- Ensure capture devices use synchronized clocks (for example, NTP or PTP) so events can be correlated across sensors and logs.
- Mirror ports and software capture add timestamp uncertainty. Hardware timestamping on TAPs and capture cards is more accurate.
- For sub-millisecond protocols (GOOSE, Sampled Values), timestamp precision matters, and general-purpose capture may not suffice.

### Protocol Timeline Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" role="img" aria-label="Modbus polling timeline with anomaly">
<title>Modbus Polling Timeline with Anomalous Write (svg_diagram)</title>
<rect width="700" height="250" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Modbus Polling Timeline with Anomalous Write (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a">
<text x="20" y="90">SCADA .10</text>
<text x="20" y="170">Unknown .55</text>
</g>
<line x1="110" y1="85" x2="670" y2="85" stroke="#1a1a1a" stroke-width="1.5" />
<line x1="110" y1="165" x2="670" y2="165" stroke="#1a1a1a" stroke-width="1.5" />
<g fill="#2563eb">
<circle cx="140" cy="85" r="6" />
<circle cx="200" cy="85" r="6" />
<circle cx="260" cy="85" r="6" />
<circle cx="320" cy="85" r="6" />
<circle cx="380" cy="85" r="6" />
<circle cx="440" cy="85" r="6" />
<circle cx="500" cy="85" r="6" />
<circle cx="560" cy="85" r="6" />
<circle cx="620" cy="85" r="6" />
</g>
<circle cx="410" cy="165" r="8" fill="#dc2626" />
<line x1="410" y1="157" x2="410" y2="95" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="5 4" />
<g font-family="sans-serif" font-size="11" fill="#1a1a1a" text-anchor="middle">
<text x="380" y="70">FC3 reads (regular interval)</text>
<text x="410" y="195">FC16 write from unexpected host</text>
</g>
<text x="350" y="235" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Illustrative. Blue = routine polling, red = out-of-baseline write requiring investigation.</text>
</svg>

### Encrypted and Secured Industrial Traffic

- Secure variants (OPC UA with encryption, CIP Security, DNP3-SA, IEC 62351) reduce the visibility of payloads. Analysis then relies on metadata: endpoints, handshakes, security policy negotiated, message sizes, and timing.
- Decrypting traffic requires authorized access to keys or session secrets and should be handled under the organization's policy. Do not weaken production security to make analysis easier.
- Where visibility is required, consider placing sensors on host-side logs or using authorized inspection points designed for the protocol, rather than removing encryption.

### Lab Exercises

All exercises run on an isolated lab you own, or on public PCAP datasets.

| Exercise | Objective | Method |
| --- | --- | --- |
| Modbus baseline | Learn normal polling | Capture a simulated master and soft PLC, then chart request intervals |
| Function code audit | Identify write operations | Filter write function codes and map them to registers |
| Rogue master detection | Recognize a new talker | Add a second simulated master, and detect it from the conversation list |
| Passive inventory | Build a device list | Extract identities from a mixed public PCAP, and produce a communication matrix |
| Segmentation validation | Confirm conduit rules | Test allowed and denied flows between your lab zones and confirm in captures |
| Timing analysis | Detect jitter | Introduce load into the lab network and compare inter-arrival statistics |
| Detection rule practice | Write Zeek or Suricata logic | Replay a PCAP with tcpreplay in the lab and tune alerts |
| Secure vs. cleartext comparison | Understand visibility tradeoffs | Compare OPC UA None mode and SignAndEncrypt captures |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Capturing from an oversubscribed SPAN port | Missing packets, false conclusions | Use TAPs for critical links and monitor drop counters |
| Capturing too briefly | Baseline misses periodic events | Capture across full operating cycles |
| Relying on port numbers alone | Misidentified protocols | Verify with dissectors and payload structure |
| Ignoring Layer 2 protocols | Blind spots for GOOSE, PROFINET, and similar | Place sensors within the correct broadcast domain |
| Active scanning of production devices | Device crashes or process disturbance | Prefer passive analysis, and use active methods only with engineering approval and testing |
| Treating every anomaly as an attack | Alert fatigue, wasted effort | Correlate with change records and process data |
| Poor capture storage security | Sensitive data exposure | Encrypt, restrict access, and set retention limits |
| Outdated dissectors | Misparsed or undecoded traffic | Update tools in a controlled manner and validate output |
| Unsynchronized clocks | Impossible event correlation | Use NTP or PTP across sensors and sources |
| Analyzing without process context | Misinterpreting normal behavior | Involve control engineers and review tag databases |

### Implementation Roadmap

1. **Set scope and authorization**: define sites, segments, and permitted capture methods.
2. **Select capture points** at conduits and critical control links, and plan TAP or SPAN installation through change control.
3. **Deploy passive sensors** with adequate storage, synchronized time, and secure access.
4. **Collect an initial baseline** over full operating cycles.
5. **Build inventory and communication matrix**, and reconcile with architecture documents.
6. **Define detection use cases** focused on writes, restarts, downloads, new talkers, and cleartext or policy-violating sessions.
7. **Tune** alerts against the baseline and validate with control engineers.
8. **Integrate** findings with incident response, change management, and asset inventory.
9. **Review periodically** and after process or network changes.

### Conclusion

Packet analysis of industrial protocols turns passive network observation into inventory, baselines, troubleshooting insight, and detection capability. Effective analysts capture safely at conduit boundaries, understand the structure and risk-relevant operations of each protocol, characterize normal periodic behavior, and treat deviations as leads to be corroborated with engineering context and change records. Because many industrial protocols lack native security and behavior varies by vendor and version, disciplined capture practices, secure handling of captures, validated dissectors, and close collaboration with control engineers are essential for accurate and safe analysis.

**Related Topics**

- Wireshark dissector internals and custom Lua dissectors for ICS protocols
- Zeek scripting for Modbus, DNP3, and EtherNet/IP logging
- Suricata rules and protocol parsers for OT networks
- Passive asset discovery and communication matrix generation
- OPC UA security modes and certificate handling
- IEC 61850 GOOSE analysis and substation network monitoring
- Baselining and anomaly detection for periodic ICS traffic
- Network TAP and SPAN design for OT segments
- Timing and clock synchronization for industrial monitoring (NTP and PTP)
- Using public ICS PCAP datasets for detection engineering