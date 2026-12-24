## Cabling Standards: ISO/IEC 11801, ISO/IEC 24702, TIA-568, TIA-1005, IEC 61918


### Prerequisites

We need these ideas first, because every standard below builds on them.

| Concept | Concise refresher |
| --- | --- |
| **Generic (structured) cabling** | A standardized, application-neutral cabling system (cables, connectors, patch panels, topology) designed to carry many services over its lifetime, rather than being built for one protocol. |
| **Balanced twisted-pair (TP) cabling** | Copper cabling where each signal travels on two twisted conductors with a nominal 100 Ω impedance. Four pairs sit in one cable (8 conductors). |
| **Category vs. Class** | A *Category* (Cat 5e, 6, 6A…) rates components such as cable or connectors. A *Class* (D, E, EA…) rates an installed link or channel built from those components. |
| **Permanent link vs. channel** | The permanent link is the fixed installed cabling, from patch panel to outlet. The channel is the full end-to-end path, including patch cords at both ends. |
| **Automation island** | The area immediately around industrial machines, where machine-level devices (sensors, drives, vision) need network connections. |
| **MICE** | Environmental classification: **M**echanical, **I**ngress, **C**limatic/chemical, **E**lectromagnetic. Each is graded 1 (benign, office-like) to 3 (harsh industrial). |

**Concrete starting scenario.** A plant has a front office, a control room, and a stamping line. In the office, a standard Cat 6A cable in a ceiling tray works fine. At the press, the same cable would face vibration, oil mist, heat, and welding-induced electrical noise. Office cabling standards were never written for the press. Industrial standards exist to bridge this gap, and the rest of this item explains who defines what.

**Checkpoint 1.** Explain, in your own words, why a "channel" is longer than a "permanent link." *(Answer: the channel adds the patch/equipment cords at both ends to the fixed permanent link.)*

---

### Standards Landscape

| Standard | Publisher | Primary domain | Role |
| --- | --- | --- | --- |
| **ISO/IEC 11801 series** | ISO/IEC JTC 1/SC 25 | Generic customer-premises cabling (office, industrial, data centre, home, building services) | International baseline. Defines Classes, structure, and channel models. |
| **ISO/IEC 24702** | ISO/IEC JTC 1/SC 25 | Industrial premises generic cabling (2006) | **Legacy.** Replaced by ISO/IEC 11801-3. |
| **TIA-568 series** | TIA (ANSI-accredited, North America-centric) | Commercial building telecom cabling | Component and link specifications (copper, fiber, coax, single pair). |
| **TIA-1005** | TIA TR-42.9 | Industrial premises telecom infrastructure | Industrial adaptation of TIA-568 concepts. |
| **IEC 61918** | IEC TC 65/SC 65C | *Installation* of communication networks in industrial premises | Planning, installing, verifying, documenting, and maintaining industrial network cabling. |

**Key Points**

- ISO/IEC 11801 and TIA-568 are *specification* standards (what components and links must achieve).
- ISO/IEC 11801-3 and TIA-1005 adapt those specifications to factories.
- IEC 61918 is an *installation practice* standard that works with the fieldbus/Ethernet installation profiles.

```mermaid
flowchart LR
    subgraph ISO["ISO/IEC lineage"]
        A["11801 first edition 1995"] --> B["11801 second edition 2002"]
        B --> C["11801-1 to -6 series 2017"]
        D["24702 industrial 2006"] -->|"replaced by"| E["11801-3 industrial 2017"]
        C --- E
        E --> F["Amendment 1 2021"]
    end
    subgraph TIA["TIA lineage"]
        K["TIA/EIA-568 1991"] --> L["568-A 1995"] --> M["568-B 2001"] --> N["568-C 2009"] --> O["568-D series 2015 to 2018"] --> P["568-E series 2020s"]
        Q["TIA-1005 2009"] --> R["1005-A 2012"] --> S["1005-B in development"]
        M -.->|"basis for"| Q
    end
    subgraph IEC["IEC installation"]
        G["61918 third edition 2013"] --> H["61918 fourth edition 2018"] --> I["AMD1 2022"] --> J["AMD2 2024"]
    end
    H -.->|"references"| E
```

### Status and Editions

ISO/IEC 24702:2006 was published in October 2006, withdrawn in November 2017, and revised by ISO/IEC 11801-3:2017. ISO/IEC 11801-3:2017 appeared in November 2017 and is meant to be read together with ISO/IEC 11801-1. It has since been amended by Amendment 1 (2021), and a consolidated edition including that amendment exists. [ISO/IEC 24702:2006 ED1 +3](https://genorma.com/en/standards/iso-iec-24702-2006-ed1)

IEC 61918 is currently in its fourth edition, with amendments from 2022 and 2024, and covers installation of communication media in industrial premises, including within and between automation islands. The 2018 edition swapped its reference from ISO/IEC 24702 to the new ISO/IEC 11801-3. [iec](https://webstore.iec.ch/publication/93274)[iec](https://webstore.iec.ch/en/publication/93274)

TIA released TIA-1005 in 2009 as an industrial infrastructure standard derived from the TIA-568-B series, with industrial allowances and exceptions. The A revision is dated May 2012. [Unverified] Revision B and single-pair industrial content were reported as under development in the sources I found. I cannot verify whether they have been published since; check the TIA store before specifying them. [cablinginstall](https://cablinginstall.com/standards/cabling-standards/article/16479379/tia-unveils-industrial-infrastructure-standard)[accuristech](https://store.accuristech.com/hei/subgroups/66358)

---

### ISO/IEC 11801 Series

#### Structure of the Series (Third Edition, 2017)

| Part | Title | Replaced |
| --- | --- | --- |
| 11801-1 | General requirements (Classes, categories, channel models, MICE) | n/a (new common core) |
| 11801-2 | Office premises | Former single-document ISO/IEC 11801 |
| 11801-3 | Industrial premises | ISO/IEC 24702 |
| 11801-4 | Single-tenant homes | ISO/IEC 15018 |
| 11801-5 | Data centres | ISO/IEC 24764 |
| 11801-6 | Distributed building services | New |

[Unverified] Later amendments to Part 1 and to other parts may exist beyond the 2017 baseline.

#### Balanced Cabling Classes and Categories

| Class (link/channel) | Component Category | Upper frequency | Typical use |
| --- | --- | --- | --- |
| Class D | Cat 5 / 5e | 100 MHz | 100BASE-TX, 1000BASE-T |
| Class E | Cat 6 | 250 MHz | 1000BASE-T, short 10GBASE-T |
| Class EA | Cat 6A | 500 MHz | 10GBASE-T at 100 m |
| Class F | Cat 7 (shielded) | 600 MHz | Legacy high-performance shielded |
| Class FA | Cat 7A (shielded) | 1000 MHz | Broadband/video use cases |
| Class I / II | Cat 8.1 / 8.2 | 2000 MHz | 25G/40GBASE-T, 30 m channel |

ISO/IEC recognizes Categories 7 and 7A and Classes F and FA. TIA-568 does not recognize them.

#### Optical Fiber Classes

| Fiber | Core/cladding | Notes |
| --- | --- | --- |
| OM1 | 62.5/125 µm | Legacy multimode |
| OM2 | 50/125 µm | Legacy multimode |
| OM3 | 50/125 µm | Laser-optimized, 850 nm |
| OM4 | 50/125 µm | Higher modal bandwidth |
| OM5 | 50/125 µm | Wideband multimode (shortwave WDM) |
| OS1 / OS1a / OS2 | Single-mode (9/125 µm) | Longer reach, backbone and campus |

#### Channel Length Model

For a balanced-cable channel built around 90 m of fixed horizontal cabling, the combined length of patch and equipment cords is derated by the cord's higher attenuation:

$$C = \frac{102 - H}{1 + D}$$

where $C$ is the maximum combined cord length (m), $H$ is the fixed horizontal cable length (m), and $D$ is the cord derating factor. The value of $D$ depends on cord construction and the edition of the standard.

**Example**

- $H = 90$ m, $D = 0.2$: $C = \frac{102 - 90}{1.2} = 10$ m (the familiar "90 m + 10 m" rule).
- $H = 70$ m, $D = 0.2$: $C = \frac{102 - 70}{1.2} \approx 26.7$ m. A shorter fixed run allows longer cords.

**Output:** a channel of 70 m of horizontal cable plus roughly 26.7 m of cords still stays within the 100 m channel budget, in the model's terms.

#### Generic Functional Elements

ISO/IEC 11801 models cabling as hierarchical subsystems joined at distributors: campus backbone (between buildings), building backbone, and horizontal/floor cabling ending at a telecommunications outlet (TO). The industrial part keeps this logic and adds industrial-specific elements.

---

### ISO/IEC 24702

ISO/IEC 24702:2006 *Generic cabling – Industrial premises* was the first ISO/IEC standard to apply generic cabling rules to factories. It complemented ISO/IEC 11801 with:

- A functional model for industrial premises (campus and building backbone, intermediate cabling toward machines).
- Environmental classification using MICE, with channel environment tables.
- Informative guidance on electrical noise ranges of common industrial machine devices and recommended separation of cabling from noise sources.
- Balanced and optical fibre reference implementations and channel formulas.

**Practical consequence.** Specifications and contracts that cite "ISO/IEC 24702" refer to a withdrawn document. For new work, cite ISO/IEC 11801-3 together with ISO/IEC 11801-1. Where a legacy reference must be kept for an existing plant, record the edition explicitly.

**Checkpoint 2.** Which standard should a new project cite instead of ISO/IEC 24702, and which companion part must be read with it? *(Answer: ISO/IEC 11801-3, read with ISO/IEC 11801-1.)*

---

### ISO/IEC 11801-3 Industrial Premises

#### Scope and Boundary

ISO/IEC 11801-3 specifies generic cabling for industrial premises or industrial areas within other buildings, covering balanced and optical fibre cabling. It supports the *services delivered to the automation islands*. Cabling providing critical automation, process-control and monitoring *inside* automation islands is not addressed by this document; that territory belongs to IEC 61918 and fieldbus/Ethernet installation profiles.

#### Topologies

The standard defines two structures:

1. **Centralized structure.** Fewer distributors, longer direct cabling runs from a central point to outlets.
2. **Hierarchical structure.** Campus distributor (CD), building distributor (BD), and an optional **intermediate distributor (ID)**, ending at an **automation outlet (AO)**.

The ID level is optional. It becomes useful when copper runs would otherwise exceed what a single 100 m channel allows. [Unverified] Exact subsystem names and distributor abbreviations can differ between the 2006 and 2017 editions, so confirm against the edition you are applying.

#### Key Differences From Office Cabling (11801-2)

| Topic | Office (11801-2) | Industrial (11801-3) |
| --- | --- | --- |
| Environment | MICE 1 assumed | MICE 1–3 per area; components must match |
| Connections in channel | Typically ≤ 4 | More connections permitted, with length-reduction equations |
| Distribution | Floor distributor model | Optional intermediate distributor; centralized option |
| Outlet | Telecommunications outlet | Rugged automation outlet / sealed interfaces |
| Boundary | Work area cords | Hand-over to automation-specific cabling |

[Unverified] Exact reduced-length values for channels with extra connectors vary by cable type and class. Use the tabulated equations in the standard rather than a rule of thumb.

---

### MICE Environmental Classification

| Letter | Covers | Examples |
| --- | --- | --- |
| **M** | Shock, bump, vibration, crush, impact | Press vibration, forklift traffic |
| **I** | Particulates and liquid ingress | Dust, washdown spray, coolant mist |
| **C** | Temperature, humidity, contaminants | Ovens, outdoor, chemical vapors |
| **E** | ESD, radiated and conducted RF, burst, surge, magnetic fields | VFDs, welders, contactors |

Levels: **1** = benign (office-like), **2** = light industrial, **3** = harsh industrial.

Industrial sites are classified *per area*. The automation island is generally MICE 3 (M3I3C3E3), while a control equipment room is typically MICE 1. Intermediate areas such as the factory floor and work cell are typically MICE 2 or 3, but published guides differ on exact per-area assignments, so the site assessment decides, not a table.

**Mitigation principle.** A component rated for a lower level can be used in a harsher area if enclosed or protected (for example, an IP-rated cabinet), but the cabling is then classified by the *protected* conditions.

**Example.** A Cat 6A patch panel rated M1I1C1E1 can serve a control room, but it needs a sealed enclosure, or a sealed outlet, before being used near a MICE 3 machine.

---

### TIA-568 Series

#### Document Family

| Document | Subject | Notes |
| --- | --- | --- |
| 568.0 | Generic telecom cabling for customer premises | Common rules; Edition E published |
| 568.1 | Commercial building cabling infrastructure | Topology, distances, spaces |
| 568.2 | Balanced twisted-pair cabling and components | Cat 3/5e/6/6A/8 |
| 568.3 | Optical fiber cabling and components | OM/OS media, connectors |
| 568.4 | Broadband coaxial cabling | Coax |
| 568.5 | Balanced single twisted-pair (single-pair Ethernet) | Non-industrial premises |
| 568.7 | Single balanced twisted-pair for industrial premises | Under development in sources found |

TIA published ANSI/TIA-568.2-E in November 2024, along with ANSI/TIA-568.5-1. ANSI/TIA-568.5 itself specifies single balanced twisted-pair cabling for non-industrial premises. ANSI/TIA-568.0-E-1 adds single-pair installation guidance covering building systems, IoT, M2M, and OT device connections. A separate project, ANSI/TIA-568.7, targets single-pair cabling for industrial premises. [TIA Publishes New Standards- ANSI/TIA-568.2-E and ANSI/TIA-568.5-1 +3](https://tiaonline.org/?p=36976)

#### Copper Categories (TIA Recognition)

| Category | Bandwidth | Typical Ethernet support |
| --- | --- | --- |
| Cat 3 | 16 MHz | Voice / legacy |
| Cat 5e | 100 MHz | 1000BASE-T |
| Cat 6 | 250 MHz | 1000BASE-T, limited 10GBASE-T |
| Cat 6A | 500 MHz | 10GBASE-T at 100 m |
| Cat 8 | 2000 MHz | 25G/40GBASE-T, 30 m channel, 2 connectors max |

#### Horizontal Cabling Rules

- Topology: star from the telecommunications room.
- Four-pair, 100 Ω balanced cable.
- Permanent link: 90 m maximum; channel: 100 m maximum (including patch cords).

#### Pin Assignments (8P8C, 4-pair)

| Pin | T568A | T568B |
| --- | --- | --- |
| 1 | White/Green | White/Orange |
| 2 | Green | Orange |
| 3 | White/Orange | White/Green |
| 4 | Blue | Blue |
| 5 | White/Blue | White/Blue |
| 6 | Orange | Green |
| 7 | White/Brown | White/Brown |
| 8 | Brown | Brown |

Fast Ethernet (100BASE-TX) uses only pins 1, 2, 3, and 6. Gigabit and above use all four pairs.

---

### TIA-1005

#### Purpose

TIA-1005 supports planning and installing telecom cabling *within and between industrial buildings* such as manufacturing facilities, laboratories, and refineries. It keeps the TIA-568 horizontal and backbone topology, and adds industrial allowances.

#### Industrial Concepts Added

- **Industrial areas** with distinct environments: control equipment/telecom room, factory floor, work area/cell, and automation island.
- **Automation island:** the area in proximity to industrial machines. [scribd](https://www.scribd.com/document/244310016/Standards-Reference-Guide)
- **Automation outlet:** the point where generic telecom cabling ends and automation-specific cabling begins. [scribd](https://www.scribd.com/document/244310016/Standards-Reference-Guide)
- **Two-pair cabling** (annex), limiting Ethernet to 10/100 Mbps, intended for sealed interfaces between machine and outlet.
- **MICE tables** for classifying each area, plus an annex on channels with more than four connectors.
- **Recognized horizontal media:** two- or four-pair 100 Ω balanced copper, plus glass optical fiber (multimode and single-mode). Plastic optical fiber was removed from the standard in an earlier draft stage.

#### Industrial Connectors

| Connector | Standard reference | Use |
| --- | --- | --- |
| M12-4 D-coded | IEC 61076-2-101 | 2-pair, 100BASE-TX at the machine |
| 8-position modular (RJ45 style), sealed variants | IEC 61076-3-106 (variant 1 encapsulation) | 4-pair sealed outlet |
| M12-8 X-coded | Addendum to TIA-1005-A | Specifies electrical and mechanical requirements for Category 6A performance (published January 2015). [globalspec](https://standards.globalspec.com/std/9891087/tia-1005) |

M12 D-coded pin map (2-pair Fast Ethernet): pin 1 TX+, pin 2 RX+, pin 3 TX−, pin 4 RX−.

#### Addenda

- Addendum 1 covers industrial pathways and spaces (2010). [accuristech](https://store.accuristech.com/subgroups/66358)
- Further work, including a B revision and single-pair use cases and topology, was recorded as under development. [Unverified] Their current status should be checked. [scribd](https://www.scribd.com/document/843478445/Standards-Overview)

**Checkpoint 3.** What does the "automation outlet" mark in TIA-1005? *(Answer: the boundary where generic telecom cabling ends and automation-specific cabling begins.)*

---

### IEC 61918

#### Purpose

IEC 61918, *Industrial communication networks – Installation of communication networks in industrial premises*, gives common installation rules for communication media used in industrial networks. It does not define a protocol. It tells installers how to plan, route, terminate, earth, verify, and document cabling.

#### Typical Coverage

[Unverified] The exact clause numbering varies by edition, but the document's content areas are generally:

1. **Installation planning.** Network design inputs, cable and connector selection, environment (MICE) assessment, routing, and roles such as planner and installer.
2. **Installation implementation.** Cable handling, bend radius, connector assembly, labelling, and separation from interference sources.
3. **Earthing and bonding.** Shield termination and equipotential bonding so that shields work for EMC, without creating ground loops.
4. **Verification and acceptance testing.** Test methods that must pass before the network is accepted.
5. **Administration and maintenance.** Documentation, records, and troubleshooting practice.

#### Relationship to Other Standards

```mermaid
flowchart TD
    A["Generic cabling specification: ISO/IEC 11801-3 or TIA-1005"] --> B["Automation outlet boundary"]
    B --> C["IEC 61918 installation rules"]
    C --> D["Fieldbus and Industrial Ethernet installation profiles: IEC 61784-5 series"]
    D --> E["Protocol-specific rules: PROFINET, EtherNet/IP, EtherCAT and others"]
```

- **IEC 61784-5 installation profiles** specialize IEC 61918 for each fieldbus family (communication profile family). They add protocol-specific limits such as maximum segment length, connector types, and topology.
- **ISO/IEC 11801-3 supplies environment classification and generic cabling rules that IEC 61918 references.**

---

### Coverage Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-labelledby="svgtitle">
<title id="svgtitle">Standards coverage across industrial premises cabling (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Standards Coverage Across Industrial Premises Cabling (svg_diagram)</text>
<rect x="40" y="55" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="100" y="82" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Campus</text>
<text x="100" y="100" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">distributor</text>
<rect x="200" y="55" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="260" y="82" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Building</text>
<text x="260" y="100" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">distributor</text>
<rect x="360" y="55" width="120" height="60" rx="6" fill="#f1f5f9" stroke="#475569" stroke-dasharray="6 4" />
<text x="420" y="82" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Intermediate</text>
<text x="420" y="100" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">distributor (optional)</text>
<rect x="520" y="55" width="120" height="60" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="580" y="82" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Automation</text>
<text x="580" y="100" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">outlet</text>
<rect x="690" y="55" width="170" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="775" y="82" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Automation island</text>
<text x="775" y="100" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">(machine devices)</text>
<line x1="160" y1="85" x2="200" y2="85" stroke="#111111" stroke-width="2" />
<line x1="320" y1="85" x2="360" y2="85" stroke="#111111" stroke-width="2" />
<line x1="480" y1="85" x2="520" y2="85" stroke="#111111" stroke-width="2" />
<line x1="640" y1="85" x2="690" y2="85" stroke="#111111" stroke-width="2" />
<rect x="40" y="150" width="600" height="36" rx="4" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="340" y="173" font-family="Arial, sans-serif" font-size="14" text-anchor="middle" fill="#111111">ISO/IEC 11801-3: generic cabling specification (up to the outlet)</text>
<rect x="40" y="200" width="600" height="36" rx="4" fill="#bbf7d0" stroke="#166534" />
<text x="340" y="223" font-family="Arial, sans-serif" font-size="14" text-anchor="middle" fill="#111111">TIA-1005: industrial adaptation of TIA-568 (up to the outlet)</text>
<rect x="40" y="250" width="820" height="36" rx="4" fill="#fed7aa" stroke="#9a3412" />
<text x="450" y="273" font-family="Arial, sans-serif" font-size="14" text-anchor="middle" fill="#111111">IEC 61918: installation practice, including within and between automation islands</text>

<text x="450" y="325" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="`#111111`">Inside the island, protocol-specific rules come from IEC 61784-5 installation profiles.</text>

<text x="450" y="347" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="`#111111`">Dashed box = optional level. Distributor names vary by edition.</text>

</svg>

---

### Standards Compared

| Aspect | ISO/IEC 11801-3 | TIA-1005 | IEC 61918 |
| --- | --- | --- | --- |
| Nature | Cabling specification | Cabling specification | Installation practice |
| Geographic influence | International | North America (ANSI) | International |
| Includes 2-pair copper | No distinct 2-pair emphasis [Unverified] | Yes (annex) | Referenced via media/profile |
| MICE | Yes (via 11801-1) | Yes | Uses environment assessment |
| Inside automation island | Not addressed | Not addressed (outlet is the boundary) | Addressed |
| Testing requirements | Channel/link classes; companion test standards | Refers to TIA-568 testing | Verification and acceptance rules |

**Terminology mapping (approximate).** [Inference] ISO's campus/building distributors correspond loosely to TIA's main cross-connect/intermediate cross-connect, and the TIA horizontal cross-connect corresponds loosely to a floor/intermediate distributor. Verify mappings against the edition in use.

---

### Applying the Standards

#### Decision Flow

```mermaid
flowchart TD
    A["New cabling task"] --> B{"Where is the cable?"}
    B -->|"Office or commercial space"| C["ISO/IEC 11801-2 or TIA-568.0/.1/.2/.3"]
    B -->|"Factory floor up to the automation outlet"| D["ISO/IEC 11801-3 and 11801-1, or TIA-1005 in North America"]
    B -->|"Inside or between automation islands"| E["IEC 61918 plus the fieldbus or Ethernet installation profile"]
    D --> F["Classify each area with MICE"]
    E --> F
    F --> G["Select components rated for each area"]
    G --> H["Install, earth, label, test, document"]
```

#### Worked Scenario: Press Line Upgrade

1. **Classify areas.** Control room: MICE 1. Press cell: MICE 3 (vibration, coolant mist, VFD noise).
2. **Choose backbone and horizontal.** Cat 6A or fiber from the building distributor to the cell's cabinet. In the hierarchical structure, use an intermediate distributor if the route would exceed what one copper channel allows.
3. **Define the outlet.** The automation outlet sits at the cabinet boundary. Use a sealed, IP-rated connector suited to MICE 3.
4. **Choose machine-side media.** For Fast Ethernet devices, M12 D-coded 2-pair cables. For Gigabit or 10G devices, M12 X-coded 8-pin or a sealed 4-pair connector.
5. **Install.** Follow IEC 61918 rules for routing, separation from power cables, shield termination, and bonding; the PROFINET or EtherNet/IP installation profile adds protocol limits.
6. **Verify and document.** Test every link, store results, and label endpoints.

**Output:** a documented, tested network whose responsibilities split cleanly: 11801-3 or TIA-1005 up to the outlet, IEC 61918 and the profile beyond it.

#### Test Parameters

Field certification of balanced cabling typically checks wire map, length, insertion loss, NEXT, PS NEXT, ACR-F / PS ACR-F, return loss, and propagation delay/skew. Optical fibre channels are tested for attenuation and polarity. Supporting standards include ISO/IEC 14763-3 for optical fibre testing and the TIA field-tester requirements (TIA-1152 series) [Unverified for current edition numbers]. The test limits for a given link depend on the chosen Class or Category and the permanent link or channel model.

---

### Common Pitfalls

- Citing ISO/IEC 24702 in new specifications instead of ISO/IEC 11801-3.
- Using office-rated (MICE 1) patch panels, outlets, or cords in a MICE 2/3 area without enclosure or protection.
- Treating Cat 7/7A (ISO) as TIA-recognized categories; TIA specifies Cat 5e/6/6A/8.
- Applying 2-pair cabling where Gigabit service is required; two pairs only support Fast Ethernet speeds.
- Adding connectors in a channel without checking the length-reduction equations.
- Treating generic cabling standards as covering cabling inside the automation island, where IEC 61918 and the fieldbus profile apply instead.
- Grounding cable shields at multiple points without following the earthing and bonding rules.

---

### Checkpoint Questions

1. A client asks for "TIA-568-compliant" cabling in a vibrating press cell. Why is that insufficient by itself? *(Answer: TIA-568 targets commercial buildings; industrial MICE-driven requirements come from TIA-1005 or ISO/IEC 11801-3, and installation inside the island from IEC 61918.)*
2. Compute $C$ for $H = 80$ m and $D = 0.5$. *(Answer: $C = \frac{102 - 80}{1.5} \approx 14.7$ m.)*
3. Which connector supports 2-pair 100BASE-TX at a machine? *(Answer: M12-4 D-coded.)*

---

**Key Points**

- ISO/IEC 11801-3 (2017) replaced ISO/IEC 24702 and is read together with ISO/IEC 11801-1.
- TIA-568 covers commercial premises; TIA-1005 adapts it for industrial premises, introducing automation islands, automation outlets, 2-pair cabling, and MICE.
- IEC 61918 is an installation standard that works alongside IEC 61784-5 installation profiles.
- MICE classification should drive component selection area by area.
- Check edition and status before citing; several industrial single-pair and revision documents were in development in the sources I found.

**Conclusion**

These five standards form layers. ISO/IEC 11801 and TIA-568 provide the generic performance models, ISO/IEC 11801-3 and TIA-1005 harden those models for factories up to the automation outlet, and IEC 61918 governs how networks are actually installed in and around automation islands. ISO/IEC 24702 survives only as a legacy reference. A sound industrial specification names the right document for each layer, classifies each area with MICE, and records edition numbers.

**Related Topics**

- Single-Pair Ethernet cabling (IEEE 10BASE-T1L/T1S, IEC 63171 connector series, TIA-568.5, TIA-568.7)
- IEC 61784-5 installation profiles for PROFINET, EtherNet/IP, EtherCAT
- Industrial connector standards (IEC 61076 series: M12 D/X-coded, push-pull RJ45)
- Shielding, grounding, and EMC practice (IEC 61000-5-2)
- Cable segregation and routing in industrial cabinets
- ISO/IEC 14763 series: planning, installation, administration, and testing
- Fiber optic cabling in industrial networks (OM/OS selection, connector types)
- Field certification and acceptance testing procedures