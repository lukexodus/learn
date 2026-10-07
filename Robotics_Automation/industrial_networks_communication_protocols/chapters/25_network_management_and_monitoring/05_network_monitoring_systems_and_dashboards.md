## Network Monitoring Systems and Dashboards


### Overview

A Network Monitoring System (NMS) is the platform that consolidates the data streams produced by the protocols covered elsewhere in this chapter — SNMP polling and traps, syslog events, NetFlow/sFlow/IPFIX flow records, and LLDP-derived topology — into a unified operational picture, typically surfaced through dashboards for human operators and alerting pipelines for automated response. In ICS environments, the NMS sits at the intersection of IT-style network observability and OT operational awareness, and its design must account for availability-first priorities, legacy device constraints, and the segmented Purdue Model architecture common to industrial networks.

### NMS Architecture

```mermaid
flowchart TD
    subgraph Collection Layer
        SNMP[SNMP Polling / Traps]
        SYS[Syslog Events]
        FLOW[NetFlow/sFlow/IPFIX]
        LLDP[LLDP Topology Data]
        PASS[Passive Protocol Monitoring - Modbus/DNP3/EtherNet-IP]
    end
    subgraph Processing Layer
        NORM[Normalization & Parsing]
        CORR[Correlation Engine]
        DB[(Time-Series / Event Database)]
    end
    subgraph Presentation Layer
        DASH[Dashboards]
        ALRT[Alerting & Notification]
        RPT[Reporting / Compliance Exports]
    end
    SNMP --> NORM
    SYS --> NORM
    FLOW --> NORM
    LLDP --> NORM
    PASS --> NORM
    NORM --> DB
    NORM --> CORR
    CORR --> ALRT
    DB --> DASH
    DB --> RPT
```

- **Collection layer**: Protocol-specific collectors ingest data from the techniques covered in this chapter — polling (SNMP), push-based events (syslog, SNMP traps), flow summaries (NetFlow/sFlow/IPFIX), and topology (LLDP) — along with, in mature OT deployments, passive protocol-aware sensors decoding Modbus, DNP3, or EtherNet/IP traffic directly.
- **Processing layer**: Raw data is normalized into a common schema, stored in a time-series or event database optimized for the query patterns dashboards require (time-range queries, aggregation, trend analysis), and evaluated by correlation rules.
- **Presentation layer**: Dashboards render current and historical state for human consumption; alerting pipelines push notifications (email, SMS, ticketing system integration) when correlation rules fire; reporting modules generate the evidentiary exports needed for regulatory compliance documentation.

### Core NMS Capabilities

**Key Points**

- **Availability monitoring**: Continuous device reachability checks (ICMP, SNMP polling) with configurable thresholds for declaring a device down, typically requiring multiple consecutive failures before alerting to avoid false positives from transient packet loss.
- **Performance monitoring**: Interface utilization, CPU/memory load, error/discard counters — trended over time to support both real-time troubleshooting and capacity planning.
- **Topology visualization**: Auto-generated network maps built from LLDP (and similar) discovery data, often overlaid with real-time status indicators (link up/down, utilization heat-mapping) directly on the topology diagram.
- **Alert correlation and deduplication**: Raw events from multiple sources are correlated to avoid alert storms — a single switch reboot might otherwise generate dozens of independent linkDown/linkUp traps and syslog entries across every connected neighbor, which a well-tuned correlation engine consolidates into one root-cause alert.
- **Historical trending and baselining**: Long-term data retention enables comparison against established baselines (as introduced under NetFlow/sFlow/IPFIX) to identify gradual degradation (e.g., slowly increasing interface errors) that single-point-in-time monitoring would miss.
- **Role-based dashboards**: Different stakeholders need different views — a control-room operator typically needs process-relevant network health (is the HMI-to-PLC path healthy?), while a SOC analyst needs security-relevant event correlation, and plant management needs compliance-oriented summary reporting.

### Dashboard Design Considerations for ICS Environments

**Key Points**

- **Operational relevance over data volume**: An effective OT dashboard surfaces the small number of metrics that matter to control-room decision-making (critical link status, redundancy path health) rather than overwhelming operators with the full breadth of IT-style network metrics.
- **Alarm fatigue mitigation**: Given the availability-first priority of OT environments, dashboards and alerting thresholds should be tuned to minimize false positives — an operator who is frequently alerted to non-actionable conditions will begin ignoring alerts, undermining the monitoring system's value during a genuine incident.
- **Segmentation-aware views**: Dashboards structured around the Purdue Model zones (Level 0/1 field devices, Level 2 supervisory, Level 3 operations, Industrial DMZ, Level 4/5 enterprise) help operators and analysts quickly localize where in the architecture an issue originates, reinforcing the zone/conduit mental model used throughout ICS security practice.
- **Redundancy and failover visibility**: Since many industrial networks rely on ring topologies or redundant paths for availability, dashboards should explicitly show redundancy state (e.g., "operating on backup path" as a distinct, visible condition) rather than only binary up/down status — a silently degraded redundant path is a latent single point of failure.
- **Read-only operational separation**: Dashboards intended for control-room situational awareness are typically deployed as read-only views, separate from the administrative NMS interface used for configuration changes, reducing the risk of accidental changes from an operational monitoring context.

### Alerting and Escalation Design

**Key Points**

- **Severity tiering**: Alerts are typically tiered (e.g., informational, warning, critical) with escalation paths matched to severity — a critical alert indicating loss of the primary control path warrants immediate notification through multiple channels, while an informational trend alert may only populate a daily summary report.
- **Correlation-driven suppression**: As introduced under centralized logging, correlating related events (e.g., a single upstream switch failure causing multiple downstream devices to report unreachable) prevents alert flooding and helps responders identify root cause faster than wading through dozens of independently generated alerts.
- **Integration with incident response workflows**: Mature NMS deployments integrate with ticketing/case-management systems, automatically opening a tracked incident record when a critical alert fires — supporting the documentation trail needed for both internal post-incident review and external regulatory reporting obligations (e.g., NERC CIP-008, NIS2 notification timelines).
- **On-call and escalation chains**: Alerts unacknowledged within a defined window typically escalate to a secondary responder or broader distribution list, ensuring critical conditions are not missed due to a single unavailable on-call individual.

### NMS Placement in the Purdue Model

```mermaid
flowchart TD
    L45["Level 4/5 Enterprise"] -->|Reporting/Compliance Data| DMZ
    DMZ["Industrial DMZ - NMS/SIEM Platform typically resides here"]
    L3["Level 3 Operations"] -->|SNMP/Syslog/Flow| DMZ
    L2["Level 2 Supervisory/SCADA"] -->|SNMP/Syslog/Flow| L3
    L1["Level 1 Control - PLCs/RTUs"] -->|Limited telemetry| L2
```

- The central NMS/SIEM platform is commonly deployed within the **Industrial DMZ** or at Level 3, positioned to receive monitoring data flowing up from Level 1/2 devices while remaining isolated from direct enterprise (Level 4/5) network exposure — consistent with the segmentation principles validated during architecture review in a security audit.
- Where a unidirectional gateway separates OT from IT, monitoring data typically flows outward only (OT → IT-hosted dashboard/reporting layer), meaning interactive dashboard access for enterprise users is usually served from a replica or reporting layer on the IT side rather than requiring direct inbound access into the OT network.

### Common NMS Platform Categories

| Category | Example Approach | Fit for ICS |
| --- | --- | --- |
| Open-source general-purpose NMS | LibreNMS, Zabbix, Nagios | Flexible, cost-effective; requires manual tuning for OT-specific protocols and dashboards |
| Commercial enterprise NMS | SolarWinds, PRTG, ManageEngine | Mature dashboarding and alerting; typically IT-oriented by default, needs OT customization |
| OT-specialized visibility platforms | Claroty, Nozomi Networks, Dragos | Purpose-built for ICS protocol awareness (Modbus, DNP3, etc.), asset inventory, and Purdue-model-aware dashboards |
| SIEM platforms | Splunk, Elastic Stack, QRadar | Strong correlation/analytics; often paired with an OT-specialized sensor layer for protocol decoding |

[Unverified] Specific product capabilities and OT-protocol support vary by vendor and release; selection should be validated against current vendor documentation and, where possible, a proof-of-concept against the organization's actual device mix before procurement.

### Worked Example: Building a Control-Room Dashboard

**Example**

A plant deploys a dashboard for control-room operators covering a Level 2 SCADA network segment:

1. **Metric selection**: The team limits the primary view to five indicators — primary/backup WAN link status, redundant ring topology state, HMI-to-historian connectivity, and aggregate interface error rate across Level 2 switches — deliberately excluding lower-priority IT-style metrics (e.g., detailed per-port VLAN statistics) that would clutter the operator view.
2. **Threshold tuning**: Interface error-rate alerting is tuned against a two-week historical baseline (drawing on the trending capability described above) rather than a generic vendor-default threshold, reducing false positives from normal background noise on older industrial-grade cabling.
3. **Escalation integration**: A critical alert (e.g., both primary and backup WAN paths down simultaneously) is configured to page the on-call network engineer directly, bypassing the standard ticketing queue given the operational severity.
4. **Outcome**: The resulting dashboard gives operators immediate, low-noise situational awareness of network health directly relevant to process continuity, while full diagnostic detail remains available to network engineering staff through the underlying NMS's deeper views.

### Conclusion

Network Monitoring Systems and their dashboards serve as the integration point for the full set of visibility protocols covered in this chapter — SNMP, syslog, flow export, and LLDP topology discovery — transforming distributed, protocol-specific data into actionable situational awareness. Effective ICS-oriented NMS and dashboard design prioritizes operational relevance and alarm-fatigue mitigation over raw data volume, aligns its views with the Purdue Model's zone structure, and integrates tightly with incident response and regulatory reporting workflows to support both day-to-day operations and compliance obligations.

**Next Steps / Related Topics**

- SNMP Versions, MIBs, and Traps as a primary NMS data source
- Syslog and Centralized Logging for event correlation within the NMS platform
- NetFlow, sFlow, and IPFIX for traffic-pattern dashboards and anomaly baselining
- LLDP and Topology Discovery as the basis for automated network mapping
- Passive OT protocol-aware monitoring (Modbus, DNP3, EtherNet/IP) as a deeper visibility layer
- Security Auditing and Penetration Testing in ICS Environments (NMS data as an audit and detection input)