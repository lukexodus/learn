## Life Cycle Models: Waterfall, V Model, Spiral and Agile


### Overview

A **system life cycle model** is a structured framework that organizes the stages, activities, decisions, and artifacts involved in taking a system from concept through development, production, utilization, support, and retirement. In Robotics & Automation, the choice of life cycle model strongly influences how mechanical, electrical, firmware, controls, perception, planning, safety, and operations work is sequenced and integrated.

No single model fits every project. The selection depends on requirements stability, technical risk, regulatory and safety obligations, hardware lead times, cost of change, and team structure. Most real programs use a **hybrid**: for example, a V-Model backbone for safety-critical hardware and controls, with agile iteration inside the software and autonomy layers.

**Key Points**

- Life cycle models differ mainly in how they handle **change**, **risk**, **feedback timing**, and **verification and validation (V&V)**.
- The cost of correcting a defect generally rises the later it is found. [Inference] The exact multiplier varies widely by domain and is not a fixed constant.
- Hardware-intensive systems favor models with early, stable interface definition. Software-intensive subsystems favor models that shorten feedback loops.
- Safety standards (for example ISO 26262, IEC 61508, ISO 13849, DO-178C) commonly reference V-Model-like structures for traceability, though they do not forbid iterative practices inside the structure.

---

### Common Life Cycle Stages

Most models organize work around a common set of stages, regardless of ordering:

| Stage | Purpose | Typical Robotics Outputs |
| --- | --- | --- |
| Concept | Establish need, stakeholders, feasibility | Concept of operations (ConOps), business case |
| Requirements | Define what the system must do | System requirements specification, safety goals |
| Architecture and Design | Define structure and interfaces | Functional/physical architecture, interface control documents |
| Implementation | Build components | CAD, PCBs, firmware, perception and planning code |
| Integration | Combine components | Bench, HIL, and vehicle/cell integration builds |
| Verification | Confirm the system meets its specification ("built right") | Test reports, analysis, inspection records |
| Validation | Confirm the system meets stakeholder need ("right thing built") | Field trials, acceptance test results |
| Deployment and Operation | Put into service | Installation, commissioning, fleet operations |
| Maintenance and Support | Sustain and improve | Updates, spares, failure analysis |
| Retirement | Decommission | Disposal, data retention, migration |

---

### Waterfall Model

#### Description

The **Waterfall model** (often attributed to Winston Royce's 1970 paper, which itself cautioned against a purely sequential approach) organizes development as a linear sequence of phases. Each phase must be substantially complete, and its outputs reviewed and baselined, before the next phase begins.

#### Phase Sequence

1. Requirements analysis
2. System and software design
3. Implementation
4. Integration and testing
5. Deployment
6. Maintenance

#### Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Waterfall Model (svg_diagram)</title>
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold">Waterfall Model (svg_diagram)</text>
<rect x="20" y="50" width="200" height="40" fill="#dbe9ff" stroke="#36c" />
<text x="120" y="75" text-anchor="middle">Requirements</text>
<rect x="140" y="105" width="200" height="40" fill="#dbe9ff" stroke="#36c" />
<text x="240" y="130" text-anchor="middle">Design</text>
<rect x="260" y="160" width="200" height="40" fill="#dbe9ff" stroke="#36c" />
<text x="360" y="185" text-anchor="middle">Implementation</text>
<rect x="380" y="215" width="200" height="40" fill="#dbe9ff" stroke="#36c" />
<text x="480" y="240" text-anchor="middle">Integration and Test</text>
<rect x="500" y="270" width="200" height="40" fill="#dbe9ff" stroke="#36c" />
<text x="600" y="295" text-anchor="middle">Deployment</text>
<rect x="620" y="325" width="200" height="40" fill="#dbe9ff" stroke="#36c" />
<text x="720" y="350" text-anchor="middle">Maintenance</text>
<line x1="120" y1="90" x2="160" y2="105" stroke="#36c" stroke-width="2" />
<line x1="240" y1="145" x2="280" y2="160" stroke="#36c" stroke-width="2" />
<line x1="360" y1="200" x2="400" y2="215" stroke="#36c" stroke-width="2" />
<line x1="480" y1="255" x2="520" y2="270" stroke="#36c" stroke-width="2" />
<line x1="600" y1="310" x2="640" y2="325" stroke="#36c" stroke-width="2" />
</svg>

#### Characteristics

| Aspect | Waterfall |
| --- | --- |
| Change handling | Poor after baseline; change requests are formal and costly |
| Risk handling | Deferred; integration risk is discovered late |
| Feedback timing | Late (mostly at test and deployment) |
| Documentation | Heavy and phase-gated |
| Customer involvement | Concentrated at start and end |

#### Strengths

- Clear milestones, deliverables, and contractual gates.
- Straightforward planning and cost estimation when requirements are stable.
- Strong documentation and traceability.

#### Weaknesses

- Assumes requirements are knowable and stable up front.
- Integration and validation problems surface late.
- Poor fit for novel perception or autonomy behavior whose performance is only understood empirically.

#### Suitable Robotics Contexts

- Well-understood, mature products with stable requirements (for example, a fixed-configuration industrial gantry with a proven control design).
- Contract-driven deliveries with fixed scope and formal acceptance.

**Example**

A custom pick-and-place cell for a factory line has fixed cycle-time, payload, and footprint requirements, a standard robot arm, and a well-known gripper. Requirements are frozen at contract signature, mechanical design is completed and reviewed, then controls programming, then factory acceptance test (FAT), then site acceptance test (SAT). Waterfall is reasonable here because the uncertainty is low and change is expensive once fabrication starts.

---

### V Model

#### Description

The **V Model** extends Waterfall by explicitly pairing each **decomposition** (left side) activity with a corresponding **integration and verification** (right side) activity. The left side descends from stakeholder needs to component design; the right side ascends from component tests to system validation. Test planning for each level is defined when the corresponding specification is written, not after implementation.

#### Level Pairing

| Left Side (Decomposition) | Right Side (Integration and Verification) |
| --- | --- |
| Stakeholder needs / ConOps | Operational validation / acceptance |
| System requirements | System verification |
| Architecture / subsystem design | Subsystem integration and verification |
| Component / detailed design | Component (unit) verification |
| Implementation | (Base of the V) |

#### Diagram

```mermaid
flowchart TD
    A[Stakeholder Needs and ConOps] --> B[System Requirements]
    B --> C[Architecture and Subsystem Design]
    C --> D[Component Detailed Design]
    D --> E[Implementation]
    E --> F[Component Verification]
    F --> G[Subsystem Integration and Verification]
    G --> H[System Verification]
    H --> I[Operational Validation and Acceptance]
    A -. validates .-> I
    B -. verifies .-> H
    C -. verifies .-> G
    D -. verifies .-> F
```

#### Characteristics

| Aspect | V Model |
| --- | --- |
| Change handling | Formal; changes propagate through paired specification and test artifacts |
| Risk handling | Improved over Waterfall through early test planning; integration risk still late |
| Feedback timing | Late for system-level issues, earlier at component level |
| Traceability | Strong (requirements to design to test) |
| Regulatory fit | High for safety-critical domains |

#### Strengths

- Bidirectional traceability between requirements, design elements, and verification evidence.
- Test design begins early, which exposes ambiguous or untestable requirements.
- Maps naturally to safety standards and certification evidence.

#### Weaknesses

- Still fundamentally sequential; late discovery of system-level problems remains costly.
- Rigid if applied without provision for iteration.
- Can encourage over-documentation.

#### Suitable Robotics Contexts

- Safety-critical functions such as safety controllers, emergency stop chains, safe torque off, and speed-and-separation monitoring.
- Hardware development with long lead times where interfaces must be fixed early.
- Regulated products requiring documented verification evidence.

**Example**

A collaborative robot safety function: the stakeholder need "operator can work within reach of the robot without injury" decomposes into a system requirement for a maximum contact force, a subsystem requirement for a certified safety controller with defined stopping time, and a component requirement for a torque sensor accuracy. On the right side, the sensor is calibrated and verified, the safety controller's stopping time is measured, the integrated arm's contact force is measured against the applicable standard, and finally operational validation is performed in a representative workcell. Applicable thresholds and test methods come from the relevant standards and may vary by version and jurisdiction.

#### V Model Traceability Sketch

```python
# traceability.py
# Minimal requirement-to-verification traceability check for a V-Model workflow.
# Illustrative; real programs typically use a requirements management tool.

from dataclasses import dataclass, field
from typing import Dict, List


@dataclass
class Requirement:
    req_id: str
    text: str
    level: str                      # "system" | "subsystem" | "component"
    parent: str | None = None       # Upward trace
    verified_by: List[str] = field(default_factory=list)  # Test IDs


def untraced_requirements(reqs: Dict[str, Requirement]) -> List[str]:
    """Requirements with no verification method assigned."""
    return [r.req_id for r in reqs.values() if not r.verified_by]


def orphan_requirements(reqs: Dict[str, Requirement]) -> List[str]:
    """Non-system-level requirements whose parent is missing."""
    return [
        r.req_id
        for r in reqs.values()
        if r.level != "system" and (r.parent is None or r.parent not in reqs)
    ]


if __name__ == "__main__":
    reqs = {
        "SYS-001": Requirement("SYS-001", "Stop within 300 ms of protective stop", "system", None, ["TST-SYS-01"]),
        "SUB-010": Requirement("SUB-010", "Safety controller reaction time <= 50 ms", "subsystem", "SYS-001", ["TST-SUB-04"]),
        "CMP-101": Requirement("CMP-101", "Brake engage time <= 120 ms", "component", "SUB-010", []),
        "CMP-102": Requirement("CMP-102", "Encoder resolution >= 17 bit", "component", None, ["TST-CMP-07"]),
    }
    print("Unverified:", untraced_requirements(reqs))
    print("Orphans:   ", orphan_requirements(reqs))
```

**Output**



```
Unverified: ['CMP-101']
Orphans:    ['CMP-102']
```

The output flags a requirement lacking a verification method (`CMP-101`) and a component requirement not traced to any parent (`CMP-102`), both of which a V-Model review gate would need to resolve.

---

### Spiral Model

#### Description

The **Spiral model**, proposed by Barry Boehm (1986), is a **risk-driven** process model. Development proceeds through repeated cycles (spirals), each of which identifies and resolves the highest-priority risks, produces a progressively more complete prototype or increment, and plans the next cycle. It combines the sequential discipline of Waterfall with the iterative nature of prototyping.

#### Four Quadrants per Cycle

1. **Determine objectives, alternatives, and constraints.**
2. **Identify and resolve risks** (prototyping, simulation, analysis, benchmarking).
3. **Develop and verify** the next-level product.
4. **Plan the next iteration** and obtain stakeholder commitment.

#### Diagram

```mermaid
flowchart TD
    S[Start of Spiral N] --> Q1[1. Objectives, Alternatives, Constraints]
    Q1 --> Q2[2. Risk Analysis and Prototyping]
    Q2 --> Q3[3. Develop and Verify Increment]
    Q3 --> Q4[4. Review and Plan Next Cycle]
    Q4 --> D{Risks acceptable and scope complete?}
    D -- No --> N[Start of Spiral N+1]
    N --> Q1
    D -- Yes --> E[Release or Transition to Operations]
```

#### Risk-Driven Prioritization

A common way to rank risks in each cycle is by **risk exposure**:

$$RE = P(\text{loss}) \times L(\text{loss})$$

where $P(\text{loss})$ is the estimated probability of an undesired outcome and $L(\text{loss})$ is the magnitude of the resulting loss. The team addresses the highest-$RE$ items first, using the cheapest effective risk-reduction technique (prototype, simulation, analysis, or study).

```python
# risk_exposure.py
# Ranks project risks by exposure for a spiral-cycle planning session.
# Probabilities and losses are illustrative inputs supplied by the team.

risks = [
    # (name, probability 0-1, loss in arbitrary cost units)
    ("Grasp success rate below target on reflective parts", 0.50, 80),
    ("Battery runtime shortfall",                            0.30, 60),
    ("LiDAR occlusion by payload in tight aisles",           0.40, 50),
    ("Fieldbus latency exceeds control-loop budget",         0.15, 90),
]

ranked = sorted(risks, key=lambda r: r[1] * r[2], reverse=True)
for name, p, loss in ranked:
    print(f"RE={p * loss:6.1f}  P={p:.2f}  L={loss:>3}  {name}")
```

**Output**



```
RE=  40.0  P=0.50  L= 80  Grasp success rate below target on reflective parts
RE=  20.0  P=0.40  L= 50  LiDAR occlusion by payload in tight aisles
RE=  18.0  P=0.30  L= 60  Battery runtime shortfall
RE=  13.5  P=0.15  L= 90  Fieldbus latency exceeds control-loop budget
```

The first spiral would therefore target the grasping risk, for example through a bench prototype with representative parts, before committing to mechanical design freeze.

#### Characteristics

| Aspect | Spiral |
| --- | --- |
| Change handling | Good; each cycle can revise scope and approach |
| Risk handling | Strong; explicit and central |
| Feedback timing | Early and repeated |
| Documentation | Moderate to heavy, scaled per cycle |
| Management overhead | High; requires risk-analysis expertise |

#### Strengths

- Front-loads the hardest technical and programmatic risks.
- Supports prototypes and proof-of-concept work before major commitments.
- Suitable for large, costly, or novel developments.

#### Weaknesses

- Depends on accurate risk identification and estimation. [Inference] Poor risk analysis can make the process expensive without reducing risk.
- Harder to fit into fixed-price contracts.
- Risk of never converging if exit criteria are vague.

#### Suitable Robotics Contexts

- Novel platforms (for example, a new legged robot or a first-of-kind mobile manipulator) with significant unknowns in actuation, perception, and energy.
- Programs where early proof-of-concept results decide whether to continue funding.

**Example**

Spiral 1 builds a single-joint actuator test bench to validate torque density and thermal behavior. Spiral 2 builds a two-link arm to validate control bandwidth and calibration. Spiral 3 adds perception and a simplified task. Spiral 4 integrates the full system in a representative environment. Each spiral ends with a go/no-go review informed by measured results.

---

### Agile

#### Description

**Agile** is a family of iterative and incremental approaches grounded in the *Agile Manifesto* (2001), which favors individuals and interactions, working software, customer collaboration, and responding to change. Common frameworks include **Scrum**, **Kanban**, **Extreme Programming (XP)**, and scaled approaches such as **SAFe**, **LeSS**, and **Nexus**.

Work is delivered in short **iterations** (sprints, typically one to four weeks), each producing a potentially usable increment. Requirements are held in a prioritized **backlog** that is continually refined.

#### Scrum Cycle

```mermaid
flowchart LR
    PB[Product Backlog] --> SP[Sprint Planning]
    SP --> SB[Sprint Backlog]
    SB --> SPR[Sprint: Build, Integrate, Test]
    SPR --> INC[Working Increment]
    INC --> SR[Sprint Review]
    SR --> RET[Retrospective]
    RET --> PB
    SPR --> DS[Daily Sync]
    DS --> SPR
```

#### Core Practices

- Short iterations with a working, integrated increment at the end.
- Continuous integration and automated testing.
- Backlog refinement driven by stakeholder feedback and measured results.
- Frequent retrospectives to improve the process.
- Cross-functional teams that own outcomes end to end.

#### Characteristics

| Aspect | Agile |
| --- | --- |
| Change handling | Embraced; backlog reprioritized each iteration |
| Risk handling | Incremental; risks surface through frequent integration |
| Feedback timing | Very early and continuous |
| Documentation | Lightweight; just enough, though safety domains require more |
| Customer involvement | Continuous |

#### Strengths

- Rapid feedback and adaptation for software, perception, and autonomy.
- Strong fit with simulation-driven and data-driven development.
- Continuous delivery mechanisms (CI/CD, OTA updates) for fielded fleets.

#### Weaknesses

- Physical constraints: hardware cannot be re-spun every sprint. Mechanical and electrical design has lead times measured in weeks or months.
- Safety-critical evidence and certification require planned, traceable artifacts that pure agile practice does not produce by default.
- Scaling across many teams requires additional coordination structures.

#### Agile Adaptations for Robotics

| Challenge | Common Adaptation |
| --- | --- |
| Hardware lead time | Simulation, digital twins, and hardware abstraction layers so software iterates independently |
| Limited hardware availability | Shared test rigs, scheduled HIL slots, hardware-as-a-service pools |
| Long-cycle mechanical work | Separate cadence for hardware with synchronized integration milestones |
| Safety evidence | Maintain a safety case incrementally; keep safety-related requirements and tests traceable in the backlog |
| Field integration | Staged rollouts, canary deployments, and remote diagnostics |

**Example**

A warehouse autonomy team runs two-week sprints. Each sprint's increment is automatically built, run against a suite of simulated scenarios, then executed on a HIL rig, and finally deployed to a small pilot fleet under monitoring. Perception model updates and behavior-tree changes flow through this pipeline continuously, while the base vehicle hardware and the safety controller follow a slower, V-Model-governed cadence with baselined interface specifications.

```yaml
# ci_pipeline.yaml
# Illustrative CI stages for an agile robotics software team.
# Stage names and tooling are examples; adapt to the organization's CI system.

stages:
  - build
  - unit_test
  - simulation_regression
  - hil_smoke
  - package
  - staged_rollout

simulation_regression:
  script:
    - run_scenarios --suite nightly --seeds 20
    - compare_metrics --baseline main --max-regression 2%
  artifacts:
    - reports/scenario_metrics.json

hil_smoke:
  resource_group: hil_rig_01     # Serialize access to scarce hardware
  script:
    - flash_target --image build/fw.bin
    - run_hil_suite --tag smoke

staged_rollout:
  when: manual
  script:
    - deploy --fleet pilot --percent 5
    - monitor --gate error_rate<0.5% --duration 24h
```

---

### Comparative Analysis

| Criterion | Waterfall | V Model | Spiral | Agile |
| --- | --- | --- | --- | --- |
| Structure | Linear phases | Linear with paired V&V | Iterative, risk-driven cycles | Iterative, time-boxed increments |
| Requirements stability needed | High | High | Moderate | Low |
| Handling of change | Poor | Formal, costly | Good per cycle | Excellent |
| Early risk reduction | Weak | Moderate | Strong | Moderate to strong (through early integration) |
| Verification emphasis | End of process | Planned per level | Per cycle | Continuous |
| Traceability | Good | Excellent | Moderate to good | Requires deliberate effort |
| Hardware suitability | Good | Excellent | Good | Limited without adaptation |
| Software/autonomy suitability | Poor | Moderate | Moderate | Excellent |
| Safety certification fit | Moderate | Excellent | Good | Requires tailoring |
| Management overhead | Low to moderate | Moderate | High | Moderate (with strong team discipline) |
| Customer involvement | Start and end | Start and end | Each cycle | Continuous |

#### Selection Guidance

```mermaid
flowchart TD
    A[Start: Characterize the Program] --> B{Requirements stable and well understood?}
    B -- Yes --> C{Safety-critical or regulated?}
    C -- Yes --> V[V Model]
    C -- No --> W[Waterfall]
    B -- No --> D{Dominant uncertainty is technical or programmatic risk?}
    D -- Yes --> S[Spiral]
    D -- No --> E{Predominantly software or autonomy?}
    E -- Yes --> AG[Agile]
    E -- No --> H[Hybrid: V Model backbone plus agile iteration]
```

---

### Hybrid Approaches in Robotics

Real robotic products typically combine models across subsystems and across time.

#### Common Hybrid Patterns

| Pattern | Description |
| --- | --- |
| **V Model backbone with agile inner loops** | System-level requirements, safety, and hardware follow a V; software subsystems iterate in sprints inside the V's implementation band |
| **Spiral for concept, V for production** | Early spirals retire the biggest technical risks with prototypes; once the design stabilizes, a V governs detailed design, verification, and certification |
| **Stage-gate with agile teams** | Program gates (concept, design freeze, pilot, production release) provide governance, while teams execute in sprints between gates |
| **Dual-cadence** | Hardware follows a slow cadence with synchronized "integration trains"; software ships continuously behind stable interface contracts |
| **Agile with a rolling safety case** | Safety requirements and hazard analyses are maintained as living artifacts, updated each iteration and re-baselined at release |

#### Integration Milestones for Dual-Cadence Programs

```mermaid
gantt
    title Dual-Cadence Robotics Program
    dateFormat  YYYY-MM-DD
    section Hardware (V Model)
    Requirements and Architecture   :h1, 2025-01-01, 60d
    Detailed Design and Prototype   :h2, after h1, 90d
    Verification and Validation     :h3, after h2, 90d
    section Software (Agile)
    Sprint 1-4                      :s1, 2025-02-01, 56d
    Sprint 5-8                      :s2, after s1, 56d
    Sprint 9-12                     :s3, after s2, 56d
    section Integration Trains
    Train 1 (sim + bench)           :milestone, m1, 2025-03-15, 0d
    Train 2 (prototype hardware)    :milestone, m2, 2025-06-15, 0d
    Train 3 (pilot build)           :milestone, m3, 2025-09-15, 0d
```

**Key Points**

- Stable **interface contracts** between hardware and software are what make dual-cadence hybrids workable.
- Integration trains create fixed synchronization points so that slow and fast cadences converge predictably.
- Safety-related artifacts should be baselined at defined points even when day-to-day development is iterative.

---

### Life Cycle Model Evaluation Metrics

Teams should measure whether the chosen model is working rather than assuming it is.

| Metric | What It Indicates |
| --- | --- |
| Requirements churn rate | Stability of requirements versus model assumptions |
| Defect detection phase distribution | How early defects are found; late clustering suggests weak feedback |
| Integration lead time | Time from component completion to system integration |
| Change lead time | Time to implement and verify a change |
| Rework percentage | Effort spent redoing completed work |
| Verification coverage | Proportion of requirements with completed verification evidence |
| Escaped defect rate | Defects found after release |
| Milestone predictability | Variance between planned and actual gate dates |

Defect cost growth is sometimes modeled as an exponential in the phase index $k$:

$$C(k) \approx C_0 \cdot r^{k}$$

where $C_0$ is the cost of fixing a defect in the earliest phase and $r > 1$ is a growth factor. [Inference] The value of $r$ is domain- and organization-specific and should be estimated from local data rather than assumed.

---

### Common Pitfalls

- **Model by habit rather than by fit.** Selecting Waterfall or Agile because of organizational tradition rather than requirement stability, risk, and regulatory context.
- **"Agile" without engineering discipline.** Skipping architecture, interface definition, or safety analysis under the banner of agility.
- **Late hardware-software integration.** Deferring integration to the end regardless of model; use simulation, mocks, and early integration builds.
- **Unversioned interfaces.** Letting iteration destabilize contracts between subsystems on different cadences.
- **Certification as an afterthought.** Failing to plan verification evidence and traceability from the beginning.
- **Unbounded spirals.** Iterating without explicit risk-retirement criteria or exit conditions.
- **Treating the V as purely sequential.** Applying the V without allowing iteration within and between levels.

---

### Practical Checklist

- [ ] Requirements stability, technical risk, and regulatory obligations are assessed before choosing a model.
- [ ] The model (or hybrid) is chosen per subsystem, and the interfaces between differing cadences are explicit.
- [ ] Verification and validation are planned when requirements are written.
- [ ] Highest-risk items are addressed early through prototypes, simulation, or analysis.
- [ ] Simulation and HIL infrastructure exist to decouple software iteration from hardware availability.
- [ ] Safety and certification artifacts are traceable and baselined at defined points.
- [ ] Gate criteria and exit conditions are defined for each phase, spiral, or release.
- [ ] Metrics are collected to confirm the model is delivering expected feedback and predictability.
- [ ] The process is reviewed and tailored as the program moves from concept to production and sustainment.

---

### Conclusion

Waterfall, V Model, Spiral, and Agile are complementary tools rather than competing doctrines. Waterfall and the V Model provide structure, traceability, and certification evidence for stable, safety-critical, or hardware-dominated work. Spiral concentrates effort on retiring the largest technical and programmatic risks before committing resources. Agile shortens feedback loops for software, perception, and autonomy behavior that must be tuned empirically. Effective robotics programs tailor these models to the project, typically anchoring hardware and safety in a V-shaped backbone while allowing iterative practices where change is cheap and feedback is valuable.

**Related Topics**

- Systems Engineering Vee and Decomposition/Integration Concepts
- Stage-Gate and Milestone Review Processes
- Incremental and Evolutionary Development Models
- Model-Based Systems Engineering (MBSE) and SysML
- Requirements Engineering and Traceability Management
- Verification and Validation Planning
- Functional Safety Life Cycles (ISO 26262, IEC 61508, ISO 13849)
- Continuous Integration, HIL, and Simulation-Based Testing
- Digital Twins in Lifecycle Management
- Configuration and Change Management
- Scaled Agile Frameworks (SAFe, LeSS) for Hardware-Software Programs