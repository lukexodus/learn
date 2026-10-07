## IEC 62443-3-3 System Security Requirements and Security Levels

### Overview

IEC 62443-3-3 specifies detailed technical **System Requirements (SRs)** that an Industrial Automation and Control System must satisfy to achieve a given target Security Level, organized under seven **Foundational Requirements (FRs)**. It is the technical core of the "System" category within IEC 62443, consuming the zone/conduit model and SL-Target assignments produced by IEC 62443-3-2 and translating them into concrete, verifiable control requirements applied at the system (not individual component) level.

### Position Within the IEC 62443 Series

**Key Points**

- 62443-3-3 operates at the **system level** — a zone comprising multiple components (PLCs, HMIs, network infrastructure, engineering workstations) considered as an integrated whole
- This distinguishes it from IEC 62443-4-2, which specifies analogous technical requirements at the **individual component level** — a system can meet its SL-Target through some combination of native component capability (per 4-2) and system-level architectural/compensating controls (per 3-3), even where no single component alone satisfies the full requirement
- Each System Requirement (SR) typically includes **Requirement Enhancements (REs)** — additional, more stringent sub-requirements that apply at higher target Security Levels

```mermaid
flowchart TD
    ZC["62443-3-2 (svg_diagram)<br/>Zone/Conduit Model + SL-Targets"]
    SR["62443-3-3<br/>System Requirements (FR1–FR7)<br/>+ Requirement Enhancements"]
    COMP["62443-4-2<br/>Component Technical Requirements"]

    ZC --> SR
    SR -.satisfied via.-> COMP
    SR -.satisfied via.-> ARCH["Architectural / Compensating Controls"]
```

### The Seven Foundational Requirements (FR1–FR7)

```mermaid
flowchart LR
    FR1["FR1 (svg_diagram)<br/>Identification &<br/>Authentication Control"]
    FR2["FR2<br/>Use Control"]
    FR3["FR3<br/>System Integrity"]
    FR4["FR4<br/>Data Confidentiality"]
    FR5["FR5<br/>Restricted Data Flow"]
    FR6["FR6<br/>Timely Response<br/>to Events"]
    FR7["FR7<br/>Resource<br/>Availability"]

    FR1 --> FR2 --> FR3 --> FR4 --> FR5 --> FR6 --> FR7
```

#### FR1 — Identification and Authentication Control (IAC)

- Requires identification and authentication of all human users, software processes, and devices attempting to access the system
- Includes requirements for account management, identifier management, authenticator management (passwords, certificates, tokens), and — at higher SLs — multi-factor authentication for remote/wireless access and for access to safety-relevant functions
- Addresses both **human user authentication** and **device-to-device authentication**, reflecting the reality that IACS communication often occurs between automated components without direct human involvement

#### FR2 — Use Control (UC)

- Requires enforcement of authorization once a user/process/device has been authenticated — i.e., ensuring identified entities can only perform actions they are permitted to perform
- Encompasses authorization enforcement, role-based access control, session locks, remote access control, and audit logging of security-relevant events
- Higher SLs introduce requirements such as dual-approval for critical operations and more granular least-privilege enforcement

#### FR3 — System Integrity (SI)

- Requires protection of system and information integrity against unauthorized manipulation
- Includes communication integrity (detecting/preventing tampering with data in transit), malicious code protection, software/firmware integrity verification, and input validation
- At higher SLs, includes requirements for cryptographic integrity protection of critical communication and for integrity of the audit log itself

#### FR4 — Data Confidentiality (DC)

- Requires protection of information confidentiality, both at rest and in transit, against unauthorized disclosure
- Notably, this FR is often the **lowest-priority** in OT risk contexts relative to IT, given the general "AIC over CIA" priority inversion in industrial environments — but it is not absent, particularly for engineering configuration data, control logic (intellectual property), and credentials
- Includes requirements for use of cryptography and for purging of information from systems/media no longer in use

#### FR5 — Restricted Data Flow (RDF)

- Requires segmentation of the control system into zones and conduits (directly operationalizing the 62443-3-2 model) and enforcement of restrictions on data flow between them
- Includes requirements for boundary protection (firewalls, unidirectional gateways), general-purpose network segregation from control-system networks, and — at higher SLs — application-layer filtering aware of industrial protocols (Modbus, DNP3, EtherNet/IP) rather than simple port/IP filtering

#### FR6 — Timely Response to Events (TRE)

- Requires the capability to detect, log, report, and respond to security events in a timely manner
- Includes audit log generation and centralized collection, continuous monitoring capability, and — at higher SLs — automated response mechanisms and integration with a broader incident response process
- Directly connects to the operational monitoring/detection capabilities expected under organizational standards like IEC 62443-2-1's CSMS and regulatory mandates like TSA's continuous monitoring requirements

#### FR7 — Resource Availability (RA)

- Requires the system to maintain essential functions during adverse conditions, including denial-of-service conditions, degraded operation, and recovery from disruption
- Includes requirements for backup/restore capability, resource management to prevent exhaustion (e.g., rate limiting to prevent a flood of requests from degrading control-system performance), and emergency power/network resilience considerations
- This FR most directly reflects OT's availability-first priority — a control system that fails safe/available under attack pressure is often more critical than one that maintains data confidentiality but halts operation

### Security Levels Applied to System Requirements

Each SR is typically defined with a baseline requirement and Requirement Enhancements (REs) that layer on additional controls as the target Security Level increases:

| SL-T | General Characterization Applied to SRs |
| --- | --- |
| SL 1 | Baseline SR only — protects against casual/coincidental violation |
| SL 2 | SR + limited REs — protects against intentional violation using simple means |
| SL 3 | SR + additional REs — protects against sophisticated, moderately-resourced attackers |
| SL 4 | SR + full REs — protects against sophisticated, well-resourced, highly motivated attackers |

**Example**

FR1 (Identification and Authentication Control) illustrating SL-driven enhancement:

- **SL 1:** Unique identification and authentication of human users
- **SL 2:** Adds password complexity/lifecycle requirements and identifier reuse prevention
- **SL 3:** Adds multi-factor authentication for access to critical functions
- **SL 4:** Adds multi-factor authentication for all human user access and stronger cryptographic authenticator requirements

[Inference] Exact RE thresholds per SL for each specific SR are defined in the standard's detailed requirement tables; practitioners implementing a compliance program should consult the current published edition directly, as the precise mapping of individual REs to SL tiers is granular and subject to editorial refinement across revisions.

### Achieving SL-Target Through System Design

**Key Points**

- SL-Achieved for a zone is determined by the combined effect of component capabilities (SL-C, per 62443-4-2) and system/architectural measures (per 62443-3-3) — a zone containing components individually rated below the target SL can still achieve the target through compensating architectural controls (e.g., stronger network isolation compensating for a legacy PLC's lack of native authentication)
- Conversely, high-SL-capable components deployed in a poorly architected system (flat network, no monitoring) will not automatically achieve a high SL-Achieved — the system-level implementation governs actual achieved protection, not merely the sum of component ratings

```mermaid
flowchart TD
    COMP_CAP["Component SL-Capability (svg_diagram)<br/>(per 62443-4-2)"]
    SYS_ARCH["System Architecture &<br/>Compensating Controls<br/>(per 62443-3-3)"]
    ACHIEVED["SL-Achieved<br/>(actual protection level)"]

    COMP_CAP --> ACHIEVED
    SYS_ARCH --> ACHIEVED
```

### Practical Implementation Example

**Output**

Simplified FR-to-control mapping for a Basic Process Control System zone with SL-Target = 2:

| FR | Control Implemented |
| --- | --- |
| FR1 | Unique user accounts on HMI/engineering workstations; role-based accounts on PLCs where supported |
| FR2 | Role-based access control distinguishing operator/engineer/administrator functions |
| FR3 | Antivirus/allowlisting on Windows-based engineering workstations; firmware integrity checks where supported |
| FR4 | Encrypted storage of engineering project files containing credentials |
| FR5 | Industrial firewall enforcing protocol-aware filtering at zone boundary; segregation from enterprise IT |
| FR6 | Centralized logging of authentication events and configuration changes to a security monitoring platform |
| FR7 | Redundant PLC/network paths; documented backup and restore procedure for control logic |

### Relationship to Other Standards

- **IEC 62443-4-2:** provides the component-level technical requirement counterpart — 62443-3-3's SRs are frequently satisfied in practice by procuring components already certified against 4-2 at the appropriate capability level, reducing the system integrator's burden of building compensating controls from scratch
- **NIST SP 800-53 (ICS overlays):** conceptually maps to similar control families (identification/authentication, access control, system integrity), though NIST's structure is organized by control family rather than by the FR/SL matrix model
- **NERC CIP-005/007:** Electronic Security Perimeter (CIP-005) and System Security Management (CIP-007) requirements substantially overlap with FR5 (Restricted Data Flow) and FR1/FR2/FR3 respectively, though NERC CIP mandates specific compliance evidence and audit cycles that 62443-3-3 itself does not prescribe

### Conclusion

IEC 62443-3-3 provides the detailed technical backbone translating the risk-driven zone/conduit model and Security Level targets from IEC 62443-3-2 into concrete, testable system requirements across seven Foundational Requirement domains. Its layered SL/RE structure allows asset owners and integrators to scale technical rigor proportionally to actual risk — applying stronger authentication, integrity, and data-flow controls to the highest-consequence zones while avoiding unnecessary control overhead elsewhere — and its explicit distinction between component capability and system-achieved security level reflects the practical reality that overall OT system security emerges from the combination of component selection and architectural design, not from either alone.

**Related Topics**

- IEC 62443-4-2 Component Technical Security Requirements
- Requirement Enhancements (REs) Detailed Mapping per Security Level
- Industrial Protocol-Aware Firewalling for FR5 Restricted Data Flow
- Compensating Controls for Legacy Components Below Target SL-Capability
- Centralized OT Security Monitoring Architectures (FR6 Implementation)
- Mapping IEC 62443-3-3 FRs to NIST SP 800-53 ICS Overlay Control Families
- Backup and Recovery Design for Resource Availability (FR7) Compliance