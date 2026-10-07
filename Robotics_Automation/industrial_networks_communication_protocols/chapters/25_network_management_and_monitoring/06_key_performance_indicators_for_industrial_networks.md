## Key Performance Indicators for Industrial Networks


### Overview

Key Performance Indicators (KPIs) for industrial networks are the quantitative metrics used to assess whether the network is meeting the availability, latency, and integrity requirements that industrial control processes depend on. Unlike general IT networking, where KPIs often center on throughput and user experience, ICS network KPIs are selected primarily to support **process continuity and safety** — a network that is "mostly fast" but occasionally drops a safety-critical message is a failing network by OT standards, even if its average performance looks acceptable by IT metrics.

### Why ICS KPIs Differ from IT KPIs

**Key Points**

- **Availability-first weighting**: Reflecting the Availability > Integrity > Confidentiality priority inversion discussed in ICS security practice, uptime and deterministic delivery often matter more than raw bandwidth.
- **Determinism over average performance**: A control loop reading sensor data every 10ms cares about **worst-case latency and jitter**, not average latency — a single late or dropped packet can destabilize a control loop even if 99.9% of packets arrive on time.
- **Small-scale, high-consequence failures**: A brief outage affecting a handful of devices in an IT network might be a minor inconvenience; the same outage affecting a safety instrumented system or a process control loop can have physical consequences — so KPI thresholds in ICS are typically far stricter than IT equivalents.
- **Long device lifecycles**: KPIs must remain meaningful and measurable against legacy devices that may have been in service for 15–20+ years, constraining which modern instrumentation techniques (e.g., high-resolution telemetry) are practically available.

### Core Availability KPIs

**Key Points**

| KPI | Definition | Typical ICS Relevance |
| --- | --- | --- |
| Uptime / Availability Percentage | Proportion of time a device or path is reachable and functional | Often targeted at "four nines" (99.99%) or higher for critical control paths |
| Mean Time Between Failures (MTBF) | Average operating time between failures | Informs maintenance scheduling and redundancy design |
| Mean Time To Repair/Recovery (MTTR) | Average time to restore service after a failure | Directly affects how long a process may run in a degraded or manual state |
| Failover Time | Time for a redundant path/device to assume active role after a primary failure | Must be fast enough that control loops don't destabilize during the transition |

- **Four/five nines framing**: Availability is commonly expressed in "nines" — 99.99% ("four nines") allows roughly 52 minutes of downtime per year, while 99.999% ("five nines") allows roughly 5 minutes per year; critical control paths often target the higher end of this range, while less critical monitoring-only paths may tolerate lower availability targets.
- **Failover time vs. control loop tolerance**: A ring-topology industrial Ethernet network might guarantee sub-50ms failover on link failure specifically because that threshold is fast enough to avoid disrupting typical control loop timing — the KPI target is derived from the process requirement, not an arbitrary IT benchmark.

### Latency and Timing KPIs

**Key Points**

- **Round-trip latency**: Time for a message to travel from source to destination and back; relevant for supervisory polling but less critical than one-way latency for real-time control traffic.
- **One-way latency**: Critical for time-sensitive control traffic (e.g., IEC 61850 GOOSE messages in substation automation, which typically require sub-4ms delivery for protection functions).
- **Jitter**: Variation in latency over time; even when average latency is acceptable, high jitter can be more damaging to control-loop stability than consistently higher (but predictable) latency, since control algorithms are often tuned assuming bounded timing variation.
- **Clock synchronization accuracy**: Relevant where protocols depend on precise time alignment across devices (e.g., IEC 61850 Sampled Values, or any application correlating timestamped events across multiple sources, as discussed under centralized logging) — typically measured in microseconds for protection-grade applications using PTP (Precision Time Protocol, IEEE 1588) rather than standard NTP.

### Throughput and Capacity KPIs

**Key Points**

- **Link utilization**: Percentage of available bandwidth consumed; sustained high utilization on a control-traffic link is a leading indicator of future congestion-related latency problems, even before packet loss appears.
- **Bandwidth headroom**: The margin between current peak utilization and link capacity; ICS networks often deliberately maintain higher headroom than typical IT networks, since congestion-induced delay on a control path has more severe consequences than on a typical enterprise application.
- **Broadcast/multicast traffic volume**: Excessive broadcast traffic (e.g., from a misconfigured device or a network loop) can consume disproportionate bandwidth on switched industrial networks and is tracked as a distinct KPI given its potential to degrade an entire segment rather than a single flow.

### Reliability and Integrity KPIs

**Key Points**

- **Packet loss rate**: Especially critical on control-traffic paths, where even low single-digit percentage loss can cause a control application to time out or act on stale data.
- **CRC/frame error rate**: Physical-layer error indicators (often visible via SNMP interface counters, as discussed under SNMP Versions, MIBs, and Traps) that can reveal degrading cabling, connectors, or EMI interference — common in harsh industrial environments — before they escalate to full link failures.
- **Interface discard rate**: Packets dropped due to buffer exhaustion or QoS policy, indicating congestion or misconfiguration rather than physical-layer faults.
- **Retransmission rate**: For TCP-based industrial protocols, elevated retransmissions indicate underlying path quality issues that may not yet manifest as outright packet loss.

### Security-Relevant KPIs

**Key Points**

- **Unauthorized device connection count**: Derived from LLDP-based topology change detection (as discussed under LLDP and Topology Discovery) or port-security violations, tracked as a trend to assess physical access control effectiveness.
- **Authentication failure rate**: Aggregated from centralized logs, elevated rates can indicate credential-stuffing attempts or misconfigured service accounts.
- **Patch/firmware currency percentage**: Proportion of assets running supported, up-to-date firmware versions — directly relevant to vulnerability exposure and often tracked as a compliance KPI under frameworks like NERC CIP-007 or NIS2 risk-management obligations.
- **Mean Time To Detect (MTTD)** and **Mean Time To Respond (MTTR-security)**: Time from an anomalous event's occurrence to its detection and subsequent response — a direct measure of the effectiveness of the monitoring architecture covered throughout this chapter (SNMP, syslog, flow data, NMS correlation).

### Visualizing KPI Relationships

```mermaid
flowchart TD
    A[Raw Telemetry: SNMP, Syslog, Flow, LLDP] --> B[KPI Calculation Engine]
    B --> C1[Availability KPIs - Uptime, MTBF, MTTR, Failover Time]
    B --> C2[Latency/Timing KPIs - Latency, Jitter, Clock Sync]
    B --> C3[Throughput KPIs - Utilization, Headroom, Broadcast Volume]
    B --> C4[Reliability KPIs - Packet Loss, CRC Errors, Discards]
    B --> C5[Security KPIs - MTTD, MTTR-security, Patch Currency]
    C1 --> D[Dashboards & Reporting]
    C2 --> D
    C3 --> D
    C4 --> D
    C5 --> D
    D --> E[Compliance Reporting - NERC CIP, NIS2]
    D --> F[Capacity Planning & Maintenance Scheduling]
```

### Setting Meaningful Thresholds

**Key Points**

- **Baseline before threshold**: As with the anomaly-detection approach described under NetFlow/sFlow/IPFIX, KPI thresholds should be derived from a device- or segment-specific historical baseline rather than a generic industry figure, since acceptable error rates on decades-old cabling differ meaningfully from a newly installed fiber backbone.
- **Process-derived targets, not arbitrary round numbers**: Latency and jitter thresholds should trace back to the actual timing tolerance of the control application they support (e.g., a specific control loop's sampling interval) rather than a generic "under 10ms is good" rule of thumb.
- **Avoid KPI proliferation**: Tracking too many KPIs without clear ownership or action thresholds dilutes operational attention; the dashboard design principles discussed under Network Monitoring Systems and Dashboards (operational relevance over data volume) apply equally to KPI selection.

### Worked Example: Setting an Availability KPI for a Redundant Control Path

**Example**

A plant engineering team sets KPIs for the redundant Ethernet ring connecting Level 1 PLCs to a Level 2 SCADA server:

1. **Process requirement**: The control application tolerates at most 100ms of communication interruption before triggering a fail-safe shutdown sequence.
2. **Derived KPI**: Failover time on the ring topology is set as a hard KPI target of **under 50ms**, providing a 2x safety margin below the process's actual tolerance threshold.
3. **Supporting KPI**: CRC error rate on ring-member switch interfaces is baselined over 30 days and set to alert if any interface exceeds 3 standard deviations above its own historical baseline, rather than a fixed network-wide threshold — accounting for the fact that older switches in the ring naturally run slightly higher error rates than recently installed ones.
4. **Outcome**: Both KPIs feed the control-room dashboard described under Network Monitoring Systems and Dashboards, with failover-time breaches treated as critical (process-safety-relevant) alerts and CRC-error baseline deviations treated as maintenance-planning indicators rather than emergency alerts.

### Conclusion

KPIs for industrial networks differ from general IT networking metrics primarily in their derivation: rather than generic performance benchmarks, effective ICS KPIs trace directly back to the timing, availability, and integrity tolerances of the physical processes the network supports. Availability, latency/jitter, throughput, reliability, and security-relevant KPIs together form the quantitative foundation for the dashboards, alerting, and compliance reporting built atop the monitoring protocols covered throughout this chapter — SNMP, syslog, flow export, and LLDP topology discovery.

**Next Steps / Related Topics**

- Network Monitoring Systems and Dashboards (where KPIs are visualized and alerted on)
- SNMP Versions, MIBs, and Traps (primary source of interface error/utilization counters)
- NetFlow, sFlow, and IPFIX (baseline source for throughput and traffic-pattern KPIs)
- Precision Time Protocol (PTP/IEEE 1588) for sub-microsecond clock synchronization
- Redundancy protocols and ring-topology failover design in industrial Ethernet
- Regulatory Compliance (NERC CIP, NIS2, Cyber Resilience Act) reporting tied to KPI evidence