## IEC 61158 Fieldbus Standard Structure


### Overview

**IEC 61158**, titled *Industrial communication networks – Fieldbus specifications*, is the international standard series that defines the communication services and protocols of digital fieldbus systems. It is maintained by IEC Technical Committee 65 (Industrial-process measurement, control and automation), Subcommittee 65C (Industrial networks). Earlier editions carried the title *Digital data communications for measurement and control – Fieldbus for use in industrial control systems*.

A **fieldbus** is a digital, serial, multi-drop communication system linking field devices (sensors, actuators, drives, remote I/O) to controllers. IEC 61158 does not describe one protocol. It is a framework that publishes several complete, independently developed fieldbus technologies side by side, each called a **Type** (for example Type 1, Type 3, Type 12). Each Type is specified at the physical, data-link, and application layers using a common document structure.

A second series, **IEC 61784**, defines **communication profiles**. A profile selects a subset of Types, options, and parameter values from IEC 61158 (and other standards) so that devices of different vendors can interoperate. Understanding the relationship between the two series is essential for reading fieldbus documentation correctly.

**Key Points**

- IEC 61158 is a *multi-protocol* standard. It standardizes a set of Types, not a single universal fieldbus.
- The series follows a reduced OSI model: physical layer (Part 2), data-link layer (Parts 3 and 4), and application layer (Parts 5 and 6). Network, transport, session, and presentation layers are omitted.
- Within each layer, a **service definition** (what the layer offers) is published separately from the **protocol specification** (how peer entities exchange messages to provide that service).
- Parts 3 to 6 are published once per Type, so document numbers take the form `IEC 61158-<part>-<type>`, for example `IEC 61158-4-3`.
- IEC 61158 alone does not guarantee interoperability. Profiles in IEC 61784, device descriptions, and conformance testing by the technology organizations complete the picture.
- Details such as Type numbering, edition years, and clause layout are edition-dependent. Verify against the current edition before relying on them.

### Background and Purpose

#### Why a Multi-Type Standard Exists

Fieldbus technologies were developed during the 1980s and 1990s by different consortia and vendors, each with a mature installed base. Standardization committees could not converge on one protocol. The IEC resolved this by publishing several existing technologies as Types within a single series, with a common structure and a common reference model. The physical-layer part (Part 2) was first published in 1993, and the multi-Type series was consolidated around the turn of the millennium and has been revised in multiple editions since.

IEC 61158 therefore serves three purposes:

1. **Normative documentation:** each Type is specified formally enough to be implemented independently from the text.
2. **Common vocabulary:** all Types are described using the same layered model and service-primitive conventions.
3. **Foundation for profiles:** IEC 61784 refers to IEC 61158 Types when defining communication profile families.

#### Reference Models Used

IEC 61158 builds on the ISO/OSI Basic Reference Model (ISO/IEC 7498-1) and uses the conventions for service definitions from the OSI service conventions (ISO/TR 8509 / ISO/IEC 10731). It reuses concepts from ISO/IEC 9545 (Application Layer Structure) and, for several Types, adapts service styles from the OSI data-link and application-layer service standards. The details differ per Type.

### The Standards Family Map

| Standard | Title (abbreviated) | Role |
| --- | --- | --- |
| IEC 61158 series | Fieldbus specifications | Defines Types: PhL, DLL, and AL services and protocols |
| IEC 61784-1 | Profile sets for continuous and discrete manufacturing relative to fieldbus use | Defines **communication profile families (CPF)** and profiles (CP) for fieldbus |
| IEC 61784-2 | Additional real-time Ethernet profiles | Profiles for real-time Ethernet, with performance indicators |
| IEC 61784-3 | Functional safety fieldbuses | Safety communication profiles (black-channel approach) |
| IEC 61784-4 | Secure communications for fieldbuses | Security profiles [verify current edition status] |
| IEC 61784-5 | Installation of fieldbuses | Installation profiles referencing IEC 61918 |
| IEC 61918 | Installation of communication networks in industrial premises | Cabling, grounding, and installation practice |
| IEC 61508 / IEC 61511 | Functional safety | Safety lifecycle context for safety profiles |
| IEC 62443 series | Industrial automation and control systems security | Security context for deployed networks |

```mermaid
flowchart TD
    A["IEC 61158 series: Fieldbus specifications"] --> P1["Part 1: Overview and guidance"]
    A --> P2["Part 2: Physical layer spec and service"]
    A --> P3["Parts 3-x: Data-link layer service"]
    A --> P4["Parts 4-x: Data-link layer protocol"]
    A --> P5["Parts 5-x: Application layer service"]
    A --> P6["Parts 6-x: Application layer protocol"]
    B["IEC 61784 series: Communication profiles"] --> B1["61784-1: Fieldbus profile families CPF"]
    B --> B2["61784-2: Real-time Ethernet profiles"]
    B --> B3["61784-3: Functional safety profiles"]
    B --> B4["61784-4: Security profiles"]
    B --> B5["61784-5: Installation profiles"]
    B1 -. "selects Types and options from" .-> A
    B2 -. "selects Types and options from" .-> A
    B3 -. "adds safety layer above" .-> A
    B5 -. "refers to" .-> C["IEC 61918: Installation practice"]
```

### Document Numbering Scheme

#### Anatomy of a Document Number

The general pattern is:

```text
IEC 61158 - <part> - <type> : <edition year>
```

| Element | Meaning | Example |
| --- | --- | --- |
| `61158` | The series number |  |
| `<part>` | Layer and kind of specification (1 to 6) | `4` = data-link layer protocol specification |
| `<type>` | The Type number (present for Parts 3 to 6) | `3` = Type 3 |
| `<edition year>` | Publication year of the edition | `2019` |

Part 1 is series-wide. Part 2 is a single physical-layer document with Type-specific clauses. Parts 3 to 6 each exist once per Type. IEC 61158-4-3 is therefore "the data-link layer protocol specification for Type 3", and IEC 61158-6-12 is "the application layer protocol specification for Type 12".

#### Document Count Estimate

If $T$ is the number of Types with full coverage, the number of documents is approximately:

$$N_{docs} \approx 2 + 4T$$

The constant 2 accounts for Parts 1 and 2, and the factor 4 for Parts 3, 4, 5, and 6 per Type. For $T = 20$, $N_{docs} \approx 82$. [Inference: the exact count differs because not every Type is documented at every layer in every edition, and some Types have been withdrawn or merged.]

#### Identifier Decoder Example

The script below decodes document identifiers into their layer role and Type, and illustrates the numbering convention.

```python
import re

PART_TITLES = {
    1: "Overview and guidance",
    2: "Physical layer specification and service definition",
    3: "Data-link layer service definition",
    4: "Data-link layer protocol specification",
    5: "Application layer service definition",
    6: "Application layer protocol specification",
}

TYPE_NAMES = {
    1: "FOUNDATION Fieldbus H1",
    2: "CIP (ControlNet, EtherNet/IP, DeviceNet)",
    3: "PROFIBUS",
    5: "FOUNDATION Fieldbus HSE",
    8: "INTERBUS",
    10: "PROFINET IO",
    12: "EtherCAT",
    13: "Ethernet POWERLINK",
}

PATTERN = re.compile(
    r"^IEC\s+61158-(?P<part>[1-6])(?:-(?P<type>\d{1,2}))?(?::(?P<year>\d{4}))?$"
)

def describe(doc: str) -> str:
    m = PATTERN.match(doc.strip())
    if not m:
        return "not a recognised IEC 61158 part identifier"
    part = int(m["part"])
    text = f"Part {part}: {PART_TITLES[part]}"
    if part >= 3:
        if m["type"] is None:
            text += " | Type missing (Parts 3-6 are published per Type)"
        else:
            t = int(m["type"])
            text += f" | Type {t}: {TYPE_NAMES.get(t, 'Type not listed in this table')}"
    elif m["type"] is not None:
        text += f" | unexpected Type suffix {m['type']}"
    if m["year"]:
        text += f" | edition year {m['year']}"
    return text

for d in ["IEC 61158-1", "IEC 61158-2", "IEC 61158-4-3",
          "IEC 61158-6-12:2019", "IEC 61158-5-10", "IEC 61158-9"]:
    print(f"{d} | {describe(d)}")
```

**Output**

```text
IEC 61158-1 | Part 1: Overview and guidance
IEC 61158-2 | Part 2: Physical layer specification and service definition
IEC 61158-4-3 | Part 4: Data-link layer protocol specification | Type 3: PROFIBUS
IEC 61158-6-12:2019 | Part 6: Application layer protocol specification | Type 12: EtherCAT | edition year 2019
IEC 61158-5-10 | Part 5: Application layer service definition | Type 10: PROFINET IO
IEC 61158-9 | not a recognised IEC 61158 part identifier
```

### Layered Architecture and Part Allocation

IEC 61158 uses a three-layer subset of the OSI model, which keeps frames short and cycle times small for control traffic.

(svg_diagram) Mapping of IEC 61158 parts to protocol layers:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 420" width="840" height="420" role="img">
<title>IEC 61158 Parts Mapped to Layers (svg_diagram)</title>
<rect width="840" height="420" fill="#ffffff" />
<text x="420" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IEC 61158 Parts Mapped to Layers (svg_diagram)</text>
<rect x="40" y="40" width="520" height="40" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="300" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Part 1: Overview and guidance (series structure, Type concept)</text>
<rect x="40" y="94" width="520" height="84" rx="6" fill="#eef3fb" stroke="#35557f" stroke-width="2" />
<text x="52" y="112" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Application layer (AL)</text>
<rect x="52" y="120" width="250" height="48" rx="4" fill="#ffffff" stroke="#35557f" />
<text x="177" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Part 5-x: AL service definition</text>
<rect x="312" y="120" width="238" height="48" rx="4" fill="#ffffff" stroke="#35557f" />
<text x="431" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Part 6-x: AL protocol spec</text>
<rect x="40" y="190" width="520" height="84" rx="6" fill="#e8f5e9" stroke="#2e6b34" stroke-width="2" />
<text x="52" y="208" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Data-link layer (DLL)</text>
<rect x="52" y="216" width="250" height="48" rx="4" fill="#ffffff" stroke="#2e6b34" />
<text x="177" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Part 3-x: DLL service definition</text>
<rect x="312" y="216" width="238" height="48" rx="4" fill="#ffffff" stroke="#2e6b34" />
<text x="431" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Part 4-x: DLL protocol spec</text>
<rect x="40" y="286" width="520" height="70" rx="6" fill="#fff4d6" stroke="#9a7000" stroke-width="2" />
<text x="52" y="304" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Physical layer (PhL)</text>
<rect x="52" y="312" width="498" height="34" rx="4" fill="#ffffff" stroke="#9a7000" />
<text x="301" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Part 2: PhL specification and service definition (Type clauses)</text>
<rect x="40" y="368" width="520" height="32" rx="6" fill="#eeeeee" stroke="#666666" />
<text x="300" y="389" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Medium: twisted pair, coax, fiber, Ethernet cabling</text>
<rect x="600" y="94" width="220" height="130" rx="6" fill="#fdecea" stroke="#a33a2f" stroke-width="2" />
<text x="710" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">IEC 61784 profiles</text>
<text x="710" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Select Types, options,</text>
<text x="710" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and parameter values from</text>
<text x="710" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">the layer specifications</text>
<text x="710" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(CPF-n / CP n/m)</text>
<line x1="600" y1="160" x2="562" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#a61158)" />
<rect x="600" y="244" width="220" height="112" rx="6" fill="#ffffff" stroke="#666666" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="710" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Per-Type suffix</text>
<text x="710" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Parts 3 to 6 are published</text>
<text x="710" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">once per Type, for example</text>
<text x="710" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4-3, 4-12, 6-3, 6-12</text>
</svg>

#### Service Definition versus Protocol Specification

| Aspect | Service definition (Parts 3, 5) | Protocol specification (Parts 4, 6) |
| --- | --- | --- |
| Question answered | What does the layer offer to the layer above? | How do peer entities behave on the wire to provide it? |
| Style | Abstract service primitives and parameters | Frame formats, encodings, state machines, timers |
| Audience | Users of the layer, system architects | Implementers of stacks and ASICs |
| Example content | Primitive `DL-DATA.request` with its parameters | Layout of the data-link PDU and the procedure for retransmission |

This separation allows a layer's protocol to evolve while its service interface stays stable.

### Part-by-Part Structure

#### Part 1: Overview and Guidance

Part 1 is the entry point. It describes the structure of the series, the concept of a Type, how the layers are organized, and how IEC 61158 relates to IEC 61784 and other standards. It also summarizes the Types and gives guidance for selecting documents. It contains no protocol detail.

#### Part 2: Physical Layer Specification and Service Definition

Part 2 specifies the PhL for the Types, including medium attachment unit (MAU) characteristics, signaling, and the service the physical layer offers to the data-link layer. It is a single document with Type-specific clauses rather than one document per Type.

Representative content:

| Topic | Examples of what is specified |
| --- | --- |
| Signaling and encoding | Manchester biphase-L coding for the 31.25 kbit/s voltage-mode Type 1 layer, NRZ for EIA-485 variants |
| Data rates | 31.25 kbit/s, 1 Mbit/s, 2.5 Mbit/s for Type 1 wire media. Higher rates (up to 12 Mbit/s) for EIA-485 based Types |
| Media | Shielded twisted pair, coaxial cable, optical fiber, Ethernet-compatible cabling |
| Power over the bus | Bus-powered devices on the 31.25 kbit/s voltage mode |
| Topology | Bus, tree, line with spurs, ring, star (Type-dependent) |
| Electrical and optical limits | Transmit and receive amplitudes, rise times, jitter, impedance, termination |
| Hazardous-area options | Intrinsic safety using FISCO or FNICO concepts (documented in related installation material) |

**Worked example: bit and octet time at 31.25 kbit/s.**

$$T_{bit} = \frac{1}{31250\ \text{bit/s}} = 32\ \mu s$$



$$T_{octet} = 8 \times 32\ \mu s = 256\ \mu s$$

A frame with 20 octets of user data plus about 5 octets of framing (preamble, delimiters, frame check sequence) occupies roughly $25 \times 256\ \mu s = 6.4\ \text{ms}$ on the wire. [Inference: the exact framing overhead varies by Type and configured preamble length.] This explains why scheduled communication matters on slow fieldbus segments, since one frame consumes a significant fraction of a typical control-loop period.

A typical high-level view of the Type 1 31.25 kbit/s wire medium (values per common practice, verify against the specification and installation guide in use):

| Parameter | Typical value |
| --- | --- |
| Signaling | Manchester, voltage mode |
| Bus supply voltage range for devices | About 9 V to 32 V |
| Cable (Type A) | Shielded twisted pair, characteristic impedance near 100 Ω at 31.25 kHz |
| Termination | A passive RC network (about 100 Ω in series with 1 µF) at each end of the trunk |
| Maximum trunk length (Type A) | Up to about 1900 m per segment, subject to the configuration |

#### Parts 3-x: Data-Link Layer Service Definition

The DLL provides data transfer between neighboring or addressed data-link service users, independent of the medium. A Part 3 document for a given Type defines:

- The **services**, such as unacknowledged data transfer, acknowledged data transfer, and (for some Types) scheduling and time-distribution services.
- The **service primitives** and parameters, including addresses, priority, quality-of-service attributes, and status.
- The **queuing and timeliness model** (for example, buffered versus queued services).
- The data-link addressing model (node addresses, group addresses, link identifiers).

#### Parts 4-x: Data-Link Layer Protocol Specification

A Part 4 document describes the **medium access control (MAC)** method, the DLL protocol data unit (DLPDU) formats, and the protocol machines.

| Content area | Description |
| --- | --- |
| DLPDU structure and encoding | Fields, bit/octet ordering, address and control fields, frame check sequence |
| MAC procedures | Token passing, scheduled slots, master/slave polling, bus arbitration, time-slot allocation |
| Link maintenance | Station join/leave, token loss recovery, live list |
| Timers and parameters | Response timeouts, slot times, retry counts |
| State machines | Formal protocol machines expressed as state tables or diagrams |
| Management | Link management and DLL management services |

Typical MAC approaches among the Types (illustrative, details depend on the edition):

| Approach | Examples of Types using it | Characteristic |
| --- | --- | --- |
| Scheduled access with a link scheduler | Type 1 (Link Active Scheduler) | Deterministic cyclic traffic plus unscheduled windows |
| Hybrid token passing with master/slave | Type 3 (PROFIBUS) | Masters share a token and poll slaves during token hold time |
| Virtual token passing | Type 4 (P-NET) | Token rotation implied by bus idle detection |
| Bus arbitrator with producer/consumer | Type 7 (WorldFIP) | Central arbitrator distributes cyclic variable identifiers |
| Summation-frame ring | Type 8 (INTERBUS) | Single frame circulates through all devices |
| Producer/consumer with time-slicing | Type 2 (CIP: ControlNet) | Network update time with scheduled and unscheduled windows |
| Ethernet-based on-the-fly processing | Type 12 (EtherCAT) | Frame passes through slaves, which insert and extract data |
| Ethernet-based with cycle manager | Type 13 (POWERLINK) | Managing node polls controlled nodes within an isochronous phase |
| Real-time classes over Ethernet | Type 10 (PROFINET IO) | Prioritized real-time frames and optional time-scheduled isochronous class |

#### Parts 5-x: Application Layer Service Definition

Part 5 defines the **Fieldbus Application Layer (FAL)** services provided to the application process. The services are expressed with abstract primitives and are independent of encoding. Common building blocks (names vary per Type):

- **Application Process (AP):** the user's functional entity (for example, a transmitter's measurement function).
- **Application Entity (AE):** the communication-facing portion of an AP.
- **Application Service Element (ASE):** a set of related services, for example variable access, event management, context management, or device/network management.
- **Application Relationship (AR) and AR Endpoint (ARE):** the logical association between APs that determines which service types are allowed and how data is exchanged.

Typical AR communication styles:

| Style | Pattern | Typical use |
| --- | --- | --- |
| Client/server (confirmed) | Request, response | Parameter read/write, diagnostics |
| Publisher/subscriber (buffered, unconfirmed) | One source, many sinks, latest value | Cyclic process variables |
| Source/sink (queued, unconfirmed) | Events delivered in order | Alarms, event reports |

#### Parts 6-x: Application Layer Protocol Specification

Part 6 defines how Part 5 services are encoded and exchanged: **application PDU (APDU)** syntax, abstract and transfer syntax encoding rules, protocol machines for AR endpoints and service elements, and the mapping to the DLL services of the corresponding Part 3. A typical clause outline (ordering is Type-dependent):

1. Scope, normative references, terms, and abbreviations
2. Abstract syntax (field definitions of each APDU)
3. Transfer syntax (octet-level encoding, bit ordering)
4. Protocol machines (ARPM, service-specific machines) with state tables
5. AR-ASE and AL management machines
6. DLL mapping (which DLL service carries each APDU)

### Service Primitives and Layer Interaction

Services are defined with four primitive types, following OSI service conventions.

| Primitive | Direction | Meaning |
| --- | --- | --- |
| `.request` | User → local layer | The user asks the layer for a service |
| `.indication` | Remote layer → remote user | The peer user is informed that a request arrived |
| `.response` | Remote user → remote layer | The peer user answers (for confirmed services) |
| `.confirmation` | Local layer → user | The requester receives the result |

Unconfirmed services use only request and indication. The sequence below illustrates a confirmed read service crossing the three layers.

```mermaid
sequenceDiagram
    participant CAP as Client AP
    participant CAL as Client FAL
    participant CDL as Client DLL
    participant SDL as Server DLL
    participant SAL as Server FAL
    participant SAP as Server AP
    CAP->>CAL: Read.request
    Note over CAL: Part 5 service, Part 6 APDU encoding
    CAL->>CDL: DL-DATA.request
    Note over CDL: Part 3 service, Part 4 DLPDU framing
    CDL->>SDL: DLPDU over the PhL (Part 2 signaling)
    SDL->>SAL: DL-DATA.indication
    SAL->>SAP: Read.indication
    SAP->>SAL: Read.response
    SAL->>SDL: DL-DATA.request
    SDL->>CDL: DLPDU over the PhL (Part 2 signaling)
    CDL->>CAL: DL-DATA.indication
    CAL->>CAP: Read.confirmation
```

Some Types provide **buffered** data-link services in which only the latest value is retained, while others provide **queued** services in which frames are delivered in sequence. The choice affects determinism, loss behavior, and memory use. Both are described in the Type's Part 3.

### Catalog of Types

The table lists commonly encountered Types and the profile family from IEC 61784 that references each. [Inference: the Type numbering and the Type-to-family mapping reflect long-standing assignments, but editions have added, withdrawn, or merged Types, so confirm against the current Part 1 and the applicable IEC 61784 edition.]

| Type | Technology | Profile family (IEC 61784) | Medium class |
| --- | --- | --- | --- |
| 1 | FOUNDATION Fieldbus H1 | CPF-1 | Twisted pair, fiber |
| 2 | CIP: ControlNet, EtherNet/IP, DeviceNet | CPF-2 | Coax, twisted pair, Ethernet |
| 3 | PROFIBUS (DP, PA) | CPF-3 | EIA-485, MBP (31.25 kbit/s), fiber |
| 4 | P-NET | CPF-4 | EIA-485 |
| 5 | FOUNDATION Fieldbus HSE | CPF-1 | Ethernet |
| 6 | SwiftNet | CPF-7 | Withdrawn from the series in later editions |
| 7 | WorldFIP | CPF-5 | Twisted pair, fiber |
| 8 | INTERBUS | CPF-6 | EIA-485, fiber |
| 10 | PROFINET IO | CPF-3 | Ethernet |
| 11 | TCnet | CPF-11 | Ethernet |
| 12 | EtherCAT | CPF-12 | Ethernet |
| 13 | Ethernet POWERLINK | CPF-13 | Ethernet |
| 14 | EPA | CPF-14 | Ethernet |
| 15 | Modbus-RTPS | CPF-15 | Ethernet |
| 16 | SERCOS I and II | CPF-16 | Fiber |
| 17 | VNET/IP | CPF-10 | Ethernet |
| 18 | CC-Link | CPF-8 | EIA-485 |
| 19 | SERCOS III | CPF-16 | Ethernet |
| 20 | HART | CPF-9 | 4–20 mA loop with FSK overlay |

Note that a Type name in IEC 61158 is a *normative specification of a protocol suite*, whereas the commercial technology name (for example PROFIBUS) typically also includes device profiles, certification programs, and installation guidelines maintained by a user organization.

### Relationship to IEC 61784 Communication Profiles

A **communication profile (CP)** states exactly which options of the underlying Type are used. A **communication profile family (CPF)** groups related profiles. Profiles are written with the notation `CPF n` for a family and `CP n/m` for a member.

| Profile | Meaning | Source Type |
| --- | --- | --- |
| CP 1/1 | FOUNDATION Fieldbus H1 | Type 1 |
| CP 1/2 | FOUNDATION Fieldbus HSE | Type 5 |
| CP 2/1 | ControlNet | Type 2 |
| CP 2/2 | EtherNet/IP | Type 2 |
| CP 2/3 | DeviceNet | Type 2 |
| CP 3/1 | PROFIBUS DP | Type 3 |
| CP 3/2 | PROFIBUS PA | Type 3 |

[Inference: sub-profile numbering beyond these well-known examples varies per edition.]

What a profile adds on top of IEC 61158:

1. **Option selection:** which PhL media, which data-link services and MAC parameters, which application services are mandatory or optional.
2. **Parameter ranges:** limits on timers, device counts, address ranges, and cycle times.
3. **Cross-layer constraints:** consistent combinations of options across layers.
4. **Performance indicators** (for real-time Ethernet profiles in IEC 61784-2), such as delivery time, number of end stations, number of switches between end stations, throughput, non-real-time bandwidth, time-synchronization accuracy, and redundancy recovery time.
5. **References to additional standards** (for example, installation profiles and safety layers).

For functional safety, IEC 61784-3 specifies safety communication layers that sit *above* the standard fieldbus layers and apply the **black channel** principle. In this approach, the underlying channel is not trusted, and safety is ensured by an end-to-end safety layer using measures such as sequence numbers, time expectation, connection authentication, and enhanced CRC. The base IEC 61158 layers therefore need not be certified for safety.

### Navigating the Standard: A Reading Workflow

The question to ask first determines which document to open.

```mermaid
flowchart TD
    A["What do you need to know?"] --> B{"Which technology?"}
    B -- "Unsure of Type" --> C["Read Part 1 and the Type table"]
    B -- "Type known" --> D{"Which layer concern?"}
    D -- "Cabling, signaling, power, topology" --> E["Part 2 Type clauses plus IEC 61784-5 and IEC 61918"]
    D -- "What the data-link offers" --> F["Part 3-x"]
    D -- "Frame format, MAC, timers" --> G["Part 4-x"]
    D -- "What services the application can use" --> H["Part 5-x"]
    D -- "APDU encoding, protocol machines" --> I["Part 6-x"]
    D -- "Which options are mandatory for interoperability" --> J["IEC 61784-1 or 61784-2 profile CP n/m"]
    D -- "Safety or security extensions" --> K["IEC 61784-3 or 61784-4, IEC 62443"]
    D -- "Device descriptions, function blocks, parameters" --> L["Technology organization specifications (outside IEC 61158 core)"]
```

#### Worked Trace: Documents for a Type 3 Process Device

An engineer must implement or verify a PROFIBUS PA pressure transmitter. A sensible document trace is:

| Question | Where to look |
| --- | --- |
| Which Type and profile apply? | IEC 61158 Part 1, then profile CP 3/2 in IEC 61784-1 |
| Cable, bus power, signaling at 31.25 kbit/s | IEC 61158-2 (Type 3 MBP clauses) |
| Cyclic data exchange and token behavior | IEC 61158-4-3 |
| What services does the DLL offer? | IEC 61158-3-3 |
| Acyclic parameter read/write services | IEC 61158-5-3 |
| Encoding of acyclic requests | IEC 61158-6-3 |
| Installation, grounding, and shield practice | IEC 61784-5 and IEC 61918 |
| Device behavior (profile blocks, parameters) | PROFIBUS organization device profile documents [outside IEC 61158 core] |
| Interoperability certification | Technology organization test specifications and test labs |

This division illustrates why it is not enough to quote "IEC 61158" as the sole compliance statement. Specify the Type, the profile, the edition, and the certification program.

### Formal Description Techniques

Type specifications typically use several complementary description methods:

| Method | Used for |
| --- | --- |
| Service tables and primitive parameter tables | Defining Part 3 and Part 5 services |
| Time-sequence diagrams | Showing primitive ordering between entities |
| State tables and state diagrams | Defining protocol machines in Parts 4 and 6 |
| Field and bit layout tables | Specifying PDU formats |
| ASN.1-style or Type-specific abstract syntax notation | Describing APDU structure [verify per Type] |
| Parameter (attribute) tables | Defining object and management attributes |

A protocol machine specification usually lists, for each state, the triggering event or primitive, the condition guard, the actions performed, and the next state. A conforming implementation is judged on its externally observable behavior, so internal structure is free as long as the service and protocol behavior match.

### Conformance, Interoperability, and Certification

IEC 61158 specifies protocol *behavior*. It does not by itself contain a complete, industry-wide certification regime. Practical conformance and interoperability work is typically handled by:

1. **Technology organizations** (for example, FieldComm Group, PI/PROFIBUS and PROFINET International, ODVA, EtherCAT Technology Group, CiA, CLPA), which publish test specifications and run certification programs.
2. **Accredited test labs**, which verify devices and issue certificates or declarations of conformity.
3. **Device description files** (for example GSD, EDS, ESI, EDD, DTM, or FDI packages, depending on the technology) that let engineering tools configure devices without hand-coded drivers.

Certification generally confirms conformance to a particular technology specification and its profile, which correspond to but are not identical to the IEC text. Behavior and scope vary by technology organization and edition.

### Editions, Maintenance, and Regional Adoptions

- The series has been revised through multiple editions since its consolidation. New Types (especially real-time Ethernet) were added, and some early Types were withdrawn or consolidated.
- Individual parts are revised on different schedules. The Part 2 edition may differ from the Part 4-3 edition used by a given product.
- Amendments and corrigenda modify specific documents. When citing the standard, state the full identifier with edition year (for example, `IEC 61158-4-3:2019`).
- National and regional bodies adopt the series, for example as EN 61158 in Europe, usually with identical technical content.
- The standards are copyrighted publications obtained from the IEC or national standards bodies. Open technology-organization documentation can supplement them but is not a substitute for the normative text.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "IEC 61158 is one fieldbus protocol." | It is a multi-Type framework that standardizes many independent protocol suites. |
| "A device that conforms to IEC 61158 interoperates with any other." | Interoperability requires the same Type and compatible profile and options. Devices of different Types do not communicate natively. |
| "IEC 61158 includes the device description and function blocks." | Device profiles, device description languages, and engineering tool interfaces are largely maintained by technology organizations. [Inference: some Type documents define object models or function-block-related services, so the boundary is Type-specific.] |
| "Part 2 means the whole physical layer for every Type is identical." | Part 2 collects Type-specific physical layers, each with distinct signaling, media, and limits. |
| "The standard guarantees real-time performance." | Timing depends on the Type, configuration, topology, device count, and traffic load. The performance indicators in IEC 61784-2 provide a comparison framework, not guarantees. |
| "IEC 61158 provides security." | Most base Types were designed without authentication or encryption. Security is addressed by IEC 61784-4, IEC 62443, and network architecture measures. |

### Best Practices

1. Cite the full chain when specifying a requirement: Type, communication profile (CP), part numbers, and edition years.
2. Begin with Part 1 and the applicable IEC 61784 profile to understand which options are mandatory before reading Parts 3 to 6.
3. Read service definitions (Parts 3 and 5) before protocol specifications (Parts 4 and 6). The services frame what the protocol machines must achieve.
4. For physical-layer design, combine Part 2 with IEC 61784-5 and IEC 61918 installation guidance and the technology organization's installation guide.
5. For safety functions, use certified safety profiles (IEC 61784-3) on top of the fieldbus rather than relying on the base layers alone, and follow IEC 61508 and IEC 61511 for the safety lifecycle.
6. For security, apply IEC 62443 zone-and-conduit concepts to fieldbus networks, since base protocols typically lack built-in protection.
7. Track edition changes. When products are upgraded or replaced, check whether newer editions or amendments change timing parameters or mandatory features.
8. Keep a mapping from each installed device to its Type, profile, device description version, and certification record in the plant asset database.
9. When comparing technologies, use the same criteria for each Type (medium, topology, cycle time, device count, determinism, diagnostics, safety and security options), and treat vendor performance figures as indicative until verified for the actual configuration.

**Conclusion**

IEC 61158 organizes fieldbus technology as a family of Types specified over a reduced three-layer model, with a consistent split between service definitions and protocol specifications and a per-Type numbering scheme (`IEC 61158-<part>-<type>`). Part 1 gives the overview, Part 2 collects the physical layers, Parts 3 and 4 cover the data-link service and protocol, and Parts 5 and 6 cover the application-layer service and protocol. The companion IEC 61784 series turns this broad toolbox into interoperable communication profiles, adds real-time Ethernet, functional safety, security, and installation profiles, and defines the families (CPF) used throughout industry. Reading the standard effectively means identifying the Type and profile first, then following the layer-specific parts, with technology-organization specifications and certification completing the interoperability picture.

**Related Topics**

- IEC 61784-1 communication profile families (CPF-1 to CPF-19) and profile selection
- IEC 61784-2 real-time Ethernet profiles and performance indicators
- IEC 61784-3 functional safety communication profiles and the black channel principle
- IEC 61784-4 and IEC 62443 security for industrial communication networks
- IEC 61158-2 physical layer: Manchester signaling, MAU design, and FISCO/FNICO intrinsic safety
- Type 1 (FOUNDATION Fieldbus H1) data-link scheduling and the Link Active Scheduler
- Type 3 (PROFIBUS) token-passing and master/slave medium access
- Type 2 (CIP) producer/consumer model and its three network adaptations
- Real-time Ethernet Types: EtherCAT, PROFINET IO, POWERLINK, and their medium-access mechanisms
- Device description technologies: GSD, EDS, EDD, FDT/DTM, and FDI
- Installation practice under IEC 61918 and IEC 61784-5
- Conformance testing and certification programs of fieldbus technology organizations