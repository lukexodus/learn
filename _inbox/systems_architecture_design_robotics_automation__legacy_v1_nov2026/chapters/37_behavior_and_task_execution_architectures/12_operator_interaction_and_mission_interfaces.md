## Operator Interaction and Mission Interfaces


### Introduction and Scope

An **operator interface** is the set of mechanisms through which a human observes, commands, supervises, and corrects a robotic or automated system. A **mission interface** is the subset of that surface used to define, validate, launch, monitor, modify, and review *missions* (goal-directed task sequences or plans) rather than to issue low-level motion commands.

The core architectural problem is this: autonomy executes tasks at machine speed using machine-readable representations, while humans reason about intent, risk, and exceptions using limited attention and bandwidth. The interface and its supporting architecture must translate between the two without hiding information the operator needs and without burdening the operator with information they cannot use.

This reference covers:

- Interaction paradigms and levels of autonomy
- Human-robot interaction (HRI) models and human-factors principles
- Mission definition, validation, and authoring interfaces
- Runtime supervision, situation awareness, and intervention
- Backend architecture (gateways, state aggregation, command handling)
- ROS 2 integration patterns
- Communication constraints, safety, security, and logging
- Testing, evaluation, and common failure modes

Behavior of specific tools, protocols, and standards varies by version and deployment, so verify APIs and compliance requirements against current documentation.

---

### Part 1: Interaction Paradigms

#### Spectrum of Operator Involvement

| Paradigm | Operator role | Autonomy role | Typical examples |
| --- | --- | --- | --- |
| **Direct teleoperation** | Continuously controls actuators | None or minimal assist | Bomb-disposal robot driving, crane remote control |
| **Shared control / assisted teleoperation** | Provides intent; guides motion | Fills in detail (collision avoidance, stabilization) | Teleoperated manipulator with virtual fixtures |
| **Supervisory control** | Sets goals, monitors, intervenes on exception | Executes sub-tasks autonomously | Warehouse fleet with exception handling |
| **Management by consent** | Approves proposed actions before execution | Proposes plans, awaits approval | Autonomous vehicle requesting permission for a maneuver |
| **Management by exception** | Notified only when conditions trigger | Acts autonomously unless flagged | Inspection robot reporting anomalies |
| **Fully autonomous (human-on-the-loop at most)** | Monitors; may stop | Self-directed | Lights-out production cell |

Sheridan's concept of **supervisory control** describes the operator as intermittently programming and monitoring a subordinate system that closes the low-level control loops itself. Many mission interfaces implement this model.

**Human-in-the-loop, on-the-loop, and out-of-the-loop**

- **In the loop:** the system cannot act without human input.
- **On the loop:** the system acts autonomously; the human supervises and can override or abort.
- **Out of the loop:** no human involvement during execution.

#### Levels of Automation

Frameworks such as Sheridan and Verplank's ten-level scale and the later Parasuraman, Sheridan, and Wickens model describe automation across four functional stages: **information acquisition**, **information analysis**, **decision selection**, and **action implementation**. Each stage may be automated to a different degree. A single "autonomy level" number is therefore a simplification; real systems often combine high automation in perception with low automation in action approval.

**Adjustable (sliding) autonomy** lets the level change at runtime, either by operator selection or by system triggers (for example, a confidence drop). Transfers of control must be explicit, acknowledged, and logged to avoid **mode confusion**, where operator and system disagree on who is in charge.

---

### Part 2: Human Factors Foundations

#### Situation Awareness

Endsley's model defines three levels of **situation awareness (SA)**:

1. **Perception:** noticing relevant elements (robot position, battery, obstacle alerts).
2. **Comprehension:** understanding what they mean (the battery will not last the route).
3. **Projection:** anticipating near-future states (the robot will stall at the next hallway).

Interface design should support all three levels, not only raw data display. A common failure is presenting perception-level data (hundreds of telemetry values) while leaving comprehension and projection to the operator.

#### Workload and Attention

- **Cognitive workload** rises with the number of robots, event rate, and decision complexity.
- A rough planning heuristic from human-robot interaction research, **fan-out**, estimates how many robots one operator can effectively manage. A commonly cited approximation relates fan-out to the ratio of neglect time to interaction time:

$$FO \approx \frac{NT}{IT} + 1$$

where $NT$ is **neglect time** (how long a robot can operate acceptably without attention) and $IT$ is **interaction time** (how long the operator needs to service it). This is a simplified model; real fan-out depends on task variability, interruption cost, and operator skill, so treat results as estimates [Inference].

#### Known Human-Automation Problems

| Problem | Description | Design response |
| --- | --- | --- |
| **Automation complacency** | Operators over-trust and monitor less | Meaningful engagement tasks, anomaly cues, periodic checks |
| **Automation bias** | Operators accept system advice despite contrary evidence | Show reasoning and confidence; require justification for overrides in critical cases |
| **Mode confusion** | Operator misreads current automation mode | Persistent, unambiguous mode display; mode-change announcements |
| **Out-of-the-loop unfamiliarity** | Operator cannot take over quickly | Context summaries at handover; replay of recent events |
| **Alarm flooding** | Too many alerts reduce attention to critical ones | Alarm prioritization, suppression, and rationalization |
| **Alert fatigue** | Frequent false alarms lead to ignoring | Tune thresholds; track false alarm rate |
| **Latency-induced instability** | Delays cause overcorrection in teleoperation | Predictive displays, move-and-wait, shared control |

#### Transparency

The SAT (Situation awareness-based Agent Transparency) model suggests an agent can be made transparent at three levels: what it is doing and its plan (level 1), why it is doing so (level 2), and what it expects to happen including uncertainty (level 3). Mission interfaces should expose intent, reasoning, and uncertainty in proportion to the risk of the decision.

---

### Part 3: Mission Lifecycle and Interface Touchpoints

A mission passes through distinct phases, each demanding different interface capabilities.

```mermaid
flowchart LR
    A[Author / Select] --> B[Validate]
    B --> C[Review and Approve]
    C --> D[Dispatch]
    D --> E[Execute and Monitor]
    E --> F{Exception or change?}
    F -- Yes --> G[Intervene: pause, modify, abort, reassign]
    G --> E
    F -- No --> H[Complete]
    E --> H
    H --> I[Debrief: logs, reports, replay]
    I --> A
```

| Phase | Operator goals | Interface capabilities |
| --- | --- | --- |
| **Author / Select** | Define what the robot should do | Templates, map-based editors, forms, scripting, natural language |
| **Validate** | Confirm the mission is feasible and safe | Static checks, simulation preview, constraint reports |
| **Review / Approve** | Authorize execution | Summaries, diffs, sign-off workflow |
| **Dispatch** | Start execution on selected robots | Robot selection, readiness checks, scheduling |
| **Execute / Monitor** | Maintain awareness, detect problems | Live map, progress view, alerts, camera feeds |
| **Intervene** | Change course | Pause/resume, retask, waypoint edit, teleop takeover, abort |
| **Debrief** | Learn and report | Event timeline, replay, metrics, audit trail |

---

### Part 4: Mission Authoring and Specification Interfaces

#### Authoring Modalities

| Modality | Strengths | Weaknesses | Best for |
| --- | --- | --- | --- |
| **Map/GIS-based (click waypoints, draw zones)** | Intuitive for spatial tasks | Limited for non-spatial logic | Navigation, coverage, patrol |
| **Form / template based** | Constrained, easy to validate | Rigid | Repetitive standard missions |
| **Graphical flow / block / tree editors** | Expresses control flow visually | Can become cluttered | Task sequencing with conditions |
| **Scripting / code** | Maximum flexibility | High skill barrier | Developers, advanced users |
| **Natural language / voice** | Low barrier, fast | Ambiguity, hard to verify | Quick tasking, high-level goals |
| **Demonstration / teach-in** | No programming; captures real motion | Generalization limits | Manipulation, teach-and-repeat |
| **Spreadsheet / schedule import** | Bulk missions from enterprise systems | Weak runtime feedback | Fleet scheduling |

#### Mission Model as Canonical Data

Regardless of how a mission is authored, it should compile into a **canonical, versioned, machine-validated mission model**. The interface edits this model; the executive consumes it. A representative schema in JSON:

```json
{
  "schema_version": "1.2",
  "mission_id": "m-2026-10-06-0042",
  "name": "Aisle inspection",
  "author": "operator_17",
  "constraints": {
    "max_duration_s": 1800,
    "min_battery_pct": 30,
    "keep_out_zones": ["zone_restricted_3"]
  },
  "tasks": [
    {"id": "t1", "skill": "navigate", "params": {"waypoint": "aisle_1_start"}},
    {"id": "t2", "skill": "scan", "params": {"mode": "rfid"}, "timeout_s": 120,
     "on_failure": {"retry": 2, "then": "skip"}},
    {"id": "t3", "skill": "navigate", "params": {"waypoint": "dock"}}
  ],
  "approval": {"required": true, "role": "supervisor"}
}
```

**Design principles for the mission model**

- **Single source of truth:** the interface, validator, and executive all read the same model.
- **Explicit versioning:** a schema version in every mission enables migration and compatibility checks.
- **Declarative where possible:** describe *what* and *constraints*, leaving *how* to the autonomy stack.
- **Unique identifiers:** every task and mission has an ID so that events, logs, and commands reference it unambiguously.
- **Separation of intent and execution state:** the static mission definition is immutable once approved; runtime state is tracked separately.

#### Validation Pipeline

Validation should occur **before dispatch** and fail with actionable messages. Typical layers:

1. **Schema validation:** structure and types.
2. **Semantic validation:** referenced waypoints, skills, and robots exist; parameters are in range.
3. **Capability matching:** the assigned robot supports every required skill.
4. **Feasibility checks:** reachability, estimated duration, estimated energy against battery.
5. **Constraint checks:** keep-out zones, speed limits, time windows, regulatory restrictions.
6. **Simulation or dry-run preview:** execute against a simulator or a path-feasibility service.
7. **Risk assessment:** flag high-risk tasks that need elevated approval.

```python
from dataclasses import dataclass, field
from typing import List

@dataclass
class Issue:
    severity: str          # "error" blocks dispatch; "warning" requires acknowledgement
    task_id: str
    message: str

@dataclass
class ValidationReport:
    issues: List[Issue] = field(default_factory=list)

    @property
    def can_dispatch(self) -> bool:
        return not any(i.severity == "error" for i in self.issues)

def validate(mission: dict, robot: dict, known_waypoints: set) -> ValidationReport:
    rep = ValidationReport()
    caps = set(robot["capabilities"])
    energy_per_s = robot["energy_pct_per_s"]
    est_energy = 0.0
    for t in mission["tasks"]:
        if t["skill"] not in caps:
            rep.issues.append(Issue("error", t["id"], f"Robot lacks skill '{t['skill']}'"))
        wp = t["params"].get("waypoint")
        if wp is not None and wp not in known_waypoints:
            rep.issues.append(Issue("error", t["id"], f"Unknown waypoint '{wp}'"))
        est_energy += t.get("timeout_s", 60) * energy_per_s
    margin = robot["battery_pct"] - est_energy
    if margin < mission["constraints"]["min_battery_pct"]:
        rep.issues.append(Issue("error", "-", f"Estimated end battery {margin:.1f}% is below the minimum"))
    elif margin < mission["constraints"]["min_battery_pct"] + 10:
        rep.issues.append(Issue("warning", "-", "Battery margin is thin"))
    return rep

robot = {"capabilities": ["navigate", "scan"], "energy_pct_per_s": 0.02, "battery_pct": 80}
mission = {
    "constraints": {"min_battery_pct": 30},
    "tasks": [
        {"id": "t1", "skill": "navigate", "params": {"waypoint": "aisle_1_start"}},
        {"id": "t2", "skill": "scan", "params": {"mode": "rfid"}, "timeout_s": 120},
        {"id": "t3", "skill": "grasp", "params": {}},
    ],
}
report = validate(mission, robot, {"aisle_1_start", "dock"})
for i in report.issues:
    print(f"[{i.severity}] {i.task_id}: {i.message}")
print("can_dispatch:", report.can_dispatch)
```

**Output**



```
[error] t3: Robot lacks skill 'grasp'
can_dispatch: False
```

**Explanation:** Estimated energy is $(60 + 120 + 60) \times 0.02 = 4.8\%$, which leaves about 75% and clears the minimum, so only the missing `grasp` capability blocks dispatch. Separating errors (block) from warnings (acknowledge) keeps validation strict without being obstructive.

#### Constraining Natural-Language and LLM-Assisted Tasking

Natural language and large-language-model interfaces are increasingly proposed for tasking. Because they are nondeterministic and can misinterpret intent, a safe architecture treats them as an **authoring aid**, not as an executor:

- The model output is converted into the **canonical mission schema**, never into direct actuator commands.
- The result passes through the **same validation pipeline** as any other mission.
- The operator sees a **human-readable rendering** of the proposed mission and must **explicitly confirm** it.
- Skill invocation is restricted to a **whitelisted skill set** with typed parameters.

This pattern keeps verification and authorization independent of the language interface. The reliability of any specific model for this purpose should be benchmarked on the target domain [Unverified].

---

### Part 5: Runtime Supervision Interfaces

#### Essential Display Elements

| Element | Purpose | Notes |
| --- | --- | --- |
| **Mission progress view** | Which task is active, which are done, what remains | Timeline or tree; shows estimates and slippage |
| **Spatial view (map)** | Robot pose, path, goal, hazards, other agents | Layers toggled by operator; uncertainty shown |
| **Health and status** | Battery, comms, sensors, faults | Aggregated status with drill-down |
| **Intent and plan preview** | Where the robot intends to go next | Supports projection-level SA |
| **Alerts and events** | Prioritized exceptions | Acknowledge and resolve workflow |
| **Video / sensor feeds** | Visual verification | On demand; bandwidth-aware |
| **Mode and authority indicator** | Who is in control, what autonomy level | Always visible |
| **Fleet overview** | Many robots at a glance | Color-coded state, exception-first sorting |

#### Information Design Principles

- **Exception-first display:** sort and highlight what needs attention rather than listing all robots equally.
- **Progressive disclosure:** summary first, details on demand.
- **Consistent semantics for color and shape:** use redundant encoding (icon plus text plus color) for accessibility and for color-vision deficiency.
- **Uncertainty visualization:** show localization covariance, detection confidence, and estimate staleness.
- **Data freshness indicators:** display the age of each key datum so stale values are not mistaken for current ones.
- **Minimal cross-view navigation for critical actions:** emergency stop and pause should be reachable at all times.

#### Alarm Management

Alarm philosophy borrows from process-control practice (for example, ISA-18.2 and EEMUA 191 in industrial settings; confirm applicability and edition for your domain). Key practices:

1. **Prioritize** alarms into a small number of levels (for example critical, warning, advisory).
2. **Require actionability:** every alarm should correspond to a defined operator response.
3. **Suppress derived alarms:** a lost-comms event should not also trigger a dozen dependent alarms.
4. **Shelve and acknowledge:** allow temporary suppression with audit logging.
5. **Measure:** track alarm rate per operator, standing alarms, and false-alarm ratio, and tune.

```python
from dataclasses import dataclass
from enum import IntEnum
import time

class Severity(IntEnum):
    ADVISORY = 1
    WARNING = 2
    CRITICAL = 3

@dataclass
class Alarm:
    key: str
    severity: Severity
    robot_id: str
    message: str
    timestamp: float

class AlarmManager:
    """De-duplicates repeats and suppresses alarms derived from a root cause."""
    SUPPRESSED_BY = {"sensor_stale": {"lost_comms"}, "nav_timeout": {"lost_comms"}}

    def __init__(self, repeat_window_s: float = 30.0):
        self.active = {}
        self.window = repeat_window_s

    def raise_alarm(self, alarm: Alarm):
        for root in self.SUPPRESSED_BY.get(alarm.key, ()):
            if (root, alarm.robot_id) in self.active:
                return None                       # derived alarm suppressed
        k = (alarm.key, alarm.robot_id)
        prev = self.active.get(k)
        if prev and alarm.timestamp - prev.timestamp < self.window:
            return None                           # duplicate within window
        self.active[k] = alarm
        return alarm

    def clear(self, key: str, robot_id: str):
        self.active.pop((key, robot_id), None)

    def display_order(self):
        return sorted(self.active.values(), key=lambda a: (-a.severity, a.timestamp))
```

#### Intervention Controls

| Command | Semantics | Caution |
| --- | --- | --- |
| **Pause / resume** | Suspend task execution while holding state | Define what happens to actuators and motion (hold position vs coast) |
| **Cancel task / abort mission** | Terminate current task or entire mission | Specify cleanup and safe-state behavior |
| **Skip / retry task** | Move on or reattempt | Confirm side effects are idempotent |
| **Retask / reassign** | Move work to another robot | Handle handoff of partial progress |
| **Edit in flight** | Modify waypoints or parameters during execution | Validate the delta, not just the new mission |
| **Teleop takeover** | Operator drives directly | Announce authority transfer; limit speed; confirm intent |
| **Return-to-base / safe stop** | Pre-defined safe behaviors | Must be available even when mission logic is faulty |
| **Emergency stop** | Immediate hazard removal | Implement in hardware/safety-rated circuits, not only in software UI |

An **emergency stop button in a software UI is not a substitute** for a hardware safety function. Safety-rated stops are covered by standards such as ISO 13850 (emergency stop principles) and the functional safety standards family (ISO 13849, IEC 61508, IEC 62061); editions and applicability vary, so consult current versions and a qualified safety engineer.

---

### Part 6: Command Semantics and Authority

Commands from an operator interface cross a network and can be delayed, duplicated, or reordered. A robust command layer defines clear semantics.

**Command lifecycle**

1. **Issued** by the operator.
2. **Authenticated and authorized** (identity and role checks).
3. **Validated** (schema, preconditions, current state).
4. **Accepted or rejected** with a reason.
5. **Executing**, with progress reports.
6. **Completed / failed / cancelled** with a result.

**Design requirements**

- **Idempotency:** repeated delivery of the same command ID has the same effect as one delivery.
- **Explicit acknowledgement:** the interface should distinguish "sent," "received by robot," "accepted," and "completed," since conflating them hides communication failures.
- **Command expiry:** time-bounded validity prevents stale commands from executing after a link recovers.
- **Sequence or version checks:** reject commands that apply to an outdated mission version.
- **Arbitration of authority:** only one entity holds control of a given robot or subsystem at a time; transfers are explicit.

```python
import time
from dataclasses import dataclass

@dataclass
class Command:
    cmd_id: str
    robot_id: str
    action: str
    mission_version: int
    issued_at: float
    ttl_s: float
    issuer: str

class CommandHandler:
    def __init__(self):
        self.seen = {}                         # cmd_id -> result
        self.mission_version = {}              # robot_id -> current version
        self.controller = {}                   # robot_id -> issuer holding authority

    def handle(self, cmd: Command, now: float):
        if cmd.cmd_id in self.seen:
            return self.seen[cmd.cmd_id]        # idempotent replay
        if now - cmd.issued_at > cmd.ttl_s:
            return self._finish(cmd, "rejected: expired")
        if cmd.mission_version != self.mission_version.get(cmd.robot_id, cmd.mission_version):
            return self._finish(cmd, "rejected: stale mission version")
        holder = self.controller.get(cmd.robot_id)
        if holder is not None and holder != cmd.issuer and cmd.action != "emergency_hold":
            return self._finish(cmd, f"rejected: controlled by {holder}")
        return self._finish(cmd, "accepted")

    def _finish(self, cmd, result):
        self.seen[cmd.cmd_id] = result
        return result

h = CommandHandler()
h.mission_version["r1"] = 3
h.controller["r1"] = "op_A"
now = time.time()
print(h.handle(Command("c1", "r1", "pause", 3, now, 5.0, "op_A"), now))
print(h.handle(Command("c2", "r1", "pause", 3, now - 10, 5.0, "op_A"), now))
print(h.handle(Command("c3", "r1", "abort", 3, now, 5.0, "op_B"), now))
print(h.handle(Command("c1", "r1", "pause", 3, now, 5.0, "op_A"), now))
```

**Output**



```
accepted
rejected: expired
rejected: controlled by op_A
accepted
```

**Explanation:** The fourth call replays command `c1` and returns the cached result without re-executing, demonstrating idempotent handling.

---

### Part 7: Backend Architecture for Interfaces

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="820" height="470" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Operator Interface Reference Architecture (svg_diagram)</text>
<rect x="20" y="60" width="170" height="330" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="1.5" />
<text x="105" y="88" text-anchor="middle" fill="#111111" font-weight="bold">Operator Clients</text>
<text x="105" y="125" text-anchor="middle" fill="#111111">Web console</text>
<text x="105" y="150" text-anchor="middle" fill="#111111">Mobile / tablet</text>
<text x="105" y="175" text-anchor="middle" fill="#111111">Teleop station</text>
<text x="105" y="200" text-anchor="middle" fill="#111111">Enterprise systems</text>
<text x="105" y="225" text-anchor="middle" fill="#111111">(WMS / MES)</text>
<rect x="240" y="60" width="200" height="330" rx="8" fill="#fff4d6" stroke="#b58900" stroke-width="1.5" />
<text x="340" y="88" text-anchor="middle" fill="#111111" font-weight="bold">Mission Service</text>
<text x="340" y="120" text-anchor="middle" fill="#111111">AuthN / AuthZ</text>
<text x="340" y="145" text-anchor="middle" fill="#111111">Mission store (versioned)</text>
<text x="340" y="170" text-anchor="middle" fill="#111111">Validation pipeline</text>
<text x="340" y="195" text-anchor="middle" fill="#111111">Scheduler / dispatcher</text>
<text x="340" y="220" text-anchor="middle" fill="#111111">State aggregator</text>
<text x="340" y="245" text-anchor="middle" fill="#111111">Alarm manager</text>
<text x="340" y="270" text-anchor="middle" fill="#111111">Audit log / event store</text>
<rect x="490" y="60" width="150" height="330" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="1.5" />
<text x="565" y="88" text-anchor="middle" fill="#111111" font-weight="bold">Robot Gateway</text>
<text x="565" y="125" text-anchor="middle" fill="#111111">Protocol bridge</text>
<text x="565" y="150" text-anchor="middle" fill="#111111">Store and forward</text>
<text x="565" y="175" text-anchor="middle" fill="#111111">Rate limiting</text>
<text x="565" y="200" text-anchor="middle" fill="#111111">Telemetry filtering</text>
<rect x="690" y="60" width="115" height="330" rx="8" fill="#e8f1fb" stroke="#2b5a8a" stroke-width="1.5" />
<text x="747" y="88" text-anchor="middle" fill="#111111" font-weight="bold">Robot</text>
<text x="747" y="125" text-anchor="middle" fill="#111111">Executive</text>
<text x="747" y="150" text-anchor="middle" fill="#111111">(BT / FSM)</text>
<text x="747" y="185" text-anchor="middle" fill="#111111">ROS 2 skills</text>
<text x="747" y="220" text-anchor="middle" fill="#111111">Safety</text>
<text x="747" y="240" text-anchor="middle" fill="#111111">controller</text>
<line x1="190" y1="190" x2="238" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="440" y1="190" x2="488" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="640" y1="190" x2="688" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="688" y1="230" x2="642" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="488" y1="230" x2="442" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="238" y1="230" x2="192" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow3)" />

<text x="410" y="425" text-anchor="middle" fill="`#111111`" font-size="12">Commands flow right (top arrows); telemetry and events flow left (lower arrows).</text>

<text x="410" y="445" text-anchor="middle" fill="`#111111`" font-size="12">Independent hardware safety path (not shown) bypasses all software layers.</text>

</svg>

#### Component Responsibilities

- **Client applications:** render state and capture intent; contain no safety-critical logic.
- **Mission service:** stores and versions missions, runs validation, schedules dispatch, enforces roles and approvals.
- **State aggregator:** merges telemetry from many robots into a consistent, timestamped fleet view and serves it to clients with appropriate rate limits.
- **Gateway:** translates between enterprise-grade protocols and the robot's internal middleware; buffers across connectivity gaps.
- **Executive on the robot:** runs the mission locally (behavior tree, state machine, or plan executor) so that loss of connectivity does not halt safe operation.

**Key design rule:** the robot must continue to behave safely and predictably when the link to the operator is lost. The interface supplies *intent and supervision*, not the control loop.

#### Communication Patterns

| Pattern | Use | Technologies (examples) |
| --- | --- | --- |
| **Request/response** | Commands, mission upload, queries | HTTP/REST, gRPC, ROS 2 services |
| **Publish/subscribe** | Telemetry, events, state | MQTT, DDS (ROS 2), WebSocket, Zenoh |
| **Long-running action with feedback** | Mission execution, navigation tasks | ROS 2 actions |
| **Streaming** | Video, point clouds | WebRTC, RTSP, compressed ROS 2 topics |
| **Bulk transfer** | Maps, logs, mission bundles | HTTPS, object storage |

**Bandwidth and latency management**

- Send **deltas and summaries** rather than full state wherever possible.
- Use **adaptive rates**: lower telemetry frequency on weak links, higher on demand during intervention.
- Compress and downsample maps, costmaps, and video; request full resolution only on demand.
- **Store and forward** events during disconnection, replaying them with original timestamps.
- Prefer **time-stamped, sequence-numbered messages** so receivers can detect gaps and reordering.

#### State Aggregation Example

```python
import time
from dataclasses import dataclass, field
from typing import Dict, Optional

@dataclass
class RobotState:
    robot_id: str
    pose: tuple = (0.0, 0.0, 0.0)
    battery_pct: float = 100.0
    mission_id: Optional[str] = None
    task_id: Optional[str] = None
    mode: str = "idle"
    last_seq: int = -1
    last_update: float = 0.0

class FleetState:
    STALE_AFTER_S = 5.0

    def __init__(self):
        self.robots: Dict[str, RobotState] = {}

    def ingest(self, msg: dict, now: float) -> bool:
        rs = self.robots.setdefault(msg["robot_id"], RobotState(msg["robot_id"]))
        if msg["seq"] <= rs.last_seq:
            return False                         # duplicate or out-of-order
        for k in ("pose", "battery_pct", "mission_id", "task_id", "mode"):
            if k in msg:
                setattr(rs, k, msg[k])
        rs.last_seq = msg["seq"]
        rs.last_update = now
        return True

    def view(self, now: float):
        rows = []
        for rs in self.robots.values():
            age = now - rs.last_update
            status = "STALE" if age > self.STALE_AFTER_S else rs.mode
            rows.append((rs.robot_id, status, round(rs.battery_pct, 1), round(age, 1)))
        # exception-first: stale first, then low battery
        rows.sort(key=lambda r: (r[1] != "STALE", r[2]))
        return rows

fs = FleetState()
fs.ingest({"robot_id": "r1", "seq": 1, "mode": "navigating", "battery_pct": 62.0}, now=100.0)
fs.ingest({"robot_id": "r2", "seq": 1, "mode": "scanning", "battery_pct": 18.0}, now=104.0)
fs.ingest({"robot_id": "r2", "seq": 1, "mode": "scanning", "battery_pct": 5.0}, now=104.5)
for row in fs.view(now=107.0):
    print(row)
```

**Output**



```
('r1', 'STALE', 62.0, 7.0)
('r2', 'scanning', 18.0, 3.0)
```

**Explanation:** The duplicate sequence number for `r2` is discarded, so the battery stays at 18.0. `r1` has not reported for 7 seconds and is flagged `STALE` and sorted first, illustrating exception-first display and freshness indication.

---

### Part 8: ROS 2 Integration Patterns

#### Typical Interface Surface

| ROS 2 mechanism | Operator-interface use |
| --- | --- |
| **Action** (`rclcpp_action` / `rclpy.action`) | Start, monitor (feedback), and cancel a mission or task |
| **Service** | Quick queries and state changes (pause, set mode, load map) |
| **Topic** | Telemetry, status, alerts, diagnostics |
| **Parameters** | Configurable thresholds and tuning |
| **Lifecycle nodes** | Controlled activation of mission components |
| **`diagnostic_msgs`** | Standardized health reporting |

Web clients commonly connect through a bridge such as **rosbridge** (WebSocket and JSON), **Foxglove Bridge**, or a custom gateway. Capabilities, message-type support, and performance differ between bridges and ROS distributions, so verify against the versions in use.

#### Mission Action Server Skeleton

A custom action definition (conceptual) for executing a mission:



```
# ExecuteMission.action
string mission_json          # goal: serialized mission
---
bool success                 # result
string outcome
string failed_task_id
---
string current_task_id       # feedback
float32 progress             # 0.0 to 1.0
string status_text
```

```python
import json
import rclpy
from rclpy.node import Node
from rclpy.action import ActionServer, CancelResponse, GoalResponse
# from my_interfaces.action import ExecuteMission   # custom interface package

class MissionServer(Node):
    def __init__(self):
        super().__init__("mission_server")
        self._server = ActionServer(
            self, ExecuteMission, "execute_mission",
            execute_callback=self.execute,
            goal_callback=self.on_goal,
            cancel_callback=self.on_cancel)

    def on_goal(self, goal_request):
        try:
            mission = json.loads(goal_request.mission_json)
            assert "tasks" in mission
        except Exception:
            return GoalResponse.REJECT           # reject malformed missions early
        return GoalResponse.ACCEPT

    def on_cancel(self, goal_handle):
        return CancelResponse.ACCEPT

    def execute(self, goal_handle):
        mission = json.loads(goal_handle.request.mission_json)
        tasks = mission["tasks"]
        for idx, task in enumerate(tasks):
            if goal_handle.is_cancel_requested:
                self.stop_current_skill()        # cancel running skill cleanly
                goal_handle.canceled()
                return ExecuteMission.Result(success=False, outcome="cancelled",
                                             failed_task_id=task["id"])
            fb = ExecuteMission.Feedback()
            fb.current_task_id = task["id"]
            fb.progress = idx / len(tasks)
            fb.status_text = f"Running {task['skill']}"
            goal_handle.publish_feedback(fb)
            ok = self.run_skill(task)            # placeholder blocking/async skill call
            if not ok:
                goal_handle.abort()
                return ExecuteMission.Result(success=False, outcome="task_failed",
                                             failed_task_id=task["id"])
        goal_handle.succeed()
        return ExecuteMission.Result(success=True, outcome="complete", failed_task_id="")
```

Because actions provide goal acceptance, feedback, results, and cancellation, they map naturally to the mission lifecycle shown to operators. A synchronous callback as above can block an executor thread; production implementations typically use a multi-threaded executor and callback groups, with behavior dependent on the ROS 2 distribution.

#### Fleet-Level Standards

For multi-vendor fleets, standardized interfaces reduce integration cost. Examples include the **Open-RMF** framework for multi-fleet traffic and task coordination, **VDA 5050** (a communication interface between a master control and automated guided vehicles, with order and state messages), and **MassRobotics** interoperability specifications. Message formats, versions, and capabilities differ among these, so check the current specification before adopting one.

---

### Part 9: Teleoperation and Shared Control Interfaces

Teleoperation is the operator interaction mode with the tightest timing requirements.

**Core challenges**

- **Latency and jitter:** round-trip delay degrades control and can destabilize closed-loop operation.
- **Limited perception:** camera field of view and absence of proprioceptive cues impair depth and spatial understanding.
- **Bandwidth:** video quality competes with control traffic.
- **Cognitive load:** driving through a camera view is tiring and error-prone.

**Mitigation techniques**

| Technique | Description |
| --- | --- |
| **Move-and-wait / supervised steps** | Operator commands a bounded motion, then waits for completion |
| **Predictive display** | Overlay predicted robot pose to compensate for delay |
| **Shared control / virtual fixtures** | Autonomy constrains or assists motion (collision avoidance, guidance corridors) |
| **Point-and-go commands** | Operator selects a target in the image or map; autonomy handles motion |
| **Multi-view and 3D rendering** | Combine cameras with reconstructed environment views |
| **Haptic feedback** | Force or vibration cues about contact and proximity |
| **Command limiting** | Speed and acceleration caps scaled by measured latency |
| **Deadman and heartbeat** | Robot stops if operator input or link heartbeat lapses |

A simple latency-aware speed limiter:

$$v_{max}(\tau) = \min\!\left(v_{nom},\ \frac{d_{stop}}{\tau + t_{react}}\right)$$

where $\tau$ is estimated one-way (or round-trip, depending on design) communication latency, $t_{react}$ is operator reaction time, $d_{stop}$ is the safe stopping margin, and $v_{nom}$ is the nominal speed. As latency grows, permitted speed shrinks. The exact formulation should be derived from the platform's stopping dynamics and verified experimentally.

```python
def latency_limited_speed(v_nom: float, d_stop: float, latency_s: float, t_react_s: float) -> float:
    denom = latency_s + t_react_s
    return v_nom if denom <= 0 else min(v_nom, d_stop / denom)

for lat in (0.05, 0.3, 1.0):
    print(f"latency {lat:.2f}s -> v_max {latency_limited_speed(1.5, 1.0, lat, 0.5):.2f} m/s")
```

**Output**



```
latency 0.05s -> v_max 1.50 m/s
latency 0.30s -> v_max 1.25 m/s
latency 1.00s -> v_max 0.67 m/s
```

**Explanation:** At 0.05 s, $1.0 / 0.55 \approx 1.82$ exceeds the nominal 1.5 m/s, so nominal speed applies. At 0.30 s the cap is $1.0 / 0.8 = 1.25$ m/s, and at 1.0 s it is $1.0 / 1.5 \approx 0.67$ m/s.

**Heartbeat and deadman pattern.** The robot-side watchdog expects a periodic operator heartbeat; if none arrives within a timeout, it transitions to a safe behavior (stop, hold, or return) *without* requiring a network round trip. The safe behavior and timeout must be chosen for the specific hazard analysis.

---

### Part 10: Explainability, Feedback, and Trust

Operators calibrate trust through interaction history and system transparency.

**Explanation content for mission interfaces**

- **What** the robot is doing now and what it will do next.
- **Why** a decision was made (for example, "rerouting: aisle 3 blocked").
- **How confident** the system is, with uncertainty ranges where meaningful.
- **What changed** since the operator last looked (a diff or event summary).
- **What the operator can do** about it (available actions with consequences).

**Practices**

- Provide **plain-language event messages** linked to technical detail on demand.
- Use **consistent terminology** across the interface, logs, and documentation.
- Surface **assumptions and limits** (for example, "map last updated 4 hours ago").
- Provide **confirmation dialogs scaled to risk**: avoid confirming trivial actions (which trains reflexive clicking) while requiring deliberate confirmation for irreversible or hazardous ones.
- Offer **undo or revert** where the action is reversible.

**Trust calibration** aims for operator reliance that matches true system reliability, neither over-trust (complacency) nor under-trust (disuse). Calibration is supported by showing reliability history and by exposing known limitations [Inference].

---

### Part 11: Security, Authorization, and Audit

Operator interfaces are a privileged control path into physical machinery, so they are a high-value attack surface.

| Concern | Controls |
| --- | --- |
| **Authentication** | Strong identity (SSO, MFA), session expiry, device binding |
| **Authorization** | Role-based or attribute-based access control; separate rights for view, author, approve, dispatch, teleop, and configuration |
| **Separation of duties** | Author and approver differ for high-risk missions |
| **Transport security** | TLS or equivalent on all links; mutual authentication between gateway and robots |
| **Middleware security** | DDS-Security (SROS 2) for ROS 2 where appropriate |
| **Input validation** | Treat all operator and API input as untrusted; enforce schema and range limits server-side |
| **Replay and tampering protection** | Signed or authenticated commands with nonces and expiry |
| **Least privilege** | Minimal rights per role and per robot group |
| **Audit trail** | Immutable log of who commanded what, when, and with which result |
| **Standards** | IEC 62443 (industrial automation and control systems security) and similar frameworks; verify applicability |

**Role matrix example**

| Role | View | Author | Approve | Dispatch | Teleop | Configure |
| --- | --- | --- | --- | --- | --- | --- |
| Observer | Yes | No | No | No | No | No |
| Operator | Yes | Yes | No | Yes (approved only) | Limited | No |
| Supervisor | Yes | Yes | Yes | Yes | Yes | No |
| Administrator | Yes | No | No | No | No | Yes |

An **audit record** should capture: timestamp, user identity, role, source device, command or mission ID, parameters, validation result, and outcome. Time synchronization (for example, NTP or PTP) across components makes cross-system reconstruction reliable.

---

### Part 12: Logging, Replay, and Debrief

Mission interfaces must support *after-action* understanding.

- **Event timeline:** merged stream of operator commands, mission events, alarms, state transitions, and robot faults on a common clock.
- **Replay:** re-render recorded state (poses, maps, video, plan) at variable speed, with the ability to jump to events.
- **Metrics:** mission duration, success rate, intervention count and cause, mean time to respond to alarms, idle time, and path efficiency.
- **Root-cause tooling:** link a failure to preceding events and to the exact mission version and configuration used.
- **Data retention and privacy:** define retention periods and access controls, especially for video and personal data; confirm applicable regulations for the jurisdiction.

In ROS 2, `rosbag2` records topics for replay; storage format and plugin options vary by distribution. Pair recordings with the mission definition and software version identifiers so that replays are reproducible.

---

### Part 13: Accessibility, Usability, and Design Process

**Usability practices**

- Conduct **task analysis** and **contextual inquiry** with actual operators before designing.
- Support operating environments realistically: gloves, glare, noise, small screens, intermittent attention.
- Provide **keyboard, touch, and (if relevant) voice** input options, with redundancy for critical actions.
- Follow accessibility guidance (for example, WCAG principles: contrast, scalable text, non-color cues).
- Use **multimodal alerts** (visual, auditory, haptic) with distinct, learnable patterns.
- Offer **configurable layouts** but protect critical elements from being hidden or removed.

**Relevant standards and guidance** (verify current editions): ISO 9241 (ergonomics of human-system interaction), ISO 11064 (ergonomic design of control centres), and ISO/IEC 25010 (software quality, including usability). For collaborative industrial robots, ISO 10218 and ISO/TS 15066 address human-robot collaboration safety.

**Evaluation methods**

| Method | Measures |
| --- | --- |
| **Heuristic evaluation** | Usability issues against established principles |
| **Think-aloud testing** | Reasoning and confusion points |
| **NASA-TLX** | Subjective workload |
| **SAGAT / SPAM** | Situation awareness (probe-based techniques) |
| **SUS (System Usability Scale)** | Overall perceived usability |
| **Error and recovery analysis** | Slips, mistakes, time-to-correct |
| **Simulated operations (wizard-of-oz, digital twin)** | Behavior under realistic scenarios and faults |

---

### Part 14: Testing the Interface and Mission Pipeline

| Level | What to test | Approach |
| --- | --- | --- |
| **Unit** | Validators, command handlers, state aggregator, alarm manager | Deterministic tests with fixed inputs |
| **Contract** | Interface between clients, mission service, gateway, robot | Schema and API contract tests |
| **Integration** | End-to-end author → validate → dispatch → execute | Simulated robots, hardware-in-the-loop |
| **Fault injection** | Link loss, delayed or duplicated messages, robot faults, stale data | Network emulation, scripted failures |
| **Load / scale** | Many robots and many clients | Synthetic telemetry generators |
| **Human-in-the-loop** | Real operators on scenario scripts | Usability and workload studies |
| **Security** | Authorization bypass, injection, replay | Penetration testing, fuzzing |

```python
def test_duplicate_command_is_idempotent():
    h = CommandHandler()
    h.mission_version["r1"] = 1
    now = 1000.0
    c = Command("cX", "r1", "pause", 1, now, 5.0, "op_A")
    assert h.handle(c, now) == "accepted"
    assert h.handle(c, now + 1) == "accepted"        # same cached result, no double effect
    assert len(h.seen) == 1

def test_stale_telemetry_is_flagged():
    fs = FleetState()
    fs.ingest({"robot_id": "r1", "seq": 1, "mode": "idle", "battery_pct": 90}, now=0.0)
    assert fs.view(now=10.0)[0][1] == "STALE"
```

---

### Part 15: Common Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| **Mode confusion** | Ambiguous or hidden autonomy mode | Persistent mode indicator, explicit handover confirmation |
| **Alarm flood** | No prioritization or root-cause suppression | Alarm rationalization, derived-alarm suppression |
| **Stale display mistaken for live** | Missing freshness indicators | Timestamps, age badges, graying of stale data |
| **Command executed late or twice** | Retries without idempotency or expiry | Command IDs, TTL, idempotent handlers |
| **Mission dispatched with hidden infeasibility** | Weak or absent validation | Multi-layer validation, dry-run preview |
| **Orphaned tasks after abort** | Cancel not propagated to running skills | End-to-end cancellation tests; robot-side cleanup |
| **Operator overload** | Too many robots or events per operator | Fan-out analysis, exception-first design, automation of routine cases |
| **Over-trust in autonomy** | Hidden uncertainty, no failure cues | Transparency, uncertainty display, periodic engagement |
| **Conflicting commands from multiple operators** | No authority arbitration | Single-controller locks, explicit takeover protocol |
| **Link loss causes unsafe behavior** | Robot depends on operator link for control | Local executive, heartbeat timeouts, defined safe states |
| **Unreproducible incidents** | Insufficient logging or version tracking | Event store, versioned missions, recorded configurations |
| **Unauthorized control** | Weak authentication or authorization | MFA, RBAC, signed commands, network segmentation |
| **Confirmation fatigue** | Too many trivial confirmations | Risk-scaled confirmation design |

---

### Part 16: Practical Design Procedure

1. **Identify users and contexts:** operators, supervisors, maintainers; environment, shift patterns, skill levels.
2. **Perform task and risk analysis:** which decisions need a human, which hazards exist, which actions are irreversible.
3. **Choose the interaction paradigm and autonomy levels** per function (perception, analysis, decision, action), including conditions for adjustment.
4. **Define the canonical mission model and skill catalog** with versioned schemas and typed parameters.
5. **Design the validation pipeline** and approval workflow proportional to risk.
6. **Specify command semantics:** acknowledgement stages, idempotency, expiry, authority arbitration.
7. **Design the supervision displays** around SA levels 1 to 3, exception-first, with visible freshness and mode.
8. **Design backend architecture:** gateway, state aggregation, store-and-forward, bandwidth management.
9. **Keep safety independent:** hardware-based emergency stop and protective functions outside the interface software stack.
10. **Implement security and audit** from the start, not as an afterthought.
11. **Test in layers,** including fault injection and human-in-the-loop trials with realistic scenarios.
12. **Instrument for learning:** collect metrics, review interventions, and iterate on the interface and autonomy boundaries.

---

**Key Points**

- Operator interfaces implement a spectrum from direct teleoperation to management by exception; most mission interfaces follow the supervisory control model.
- Autonomy level is multi-dimensional (information acquisition, analysis, decision, action), and adjustable autonomy requires explicit, logged authority transfers to avoid mode confusion.
- Situation awareness (perception, comprehension, projection) is the central design target; transparency and uncertainty display support it.
- A canonical, versioned, machine-validated mission model decouples authoring modality (map, form, tree editor, code, natural language) from execution.
- Natural-language and LLM-assisted tasking should produce schema-conformant missions that pass the same validation and explicit human confirmation as any other mission.
- Command handling needs staged acknowledgements, idempotency, expiry, version checks, and single-authority arbitration, since networks delay, duplicate, and reorder messages.
- The robot must remain safe on link loss: a local executive, heartbeat watchdogs, and defined safe states keep the interface in a supervisory role rather than a control-loop role.
- ROS 2 actions map naturally to mission lifecycles (goal, feedback, result, cancel); fleet standards such as Open-RMF and VDA 5050 address multi-vendor interoperability.
- Alarm management, exception-first displays, and freshness indicators reduce workload and prevent stale or flooded information from degrading decisions.
- Security, role separation, audit trails, and replayable logs are integral to operating a privileged control path into physical systems.
- Emergency stop and protective functions belong in safety-rated hardware or certified controllers, not solely in application-level UI.

**Conclusion**

Operator interaction and mission interfaces are the boundary where human intent meets autonomous execution. Effective designs treat that boundary as a system architecture problem, not just a screen design problem: a versioned mission model with layered validation, command semantics that tolerate unreliable networks, supervision displays built around situation awareness, a robot-side executive that remains safe without the operator link, and security, logging, and replay that make behavior accountable. Matching autonomy level and transparency to task risk, testing with real operators under fault conditions, and keeping safety functions independent of the interface produce systems that are both productive and trustworthy.

**Related Topics**

- Behavior specification languages and mission DSLs
- Behavior trees, state machines, and task executives
- Adjustable autonomy and mixed-initiative planning
- Teleoperation, haptics, and shared-control algorithms
- Human-robot interaction evaluation methods (NASA-TLX, SAGAT, SUS)
- Fleet management, traffic coordination, and Open-RMF
- VDA 5050 and multi-vendor AGV/AMR interoperability
- Alarm management and decision-support design
- Digital twins and simulation for mission preview and operator training
- Robotics cybersecurity, SROS 2, and IEC 62443
- Safety-rated monitoring, emergency stop design, and functional safety standards
- Logging, rosbag2 replay, and post-mission analytics
- Natural-language and multimodal robot tasking with verified execution