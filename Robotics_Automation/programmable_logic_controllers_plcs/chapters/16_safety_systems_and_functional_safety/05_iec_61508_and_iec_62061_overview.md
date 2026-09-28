## IEC 61508 and IEC 62061 Overview


### Overview

IEC 61508 and IEC 62061 are both functional safety standards addressing the use of electrical, electronic, and programmable electronic (E/E/PE) systems for safety functions, but they differ in scope: IEC 61508 is the generic, foundational standard from which sector-specific standards are derived, while IEC 62061 is the sector-specific application of functional safety principles to machinery, expressed using the same SIL terminology introduced under Safety Integrity Levels and Performance Levels.

### IEC 61508: The Generic Functional Safety Standard

**Scope and Purpose**

**Key Points**

- IEC 61508, titled "Functional Safety of Electrical/Electronic/Programmable Electronic Safety-related Systems," is a generic, industry-agnostic standard establishing the overall framework for specifying, designing, verifying, and maintaining safety-related systems throughout their operational lifetime.
- It serves as the "umbrella" standard from which numerous sector-specific derivative standards are developed, including IEC 61511 (process industry, covered under Safety PLCs and SIL), IEC 62061 (machinery, covered below), and IEC 61513 (nuclear power plants), among others.
- [Confirmed] IEC 61508 is published in multiple parts, with Parts 1–3 containing normative (mandatory) requirements and Parts 4–7 providing definitions, guidelines, and informative examples supporting the normative parts.

**The Overall Safety Lifecycle**

IEC 61508 defines a structured, staged lifecycle that a safety system must pass through from initial concept to eventual decommissioning:

```mermaid
flowchart TD
    A[Concept] --> B[Overall Scope Definition]
    B --> C[Hazard and Risk Analysis]
    C --> D[Overall Safety Requirements]
    D --> E[Safety Requirements Allocation]
    E --> F[Realization: E/E/PE Safety-Related Systems]
    F --> G[Installation and Commissioning]
    G --> H[Operation and Maintenance]
    H --> I[Modification/Retrofit]
    I --> J[Decommissioning]
    H -.periodic proof testing.-> H
```

**Key Points**

- The lifecycle deliberately begins before any specific technology is selected — hazard and risk analysis and safety requirements are established first, with the required SIL for each safety function determined as an output of this analysis (commonly via LOPA, as covered under SIL/PL).
- **Verification** (confirming each lifecycle phase's outputs meet that phase's inputs/objectives) and **validation** (confirming the completed safety system actually meets the overall safety requirements) are both explicitly required at multiple stages, not only at final commissioning.
- [Inference] Defining the full lifecycle explicitly, including operation, maintenance, and eventual decommissioning phases, reflects that a safety system's integrity depends on activities occurring throughout its entire operational life (proof testing, management of change, eventual safe decommissioning), not solely on the quality of its initial design.

**Key Structural Concepts**

**Key Points**

- **Systematic capability** and **hardware fault tolerance** (both introduced under SIL/PL) are addressed extensively across IEC 61508 Parts 2 and 3, covering hardware and software requirements respectively — Part 3 specifically addresses software development lifecycle rigor (requirements traceability, coding standards, verification testing) appropriate to the target SIL.
- IEC 61508 explicitly addresses both **random hardware failures** (quantified via PFD/PFH calculations) and **systematic failures** (design and specification errors), requiring different mitigation approaches for each — architectural redundancy and diagnostics address random hardware failures, while rigorous engineering process and independent review address systematic failures.
- **Functional Safety Assessment (FSA)**: IEC 61508 requires independent assessment of the safety lifecycle activities, with the required independence of the assessor (ranging from an independent person to an independent, accredited third-party organization) scaling with the target SIL and the consequence severity of the safety function.

### IEC 62061: Functional Safety for Machinery

**Scope and Relationship to IEC 61508**

**Key Points**

- IEC 62061, titled "Safety of Machinery — Functional Safety of Safety-related Electrical, Electronic and Programmable Electronic Control Systems," applies the IEC 61508 SIL framework specifically to machinery safety-related electrical control systems, in the same general subject area addressed by ISO 13849-1's Performance Level framework (covered under Safety Integrity Levels and Performance Levels).
- [Inference] IEC 62061 and ISO 13849-1 address overlapping ground within machinery safety and can, in some jurisdictions and applications, be used somewhat interchangeably depending on the type of technology involved and the preferences of the designer or applicable regional guidance — IEC 62061 uses SIL terminology consistent with IEC 61508, whereas ISO 13849-1 uses the PL/Category framework, and the appropriate choice depends on the specific machine, technology, and applicable regional or sector guidance rather than a single universal rule.
- IEC 62061 is generally considered more directly applicable to complex, programmable electronic machinery safety systems (e.g., those incorporating safety PLCs and safety networks, as covered previously), while ISO 13849-1's Category-based approach has historically been associated with simpler electromechanical and hydraulic/pneumatic safety systems, though both standards have evolved to address a broad range of technologies.

**SIL Determination for Machinery Under IEC 62061**

**Key Points**

- IEC 62061 provides its own machinery-specific method for determining required SIL, considering severity of harm, frequency and duration of exposure to the hazard, probability of the hazardous event occurring, and possibility of avoiding or limiting the harm — conceptually parallel to the risk graph approach used in ISO 13849-1 for determining Required Performance Level.
- Once the required SIL is established, subsystem architectures (sensors, logic, actuators) are evaluated using PFH (Probability of Failure per Hour) calculations, consistent with the high-demand/continuous-mode SIL calculation approach introduced under Safety Integrity Levels and Performance Levels.

```mermaid
flowchart LR
    Severity[Severity of Harm] --> Determination[IEC 62061 SIL Determination]
    Frequency[Frequency/Duration of Exposure] --> Determination
    Probability[Probability of Hazardous Event] --> Determination
    Avoidance[Possibility of Avoidance] --> Determination
    Determination --> SIL_CL[Required SIL / SILCL]
```

**Subsystem Architecture and SILCL**

**Key Points**

- IEC 62061 introduces the concept of **SILCL (SIL Claim Limit)** — the maximum SIL that a given subsystem is capable of claiming based on its architecture and component reliability data, independent of what SIL a specific application might require.
- A complete safety-related control function (SRECS — Safety-Related Electrical Control System) is built from subsystems (sensor subsystem, logic subsystem, actuator subsystem), each with its own SILCL; the overall achieved SIL for the complete function is limited by the combination of these subsystem contributions, conceptually parallel to how the overall PFD of a SIF is built from its component contributions under IEC 61508/61511.

### Comparative Summary

| Characteristic | IEC 61508 | IEC 62061 |
| --- | --- | --- |
| Scope | Generic, cross-industry foundational standard | Machinery-specific application |
| Relationship | Parent standard | Sector-specific derivative, using SIL terminology from IEC 61508 |
| Typical application | Basis for sector standards (process, machinery, nuclear, etc.) | Machinery safety-related electrical/electronic/programmable control systems |
| Parallel machinery standard | — | ISO 13849-1 (PL/Category framework, alternative approach for machinery) |
| Key metric | PFD (low demand) / PFH (high demand) | PFH, with SILCL for subsystem architecture claims |

### Relationship Across the Standards Landscape

```mermaid
flowchart TD
    IEC61508[IEC 61508: Generic E/E/PE Functional Safety] --> IEC61511[IEC 61511: Process Industry]
    IEC61508 --> IEC62061[IEC 62061: Machinery]
    IEC61508 --> IEC61513[IEC 61513: Nuclear Power]
    IEC62061 -.parallel approach.-> ISO13849[ISO 13849-1: Machinery PL/Category]
```

**Key Points**

- [Inference] Understanding that IEC 61508 is the generic parent standard, with IEC 61511 and IEC 62061 as its process- and machinery-specific derivatives respectively, helps clarify why terminology (PFD, PFH, SIL, safety lifecycle) is broadly consistent across these standards even though each sector-specific standard adds domain-appropriate requirements and calculation details not present in the generic parent.

### Practical Implications for PLC-Based Safety System Design

**Key Points**

- A safety PLC or safety relay product certified under IEC 61508 (as covered previously) provides the certified hardware building block; IEC 62061 (for machinery) or IEC 61511 (for process) then govern how that certified component is applied, integrated, and verified within a complete safety function for the specific application sector.
- [Inference] An engineer specifying a machinery safety system may choose to apply IEC 62061, ISO 13849-1, or in some cases elements of both, depending on the specific technology involved, the complexity of the safety function, and applicable regional regulatory guidance — this is generally not treated as an arbitrary choice, but rather one informed by the specific standards referenced in the applicable machinery directive, regulation, or customer specification for that project and jurisdiction.
- Documentation demonstrating compliance (safety requirements specifications, verification records, proof test schedules) is required regardless of which specific standard framework is applied, reflecting the shared underlying safety lifecycle philosophy inherited from IEC 61508.

**Next Steps**

- IEC 61508 Parts 1–7 structure and content in detail
- IEC 61511 process industry-specific requirements and Safety Requirements Specification (SRS) development
- Detailed IEC 62061 SILCL calculation and subsystem architecture requirements
- Comparative case study: applying IEC 62061 vs. ISO 13849-1 to the same machinery safety function
- Functional Safety Assessment (FSA) planning and independent assessor competency requirements