## Documentation of Fault Cases and Lessons Learned


### Purpose and Scope

A **fault case record** is a structured, durable description of an abnormal event in an industrial network (symptoms, evidence, root cause, corrective action, and follow-up). A **lessons-learned review** is the process that turns individual records into changes in design standards, monitoring, maintenance procedures, and training.

Industrial networks (PROFINET, EtherNet/IP, Modbus TCP/RTU, PROFIBUS, EtherCAT, CAN/CANopen, OPC UA, and the switched Ethernet underneath them) fail in ways that are often intermittent, load-dependent, and tied to the physical plant (EMI, grounding, vibration, temperature). Without disciplined documentation, the same fault is rediscovered repeatedly by different shifts, vendors, and contractors.

**Key Points**

- Documentation is part of the troubleshooting workflow, not an afterthought. Evidence is perishable (counters reset, buffers wrap, devices reboot).
- A record must let a person who was not present reconstruct what happened and why the conclusion was reached.
- Lessons learned are only real when they produce a tracked change: a configuration baseline, a monitoring threshold, a design rule, or a procedure.
- Records are security-relevant OT assets. They contain IP plans, topology, and sometimes credentials, so they require access control and redaction rules.

### Why Document: Quantitative Motivation

**Availability** of a communication-dependent system relates to mean time between failures ($MTBF$) and mean time to repair ($MTTR$):

$$A = \frac{MTBF}{MTBF + MTTR}$$

With $MTBF = 2000$ h and $MTTR = 4$ h, $A = 2000/2004 \approx 0.9980$ (99.80%). If a searchable knowledge base reduces diagnosis time so that $MTTR = 1$ h, $A = 2000/2001 \approx 0.9995$ (99.95%).

$MTTR$ is usually decomposed to see where documentation helps:

$$MTTR = T_{detect} + T_{diagnose} + T_{repair} + T_{verify}$$

Documented fault cases chiefly reduce $T_{diagnose}$ (pattern recognition against prior cases) and $T_{verify}$ (known acceptance checks). Good alarms and monitoring reduce $T_{detect}$.

### Fault Case Lifecycle

The following feedback loop shows how a single event becomes organizational improvement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Fault Documentation Feedback Loop (svg_diagram)</title>
<rect x="0" y="0" width="900" height="250" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Fault Documentation Feedback Loop (svg_diagram)</text>
<rect x="15" y="60" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="75" y="91" text-anchor="middle" font-size="13" fill="#111111">Detect and</text>
<text x="75" y="109" text-anchor="middle" font-size="13" fill="#111111">Record</text>
<rect x="165" y="60" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="225" y="91" text-anchor="middle" font-size="13" fill="#111111">Contain and</text>
<text x="225" y="109" text-anchor="middle" font-size="13" fill="#111111">Restore</text>
<rect x="315" y="60" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="375" y="91" text-anchor="middle" font-size="13" fill="#111111">Capture</text>
<text x="375" y="109" text-anchor="middle" font-size="13" fill="#111111">Evidence</text>
<rect x="465" y="60" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="525" y="91" text-anchor="middle" font-size="13" fill="#111111">Analyze</text>
<text x="525" y="109" text-anchor="middle" font-size="13" fill="#111111">Root Cause</text>
<rect x="615" y="60" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="675" y="91" text-anchor="middle" font-size="13" fill="#111111">Corrective and</text>
<text x="675" y="109" text-anchor="middle" font-size="13" fill="#111111">Preventive Actions</text>
<rect x="765" y="60" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="825" y="91" text-anchor="middle" font-size="13" fill="#111111">Publish and</text>
<text x="825" y="109" text-anchor="middle" font-size="13" fill="#111111">Verify</text>
<line x1="137" y1="95" x2="163" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="287" y1="95" x2="313" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="437" y1="95" x2="463" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="587" y1="95" x2="613" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="737" y1="95" x2="763" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<path d="M825,132 L825,200 L75,200 L75,134" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="450" y="192" text-anchor="middle" font-size="13" fill="#111111">Feedback: updated baselines, monitoring thresholds, design standards, training</text>
</svg>

A common failure is skipping the "Capture Evidence" stage because restoring production is urgent. A practical compromise is to take a **minimum evidence set** (timestamped screenshots or exports of diagnostic buffers, switch counters, and a short packet capture) before power-cycling or reconfiguring anything.

### Fault Taxonomy for Industrial Networks

A consistent taxonomy makes records searchable and enables statistics. A layered classification works well:

| Class | Typical fault examples | Typical evidence |
| --- | --- | --- |
| Physical and environmental | Damaged cable, poor connector crimp, missing shield termination, ground potential difference, EMI from drives, missing RS-485 termination, temperature | Interface error counters (CRC, alignment), cable test results, optical power levels, scope traces, PROFIBUS tester reports |
| Link and topology | Duplex or speed mismatch, Layer 2 loop, spanning-tree reconvergence, ring redundancy switchover, port flapping | Switch logs, topology-change counters, broadcast rates, link-up/down timestamps |
| Network and addressing | Duplicate IP, wrong VLAN, subnet mask error, multicast mishandling, routing or NAT problems | ARP traffic, IGMP traffic, switch MAC tables |
| Transport and application protocol | Connection timeouts, watchdog expiry, exception responses, session or subscription expiry, malformed frames | Packet captures, controller diagnostic buffers, protocol status codes |
| Timing and synchronization | PTP offset excursions, grandmaster changes, scan-cycle jitter | PTP statistics, cycle-time monitors |
| Configuration and firmware | Wrong device name or parameters, mismatched GSD/EDS, firmware regression, unauthorized change | Configuration diffs, change logs, version inventories |
| Power and hardware | PSU ripple, failing switch, port hardware failure | Supply measurements, device logs |
| Security-related | Unauthorized device, scanning, certificate expiry or misuse | Firewall and IDS logs, certificate inventories |

Each record should carry one **primary** class (the root cause) and optional **contributing** classes, so that "symptom class" and "root cause class" are not conflated.

### Fault Case Record Structure

A minimum viable template:

```markdown
# FC-YYYY-NNNN  Short factual title

## 1. Metadata
- Case ID, author(s), reviewers
- Site / line / cell / asset IDs (as used in the CMMS and network documentation)
- Protocols and device types involved (with firmware/software versions)
- Severity / production impact (duration, scrap, safety relevance)
- Status: open | monitoring | closed
- Recurrence of: <earlier case ID or none>

## 2. Timeline (all times with time zone, source clock noted)
- First symptom, detection, escalation, containment, restoration, verification

## 3. Symptoms (observable facts only)
## 4. Environment and recent changes (baseline reference, change tickets)
## 5. Evidence (file names, hashes, capture points, counters, screenshots)
## 6. Hypotheses tested (what, how, result, including the rejected ones)
## 7. Root cause (with confidence and evidence links) and contributing factors
## 8. Corrective actions (restore) and preventive actions (recur)
## 9. Verification (how recovery was proven, soak period)
## 10. Lessons learned and standards impacted
## 11. Action tracker (owner, due date, status)
```

**Key Points**

- Separate **facts** (what was observed) from **interpretation** (what was concluded). Record rejected hypotheses, since they prevent the next responder from repeating dead ends.
- Record **time zone and clock source** for every timestamp. Controllers, switches, and capture hosts often have unsynchronized clocks, and correlating them requires knowing the offsets.
- Reference assets by their stable IDs (asset tag, MAC address, device name), not just IP addresses that may be reassigned.

#### Machine-Readable Form

Storing records as structured data enables statistics and search. Example JSON record:

```json
{
  "case_id": "FC-2026-0042",
  "title": "Intermittent I/O device dropouts on packaging line 3",
  "classification": {
    "layer": "physical",
    "primary_cause": "shield_termination",
    "contributing": ["drive_emc"]
  },
  "assets": ["SW-L3-02", "IOD-L3-07"],
  "protocols": ["PROFINET RT"],
  "timeline": {
    "detected_at": "2026-09-12T06:41:00Z",
    "restored_at": "2026-09-12T09:10:00Z",
    "verified_at": "2026-09-14T09:10:00Z"
  },
  "evidence": [
    {"file": "line3_port12.pcapng", "sha256": "<hash>", "capture_point": "TAP between SW-L3-02 and IOD-L3-07"}
  ],
  "recurrence_of": null,
  "actions": [
    {"id": "A1", "type": "corrective", "owner": "maintenance", "status": "closed"},
    {"id": "A2", "type": "preventive", "owner": "controls-eng", "status": "open"}
  ]
}
```

### Evidence Capture Practices

#### Packet Captures

Use a **network TAP** or a switch **SPAN/mirror port** at a point that observes both directions of the affected conversation. Be aware that SPAN ports can drop or reorder frames under load and may not mirror frames with physical-layer errors, whereas a passive TAP presents the traffic as it appears on the wire. A ring buffer lets the capture run until the intermittent fault occurs:

```bash
# 20 files of ~100 MB each, oldest overwritten; no packet truncation
sudo tcpdump -i eth1 -s 0 -n -C 100 -W 20 -w /data/captures/line3.pcap

# Preserve integrity of evidence after the event
sha256sum /data/captures/line3.pcap* > /data/captures/SHA256SUMS
```

Useful Wireshark display filters (field availability depends on the Wireshark version and enabled dissectors):

| Goal | Filter |
| --- | --- |
| Modbus TCP traffic | `mbtcp` |
| Modbus exception responses | `modbus.exception_code` |
| PROFINET real-time and discovery | `pn_rt`, `pn_dcp` |
| EtherNet/IP and CIP | `enip`, `cip` |
| Spanning-tree BPDUs | `stp` |
| IGMP membership and queries | `igmp` |
| TCP problems | `tcp.analysis.retransmission`, `tcp.analysis.zero_window` |
| LLDP neighbor information | `lldp` |

#### Switch and Device Counters

Counters are cumulative, so record both the value and the time read, and clear or snapshot them deliberately. Command syntax varies by vendor and firmware version; the following is Cisco IOS style:

```text
show interfaces Gi1/0/12 counters errors
show interfaces Gi1/0/12 | include CRC|input errors|collisions
show spanning-tree detail | include ieee|occurr|from|is exec
show ip igmp snooping querier
show logging
```

Counters can also be collected over SNMP (the IF-MIB `ifInErrors` object has OID 1.3.6.1.2.1.2.2.1.14 and `ifInDiscards` has OID 1.3.6.1.2.1.2.2.1.13). SNMPv3 is preferred over v1/v2c:

```bash
snmpwalk -v3 -l authPriv -u monitor -a SHA -A '<auth-pass>' -x AES -X '<priv-pass>' 10.10.1.5 IF-MIB::ifInErrors
```

#### Controller and Device Diagnostics

Export PLC diagnostic buffers, module status LEDs (photographed with timestamps), device diagnostic alarms, and configuration backups. Many controllers overwrite diagnostic buffers within hours, so export them before restarting.

#### Evidence Integrity and Handling

- Hash files at capture time and store hashes separately from the files.
- Record the capture host, interface, filters used, and the clock synchronization status.
- Redact or restrict files containing credentials, process recipes, or proprietary payloads before wider sharing.

### Structured Triage Used While Documenting

The flow below doubles as a checklist: each decision's outcome is written to the record, including negative results.

```mermaid
flowchart TD
    A[Fault reported] --> B[Ensure safe state and containment]
    B --> C[Capture volatile evidence]
    C --> D{Physical layer healthy?}
    D -- No --> D1[Check cable, connectors, shield, ground, power, EMI, termination]
    D -- Yes --> E{Link and topology stable?}
    E -- No --> E1[Check duplex, STP/RSTP events, ring switchover, port flapping, loops]
    E -- Yes --> F{Addressing and multicast correct?}
    F -- No --> F1[Check IP conflicts, VLANs, IGMP snooping and querier]
    F -- Yes --> G{Protocol exchange correct?}
    G -- No --> G1[Check timeouts, watchdogs, exception codes, session or certificate status]
    G -- Yes --> H{Configuration or firmware changed?}
    H -- Yes --> H1[Diff against baseline and review change tickets]
    H -- No --> I[Escalate: timing, load, vendor support]
    D1 --> J[Record root cause and evidence]
    E1 --> J
    F1 --> J
    G1 --> J
    H1 --> J
    I --> J
    J --> K[Define corrective and preventive actions]
    K --> L[Verify and publish lessons learned]
```

### Root Cause Analysis Methods

#### Five Whys

Repeatedly ask "why" until a process or design cause (not just a component failure) is reached. The risk is stopping at a person ("the technician made a mistake") instead of the system condition that allowed it.

#### Ishikawa (Fishbone) Categories

For networks, adapt the classic categories to: *Cabling and physical*, *Devices and firmware*, *Configuration*, *Traffic and load*, *Environment*, *Procedures and people*, *Power*.

#### Fault Tree Analysis

A fault tree decomposes a top event into combinations of lower-level events using AND/OR gates. For independent basic events with probabilities $P_i$:

$$P_{AND} = \prod_{i} P_i \qquad P_{OR} = 1 - \prod_{i}(1 - P_i)$$

**Example**

Top event: loss of communication with an I/O device within an observation period. Three independent causes joined by OR: cable fault ($0.02$), configuration error ($0.01$), device hardware failure ($0.005$):

$$P = 1 - (0.98)(0.99)(0.995) = 1 - 0.965349 \approx 0.0347$$

The independence assumption is often violated in practice (for example, one grounding defect can affect several cables), so such numbers support prioritization rather than prediction.

#### FMEA as a Proactive Companion

Failure Mode and Effects Analysis scores each failure mode by severity ($S$), occurrence ($O$), and detectability ($D$):

$$RPN = S \times O \times D$$

For $S=8$, $O=4$, $D=6$: $RPN = 192$. After a fault case, update the FMEA so that its occurrence and detection scores reflect actual field experience. The scoring scales are organization-specific.

#### Timeline Reconstruction and Change Analysis

Align events from all sources on a common time base (controller buffer, switch syslog, capture timestamps, maintenance log). Then ask: *what changed shortly before the first symptom?* Compare against the configuration baseline, firmware inventory, and work orders. Many intermittent faults correlate with a change that nobody linked to the network.

#### Is / Is-Not Analysis

List where the fault occurs and where it does not (which devices, ports, VLANs, shifts, temperature conditions, production modes). The differences between the "is" and "is not" columns narrow the hypothesis space quickly.

### Worked Case Studies

The following are illustrative composite scenarios typical of industrial networks; numeric values are examples.

#### Case 1: Intermittent PROFINET I/O Device Dropouts

**Symptoms**: An I/O device on a packaging line periodically reports loss of connection and the controller raises a station-failure diagnostic. Dropouts cluster when a nearby variable-frequency drive ramps.

**Background (refresher)**: PROFINET RT exchanges cyclic data at an update interval derived from the send clock base of $31.25\ \mu s$:

$$T_{cycle} = 31.25\ \mu s \times SCF \times RR$$

where $SCF$ is the send clock factor and $RR$ the reduction ratio. With $SCF = 32$ (a 1 ms send clock) and $RR = 4$, $T_{cycle} = 4$ ms. If the data-hold factor is 3, a device is declared failed after approximately $3 \times 4 = 12$ ms without valid cyclic frames (parameter names vary between engineering tools).

**Evidence**: The switch port facing the device showed CRC error counters incrementing during drive ramps; a TAP capture showed gaps in cyclic frames exceeding 12 ms immediately before each alarm; the cable test showed an intact conductor but the shield was terminated at one end only through a pigtail.

**Root cause**: Poor shield termination allowed noise coupling to disturb frames. [Inference] The coupling path was drive-generated common-mode noise, since measurements at the drive output were not taken.

**Actions**: Corrective: replace the cable and terminate the shield 360° at both entry points. Preventive: add the termination method to the installation standard, add CRC-rate alarms on all device-facing ports, and segregate power and signal cable routes.

**Lessons**: Cyclic-data timeouts are short, so even brief physical-layer errors surface as device failures. Counter-based alarms detect degradation before the first dropout.

#### Case 2: Plant-Wide Outage from a Layer 2 Loop

**Symptoms**: All devices on a VLAN lose communication simultaneously; switch CPU utilization is high; broadcast packet counters increase rapidly.

**Evidence**: Switch logs showed repeated MAC address flapping between two ports; capture showed the same broadcast frames repeating at line rate.

**Root cause**: A technician connected a small unmanaged switch with two cables to two access ports on which spanning tree had been disabled to speed link-up.

**Actions**: Re-enable spanning tree (RSTP) with edge-port designation, enable BPDU guard on edge ports so a port that receives BPDUs is shut down, apply broadcast storm control, and label and audit unmanaged switches.

```text
interface range Gi1/0/1 - 24
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
```

**Lessons**: Convenience settings that remove protective mechanisms need explicit risk acceptance in the change process. Syntax and defaults differ by vendor.

#### Case 3: EtherNet/IP I/O Connection Timeouts from Missing IGMP Querier

**Background (refresher)**: EtherNet/IP implicit (I/O) messaging commonly uses UDP multicast. IGMP snooping lets a switch forward multicast only to ports with interested receivers, and it relies on an **IGMP querier** to periodically solicit membership reports. The CIP connection timeout is the requested packet interval multiplied by a timeout multiplier (commonly a power-of-two series starting at 4).

**Symptoms**: I/O connections run normally for some time after a restart, then multiple adapters fault at intervals that look regular.

**Evidence**: Capture showed no IGMP general queries on the VLAN; the switch's IGMP snooping was enabled with no querier configured; I/O traffic to the affected ports ceased at intervals consistent with group membership aging.

**Root cause**: IGMP snooping was enabled without any querier on the VLAN, so learned group entries aged out and multicast stopped being forwarded.

**Actions**: Configure one IGMP querier per VLAN (on a managed switch or router), document its location and failover, and add a monitoring check that queries are observed.

```text
ip igmp snooping querier
show ip igmp snooping querier
```

**Lessons**: Features that work in a lab with a router present can fail on an isolated automation VLAN. Record the dependency (snooping requires a querier) in the design standard.

#### Case 4: Modbus TCP Gateway Timeouts on an RS-485 Trunk

**Background (refresher)**: A Modbus TCP-to-RTU gateway forwards TCP requests to serial devices. It returns exception code `0x0A` (Gateway Path Unavailable) or `0x0B` (Gateway Target Device Failed to Respond) when the serial side cannot be served. In Modbus RTU, frames are separated by silence of at least 3.5 character times. At 9600 baud with 11 bits per character (start bit, 8 data bits, parity, stop bit), one character takes $11/9600 \approx 1.146$ ms, so:

$$t_{3.5} = 3.5 \times 1.146\ \text{ms} \approx 4.0\ \text{ms}$$

**Symptoms**: The SCADA master logs sporadic timeouts and `0x0B` exceptions for three of fifteen slaves.

**Evidence**: Capture on the TCP side showed master retries beginning before the gateway's own serial retry sequence finished; an oscilloscope on the RS-485 bus showed reflections at the far end; the trunk lacked end-of-line termination and had long stubs.

**Root cause**: Signal integrity problems on the serial trunk (missing termination, excessive stubs) caused occasional corrupted responses; the master's response timeout was shorter than the gateway's serial timeout multiplied by its retry count, which turned recoverable errors into visible faults.

**Actions**: Add termination (and biasing at one point), reduce stub lengths, and align timeouts so that master timeout exceeds the gateway's total serial retry time.

**Lessons**: Document timeout budgets across all hops of a protocol conversion.

#### Additional Common Fault Patterns

| Pattern | Typical evidence | Typical root cause | Preventive measure |
| --- | --- | --- | --- |
| Duplex or speed mismatch | CRC errors, runts, or late collisions on one side | Auto-negotiation disabled on one end | Standardize port settings; audit with LLDP and port inventories |
| Duplicate IP address | ARP conflicts, device alternates between reachable and unreachable | Manual addressing without registry | IP address management, DHCP reservations, device-naming tools |
| EtherCAT frame loss | Working-counter mismatches, per-port lost-frame or CRC counters | Connector or cable defect, power dip at a slave | Port diagnostics in monitoring, spare cable policy |
| PROFIBUS DP instability | Retries, diagnostic messages, bus-tester waveform deviations | Missing or double termination, noisy cabling | Commissioning test report archived per segment |
| CAN bus-off | Error-passive then bus-off states in controllers | Baud-rate mismatch, missing 120 Ω terminations at both ends | Bus topology checklist and bit-timing documentation |
| PTP offset excursions | Offset statistics spike, grandmaster change events | Non-PTP-aware switches adding variable delay, grandmaster failover | Boundary or transparent clocks, monitored offset thresholds |
| OPC UA session or subscription loss | Keep-alive expiry, certificate-related status codes (for example `BadCertificateTimeInvalid`) | Expired certificates, overloaded server | Certificate inventory with expiry alerting |

### Lessons Learned Review Process

1. **Schedule soon after restoration** while memory and evidence are fresh, with a defined time limit.
2. **Use a blameless format**: examine conditions, decisions, and information available at the time instead of assigning fault to individuals.
3. **Reconstruct the timeline** from evidence, not recollection.
4. **Ask four questions**: What happened? Why did it happen (system causes)? What worked in detection and response? What will change?
5. **Convert findings to actions** with a named owner, due date, and verification method. Distinguish *corrective* (fix this instance), *preventive* (stop recurrence), and *detective* (find it faster next time).
6. **Check for systemic reach**: could the same cause exist in other cells or sites? Search the knowledge base and the installed base.
7. **Update standards**: network design guidelines, commissioning checklists, configuration baselines, spare-parts lists, training material.
8. **Verify effectiveness** after a defined soak period and record the result in the case.

**Key Points**

- A lesson that is not tied to a tracked action is an observation, not a lesson learned.
- Safety-related networks or functions (for example those carrying safety communication) need review under the site's functional-safety and management-of-change procedures before any corrective change. Regulatory incident-reporting obligations are jurisdiction- and industry-specific.

### Knowledge Base Management

- **Findability**: tag records by protocol, vendor, device type, fault class, symptom, and asset ID; support free-text search of symptoms using the words operators actually use.
- **Linkage**: link each case to network diagrams, configuration backups, change tickets, work orders in the CMMS, and related cases (`recurrence_of`, `see_also`).
- **Versioning**: keep records in a version-controlled repository or a document system with history, so edits (for example a root cause revised after new evidence) are traceable.
- **Quality gate**: require a reviewer to confirm that evidence supports the stated root cause before status becomes *closed*.
- **Access and security**: classify the repository as OT-sensitive, apply least-privilege access, strip credentials and secrets, and apply retention rules to captures that may contain process data.
- **Maintenance**: periodically retire or revise obsolete cases (for example after a firmware release fixes a documented defect), noting the firmware versions to which each case applies.

### Metrics and Reporting

| Metric | Definition | Use |
| --- | --- | --- |
| Mean time to restore | Average of (restored − detected) | Operational responsiveness; definitions of $MTTR$ differ between organizations, so state yours |
| Recurrence rate | Cases with a `recurrence_of` link ÷ total cases | Effectiveness of corrective and preventive actions |
| Cause distribution | Count by primary fault class | Where to invest in design and training |
| Detection source | Alarm, operator, quality system, or customer | Gaps in monitoring |
| Action closure rate | Closed actions ÷ total actions, by age | Follow-through discipline |
| RCA completeness | Closed cases with evidence-linked root cause ÷ closed cases | Documentation quality |

#### Example: Summarizing Records with Python

```python
#!/usr/bin/env python3
"""Summarize fault-case records stored as JSON files (FC-*.json)."""
import json
import statistics
import sys
from collections import Counter
from datetime import datetime
from pathlib import Path


def parse_ts(value: str) -> datetime:
    return datetime.fromisoformat(value.replace("Z", "+00:00"))


def load_cases(directory: str):
    for path in sorted(Path(directory).glob("FC-*.json")):
        with path.open(encoding="utf-8") as fh:
            yield json.load(fh)


def summarize(directory: str) -> None:
    cases = list(load_cases(directory))
    if not cases:
        print("No fault cases found.")
        return

    restore_hours = []
    for c in cases:
        t = c["timeline"]
        delta = parse_ts(t["restored_at"]) - parse_ts(t["detected_at"])
        restore_hours.append(delta.total_seconds() / 3600)

    by_layer = Counter(c["classification"]["layer"] for c in cases)
    recurrences = sum(1 for c in cases if c.get("recurrence_of"))
    open_actions = sum(
        1 for c in cases for a in c.get("actions", []) if a["status"] != "closed"
    )

    print(f"Cases: {len(cases)}")
    print(f"Mean time to restore (h): {statistics.mean(restore_hours):.2f}")
    print(f"Median time to restore (h): {statistics.median(restore_hours):.2f}")
    print(f"Recurrence rate: {recurrences / len(cases):.1%}")
    print(f"Open corrective/preventive actions: {open_actions}")
    print("Cases by primary layer:")
    for layer, count in by_layer.most_common():
        print(f"  {layer}: {count}")


if __name__ == "__main__":
    summarize(sys.argv[1] if len(sys.argv) > 1 else ".")
```

**Output**

Illustrative output for a directory of five records:

```text
Cases: 5
Mean time to restore (h): 3.40
Median time to restore (h): 2.50
Recurrence rate: 20.0%
Open corrective/preventive actions: 3
Cases by primary layer:
  physical: 2
  link: 1
  network: 1
  application: 1
```

### Common Pitfalls

- **Documenting symptoms as causes**: "Switch port flapping" is a symptom; the cause may be a cable, an SFP, or a power issue.
- **Missing or unsynchronized timestamps**: Without a common time base, cross-device correlation is guesswork.
- **Recording only the fix**: A record without rejected hypotheses leads responders to retry them.
- **Treating restart-and-recover as resolution**: A restart that clears an intermittent fault should be recorded as *containment*, with the case left open for monitoring.
- **Stale documentation**: Records that are not tied to firmware or configuration versions mislead after upgrades.
- **Unprotected repositories**: Topology details and captures are sensitive; treat them as controlled OT information.
- **Blame-oriented reviews**: They suppress reporting and degrade the quality of the evidence you receive.
- **Behavior varies**: Counter semantics, command syntax, default timers, and diagnostic codes differ across vendors and firmware versions, so each record should state the exact versions involved.

**Conclusion**

Effective fault documentation combines three disciplines: disciplined evidence capture at the time of the event, rigorous analysis that separates facts from conclusions, and a lessons-learned process that converts findings into verified changes. A structured, searchable, access-controlled knowledge base lowers diagnosis time, reduces recurrence, and preserves expertise as staff and vendors change.

**Related Topics**

- Network baselining and configuration management for industrial networks
- Packet capture techniques: TAPs, SPAN limitations, and timestamp accuracy
- Industrial network monitoring: SNMP, syslog, NetFlow/IPFIX, and protocol-aware passive monitoring
- Cable and physical-layer testing for Ethernet, PROFIBUS, and RS-485
- Management of change and commissioning documentation
- Functional safety lifecycle considerations for networked safety functions
- OT security incident response and forensic readiness (IEC 62443 context)
- FMEA and reliability engineering for communication systems