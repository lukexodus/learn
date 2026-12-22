## Kanban and Flow Based Delivery


### Overview

**Kanban** is a method for managing knowledge work by visualizing work, limiting work in progress (WIP), and optimizing the flow of work items through a defined process. The word *kanban* (看板) is Japanese for "signboard" or "visual card." The approach traces to the Toyota Production System, where physical cards signaled that upstream stations should produce more parts only when downstream stations consumed them (a **pull system**). David J. Anderson adapted these ideas to software and IT work in the mid-2000s, and the resulting method is documented in *Kanban: Successful Evolutionary Change for Your Technology Business* (2010) and in the Kanban Guide (Kanban University and Scrum.org collaboration, 2020).

**Flow-based delivery** is the broader delivery philosophy in which work moves continuously from idea to release, rather than being batched into fixed-length iterations or phase-gated releases. Its emphasis is on smooth, predictable, low-latency movement of work items, measured through lead time, cycle time, throughput, and WIP.

In robotics and automation, Kanban is especially valuable for work with unpredictable arrival patterns and mixed urgency: bug triage from field deployments, calibration and lab support, firmware hotfixes, sensor integration tasks, and maintenance of shared test rigs. It also complements Scrum and plan-driven models in hybrid setups.

**Key Points**

- Kanban does not prescribe roles, iterations, or ceremonies; it overlays an existing process and evolves it incrementally.
- The defining practices are visualization, explicit WIP limits, active flow management, explicit policies, feedback loops, and collaborative improvement.
- Pull replaces push: new work starts only when capacity is available.
- Flow metrics (cycle time, throughput, WIP, work item age) support forecasting without relying on story-point estimation.
- In hardware-coupled contexts, Kanban makes blockers, queues, and shared-resource contention visible.

---

### Foundations

#### Origins and Lineage

| Stage | Contribution |
| --- | --- |
| Toyota Production System (1940s to 1950s) | Physical kanban cards signal replenishment; just-in-time production and pull scheduling |
| Lean manufacturing | Waste elimination (*muda*), continuous improvement (*kaizen*), respect for people |
| Theory of Constraints | Focus improvement on the bottleneck that limits system throughput |
| Anderson's Kanban Method (2000s) | Application to software and knowledge work, evolutionary change management |
| Kanban Guide (2020) | Concise, consensus definition of the practices and measures |

#### Push vs Pull

| Aspect | Push System | Pull System (Kanban) |
| --- | --- | --- |
| Work initiation | Work assigned or scheduled regardless of downstream capacity | Work starts when downstream capacity is available |
| WIP | Tends to grow unbounded | Explicitly capped |
| Bottlenecks | Hidden behind piles of unfinished work | Exposed by full columns and blocked items |
| Planning | Based on estimates and fixed schedules | Based on observed flow and capacity |
| Typical outcome | Long queues, multitasking, unpredictable delivery | Shorter lead times, focus, predictability |

---

### Core Practices

The Kanban Guide (2020) defines the method through a small number of practices. The commonly cited practices are:

1. **Define and visualize a workflow.** Make the process and the work items visible.
2. **Actively manage items in the workflow.** Inspect the board regularly and act on aging, blocked, or stalled items.
3. **Improve the workflow.** Change policies and structure based on evidence from flow metrics.

Anderson's earlier formulation lists six core practices, which many teams still use as a working checklist:

| Practice | Description |
| --- | --- |
| Visualize | Represent work items and workflow states on a board |
| Limit WIP | Cap the number of items allowed in each state or across the system |
| Manage flow | Monitor and improve the movement of items through the system |
| Make policies explicit | Write down rules for entering, leaving, and prioritizing work |
| Implement feedback loops | Hold regular reviews of flow, delivery, and operations |
| Improve collaboratively, evolve experimentally | Use models and the scientific method to drive change |

#### Foundational Principles

- **Start with what you do now**: respect current roles, processes, and titles.
- **Agree to pursue incremental, evolutionary change.**
- **Initially respect current roles, responsibilities, and job titles.**
- **Encourage acts of leadership at all levels.**

---

### The Kanban Board

#### Anatomy

A Kanban board is a visual model of the workflow. Columns represent states, cards represent work items, and rows (swimlanes) can separate classes of work.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" font-family="sans-serif" font-size="12">
<title>Kanban Board with WIP Limits (svg_diagram)</title>
<text x="430" y="22" text-anchor="middle" font-size="16" font-weight="bold">Kanban Board with WIP Limits (svg_diagram)</text>
<rect x="20" y="40" width="150" height="36" fill="#e5e7eb" stroke="#374151" />
<text x="95" y="56" text-anchor="middle" font-weight="bold">Backlog</text>
<text x="95" y="70" text-anchor="middle" font-size="11">WIP: none</text>
<rect x="180" y="40" width="150" height="36" fill="#dbeafe" stroke="#1e40af" />
<text x="255" y="56" text-anchor="middle" font-weight="bold">Ready</text>
<text x="255" y="70" text-anchor="middle" font-size="11">WIP limit: 4</text>
<rect x="340" y="40" width="150" height="36" fill="#fef9c3" stroke="#854d0e" />
<text x="415" y="56" text-anchor="middle" font-weight="bold">In Progress</text>
<text x="415" y="70" text-anchor="middle" font-size="11">WIP limit: 3</text>
<rect x="500" y="40" width="150" height="36" fill="#fee2e2" stroke="#991b1b" />
<text x="575" y="56" text-anchor="middle" font-weight="bold">Verify</text>
<text x="575" y="70" text-anchor="middle" font-size="11">WIP limit: 2</text>
<rect x="660" y="40" width="180" height="36" fill="#dcfce7" stroke="#166534" />
<text x="750" y="56" text-anchor="middle" font-weight="bold">Done</text>
<text x="750" y="70" text-anchor="middle" font-size="11">WIP: none</text>
<rect x="20" y="80" width="150" height="280" fill="#f9fafb" stroke="#9ca3af" />
<rect x="180" y="80" width="150" height="280" fill="#f9fafb" stroke="#9ca3af" />
<rect x="340" y="80" width="150" height="280" fill="#f9fafb" stroke="#9ca3af" />
<rect x="500" y="80" width="150" height="280" fill="#f9fafb" stroke="#9ca3af" />
<rect x="660" y="80" width="180" height="280" fill="#f9fafb" stroke="#9ca3af" />
<rect x="30" y="92" width="130" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="95" y="116" text-anchor="middle">K-118 Log parser</text>
<rect x="30" y="140" width="130" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="95" y="164" text-anchor="middle">K-121 CAN retry</text>
<rect x="190" y="92" width="130" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="255" y="116" text-anchor="middle">K-112 Encoder fix</text>
<rect x="190" y="140" width="130" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="255" y="164" text-anchor="middle">K-115 Rig docs</text>
<rect x="350" y="92" width="130" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="415" y="116" text-anchor="middle">K-104 Drive tuning</text>
<rect x="350" y="140" width="130" height="40" rx="4" fill="#fecaca" stroke="#991b1b" />
<text x="415" y="164" text-anchor="middle">K-109 BLOCKED</text>
<rect x="510" y="92" width="130" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="575" y="116" text-anchor="middle">K-101 HIL run</text>
<rect x="670" y="92" width="160" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="750" y="116" text-anchor="middle">K-098 Watchdog patch</text>
<rect x="670" y="140" width="160" height="40" rx="4" fill="#ffffff" stroke="#6b7280" />
<text x="750" y="164" text-anchor="middle">K-099 Gripper log</text>
</svg>

#### Board Elements

| Element | Purpose | Robotics Example |
| --- | --- | --- |
| Columns | Workflow states | Backlog, Ready, In Progress, Verify (HIL or bench), Done |
| Cards | Work items | "Fix encoder glitch on joint 3" |
| WIP limits | Cap concurrent items per column or system | In Progress limit of 3 |
| Swimlanes | Separate classes of work or teams | Expedite, Field Support, Feature, Maintenance |
| Blocked markers | Show items unable to progress | Waiting on replacement drive |
| Avatars or labels | Show ownership and type | Firmware, Controls, Perception |
| Sub-columns (Doing/Done) | Show handoff readiness inside a state | Verify: Doing / Ready for Release |

#### Card Content

Cards typically carry: an identifier, a concise title, a class of service, dates (start and finish), dependencies, and blocker status. Extra fields can include hardware dependency, safety impact, and linked requirement IDs.

**Example**: A card represented as structured data, suitable for tooling.

```yaml
id: K-109
title: Replace faulty drive on bench rig 2
type: maintenance
class_of_service: standard
state: in_progress
blocked: true
blocker_reason: Replacement drive on backorder
hw_dependency: bench_rig_2
safety_impact: none
started: 2025-05-12
```

---

### WIP Limits

#### Purpose

WIP limits constrain the number of items in a workflow state (or the whole system). They expose bottlenecks, force completion before starting new work, reduce multitasking, and shorten cycle time.

#### Little's Law

The relationship among WIP, throughput, and cycle time in a stable system is given by Little's Law:

$$L = \lambda W$$

where $L$ is the average number of items in the system (WIP), $\lambda$ is the average arrival (equal to throughput in steady state) rate, and $W$ is the average time an item spends in the system (cycle time).

Rearranged for cycle time:

$$W = \frac{L}{\lambda}$$

**Example**: A team averages 12 items in progress and completes 6 items per week. Average cycle time is:

$$W = \frac{12}{6} = 2 \text{ weeks}$$

Reducing WIP to 6 while keeping throughput at 6 items per week yields an average cycle time of $6 / 6 = 1$ week. Little's Law holds under stability assumptions (arrival and departure rates roughly balanced, no persistent growth or shrinkage of WIP), and real systems vary from these ideal conditions.

#### Setting WIP Limits

| Approach | Description | Notes |
| --- | --- | --- |
| Start with team-size heuristics | For example, one to two items per person | A starting guess only; adjust with data |
| Limit per column | Each state has its own cap | Exposes stage-specific bottlenecks |
| Limit per system | Cap total items in the workflow | Simple, effective for small teams |
| Limit per swimlane or class | Separate caps for expedite or support work | Prevents one class from starving others |
| Adjust based on evidence | Tighten when items age or queue; loosen if the system starves | Treat as an experiment and observe results |

#### Reading the Signals

| Signal on Board | Interpretation | Typical Response |
| --- | --- | --- |
| Downstream column is full, upstream column keeps filling | Bottleneck downstream | Swarm on downstream work, do not start new upstream items |
| Downstream column is empty while upstream is full and blocked | Handoff or blockage upstream | Resolve blockers, review entry policies |
| Items repeatedly aging beyond typical cycle time | Hidden impediments or oversized items | Split items, address blockers, review policies |
| Team idle because WIP limit reached and nothing can move | Bottleneck outside team control (for example, waiting on hardware) | Escalate dependency, consider pulling simulation-workable work |

**Example**: A simple script that flags WIP limit violations from board data.

```python
from collections import Counter

wip_limits = {"Ready": 4, "In Progress": 3, "Verify": 2}

cards = [
    {"id": "K-104", "state": "In Progress"},
    {"id": "K-109", "state": "In Progress"},
    {"id": "K-110", "state": "In Progress"},
    {"id": "K-111", "state": "In Progress"},
    {"id": "K-101", "state": "Verify"},
]

counts = Counter(card["state"] for card in cards)

for state, limit in wip_limits.items():
    current = counts.get(state, 0)
    status = "VIOLATION" if current > limit else "ok"
    print(f"{state}: {current}/{limit} {status}")
```

**Output**

```plaintext
Ready: 0/4 ok
In Progress: 4/3 VIOLATION
Verify: 1/2 ok
```

---

### Flow Metrics

Kanban relies on empirical measures rather than estimates. The Kanban Guide identifies four primary flow measures.

| Metric | Definition | Use |
| --- | --- | --- |
| **WIP** | Number of items started but not finished | Enforce limits, detect overload |
| **Throughput** | Number of items finished per unit time | Forecast delivery capacity |
| **Cycle Time** | Elapsed time from when work starts on an item to when it finishes | Set expectations, detect delays |
| **Work Item Age** | Elapsed time since an in-progress item started | Identify at-risk items early |

Related terms:

| Term | Definition |
| --- | --- |
| **Lead Time** | Time from item request (or commitment) to delivery; includes queue time before work starts |
| **Flow Efficiency** | Ratio of active work time to total elapsed time |

Flow efficiency is expressed as:

$$\text{Flow Efficiency} = \frac{\text{Active Work Time}}{\text{Total Cycle Time}} \times 100\%$$

**Example**: An item takes 10 days from start to finish, with 2 days of hands-on work and 8 days waiting (for a rig, a review, or a part). Flow efficiency is $\frac{2}{10} \times 100\% = 20\%$. Values in this range are commonly reported in knowledge work, though published figures vary by source and context [Unverified as a general benchmark].

#### Visualizing Flow

**Cumulative Flow Diagram (CFD)**: a stacked area chart of item counts per state over time.

| CFD Feature | Meaning |
| --- | --- |
| Vertical distance between bands | WIP in that state |
| Horizontal distance across bands | Approximate cycle time |
| Widening band | Growing queue or bottleneck |
| Parallel, evenly spaced bands | Stable flow |
| Flat bands | No items moving (stalled) |

**Cycle Time Scatterplot**: each finished item plotted by completion date and cycle time, with percentile lines (for example, 50th, 85th, 95th).

**Aging WIP Chart**: in-progress items plotted by state and current age against percentile thresholds derived from historical cycle time.

**Example**: Computing cycle time percentiles from completed items.

```python
import numpy as np

cycle_times_days = [2, 3, 3, 4, 4, 5, 5, 6, 7, 9, 12, 15]

p50 = np.percentile(cycle_times_days, 50)
p85 = np.percentile(cycle_times_days, 85)
p95 = np.percentile(cycle_times_days, 95)

print(f"50th percentile: {p50:.1f} days")
print(f"85th percentile: {p85:.1f} days")
print(f"95th percentile: {p95:.1f} days")
```

**Output**

```plaintext
50th percentile: 5.0 days
85th percentile: 9.9 days
95th percentile: 13.6 days
```

Interpretation: about 85% of past items finished in roughly 10 days or fewer. This is a service-level expectation derived from history, and future results vary if the system or work mix changes.

---

### Service Level Expectations and Forecasting

#### Service Level Expectation (SLE)

An SLE states how long an item is expected to take, expressed as a percentile and duration, such as "85% of items finish within 10 days." It is derived from historical cycle time data and used to trigger attention when an item's age approaches or exceeds the threshold.

#### Probabilistic Forecasting with Monte Carlo Simulation

Instead of estimating each item, teams resample historical throughput to forecast completion of a batch of items.

**Example**: Forecasting how many weeks it takes to finish 30 items.

```python
import random

weekly_throughput_history = [4, 6, 5, 7, 3, 6, 5, 8, 4, 6]
items_remaining = 30
trials = 10000

def weeks_to_finish():
    done, weeks = 0, 0
    while done < items_remaining:
        done += random.choice(weekly_throughput_history)
        weeks += 1
    return weeks

results = sorted(weeks_to_finish() for _ in range(trials))
p50 = results[int(0.50 * trials)]
p85 = results[int(0.85 * trials)]
p95 = results[int(0.95 * trials)]

print(f"50% confidence: {p50} weeks")
print(f"85% confidence: {p85} weeks")
print(f"95% confidence: {p95} weeks")
```

**Output** (representative; results vary run to run because of random sampling)

```plaintext
50% confidence: 6 weeks
85% confidence: 7 weeks
95% confidence: 8 weeks
```

This approach assumes future throughput resembles the historical sample. Structural changes (team size changes, new hardware constraints) reduce its reliability.

---

### Classes of Service

Classes of service define how different kinds of work are treated in prioritization, WIP allocation, and policies.

| Class | Description | Typical Policy |
| --- | --- | --- |
| **Expedite** | Critical, time-sensitive work (for example, production line down, safety defect) | Bypasses normal queue; strict cap (often one at a time); triggers immediate swarming |
| **Fixed Date** | Work with a hard deadline (for example, trade show demo, regulatory submission) | Started early enough to meet the date using cycle time percentiles |
| **Standard** | Normal value-adding work | Pulled in priority order under normal WIP limits |
| **Intangible** | Valuable work without urgent payoff (for example, refactoring, tooling, documentation) | Reserved capacity slice so it is not perpetually starved |

**Example**: Written policy for the Expedite lane.

```plaintext
Expedite lane policy:
  - Maximum 1 item in the Expedite lane at any time.
  - Eligible only for: production stoppage, safety defect, field-critical regression.
  - Team stops pulling new Standard work until the Expedite item is stable.
  - Every Expedite item receives a short review within one week of closure.
  - Expedite usage rate above 10% of throughput triggers a process review.
```

Overuse of an expedite lane erodes flow for all other work and signals upstream process problems.

---

### Explicit Policies

Explicit policies remove ambiguity about how work moves. Typical policy categories:

| Policy Type | Example |
| --- | --- |
| Entry criteria (Ready) | Item has acceptance criteria, identified hardware dependencies, and safety classification |
| Exit criteria (Done) | Code reviewed, tests passing at the required level, documentation updated |
| WIP limits | In Progress limited to 3 items |
| Pull rules | Pull from Ready in priority order; do not start new work if any item in Verify has been waiting more than two days |
| Blocker handling | Blocked items get a visible marker and are reviewed daily |
| Prioritization | Expedite first, then Fixed Date by nearest deadline, then Standard by value |
| Escalation | Items exceeding the 95th percentile age are raised in the next review |

**Example**: Definition of Ready and Definition of Done as versioned policy.

```yaml
policies:
  version: 4
  definition_of_ready:
    - acceptance_criteria_written
    - hardware_dependency_identified
    - safety_classification_assigned
    - size_small_enough_for_sle
  definition_of_done:
    - peer_review_approved
    - automated_tests_pass
    - hil_or_bench_verification_recorded_if_hardware_touching
    - documentation_updated
```

---

### Cadences and Feedback Loops

Kanban does not mandate time-boxed iterations but recommends regular feedback loops, called **cadences**, each with a distinct purpose.

| Cadence | Purpose | Typical Frequency |
| --- | --- | --- |
| Daily standup or board walk | Review the board right to left, focusing on blocked and aging items | Daily |
| Replenishment meeting | Select items to move into Ready based on capacity and priority | Weekly or on demand |
| Delivery planning | Coordinate release or deployment of finished items | As needed |
| Service Delivery Review | Review SLE attainment and flow metrics | Every one to two weeks |
| Operations Review | Cross-team or cross-service view of demand, capacity, and dependencies | Monthly |
| Risk Review | Examine risks, dependencies, and hardware constraints | Monthly |
| Strategy Review | Align portfolio and direction | Quarterly |

**Example**: Right-to-left board walk order.

```plaintext
Walk order (right to left, prioritize finishing over starting):
  1. Verify column: anything ready to release? anything stuck?
  2. In Progress: any blocked items? any item older than the 85th percentile?
  3. Ready: is the queue right-sized and correctly prioritized?
  4. Backlog: any Expedite or Fixed Date items arriving?
  5. Any WIP limit breaches? Any policy changes to propose?
```

---

### Kanban Workflow Dynamics

```mermaid
flowchart LR
    A[Backlog] -->|Replenishment| B[Ready]
    B -->|Pull when capacity available| C[In Progress]
    C -->|Pull when Verify has capacity| D[Verify]
    D -->|Pass| E[Done]
    D -->|Fail| C
    C -.->|Blocked| F[Blocker Resolution]
    F -.-> C
    G[Expedite Request] -->|Bypass queue| C
```

The diagram shows pull between states, a rework loop from Verify back to In Progress, a blocker resolution path, and an expedite path that bypasses the normal queue.

---

### Kanban for Hardware-Coupled Robotics Work

#### Where Kanban Fits Well

| Work Type | Why Kanban Suits It |
| --- | --- |
| Field bug triage and hotfixes | Unpredictable arrival, mixed urgency |
| Calibration and rig maintenance | Continuous flow, interruptions common |
| Integration of third-party sensors or drives | Sporadic hardware availability, variable effort |
| Lab and test-rig support | Requests arrive irregularly; visibility of queues matters |
| DevOps and CI infrastructure for robotics | Ongoing improvements without natural iteration boundaries |
| Documentation and safety evidence upkeep | Steady background flow alongside feature work |

#### Making Hardware Constraints Visible

- Add a **blocked** marker with a mandatory reason field (for example, "waiting on replacement encoder").
- Use dedicated columns or sub-columns for hardware-gated states such as **Awaiting Bench Rig** or **In HIL Queue**.
- Apply a WIP limit to the rig-dependent column equal to the number of available rigs, so contention is explicit.
- Track **queue time** for rigs as a first-class flow metric.

**Example**: Board layout with hardware-gated states.

```plaintext
Columns:
  Backlog | Ready | In Development | Awaiting Rig (limit = rigs available) | On Rig | Review | Done

Notes:
  - "Awaiting Rig" and "On Rig" make contention visible.
  - WIP limit on "On Rig" equals the number of physical bench rigs.
  - Items that cannot progress without hardware wait in "Awaiting Rig", not in "In Development".
```

#### Handling Long Lead-Time Items

- Split procurement into its own card type with its own lane, so lead times are tracked separately from engineering effort.
- Start procurement cards early (they are on the critical path) and link dependent software cards to them.
- Make dependencies visible with card links or a dependency marker, and review them in the Risk Review cadence.

#### Safety-Relevant Work

- Add a **safety impact** field and a policy that safety-related items cannot enter Done without documented review by a qualified engineer.
- Dedicate a swimlane for safety-related work if it needs distinct review steps and traceability.
- Maintain traceability links between cards, requirements, tests, and evidence so that flow-based delivery still produces artifacts needed for certification. Acceptable use of continuous flow within regulated lifecycles varies by standard and certifying body [Unverified for any specific standard without checking the current edition].

---

### Kanban and Continuous Delivery

Flow-based delivery pairs naturally with **continuous integration and continuous delivery (CI/CD)** practices, where finished items are integrated and released frequently rather than held for a batch release.

| Practice | Contribution to Flow |
| --- | --- |
| Trunk-based development | Small, frequent merges reduce integration delay |
| Automated tests at multiple levels | Fast feedback reduces rework and Verify-stage queues |
| Feature flags | Decouple deployment from release, allowing incomplete features to merge safely |
| Small batch sizes | Shorter cycle time, lower risk per change |
| Automated release pipelines | Reduce manual queue time between Done and Deployed |

In robotics, deployment to physical machines often requires additional gating, such as staged rollouts to bench rigs, restricted cells, then production lines, with rollback plans and safety sign-off. Flow-based delivery applies within these gates by treating each stage as a visible state on the board.

**Example**: A staged release pipeline as workflow states.

```mermaid
flowchart LR
    A[Merged to Main] --> B[SIL Pass]
    B --> C[HIL Pass]
    C --> D[Bench Rig Trial]
    D --> E[Restricted Cell Trial]
    E --> F[Production Rollout]
    F --> G[Monitoring]
    G -.->|Regression| A
```

---

### Kanban vs Scrum vs Waterfall

| Dimension | Waterfall | Scrum | Kanban |
| --- | --- | --- | --- |
| Structure | Sequential phases | Fixed-length Sprints | Continuous flow |
| Roles | Project-defined | Product Owner, Scrum Master, Developers | None prescribed |
| Planning | Up-front, detailed | Per Sprint | Continuous replenishment |
| Commitment | Whole scope | Sprint Goal and selected items | Pull as capacity allows |
| Change handling | Formal change control | Between Sprints (via backlog) | Any time, subject to WIP and policies |
| Estimation | Effort estimates | Story points or similar (optional in Scrum Guide) | Flow metrics and forecasting; estimates optional |
| Key metrics | Milestones, earned value | Velocity (planning aid), Sprint Goal success | Cycle time, throughput, WIP, work item age |
| Release | Phase or project end | Potentially every Sprint | Whenever items are done |
| Best fit | Stable requirements, heavy certification | Product development with evolving requirements | Variable-demand, support, maintenance, continuous delivery |

#### Scrumban

**Scrumban** combines Scrum's cadences and roles with Kanban's WIP limits and flow metrics. Teams often adopt it when they want planned feature work but also handle interrupt-driven support. There is no single authoritative definition of Scrumban, and implementations vary widely.

| Element | Typical Scrumban Choice |
| --- | --- |
| Iterations | Optional or lightweight planning cadence |
| Backlog | Kept small and replenished on demand |
| WIP limits | Applied to workflow states |
| Metrics | Cycle time and throughput alongside or instead of velocity |
| Events | Retrospectives retained; other events tailored |

---

### Implementing Kanban Step by Step

1. **Map the current workflow.** Identify the actual states items pass through, including hidden queues (waiting for review, waiting for a rig).
2. **Create the board.** Start with columns that mirror reality, not an idealized process.
3. **Add cards for all current work**, including support requests and unplanned tasks.
4. **Set initial WIP limits.** Begin conservatively, using team size and current WIP as starting points.
5. **Write explicit policies.** Document entry, exit, prioritization, and blocker handling.
6. **Define classes of service** and policies for expedite work.
7. **Begin collecting flow data**: start and finish dates per item.
8. **Establish cadences**: a daily board walk, a replenishment cadence, and a periodic delivery review.
9. **Review flow metrics regularly** and adjust WIP limits, policies, and structure based on evidence.
10. **Evolve gradually.** Change one thing at a time and observe the effect on flow.

**Example**: Minimal data capture for flow metrics.

```python
from datetime import date

items = [
    {"id": "K-098", "started": date(2025, 5, 5),  "finished": date(2025, 5, 9)},
    {"id": "K-099", "started": date(2025, 5, 6),  "finished": date(2025, 5, 14)},
    {"id": "K-101", "started": date(2025, 5, 7),  "finished": None},
]

as_of = date(2025, 5, 16)

for item in items:
    if item["finished"]:
        cycle = (item["finished"] - item["started"]).days
        print(f'{item["id"]}: cycle time {cycle} days')
    else:
        age = (as_of - item["started"]).days
        print(f'{item["id"]}: in progress, age {age} days')
```

**Output**

```plaintext
K-098: cycle time 4 days
K-099: cycle time 8 days
K-101: in progress, age 9 days
```

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Board without WIP limits | Only a task list; no flow benefit | Set and enforce limits; review when breached |
| WIP limits treated as suggestions | Bottlenecks stay hidden | Agree on breach responses (swarm, stop starting) |
| Ignoring blocked items | Aging work, hidden delays | Visible blocker markers, daily review, escalation policy |
| Overusing expedite | Erodes flow for all other work | Strict expedite cap, review of usage rate |
| Measuring only throughput | Encourages splitting items artificially | Track cycle time, age, and quality together |
| Board that does not match reality | Metrics mislead | Model actual states, including waiting states |
| Using metrics to rank individuals | Gaming, mistrust | Use metrics for system improvement and forecasting |
| Items too large and variable | Unpredictable cycle time | Right-size items using historical percentiles |
| No improvement loop | Board becomes ritual | Regular service delivery reviews with concrete experiments |
| Assuming Kanban means no planning | Missed dependencies and deadlines | Use replenishment, forecasting, and fixed-date policies |

---

### Tooling

Boards can be physical (whiteboard and sticky notes) or digital. Digital tools commonly offer WIP limit enforcement, flow analytics (CFD, cycle time charts), and integrations with source control and CI. Examples include Jira, Azure Boards, GitHub Projects, GitLab Boards, Trello, and Kanbanize, among others. Feature sets change over time; consult current documentation before selecting a tool.

Physical boards give high visibility in a shared lab or workshop, which suits hardware-coupled teams. Hybrid approaches, with a physical board near the rigs and a digital mirror for metrics, are common.

**Conclusion**

Kanban and flow-based delivery optimize the continuous movement of work by visualizing it, capping WIP, making policies explicit, and steering improvement with flow metrics such as cycle time, throughput, and work item age. For robotics and automation teams, the method is well suited to interrupt-driven and hardware-gated work because it exposes queues, blockers, and shared-resource contention without demanding fixed iterations. It combines cleanly with Scrum, CI/CD, and plan-driven safety gates in hybrid settings. Actual benefits depend on disciplined WIP enforcement, honest workflow modeling, and a genuine improvement cadence, and outcomes vary with organizational context.

**Related Topics**

- Lean Software Development and Waste Elimination
- Theory of Constraints and Bottleneck Analysis
- Cumulative Flow Diagrams and Flow Analytics
- Monte Carlo Forecasting and Probabilistic Planning
- Scrumban and Hybrid Process Design
- Classes of Service and Expedite Policies
- Continuous Integration and Continuous Delivery for Robotics
- Feature Flags and Trunk-Based Development
- Service Delivery Reviews and Operations Reviews
- Kanban for Hardware Lab and Test-Rig Management