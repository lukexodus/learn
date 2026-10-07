## ISO 26262 for Automotive Systems


### Conceptual Foundation

ISO 26262 ("Road vehicles — Functional safety") is the automotive-sector adaptation of the generic functional safety framework established by IEC 61508, tailoring its lifecycle model, integrity-level concept, and process requirements specifically to electrical and electronic (E/E) systems within road vehicles. Where IEC 61508 provides a sector-agnostic foundation, ISO 26262 introduces automotive-specific concepts — most notably the Automotive Safety Integrity Level (ASIL) determination method based on Severity, Exposure, and Controllability, and a distinctive vehicle-level hazard analysis technique — while retaining the parent standard's core philosophy that process rigor and verification depth must scale with the assessed risk of the function under development.

The standard addresses possible hazards caused by the malfunctioning behavior of E/E safety-related systems, including the interaction of these systems, and covers functional safety aspects of the entire development lifecycle: management, development, production, operation, service, and decommissioning.

**Key Points**

- ISO 26262 applies specifically to E/E systems in series-production road vehicles (with mass below 3,500 kg in its original primary scope, later extended in subsequent editions to additional vehicle categories including trucks, buses, and motorcycles).
- Its central integrity-level concept, ASIL, is determined via a distinct three-factor method (Severity, Exposure, Controllability) rather than IEC 61508's more general risk-graph/LOPA approaches.
- The standard is organized as a multi-part document set, spanning management, concept phase, system-level, hardware-level, and software-level requirements, along with supporting guidance parts.
- ISO 26262 explicitly distinguishes **Functional Safety** (addressed by the standard) from **Safety of the Intended Functionality (SOTIF)**, covered by the companion standard ISO 21448 — a distinction of direct relevance to the autonomous-systems material addressed later in this curriculum.

### Structure of the Standard (Parts Overview)

| Part | Subject |
| --- | --- |
| Part 1 | Vocabulary |
| Part 2 | Management of functional safety |
| Part 3 | Concept phase |
| Part 4 | Product development at the system level |
| Part 5 | Product development at the hardware level |
| Part 6 | Product development at the software level |
| Part 7 | Production, operation, service, and decommissioning |
| Part 8 | Supporting processes (e.g., configuration management, tool qualification) |
| Part 9 | ASIL-oriented and safety-oriented analyses (including ASIL decomposition) |
| Part 10 | Guideline on ISO 26262 |
| Part 11 | Guideline on application to semiconductors |
| Part 12 | Adaptation for motorcycles |

Part 6 (software-level product development) is of particular relevance to this V&V curriculum, since it prescribes software architectural design methods, unit-level verification techniques, and integration testing requirements whose recommendation strength scales with ASIL, directly analogous to IEC 61508-3's software technique tables.

### The V-Model Development Lifecycle

ISO 26262's Parts 4–6 organize product development around the classical **V-Model**, mapping design activities on the descending left side of the V to corresponding verification activities on the ascending right side:

```mermaid
flowchart TD
    subgraph Left Side - Design Decomposition
    A[Item Definition] --> B[System-Level
Safety Requirements]
    B --> C[System/Hardware/Software
Architectural Design]
    C --> D[Software Unit Design]
    end
    D --> E[Unit Implementation]
    subgraph Right Side - Verification Ascension
    F[Unit Testing] --> G[Software Integration Testing]
    G --> H[System Integration Testing]
    H --> I[Vehicle-Level Validation]
    end
    E --> F
    I -.->|traces back to| A
```

Each level of decomposition on the left has a corresponding, explicitly required verification activity on the right at the matching level of abstraction — unit design pairs with unit testing, architectural design pairs with integration testing, and item-level safety requirements pair with vehicle-level safety validation — directly embodying the general V&V-across-the-lifecycle principle with automotive-specific terminology and required work products at each stage.

### Item Definition and Hazard Analysis and Risk Assessment (HARA)

The **Concept Phase** (Part 3) begins with **Item Definition** — precisely bounding the system or function under consideration (its boundaries, interfaces, and operational environment) — followed by **Hazard Analysis and Risk Assessment (HARA)**, ISO 26262's vehicle-level hazard identification technique. HARA identifies hazardous events arising from the item's potential malfunctions and assesses each for its ASIL, following the S/E/C method.

```mermaid
flowchart TD
    ID[Item Definition] --> HA["Hazard Analysis:
identify malfunctions and
resulting hazardous events"]
    HA --> S["Severity (S0-S3)"]
    HA --> E["Exposure (E0-E4)"]
    HA --n-> C["Controllability (C0-C3)"]
    S --> ASIL[ASIL Determination
via Lookup Table]
    E --> ASIL
    C --> ASIL
    ASIL --> FSR[Functional Safety
Requirements]
```

### ASIL Determination Factors

| Factor | Scale | Meaning |
| --- | --- | --- |
| **Severity (S)** | S0 (no injuries) to S3 (life-threatening/fatal injuries) | Expected injury severity if the hazardous event occurs |
| **Exposure (E)** | E0 (incredible) to E4 (high probability) | Probability of the vehicle being in the operating situation where the hazard could occur |
| **Controllability (C)** | C0 (controllable in general) to C3 (difficult to control or uncontrollable) | Ability of the driver, other traffic participants, or the vehicle itself to avoid the harm once the malfunction occurs |

These three factors combine via a standardized lookup table to yield one of: **QM** (no safety requirement — manageable through standard Quality Management alone), or **ASIL A** (least stringent safety-relevant) through **ASIL D** (most stringent). This structurally parallels, but is methodologically distinct from, the generic risk-graph and LOPA approaches used for IEC 61508 SIL determination — ISO 26262's method is specifically tuned to the driver-in-the-loop context of a road vehicle, where controllability by a human driver is a first-class factor in a way not present in, for instance, an unattended process-industry safety instrumented function.

### ASIL Decomposition

Directly paralleling the general SIL Decomposition concept introduced under Safety Requirements Allocation and Safety Integrity Levels, ISO 26262 Part 9 formalizes **ASIL Decomposition**: a safety requirement carrying a high ASIL can be decomposed into two or more redundant requirements at a lower ASIL each, provided sufficient independence between the redundant elements is established and documented.

$$\text{ASIL D} \rightarrow \text{ASIL C(D)} + \text{ASIL A(D)} \quad \text{(example decomposition)}$$

The parenthetical notation — e.g., ASIL C(D) — indicates the decomposed requirement's assigned ASIL (C) alongside the original ASIL it was decomposed from (D), preserving traceability to the pre-decomposition integrity target. As with the generic SIL decomposition concept, this decomposition is only valid if the independence assumption between the redundant elements is rigorously established — directly requiring the Common Cause Failure Analysis screening and the "Assumed Independence" anti-pattern awareness covered earlier in this chapter, since an ASIL decomposition asserted without genuine independence verification is a direct instance of that anti-pattern in an automotive-specific guise.

### Safety Element out of Context (SEooC)

A distinctive ISO 26262 concept with no direct IEC 61508 equivalent is the **Safety Element out of Context (SEooC)** — a component (hardware or software) developed independently of a specific vehicle item, with assumed requirements and assumed operating context, intended for later integration into one or more actual vehicle items. This addresses the practical reality that automotive suppliers frequently develop components (a microcontroller, a software library, a sensor module) before knowing the exact vehicle program or ASIL context in which they will ultimately be used.

An SEooC's safety case is necessarily conditional: it documents the **assumed** requirements and constraints under which the element's safety claims hold, and the integrating party (the vehicle manufacturer or a higher-tier supplier) bears responsibility for verifying that the actual integration context satisfies those assumptions — directly analogous to the general safety case Context/Assumption nodes discussed under Structure and Purpose of a Safety Case, but formalized as a specific, named ISO 26262 work product and responsibility-transfer mechanism.

### Software-Level Requirements (Part 6)

ISO 26262-6 prescribes software architectural design principles, unit design and implementation guidelines, and verification technique tables whose recommendation strength scales with ASIL — structurally parallel to IEC 61508-3's approach. Representative software-level requirements include:

- **Software architectural design** must support hierarchical decomposition, appropriate use of redundancy/diversity where warranted by ASIL, and explicit freedom-from-interference analysis when software elements of different ASILs coexist on shared hardware.
- **Freedom from Interference** — a concept addressing whether a lower-ASIL (or QM) software element, co-located with a higher-ASIL element on the same processor/memory, could interfere with the higher-ASIL element's correct operation (e.g., through shared memory corruption, timing interference, or resource exhaustion); this must be argued and, where not eliminated by design, mitigated through partitioning mechanisms.
- **Unit-level verification methods** (walk-through, semi-formal verification, control flow/data flow analysis, static analysis) with increasing rigor requirements at higher ASIL, directly connecting to the Static Verification Techniques material from earlier in this curriculum.
- **Software integration testing techniques** including requirements-based test derivation, boundary value analysis, and interface testing, with structural coverage metrics (statement, branch, and — at ASIL D — MC/DC coverage) required as verification completeness criteria.

### Confirmation Measures and Independence Requirements

ISO 26262 Part 2 mandates specific **confirmation measures** — confirmation reviews, functional safety audits, and functional safety assessments — performed with varying degrees of independence depending on the ASIL involved. At higher ASILs, the standard requires greater organizational independence for the person(s) conducting these confirmation measures from those directly responsible for the item's development, directly paralleling the general Independent Assessment of Safety Cases discipline but with ISO 26262's own specific terminology and ASIL-scaled independence requirements formalized in a normative table.

### Relationship to SOTIF (ISO 21448)

ISO 26262 explicitly scopes itself to hazards arising from **malfunctioning behavior** of E/E systems — that is, systems not behaving as specified. It does not, by itself, address hazards arising from a system performing exactly as specified/designed, where that specification or design is nonetheless insufficient for safe operation in some real-world scenario (e.g., a correctly functioning perception algorithm that was simply never designed to handle a particular environmental edge case). This latter category is the domain of **Safety of the Intended Functionality (SOTIF)**, covered by the companion standard ISO 21448, which becomes especially significant for systems incorporating complex sensing, planning, and machine-learning-based functions — a distinction that becomes centrally important later in this curriculum under Safety of the Intended Functionality and Autonomy Safety Cases.

### Conclusion

ISO 26262 adapts IEC 61508's generic functional safety framework specifically for automotive E/E systems, introducing the Severity/Exposure/Controllability-based ASIL determination method, the vehicle-specific Hazard Analysis and Risk Assessment technique, and automotive-specific mechanisms such as ASIL Decomposition and the Safety Element out of Context concept for pre-integration component development. Its Part 6 software requirements extend the general static-verification and testing techniques covered earlier in this curriculum with ASIL-scaled rigor requirements and automotive-specific concerns such as freedom from interference. Because the standard's scope is explicitly bounded to malfunctioning-behavior hazards, understanding its relationship to the complementary SOTIF standard (ISO 21448) is essential for correctly scoping functional safety work on any automotive system with significant sensing, planning, or learning-enabled components.

**Related Topics**

- IEC 61508 Functional Safety Framework as ISO 26262's parent standard and lineage
- Safety of the Intended Functionality and Autonomy Safety Cases (ISO 21448/SOTIF)
- Common Cause Failure Analysis as the verification basis for valid ASIL decomposition
- Freedom from Interference analysis for mixed-ASIL software architectures
- Independent Assessment of Safety Cases applied to ISO 26262 confirmation measures
- V&V of Machine Learning Components in the context of automotive perception systems