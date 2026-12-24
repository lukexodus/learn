## Waterfall and V Model Development


### Overview

The **Waterfall model** and the **V Model** are plan-driven, sequential software development process models. Both organize work into discrete phases with defined entry and exit criteria, formal documentation, and gated reviews. In robotics and automation, they remain widely used where requirements are stable, hardware lead times are long, and regulatory or safety certification (industrial machinery, medical robotics, automotive, aerospace) demands traceable evidence of verification.

**Key Points**

- Waterfall: phases execute in strict order; each phase produces artifacts consumed by the next.
- V Model: an extension of Waterfall that pairs every development phase with a corresponding verification or validation phase.
- Both favor upfront planning, documentation, and traceability over rapid iteration.
- Both are well suited to safety-critical embedded and robotic systems with fixed requirements, and poorly suited to volatile requirements.

---

### Part 1: Waterfall Model

#### Origins and Terminology

The sequential phase model is commonly attributed to Winston Royce's 1970 paper *Managing the Development of Large Software Systems*. Royce presented the linear flow as a starting point and argued that it was risky without feedback loops. The term "Waterfall" was applied later. The strictest interpretation, with no return to earlier phases, is largely a simplification; practical variants add limited feedback.

#### Phases

| Phase | Purpose | Primary Artifacts | Exit Criterion |
| --- | --- | --- | --- |
| Requirements Analysis | Capture what the system must do | Software Requirements Specification (SRS) | Requirements reviewed and baselined |
| System and Software Design | Define how the system will do it | Architecture document, interface specs, detailed design | Design review passed |
| Implementation | Write the code | Source code, build scripts, unit-level tests | Code complete, peer-reviewed |
| Integration and Testing | Combine components and verify behavior | Test plans, test reports, defect logs | Test exit criteria satisfied |
| Deployment | Release to the target environment | Release package, installation guide | Acceptance sign-off |
| Maintenance | Correct defects and adapt the system | Patches, change requests, updated docs | Ongoing |

#### Flow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="sans-serif" font-size="13">
<title>Waterfall Model Phases (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Waterfall Model Phases (svg_diagram)</text>
<rect x="20" y="50" width="190" height="44" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="115" y="77" text-anchor="middle">Requirements Analysis</text>
<rect x="130" y="112" width="190" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="225" y="139" text-anchor="middle">System and Software Design</text>
<rect x="240" y="174" width="190" height="44" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="335" y="201" text-anchor="middle">Implementation</text>
<rect x="350" y="236" width="190" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="445" y="263" text-anchor="middle">Integration and Testing</text>
<rect x="460" y="298" width="190" height="44" rx="6" fill="#f3e8ff" stroke="#6b21a8" />
<text x="555" y="325" text-anchor="middle">Deployment</text>
<rect x="570" y="360" width="170" height="44" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="655" y="387" text-anchor="middle">Maintenance</text>
<line x1="115" y1="94" x2="115" y2="134" stroke="#374151" stroke-width="2" />
<line x1="115" y1="134" x2="130" y2="134" stroke="#374151" stroke-width="2" />
<line x1="225" y1="156" x2="225" y2="196" stroke="#374151" stroke-width="2" />
<line x1="225" y1="196" x2="240" y2="196" stroke="#374151" stroke-width="2" />
<line x1="335" y1="218" x2="335" y2="258" stroke="#374151" stroke-width="2" />
<line x1="335" y1="258" x2="350" y2="258" stroke="#374151" stroke-width="2" />
<line x1="445" y1="280" x2="445" y2="320" stroke="#374151" stroke-width="2" />
<line x1="445" y1="320" x2="460" y2="320" stroke="#374151" stroke-width="2" />
<line x1="555" y1="342" x2="555" y2="382" stroke="#374151" stroke-width="2" />
<line x1="555" y1="382" x2="570" y2="382" stroke="#374151" stroke-width="2" />
</svg>

#### Phase Detail (Robotics and Automation Context)

**Requirements Analysis**

Requirements are elicited from stakeholders (operators, safety engineers, mechanical and electrical teams) and written as verifiable statements. For a robotic pick-and-place cell, typical requirements include:

- Functional: "The system shall pick parts from the conveyor at a rate of at least 40 picks per minute."
- Performance: "The end-effector positioning error shall not exceed 0.5 mm at the placement pose."
- Safety: "The controller shall enter a protective stop within 100 ms of a light-curtain interruption."
- Interface: "The controller shall communicate with the PLC over Modbus TCP."

Good requirements are atomic, unambiguous, testable, and uniquely identified (for example `REQ-SAF-004`) to enable traceability.

**System and Software Design**

Design is typically split into two levels:

- **High-level (architectural) design**: decomposition into subsystems such as perception, motion planning, motion control, safety supervisor, and HMI; definition of interfaces, threading and real-time model, and communication middleware.
- **Low-level (detailed) design**: class and module designs, state machines, data structures, algorithms, and timing budgets.

**Example**: A simplified state machine specification for a robot controller, written as a design artifact.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: start_cmd
    Homing --> Ready: home_complete
    Homing --> Fault: home_timeout
    Ready --> Running: run_cmd
    Running --> Ready: cycle_complete
    Running --> ProtectiveStop: safety_input_open
    ProtectiveStop --> Ready: reset_and_clear
    Running --> Fault: drive_error
    Fault --> Idle: acknowledge
```

**Implementation**

Developers translate the design into code, following coding standards (for example MISRA C/C++ or CERT guidelines in embedded contexts), performing peer review and static analysis, and writing unit-level tests.

**Example**: A minimal C++ fragment implementing part of the state machine above.

```cpp
#include <cstdint>

enum class State : std::uint8_t {
    Idle, Homing, Ready, Running, ProtectiveStop, Fault
};

enum class Event : std::uint8_t {
    StartCmd, HomeComplete, HomeTimeout, RunCmd,
    CycleComplete, SafetyInputOpen, ResetAndClear,
    DriveError, Acknowledge
};

State transition(State current, Event ev) {
    switch (current) {
        case State::Idle:
            if (ev == Event::StartCmd) return State::Homing;
            break;
        case State::Homing:
            if (ev == Event::HomeComplete) return State::Ready;
            if (ev == Event::HomeTimeout)  return State::Fault;
            break;
        case State::Ready:
            if (ev == Event::RunCmd) return State::Running;
            break;
        case State::Running:
            if (ev == Event::CycleComplete)   return State::Ready;
            if (ev == Event::SafetyInputOpen) return State::ProtectiveStop;
            if (ev == Event::DriveError)      return State::Fault;
            break;
        case State::ProtectiveStop:
            if (ev == Event::ResetAndClear) return State::Ready;
            break;
        case State::Fault:
            if (ev == Event::Acknowledge) return State::Idle;
            break;
    }
    return current; // Undefined transitions leave the state unchanged
}
```

**Integration and Testing**

Modules are combined and tested progressively: unit testing, integration testing (software-to-software, then software-to-hardware), system testing, and acceptance testing. In robotics this often includes Hardware-in-the-Loop (HIL) and simulation-based testing before commissioning on physical equipment.

**Deployment and Maintenance**

Deployment covers installation, commissioning, operator training, and handover. Maintenance covers corrective (bug fixes), adaptive (environment changes), perfective (enhancements), and preventive activities. Maintenance often consumes the majority of total lifecycle cost.

#### Variants of Waterfall

- **Classic (pure) Waterfall**: no backward flow between phases.
- **Waterfall with feedback (Royce's model)**: permits return to the immediately preceding phase when defects are discovered.
- **Sashimi (overlapping) Waterfall**: adjacent phases overlap to reduce idle time and delay.
- **Waterfall with subprojects**: after architecture, subsystems proceed in parallel through implementation, then converge at integration.

#### Advantages and Disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Simple, easy to understand and manage | Late discovery of requirement or design flaws |
| Clear milestones and deliverables | Working software appears only late in the lifecycle |
| Strong documentation and traceability | Poor accommodation of changing requirements |
| Predictable schedule and cost when requirements are stable | Testing is deferred until after implementation |
| Suits regulated environments | Customer feedback arrives late |

---

### Part 2: V Model Development

#### Concept

The **V Model** (also called the Verification and Validation model) bends the Waterfall sequence upward after the implementation phase, forming a "V" shape. The left arm represents decomposition and specification (going from abstract to concrete); the right arm represents integration and verification (going from concrete to abstract). Each left-arm phase is paired with a right-arm test phase that verifies the artifacts of its counterpart. Test planning for each right-arm level begins during the corresponding left-arm phase.

The V Model is codified in standards and guidance such as the German V-Modell XT, and it is the reference lifecycle shape in ISO 26262 (automotive functional safety), and in the process structure used with IEC 61508 and DO-178C (details and terminology vary by standard and edition).

**Key Points**

- **Verification** answers "Are we building the product right?" (conformance to specification).
- **Validation** answers "Are we building the right product?" (fitness for stakeholder needs).
- Horizontal pairing links each specification level to its test level.

#### V Model Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" font-family="sans-serif" font-size="12">
<title>V Model Verification and Validation Pairing (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">V Model Verification and Validation Pairing (svg_diagram)</text>
<rect x="20" y="50" width="190" height="42" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="115" y="76" text-anchor="middle">Requirements Analysis</text>
<rect x="80" y="130" width="190" height="42" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="175" y="156" text-anchor="middle">System Design</text>
<rect x="140" y="210" width="190" height="42" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="235" y="236" text-anchor="middle">Architectural Design</text>
<rect x="200" y="290" width="190" height="42" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="295" y="316" text-anchor="middle">Module Design</text>
<rect x="305" y="380" width="190" height="42" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="400" y="406" text-anchor="middle">Implementation (Coding)</text>
<rect x="410" y="290" width="190" height="42" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="505" y="316" text-anchor="middle">Unit Testing</text>
<rect x="470" y="210" width="190" height="42" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="565" y="236" text-anchor="middle">Integration Testing</text>
<rect x="530" y="130" width="190" height="42" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="625" y="156" text-anchor="middle">System Testing</text>
<rect x="590" y="50" width="190" height="42" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="685" y="76" text-anchor="middle">Acceptance Testing</text>
<line x1="115" y1="92" x2="175" y2="130" stroke="#374151" stroke-width="2" />
<line x1="175" y1="172" x2="235" y2="210" stroke="#374151" stroke-width="2" />
<line x1="235" y1="252" x2="295" y2="290" stroke="#374151" stroke-width="2" />
<line x1="295" y1="332" x2="400" y2="380" stroke="#374151" stroke-width="2" />
<line x1="400" y1="380" x2="505" y2="332" stroke="#374151" stroke-width="2" />
<line x1="505" y1="290" x2="565" y2="252" stroke="#374151" stroke-width="2" />
<line x1="565" y1="210" x2="625" y2="172" stroke="#374151" stroke-width="2" />
<line x1="625" y1="130" x2="685" y2="92" stroke="#374151" stroke-width="2" />
<line x1="210" y1="71" x2="590" y2="71" stroke="#9ca3af" stroke-dasharray="6,4" />
<line x1="270" y1="151" x2="530" y2="151" stroke="#9ca3af" stroke-dasharray="6,4" />
<line x1="330" y1="231" x2="470" y2="231" stroke="#9ca3af" stroke-dasharray="6,4" />
<line x1="390" y1="311" x2="410" y2="311" stroke="#9ca3af" stroke-dasharray="6,4" />
</svg>

The dashed horizontal lines show the pairing between each specification level and the test level that verifies or validates it.

#### Phase Pairing

| Left Arm (Specification) | Right Arm (Testing) | What the Test Level Checks |
| --- | --- | --- |
| Requirements Analysis (user and stakeholder requirements) | Acceptance Testing | System satisfies operational needs in the target environment (validation) |
| System Design (system requirements and architecture) | System Testing | Complete integrated system meets system-level requirements |
| Architectural Design (subsystem and interface design) | Integration Testing | Interfaces and interactions between modules behave per design |
| Module Design (detailed design) | Unit Testing | Each unit behaves per its detailed design |
| Implementation | (base of the V) | Code is produced and statically analyzed |

#### Test Level Detail (Robotics and Automation Context)

**Unit Testing**

Verifies individual functions or classes in isolation, using mocks or stubs for hardware dependencies.

**Example**: A unit test for the state machine `transition` function shown earlier (using Catch2-style syntax).

```cpp
#include <catch2/catch_test_macros.hpp>

TEST_CASE("Running state reacts to safety input", "[state_machine]") {
    REQUIRE(transition(State::Running, Event::SafetyInputOpen)
            == State::ProtectiveStop);
}

TEST_CASE("Undefined transitions preserve state", "[state_machine]") {
    REQUIRE(transition(State::Idle, Event::RunCmd) == State::Idle);
}

TEST_CASE("Protective stop requires explicit reset", "[state_machine]") {
    REQUIRE(transition(State::ProtectiveStop, Event::CycleComplete)
            == State::ProtectiveStop);
    REQUIRE(transition(State::ProtectiveStop, Event::ResetAndClear)
            == State::Ready);
}
```

**Integration Testing**

Verifies that modules work together: for example, that the motion planner's trajectory output is correctly consumed by the motion controller, or that the safety supervisor's stop signal propagates to the drive interface within the specified latency. Common strategies include:

- **Big-bang**: all modules integrated at once (high risk, hard to localize faults).
- **Top-down**: high-level modules first, using stubs for lower levels.
- **Bottom-up**: low-level modules first, using drivers for higher levels.
- **Sandwich (hybrid)**: top-down and bottom-up combined.

**System Testing**

Verifies the complete integrated system against system requirements. In robotics, this often uses Software-in-the-Loop (SIL) and Hardware-in-the-Loop (HIL) setups where a simulator stands in for physical plant dynamics.

**Acceptance Testing**

Validates the system against stakeholder needs. Typical forms are Factory Acceptance Testing (FAT) at the supplier site and Site Acceptance Testing (SAT) after installation at the customer site.

#### Traceability

A central V Model practice is bidirectional traceability between requirements, design elements, code, and tests. A traceability matrix documents these links and exposes untested requirements and orphan tests.

| Requirement ID | Design Element | Code Module | Test Case | Test Level | Status |
| --- | --- | --- | --- | --- | --- |
| REQ-SAF-004 | SafetySupervisor.stopLogic | `safety_supervisor.cpp` | TC-UNIT-031 | Unit | Passed |
| REQ-SAF-004 | SafetySupervisor to DriveIF | `drive_interface.cpp` | TC-INT-012 | Integration | Passed |
| REQ-SAF-004 | Whole system | n/a | TC-SYS-007 | System | Passed |
| REQ-PERF-002 | MotionController.trajectory | `motion_ctrl.cpp` | TC-SYS-015 | System | In progress |

**Example**: A small script that checks a traceability matrix for requirements lacking any test coverage.

```python
import csv
from collections import defaultdict

def find_untested(matrix_path: str) -> list[str]:
    tests_by_req = defaultdict(set)
    all_reqs = set()

    with open(matrix_path, newline="") as f:
        for row in csv.DictReader(f):
            req = row["requirement_id"]
            all_reqs.add(req)
            if row["test_case"]:
                tests_by_req[req].add(row["test_case"])

    return sorted(r for r in all_reqs if not tests_by_req[r])

if __name__ == "__main__":
    for req in find_untested("traceability.csv"):
        print(f"UNTESTED: {req}")
```

**Output**

```plaintext
UNTESTED: REQ-PERF-009
UNTESTED: REQ-HMI-003
```

#### Variants of the V Model

- **Classic V Model**: as described above.
- **W Model (double-V)**: adds a parallel test-development V alongside the development V, so that test design and review are explicit activities on every left-arm artifact.
- **Extended V for systems engineering**: adds system-of-systems and hardware/software co-design levels, common in mechatronic and robotic products.
- **V-Modell XT**: a German public-sector process framework that tailors the V structure with roles, products, and activities.

#### Advantages and Disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Test planning starts early, reducing late surprises | Still rigid and sequential; poor with changing requirements |
| Explicit verification and validation at every level | No working software until late in the right arm |
| Strong traceability supports certification | Heavy documentation overhead |
| Clear role and responsibility mapping | Limited handling of parallel or iterative work |
| Well suited to safety-critical systems | Defects found on the right arm are costly to fix on the left |

---

### Comparison: Waterfall vs V Model

| Dimension | Waterfall | V Model |
| --- | --- | --- |
| Structure | Linear sequence of phases | Sequence bent into a V with paired test levels |
| Testing emphasis | Single testing phase after implementation | Test level defined for each specification level |
| Test planning timing | Typically after coding | Begins alongside the paired specification phase |
| Traceability | Optional or informal | Central and formalized |
| Change tolerance | Low | Low (slightly better defect localization) |
| Typical domains | Small, well-understood projects | Safety-critical, regulated systems |
| Feedback | Limited, phase-to-phase | Feedback via test-to-specification pairing |

### When to Choose Each Model

Choose a sequential model when most of the following hold:

- Requirements are stable, well understood, and unlikely to change.
- The product is safety-critical or subject to certification with mandated evidence.
- Hardware development runs in parallel with long lead times, forcing early interface freezes.
- Contractual arrangements require fixed scope, cost, and formal milestone acceptance.
- The technology is mature and the team has done similar work before.

Prefer an iterative or agile approach when requirements are uncertain, the algorithms are experimental (for example, learned perception), or rapid stakeholder feedback is essential. Hybrid approaches, such as agile development within V Model verification gates, are common in practice and are recognized in guidance for regulated domains.

### Practical Guidance for Robotics and Automation

- **Freeze interfaces early**: mechanical, electrical, and software teams share interface control documents (ICDs); changes after baseline should follow formal change control.
- **Plan simulation early**: build the simulator or HIL rig during the design phases so it is available when integration begins.
- **Separate safety functions**: isolate safety-rated logic (safety PLC, safety-rated monitored stop) from non-safety application code to limit the scope of the most rigorous verification.
- **Automate regression tests**: continuous integration for unit and simulated system tests reduces the cost of late changes, even inside a plan-driven process.
- **Define entry and exit criteria per phase**: for example, "design review closed with no open critical findings" or "100% of safety requirements traced to at least one passed test."
- **Track metrics**: requirement volatility, defect detection phase, test coverage per requirement, and review effectiveness help identify where the process is leaking defects.

### Common Pitfalls

- Treating requirements as complete when they are ambiguous or untestable.
- Deferring integration until the end, leaving interface defects to surface just before delivery.
- Writing tests only from code rather than from the specification, which validates the implementation instead of the requirement.
- Letting documentation drift from the implemented system.
- Confusing verification with validation: passing all system tests does not by itself prove the product meets the operational need.

**Conclusion**

Waterfall provides a simple, milestone-driven structure suited to stable, well-understood projects, while the V Model strengthens it by binding each specification level to a corresponding test level with early test planning and formal traceability. In robotics and automation, both are valuable where safety, certification, and long hardware lead times dominate, and less effective where requirements or algorithms are expected to evolve. Behavior of a given process in practice varies with team discipline, domain standards, and how change control is applied.

**Related Topics**

- Iterative and Incremental Development Models
- Spiral Model and Risk-Driven Development
- Agile Methodologies (Scrum, Kanban, XP) in Embedded Systems
- Hybrid Plan-Driven and Agile Approaches
- Requirements Engineering and Traceability Management
- Hardware-in-the-Loop and Software-in-the-Loop Testing
- Functional Safety Standards (ISO 26262, IEC 61508, ISO 13849)
- Configuration Management and Change Control
- Continuous Integration for Robotics Software
- Model-Based Systems Engineering (MBSE)