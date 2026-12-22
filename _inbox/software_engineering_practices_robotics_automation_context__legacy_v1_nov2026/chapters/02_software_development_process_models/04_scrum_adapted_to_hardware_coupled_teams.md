## Scrum Adapted to Hardware Coupled Teams


### Overview

**Scrum** is an Agile framework in which a cross-functional team delivers a potentially releasable product increment in fixed-length iterations called **Sprints**, using three accountabilities (Product Owner, Scrum Master, Developers), five events (Sprint, Sprint Planning, Daily Scrum, Sprint Review, Sprint Retrospective), and three artifacts (Product Backlog, Sprint Backlog, Increment), each with a commitment (Product Goal, Sprint Goal, Definition of Done), as defined in the Scrum Guide (2020 edition).

A **hardware-coupled team** is a team whose software deliverables depend on physical artifacts: mechanical assemblies, PCBs, sensors, actuators, drives, PLCs, or complete robotic cells. Unlike pure software, the underlying hardware has long lead times, high change costs, limited availability, and irreversible failure modes. Unmodified Scrum assumes that an increment can be built, tested, and released every Sprint, which is often impossible when a fabricated part takes six weeks to arrive.

Adapting Scrum to this context means preserving its core mechanics (time-boxing, inspection, adaptation, transparency) while adding practices that decouple software progress from hardware availability: simulation, hardware abstraction, staged test environments, interface contracts, and synchronized cross-discipline cadences.

**Key Points**

- The Scrum Guide does not prohibit tailoring practices; it requires that the framework's events, accountabilities, and artifacts remain intact for the result to be called Scrum.
- The central adaptation problem is the mismatch between software cadence (days) and hardware cadence (weeks to months).
- Effective adaptations decouple software from hardware via abstraction and simulation, and re-couple them at planned integration points.
- "Done" in a hardware-coupled team is layered: done in simulation, done on the bench, done on the integrated system, done in the field.
- Safety-critical work generally requires Scrum to be combined with formal verification gates. The degree of permissible Agile adoption varies by standard and certifying body.

---

### Scrum Recap

#### Accountabilities

| Accountability | Responsibility | Hardware-Coupled Consideration |
| --- | --- | --- |
| Product Owner | Maximizes product value; owns and orders the Product Backlog | Must balance software, electrical, and mechanical priorities and understand hardware lead times |
| Scrum Master | Ensures Scrum is understood and enacted; removes impediments | Manages cross-discipline impediments such as supplier delays and shared test-rig contention |
| Developers | Create any aspect of a usable Increment each Sprint | Team includes firmware, controls, perception, mechanical, and electrical engineers where feasible |

#### Events

| Event | Purpose | Typical Time-Box for a 2-Week Sprint |
| --- | --- | --- |
| Sprint | Container for all other events; produces an Increment | 2 weeks |
| Sprint Planning | Define why the Sprint is valuable, what can be done, and how | Up to 4 hours |
| Daily Scrum | Inspect progress toward the Sprint Goal and adapt the plan | 15 minutes |
| Sprint Review | Inspect the Increment and adapt the Product Backlog | Up to 2 hours |
| Sprint Retrospective | Plan ways to increase quality and effectiveness | Up to 1.5 hours |

The Scrum Guide states maximum time-boxes proportional to Sprint length (for example, up to eight hours of Sprint Planning for a one-month Sprint); shorter Sprints typically use shorter events.

#### Artifacts and Commitments

| Artifact | Commitment | Description |
| --- | --- | --- |
| Product Backlog | Product Goal | Ordered list of what is needed to improve the product |
| Sprint Backlog | Sprint Goal | Selected Product Backlog items plus a plan for delivering them |
| Increment | Definition of Done | Concrete, verifiable stepping stone toward the Product Goal |

---

### The Hardware-Coupling Problem

#### Cadence Mismatch

```mermaid
flowchart LR
    subgraph SW[Software Cadence]
        S1[Commit] --> S2[Build] --> S3[Test] --> S4[Deploy to Target]
    end
    subgraph HW[Hardware Cadence]
        H1[Design] --> H2[Fabricate or Order] --> H3[Assemble] --> H4[Bring-up and Validate]
    end
    S4 -. blocked by .-> H4
```

Software can be committed, built, and tested within minutes. Hardware change loops span design, procurement, fabrication, assembly, and bring-up, which can take weeks or months [duration varies widely by component, supplier, and organization].

#### Typical Coupling Constraints

| Constraint | Effect on Scrum |
| --- | --- |
| Long lead-time parts | Sprint Goals cannot depend on parts that have not arrived |
| Scarce test rigs | Developers queue for shared hardware, causing idle time and variable throughput |
| Irreversible changes | Hardware defects cannot be patched with a commit, so late discovery is costly |
| Safety hazards | Untested code on physical machinery can cause injury or damage, which limits how quickly code reaches hardware |
| Multi-discipline dependencies | Mechanical and electrical teams may follow different planning rhythms |
| Regulatory evidence | Certification requires traceable documentation beyond a running increment |

---

### Core Adaptation Strategies

#### 1. Decouple with Abstraction

A **Hardware Abstraction Layer (HAL)** defines interfaces between application logic and hardware drivers so that the same application code runs against real devices or simulated ones.

**Example**: A C++ interface enabling the same motion logic to run against a real drive or a simulated one.

```cpp
#include <cstdint>

class IJointDrive {
public:
    virtual ~IJointDrive() = default;
    virtual bool enable() = 0;
    virtual bool set_velocity(double rad_per_s) = 0;
    virtual double read_position() const = 0;
    virtual bool fault_active() const = 0;
};

class SimJointDrive : public IJointDrive {
public:
    bool enable() override { enabled_ = true; return true; }
    bool set_velocity(double v) override {
        if (!enabled_) return false;
        velocity_ = v;
        return true;
    }
    double read_position() const override { return position_; }
    bool fault_active() const override { return false; }
    void step(double dt) { position_ += velocity_ * dt; }
private:
    bool enabled_ = false;
    double velocity_ = 0.0;
    double position_ = 0.0;
};

// A hardware-backed implementation (for example, CANopen or EtherCAT)
// implements the same interface and is selected at build or run time.
```

Application code depends on `IJointDrive` only, so Sprint work proceeds against `SimJointDrive` while physical drives are on order.

#### 2. Layered Definition of Done

A single Definition of Done is often insufficient. A layered definition makes progress transparent even when physical validation lags.

| Level | Name | Criteria (Example) |
| --- | --- | --- |
| L0 | Code Done | Code reviewed, static analysis clean, unit tests pass |
| L1 | Simulation Done | Integration tests pass in software-in-the-loop (SIL) simulation |
| L2 | Bench Done | Feature verified on the bench rig or hardware-in-the-loop (HIL) setup |
| L3 | System Done | Feature verified on the integrated machine in a restricted, safe test cell |
| L4 | Release Done | Safety review closed, documentation updated, field-ready package produced |

**Example**: Definition of Done recorded as a versioned, machine-checkable file in the repository.

```yaml
definition_of_done:
  version: 3
  levels:
    L0_code:
      - peer_review_approved
      - static_analysis_clean
      - unit_tests_pass
    L1_simulation:
      - sil_integration_tests_pass
      - timing_budget_verified_in_sim
    L2_bench:
      - hil_test_suite_pass
      - no_open_severity_1_defects
    L3_system:
      - restricted_cell_trial_signed_off
      - safety_engineer_review_complete
    L4_release:
      - traceability_matrix_updated
      - release_notes_published
```

Each Product Backlog item states its target level. An item may be "Done at L1" for the current Sprint and carry a follow-up item for L2 once hardware is available. Teams must be explicit about this so that stakeholders do not mistake simulation-level progress for field readiness.

#### 3. Hardware-Aware Backlog Management

Backlog items are tagged with hardware dependencies and readiness status, and items that depend on unavailable hardware are not pulled into a Sprint unless they can be completed against simulation.

| Field | Purpose | Example Value |
| --- | --- | --- |
| `id` | Unique identifier | `PB-214` |
| `hw_dependency` | Required physical resource | `Gripper rev B, bench rig 2` |
| `hw_ready_date` | Expected availability | `Sprint 7` |
| `dod_target` | Target Definition of Done level | `L2` |
| `sim_workable` | Can progress without hardware | `true` |
| `safety_impact` | Safety classification | `Safety-related` |

**Example**: Lightweight backlog data used by a script to select Sprint-eligible items.

```python
from dataclasses import dataclass

@dataclass
class BacklogItem:
    id: str
    title: str
    hw_ready_sprint: int | None   # None means no hardware dependency
    sim_workable: bool
    points: int

def eligible_for_sprint(items: list[BacklogItem], sprint_no: int) -> list[BacklogItem]:
    eligible = []
    for item in items:
        no_hw_needed = item.hw_ready_sprint is None
        hw_available = item.hw_ready_sprint is not None and item.hw_ready_sprint <= sprint_no
        if no_hw_needed or hw_available or item.sim_workable:
            eligible.append(item)
    return eligible

backlog = [
    BacklogItem("PB-201", "Trajectory smoothing", None, True, 5),
    BacklogItem("PB-214", "Gripper force control", 7, True, 8),
    BacklogItem("PB-230", "Vacuum seal diagnostics", 9, False, 3),
]

for item in eligible_for_sprint(backlog, sprint_no=5):
    print(item.id, item.title)
```

**Output**

```plaintext
PB-201 Trajectory smoothing
PB-214 Gripper force control
```

Item `PB-230` is excluded because it requires hardware that is not expected before Sprint 9 and cannot progress in simulation.

#### 4. Interface Contracts Between Disciplines

Mechanical, electrical, and software teams agree on **Interface Control Documents (ICDs)**: pin maps, message definitions, mounting points, timing, and tolerances. ICDs are versioned and changes are handled as backlog items visible to all affected teams.

**Example**: A message contract expressed as a schema that both firmware and higher-level software generate code from.

```yaml
interface: gripper_status
version: 2
transport: can
can_id: 0x321
period_ms: 10
fields:
  - name: finger_position_mm
    type: uint16
    scale: 0.01
    unit: mm
  - name: grip_force_n
    type: uint16
    scale: 0.1
    unit: N
  - name: fault_code
    type: uint8
    values: {0: none, 1: overcurrent, 2: stall, 3: encoder_fault}
```

Generating code from a single contract file reduces the risk of firmware and application code disagreeing about byte layouts.

#### 5. Synchronized Cross-Discipline Cadence

Software teams commonly run short Sprints while mechanical and electrical teams operate on longer cycles. Two common alignments:

| Pattern | Description | Trade-Off |
| --- | --- | --- |
| Common Sprint length | All disciplines use the same Sprint boundaries (for example, 2 or 3 weeks) | Simplifies coordination; hardware work may not complete within one Sprint and must be sliced into verifiable steps |
| Nested cadence | Software runs 1 to 2 week Sprints inside a longer hardware integration cycle (for example, a 6 to 8 week integration milestone) | Preserves software agility; requires explicit integration milestones and planning |

**Example**: Nested cadence timeline.

```mermaid
gantt
    title Nested Cadence: Software Sprints Inside Hardware Integration Cycles
    dateFormat  YYYY-MM-DD
    axisFormat  %m-%d
    section Software Sprints
    Sprint 1                 :s1, 2025-03-03, 14d
    Sprint 2                 :s2, after s1, 14d
    Sprint 3                 :s3, after s2, 14d
    Sprint 4                 :s4, after s3, 14d
    section Hardware Cycle
    Fabrication and assembly :h1, 2025-03-03, 42d
    Integration milestone    :milestone, m1, 2025-04-14, 0d
    Bench bring-up           :h2, 2025-04-14, 14d
```

#### 6. Slicing Hardware Work Into Sprint-Sized Increments

Hardware work rarely fits a single Sprint as a finished part, but it can be sliced into inspectable, verifiable steps.

| Hardware Deliverable | Sprint-Sized Slices (Examples) |
| --- | --- |
| Custom sensor board | Schematic review complete; layout review complete; prototype ordered; bring-up checklist executed |
| Actuator assembly | CAD reviewed with software team; mounting interface frozen; first article received; range-of-motion test passed |
| Wiring harness | Pin map agreed; harness drawing released; continuity test completed |
| Enclosure | Interface dimensions frozen; 3D-printed fit-check prototype; environmental test plan drafted |

Fast, low-fidelity prototypes (3D-printed parts, development boards, breadboards) produce earlier feedback than waiting for production-grade parts.

---

### Test Environments and the Path to Hardware

A staged progression limits risk and reduces contention for scarce hardware. Each stage has faster feedback but lower fidelity than the next.

| Stage | Environment | Feedback Speed | Fidelity | Risk to Hardware |
| --- | --- | --- | --- | --- |
| 1 | Unit tests on developer machines | Seconds | Low | None |
| 2 | Software-in-the-Loop (SIL) simulation | Minutes | Low to medium | None |
| 3 | Processor-in-the-Loop (PIL) | Minutes | Medium | None |
| 4 | Hardware-in-the-Loop (HIL) with simulated plant | Minutes to hours | Medium to high | Low |
| 5 | Bench rig with real actuators, no payload | Hours | High | Low to medium |
| 6 | Restricted test cell with safety measures | Hours to days | Very high | Medium |
| 7 | Full deployment or field trial | Days to weeks | Highest | Highest |

```mermaid
flowchart LR
    A[Unit Tests] --> B[SIL Simulation]
    B --> C[PIL]
    C --> D[HIL]
    D --> E[Bench Rig]
    E --> F[Restricted Test Cell]
    F --> G[Field Deployment]
```

**Example**: A CI configuration that runs the fast stages on every commit and reserves scarce hardware for scheduled or gated runs.

```yaml
name: pipeline
on:
  push:
  schedule:
    - cron: "0 2 * * *"   # nightly bench run

jobs:
  unit_and_sim:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: make unit-tests
      - run: make sil-tests

  hil_bench:
    if: github.event_name == 'schedule' || github.ref == 'refs/heads/main'
    runs-on: [self-hosted, hil-rig-1]
    needs: unit_and_sim
    concurrency:
      group: hil-rig-1        # serializes access to the shared rig
      cancel-in-progress: false
    steps:
      - uses: actions/checkout@v4
      - run: make hil-tests
```

The `concurrency` group serializes access to a shared rig, preventing overlapping test runs from interfering with each other.

---

### Adapting Each Scrum Event

#### Sprint Planning

- Confirm hardware availability (rigs, parts, lab time) alongside team capacity.
- Craft a Sprint Goal that is achievable given hardware status, such as "Velocity-limited motion works in simulation and on bench rig 1."
- Book shared resources (test rigs, lab space, safety supervisors) during planning to avoid conflicts.
- Identify items that carry a safety impact and plan review time for them.

#### Daily Scrum

- Include hardware blockers explicitly: parts delayed, rig unavailable, firmware flash failures.
- Keep the event to 15 minutes; deeper discipline-specific discussions happen afterward.
- Developers from mechanical and electrical disciplines participate when their work affects the Sprint Goal.

#### Sprint Review

- Demonstrate what exists at each Definition of Done level, clearly labeled (simulation demo, bench demo, integrated demo).
- Show hardware artifacts directly when possible (a 3D-printed fit check, a bench bring-up).
- Invite stakeholders such as operators, safety engineers, and suppliers, and use their feedback to reorder the Product Backlog.

#### Sprint Retrospective

- Inspect hardware-specific process issues: rig contention, late ICD changes, flaky HIL setups.
- Track recurring root causes (for example, "three Sprints lost time to firmware flashing failures") and create improvement items.
- Review whether the layered Definition of Done reflects reality.

#### Backlog Refinement

Refinement is an ongoing activity, not a formal event. For hardware-coupled teams, refinement includes:

- Estimating lead times alongside effort.
- Splitting items so that the simulation-workable portion is separated from the hardware-verification portion.
- Ordering procurement-related items early so long-lead parts are on the critical path sooner.

---

### Roles and Team Composition

| Concern | Recommended Practice |
| --- | --- |
| Cross-functional teams | Include firmware, controls, and, where possible, embedded mechanical and electrical engineers on the same team |
| Specialists shared across teams | Treat shared specialists (for example, a safety engineer) as explicit dependencies with reserved time in Sprint Planning |
| Product Owner competence | Product Owner understands physical constraints and hardware lead times, or is supported by a technical lead per discipline |
| Supplier involvement | Include suppliers in Sprint Reviews or refinement when their deliverables affect the Sprint Goal |
| Safety role | A safety engineer participates in planning, review, and Definition of Done maintenance |

The Scrum Guide describes a single Scrum Team of Developers with no sub-teams or hierarchies. Where a product spans multiple disciplines and many engineers, organizations commonly use multiple Scrum Teams coordinated by a scaling approach (see Scaling below).

---

### Safety and Compliance Integration

Scrum's emphasis on working increments does not remove the need for safety analysis and evidence in regulated domains.

| Practice | Description |
| --- | --- |
| Incremental safety case | Safety arguments and hazard analyses are updated each Sprint instead of only at the end |
| Safety items in the backlog | Hazard mitigations, safety requirements, and verification tasks are first-class Product Backlog items |
| Safety in the Definition of Done | Safety-related items require a documented review by a qualified engineer before reaching L3 or L4 |
| Gated hardware exposure | Code that controls actuators must pass simulation and bench-level checks before running on full-scale machinery |
| Traceability tooling | Requirements, design, code, and tests are linked in tooling so evidence is produced as a by-product of the work |
| Hybrid lifecycle | Agile iteration inside formal gates aligned with the applicable standard |

Standards such as IEC 61508, ISO 13849, ISO 10218, ISO 26262, IEC 62304, and DO-178C are relevant depending on the domain. Their treatment of iterative development differs between standards and editions; consult the applicable standard and certifying body [Unverified for any specific project without checking the current edition].

**Example**: A safety-tagged backlog item with acceptance criteria that tie to verification evidence.

```plaintext
Item: PB-305 Protective stop on light-curtain interruption
Safety impact: Safety-related
Acceptance criteria:
  1. Controller commands zero velocity within the timing budget defined
     in the safety requirement specification.
  2. Behavior verified in SIL and HIL suites with recorded results.
  3. Restricted-cell trial performed and witnessed by the safety engineer.
  4. Traceability matrix links this item to the corresponding safety requirement.
Definition of Done target: L3 (L4 required before release)
```

---

### Metrics Adapted to Hardware Coupling

| Metric | What It Indicates | Hardware-Coupled Note |
| --- | --- | --- |
| Sprint Goal success rate | How often Sprint Goals are met | Track goals per DoD level so simulation-level success is not overstated |
| Cycle time by DoD level | Time from start to L0, L1, L2, and so on | Highlights where hardware waits accumulate |
| Rig utilization and queue time | Contention for shared hardware | High queue time signals a need for more rigs or better scheduling |
| Integration defect rate | Defects found at integration versus earlier | Rising numbers suggest weak interface contracts or insufficient simulation fidelity |
| Escaped defects | Defects found on real hardware that simulation missed | Guides investment in simulation accuracy |
| Lead-time forecast accuracy | Estimated versus actual part arrival | Improves planning for hardware-dependent items |

Velocity and story points are planning aids for a specific team and are not reliable for comparing teams or as performance targets [Inference, based on widely reported industry experience rather than controlled studies].

---

### Scaling Across Multiple Teams

Large robotics products typically require several teams (perception, planning, controls, embedded firmware, mechanical, electrical) working toward a shared system.

| Approach | Idea | Hardware-Coupled Use |
| --- | --- | --- |
| Scrum of Scrums | Representatives from each team meet regularly to resolve cross-team dependencies | Lightweight coordination of hardware and software dependencies |
| Shared integration cadence | All teams align to common integration dates | Provides regular system-level checkpoints |
| Program-level planning (for example, SAFe Program Increment planning) | Multi-team planning event at fixed cadence | Aligns hardware milestones with software Sprints; introduces additional process overhead |
| Component team ownership | Teams own components with defined interfaces | Reduces coupling but requires strong ICDs |

Effectiveness of any scaling approach depends on organizational context and discipline.

---

### Worked Example: Two-Sprint Slice for a Gripper Feature

**Context**: A team is adding force-controlled grasping to a robotic pick cell. The production gripper (rev B) arrives in five weeks. A rev A prototype exists on one shared bench rig.

**Product Backlog Items**

| ID | Item | hw_dependency | sim_workable | DoD Target |
| --- | --- | --- | --- | --- |
| PB-401 | Define `gripper_status` and `gripper_cmd` message contract | None | true | L0 |
| PB-402 | Implement force-control loop against `IGripper` abstraction | None | true | L1 |
| PB-403 | Build gripper simulator with contact-force model | None | true | L1 |
| PB-404 | Verify force loop on rev A prototype at bench rig | Rev A, bench rig 1 | false | L2 |
| PB-405 | Verify force loop on rev B gripper | Rev B | false | L2 |
| PB-406 | Safety review of grip-loss handling | None | true | L3 target |

**Sprint 1 Goal**: "Force-controlled grasp runs in simulation and the message contract is agreed."

- Pulled in: PB-401, PB-402, PB-403.
- Outcome: contract merged, control loop passing SIL tests, simulator available.

**Sprint 2 Goal**: "Force-controlled grasp is verified on the rev A prototype."

- Pulled in: PB-404, PB-406.
- Bench rig 1 time is booked in Sprint Planning.
- Outcome: L2 achieved on rev A; discrepancies between simulator and prototype are logged as backlog items to improve simulation fidelity.

**Later Sprint**: PB-405 is pulled when rev B arrives, reusing the verified test suite.

```mermaid
flowchart TD
    A[PB-401 Contract] --> B[PB-402 Force Loop in Sim]
    A --> C[PB-403 Gripper Simulator]
    B --> D[Sprint 1: L1 Done]
    C --> D
    D --> E[PB-404 Rev A Bench Verification]
    D --> F[PB-406 Safety Review]
    E --> G[Sprint 2: L2 Done on Rev A]
    F --> G
    G --> H[PB-405 Rev B Verification]
```

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating simulation success as field readiness | False confidence, late surprises | Layered Definition of Done, explicit labeling in Sprint Reviews |
| Sprint Goals dependent on undelivered parts | Missed Sprint Goals, demotivation | Confirm hardware readiness in planning; prefer simulation-workable goals |
| Shared rig contention | Idle developers, unpredictable delivery | Rig scheduling, CI concurrency controls, additional rigs, HIL virtualization |
| Late interface changes | Rework across disciplines | Versioned ICDs, contract-first development, change visibility in backlog |
| Ignoring safety until the end | Costly rework, certification delays | Safety items in the backlog, incremental safety case |
| Simulation drift from reality | Escaped defects on hardware | Track escaped defects, calibrate simulators against bench data |
| Hardware teams excluded from Scrum events | Misaligned priorities | Include hardware representatives or run parallel aligned cadences |
| Over-tailoring to the point of losing Scrum's core | Framework benefits erode | Retain time-boxed events, transparency, inspection, and adaptation |

---

### Alternatives and Complements

| Approach | When It Fits |
| --- | --- |
| Kanban | Hardware work with unpredictable arrival and flow, such as lab support and repair tasks |
| Scrumban | Teams mixing planned feature work with continuous hardware support requests |
| Stage-Gate hybrid | Products with formal hardware milestones and gated approvals surrounding Agile software development |
| V Model with Agile iterations | Safety-critical products where verification structure is mandated but software iterates inside it |
| Set-based design | Hardware decisions with high uncertainty, exploring multiple options in parallel before committing |

**Conclusion**

Scrum adapts to hardware-coupled teams by keeping its inspect-and-adapt mechanics while decoupling software progress from physical availability. Hardware abstraction and simulation allow Sprints to deliver verifiable increments early; a layered Definition of Done keeps progress honest about how far each increment has been validated; interface contracts and nested cadences synchronize disciplines with different lead times; and incremental safety practices integrate with formal gates where regulation requires them. Results vary with team maturity, hardware complexity, and the applicable regulatory environment, so teams should inspect their own metrics and adapt the tailoring accordingly.

**Related Topics**

- Hardware Abstraction Layers and Simulation Interfaces
- Software-in-the-Loop and Hardware-in-the-Loop Testing
- Interface Control Documents and Contract-First Development
- Definition of Done and Acceptance Criteria Design
- Scaling Frameworks (SAFe, LeSS, Scrum of Scrums)
- Kanban and Scrumban for Lab and Support Work
- Incremental Safety Cases and Agile in Regulated Domains
- Continuous Integration for Embedded and Robotics Systems
- Set-Based Design and Hardware Prototyping Strategies
- Digital Twins for Robotics Development