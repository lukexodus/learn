## Foundational Requirements and Component-Level Security


### Overview

Foundational Requirements (FRs) are the seven categories of security capability defined in IEC 62443 that underpin both system-level security levels (covered in 62443-3-3) and component-level technical security requirements (covered in 62443-4-2). While the zones, conduits, and security level vector methodology (62443-3-2) addresses how a system is segmented and what protection each segment requires, the Foundational Requirements provide the substantive content of what "protection" actually means in each of seven distinct dimensions. At the component level, 62443-4-2 translates these same seven FRs into specific, testable technical requirements that individual products—PLCs, network switches, HMIs, embedded devices—must meet to claim a given Security Level Capability.

### The Seven Foundational Requirements

**Key Points**

**FR 1 – Identification and Authentication Control (IAC)**

Ensures that all users, devices, and software attempting to access the system are appropriately identified and authenticated before being granted access. This includes human user authentication, device-to-device authentication, and software process authentication, along with credential management practices such as unique identification per entity rather than shared generic accounts.

**FR 2 – Use Control (UC)**

Enforces that identified and authenticated entities are only permitted to perform actions for which they have been explicitly authorized, based on the principle of least privilege. This encompasses role-based access control, session management (timeouts, concurrent session limits), and use-related audit logging.

**FR 3 – System Integrity (SI)**

Protects the integrity of the system and its data against unauthorized manipulation, whether from malicious action or unintentional error. This includes communication integrity (detecting tampering with data in transit), software/firmware integrity verification (detecting unauthorized code modification), and malware protection appropriate to the device type.

**FR 4 – Data Confidentiality (DC)**

Protects information from unauthorized disclosure, both data at rest (stored configuration, historical data) and data in transit across the network. In many OT contexts, this FR is prioritized lower than Integrity and Availability, though it remains relevant for sensitive process data, intellectual property (recipes, formulas), and credentials.

**FR 5 – Restricted Data Flow (RDF)**

Enforces segmentation of the system to prevent unnecessary or unauthorized data flow between zones, directly connecting this FR to the zones and conduits architecture—RDF is largely implemented through the conduit controls (firewalls, protocol filtering) that separate zones of differing security requirements.

**FR 6 – Timely Response to Events (TRE)**

Ensures the system can detect security-relevant events and respond to them within an appropriate timeframe, encompassing logging, alerting, and incident response capability. "Timely" is deliberately relative to the specific application's risk tolerance rather than a single fixed time value across all contexts.

**FR 7 – Resource Availability (RA)**

Ensures the system remains available and functions correctly even under adverse conditions, including resilience against denial-of-service conditions (whether malicious or accidental) and appropriate resource management (network bandwidth, processing capacity, backup/recovery capability).

```mermaid
flowchart TD
    FR1[FR1 - Identification and<br/>Authentication Control]
    FR2[FR2 - Use Control]
    FR3[FR3 - System Integrity]
    FR4[FR4 - Data Confidentiality]
    FR5[FR5 - Restricted Data Flow]
    FR6[FR6 - Timely Response to Events]
    FR7[FR7 - Resource Availability]
    FR1 --> SLV[Security Level Vector<br/>per Zone/Component]
    FR2 --> SLV
    FR3 --> SLV
    FR4 --> SLV
    FR5 --> SLV
    FR6 --> SLV
    FR7 --> SLV
```

### From Foundational Requirements to Component Requirements (62443-4-2)

**Key Points**

- 62443-4-2 translates each of the seven FRs into specific, testable **Component Requirements (CRs)**, organized by component type: Software Applications (SAR), Embedded Devices (EDR), Host Devices (HDR), and Network Devices (NDR)—recognizing that a technical requirement appropriate for a full-featured host device may not be feasible or meaningful for a resource-constrained embedded controller.
- Each CR is further specified with **Requirement Enhancements (REs)** that increase the rigor of the base requirement at higher security levels—a component claiming SL 1 capability for a given CR may need to meet only the base requirement, while SL 3 or SL 4 capability requires meeting the base requirement plus its associated enhancements.
- This structure allows a vendor to specify precisely which CRs and REs a given product supports, and at which security level, giving asset owners and integrators a standardized way to compare component capability against a zone's SL-Target when selecting devices for a given part of the architecture.

### Example: FR 1 (Identification and Authentication Control) at the Component Level

**Key Points**

Component requirements under FR 1 in 62443-4-2 include specifics such as:

- Unique identification and authentication of human users, rather than relying on shared or default credentials.
- Support for identification and authentication of software processes and devices, not only human users, relevant for machine-to-machine communication common in industrial systems.
- Account management capabilities, including the ability to disable, remove, or expire accounts, relevant to lifecycle management of user access over a device's long service life.
- At higher security levels, additional requirements such as multi-factor authentication support become applicable through Requirement Enhancements, reflecting the increased rigor expected to resist more sophisticated threat actors.

### Example: FR 3 (System Integrity) at the Component Level

**Key Points**

- Communication integrity requirements address whether a component can detect (and, at higher levels, prevent) unauthorized modification of data in transit—directly relevant to legacy industrial protocols that historically lacked any integrity-checking mechanism.
- Software/firmware integrity requirements address whether a device can verify that its running firmware or application code has not been tampered with, commonly implemented through cryptographic signing and verification mechanisms in modern device designs.
- Input validation requirements address a component's ability to reject malformed or malicious input rather than behaving unpredictably (crashing, entering an unsafe state) when it receives unexpected data—directly relevant to resilience against both intentional attacks and unintentional malformed traffic.

### Practical Use in Procurement and System Design

**Key Points**

- Asset owners and system integrators use 62443-4-2 conformance claims (ideally backed by formal third-party certification) as an objective, standardized input during vendor and product selection, comparing a candidate component's documented SL-Capability against the SL-Target established for the zone where it will be deployed.
- Where a selected component's SL-Capability falls short of a zone's SL-Target for one or more FRs, the gap must be addressed either through compensating controls at the system level (e.g., additional network-based monitoring compensating for a device's limited native logging capability) or through formally accepted residual risk—the component-level and system-level standards are intended to work together rather than in isolation.
- Legacy devices already deployed in a facility were, in the vast majority of cases, designed before 62443-4-2 existed and will not have a formal SL-Capability rating; in these cases, the system integrator's risk assessment typically treats such devices conservatively (often as providing minimal inherent capability across most FRs) and relies more heavily on system-level and network-level compensating controls to achieve the zone's SL-Target.

```mermaid
flowchart LR
    ZONE[Zone SL-Target<br/>e.g. SL3 for FR1, FR3] --> COMPARE{Compare Against<br/>Component SL-Capability}
    COMPARE -->|Meets or Exceeds| ACCEPT[Component Suitable]
    COMPARE -->|Falls Short| GAP[Gap Identified]
    GAP --> COMPENSATE[Compensating Controls<br/>or Accepted Residual Risk]
```

### Relationship Between System-Level (62443-3-3) and Component-Level (62443-4-2) Requirements

**Key Points**

- 62443-3-3 defines System Requirements (SRs) organized under the same seven FRs, addressed at the level of the overall integrated system (a zone, potentially comprising many components working together).
- 62443-4-2's Component Requirements are more granular and product-specific, intended to compose upward into a system that can meet the corresponding System Requirement—a system can potentially meet an SR even if not every individual component fully satisfies the equivalent CR, provided compensating architecture (network controls, other components) closes the gap.
- This layered relationship reflects a practical reality: not every legacy or specialized component can be replaced or upgraded to meet the highest component-level requirements, but a well-designed system architecture can still achieve its overall required security level through defense-in-depth design that doesn't rely on any single component to provide all necessary protection.

### Common Pitfalls

- Treating a single overall "SL 2 compliant" claim for a component as sufficient without examining which specific FRs and CRs that claim actually covers, since a component might be strong in some FRs and weak in others.
- Assuming legacy devices without formal SL-Capability ratings can simply be excluded from a security level assessment, rather than accounting for their actual (typically minimal) capability and compensating accordingly in the system design.
- Selecting components based solely on marketing claims of "IEC 62443 compliance" without verifying formal certification scope, specific FRs covered, and the security level actually achieved.
- Conflating system-level security requirements (62443-3-3) with component-level requirements (62443-4-2), leading to confusion about which standard applies when specifying requirements to a vendor versus a system integrator.
- Overlooking Requirement Enhancements when comparing component capability across security levels, assuming a component meeting a base CR at a lower level automatically qualifies for a higher level without the additional enhancements required.

**Related Topics**

- IEC 62443 Series Structure and Scope
- Zones, Conduits, and Security Level Vectors
- Secure Product Development Lifecycle for IACS Components (IEC 62443-4-1)
- Network Segmentation and the Purdue Model
- Patch Management for Industrial Control Systems (IEC 62443-2-3)
- Vendor and Supply Chain Risk Management for Industrial Systems