## Design-Phase Verification Activities

### Position in the Lifecycle and Distinction from Requirements Verification

Design-phase verification confirms that a design artifact (architecture, interface definitions, detailed component design) correctly and completely addresses the requirements allocated to it — a fundamentally different check than requirements-phase verification, which assesses the requirements document's own internal quality independent of any design. Where requirements verification asks "is this requirement well-formed?", design verification asks "does this design, if correctly implemented, satisfy the requirements it claims to address, and is the design itself internally sound?" This is the first phase in most lifecycle models where the V-Model's horizontal correspondence becomes meaningfully testable against two distinct artifacts rather than one document checked against itself.

### The Two Design Verification Questions

**Key Points**

- **Requirements conformance**: Does the design address every requirement allocated to it, and does it correctly interpret each requirement's intent — not merely reference the requirement's identifier, but actually satisfy its substance?
- **Design internal soundness**: Independent of requirements conformance, is the design itself well-formed — are interfaces consistently defined across components, are there no unresolved circular dependencies, is the architecture free of internal contradictions, and does the design not introduce behavior that exceeds or conflicts with its allocated requirements (a form of scope creep analogous to the "necessary" quality attribute in requirements verification)?

A design can fail either check independently: a design can correctly implement everything the requirements specify while also containing an internal architectural flaw unrelated to any specific requirement (e.g., a circular module dependency that will cause build or initialization-order problems), or a design can be internally elegant and consistent while silently failing to address a specific allocated requirement.

### High-Level (Architectural) Design Verification

Architectural design verification, corresponding to the V-Model's High-Level Design level, focuses on system decomposition and inter-component relationships rather than internal component logic:

- **Architecture-to-requirements traceability**: Verifying every system/software requirement is allocated to at least one architectural component, and every architectural component traces back to a justifying requirement — the same bidirectional traceability discipline introduced at the requirements phase, reapplied at this level.
- **Interface consistency analysis**: Verifying that data types, units, ranges, and timing assumptions are consistent across every interface where two components exchange information — interface defects are disproportionately common and disproportionately expensive to fix late, since they affect two components' implementations simultaneously.
- **Architectural pattern conformance**: Verifying the design adheres to any mandated architectural patterns or constraints (e.g., a required layered architecture, a mandated safety-partitioning boundary per the integrity-level rigor allocation for mixed-criticality systems).
- **Non-functional requirement allocation verification**: Confirming that non-functional requirements (timing, throughput, reliability budgets) have been explicitly allocated to specific architectural components with a documented rationale, rather than left unaddressed until implementation — a system-level timing budget that is never decomposed to component-level timing budgets is a common design-phase defect that surfaces expensively during integration testing if not caught earlier.

### Detailed (Component-Level) Design Verification

Detailed design verification, corresponding to the V-Model's Detailed Design level, examines the internal logic specification of individual components before code exists:

- **Algorithm correctness analysis**: For components with non-trivial internal logic (e.g., a sensor fusion algorithm, a path-planning routine), verifying the specified algorithm actually computes the intended result — potentially including manual walk-through with representative inputs, or formal mathematical analysis for high-criticality algorithms.
- **State machine verification**: For components with explicit state-based behavior (common in robotics control software — e.g., a robot arm's operating-mode state machine), verifying the state machine is complete (every state has a defined transition for every possible triggering event, including unexpected ones), deterministic (no ambiguous dual transitions from the same state on the same event), and reachable (no unreachable "dead" states indicating either a design error or unused complexity).
- **Detailed interface specification review**: Verifying function/method-level interface specifications (parameter types, pre-conditions, post-conditions, error-handling behavior) are complete and consistent with the higher-level architectural interface they implement.
- **Design-level static analysis**: For model-based design environments (Simulink/Stateflow, UML/SysML with executable semantics), automated tool-based checking of the design model for type consistency, dimensional/unit consistency, and dead-logic detection — verification performed directly on the design artifact before any code generation occurs.

### State Machine Verification: A Worked Example

State machine completeness and determinism checking is a particularly high-value design-phase verification technique for robotics control software, since state-based control logic is common and state-machine defects (missing transitions, ambiguous transitions) are a frequent source of anomalous field behavior that is difficult to diagnose after the fact.

```mermaid
flowchart TD
    A["IDLE"] -->|start_command| B["MOVING"]
    B -->|obstacle_detected| C["STOPPED"]
    B -->|destination_reached| A
    C -->|obstacle_cleared| B
    C -->|manual_reset| A

    B -->|sensor_fault| D["FAULT (missing transition)"]
    C -->|sensor_fault| D
    A -->|sensor_fault| D
```

**Design verification finding, illustrated by the diagram above**: The original design specified transitions for `start_command`, `obstacle_detected`, `destination_reached`, `obstacle_cleared`, and `manual_reset`, but no transition was specified for a `sensor_fault` event occurring in any state. This is a completeness defect caught by systematic state-machine verification — attempting to enumerate, for every defined state, the design's specified response to every event the system can generate (including fault/error events, not only nominal-path events) surfaces the gap. **Disposition**: Add an explicit `sensor_fault → FAULT` transition reachable from every operational state, with FAULT state behavior (e.g., commanded stop, operator alert) separately specified and traced to the corresponding failure-mode requirement.

### Design Reviews as the Primary Verification Mechanism

Design-phase verification is predominantly conducted through formal or semi-formal design review milestones, corresponding to the phase-gate structure introduced under Waterfall Lifecycle V&V Activities:

**Preliminary Design Review (PDR)**: Verifies the high-level/architectural design against system requirements — the review gate at which architecture-level traceability, interface consistency, and major technology/approach feasibility are formally checked before detailed design proceeds. A PDR that passes without adequate architectural verification passes risk downstream, since detailed design in every subsequent component will inherit any unaddressed architectural defect.

**Critical Design Review (CDR)**: Verifies the detailed design against both the requirements and the (by this point baselined) architecture — the review gate at which component-level algorithm correctness, state machine completeness, and detailed interface specifications are formally checked before implementation begins. CDR is generally the last point at which a design defect can be corrected without incurring implementation rework cost.

**Peer design walkthroughs**: Less formal, more frequent design verification occurring continuously during the design phase rather than only at PDR/CDR milestones — particularly valuable in iterative/Agile contexts (see Agile and Iterative Development V&V Integration) where formal milestone reviews occur less frequently or not at all, and design verification must instead be distributed across smaller, more frequent review events.

### Design-Phase Verification Techniques Comparison

| Technique | Catches | Typical Timing | Automation Potential |
| --- | --- | --- | --- |
| Architecture-to-requirements traceability | Missing or orphaned design elements | Continuous, culminating at PDR | High (tool-supported with structured requirements) |
| Interface consistency analysis | Type/unit/timing mismatches between components | PDR and ongoing | Moderate–high with formal interface definitions |
| State machine completeness/determinism check | Missing transitions, ambiguous behavior | CDR (component-level) | High for formally modeled state machines |
| Algorithm correctness walkthrough | Logic errors in specified algorithms | CDR | Low–moderate; largely manual for novel algorithms |
| Design-level static analysis (model-based) | Type errors, dimensional inconsistency, dead logic | Continuous during modeling | High, for tool-supported modeling environments |
| Formal design inspection | Broad defect classes, structured and documented | PDR/CDR | Low (inherently manual/human process) |

### Design-Phase Verification and Safety-Critical Rigor Allocation

Per the rigor-allocation principles covered under Integrity Levels and Rigor Allocation, design-phase verification activities scale with the criticality of the component being designed:

- **Highest integrity levels** (DAL A, ASIL D, PLe): Formal design inspection is generally mandatory with documented independence between designer and reviewer; state machine verification and interface consistency checks are typically supplemented with formal methods (model checking) rather than manual walkthrough alone, where feasible.
- **Lower integrity levels**: Peer walkthrough may substitute for formal inspection; automated static analysis on design models is applied where available, but manual formal inspection is often reserved for the highest-criticality subset of the design rather than applied uniformly.

This mirrors the general integrity-level rigor-scaling pattern: the *techniques available* for design verification are broadly the same across criticality levels, but the *mandatory subset* and *required independence* of those techniques increases with criticality.

### Example: Interface Consistency Defect Caught at PDR

**Scenario**: PDR for a robot's perception subsystem, which outputs detected-object coordinates to the motion-planning subsystem.

**Finding**: The perception subsystem's interface control document specifies object coordinates in the robot's local body frame, in millimeters, updated at 30Hz. The motion-planning subsystem's design document assumes input coordinates in the global map frame, in meters, and does not specify an expected update rate — implying (by omission) a synchronous, on-demand read rather than the 30Hz push model perception is designed to produce.

**Disposition**: This is a design-phase interface defect independent of either subsystem's internal correctness — each subsystem's detailed design may be entirely self-consistent while the pairing between them is not. **Resolution requires an explicit interface control document (ICD)** specifying: coordinate frame (with an explicit transform responsibility assigned to one subsystem), units, and update timing/synchronization model — agreed and baselined before either subsystem proceeds to detailed design, since discovering this mismatch during integration testing (rather than at PDR) would require rework to both subsystems' already-completed detailed designs and code.

### Related Topics

- The V-Model of Development and Verification
- Requirements-Phase Verification Activities
- Interface Control Documents and Cross-Component Consistency Verification
- State Machine and Formal Model Verification Techniques
- Phase-Gate Reviews (PDR, CDR) and Entry/Exit Criteria
- Integrity Levels and Rigor Allocation
- Static Analysis Techniques for Model-Based Design