## Consequence-driven Cyber-informed Engineering

### Overview

Consequence-driven Cyber-informed Engineering (CCE) is a methodology developed at Idaho National Laboratory (INL), under U.S. Department of Energy sponsorship, focused on protecting the nation's most critical infrastructure functions against sophisticated, well-resourced cyber adversaries. CCE begins with the assumption that if a critical infrastructure system is targeted by a skilled and determined adversary, the targeted network can and will be penetrated. Rather than asking "how do we prevent intrusion," CCE inverts the typical cybersecurity question to ask "given that intrusion may be inevitable, what must never be allowed to happen physically — and how do we engineer that outcome out of the realm of possibility entirely, independent of whether the network is compromised." [inl](https://www.inl.gov/cce/)

### Core Philosophy: Engineering Out Risk, Not Just Detecting It

**Key Points**

- This "think like the adversary" approach provides critical infrastructure owners and operators a four-phase process for safeguarding their critical operations. [inl](https://www.inl.gov/cce/)
- CCE is a methodology focused on securing the nation's critical infrastructure systems, starting with the assumption that a targeted network can and will be penetrated by a skilled and determined adversary. [idaho](https://commerce.idaho.gov/content/uploads/2021/08/Consequence-driven-Cyber-Informed-Engineering.pdf)
- The distinguishing feature of CCE relative to conventional cybersecurity risk management is its **engineering-first resolution**: rather than relying solely on detection and response to a cyber intrusion, CCE seeks to apply physical and engineering safeguards — independent protection layers, hardwired interlocks, procedural controls — that make the worst-case consequence physically impossible or implausible regardless of whether the control system itself is compromised
- The methodology leverages an organization's operational expertise, system understanding, and process knowledge to "engineer out" cybersecurity risks — reflecting the premise that engineers who deeply understand a physical process are uniquely positioned to identify where a purely cyber-focused analysis would miss critical physical safeguard opportunities [idaho](https://commerce.idaho.gov/content/uploads/2021/08/Consequence-driven-Cyber-Informed-Engineering.pdf)

### The Four-Phase CCE Methodology

```mermaid
flowchart TD
    P1["Phase 1 (svg_diagram)<br/>Consequence Prioritization"]
    P2["Phase 2<br/>System-of-Systems Analysis"]
    P3["Phase 3<br/>Consequence-Based Targeting"]
    P4["Phase 4<br/>Mitigations and Protections"]

    P1 --> P2 --> P3 --> P4
```

#### Phase 1 — Consequence Prioritization

Sets a clear focus on the risk management framework to select operations that must not fail and associated attack scenarios that could bring them down. This phase engages executives and operational subject-matter experts in structured exercises to identify the organization's most critical functions — those whose failure or manipulation would produce unacceptable consequences (loss of life, catastrophic environmental damage, mission failure, or severe national/economic security impact) — and to determine what a cyberattack against those specific functions could plausibly achieve. This step leads executives and operational experts through exercises to identify the most critical functions essential to fulfilling the organization's mission and determine the potential consequences of a cyberattack against these functions. [inl](https://factsheets.inl.gov/FactSheets/Consequence-driven%20Cyber-informed%20Engineering.pdf)[idaho](https://commerce.idaho.gov/content/uploads/2021/08/Consequence-driven-Cyber-Informed-Engineering.pdf)

#### Phase 2 — System-of-Systems Analysis

Gathers information and identifies the systematic interdependencies between critical processes supporting the high-consequence functions identified in Phase 1. This phase maps out the full technical and operational ecosystem — control systems, communication paths, third-party dependencies, and physical/procedural safeguards — surrounding the critical function, building the detailed system understanding required to identify plausible attack paths in the next phase. [inl](https://factsheets.inl.gov/FactSheets/Consequence-driven%20Cyber-informed%20Engineering.pdf)

#### Phase 3 — Consequence-Based Targeting

Using the system-of-systems map, this phase identifies the specific, plausible cyber attack paths — the particular devices, communication pathways, and access points — that a sophisticated adversary could exploit to manipulate the system toward the high-consequence outcome identified in Phase 1. This step illuminates specific, plausible cyber attack paths to manipulate key devices and components that facilitate the identified high-impact risk. This is conceptually similar to attack-tree analysis in general threat modeling, but scoped tightly and specifically to the consequence-defined worst case rather than a broad, general threat enumeration. [osti](https://www.osti.gov/biblio/1341416)

#### Phase 4 — Mitigations and Protections

Develops concrete mitigations, protections, and tripwires to address the identified high-consequence risk. This is where the "engineering" half of CCE is realized in practice — moving beyond conventional cybersecurity controls (patching, access control, monitoring) to physical and procedural safeguards: hardwired safety interlocks independent of the control network, manual overrides, physical isolation of the most critical function from any network path, or engineering redesigns that remove a digital dependency entirely from a safety-critical function where feasible. [osti](https://www.osti.gov/biblio/1341416)

```mermaid
flowchart TD
    F1["Identify: What must (svg_diagram)<br/>never fail (Phase 1)"]
    F2["Map: How is it<br/>connected & dependent (Phase 2)"]
    F3["Attack: How could an<br/>adversary reach it (Phase 3)"]
    F4["Protect: Engineer the risk<br/>out, independent of cyber controls (Phase 4)"]

    F1 --> F2 --> F3 --> F4
    F4 -.hardwired/physical<br/>safeguards.-> RESULT["Consequence rendered<br/>implausible even if<br/>network is compromised"]
```

### Distinguishing CCE from Conventional Threat/Risk Modeling

| Dimension | Conventional Threat-Driven Risk Assessment | CCE |
| --- | --- | --- |
| Starting point | Likely threats and their probability | Worst-case consequence, regardless of current threat likelihood |
| Primary output | Prioritized list of risks, ranked by likelihood × consequence | A small set of "must never happen" scenarios with engineered-out risk |
| Mitigation emphasis | Cybersecurity controls (detection, access control, patching) | Physical/engineering safeguards independent of cyber controls, alongside conventional controls |
| Underlying assumption | Intrusion is preventable with sufficient controls | Intrusion by a sufficiently resourced adversary is assumed inevitable |
| Best suited for | Broad risk prioritization across many assets | The narrow set of truly catastrophic, mission-critical consequences |

[Inference] CCE is generally understood as a complement to, rather than a wholesale replacement for, conventional threat-driven risk assessment — it is deliberately resource-intensive and narrowly scoped to an organization's small number of truly unacceptable consequences, while broader day-to-day risk management across the rest of the environment continues to rely on methodologies like those in IEC 62443-3-2.

### Application Sectors and Track Record

CCE's four-phase process provides users with knowledge and skills to protect against and prepare for serious cyberthreats to control systems that assure economic growth, public health, and national defense, and the methodology proved to be transformationally effective during pilot studies with a large electric utility and a national security platform. The CCE methodology addresses cyber challenges in four phases — consequence prioritization, system-of-systems analysis, consequence-based targeting, and mitigations and protections — and has been described as a patented process proven to improve critical infrastructure security while helping organizations comply with related legislation. [rdworldonline](https://www.rdworldonline.com/?p=63519)[intelligencecommunitynews](https://intelligencecommunitynews.com/sentar-partners-with-idaho-national-laboratory/)

The ultimate goal of the CCE effort is to help organizations take the steps necessary to thwart cyber attacks from even top-tier, highly resourced adversaries that would result in a catastrophic physical effect, with participants encouraged to work collaboratively with each other and key U.S. Government contributors to establish a coalition maximizing the positive effect of lessons learned. [osti](https://www.osti.gov/biblio/1341416)

### Practical Example

**Example**

A simplified illustrative application of CCE to an electric utility's generation control function:

| Phase | Application |
| --- | --- |
| 1. Consequence Prioritization | Executives and engineers identify "loss of ability to safely shut down a generating unit" as an unacceptable consequence, given cascading grid stability implications |
| 2. System-of-Systems Analysis | Mapping reveals the shutdown sequence relies on a specific digital control path through the DCS, with a secondary manual trip mechanism as backup |
| 3. Consequence-Based Targeting | Analysis identifies that an adversary compromising the DCS engineering workstation could plausibly disable both the automated and networked-manual shutdown paths simultaneously |
| 4. Mitigations and Protections | Engineering response: hardwire the manual trip mechanism entirely independent of any network-connected system, ensuring shutdown capability survives even total DCS compromise |

### Relationship to Other Frameworks and Standards

- **IEC 62443-3-2 Risk Assessment:** CCE's consequence-first framing directly parallels, and can inform, the consequence dimension of the zone/conduit risk assessment process, particularly for identifying which zones warrant the highest SL-Target given genuinely catastrophic potential consequence
- **Business Impact Analysis:** CCE's Phase 1 consequence prioritization shares conceptual DNA with BIA's impact assessment, though CCE is deliberately narrower — focused specifically on the handful of truly unacceptable, mission-critical outcomes rather than the full spectrum of business impact BIA typically covers
- **Defense-in-depth and Safety Instrumented Systems:** CCE's Phase 4 emphasis on engineered, network-independent safeguards is conceptually aligned with, and often reinforces the value of, independent SIS architectures already common in high-hazard process industries
- [Inference] Given INL's DOE sponsorship and focus on national/homeland security-level critical infrastructure, CCE engagements have historically concentrated on the electric sector, defense-related critical infrastructure, and other high-consequence national-security-relevant systems, though the underlying methodology is broadly transferable to any sector with genuinely catastrophic-consequence physical processes.

### Conclusion

Consequence-driven Cyber-informed Engineering represents a distinct methodological stance within industrial cybersecurity risk management: rather than starting from threat likelihood and working toward consequence, CCE starts from the assumption of inevitable compromise and works backward to identify what must be physically and procedurally engineered to be impossible regardless of cyber outcome. Its four-phase structure — consequence prioritization, system-of-systems analysis, consequence-based targeting, and mitigations and protections — provides organizations with a disciplined, narrowly-scoped process for addressing the small set of truly catastrophic risks that conventional, broadly-applied threat-driven risk assessment may under-prioritize if likelihood is assessed as currently low, making it a valuable complement to (rather than replacement for) standard OT risk assessment practice.

**Related Topics**

- Threat Modeling Methodologies for Industrial Systems (STRIDE, Attack Trees, Kill Chain)
- Independent Safety Instrumented System (SIS) Design as an Engineered Safeguard
- IEC 62443-3-2 Risk Assessment and Consequence-Weighted SL-Target Derivation
- Defense-in-Depth Architecture for High-Consequence Industrial Processes
- Business Impact Analysis for OT Processes
- Idaho National Laboratory Critical Infrastructure Security Research Programs
- Case Studies: CCE Pilot Applications in the Electric Utility Sector