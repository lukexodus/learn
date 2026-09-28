## IEC 62443 Series Structure and Scope


### Overview

IEC 62443 is a series of international standards addressing cybersecurity for Industrial Automation and Control Systems (IACS), developed jointly by the International Electrotechnical Commission (IEC) and originally based on work from the ISA99 committee (hence its common alternate designation, ISA/IEC 62443). Rather than a single monolithic standard, IEC 62443 is organized as a multi-part series addressing different audiences—asset owners, system integrators, product/component suppliers—and different lifecycle stages, from organizational policy through system design to ongoing operation and maintenance. Understanding the series structure is a prerequisite to applying any individual part correctly, since parts are written for distinct roles and are meant to be used together rather than in isolation.

### Series Organization: Four Groups

**Key Points**

IEC 62443 documents are organized into four numbered groups, each addressing a different aspect of IACS cybersecurity:

- **General (62443-1-x)**: foundational concepts, terminology, and models used consistently across the rest of the series—establishing the common vocabulary (zones, conduits, security levels) that later parts build upon.
- **Policies and Procedures (62443-2-x)**: requirements primarily addressed to asset owners, covering security program management, patch management, and organizational policies for operating a secure IACS environment.
- **System (62443-3-x)**: requirements primarily addressed to system integrators, covering security technologies, risk assessment methodology, and system-level security requirements based on zones and conduits.
- **Component (62443-4-x)**: requirements primarily addressed to product/component suppliers, covering secure product development lifecycle practices and technical security requirements for individual components (PLCs, network devices, software).

```mermaid
flowchart TD
    G1[62443-1-x: General<br/>Concepts, Models, Terminology]
    G2[62443-2-x: Policies and Procedures<br/>Audience: Asset Owners]
    G3[62443-3-x: System<br/>Audience: System Integrators]
    G4[62443-4-x: Component<br/>Audience: Product Suppliers]
    G1 --> G2
    G1 --> G3
    G1 --> G4
```

### Key Individual Parts

**Key Points**

| Part | Title Focus | Primary Audience |
| --- | --- | --- |
| 62443-1-1 | Terminology, concepts, and models | All stakeholders |
| 62443-2-1 | Security program requirements for asset owners | Asset owners |
| 62443-2-3 | Patch management in the IACS environment | Asset owners, integrators |
| 62443-2-4 | Security program requirements for IACS service providers | System integrators, service providers |
| 62443-3-1 | Security technologies for IACS | Asset owners, integrators |
| 62443-3-2 | Security risk assessment and system design (zones and conduits) | Asset owners, integrators |
| 62443-3-3 | System security requirements and security levels | Asset owners, integrators |
| 62443-4-1 | Secure product development lifecycle requirements | Product suppliers |
| 62443-4-2 | Technical security requirements for IACS components | Product suppliers |

**Note**: [Inference] The precise scope, numbering, and publication status of individual parts continues to evolve as the series is maintained and expanded by the relevant IEC/ISA committees; the current authoritative list of published and draft parts should be verified against the IEC or ISA's official standard catalog rather than assumed static.

### Core Concepts Established in the General Group

**Key Points**

- **Zones**: a grouping of logical or physical assets that share common security requirements, based on factors such as criticality, function, or physical location—the fundamental organizing unit for applying differentiated security controls across a facility rather than a uniform blanket approach.
- **Conduits**: the communication pathways connecting zones (or connecting a zone to outside the system), which are the points where security controls (firewalls, protocol filtering, monitoring) are applied to manage the risk of communication between zones of differing security requirements.
- **Security Levels (SL)**: a framework for expressing both the required and achieved security capability, expressed on a scale from SL 0 (no specific protection) to SL 4 (protection against sophisticated, well-resourced attackers), distinguishing between SL-Target (what is required for a given zone), SL-Achieved (what the actual implemented system provides), and SL-Capability (what a component is inherently capable of supporting).

```mermaid
flowchart LR
    subgraph Zone_A [Zone A - Higher Criticality]
        PLC[Safety-Critical PLC]
    end
    subgraph Zone_B [Zone B - Lower Criticality]
        HMI[Non-Critical HMI]
    end
    Zone_A ---|Conduit - Firewall/Monitoring| Zone_B
```

### Relationship Between the Groups in Practice

**Key Points**

- An asset owner typically begins with 62443-2-1 to establish an organizational security program, applies the risk assessment and zone/conduit methodology from 62443-3-2 to determine appropriate security levels for different parts of their facility, and then references 62443-3-3's system security requirements to verify the resulting architecture meets the target security level.
- A system integrator building or upgrading a control system references 62443-3-3 for system-level requirements and 62443-2-4 for the security practices expected of the service provider organization itself during the engineering and integration process.
- A product supplier (PLC manufacturer, network switch vendor) applies 62443-4-1 to their own product development processes and designs their products to meet the technical requirements in 62443-4-2, enabling asset owners and integrators to select components with known, documented security capabilities that can be matched against a zone's target security level.
- This layered structure means a fully compliant, well-secured IACS deployment typically involves conformance activity across all three role-based groups, not merely a single part applied by a single stakeholder.

### Security Levels in Detail

**Key Points**

| Security Level | General Description |
| --- | --- |
| SL 0 | No specific security requirement or protection |
| SL 1 | Protection against casual or coincidental violation |
| SL 2 | Protection against intentional violation using simple means, low resources, generic skills |
| SL 3 | Protection against intentional violation using sophisticated means, moderate resources, IACS-specific skills |
| SL 4 | Protection against intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

**Key Points**

- Security levels are further broken down across seven Foundational Requirements (FRs) defined in the General/System groups—covering areas such as identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability—allowing a more granular assessment than a single overall SL number per zone.
- Not every zone in a facility requires the same security level; a zone containing safety-critical or highly consequential assets may warrant SL 3 or SL 4, while a zone containing non-critical monitoring-only equipment might be adequately protected at SL 1 or SL 2, reflecting the standard's risk-based (rather than uniform) approach to security investment.

### Relationship to Other Standards and Regulatory Frameworks

**Key Points**

- IEC 62443 is frequently referenced by sector-specific regulatory and guidance frameworks (varying by country and industry) as a recognized baseline for industrial cybersecurity, though specific regulatory adoption and mandatory status varies significantly by jurisdiction and sector. [Inference] Applicability to a specific facility's compliance obligations should be verified against the relevant regulatory authority for that sector and region.
- The standard complements rather than replaces sector-specific standards (such as those governing electrical utilities, water treatment, or pharmaceutical manufacturing), which may impose additional or more specific requirements on top of IEC 62443's general IACS framework.
- Product certification schemes based on IEC 62443-4-2 (component security) and 62443-4-1 (secure development lifecycle) exist through various certification bodies, allowing vendors to demonstrate conformance to specific parts of the standard, which asset owners and integrators can use as a factor in vendor and product selection.

### Common Pitfalls

- Treating IEC 62443 as a single monolithic checklist rather than understanding which specific part applies to a given organizational role (asset owner, integrator, or supplier), leading to misapplied or incomplete conformance efforts.
- Applying a uniform security level across an entire facility without performing the risk assessment and zone/conduit segmentation the standard's methodology actually calls for, resulting in either overspending on low-criticality zones or underprotecting high-criticality ones.
- Assuming a vendor's general claim of "IEC 62443 compliance" is equivalent to formal certification against a specific part and security level, when the claim should be verified against the specific certification scope and certifying body.
- Neglecting the organizational/procedural parts (62443-2-x) while focusing solely on technical component requirements (62443-4-x), overlooking that the standard's overall security outcome depends on both technical controls and the organizational processes governing their use.

**Related Topics**

- Zones, Conduits, and Security Levels in Practice
- Network Segmentation and the Purdue Model
- Industrial DMZ (IDMZ) Architecture and Design Patterns
- Threat Landscape for Operational Technology Networks
- Patch Management for Industrial Control Systems (IEC 62443-2-3)
- Secure Product Development Lifecycle for IACS Components (IEC 62443-4-1)