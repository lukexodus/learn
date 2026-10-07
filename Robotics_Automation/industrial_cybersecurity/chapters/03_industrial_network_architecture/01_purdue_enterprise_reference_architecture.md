## Purdue Enterprise Reference Architecture


### Overview

The Purdue Enterprise Reference Architecture (PERA), commonly referred to simply as the Purdue Model, is a hierarchical reference framework describing the layered structure of industrial enterprise systems, from the physical process at the plant floor up to enterprise-level business systems. Originally developed in the early 1990s by Theodore J. Williams at Purdue University as a general enterprise architecture model, it was subsequently adopted and refined by the ICS security community as the foundational framework for network segmentation, and it directly underpins later formalizations such as the ISA-95 manufacturing operations standard and the zone-and-conduit segmentation approach in IEC 62443.

### The Purdue Model Hierarchy

**Key Points**

- **Level 0 – Physical Process**: The actual industrial process itself — the sensors, actuators, and physical equipment that directly interact with the material or energy being processed.
- **Level 1 – Basic Control**: The controllers (PLCs, RTUs, DCS controllers) that directly read Level 0 sensors and command Level 0 actuators, implementing the fundamental control loops of the process.
- **Level 2 – Area Supervisory Control**: HMIs, local alarm systems, and supervisory control workstations providing operator visibility and control over a specific process area or production line.
- **Level 3 – Site Operations**: Systems supporting site-wide manufacturing operations — Manufacturing Execution Systems (MES), data historians, and production scheduling — coordinating across multiple Level 2 areas within a single facility.
- **Level 3.5 – Industrial Demilitarized Zone (IDMZ)**: A buffer network segment, added in later refinements of the model, containing brokered services (patch management proxies, replicated historian data, jump servers) that mediate any data exchange between the OT levels (0-3) and IT levels (4-5) without permitting direct connections between them.
- **Level 4 – Site Business Planning and Logistics**: Site-level business systems — enterprise resource planning (ERP) components, scheduling, and logistics management — that require production data but are not part of real-time control.
- **Level 5 – Enterprise Network**: The broader corporate IT network, including email, general business applications, and internet connectivity.

```mermaid
graph TD
    L5[Level 5 - Enterprise Network] --> L4[Level 4 - Site Business Planning and Logistics]
    L4 --> DMZ[Level 3.5 - Industrial DMZ]
    DMZ --> L3[Level 3 - Site Operations MES and Historian]
    L3 --> L2[Level 2 - Area Supervisory Control and HMI]
    L2 --> L1[Level 1 - Basic Control PLC and RTU]
    L1 --> L0[Level 0 - Physical Process]
    style DMZ fill:#f0f0f0,stroke:#333,stroke-dasharray: 5 5
```

### The Core Security Principle: No Direct OT-to-IT Connections

**Key Points**

- The foundational security rule derived from the Purdue Model is that Levels 0-3 (the OT domain) should never communicate directly with Levels 4-5 (the IT domain); all necessary data exchange should be brokered through the Level 3.5 Industrial DMZ.
- The IDMZ typically hosts mirrored or proxied services — a replicated historian server, a patch management relay, a jump server for remote access — so that IT systems query or interact with the DMZ-hosted copy rather than reaching directly into Level 3 or below.
- This brokering pattern ensures that even if the DMZ service itself is compromised, the attacker gains a foothold in an intentionally isolated buffer zone rather than direct network-layer access to production control systems.
- Enforcement mechanisms typically include firewalls with strict, explicitly defined rule sets (rather than broad allow rules), and in higher-security implementations, unidirectional gateways (data diodes) that physically enforce one-way data flow where two-way communication is not operationally required.

### Relationship to ISA-95 and IEC 62443

**Key Points**

- **ISA-95** (the international standard for enterprise-control system integration) formalizes much of the Level 3/Level 4 boundary concepts from the Purdue Model specifically in the context of manufacturing operations management, defining standard data models and interfaces for exchanging production information between business and control systems.
- **IEC 62443's zone-and-conduit model** extends and generalizes the Purdue Model's layered thinking: rather than relying solely on the fixed Level 0-5 hierarchy, IEC 62443 defines **security zones** as groups of assets sharing common security requirements (which may align with, but are not strictly limited to, Purdue levels) and **conduits** as the communication pathways connecting zones, each requiring security controls proportional to the risk of the data crossing it.
- In practice, many organizations use the Purdue Model as the conceptual, communicable framework for describing their network architecture (particularly useful for cross-disciplinary communication between IT, OT, and management stakeholders) while using IEC 62443's zone-and-conduit methodology for the more granular, risk-based security control design within and across those levels.

### Practical Application and Limitations

**Key Points**

- **Strength as a communication tool**: The Purdue Model's clear, layered visualization makes it highly effective for explaining network architecture and segmentation rationale to both technical and non-technical stakeholders, which is a significant factor in its continued widespread use despite being decades old.
- **Increasing architectural strain from modern trends**: Cloud integration, Industrial Internet of Things (IIoT) devices, and remote monitoring platforms often require data flows that do not map cleanly onto the strict hierarchical structure — for example, an IIoT sensor at Level 0/1 that reports directly to a cloud analytics platform effectively bypasses the intermediate levels entirely, a pattern the original model did not anticipate. [Inference: how well a given modern architecture continues to "fit" the Purdue Model varies significantly by organization and implementation choice, and this is an active area of ongoing industry discussion rather than a settled question.]
- **Emerging alternative framings**: In response to this strain, some practitioners and vendors have proposed more flexible variations or fully alternative models (e.g., approaches drawing on zero-trust architecture principles rather than strict hierarchical trust-by-level) better suited to environments with pervasive cloud connectivity, though the Purdue Model remains the dominant reference framework in current industry practice and regulatory guidance. [Unverified: the degree of industry-wide adoption of alternative models compared to continued Purdue Model reliance is difficult to quantify precisely and likely varies substantially by sector and organizational maturity.]
- **Not a substitute for a full security program**: The Purdue Model provides a network segmentation reference architecture, not a complete security methodology; it does not by itself address endpoint hardening, identity and access management, incident response, or the many other components of a comprehensive industrial cybersecurity program.

### Conclusion

The Purdue Enterprise Reference Architecture remains the most widely referenced framework for structuring industrial network segmentation, providing both a practical blueprint for enforcing the critical separation between OT and IT domains and a common vocabulary that facilitates communication across the differing priorities and technical backgrounds of IT, OT, and security stakeholders. While modern trends toward cloud integration and IIoT are placing genuine strain on the model's strict hierarchical assumptions, its core security principle — that OT and IT should never communicate directly, with all necessary data exchange brokered through a dedicated, controlled buffer zone — remains foundational to industrial network security design, and continues to inform even the more granular, risk-based approaches such as IEC 62443's zone-and-conduit methodology that have developed alongside it.

**Related Topics**

- Industrial DMZ (Level 3.5) design patterns and service brokering
- IEC 62443 zone-and-conduit methodology in depth
- ISA-95 manufacturing operations integration standard
- Unidirectional gateways and data diode implementation
- IIoT and cloud integration architectural challenges to traditional segmentation
- Zero-trust architecture principles applied to OT environments