## Architecture Decision Records


### Overview

An **Architecture Decision Record (ADR)** is a short, structured document that captures a single architecturally significant decision together with its context, the alternatives considered, and the consequences. The practice was popularized by Michael Nygard in his 2011 essay "Documenting Architecture Decisions", which proposed lightweight text files stored alongside the source code. The collection of ADRs for a system is its **decision log**.

Diagrams and architecture views describe *what* the architecture is. ADRs describe *why* it is that way. Without recorded rationale, teams repeatedly relitigate settled questions, new members cannot tell deliberate constraints from accidents, and later changes risk breaking assumptions that nobody remembers.

In robotics and automation, decisions are expensive to reverse and carry physical, safety, and supply-chain consequences:

- Choosing a real-time OS versus a general-purpose OS with a real-time patch.
- Choosing ROS 2 middleware (RMW) implementations and QoS defaults.
- Choosing a fieldbus (EtherCAT, CAN, PROFINET) or motion-control vendor SDK.
- Separating the safety function from application software.
- Choosing an onboard versus cloud split for perception.
- Choosing a firmware update and rollback mechanism for a fleet.

Such decisions interact with certification evidence, hardware lead times, and long product lifetimes, so recording the reasoning has lasting value.

**Key Points**

- An ADR records **one decision**, its context, the options considered, the choice, and the consequences (good and bad).
- ADRs are **immutable in spirit**: a superseded decision is not edited away; a new ADR supersedes it and the old one is marked as such.
- ADRs live **with the code** in version control and are reviewed like code.
- The most valuable content is the **context and trade-offs**, not the decision statement alone.
- Not every decision needs an ADR; record decisions that are architecturally significant, costly to reverse, or likely to be questioned.
- Quality attribute scenarios, constraints, and business drivers should be linked from the ADR to justify the decision.
- In safety-related work, ADRs can feed rationale and traceability evidence, but they do not replace formal safety documentation required by standards.

---

### Part 1: What Is Architecturally Significant

#### 1.1 Criteria

A decision is a good candidate for an ADR when one or more of the following holds:

| Criterion | Explanation | Robotics Example |
| --- | --- | --- |
| **Structural impact** | Affects components, boundaries, or dependencies | Splitting the controller into a real-time process and a planning process |
| **Quality attribute impact** | Materially affects latency, safety, availability, security, modifiability | Choosing a lock-free queue between control and perception |
| **Costly to reverse** | Changing later needs major rework | Selecting a fieldbus and hardware family |
| **Cross-team effect** | Constrains several teams or vendors | Standardizing coordinate frame conventions |
| **Technology commitment** | Adopts a framework, language, protocol, or platform | Choosing C++ for control and Python for tooling |
| **Constraint-driven** | Responds to regulation, standards, or contracts | Isolating the safety function to support a functional-safety argument |
| **Contentious** | Debated or likely to be questioned again | Cloud versus edge inference |
| **Deviation from norms** | Departs from the usual approach | Bypassing middleware for a shared-memory path |

#### 1.2 What Usually Does Not Need an ADR

- Local implementation choices within one component that can be changed cheaply.
- Decisions already fully dictated by an existing ADR or standard.
- Style choices covered by a coding standard.
- Temporary experiments (record the outcome only if it drives an architectural choice).

#### 1.3 The Decision Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Proposed
    Proposed --> Accepted : reviewed and approved
    Proposed --> Rejected : declined
    Accepted --> Deprecated : no longer relevant
    Accepted --> Superseded : replaced by a newer ADR
    Rejected --> [*]
    Deprecated --> [*]
    Superseded --> [*]
```

| Status | Meaning |
| --- | --- |
| **Proposed** | Under discussion; not yet binding |
| **Accepted** | Approved and in effect |
| **Rejected** | Considered and declined; kept so the reasoning is not lost |
| **Deprecated** | Still historically true but no longer applicable |
| **Superseded** | Replaced by a specific newer ADR, referenced by number |

---

### Part 2: Anatomy of an ADR

#### 2.1 Core Sections

| Section | Purpose | Guidance |
| --- | --- | --- |
| **Title** | Short noun phrase naming the decision | Include a number for stable references (for example, `ADR-012`) |
| **Status** | Current lifecycle state | Include dates and superseding links |
| **Context** | Forces at play: requirements, constraints, drivers, facts | Value-neutral; describe the problem, not the solution |
| **Decision** | The chosen response | Active voice: "We will use ..." |
| **Consequences** | Resulting context: positive, negative, and neutral effects | Be honest about downsides and new obligations |
| **Alternatives considered** | Options weighed and why they were not chosen | Prevents re-debating rejected options |
| **Drivers / criteria** | The decision drivers and their priority | Link to quality attribute scenarios |
| **References** | Related ADRs, documents, spikes, benchmarks | Traceability |

#### 2.2 Nygard's Minimal Template

```markdown
# ADR-001: Title of the decision

## Status
Accepted

## Context
The forces at play, including technical, organizational, and business
constraints. Written in neutral language.

## Decision
The response to these forces, stated in full sentences with active voice:
"We will ..."

## Consequences
The resulting context after applying the decision: positive, negative,
and neutral effects.
```

#### 2.3 Extended Template (MADR-style)

The Markdown Architectural Decision Records (MADR) template is a widely used extended format that adds decision drivers, considered options, and pros and cons. Consult the current MADR documentation for its exact headings; the structure below follows that spirit.

```markdown
# ADR-014: Use a dedicated real-time controller for the servo loop

- Status: Accepted
- Date: 2026-09-29
- Deciders: Controls lead, Safety engineer, Platform architect
- Consulted: Perception lead, Manufacturing
- Supersedes: none
- Related: ADR-009 (Safety function separation), QAS-PERF-02

## Context and Problem Statement
The 1 kHz servo loop requires bounded jitter. The edge computer runs a
general-purpose OS with GPU workloads that can interfere with timing.

## Decision Drivers
- QAS-PERF-02: control loop jitter within the budget defined by the controls team
- Fault isolation between perception workloads and control
- Hardware cost and bill-of-materials limits
- Team experience with the RTOS toolchain

## Considered Options
1. Run the servo loop on the edge computer with a real-time kernel patch
2. Run the servo loop on a dedicated real-time controller under an RTOS
3. Run the servo loop inside the motor drives (drive-level control only)

## Decision Outcome
Chosen option: 2, because it provides bounded and testable timing with
fault isolation, at acceptable added cost.

### Consequences
- Good: timing is analyzable and isolated from perception load.
- Good: perception crashes cannot corrupt the control path.
- Bad: additional hardware, an extra network link, and a second toolchain.
- Bad: a versioned setpoint interface between nodes must be maintained.
- Neutral: the team must acquire RTOS debugging skills.

## Pros and Cons of the Options
### Option 1: Real-time kernel patch on edge computer
- Good: no extra hardware.
- Bad: GPU and driver activity may still cause latency spikes
  [Unverified: depends on hardware, drivers, and configuration].

### Option 2: Dedicated real-time controller
- Good: deterministic scheduling, isolation.
- Bad: cost, integration effort.

### Option 3: Drive-level control only
- Good: minimal latency.
- Bad: limits coordinated multi-axis control options.

## Validation
Measure end-to-end jitter on the target hardware over a long soak test;
revisit if the measured p99.9 jitter exceeds the budget.

## Links
- ADR-009, QAS-PERF-02, timing measurement report TR-2026-31
```

---

### Part 3: Writing Good ADRs

#### 3.1 Principles

| Principle | Explanation |
| --- | --- |
| **One decision per ADR** | Compound decisions are hard to supersede independently |
| **Short and focused** | One or two pages; long enough to convey the reasoning, short enough to be read |
| **Context before choice** | A reader should understand the problem before seeing the answer |
| **Record trade-offs honestly** | Include negative consequences; an ADR with no downsides is suspect |
| **Name the alternatives** | Rejected options and reasons prevent circular debate |
| **Tie to drivers** | Link to quality attribute scenarios, constraints, and requirements |
| **State assumptions** | Note assumptions that, if false, would invalidate the decision |
| **Include validation and revisit triggers** | Say how the decision will be checked and what would prompt reconsideration |
| **Write for a future reader** | Assume the reader has none of today's tacit knowledge |
| **Avoid disguising a decision as a fact** | Distinguish established facts from judgment calls |

#### 3.2 Distinguishing Facts from Judgment

Robotics decisions often depend on measurements or vendor claims. Label uncertain statements so readers know what to verify.

**Example: Context section with marked uncertainty**

```markdown
## Context
- The drive vendor's datasheet specifies a maximum cycle time of 250 µs
  (source: datasheet rev C).
- We expect the perception pipeline to add roughly 8 ms of latency
  [Inference: based on prototype runs on a development machine, not yet
  measured on the production computer].
- Certification consultants advised that separating the safety function
  will simplify the assessment [Unverified: to be confirmed in the
  formal safety concept review].
```

#### 3.3 Good vs. Weak Examples

| Weak | Improved |
| --- | --- |
| "We chose DDS because it is standard." | "We chose the ROS 2 default DDS-based middleware because it lets us reuse existing tooling and the team's experience; we accept configuration complexity and will benchmark discovery behavior for fleets above a stated size." |
| "Decision: use microservices." | "Decision: extract the telemetry ingestion module as a separate service because its load scales independently; the rest remain in the modular monolith." |
| Context describes only the chosen technology's features | Context describes the problem, requirements, and constraints, independent of the eventual solution |
| Consequences list only benefits | Consequences list benefits, costs, new risks, and follow-up work |

#### 3.4 Anti-Bias Techniques

- Write the Context section **before** naming the decision.
- List at least **two genuine alternatives**, including "do nothing" where relevant.
- Ask a reviewer to argue against the chosen option.
- Record who was **consulted** and who **decided**.

---

### Part 4: Storing and Managing ADRs

#### 4.1 Repository Layout

```text
repo/
├── docs/
│   └── adr/
│       ├── README.md               # index and conventions
│       ├── template.md
│       ├── 0001-record-architecture-decisions.md
│       ├── 0002-use-ros2-as-middleware.md
│       ├── 0009-separate-safety-function.md
│       ├── 0014-dedicated-realtime-controller.md
│       └── 0021-supersede-0002-adopt-zenoh-rmw.md
├── src/
└── ...
```

Conventions:

- **Sequential numbering** with zero padding; numbers are never reused.
- **Descriptive, kebab-case file names** that reveal the decision.
- **Monorepo or multi-repo**: place ADRs in the repository they affect; for cross-cutting decisions, keep a shared architecture repository and link from each project.
- **Format**: Markdown is common because it diffs and renders well.

#### 4.2 Supersession, Not Editing

When a decision changes:

1. Write a **new ADR** explaining the new context and decision.
2. Update the **old ADR's status** to "Superseded by ADR-0021" (this status line is the only edit to the old record).
3. Reference the old ADR in the new one.

This preserves history: readers can see what was decided, when, and why it was later changed.

```mermaid
flowchart LR
    A2["ADR-0002: Use default ROS 2 middleware (Superseded)"] -->|superseded by| A21["ADR-0021: Adopt alternative RMW for WAN fleets (Accepted)"]
    A9["ADR-0009: Separate safety function (Accepted)"] --> A14["ADR-0014: Dedicated real-time controller (Accepted)"]
    A14 --> A30["ADR-0030: Define setpoint interface v1 (Accepted)"]
```

#### 4.3 The Decision Process

```mermaid
flowchart TD
    N["Need arises: architecturally significant question"] --> D["Draft ADR (Proposed) with context and options"]
    D --> R["Review via pull request: architects, affected teams, safety, security"]
    R --> Q{"Consensus or authority decision?"}
    Q -- "Revise" --> D
    Q -- "Approve" --> A["Merge as Accepted"]
    Q -- "Decline" --> X["Merge as Rejected (kept for history)"]
    A --> I["Implement and validate"]
    I --> M["Monitor revisit triggers"]
    M -->|"Assumption invalidated"| N
```

Common variations include architecture review boards, lightweight "advice process" (anyone may decide after seeking advice from affected parties and experts), and time-boxed decision meetings. The appropriate governance depends on organizational size and risk; safety-related decisions often require designated roles.

#### 4.4 Tooling

| Tool / Approach | Purpose |
| --- | --- |
| **adr-tools** (command-line scripts) | Create, number, and link ADRs, and generate an index |
| **log4brains** | Static site and knowledge base generated from ADR files |
| **MADR templates** | Standardized extended Markdown format |
| **Pull requests** | Review, discussion, and approval workflow |
| **Wiki or documentation portals** | Publish rendered ADR indexes |
| **CI checks** | Validate format, links, and status values |

Tool capabilities and command names evolve; consult each project's current documentation.

**Example: Typical adr-tools workflow**

```bash
adr init docs/adr
adr new "Use a dedicated real-time controller for the servo loop"
adr new -s 2 "Adopt alternative RMW for WAN fleets"   # supersedes ADR 2
adr generate toc > docs/adr/README.md
```

---

### Part 5: Automating ADR Hygiene

#### 5.1 Scripting a Simple ADR Generator

**Example**

```python
import pathlib
import re
from datetime import date

ADR_DIR = pathlib.Path("docs/adr")

TEMPLATE = """# ADR-{num:04d}: {title}

- Status: Proposed
- Date: {today}
- Deciders: <names or roles>

## Context
<forces, constraints, drivers>

## Decision
We will ...

## Consequences
- Good: ...
- Bad: ...

## Alternatives Considered
1. ...
2. ...
"""


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def next_number() -> int:
    numbers = [int(p.name[:4]) for p in ADR_DIR.glob("[0-9][0-9][0-9][0-9]-*.md")]
    return max(numbers, default=0) + 1


def new_adr(title: str) -> pathlib.Path:
    ADR_DIR.mkdir(parents=True, exist_ok=True)
    num = next_number()
    path = ADR_DIR / f"{num:04d}-{slugify(title)}.md"
    path.write_text(TEMPLATE.format(num=num, title=title, today=date.today().isoformat()))
    return path


print(new_adr("Use a dedicated real-time controller"))
```

**Output**

```text
docs/adr/0001-use-a-dedicated-real-time-controller.md
```

#### 5.2 Validating ADR Files in CI

A lightweight check keeps the decision log consistent: required sections present, status values valid, and superseded ADRs pointing to real successors.

**Example**

```python
import pathlib
import re

REQUIRED_SECTIONS = ["## Context", "## Decision", "## Consequences"]
VALID_STATUS = {"Proposed", "Accepted", "Rejected", "Deprecated", "Superseded"}


def check_adr(path: pathlib.Path, all_numbers: set):
    problems = []
    text = path.read_text()

    for section in REQUIRED_SECTIONS:
        if section not in text:
            problems.append(f"{path.name}: missing '{section}'")

    m = re.search(r"^- Status:\s*(\w+)(?:.*?ADR-(\d+))?", text, re.MULTILINE)
    if not m:
        problems.append(f"{path.name}: missing Status line")
    else:
        status, target = m.group(1), m.group(2)
        if status not in VALID_STATUS:
            problems.append(f"{path.name}: invalid status '{status}'")
        if status == "Superseded" and (not target or int(target) not in all_numbers):
            problems.append(f"{path.name}: superseded without valid successor")
    return problems


def check_all(adr_dir: pathlib.Path):
    files = sorted(adr_dir.glob("[0-9][0-9][0-9][0-9]-*.md"))
    numbers = {int(f.name[:4]) for f in files}
    problems = []
    for f in files:
        problems.extend(check_adr(f, numbers))
    return problems


for p in check_all(pathlib.Path("docs/adr")):
    print("PROBLEM:", p)
```

**Output**

```text
PROBLEM: 0002-use-ros2-middleware.md: superseded without valid successor
```

The output depends on the files present; the example shows one possible finding.

#### 5.3 Building a Decision Index

**Example**

```python
import pathlib
import re


def build_index(adr_dir: pathlib.Path) -> str:
    rows = ["| # | Title | Status |", "|---|---|---|"]
    for f in sorted(adr_dir.glob("[0-9][0-9][0-9][0-9]-*.md")):
        text = f.read_text()
        title = re.search(r"^# ADR-\d+:\s*(.+)$", text, re.MULTILINE)
        status = re.search(r"^- Status:\s*(\w+)", text, re.MULTILINE)
        rows.append(f"| {f.name[:4]} | {title.group(1) if title else f.stem} "
                    f"| {status.group(1) if status else 'Unknown'} |")
    return "\n".join(rows)


print(build_index(pathlib.Path("docs/adr")))
```

**Output**

```text
| # | Title | Status |
|---|---|---|
| 0002 | Use ROS 2 as middleware | Superseded |
| 0014 | Use a dedicated real-time controller | Accepted |
```

---

### Part 6: Linking ADRs to Drivers, Scenarios, and Verification

#### 6.1 Traceability Chain

An ADR is most useful when it connects requirements, design, and evidence.

```mermaid
flowchart LR
    DRV["Architectural Driver / Quality Attribute Scenario"] --> ADR["ADR: decision and rationale"]
    ADR --> DES["Design elements: components, interfaces, deployment"]
    ADR --> VER["Verification: tests, measurements, reviews"]
    VER -->|"results"| ADR
    ADR -.->|"revisit trigger"| DRV
```

| Link | Example |
| --- | --- |
| Driver to ADR | QAS-SAFE-01 (stop within its specified bound) leads to ADR-009 (independent safety channel) |
| ADR to design | ADR-014 leads to the deployment diagram showing a separate real-time controller |
| ADR to verification | ADR-014 leads to a jitter soak test result |
| ADR to ADR | ADR-030 (setpoint interface) depends on ADR-014 |

#### 6.2 Fitness Functions Derived from ADRs

Some decisions imply rules that can be checked automatically, so the decision is enforced rather than merely remembered.

| ADR Decision | Automated Check |
| --- | --- |
| "The core must not depend on middleware types" | Import-linting that fails the build on forbidden imports |
| "Control path performs no dynamic allocation" | Static analysis or runtime allocation trap in tests |
| "Safety module depends only on the standard library" | Dependency graph check |
| "Public interfaces are versioned" | Schema breaking-change detector in CI |
| "Servo loop jitter stays within budget" | Timing benchmark on the target hardware, run on a schedule |

**Example: Enforcing an ADR with a test**

```python
import ast
import pathlib

# ADR-0007: the core package must not import middleware or persistence libraries.
FORBIDDEN = {"rclpy", "sqlite3", "serial"}


def forbidden_imports(core_dir: pathlib.Path):
    hits = []
    for path in core_dir.rglob("*.py"):
        tree = ast.parse(path.read_text())
        for node in ast.walk(tree):
            names = []
            if isinstance(node, ast.Import):
                names = [a.name.split(".")[0] for a in node.names]
            elif isinstance(node, ast.ImportFrom) and node.module:
                names = [node.module.split(".")[0]]
            hits.extend((str(path), n) for n in names if n in FORBIDDEN)
    return hits


def test_adr_0007_core_isolation():
    assert not forbidden_imports(pathlib.Path("robot_cell/core")), \
        "Violates ADR-0007: core imports infrastructure packages"
```

Referencing the ADR number in the failure message points developers to the rationale when the rule fires.

#### 6.3 Validation and Revisit Triggers

Record measurable conditions that should reopen the decision.

**Example**

```markdown
## Revisit Triggers
- Measured p99.9 servo-loop jitter exceeds the budget in two consecutive
  release candidates.
- The vendor announces end of life for the controller hardware.
- Fleet size exceeds the number the message broker was benchmarked for.
- A new revision of the applicable safety standard changes the
  independence requirements.
```

---

### Part 7: Worked Examples in Robotics and Automation

#### 7.1 Example: Isolating the Safety Function

```markdown
# ADR-009: Implement the safety function on independent certified hardware

- Status: Accepted
- Date: 2026-09-29
- Deciders: Safety engineer, Systems architect, Controls lead

## Context
The robot cell must stop hazardous motion when a person enters the
protected zone. Application software runs on a general-purpose OS and
changes frequently. Safety standards (for example ISO 13849 and IEC 61508)
require demonstrable independence and verification of safety functions.
The safety engineer's preliminary assessment is that a dedicated safety
controller simplifies the argument [Unverified: pending formal review by
the assessment body].

## Decision Drivers
- Independence of the safety function from application software
- Frequent application releases without re-assessment of safety logic
- Analyzable, bounded reaction time

## Considered Options
1. Implement the safety logic in application software with extra checks
2. Use a certified safety PLC / safety controller wired to the light curtain
   and drive safe-torque-off inputs
3. Use safety functions built into the drives only

## Decision
We will use a certified safety controller (option 2) that is wired
independently of the application processor. Application software may
request a stop but cannot override or bypass the safety controller.

## Consequences
- Good: safety logic changes rarely and is verified separately.
- Good: application releases do not require re-verification of the safety function.
- Bad: added hardware cost and a separate engineering toolchain.
- Bad: coordination is needed between safety and application teams for
  behaviors such as restart after a stop.
- Neutral: this ADR does not replace the formal safety concept; it records
  the architectural rationale.

## Validation
Reaction time is verified by measurement on the target cell and included
in the safety validation report.
```

#### 7.2 Example: Choosing Middleware Transport for a Fleet

```markdown
# ADR-021: Bridge robot-local ROS 2 traffic to the cloud via MQTT

- Status: Accepted
- Date: 2026-09-29

## Context
Robots connect over unreliable wireless links; the fleet service needs
telemetry and must send commands. DDS discovery across wide-area networks
requires network configuration that operations cannot guarantee
[Inference: based on experience with similar deployments].

## Decision
Robot-local communication stays on ROS 2. A gateway node on each robot
translates a curated subset of topics to MQTT topics for the fleet
service. Direct DDS across the WAN is not used.

## Consequences
- Good: WAN-friendly, works through firewalls, supports retained messages.
- Good: robot-internal topics are not exposed externally.
- Bad: an additional gateway component must be maintained and secured.
- Bad: message mapping requires schema governance.

## Alternatives Considered
1. DDS across the WAN with discovery servers
2. gRPC streams from each robot to the fleet service
3. Kafka clients on each robot (rejected: footprint on constrained hardware
   [Unverified: not benchmarked])
```

#### 7.3 Example: A Rejected ADR

Recording a rejected proposal prevents the same idea from returning without new information.

```markdown
# ADR-017: Run perception inference in the cloud

- Status: Rejected
- Date: 2026-09-29

## Context
Cloud GPUs would let us use larger models and update them centrally.

## Decision
We will not run perception inference in the cloud for obstacle detection.

## Reasons
- Round-trip latency and link reliability are incompatible with the
  obstacle-avoidance latency scenario (QAS-PERF-01).
- The robot must remain safe and functional when disconnected.

## Revisit Conditions
Reconsider for non-time-critical tasks (for example, offline map refinement).
```

---

### Part 8: Organizational Practices

#### 8.1 Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| **Author** | Drafts the ADR with context, options, and recommendation |
| **Reviewers** | Challenge assumptions, verify alignment with drivers and constraints |
| **Decider(s)** | Make or ratify the decision; explicitly named |
| **Consulted** | Domain experts (safety, security, manufacturing, operations) |
| **Informed** | Teams affected by the outcome |
| **Custodian** | Keeps the ADR index, templates, and process healthy |

#### 8.2 Integrating ADRs into Workflows

- Include an **"ADR needed?" question** in design review and pull request templates.
- Reference ADR numbers in **code comments and commit messages** where the decision shapes the code.
- Add ADR review to **onboarding** so new members read the decision log first.
- Revisit ADRs during **retrospectives and architecture reviews**, checking whether assumptions still hold.
- Link ADRs from **architecture documentation** (context, container, deployment views) at the places where they apply.

#### 8.3 Retrospective and Legacy ADRs

For an existing system lacking documentation, write ADRs retrospectively for the most consequential decisions. Mark them clearly, for example "Status: Accepted (retrospective, recorded 2026-09-29)", and label reconstructed rationale as an inference where the original reasoning is not known.

#### 8.4 ADRs and Related Documents

| Document | Relationship to ADRs |
| --- | --- |
| **Architecture views (C4, 4+1)** | Show the resulting structure; ADRs explain why |
| **Requirements and QAS** | Provide the drivers that ADRs answer |
| **Design documents / RFCs** | Longer exploratory proposals; an ADR distills the resulting decision |
| **Technical debt register** | Records consciously accepted shortcuts; ADRs may justify them |
| **Safety case / assurance argument** | May reference ADRs as rationale evidence |
| **Runbooks and operational docs** | May reference ADRs for why operational constraints exist |
| **Release notes** | Announce changes; ADRs preserve reasoning |

---

### Part 9: Common Pitfalls and Antipatterns

- **Recording only the outcome**: a decision with no context or alternatives cannot be evaluated later.
- **Too many ADRs**: trivial choices bury important ones. Keep the log meaningful.
- **Too few ADRs**: significant decisions live only in chat threads and memory.
- **Editing history**: rewriting an accepted ADR rather than superseding it destroys the record.
- **Hidden ADRs**: stored in a wiki nobody sees instead of next to the code.
- **Solution-first context**: a Context section that already assumes the chosen answer.
- **Fictional alternatives**: strawman options included only to make the chosen one look good.
- **No consequences section or only positive consequences**: signals incomplete analysis.
- **Missing owners and dates**: unclear who decided and when.
- **Stale ADRs**: accepted decisions that were quietly abandoned but never marked deprecated or superseded.
- **Novel-length ADRs**: unread documents; move deep analysis to an appendix or linked study.
- **Compound decisions**: bundling several choices makes partial supersession impossible.
- **Treating ADRs as bureaucracy**: writing them after the fact solely to satisfy a process instead of to help future readers.
- **Ignoring validation**: no measurable way to know whether the decision worked.
- **Confusing ADRs with specifications**: an ADR explains a choice; detailed behavioral specifications belong in interface contracts and design documents.

---

### Part 10: Checklist

- [ ] The decision is architecturally significant (structure, quality attributes, cost to reverse, cross-team effect).
- [ ] The ADR covers exactly one decision and has a unique, permanent number.
- [ ] Title is a clear noun phrase; status and date are present.
- [ ] Context is written in neutral language and states forces, constraints, and drivers.
- [ ] Links to quality attribute scenarios, requirements, or constraints are included.
- [ ] At least two real alternatives (including "do nothing" where relevant) are documented with reasons.
- [ ] The decision is stated in active voice ("We will ...").
- [ ] Consequences list benefits, costs, new risks, and follow-up work.
- [ ] Assumptions and uncertain claims are labeled (inference, unverified) and have a plan for confirmation.
- [ ] Validation method and revisit triggers are defined.
- [ ] Deciders, consulted, and informed parties are recorded.
- [ ] The ADR is reviewed through the normal code review process and stored in version control.
- [ ] Superseded ADRs are marked and cross-referenced; history is never rewritten.
- [ ] Enforceable rules from the decision are covered by automated checks where practical.
- [ ] The decision log has an index, and CI validates format and links.
- [ ] Safety-relevant ADRs are cross-referenced from the formal safety documentation.

---

### Conclusion

Architecture Decision Records capture the reasoning that diagrams and code cannot: the forces that shaped a choice, the alternatives that were rejected, and the consequences the team knowingly accepted. Kept small, focused, and immutable in version control, ADRs create a durable decision log that supports onboarding, prevents circular debate, exposes hidden assumptions, and gives later teams a principled basis for changing course through explicit supersession. Their value multiplies when they are linked to quality attribute scenarios and to verification evidence, and when the rules they imply are enforced through automated fitness functions. In robotics and automation, where decisions about real-time behavior, safety separation, hardware platforms, middleware, and fleet connectivity are costly and long-lived, disciplined ADR practice provides traceable rationale that complements, but does not replace, the formal documentation required by safety and quality standards.

**Related Topics**

- Architecturally significant requirements and quality attribute scenarios
- MADR, adr-tools, and log4brains tooling
- Architecture fitness functions and conformance checking
- Architecture Tradeoff Analysis Method (ATAM) and decision evaluation
- Request for Comments (RFC) and design-document processes
- Technical debt tracking and deliberate-debt records
- Safety cases, assurance arguments, and GSN notation
- Advice process and decentralized decision-making
- Architecture views and documentation (C4 Model, 4+1 Views)
- Docs-as-code and diagrams-as-code practices