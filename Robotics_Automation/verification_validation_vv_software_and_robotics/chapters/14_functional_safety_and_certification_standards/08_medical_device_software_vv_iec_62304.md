## Medical Device Software V&V (IEC 62304)


### Conceptual Foundation

IEC 62304 ("Medical device software — Software life cycle processes") is the internationally recognized standard governing the development and maintenance of software for medical devices, occupying the same structural role in the medical device sector that ARP4754/DO-178C occupy in aerospace and ISO 26262 occupies in automotive: it is the sector-specific instantiation of the generic functional-safety philosophy established by IEC 61508, adapted to the particular regulatory and risk context of medical devices. Unlike the SIL/ASIL/DAL frameworks compared under Development Assurance Levels and Software Levels, IEC 62304 organizes its risk-based rigor scaling around a distinct three-tier **Software Safety Classification** (Class A, B, C) rather than a SIL-style numeric scale, and its scope explicitly covers the full software life cycle from development planning through maintenance, rather than being narrowly focused on verification alone.

IEC 62304 is widely recognized by regulatory authorities, including the US FDA and under the EU Medical Device Regulation (MDR), as a means of demonstrating that a medical device manufacturer's software development processes meet the applicable regulatory requirements for software as a medical device or software embedded within a medical device.

**Key Points**

- IEC 62304's central risk-based mechanism is the **Software Safety Classification** (Class A, B, or C), determined by the potential for the software to contribute to a hazardous situation and the severity of the resulting harm — conceptually parallel to, but structurally distinct from, the SIL/ASIL/DAL family surveyed under Development Assurance Levels and Software Levels.
- The standard explicitly integrates with **ISO 14971** (medical device risk management), since Software Safety Classification determination depends directly on risk management outputs identifying hazardous situations software could contribute to.
- IEC 62304 addresses **Software of Unknown Provenance (SOUP)** — pre-existing software (including commercial, open-source, or legacy components) integrated into a medical device without the full IEC 62304 development record — a concept structurally analogous to, but with its own distinct treatment from, the aerospace Safety Element out of Context (SEooC) concept discussed under ISO 26262 for Automotive Systems.
- The standard's scope spans the full life cycle: development planning, requirements analysis, architectural and detailed design, unit implementation and verification, integration and testing, system testing, release, plus ongoing **problem resolution** and **maintenance** processes covering the software's continued life in the field.

### Software Safety Classification

IEC 62304 classifies software items according to the severity of harm that could result if the software contains a defect, based directly on the device's risk management file (per ISO 14971):

| Class | Definition |
| --- | --- |
| **Class A** | No injury or damage to health is possible |
| **Class B** | Non-serious injury is possible |
| **Class C** | Death or serious injury is possible |

Unlike the SIL/ASIL/DAL frameworks, which are typically determined by an explicit severity × likelihood/exposure combination, IEC 62304's classification is determined **purely by the severity of possible harm**, independent of the probability of that harm occurring — reflecting the standard's deliberate design principle that, because software failures are systematic rather than random (the same theme discussed under IEC 61508 Functional Safety Framework and Development Assurance Levels and Software Levels), a probability-of-occurrence factor cannot be meaningfully relied upon to reduce required software rigor, since a systematic software fault, once triggered by the right conditions, will deterministically recur.

```mermaid
flowchart TD
    RM["ISO 14971 Risk Management:
Hazardous Situations Identified"] --> Sev["Severity of Possible Harm
(regardless of probability)"]
    Sev -->|"No injury/damage
to health possible"| A["Class A"]
    Sev -->|"Non-serious
injury possible"| B["Class B"]
    Sev -->|"Death or serious
injury possible"| C["Class C"]
    A --> Proc["Life Cycle Process
Rigor Scaled to Class"]
    B --> Proc
    C --> Proc
```

**[Inference]** This severity-only classification approach is a deliberate methodological divergence from the S/E/C-style approaches used elsewhere in this chapter (e.g., ISO 26262's inclusion of Exposure and Controllability); the rationale generally given is that, because a systematic software defect does not "wear out" or occur probabilistically the way a random hardware failure does, treating a rare triggering condition as grounds for reduced software rigor would be inconsistent with software's fundamentally deterministic failure character — the defect either exists and will manifest under the triggering condition, or it does not, and reduced testing does not make the underlying logic error less severe when it does occur.

### Software Development Life Cycle Process

IEC 62304 structures software development as a sequence of processes, each with objectives that must be satisfied and whose specific required activities scale with the assigned Software Safety Classification:

```mermaid
flowchart TD
    Plan["Software Development
Planning"] --> Req["Software Requirements
Analysis"]
    Req --> Arch["Software Architectural
Design"]
    Arch --> Det["Software Detailed
Design"]
    Det --> Unit["Software Unit
Implementation and Verification"]
    Unit --> Integ["Software Integration
and Integration Testing"]
    Integ --> Sys["Software System Testing"]
    Sys --> Rel["Software Release"]
    Rel --> Prob["Problem Resolution Process
(ongoing)"]
    Rel --> Maint["Software Maintenance Process
(ongoing)"]
    Prob -.->|feeds back to| Req
    Maint -.->|feeds back to| Req
```

For **Class A** software, several of the more detailed design, unit verification, and integration testing activities may be reduced or, in some interpretations, not separately required in the same depth as for Class B/C, reflecting the "no injury possible" classification; for **Class C** software, the standard's full set of process objectives applies with the greatest rigor, including detailed software architectural design documentation, comprehensive unit-level verification, and rigorous traceability from requirements through design, implementation, and test.

### Software Unit Verification and Structural Considerations

While IEC 62304 is somewhat less prescriptive than DO-178C regarding specific structural coverage metrics (it does not mandate an MC/DC-equivalent criterion by name in the same explicit normative-table fashion), it does require that software unit verification confirm the correct implementation of each software unit's requirements and detailed design, including verification of:

- Correct event sequences, data flow, control flow
- Boundary conditions and out-of-range parameters
- Error handling and defensive programming provisions
- Compliance with coding standards adopted by the manufacturer

This connects directly to the Static Verification Techniques and Software Testing Fundamentals and Test Design Techniques material covered earlier in this V&V curriculum, applied within the medical-device-specific classification and life-cycle-process framework IEC 62304 establishes, rather than introducing a wholly distinct verification technique vocabulary of its own.

### Software of Unknown Provenance (SOUP)

**Software of Unknown Provenance (SOUP)** — a term IEC 62304 uses specifically for software items (including commercial off-the-shelf software, open-source components, legacy code, or operating system/middleware components) that were not developed under the IEC 62304 process and for which adequate development records establishing that process compliance may not be available — requires a distinct treatment:

- The manufacturer must identify and document the SOUP item, its version, and the functionality it provides within the medical device software system.
- A risk analysis must specifically address hazards that could arise from SOUP item defects, malfunction, or unexpected behavior, feeding into the overall device risk management file per ISO 14971.
- The manufacturer must document requirements for the SOUP item necessary for its safe integration, and verify that the actual SOUP item, as configured and integrated, satisfies those requirements — an activity structurally comparable to, though procedurally distinct from, the Safety Element out of Context (SEooC) integration-verification responsibility discussed under ISO 26262 for Automotive Systems, since in both cases a component developed outside the current, fully-documented safety process requires additional integration-specific verification to establish confidence that would otherwise come from the standard's own development-process evidence.

```mermaid
flowchart TD
    SOUP["SOUP Item Identified
(COTS, open-source,
legacy, OS/middleware)"] --> ID["Document SOUP Identity,
Version, Functionality"]
    ID --> RA["Risk Analysis:
Hazards from SOUP defects
or unexpected behavior"]
    RA --> Req["Document Requirements for
Safe SOUP Integration"]
    Req --> Ver["Verify Actual SOUP Behavior
Against Those Requirements"]
    Ver --> RM["Feed Findings into
Device Risk Management File"]
```

### Problem Resolution and Maintenance Processes

Distinctively among the standards surveyed in this chapter, IEC 62304 gives dedicated, explicit standing to **post-release** software life cycle activity as formal, named processes rather than treating in-service maintenance as an implicit extension of the development process:

- The **Problem Resolution Process** requires a documented, traceable procedure for receiving, analyzing, and resolving problems and proposed changes to released software, including analysis of whether a given problem constitutes a new potential hazard requiring updated risk management activity.
- The **Software Maintenance Process** governs planned modifications to released software (updates, patches, new feature additions) and requires that the same risk-based classification and life-cycle-process discipline applied to original development be reapplied, proportionate to the scope of the modification, to any maintenance change.

This gives IEC 62304 a more explicit and formally named connection to the general Safety Case Maintenance Across the Lifecycle discipline covered earlier in this chapter than most of the other standards surveyed here provide in their base text — the medical device sector's regulatory environment (particularly FDA postmarket surveillance expectations and the ongoing cybersecurity/vulnerability management obligations increasingly layered onto medical device software) has driven this life-cycle-spanning emphasis more explicitly into the standard's named process structure.

### Relationship to ISO 14971 and the Broader Medical Device Regulatory Framework

IEC 62304 does not stand alone; it is explicitly designed to be applied in conjunction with **ISO 14971** (medical device risk management), which provides the hazard identification and risk evaluation methodology from which Software Safety Classification is derived, directly analogous to the way ARP4754's Functional Hazard Assessment feeds DO-178C's Design Assurance Level, or the way ISO 26262's Hazard Analysis and Risk Assessment feeds ASIL determination. The broader regulatory landscape also typically includes **IEC 62366** (usability engineering, addressing human factors and use-error risk directly relevant to Human Factors and Human-Robot Interaction Validation-adjacent concerns for medical devices) and, increasingly, dedicated medical device cybersecurity guidance, both of which interact with, but are formally distinct from, IEC 62304's own software life cycle process scope.

### Comparison to Other Sector Frameworks

| Aspect | IEC 62304 (Medical Device) | ISO 26262 (Automotive) | DO-178C (Aerospace) |
| --- | --- | --- | --- |
| Integrity/classification scale | Class A, B, C | QM, ASIL A–D | DAL/Software Level A–E |
| Determination basis | Severity of possible harm only (via ISO 14971 risk management) | Severity × Exposure × Controllability | Aircraft-level Functional Hazard Assessment severity |
| Explicit quantitative failure-rate target | Not a central mechanism | Present at hardware level, not for software itself | Not present (objective-based process rigor instead) |
| Pre-existing/external component treatment | SOUP (Software of Unknown Provenance) | Safety Element out of Context (SEooC) | Less centrally named as a single formal concept; addressed via tool qualification (DO-330) and reused-software considerations |
| Post-release maintenance treatment | Explicit, named Problem Resolution and Maintenance processes within the standard itself | Addressed via broader ISO 26262 Part 7 (production/operation/service) and general functional safety management | Addressed via separate certification maintenance/continued airworthiness processes, less centrally embedded in DO-178C itself |

### Conclusion

IEC 62304 provides the medical device sector's software life cycle framework, distinguished by its severity-only Software Safety Classification (Class A/B/C) — a deliberate departure from severity-times-likelihood approaches used elsewhere in this chapter, reflecting software's systematic rather than probabilistic failure character — and by its explicit, formally named integration of post-release Problem Resolution and Maintenance processes directly into the standard's core life cycle, giving lifecycle maintenance concerns a more prominent standing within the base standard than in several of the other frameworks surveyed in this chapter. Its treatment of Software of Unknown Provenance addresses the same fundamental challenge as the aerospace Safety Element out of Context concept and the general reused/external-component qualification concern running throughout this chapter: a component developed outside the current, fully-documented safety process requires dedicated, additional risk analysis and integration verification to establish the confidence the standard's own development-process evidence would otherwise provide. Understanding IEC 62304 alongside ISO 14971's risk management foundation situates medical device software V&V within the same broader functional-safety lineage as IEC 61508, ISO 26262, and the ARP4754/DO-178C/DO-254 aerospace family, while highlighting the sector-specific adaptations each domain has made to a shared underlying philosophy.

**Related Topics**

- Development Assurance Levels and Software Levels as the cross-domain comparison this classification approach extends
- ISO 14971 medical device risk management and its role in Software Safety Classification determination
- Safety Element out of Context (SEooC) as the aerospace/automotive analog to Software of Unknown Provenance
- Safety Case Maintenance Across the Lifecycle as the general discipline IEC 62304's Problem Resolution and Maintenance processes formalize for medical devices
- IEC 62366 usability engineering and its relationship to medical device software risk management
- Medical device cybersecurity postmarket management and its interaction with IEC 62304 maintenance processes