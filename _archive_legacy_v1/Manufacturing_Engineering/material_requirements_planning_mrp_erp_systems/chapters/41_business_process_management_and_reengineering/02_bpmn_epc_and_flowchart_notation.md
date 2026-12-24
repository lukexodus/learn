## BPMN, EPC, and Flowchart Notation


### Overview

BPMN, EPC, and basic flowchart notation are the three most prevalent formal process-modeling languages used in ERP/MRP implementation and business process reengineering. Each represents process logic with a different balance of expressiveness, standardization, and tooling ecosystem, and each has historically been associated with different ERP platform traditions — most notably, EPC's deep historical association with SAP's ARIS/SAP Solution Manager toolchain versus BPMN's broader, platform-agnostic standardization. Selecting the right notation for a given modeling task, and understanding how to translate between them, is a practical necessity in mixed-tool ERP landscapes.

### Comparative Summary

| Attribute | Flowchart | EPC | BPMN |
| --- | --- | --- | --- |
| Standardization body | None (informal convention) | ARIS methodology (originally IDS Scheer) | OMG (Object Management Group) — ISO/IEC 19510 |
| Primary strength | Simplicity, universal readability | Event-driven precision, strong SAP ecosystem ties | Execution-ready precision, rich gateway/event semantics |
| Typical audience | Business users, general documentation | SAP/ARIS-oriented business analysts | Cross-functional business analysts and BPM developers |
| Executable by workflow engines | No | Limited (primarily descriptive) | Yes (BPMN 2.0 is directly executable in compliant engines) |
| Swimlane/actor support | Informal, if present at all | Organizational unit symbols (linked, not lane-based) | Formal pools and lanes |

### Basic Flowchart Notation

Already introduced under process mapping techniques — flowcharting uses a small, informal symbol set (rectangles for activities, diamonds for decisions, ovals for start/end, arrows for flow direction) with no formal governing standard.

```mermaid
flowchart TD
    A([Start: Material Shortage Detected (svg_diagram)]) --> B{Stock Below Reorder Point?}
    B -->|Yes| C[Generate Purchase Requisition]
    B -->|No| D([End: No Action])
    C --> E([End: Requisition Routed for Approval])
```



```
**Key Points**
- The absence of formal standardization is both flowcharting's strength (near-universal readability without training) and its weakness (no precise way to express parallel execution, complex event triggers, or sub-process decomposition).
- Flowcharts remain appropriate for high-level overview documentation and training materials precisely because they impose no notation-literacy barrier on the audience, but they are generally inadequate as a specification artifact for configuring complex ERP workflow logic.

### EPC (Event-Driven Process Chain)

EPC notation was developed as part of the ARIS (Architecture of Integrated Information Systems) methodology, historically closely associated with SAP process documentation and, at one point, embedded directly in SAP's own reference process models and Solution Manager tooling.

#### Core EPC Symbols

```mermaid
flowchart TD
    E1[["Event: Purchase Requisition Created (svg_diagram)"]] --> F1[/"Function: Check Budget Availability"/]
    F1 --> E2[["Event: Budget Available"]]
    E2 --> G1{"XOR Connector"}
    G1 --> F2[/"Function: Auto-Approve"/]
    G1 --> F3[/"Function: Route for Manual Approval"/]
```
```

| EPC Element | Meaning |
| --- | --- |
| Event | A state or condition (past-tense phrasing, e.g., "Requisition Created") that triggers or results from a function |
| Function | An activity or task (verb-phrase, e.g., "Check Budget Availability") that transforms one state into another |
| Connector (AND, OR, XOR) | Logical operators controlling branching and merging of flow, analogous to BPMN gateways |
| Organizational Unit | Linked element indicating which department/role performs a function |
| Information/Material Object | Linked element indicating data or material consumed/produced by a function |

**Key Points**

- EPC's defining structural rule is strict alternation: an Event must always be followed by a Function, and a Function must always be followed by an Event — this event-function-event chain is what gives the notation its name and its distinctive rigor around state transitions.
- This strict alternation is well-suited to describing ERP transactional processes, since ERP systems are themselves fundamentally state-machine-like (a purchase requisition moves through defined statuses: created, approved, converted to PO, etc.), making EPC's event-centric structure a natural fit for documenting SAP-standard process flows specifically.
- EPC's connectors (AND/OR/XOR) serve the same branching/merging function as BPMN gateways but with a visually distinct symbol set and, historically, less formal execution semantics — EPC models are typically descriptive/documentary rather than directly executable by a workflow engine.

#### EPC in the ARIS/SAP Ecosystem

**Key Points**

- SAP historically shipped reference process models in EPC notation as part of its Business Process Repository, intended to represent the "standard" processes the software supports out of the box — making EPC historically the notation of choice for teams working directly from SAP's own process documentation during fit-gap analysis.
- [Unverified] The relative prevalence of EPC versus BPMN in current SAP implementation practice has shifted over time as tooling has evolved; organizations should confirm which notation their specific current toolchain (e.g., SAP Signavio, which is BPMN-based) actually expects before standardizing on EPC for new documentation.

### BPMN (Business Process Model and Notation)

BPMN, maintained by the Object Management Group (OMG), is the most comprehensively standardized of the three notations, with a formal specification (BPMN 2.0) defining both visual notation and an underlying XML execution semantics.

#### Core BPMN Element Categories

```mermaid
flowchart TD
    subgraph Pool["Procurement Department (svg_diagram)"]
        A(("Start: PR Submitted")) --> B["Check Budget"]
        B --> C{"Budget OK?"}
        C -->|Yes| D["Auto-Approve"]
        C -->|No| E["Route to Manager"]
        E --> F{"Manager Decision"}
        F -->|Approved| D
        F -->|Rejected| G(("End: Rejected"))
        D --> H(("End: PR Approved"))
    end
```



```
| Category | Elements | Function |
|---|---|---|
| Events | Start, Intermediate, End (each with sub-types: message, timer, error, signal) | Mark process triggers, waypoints, and completion; sub-types capture *why* an event occurs |
| Activities | Task, Sub-Process, Call Activity | Units of work; tasks have further sub-types (user, service, script, manual, send/receive) |
| Gateways | Exclusive (XOR), Parallel (AND), Inclusive (OR), Event-based, Complex | Control branching/merging logic with precise semantics for each type |
| Connecting Objects | Sequence Flow, Message Flow, Association | Link elements; message flow specifically represents communication crossing a pool boundary |
| Swimlanes | Pool, Lane | Organizational/participant boundaries, more formally defined than EPC's linked organizational units |

**Key Points**
- BPMN's gateway typing (Exclusive vs. Parallel vs. Inclusive vs. Event-based) is considerably more granular than EPC's AND/OR/XOR connectors, allowing precise specification of edge cases — e.g., an Inclusive gateway supports "one or more of several paths," a case neither basic XOR nor AND cleanly express.
- The **Message Flow** vs. **Sequence Flow** distinction is BPMN-specific and has no direct EPC equivalent: sequence flow represents the order of activities *within* one pool (one organization/system), while message flow represents communication *between* separate pools — directly relevant to modeling ERP-to-APS or ERP-to-trading-partner interactions discussed under system integration architecture.
- Because BPMN 2.0 defines a standard XML serialization, models built in one BPMN-compliant tool can in principle be exported/imported into another, and — critically for ERP process automation — can be directly executed by a compliant business process management (BPM) engine rather than remaining purely descriptive.

### Notation Selection in Practice

```mermaid
flowchart TD
    A[What is the primary modeling context? (svg_diagram)] --> B{Legacy SAP ARIS documentation exists?}
    B -->|Yes, extending existing models| C[Continue in EPC for consistency]
    B -->|No, greenfield or cross-platform| D{Need executable workflow, not just documentation?}
    D -->|Yes| E[Use BPMN 2.0]
    D -->|No, high-level/training only| F[Use basic Flowchart]
    D -->|No, but formal cross-functional spec needed| G[Use BPMN for precision even if non-executed]
```
```

**Key Points**

- Organizations already maintaining a substantial body of EPC-based process documentation (common in long-established SAP environments) often continue using EPC for consistency and tool continuity rather than migrating existing models purely for notation's sake.
- New, cross-platform, or execution-oriented modeling efforts increasingly favor BPMN specifically because of its vendor-neutral standardization and direct executability — relevant when the target architecture includes non-SAP components (a separate APS, a cloud-native workflow engine) where EPC's SAP-centric tooling ecosystem provides less native support.
- Flowchart notation remains the appropriate default for audiences and purposes where notation literacy cannot be assumed — executive summaries, general training materials, initial discovery-phase sketches — regardless of which formal notation is used for the underlying detailed specification.

### Translating Between Notations

**Key Points**

- EPC-to-BPMN translation is a well-established practice, given the structural similarity between EPC's event-function-event chains and BPMN's event/task sequencing — an EPC Event generally maps to a BPMN Start/Intermediate Event, an EPC Function maps to a BPMN Task, and EPC connectors map to the corresponding BPMN gateway type.
- The translation is not always fully mechanical: BPMN's richer event sub-typing (message, timer, error, signal) and gateway sub-typing (inclusive, event-based, complex) often require an analyst to make an explicit semantic decision that the simpler EPC model left implicit — this is a common source of ambiguity when migrating a legacy EPC model to an executable BPMN specification.
- Basic flowcharts generally translate cleanly *into* either EPC or BPMN (since flowcharts express a subset of what both richer notations can capture), but detailed EPC or BPMN models lose information when simplified back down to flowchart form — this asymmetry is relevant when deciding which notation to use as the authoritative source-of-truth artifact discussed under process mapping's artifact-reuse principle.

### Tooling Landscape

| Tool | Primary Notation | Positioning |
| --- | --- | --- |
| ARIS (Software AG) | EPC (also supports BPMN) | Historical standard for SAP-centric enterprise process documentation |
| SAP Signavio | BPMN | SAP's current-generation process modeling and mining platform |
| Camunda | BPMN 2.0 | Open-source, execution-focused BPMN workflow engine |
| Microsoft Visio, Lucidchart, draw.io | Flowchart (with BPMN shape support) | General-purpose diagramming, notation-agnostic |
| Bizagi | BPMN | BPM suite combining modeling and execution |

### Common Pitfalls

**Key Points**

- Using EPC's descriptive-only model as if it were execution-ready, then discovering during workflow configuration that ambiguous branching logic (which EPC's simpler connector set allowed to remain implicit) must be resolved from scratch.
- Mixing notations inconsistently within a single documentation set without a clear rationale, confusing readers who must context-switch between symbol systems for no functional reason.
- Treating notation choice as a purely aesthetic preference rather than considering downstream needs — choosing basic flowcharting for what will become a configuration specification, then having to redo the modeling work in BPMN once precise gateway semantics are required.
- Assuming EPC and BPMN models are always directly and losslessly interchangeable, when in practice translation frequently surfaces implicit assumptions that require explicit analyst resolution.
- Over-applying BPMN's full symbol richness (all event and gateway sub-types) to simple processes where the added precision provides no practical value, increasing modeling effort and reader cognitive load without corresponding benefit.

### Related Topics

- ARIS methodology and its broader enterprise architecture framework beyond EPC notation specifically
- BPMN 2.0 XML serialization and execution semantics in workflow engines (Camunda, Bizagi)
- SAP Signavio process mining and its relationship to BPMN-based process documentation
- Fit-gap analysis workflows using formal process notation as configuration specification input
- Message flow modeling for ERP-to-APS and ERP-to-trading-partner integration scenarios
- Workflow engine selection criteria for executable vs. purely descriptive process models