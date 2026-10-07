## IEC 62443-4-2 Component Technical Security Requirements

### Overview

IEC 62443-4-2 specifies technical security requirements for individual IACS **components**, providing the component-level counterpart to IEC 62443-3-3's system-level requirements. Where 62443-3-3 assesses a zone as an integrated whole, 62443-4-2 defines what an individual product — a PLC, HMI, network device, embedded controller, or software application — must technically support to claim a given Security Level Capability (SL-C). It is the standard vendors reference when designing products intended for use in IEC 62443-conformant IACS deployments, and the standard system integrators and asset owners reference when selecting components for a given zone's SL-Target.

### Position Within the IEC 62443 Series

**Key Points**

- 62443-4-2 operates at the **component level**, in contrast to 62443-3-3's **system level** — the distinction matters because a single component's capability is necessary but not sufficient for a system to achieve its target Security Level; system architecture and compensating controls (per 3-3) also contribute
- Component types are further subdivided by the standard into distinct categories, each with tailored requirement sets, since a network switch, an embedded PLC, a software application, and a host device have meaningfully different attack surfaces and technical constraints
- 62443-4-2 requirements mirror the same **seven Foundational Requirements (FR1–FR7)** structure used in 62443-3-3, applied at component granularity — this consistent FR taxonomy across system and component standards is what allows the two levels to compose coherently

```mermaid
flowchart TD
    FR["Seven Foundational Requirements (svg_diagram)<br/>(FR1–FR7, shared taxonomy)"]
    SYS["62443-3-3<br/>Applied at System Level"]
    COMP["62443-4-2<br/>Applied at Component Level"]

    FR --> SYS
    FR --> COMP
    SYS -.composed from.-> COMP
```

### Component Type Categories

IEC 62443-4-2 defines requirements differentiated across four component types, recognizing that generic technical requirements do not map uniformly onto every kind of IACS component:

```mermaid
flowchart LR
    SW["Software Application (svg_diagram)<br/>(SAR)"]
    EDR["Embedded Device<br/>(EDR)"]
    HDR["Host Device<br/>(HDR)"]
    NDR["Network Device<br/>(NDR)"]
```

- **Software Application Requirements (SAR):** applications running on a general-purpose OS — SCADA/HMI software, engineering tools, historians
- **Embedded Device Requirements (EDR):** purpose-built devices with limited general-purpose computing capability — PLCs, RTUs, protection relays, sensors/actuators with embedded firmware
- **Host Device Requirements (HDR):** general-purpose computing platforms hosting IACS functions — engineering workstations, servers running control applications
- **Network Device Requirements (NDR):** devices providing communication/network functions — industrial switches, routers, firewalls, wireless access points

Each component type inherits the base FR1–FR7 requirement structure but with type-specific interpretation and, in some cases, additional or relaxed requirements reflecting real hardware/software constraints — for example, an EDR (embedded device such as a resource-constrained PLC) may have adjusted expectations for cryptographic capability compared to an HDR (a full general-purpose server) given processing and memory limitations common in embedded control hardware.

### The Foundational Requirements Applied at Component Level

#### FR1 — Identification and Authentication Control (Component-Level)

- Requires the component itself to support unique identification of users/software processes/devices attempting access, with authenticator management (password policies, certificate-based authentication) proportional to the component's SL-Capability rating
- For embedded devices, this includes requirements around default credentials — a long-documented ICS vulnerability class — mandating that default credentials be changeable and, at higher SL-C, that hardcoded/undocumented backdoor accounts be prohibited entirely

#### FR2 — Use Control (Component-Level)

- Requires the component to enforce authorization for actions once a user/process is authenticated, including role separation (e.g., distinguishing an operator role from an engineering/configuration role on an HMI or PLC)
- Includes requirements for session management (timeouts, concurrent session limits) and, at higher SL-C, for auditable logging of security-relevant actions performed on the component itself

#### FR3 — System Integrity (Component-Level)

- Requires the component to support integrity verification of its own software/firmware (e.g., cryptographically signed firmware updates, secure boot mechanisms verifying firmware has not been tampered with before execution)
- Includes communication integrity requirements (detecting tampering with data the component sends/receives) and, for network devices specifically, requirements around malicious traffic detection capability

#### FR4 — Data Confidentiality (Component-Level)

- Requires the component to protect confidentiality of sensitive data it stores or transmits, where applicable — credentials, configuration data, and (for higher SL-C ratings) process data in transit via encryption
- As with the system-level FR4, this is often a lower relative priority than FR3/FR5/FR7 in typical OT risk profiles, though credential and configuration-data protection remain broadly applicable regardless of SL-C tier

#### FR5 — Restricted Data Flow (Component-Level)

- For **network devices** in particular, this FR is central — requiring capability to enforce segmentation, filter traffic (ideally with awareness of industrial protocols rather than simple IP/port rules), and support the zone/conduit boundaries defined at the system level
- For embedded/host devices, this manifests as requirements to disable unnecessary network services and ports by default, reducing the component's contribution to overall attack surface

#### FR6 — Timely Response to Events (Component-Level)

- Requires the component to generate security-relevant audit logs (authentication attempts, configuration changes, detected anomalies) and, at higher SL-C, to support forwarding those logs to a centralized monitoring system in a timely manner
- Resource-constrained embedded devices often face practical limits on local log storage, making log-forwarding capability particularly important for EDR components to satisfy this FR meaningfully

#### FR7 — Resource Availability (Component-Level)

- Requires the component to maintain essential functions under adverse conditions, including resilience against denial-of-service style resource exhaustion (e.g., a PLC that continues scan-cycle execution even when flooded with malformed network requests)
- Includes requirements around backup/restore of component configuration and, for network devices, requirements supporting network resilience (redundancy protocols)

### Security Level Capability (SL-C) Ratings

**Key Points**

- A component's **SL-Capability** rating reflects the security level it can provide *out of the box*, under correct configuration, without additional compensating measures — this is what a vendor claims and (ideally) has verified through 4-2 conformance testing
- SL-C is distinct from the **SL-Achieved** for the system it's deployed in (per 62443-3-3), which depends on the full system context including architecture and compensating controls
- Asset owners and integrators use a component's published SL-C rating to determine whether it is suitable, on its own, for a zone's SL-Target, or whether additional compensating architectural controls will be required to close the gap

```mermaid
flowchart LR
    VENDOR["Vendor claims (svg_diagram)<br/>SL-C = 2"]
    ZONE["Zone SL-Target = 3"]
    GAP["Gap identified"]
    COMP_CTRL["Compensating controls<br/>(network isolation, monitoring)<br/>added at system level"]
    RESULT["SL-Achieved = 3"]

    VENDOR --> GAP
    ZONE --> GAP
    GAP --> COMP_CTRL --> RESULT
```

### Practical Example

**Example**

Simplified 4-2 requirement comparison across component types for FR1 (Identification and Authentication):

| Component Type | Example Device | FR1 Consideration |
| --- | --- | --- |
| EDR | PLC / RTU | Changeable default credentials; may have limited support for full MFA at lower-cost devices |
| HDR | Engineering workstation | Full OS-level authentication, integration with centralized identity management |
| NDR | Industrial firewall | Administrative access authentication separate from data-plane traffic handling |
| SAR | SCADA/HMI software | Application-level role-based accounts distinct from underlying OS accounts |

### Relationship to Certification

- **ISASecure** and similar accredited certification bodies offer conformance certification against IEC 62443-4-2 (often bundled with 62443-4-1 process certification for the same vendor), giving asset owners externally verified assurance of a component's claimed SL-C rating rather than relying solely on vendor self-attestation
- Procurement specifications for critical infrastructure increasingly reference required minimum SL-C ratings per component type as a baseline purchasing criterion, particularly in sectors subject to regulatory frameworks like NERC CIP or NIS2 that impose supply-chain risk-management obligations

### Relationship to Other Standards

- **IEC 62443-3-3:** the direct system-level counterpart — a zone's SL-Achieved is the composite outcome of the SL-C of its constituent components (per 4-2) plus system/architectural measures (per 3-3)
- **IEC 62443-4-1:** the process standard governing how a vendor develops the product being rated under 4-2 — a mature 4-1 SDL increases confidence that a product's claimed 4-2 SL-C rating reflects genuine, tested capability rather than an unverified marketing claim
- **EU Cyber Resilience Act:** Annex I's essential cybersecurity requirements (secure defaults, no known exploitable vulnerabilities at delivery, protection against unauthorized access) substantially parallel 62443-4-2's FR1/FR3/FR5 requirements, meaning vendors already targeting 4-2 conformance for a given SL-C tier are likely to find significant requirement overlap with CRA product-security obligations, though the CRA additionally mandates specific legal reporting/SBOM obligations not natively part of 4-2

### Conclusion

IEC 62443-4-2 provides the granular technical foundation for verifiable component security within the IEC 62443 series, differentiating requirements meaningfully across software applications, embedded devices, host devices, and network devices while maintaining a consistent Foundational Requirement taxonomy shared with system-level 62443-3-3. Its SL-Capability rating system gives asset owners and integrators a concrete, comparable basis for component selection during zone design, and its close conceptual and requirement-level overlap with emerging regulatory instruments like the EU Cyber Resilience Act reflects a broader industry convergence toward standardized, verifiable product security baselines for industrial technology.

**Related Topics**

- IEC 62443-3-3 System Security Requirements and Security Levels
- IEC 62443-4-1 Secure Product Development Lifecycle
- ISASecure Component and System Certification Schemes
- Default Credential Elimination and Secure Boot in Embedded ICS Devices
- Industrial Protocol-Aware Filtering in Network Device Requirements (NDR)
- Procurement Specification of Minimum SL-C Ratings for Critical Infrastructure
- EU Cyber Resilience Act Annex I Requirements Mapped to IEC 62443-4-2