## LLDP and Topology Discovery

### Overview

Link Layer Discovery Protocol (LLDP) is a vendor-neutral, Layer 2 protocol that enables network devices to advertise their identity, capabilities, and neighbor relationships to directly connected devices. In industrial networks, LLDP-based topology discovery provides the foundation for automated network mapping, asset inventory validation, and detecting unauthorized device connections — capabilities that are particularly valuable in ICS environments where manual topology documentation often drifts out of sync with physical reality over time.

### LLDP Protocol Fundamentals

**Key Points**

- Standardized by IEEE as **802.1AB**, LLDP operates at Layer 2 and is advertised via periodic multicast frames sent to a reserved destination MAC address, received and processed only by directly connected (one-hop) neighbors — it does not traverse routers.
- Unlike proprietary discovery protocols tied to a single vendor's equipment, LLDP's vendor-neutral design makes it the preferred choice in multi-vendor industrial networks combining switches, gateways, and end devices from different manufacturers.
- Information is structured as **TLVs (Type-Length-Value)** units within each LLDP frame; a device inspecting a neighbor's advertisement parses these TLVs to populate its local neighbor table.
- LLDP is **one-way advertisement**, not a query/response protocol — each device periodically transmits its own information regardless of whether a neighbor is listening, and separately listens for and stores neighbors' advertisements.

### Core and Optional TLVs

| TLV Type | Content | Purpose |
| --- | --- | --- |
| Chassis ID | Unique identifier for the transmitting device (e.g., MAC address) | Device identity |
| Port ID | Identifier of the specific port the frame was sent from | Port-level topology mapping |
| Time to Live (TTL) | Validity duration of the advertisement | Neighbor table aging |
| Port Description | Human-readable port label | Operational context |
| System Name | Configured hostname of the device | Readable identification |
| System Description | Device model/firmware/OS details | Asset inventory enrichment |
| System Capabilities | Advertised device role (bridge, router, WLAN AP, etc.) | Device-type classification |
| Management Address | IP address for management access (e.g., SNMP) | Links topology data to management/monitoring systems |

- **Organizationally Specific TLVs** extend the base standard: **LLDP-MED** (Media Endpoint Discovery, ANSI/TIA-1057) adds VoIP-specific extensions (less relevant to ICS), while vendors define proprietary TLVs for device-specific attributes (e.g., redundancy-ring role on an industrial Ethernet switch).

### Topology Discovery Process

```mermaid
sequenceDiagram
    participant SwA as Switch A
    participant SwB as Switch B
    SwA->>SwB: LLDP frame (Chassis ID, Port ID, System Name, TTL)
    SwB->>SwA: LLDP frame (Chassis ID, Port ID, System Name, TTL)
    Note over SwA,SwB: Each stores neighbor info in local LLDP neighbor table
    SwA->>NMS: SNMP query of LLDP-MIB (lldpRemTable)
    SwB->>NMS: SNMP query of LLDP-MIB (lldpRemTable)
    Note over NMS: Aggregates per-device neighbor tables into full topology map
```

- Each device maintains a local **LLDP neighbor table**, refreshed as advertisements arrive and aged out based on the TTL value if a neighbor stops transmitting (e.g., due to a link failure or device removal).
- A **Network Management Station (NMS)** typically polls each device's LLDP neighbor table — commonly via SNMP against the standardized **LLDP-MIB** (RFC-aligned, covering `lldpRemTable` and related objects, building on the SNMP mechanisms covered under SNMP Versions, MIBs, and Traps) — and stitches together the individual one-hop relationships into a complete, multi-hop network topology map.
- Because each switch only knows its immediate neighbors, the NMS performs the graph-assembly work: correlating Switch A's "connected to Switch B on port 3" with Switch B's "connected to Switch A on port 7" to construct the full link-level topology.

### Applications in ICS Environments

**Key Points**

- **Automated asset inventory validation**: Comparing the LLDP-discovered topology against documented network diagrams and engineering drawings surfaces discrepancies — undocumented switches, incorrect port mappings, or devices moved without updating records — a common finding during the architecture review phase of an ICS security audit.
- **Rogue device detection**: An unexpected new Chassis ID appearing on a previously single-device switch port, or a System Description indicating an unauthorized device type, can indicate an unapproved device connection — particularly relevant on a factory floor where physical access to network drops may be less controlled than in a data center.
- **Segmentation validation support**: While LLDP itself does not cross Layer 3 boundaries, topology maps built from LLDP data at each segment help confirm that physical cabling matches the intended zone/conduit segmentation design, complementing the logical (firewall rule-based) segmentation review.
- **Redundancy and ring-topology verification**: Many industrial Ethernet switches use ring-based redundancy protocols (e.g., Rapid Spanning Tree variants, or vendor-proprietary ring protocols); LLDP-derived topology mapping helps confirm that ring membership and redundant paths are configured as designed, which is operationally important for availability-first OT networks.
- **Change detection over time**: Periodic automated topology polling allows comparison against a known-good baseline, flagging unexpected link additions/removals as a signal worth investigating — whether from legitimate maintenance activity or unauthorized network changes.

### Security Considerations

**Key Points**

- **LLDP carries no authentication** in its base specification — any device on a shared segment can transmit LLDP frames, meaning a malicious or misconfigured device could advertise false information to pollute a neighbor table or masquerade as a different, more trusted device type.
- **Information disclosure risk**: Because LLDP advertisements include system descriptions, firmware details, and management IP addresses, enabling LLDP on untrusted or externally-facing ports can leak reconnaissance-useful information to an attacker with physical or logical access to that segment.
- **Hardening practice**: Many hardening guides recommend disabling LLDP transmission (while optionally retaining reception for topology-mapping purposes) on ports facing untrusted zones or end-device connections where neighbor discovery provides no operational value, limiting LLDP to inter-switch uplinks where topology mapping is actually needed.
- **Passive discovery alternative**: Where active LLDP transmission is restricted for security reasons, passive monitoring tools can still capture and parse LLDP frames traversing a SPAN/mirror port without the monitoring device itself transmitting advertisements — consistent with the passive-first reconnaissance approach favored during live-network security assessments.

### CDP and Other Discovery Protocols (Brief Comparison)

| Protocol | Scope | Vendor | ICS Relevance |
| --- | --- | --- | --- |
| LLDP (802.1AB) | Vendor-neutral | Industry standard | Preferred in multi-vendor ICS networks |
| CDP (Cisco Discovery Protocol) | Cisco-proprietary | Cisco | Relevant only in Cisco-homogeneous segments |
| FDP (Foundry Discovery Protocol) | Vendor-proprietary | Legacy Foundry/Brocade | Rare in modern ICS deployments |

[Inference] LLDP's vendor-neutral status is the primary reason it has become the practical default for topology discovery in industrial networks, which frequently combine switches, gateways, and other infrastructure from multiple manufacturers within a single plant — a scenario where a single-vendor proprietary protocol would leave visibility gaps at vendor boundaries.

### Worked Example: Detecting an Unauthorized Device via LLDP

**Example**

During a routine automated topology poll, an NMS compares the current LLDP-derived neighbor table against the prior week's baseline for a Level 2 SCADA switch:

1. **Baseline**: Port 14 on the switch was previously connected only to a documented engineering laptop (Chassis ID matching the known asset's MAC, System Description matching the approved OS build).
2. **Current poll**: Port 14 now reports a different Chassis ID and a System Description indicating an unrecognized device type.
3. **Correlation**: The topology-change alert is cross-referenced against the centralized logging platform for any corresponding authentication or DHCP lease events on that port around the same timestamp.
4. **Outcome**: If no authorized change-control record exists for this port, the finding is escalated as a potential unauthorized physical connection — illustrating LLDP topology monitoring's value as a detection layer for the kind of segmentation and access-control gaps that formal security audits also target.

### Conclusion

LLDP provides a standards-based, vendor-neutral mechanism for Layer 2 neighbor discovery that, when aggregated by a central NMS, produces an automated and continuously verifiable network topology map. In industrial environments, this capability supports asset inventory accuracy, rogue-device detection, and segmentation validation — but because LLDP carries no built-in authentication, it must be deployed thoughtfully, typically restricted to trusted inter-switch links and treated as informational rather than authoritative for security-critical decisions without corroborating evidence from other monitoring layers.

**Next Steps / Related Topics**

- SNMP Versions, MIBs, and Traps (the typical transport for polling LLDP neighbor tables via LLDP-MIB)
- Syslog and Centralized Logging for correlating topology-change alerts with authentication events
- NetFlow, sFlow, and IPFIX for traffic-pattern visibility complementing LLDP's link-level topology data
- Industrial Ethernet ring redundancy protocols (RSTP variants, vendor-proprietary ring protocols)
- Security Auditing and Penetration Testing in ICS Environments (topology validation as an audit methodology step)
- Network Access Control (NAC) and port security for mitigating unauthorized device connections