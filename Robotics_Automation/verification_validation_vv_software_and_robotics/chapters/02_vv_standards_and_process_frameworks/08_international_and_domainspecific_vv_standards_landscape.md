## International and Domain-Specific V&V Standards Landscape


### Purpose and Organizing Framework

This item surveys the broader landscape of V&V standards beyond those already covered in depth (IEEE 1012, DO-178C, NASA/defense guidance), organizing them by governing body and industry domain. The goal is a map of *which standard applies where*, and how these standards relate to one another — either through direct derivation, harmonization efforts, or independent parallel development addressing structurally similar problems in different industries.

### Standards Bodies Overview

**Key Points**

- **ISO (International Organization for Standardization)**: Produces broadly applicable international standards, often domain-specific (ISO 26262 automotive, ISO 13849 machinery safety).
- **IEC (International Electrotechnical Commission)**: Focuses on electrical, electronic, and programmable electronic systems; IEC 61508 is the foundational generic functional safety standard from which many domain-specific standards derive.
- **IEEE (Institute of Electrical and Electronics Engineers)**: Produces broadly referenced software/systems engineering process standards (IEEE 1012, IEEE 829 for test documentation, IEEE 730 for software quality assurance).
- **SAE International**: Aerospace and automotive-focused; produces ARP (Aerospace Recommended Practice) documents such as ARP4754A/ARP4761 that feed DO-178C's system-level safety assessment inputs.
- **RTCA (Radio Technical Commission for Aeronautics)**: Publishes DO-series documents (DO-178C, DO-254, DO-330) for airborne systems, developed jointly with EUROCAE in Europe (published there as ED-series equivalents).

### The IEC 61508 Family: A Derivation Tree

IEC 61508 (Functional Safety of Electrical/Electronic/Programmable Electronic Safety-related Systems) functions as a generic "parent" standard from which numerous domain-specific "child" standards derive their core safety lifecycle and SIL concepts, each tailoring the generic framework to domain-specific hazards and practices:

```mermaid
flowchart TD
    A["IEC 61508 — Generic Functional Safety"]
    A --> B["ISO 26262 — Automotive (ASIL)"]
    A --> C["IEC 62061 / ISO 13849 — Machinery"]
    A --> D["IEC 61511 — Process Industry"]
    A --> E["IEC 62443 — Industrial Automation Security"]
    A --> F["EN 50128 / EN 50129 — Railway"]
    A --> G["IEC 62304 — Medical Device Software (partial lineage)"]
```

This derivation structure means the *underlying safety lifecycle concept* (hazard identification → risk assessment → safety requirement allocation → design → verification → validation → operation) is shared across domains, while the specific integrity-level scale, risk-assessment inputs, and required techniques differ per domain. Understanding IEC 61508 provides substantial transferable insight into any of its derivative standards.

### Domain-by-Domain Standards Map

| Domain | Primary Standard(s) | Integrity Scale | V&V-Specific Emphasis |
| --- | --- | --- | --- |
| Airborne software | DO-178C (+ DO-330 for tools, DO-331 for model-based, DO-332 for OO) | DAL A–E | Structural coverage (MC/DC at DAL A), traceability, independence |
| Airborne electronic hardware | DO-254 | DAL A–E (hardware-specific) | Requirements-based verification of hardware, FPGA/ASIC-specific concerns |
| Automotive | ISO 26262 | ASIL A–D, QM | Hazard analysis (HARA), safety case, confirmation measures |
| Machinery/robotics | ISO 13849-1, IEC 62061 | PLa–PLe / SIL 1–3 | Category architectures, diagnostic coverage, MTTFd |
| Medical devices | IEC 62304, ISO 14971 (risk management) | Class A–C | Risk-based software safety classification, post-market surveillance feedback |
| Railway | EN 50128 (software), EN 50129 (systems) | SIL 0–4 | Independent safety assessment (ISA), generic vs. application-specific software |
| Nuclear | IEC 60880, IEEE 603 | Category A/B/C (varies by scheme) | Extremely conservative diagrammatic/deterministic design, diverse redundancy |
| Process industry | IEC 61511 | SIL 1–3 | Safety Instrumented Systems (SIS), proof testing intervals |
| Industrial cybersecurity | IEC 62443 | Security Level (SL) 1–4 | Security-specific V&V: penetration testing, vulnerability assessment |
| Spacecraft/aerospace (general) | ECSS-Q-ST-80 (Europe), NASA-STD-8739.8 (US) | Category-based | Domain-adapted IEEE 1012-style life-cycle V&V |

### Railway: EN 50128/50129 as an Independence-Heavy Model

Railway signaling standards are notable for an explicit, standard-mandated role: the **Independent Safety Assessor (ISA)**, whose independence requirements are defined more granularly than in most other domains — EN 50128 specifies independence requirements that scale with SIL, up to requiring organizational independence (separate company) at the highest SIL for the assessor role, which is among the most stringent independence mandates of any domain-specific standard, comparable to classical IV&V under IEEE 1012 but codified as a named, standard-mandated role rather than a program-level choice.

### Medical Devices: IEC 62304 and the Risk-Management Linkage

IEC 62304 is distinctive in that its software safety classification (Class A, B, C) is not determined by a standalone criticality analysis but is explicitly derived from the **risk management process under ISO 14971**: a software item's class is set by the *severity of harm* that could result from a software failure contributing to a hazardous situation, assessed through the device's overall risk management file. This creates a tight standard-to-standard coupling — V&V rigor allocation in medical device software cannot be performed without first executing ISO 14971 risk analysis, unlike domains where safety classification and V&V standards are more procedurally separable.

**Class A**: No injury or damage to health possible.

**Class B**: Non-serious injury possible.

**Class C**: Death or serious injury possible.

Notably, IEC 62304 Class C still permits a narrower set of required activities than DO-178C DAL A — the medical device standard does not mandate MC/DC-equivalent structural coverage even at its highest class, reflecting [Inference] a generally accepted (though not universally uncontroversial) industry view that medical device software risk profiles, architectures, and typical failure modes differ enough from airborne systems that identical coverage criteria are not considered proportionate; this is a domain design choice rather than a technical necessity, and has been a subject of ongoing debate in medical device safety literature.

### Harmonization and Cross-Domain Reference Patterns

Standards bodies increasingly cross-reference rather than duplicate:

- DO-178C explicitly relies on ARP4754A/ARP4761 (SAE) for system-level safety assessment inputs rather than defining hazard analysis itself.
- ISO 26262 explicitly acknowledges IEC 61508 as its generic parent and largely reuses its safety lifecycle structure while replacing the SIL determination method with the automotive-specific ASIL formula.
- IEC 62443 (industrial cybersecurity) is increasingly referenced *alongside* IEC 61508/61511 in process industry contexts, reflecting growing recognition that security V&V (penetration testing, vulnerability scanning) and safety V&V (functional testing against hazard scenarios) must be co-verified, since a security compromise can directly cause a safety hazard in cyber-physical systems — this safety/security co-verification trend is an active and evolving area of standards development. [Inference] The specific mechanisms for formally integrating IEC 62443 security levels with IEC 61508/61511 safety integrity levels are still maturing across the standards ecosystem and vary by industry consortium guidance; treat specific integration schemes as evolving rather than fully settled.

### Robotics: A Standards Landscape Without a Single Anchor

Robotics V&V draws from multiple domain standards depending on the robot's context of use, without one unifying "robotics V&V standard" analogous to DO-178C for aviation:

- **ISO 10218-1/-2**: Industrial robot safety requirements (robot manufacturer and integrator obligations respectively).
- **ISO/TS 15066**: Collaborative robot (cobot) specific technical specification, addressing human-robot shared workspace hazards (power/force limiting, speed/separation monitoring).
- **ISO 13849-1 / IEC 62061**: Performance Level / SIL determination for the safety-related control system, as covered under Integrity Levels and Rigor Allocation.
- **ISO 22737**: Low-speed autonomous driving systems (a robotics-adjacent standard for automated ground vehicles in defined operational domains).
- **UL 4600**: Standard for safety of autonomous products, notable for taking an explicit *safety case* approach (structured argument plus evidence) rather than a prescriptive checklist, reflecting the difficulty of writing prescriptive V&V requirements for systems whose behavior is driven by machine learning components rather than fully deterministic logic.

This fragmentation means robotics V&V practitioners typically must assemble applicable rigor from several standards simultaneously (safety-related control system architecture from ISO 13849, collaborative hazard mitigation from ISO/TS 15066, autonomy-specific safety case argumentation from UL 4600) rather than following a single document.

### Example: Standards Selection Reasoning

**Scenario**: A collaborative robot arm intended for shared human workspace in a manufacturing cell, with a vision-based object classifier used for adaptive grip planning.

**Output** (representative standards-applicability reasoning):

- Base machine safety obligations: ISO 10218-1 (robot) and ISO 10218-2 (integrator/cell) apply as the foundational industrial robot safety standards.
- Collaborative operation specifics (shared workspace, force/speed limiting): ISO/TS 15066 applies in addition to ISO 10218.
- Safety-related control system architecture (e.g., emergency stop circuit, speed monitoring): Performance Level determined per ISO 13849-1's risk graph, driving required Category architecture.
- The vision-based classifier, if used only for grip *optimization* (non-safety function) rather than *hazard detection*, would likely fall outside the safety-related control system boundary and would not itself require PLd/e verification — though this boundary determination is itself a formal risk-assessment step, not an assumption to make informally.
- [Inference] If the classifier's output were instead used to trigger a safety stop (e.g., detecting human presence), it would become part of the safety-related control system and require the corresponding Performance Level verification rigor, including addressing the classifier's known reliability limitations (false negative rate) as a specific verification target — an area where standards guidance for ML-based perception in safety functions is still actively developing.

### Related Topics

- IEC 61508 Functional Safety Lifecycle in Depth
- ISO 26262 ASIL Determination and Safety Case Development
- ISO/TS 15066 Collaborative Robot Force and Speed Limits
- UL 4600 Safety Case Approach for Autonomous Systems
- IEC 62304 and ISO 14971 Medical Device Risk Management Linkage
- Integrity Levels and Rigor Allocation
- V&V for Machine Learning and Autonomous Perception Systems