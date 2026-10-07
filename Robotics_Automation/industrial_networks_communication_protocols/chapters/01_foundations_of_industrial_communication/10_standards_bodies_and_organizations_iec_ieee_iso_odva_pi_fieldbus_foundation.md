## Standards Bodies and Organizations (IEC, IEEE, ISO, ODVA, PI, Fieldbus Foundation)


### Overview

Industrial networks depend on a layered ecosystem of organizations that write, maintain, certify, and promote communication standards. Some are formal international standardization bodies (IEC, ISO, IEEE) that publish consensus documents through structured national-committee processes. Others are industry consortia or user associations (ODVA, PROFIBUS & PROFINET International, the former Fieldbus Foundation) that specify a particular protocol family, run conformance testing, and manage a certification and logo program. The two categories interact: consortium specifications are frequently submitted to IEC for adoption as international standards, which is how a vendor-driven protocol becomes a citable, procurement-safe reference.

**Key Points**

- Formal bodies produce **standards** through national-member voting; consortia produce **specifications** through member-company working groups.
- Consortia typically add what formal bodies do not: conformance test suites, interoperability plug-fests, certified test labs, device-registration and vendor-ID programs, and training.
- A single protocol may exist simultaneously as a consortium specification, an IEC standard, and (for the physical/data-link layers) an IEEE or ISO/IEC-referenced technology.
- Organizational status and product-family names change over time through mergers and rebranding. Verify current status on each organization's official website before citing it in a procurement or compliance document. [Unverified for any date after this document was written]

### Roles in the Standards Ecosystem

| Role | Description | Typical Organization |
| --- | --- | --- |
| International standardization | Consensus standards adopted by national committees | IEC, ISO, ITU |
| Technical professional society | Standards developed by individual technical experts | IEEE |
| Protocol specification owner | Owns and evolves a specific protocol family | ODVA, PI, FieldComm Group |
| Conformance and certification | Test tools, accredited labs, logo programs | ODVA, PI, FieldComm Group |
| Regional and national adoption | Transposition of international standards | CENELEC, ANSI, DIN, BSI, JISC |
| Sector regulation and profiles | Safety, functional safety, cybersecurity profiles | IEC TC 65, ISA |

### IEC (International Electrotechnical Commission)

The IEC prepares and publishes international standards for electrical, electronic, and related technologies. Its members are **national committees**, and each country holds one vote per technical body, which is what gives an IEC standard broad legal and procurement recognition.

#### Relevant Technical Committees

- **IEC TC 65 (Industrial-process measurement, control and automation):** the primary home for industrial communication standards.
  - **SC 65C (Industrial networks):** fieldbus and industrial Ethernet profiles.
  - **SC 65A (System aspects):** functional safety (IEC 61508 family relationships), system-level requirements.
  - **SC 65B (Measurement and control devices):** device-level concerns, including device integration.
  - **WG 10 (Security for industrial process measurement and control):** works on the IEC 62443 series.
- **IEC TC 57:** power-system communications (IEC 61850, IEC 60870).
- **IEC TC 44:** safety of machinery, electrotechnical aspects.
- **ISO/IEC JTC 1:** joint technical committee with ISO on information technology.

#### Key IEC Industrial Communication Standards

| Standard | Subject |
| --- | --- |
| **IEC 61158** | Digital data communications for measurement and control: fieldbus for use in industrial control systems (multi-part; defines fieldbus "Types") |
| **IEC 61784** | Industrial communication networks profiles (CPF: Communication Profile Families) |
| **IEC 61918** | Installation of communication networks in industrial premises |
| **IEC 61784-3** | Functional safety fieldbuses (safety communication profiles) |
| **IEC 62443** | Industrial automation and control systems security (multi-part) |
| **IEC 61131-3** | PLC programming languages (relevant to how device data is consumed) |
| **IEC 61499** | Function blocks for distributed automation |
| **IEC 62439** | High-availability automation networks (PRP, HSR, MRP) |
| **IEC 61850** | Communication networks and systems for power utility automation |
| **IEC 62541** | OPC Unified Architecture |
| **IEC 61588** | Precision clock synchronization (aligned with IEEE 1588) |
| **IEC/IEEE 60802** | TSN profile for industrial automation |

#### IEC 61158 and the Fieldbus "Type" Model

IEC 61158 is organized as a multi-part standard in which each fieldbus technology is registered as a numbered **Type**. The parts are split across layers: physical layer (Part 2), data-link layer service and protocol (Parts 3-x and 4-x), application layer service and protocol (Parts 5-x and 6-x). This layered breakdown mirrors the ISO/OSI reference model, using only the layers each fieldbus actually implements (commonly layers 1, 2, and 7).

Commonly cited Type assignments (as published in the standard):

| Type | Technology Family |
| --- | --- |
| Type 1 | Foundation Fieldbus H1 |
| Type 2 | CIP (ControlNet, EtherNet/IP) |
| Type 3 | PROFIBUS |
| Type 4 | P-NET |
| Type 5 | Foundation Fieldbus HSE |
| Type 6 | SwiftNet |
| Type 7 | WorldFIP |
| Type 8 | INTERBUS |
| Type 9 | FF H1 Ethernet |
| Type 10 | PROFINET |
| Type 11 | TCnet |
| Type 12 | EtherCAT |
| Type 13 | Ethernet POWERLINK |
| Type 14 | EPA |
| Type 15 | Modbus-RTPS |
| Type 16 | SERCOS |
| Type 17 | VNET/IP |
| Type 18 | CC-Link |
| Type 19 | SERCOS III |
| Type 20 | HART |
| Type 21 | Vnet/IP-based (RAPIEnet) |
| Type 22 | Reserved/other |
| Type 23 | CC-Link IE |
| Type 24 | Reserved/other |

[Unverified] Exact Type-to-technology mappings for the higher-numbered entries above should be confirmed against the current edition of IEC 61158 before being used in a normative context, as edition amendments have added and reassigned entries.

#### IEC 61784 Communication Profile Families

IEC 61784-1 (and its parts for Ethernet-based technologies) groups implementations into **Communication Profile Families (CPF)** so that a product can claim conformance to a defined profile rather than to an entire multi-option standard. Examples of the naming pattern:

- **CPF 1:** Foundation Fieldbus
- **CPF 2:** CIP
- **CPF 3:** PROFIBUS and PROFINET
- **CPF 4:** P-NET
- **CPF 5:** WorldFIP
- **CPF 6:** INTERBUS
- **CPF 8:** CC-Link
- **CPF 12:** EtherCAT
- **CPF 13:** Ethernet POWERLINK
- **CPF 16:** SERCOS

**Example**

A vendor claims "IEC 61784-2 CPF 3/6" for a PROFINET device. This tells a procurement engineer the device conforms to a specific real-time profile (profile 6 within family 3), which is far more precise than saying "PROFINET compatible."

### ISO (International Organization for Standardization)

ISO develops standards across nearly every industry. Its relevance to industrial networks is mainly through the **OSI reference model**, the vocabulary it provides, and shared work with the IEC.

#### Relevant ISO Contributions

| Standard | Relevance |
| --- | --- |
| **ISO/IEC 7498-1** | OSI Basic Reference Model (the seven-layer model used to describe every fieldbus) |
| **ISO/IEC 8802-3** | Ethernet (the ISO/IEC adoption of IEEE 802.3) |
| **ISO 11898** | CAN (Controller Area Network) data link and physical signaling |
| **ISO 11519** | Low-speed CAN (superseded in most uses by ISO 11898-3) |
| **ISO 15745** | Application integration framework (device description and profiles) |
| **ISO 15765** | Diagnostic communication over CAN |
| **ISO 13849** | Safety of machinery: safety-related parts of control systems |
| **ISO/IEC 27001 / 27002** | Information security management (organizational context for IEC 62443) |
| **ISO 9506 (MMS)** | Manufacturing Message Specification, used by IEC 61850 |
| **ISO/IEC JTC 1/SC 6** | Telecommunications and information exchange between systems |
| **ISO/IEC JTC 1/SC 25** | Interconnection of IT equipment (home and building automation, including ISO/IEC 14543 KNX) |

**Key Points**

- ISO 11898 is the reason CAN-based industrial protocols (CANopen, DeviceNet, J1939) share a common data-link and physical foundation.
- ISO and IEC cooperate through **JTC 1** so that IT-domain standards are not published twice with conflicting content.
- ISO 13849 and IEC 62061 are complementary machine-safety standards; they address safety-function performance levels/SIL from different but overlapping design methodologies.

### IEEE (Institute of Electrical and Electronics Engineers)

IEEE standards are developed through the **IEEE Standards Association (IEEE-SA)** by individual technical experts (rather than national delegations). Its most consequential contribution to industrial networking is the **IEEE 802** family, which defines the layer-1/layer-2 technology beneath Industrial Ethernet.

#### IEEE 802 Standards in Industrial Context

| Standard | Subject | Industrial Relevance |
| --- | --- | --- |
| **IEEE 802.3** | Ethernet (wired LAN) | Foundation of EtherNet/IP, PROFINET, Modbus TCP, EtherCAT physical layer |
| **IEEE 802.3bw / 802.3bp / 802.3cg** | 100BASE-T1, 1000BASE-T1, 10BASE-T1L/T1S | Single-pair Ethernet for automotive and field-level industrial use |
| **IEEE 802.1Q** | VLANs and bridging | Traffic segmentation, priority tagging |
| **IEEE 802.1p** | Priority tagging (folded into 802.1Q) | Layer-2 QoS for real-time traffic |
| **IEEE 802.1AS** | Timing and synchronization (gPTP) | Time base for TSN |
| **IEEE 802.1Qbv** | Time-aware shaper | Scheduled traffic for deterministic delivery |
| **IEEE 802.1Qbu / 802.3br** | Frame preemption | Reduces latency caused by large frames |
| **IEEE 802.1CB** | Frame replication and elimination for reliability | Seamless redundancy |
| **IEEE 802.1Qci** | Per-stream filtering and policing | Protection against misbehaving streams |
| **IEEE 802.1X** | Port-based network access control | Device authentication on Ethernet ports |
| **IEEE 802.11** | Wireless LAN | Industrial Wi-Fi |
| **IEEE 802.15.4** | Low-rate wireless PAN | Physical/MAC layer beneath WirelessHART, ISA100.11a, Zigbee |
| **IEEE 802.15.1** | Bluetooth (historical) | Short-range wireless |

#### Other IEEE Standards Relevant to Industrial Communication

- **IEEE 1588 (PTP):** Precision Time Protocol, the basis for clock synchronization in industrial Ethernet. Its industrial usage is refined by profiles such as the IEC 61850-9-3 power profile and the IEC/IEEE 61588 alignment.
- **IEEE 1451:** Smart transducer interface standards.
- **IEEE C37.118:** Synchrophasor data transfer for power systems.
- **IEEE 2030 series:** Smart grid interoperability.
- **IEC/IEEE 60802:** A joint IEC/IEEE standard defining a TSN profile for industrial automation, an example of the two bodies co-authoring a document.

**Key Points**

- IEEE standards are copyrighted publications; access typically requires purchase or an IEEE Xplore subscription. The IEEE "Get IEEE 802" program has historically made older 802 standards freely available after a delay. [Unverified: check current policy]
- TSN is not a single standard but a **toolbox** of 802.1 amendments; a product must document which subset it implements.

### ODVA

ODVA is a global trade association whose members are companies that use and develop the **Common Industrial Protocol (CIP)** and its network adaptations. ODVA manages the specifications, conformance testing, and vendor registration for that technology family.

#### Technologies Managed by ODVA

| Technology | Description |
| --- | --- |
| **CIP (Common Industrial Protocol)** | Object-oriented application-layer protocol shared across networks |
| **EtherNet/IP** | CIP over standard Ethernet (TCP/UDP over IP) |
| **DeviceNet** | CIP over CAN |
| **ControlNet** | CIP over a scheduled, token-passing-style physical network |
| **CompoNet** | CIP over a compact bit-level network |
| **CIP Safety** | Safety extension for CIP networks |
| **CIP Motion** | Motion control extension |
| **CIP Sync** | Time synchronization using IEEE 1588 |
| **CIP Security** | Authentication, integrity, and confidentiality extensions for EtherNet/IP |

#### ODVA Programs and Services

1. **Specification publication:** The Volumes of *The CIP Networks Library* (for example, Volume 1 for CIP common specification, Volume 2 for EtherNet/IP adaptation).
2. **Vendor ID assignment:** Every CIP device manufacturer is assigned a unique Vendor ID, which is part of the device identity object.
3. **Conformance testing:** ODVA-authorized test labs run the *Conformance Test Software* to verify a device against the specification.
4. **Interoperability workshops ("plug-fests"):** Multi-vendor testing events.
5. **Logo and certification program:** Products that pass receive "ODVA Conformant" status.
6. **Special Interest Groups (SIGs):** Working groups for topics such as safety, motion, and security.

**Example: CIP Device Identity (conceptual)**

```python
# Illustrative structure of the CIP Identity Object (Class 0x01) attributes.
# This is a conceptual model, not a wire-level encoder.
identity_object = {
    "class_code": 0x01,
    "attributes": {
        1: {"name": "Vendor ID",       "type": "UINT",   "note": "assigned by ODVA"},
        2: {"name": "Device Type",     "type": "UINT",   "note": "profile per ODVA"},
        3: {"name": "Product Code",    "type": "UINT",   "note": "vendor-assigned"},
        4: {"name": "Revision",        "type": "STRUCT", "note": "major/minor"},
        5: {"name": "Status",          "type": "WORD",   "note": "device state bits"},
        6: {"name": "Serial Number",   "type": "UDINT",  "note": "unique per vendor"},
        7: {"name": "Product Name",    "type": "SHORT_STRING", "note": "human-readable"},
    },
}

for attr_id, meta in identity_object["attributes"].items():
    print(f"Attribute {attr_id}: {meta['name']} ({meta['type']}) - {meta['note']}")
```

**Output**



```
Attribute 1: Vendor ID (UINT) - assigned by ODVA
Attribute 2: Device Type (UINT) - profile per ODVA
Attribute 3: Product Code (UINT) - vendor-assigned
Attribute 4: Revision (STRUCT) - major/minor
Attribute 5: Status (WORD) - device state bits
Attribute 6: Serial Number (UDINT) - unique per vendor
Attribute 7: Product Name (SHORT_STRING) - human-readable
```

**Key Points**

- The Vendor ID is a governance artifact: it originates from ODVA's registry, not from the protocol itself.
- CIP is IEC 61158 Type 2 and IEC 61784 CPF 2, illustrating consortium-to-IEC adoption.
- Note that ODVA membership is not required to *use* the published specifications in some cases, but is required for certain services such as Vendor ID and conformance testing. [Unverified: confirm current membership terms with ODVA]

### PI (PROFIBUS & PROFINET International)

PI is the user organization that maintains **PROFIBUS**, **PROFINET**, **IO-Link** (jointly promoted, with PI acting as a steward for the community), and related profiles, including **PROFIsafe**, **PROFIdrive**, and **PROFIenergy**. It is organized as an umbrella body with regional user organizations (RPAs) in many countries, coordinated from a central office in Germany.

#### Technologies and Profiles Maintained by PI

| Technology / Profile | Purpose |
| --- | --- |
| **PROFIBUS DP** | Decentralized peripherals; cyclic I/O exchange over RS-485 |
| **PROFIBUS PA** | Process automation variant using MBP physical layer (IEC 61158-2 Type 1 signaling) with intrinsic-safety support |
| **PROFINET IO** | Real-time Ethernet for I/O (RT and IRT classes) |
| **PROFINET CBA** | Component-based automation (legacy) |
| **PROFIsafe** | Safety profile, transported over PROFIBUS or PROFINET as a "black channel" |
| **PROFIdrive** | Drive control profile |
| **PROFIenergy** | Energy-management profile |
| **IO-Link** | Point-to-point sensor/actuator communication (IEC 61131-9) |
| **PA Profile (Process Automation Device Information Model)** | Device model for PA instruments |
| **PROFINET over APL** | Ethernet-APL for process industry field devices |

#### PI Programs and Services

1. **Specification and guideline publication** (installation guidelines, commissioning guidelines, design guides).
2. **Vendor / Manufacturer ID assignment** for PROFIBUS and PROFINET devices.
3. **Competence Centers (PICC):** Regional centers that support development and answer technical questions.
4. **Test Labs (PITL):** Accredited labs that perform conformance and certification testing.
5. **Certification:** Devices must pass testing to carry the PI certificate and use PI logos.
6. **Training and certified engineer programs:** Curricula for network installation and design.

**Example: PROFINET Device Naming and Identification**

PROFINET devices are addressed logically by a **device name** (a station name), with the IP address resolved through the DCP (Discovery and Configuration Protocol). A simplified model:

```python
# Conceptual illustration of PROFINET DCP-style name resolution.
# Not a wire-accurate implementation.
network = {
    "conveyor-io-01": {"ip": "192.168.10.11", "mac": "00:0E:8C:AA:BB:01"},
    "drive-axis-02":  {"ip": "192.168.10.12", "mac": "00:0E:8C:AA:BB:02"},
}

def resolve(station_name):
    entry = network.get(station_name)
    if entry is None:
        return None
    return entry["ip"]

print(resolve("conveyor-io-01"))
print(resolve("unknown-device"))
```

**Output**



```
192.168.10.11
None
```

**Key Points**

- PROFIBUS is IEC 61158 Type 3 (with PROFIBUS PA also using Type 1 physical-layer signaling); PROFINET is IEC 61158 Type 10, both within IEC 61784 CPF 3.
- PROFIsafe's "black channel" principle means the safety layer does not rely on the underlying transport for safety integrity; the underlying network is treated as untrusted with respect to data errors. This principle is also used by CIP Safety in its own manner.
- PI is a user organization rather than a formal standards body; its specifications gain international status through adoption into IEC documents.

### Fieldbus Foundation (FF) and FieldComm Group

The **Fieldbus Foundation** was an international not-for-profit consortium that developed and promoted **Foundation Fieldbus** (FF), an all-digital, serial, two-way communication system for process automation. In 2015, the Fieldbus Foundation merged with the **HART Communication Foundation** to form the **FieldComm Group**, which now maintains both technologies (and related device-integration technologies such as FDI). [Confirmed: widely documented organizational history; verify with FieldComm Group for the latest details]

#### Technologies Historically Managed

| Technology | Description |
| --- | --- |
| **Foundation Fieldbus H1** | 31.25 kbit/s bus for field instruments, intrinsically-safe capable, supports bus power |
| **Foundation Fieldbus HSE** | High Speed Ethernet backbone running over standard Ethernet/IP at 100 Mbit/s |
| **Function Block model** | Standardized blocks (AI, AO, PID, etc.) enabling control in the field |
| **Device Description (DD)** | Language and files (DDL) describing device parameters |
| **HART** | Hybrid analog/digital protocol (now under FieldComm Group) |
| **WirelessHART** | Wireless mesh extension of HART (IEC 62591) |
| **FDI (Field Device Integration)** | IEC 62769 device integration standard combining DD, EDD, and packages |

#### Key Foundation Fieldbus Concepts

- **Link Active Scheduler (LAS):** The device on an H1 segment that schedules cyclic communication and token passing.
- **Scheduled vs. unscheduled communication:** Publisher/subscriber cyclic data is scheduled; client/server and report distribution use unscheduled windows.
- **Function blocks in the field:** Control algorithms such as PID can execute inside field devices, reducing dependence on a central controller.
- **Physical layer:** Defined by IEC 61158-2 (Type 1), 31.25 kbit/s, Manchester encoding, with trunk-and-spur topologies and specified cable types.

**Example: Simplified H1 Segment Bandwidth Reasoning**

For a 31.25 kbit/s segment, the raw bit time is

$$t_{bit} = \frac{1}{31250} = 32\ \mu s$$

A 16-byte publisher frame payload (ignoring preamble and delimiters for this simple estimate) contains $16 \times 8 = 128$ bits, giving a minimum transmission time of

$$t_{frame} \approx 128 \times 32\ \mu s = 4.096\ ms$$

[Inference] Real H1 macrocycle design must also account for preamble, start/end delimiters, inter-frame gaps, and scheduling overhead, so practical cycle times are longer than this raw calculation suggests.

**Key Points**

- The FF-to-FieldComm merger consolidated the two dominant process-instrument protocol communities.
- Foundation Fieldbus is IEC 61158 Type 1 (H1) and Type 5 (HSE); its function block and device description model influenced later device-integration work.
- Older documents referencing "Fieldbus Foundation" as a current organization are historical; new references should use **FieldComm Group**.

### Comparison of Organizations

| Attribute | IEC | ISO | IEEE | ODVA | PI | FieldComm Group (ex-FF/HCF) |
| --- | --- | --- | --- | --- | --- | --- |
| Type | Formal standards body | Formal standards body | Professional society / SDO | Trade association | User organization | Trade association |
| Membership basis | National committees | National bodies | Individuals / entities | Companies | Companies / regional orgs | Companies |
| Primary output | International standards | International standards | Standards | Specifications | Specifications, profiles | Specifications |
| Conformance testing | Not directly | Not directly | Not directly | Yes (authorized labs) | Yes (PITL) | Yes (registered/tested) |
| Vendor ID registry | No | No | OUI/MAC assignment (via IEEE Registration Authority) | Yes | Yes | Yes (manufacturer ID) |
| Typical layers | All, system level | OSI model, CAN | L1/L2 | L7 (CIP) with adaptations | L1, L2, L7 profiles | L1, L2, L7, device integration |
| Example artifact | IEC 61158 | ISO 11898 | IEEE 802.3 | The CIP Networks Library | PROFINET specification | FF specification, HART specification |

### Relationships and Adoption Pathways

```mermaid
flowchart TD
    subgraph Consortia["Industry Consortia and User Organizations"]
        ODVA["ODVA (CIP, EtherNet/IP)"]
        PI["PI (PROFIBUS, PROFINET)"]
        FCG["FieldComm Group (FF, HART)"]
    end

    subgraph Formal["Formal Standards Bodies"]
        IEC["IEC (TC 65 / SC 65C)"]
        ISO["ISO (OSI, CAN)"]
        IEEE["IEEE (802 family, 1588)"]
    end

    ODVA -->|submits specification| IEC
    PI -->|submits specification| IEC
    FCG -->|submits specification| IEC

    IEC -->|publishes| S61158["IEC 61158 (fieldbus Types)"]
    IEC -->|publishes| S61784["IEC 61784 (profile families)"]
    IEC -->|publishes| S62443["IEC 62443 (security)"]

    IEEE -->|802.3 Ethernet| ISO
    ISO -->|ISO/IEC 8802-3| S61158
    IEEE -->|802.1 TSN| J60802["IEC/IEEE 60802"]
    IEC --> J60802

    ODVA -->|conformance testing| Certified["Certified Products"]
    PI -->|conformance testing| Certified
    FCG -->|conformance testing| Certified
```

(svg_diagram) Standards Ecosystem Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>(svg_diagram) Standards Ecosystem Layers</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">(svg_diagram) Standards Ecosystem Layers</text>
<rect x="20" y="40" width="600" height="60" fill="#e8f0fe" stroke="#1a73e8" />
<text x="320" y="65" text-anchor="middle" font-weight="bold">Formal International Standards</text>
<text x="320" y="85" text-anchor="middle">IEC (61158, 61784, 62443) | ISO (7498, 11898) | IEEE (802.3, 802.1, 1588)</text>
<rect x="20" y="115" width="600" height="60" fill="#e6f4ea" stroke="#188038" />
<text x="320" y="140" text-anchor="middle" font-weight="bold">Consortium Specifications</text>
<text x="320" y="160" text-anchor="middle">ODVA (CIP) | PI (PROFIBUS/PROFINET) | FieldComm Group (FF/HART)</text>
<rect x="20" y="190" width="600" height="50" fill="#fef7e0" stroke="#f9ab00" />
<text x="320" y="212" text-anchor="middle" font-weight="bold">Conformance Testing and Certification</text>
<text x="320" y="230" text-anchor="middle">Test labs, plug-fests, logo programs, vendor ID registries</text>
<rect x="20" y="250" width="600" height="40" fill="#fce8e6" stroke="#d93025" />
<text x="320" y="275" text-anchor="middle" font-weight="bold">Certified Interoperable Field Devices and Controllers</text>
<line x1="320" y1="100" x2="320" y2="115" stroke="#555" />
<line x1="320" y1="175" x2="320" y2="190" stroke="#555" />
<line x1="320" y1="240" x2="320" y2="250" stroke="#555" />
</svg>

### How Standards Are Developed

#### Formal Body Process (IEC-style, simplified)

1. **Proposal stage:** A national committee proposes a new work item; approval requires a majority of participating members.
2. **Preparatory / Working Draft stage:** Experts within a working group draft the document.
3. **Committee Draft (CD) stage:** Circulated to national committees for comment.
4. **Committee Draft for Vote (CDV):** Formal vote; comments resolved.
5. **Final Draft International Standard (FDIS):** Final approval vote.
6. **Publication:** Published as an International Standard.
7. **Maintenance:** Periodic review; amendments and new editions.

#### Consortium Process (typical pattern)

1. Member companies form a **working group or SIG** around a technical need.
2. A **draft specification** is produced and reviewed by members.
3. **Reference implementations and test tools** are developed in parallel.
4. Specification is **ratified** by the organization's technical steering body.
5. **Conformance test labs** are authorized and the certification program is launched.
6. The organization may **submit** the specification to IEC for international standardization.

[Inference] The consortium process is generally faster than the formal-body process because it requires agreement among fewer stakeholders, at the cost of a narrower base of participating interests.

### Conformance, Certification, and Interoperability

Publishing a specification does not guarantee that two vendors' devices will interoperate. Consortia address this gap with layered assurance activities:

| Activity | Purpose | Typical Owner |
| --- | --- | --- |
| **Conformance testing** | Verifies a device implements the specification correctly | Authorized test labs |
| **Interoperability testing** | Verifies multi-vendor systems work together | Plug-fests, workshops |
| **Certification / logo** | Public claim of tested status | Consortium |
| **Device description registration** | Ensures configuration tools can load device data (EDS, GSD/GSDML, DD/EDDL, FDI package) | Consortium |
| **Vendor / manufacturer ID registration** | Uniquely identifies the device maker | Consortium |

**Device description file formats by organization**

| Organization | Description File |
| --- | --- |
| ODVA | **EDS** (Electronic Data Sheet) |
| PI (PROFIBUS) | **GSD** (General Station Description) |
| PI (PROFINET) | **GSDML** (XML-based GSD) |
| FieldComm Group | **DD / EDDL**, and **FDI** packages |
| IO-Link | **IODD** (IO Device Description) |

**Example: Minimal EDS Fragment (conceptual)**

```ini
[File]
    DescText = "Example I/O Adapter";
    CreateDate = 01-15-2024;
    ModDate = 01-15-2024;
    Revision = 1.1;

[Device]
    VendCode = 1234;
    VendName = "Example Vendor";
    ProdType = 12;
    ProdTypeStr = "Generic Device";
    ProdCode = 100;
    MajRev = 1;
    MinRev = 1;
    ProdName = "Example I/O Adapter";
```

The `VendCode` value is the ODVA-assigned Vendor ID. The value `1234` above is a placeholder and is not a real assignment.

### Practical Guidance for Engineers

#### Selecting Standards References in Documentation

- Cite the **formal standard** (for example, IEC 61158-x) for contractual and regulatory references, and the **consortium specification** for implementation detail.
- Record the **edition and amendment level** of every standard cited; editions change behavior and terminology.
- For security requirements, reference **IEC 62443** parts and target security levels rather than generic "secure" language.
- For safety communication, reference the relevant **IEC 61784-3** profile together with the safety-function standard (IEC 61508, ISO 13849, or IEC 62061).

#### Checking Vendor Claims

| Claim | What to verify |
| --- | --- |
| "EtherNet/IP compatible" | Is the device listed as ODVA-conformant, or merely built from the specification? |
| "PROFINET compatible" | Does it carry a PI certificate, and for which conformance class? |
| "IEC 61158 compliant" | Which Type, which parts, which edition? |
| "TSN capable" | Which 802.1 amendments, and is a profile (IEC/IEEE 60802) claimed? |
| "Functional safety certified" | Which standard, SIL/PL level, and which certification body? |

#### Common Pitfalls

- **Assuming "open" means "free":** Several specifications require membership or purchase.
- **Confusing conformance with interoperability:** Passing conformance testing does not guarantee working multi-vendor behavior in every configuration.
- **Ignoring regional adoption:** A product sold in the EU may be assessed against EN transpositions of IEC standards (EN 61158, EN 61784), with harmonized-standard status depending on the directive concerned. [Unverified: check current harmonization lists]
- **Using outdated organization names:** Fieldbus Foundation, HART Communication Foundation, and Profibus International (PI) have all undergone rebranding or merger.

### Other Relevant Organizations

| Organization | Focus |
| --- | --- |
| **ISA (International Society of Automation)** | ISA-95 (enterprise-control integration), ISA-88 (batch), ISA100.11a (wireless), co-developer of IEC 62443 |
| **OPC Foundation** | OPC UA specification (IEC 62541), information models, PubSub |
| **CAN in Automation (CiA)** | CANopen and CAN-related profiles |
| **EtherCAT Technology Group (ETG)** | EtherCAT specification, conformance |
| **CC-Link Partner Association (CLPA)** | CC-Link, CC-Link IE, and TSN-based variants |
| **IO-Link Community** | IO-Link specification (under PI umbrella) |
| **Modbus Organization** | Modbus specification, Modbus TCP |
| **OPEN Modbus/TCP ecosystem** | Community around Modbus TCP |
| **Ethernet POWERLINK Standardization Group (EPSG)** | Ethernet POWERLINK |
| **Avnu Alliance** | TSN interoperability and certification |
| **Ethernet-APL Project** | Advanced Physical Layer for process industry Ethernet (jointly by IEC, IEEE, and consortium partners) |
| **AIDA** | Auto-ID and identification interoperability (Germany) |
| **NAMUR** | User association for process industry; influences requirements |
| **CENELEC / ETSI** | European standards transposition |
| **ANSI / NIST** | US standards coordination and cybersecurity guidance |

### Regional and National Adoption

- **CENELEC** transposes IEC standards into European Norms (EN), often with "EN IEC" prefixes.
- **ANSI** coordinates US participation and adopts standards (for example, ANSI/ISA-62443 as the US designation for IEC 62443 content).
- **National mirrors** (DIN in Germany, BSI in the UK, JISC in Japan, GB in China) publish local editions.

**Example: One Technology, Many Identifiers**

| Body | Identifier |
| --- | --- |
| Consortium | PROFINET IO specification (PI document) |
| IEC | IEC 61158 Type 10, IEC 61784-2 CPF 3 |
| CENELEC | EN 61158 series |
| Vendor datasheet | "PROFINET IO Conformance Class B" |

### Conclusion

Industrial communication standardization is a **two-tier system**. Formal bodies (IEC, ISO, IEEE) provide neutral, internationally recognized documents and shared vocabulary such as the OSI model and Ethernet itself. Consortia (ODVA, PI, FieldComm Group) supply the protocol specifications, device-description ecosystems, conformance testing, and certification that make real multi-vendor interoperability practical. A competent engineer reads both layers: the formal standard for legal and architectural grounding, the consortium specification for implementation, and the certification record for evidence that a product actually delivers what its datasheet claims.

**Related Topics**

- IEC 61158 and IEC 61784 in detail (Types and Communication Profile Families)
- OSI reference model applied to fieldbus and industrial Ethernet
- IEEE 802.1 TSN toolbox and IEC/IEEE 60802 profile
- Conformance testing methodology and certification lifecycle
- Device description technologies (EDS, GSDML, EDDL, FDI, IODD)
- IEC 62443 security levels and zones/conduits model
- Functional safety communication (PROFIsafe, CIP Safety, FSoE) and the black channel principle
- OPC UA and its relationship to fieldbus standards
- Ethernet-APL and the convergence of process and factory automation
- Regional regulation and harmonized standards (EU directives, US standards, national mirrors)