## Decomposition, Allocation and Traceability


### Overview

Requirements at the system level are too coarse to be implemented directly by mechanical, electrical, software, or operational elements. Three linked activities turn them into buildable, verifiable work:

- **Decomposition** breaks a parent requirement into more detailed child requirements at a lower level of the system hierarchy.
- **Allocation** assigns each requirement (or portion of one) to a specific architectural element, such as a subsystem, component, function, or human role.
- **Traceability** records the links among needs, requirements, architecture elements, verification artifacts, and other work products, so that coverage, impact, and rationale can be inspected.

In Robotics & Automation, one system-level statement (for example, a protective stop time) commonly spans sensors, safety controllers, drives, brakes, and software. Without disciplined decomposition, allocation, and traceability, the timing budget is not partitioned, responsibilities are unclear, and change impact cannot be assessed.

**Key Points**

- Decomposition and allocation are iterative and interleaved with architecture design; the architecture chosen determines which child requirements exist.
- Each derived requirement should either trace to a parent or be explicitly justified as a *derived requirement* with its own rationale.
- Budgets (time, mass, power, error, reliability) are the main mechanism for decomposing quantitative performance requirements.
- Traceability is bidirectional: *forward* (from source toward implementation and verification) and *backward* (from implementation or test toward source).
- Quality criteria for individual requirements (singular, verifiable, unambiguous) apply equally to derived child requirements.

---

### Requirement Levels and Terminology

A typical hierarchy for a robotic system:

| Level | Name | Example Content |
| --- | --- | --- |
| L0 | Stakeholder needs / mission | "Palletize mixed cartons safely alongside operators" |
| L1 | System requirements | Cycle time, safety response, availability of the whole cell |
| L2 | Subsystem requirements | Manipulator, end effector, vision, safety controller, conveyor, cell controller |
| L3 | Component / software item requirements | Servo drive, encoder, motion-planning service, safety PLC logic |
| L4 | Detailed design / implementation | Firmware modules, part drawings, configuration parameters |

Key terms:

- **Parent / child requirement:** a child refines or implements a portion of the parent.
- **Derived requirement:** a requirement not directly stated by a stakeholder but implied by the chosen architecture or a design decision (for example, a heartbeat message rate arising from the choice of a distributed safety architecture).
- **Allocated requirement:** a requirement assigned unchanged (or with minor adaptation) to a lower-level element.
- **Flow-down:** passing requirements from a higher to a lower level.
- **Design input vs. requirement:** a design decision that constrains lower levels becomes a requirement only when it is captured, justified, and traceable.

---

### Decomposition Strategies

#### 1. Functional Decomposition

Break a system function into sub-functions until each can be assigned to a single element.



```
F1 Palletize carton
 ├── F1.1 Detect carton position
 ├── F1.2 Plan grasp and placement motion
 ├── F1.3 Execute motion
 │    ├── F1.3.1 Compute joint trajectory
 │    └── F1.3.2 Drive joints
 ├── F1.4 Grip carton
 └── F1.5 Monitor safety zone
```

Requirements are then written for each function, including its inputs, outputs, and timing.

#### 2. Physical / Structural Decomposition

Decompose by product structure (a product breakdown structure): cell → robot → arm → joint → motor/gearbox/encoder. Useful for mass, power, thermal, and reliability requirements.

#### 3. Scenario / Mode-Based Decomposition

Decompose by operating mode or use case (startup, automatic, manual teach, fault, recovery, maintenance). Each mode gets its own requirements so behavior in one mode is not blended with another.

#### 4. Quality-Attribute Budgeting

Partition a system-level quantitative target across contributors. Examples appear below.

#### 5. Decomposition by Interface

Identify the interfaces between elements (electrical, communication, mechanical, data) and derive interface requirements for each side, so both sides of every interface are covered.

**Choosing a strategy:** Real projects combine them: functional decomposition to find what must happen, physical decomposition to find where it happens, and budgeting to set the numbers. Which strategy dominates depends on the domain and organizational structure.

---

### Decomposition Rules of Thumb

- **Completeness of decomposition:** the children together should fully satisfy the parent under stated assumptions. If not, a gap exists.
- **No contradiction:** children must not conflict with the parent or each other.
- **Avoid over-decomposition:** stop when a requirement can be assigned to one owner and verified directly.
- **Preserve intent:** record the rationale for why children satisfy the parent, especially when a split is not obvious.
- **Keep children singular and verifiable:** decomposition is not an excuse for compound statements.
- **Prefer solution-neutral parents, solution-specific children:** design choices enter at lower levels, tagged as derived requirements with rationale.
- **Traceable margin:** hold management reserve at a defined level rather than hiding margin inside each child.

---

### Worked Example: Decomposing a Protective-Stop Requirement

**Parent (L1):**



```
SYS-SAF-010  When a person enters the cell's monitored perimeter while the cell
             is in automatic mode, the cell shall bring all hazardous motion to a
             standstill within 400 ms.
```

The end-to-end response chain and its timing budget:

$$T_{\text{total}} = T_{\text{detect}} + T_{\text{process}} + T_{\text{comm}} + T_{\text{actuate}} + T_{\text{brake}} \le T_{\text{req}}$$

Illustrative allocation (values are for demonstration only; real numbers depend on hardware, standards, and risk assessment):

| Contributor | Allocated Element | Budget (ms) |
| --- | --- | --- |
| $T_{\text{detect}}$ | Safety laser scanner (response time) | 90 |
| $T_{\text{process}}$ | Safety controller logic cycle | 30 |
| $T_{\text{comm}}$ | Safety fieldbus transport | 40 |
| $T_{\text{actuate}}$ | Servo drive safe-torque-off reaction | 20 |
| $T_{\text{brake}}$ | Manipulator stopping time (from STO to standstill) | 170 |
| Margin | Held at system level | 50 |
| **Total** |  | **400** |

Check: $90 + 30 + 40 + 20 + 170 + 50 = 400$ ms.

**Child requirements (L2/L3):**



```
SUB-VIS-003   The perimeter scanner shall output a protective-field violation
              signal within 90 ms of an object entering the protective field.
              Parent: SYS-SAF-010

SUB-SFC-005   The safety controller shall evaluate its safety inputs and update
              its safety outputs within a 30 ms worst-case cycle.
              Parent: SYS-SAF-010

SUB-COM-002   The safety network shall transport a safety signal between any
              two safety nodes within 40 ms worst-case.
              Parent: SYS-SAF-010

SUB-DRV-004   Each servo drive shall remove torque within 20 ms of a safe-torque-off
              request.
              Parent: SYS-SAF-010

SUB-MAN-007   The manipulator shall reach standstill within 170 ms of torque
              removal, at maximum rated payload and speed.
              Parent: SYS-SAF-010
```

**Derived requirement example:**



```
SUB-SFC-009   The safety controller shall declare a communication fault if a
              safety node's heartbeat is absent for more than 2 consecutive
              cycles.
              Parent: none (derived from the distributed safety architecture)
              Rationale: Needed to detect loss of a safety node so that the
                         stop chain in SYS-SAF-010 is not silently defeated.
```

**Verification linkage:** the parent is verified by an end-to-end measurement test; children are verified at subsystem or component level. Both are needed, because the sum of verified parts does not by itself prove the chain performs as required (interactions, jitter, and worst-case alignment may differ).

---

### Allocation

Allocation assigns requirements to architecture elements. It answers "who is responsible for satisfying this?"

#### Allocation Targets

| Target Type | Example |
| --- | --- |
| Hardware element | Servo drive, scanner, brake |
| Software element | Motion planner, safety logic, HMI |
| Mechanical structure | Frame, guarding, gripper body |
| Human / procedural | Operator lockout-tagout step, maintenance task |
| External system | Warehouse management system, facility power |

#### Allocation Types

- **Full allocation:** the whole requirement goes to one element.
- **Partial allocation (split):** the requirement is divided, usually via a budget, among several elements.
- **Shared allocation:** several elements must cooperate; each receives a child requirement, and an interface requirement covers the cooperation.
- **Allocation to procedure:** the requirement is met by a human or process step rather than technology; the assumption must be recorded and verified by inspection or demonstration.

#### Allocation Matrix

A matrix relates requirements to elements. `A` marks an allocation.

| Requirement | Scanner | Safety Controller | Fieldbus | Servo Drive | Manipulator | Operator Procedure |
| --- | --- | --- | --- | --- | --- | --- |
| SYS-SAF-010 (protective stop) | A | A | A | A | A |  |
| SYS-SAF-011 (restart requires manual reset) |  | A |  |  |  | A |
| SYS-PER-002 (cycle time) |  |  |  | A | A |  |

Review the matrix for two defects:

- **Empty row:** a requirement with no allocation is not being implemented.
- **Empty column:** an element with no requirements may be unnecessary, or requirements for it may be missing.

#### Allocation Criteria

Factors architects weigh when choosing where to allocate:

- **Capability and maturity:** which element can realistically satisfy the requirement.
- **Cohesion and coupling:** keep related responsibilities together; minimize cross-element dependencies.
- **Interface complexity:** allocations that create many or fast interfaces are costly.
- **Safety and integrity:** safety functions are typically isolated in elements with suitable integrity; mixing safety and non-safety functions increases assurance effort.
- **Cost, mass, power, volume:** consider budget effects.
- **Reuse and supplier constraints:** commercial off-the-shelf components come with fixed capabilities that may dictate the allocation.
- **Team and organizational boundaries:** allocation often follows supplier or team responsibilities, which can be a benefit (clear ownership) and a risk (integration seams).
- **Testability:** prefer allocations that can be verified at the level where they are assigned.

---

### Budget Types for Quantitative Allocation

| Budget | Allocation Approach | Composition Rule (Typical) |
| --- | --- | --- |
| Timing / latency | Sum along a serial chain | Worst-case sum; parallel branches take the maximum |
| Positioning error | Root-sum-square (independent errors) or worst-case sum | $\sigma_{\text{total}} = \sqrt{\sum_i \sigma_i^2}$ for independent random errors |
| Mass | Sum of element masses plus margin | Simple sum |
| Power | Sum of loads by mode, including peak and average | Sum per mode |
| Reliability (series) | Product of element reliabilities | $R_{\text{sys}} = \prod_i R_i$ |
| Failure rate (series) | Sum of element failure rates | $\lambda_{\text{sys}} = \sum_i \lambda_i$ |
| Availability | Function of MTBF and MTTR | $A = \dfrac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$ |

**Example: positioning accuracy budget.** A system requirement demands a tool-tip positioning error of no more than 0.30 mm ($1\sigma$-equivalent basis assumed here for illustration). Assuming independent error sources:

$$\sigma_{\text{sys}} = \sqrt{\sigma_{\text{kin}}^2 + \sigma_{\text{enc}}^2 + \sigma_{\text{thermal}}^2 + \sigma_{\text{cal}}^2}$$

| Source | Allocated $\sigma$ (mm) | $\sigma^2$ |
| --- | --- | --- |
| Kinematic model error | 0.15 | 0.0225 |
| Encoder resolution/noise | 0.10 | 0.0100 |
| Thermal drift | 0.12 | 0.0144 |
| Calibration residual | 0.08 | 0.0064 |
| **Sum of squares** |  | **0.0533** |

$\sigma_{\text{sys}} = \sqrt{0.0533} \approx 0.231$ mm, which is below 0.30 mm and leaves margin of about 0.07 mm. The independence assumption should itself be stated and checked; correlated errors invalidate the RSS combination and require a more conservative treatment.

**Example: series reliability allocation.** For a series system with target failure rate $\lambda_{\text{sys}} = 50$ FIT per unit-hour-equivalent basis chosen for illustration, an equal apportionment across five elements gives:

$$\lambda_i = \frac{\lambda_{\text{sys}}}{n} = \frac{50}{5} = 10 \text{ FIT each}$$

Real allocations weight by complexity, known component rates, and criticality rather than splitting equally.

---

### Traceability

#### Purpose

- **Coverage:** confirm every need is addressed and every requirement is implemented and verified.
- **Impact analysis:** identify what is affected when a requirement, design element, or test changes.
- **Justification:** show why each element exists, and detect unnecessary work ("gold plating").
- **Compliance evidence:** demonstrate to auditors and certification bodies that safety requirements are implemented and verified.
- **Change control and reuse:** support controlled evolution and reuse across product variants.

#### Trace Link Types

| Link Type | From → To | Meaning |
| --- | --- | --- |
| Derive / refine | Parent requirement → child requirement | Child elaborates parent |
| Satisfy | Design/architecture element → requirement | Element implements the requirement |
| Allocate | Requirement → architecture element | Responsibility assignment |
| Verify | Test/analysis/inspection → requirement | Evidence that requirement is met |
| Source | Requirement → stakeholder need, standard clause, or hazard | Origin of the requirement |
| Mitigate | Requirement → hazard | Requirement reduces a risk |
| Conflict / depend | Requirement ↔ requirement | Coupling that affects change |
| Implement | Code/hardware artifact → design element | Realization in lower-level artifacts |

(The SysML modeling language defines analogous relationships such as *deriveReqt*, *satisfy*, *verify*, *refine*, and *copy*; consult the SysML version your tools support for exact semantics.)

#### Directions

- **Forward traceability:** need → requirement → design → implementation → test. Answers "is everything asked for being built and checked?"
- **Backward traceability:** test → requirement → need. Answers "why does this exist, and does it trace to a real need?"
- **Horizontal traceability:** across peers at the same level, such as interface partners or variant configurations.
- **Vertical traceability:** across levels of the hierarchy.

#### Trace Structure

```mermaid
flowchart TD
    N[Stakeholder Need / Hazard H-004] -->|source| R1[SYS-SAF-010 Protective stop]
    R1 -->|derive| R2[SUB-VIS-003 Scanner response]
    R1 -->|derive| R3[SUB-SFC-005 Safety controller cycle]
    R1 -->|derive| R4[SUB-DRV-004 Drive torque removal]
    R2 -->|allocate| E1[Safety Laser Scanner]
    R3 -->|allocate| E2[Safety Controller]
    R4 -->|allocate| E3[Servo Drive]
    E1 -->|satisfy| R2
    E2 -->|satisfy| R3
    E3 -->|satisfy| R4
    T1[Test TC-101 Scanner response] -->|verify| R2
    T2[Test TC-102 Cycle time] -->|verify| R3
    T3[Test TC-103 STO reaction] -->|verify| R4
    T4[Test TC-200 End-to-end stop time] -->|verify| R1
```

#### Traceability Matrix

A requirements traceability matrix (RTM) is a tabular view of links.

| Req ID | Source | Parent | Allocated To | Design Element | Verification | Test Case | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SYS-SAF-010 | Hazard H-004 | NEED-012 | Cell (system) | Safety architecture SA-01 | Test | TC-200 | Approved |
| SUB-VIS-003 |  | SYS-SAF-010 | Scanner | SCN-01 | Test | TC-101 | Approved |
| SUB-SFC-005 |  | SYS-SAF-010 | Safety controller | SFC-LOGIC-01 | Test | TC-102 | Approved |
| SUB-DRV-004 |  | SYS-SAF-010 | Servo drive | DRV-STO | Test | TC-103 | Draft |
| SUB-SFC-009 | (derived) | none | Safety controller | SFC-LOGIC-04 | Test | TC-110 | Draft |

Derived requirements with no parent are flagged for rationale review rather than treated as errors.

#### Coverage Metrics

Simple metrics used to monitor trace health:

$$\text{Allocation coverage} = \frac{\text{requirements with at least one allocation}}{\text{total requirements}}$$



$$\text{Verification coverage} = \frac{\text{requirements with at least one verification link}}{\text{total requirements}}$$

Additional checks:

- **Orphan requirement:** no parent and no derived-requirement rationale.
- **Dangling requirement:** no children, no allocation, or no verification.
- **Orphan test:** a test with no requirement to verify.
- **Suspect link:** a link whose endpoint changed after the link was last reviewed.

A coverage metric of 100% shows that links exist, not that the links are *correct or sufficient*. Link quality requires review.

---

### Interfaces and Traceability

Allocation creates interfaces, and each interface needs requirements on both sides:

| Interface | Provider Requirement | Consumer Requirement |
| --- | --- | --- |
| Scanner → Safety controller (OSSD-style safety signal) | Scanner shall assert the violation output within 90 ms | Safety controller shall sample the scanner input every cycle and treat absence of signal as violation |
| Safety controller → Servo drive (STO) | Controller shall de-energize the STO output on any stop demand | Drive shall remove torque within 20 ms of STO de-energization |
| Cell controller → Robot (task commands) | Cell controller shall issue commands with defined message format | Robot controller shall reject malformed commands and report an error code |

Best practice is to place interface requirements in a dedicated Interface Control Document (ICD) or interface model, with each interface requirement traced from the parent system requirement and to both allocated elements.

---

### Tooling and Data Models

Traceability is managed in different ways, with tradeoffs:

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| Spreadsheet RTM | Low barrier, flexible | Manual, drifts out of date, weak change tracking |
| Requirements management tools (e.g., DOORS-family, Jama-type, Polarion-type) | Link types, baselines, suspect-link flagging, access control | Cost, setup, learning curve |
| Model-based (SysML/MBSE tools) | Links tied to architecture model, consistency checks | Modeling effort, tool specificity |
| Repository-based text (Markdown/YAML in version control) | Diffable, reviewable, integrates with CI | Requires conventions and custom tooling |
| Application lifecycle management integrations | Links to code, issues, tests | Dependent on tool integration quality |

Specific product capabilities vary by version; verify against current documentation before selecting a tool.

#### Illustrative Text-Based Requirement Record

```yaml
id: SUB-DRV-004
text: Each servo drive shall remove torque within 20 ms of a safe-torque-off request.
type: performance
level: L3
parents: [SYS-SAF-010]
derived: false
allocated_to: [servo_drive]
rationale: Portion of the 400 ms protective-stop budget assigned to actuation.
verification:
  method: test
  case: TC-103
  criteria: "Torque removed <= 20 ms in 30 consecutive trials"
status: draft
```

#### Minimal Python Trace-Consistency Check

```python
from collections import defaultdict

requirements = {
    "SYS-SAF-010": {"parents": [], "allocated_to": ["cell"], "verified_by": ["TC-200"], "derived": False},
    "SUB-VIS-003": {"parents": ["SYS-SAF-010"], "allocated_to": ["scanner"], "verified_by": ["TC-101"], "derived": False},
    "SUB-DRV-004": {"parents": ["SYS-SAF-010"], "allocated_to": ["servo_drive"], "verified_by": [], "derived": False},
    "SUB-SFC-009": {"parents": [], "allocated_to": ["safety_controller"], "verified_by": ["TC-110"], "derived": True},
    "SUB-XYZ-001": {"parents": [], "allocated_to": [], "verified_by": [], "derived": False},
}

children = defaultdict(list)
for rid, r in requirements.items():
    for p in r["parents"]:
        children[p].append(rid)

for rid, r in requirements.items():
    if not r["parents"] and not r["derived"] and rid != "SYS-SAF-010":
        print(f"{rid}: orphan (no parent, not marked derived)")
    if not r["allocated_to"]:
        print(f"{rid}: no allocation")
    if not r["verified_by"]:
        print(f"{rid}: no verification link")

top_level = {rid for rid, r in requirements.items() if not r["parents"] and not r["derived"]}
for rid in top_level:
    if rid.startswith("SYS") and not children[rid]:
        print(f"{rid}: no children (undecomposed)")
```

**Output**



```
SUB-DRV-004: no verification link
SUB-XYZ-001: orphan (no parent, not marked derived)
SUB-XYZ-001: no allocation
SUB-XYZ-001: no verification link
```

Line ordering follows dictionary insertion order in current Python versions. The script is a teaching sketch; a production check would also handle multi-level cycles, suspect links, and link-type validation.

---

### Decomposition and Allocation Workflow

```mermaid
flowchart TD
    A[Baselined parent requirements] --> B[Develop candidate architecture]
    B --> C[Decompose into child requirements]
    C --> D[Allocate requirements to elements]
    D --> E[Define interfaces and budgets]
    E --> F{Children satisfy parent? Budgets close?}
    F -- No --> B
    F -- Yes --> G[Create trace links and derived-requirement rationale]
    G --> H[Review: coverage, consistency, verifiability]
    H -- Defects --> C
    H -- Accepted --> I[Baseline child requirements]
    I --> J[Plan verification at each level]
    J --> K[Change control and impact analysis]
    K --> A
```

---

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="12">
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14">Decomposition, Allocation and Verification Trace (svg_diagram)</text>
<rect x="240" y="40" width="220" height="44" fill="#dbeafe" stroke="#1e40af" />
<text x="350" y="60" text-anchor="middle">SYS-SAF-010</text>
<text x="350" y="76" text-anchor="middle" font-size="11">Stop within 400 ms</text>
<line x1="350" y1="84" x2="90" y2="130" stroke="#333" />
<line x1="350" y1="84" x2="220" y2="130" stroke="#333" />
<line x1="350" y1="84" x2="350" y2="130" stroke="#333" />
<line x1="350" y1="84" x2="480" y2="130" stroke="#333" />
<line x1="350" y1="84" x2="610" y2="130" stroke="#333" />
<text x="200" y="112" font-size="11" fill="#555">derive</text>
<rect x="30" y="130" width="120" height="44" fill="#dcfce7" stroke="#166534" />
<text x="90" y="150" text-anchor="middle">SUB-VIS-003</text>
<text x="90" y="166" text-anchor="middle" font-size="11">90 ms</text>
<rect x="160" y="130" width="120" height="44" fill="#dcfce7" stroke="#166534" />
<text x="220" y="150" text-anchor="middle">SUB-SFC-005</text>
<text x="220" y="166" text-anchor="middle" font-size="11">30 ms</text>
<rect x="290" y="130" width="120" height="44" fill="#dcfce7" stroke="#166534" />
<text x="350" y="150" text-anchor="middle">SUB-COM-002</text>
<text x="350" y="166" text-anchor="middle" font-size="11">40 ms</text>
<rect x="420" y="130" width="120" height="44" fill="#dcfce7" stroke="#166534" />
<text x="480" y="150" text-anchor="middle">SUB-DRV-004</text>
<text x="480" y="166" text-anchor="middle" font-size="11">20 ms</text>
<rect x="550" y="130" width="120" height="44" fill="#dcfce7" stroke="#166534" />
<text x="610" y="150" text-anchor="middle">SUB-MAN-007</text>
<text x="610" y="166" text-anchor="middle" font-size="11">170 ms</text>
<line x1="90" y1="174" x2="90" y2="214" stroke="#333" />
<line x1="220" y1="174" x2="220" y2="214" stroke="#333" />
<line x1="350" y1="174" x2="350" y2="214" stroke="#333" />
<line x1="480" y1="174" x2="480" y2="214" stroke="#333" />
<line x1="610" y1="174" x2="610" y2="214" stroke="#333" />
<text x="60" y="198" font-size="11" fill="#555">allocate</text>
<rect x="30" y="214" width="120" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="90" y="238" text-anchor="middle">Scanner</text>
<rect x="160" y="214" width="120" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="220" y="238" text-anchor="middle">Safety controller</text>
<rect x="290" y="214" width="120" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="350" y="238" text-anchor="middle">Safety fieldbus</text>
<rect x="420" y="214" width="120" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="480" y="238" text-anchor="middle">Servo drive</text>
<rect x="550" y="214" width="120" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="610" y="238" text-anchor="middle">Manipulator</text>
<rect x="30" y="284" width="640" height="30" fill="#f3e8ff" stroke="#6b21a8" />
<text x="350" y="304" text-anchor="middle">Verify: component tests (TC-101..103) + end-to-end stop-time test (TC-200)</text>
</svg>

---

### Handling Change: Impact Analysis

When a requirement changes, traceability supports a structured impact analysis:

1. **Identify the changed item** (for example, the stop-time requirement tightens from 400 ms to 300 ms).
2. **Traverse links forward** to find children, allocated elements, design artifacts, and verification cases.
3. **Traverse links backward** to find the source need or hazard and confirm the change is consistent with it.
4. **Traverse horizontally** to find interface partners and other requirements sharing the budget.
5. **Re-run budget arithmetic** to see whether the new target is achievable or which allocations must change.
6. **Mark suspect links** and re-review affected requirements, designs, and tests.
7. **Estimate effort and risk**, then decide through change control.

In the stop-time example, tightening to 300 ms removes 100 ms from a budget that currently has only 50 ms of margin, so at least one component allocation (most plausibly the manipulator stopping time) must change, which in turn may drive a brake or payload design decision.

---

### Common Pitfalls

**Key Points**

- **Decomposition without a parent-satisfaction argument:** children are listed but no reasoning shows they collectively meet the parent.
- **Allocating to "the system" or "software":** allocations must reach an element with a single accountable owner.
- **Budget without margin or without an owner for margin:** contingency disappears silently.
- **Unstated independence assumptions:** using root-sum-square on correlated errors understates risk.
- **Missing interface requirements:** each side is assumed to "just work," producing integration failures.
- **Traceability as a late documentation exercise:** links reconstructed after the fact tend to be incomplete and unreliable.
- **Over-linking:** linking everything to everything makes impact analysis noisy and links untrustworthy. Define link types and minimum link rules.
- **Ignoring derived requirements:** architecture choices generate real needs (heartbeats, diagnostics, calibration) that must be captured.
- **Confusing coverage with correctness:** 100% traced does not mean 100% correct.
- **Verifying only at the component level:** emergent behavior, such as timing alignment, requires system-level verification.
- **Stale baselines:** allocations and links drift from the actual design if change control is weak.

---

### Practical Guidelines

- Decompose alongside architecture design; do not finalize child requirements before the architecture is stable enough to allocate them.
- Give every derived requirement a rationale and, where relevant, an origin (architecture decision or analysis).
- Maintain unique, stable IDs that do not encode volatile information such as ownership or location in a document.
- Define link types, minimum trace rules per requirement type (for example, every safety requirement must link to a hazard and a verification case), and review them periodically.
- Automate consistency checks in the requirement repository or CI pipeline.
- Baseline at each level and use suspect-link flagging after changes.
- Include human and procedural allocations in the trace so that assumptions about operators are visible and verified.
- Regulatory and certification contexts may require specific trace evidence; consult the applicable standard for the expected content and depth.

---

### Conclusion

Decomposition converts system-level requirements into implementable child requirements using functional, physical, mode-based, budget-based, and interface-based strategies. Allocation assigns those requirements to accountable elements through explicit matrices and quantitative budgets, and it generates the interfaces and derived requirements that the architecture needs. Traceability binds needs, requirements, architecture elements, and verification evidence into a navigable structure that supports coverage checks, impact analysis, and compliance. For Robotics & Automation, where timing, safety, accuracy, and reliability targets span many subsystems, these three practices together keep the requirement set coherent from stakeholder need to verified implementation.

**Related Topics**

- Interface control documents and interface requirement specification
- Technical performance measures and budget management
- Verification and validation planning and test-case derivation
- Hazard analysis and safety requirement derivation (HAZOP, FMEA, STPA)
- SysML requirement, block, and allocation diagrams
- Requirements baselining and configuration management
- Change impact analysis and suspect-link management
- Architecture trade studies and design structure matrices
- Reliability apportionment and availability modeling
- Variant and product-line requirements management