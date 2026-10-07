## ARP4754A/B and System-Level Development Assurance


### Conceptual Foundation

ARP4754 ("Guidelines for Development of Civil Aircraft and Systems"), published by SAE International and jointly as ED-79 by EUROCAE, is the aircraft- and system-level development standard sitting above DO-178C (software) and DO-254 (complex electronic hardware) in the aerospace certification hierarchy. Where DO-178C and DO-254 govern design assurance for software and complex hardware items respectively, ARP4754 addresses the complete aircraft development cycle, from systems requirements through systems verification, and establishes the process by which aircraft-level functions are decomposed into system and item-level requirements, hazards are identified, and Development Assurance Levels are determined and allocated down to the hardware and software items those lower-level standards govern.

This standard is the source of the **Functional Hazard Assessment (FHA)** and **Development Assurance Level (DAL)** allocation process referenced repeatedly under DO-178C and Airborne Software Certification and DO-254 for Airborne Electronic Hardware — ARP4754 is where these concepts originate at the aircraft/system level, before being handed down to the item-specific software and hardware design assurance standards.

**Key Points**

- ARP4754A, released in December 2010, was recognized by the FAA through Advisory Circular AC 20-174 and by EASA via AMC 25.1309, and expanded the design assurance concept for application at the aircraft and system level, standardizing on the term **development assurance**.
- ARP4754B, released in December 2023 alongside a corresponding revision of the companion safety-assessment standard ARP4761A, is described as an interim release intended to expedite consistency between the two documents, with the detailed mechanics of Development/Item Development Assurance Level (DAL/IDAL) assignment and safety assessment process transferred into ARP4761A, while ARP4754B retains the general assignment principles; more substantial changes to ARP4754 itself are deferred to a future Revision C.
- ARP4754 is intended to be used in conjunction with the safety assessment process defined in the companion standard ARP4761/ARP4761A, and is supported by DO-178C/DO-254 at the item level.
- The standard's scope explicitly covers validation of requirements and verification of the design implementation for safety, certification, and product assurance, situated within the broader regulatory context of 14 CFR Part 25 (US) and EASA CS-25 (Europe).

### The Aircraft/System Development Process

ARP4754's central contribution is a structured systems engineering process integrating hardware, software, and human factors considerations across the full aircraft/system development cycle, from initial aircraft-level functions down through item (hardware/software) implementation and back up through verification.

```mermaid
flowchart TD
    A["Aircraft-Level Functions
and Requirements"] --> B["Functional Hazard
Assessment (FHA)"]
    B --> C["Failure Condition
Severity Classification"]
    C --> D["Development Assurance
Level (DAL) Assignment"]
    D --> E["System Architecture
and Requirements Allocation"]
    E --> F["Item Requirements:
Hardware and Software"]
    F --> G["DO-254 (Complex
Hardware Design Assurance)"]
    F --> H["DO-178C (Software
Design Assurance)"]
    G --> I["System Integration
and Verification"]
    H --> I
    I --> J["System-Level
Safety Assessment
(per ARP4761/4761A)"]
    J --> K["Certification Credit /
Type Certificate Basis"]
```

This process directly generalizes the safety requirements allocation discipline introduced under Safety Requirements Allocation and Safety Integrity Levels, applied specifically to the aerospace domain and formalized through ARP4754's specific vocabulary of aircraft functions, failure conditions, and Development Assurance Levels.

### Functional Hazard Assessment (FHA)

The **Functional Hazard Assessment** is ARP4754's primary hazard-identification technique, conducted at both the aircraft level and the system level, identifying **failure conditions** — the effects on the aircraft and its occupants of a function failing to operate, operating incorrectly, or operating when not intended — and classifying each by severity.

| Failure Condition Classification | Corresponding DAL |
| --- | --- |
| Catastrophic | A |
| Hazardous | B |
| Major | C |
| Minor | D |
| No Safety Effect | E |

This table is the origin of the DAL classification referenced throughout DO-178C and Airborne Software Certification and DO-254 for Airborne Electronic Hardware — a given failure condition's severity classification, once established via FHA, directly determines the DAL assigned to the aircraft-level function, which is then allocated to the specific system(s) and, ultimately, hardware/software items implementing it.

### Development Assurance Level and Item Development Assurance Level

ARP4754 distinguishes between the DAL assigned at the function/system level and the **Item Development Assurance Level (IDAL)** — the assurance level allocated to a specific hardware or software item once system architecture decisions (including redundancy, dissimilarity, and architectural mitigations) have been factored in. A system-level function classified as Hazardous (nominally DAL B) might, for example, be implemented through a redundant architecture such that individual items within that architecture are allocated a lower IDAL than the function's own DAL — directly the aerospace-domain instance of the general SIL/ASIL Decomposition concept discussed under Safety Requirements Allocation and Safety Integrity Levels and ISO 26262 for Automotive Systems, requiring the same independence-verification rigor (per Common Cause Failure Analysis) to be validly applied.

```mermaid
flowchart TD
    FC["Failure Condition:
Hazardous (DAL B)"] --> Arch{"Architectural
Mitigation?
(redundancy, dissimilarity)"}
    Arch -->|No mitigation| Direct["Single item allocated
IDAL B directly"]
    Arch -->|Verified independent
redundant architecture| Decomp["Redundant items allocated
lower IDAL each
(e.g., IDAL C + IDAL C)"]
```

### ARP4754B's Emphasis on Model-Based Safety Analysis and Cascading Effects

The 2023 ARP4754B revision, released alongside ARP4761A, introduced expanded treatment of newer safety analysis methods, most notably **Model-Based Safety Analysis (MBSA)** and **Cascading Effects Analysis (CEA)**, reflecting the aerospace industry's move toward more model-driven system development and the increasing architectural complexity and integration of modern aircraft systems. The revision also placed enhanced emphasis on **bidirectional traceability** between requirements, design artifacts, implementation, and verification activities, and on ensuring requirements are directly linked to safety objectives and hazard analyses derived from the updated safety assessment processes — directly reinforcing the traceability discipline already emphasized in DO-178C's and DO-254's own requirements-based verification approaches.

**[Unverified]** The full scope of technical changes between ARP4754A and ARP4754B, and the precise division of detailed content now residing in the companion ARP4761A rather than ARP4754B itself, is an area where practitioners should consult the current published standard text directly rather than relying on secondary summaries, since the revision was explicitly described as transferring significant procedural detail into the companion document while itself remaining a comparatively interim release ahead of a more substantial future Revision C.

### Relationship to the Safety Assessment Process (ARP4761/4761A)

ARP4754 is designed to be used in conjunction with **ARP4761** ("Guidelines and Methods for Conducting the Safety Assessment Process on Civil Airborne Systems and Equipment"), which provides the detailed safety assessment techniques — Fault Tree Analysis, Failure Modes and Effects Analysis/Summary, Common Cause Analysis, and (following the ARP4761A revision) Model-Based Safety Analysis and Cascading Effects Analysis — that substantiate the FHA-derived failure condition classifications and DAL assignments ARP4754 requires. This pairing directly mirrors, at the system/aircraft level, the general relationship between hazard analysis techniques (System-Theoretic Process Analysis, Fault Tree Analysis) and safety requirements allocation covered earlier in this curriculum, and the Common Cause Analysis component of ARP4761/4761A is the aerospace-domain-specific application of the general Common Cause Failure Analysis discipline, applied here specifically to validate IDAL decomposition and redundant architecture independence claims.

### System Integration, Verification, and Certification

ARP4754's process concludes with system-level integration and verification activities confirming that the integrated system, including its hardware and software items developed per DO-254 and DO-178C respectively, satisfies its allocated requirements and that the aircraft-level safety objectives established through the FHA are met. This system-level verification evidence, combined with the item-level DO-178C/DO-254 compliance evidence, forms the overall certification basis submitted to the certifying authority (FAA, EASA, or other national aviation authority) — and, as discussed under DO-178C, this accumulated evidence base can in principle be organized into an explicit safety-case argument structure (per Structure and Purpose of a Safety Case), though ARP4754/ARP4761's native compliance model remains, like DO-178C's, primarily objective- and process-based rather than built natively around explicit GSN/CAE argumentation.

### Relationship Among ARP4754, ARP4761, DO-178C, and DO-254

| Standard | Level | Primary Concern |
| --- | --- | --- |
| **ARP4754(A/B)** | Aircraft/System | Overall development process, FHA, DAL/IDAL assignment and allocation, system architecture, integration/verification |
| **ARP4761(A)** | Aircraft/System | Detailed safety assessment techniques (FTA, FMEA/FMES, Common Cause Analysis, Model-Based Safety Analysis, Cascading Effects Analysis) substantiating ARP4754's DAL assignments |
| **DO-178C** | Item (Software) | Software design assurance objectives, scaled by allocated software DAL/IDAL |
| **DO-254** | Item (Complex Hardware) | Hardware design assurance objectives, scaled by allocated hardware DAL/IDAL |

This layered relationship — ARP4754/4761 at the system level, DO-178C/DO-254 at the item level — is the aerospace-specific instantiation of the general hazard-analysis-to-safety-requirements-allocation-to-item-level-verification chain that this curriculum has developed progressively: from System-Theoretic Process Analysis and Common Cause Failure Analysis, through Safety Requirements Allocation and Safety Integrity Levels, into the specific functional safety standards now being surveyed in this chapter.

### Conclusion

ARP4754A/B establishes the system- and aircraft-level development assurance process from which the item-level DO-178C and DO-254 standards derive their Design Assurance Level assignments, formalizing the Functional Hazard Assessment technique for identifying and classifying failure conditions, and governing the allocation of Development Assurance Levels (and, following architectural mitigation, Item Development Assurance Levels) down to specific hardware and software items. The 2023 ARP4754B revision, issued alongside ARP4761A, expanded treatment of Model-Based Safety Analysis and Cascading Effects Analysis while transferring detailed safety-assessment procedural content into the companion ARP4761A document, reinforcing bidirectional traceability requirements consistent with the traceability discipline emphasized throughout DO-178C and DO-254. Understanding ARP4754/4761's system-level role is essential to correctly situating DO-178C and DO-254 within the broader aerospace certification hierarchy, since neither item-level standard independently determines the Design Assurance Level it applies — that determination originates in the aircraft-level hazard analysis and allocation process ARP4754 defines.

**Related Topics**

- DO-178C and Airborne Software Certification as the item-level software standard receiving DAL allocation from ARP4754
- DO-254 for Airborne Electronic Hardware as the item-level complex hardware standard receiving DAL allocation from ARP4754
- ARP4761/4761A safety assessment techniques (Fault Tree Analysis, Common Cause Analysis, Model-Based Safety Analysis, Cascading Effects Analysis)
- Common Cause Failure Analysis as applied to Item Development Assurance Level decomposition validity
- Safety Requirements Allocation and Safety Integrity Levels as the general framework ARP4754's DAL/IDAL process instantiates
- Model-Based Safety Analysis and Cascading Effects Analysis as emerging techniques introduced in ARP4761A