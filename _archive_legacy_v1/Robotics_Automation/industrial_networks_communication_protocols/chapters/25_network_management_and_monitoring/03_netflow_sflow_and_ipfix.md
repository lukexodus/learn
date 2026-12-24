## NetFlow, sFlow, and IPFIX

### Overview

NetFlow, sFlow, and IPFIX are traffic-visibility protocols that export summarized metadata about network flows — rather than full packet captures — from switches and routers to a collector for analysis. In industrial networks, flow-based monitoring provides a scalable complement to SNMP (device health) and syslog (discrete events) by revealing *communication patterns*: which assets talk to which, over what protocols, and how traffic volumes change over time — valuable both for baselining normal ICS behavior and detecting anomalous flows indicative of reconnaissance, lateral movement, or exfiltration.

### Conceptual Model: What Is a Flow?

**Key Points**

- A **flow** is a unidirectional sequence of packets sharing a common set of key fields, typically the standard 5-tuple: source IP, destination IP, source port, destination port, and protocol (plus, in many implementations, ingress interface and ToS/DSCP byte).
- Flow export protocols summarize each flow as a compact record (packet count, byte count, start/end timestamps, flags observed) rather than exporting every packet — dramatically reducing monitoring bandwidth and storage compared to full packet capture, while still preserving conversation-level visibility.
- This metadata-only approach means flow monitoring answers "who talked to whom, how much, and when" but not "what was said" — payload inspection requires full packet capture or a dedicated deep-packet-inspection (DPI) tool.

```mermaid
flowchart LR
    Sw[Switch/Router - Flow Exporter] -->|Flow Records UDP| Col[Flow Collector]
    Col --> An[Analysis Platform]
    An --> B[Baseline Traffic Profile]
    An --> D[Anomaly / Deviation Detection]
    An --> V[Bandwidth & Capacity Reporting]
```

### NetFlow

**Key Points**

- Originally developed by Cisco; **NetFlow v5** became the de facto industry baseline, with a fixed, non-extensible record format covering the standard 5-tuple plus interface and byte/packet counters.
- **NetFlow v9** introduced a **template-based** record format, allowing exporters to define custom field sets dynamically — the exporter sends a template describing the record structure before sending data records conforming to it, enabling vendor extensions (e.g., MPLS labels, IPv6 fields) without a new fixed protocol version.
- Transport is typically **UDP**, unidirectional and unacknowledged — like syslog over UDP, a lost export packet means lost flow visibility for that interval with no retransmission.
- **Sampling**: On high-throughput interfaces, exporting a record for every single flow can overwhelm both the exporter's CPU and the collector; many deployments use sampled NetFlow (e.g., 1-in-N packet sampling) to reduce load, trading some statistical precision for scalability — a consideration when precise flow counts matter for compliance or forensic purposes.

### sFlow

**Key Points**

- Developed as an industry-standard (not vendor-specific) alternative, defined in RFC 3176 and maintained by the sFlow.org consortium; widely implemented across multi-vendor switch silicon, including many industrial-grade Ethernet switches.
- Uses **statistical packet sampling** by design (not flow-record aggregation) — the switch forwards a sampled subset of raw packet headers (not just existing/completed flow summaries) to the collector, which performs flow reconstruction and analysis centrally.
- Also exports **counter samples** (interface statistics) at a separate, independent polling interval, combining traffic sampling and interface-counter telemetry in a single protocol.
- Because sampling happens in hardware at line rate on many switch ASICs, sFlow is often favored on high-speed aggregation switches where NetFlow's per-flow state tracking would impose unacceptable CPU/memory overhead.
- Trade-off: as a sampled technology by definition, sFlow does not guarantee capture of every flow — low-volume or short-duration flows (e.g., a single brief control-command exchange) may be statistically missed, which is a relevant consideration when monitoring for rare but security-significant events in ICS traffic.

### IPFIX (IP Flow Information Export)

**Key Points**

- **IPFIX** (RFC 7011 and related RFCs) is the IETF-standardized evolution of NetFlow v9's template-based architecture, intended as a vendor-neutral, extensible standard for flow export.
- Retains the template-record model from NetFlow v9 but formalizes the field-type registry (the **IANA IPFIX Information Elements registry**), allowing interoperable definition of custom fields across vendors without proprietary extensions.
- Supports both **UDP and TCP/SCTP** transport, with SCTP specifically recommended by the standard for more reliable delivery in environments where flow-record loss is unacceptable — a relevant option for ICS deployments where flow data feeds security monitoring or compliance evidence.
- Increasingly the preferred export format in newer industrial-grade switches and routers, given its IETF-standard status and extensibility compared to vendor-proprietary NetFlow versions.

### Comparative Summary

| Attribute | NetFlow (v5/v9) | sFlow | IPFIX |
| --- | --- | --- | --- |
| Origin | Cisco (v5 fixed, v9 template-based) | Industry consortium (sFlow.org) | IETF standard (RFC 7011) |
| Record basis | Aggregated flow summaries | Sampled raw packet headers + counters | Aggregated flow summaries (template-based) |
| Sampling | Optional (often used at scale) | Inherent/by design | Optional |
| Transport | UDP | UDP | UDP, TCP, or SCTP |
| Extensibility | v9 template-based; v5 fixed | Fixed structure per RFC 3176 | Fully extensible via IANA IE registry |
| Typical fit | Mid-size enterprise/router-heavy networks | High-speed switch fabrics, multi-vendor environments | Modern multi-vendor environments wanting standards compliance |

### Industrial Network Applications

**Key Points**

- **Asset communication baselining**: Flow data reveals which devices normally communicate with which (e.g., an HMI polling a specific set of PLCs on Modbus/TCP port 502) — establishing this baseline is a prerequisite for anomaly-based detection in OT environments.
- **Unexpected cross-zone traffic detection**: A flow record showing traffic from a Level 2 SCADA asset directly to an external internet address, or from an enterprise subnet directly into a Level 1 control network, is a strong indicator of either a segmentation failure or active compromise — exactly the kind of architecture validation finding described under security auditing and penetration testing practice.
- **Bandwidth and capacity planning**: On constrained industrial links (serial-to-Ethernet bridges, wireless backhaul), flow data identifies which applications or devices consume disproportionate bandwidth, supporting both troubleshooting and capacity upgrades.
- **Complementing passive protocol-aware monitoring**: While flow data does not decode industrial protocol payloads (e.g., specific Modbus function codes), it reliably flags *that* two hosts are communicating over a given port — useful as a lightweight first-pass detection layer before deeper protocol-aware tools are engaged.
- **Low intrusiveness**: Because flow export occurs passively from switch/router hardware already handling the traffic, deploying flow monitoring introduces no additional active probing of sensitive Level 0/1 devices — making it one of the lower-risk monitoring techniques to deploy on live OT networks compared to active scanning.

### Worked Example: Baseline Deviation Detection

**Example**

A flow collector ingests sFlow data from an aggregation switch serving a Level 2 SCADA VLAN.

1. **Baseline establishment**: Over a two-week period, the collector learns that the HMI (10.10.2.5) communicates only with five PLC addresses (10.10.1.10–14) on Modbus/TCP port 502, with average flow volume of roughly 50 KB per 5-minute interval.
2. **Deviation event**: A new flow appears from 10.10.2.5 to an address outside the previously observed PLC range, on port 443, with a sustained volume far exceeding the baseline.
3. **Correlation**: The analytics platform flags this as a deviation from established behavior and raises an alert, which the SOC correlates against centralized syslog data (per the centralized logging architecture) to determine whether the HMI initiated this connection legitimately (e.g., a scheduled software update check) or whether it indicates compromise.
4. **Outcome**: Flow data alone cannot confirm intent, but it reliably surfaces the anomaly for investigation — illustrating flow monitoring's role as a detection trigger rather than a standalone forensic tool.

### Conclusion

NetFlow, sFlow, and IPFIX each provide scalable, metadata-level visibility into network traffic patterns, differing primarily in their sampling philosophy (aggregated vs. statistically sampled), extensibility, and transport reliability. In industrial network monitoring, flow-based visibility complements SNMP's device-health polling and syslog's discrete event logging by revealing communication relationships and volumetric patterns across the network — a low-intrusiveness, passively collected data source well suited to both operational baselining and security anomaly detection within segmented Purdue Model architectures.

**Next Steps / Related Topics**

- SNMP Versions, MIBs, and Traps as a complementary device-health data source
- Syslog and Centralized Logging for event-level correlation alongside flow data
- Passive OT-aware deep packet inspection for protocol-level visibility (Modbus, DNP3, EtherNet/IP)
- Network segmentation validation using flow-based cross-zone traffic analysis
- Building traffic baselines for anomaly-based intrusion detection in ICS environments
- Security Auditing and Penetration Testing in ICS Environments (flow data as a passive reconnaissance input)