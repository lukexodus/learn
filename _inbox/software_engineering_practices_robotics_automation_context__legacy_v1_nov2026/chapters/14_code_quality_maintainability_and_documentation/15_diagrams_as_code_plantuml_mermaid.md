## Diagrams as Code (PlantUML, Mermaid)


### Overview

**Diagrams as code** is the practice of defining diagrams in plain-text source files and generating the visual output (SVG, PNG, PDF) with a rendering tool, instead of drawing them by hand in a graphical editor. The text source is version-controlled, reviewed, and built alongside the software it describes.

The two most widely used text-based diagram languages are:

- **Mermaid**: a JavaScript-based tool whose diagrams render natively in many Markdown environments (GitHub, GitLab, Obsidian, and most documentation-site generators).
- **PlantUML**: a Java-based tool with a broader catalog of diagram types, a preprocessor for reuse, and a standard library that includes the C4 model.

In robotics and automation, documentation must explain things that are hard to grasp from code alone: how perception, planning, and control nodes exchange data, what a safety supervisor does when a heartbeat is lost, and how a fleet server, edge computers, and field devices are wired together. These systems change often as hardware and requirements evolve. Diagrams that live as reviewable text in the repository are far more likely to stay accurate than slide-deck screenshots.

**Key Points**

- A diagram's source is a text file, so it can be diffed, reviewed in a pull request, blamed, and reverted like code.
- Mermaid favors zero-install rendering inside Markdown platforms. PlantUML favors breadth, reuse, and offline or CI rendering.
- Automatic layout is the central trade-off: authoring is faster and more consistent, but pixel-level control is limited.
- The strongest use of diagrams as code is **generating diagrams from a source of truth** (launch files, message definitions, URDF, schemas) so they cannot drift.
- Diagram sources are inputs to a build pipeline and deserve validation, pinned tool versions, and security review.

---

### Why Use Diagrams as Code

| Property | Drawn in a GUI editor | Defined as code |
| --- | --- | --- |
| Change review | Compare two images by eye | Line-by-line text diff in a pull request |
| History and blame | Opaque binary or XML blobs | Full version history with authorship |
| Consistency of style | Manual, drifts between authors | Shared theme and style files applied automatically |
| Merge conflicts | Practically unresolvable | Normal text merge |
| Automation | Difficult | Native: generate, lint, and render in CI |
| Generation from data | Not possible | Scripts emit diagrams from launch files, schemas, or models |
| Layout control | Total (pixel-perfect) | Limited; automatic layout engines decide positions |
| Learning curve | Low for simple drawings | Syntax must be learned |
| Very large diagrams | Manageable with effort | Layout can degrade; splitting is required |
| Onboarding contributors | Requires a specific tool license | Any text editor works |

**Costs to plan for**

- Auto-layout occasionally produces awkward results that need hints or restructuring.
- Rendering depends on tool versions, so output may differ between local machines, CI, and hosting platforms.
- Non-technical stakeholders may prefer to edit visually. A common compromise is to keep architecture and behavior diagrams as code and allow GUI tools for marketing or presentation material.

---

### Tool Landscape

| Tool | Runtime | Best suited for |
| --- | --- | --- |
| **Mermaid** | JavaScript (browser or Node) | Diagrams embedded directly in Markdown; quick flowcharts, sequences, states |
| **PlantUML** | Java (Graphviz optional for some diagram types) | UML, C4, timing diagrams, reusable includes, offline rendering |
| **Graphviz (DOT)** | Native binary | Arbitrary graphs; many robotics tools emit DOT |
| **D2** | Go binary | Modern declarative diagramming with multiple layout engines |
| **Structurizr DSL** | Java or container | A single C4 model rendered as many consistent views |
| **WaveDrom** | JavaScript | Digital timing waveforms for buses and signals |
| **Diagrams (Python library)** | Python | Cloud and infrastructure diagrams from Python code |
| **Kroki** | HTTP service (self-hostable) | One API that renders many text formats (Mermaid, PlantUML, Graphviz, and others) |

This topic focuses on Mermaid and PlantUML, with Graphviz DOT covered where it intersects with robotics tooling.

---

### Mermaid and PlantUML at a Glance

| Aspect | Mermaid | PlantUML |
| --- | --- | --- |
| Syntax style | Compact, keyword per diagram type | Verbose, closer to natural language |
| Runtime | JavaScript, no Java needed | Java required; Graphviz needed for certain diagram types |
| Native Markdown rendering | Widely supported [Unverified: platform support changes; confirm for your host] | Typically requires pre-rendering or a server |
| Diagram type breadth | Good and growing; several newer types are marked beta | Very broad, including timing, wireframes, C4 via stdlib, and JSON/YAML views |
| Reuse and templating | Limited (subgraphs, `classDef`, config) | Strong (`!include`, variables, procedures, themes, stdlib) |
| Layout engine | Dagre by default; ELK available as an option in recent versions [Unverified: version dependent] | Graphviz DOT or the pure-Java Smetana engine |
| Offline and CI rendering | `mmdc` (Mermaid CLI) uses a headless browser | `plantuml.jar` or the container image |
| Typical strength | Lightweight docs-in-README diagrams | Formal architecture and behavior documentation |

**Note on the examples that follow.** Mermaid samples in this document appear inside fenced blocks beginning with a marker line, `===MERMAID_DIAGRAM===`. That line is not Mermaid syntax. Remove it before saving a sample to a `.mmd` file or pasting it into a Markdown fence whose language identifier is `mermaid`.

---

### How the Pipeline Works

A diagrams-as-code workflow treats each diagram like a compiled artifact: source in Git, checked automatically, rendered by a pinned tool, and published where readers will see it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 790 220" width="790" height="220" role="img" aria-labelledby="pipe-title">
<title id="pipe-title">Diagram Build Pipeline (svg_diagram)</title>
<text x="395" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Diagram Build Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="150" height="64" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="95" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Source in Git</text>
<text x="95" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">.mmd .puml .dot</text>
<rect x="220" y="70" width="150" height="64" rx="8" fill="#fff4e6" stroke="#f08c00" />
<text x="295" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Validate</text>
<text x="295" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">syntax check + lint</text>
<rect x="420" y="70" width="150" height="64" rx="8" fill="#e6fcf5" stroke="#0ca678" />
<text x="495" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Render</text>
<text x="495" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">mmdc, PlantUML, dot</text>
<rect x="620" y="70" width="150" height="64" rx="8" fill="#f3f0ff" stroke="#7048e8" />
<text x="695" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Publish</text>
<text x="695" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">docs site, PR preview</text>
<line x1="170" y1="102" x2="218" y2="102" stroke="#444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="370" y1="102" x2="418" y2="102" stroke="#444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="570" y1="102" x2="618" y2="102" stroke="#444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<path d="M 695 136 L 695 180 L 95 180 L 95 138" fill="none" stroke="#888" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arrowhead)" />
<text x="395" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666">review feedback is applied by editing the source, never the rendered image</text>
</svg>

**Two ways to handle rendered output**

| Strategy | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Render in CI, do not commit images | Publish generated SVG as a build artifact or to the docs site | No binary churn; source is the single truth | Readers browsing the raw repository see only source unless the platform renders it |
| Commit rendered SVG next to source | A CI job or pre-commit hook regenerates and commits images | Works in any viewer, even offline | Noisy diffs; risk of stale images if regeneration is skipped |

A common approach is CI-only rendering for the docs site, with native Markdown rendering (Mermaid) for repository browsing.

---

### Mermaid Fundamentals

#### Embedding and Rendering

Mermaid can be used in several ways:

1. **Markdown fences**: a fenced code block whose language identifier is `mermaid`, rendered natively by supporting platforms and editors.
2. **Standalone files**: `.mmd` files rendered with the Mermaid CLI (`@mermaid-js/mermaid-cli`, command `mmdc`).
3. **Programmatic API**: the `mermaid` npm package, for custom web tooling.

Install and render with the CLI:

```bash
npm install -g @mermaid-js/mermaid-cli
mmdc -i docs/diagrams/architecture/ros-graph.mmd -o build/ros-graph.svg
```

The programmatic API can render and validate diagram text:

```javascript
import mermaid from 'mermaid';

mermaid.initialize({ startOnLoad: false, securityLevel: 'strict', theme: 'neutral' });

// parse() rejects on invalid syntax, which makes it usable as a validation step
await mermaid.parse(definition);

// render() resolves with the SVG markup
const { svg } = await mermaid.render('diagram-1', definition);
container.innerHTML = svg;
```

Behavior of these APIs, and whether `parse` requires a DOM environment in Node, may vary by Mermaid version.

#### Flowcharts

Flowcharts are the workhorse for process logic, data flow, and decision trees. Direction keywords are `TD` (top-down), `LR` (left-right), `BT`, and `RL`.

**Example**: robot task-execution logic.

```mermaid
flowchart TD
    S([Task received]) --> C{Battery above 20 percent?}
    C -->|No| D[Navigate to charger]
    D --> H[Charge until 80 percent]
    H --> C
    C -->|Yes| P[Plan trajectory]
    P --> V{Collision-free?}
    V -->|No| R[Replan with inflated costmap]
    R --> P
    V -->|Yes| E[Execute trajectory]
    E --> F([Task complete])
```

Common node shapes: `[rectangle]`, `(rounded)`, `([stadium])`, `{decision}`, `[(database)]`, `((circle))`, and `[[subroutine]]`. Edge forms: `-->` (arrow), `---` (line), `-.->` (dotted), `==>` (thick), and `-->|label|` (labeled).

**Subgraphs and styling** group related elements and highlight safety-relevant components:

```mermaid
flowchart LR
    subgraph Perception
        CAM[Camera driver] --> DET[Object detector]
        LID[LiDAR driver] --> FUS[Sensor fusion]
        DET --> FUS
    end
    subgraph Planning
        FUS --> PLN[Motion planner]
    end
    PLN --> CTL[Safety-rated controller]
    classDef safety fill:#ffe3e3,stroke:#c92a2a,stroke-width:2px;
    class CTL safety
```

#### Sequence Diagrams

Sequence diagrams show ordered interactions between components, which suits protocol, handshake, and timeout discussions.

**Example**: a pick-and-place interaction.

```mermaid
sequenceDiagram
    autonumber
    participant P as Task Planner
    participant M as Motion Controller
    participant G as Gripper Driver
    P->>M: MoveTo(pre_grasp_pose)
    activate M
    M-->>P: Reached
    deactivate M
    P->>G: Close(force=20N)
    activate G
    alt grasp confirmed
        G-->>P: GraspOK
        P->>M: MoveTo(place_pose)
    else grasp failed
        G-->>P: GraspFailed
        P->>P: Retry or abort
    end
    deactivate G
    Note over P,G: Timeouts apply to every request
```

| Element | Syntax | Meaning |
| --- | --- | --- |
| Solid arrow | `->>` | Synchronous or request message |
| Dashed arrow | `-->>` | Reply or response |
| Activation | `activate X` / `deactivate X` | Shows the lifeline is busy |
| Alternatives | `alt ... else ... end` | Conditional branches |
| Optional | `opt ... end` | Executes only if a condition holds |
| Loop | `loop ... end` | Repetition |
| Parallel | `par ... and ... end` | Concurrent interactions |
| Critical | `critical ... option ... end` | Must-succeed region with fallbacks |
| Note | `Note over A,B: text` | Annotation spanning participants |

#### State Diagrams

State diagrams are essential for supervisors, safety controllers, and mode managers. Use the `stateDiagram-v2` keyword, which is the current recommended syntax.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Armed: arm / self_test_ok
    Armed --> Running: start_task
    Running --> Armed: task_complete
    state Fault {
        [*] --> ProtectiveStop
        ProtectiveStop --> EmergencyStop: estop_pressed
    }
    Running --> Fault: heartbeat_lost
    Armed --> Fault: fault_detected
    Fault --> Idle: operator_reset
    note right of Fault
        Operator reset required
    end note
```

Composite states (`state Name { ... }`) let a transition apply to a whole group, such as any fault condition leading to a safe state. Documenting states as text also allows scripts to compare the diagram against the state enumeration in code.

#### Class and Entity-Relationship Diagrams

```mermaid
classDiagram
    class Sensor {
        \<\<interface\>\>
        +read() Measurement
        +calibrate() bool
    }
    class LidarSensor {
        -int rate_hz
        +read() Measurement
    }
    class ImuSensor {
        -float bias
        +read() Measurement
    }
    class Measurement {
        +float timestamp
    }
    Sensor <|.. LidarSensor
    Sensor <|.. ImuSensor
    LidarSensor --> Measurement
```

```mermaid
erDiagram
    ROBOT ||--o{ TELEMETRY_SAMPLE : emits
    ROBOT ||--o{ MISSION : executes
    MISSION ||--|{ TASK : contains
    ROBOT {
        string robot_id PK
        string firmware_version
    }
    TELEMETRY_SAMPLE {
        string robot_id FK
        datetime ts
        float battery_pct
    }
```

#### Other Mermaid Diagram Types

| Type | Keyword | Robotics and automation use |
| --- | --- | --- |
| Gantt chart | `gantt` | Cell commissioning schedule |
| Timeline | `timeline` | Firmware release history |
| Git graph | `gitGraph` | Firmware branching and release model |
| Mind map | `mindmap` | Hazard brainstorming |
| Requirement diagram | `requirementDiagram` | Requirement-to-test traceability |
| Pie chart | `pie` | Failure-category breakdown |
| Quadrant chart | `quadrantChart` | Risk or backlog prioritization |
| C4 diagrams | `C4Context`, `C4Container` | System context and containers (marked experimental in Mermaid's documentation at the time of writing) |
| Block, architecture, packet | `block-beta`, `architecture-beta`, `packet-beta` | Hardware block diagrams; protocol frame layouts such as CAN or fieldbus frames |

[Unverified: keywords and syntax for newer and beta diagram types have changed between Mermaid releases. Confirm against the documentation for your pinned version before adopting them.]

#### Configuration and Theming

Recent versions accept configuration in a YAML front matter block at the top of a diagram:

```mermaid
---
title: Pick and Place Flow
config:
  theme: neutral
  flowchart:
    curve: linear
---
flowchart LR
    A[Plan] --> B[Grasp] --> C[Place]
```

[Unverified: front matter configuration requires a sufficiently recent Mermaid version. Older versions use the `%%{init: {...}}%%` directive, which newer versions have deprecated.] Lines beginning with `%%` are comments.

Security is configured through `securityLevel`, with values `strict` (default in typical setups), `loose`, `antiscript`, and `sandbox`. Use `strict` for any diagram text that did not come from a trusted source.

Mermaid enforces limits on diagram text size and edge count (defaults on the order of tens of thousands of characters and a few hundred edges [Unverified: confirm current defaults]). A diagram that hits these limits should be split rather than the limits raised.

**Accessibility** metadata is supported for many diagram types:

```mermaid
flowchart LR
    accTitle: Perception to control data flow
    accDescr: Camera and LiDAR feed sensor fusion, which feeds the planner and then the controller.
    CAM[Camera] --> FUS[Fusion]
    LID[LiDAR] --> FUS
    FUS --> PLN[Planner] --> CTL[Controller]
```

#### Common Mermaid Syntax Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Node ID or label `end` in lowercase in a flowchart | Diagram breaks | Capitalize (`End`) or wrap the label in quotes |
| Node ID starting with `o` or `x` right after an edge, such as `A---oB` | Parsed as a circle or cross edge ending | Add a space (`A --- oB`) or rename the node |
| Parentheses, brackets, or special characters in labels | Parse error | Wrap the label in double quotes |
| Semicolons or `#` in sequence-diagram messages | Truncated text or parse error | Use entity codes such as `#59;` or reword |
| Mixing `graph` and `flowchart` features | Feature unavailable | Prefer `flowchart` for current syntax |
| `stateDiagram` versus `stateDiagram-v2` | Different rendering and feature set | Use `stateDiagram-v2` |
| Very long labels | Oversized, unreadable nodes | Shorten; use `<br/>` line breaks sparingly |

---

### PlantUML Fundamentals

#### Runtime and Command Line

PlantUML source is delimited by `@startuml` and `@enduml` (other diagram families use their own start markers, such as `@startgantt`). Rendering requires Java. Some diagram types (class, component, deployment, and others) also need Graphviz `dot`, unless the pure-Java Smetana layout engine is enabled.

```bash
# Render to SVG
java -jar plantuml.jar -tsvg docs/diagrams/architecture/system-context.puml

# Render into a specific output directory
java -jar plantuml.jar -tsvg -o ../../../build/diagrams "docs/diagrams/**/*.puml"

# Syntax check only, without generating images
java -jar plantuml.jar -checkonly docs/diagrams/**/*.puml

# Container-based rendering (no local Java install)
docker run --rm -v "$PWD:/data" -w /data plantuml/plantuml -tsvg docs/diagrams/architecture/system-context.puml
```

[Unverified: exact flag names such as `-checkonly` and their behavior may vary by PlantUML version. Run `java -jar plantuml.jar -help` for your build.] To use the pure-Java layout engine instead of Graphviz, add `!pragma layout smetana` to the diagram, noting that layouts differ between engines.

#### Sequence Diagrams

```plantuml
@startuml
title Pick and Place Interaction
autonumber
actor Operator
participant "Task Planner" as P
participant "Motion Controller" as M
participant "Gripper Driver" as G

Operator -> P : StartTask(item_id)
P -> M : MoveTo(pre_grasp_pose)
activate M
M --> P : Reached
deactivate M
P -> G : Close(force = 20 N)
alt Grasp confirmed
    G --> P : GraspOK
    P -> M : MoveTo(place_pose)
else Grasp failed
    G --> P : GraspFailed
    P -> Operator : Alert(retry_or_abort)
end
note over P, G : Every request has a timeout
@enduml
```

#### Component and Deployment Diagrams

These show software structure and where it runs, which is the most common architecture view in robotics.

```plantuml
@startuml
title ROS 2 Navigation Stack Deployment
skinparam componentStyle rectangle

node "Robot Onboard Computer" {
    component [lidar_driver] as lidar
    component [slam_node] as slam
    component [planner] as plan
    component [base_controller] as ctrl
    interface "/scan" as scan
    lidar --> scan
    scan --> slam
    slam --> plan : /map, /pose
    plan --> ctrl : /cmd_vel
}

node "Fleet Server" {
    component [fleet_coordinator] as fleet
    database "Telemetry DB" as db
    fleet --> db
}

cloud "Wi-Fi Network" as wifi
plan ..> wifi : status
wifi ..> fleet
@enduml
```

#### Activity Diagrams with Swimlanes

The current activity syntax uses `:action;` statements, `if`/`while`/`fork` control flow, and `|Lane|` swimlanes.

```plantuml
@startuml
title Task Execution Workflow
|Planner|
start
:Receive task;
:Plan trajectory;
while (Collision-free trajectory found?) is (no)
    :Replan with inflated costmap;
endwhile (yes)
|Controller|
:Execute trajectory;
fork
    :Monitor heartbeat;
fork again
    :Monitor joint limits;
end fork
|Planner|
:Report completion;
stop
@enduml
```

#### State Diagrams

```plantuml
@startuml
[*] --> Idle
Idle --> Armed : arm_command [self_test_ok]
Armed --> Running : start_task
Running --> Armed : task_complete

state Fault {
    [*] --> ProtectiveStop
    ProtectiveStop --> EmergencyStop : estop_pressed
}

Running --> Fault : heartbeat_lost
Armed --> Fault : fault_detected
Fault --> Idle : operator_reset
@enduml
```

#### Timing Diagrams

Timing diagrams are a PlantUML strength and directly useful for real-time work such as handshake timing, watchdog windows, and bus sequencing.

```plantuml
@startuml
robust "Motion Controller" as MC
concise "Gripper" as GR
binary "Heartbeat OK" as HB

@0
MC is Idle
GR is Open
HB is high

@100
MC is Commanding

@150
GR is Closing

@350
GR is Closed
MC is Idle

@400
HB is low
@enduml
```

#### Other PlantUML Diagram Families

| Family | Start marker | Use |
| --- | --- | --- |
| Use case | `@startuml` | Actors and system capabilities |
| Object | `@startuml` | Instance snapshots for examples |
| Gantt | `@startgantt` | Project schedules |
| Mind map and WBS | `@startmindmap`, `@startwbs` | Brainstorming and work breakdown |
| Network | `@startuml` with `nwdiag` | Network segments and addresses |
| Salt wireframes | `@startsalt` | Operator-console UI sketches |
| JSON and YAML views | `@startjson`, `@startyaml` | Visualizing configuration structures |
| ArchiMate and C4 | `@startuml` with stdlib | Enterprise and system architecture |

[Unverified: available families and marker names depend on the PlantUML version and installed dependencies.]

#### Reuse: Includes, Themes, and the Standard Library

Shared style keeps a large set of diagrams visually consistent. Put common settings in one file and include it:

```plantuml
' file: docs/diagrams/common/style.puml
skinparam shadowing false
skinparam defaultFontName Arial
skinparam ArrowColor #444444
skinparam componentBorderColor #1C7ED6
skinparam componentBackgroundColor #E7F5FF
```

```plantuml
@startuml
!include ../common/style.puml
component [planner]
component [controller]
planner --> controller : /cmd_vel
@enduml
```

Built-in themes are applied with `!theme <name>` (for example `!theme plain`). Include resolution rules (relative to the including file versus the working directory) may vary by version and security profile.

The preprocessor also supports variables, conditionals, functions, and procedures. Their quoting and scoping rules are subtle, so consult the PlantUML preprocessor documentation for your version before building shared macros.

**C4 model via the standard library.** The **C4 model** documents software architecture at four zoom levels: Context, Container, Component, and Code. PlantUML's standard library bundles C4 macros:

```plantuml
@startuml
!include <C4/C4_Container>

LAYOUT_WITH_LEGEND()
title Container Diagram: Fleet Platform

Person(op, "Fleet Operator", "Monitors robots and assigns tasks")
System_Ext(wms, "Warehouse Management System", "Source of orders")

System_Boundary(fleet, "Fleet Platform") {
    Container(ui, "Operator Console", "React", "Fleet status and task assignment")
    Container(api, "Fleet API", "Python, FastAPI", "Task allocation and robot registry")
    ContainerDb(db, "Telemetry Store", "PostgreSQL", "Robot state and history")
}
System(robots, "Robot Fleet", "ROS 2 based mobile robots")

Rel(op, ui, "Uses", "HTTPS")
Rel(ui, api, "Calls", "JSON/HTTPS")
Rel(api, db, "Reads and writes", "SQL")
Rel(wms, api, "Sends orders", "HTTPS")
Rel(api, robots, "Assigns tasks", "DDS or gRPC bridge")
@enduml
```

The C4 library version bundled with PlantUML depends on the PlantUML release, so pin the PlantUML version to keep output stable.

#### Server Mode and URL Encoding

The PlantUML server (container image `plantuml/plantuml-server`) renders diagrams over HTTP. Diagram text is compressed and encoded into the URL path, which enables embedding images by URL. Anything sent to a public server leaves your network, so use a self-hosted server for proprietary systems.

---

### Graphviz DOT in Robotics Tooling

**Graphviz DOT** is a general graph description language. Many robotics tools emit DOT because it maps naturally to nodes, frames, and dependencies. Examples include the `tf2_tools` `view_frames` utility (transform tree), `colcon graph` with a DOT output option (package dependency graph), and URDF graph utilities such as `urdf_to_graphiz`. [Unverified: availability, flag names, and output filenames vary by ROS 2 distribution and install method.]

A hand-written transform-tree sketch in DOT:

```dot
digraph tf_tree {
    rankdir=TB;
    node [shape=box, style=rounded];
    map -> odom [label="slam"];
    odom -> base_link [label="odometry"];
    base_link -> lidar_link [label="static"];
    base_link -> camera_link [label="static"];
}
```

```bash
dot -Tsvg tf_tree.dot -o tf_tree.svg
```

Because both Mermaid and PlantUML can be backed by Graphviz-style thinking (nodes, edges, ranks), knowledge of DOT transfers, and generated DOT can be converted or rendered directly in the same pipeline.

---

### Controlling Automatic Layout

Auto-layout removes drawing effort but can produce crossings or awkward ordering. Prefer restructuring the diagram before fighting the engine.

| Goal | Mermaid | PlantUML | Graphviz DOT |
| --- | --- | --- | --- |
| Change overall flow direction | `flowchart LR` or `TD` | `left to right direction` | `rankdir=LR` |
| Group related elements | `subgraph ... end` | `package`, `node`, `together { }` | `subgraph cluster_x { }` |
| Nudge relative position | Invisible link `A ~~~ B` | Hidden link `A -[hidden]-> B` | `{ rank=same; A; B; }` |
| Bias an edge direction | Reorder declarations | `A -up-> B`, `A -right-> B` | `constraint=false` on an edge |
| Reduce clutter | Split into several diagrams | Split; use `hide` and `remove` | Simplify graph; use edge labels sparingly |

---

### Generating Diagrams from a Source of Truth

Hand-maintained diagrams drift from reality. The most durable pattern is to **generate diagrams from the artifacts that define the system**, and let CI fail when a committed diagram no longer matches. Candidate sources include launch files, node and topic declarations, message and action definitions, URDF, database schemas, and state-machine tables.

**Example**: a stdlib-only Python script that converts a declarative ROS 2 graph description into a Mermaid flowchart. The output is deterministic (sorted) so unchanged input produces zero diff.

```python
#!/usr/bin/env python3
"""Generate a Mermaid flowchart of a ROS 2 computation graph from a JSON spec."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path


def safe_id(name: str) -> str:
    """Mermaid IDs must avoid special characters."""
    return re.sub(r"[^0-9A-Za-z_]", "_", name)


def label(text: str) -> str:
    """Escape double quotes for use inside a quoted Mermaid label."""
    return text.replace('"', "#quot;")


def validate(spec: dict) -> None:
    if "nodes" not in spec or not isinstance(spec["nodes"], list):
        raise ValueError("spec must contain a 'nodes' list")
    for node in spec["nodes"]:
        if "name" not in node:
            raise ValueError(f"node entry missing 'name': {node}")


def to_mermaid(spec: dict) -> str:
    validate(spec)
    nodes = sorted(spec["nodes"], key=lambda n: n["name"])
    topics = sorted(
        {t for n in nodes for t in n.get("publishes", []) + n.get("subscribes", [])}
    )

    out = ["flowchart LR"]
    for n in nodes:
        out.append(f'    {safe_id("n_" + n["name"])}["{label(n["name"])}"]:::rosnode')
    for t in topics:
        out.append(f'    {safe_id("t_" + t)}(["{label(t)}"]):::rostopic')
    for n in nodes:
        nid = safe_id("n_" + n["name"])
        for t in sorted(n.get("publishes", [])):
            out.append(f"    {nid} --> {safe_id('t_' + t)}")
        for t in sorted(n.get("subscribes", [])):
            out.append(f"    {safe_id('t_' + t)} --> {nid}")
    out.append("    classDef rosnode fill:#e7f5ff,stroke:#1c7ed6;")
    out.append("    classDef rostopic fill:#fff9db,stroke:#f08c00;")
    return "\n".join(out)


def main(argv: list[str]) -> int:
    if len(argv) != 3:
        print("usage: ros_graph_to_mermaid.py SPEC.json OUT.mmd", file=sys.stderr)
        return 2
    spec = json.loads(Path(argv[1]).read_text(encoding="utf-8"))
    Path(argv[2]).write_text(to_mermaid(spec) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
```

Input specification (`config/graph.json`):

```json
{
  "nodes": [
    {"name": "lidar_driver", "publishes": ["/scan"], "subscribes": []},
    {"name": "slam_node", "publishes": ["/map", "/pose"], "subscribes": ["/scan", "/odom"]},
    {"name": "planner", "publishes": ["/cmd_vel"], "subscribes": ["/map", "/pose", "/goal"]},
    {"name": "base_controller", "publishes": ["/odom"], "subscribes": ["/cmd_vel"]}
  ]
}
```

**Output**

```mermaid
flowchart LR
    n_base_controller["base_controller"]:::rosnode
    n_lidar_driver["lidar_driver"]:::rosnode
    n_planner["planner"]:::rosnode
    n_slam_node["slam_node"]:::rosnode
    t__cmd_vel(["/cmd_vel"]):::rostopic
    t__goal(["/goal"]):::rostopic
    t__map(["/map"]):::rostopic
    t__odom(["/odom"]):::rostopic
    t__pose(["/pose"]):::rostopic
    t__scan(["/scan"]):::rostopic
    n_base_controller --> t__odom
    t__cmd_vel --> n_base_controller
    n_lidar_driver --> t__scan
    n_planner --> t__cmd_vel
    t__goal --> n_planner
    t__map --> n_planner
    t__pose --> n_planner
    n_slam_node --> t__map
    n_slam_node --> t__pose
    t__odom --> n_slam_node
    t__scan --> n_slam_node
    classDef rosnode fill:#e7f5ff,stroke:#1c7ed6;
    classDef rostopic fill:#fff9db,stroke:#f08c00;
```

A CI **drift check** regenerates the diagram and fails if the committed copy differs:

```bash
python tools/ros_graph_to_mermaid.py config/graph.json docs/diagrams/generated/ros_graph.mmd
git diff --exit-code -- docs/diagrams/generated/
```

In practice the graph specification itself can be extracted from launch files or from a running system rather than maintained by hand. A hand-maintained spec is still better than a hand-drawn image, because it is diffable and machine-checkable.

---

### Repository Layout and Conventions

```text
docs/
└── diagrams/
    ├── README.md                     # conventions, tool versions, how to render
    ├── common/
    │   └── style.puml                # shared PlantUML style
    ├── architecture/
    │   ├── system-context.puml
    │   └── ros-graph.mmd
    ├── behavior/
    │   ├── supervisor-states.mmd
    │   └── pick-place-sequence.puml
    └── generated/
        └── ros_graph.mmd             # produced by tools/, never hand-edited
tools/
├── ros_graph_to_mermaid.py
└── lint_diagrams.py
```

| Convention | Rationale |
| --- | --- |
| One diagram per file | Clear diffs and ownership; easy reuse |
| Kebab-case descriptive filenames | Discoverable and stable links |
| Extensions `.mmd`, `.puml`, `.dot` | Tool-agnostic recognition by editors and CI |
| Generated diagrams in a separate folder marked "do not edit" | Prevents manual changes being overwritten |
| Title or version metadata inside each diagram | Readers can tell what they are looking at and how current it is |
| Pin tool versions in a documented location | Rendering differs between versions |
| CODEOWNERS entry for `docs/diagrams/` | Ensures architects or leads review structural changes |

---

### Automation

#### Linting Diagram Sources

A small linter catches structural mistakes and policy violations before rendering. This one checks the Mermaid diagram type, PlantUML start and end markers, remote includes, and file size.

```python
#!/usr/bin/env python3
"""Lightweight lint for diagram sources: structure, size, and unsafe includes."""
from __future__ import annotations

import re
import sys
from pathlib import Path

MAX_LINES = 150
MERMAID_TYPES = {
    "flowchart", "graph", "sequenceDiagram", "stateDiagram", "stateDiagram-v2",
    "classDiagram", "erDiagram", "gantt", "journey", "gitGraph", "mindmap",
    "timeline", "pie", "quadrantChart", "requirementDiagram", "C4Context",
    "C4Container", "block-beta", "architecture-beta", "packet-beta",
}
REMOTE_INCLUDE = re.compile(r"^\s*!include\w*\s+https?://", re.IGNORECASE)


def first_mermaid_statement(lines: list[str]) -> str:
    """Return the first meaningful line, skipping front matter and comments."""
    in_front = False
    for i, line in enumerate(lines):
        s = line.strip()
        if i == 0 and s == "---":
            in_front = True
            continue
        if in_front:
            if s == "---":
                in_front = False
            continue
        if not s or s.startswith("%%"):
            continue
        return s
    return ""


def check_mermaid(lines: list[str]) -> list[str]:
    first = first_mermaid_statement(lines)
    keyword = first.split()[0] if first else ""
    if keyword not in MERMAID_TYPES:
        return [f"unknown or missing diagram type: '{keyword}'"]
    return []


def check_plantuml(text: str) -> list[str]:
    problems: list[str] = []
    starts = len(re.findall(r"^\s*@start\w+", text, re.MULTILINE))
    ends = len(re.findall(r"^\s*@end\w+", text, re.MULTILINE))
    if starts == 0 or starts != ends:
        problems.append(f"unbalanced @start/@end markers ({starts}/{ends})")
    for n, line in enumerate(text.splitlines(), start=1):
        if REMOTE_INCLUDE.match(line):
            problems.append(f"line {n}: remote include is not allowed")
    return problems


def main(root: str) -> int:
    failures = 0
    files = sorted(list(Path(root).rglob("*.mmd")) + list(Path(root).rglob("*.puml")))
    for path in files:
        text = path.read_text(encoding="utf-8")
        lines = text.splitlines()
        problems: list[str] = []
        if len(lines) > MAX_LINES:
            problems.append(f"{len(lines)} lines exceeds {MAX_LINES}; consider splitting")
        if path.suffix == ".mmd":
            problems += check_mermaid(lines)
        else:
            problems += check_plantuml(text)
        for p in problems:
            print(f"{path}: {p}", file=sys.stderr)
        failures += bool(problems)
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "docs/diagrams"))
```

The Mermaid keyword list must be kept current with the version you pin, since new diagram types and beta keywords change over time.

#### Continuous Integration Workflow

This GitHub Actions workflow validates by rendering: a syntax error fails the build. Adapt paths and pin versions to your environment.

```yaml
name: diagrams
on:
  pull_request:
    paths:
      - "docs/diagrams/**"
      - "tools/**"

jobs:
  render:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-node@v4
        with:
          node-version: "20"

      - name: Lint diagram sources
        run: python3 tools/lint_diagrams.py docs/diagrams

      - name: Install Mermaid CLI
        run: npm install -g @mermaid-js/mermaid-cli@11

      - name: Render Mermaid
        run: |
          set -euo pipefail
          echo '{"args":["--no-sandbox"]}' > puppeteer-config.json
          mkdir -p build/diagrams
          find docs/diagrams -name '*.mmd' -print0 | while IFS= read -r -d '' f; do
            mmdc -p puppeteer-config.json -i "$f" -o "build/diagrams/$(basename "${f%.mmd}").svg"
          done

      - name: Render PlantUML
        run: |
          set -euo pipefail
          docker run --rm -v "$PWD:/data" -w /data plantuml/plantuml:<pinned-version> \
            -tsvg -o /data/build/diagrams "docs/diagrams/**/*.puml"

      - name: Check generated diagrams are current
        run: |
          python3 tools/ros_graph_to_mermaid.py config/graph.json docs/diagrams/generated/ros_graph.mmd
          git diff --exit-code -- docs/diagrams/generated/

      - uses: actions/upload-artifact@v4
        with:
          name: diagrams
          path: build/diagrams
```

The `--no-sandbox` browser flag is commonly used because headless browsers often cannot use their sandbox in containers, but it lowers isolation. Render only trusted, repository-controlled sources with it. Replace `<pinned-version>` with a specific PlantUML image tag.

#### Documentation Platform Integration

| Platform | Mermaid | PlantUML |
| --- | --- | --- |
| GitHub and GitLab Markdown | Native fence rendering | Generally needs pre-rendering or server integration |
| Obsidian | Native | Community plugin |
| MkDocs (Material) | Via SuperFences configuration | Plugin or a rendering service such as Kroki |
| Docusaurus | Official Mermaid theme | Community plugins |
| Sphinx | `sphinxcontrib-mermaid` | `sphinxcontrib-plantuml` |
| VS Code and JetBrains IDEs | Preview extensions | Mature plugins |

[Unverified: platform support and required configuration change frequently. Verify against current documentation for your host.]

Configuration snippets for two common documentation generators:

```yaml
# mkdocs.yml (Material for MkDocs)
markdown_extensions:
  - pymdownx.superfences:
      custom_fences:
        - name: mermaid
          class: mermaid
          format: !!python/name:pymdownx.superfences.fence_code_format
```

```javascript
// docusaurus.config.js
module.exports = {
  markdown: { mermaid: true },
  themes: ['@docusaurus/theme-mermaid'],
};
```

**Kroki** offers a single HTTP interface for many diagram languages (for example, posting Mermaid source to a path of the form `/mermaid/svg`). It simplifies pipelines that mix formats. Self-host it if diagrams describe proprietary designs.

---

### Reviewing Diagram Changes

A benefit of text sources is that a behavior change is visible as a small diff:

```diff
 sequenceDiagram
     participant P as Task Planner
     participant M as Motion Controller
-    P->>M: MoveTo(pre_grasp_pose)
+    P->>M: MoveTo(pre_grasp_pose, speed_limit=0.25)
     M-->>P: Reached
```

Practices that make diagram review effective:

- Attach a rendered preview (CI artifact or platform-rendered fence) so reviewers judge readability as well as correctness.
- Require a diagram update in the same pull request as a change that alters documented behavior. A pull request template checkbox works well.
- Ask reviewers to verify the *content* (are the states, timeouts, and safe stops right?) rather than the layout.
- Treat diagram changes to safety-relevant behavior with the same rigor as code changes to that behavior.

---

### Design Guidance for Effective Diagrams

#### One Diagram, One Purpose

Each diagram should answer a single question for a specific audience at a single level of abstraction. The C4 model's levels (Context, Container, Component, Code) illustrate this discipline: a context diagram for stakeholders, a container diagram for developers and operators, and component or code views only where they help.

| Question | Suitable diagram |
| --- | --- |
| What does the system interact with? | Context (C4 level 1) |
| What are the deployable parts and how do they communicate? | Container or deployment diagram |
| What happens, in order, during this interaction? | Sequence diagram |
| Which modes exist and what triggers transitions? | State diagram |
| How does data flow through the pipeline? | Flowchart or data-flow diagram |
| What timing relationships must hold? | Timing diagram |
| What entities and relations does the data model contain? | Entity-relationship diagram |

#### Sizing Diagrams

For a directed graph with $n$ nodes and $e$ edges (no self-loops), the **density** is:

$$\rho = \frac{e}{n(n-1)}$$

For the ROS graph generated earlier, there are $n = 10$ nodes (4 processes and 6 topics) and $e = 11$ edges, so:

$$\rho = \frac{11}{10 \times 9} \approx 0.12$$

That is sparse and reads easily. As $n$ grows and $\rho$ rises, edge crossings multiply and a diagram becomes unreadable regardless of tooling. [Inference: a practical rule of thumb is to split a diagram once it exceeds roughly 15 to 25 nodes or when edges visibly tangle; this is a heuristic, not a measured threshold.] Splitting options include separate views per subsystem, subgraphs or packages that collapse detail, and generated overview diagrams that link to detail diagrams.

#### Style and Readability

- Use one shared theme or style file so diagrams look consistent across the documentation.
- Prefer short, precise labels; move detail into a caption or the surrounding prose.
- Use a small, consistent visual vocabulary: for instance, one color for safety-rated components and one for third-party components, with a legend.
- Do not rely on color alone to carry meaning. Combine color with shape, border style, or text so the diagram works in grayscale and for color-blind readers.
- Include a title and, where supported, accessibility text. Explain the diagram's key message in the adjacent prose as well.

#### Anti-Patterns

| Anti-pattern | Symptom | Remedy |
| --- | --- | --- |
| **Mega-diagram** | One diagram shows everything and communicates nothing | Split by audience and abstraction level |
| **Committed image without source** | A PNG exists but nobody can edit it | Store source alongside; render in CI |
| **Hand-edited generated output** | Changes vanish at the next regeneration | Mark generated files; edit the generator or input |
| **Unpinned renderer** | Diagrams change appearance between machines | Pin PlantUML, Mermaid, and Graphviz versions |
| **Diagram rot** | Diagram contradicts the code | Generate from source of truth; drift checks; PR checklist |
| **Layout fighting** | Endless hidden links and hacks | Restructure or split the diagram |
| **Screenshot-only documentation** | No diffable history | Keep the text source as the canonical form |
| **Unvalidated AI-generated diagram** | Plausible but invented components or flows | Render, then verify every element against the real system |

AI assistants can draft Mermaid or PlantUML quickly, but the output must be rendered and checked against the real system. A confident diagram that shows a component or data flow that does not exist is worse than no diagram.

---

### Security and Governance

Diagram sources are *input to a program* (the renderer), and diagrams often describe sensitive system internals.

| Concern | Detail | Mitigation |
| --- | --- | --- |
| Untrusted diagram input | A renderer may read files or fetch URLs named in the source, for example PlantUML includes | Restrict PlantUML with its security profile setting (for example via the `PLANTUML_SECURITY_PROFILE` environment variable); block remote includes with the linter |
| Script execution in output | Interactive features and click callbacks in Mermaid can introduce scripts | Use `securityLevel: 'strict'` or `sandbox` for untrusted sources |
| Public rendering services | Sending source to a public server discloses it | Self-host PlantUML server and Kroki for proprietary work |
| Sensitive content in diagrams | Network topology, safety architecture, IP addresses, and hardware identifiers can aid an attacker or leak trade secrets | Apply the same classification and access rules as for the design documents they belong to; avoid embedding credentials or real addresses |
| Browser sandbox disabled in CI | `--no-sandbox` reduces isolation | Only render trusted, repository-controlled files with it; run CI jobs in ephemeral, unprivileged runners |
| Supply chain | Renderers and their dependencies are third-party code | Pin versions, use lockfiles, and review upgrades |

[Unverified: security profile names, defaults, and supported environment variables vary by PlantUML version. Consult the security documentation for your release.]

---

### Choosing Between the Tools

```mermaid
flowchart TD
    Q1{Must render natively in GitHub or GitLab Markdown?} -->|Yes| M[Mermaid]
    Q1 -->|No| Q2{Need timing, C4 stdlib, or wireframe diagrams?}
    Q2 -->|Yes| P[PlantUML]
    Q2 -->|No| Q3{Java runtime acceptable in CI?}
    Q3 -->|Yes| P
    Q3 -->|No| M
    P --> Q4{Need one model with many views?}
    M --> Q4
    Q4 -->|Yes| S[Consider Structurizr DSL]
    Q4 -->|No| D[Done]
```

A pragmatic mixed approach is common: Mermaid for lightweight diagrams embedded in READMEs and design documents, PlantUML for formal architecture views, timing diagrams, and anything needing shared macros, and Graphviz DOT wherever an existing tool already emits it.

---

### Adoption Checklist

- Diagram sources live in the repository, one diagram per file, with documented naming conventions.
- Tool versions for Mermaid, PlantUML, and Graphviz are pinned and documented.
- CI renders every diagram and fails on syntax errors.
- Generated diagrams are separated from hand-written ones, with a drift check.
- A linter enforces structure, size, and the no-remote-include rule.
- Shared style or theme files keep visuals consistent.
- Diagram changes are reviewed, with a rendered preview attached.
- Pull requests that change documented behavior are expected to update the relevant diagram.
- Security posture for renderers and public services is defined.
- Each diagram carries a title and, where supported, accessibility text.

---

**Conclusion**

Diagrams as code brings the benefits of software engineering practice, including version control, review, automation, and reproducibility, to system documentation. Mermaid offers convenient, low-friction rendering directly inside Markdown platforms, while PlantUML provides broader diagram coverage, reuse mechanisms, and strong offline rendering. Graphviz DOT underlies many robotics tools and remains valuable for arbitrary graphs. The highest-value practice is to generate diagrams from real sources of truth and verify them in CI, so documentation of nodes, transforms, states, and deployments stays consistent with the running system. Success depends on keeping each diagram focused, pinning tool versions, validating sources automatically, and treating diagram sources and renderers as part of the security and review perimeter.

**Related Topics**

- C4 model and Structurizr DSL for model-based architecture views
- UML fundamentals for software modeling (sequence, state, component, deployment)
- SysML and model-based systems engineering for robotic systems
- Graphviz layout engines and DOT language in depth
- D2 and other modern text-based diagram languages
- Docs-as-code pipelines (static site generators, link checking, documentation CI)
- Design documents and Requests for Comments, including how diagrams support them
- Architecture Decision Records and traceability between decisions and diagrams
- Behavior tree visualization and tooling for robot task logic
- Timing and waveform documentation for real-time buses (for example WaveDrom)
- Generating documentation from code (API docs, message definitions, dependency graphs)
- Technical writing and information design for engineering documentation