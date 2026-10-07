## Managing Dependencies Between Disciplines Within a Sprint


### Overview

A sprint containing mechanical, electrical/firmware, and software/perception work items is not a flat backlog of equally-tractable tasks — it is a directed graph of cross-discipline dependencies with highly asymmetric completion times. Mechanical fabrication may take days to weeks, firmware bring-up and validation takes hours to days, and software iteration takes minutes to hours. Managing dependencies within a sprint means making this graph explicit, sequencing work against it, and protecting the sprint commitment from being invalidated by a single slow-moving hardware dependency.

### Why Dependencies Behave Differently in Robotics Sprints

**Key Points**

- In pure software teams, most dependencies are logical (API contracts, shared libraries) and can typically be mocked or stubbed to unblock parallel work
- In robotics, a subset of dependencies are physical: firmware validation may require an actual PCB revision to exist; perception tuning may require a physical sensor mounted at the correct pose; a control loop may require a fabricated linkage to test against
- Physical dependencies cannot be mocked away entirely — they can be *partially* de-risked (simulation, HIL rigs, synthetic data) but full validation still requires the physical artifact
- This means a sprint's critical path is often determined by the slowest physical dependency, not by the most software-complex task

### Dependency Types

| Type | Example | Mitigation Strategy |
| --- | --- | --- |
| Physical hardware dependency | Firmware needs fabricated PCB | Order long-lead items ahead of sprint; use dev boards/breakouts as interim substitutes |
| Interface/API dependency | Perception needs a stable sensor driver API | Freeze interface early via ICD; stub with a mock publisher |
| Data dependency | ML model needs recorded sensor data | Pre-record data in prior sprint using simulation or an available rig |
| Environmental dependency | Testing needs a physical test track/arena | Reserve test-rig time slots in sprint planning |
| Knowledge dependency | Software needs mechanical tolerances to bound expected sensor noise | Early cross-discipline design review before sprint start |

### Making Dependencies Visible: The Dependency Map

Dependencies should be mapped explicitly during sprint planning, not discovered reactively during the sprint. A common technique is a swimlane dependency board, one lane per discipline, with explicit edges denoting "blocks" relationships.

```mermaid
flowchart LR
    subgraph Mechanical
    M1[Sensor mount v2]
    end
    subgraph Firmware
    F1[IMU driver bring-up]
    F2[Sensor fusion filter tuning]
    end
    subgraph Software
    S1[State estimation integration]
    end
    M1 -->|mount delivered| F1
    F1 -->|raw data available| F2
    F2 -->|filtered pose topic| S1
```

**Key Points**

- Each edge should carry an estimated delivery date, not just a dependency label, so the receiving discipline can plan around it
- Items with no incoming dependency ("leaf" tasks, e.g., software work against a stable existing interface) should be prioritized early in the sprint to keep the team productive while long-lead items are in flight
- Items on the critical path (the longest dependency chain) determine whether the sprint goal is achievable and should be flagged distinctly from parallelizable work

### Techniques for De-Risking Physical Dependencies

#### 1. Interface Freezing

Freeze the interface (API, message schema, mechanical envelope) between two disciplines before either side starts implementation, so both sides can work in parallel against an agreed contract rather than sequentially.

**Example**

If the mechanical team commits to a bolt pattern and connector location for a new sensor mount at sprint start, the firmware team can begin driver work against a breakout board with the same connector, even before the final mount is fabricated, and integrate once the physical part arrives.

#### 2. Hardware-in-the-Loop (HIL) and Simulation Substitution

**Key Points**

- Simulation environments (e.g., physics engines modeling the robot's kinematics/dynamics) allow software and control work to proceed without waiting on the physical mechanism
- HIL rigs allow firmware to be validated against real electrical signals without the full mechanical assembly being complete
- Both are risk-reduction techniques, not full substitutes — final validation against physical hardware remains a required step before considering the dependency fully resolved [Inference — the degree to which simulation reduces risk depends on simulation fidelity, which is domain- and setup-specific]

#### 3. Long-Lead Item Pre-Ordering ("Hardware Runway")

Long-lead mechanical/electrical items (custom PCBs, machined parts, motors with long supplier lead times) are pulled into planning one or more sprints ahead of the software/firmware work that depends on them, so that by the time the dependent sprint starts, the physical part is already available or in final stages.

```mermaid
flowchart TD
    A[Sprint N-1: Order/fabricate part] --> B[Sprint N: Firmware bring-up]
    B --> C[Sprint N+1: Software integration]
```

#### 4. Interim Substitutes ("Breadboard Bridges")

Development boards, breakout boards, or off-the-shelf equivalents can stand in for custom hardware during early development, letting firmware and software teams proceed before the final custom part exists, at the cost of not exercising the exact final electrical/mechanical characteristics.

### Sprint Planning Adjustments for Dependency Management

**Key Points**

- Story point estimation is supplemented with a separate "lead time" or "wait time" estimate for hardware-dependent tasks, since point-based velocity assumes roughly uniform task duration
- Sprint commitment should explicitly separate "committed" work (no unresolved blocking dependencies) from "stretch" work (dependent on an in-flight physical deliverable), so the team's sprint goal isn't invalidated by a late part
- A designated cross-discipline role (often a technical lead or systems engineer) owns tracking the dependency graph and escalating at-risk critical-path items daily, distinct from the Scrum Master's process-facilitation role

### Common Anti-Patterns

**Key Points**

- **Treating all backlog items as independently plannable**: ignores that firmware/software tasks are often gated by mechanical/electrical deliverables, leading to mid-sprint blocking surprises
- **Estimating hardware tasks in the same story-point scale as software tasks**: story points capture relative software complexity poorly when the actual constraint is external lead time (e.g., a supplier shipping delay), not engineering effort
- **No interim substitute strategy**: forces firmware/software teams into full idle time whenever a physical part is delayed, rather than partially de-risking with breakout boards or simulation
- **Discovering the critical path only at sprint review**: dependency mapping should happen at planning time; discovering blocking chains reactively during the sprint defeats the purpose of the exercise

### SVG Diagram: Dependency Criticality View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Sprint Dependency Criticality (svg_diagram)</text>
<rect x="40" y="60" width="140" height="40" rx="6" fill="#4A90D9" />
<text x="110" y="85" text-anchor="middle" font-size="11" fill="white">Mechanical: Mount v2</text>
<rect x="260" y="60" width="140" height="40" rx="6" fill="#D9954A" />
<text x="330" y="85" text-anchor="middle" font-size="11" fill="white">Firmware: IMU driver</text>
<rect x="480" y="60" width="140" height="40" rx="6" fill="#4AA95C" />
<text x="550" y="85" text-anchor="middle" font-size="11" fill="white">Software: State est.</text>
<line x1="180" y1="80" x2="260" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="80" x2="480" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="360" y="160" text-anchor="middle" font-size="12" fill="#B94A4A">Critical path: 3-day mount fabrication delay shifts entire chain</text>
<rect x="40" y="180" width="640" height="40" rx="6" fill="none" stroke="#888" stroke-dasharray="4,2" />
<text x="360" y="204" text-anchor="middle" font-size="11">Parallel leaf task (no dependency): UI refactor, unit test backlog, docs</text>
</svg>

### Escalation and Tracking Cadence

| Signal | Action | Owner |
| --- | --- | --- |
| Critical-path item at risk of slipping | Escalate same-day at integration sync | Discipline lead |
| Interface not yet frozen at sprint start | Block dependent task assignment until frozen | Systems/technical lead |
| Long-lead part not ordered by planning cutoff | Pull into next sprint's runway, adjust commitment | Program/technical lead |
| Interim substitute diverges materially from final part | Flag integration risk explicitly in backlog item | Discipline lead assigned to task |

**Related Topics**

- Interface Control Documents (ICDs) and interface freezing practices
- Hardware-in-the-loop (HIL) testing integration into CI/CD pipelines
- Critical path method (CPM) applied to agile sprint planning
- Long-lead procurement planning in hardware-inclusive agile roadmaps
- Communication rituals for interdisciplinary agile teams
- Definition of Done for hardware-software co-developed systems