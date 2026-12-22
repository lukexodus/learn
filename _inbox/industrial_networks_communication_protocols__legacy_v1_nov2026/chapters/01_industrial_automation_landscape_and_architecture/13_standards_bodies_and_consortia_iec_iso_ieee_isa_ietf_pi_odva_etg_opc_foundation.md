## Standards Bodies and Consortia: IEC, ISO, IEEE, ISA, IETF, PI, ODVA, ETG, OPC Foundation


### Overview

Industrial networks are built on a layered ecosystem of organizations. Each one contributes a different kind of document, authority, and certification mechanism:

- **Formal standards development organizations (SDOs)** such as IEC, ISO, IEEE, and ISA publish consensus-based normative standards that laws, procurement contracts, and certification schemes can cite.
- **The IETF** publishes open Internet standards (RFCs) that define the IP, transport, security, and management layers that industrial protocols increasingly rely on.
- **Technology consortia and user organizations** such as PI, ODVA, ETG, and the OPC Foundation own specific protocol families. They publish member-driven specifications, run conformance and certification programs, assign vendor identifiers, and promote interoperability.

A single industrial device usually touches all of these. For example, a PROFINET drive depends on IEEE 802.3 for the physical layer, IETF RFCs for IP and SNMP, IEC 61158 for the protocol text, PI for conformance, and IEC 62443 for security, with ISO or IEC safety standards governing any safety function.

**Key Points**

- A consortium specification is not automatically an IEC standard, and an IEC standard does not automatically guarantee interoperability. Consortium conformance programs are what deliver interoperability in practice.
- Formal SDOs differ in decision rules (national votes at IEC/ISO, individual or entity ballots at IEEE, rough consensus at IETF), in publication cost (IETF is free; IEC, ISO, and ISA are normally paid), and in legal weight.
- Always cite a standard with its designation, edition, and year, because requirements change between editions.
- Edition numbers, membership terms, and publication statuses in this reference change over time. Verify them against the issuing organization before relying on them in a contract or design.

### Landscape Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" font-family="Arial, Helvetica, sans-serif">
<title>Standards Bodies and Consortia Landscape (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Standards Bodies and Consortia Landscape (svg_diagram)</text>

<text x="30" y="50" font-size="12" font-weight="bold" fill="`#111111`">Formal and open standards organizations (normative standards)</text>

<rect x="30" y="58" width="132" height="62" rx="6" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="96" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="`#111111`">IEC</text>

<text x="96" y="95" text-anchor="middle" font-size="11" fill="`#111111`">Fieldbus profiles,</text>

<text x="96" y="109" text-anchor="middle" font-size="11" fill="`#111111`">safety, security</text>

<rect x="172" y="58" width="132" height="62" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="238" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">ISO</text>
<text x="238" y="95" text-anchor="middle" font-size="11" fill="#111111">Machinery safety,</text>
<text x="238" y="109" text-anchor="middle" font-size="11" fill="#111111">robots, CAN, IT</text>
<rect x="314" y="58" width="132" height="62" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="380" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">IEEE</text>
<text x="380" y="95" text-anchor="middle" font-size="11" fill="#111111">Ethernet, TSN,</text>
<text x="380" y="109" text-anchor="middle" font-size="11" fill="#111111">PTP, Wi-Fi</text>
<rect x="456" y="58" width="132" height="62" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="522" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">ISA</text>
<text x="522" y="95" text-anchor="middle" font-size="11" fill="#111111">ISA-95, ISA-88,</text>
<text x="522" y="109" text-anchor="middle" font-size="11" fill="#111111">ISA/IEC 62443</text>
<rect x="598" y="58" width="132" height="62" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="664" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">IETF</text>
<text x="664" y="95" text-anchor="middle" font-size="11" fill="#111111">IP, TCP/UDP, TLS,</text>
<text x="664" y="109" text-anchor="middle" font-size="11" fill="#111111">CoAP, DetNet</text>
<line x1="380" y1="128" x2="380" y2="190" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="368" y="156" text-anchor="end" font-size="11" fill="#111111">Consortium specs adopted</text>
<text x="368" y="171" text-anchor="end" font-size="11" fill="#111111">as IEC profiles</text>
<text x="392" y="156" text-anchor="start" font-size="11" fill="#111111">Consortia reference IEEE,</text>
<text x="392" y="171" text-anchor="start" font-size="11" fill="#111111">IETF, and IEC texts</text>

<text x="30" y="206" font-size="12" font-weight="bold" fill="`#111111`">Technology consortia and user organizations (specifications and conformance)</text>

<rect x="30" y="214" width="165" height="70" rx="6" fill="`#dcfce7`" stroke="`#166534`" />

<text x="112" y="236" text-anchor="middle" font-size="13" font-weight="bold" fill="`#111111`">PI</text>

<text x="112" y="254" text-anchor="middle" font-size="11" fill="`#111111`">PROFINET, PROFIBUS,</text>

<text x="112" y="269" text-anchor="middle" font-size="11" fill="`#111111`">PROFIsafe, PROFIdrive</text>

<rect x="208" y="214" width="165" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="290" y="236" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">ODVA</text>
<text x="290" y="254" text-anchor="middle" font-size="11" fill="#111111">EtherNet/IP, CIP,</text>
<text x="290" y="269" text-anchor="middle" font-size="11" fill="#111111">CIP Safety, CIP Security</text>
<rect x="386" y="214" width="165" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="468" y="236" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">ETG</text>
<text x="468" y="254" text-anchor="middle" font-size="11" fill="#111111">EtherCAT, ETG.1000,</text>
<text x="468" y="269" text-anchor="middle" font-size="11" fill="#111111">ESI, FSoE, conformance</text>
<rect x="564" y="214" width="166" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="647" y="236" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">OPC Foundation</text>
<text x="647" y="254" text-anchor="middle" font-size="11" fill="#111111">OPC UA client/server,</text>
<text x="647" y="269" text-anchor="middle" font-size="11" fill="#111111">PubSub, companion specs</text>
<line x1="380" y1="292" x2="380" y2="334" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="368" y="318" text-anchor="end" font-size="11" fill="#111111">Specifications and toolkits</text>
<text x="392" y="318" text-anchor="start" font-size="11" fill="#111111">Conformance tests, vendor IDs, certificates</text>
<rect x="30" y="340" width="700" height="54" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="380" y="362" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Certified products and systems</text>
<text x="380" y="381" text-anchor="middle" font-size="11" fill="#111111">Device descriptions (GSDML, EDS, ESI, OPC UA NodeSets), vendor IDs, conformance certificates</text>

<text x="380" y="418" text-anchor="middle" font-size="11" fill="`#111111`">Formal bodies publish normative standards by consensus procedures.</text>

<text x="380" y="434" text-anchor="middle" font-size="11" fill="`#111111`">Consortia publish member-driven specifications and operate conformance programs.</text>

</svg>

### Organization Summary

| Organization | Type | Approx. founding / base | Primary industrial role | Representative deliverables | Access to documents |
| --- | --- | --- | --- | --- | --- |
| IEC | International SDO (national committees) | 1906, Geneva | Electrotechnical standards, fieldbus profiles, safety, security | IEC 61158, 61784, 61131, 61508, 62443, 62541, 61850 | Paid; some previews |
| ISO | International SDO (national bodies) | 1947, Geneva | Machinery safety, robotics, CAN, information security, IoT | ISO 13849, ISO 10218, ISO 11898, ISO/IEC 27001 | Paid |
| IEEE | Professional society and SDO (IEEE SA) | 1963 (formed from AIEE and IRE), New York | Ethernet, bridging, TSN, PTP, wireless, power-system profiles | IEEE 802.3, 802.1Q, 802.1AS, 1588, 802.11, C37.238 | Paid; some 802 standards free after a delay (verify the current IEEE GET program terms) |
| ISA | ANSI-accredited SDO and professional society | 1945, Research Triangle Park, NC | Process and manufacturing automation, security, alarm management | ISA-95, ISA-88, ISA-18.2, ISA/IEC 62443, ISA100.11a | Paid |
| IETF | Open standards community (hosted under the Internet Society structure) | 1986, no physical HQ | IP stack, transport, security, constrained-device protocols, deterministic networking | RFC 791, 8200, 8446, 7252, 8655 | Free |
| PI | User organization / consortium | PROFIBUS users 1989; PI umbrella mid-1990s, Karlsruhe | PROFIBUS, PROFINET, PROFIsafe, PROFIdrive | PROFINET specifications, GSDML, PI test specifications | Registered download for many documents, test tools and logos for members |
| ODVA | Consortium | 1995, Ann Arbor, Michigan | CIP and EtherNet/IP, DeviceNet, CIP Safety, CIP Security | CIP specification volumes, EDS rules, conformance tests | Licensed; policy varies, check current terms |
| ETG | Consortium | 2003, Nuremberg | EtherCAT | ETG.1000 series, ESI schema, conformance test tool | Core specification openly available; membership needed for vendor IDs and IP rights |
| OPC Foundation | Industry consortium (non-profit) | 1996, Scottsdale, Arizona | OPC UA and companion specifications | OPC 10000 series (IEC 62541), companion specs, certification | Specifications downloadable; reference implementations on public repositories (check each license) |

### Standards Development Mechanics

#### Governance models

| Body | Typical lifecycle | Decision rule | Revision cadence |
| --- | --- | --- | --- |
| IEC | New work item proposal, working draft, committee draft (CD), committee draft for vote (CDV), final draft (FDIS), publication | One vote per national committee; CDV and FDIS approval generally require a two-thirds majority of participating members and no more than one quarter negative votes (verify current IEC Directives) | Maintenance cycle with stability dates; amendments and new editions |
| ISO | Proposal, preparatory, committee, enquiry (DIS), approval (FDIS), publication | One vote per national body, similar thresholds to IEC | Systematic review roughly every five years |
| IEEE | Project Authorization Request (PAR), working group draft, sponsor ballot, recirculation, Standards Board approval | Balloting group needs at least 75% response and 75% approval | Reviewed on a 10-year cycle, then reaffirmed, revised, or withdrawn |
| ISA | Committee drafting, public review, ANSI-conformant consensus approval | Consensus under ANSI essential requirements | Periodic review (about five years under ANSI practice) |
| IETF | Individual draft, working group adoption, working group last call, IETF last call, IESG review, RFC publication | Rough consensus and running code; no voting | RFCs are not revised in place; they are obsoleted or updated by newer RFCs |
| Consortia (PI, ODVA, ETG, OPC Foundation) | Working group drafting, member review, board or technical committee approval, release | Member-driven; rules vary per organization | Versioned releases, errata, and conformance test updates |

#### Document types

| Body | Common types | Notes |
| --- | --- | --- |
| IEC / ISO | International Standard (IS), Technical Specification (TS), Technical Report (TR), Publicly Available Specification (PAS), Amendment (AMD), Corrigendum (COR) | A TS has lower consensus maturity than an IS. A PAS can be a quick route for external specifications. |
| IEEE | Standard, Recommended Practice, Guide | "Standard" uses "shall"; "Recommended Practice" uses "should". |
| IETF | RFCs on the Standards Track (Proposed Standard, Internet Standard), Best Current Practice (BCP), Informational, Experimental | Internet Standards have STD numbers; most deployed protocols stay at Proposed Standard. |
| ISA | Standard, Recommended Practice, Technical Report | ISA-TR documents are informative. |
| Consortia | Specification, Profile, Guideline, Companion Specification, Application Note | "Guideline" and "Application Note" documents are usually non-normative. |

#### Reading a designation

A designation encodes the issuer, series, part, and edition:

- `IEC 62443-3-3:2013` is the IEC standard, series 62443 (security for industrial automation and control systems), part 3-3 (system security requirements and security levels), edition published in 2013.
- `ANSI/ISA-62443-3-3-2013` is the identical text published through the US ANSI/ISA channel.
- `EN IEC 62443-4-2` indicates adoption by the European standards body CENELEC.
- `ISO/IEC/IEEE 8802-3` is the ISO and IEC adoption of IEEE 802.3.
- `IEC 61158-6-10` is part 6 (application layer protocol specification) of the fieldbus series, for protocol Type 10 (PROFINET IO).

The IEC 61158 numbering pattern is `61158-<layer part>-<type number>`, where the layer parts are 2 (physical layer), 3 (data-link service), 4 (data-link protocol), 5 (application-layer service), and 6 (application-layer protocol).

#### Dated versus undated references

A dated reference (`IEC 61508:2010`) locks a contract or design to one edition. An undated reference follows the latest edition. Procurement documents, certification schemes, and regulatory harmonized-standard lists often use dated references, so mismatched editions are a frequent source of compliance disputes.

### IEC (International Electrotechnical Commission)

IEC prepares international standards for electrical, electronic, and related technologies. National committees nominate experts to technical committees (TCs) and subcommittees (SCs). It also operates conformity assessment systems, including IECEE (the CB scheme for electrical product safety), IECEx (equipment for explosive atmospheres), and IECQ (components).

#### Relevant committees (representative)

| Committee | Scope (summary) | Example standards |
| --- | --- | --- |
| TC 65 | Industrial-process measurement, control, and automation | Umbrella for subcommittees below; IEC 62443 (security) |
| SC 65A | System aspects | IEC 61508, IEC 61511 |
| SC 65B | Measurement and control devices | IEC 61131 (PLCs), IEC 61499 |
| SC 65C | Industrial networks | IEC 61158, IEC 61784, IEC 62439, IEC 61918 |
| SC 65E | Devices and integration in enterprise systems | IEC 62541 (OPC UA), IEC 62264, IEC 62769 (FDI) |
| TC 57 | Power systems management and associated information exchange | IEC 61850, IEC 60870-5-104, IEC 62351 |
| TC 77 | Electromagnetic compatibility | IEC 61000 series |
| TC 44 | Safety of machinery, electrotechnical aspects | IEC 60204-1, IEC 62061 |
| TC 31 | Equipment for explosive atmospheres | IEC 60079 series |

Committee assignments and scopes evolve, so confirm them on the IEC website.

#### Key IEC standards for industrial networks

| Standard | Title / purpose |
| --- | --- |
| IEC 61158 series | Industrial communication networks, fieldbus specifications (physical layer, data link, application layer) |
| IEC 61784-1 | Communication Profile Families (CPFs) for fieldbuses |
| IEC 61784-2 | Additional real-time profiles for ISO/IEC 8802-3 based networks, including performance indicators |
| IEC 61784-3 | Functional safety fieldbuses, general rules and profile definitions |
| IEC 61784-5 | Installation profiles for communication networks |
| IEC 61918 | Installation of communication networks in industrial premises |
| IEC 62439 series | High availability automation networks (MRP in part 2; PRP and HSR in part 3) |
| IEC 62443 series | Security for industrial automation and control systems (developed jointly with ISA99) |
| IEC 61131 series | Programmable controllers; part 3 covers programming languages and part 9 covers IO-Link |
| IEC 61499 | Function blocks for distributed industrial-process measurement and control systems |
| IEC 62541 | OPC Unified Architecture |
| IEC 62264 | Enterprise-control system integration (jointly published with ISO as ISO/IEC 62264, based on ISA-95) |
| IEC 61850 series | Communication networks and systems for power utility automation |
| IEC 61588 | Precision clock synchronization (IEC adoption of IEEE 1588) |
| IEC 61000-6-2 / 6-4 | Generic EMC immunity and emission standards for industrial environments |
| IEC 60529 | Degrees of protection provided by enclosures (IP code) |
| IEC 60068 series | Environmental testing |
| IEC 60079-47 | 2-Wire Intrinsically Safe Ethernet concept (2-WISE), used by Ethernet-APL |
| IEC/IEEE 60802 | TSN profile for industrial automation (check current publication status) [Unverified] |
| IEC 63278 series | Asset Administration Shell for industrial applications |

#### The fieldbus profile model (IEC 61158 and IEC 61784)

IEC 61158 was published around 2000 as a compromise that standardized several competing fieldbus technologies side by side as numbered "Types" rather than selecting a single winner. IEC 61784 then groups these into Communication Profile Families (CPFs) and communication profiles (CPs), and defines how each profile relates to the 61158 types.

| Technology | IEC 61158 Type (commonly cited) | Organization |
| --- | --- | --- |
| FOUNDATION Fieldbus H1 | Type 1 | FieldComm Group |
| CIP (DeviceNet, ControlNet, EtherNet/IP) | Type 2 | ODVA |
| PROFIBUS | Type 3 | PI |
| PROFINET IO | Type 10 | PI |
| EtherCAT | Type 12 | ETG |
| ETHERNET Powerlink | Type 13 | EPSG |
| HART | Type 20 | FieldComm Group |

Verify type numbers in the current edition of IEC 61158 before citing them formally.

**Key Points**

- IEC types are different technologies. Two devices implementing different types do not interoperate just because both are "IEC 61158".
- The IEC text is the normative reference for regulators and tenders, while the consortium specification and its conformance tests drive actual device interoperability.

#### Functional safety standards from IEC and ISO

Safety standards illustrate how formal bodies overlap and how consortia plug in.

| Concept | IEC 61508 / 62061 | ISO 13849-1 |
| --- | --- | --- |
| Rating scale | Safety Integrity Level SIL 1 to 4 | Performance Level PL a to e |
| Metric | Probability of dangerous failure per hour, PFH | Probability of dangerous failure per hour, PFH |
| SIL 1 | $10^{-6} \le PFH < 10^{-5}$ | PL c: $10^{-6} \le PFH < 3 \times 10^{-6}$ |
| SIL 2 | $10^{-7} \le PFH < 10^{-6}$ | PL d: $10^{-7} \le PFH < 10^{-6}$ |
| SIL 3 | $10^{-8} \le PFH < 10^{-7}$ | PL e: $10^{-8} \le PFH < 10^{-7}$ |
| SIL 4 | $10^{-9} \le PFH < 10^{-8}$ | Not defined |

PL and SIL are broadly comparable by PFH range but are not interchangeable. Each standard has its own architectural, diagnostic, and software requirements.

Safety communication on industrial networks uses the black channel principle defined in IEC 61784-3: the safety layer treats the underlying network as untrusted and detects errors with its own sequence numbers, timeouts, authentication, and CRCs. Consortia then publish safety profiles certified against that framework, such as PROFIsafe (PI), CIP Safety (ODVA), and Fail Safe over EtherCAT, FSoE (ETG). All three can support SIL 3 when implemented in certified devices.

### ISO (International Organization for Standardization)

ISO develops standards across most sectors. National standards bodies are the members. Industrial networking sees ISO mainly through machinery safety, robotics, CAN, information security, and the joint ISO/IEC committee JTC 1.

| Area | Standard | Notes |
| --- | --- | --- |
| Machinery risk assessment | ISO 12100 | General principles for design and risk reduction |
| Safety of machinery control systems | ISO 13849-1 / -2 | Performance Levels (PL a to e) |
| Emergency stop | ISO 13850 | Emergency stop function design principles |
| Industrial robots | ISO 10218-1 / -2 and ISO/TS 15066 | Robot safety and collaborative operation; the series has been revised recently, so check current editions [Unverified] |
| Automation systems and integration | ISO/TC 184 | Industrial data, interoperability, enterprise integration |
| Enterprise-control integration | ISO/IEC 62264 | Joint with IEC; based on ISA-95 |
| Controller Area Network | ISO 11898 series | CAN and CAN FD; used by CANopen and many machine subsystems |
| Agricultural and forestry machinery bus | ISO 11783 (ISOBUS) | CAN-based |
| Information security management | ISO/IEC 27001, 27002 | Enterprise-level; 27019 adds guidance for energy utilities |
| OSI reference model | ISO/IEC 7498-1 | Layering vocabulary used throughout networking |
| LAN/MAN | ISO/IEC/IEEE 8802-3 | ISO and IEC adoption of IEEE 802.3 |
| MQTT | ISO/IEC 20922 | Standardizes MQTT 3.1.1; the protocol is maintained by OASIS |
| Manufacturing messaging | ISO 9506 (MMS) | Basis for IEC 61850 MMS services |
| Building automation | ISO 16484-5 (BACnet), ISO/IEC 14543-3 (KNX) | Adjacent domain often connected to plant networks |
| IoT architecture | ISO/IEC 30141 | IoT reference architecture |

ISO and IEC jointly operate JTC 1 (information technology). Documents there carry combined designations such as ISO/IEC 27001.

### IEEE (Institute of Electrical and Electronics Engineers)

IEEE Standards Association (IEEE SA) publishes the standards that define most of the physical and link-layer behavior of industrial Ethernet, including time synchronization and deterministic forwarding.

#### Core standards

| Standard | Purpose |
| --- | --- |
| IEEE 802.3 | Ethernet MAC and PHY (10 Mbit/s to multi-gigabit and beyond) |
| IEEE 802.3cg | 10BASE-T1L and 10BASE-T1S single-pair Ethernet (basis for Ethernet-APL and field-level multidrop) |
| IEEE 802.3bw / bp | 100BASE-T1 and 1000BASE-T1 single-pair Ethernet |
| IEEE 802.3af / at / bt | Power over Ethernet |
| IEEE 802.3bu | Power over Data Lines (PoDL) for single-pair Ethernet |
| IEEE 802.1Q | Bridges and bridged networks (VLANs, RSTP, MSTP; TSN amendments fold into the base standard over time) |
| IEEE 802.1D | MAC bridges (legacy base document) |
| IEEE 802.1X | Port-based network access control |
| IEEE 802.1AB | LLDP, link-layer discovery |
| IEEE 802.1AE | MACsec link-layer encryption |
| IEEE 802.1AS | gPTP, timing and synchronization for time-sensitive applications |
| IEEE 1588 | Precision Time Protocol (PTP) |
| IEEE C37.238 | PTP power profile (utility applications) |
| IEEE 1613 | Environmental and testing requirements for communications networking devices in electric power substations |
| IEEE 802.11 | Wireless LAN |
| IEEE 802.15.4 | Low-rate wireless PHY/MAC (used by WirelessHART and ISA100.11a) |

#### Time-Sensitive Networking (TSN) standards

TSN is a set of IEEE 802.1 amendments that add bounded latency and high availability to standard Ethernet:

| Amendment | Function |
| --- | --- |
| 802.1AS | Time synchronization |
| 802.1Qbv | Time-aware shaper (scheduled transmission windows) |
| 802.1Qbu / 802.3br | Frame preemption |
| 802.1Qci | Per-stream filtering and policing |
| 802.1CB | Frame replication and elimination for reliability (FRER) |
| 802.1Qcc | Stream reservation and configuration |
| 802.1Qav | Credit-based shaper |

Industrial interoperability profiles for TSN are developed jointly with IEC under IEC/IEEE 60802. Consortia such as PI, ODVA, and the OPC Foundation define how their own protocols map onto TSN. The AVnu Alliance has run TSN interoperability and certification programs. The publication status of IEC/IEEE 60802 should be confirmed before it is referenced in a project [Unverified].

#### Registration authority role

The IEEE Registration Authority administers identifiers that every industrial network depends on:

- **OUI** (Organizationally Unique Identifier), the vendor prefix in MAC addresses.
- **Ethertype** values, which identify the payload protocol in Ethernet frames, such as 0x8892 for PROFINET and 0x88A4 for EtherCAT.

### ISA (International Society of Automation)

ISA is a professional society and an ANSI-accredited standards developer focused on process and manufacturing automation.

| Standard | Topic | Relationship to other bodies |
| --- | --- | --- |
| ISA-95 (ANSI/ISA-95) | Enterprise-control system integration; functional hierarchy and manufacturing operations management models | Basis for IEC 62264 / ISO/IEC 62264 |
| ISA-88 (ANSI/ISA-88) | Batch control models and terminology | Basis for IEC 61512 |
| ISA/IEC 62443 (ISA-99) | Industrial automation and control systems security | Developed jointly with IEC TC 65 |
| ISA-100.11a | Wireless systems for industrial automation | Adopted as IEC 62734 |
| ISA-18.2 | Alarm management lifecycle | Adopted as IEC 62682 |
| ISA-84 | Safety instrumented systems for the process industry | Aligned with IEC 61511 |
| ISA-101 | Human-machine interfaces for process automation | ISA-only |
| ISA-5.1 | Instrumentation symbols and identification (P&ID notation) | ISA-only |

#### ISA/IEC 62443 structure

| Part | Content |
| --- | --- |
| 62443-1-x | General: concepts, terminology, metrics |
| 62443-2-x | Policies and procedures: security program for asset owners (2-1), requirements for service providers (2-4) |
| 62443-3-x | System: security risk assessment and system design (3-2), system security requirements and security levels (3-3) |
| 62443-4-x | Component: secure product development lifecycle (4-1), technical security requirements for components (4-2) |

The standard organizes protection around seven Foundational Requirements (FR 1 to 7): identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability. Target Security Levels (SL 1 to 4) express increasing protection against more capable attackers. Zones and conduits are the segmentation model.

#### ISA affiliates

- **ISA Security Compliance Institute (ISCI)** runs the ISASecure certification program, with certifications aligned to 62443 (component, system, and secure development lifecycle assurance).
- **ISA Global Cybersecurity Alliance (ISAGCA)** promotes industrial cybersecurity adoption.

### IETF (Internet Engineering Task Force)

The IETF is an open, volunteer-driven body with no formal membership. Anyone can participate in mailing lists and meetings. It publishes Requests for Comments (RFCs). It does not define industrial automation protocols as such, but it defines the substrate they run on.

#### RFCs and working groups relevant to industrial networks

| Reference | Topic |
| --- | --- |
| RFC 791 / 8200 | IPv4 / IPv6 |
| RFC 768 / RFC 9293 | UDP / TCP |
| RFC 2474 | Differentiated Services (DiffServ) |
| RFC 3376 / RFC 3810 | IGMPv3 / MLDv2 (multicast group management; relevant to producer-consumer I/O traffic) |
| RFC 1006 | ISO transport service on top of TCP (used by protocols such as S7 communication and IEC 61850 MMS on TCP port 102) |
| RFC 5905 | NTPv4 |
| RFC 3411 to 3418 | SNMPv3 architecture and protocol operations |
| RFC 6241 / RFC 7950 | NETCONF and YANG |
| RFC 8446 / RFC 9147 | TLS 1.3 / DTLS 1.3 |
| RFC 7252 | CoAP (constrained application protocol) |
| RFC 8949 | CBOR (concise binary object representation) |
| RFC 6550 | RPL routing for low-power and lossy networks |
| RFC 9030 | 6TiSCH architecture (IPv6 over TSCH mode of IEEE 802.15.4) |
| RFC 8655 | DetNet architecture (deterministic networking over Layer 3) |

#### Practical consequences

- **Ports and protocol numbers** are managed through IANA under IETF processes. Industrial protocols register their well-known ports there.
- **Security protocols** (TLS and DTLS) underpin OPC UA over HTTPS, MQTT over TLS, and CIP Security.
- **DetNet** targets bounded latency across routed networks, complementing IEEE TSN at Layer 2.
- **IETF vs IEEE roles:** IEEE defines Layer 1 and 2 behavior. The IETF defines Layer 3 and above. TSN and DetNet are designed to be complementary.

### PI (PROFIBUS and PROFINET International)

PI is the user organization behind PROFIBUS and PROFINET. It is organized as an international umbrella with regional associations and a network of competence centers and accredited test laboratories.

#### Technologies

| Technology | Description |
| --- | --- |
| PROFIBUS (DP, PA) | Serial fieldbus (IEC 61158 Type 3) for factory and process automation |
| PROFINET | Industrial Ethernet (IEC 61158 Type 10) with RT, IRT, and TSN-based communication |
| PROFIsafe | Safety communication profile on PROFIBUS and PROFINET (IEC 61784-3) |
| PROFIdrive | Drive profile for motion control |
| PROFIenergy | Energy management profile |
| IO-Link | Point-to-point sensor and actuator interface (IEC 61131-9), supported through the IO-Link Community [Unverified: confirm the community's current organizational placement] |
| Ethernet-APL | PROFINET over single-pair Ethernet for process automation, created with other consortia |
| Process Automation Device Information Model (PA-DIM) | Common device information model for process instruments |

#### Specifications, conformance, and identifiers

- **Conformance classes** define capability tiers: CC-A (basic real-time communication), CC-B (adds network diagnostics and topology information using SNMP and LLDP), CC-C (adds IRT bandwidth reservation and isochronous operation), and CC-D (TSN-based).
- **Netload classes** define how much background and cyclic traffic a device can handle.
- **GSDML** (General Station Description Markup Language) is the XML device description file used by engineering tools. It is based on ISO 15745.
- **Vendor ID and Device ID** are assigned by PI to identify manufacturers and products.
- **Certification** is performed by PI-accredited test labs, resulting in a certificate and a product listing.
- **Security:** PROFINET specifications define security classes with progressively stronger protection. Confirm the exact class definitions in the current specification [Unverified].
- **Integration:** PI collaborates with the OPC Foundation on an OPC UA companion specification for PROFINET and with other organizations on information models such as the Asset Administration Shell and the Module Type Package (MTP) for modular process plants.

### ODVA

ODVA is the organization that manages the Common Industrial Protocol (CIP) and its network adaptations. It originated as the Open DeviceNet Vendors Association and now supports several technologies.

#### CIP network adaptations and extensions

| Technology | Description |
| --- | --- |
| CIP | Object-oriented application-layer protocol common to all adaptations |
| EtherNet/IP | CIP over standard Ethernet and TCP/UDP/IP; TCP/UDP port 44818 for explicit messaging, UDP port 2222 for implicit (cyclic) I/O |
| DeviceNet | CIP over CAN |
| ControlNet | CIP over a deterministic scheduled network |
| CompoNet | CIP at the sensor and actuator level |
| CIP Safety | Safety protocol on CIP networks (IEC 61784-3, up to SIL 3 in certified implementations) |
| CIP Motion and CIP Sync | Motion control with time synchronization based on IEEE 1588 |
| CIP Security | Authentication, integrity, and confidentiality for EtherNet/IP using TLS and DTLS with X.509 certificates |
| Device Level Ring (DLR) | Ring redundancy for EtherNet/IP devices |

#### Specification structure and conformance

- **Volumes:** the CIP specification is split into volumes, for example Volume 1 (CIP Common Specification), Volume 2 (EtherNet/IP adaptation of CIP), Volume 3 (DeviceNet adaptation), and Volume 5 (CIP Safety). Additional volumes cover other adaptations and integrations.
- **EDS:** the Electronic Data Sheet is the text device description file that describes a device's CIP objects and connections to configuration tools.
- **Vendor ID:** each manufacturer gets a CIP Vendor ID from ODVA.
- **Conformance:** devices are tested with ODVA conformance test tools, and ODVA issues a declaration of conformity after testing, including at authorized independent test labs.
- **IEC alignment:** CIP is IEC 61158 Type 2 and IEC 61784-1 CPF 2.
- **TSN and APL:** ODVA has published guidance on EtherNet/IP over TSN and participates in Ethernet-APL. Check current ODVA publications for feature maturity.

### ETG (EtherCAT Technology Group)

ETG supports EtherCAT, a real-time Ethernet technology originally developed by Beckhoff Automation. EtherCAT uses on-the-fly frame processing: each slave device reads and writes its data as a single Ethernet frame passes through, which gives very low latency and high bandwidth efficiency.

#### Specification family (ETG documents)

| Document | Topic |
| --- | --- |
| ETG.1000 | EtherCAT protocol specification, mirrors IEC 61158 Type 12 and IEC 61784-2 CPF 12 |
| ETG.1020 | Protocol enhancements |
| ETG.1300 | Indicator and labeling specification |
| ETG.2000 | EtherCAT Slave Information (ESI) schema |
| ETG.5001 | Modular Device Profile (MDP) |
| ETG.5100 | Safety over EtherCAT (FSoE) protocol |
| ETG.6010 | Implementation directive for the CiA 402 drive profile |

Other ETG documents cover master classes, conformance test requirements, and additional device profiles. Check the ETG document list for the current numbering.

#### Features and governance

- **Distributed Clocks** provide synchronized timing across slaves, commonly in the sub-microsecond range, depending on hardware.
- **EtherCAT P** carries power and data over one cable. **EtherCAT G** targets gigabit operation. Check current ETG publications for status.
- **ESI files** (XML) describe devices to the master or engineering tool. The Slave Information Interface (SII) EEPROM stores device identity and basic configuration inside the slave.
- **Vendor ID:** assigned by ETG to member companies.
- **Conformance:** the EtherCAT Conformance Test Tool (CTT) is used for slave testing, with ETG-recognized test centers for formal testing and certificates.
- **Licensing:** ETG membership is generally required for device vendors to obtain a Vendor ID and the associated EtherCAT technology rights. Verify current terms with ETG [Unverified].
- **Transport:** EtherCAT frames use Ethertype 0x88A4. EtherCAT can also be encapsulated in UDP (port 34980) for communication across routers.

### OPC Foundation

The OPC Foundation maintains OPC UA (Unified Architecture), a platform-independent, service-oriented architecture for secure industrial data exchange and information modeling. It succeeded the earlier OPC Classic family (DA, HDA, A&E), which relied on Microsoft COM/DCOM.

#### OPC UA specification parts (OPC 10000 series, aligned with IEC 62541)

| Part | Content |
| --- | --- |
| 1 | Overview and concepts |
| 2 | Security model |
| 3 | Address space model |
| 4 | Services |
| 5 | Information model |
| 6 | Mappings (UA Binary over `opc.tcp`, HTTPS, and others) |
| 7 | Profiles |
| 8 | Data Access |
| 9 | Alarms and Conditions |
| 11 | Historical Access |
| 12 | Discovery and global services |
| 14 | PubSub |
| 15 | Safety |
| 100 | Devices (device information model) |

#### Key capabilities

- **Client/server** communication, with the default binary TCP endpoint on port 4840.
- **PubSub** for one-to-many exchange over UDP (UADP encoding), Ethernet Layer 2, or brokers such as MQTT and AMQP. PubSub is the mechanism used for TSN-based deployments.
- **Security:** application instance certificates (X.509), signing and encryption through security policies, user authentication, and role-based access. Current security policies use stronger algorithms such as RSA with SHA-256, while older policies based on SHA-1 are deprecated.
- **Information modeling:** companion specifications define standardized models for domains and device types. Examples include OPC UA for Machinery (OPC 40001-1), Robotics (OPC 40010-1), and Devices (OPC 10000-100). Other joint working groups cover PackML, MTConnect, PROFINET, Euromap injection-molding interfaces, and machine vision.
- **Field eXchange (FX):** the Field Level Communications initiative extends OPC UA to controller-to-controller and controller-to-device communication, targeting deterministic operation over TSN. The release status of each part should be confirmed before use [Unverified].
- **Certification:** the OPC Foundation certification program uses the Compliance Test Tool (CTT) and certification labs. Product profiles and facets (for example embedded server profiles for constrained devices) define what a certified product supports.
- **Reference implementations:** the Foundation publishes open-source reference stacks (such as .NET Standard). Licensing varies by repository and membership level, so check each license.

### Other Relevant Organizations

| Organization | Technology or role |
| --- | --- |
| FieldComm Group | HART, FOUNDATION Fieldbus, Field Device Integration (FDI, IEC 62769) |
| CC-Link Partner Association (CLPA) | CC-Link, CC-Link IE, CC-Link IE TSN |
| CAN in Automation (CiA) | CANopen, CAN FD profiles, CiA 402 drive profile |
| Modbus Organization | Modbus protocol specifications |
| IO-Link Community | IO-Link sensor and actuator interface |
| AVnu Alliance | TSN interoperability and certification programs |
| Industry IoT Consortium (formerly Industrial Internet Consortium) | IIoT reference architectures and testbeds |
| Plattform Industrie 4.0 and IDTA | Industry 4.0 reference model and Asset Administration Shell (IEC 63278) |
| NAMUR | Process-industry user association; NE recommendations |
| OASIS and Eclipse Foundation | MQTT and AMQP (OASIS); Sparkplug (Eclipse) |
| MTConnect Institute | Machine tool data standard |
| OMAC | PackML packaging machine state model |
| NIST | Not an SDO; publishes guidance such as SP 800-82 for industrial control system security |
| ANSI, CENELEC, DIN/DKE, BSI, JISC | National and regional bodies that adopt, translate, or harmonize international standards |
| UL and other test houses | Product safety certification (for example UL 61010, UL 508A) |
| NFPA | NFPA 79, electrical standard for industrial machinery (United States) |

### How Consortia and Formal Bodies Interact

1. A consortium develops and maintains a specification and a conformance test suite.
2. Its specification can be submitted through national committees for adoption into an IEC series, as happened with the fieldbus types in IEC 61158.
3. The IEC text becomes the normative reference in tenders, regulations, and contracts.
4. Device interoperability still depends on the consortium's conformance program, device description formats, and vendor identifiers.
5. Consortium specifications in turn cite IEEE and IETF standards for lower and upper layers, such as IEEE 802.3 for the PHY and IETF TLS for security.

The effects of this split:

- **Legal and procurement** language usually cites IEC, ISO, or EN standards.
- **Engineering practice** uses consortium documents, tools, and certificates.
- **Divergence risk:** the IEC edition and the consortium's current specification version can differ. Confirm which one a certificate or contract refers to.

### Worked Example: One Device, Many Standards

A drive with PROFINET communication, a safe torque off function, and a security hardening claim touches several organizations.

| Concern | Governing document | Issuer |
| --- | --- | --- |
| Ethernet PHY and MAC | IEEE 802.3 | IEEE |
| VLAN tagging and priority | IEEE 802.1Q | IEEE |
| Neighbor discovery | IEEE 802.1AB (LLDP) | IEEE |
| Time synchronization | IEEE 1588 / 802.1AS | IEEE |
| IP, UDP, SNMP | RFC 791, RFC 768, SNMPv3 RFCs | IETF |
| Protocol specification | IEC 61158 Type 10, PROFINET specification | IEC, PI |
| Device description | GSDML | PI |
| Conformance certificate | PROFINET certification | PI test lab |
| Safety communication | PROFIsafe, IEC 61784-3 | PI, IEC |
| Safe torque off function | IEC 61800-5-2, IEC 61508 | IEC |
| Machine-level safety performance | ISO 13849-1 | ISO |
| Product security | IEC 62443-4-2, ISASecure certification | IEC/ISA, ISCI |
| EMC | IEC 61000-6-2, 61000-6-4 | IEC |
| Enclosure rating | IEC 60529 | IEC |
| Vertical integration | OPC UA companion specification | OPC Foundation |

The same exercise for an EtherNet/IP device would replace PI documents with ODVA's CIP volumes, EDS, and conformance tests. For an EtherCAT device it would use ETG.1000, ESI, and the EtherCAT Conformance Test Tool.

### Registries and Identifiers

Several identifier spaces tie the standards bodies to what appears on a wire capture:

| Identifier | Registry holder | Example |
| --- | --- | --- |
| MAC vendor prefix (OUI) | IEEE Registration Authority | First three bytes of a device MAC address |
| Ethertype | IEEE Registration Authority | 0x8892 PROFINET, 0x88A4 EtherCAT, 0x88CC LLDP, 0x88F7 PTP, 0x88B8 GOOSE |
| TCP/UDP port numbers | IANA (under IETF processes) | 502 Modbus TCP, 44818 EtherNet/IP, 4840 OPC UA |
| PROFINET Vendor ID | PI | Assigned per manufacturer |
| CIP Vendor ID | ODVA | Assigned per manufacturer |
| EtherCAT Vendor ID | ETG | Assigned per member vendor |
| OPC UA namespace URIs | Defined by publishers; OPC Foundation for standard models | `http://opcfoundation.org/UA/` |

The script below illustrates a lookup of the standards owner for protocol identifiers seen in a capture. It is a teaching aid with a small hand-built table, not a protocol analyzer. Registry contents and assignments change over time, so always consult the official registries.

```python
ETHERTYPES = {
    0x0800: ("IPv4", "IETF RFC 791"),
    0x86DD: ("IPv6", "IETF RFC 8200"),
    0x88CC: ("LLDP", "IEEE 802.1AB"),
    0x88F7: ("PTP", "IEEE 1588 / IEC 61588"),
    0x8892: ("PROFINET RT", "PI (IEC 61158 Type 10)"),
    0x88A4: ("EtherCAT", "ETG (IEC 61158 Type 12)"),
    0x88B8: ("GOOSE", "IEC 61850-8-1"),
}

L4_PORTS = {
    ("tcp", 502): ("Modbus TCP", "Modbus Organization"),
    ("udp", 2222): ("EtherNet/IP I/O", "ODVA"),
    ("tcp", 44818): ("EtherNet/IP explicit", "ODVA"),
    ("tcp", 4840): ("OPC UA binary", "OPC Foundation (IEC 62541)"),
    ("tcp", 8883): ("MQTT over TLS", "OASIS (ISO/IEC 20922)"),
}


def owner_of_ethertype(value):
    return ETHERTYPES.get(value, ("unknown", "check the IEEE Ethertype registry"))


def owner_of_port(proto, port):
    return L4_PORTS.get((proto, port), ("unknown", "check the IANA port registry"))


for et in (0x0800, 0x86DD, 0x88CC, 0x88F7, 0x8892, 0x88A4, 0x88B8, 0x1234):
    name, owner = owner_of_ethertype(et)
    print(f"0x{et:04X}  {name:<13}  {owner}")

print()

for proto, port in (("tcp", 502), ("udp", 2222), ("tcp", 44818), ("tcp", 4840), ("tcp", 8883)):
    name, owner = owner_of_port(proto, port)
    print(f"{proto}/{port:<5}  {name:<20}  {owner}")
```

**Output**

```text
0x0800  IPv4           IETF RFC 791
0x86DD  IPv6           IETF RFC 8200
0x88CC  LLDP           IEEE 802.1AB
0x88F7  PTP            IEEE 1588 / IEC 61588
0x8892  PROFINET RT    PI (IEC 61158 Type 10)
0x88A4  EtherCAT       ETG (IEC 61158 Type 12)
0x88B8  GOOSE          IEC 61850-8-1
0x1234  unknown        check the IEEE Ethertype registry

tcp/502    Modbus TCP            Modbus Organization
udp/2222   EtherNet/IP I/O       ODVA
tcp/44818  EtherNet/IP explicit  ODVA
tcp/4840   OPC UA binary         OPC Foundation (IEC 62541)
tcp/8883   MQTT over TLS         OASIS (ISO/IEC 20922)
```

### Conformance and Certification Workflow

```mermaid
flowchart TD
    A[Select technology and read normative specification] --> B[Join consortium or register Vendor ID]
    B --> C[Implement stack or license stack, ASIC, or FPGA IP]
    C --> D[Create device description: GSDML, EDS, ESI, or OPC UA NodeSet]
    D --> E[Pre-compliance run with consortium test tool]
    E --> F{All tests pass?}
    F -- No --> C
    F -- Yes --> G[Formal conformance test at authorized lab]
    G --> H[Certificate and product listing]
    H --> I[Interoperability events and field feedback]
    I --> J[Specification revision or errata]
    J --> C
```

The sequence is common across PI, ODVA, ETG, and the OPC Foundation, but each organization has its own tools, labs, and fees. Safety and security certification (for example against IEC 61784-3 or IEC 62443-4-2) is a separate, additional assessment by an accredited certification body.

### Regulatory Context

Standards become legally significant through regulation and contract. The following relationships are common, but dates and harmonized-standard lists change, so verify them with the relevant authority.

- **European Union:** CE marking relies on harmonized EN standards that implement IEC and ISO texts, for example EN IEC 61000-6-2 and 61000-6-4 for EMC, EN ISO 13849-1 and EN IEC 62061 for machinery safety. The Machinery Regulation (EU) 2023/1230 replaces the Machinery Directive from January 2027, and the Cyber Resilience Act (Regulation (EU) 2024/2847) phases in obligations on connected products through 2026 and 2027.
- **United States:** standards such as NFPA 79, UL 61010, and UL 508A are often invoked by authorities having jurisdiction, insurers, and customers, while ANSI-published ISA standards and NIST guidance shape security programs.
- **Contracts and tenders:** specifications routinely require IEC 62443 conformance, PROFINET or EtherNet/IP certification, IP ratings from IEC 60529, and EMC compliance, usually with dated references.

### Practical Guidance for Selecting and Citing Standards

| Question | Recommended practice |
| --- | --- |
| Which document is authoritative? | Use the formal standard for legal and contractual claims, and the consortium specification for implementation detail |
| Which edition applies? | Cite designation, part, edition, and year; check amendments and corrigenda |
| Is a "certified" product enough? | Check what the certificate covers (protocol conformance, safety, security, or EMC), the version tested, and the issuing lab |
| Is the specification free? | Check licensing, membership requirements, vendor ID rules, and patent or IP terms before committing to a technology |
| Which body covers lower layers? | IEEE for PHY and MAC, IETF for IP and above, consortium for the industrial application layer |
| How is security assessed? | IEC 62443 distinguishes component certification, system certification, and secure development process certification, and they are not interchangeable |
| Where do I check identifiers? | Official registries: IEEE Registration Authority, IANA, and each consortium's vendor database |

### Common Pitfalls

- **Treating a consortium specification as an IEC standard** (or the reverse), and so citing the wrong document in a contract.
- **Assuming IEC 61158 membership implies interoperability.** Different types are different technologies.
- **Citing undated or outdated editions**, which can silently change requirements.
- **Confusing certification scope.** A protocol conformance certificate says nothing about functional safety or cybersecurity.
- **Overlooking licensing.** An openly downloadable specification can still require membership, vendor ID registration, or IP licensing to ship products.
- **Ignoring amendment structure.** TSN features, for example, are folded into IEEE 802.1Q over time, so the standalone amendment designation may be outdated.
- **Treating informative documents as normative.** IETF Informational RFCs, ISA technical reports, and consortium application notes do not set requirements.
- **Relying on memorized identifiers.** Ethertypes, ports, and vendor IDs should be verified against the official registries.

**Conclusion**

Industrial communication standards come from three complementary sources. IEC, ISO, IEEE, and ISA supply formally balloted standards that carry legal and contractual weight. The IETF supplies the open Internet protocol layers. PI, ODVA, ETG, and the OPC Foundation supply the protocol specifications, device description formats, vendor identifiers, and conformance programs that make devices interoperate. Reliable industrial network design starts by identifying which organization owns each layer and each assurance claim (protocol, safety, security, environmental), then citing the correct document and edition for each.

**Related Topics**

- IEC 61158 and IEC 61784 Fieldbus Profile Structure
- IEC 62443 Zones, Conduits, and Security Levels
- IEEE 802.1 Time-Sensitive Networking Standards and IEC/IEEE 60802
- IEEE 1588 PTP Profiles for Industry and Power Systems
- PROFINET Conformance Classes and Certification
- CIP Object Model and EtherNet/IP Conformance
- EtherCAT ESI Files and Master Conformance
- OPC UA Information Modeling and Companion Specifications
- OPC UA Field eXchange and Controller-to-Controller Communication
- Functional Safety Communication: PROFIsafe, CIP Safety, and Fail Safe over EtherCAT
- Ethernet-APL and 2-WISE for Process Automation
- Asset Administration Shell and Industry 4.0 Reference Architectures
- Regulatory Frameworks for Industrial Products: CE Marking, Machinery Regulation, Cyber Resilience Act