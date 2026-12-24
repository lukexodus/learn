## Design Documents and Requests for Comments


### Overview

A **design document** is a written proposal that describes what a team intends to build, why, how, and what alternatives were rejected, *before* substantial implementation begins. A **Request for Comments (RFC)** is the review process wrapped around such a proposal: it circulates the document to stakeholders, collects feedback, and records a decision. The two are often used interchangeably in practice, but they are distinct ideas: the design document is the artifact, and the RFC is the workflow.

In robotics and automation systems, where software controls physical hardware, mistakes cost more than in typical web software. A wrong assumption about actuator latency, a missing safe-state transition, or an incompatible message schema can mean damaged equipment, downtime on a production line, or a safety incident. Writing the design down and exposing it to review is one of the cheapest risk-reduction techniques available.

**Key Points**

- A design document captures *intent and reasoning*; code captures only *behavior*.
- The RFC process turns a private idea into a reviewed, recorded team decision.
- The most valuable sections are usually **Goals and Non-Goals**, **Alternatives Considered**, and **Risks**, not the description of the chosen design.
- Design documents are living records with an explicit status (draft, accepted, implemented, superseded), not one-time deliverables.
- Lightweight artifacts such as Architecture Decision Records (ADRs) complement long-form design documents.

---

### Why They Matter in Robotics and Automation

| Concern | How a design document helps |
| --- | --- |
| Safety and hazard analysis | Forces explicit identification of failure modes, safe states, and emergency-stop behavior before code exists |
| Hardware coupling | Surfaces assumptions about sensor rates, actuator limits, bus bandwidth, and calibration early |
| Interface stability | Message, action, and service definitions become contracts between teams (perception, planning, control) |
| Real-time constraints | Makes deadlines, jitter budgets, and scheduling assumptions reviewable |
| Cost of change | Field-deployed robots are hard to update; changes after deployment are expensive |
| Cross-disciplinary review | Mechanical, electrical, safety, and software engineers can all comment on one shared artifact |
| Knowledge retention | Explains *why* a controller gain, timeout, or topology was chosen after the original author leaves |
| Simulation and test planning | Defines what must be validated in simulation, hardware-in-the-loop, and on the floor |

---

### Related Artifacts and Distinctions

Teams often confuse these documents. Each answers a different question.

| Artifact | Primary question | Typical length | Lifespan |
| --- | --- | --- | --- |
| Product Requirements Document (PRD) | *What* problem must be solved, and for whom? | 2–10 pages | Until the product changes |
| Design document | *How* will we solve it, and why this way? | 1–20 pages | Until superseded |
| RFC | *Do stakeholders agree* with this proposal? | Same as its design document | Fixed once decided, with status updates |
| Architecture Decision Record (ADR) | *What single decision* did we make, and why? | Under 1 page | Permanent (append-only) |
| Interface specification | What exactly is the contract (fields, units, timing)? | Varies | Versioned |
| Runbook | How do we operate and recover this in production? | 1–5 pages | Updated as operations change |

The diagram below shows how these artifacts relate over a feature's life.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-labelledby="t1">
<title id="t1">Design Artifact Relationships (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Design Artifact Relationships (svg_diagram)</text>
<rect x="20" y="70" width="120" height="60" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="80" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">PRD</text>
<text x="80" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">what and why</text>
<rect x="180" y="70" width="140" height="60" rx="8" fill="#e6fcf5" stroke="#0ca678" />
<text x="250" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Design Doc / RFC</text>
<text x="250" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">how and alternatives</text>
<rect x="360" y="70" width="120" height="60" rx="8" fill="#fff4e6" stroke="#f08c00" />
<text x="420" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">ADRs</text>
<text x="420" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">discrete decisions</text>
<rect x="520" y="70" width="110" height="60" rx="8" fill="#f3f0ff" stroke="#7048e8" />
<text x="575" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Code + Tests</text>
<text x="575" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">implementation</text>
<rect x="660" y="70" width="90" height="60" rx="8" fill="#fff0f6" stroke="#d6336c" />
<text x="705" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Runbook</text>
<text x="705" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">operations</text>
<line x1="140" y1="100" x2="178" y2="100" stroke="#444" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="320" y1="100" x2="358" y2="100" stroke="#444" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="480" y1="100" x2="518" y2="100" stroke="#444" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="630" y1="100" x2="658" y2="100" stroke="#444" stroke-width="1.5" marker-end="url(#arrow)" />
<path d="M 575 132 L 575 190 L 250 190 L 250 134" fill="none" stroke="#888" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arrow)" />
<text x="412" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666">feedback: implementation findings update or supersede the design</text>
</svg>

---

### When to Write One

Not every change needs a design document. Writing one for a trivial change wastes time, while skipping one for a risky change creates rework.

**Write a design document when the change:**

- Introduces a new subsystem, service, node, or firmware module
- Changes a public interface (message definitions, actions, services, REST/gRPC APIs, fieldbus mappings)
- Affects safety-relevant behavior (emergency stop, speed and separation monitoring, safe torque off)
- Has irreversible or expensive consequences (database migrations, firmware flashing, calibration format changes)
- Requires coordination across three or more people or teams
- Involves a choice between several plausible approaches with real trade-offs
- Adds a significant dependency (a new middleware, planner library, or simulator)
- Will take more than roughly two engineer-weeks [Inference: a common heuristic, not a universal standard]

**Skip or shorten it when:**

- The change is a small bug fix or a localized refactor
- The design is obvious and reversible
- A one-paragraph ADR or pull request description suffices

A useful rule is to **scale the document to the risk and reversibility of the decision**, not to the size of the code change.

---

### Anatomy of a Design Document

A well-structured design document has a predictable skeleton so reviewers know where to look.

#### Core Sections

1. **Metadata**: title, authors, reviewers, status, created and updated dates, links to related documents.
2. **Summary / TL;DR**: 3–5 sentences a busy reader can use to decide whether to keep reading.
3. **Context and Background**: the situation and constraints. Assume a reader from an adjacent team.
4. **Goals**: measurable outcomes the design must achieve.
5. **Non-Goals**: things deliberately out of scope. This section prevents scope creep and misreading.
6. **Proposed Design**: the architecture, data flow, interfaces, algorithms, and state machines.
7. **Alternatives Considered**: other options with honest reasons for rejection.
8. **Safety and Failure Analysis**: hazards, failure modes, degraded modes, and recovery.
9. **Testing and Validation Plan**: unit, integration, simulation, hardware-in-the-loop, and field testing.
10. **Rollout and Migration Plan**: staged deployment, feature flags, rollback.
11. **Risks and Open Questions**: known unknowns, owners, and resolution dates.
12. **Timeline and Work Breakdown** (optional): milestones and dependencies.
13. **References and Appendices**: benchmarks, datasheets, diagrams, prior art.

#### Robotics-Specific Sections to Consider

- **Timing and real-time budget**: control loop rate, worst-case execution time, end-to-end latency.
- **Hardware assumptions**: sensor models, actuator limits, communication buses, compute platform.
- **Coordinate frames and units**: an explicit list, since unit and frame mismatches are a classic source of robotics bugs.
- **Calibration and configuration**: what is calibrated, where it is stored, and how it is versioned.
- **Simulation fidelity**: what the simulator models and what it omits.
- **Fleet and version compatibility**: how mixed software versions coexist during rollout.

---

### Design Document Template

Copy this template into a repository as a starting point.

```markdown
---
id: RFC-0000
title: <Short, descriptive title>
status: draft            # draft | in-review | accepted | rejected | withdrawn | implemented | superseded
authors: [<name>]
reviewers: [<name>, <name>]
created: YYYY-MM-DD
updated: YYYY-MM-DD
supersedes: []
superseded_by: []
---

### Summary
<3-5 sentences: the problem, the proposal, the expected impact.>

### Context and Background
<Why now? What constraints exist? Link to incidents, tickets, or prior designs.>

### Goals
- G1: <measurable goal, e.g., "Task assignment latency under 200 ms at the 95th percentile">
- G2: ...

### Non-Goals
- NG1: <explicitly out of scope>

### Proposed Design
#### Architecture Overview
<Diagram and prose.>

#### Interfaces
<Message/action/service definitions, versioning, units, frames.>

#### Behavior and State Machines
<States, transitions, timeouts, error handling.>

#### Data and Configuration
<Schemas, storage, migration.>

### Alternatives Considered
#### Alternative A: <name>
- Description:
- Pros:
- Cons:
- Reason rejected:

### Safety and Failure Analysis
| Failure mode | Effect | Detection | Mitigation / Safe state |
|---|---|---|---|

### Testing and Validation Plan
- Unit:
- Integration:
- Simulation:
- Hardware-in-the-loop:
- Field / pilot:

### Rollout and Rollback
<Stages, feature flags, success criteria, rollback trigger.>

### Risks and Open Questions
| Item | Owner | Due | Status |
|---|---|---|---|

### References
- <links>
```

---

### Writing Principles for Effective Design Documents

#### Be Precise About Requirement Strength

Use the normative keywords defined in IETF RFC 2119 (as clarified by RFC 8174) consistently, written in capitals: **MUST**, **MUST NOT**, **SHOULD**, **SHOULD NOT**, **MAY**. This removes ambiguity about which statements are mandatory.

Example: "The controller **MUST** enter the safe-stop state within 100 ms of losing the heartbeat. The controller **SHOULD** log the last received command. The controller **MAY** attempt automatic restart."

#### Quantify Goals

Vague goals cannot be verified. Compare:

- Weak: "The planner should be fast."
- Strong: "The planner **MUST** return a collision-free trajectory within 250 ms for 95% of requests in a workspace with up to 50 obstacles."

#### Write Honest Non-Goals and Alternatives

A design that lists no alternatives usually means none were seriously considered. State why each rejected option lost, and include the *conditions under which it would win*, so a future reader can tell if circumstances have changed.

#### Show Reasoning, Not Just Conclusions

State assumptions explicitly ("we assume the LiDAR publishes at 10 Hz") so reviewers can challenge them. Label uncertain claims as such, using tags such as [Inference] or [Unverified] for unbenchmarked performance claims.

#### Use Diagrams Where They Reduce Words

Architecture diagrams, sequence diagrams, and state machines are usually the fastest way to convey structure. Keep them in a text-based format (Mermaid, PlantUML, SVG source) so they can be diffed and reviewed in pull requests.

#### Write for a Future Reader

Assume the reader joined after the decision and has no access to the meeting where it was discussed. Define acronyms and link to prior context.

---

### The RFC Lifecycle

An RFC moves through defined states. The exact names differ between organizations, but the shape is consistent.

```mermaid
flowchart TD
    A["Idea / Problem identified"] --> B["Draft (author writes doc)"]
    B --> C["Pre-review (informal feedback from 1-2 peers)"]
    C --> D["In review (open comment period)"]
    D --> E{"Decision meeting or approval rule met?"}
    E -->|"Changes requested"| B
    E -->|"Accepted"| F["Accepted"]
    E -->|"Rejected"| G["Rejected (kept as record)"]
    D -->|"Author abandons"| H["Withdrawn"]
    F --> I["Implementation"]
    I --> J["Implemented"]
    J -->|"New RFC replaces it"| K["Superseded"]
    F -->|"New RFC replaces it"| K
```

#### Stage Details

| Stage | Purpose | Typical exit criterion |
| --- | --- | --- |
| Draft | Author organizes thinking | Author believes it is understandable |
| Pre-review | Catch fundamental flaws cheaply before wide circulation | One or two trusted reviewers have no blocking objections |
| In review | Broad stakeholder feedback within a fixed comment window | Comment window closes and blocking concerns are resolved or escalated |
| Decision | Formal outcome | Approver(s) sign off, or consensus rule is met |
| Implementation | Build to the design; record deviations | Feature complete and validated |
| Implemented | Confirm design matches reality | Document updated with as-built notes |
| Superseded / Deprecated | Prevent readers from following stale designs | Link to the replacing document |

**Key Points**

- Always give an RFC an explicit **comment deadline**; open-ended reviews stall. [Inference: one to two weeks is a common window, and the right length depends on team size and risk.]
- Record rejected and withdrawn RFCs. They are valuable evidence of what was already considered.
- Never delete superseded documents; mark them and link forward.

---

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| **Author** | Writes the document, drives the process, responds to every comment, updates the document |
| **Reviewers** | Provide substantive feedback within the deadline; declare blocking versus non-blocking concerns |
| **Domain owners / stakeholders** | Consulted where their systems are affected (e.g., safety engineer, hardware lead, fleet operations) |
| **Approver / decision maker** | Holds the final call when consensus is not reached; can be an individual, a tech lead, or an architecture group |
| **Facilitator** (optional) | Keeps the process moving, ensures the right reviewers are notified |

In safety-relevant robotics work, **a safety engineer as a required reviewer** is a common and recommended pattern, since hazard analysis is difficult for the feature author to perform alone.

---

### Review Practices

#### Classify Comments

Ask reviewers to tag each comment so the author can prioritize:

- **Blocking**: must be resolved before acceptance (safety flaw, incorrect assumption, contract break).
- **Non-blocking / suggestion**: improvement the author may accept or decline with a reason.
- **Question**: request for clarification, which often signals missing content in the document.
- **Nit**: minor wording or formatting.

#### Review Mechanics

- Prefer **asynchronous written review** (pull request comments or document comments) so reasoning is recorded, with a **synchronous meeting** reserved for unresolved disagreements.
- The author should **respond to every comment**, resolving it only when the commenter is satisfied or the disagreement is documented.
- Move important discussion outcomes **into the document body**; do not leave decisions buried in comment threads.
- Separate *reviewing the problem statement* from *reviewing the solution*. Agreement on goals and non-goals should come first.

#### Decision Rules

Decide how a decision is made *before* the review starts. Common models:

| Model | Description | Best when |
| --- | --- | --- |
| Consensus | All reviewers agree or have no blocking objection | Small team, high-trust environment |
| Lazy consensus | Passes if no blocking objection by the deadline | Many reviewers, low controversy |
| Designated approver | One accountable person decides after input | Clear ownership, need for speed |
| Committee / architecture board | A group votes or decides | Cross-organization, high-impact decisions |

---

### Structured Trade-off Analysis

When several alternatives compete, a **weighted decision matrix** makes criteria and judgments explicit. For $m$ alternatives and $n$ criteria, with weights $w_i$ and scores $s_{ij}$ for alternative $j$ on criterion $i$, the total score is:

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}, \qquad \sum_{i=1}^{n} w_i = 1$$

**Example**: choosing a task-allocation architecture for a warehouse robot fleet. Scores range from 1 (poor) to 5 (excellent).

| Criterion | Weight $w_i$ | A: Centralized | B: Decentralized auction | C: Hybrid |
| --- | --- | --- | --- | --- |
| Allocation latency | 0.30 | 3 | 3 | 4 |
| Fault tolerance | 0.30 | 2 | 5 | 4 |
| Implementation complexity | 0.20 | 4 | 2 | 3 |
| Operating cost | 0.20 | 4 | 4 | 4 |

Computing each total:

- $S_A = 0.30(3) + 0.30(2) + 0.20(4) + 0.20(4) = 3.0$
- $S_B = 0.30(3) + 0.30(5) + 0.20(2) + 0.20(4) = 3.6$
- $S_C = 0.30(4) + 0.30(4) + 0.20(3) + 0.20(4) = 3.8$

The hybrid option scores highest under these weights. Scores are subjective. To keep the matrix honest, **perform a sensitivity check** by varying the weights and observing whether the ranking changes. If the winner flips under small weight changes, the decision is fragile and should be discussed rather than settled by the arithmetic. Treat the matrix as a structured way to expose disagreement, not as an objective oracle.

A related quantity for the risks section is risk exposure, where $P$ is the likelihood of an event and $I$ is its impact:

$$R = P \times I$$

Use consistent ordinal scales (for example 1–5 for each) so risks can be ranked, and remember that for safety hazards, formal methods from standards such as ISO 12100 or IEC 61508 [Unverified: applicability depends on your product category and jurisdiction] take precedence over this simple product.

---

### Architecture Decision Records

An **Architecture Decision Record (ADR)** is a short, immutable document capturing a single significant decision. The format was popularized by Michael Nygard. ADRs pair well with RFCs: a large RFC may spawn several ADRs, each recording a discrete decision made along the way.

#### ADR Template

```markdown
# ADR-0007: Use CycloneDDS as the default ROS 2 middleware

- Status: Accepted
- Date: 2026-03-14
- Deciders: Navigation team, Platform team

## Context
Fleet robots run on constrained compute and share a congested Wi-Fi network.
Discovery traffic under the previous middleware caused startup delays above
10 seconds in our 40-robot test environment.

## Decision
We will use CycloneDDS as the default RMW implementation and configure
unicast peer discovery for production networks.

## Consequences
- Positive: faster discovery, lower multicast load.
- Negative: peer lists must be managed in deployment configuration.
- Neutral: existing node code is unchanged (RMW is selected at runtime).

## Alternatives Considered
- Default middleware with tuned discovery settings (rejected: still multicast-dependent)
- Zenoh-based bridge (deferred: revisit if fleet exceeds 200 robots)
```

**Key Points**

- ADRs are **append-only**. To reverse a decision, write a *new* ADR that supersedes the old one.
- Keep each ADR to one decision and under about one page.
- Number them sequentially and store them next to the code (for example `docs/adr/`).

---

### Examples from Established Communities

Several large communities have formalized proposal processes. Their details evolve, so consult the current official documentation before copying any process.

| Process | Community | Notable characteristics |
| --- | --- | --- |
| **REP** (ROS Enhancement Proposal) | ROS | Standards-oriented documents such as coordinate frame conventions (REP 105) and units (REP 103); hosted on ros.org |
| **ROS 2 design articles** | ROS 2 | Architecture rationale published as design articles |
| **PEP** (Python Enhancement Proposal) | Python | Defined by PEP 1; explicit status field and a decision-making body |
| **Rust RFCs** | Rust | Pull-request-based process in a public repository, with a final comment period before disposition |
| **IETF RFCs** | Internet standards | Long-lived standards track; source of the MUST/SHOULD keyword conventions |
| **Google-style design docs** | Industry practice | Informal, collaborative documents, often with a short "mini design doc" variant for smaller changes |
| **Internal engineering RFCs** | Many companies | Repository- or wiki-based with lightweight approval rules |

Common lessons: **public visibility** improves quality, a **status field** prevents stale designs from being followed, and **separating discussion from decision** keeps the record readable.

---

### Robotics-Focused Content Guidance

#### Interface Definitions in the Document

When a design introduces a new interface, include the actual definition, not a prose paraphrase. For example, a proposed ROS 2 action for task allocation:

```text
# fleet_msgs/action/AllocateTask.action

# --- Goal ---
string task_id
geometry_msgs/PoseStamped pickup      # frame: map, units: meters
geometry_msgs/PoseStamped dropoff     # frame: map, units: meters
uint8 priority                        # 0 (lowest) to 3 (highest)
---
# --- Result ---
bool success
string assigned_robot_id
string failure_reason                 # empty when success is true
---
# --- Feedback ---
string state                          # QUEUED | ASSIGNED | EN_ROUTE | DONE
float32 eta_s                         # seconds, best-effort estimate
```

Document the **units, frames, ranges, and semantics of default values** next to each field, and describe the **versioning and compatibility policy** (which changes are breaking).

#### Behavioral Specification with State Machines

For controllers and supervisors, a state diagram communicates safety behavior more reliably than prose.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Armed: arm_command AND self_test_ok
    Armed --> Running: start_task
    Running --> Armed: task_complete
    Running --> ProtectiveStop: heartbeat_lost OR limit_violation
    Armed --> ProtectiveStop: fault_detected
    ProtectiveStop --> Idle: operator_reset AND fault_cleared
    ProtectiveStop --> EmergencyStop: estop_pressed
    EmergencyStop --> Idle: estop_released AND operator_reset
```

Every state should have a stated **entry action, exit conditions, and timeout behavior**. For each failure mode, name the resulting safe state.

#### Failure Mode Table

A minimal failure analysis inside the design document:

| Failure mode | Effect | Detection | Mitigation / Safe state |
| --- | --- | --- | --- |
| Lost heartbeat from planner | Stale commands executed | Watchdog timeout (100 ms) | Transition to ProtectiveStop |
| Encoder dropout | Incorrect position estimate | Cross-check against motor current model | Reduce speed, then stop |
| Network partition | Fleet coordinator unreachable | Missed status messages | Robots complete current task, then hold |
| Corrupted calibration file | Wrong kinematics | Checksum and schema validation on load | Refuse to arm |

This table is a **communication aid for review**. It does not replace formal hazard analysis where regulations or standards require it.

#### Validation Ladder

Describe how the design will be validated at increasing levels of fidelity and risk:

1. Unit tests with mocked hardware interfaces
2. Component tests with recorded sensor data replay
3. Software-in-the-loop simulation
4. Hardware-in-the-loop on a test bench
5. Supervised pilot on the floor with a human ready to intervene
6. Staged fleet rollout with rollback criteria

Behavior in simulation may not reflect real hardware behavior, particularly for contact dynamics, sensor noise, and timing jitter. State which discrepancies the plan accounts for.

---

### Worked Example: Design Document Excerpt

The following is an abbreviated excerpt showing the level of concreteness reviewers should expect.

```markdown
---
id: RFC-0042
title: Fleet Task Allocation Service
status: in-review
authors: [a.reyes]
reviewers: [safety-lead, nav-lead, ops-lead]
created: 2026-04-02
updated: 2026-04-09
---

### Summary
We propose a hybrid task allocation service: a lightweight central coordinator
assigns tasks by default, and robots fall back to local auction-based
reallocation when the coordinator is unreachable. This removes the coordinator
as a single point of failure while keeping typical allocation latency low.

### Goals
- G1: Median allocation latency under 100 ms, 95th percentile under 250 ms, for fleets up to 60 robots.
- G2: No task is lost or duplicated during a coordinator restart.
- G3: Robots continue safe operation for at least 5 minutes without the coordinator.

### Non-Goals
- NG1: Multi-site fleet federation.
- NG2: Path planning or traffic management (handled by a separate service).

### Alternatives Considered
#### A: Fully centralized coordinator
- Pros: simplest to reason about and debug.
- Cons: coordinator outage halts the entire fleet.
- Rejected because: fails G3.

#### B: Fully decentralized auction
- Pros: no single point of failure.
- Cons: higher message traffic, harder to guarantee G2, harder to debug.
- Would win if: network is reliable and fleet size is small.

### Risks and Open Questions
| Item | Owner | Due | Status |
|---|---|---|---|
| Behavior under partial network partition | a.reyes | 2026-04-20 | Open |
| Task ID uniqueness across coordinator failover | nav-lead | 2026-04-18 | Open |
```

---

### Docs-as-Code: Automating the Process

Storing design documents in the same repository as code lets you apply the same quality practices: version control, pull request review, and automated checks.

#### Suggested Repository Layout

```text
docs/
├── rfcs/
│   ├── 0000-template.md
│   ├── 0041-calibration-storage.md
│   └── 0042-fleet-task-allocation.md
├── adr/
│   ├── 0001-record-architecture-decisions.md
│   └── 0007-default-middleware.md
└── README.md            # index, process description, status definitions
```

#### Front Matter Validation and Index Generation

This script validates required metadata and generates an index table. It uses only the Python standard library.

```python
#!/usr/bin/env python3
"""Validate RFC front matter and generate a Markdown index."""
from __future__ import annotations

import sys
from pathlib import Path

REQUIRED = {"id", "title", "status", "authors", "created"}
STATUSES = {
    "draft", "in-review", "accepted", "rejected",
    "withdrawn", "implemented", "superseded",
}


def parse_front_matter(text: str) -> dict[str, str]:
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        raise ValueError("missing front matter")
    meta: dict[str, str] = {}
    for line in lines[1:]:
        if line.strip() == "---":
            return meta
        if ":" in line:
            key, _, value = line.partition(":")
            # Strip trailing inline comments such as "# draft | in-review"
            value = value.split("#", 1)[0].strip()
            meta[key.strip()] = value
    raise ValueError("unterminated front matter")


def main(rfc_dir: str) -> int:
    errors: list[str] = []
    rows: list[tuple[str, str, str]] = []

    for path in sorted(Path(rfc_dir).glob("[0-9]*.md")):
        try:
            meta = parse_front_matter(path.read_text(encoding="utf-8"))
        except ValueError as exc:
            errors.append(f"{path.name}: {exc}")
            continue

        missing = REQUIRED - meta.keys()
        if missing:
            errors.append(f"{path.name}: missing fields {sorted(missing)}")
            continue
        if meta["status"] not in STATUSES:
            errors.append(f"{path.name}: invalid status '{meta['status']}'")
            continue
        rows.append((meta["id"], meta["title"], meta["status"]))

    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1

    print("| ID | Title | Status |")
    print("|---|---|---|")
    for rfc_id, title, status in rows:
        print(f"| {rfc_id} | {title} | {status} |")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "docs/rfcs"))
```

Run this in continuous integration so a malformed status or missing field fails the pull request. A pull request template can also remind authors to link the RFC when changing a public interface.

#### Pull Request Template Snippet

```markdown
## Design Reference
- [ ] This change implements an accepted RFC/ADR: <link>
- [ ] This change deviates from the accepted design; the RFC has been updated: <link>
- [ ] No design document required (trivial or reversible change)

## Interface Changes
- [ ] No public interface changes
- [ ] Interface changes are backward compatible
- [ ] Interface changes are breaking; migration notes included
```

---

### Common Anti-Patterns

| Anti-pattern | Symptom | Remedy |
| --- | --- | --- |
| **Design after the fact** | Document describes finished code and is used to rubber-stamp it | Require review before major implementation; record as-built deviations separately |
| **Novel-length documents** | Nobody reads past page three | Add a TL;DR, move detail to appendices, split into multiple RFCs |
| **No alternatives** | "We considered nothing else" | Require at least one credible alternative and honest rejection reasons |
| **Consensus paralysis** | Review drags on indefinitely | Set a deadline and a designated approver |
| **Decision by silence** | No comments interpreted as approval, when nobody read it | Name required reviewers and confirm each explicitly |
| **Stale documents** | Readers follow outdated designs | Enforce status fields; mark superseded documents; review docs during related changes |
| **Design by committee** | Bloated compromise satisfying nobody | Clear ownership and a defined decision rule |
| **Hidden decisions** | Outcomes buried in chat threads | Fold outcomes back into the document body or an ADR |
| **Jargon wall** | Only the author understands it | Write for an adjacent-team reader; define terms |
| **Ignoring safety review** | Hazards found during commissioning | Make the safety reviewer mandatory for relevant changes |

---

### Measuring and Maintaining the Practice

Healthy design review processes can be observed with lightweight indicators:

- **Time from draft to decision**: rising trends can indicate a bottleneck.
- **Proportion of significant changes with a linked design**: shows adoption.
- **Number of late-discovered design flaws** (found in integration or the field) that a review should have caught: a qualitative feedback signal.
- **Documentation freshness**: the fraction of accepted documents whose status matches reality.

Use these as prompts for conversation rather than as targets. Optimizing the metric itself (for example, shortening review time by shortening review) defeats the purpose.

**Maintenance habits**

- Update the document's status when the implementation lands.
- Add an "as-built notes" section listing deviations from the design.
- Periodically audit accepted RFCs older than a set period and mark them implemented, superseded, or stale.
- Link runbooks and operational dashboards back to the design that created them.

---

### Reviewer Checklist

- Is the problem statement clear, and do I agree it is worth solving?
- Are goals measurable and non-goals explicit?
- Are assumptions stated and testable?
- Are credible alternatives compared fairly?
- Are interfaces fully specified, including units, frames, ranges, and versioning?
- Are failure modes, safe states, and recovery behavior described?
- Are timing and real-time constraints quantified?
- Is there a validation plan covering simulation and real hardware?
- Is the rollout reversible, and is the rollback trigger defined?
- Are open questions assigned owners and dates?

### Author Checklist

- Can a reader from an adjacent team understand the document without me present?
- Did I get informal feedback before wide circulation?
- Have I stated the comment deadline and the decision rule?
- Have I responded to every comment and folded outcomes into the document?
- Have I set the correct status and linked related documents?

---

**Conclusion**

Design documents and RFCs are inexpensive tools for making engineering reasoning visible, reviewable, and durable. In robotics and automation, where software errors have physical consequences and deployed systems are costly to change, they are particularly valuable for surfacing safety hazards, hardware assumptions, and interface contracts before implementation locks them in. Effective practice depends on right-sizing the document to the risk, stating goals and non-goals precisely, comparing alternatives honestly, defining a clear review and decision process, and keeping documents current through explicit status tracking and docs-as-code automation. Complement long-form RFCs with short ADRs so that both the large architecture and the individual decisions remain traceable over the life of the system.

**Related Topics**

- Architecture Decision Records in depth (tooling, templates, and supersession workflows)
- Hazard analysis techniques (FMEA, FTA, STPA) for robotic systems
- Interface versioning and backward-compatibility strategies for message definitions
- Docs-as-code pipelines (static site generation, link checking, diagram rendering)
- Technical writing for engineers (structure, concision, audience analysis)
- Code review practices and their relationship to design review
- Safety standards for machinery and robotics (ISO 10218, ISO 13849, IEC 61508)
- Runbooks and operational readiness reviews
- Simulation-based validation planning and hardware-in-the-loop test design
- Technical debt tracking and its relationship to recorded design decisions