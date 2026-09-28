## Model-Based Systems Engineering (MBSE)


### Definition and Scope

Model-Based Systems Engineering (MBSE) is a formalized application of modeling to support systems engineering activities beginning in the conceptual design phase and continuing throughout development and later lifecycle phases, as defined by INCOSE. In contrast to document-centric systems engineering — where requirements, architecture, and design information are captured primarily in disparate textual documents and diagrams — MBSE centers all such information in a single, integrated, machine-consistent model, typically expressed using SysML, from which documents, diagrams, and analyses are generated as views rather than maintained as independent artifacts.

**Key Points**

- MBSE shifts the **primary engineering artifact** from documents to a live, queryable model, with documents becoming generated views of that model.
- The core objective is **single-source-of-truth consistency**: a requirement, its allocation, its design realization, and its verification test all exist as connected elements in one model, eliminating the desynchronization risk associated with separately maintained spreadsheets and diagrams.
- MBSE is a **methodology and discipline**, not a specific tool; SysML is the most common modeling language used to implement it, but the practice also depends on process, methodology, and organizational discipline.
- MBSE directly operationalizes traceability by making `«satisfy»`, `«verify»`, and `«derive»` relationships native, queryable model elements rather than manually maintained matrix rows.

### Document-Centric vs Model-Centric Engineering

```mermaid
flowchart TD
    subgraph DocCentric["Document-Centric Approach"]
        D1["Requirements Doc"]
        D2["Architecture Diagrams<br/>(separate files)"]
        D3["Interface Control Documents"]
        D4["Test Plans"]
        D5["RTM Spreadsheet"]
        D1 -.manually synced.-> D2
        D2 -.manually synced.-> D3
        D3 -.manually synced.-> D4
        D4 -.manually synced.-> D5
        D5 -.manually synced.-> D1
    end

    subgraph ModelCentric["Model-Centric (MBSE) Approach"]
        M["Single Integrated Model<br/>(requirements, structure, behavior,<br/>interfaces, verification — all connected)"]
        V1["Generated Requirements Doc"]
        V2["Generated Architecture Diagram"]
        V3["Generated ICD"]
        V4["Generated Test Report / RTM"]
        M --> V1
        M --> V2
        M --> V3
        M --> V4
    end
```

In the document-centric approach, each artifact is independently authored and must be manually kept synchronized — the traceability-decay pitfall identified in requirements engineering. In the model-centric approach, all views are generated from (or directly are) elements within one model, so a change to a requirement's allocation is immediately reflected everywhere that requirement is referenced.

### Core MBSE Concepts

- **Single Source of Truth (SSOT)** — the model itself, rather than any generated document, is the authoritative engineering artifact; documents are exports for stakeholders who cannot directly consume the model.
- **Model elements as first-class objects** — requirements, blocks, activities, interfaces, and test cases exist as typed model elements with explicit relationships, rather than as prose or unconnected diagram shapes.
- **Views and viewpoints** — following ISO/IEC/IEEE 42010 concepts referenced in architecture frameworks, different stakeholder concerns are addressed by generating different views (e.g., a mechanical engineer's view emphasizing BDD/IBD structure, a systems engineer's view emphasizing requirement satisfaction) from the same underlying model.
- **Model consistency checking** — automated or semi-automated validation that the model is internally consistent (e.g., every requirement has at least one `«satisfy»` relationship, every interface port has a matching connector), which is difficult or impossible to enforce reliably across separate documents.
- **Digital thread** — the traceable, model-based data linkage connecting requirements through design, manufacturing, and verification, of which MBSE model relationships form the systems engineering segment.

### MBSE Methodologies

MBSE requires not just a modeling language (SysML) but a **methodology** defining the disciplined sequence and rules for building the model. Common methodologies referenced in practice include:

- **OOSEM (Object-Oriented Systems Engineering Method)** — a widely referenced SysML-based methodology structuring model development around use-case-driven requirements analysis, functional/behavioral modeling, and physical architecture allocation, closely mirroring the functional-vs-physical architecture distinction covered earlier.
- **Harmony/SE** — an IBM-originated methodology emphasizing iterative, requirements-driven development with tight integration to executable behavioral models (state machines, activity diagrams) for early simulation-based verification.
- **RFLP (Requirements, Functional, Logical, Physical)** — a methodology pattern, common in PLM (Product Lifecycle Management)-integrated MBSE environments, that structures the model into four explicit layers mapping directly onto the requirements engineering → functional architecture → physical architecture progression described in this chapter.

```mermaid
flowchart LR
    R["Requirements Layer"] --> F["Functional Layer"]
    F --> L["Logical Layer<br/>(logical components,<br/>technology-agnostic structure)"]
    L --> P["Physical Layer<br/>(actual components,<br/>CAD/ECAD-linked)"]
```

### MBSE Applied Across the Hierarchy of Systems and V-model

MBSE model elements map directly onto the concepts developed earlier in this chapter:

| Systems Engineering Concept | MBSE Model Representation |
| --- | --- |
| Hierarchy of systems (system/subsystem/component) | BDD composition (`part` relationships) |
| Functional architecture | Activity diagrams, functional flow blocks |
| Physical architecture | IBD parts, ports, and connectors |
| Requirements and traceability (RTM) | Requirement diagram with `«satisfy»`/`«verify»`/`«derive»` |
| V-model left-leg decomposition | Model layers from stakeholder need → requirement → design |
| V-model right-leg verification | `TestCase` elements linked via `«verify»` to requirements |

**Example**

In an MBSE model of an AMR (Autonomous Mobile Robot) platform, the system-level requirement "stopping distance ≤ 0.5 m" is modeled as a `Requirement` element. A BDD shows this requirement's parent block (AMR System) composed of the Locomotion, Perception, and Safety subsystem blocks. An activity diagram captures the functional flow from *Detect Obstacle* to *Command Stop*. An IBD for the Safety Subsystem block shows the physical wiring between the LiDAR sensor port and the motor controller's emergency-stop input port. A `TestCase` element "TC-014" is linked via `«verify»` to the original requirement. Because all of these elements exist in one model, a query can instantly produce the full requirement-to-test traceability chain — the live equivalent of the RTM table shown in the requirements engineering discussion — without manual spreadsheet maintenance.

### Benefits of MBSE

- **Consistency enforcement**: relationships between requirements, design, and verification are explicit and machine-checkable, reducing the orphaned-requirement and traceability-decay pitfalls.
- **Earlier verification**: executable behavioral models (activity diagrams, state machines) can be simulated before physical hardware exists, shifting defect discovery earlier on the V-model's left leg — directly supporting the "early verification" benefit described under functional vs physical architecture.
- **Change impact analysis**: because relationships are explicit model links rather than implicit document cross-references, the impact of a proposed change (e.g., "what is affected if this sensor is replaced?") can be queried directly from the model using the inverse functional-allocation mapping $A^{-1}(p)$.
- **Reduced document maintenance burden**: generated views eliminate the effort of manually keeping multiple documents synchronized, though authoring and maintaining the model itself requires its own discipline and tooling investment.

### MBSE Adoption Considerations

- **Tooling ecosystem**: commercial SysML modeling tools (e.g., Cameo Systems Modeler, IBM Rhapsody) and emerging open-source/SysML v2 tooling define practical capability and interoperability constraints for a given program.
- **Model governance**: without configuration management applied to the model itself (versioning, access control, baselining), a shared model can become as inconsistent as an unmanaged document set — MBSE shifts *where* consistency must be enforced, not whether governance is needed.
- **Organizational skill transition**: MBSE requires systems engineers, mechanical/electrical engineers, and software engineers to collaborate through a shared model rather than independent documents, which is a process and cultural change as much as a tooling change. [Inference: this organizational-adoption challenge is widely discussed in MBSE practitioner literature, though the specific difficulty varies significantly by organizational maturity and existing tooling.]
- **Partial vs full adoption**: many programs adopt MBSE incrementally (e.g., modeling requirements and architecture in SysML while retaining document-based detailed design), rather than achieving full model-based coverage across the entire V-model immediately.

### Common Pitfalls

- **Tool-first adoption**: purchasing SysML tooling without first establishing a modeling methodology (e.g., OOSEM, RFLP) and modeling conventions, producing an unstructured model no more consistent than the documents it was meant to replace.
- **Parallel document maintenance**: continuing to manually author separate documents alongside the model rather than generating them as views, which reintroduces the exact synchronization burden MBSE is intended to eliminate.
- **Over-detailed modeling too early**: modeling low-level component detail before system-level architecture and requirements are stable, incurring rework costs as higher-level elements change — the MBSE analog of the premature-decomposition pitfall discussed under systems thinking.
- **Neglecting model reviews**: treating the model as solely a systems engineer's artifact rather than subjecting it to the same design review discipline (e.g., architecture reviews) applied to traditional documents, allowing structural or traceability errors to persist unnoticed.

**Next Steps**

- SysML v1 vs SysML v2 and the evolution of the modeling language
- MBSE methodology deep dive: OOSEM, Harmony/SE, RFLP
- Digital thread and digital twin integration with MBSE models
- Model governance, configuration management, and baselining practices
- Executable/simulatable behavioral models for early verification
- PLM (Product Lifecycle Management) integration with MBSE tooling
- Organizational change management for MBSE adoption