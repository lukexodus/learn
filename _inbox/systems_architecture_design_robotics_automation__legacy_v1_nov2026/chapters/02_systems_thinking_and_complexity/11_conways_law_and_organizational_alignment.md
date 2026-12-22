## Conway's Law and Organizational Alignment


### Overview

**Conway's Law** was articulated by Melvin Conway in 1968 (published in *Datamation*, "How Do Committees Invent?"). The original statement:

> Any organization that designs a system (defined broadly) will produce a design whose structure is a copy of the organization's communication structure.

The law is an observation about the coupling between **social structure** (who talks to whom, who owns what, who reports to whom) and **technical structure** (module boundaries, interfaces, service decompositions, data ownership). In Robotics & Automation, this coupling is amplified because systems are inherently multi-disciplinary: mechanical, electrical, firmware, controls, perception, planning, cloud/fleet, safety, and operations teams must all integrate into one physical product.

**Organizational Alignment** is the deliberate practice of shaping team structures, ownership, and communication paths so that the resulting system architecture matches the *intended* architecture. When this is done deliberately, it is known as the **Inverse Conway Maneuver**.

**Key Points**

- Architecture boundaries tend to emerge where team boundaries exist, and interfaces tend to be as rigid or as loose as the inter-team relationship.
- Misalignment produces friction: hidden coupling, integration failures, "throw it over the wall" handoffs, and duplicated functionality.
- Alignment is a design variable, not a side effect. Architects should treat team topology as part of the system design.
- The law is descriptive, not prescriptive. It describes a strong tendency, not an inviolable rule. [Inference] The strength of the effect varies with team size, tooling, and how much cross-team communication is tolerated.

---

### Theoretical Foundations

#### Homomorphism Between Structures

Conway's original argument rests on a structural mapping. Let $G_O = (V_O, E_O)$ be the organization's communication graph, where vertices are teams (or individuals) and edges are communication channels. Let $G_S = (V_S, E_S)$ be the system's dependency graph, where vertices are modules/components and edges are interfaces.

Conway's Law asserts that there is an approximate homomorphism:

$$\phi : G_S \rightarrow G_O$$

such that for every interface $(m_i, m_j) \in E_S$, the owning teams $\phi(m_i)$ and $\phi(m_j)$ must have a communication channel, or the interface will degrade or be redesigned to avoid needing one:

$$(m_i, m_j) \in E_S \;\Rightarrow\; (\phi(m_i), \phi(m_j)) \in E_O \;\;\text{or}\;\; \text{interface degrades}$$

Corollary: if the organization lacks an edge that the architecture requires, integration risk concentrates on that missing edge.

#### Communication Cost and Coordination

Coordination cost grows superlinearly with the number of people who must synchronize. For a group of $n$ people, the number of pairwise communication channels is:

$$C(n) = \frac{n(n-1)}{2}$$

This is the reason large teams tend to fracture into subteams, and why those subteams' boundaries become architectural seams.

#### Related Laws and Concepts

| Concept | Statement | Relevance |
| --- | --- | --- |
| **Brooks's Law** | Adding people to a late software project makes it later | Communication overhead grows with $C(n)$ |
| **Team Topologies** (Skelton & Pais) | Four fundamental team types and three interaction modes | Operationalizes the Inverse Conway Maneuver |
| **Cognitive Load** (Sweller; applied by Team Topologies) | A team's scope should fit within its cognitive capacity | Limits how much a single team can own |
| **Dunbar's Number** | ~150 stable social relationships | Bounds organizational units that coordinate informally |
| **Socio-technical Systems** (Trist & Bamforth) | Social and technical subsystems must be jointly optimized | Theoretical ancestor of Conway-style alignment |
| **Mirroring Hypothesis** (Colfer & Baldwin) | Organizational ties mirror technical dependencies | Empirical formalization of Conway's Law |

---

### Conway's Law in Robotics and Automation

Robotics systems have unusually strong forcing functions for Conway effects because of hardware/software boundaries, safety certification, and real-time constraints.

#### Typical Organizational Silos and Resulting Architectural Seams

| Team Silo | Typical Ownership | Resulting Architectural Seam |
| --- | --- | --- |
| Mechanical | Chassis, actuators, end effectors | Hardware abstraction boundary; CAD-defined interfaces |
| Electrical / Embedded | PCBs, motor drivers, fieldbus | Firmware/driver boundary; CAN/EtherCAT message contracts |
| Controls | Low-level loops, servo tuning | Real-time control layer; fixed-rate interfaces |
| Perception | Sensors, calibration, vision models | Sensor-fusion interface; perception output message schema |
| Planning / Autonomy | Motion planning, task planning | Planner API; trajectory contract |
| Safety | Functional safety, certification | Safety controller boundary; separated safety-rated channel |
| Cloud / Fleet | Telemetry, OTA, orchestration | Edge-to-cloud API; fleet management service |
| Operations / Field | Deployment, maintenance | Diagnostic and configuration interfaces |

#### Example: Misalignment in a Mobile Manipulator

Consider a mobile manipulator (base + arm) built by two teams: a "Base Team" and an "Arm Team," each with its own planner.

- **Organizational reality:** Two teams with limited communication.
- **Resulting architecture:** Two independent planners with a thin coordination layer. Whole-body motion (e.g., moving the base while reaching) is hard because neither team owns the joint planning problem.
- **Symptom:** The robot performs "move, stop, then reach" behavior instead of coordinated whole-body motion.
- **Alignment remedy:** Create a **Whole-Body Motion** stream-aligned team that owns the unified planning problem, with Base and Arm teams as platform/enabling teams providing well-defined kinematic and dynamic models.

---

### Architecture Diagram: Misaligned vs. Aligned Structure

The following SVG contrasts a misaligned structure (team boundaries cut across the intended capability) with an aligned structure (teams own end-to-end capabilities).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Conway's Law Alignment (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Conway's Law: Misaligned vs. Aligned Team Structure (svg_diagram)</text>


<text x="220" y="55" text-anchor="middle" font-weight="bold">Misaligned: Team per Layer (svg_diagram)</text>

<rect x="40" y="70" width="360" height="60" fill="`#fde2e2`" stroke="#b33" />

<text x="220" y="105" text-anchor="middle">Team A: UI / Operator Tools</text>

<rect x="40" y="150" width="360" height="60" fill="`#fde2e2`" stroke="#b33" />

<text x="220" y="185" text-anchor="middle">Team B: Autonomy Logic</text>

<rect x="40" y="230" width="360" height="60" fill="`#fde2e2`" stroke="#b33" />

<text x="220" y="265" text-anchor="middle">Team C: Drivers / Firmware</text>

<line x1="220" y1="130" x2="220" y2="150" stroke="#b33" stroke-width="2" />

<line x1="220" y1="210" x2="220" y2="230" stroke="#b33" stroke-width="2" />

<text x="220" y="325" text-anchor="middle" fill="#900">Every feature crosses all three teams</text>

<text x="220" y="345" text-anchor="middle" fill="#900">High handoff cost, slow delivery</text>



<text x="675" y="55" text-anchor="middle" font-weight="bold">Aligned: Team per Capability (svg_diagram)</text>

<rect x="480" y="70" width="180" height="220" fill="`#e2f3e2`" stroke="#2a7" />

<text x="570" y="95" text-anchor="middle" font-weight="bold">Navigation Team</text>

<text x="570" y="125" text-anchor="middle">UI slice</text>

<text x="570" y="155" text-anchor="middle">Planner slice</text>

<text x="570" y="185" text-anchor="middle">Driver slice</text>

<rect x="690" y="70" width="180" height="220" fill="`#e2f3e2`" stroke="#2a7" />

<text x="780" y="95" text-anchor="middle" font-weight="bold">Manipulation Team</text>

<text x="780" y="125" text-anchor="middle">UI slice</text>

<text x="780" y="155" text-anchor="middle">Planner slice</text>

<text x="780" y="185" text-anchor="middle">Driver slice</text>

<line x1="660" y1="180" x2="690" y2="180" stroke="#2a7" stroke-width="2" stroke-dasharray="4 3" />

<text x="675" y="325" text-anchor="middle" fill="#070">Each capability owned end to end</text>

<text x="675" y="345" text-anchor="middle" fill="#070">Explicit, narrow inter-team contracts</text>

<rect x="480" y="380" width="390" height="50" fill="#eef" stroke="#447" />
<text x="675" y="410" text-anchor="middle">Platform Team: shared middleware, safety, tooling</text>
<line x1="570" y1="290" x2="570" y2="380" stroke="#447" stroke-dasharray="4 3" />
<line x1="780" y1="290" x2="780" y2="380" stroke="#447" stroke-dasharray="4 3" />
</svg>

---

### The Inverse Conway Maneuver

The **Inverse Conway Maneuver** (term popularized by ThoughtWorks) means designing the organization to match the target architecture, rather than letting architecture passively reflect the current org chart.

#### Procedure

1. **Define the target architecture** in terms of bounded capabilities (e.g., Localization, Motion Planning, Grasping, Fleet Orchestration, Safety Supervision).
2. **Map dependencies** between capabilities and identify which should be tightly coupled (same team) versus loosely coupled (separate teams with a contract).
3. **Assign capability ownership** to teams sized within cognitive-load limits.
4. **Define interaction modes** between teams (collaboration, X-as-a-Service, facilitating).
5. **Establish interface contracts** (message schemas, APIs, timing guarantees, safety cases) as first-class artifacts.
6. **Measure and adjust**: track cross-team change coupling and integration lead time; reorganize where friction concentrates.

#### Mermaid Flow of the Maneuver

```mermaid
flowchart TD
    A[Define Target Architecture] --> B[Map Capability Dependencies]
    B --> C{Tightly coupled?}
    C -- Yes --> D[Assign to Same Team]
    C -- No --> E[Assign to Separate Teams]
    E --> F[Define Interface Contract]
    D --> G[Check Cognitive Load]
    F --> G
    G --> H{Within capacity?}
    H -- No --> I[Split Scope or Add Platform Team]
    I --> B
    H -- Yes --> J[Establish Interaction Modes]
    J --> K[Measure Coupling and Lead Time]
    K --> L{Friction found?}
    L -- Yes --> B
    L -- No --> M[Stable Aligned State]
```

---

### Team Topologies Applied to Robotics

Team Topologies defines four team types and three interaction modes. These map directly onto robotics organizations.

#### Team Types

| Team Type | Purpose | Robotics Example |
| --- | --- | --- |
| **Stream-aligned** | Deliver a continuous flow of value for a business capability | "Pick-and-Place Application" team shipping warehouse picking features |
| **Platform** | Provide internal services that reduce others' cognitive load | Robot middleware (e.g., ROS 2 distribution, transport tuning), simulation infrastructure, CI/HIL pipelines |
| **Enabling** | Help other teams adopt capabilities or close skill gaps | Functional-safety enablement team coaching product teams on ISO 13849 / IEC 61508 practices |
| **Complicated-subsystem** | Own a component requiring deep specialist knowledge | State-estimation/SLAM core, whole-body controller, grasp-synthesis model |

#### Interaction Modes

| Mode | Description | When to Use in Robotics |
| --- | --- | --- |
| **Collaboration** | Two teams work closely, boundaries are fluid | Early bring-up of a new sensor and its perception pipeline |
| **X-as-a-Service** | One team consumes another's product with minimal interaction | Application team consuming a stable navigation stack API |
| **Facilitating** | One team helps another improve capability | Safety enablement team assisting a product team's hazard analysis |

**Key Points**

- Prolonged collaboration between two teams signals an unclear or unstable boundary. It is intended to be temporary.
- X-as-a-Service works only when the provider treats the interface as a product with versioning, documentation, and SLAs.
- Complicated-subsystem teams protect stream-aligned teams from specialist cognitive load.

---

### Interface Contracts as the Alignment Mechanism

If the organization's communication is the constraint, then interface contracts are how communication is compressed into durable, low-bandwidth agreements.

#### Contract Elements for Robotics Interfaces

- **Syntactic contract:** message/type definitions (e.g., ROS 2 `.msg`/`.srv`/`.action`, Protobuf, DDS IDL).
- **Semantic contract:** frames of reference, units, sign conventions, covariance meaning.
- **Temporal contract:** publish rate, maximum latency, jitter bounds, timestamp source.
- **Quality contract:** accuracy, confidence semantics, degradation behavior.
- **Failure contract:** what is published on sensor loss, how staleness is signaled.
- **Safety contract:** which signals are safety-rated, integrity level, and independent channel requirements.

#### Example: Explicit Perception-to-Planning Contract

```python
# perception_contract.py
# Contract between the Perception team (provider) and the Planning team (consumer).
# Ownership: Perception team owns this file; Planning team reviews changes.

from dataclasses import dataclass
from enum import Enum
from typing import List


class TrackingState(Enum):
    NEW = 0
    TRACKED = 1
    COASTING = 2   # Prediction only, no fresh measurement
    LOST = 3


@dataclass(frozen=True)
class ObstacleTrack:
    track_id: int
    # Position in the 'map' frame, meters (REP-103: x forward, y left, z up)
    x: float
    y: float
    z: float
    # Velocity in the 'map' frame, meters per second
    vx: float
    vy: float
    # Row-major 2x2 position covariance (m^2)
    position_covariance: tuple
    state: TrackingState
    # Seconds since last measurement update; consumers must treat
    # values above STALENESS_LIMIT_S as invalid.
    age_since_update_s: float


STALENESS_LIMIT_S = 0.25          # Temporal contract
NOMINAL_PUBLISH_HZ = 20.0         # Temporal contract
MAX_END_TO_END_LATENCY_S = 0.10   # Sensor timestamp -> message publish


@dataclass(frozen=True)
class ObstacleList:
    # Timestamp is the sensor acquisition time, NOT the publish time.
    stamp_sensor_ns: int
    frame_id: str                 # Must be 'map'
    tracks: List[ObstacleTrack]
    # Set True if the perception pipeline is degraded (e.g., sensor dropout).
    degraded: bool
```

**Example**

A change to `position_covariance` semantics (for example, switching from 1-sigma to 2-sigma bounds) is a breaking change. Because the contract is a reviewed artifact owned by one team and consumed by another, the change requires a versioned migration rather than a silent modification. Without such a contract, the semantic drift would surface only at integration, and would likely be discovered by the team that has the least context.

---

### Detecting Misalignment

Misalignment leaves measurable signals in version control, issue trackers, and integration pipelines.

#### Indicators

| Indicator | What It Suggests |
| --- | --- |
| Frequent multi-team pull requests for a single feature | Feature slices cut across team boundaries |
| High **change coupling** between modules owned by different teams | Boundary is in the wrong place |
| Long integration lead time at a particular interface | Weak or missing communication channel |
| "Adapter" or "glue" layers growing between components | Interface designed around org friction rather than domain |
| Duplicate implementations (two path planners, two calibration tools) | Teams lack visibility or trust in each other's outputs |
| Bug ownership ping-pong | Ambiguous responsibility at the seam |
| Hardware/software integration slips clustering at handoff milestones | Sequential handoffs instead of concurrent engineering |

#### Change-Coupling Analysis (Sketch)

Mining commit history can quantify how often files in different team-owned directories change together. For modules $A$ and $B$, a simple coupling score is:

$$\text{Coupling}(A, B) = \frac{|\text{commits touching both } A \text{ and } B|}{|\text{commits touching } A \text{ or } B|}$$

A high score between modules owned by different teams flags a candidate boundary for realignment.

```python
# change_coupling.py
# Computes pairwise change coupling between top-level directories from git history.
# Behavior may vary with repository layout and commit hygiene (e.g., squashed merges).

import subprocess
from collections import defaultdict
from itertools import combinations


def commits_with_dirs(repo_path: str):
    """Yield a set of top-level directories touched by each commit."""
    out = subprocess.run(
        ["git", "-C", repo_path, "log", "--name-only", "--pretty=format:@@%H"],
        capture_output=True, text=True, check=True,
    ).stdout
    current = set()
    for line in out.splitlines():
        if line.startswith("@@"):
            if current:
                yield current
            current = set()
        elif line.strip():
            current.add(line.split("/")[0])
    if current:
        yield current


def coupling_scores(repo_path: str):
    touch_count = defaultdict(int)
    pair_count = defaultdict(int)
    for dirs in commits_with_dirs(repo_path):
        for d in dirs:
            touch_count[d] += 1
        for a, b in combinations(sorted(dirs), 2):
            pair_count[(a, b)] += 1

    scores = {}
    for (a, b), both in pair_count.items():
        union = touch_count[a] + touch_count[b] - both
        scores[(a, b)] = both / union if union else 0.0
    return dict(sorted(scores.items(), key=lambda kv: kv[1], reverse=True))


if __name__ == "__main__":
    for (a, b), s in list(coupling_scores(".").items())[:10]:
        print(f"{a:20s} <-> {b:20s}  coupling={s:.2f}")
```

**Output**



```
perception           <-> planning              coupling=0.41
firmware             <-> drivers               coupling=0.38
planning             <-> ui                    coupling=0.12
```

[Inference] Here, the high `perception <-> planning` coupling suggests either that the contract between them is unstable or that a shared capability is split across the two teams. The figures above are illustrative, not measured from a real repository.

---

### Hardware/Software Alignment Challenges

Robotics adds constraints beyond pure-software Conway effects.

#### Long Lead Times and Physical Coupling

Mechanical and electrical designs have long iteration cycles (weeks to months), while software iterates in hours. Team structures that force software to wait on hardware finalization freeze architectural decisions early, and hardware constraints become baked into software structure.

**Mitigations**

- **Hardware abstraction layers (HAL)** owned by a clearly designated team, so software teams develop against simulated or mock hardware.
- **Simulation and digital twins** as shared platform assets that decouple software iteration from hardware availability.
- **Hardware-in-the-loop (HIL) infrastructure** owned by a platform team.
- **Early cross-disciplinary design reviews** where mechanical, electrical, and software leads co-own interface specifications (mounting, connectors, protocols, thermal and power budgets).

#### Functional Safety and Certification

Safety standards (for example ISO 10218 for industrial robots, ISO 13849 and IEC 61508 for safety-related control functions, and ISO 3691-4 for driverless industrial trucks) require demonstrable independence and traceability between safety functions and non-safety functions. This forces an architectural boundary, and therefore usually an organizational boundary, between the safety team and the application teams.

- The safety controller and its software are commonly isolated on separate hardware or partitions.
- Safety requirements flow one way (safety team specifies, application teams comply), so an interface contract with formal traceability is mandatory.
- Behavior and applicable requirements vary by standard version, jurisdiction, and application; consult the current standards and a qualified assessor.

#### Real-Time vs. Non-Real-Time Split

Organizations often split into "real-time" (firmware/controls) and "non-real-time" (autonomy/cloud) groups. The resulting boundary tends to become a hard architectural line, typically a fixed-rate message interface. This is frequently beneficial, but becomes harmful when a capability (such as force-controlled insertion) requires tight cross-boundary feedback and neither team owns the end-to-end loop.

---

### Case Studies (Illustrative Patterns)

The following are generalized patterns, not accounts of specific companies. [Unverified] Specific real-world attributions should be checked against primary sources before citing.

#### Pattern 1: The Layered-Team Trap

**Situation:** Teams are organized by technical layer (UI, business logic, drivers). Every feature requires coordination across all three.

**Outcome:** Slow delivery, ownership ambiguity, and a rigid three-layer architecture that resists cross-cutting change.

**Realignment:** Reorganize into vertical capability teams (e.g., Navigation, Manipulation, Fleet Management), each owning its slice through all layers, with a platform team providing shared infrastructure.

#### Pattern 2: The Fleet Cloud/Edge Split

**Situation:** An "Edge Robot" team and a "Cloud" team communicate only through tickets.

**Outcome:** Edge-to-cloud protocol becomes brittle; OTA updates and telemetry schemas drift; incident response requires slow cross-team investigation.

**Realignment:** Establish a shared **Fleet Platform** team owning the edge agent and the cloud ingestion path together, with product teams as X-as-a-Service consumers.

#### Pattern 3: The Monolithic Autonomy Team

**Situation:** One large team owns perception, localization, planning, and control.

**Outcome:** Cognitive overload, a tangled shared codebase, and a bus-factor problem. Internal boundaries exist only by convention and erode.

**Realignment:** Split into complicated-subsystem teams (Localization/SLAM, Perception, Planning, Control) with explicit contracts, while retaining a stream-aligned application team that composes them.

---

### Applying Conway's Law in Practice

#### Step-by-Step Alignment Workflow

1. **Inventory current state.** Draw the actual communication graph (who reviews whose code, who attends whose standups, who escalates to whom), not the formal org chart.
2. **Reverse-engineer the architecture.** Extract module dependency graphs from the build system, message graphs from the runtime (for example, a ROS 2 node/topic graph), and ownership from `CODEOWNERS`.
3. **Overlay the two graphs.** Identify architectural edges with no organizational edge (integration risk) and organizational edges with no architectural edge (wasted coordination).
4. **Define the target architecture** based on product strategy and domain boundaries, not on current staffing.
5. **Redesign team boundaries** using the Inverse Conway Maneuver.
6. **Codify contracts** and ownership (`CODEOWNERS`, interface repositories, versioned schemas).
7. **Instrument and iterate.** Track lead time, change coupling, defect escape at interfaces, and incident attribution.

#### Ownership Encoding Example



```
# CODEOWNERS
# Ownership mirrors the intended architecture, one team per capability.

/perception/           @org/perception-team
/localization/         @org/localization-team
/planning/             @org/planning-team
/control/              @org/control-team
/safety_controller/    @org/functional-safety-team
/interfaces/           @org/architecture-guild   # Cross-team contracts require guild review
/platform/middleware/  @org/platform-team
```

#### Enforcing Boundaries in Code

Boundaries that exist only in the org chart erode. Encode them in tooling:

```python
# check_dependencies.py
# Fails CI if a package imports from a module it is not permitted to depend on.
# Behavior depends on how imports are expressed in the codebase (static analysis limits).

import ast
import pathlib
import sys

ALLOWED = {
    "planning":     {"interfaces", "platform"},
    "perception":   {"interfaces", "platform"},
    "control":      {"interfaces", "platform"},
    "localization": {"interfaces", "platform"},
}


def imports_of(path: pathlib.Path):
    tree = ast.parse(path.read_text())
    for node in ast.walk(tree):
        if isinstance(node, ast.Import):
            for alias in node.names:
                yield alias.name.split(".")[0]
        elif isinstance(node, ast.ImportFrom) and node.module:
            yield node.module.split(".")[0]


def main(root: str) -> int:
    violations = []
    for pkg, allowed in ALLOWED.items():
        for py in pathlib.Path(root, pkg).rglob("*.py"):
            for imp in imports_of(py):
                if imp in ALLOWED and imp != pkg and imp not in allowed:
                    violations.append(f"{py}: '{pkg}' must not import '{imp}'")
    for v in violations:
        print(v)
    return 1 if violations else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
```

**Output**



```
src/planning/local_planner.py: 'planning' must not import 'perception'
```

This failure indicates that the planner bypassed the `interfaces` contract and reached into perception internals, which is precisely the kind of boundary erosion Conway pressure produces when contracts are inconvenient.

---

### Limitations, Criticisms, and Boundary Conditions

- **Not deterministic.** Conway's Law describes a strong tendency. Deliberate architectural discipline, strong tooling, and shared platforms can partially decouple structure from org.
- **Cause and direction.** Architecture also shapes organizations (a reverse effect): once a system is decomposed, teams form around the components. Alignment is a feedback loop, not a one-way mapping.
- **Reorganization cost.** Restructuring teams has real costs (context loss, morale, delivery disruption). [Inference] Incremental realignment along the highest-friction seams is generally lower risk than wholesale reorganization, though outcomes depend on context.
- **Over-fragmentation.** Excessive splitting to mirror a fine-grained architecture produces heavy coordination overhead and premature interfaces. Boundaries drawn before the domain is understood tend to be wrong.
- **Remote and asynchronous work.** Communication structure now depends heavily on tooling (chat channels, review flows, documentation culture). [Inference] These channels may create informal coupling that the formal org chart does not show.
- **Third-party and open-source components.** Integrating external stacks (such as a vendor SDK or the ROS 2 ecosystem) imports *another organization's* communication structure into your architecture. Interface stability and upgrade cadence then depend on the external community.

---

### Practical Checklist

- [ ] The intended architecture is documented as a set of bounded capabilities.
- [ ] Each capability has exactly one owning team.
- [ ] Team scopes fit within cognitive-load limits.
- [ ] Every cross-team interface has a versioned, reviewed contract covering syntax, semantics, timing, quality, failure, and safety.
- [ ] Interaction modes (collaboration, X-as-a-Service, facilitating) are explicit and time-boxed where temporary.
- [ ] Ownership is encoded in `CODEOWNERS` and enforced by CI dependency checks.
- [ ] Simulation and HIL are provided as platform services to decouple hardware and software cadence.
- [ ] Safety-related functions have organizational independence consistent with applicable standards.
- [ ] Metrics (change coupling, integration lead time, interface defect rate) are tracked and reviewed.
- [ ] The alignment is revisited when product strategy or architecture changes.

---

### Conclusion

Conway's Law is best treated as a design constraint rather than a curiosity. In robotics and automation, where mechanical, electrical, software, safety, and operations disciplines must converge into one coherent system, the shape of the organization directly shapes the shape of the machine. Architects who model team topology, communication paths, and interface contracts as part of the system design, and who apply the Inverse Conway Maneuver deliberately, can steer toward architectures that are modular, evolvable, and safe, rather than discovering the organization's structure reflected in an accidental design.

**Related Topics**

- Team Topologies (stream-aligned, platform, enabling, complicated-subsystem teams)
- Inverse Conway Maneuver
- Bounded Contexts and Domain-Driven Design
- Cognitive Load and Team Scope
- Socio-technical Systems Design
- Interface Control Documents (ICDs) and Contract Testing
- Change-Coupling and Code Ownership Analytics
- Modular Open Systems Approach (MOSA) in Automation
- Hardware Abstraction Layers and Simulation-Driven Development
- Functional Safety Organization and Independence Requirements