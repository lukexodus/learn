## System Testing


### Definition and Scope

System testing is the test level at which the complete, fully integrated software system is evaluated as a single entity, in an environment intended to closely resemble the actual production/operational environment. Unlike unit testing (isolated components) or integration testing (interfaces between components), system testing treats the software as a black box with respect to internal structure and instead validates end-to-end behavior against the system's specified requirements — functional and non-functional alike.

**Refresher:** *Integration testing* validates that components correctly interoperate across their interfaces; system testing presumes integration is already complete and instead asks whether the resulting whole system correctly satisfies its specified requirements when operated as intended.

### Functional System Testing

Functional system testing validates that the complete system correctly implements its specified functional requirements — the "what" the system must do — typically derived using the same black-box test design techniques (equivalence partitioning, boundary value analysis, decision tables, state transition testing) applied earlier at unit or integration level, but now applied against the system's actual external interfaces (user interface, command interface, physical actuation) rather than an internal API.

**Refresher:** *Equivalence Partitioning*, *Boundary Value Analysis*, *Decision Table Testing*, and *State Transition Testing* are black-box test design techniques; at system level they are applied to the system's externally observable inputs and outputs (e.g., an operator command interface, a physical sensor input, a physical actuator response) rather than to an internal function signature.

#### Worked Example: End-to-End Functional Scenario

For a robotic delivery system, a system-level functional test case might specify: "Given the robot is in `IDLE` state with battery charge above the minimum operational threshold, when an operator issues a `deliver_to(location)` command with a valid, reachable location, the robot shall autonomously navigate to the location, and shall enter the `DELIVERED` state within the specified time bound." This test exercises the full system stack — command interface, path planning, perception, control, actuation, and state reporting — as a single end-to-end behavioral unit, without regard to which internal module implements which portion of the behavior.

### Non-Functional System Testing

System testing is also the primary test level at which **non-functional requirements** — quality attributes describing *how well* the system performs its functions, rather than *what* functions it performs — are validated, since these attributes are frequently only meaningfully measurable against the complete, integrated system operating in a realistic environment.

#### Performance Testing

Validates the system's responsiveness and resource consumption under specified operating conditions — response time, throughput, resource (CPU, memory, bandwidth) utilization — against specified performance requirements. In robotics, this includes control-loop latency, sensor-to-actuation pipeline latency, and message-passing throughput under nominal operating load.

#### Load and Stress Testing

- **Load testing**: validates system behavior under a specified expected operational load (e.g., a specified sensor data rate, a specified number of concurrent tracked obstacles), confirming the system meets its performance requirements at that load level.
- **Stress testing**: deliberately pushes the system beyond its specified operational limits (e.g., an abnormally high sensor data rate, simultaneous multi-fault injection) to observe failure behavior — the goal being to confirm the system fails gracefully (safe-state transition, graceful degradation) rather than catastrophically (crash, undefined behavior, unsafe actuation) when its specified limits are exceeded.

#### Reliability and Robustness Testing

Validates the system's ability to maintain correct operation over extended duration (reliability, often measured via extended **soak/endurance testing** to expose slow degradation such as memory leaks or resource exhaustion) and its ability to tolerate unexpected, malformed, or boundary-violating inputs without failure (robustness).

#### Security Testing

Validates the system's resistance to unauthorized access, data tampering, or denial-of-service conditions, particularly relevant for networked robotic systems with remote command interfaces or fleet-management connectivity.

#### Usability Testing

Validates that the system's operator-facing interfaces (command consoles, status displays, alert mechanisms) can be effectively and correctly used by their intended human operators — relevant to robotics systems with human-in-the-loop supervisory or teleoperation interfaces.

#### Recovery and Failover Testing

Validates the system's ability to correctly recover from a specified failure scenario (power interruption, communication loss, subsystem fault) and return to a known, safe, or fully operational state — directly relevant to robotics fault-tolerance requirements around safe-state transitions.

```mermaid
flowchart TD
    A["System Testing"] --> B["Functional System Testing"]
    A --> C["Non-Functional System Testing"]
    C --> D["Performance Testing"]
    C --> E["Load / Stress Testing"]
    C --> F["Reliability / Endurance Testing"]
    C --> G["Security Testing"]
    C --> H["Usability Testing"]
    C --> I["Recovery / Failover Testing"]
```

### Test Environment Considerations

System testing's validity depends on the fidelity of the test environment relative to the actual operational/production environment. For robotics systems specifically, this raises a spectrum of environment options:

- **Full simulation environment**: the complete system (or its software components) operates against a high-fidelity physics/sensor simulation rather than physical hardware — enabling rapid, repeatable, safe testing of scenarios (including hazardous or rare fault scenarios) difficult or unsafe to reproduce physically, at the cost of residual **simulation-to-reality (sim-to-real) gap** risk, where simulated fidelity does not perfectly match real-world physical/sensor behavior.
- **Hardware-in-the-loop (HIL) environment**: real hardware components (e.g., actual sensor or actuator hardware) are combined with simulated environmental stimuli, positioned between full simulation and full physical trials.
- **Physical testbed/proving-ground environment**: the complete physical system operates in a controlled but real physical environment (a robotics test facility or proving ground), providing the highest environmental fidelity at the highest cost, time investment, and safety-management overhead per test iteration.
- **Production-representative staging environment**: for non-robotic or fleet-management/backend software components, a staging environment configured to closely mirror actual production infrastructure and data characteristics.

**Refresher:** The *sim-to-real gap* refers to systematic behavioral differences between a system's performance in simulation and its performance in the real physical world, arising from simplifications or inaccuracies in the simulated physics, sensor noise models, or environmental conditions; it is a specific and significant validity concern for any robotics verification activity relying substantially on simulated test environments. [Inference: the magnitude of the sim-to-real gap is highly dependent on simulation fidelity and the specific physical phenomena involved, and cannot be generalized as a fixed quantity across all robotics applications.]

```mermaid
flowchart LR
    A["Full Simulation"] --> B["Hardware-in-the-Loop"]
    B --> C["Physical Testbed / Proving Ground"]
    A -.->|"increasing environmental fidelity"| B
    B -.->|"increasing environmental fidelity"| C
    A -.->|"increasing speed, repeatability, safety of iteration"| A
```

### System Test Design Basis

System test cases are most rigorously derived through explicit **requirements traceability**: each system-level requirement (functional or non-functional) is mapped to one or more system test cases specifically designed to demonstrate that requirement's satisfaction, typically documented in a **requirements traceability matrix (RTM)**. This traceability is particularly emphasized in regulated safety-critical domains (e.g., DO-178C, ISO 26262), where system testing evidence must be demonstrably linked back to specific certified requirements, and where any requirement lacking a corresponding system test case represents a documented verification gap requiring explicit resolution before certification.

### Advantages and Limitations

**Key Points:**

- The only test level at which many non-functional requirements (end-to-end performance, reliability under realistic load, full-system security posture) can be meaningfully validated, since these properties emerge from the complete integrated system's behavior rather than any individual component or interface.
- Provides the most externally meaningful correctness evidence prior to acceptance testing, since it validates the system as a whole against its actual specified requirements rather than internal structural properties.
- Defect localization is comparatively poor relative to unit and integration testing: a system-test failure could originate from any component or interface within the fully integrated system, often requiring substantial diagnostic effort to isolate a root cause.
- Execution cost and cycle time are typically the highest of any test level (full system setup, potentially including physical hardware or high-fidelity simulation), constraining how frequently the full system test suite can practically be executed relative to faster unit/integration suites.
- For robotics systems tested substantially via simulation, system test results carry residual sim-to-real gap risk; passing system tests in simulation does not by itself guarantee equivalent real-world performance, necessitating some combination of HIL and physical testbed validation to close this residual verification gap. [Inference: the specific extent of simulation reliance considered acceptable varies by safety criticality, regulatory context, and organizational risk tolerance.]

### Comparative Position Among Test Levels

| Test Level | Scope | Primary Defect Class Targeted |
| --- | --- | --- |
| Unit Testing | Individual function/class, isolated | Internal logic errors within a single unit |
| Integration Testing | Interfaces between components | Interaction/interface defects between real components |
| System Testing | Complete integrated system | End-to-end functional and non-functional requirement violations |
| Acceptance Testing | Complete system vs. stakeholder/user needs | Misalignment between delivered system and actual user/business need |

### Application to Robotics Systems

- **Mission-level scenario validation**: full end-to-end mission scenarios (multi-waypoint navigation, task execution under environmental variation) are validated at system-test level, exercising the complete perception-planning-control-actuation pipeline as an integrated whole.
- **Safety-case system-level evidence**: system testing provides a primary evidentiary layer for safety-case argumentation, particularly for hazard-mitigation requirements that can only be meaningfully demonstrated at the full-system level (e.g., "the complete system shall bring the robot to a safe stop within a specified distance upon obstacle detection," which depends on the integrated perception-to-actuation latency chain, not any single component in isolation).
- **Environmental condition coverage**: system testing across combinations of environmental conditions (lighting, terrain, weather, in simulation and/or physical testbed) validates robustness properties that cannot be meaningfully assessed at lower test levels, often informed by combinatorial/pairwise test design to manage the resulting condition-combination space.
- **Regulatory certification system testing**: for robotics systems subject to functional safety certification, system testing against a formally maintained requirements traceability matrix provides the auditable evidence base linking certified requirements to demonstrated system behavior.

**Related Topics:**

- Acceptance Testing and Stakeholder Requirements Validation
- Hardware-in-the-Loop and Simulation-Based Robotics Testing Environments
- Requirements Traceability Matrices for Certification Evidence
- Combinatorial/Pairwise Testing for Environmental Condition Coverage
- Performance, Load, and Stress Testing Methodologies
- Sim-to-Real Gap Characterization and Mitigation Strategies