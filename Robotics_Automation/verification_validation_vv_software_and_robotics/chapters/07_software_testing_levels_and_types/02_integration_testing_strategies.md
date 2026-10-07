## Integration Testing Strategies


### Definition and Scope

Integration testing is the test level positioned between unit testing and system testing, targeting defects that arise specifically from the interaction between two or more units, modules, or components that individually pass their own unit tests. Its defining concern is the **interface**: data formats, calling conventions, timing assumptions, shared state, and communication protocols between components — precisely the class of assumptions that unit-level test doubles, by construction, cannot validate against a component's actual real behavior.

**Refresher:** *Unit testing* isolates a single component using test doubles in place of its dependencies; integration testing replaces some or all of those test doubles with the real dependent components, deliberately reintroducing inter-component interaction as the object of verification.

### Integration Strategy Selection

The central design decision in integration testing is the **order** in which components are combined and tested — this choice determines what test infrastructure (stubs/drivers) must be built, how early defects are detected, and how integration effort is distributed across a project schedule.

#### Big Bang Integration

All components are combined simultaneously into the complete system, which is then tested as a whole with no incremental integration steps.

**Key Points:**

- Requires minimal integration-specific test infrastructure (no stubs or drivers needed), since all real components are present simultaneously.
- Defect localization is severely impaired: a failure could originate from any of the many newly combined interfaces, making root-cause identification substantially more effortful than with incremental strategies.
- Delays defect discovery to a late project stage, when all components happen to be simultaneously ready — a scheduling risk if any single component's completion is delayed.
- Generally considered suitable only for small systems with few components/interfaces, where the defect-localization and scheduling risks are proportionally limited.

#### Top-Down Integration

Integration proceeds starting from the top of the system's control hierarchy (e.g., a high-level mission-planning module) downward, incrementally adding lower-level modules. Lower-level modules not yet integrated are represented by **stubs** (simplified substitutes returning canned responses).

```mermaid
flowchart TD
    A["Mission Planner - real, tested first"] --> B["Stub: Path Planning Module"]
    A --> C["Stub: Perception Module"]
    B -.->|"later replaced by"| B2["Real: Path Planning Module"]
    C -.->|"later replaced by"| C2["Real: Perception Module"]
```

**Key Points:**

- Enables early validation of high-level control/decision logic and overall system architecture, since the top-level control flow is exercised from the earliest integration steps.
- Requires developing and maintaining stubs for all not-yet-integrated lower-level modules, adding test-infrastructure development cost.
- Lower-level modules (often containing detailed algorithmic logic, such as low-level motor control or sensor-processing code) are integrated and thus validated at the interface level relatively late in the sequence.

#### Bottom-Up Integration

Integration proceeds starting from the lowest-level modules (e.g., individual sensor drivers, actuator interfaces) upward, incrementally combining them into higher-level modules. Higher-level modules not yet integrated are represented by **drivers** (test harnesses that invoke the lower-level module under test and capture its results, substituting for the not-yet-present calling module).

```mermaid
flowchart TD
    D["Driver - test harness"] --> E["Real: Motor Controller Module"]
    F["Driver - test harness"] --> G["Real: Sensor Driver Module"]
    E --> H["Real: Actuation Subsystem"]
    G --> H
    H --> I["Stub replaced by real: Mission Planner - integrated later"]
```

**Key Points:**

- Enables early, thorough validation of foundational low-level modules (device drivers, hardware interface layers) — particularly valuable in robotics, where low-level hardware-interfacing defects are often costly to diagnose once obscured by higher-level system behavior.
- Requires developing and maintaining driver harnesses for all not-yet-integrated higher-level modules.
- Overall system-level behavior and high-level control logic are validated relatively late in the sequence, delaying discovery of high-level architectural or control-flow defects.

#### Sandwich (Hybrid) Integration

Combines top-down and bottom-up strategies simultaneously: high-level modules are integrated top-down while low-level modules are integrated bottom-up, with both approaches meeting at a middle layer. This aims to capture the early-validation benefits of both strategies — early high-level control-flow validation and early low-level hardware-interface validation — at the cost of requiring both stub and driver infrastructure simultaneously, and requiring careful coordination of the meeting-point integration step where both integration fronts converge.

#### Risk-Based (Critical-Path) Integration

Rather than following a purely structural (top-down/bottom-up) order, integration sequencing is instead prioritized according to risk assessment: interfaces judged most architecturally complex, most safety-critical, or most likely to contain defects are integrated and tested first, regardless of their position in the structural hierarchy. This strategy is particularly relevant in safety-critical robotics development, where the interface between, for example, a perception module and a safety-interlock module may warrant earlier integration-test attention than a comparatively low-risk logging or telemetry interface, irrespective of either module's position in the top-down/bottom-up structural ordering.

### Comparative Summary of Integration Strategies

| Strategy | Test Infrastructure Needed | Early Validation Focus | Defect Localization |
| --- | --- | --- | --- |
| Big Bang | None | None (all at once) | Poor |
| Top-Down | Stubs for lower modules | High-level control/architecture | Moderate |
| Bottom-Up | Drivers for higher modules | Low-level hardware interfaces | Moderate |
| Sandwich/Hybrid | Both stubs and drivers | Both high- and low-level | Good, with meeting-point complexity |
| Risk-Based | Varies (stubs/drivers as needed per sequence) | Highest-risk interfaces first | Good for prioritized interfaces |

### Interface-Focused Test Design

Integration testing specifically targets defect classes that are, by construction, invisible to unit testing:

- **Data format/type mismatches**: a producing component emits a data structure or encoding the consuming component does not correctly interpret (e.g., differing endianness, unit-of-measurement mismatches such as radians vs. degrees between a perception module and a control module).
- **Timing and ordering assumptions**: a component assumes data arrives at a certain rate or in a certain order relative to another component's output, an assumption that unit-level stubs (which return canned values instantaneously and deterministically) cannot expose.
- **Shared/global state conflicts**: two components' independent assumptions about shared state (e.g., a shared configuration store or shared memory buffer) that conflict only when both components are genuinely present and executing concurrently.
- **Error/exception propagation across interfaces**: whether a failure condition raised by one component is correctly recognized, handled, or propagated by the consuming component — unit-level stubs typically only simulate nominal or a small set of explicitly chosen error responses, potentially missing genuine error-propagation behavior.

**Refresher:** *Data Flow Testing*, a white-box technique tracking variable definition-to-use chains, generalizes naturally to the integration level as **interface data flow testing** — tracking a data value's definition in one component through to its use in another, across the module boundary.

### Worked Example: Perception-to-Planning Interface Integration Test

Consider integrating a perception module (publishing an occupancy grid message) with a path-planning module (consuming that message) in a robotic navigation stack.

| Integration Test Case | Focus | Verifies |
| --- | --- | --- |
| IT1 | Nominal occupancy grid at expected rate | Planning module produces a valid path given real (not stubbed) perception output |
| IT2 | Perception publishes at reduced rate (simulated degraded sensor) | Planning module's timeout/staleness-handling logic against real message timing behavior |
| IT3 | Perception publishes a grid with boundary-adjacent dimensions | Planning module correctly handles real message field values at the interface's specified boundary, not merely a stub's chosen boundary value |
| IT4 | Perception module restarts mid-operation (real restart behavior) | Planning module correctly handles a genuine reconnection/resynchronization sequence, which a stub cannot realistically simulate |

IT4 in particular illustrates a defect class integration testing is specifically positioned to catch: a unit test's stub might return "no message received" cleanly, whereas the real perception module's actual restart behavior (partial messages, brief invalid states during reinitialization) may reveal planning-module defects invisible to the idealized stub.

### Interface Contract Considerations

Integration testing effectiveness benefits substantially from an explicit **interface contract** — a specification of exactly what each interface guarantees (message format, valid value ranges, timing/rate guarantees, error conditions) — since integration test cases are most systematically derivable directly from such a contract, in the same manner black-box unit test cases are derived from a function's specification. Where no explicit interface contract exists, integration test design instead relies on inferred or reverse-engineered assumptions about interface behavior, increasing the risk of both false confidence (missing an actual contract violation) and wasted effort (testing behavior outside the interface's actual intended scope). [Inference: the prevalence and rigor of explicit interface contracts varies substantially by organizational engineering practice and toolchain.]

### Advantages and Limitations

**Key Points:**

- Directly targets the specific defect class — interaction and interface defects — that unit testing's isolation-by-design cannot detect, making it a necessary complement rather than a redundant repetition of unit-level verification.
- Strategy selection (top-down, bottom-up, sandwich, risk-based) directly determines which architectural risks are addressed earliest, making this choice a genuine project-risk-management decision rather than a purely technical/procedural one.
- Requires nontrivial test infrastructure investment (stubs, drivers, or both) proportional to the chosen strategy and the system's architectural depth, representing a real cost that must be weighed against the earlier-defect-detection benefit.
- Does not, by itself, validate complete end-to-end system behavior against overall requirements — that validation is the province of system and acceptance testing; integration testing validates that components correctly interoperate, which is necessary but not sufficient for overall system correctness.
- Integration test results are only as trustworthy as the fidelity of the "real" components being integrated at each step; if a supposedly "real" component is itself still under active development and contains its own defects, an integration test failure may reflect that component's own incompleteness rather than a genuine interface-interaction defect, requiring careful triage to distinguish the two.

### Application to Robotics Systems

- **Perception-planning-control pipeline integration**: the sequential data-dependency chain characteristic of most robotics architectures (perception → planning → control) makes integration strategy selection directly consequential — top-down integration from control downward, bottom-up from sensor drivers upward, or risk-based prioritization of the most safety-critical interface (often the planning-to-control boundary, where an incorrect command could directly affect physical actuation).
- **Hardware-in-the-loop (HIL) integration**: a specialized robotics integration testing configuration in which software components are integrated with real or high-fidelity simulated hardware interfaces, positioned between pure software integration testing and full physical-system testing, allowing interface-timing and signal-level integration defects to be caught before committing to full physical system trials.
- **Multi-vendor/multi-team component integration**: robotics systems frequently integrate components developed by different teams or sourced from different vendors (e.g., a third-party sensor driver, an in-house planning stack); risk-based integration strategy is particularly valuable here to prioritize early testing of the highest-uncertainty interfaces, such as a newly integrated third-party component with limited prior integration history.
- **Communication middleware interface validation**: integration testing of publish-subscribe or message-passing middleware interfaces validates real message serialization, transport timing, and delivery-guarantee behavior that unit-level message-format tests (validating serialization/deserialization functions in isolation) cannot fully exercise.

**Related Topics:**

- Hardware-in-the-Loop (HIL) Testing for Robotics Integration
- Interface Contract Specification and Contract-Based Test Design
- Data Flow Testing Extended to Cross-Module Interfaces
- System Testing and End-to-End Requirements Validation
- Risk-Based Test Prioritization Strategies
- Continuous Integration Pipeline Design for Incremental Integration Testing