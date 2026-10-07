## Firewall Design for Control Networks

### Overview

Firewall design for control networks addresses the specific technical and operational requirements that distinguish industrial firewall deployment from conventional IT firewall practice. While the underlying concept — enforcing traffic policy at a network boundary — is shared with IT, control network firewalls must accommodate industrial protocol awareness, deterministic real-time traffic patterns, fail-safe behavior expectations, and rule-change processes compatible with change-controlled OT environments, making naive application of generic IT firewall configuration practice inadequate or even hazardous in this context.

### Why Generic IT Firewall Practice Is Insufficient

**Key Points**

- Standard IT firewalls typically filter at IP address, port, and general application-layer level; industrial control traffic requires filtering awareness of **function codes within industrial protocols** — for example, distinguishing a benign Modbus "read holding register" request from a potentially dangerous "write single coil" command, both of which may traverse the same IP/port pair
- IT firewall fail-safe behavior commonly defaults to **fail-closed** (block traffic on failure/uncertainty) — appropriate for IT confidentiality-focused environments, but potentially dangerous in OT where blocking legitimate control traffic during a firewall fault could itself cause a safety or availability incident; industrial firewall deployment must deliberately consider fail-open versus fail-closed behavior per zone, informed by the specific safety and availability consequences of each
- Rule changes on control network firewalls typically require the same change-management rigor (testing, scheduled windows, engineering sign-off) applied to any other OT configuration change — ad hoc firewall rule modification, common in IT operations, is generally unacceptable practice in OT given the potential for unintended control traffic disruption

### Firewall Placement Within the Zone/Conduit Architecture

```mermaid
flowchart TD
    L4["Enterprise IT (svg_diagram)<br/>(Level 4/5)"]
    FW1["Firewall Pair<br/>(IT-DMZ boundary)"]
    DMZ["Industrial DMZ<br/>(Level 3.5)"]
    FW2["Industrial Firewall<br/>(DMZ-OT boundary)"]
    L3["Site Operations<br/>(Level 3)"]
    FW3["Industrial Firewall<br/>(Protocol-aware)"]
    L2["Supervisory Control<br/>(Level 2)"]
    FW4["Firewall / Unidirectional Gateway<br/>(Safety boundary)"]
    SIS["Safety Instrumented<br/>System Zone"]

    L4 --> FW1 --> DMZ --> FW2 --> L3 --> FW3 --> L2 --> FW4 --> SIS
```

- Firewalls sit at every defined conduit boundary between zones, with the specific technology and rule sophistication scaled to that conduit's assigned SL-Target — a boundary between the enterprise network and the DMZ typically employs a standard next-generation firewall, while boundaries closer to the process (Level 2/1 and safety zones) increasingly require industrial-protocol-aware inspection

### Firewall Rule Design Principles for Control Networks

#### Default-Deny as the Baseline Posture

**Key Points**

- The foundational rule design principle: explicitly permit only known-necessary traffic flows, denying everything else by default — reflecting the general least-privilege/least-functionality principle applied at the network layer
- In OT specifically, this requires close collaboration with process engineering to correctly enumerate every legitimate traffic flow before implementing default-deny, since incompletely understood control traffic patterns can result in unintended blocking of legitimate, safety-relevant communication if the permit list is built on an incomplete picture

#### Protocol-Aware / Deep Packet Inspection Rules

- Beyond simple IP/port filtering, industrial firewalls capable of parsing Modbus, DNP3, EtherNet/IP, PROFINET, and IEC 61850/60870-5-104 allow rules specified at the function-code or command level
- **Example rule concepts:**
  - Permit Modbus TCP read-only function codes (Read Coils, Read Holding Registers) from a historian server to a PLC, while denying write function codes (Write Single Coil, Write Multiple Registers) from that same source
  - Permit DNP3 traffic only from specifically whitelisted master station IP addresses, denying all other sources regardless of protocol validity
  - Enforce that EtherNet/IP explicit messaging is restricted to specific, pre-approved engineering workstation IPs, while implicit (I/O) messaging is permitted more broadly within the process control zone

#### Directionality and Asymmetric Rules

- Rules are frequently asymmetric by design — permitting a broader set of read/status/reporting traffic to flow "up" the architecture (toward historians, business systems) while tightly restricting or entirely denying command/write traffic flowing "down" toward the process from higher levels
- This directly reflects the general OT security principle that data can often safely flow outward for visibility purposes, while control/command capability flowing inward carries substantially higher risk and should be minimized or eliminated at the boundary

### Fail-Open vs. Fail-Closed Configuration

**Key Points**

This is one of the most consequential and OT-specific firewall design decisions, requiring explicit engineering and safety input rather than defaulting to generic IT convention:

| Firewall Failure Mode | Effect | Appropriate Context |
| --- | --- | --- |
| Fail-Closed | All traffic blocked on device failure | Boundaries where blocking traffic is safer than allowing unfiltered traffic (e.g., IT/OT boundary — losing enterprise connectivity is acceptable) |
| Fail-Open | Traffic passes unfiltered on device failure | Boundaries where losing control traffic entirely could itself cause an unsafe or availability-critical condition (evaluated carefully, often paired with independent physical/procedural safeguards) |

[Inference] Fail-open configurations are generally applied cautiously and selectively, typically reserved for conduits where continued (even unfiltered) traffic flow is judged less risky than a sudden loss of control communication, and are usually paired with compensating detective controls (monitoring, alerting) to flag the failure condition immediately for engineering response, rather than being treated as a substitute for underlying firewall reliability.

### High Availability and Redundancy Considerations

- Given OT's availability-first priority, firewalls protecting critical conduits (particularly the IT/OT DMZ boundary and safety zone boundaries) are frequently deployed in **redundant, active-passive or active-active pairs**, ensuring a single device failure does not create either an unintended traffic gap or an unintended fail-open/fail-closed condition
- Redundancy design must itself be tested — a common gap is deploying redundant firewall hardware without validating actual failover behavior under realistic conditions, discovering gaps only during an actual failure event

### Change Management for Firewall Rule Modifications

```mermaid
flowchart TD
    REQ["Rule Change (svg_diagram)<br/>Requested"]
    ENG["Engineering Review<br/>(process impact assessment)"]
    TEST["Test in Non-Production<br/>Environment"]
    APPROVE["Change Control<br/>Approval"]
    WINDOW["Implement in<br/>Scheduled Window"]
    VALIDATE["Post-Change<br/>Validation"]

    REQ --> ENG --> TEST --> APPROVE --> WINDOW --> VALIDATE
```

- Every proposed firewall rule change should be evaluated for potential impact on legitimate control traffic before implementation, ideally validated in a representative test environment rather than directly against production
- Implementation is scheduled within a planned maintenance window with rollback capability, mirroring the general OT change-management discipline applied to any other control-system configuration change
- Post-change validation confirms the intended traffic flows continue to function correctly and unintended flows remain blocked — an omitted step that has historically caused unplanned outages when a rule change inadvertently blocked a legitimate but insufficiently documented control communication path

### Logging and Monitoring Integration

- Firewall logs (permitted and, particularly, denied traffic) feed into the broader continuous monitoring capability required under IEC 62443-3-3 FR6 (Timely Response to Events), providing visibility into both normal operational patterns and potential reconnaissance/attack activity attempting to traverse zone boundaries
- Denied-traffic logging is particularly valuable for detecting **misconfigured legitimate systems** (a device attempting traffic that was never actually authorized, suggesting a configuration error rather than malicious activity) as well as genuine intrusion attempts, meaning firewall logs serve both security and operational troubleshooting functions

### Practical Example

**Example**

A simplified firewall rule set for the boundary between a Basic Process Control zone and its historian/DMZ conduit:

| Rule | Source | Destination | Protocol/Port | Action |
| --- | --- | --- | --- | --- |
| 1 | PLC Zone (10.10.1.0/24) | Historian (10.10.50.10) | Modbus TCP 502, Read function codes only | Permit |
| 2 | Historian (10.10.50.10) | PLC Zone (10.10.1.0/24) | Any | Deny |
| 3 | Engineering Workstation (10.10.1.50) | PLC Zone (10.10.1.0/24) | EtherNet/IP explicit messaging | Permit (specific host only) |
| 4 | Any | Any | Any | Deny (default-deny baseline) |

This rule set enforces one-directional data flow (Rule 1 permits reads out to the historian; Rule 2 explicitly denies any traffic in the reverse direction), restricts configuration/write capability to a single known engineering host (Rule 3), and defaults to deny for anything not explicitly enumerated (Rule 4).

### Relationship to Standards

- **IEC 62443-3-3 FR5 (Restricted Data Flow):** firewall deployment is the primary technical mechanism satisfying this Foundational Requirement, with specific rule sophistication expected to scale with the conduit's SL-Target
- **NERC CIP-005:** requires Electronic Access Points at Electronic Security Perimeter boundaries, with firewalls serving as the typical technical implementation of this requirement for High/Medium impact BES Cyber Systems
- **TSA Pipeline/Rail Security Directives:** Section III.B (network segmentation policies and controls) is directly implemented through firewall deployment at defined zone boundaries

### Common Pitfalls

- Deploying a generic IT next-generation firewall without industrial protocol support at a boundary where function-code-level filtering is actually required, resulting in only coarse IP/port-level protection insufficient for the zone's actual risk profile
- Failing to explicitly evaluate and document fail-open versus fail-closed behavior per conduit, defaulting instead to whatever the device's factory default happens to be
- Treating firewall rule changes with the same informal, rapid-iteration process common in IT operations, risking unintended disruption to real-time control traffic
- Neglecting to test redundant firewall failover behavior under realistic conditions before relying on it during an actual incident
- Building an initially incomplete permit list under a default-deny posture without sufficient process-engineering input, resulting in unintended blocking of legitimate but under-documented control traffic

### Conclusion

Firewall design for control networks requires substantially more than transplanting generic IT firewall practice into an OT context — it demands industrial protocol awareness for meaningful function-code-level filtering, deliberate and carefully justified fail-open/fail-closed decisions informed by safety and availability consequence, change-controlled rule modification processes aligned with broader OT change management discipline, and redundancy architectures validated through actual failover testing. Properly designed, firewalls serve as the primary technical mechanism realizing the Restricted Data Flow requirements at the heart of the zone/conduit segmentation model, directly translating architectural intent into enforced network reality.

**Related Topics**

- Implementing Zones and Conduits (Architectural Context for Firewall Placement)
- IEC 62443-3-3 FR5 Restricted Data Flow Requirements
- Industrial Protocol Deep Packet Inspection Techniques (Modbus, DNP3, EtherNet/IP)
- Fail-Open vs. Fail-Closed Design Decisions in Safety-Relevant Conduits
- Change Management Processes for OT Network Configuration
- NERC CIP-005 Electronic Security Perimeter and Electronic Access Point Requirements
- Firewall High Availability and Failover Testing Methodologies