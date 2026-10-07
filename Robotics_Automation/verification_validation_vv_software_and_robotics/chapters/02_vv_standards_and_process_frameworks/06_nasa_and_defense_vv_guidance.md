## NASA and Defense V&V Guidance


### Scope and Purpose

This item surveys the principal V&V process guidance documents used across U.S. civil space (NASA) and defense (DoD) programs. Unlike DO-178C or ISO 26262, which are single anchor standards for their domains, NASA and defense V&V guidance is distributed across multiple interlocking documents — agency-wide policy directives, discipline-specific standards, and program-level handbooks — reflecting the breadth of system types (flight software, ground systems, embedded avionics, weapons systems) these organizations govern.

### NASA V&V Document Hierarchy

NASA's software engineering governance follows a tiered structure: NPD (policy) → NPR (requirements) → NASA-STD (standards) → Center/Program handbooks (implementation guidance).

```mermaid
flowchart TD
    A["NPD 7120.4 — Program/Project Management Policy"] --> B["NPR 7150.2 — NASA Software Engineering Requirements"]
    B --> C["NASA-STD-8739.8 — Software Assurance and Software Safety Standard"]
    B --> D["NASA-STD-8719.13 — Software Safety Standard"]
    C --> E["NASA-HDBK-2203 — Software Engineering Handbook"]
    B --> F["NASA-GB-8719.13 — Software Safety Guidebook"]
    B --> G["Center-Specific Handbooks (JPL, GSFC, etc.)"]
```

**NPR 7150.2 (NASA Procedural Requirements — Software Engineering Requirements)** is the central binding requirements document. It defines mandatory software engineering and V&V requirements scaled by **Software Classification** (Class A through Class E, roughly analogous in intent to DO-178C's DALs though derived differently — based on the software's relationship to human safety, mission success, and asset value) and **Software Safety-Criticality** as a separate, orthogonal tag.

**NASA-STD-8739.8** establishes software assurance and independent verification requirements, including the criteria that trigger IV&V engagement.

**NASA-HDBK-2203** provides non-mandatory implementation guidance amplifying NPR 7150.2 requirements with practical techniques, examples, and tailoring rationale.

### NASA Software Classification Scheme

**Key Points**

| Class | Description | Typical V&V Rigor |
| --- | --- | --- |
| Class A | Human-rated software; loss of crew | Highest — full IV&V, formal methods encouraged, exhaustive testing |
| Class B | Non-human-rated, mission-critical (e.g., primary science instrument control) | High — IV&V typically required, extensive testing |
| Class C | Mission support, significant cost/schedule impact if failed | Moderate — internal V&V with independence in key roles |
| Class D | Low mission impact, e.g., single-string non-critical payload | Reduced — standard V&V practices |
| Class E | No mission impact if failed (e.g., some ground tools) | Minimal — basic quality practices |

Classification is determined jointly by considering **consequence of failure to crew/public safety**, **consequence of failure to mission success**, and **asset/vehicle value**, per NPR 7150.2's classification matrix. [Inference] The exact classification decision matrix (which combination of safety/mission/cost thresholds maps to which class) has been revised across NPR 7150.2 versions; current program work should reference the specific NPR 7150.2 revision in effect for that program rather than a fixed table, since NASA periodically updates these thresholds.

### NASA IV&V Program Facility

NASA operates a dedicated **NASA IV&V Program** headquartered in Fairmont, West Virginia, structurally and financially separate from individual flight projects, reporting through the Office of Safety and Mission Assurance (OSMA) rather than through project management chains — a direct institutional implementation of the managerial/financial independence principles.

IV&V engagement is triggered based on Software Classification and Safety-Criticality: Class A and B software, and any software independently flagged as safety-critical regardless of class, are generally candidates for mandatory IV&V per NPR 7150.2's tailoring tables. The IV&V Program performs the concept-through-operations life-cycle activities described in IEEE 1012, adapted to NASA's specific artifact set (requirements in NASA's DOORS-based systems, code in mission-specific languages/frameworks, etc.).

### Defense (DoD) V&V Guidance Landscape

DoD V&V guidance is less centralized into a single standard than NASA's NPR structure; it is distributed across acquisition policy, systems engineering guidance, and Military Standards:

- **DoD Instruction 5000.87 / 5000.02** — Acquisition policy establishing when Test & Evaluation (T&E), including V&V, is required across acquisition milestones.
- **MIL-STD-882E — System Safety** — Defines the System Safety process, including hazard analysis techniques whose outputs feed V&V rigor allocation; not a V&V standard per se but foundational to safety-driven V&V scoping in defense programs.
- **DoD Software Test and Evaluation guidance (under the Director, Operational Test and Evaluation — DOT&E)** — Governs Developmental Test & Evaluation (DT&E) and Operational Test & Evaluation (OT&E) as distinct, sequential V&V-adjacent phases.
- **IEEE 1012** — Adopted or referenced by many defense programs directly (rather than DoD authoring a competing V&V standard), particularly for software-intensive systems where DoD leverages the existing IEEE framework rather than duplicating it.

### DT&E vs. OT&E: The Defense-Specific V&V Split

A structural feature distinguishing defense V&V from NASA and commercial-aviation models is the formal separation of **Developmental Test & Evaluation (DT&E)** from **Operational Test & Evaluation (OT&E)**, each with different independence characteristics:

```mermaid
flowchart LR
    A["Requirements & Design"] --> B["DT&E — Developmental Test & Evaluation"]
    B --> C["OT&E — Operational Test & Evaluation"]
    C --> D["Full-Rate Production Decision"]

    B -.Conducted by/for program office, verifies specification compliance.-> B
    C -.Conducted by independent OT organization, validates operational effectiveness/suitability.-> C
```

- **DT&E** answers "does the system meet its engineering specifications?" — closer to *verification* in the V&V taxonomy, typically conducted by or on behalf of the developing program office, though DoD 5000-series policy increasingly requires developmental testers to be organizationally distinct from the design team.
- **OT&E** answers "is the system operationally effective and suitable in the hands of representative users under realistic conditions?" — closer to *validation*, and is conducted by dedicated Operational Test Agencies (OTAs) — service-specific organizations (e.g., Army Test and Evaluation Command, Air Force Operational Test and Evaluation Center) that are organizationally independent of the acquisition program office, satisfying managerial independence criteria similar in spirit to IEEE 1012's IV&V independence axis.

This DT&E/OT&E split is a defense-specific institutionalization of the verification/validation distinction, enforced through separate organizations rather than through a single IV&V team performing both, as NASA's model tends toward.

### Modeling and Simulation (M&S) Verification, Validation, and Accreditation (VV&A)

Defense programs make extensive use of modeling and simulation for both system development and training, and apply a related but distinct discipline: **VV&A**, governed principally by **DoD Instruction 5000.61**.

- **Verification** (of the model): Does the simulation correctly implement the conceptual model and requirements?
- **Validation** (of the model): Does the simulation's behavior accurately represent the real-world system or phenomenon it models, within the accuracy required for its intended use?
- **Accreditation**: A formal determination by the organization responsible for a specific application that a given model/simulation is acceptable for that specific intended use — accreditation is use-case-specific, meaning a simulation validated and accredited for one purpose (e.g., pilot training) is not automatically accredited for a different purpose (e.g., weapons effectiveness estimation) without re-assessment.

This V, V, and A triad is conceptually distinct from software V&V: it addresses fidelity of a representation of reality rather than correctness of an implementation against requirements, and the accreditation step has no direct analog in IEEE 1012 or DO-178C.

### Comparison: NASA vs. Defense V&V Institutional Models

| Dimension | NASA | Defense (DoD) |
| --- | --- | --- |
| Central V&V standard | NPR 7150.2 + NASA-STD-8739.8 | Distributed across 5000-series policy, MIL-STD-882E, adopted IEEE 1012 |
| Independent V&V body | NASA IV&V Program (single dedicated facility) | Service-specific Operational Test Agencies (multiple, per-service) |
| Verification/Validation split | Largely unified within IV&V life-cycle tasks | Institutionally split into DT&E (verification-leaning) and OT&E (validation-leaning) |
| Simulation-specific process | Not a separately named discipline | VV&A under DoDI 5000.61, explicitly named and formally accredited |
| Classification driver | Software Classification (A–E) + Safety-Criticality | Acquisition Category (ACAT) + safety criticality via MIL-STD-882E |

### Example: Applying NPR 7150.2 Tailoring

**Scenario**: A CubeSat mission's attitude determination and control software, running on a non-human-rated small satellite with a moderate science-return budget impact if lost.

**Output** (representative classification reasoning):

- No human safety implication → Class A ruled out.
- Mission-critical to primary science objective, but the CubeSat is a secondary/rideshare payload with defined acceptable loss risk in the program's risk posture → likely Class C or D, pending program-specific risk tolerance documented in the project's Software Classification Assessment.
- Given Class C/D, IV&V is likely not mandatory per NPR 7150.2 tailoring tables, but independent review roles (peer review with independence) remain required internal V&V practices.
- [Inference] The specific class boundary a given CubeSat mission falls into depends on the individual program's documented risk posture and the current NPR 7150.2 revision's classification criteria; this example illustrates the reasoning pattern, not a universal classification outcome.

### Related Topics

- IEEE Std 1012 as the Common Technical Foundation Beneath NASA and Defense Guidance
- NASA Software Classification (Class A–E) Determination Criteria
- MIL-STD-882E System Safety Process and Hazard Analysis
- Developmental vs. Operational Test & Evaluation (DT&E/OT&E) Independence Models
- Modeling & Simulation VV&A under DoDI 5000.61
- Independent Verification and Validation (IV&V) Principles
- Integrity Levels and Rigor Allocation