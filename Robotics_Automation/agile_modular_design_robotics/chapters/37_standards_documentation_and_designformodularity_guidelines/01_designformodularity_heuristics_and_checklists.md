## Design-for-Modularity Heuristics and Checklists


### Overview

Design-for-modularity in robotics is the practice of structuring mechanical, electrical, and software subsystems so that individual modules can be developed, tested, replaced, and upgraded with minimal ripple effects on the rest of the system. Modularity is not a binary property but a spectrum, governed by how well a design minimizes coupling across module boundaries while maximizing cohesion within them. This reference covers the underlying heuristics and provides checklists applicable across the mechanical, electrical, and software domains of a robotic system.

### Foundational Heuristics

#### 1. High Cohesion, Low Coupling

**Key Points**

- A module should group functionality that changes together (high cohesion) and expose a minimal, stable interface to other modules (low coupling)
- In robotics, this applies across domains: a "sensor module" should encapsulate its own signal conditioning and calibration (cohesion) while exposing only a standardized data topic/API (low coupling) to consumers
- A common test: if changing an internal implementation detail (e.g., swapping a sensor's internal filtering algorithm) requires changes in other modules, coupling is too high

#### 2. Stable Interfaces, Volatile Implementations

Interfaces (mechanical mounting envelopes, electrical connector pinouts, software APIs/message schemas) should be designed to change far less frequently than the implementations behind them.

**Example**

A motor controller module might expose a stable interface (`set_velocity(rad_s)`, `get_position() -> rad`) while the internal implementation (PID vs. state-space control, specific motor driver IC) can be swapped without affecting consumers.

#### 3. Explicit Interface Contracts (ICDs)

Interface Control Documents formalize mechanical envelopes, electrical signal characteristics, and software message formats as version-controlled artifacts, preventing silent interface drift between modules developed by different teams or at different times.

#### 4. Physical/Functional Decomposition Alignment

**Key Points**

- Modules should be decomposed along boundaries that align both physical structure (what can be mechanically separated/replaced) and functional responsibility (what logical capability it provides)
- Misalignment (e.g., a single physical assembly serving two unrelated functions) tends to produce modules that must be replaced together even when only one function needs updating, defeating the purpose of modularity

#### 5. Minimize Shared Mutable State

In software/firmware modules, shared mutable state across module boundaries is a primary source of hidden coupling; modules should communicate through well-defined message-passing or service interfaces rather than directly reading/writing each other's internal state.

```mermaid
flowchart LR
    A[Module A: Internal State] -->|Stable published interface| C[Message Bus / API Layer]
    C -->|Stable subscribed interface| B[Module B: Internal State]
```

#### 6. Design for Replaceability, Not Just Extensibility

**Key Points**

- Extensibility (adding new capability without modifying existing code) is necessary but not sufficient; modularity in robotics also requires replaceability (swapping an entire module for an alternative implementation, e.g., a different sensor vendor) without breaking the rest of the system
- A useful test: could this module be entirely removed and replaced by a different team, using only the published interface, without needing access to the original implementation?

### Mechanical Design-for-Modularity Checklist

- [ ] Mounting interfaces use standardized bolt patterns/envelopes documented in an ICD, not ad-hoc dimensions
- [ ] Modules can be physically removed/replaced without disassembling unrelated subsystems
- [ ] Tolerances and fits are specified explicitly, not implied by a single reference CAD assembly
- [ ] Cable/connector routing is decoupled from the specific internal wiring of a module (standard connector types at module boundaries)
- [ ] Weight and center-of-mass budgets per module are documented, since swapping a module can affect overall system dynamics
- [ ] Fasteners and material choices are consistent across similar modules where feasible, reducing spare-parts and tooling variety

### Electrical Design-for-Modularity Checklist

- [ ] Power distribution uses standardized voltage rails and connector types across modules
- [ ] Each module has documented current draw limits and protection (fusing/current limiting) so one module's fault does not cascade
- [ ] Communication buses (e.g., CAN, I2C, Ethernet) use standardized addressing schemes that allow modules to be added/removed without bus-wide reconfiguration
- [ ] Signal-level interfaces (voltage levels, timing) are documented in the ICD, not inferred from a single reference schematic
- [ ] Grounding and EMI/EMC considerations are addressed per-module boundary, not only at full-system integration
- [ ] Connector keying prevents incorrect mating between physically similar but electrically incompatible modules

### Software/Firmware Design-for-Modularity Checklist

- [ ] Modules communicate through defined message schemas/APIs, not shared global state or direct memory access
- [ ] Each module can be built, tested, and versioned independently (independent CI pipelines/test suites)
- [ ] Message/API versioning strategy exists (e.g., semantic versioning of interface schemas) to manage breaking changes
- [ ] Hardware abstraction layers isolate hardware-specific code from higher-level logic, allowing hardware substitution with minimal changes above the abstraction boundary
- [ ] Configuration (calibration parameters, tuning constants) is externalized from code, allowing module behavior changes without recompilation
- [ ] Dependency injection or equivalent patterns are used so modules can be tested in isolation with mocked dependencies
- [ ] Logging/telemetry from each module is tagged with module identity, enabling isolated debugging without cross-module log noise

### Cross-Domain (System-Level) Checklist

- [ ] Every inter-module interface has a corresponding ICD entry under version control
- [ ] A documented process exists for proposing and reviewing interface changes (RFC-style review) before implementation
- [ ] Module boundaries are documented alongside their *rationale* (why this decomposition), not just the resulting interface, since rationale helps future engineers judge when the boundary should be revisited
- [ ] Each module has a defined "owner" (individual or subteam) accountable for its interface stability
- [ ] Integration tests exist that exercise inter-module interfaces directly, separate from unit tests of individual module internals
- [ ] A module can, in principle, be developed by a different team or vendor using only the published interface documentation — this is an explicit test for interface completeness

### Evaluating Existing Designs: A Modularity Scorecard

| Dimension | Low Modularity Signal | High Modularity Signal |
| --- | --- | --- |
| Interface stability | Interface changes frequently alongside implementation changes | Interface remains stable across multiple implementation revisions |
| Coupling | Module requires knowledge of another module's internals to function correctly | Module requires only the published interface |
| Replaceability | Swapping a module requires changes across multiple other modules | Swapping a module requires changes only at the interface boundary |
| Testability | Module cannot be tested without the full system present | Module can be tested in isolation via mocks/stubs |
| Documentation | Interface exists only implicitly in code/CAD | Interface is explicitly documented in a versioned ICD |

### Common Anti-Patterns

**Key Points**

- **God modules**: a single module accumulating unrelated responsibilities because it was convenient at the time, violating cohesion and making the module a de facto single point of failure for many unrelated features
- **Implicit interfaces**: relying on "read the source code" or "ask the original engineer" as the interface documentation, causing silent breakage when that engineer is unavailable
- **Premature micro-modularity**: over-decomposing into excessively fine-grained modules increases interface management overhead without corresponding benefit; modularity should track genuine independent-replaceability needs, not be maximized for its own sake [Inference — the correct granularity is context-dependent and there is no universal numeric threshold]
- **Interface drift without version control**: changing a message schema or connector pinout without updating the ICD or notifying downstream consumers

### SVG Diagram: Modularity Boundary Alignment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Physical/Functional Boundary Alignment (svg_diagram)</text>
<rect x="60" y="60" width="180" height="140" rx="8" fill="none" stroke="#4A90D9" stroke-width="2" />
<text x="150" y="50" text-anchor="middle" font-size="12">Well-Aligned Module</text>
<text x="150" y="90" text-anchor="middle" font-size="10">Physical boundary</text>
<text x="150" y="180" text-anchor="middle" font-size="10">= Functional boundary</text>
<rect x="480" y="60" width="80" height="140" rx="8" fill="none" stroke="#B94A4A" stroke-width="2" stroke-dasharray="5,3" />
<rect x="560" y="60" width="80" height="140" rx="8" fill="none" stroke="#B94A4A" stroke-width="2" stroke-dasharray="5,3" />
<line x1="520" y1="90" x2="600" y2="90" stroke="#B94A4A" stroke-width="2" />
<text x="560" y="50" text-anchor="middle" font-size="12">Misaligned Modules</text>
<text x="560" y="230" text-anchor="middle" font-size="10">Function spans two physical parts — cannot replace independently</text>
</svg>

**Related Topics**

- Interface Control Documents (ICDs) and change management
- Hardware abstraction layers and driver architecture patterns
- Semantic versioning strategies for robotics message schemas
- Modular test strategies: unit, integration, and hardware-in-the-loop testing
- System decomposition and architecture trade studies
- Managing dependencies between disciplines within a sprint