## Baseline Establishment and Trend Analysis


### Overview

Baseline establishment is the process of characterizing a network's normal operating behavior over a representative period, creating the reference point against which all future monitoring, alerting, and anomaly detection is measured. Trend analysis then tracks how metrics evolve relative to that baseline over time, distinguishing gradual, expected drift from sudden deviations that warrant investigation. In industrial networks, baselining is foundational to nearly every monitoring technique covered in this chapter — SNMP threshold tuning, flow-based anomaly detection, and KPI alerting all depend on an accurate baseline rather than arbitrary fixed thresholds.

### Why Baselines Matter More in ICS Than General IT

**Key Points**

- **Device and traffic homogeneity**: Unlike general-purpose IT networks with highly variable user-driven traffic, ICS networks often exhibit **highly repetitive, cyclical communication patterns** (a PLC polled every 100ms, a historian sync every 5 minutes) — making deviations from baseline unusually clear signals when the baseline is well-constructed.
- **Legacy device variability**: Because ICS networks mix equipment of vastly different ages, a single network-wide threshold (e.g., "alert if CRC errors exceed X") is often inappropriate — a 20-year-old switch may have naturally higher baseline error rates than one installed last year, which per-device baselining accounts for and a fixed threshold does not.
- **Low tolerance for false positives**: As discussed under Network Monitoring Systems and Dashboards, alarm fatigue is a serious risk in OT environments; baseline-derived thresholds (vs. generic fixed thresholds) are a primary tool for keeping the false-positive rate low enough that operators continue trusting and acting on alerts.
- **Safety and compliance evidence**: A documented baseline, and demonstrated deviation from it, often forms part of the evidentiary record referenced in incident investigations and regulatory reporting (NERC CIP, NIS2), discussed under Regulatory Compliance.

### Baseline Establishment Process

```mermaid
flowchart TD
    A[Define Scope: Devices, Metrics, Time Window] --> B[Collect Representative Data]
    B --> C{Does Period Cover Full Operational Cycle?}
    C -->|No| B
    C -->|Yes| D[Statistical Characterization]
    D --> E[Establish Baseline: Mean, Std Dev, Min/Max, Percentiles]
    E --> F[Set Deviation Thresholds]
    F --> G[Deploy for Alerting]
    G --> H[Periodic Re-Baseline / Review]
    H --> B
```

#### Step 1: Define Scope

- Identify which devices, interfaces, or flows require baselining — typically prioritized toward critical control paths and security-relevant assets rather than attempting to baseline every metric on every device, which can produce more noise than signal.
- Select the specific metrics to baseline: interface utilization, CRC error rate, flow volume between specific asset pairs, SNMP response latency, authentication event frequency, etc.

#### Step 2: Collect Representative Data

- The collection period must span a **full operational cycle** — for many industrial facilities this means capturing weekday production shifts, weekend/off-shift low-activity periods, and any periodic batch processes (e.g., end-of-shift reporting, nightly historian archival) that produce distinct, recurring traffic patterns.
- A baseline built from too short a window (e.g., a single day) risks mistaking a one-off event for normal behavior, or failing to capture legitimate periodic peaks (e.g., a weekly batch job) as part of the expected pattern.
- [Inference] A commonly cited practical minimum is two to four weeks of data to capture both daily and weekly cyclical patterns, though the appropriate window varies by facility operating pattern (continuous process vs. batch/shift-based) and should be validated against the specific process's known cycle length rather than assumed.

#### Step 3: Statistical Characterization

- Baselines are typically expressed using descriptive statistics: **mean**, **standard deviation**, **minimum/maximum observed values**, and often **percentile-based bands** (e.g., 95th percentile) rather than a single average figure, since averages alone obscure legitimate periodic spikes.
- **Time-of-day and day-of-week segmentation**: Many ICS baselining approaches maintain separate baseline profiles per time segment (e.g., "weekday production hours" vs. "weekend low-activity") rather than a single flat baseline, since a value that is anomalous at 3 AM may be entirely normal during a shift change.

#### Step 4: Set Deviation Thresholds

- Thresholds are commonly defined in terms of **standard deviations from baseline mean** (e.g., alert at 2 or 3 standard deviations) rather than fixed absolute values, allowing the same alerting logic to scale appropriately across devices with very different normal operating ranges.
- Threshold tuning involves a deliberate trade-off: tighter thresholds (e.g., 2 standard deviations) catch subtler deviations but generate more false positives; looser thresholds (e.g., 3+ standard deviations) reduce noise but may miss smaller, early-stage anomalies — the appropriate balance depends on the criticality of the monitored asset and the organization's alert-fatigue tolerance.

### Trend Analysis

**Key Points**

- Where baselining characterizes a *snapshot* of normal behavior, trend analysis tracks **gradual change over longer time horizons** (weeks to years), distinguishing slow, expected drift (e.g., gradually increasing traffic as more devices are commissioned) from sudden step-changes that may indicate a fault or security event.
- **Capacity planning application**: Trend analysis of link utilization over months/years informs proactive bandwidth upgrades before a link reaches saturation, rather than reacting only after congestion-related performance problems appear.
- **Degradation detection application**: A slowly increasing CRC error rate trend on a specific interface — even if each individual reading remains within baseline deviation thresholds on any given day — can indicate deteriorating cabling or connectors long before the link fails outright, enabling preventive maintenance scheduling.
- **Trend vs. anomaly distinction**: A single data point exceeding a deviation threshold is an anomaly candidate requiring investigation; a consistent directional trend across many data points, even without any single point crossing a hard threshold, is a planning signal — both are valuable but call for different response workflows.

```mermaid
flowchart LR
    A[Short-term Deviation Detection] -->|Single point outside baseline band| B[Immediate Alert / Investigation]
    C[Long-term Trend Analysis] -->|Consistent directional change over weeks/months| D[Capacity Planning / Preventive Maintenance]
    A -.complementary to.-> C
```

### Baseline Drift and Re-Baselining

**Key Points**

- Networks change: new devices are commissioned, traffic patterns shift as production processes evolve, and firmware updates can alter a device's normal telemetry characteristics — an initial baseline will eventually become stale if never revisited.
- **Scheduled re-baselining**: Many organizations re-establish baselines on a periodic cycle (e.g., quarterly or after any significant network change event) rather than treating the original baseline as permanent.
- **Change-triggered re-baselining**: A documented network change (new device commissioning, topology modification validated via the LLDP-based topology discovery covered earlier in this chapter) should trigger baseline review for affected segments, since the prior baseline may no longer reflect the post-change normal state.
- **Risk of baseline poisoning**: If a baseline is established or re-established during a period that already includes anomalous or compromised activity, that activity becomes incorporated into "normal," masking it from future detection — a reason why baseline establishment periods should ideally follow (or be cross-validated against) a security assessment confirming the network's clean state, connecting back to the methodology discussed under Security Auditing and Penetration Testing in ICS Environments.

### Practical Data Sources for Baselining

| Data Source | Metrics Typically Baselined |
| --- | --- |
| SNMP polling | Interface utilization, CPU/memory load, error/discard counters |
| NetFlow/sFlow/IPFIX | Flow volume between specific asset pairs, top talkers, protocol distribution |
| Syslog | Authentication event frequency, configuration-change event frequency |
| LLDP topology | Expected neighbor relationships (binary baseline: present/absent rather than statistical) |
| Passive protocol monitoring | Industrial protocol-specific patterns (e.g., expected Modbus function codes, polling intervals) |

### Worked Example: Baselining a Historian Replication Link

**Example**

A plant establishes a baseline for the link carrying historian data replication from Level 3 to the Industrial DMZ:

1. **Scope**: Interface utilization and flow volume on the replication link, segmented by hour-of-day across a four-week collection window spanning two full production cycles.
2. **Characterization**: The baseline reveals a consistent pattern — low steady-state utilization (roughly 5–8%) with a distinct spike to 40–45% utilization during a nightly batch archival window (typically 2:00–2:30 AM), rather than a flat average that would misleadingly suggest constant moderate usage.
3. **Threshold setting**: Deviation alerting is configured with time-segmented thresholds — the 2:00–2:30 AM window tolerates up to 55% utilization before alerting (accounting for natural variance in batch size), while the same threshold during steady-state hours would be set far lower, since 45% utilization at 10 AM would be genuinely anomalous.
4. **Trend monitoring**: Over subsequent months, the team tracks the nightly batch window's peak utilization as a trend line, noting a gradual increase correlating with growing historian data volume — prompting a proactive capacity review before the trend approaches the alerting threshold, rather than waiting for an alert to trigger reactively.

### Conclusion

Baseline establishment and trend analysis provide the statistical foundation that makes threshold-based alerting, anomaly detection, and capacity planning meaningful in industrial networks. A well-constructed baseline — built from a representative collection period, segmented appropriately by time, and periodically revisited — transforms raw telemetry from SNMP, flow export, syslog, and topology monitoring into context-aware signals that distinguish genuine deviations from normal operational variance, directly supporting the low-false-positive, high-trust alerting environment that availability-first ICS operations require.

**Next Steps / Related Topics**

- NetFlow, sFlow, and IPFIX (primary data source for traffic-pattern baselining)
- SNMP Versions, MIBs, and Traps (source of interface and performance counters for baselining)
- Network Monitoring Systems and Dashboards (where baseline deviations are surfaced and alerted)
- Key Performance Indicators for Industrial Networks (threshold design building directly on baseline statistics)
- Security Auditing and Penetration Testing in ICS Environments (validating a clean state before baseline establishment)
- Passive OT-aware anomaly detection platforms and their baselining methodologies