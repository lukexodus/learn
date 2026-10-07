## Principles of Clean Interface Design


### Overview

An interface is the point of contact through which one module exposes its capabilities to, and accepts inputs from, the rest of a system, while concealing its internal implementation. Clean interface design is the practical discipline of constructing these boundaries so that they achieve low coupling and high cohesion, as established under defining modularity: coupling, cohesion, and abstraction, while remaining stable, predictable, and easy to use correctly. This topic distills the concrete principles that guide good interface design across mechanical, electrical, and control/software boundaries in modular robotic systems.

### Core Principles

#### 1. Minimality

- An interface should expose the smallest set of inputs, outputs, and parameters necessary to fulfill its purpose — no more
- Every additional exposed parameter or signal increases coupling, since consumers of the interface may come to depend on details that were never meant to be a stable part of the contract
- In robotic module design, this means a joint module's command interface should expose {position, velocity, torque} setpoints as needed for its control mode, not internal implementation details like raw PWM duty cycle or motor phase currents

#### 2. Stability

- An interface, once published and depended upon by other modules, should change as rarely as possible; internal implementation is free to change, but the interface contract should not
- This directly reflects Parnas's information hiding principle (see modularity in the broader history of engineering design theory): decompose around what is likely to change, and place that behind the interface, so the interface itself remains stable even as implementation evolves
- Interface versioning schemes (explicit version numbers or negotiated capability sets) should be used when a breaking change is unavoidable, rather than silently altering behavior under an existing interface name

#### 3. Explicitness Over Implicit Assumptions

- An interface's behavior should be fully specified by its declared contract, not by undocumented assumptions about timing, ordering, or internal state that a consumer must discover through inspection or trial and error
- Explicit contracts include: units of measurement (SI units strongly preferred to avoid ambiguity), valid ranges, timing/latency guarantees (see real-time control loop design considerations), and error/fault reporting behavior
- Implicit assumptions are a major source of high coupling: if module B only works correctly with module A because of an undocumented behavior of A, replacing A with any other technically-compliant module breaks B

#### 4. Symmetry and Consistency

- Interfaces across similar module types should follow the same naming, unit, and structural conventions, so a consumer's knowledge of one module's interface transfers to others
- Inconsistent interfaces (e.g., one joint module reporting angles in degrees, another in radians) create integration errors and undermine the reuse benefits of modularity, discussed under benefits of modularity: reuse, scalability, maintainability

#### 5. Fail-Safe and Observable Behavior

- An interface should make failure states explicit and observable rather than allowing a module to fail silently or return misleading data
- This connects to the fault isolation principle discussed under sensor and actuator selection criteria for modular systems: a clean interface reports fault/error flags as a first-class part of its contract, not as an afterthought

#### 6. Separation of Concerns

- An interface should correspond to one coherent responsibility (high cohesion); interfaces that bundle unrelated concerns (e.g., a single interface handling both joint control and unrelated diagnostic logging for other modules) violate this principle and increase coupling unnecessarily
- This principle is the interface-design expression of the cohesion concept: a well-designed interface is the external face of a highly cohesive module

### Interface Layers in Robotic Modules

Clean interface design applies at each abstraction level identified under defining modularity: coupling, cohesion, and abstraction:

| Layer | Interface Element | Clean Design Application |
| --- | --- | --- |
| Mechanical | Mounting pattern, shaft coupling | Standardized bolt circle, consistent orientation convention |
| Electrical | Power/signal connector | Consistent voltage/current rating, unambiguous pinout |
| Command/Control | Setpoint schema | Explicit units, valid ranges, declared control mode |
| Behavioral/Capability | Metadata declaration | Self-describing capability (DOF, limits, type) |

### Interface Design Process (svg_diagram)

```mermaid
flowchart TB
    A[Identify Module's Core Responsibility] --> B[Define Minimal Required Inputs/Outputs]
    B --> C[Specify Units, Ranges, Timing Explicitly]
    C --> D[Define Fault/Error Reporting Contract]
    D --> E[Check Consistency with Sibling Module Interfaces]
    E --> F[Publish Interface as Stable Contract]
    F --> G{Breaking Change Needed Later?}
    G -- Yes --> H[Introduce Versioned Interface, Do Not Mutate Existing Contract]
    G -- No --> F
```

**Example**

```plaintext
Poorly designed joint module interface:
  set_motor(pwm_duty: int)   // implementation-specific,
                              // no units, no fault reporting
  get_raw_adc() -> int        // exposes internal sensor
                              // implementation directly

Cleanly designed joint module interface:
  set_position(angle_rad: float, max_torque_nm: float)
  get_state() -> {
      position_rad: float,
      velocity_rad_s: float,
      torque_nm: float,
      fault_flags: uint8
  }

The clean version specifies explicit SI units, hides the
internal PWM/ADC implementation entirely, and makes fault
state a first-class, always-available part of the contract.
Any actuator technology (electric, pneumatic) can implement
this same interface without exposing which one it is.
```

#### Key Points

- Clean interface design operationalizes the abstract goals of low coupling and high cohesion into concrete, actionable principles: minimality, stability, explicitness, consistency, fail-safe observability, and separation of concerns
- Interface stability, once a contract is published and depended upon, should be preserved through versioning rather than silent mutation, directly applying Parnas's information hiding principle
- Explicit units, ranges, and timing guarantees eliminate a major class of integration errors caused by undocumented, implicit assumptions between modules
- Fault and error reporting should be a first-class, always-present part of an interface's contract, not an optional addition, since this is what enables the fault isolation benefits of modularity
- Consistency across sibling module interfaces (same units, same naming conventions, same structural patterns) is what allows the reuse and interchangeability benefits of modularity to actually materialize in practice, rather than being undermined by integration friction

### Common Interface Design Anti-Patterns

| Anti-Pattern | Problem | Clean Alternative |
| --- | --- | --- |
| Exposing internal implementation details (raw ADC values, PWM duty cycle) | High coupling, breaks abstraction | Expose physically meaningful quantities (position, torque) in SI units |
| Undocumented timing assumptions | Fragile integration, hard-to-diagnose failures | Explicit timing contract (update rate, max latency) |
| Silent failure / no fault reporting | Faults propagate undetected | Explicit, always-present fault/error flags |
| Inconsistent units/conventions across similar modules | Integration errors, wasted verification effort | Enforced convention (e.g., SI units) across all module interfaces |
| Mutating a published interface's behavior | Breaks dependent modules unexpectedly | Explicit interface versioning for breaking changes |

**Next Steps**

- Interface versioning and backward-compatibility strategies for evolving robotic systems
- API design patterns adapted from software engineering to hardware/firmware interfaces
- Formal interface contract specification languages (e.g., interface description languages)
- Fault reporting and diagnostic standards for modular robotic module interfaces
- Case studies of interface design failures and their downstream integration costs