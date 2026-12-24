## IEC 61784 Communication Profile Families


### Overview

IEC 61784 is the IEC standard series that organizes the many fieldbus and Real-Time Ethernet (RTE) technologies into **Communication Profile Families (CPFs)**. It sits on top of the **IEC 61158** series, which specifies the fieldbus services and protocols (physical layer, data-link layer and application layer) as numbered **Types**. IEC 61158 describes what each protocol is. IEC 61784 describes which subset of those protocols, parameters and options a real product family must implement so that devices from different vendors can interoperate.

The series came out of the "fieldbus war" of the 1990s. The IEC could not agree on a single fieldbus, so it standardized several of them side by side, each as a family of profiles. The result is an international umbrella that gives each major industrial network technology normative status. IEC 61784 is therefore a **classification and profiling framework**, not a single protocol. Devices from different CPFs do not interoperate natively and need gateways, controllers with multiple interfaces, or protocol converters.

### Standards Framework

The series has several parts, each covering a different concern.

| Part | Scope (summary) |
| --- | --- |
| IEC 61158 | Underlying fieldbus specifications. Services and protocols per layer, organized into Types. |
| IEC 61784-1 | Fieldbus profiles for continuous and discrete manufacturing. These are the classic serial and fieldbus families. |
| IEC 61784-2 | Additional real-time fieldbus profiles based on ISO/IEC/IEEE 8802-3 (Ethernet), the Real-Time Ethernet families. |
| IEC 61784-3 | Functional safety fieldbuses, with general rules and per-CPF safety profile definitions (61784-3-n). |
| IEC 61784-4 | Profiles for secure communications. Security work in this area now largely aligns with the IEC 62443 series [Unverified: current status of this part]. |
| IEC 61784-5 | Installation profiles (61784-5-n), per CPF, that build on IEC 61918. |
| IEC 61918 | Generic installation of communication networks in industrial premises (cabling, grounding, connectors). |

IEC 61158 is where each protocol is defined. IEC 61784-1 and -2 select a coherent subset of it into profiles. IEC 61784-3, -4 and -5 add safety, security and installation concerns on top of those profiles.

The following diagram shows how the standards relate to each other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>IEC 61784 Standards Landscape (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IEC 61784 Standards Landscape (svg_diagram)</text>
<rect x="40" y="50" width="680" height="60" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="380" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">IEC 61158 series: fieldbus services and protocols</text>
<text x="380" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PhL (Part 2) | DLL (Parts 3, 4) | AL (Parts 5, 6) | Types 1 ... n</text>
<line x1="380" y1="110" x2="380" y2="140" stroke="#444444" stroke-width="2" />
<polygon points="374,134 386,134 380,144" fill="#444444" />
<rect x="40" y="144" width="680" height="76" rx="8" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="2" />
<text x="380" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">IEC 61784-1 and IEC 61784-2: Communication Profile Families</text>
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CPF n contains CP n/m. Each CP selects layer options and parameter constraints.</text>
<text x="380" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">-1: serial and fieldbus families | -2: Real-Time Ethernet families (ISO/IEC/IEEE 8802-3)</text>
<line x1="130" y1="220" x2="130" y2="262" stroke="#444444" stroke-width="2" />
<polygon points="124,256 136,256 130,266" fill="#444444" />
<line x1="380" y1="220" x2="380" y2="262" stroke="#444444" stroke-width="2" />
<polygon points="374,256 386,256 380,266" fill="#444444" />
<line x1="630" y1="220" x2="630" y2="262" stroke="#444444" stroke-width="2" />
<polygon points="624,256 636,256 630,266" fill="#444444" />
<rect x="40" y="266" width="180" height="70" rx="8" fill="#fff4e5" stroke="#b86e00" stroke-width="2" />
<text x="130" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IEC 61784-3</text>
<text x="130" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Functional safety (SIL)</text>
<rect x="290" y="266" width="180" height="70" rx="8" fill="#fde8e8" stroke="#a02020" stroke-width="2" />
<text x="380" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IEC 61784-4</text>
<text x="380" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Security (see IEC 62443)</text>
<rect x="540" y="266" width="180" height="70" rx="8" fill="#f1e8fd" stroke="#6a2fa0" stroke-width="2" />
<text x="630" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IEC 61784-5</text>
<text x="630" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Installation (IEC 61918)</text>
<rect x="40" y="360" width="680" height="50" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="2" />
<text x="380" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Physical media and devices</text>
<text x="380" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RS-485 | MBP | Fiber | Ethernet (copper and optical) | 4-20 mA with FSK</text>
</svg>

### Core Terminology

- **Communication Profile Family (CPF):** A group of related protocol profiles that share a technology lineage and are usually maintained by one organization or consortium. Example: CPF 3 covers PROFIBUS and PROFINET.
- **Communication Profile (CP):** One concrete profile within a family, written `CP n/m`. For example, `CP 12/1` is the first profile of CPF 12. Each CP states which services, protocol options and parameter ranges from IEC 61158 are mandatory, optional or excluded.
- **IEC 61158 Type:** A numbered protocol specification in IEC 61158, such as Type 1, Type 2 or Type 3. A CPF references one or more Types, and a CP picks a Type per layer.
- **Conformance class:** A graded set of performance or feature requirements inside a profile. PROFINET, for example, defines conformance classes in the RTE profiles.
- **Black channel:** A functional-safety principle used by IEC 61784-3. The safety layer treats the entire underlying communication system as untrusted, and the safety protocol detects every failure itself.

### Anatomy of a Communication Profile

A CP is a mapping from IEC 61158 options to a concrete implementation. A typical CP defines:

1. **Physical layer selection:** the IEC 61158-2 PhL Type and media, such as RS-485 or Ethernet.
2. **Data-link layer selection:** the DLL service and protocol Types and their options, such as the medium access method and frame format.
3. **Application layer selection:** the AL service and protocol Types, including object models and service subsets.
4. **Profile-specific constraints:** parameter ranges, timing limits, mandatory or optional features and device classes.
5. **Selection tables:** tables stating, per IEC 61158 clause, whether the feature is required, optional, conditional or not applicable.

A CP is intentionally narrower than the full IEC 61158 Type it references. IEC 61158 may contain many options, and the CP fixes the combination that conformant devices must use.

The following Mermaid diagram shows how a profile is derived.

```mermaid
flowchart TD
    A[IEC 61158 Type PhL] --> D[Communication Profile CP n/m]
    B[IEC 61158 Type DLL] --> D
    C[IEC 61158 Type AL] --> D
    E[Selection tables and parameter constraints] --> D
    D --> F[Communication Profile Family CPF n]
    F --> G[IEC 61784-1 or IEC 61784-2]
    G --> H[Optional: IEC 61784-3 safety profile]
    G --> I[Optional: IEC 61784-5 installation profile]
```

### Catalogue of Communication Profile Families

#### Serial and fieldbus families (IEC 61784-1 lineage)

The 2010 edition of IEC 61784-1 covered CPF 1 (FOUNDATION Fieldbus), 2 (CIP), 3 (PROFIBUS and PROFINET), 4 (P-NET), 5 (WorldFIP), 6 (INTERBUS), 8 (CC-Link), 9 (HART) and 16 (SERCOS), and CPF 7 had been dropped for lack of market relevance. [bsigroup](https://knowledge.bsigroup.com/products/industrial-communication-networks-profiles-fieldbus-profiles-2)

| CPF | Technology | IEC 61158 Type(s) | Typical characteristics |
| --- | --- | --- | --- |
| 1 | FOUNDATION Fieldbus (H1, HSE) | 1, 5, 9 | H1 runs at 31.25 kbit/s with intrinsic-safety options. HSE is Ethernet-based. Scheduled and unscheduled traffic. |
| 2 | CIP (DeviceNet, ControlNet, EtherNet/IP) | 2 | Object-oriented producer/consumer model. Common application layer over several data links. |
| 3 | PROFIBUS and PROFINET | 3, 10 | PROFIBUS DP and PA. PROFINET IO adds RT and IRT classes over Ethernet. |
| 4 | P-NET | 4 | Multi-master bus with virtual token passing. |
| 5 | WorldFIP | 7 | Producer/consumer model with a bus arbitrator. |
| 6 | INTERBUS | 8 | Ring topology using a summation-frame method. |
| 7 | (SwiftNet) | 6 | Removed. |
| 8 | CC-Link, CC-Link IE | 18 (and 23 for CC-Link IE [Unverified]) | Cyclic and transient communication. Gigabit Ethernet variants. |
| 9 | HART | 20 | FSK signaling superimposed on 4–20 mA loops. |
| 16 | SERCOS | 16, 19 | Motion and drive control. SERCOS III is Ethernet-based. |

#### Real-Time Ethernet families (IEC 61784-2 lineage)

IEC 61784-2 profiles RTE solutions based on ISO/IEC/IEEE 8802-3 Ethernet. Some CPFs appear in both parts because they have a fieldbus form and an Ethernet form, for example CPF 2, 3, 8 and 16.

| CPF | Technology | IEC 61158 Type | Characteristic mechanism |
| --- | --- | --- | --- |
| 2 | EtherNet/IP (with CIP Sync, CIP Motion) | 2 | CIP encapsulated in TCP/UDP. IEEE 1588 time synchronization for motion. |
| 3 | PROFINET IO (RT, IRT) | 10 | Ethertype-based real-time frames. IRT adds time-slotted scheduling in hardware. |
| 4 | P-NET on IP | 4 | P-NET semantics over IP. |
| 8 | CC-Link IE | 23 [Unverified] | Token-based or scheduled cyclic exchange over gigabit Ethernet. |
| 10 | Vnet/IP | 17 | Process-automation control network with redundant paths. |
| 11 | TCnet | 11 | Toshiba real-time Ethernet with a cyclic transmission area. |
| 12 | EtherCAT | 12 | Processing on the fly. A single frame passes through all nodes. |
| 13 | Ethernet POWERLINK | 13 | Time-slotted polling managed by a Managing Node over standard Ethernet. |
| 14 | EPA (Ethernet for Plant Automation) | 14 | Deterministic scheduling on top of standard Ethernet. |
| 15 | Modbus-RTPS | 15 | Modbus object model over the RTPS wire protocol. |
| 16 | SERCOS III | 19 | Ring or line, cyclic channel plus service channel. |
| 17 | RAPIEnet | 21 [Unverified] | Ring-based redundant real-time Ethernet. |
| 18 | SafetyNET p | 22 [Unverified] | Real-time Ethernet with integrated safety. |
| 19 | MECHATROLINK | 24 [Unverified] | Motion-control network. |

The 2019 edition of IEC 61784-2 updated the selection tables for CPFs 2, 3, 4, 8 and 17, and introduced two additional families, CPF 20 and CPF 21. [Unverified: the specific technologies behind CPF 20 and CPF 21; consult the edition in force.] [scc-ccn](https://scc-ccn.ca/standardsdb/standards/2046072)

Exact CP numbers within a family, for example the numbering of the PROFINET conformance-class profiles under CPF 3, differ between editions. Always check the edition cited by the product's conformance declaration.

### Real-Time Ethernet Performance Indicators

IEC 61784-2 defines **performance indicators** so RTE solutions can be compared against application requirements on common terms. The commonly cited indicators are:

- Delivery time
- Number of RTE end-stations
- Basic network topology
- Number of switches between RTE end-stations
- RTE throughput
- Non-RTE bandwidth
- Time synchronization accuracy
- Non-time-based synchronization accuracy
- Redundancy recovery time

An illustrative decomposition of the end-to-end **delivery time** across $k$ network hops is:

$$T_{DT} = T_{app,tx} + T_{stack,tx} + \sum_{i=1}^{k}\left(T_{ser,i} + T_{prop,i} + T_{fwd,i}\right) + T_{stack,rx} + T_{app,rx}$$

where the serialization delay for a frame of $L$ bytes on a link of rate $R$ (bit/s) is:

$$T_{ser} = \frac{8L}{R}$$

**Example:** A minimum Ethernet frame is 64 bytes. Adding 8 bytes of preamble and 12 bytes of inter-frame gap gives 84 bytes on the wire. At $R = 100\ \text{Mbit/s}$:

$$T_{ser} = \frac{8 \times 84}{10^{8}} = 6.72\ \mu s$$

This decomposition is a teaching model, not the normative measurement procedure. Real values depend on the stack implementation, switch architecture and topology.

### Functional Safety Profiles (IEC 61784-3)

IEC 61784-3 defines **safety communication layers (SCLs)** for fieldbuses, built on the **black channel** principle and aligned with IEC 61508. The safety layer sits above the standard fieldbus and detects the following communication errors:

| Threat | Typical countermeasure |
| --- | --- |
| Corruption | Cyclic redundancy check (CRC) |
| Unintended repetition | Sequence number or time stamp |
| Incorrect sequence | Sequence number |
| Loss | Sequence number, time expectation |
| Unacceptable delay | Time expectation (watchdog) |
| Insertion | Authentication of source and destination |
| Masquerade | Authentication, unique connection identifier |
| Addressing | Unique connection identifiers |

The residual error rate of the safety communication layer is usually expressed as:

$$\Lambda_{SL} = m \cdot R(p) \cdot \nu$$

where $m$ is the number of safety connections, $R(p)$ is the residual error probability per message, and $\nu$ is the number of messages per hour. IEC 61784-3 commonly allocates no more than 1% of the permitted dangerous-failure rate budget of the target SIL to the safety communication layer. For SIL 3 (the PFH limit is $10^{-7}\ \text{h}^{-1}$), this allocation yields:

$$\Lambda_{SL} \le 10^{-9}\ \text{h}^{-1}$$

Representative safety technologies by family (illustrative, not exhaustive):

| CPF | Safety technology |
| --- | --- |
| 1 | FOUNDATION Fieldbus safety instrumented systems |
| 2 | CIP Safety |
| 3 | PROFIsafe |
| 6 | INTERBUS safety |
| 8 | CC-Link Safety |
| 12 | Fail Safe over EtherCAT (FSoE) |
| 13 | openSAFETY |
| 18 | SafetyNET p |

The numbering of 61784-3-n parts tends to follow the CPF number [Inference]. Not every CPF has a published safety part in every edition.

### Security and Installation

- **Security:** IEC 61784-4 addresses secure communications in industrial networks. In practice, security requirements for industrial automation and control systems are managed through the IEC 62443 series (zones, conduits, security levels). Profile designers apply them on top of the CPF.
- **Installation:** IEC 61784-5-n parts define installation profiles for a given CPF, based on IEC 61918. They cover topology, cabling, connectors, grounding and shielding. Part 5-2, for example, is the installation part for CPF 2. [ndls](https://ndls.org.cn/standard/detail/c35add2a565f2a58db89b6922ac97a7b)

### Edition Structure and Part Splitting

In 2023 the IEC began publishing the profiles as separate per-family parts, such as IEC 61784-1-2 for CPF 2, IEC 61784-1-3 for CPF 3 and IEC 61784-1-4 for CPF 4, with matching IEC 61784-2-n parts such as 2-4 for CPF 4 and 2-8 for CPF 8. When citing a profile in a specification or tender document, name the exact part and edition. [ndls](https://ndls.org.cn/standard/detail/c35add2a565f2a58db89b6922ac97a7b)

### Device Integration Considerations

Each CPF normally pairs with its own device description and configuration mechanism. The CPF therefore determines the engineering workflow, as the following table shows.

| CPF | Typical device description format |
| --- | --- |
| 1, 9 | Device Description (DD) / EDDL, FDI |
| 2 | Electronic Data Sheet (EDS) |
| 3 | GSD (PROFIBUS) or GSDML (PROFINET) |
| 12 | EtherCAT Slave Information (ESI) |
| 13 | XML Device Description (XDD) |
| 8 | CSP+ profile |

Behavior and tooling vary by vendor and version. Typical integration steps are:

1. Identify the CPF and CP the device claims conformance to.
2. Obtain the device description file matching that CP.
3. Check that the controller or master supports the same CP and conformance class.
4. Validate the physical layer and installation profile (media, topology, length).
5. If a safety function is involved, verify the matching IEC 61784-3 safety profile on both ends.
6. Plan gateways where devices from different CPFs must exchange data.

### Practical Example: Profile Selection Helper

The Python snippet below models a small, illustrative subset of the CPF catalogue and filters it by requirements. The data is a teaching model and should not be treated as authoritative.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class CPF:
    number: int
    name: str
    types: tuple          # IEC 61158 Types referenced
    ethernet: bool        # has an Ethernet-based profile
    safety: str | None    # representative safety technology

CPF_TABLE = [
    CPF(1,  "FOUNDATION Fieldbus", (1, 5, 9),  False, "FF SIS"),
    CPF(2,  "CIP",                 (2,),       True,  "CIP Safety"),
    CPF(3,  "PROFIBUS/PROFINET",   (3, 10),    True,  "PROFIsafe"),
    CPF(8,  "CC-Link / CC-Link IE",(18, 23),   True,  "CC-Link Safety"),
    CPF(9,  "HART",                (20,),      False, None),
    CPF(12, "EtherCAT",            (12,),      True,  "FSoE"),
    CPF(13, "Ethernet POWERLINK",  (13,),      True,  "openSAFETY"),
    CPF(16, "SERCOS",              (16, 19),   True,  None),
]

def candidates(need_ethernet: bool, need_safety: bool):
    return [
        c for c in CPF_TABLE
        if (c.ethernet or not need_ethernet)
        and (c.safety is not None or not need_safety)
    ]

for c in candidates(need_ethernet=True, need_safety=True):
    types = ",".join(map(str, c.types))
    print(f"CPF {c.number:>2}  {c.name:<22} Types {types:<6} safety={c.safety}")
```

**Output**

```text
CPF  2  CIP                    Types 2      safety=CIP Safety
CPF  3  PROFIBUS/PROFINET      Types 3,10   safety=PROFIsafe
CPF  8  CC-Link / CC-Link IE   Types 18,23  safety=CC-Link Safety
CPF 12  EtherCAT               Types 12     safety=FSoE
CPF 13  Ethernet POWERLINK     Types 13     safety=openSAFETY
```

### Common Pitfalls

- **Assuming CPFs interoperate.** Two devices that both comply with IEC 61784 but belong to different CPFs cannot talk natively.
- **Confusing the IEC 61158 Type with the CPF.** A Type is a protocol specification. A CPF is a profile family that may combine several Types.
- **Ignoring the edition.** Selection tables, CP numbers and conformance-class requirements are revised between editions.
- **Treating the safety profile as optional.** A device may use a safe protocol only with both ends supporting the same IEC 61784-3 safety profile.
- **Skipping installation profiles.** Correct cabling, shielding and grounding (IEC 61918 and IEC 61784-5-n) affect availability regardless of the protocol.
- **Over-reading performance indicators.** Indicators from IEC 61784-2 support comparison, but real determinism depends on topology, load and device implementation.

**Key Points**

- IEC 61784 groups fieldbus and Real-Time Ethernet technologies into CPFs, each containing one or more CPs, built from IEC 61158 Types.
- Part 1 covers serial and fieldbus families. Part 2 covers Real-Time Ethernet families. Part 3 adds functional safety, Part 4 security, and Part 5 installation.
- A CP constrains the IEC 61158 options so that conformant devices interoperate within the same family.
- CPFs do not interoperate with each other without gateways.
- The black channel principle underlies the safety profiles, and residual error rates are budgeted against the SIL target.
- Each CPF pairs with its own device description and engineering tooling.
- Editions and part numbering change over time, so always cite the exact part and edition.

**Related Topics**

- IEC 61158 Types and layer services
- PROFIBUS DP and PA architecture
- PROFINET IO conformance classes (RT, IRT)
- EtherNet/IP and CIP object model
- EtherCAT processing on the fly
- Ethernet POWERLINK scheduling
- SERCOS III motion networks
- Black channel and safety communication layers (IEC 61508, IEC 61784-3)
- IEC 62443 security zones and conduits
- IEC 61918 installation practices
- Device description technologies (GSDML, EDS, ESI, FDI)
- Time-Sensitive Networking (TSN) and its relationship to existing CPFs

**Sources**

- [IEC 61784-1 contents (BSI Knowledge)](https://knowledge.bsigroup.com/products/industrial-communication-networks-profiles-fieldbus-profiles-2)
- [IEC 61784-2:2019 (SCC)](https://scc-ccn.ca/standardsdb/standards/2044281)
- [IEC 61784-1-2:2023 and related per-CPF parts (NDLS)](https://ndls.org.cn/standard/detail/c35add2a565f2a58db89b6922ac97a7b)