## Definition of Ready and Definition of Done


### Overview

The **Definition of Ready (DoR)** and the **Definition of Done (DoD)** are two complementary *quality gates* used in iterative and incremental development to control work at its entry and exit points.

- **Definition of Ready (DoR)** is a shared checklist describing the conditions a work item (typically a user story, task, or spike) must satisfy **before** the team commits to starting it, for example, before it is pulled into a sprint. It answers: *"Is this item understood well enough to be worked on without stalling?"*
- **Definition of Done (DoD)** is a formal, shared description of the state an increment must reach for the work to be considered **complete** and potentially releasable. It answers: *"Is this item finished to the agreed level of quality?"*

The DoD is a first-class element of Scrum: the Scrum Guide describes it as a formal description of the state of the Increment when it meets the quality measures required for the product, and states that if a Product Backlog item does not meet the Definition of Done, it cannot be released or even presented at the Sprint Review. The DoR, by contrast, is a **widely used practice** but is **not** part of the official Scrum framework, and some practitioners caution that treating it as a rigid gate can reintroduce phase-gate behavior and stall flow. [Inference] Teams that use a DoR generally treat it as a lightweight conversation aid rather than a contractual barrier.

In **robotics and automation**, both definitions become richer than in pure software because an item may span **mechanical, electrical, firmware, software, simulation, safety, and field-validation concerns**. A story such as *"The AMR shall stop within 0.5 m when a person enters the protective zone"* is not "done" merely because code compiles; it requires evidence from simulation, hardware-in-the-loop (HIL) testing, safety verification, and often physical trials.

**Key Points**

- DoR controls **input quality**; DoD controls **output quality**.
- The DoD is a **commitment to quality and transparency**; it prevents "done except for testing" and hidden technical debt.
- Both are **team-owned**, **explicit**, **visible**, and **inspectable** artifacts that evolve through retrospectives.
- Robotics DoDs typically layer **multiple levels** (item, increment, release, and hardware/safety milestone) because not every criterion applies at every granularity.
- Safety-critical items require DoD criteria tied to **traceability, independent review, and verification evidence**; details vary by standard and integrity level.

---

### Purpose and Benefits

| Aspect | Definition of Ready | Definition of Done |
| --- | --- | --- |
| **Position in workflow** | Entry criterion (before work starts) | Exit criterion (before work is accepted) |
| **Primary question** | Can we start without blocking? | Is it complete to the agreed standard? |
| **Owner** | Team, in collaboration with the Product Owner | Team (Scrum: the Developers), aligned with organizational standards |
| **Main benefit** | Reduces mid-sprint surprises, ambiguity, and rework | Ensures consistent quality, transparency, and releasability |
| **Failure mode if absent** | Items stall due to missing information, dependencies, or hardware | Hidden incompleteness, integration surprises, accumulating debt |
| **Failure mode if excessive** | Rigid gatekeeping, up-front specification (mini-waterfall) | Overly heavy process, slow delivery, criteria ignored in practice |

---

### Relationship to Other Agile Artifacts

| Concept | Description | Relationship |
| --- | --- | --- |
| **Acceptance Criteria (AC)** | Conditions specific to a *single* backlog item that define its functional correctness | AC are item-specific; DoD is generic and applies to *all* items |
| **Definition of Done** | Common quality bar for all items | Item is complete only when AC **and** DoD are both satisfied |
| **Definition of Ready** | Preconditions to start a specific item | Helps ensure AC exist and are testable before commitment |
| **Sprint Goal** | Objective for the sprint | DoD applies to work that supports it |
| **Increment** | Sum of completed backlog items | Must satisfy the DoD to count as an Increment |
| **Working agreements** | Team behavioral norms | Related but distinct; DoD is about work-product quality |
| **Definition of Release / Release criteria** | Conditions for shipping to customers or production | Often a superset of the item-level DoD |

```mermaid
flowchart LR
    IDEA[Backlog Item Proposed] --> REF[Backlog Refinement]
    REF --> DOR{Meets Definition of Ready?}
    DOR -->|No| REF
    DOR -->|Yes| PLAN[Sprint Planning: Committed]
    PLAN --> DEV[Development and Verification]
    DEV --> AC{Acceptance Criteria Met?}
    AC -->|No| DEV
    AC -->|Yes| DOD{Meets Definition of Done?}
    DOD -->|No| DEV
    DOD -->|Yes| INC[Part of Increment]
    INC --> REVIEW[Sprint Review]
```

---

### Definition of Ready in Depth

#### Characteristics of a Good DoR

A useful DoR is:

- **Lightweight**: a handful of criteria, not a long form.
- **Negotiated and understood** by the team and the Product Owner.
- **Conversation-oriented**: it prompts shared understanding rather than replacing it.
- **Flexible**: an item can enter a sprint with a documented, accepted exception (for example, a spike whose purpose is to remove uncertainty).
- **Evolving**: adjusted when the team observes recurring failure patterns (items stalled for the same reason).

#### The INVEST Heuristic

DoR criteria frequently draw on the **INVEST** mnemonic for user stories:

| Letter | Meaning | Robotics Interpretation |
| --- | --- | --- |
| **I**ndependent | Minimal dependencies on other items | Story does not require a not-yet-delivered hardware revision |
| **N**egotiable | Details can be discussed | Sensor choice or algorithm approach remains open until refinement |
| **V**aluable | Delivers value to a stakeholder | Ties to an operator outcome, safety goal, or operational metric |
| **E**stimable | Team can size it | Unknowns reduced enough to estimate, or a spike is created |
| **S**mall | Fits within one iteration | Sliced vertically (for example, "detect and stop for one obstacle class in simulation") |
| **T**estable | Verifiable | Measurable pass/fail criteria, defined test environment |

#### Typical DoR Criteria

**General criteria**

- The item has a clear **title and description** that states the *who, what, and why*.
- **Acceptance criteria** are written, testable, and agreed with the Product Owner.
- The item is **sized/estimated** by the team (or flagged as a spike).
- **Dependencies** (other items, teams, suppliers) are identified and either resolved or scheduled.
- The item **fits within a sprint** or is split.
- **Priority and value** are clear to the team.

**Robotics-specific criteria**

- **Target platform and hardware revision** are identified (for example, "controller board rev C, arm firmware v2.3").
- **Required hardware, test rigs, and lab availability** are confirmed (for example, HIL bench reserved).
- **Sensor and actuator interfaces** are documented (message types, timing, coordinate frames, units).
- **Operating conditions** are stated (payload, speed range, lighting, floor surface, ODD assumptions).
- **Simulation scenario or dataset** exists or is planned for verification.
- **Safety relevance** is assessed: does the item affect a safety function or safety requirement? If yes, linked hazard and requirement IDs are recorded.
- **Non-functional requirements** (latency, throughput, memory footprint, real-time deadlines) are quantified.
- **Regulatory or compliance impact** is flagged.
- **Data requirements** (labeled data, calibration data) are available for perception or learning-based items.

#### DoR Levels

Some teams use different readiness criteria by item type:

| Item Type | Readiness Emphasis |
| --- | --- |
| **User story (feature)** | Value, acceptance criteria, testability, estimate |
| **Technical task / enabler** | Objective, scope, impact on architecture, verification method |
| **Spike / research** | Question to answer, time-box, expected output (decision, prototype, report) |
| **Bug / defect** | Reproduction steps, logs, affected versions, severity |
| **Hardware-dependent item** | Hardware availability, lead time, interface definition |
| **Safety-related item** | Linked hazards/requirements, required independence and review, verification method |

**Example (DoR checklist as a story template, Markdown)**

```markdown
### Story: Emergency stop on protective-zone intrusion (AMR)

**Value statement:** As a warehouse operator, I want the AMR to stop when a person enters its
protective zone so that collision risk is reduced.

**Readiness checklist**
- [x] Acceptance criteria written and reviewed with Product Owner
- [x] Linked safety requirement: SR-0142 (hazard H-07)
- [x] Target hardware: AMR-B rev C, safety LiDAR firmware 1.8
- [x] HIL bench booked for sprint week 2
- [x] Simulation scenario `person_intrusion_v1` available
- [x] Latency budget defined: detection-to-brake command <= 100 ms [placeholder value]
- [x] Estimate agreed (5 points); fits in one sprint
- [ ] Independent reviewer identified for safety-related change  <-- open item, discuss in planning
```

The latency value and identifiers above are placeholders for illustration; real values derive from the project's hazard analysis and system design.

---

### Definition of Done in Depth

#### Characteristics of a Good DoD

A useful DoD is:

- **Explicit and verifiable**: every criterion can be checked yes/no with evidence.
- **Shared and consistent** across the team (and aligned with organizational standards where multiple teams contribute to one integrated product).
- **Achievable within the iteration**: criteria that cannot be met in a sprint should be moved to a higher-level definition (for example, release-level).
- **Visible**: posted in the team space, tracker, or pull-request template.
- **Automated where possible**: continuous integration (CI) pipelines enforce criteria without relying on memory.
- **Evolving**: strengthened as the team matures; never quietly weakened under schedule pressure.

Per the Scrum Guide, if there is an organizational standard for the Definition of Done, the team must follow it as a minimum; if none exists, the Scrum Team defines its own. Where multiple teams work on one product, they mutually define and comply with the same DoD.

#### Layered Definitions

Robotics products cannot verify everything at every level, so DoD is usually layered:

```mermaid
flowchart TD
    subgraph L1[Level 1: Item / Story DoD]
        A1[Code reviewed and merged]
        A2[Unit tests pass]
        A3[Static analysis clean]
        A4[Acceptance criteria verified in simulation]
    end
    subgraph L2[Level 2: Sprint / Increment DoD]
        B1[Integration tests on HIL pass]
        B2[Regression suite passes]
        B3[Increment demonstrated on target hardware]
        B4[Documentation and traceability updated]
    end
    subgraph L3[Level 3: Release DoD]
        C1[System validation and field trial evidence]
        C2[Safety case and V&V report updated]
        C3[Performance benchmarks meet targets]
        C4[Release notes, migration, rollback plan]
    end
    subgraph L4[Level 4: Milestone or Certification DoD]
        D1[Independent assessment complete]
        D2[Regulatory evidence package approved]
    end
    L1 --> L2 --> L3 --> L4
```

| Level | Scope | Typical Frequency | Examples of Criteria |
| --- | --- | --- | --- |
| **Item / Story** | A single backlog item | Continuously | Peer review, unit tests, static analysis, acceptance criteria verified |
| **Sprint / Increment** | Integrated work at sprint end | Every sprint | Integration on target hardware or HIL, regression, demo-ready |
| **Release** | A version shipped to customers/sites | Per release | Field trial results, performance targets, security scan, release notes |
| **Milestone / Certification** | Programme-level gate | Per gate | Independent safety assessment, compliance package |

#### Typical DoD Criteria

**Code and build quality**

- Code is **peer reviewed** and merged to the mainline via pull request.
- Build passes on the **CI pipeline** for all supported targets (for example, x86 dev machine, ARM target, cross-compiled firmware).
- **Static analysis** and linters report no new violations above the agreed threshold; suppressions are justified.
- **Coding standard** compliance verified (for example, a MISRA subset for safety-related code) [project-specific choice].
- No new compiler warnings (warnings-as-errors where practical).

**Testing**

- **Unit tests** written and passing; coverage meets the team's threshold (for example, statement or branch coverage target for the affected modules).
- **Integration tests** pass (component-level, message interfaces, middleware).
- **Simulation tests** pass for defined scenarios.
- **Hardware-in-the-loop or on-target tests** pass for items that touch hardware-dependent behavior.
- **Regression suite** passes; no previously passing tests broken without approval.
- **Non-functional checks** pass (timing/latency, memory, CPU load, real-time deadlines).
- **Fault-injection or negative tests** executed for failure-handling behavior where relevant.

**Documentation and traceability**

- Requirements, design notes, interface definitions, and architecture decision records (ADRs) **updated**.
- **Traceability links** maintained (requirement, design, code, test, result).
- **User/operator documentation** updated where behavior changes.
- **Release notes / changelog** entry added.

**Safety and compliance (where applicable)**

- **Hazard analysis** and safety requirements updated for changed behavior.
- **Safety-related change impact analysis** completed.
- **Independent review** performed for safety-related changes at the required integrity level.
- **Verification evidence** archived with the correct baseline identifier.

**Operations and deployment**

- Configuration and parameters **versioned and documented**.
- **Deployment package** builds reproducibly (pinned toolchain, containerized build).
- **OTA update** compatibility and **rollback** verified where relevant.
- **Telemetry/logging** added for new behaviors so field issues can be diagnosed.
- **Security checks** (dependency scan, secrets scan) pass.

**Product acceptance**

- **Acceptance criteria** demonstrated to the Product Owner (or delegate).
- No known **critical or high-severity defects** remain open against the item.

**Example (DoD in a pull-request template, Markdown)**

```markdown
## Definition of Done Checklist (Item Level)

**Quality**
- [ ] Peer review approved by at least one reviewer (two for safety-related code)
- [ ] CI green: build, unit tests, static analysis, format check
- [ ] No unjustified static-analysis suppressions
- [ ] Coverage for changed modules >= team threshold

**Verification**
- [ ] Acceptance criteria verified in simulation (scenario IDs listed below)
- [ ] HIL / on-target test executed if hardware-dependent (log attached)
- [ ] Regression suite passed

**Traceability and docs**
- [ ] Requirement/story ID linked in PR description
- [ ] Interface docs / ADR updated if applicable
- [ ] Changelog entry added

**Safety (if this PR touches a safety function)**
- [ ] Safety impact analysis attached
- [ ] Independent reviewer sign-off
- [ ] Hazard log / safety requirements updated

**Scenario IDs verified:** ________
**Linked requirements / hazards:** ________
```

---

### Automating the Definition of Done

Automation converts the DoD from a memory exercise into an enforced gate. Common enforcement points:

| Enforcement Point | Mechanism |
| --- | --- |
| **Pre-commit** | Formatting, linting, secret scanning |
| **Pull request** | Required reviewers, required status checks, branch protection |
| **CI pipeline** | Build, unit/integration tests, static analysis, coverage thresholds, simulation regression |
| **Nightly / scheduled** | HIL suites, long-duration soak tests, performance benchmarks |
| **Release pipeline** | Signed artifacts, SBOM generation, evidence bundle, release approval |
| **Issue tracker workflow** | Transition to "Done" requires required fields and links |

**Example (GitHub Actions workflow enforcing part of a DoD for a ROS 2 repository)**

```yaml
name: dod-checks

on:
  pull_request:
    branches: [ main ]

jobs:
  verify:
    runs-on: ubuntu-22.04
    container: ros:humble
    steps:
      - uses: actions/checkout@v4

      - name: Install dependencies
        run: |
          apt-get update && apt-get install -y python3-pip cppcheck lcov
          rosdep update
          rosdep install --from-paths src --ignore-src -y

      - name: Build with warnings as errors
        run: |
          . /opt/ros/humble/setup.sh
          colcon build --cmake-args -DCMAKE_CXX_FLAGS="-Wall -Wextra -Werror" \
                                    -DCMAKE_CXX_FLAGS_DEBUG="--coverage"

      - name: Unit and integration tests
        run: |
          . /opt/ros/humble/setup.sh
          colcon test --event-handlers console_direct+
          colcon test-result --verbose

      - name: Static analysis
        run: cppcheck --enable=warning,performance,portability --error-exitcode=1 src/

      - name: Coverage gate
        run: python3 tools/check_coverage.py --min 80 --report build/coverage.info

      - name: Simulation regression
        run: python3 tools/run_sim_scenarios.py --suite dod_regression --fail-on-any

      - name: Traceability gate
        run: python3 tools/check_pr_links.py --require-requirement-id
```

**Example (Python script enforcing a DoD gate on a set of evidence)**

```python
#!/usr/bin/env python3
"""Evaluate Definition of Done criteria from collected evidence and
exit non-zero if any mandatory criterion is not met."""
import json
import sys
from dataclasses import dataclass

@dataclass
class Criterion:
    name: str
    passed: bool
    mandatory: bool = True
    detail: str = ""

def evaluate(evidence: dict) -> list[Criterion]:
    return [
        Criterion("Peer review approved",
                  evidence["reviews_approved"] >= evidence["reviews_required"],
                  detail=f'{evidence["reviews_approved"]}/{evidence["reviews_required"]}'),
        Criterion("Unit tests pass", evidence["unit_failures"] == 0,
                  detail=f'failures={evidence["unit_failures"]}'),
        Criterion("Coverage threshold",
                  evidence["coverage_pct"] >= evidence["coverage_min"],
                  detail=f'{evidence["coverage_pct"]:.1f}% >= {evidence["coverage_min"]}%'),
        Criterion("Static analysis clean", evidence["static_errors"] == 0,
                  detail=f'errors={evidence["static_errors"]}'),
        Criterion("Simulation scenarios pass",
                  evidence["sim_failed"] == 0,
                  detail=f'failed={evidence["sim_failed"]}/{evidence["sim_total"]}'),
        Criterion("HIL test executed (hardware-dependent items)",
                  (not evidence["hardware_dependent"]) or evidence["hil_passed"],
                  detail=f'hw_dep={evidence["hardware_dependent"]}, hil={evidence["hil_passed"]}'),
        Criterion("Safety sign-off (safety-related items)",
                  (not evidence["safety_related"]) or evidence["safety_signoff"],
                  detail=f'safety={evidence["safety_related"]}, signoff={evidence["safety_signoff"]}'),
        Criterion("Traceability linked", bool(evidence["requirement_ids"]),
                  detail=",".join(evidence["requirement_ids"]) or "none"),
    ]

def main(path: str) -> int:
    with open(path, encoding="utf-8") as f:
        evidence = json.load(f)
    results = evaluate(evidence)
    for c in results:
        print(f'[{"PASS" if c.passed else "FAIL"}] {c.name} ({c.detail})')
    failed = [c for c in results if c.mandatory and not c.passed]
    print(f"\nDoD result: {'MET' if not failed else 'NOT MET'}")
    return 0 if not failed else 1

if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

**Output**

```text
[PASS] Peer review approved (2/2)
[PASS] Unit tests pass (failures=0)
[PASS] Coverage threshold (84.2% >= 80%)
[PASS] Static analysis clean (errors=0)
[FAIL] Simulation scenarios pass (failed=1/24)
[PASS] HIL test executed (hardware-dependent items) (hw_dep=True, hil=True)
[PASS] Safety sign-off (safety-related items) (safety=True, signoff=True)
[PASS] Traceability linked (SR-0142,SR-0143)

DoD result: NOT MET
```

Values and thresholds are illustrative. Automated checks complement, but do not replace, human judgment such as design review and acceptance by the Product Owner.

---

### DoD Coverage of Robotics Disciplines

Robotics increments frequently cross disciplines. A multi-discipline DoD makes each discipline's completion explicit.

| Discipline | Example DoD Criteria |
| --- | --- |
| **Software / Autonomy** | Code review, unit/integration tests, simulation scenarios, performance and latency budgets, static analysis |
| **Firmware / Embedded** | Cross-compiled build, on-target tests, memory and timing analysis, watchdog and fault handling verified, coding standard compliance |
| **Electrical** | Schematic and layout review, design rule checks, bring-up checklist, pre-compliance EMC measurements where relevant |
| **Mechanical** | CAD reviewed, tolerance and stress analysis, fit check, BOM updated, prototype inspection |
| **Perception / ML** | Dataset version recorded, evaluation metrics on held-out data meet thresholds, failure-case analysis, model registry entry, reproducible training run |
| **Controls** | Stability and performance verified in simulation, tuning parameters documented, robustness tests (payload, friction variations) |
| **Safety** | Hazard log updated, safety requirements traced and verified, independent review complete |
| **Systems integration** | Interfaces validated, end-to-end scenario passes on hardware or HIL |
| **Operations / Field** | Deployment tested, telemetry active, rollback plan verified, operator documentation updated |

#### Hardware-Aware DoD Adaptations

Hardware cannot iterate as rapidly as software, so hardware-inclusive definitions often use **fidelity-based** criteria:

| Prototype Fidelity | Example "Done" Meaning |
| --- | --- |
| **Simulation-verified** | Passes defined scenarios in simulation with recorded evidence |
| **Bench-verified** | Passes on a test bench or HIL rig with target compute |
| **Prototype-verified** | Passes on integrated prototype robot in a controlled area |
| **Field-verified** | Passes in a representative operating environment for a defined duration |

Teams should state **which fidelity level** an item must reach to count as Done for a given sprint or release, and record any remaining fidelity gaps as explicit backlog items rather than leaving them implicit.

---

### Handling Non-Compliance and Exceptions

| Situation | Recommended Handling |
| --- | --- |
| Item nearly done but one DoD criterion unmet | Item is **not Done**; it returns to the backlog or continues into the next sprint (the Scrum Guide states that unmet items are returned to the Product Backlog for future consideration) |
| Criterion cannot be met due to hardware unavailability | Record as an **explicit dependency**, split the item (for example, "simulation-verified" now, "hardware-verified" later), and make the split visible |
| Pressure to relax DoD to hit a date | Escalate transparently; relaxing quality creates debt that should be recorded and prioritized, not hidden |
| Criterion no longer valuable | Change it through retrospective agreement, not silently |
| Safety-related exception | Requires documented justification, alternative measures, and approval by the safety authority |

**Technical debt tracking:** Any deliberate shortfall against the DoD should appear in a **debt register** with an owner, rationale, and the trigger for repayment.

---

### Creating and Evolving the Definitions

#### Workshop Method

```mermaid
flowchart TD
    A[Gather Inputs: standards, past defects, audit findings, retrospective data] --> B[Team Workshop: brainstorm criteria]
    B --> C[Classify: automate, review, or manual check]
    C --> D[Assign Level: item, increment, release, milestone]
    D --> E[Prune: keep achievable and valuable criteria]
    E --> F[Agree and Publish: visible and version-controlled]
    F --> G[Use in Planning, Development, Review]
    G --> H[Retrospective: inspect effectiveness]
    H -->|Adjust| B
```

#### Evolution Guidelines

- **Start small** and strengthen as automation and maturity grow.
- **Tie new criteria to observed problems** (for example, add a timing check after a field latency incident).
- **Version-control** both definitions in the repository so changes are reviewable and auditable.
- **Retire criteria** that no longer add value, through explicit agreement.
- **Align with organizational and regulatory standards**, which set minimums the team may exceed but not undercut.

---

### Metrics and Feedback

Metrics help determine whether the definitions are effective. Use them for learning, not for policing individuals.

| Metric | Insight |
| --- | --- |
| **Items returned after being declared Done** | Whether the DoD is too weak or misapplied |
| **Defect escape rate** (found after Done / total defects) | Effectiveness of DoD verification criteria |
| **Sprint carry-over due to unready items** | Whether DoR is missing critical information |
| **Percentage of items meeting DoR at planning** | Health of backlog refinement |
| **Lead time between "Ready" and "Done"** | Flow efficiency; reveals hidden waiting |
| **CI gate failure causes** | Which criteria most often catch problems |
| **Hardware-blocked item count** | Whether hardware readiness is properly checked in DoR |
| **Technical debt trend** | Cumulative effect of DoD exceptions |

A simple defect-escape measure can be expressed as:

$$\text{Defect Escape Rate} = \frac{D_{\text{post-done}}}{D_{\text{pre-done}} + D_{\text{post-done}}}$$

where $D_{\text{pre-done}}$ is the number of defects found before an item was declared Done and $D_{\text{post-done}}$ the number found afterward. A rising rate suggests the DoD is not catching problems early enough. [Inference] Interpretation depends on defect classification consistency and on testing exposure after release.

---

### Worked Example: Refining Readiness and Doneness for a Grasping Feature

**Item:** *As a picking-cell operator, I want the robot to grasp cylindrical parts from a bin so that manual loading is reduced.*

**Step 1: Refinement against the DoR**

| DoR Criterion | Status | Action |
| --- | --- | --- |
| Acceptance criteria testable | Missing quantitative target | Add: grasp success >= 95% over 200 trials on the "cylinder_set_A" part set in simulation, then >= 90% over 100 trials on the physical cell [placeholder targets] |
| Hardware identified | Gripper model undecided | Fix gripper model and firmware revision; confirm delivery date |
| Simulation scenario exists | Not yet | Create `bin_pick_cylinders_v1` scenario with randomized poses |
| Dataset for perception | Partial | Schedule labeling of 500 additional images |
| Safety relevance | Cell has light curtain; grasp motion within fenced cell | Link to existing risk assessment entry; confirm no change to safety function |
| Estimate | Too large (13 points) | Split into (a) simulation grasp pipeline, (b) hardware integration, (c) perception tuning |

**Step 2: Split stories and define item-level DoD**

- **Story A (simulation grasp pipeline):** Done when code is reviewed, unit and simulation tests pass, success rate target met in simulation, metrics logged, documentation updated.
- **Story B (hardware integration):** Done when the pipeline runs on the physical cell, bench trials meet the hardware success target, telemetry is recorded, safety review confirms no impact on safety functions, and results are demonstrated to the Product Owner.
- **Story C (perception tuning):** Done when model metrics on the held-out set meet thresholds, dataset and model versions are registered, and failure cases are analyzed and documented.

**Step 3: Increment-level DoD check**

At sprint end, the integrated increment must run the end-to-end scenario on the target cell, pass regression, and have updated traceability, otherwise the individual stories may be complete but the *increment* is not.

---

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Description | Mitigation |
| --- | --- | --- |
| **DoD as a wish list** | Criteria the team cannot realistically satisfy | Move unattainable items to release-level definitions; build automation first |
| **"Done except testing"** | Testing deferred to a later phase | Include verification in the DoD; test within the sprint |
| **Silent weakening under pressure** | Criteria skipped without recording it | Require explicit, visible exceptions and debt entries |
| **DoR as rigid gate** | Refusing any item not perfectly specified, encouraging up-front design | Keep DoR lightweight; allow spikes and negotiated exceptions |
| **Copy-paste checklist** | Adopting another team's DoD without adaptation | Tailor to the product, architecture, and risk profile |
| **Confusing AC with DoD** | Duplicating item-specific criteria in the generic DoD, or omitting generic quality criteria | Keep AC per item and DoD generic; check both |
| **Hardware ignored** | DoD that only reflects software criteria | Add fidelity levels and hardware-verification criteria |
| **Unowned definitions** | No one maintains or enforces the checklists | Team ownership, version control, review in retrospectives |
| **Manual-only enforcement** | Relying on memory and goodwill | Automate in CI, tracker workflows, and PR templates |
| **Ignoring cross-team consistency** | Teams on one product using incompatible DoDs | Shared minimum DoD, with team-specific additions |
| **Safety criteria as an afterthought** | Safety evidence assembled at the end | Embed safety criteria in item and increment DoD from the start |
| **Overloaded DoD** | Dozens of criteria that people tick mechanically | Prune to meaningful criteria; automate the routine ones |

---

### Illustration: Readiness and Doneness in the Flow of Work

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, sans-serif" font-size="12">
<title>Definition of Ready and Definition of Done Flow (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold">Definition of Ready and Definition of Done Flow (svg_diagram)</text>

<rect x="20" y="70" width="110" height="60" fill="#e5e7eb" stroke="#374151" />
<text x="75" y="97" text-anchor="middle">Product</text>
<text x="75" y="113" text-anchor="middle">Backlog</text>

<rect x="160" y="70" width="110" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="215" y="97" text-anchor="middle">Backlog</text>
<text x="215" y="113" text-anchor="middle">Refinement</text>

<polygon points="320,60 360,100 320,140 280,100" fill="#fde68a" stroke="#b45309" />
<text x="320" y="97" text-anchor="middle" font-weight="bold">DoR</text>
<text x="320" y="112" text-anchor="middle" font-size="10">Ready?</text>

<rect x="390" y="70" width="140" height="60" fill="#ede9fe" stroke="#6d28d9" />
<text x="460" y="93" text-anchor="middle">Sprint Work:</text>
<text x="460" y="109" text-anchor="middle">build, test, review</text>

<polygon points="590,60 630,100 590,140 550,100" fill="#bbf7d0" stroke="#15803d" />
<text x="590" y="97" text-anchor="middle" font-weight="bold">DoD</text>
<text x="590" y="112" text-anchor="middle" font-size="10">Done?</text>

<rect x="660" y="70" width="100" height="60" fill="#fce7f3" stroke="#be185d" />
<text x="710" y="97" text-anchor="middle">Increment</text>
<text x="710" y="113" text-anchor="middle">(releasable)</text>

<g stroke="#374151" stroke-width="1.5" fill="#374151">
<line x1="130" y1="100" x2="160" y2="100" /><polygon points="160,100 152,96 152,104" />
<line x1="270" y1="100" x2="280" y2="100" /><polygon points="280,100 272,96 272,104" />
<line x1="360" y1="100" x2="390" y2="100" /><polygon points="390,100 382,96 382,104" />
<line x1="530" y1="100" x2="550" y2="100" /><polygon points="550,100 542,96 542,104" />
<line x1="630" y1="100" x2="660" y2="100" /><polygon points="660,100 652,96 652,104" />
</g>

<path d="M320,140 L320,185 L215,185 L215,130" fill="none" stroke="#b45309" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="268" y="200" text-anchor="middle" font-size="10">Not ready: refine further</text>
<path d="M590,140 L590,185 L460,185 L460,130" fill="none" stroke="#15803d" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="525" y="200" text-anchor="middle" font-size="10">Not done: continue work</text>


<text x="215" y="250" text-anchor="middle" font-size="11">Entry quality: shared understanding</text>

<text x="590" y="250" text-anchor="middle" font-size="11">Exit quality: verified, traceable, releasable</text>

<text x="390" y="280" text-anchor="middle" font-size="11">Acceptance criteria are item-specific; the DoD applies to every item.</text>

</svg>

---

### Practical Checklist: Establishing DoR and DoD for a Robotics Team

1. **Identify standards and obligations**: organizational quality policy, regulatory and safety standards, customer contracts.
2. **Choose granularity levels**: item, increment, release, and milestone definitions.
3. **Draft DoR** with the Product Owner: keep it short and focused on recurring stall causes.
4. **Draft DoD** with the whole team: include code quality, verification, documentation, safety, and operational criteria.
5. **Add hardware and fidelity criteria**: state which verification fidelity each level demands.
6. **Classify criteria** as automated, reviewed, or manual, and prioritize automating the routine ones.
7. **Publish and version-control** the definitions alongside the code; reference them in PR and ticket templates.
8. **Enforce with tooling**: branch protection, CI gates, tracker workflow rules.
9. **Define an exception process**: recorded, justified, time-bound, and approved (with stricter rules for safety-related items).
10. **Review each retrospective**: use defect escapes, carry-over, and gate failures to adjust.
11. **Align across teams**: agree on a shared minimum DoD for a shared product.
12. **Audit periodically**: sample completed items to confirm that Done truly meant Done.

---

### Conclusion

The Definition of Ready and the Definition of Done are simple in form but powerful in effect. The DoR protects the team from starting work that cannot be finished for lack of clarity, dependencies, or resources, while the DoD protects the product and its users from incomplete, unverified, or undocumented work masquerading as finished. In robotics and automation, both must acknowledge realities that pure-software teams rarely face: **hardware availability, simulation-versus-reality fidelity, safety evidence, timing and resource constraints, and multi-discipline integration**.

Effective practice rests on these principles:

- Keep the **DoR lightweight and conversational**, and the **DoD explicit and verifiable**.
- **Layer** the DoD (item, increment, release, milestone) so each criterion is applied where it can realistically be met.
- **Automate** enforcement wherever possible and keep definitions in version control.
- Make **exceptions visible**, and never relax safety-related criteria without documented justification and authority approval.
- **Inspect and adapt** both definitions in retrospectives using evidence such as defect escapes and carry-over.

The checklists, thresholds, and examples above are reference patterns; the appropriate content depends on the product, architecture, safety integrity requirements, regulatory context, and team maturity, and should be validated against the applicable standards and organizational policies.

---

**Related Topics**

- Acceptance Criteria and Behavior-Driven Development (Given/When/Then) for robotic behaviors
- INVEST, story slicing, and vertical slicing for hardware-dependent features
- Backlog refinement techniques and story mapping
- Scrum artifacts and commitments (Product Backlog, Sprint Backlog, Increment)
- Kanban policies, explicit policies, and Work-in-Progress limits
- Quality gates in CI/CD pipelines for robotics
- Simulation-based verification, HIL testing, and test-fidelity ladders
- Traceability management between requirements, design, code, and tests
- Safety-aware Definition of Done and independent verification
- Technical debt management and debt registers
- Definition of Release and release readiness reviews
- Hybrid Agile and Stage-Gate governance for hardware programs
- Working agreements and team norms
- Metrics for flow and quality (lead time, escape rate, cycle time)