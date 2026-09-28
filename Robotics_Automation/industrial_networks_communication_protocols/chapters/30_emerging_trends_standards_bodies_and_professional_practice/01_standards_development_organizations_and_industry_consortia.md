## Standards Development Organizations and Industry Consortia


### Overview

Standards Development Organizations (SDOs) and industry consortia are the bodies responsible for creating, maintaining, and evolving the technical standards, specifications, and certification programs that underpin industrial networking and communication protocols. Understanding the landscape of these organizations—their scope, governance, and relationship to one another—helps practitioners identify authoritative sources for a given protocol or standard, anticipate how and why standards evolve, and understand why some technologies are governed by formal international standards while others are maintained by vendor-founded industry associations. This distinction matters practically: a formal SDO standard (like an IEC or ISO document) typically involves a different development, revision, and consensus process than a specification maintained by a single-technology industry consortium.

### Formal International Standards Development Organizations

**Key Points**

- **IEC (International Electrotechnical Commission)**: develops international standards for electrical, electronic, and related technologies, including the IEC 61850 substation automation series, IEC 62443 industrial cybersecurity series, and IEC 62439 redundancy protocol series—IEC standards are developed through formal national-committee consensus processes and carry significant international regulatory recognition.
- **ISO (International Organization for Standardization)**: develops international standards across a vast range of domains; in industrial networking contexts, ISO standards are often developed jointly with IEC (designated ISO/IEC), and ISO's structured cabling standards (ISO/IEC 24702) parallel and inform region-specific standards like TIA-1005.
- **IEEE (Institute of Electrical and Electronics Engineers)**: develops widely adopted standards including the IEEE 802 series (802.1D/802.1w spanning tree, 802.1AS generalized PTP, 802.3 Ethernet), and IEEE 1588 Precision Time Protocol—IEEE standards development occurs through working groups with broad industry participation, balloting, and revision processes.
- **ANSI (American National Standards Institute)**: coordinates the U.S. voluntary standardization system and accredits other standards-developing organizations (including TIA) rather than developing all standards directly itself; ANSI also serves as the U.S. member body to ISO.
- **TIA (Telecommunications Industry Association)**: an ANSI-accredited SDO responsible for structured cabling standards including the TIA-568 series and the TIA-1005 industrial premises cabling standard.

```mermaid
flowchart TD
    ANSI[ANSI - Accredits US SDOs] --> TIA[TIA - Structured Cabling Standards]
    ISO[ISO] <-->|Joint Standards| IEC[IEC - Electrotechnical Standards]
    IEEE[IEEE - Networking/Timing Standards]
    IEC --> S1[IEC 61850, 62443, 62439]
    IEEE --> S2[802.1, 802.3, IEEE 1588]
    TIA --> S3[TIA-568, TIA-1005]
```

### Industrial Automation-Specific Organizations

**Key Points**

- **ISA (International Society of Automation)**: a professional association that develops automation-specific standards, notably originating the ISA99 committee work that formed the basis for IEC 62443, and ISA-95 (jointly published as IEC 62264) defining the enterprise-control system integration hierarchy referenced throughout MES/ERP integration practice.
- **ODVA (Open DeviceNet Vendors Association)**: the industry consortium responsible for developing and maintaining EtherNet/IP and the underlying Common Industrial Protocol (CIP), along with Device Level Ring (DLR) and related specifications—ODVA membership and technical committees drive the ongoing evolution of the EtherNet/IP ecosystem.
- **PI (PROFIBUS & PROFINET International)**: the organization responsible for the PROFIBUS and PROFINET protocol families, including Media Redundancy Protocol's application within PROFINET and the ongoing development of PROFINET's real-time and TSN-related capabilities.
- **OPC Foundation**: the industry consortium responsible for developing and maintaining OPC Classic and OPC UA specifications, driving OPC UA's continued evolution as a vendor-neutral integration standard across SCADA, DCS, MES, and IIoT applications.
- **FieldComm Group**: formed through the merger of the HART Communication Foundation and the FieldBus Foundation, responsible for HART and FOUNDATION Fieldbus protocol specifications used extensively in process instrumentation.

### Governance and Consensus Models

**Key Points**

- **Formal SDO consensus process**: organizations like IEC, ISO, and IEEE typically develop standards through structured working groups, draft circulation, formal balloting among member representatives (often national bodies for IEC/ISO), and periodic scheduled revision cycles—a process designed for broad legitimacy and international recognition, but one that can take considerable time to complete or revise a standard.
- **Vendor consortium model**: organizations like ODVA, PI, and the OPC Foundation are typically founded and governed by the vendors and end users with direct commercial interest in the specific protocol's success, allowing potentially faster iteration and closer alignment with practical implementation needs, though with governance influenced more directly by member companies' interests compared to a formal international SDO's broader consensus mandate.
- **Certification and conformance programs**: many of these organizations (ODVA, PI, OPC Foundation, IEC 62443 certification bodies) operate or endorse formal certification/conformance testing programs, allowing vendors to demonstrate that their products correctly implement the relevant specification—relevant to asset owners and integrators evaluating product claims of standard compliance.

### Relationship Between SDOs and Industry Consortia

**Key Points**

- Industry consortium specifications sometimes transition into or are referenced by formal international standards over time—ISA99's work becoming the basis for IEC 62443 is a notable example of this pathway, where an industry/professional association's initial work achieved formal international standard status through IEC's process.
- Formal SDOs and industry consortia frequently collaborate or cross-reference one another's work rather than operating in isolation—IEEE 1588's base specification is adapted into industry- and application-specific profiles (such as the IEC 61850-9-3 Power Utility Profile, developed jointly by IEC and the UCA International Users Group) reflecting collaboration between formal SDO processes and more application-focused user/industry groups.
- Understanding which organization governs a given specification helps a practitioner correctly identify the authoritative source for the current version of a standard, anticipated revision timelines, and available certification programs, rather than relying on secondhand or outdated summaries.

### Practical Relevance for Industrial Network Practitioners

**Key Points**

- **Identifying authoritative documentation**: when questions arise about correct protocol implementation, compliance requirements, or interoperability expectations, the responsible SDO or consortium's own published specification and technical resources represent the authoritative reference, generally more reliable than secondary or vendor-specific interpretations alone.
- **Anticipating standard evolution**: awareness of which organization governs a technology in active use helps practitioners monitor for upcoming revisions, deprecations, or new capabilities (e.g., monitoring OPC Foundation announcements for OPC UA developments relevant to TSN integration, or ODVA announcements affecting EtherNet/IP and CIP Security).
- **Vendor and product certification evaluation**: understanding the specific certification programs operated by the relevant organization (IEC 62443 component certification, ODVA's EtherNet/IP conformance testing, PI's PROFINET certification) allows more precise evaluation of a vendor's compliance claims during procurement, distinguishing formal third-party certification from a vendor's own self-declared conformance.
- [Inference] The specific organizational structures, merger histories, and certification program details for these bodies continue to evolve; current organizational details and specification versions should be verified against each organization's own published materials rather than assumed static.

### Common Pitfalls

- Treating a vendor's marketing claim of standard compliance as equivalent to formal, independently verified certification from the relevant SDO or consortium's certification program.
- Assuming all industrial standards follow the same formal, lengthy international consensus process, when many widely used specifications (EtherNet/IP, PROFINET, OPC UA) are actually maintained by industry consortia with different governance and revision dynamics.
- Relying on outdated or secondhand summaries of a standard rather than consulting the responsible organization's current, authoritative published specification.
- Overlooking the collaborative relationships between organizations (such as joint profile development), leading to confusion when a specification appears to be governed by multiple organizations simultaneously.
- Failing to track organizational mergers or restructuring (such as the FieldComm Group's formation) that can affect where current, authoritative information about a legacy protocol is now maintained.

**Related Topics**

- IEC 62443 Series Structure and Scope
- EtherNet/IP and Common Industrial Protocol (CIP) Architecture
- PROFINET Network Architecture and Real-Time Classes
- OPC UA Security Architecture and Encryption
- ISA-95 Functional Hierarchy and Its Role in Network Segmentation
- IEEE 1588 Precision Time Protocol Architecture