## Low-Code and No-Code Cobot Programming Platforms


### Overview

**Low-code and no-code (LCNC) cobot programming platforms** allow users to create, modify, and deploy robot applications without writing conventional text-based robot code (e.g., URScript, RAPID, KRL, Karel, or C++/Python). Instead, they replace or supplement programming with graphical, demonstration-based, template-driven, or natural-language interaction.

- **No-code**: The user builds the application entirely through visual or demonstrative means (drag-and-drop blocks, wizards, hand guiding, forms). No text code is required for the standard workflow.
- **Low-code**: The user works primarily visually but can drop into scripting, expressions, or custom extensions to handle logic that the visual layer cannot express.
- **Pro-code (for contrast)**: The user writes text code against an SDK, API, or robot programming language.

In **Human-Robot Collaboration (HRC) and cobotics**, LCNC platforms address a structural problem: collaborative robots are marketed for small and medium enterprises (SMEs), high-mix/low-volume production, and frequent redeployment, yet the people who own the process (operators, technicians, process engineers) are seldom robot programmers. LCNC lowers the skill barrier, shortens deployment time, and moves application knowledge closer to the shop floor.

**Key Points**

- LCNC does not remove the need for **engineering judgment**: risk assessment, safety configuration, tooling selection, and process validation remain necessary regardless of how the program is created.
- The programming paradigm (visual vs. text) is independent of the **safety architecture**. Safety-rated functions are configured in the controller's safety system and must be verified separately.
- Platform capabilities, licensing, and features change frequently across vendors and versions; specific product details below should be verified against current vendor documentation. [Unverified]

---

### Why LCNC Matters in Cobotics

| Driver | Explanation |
| --- | --- |
| Skills shortage | Robotics programmers are scarce; SMEs often cannot hire dedicated specialists |
| High-mix/low-volume production | Programs must change frequently; reprogramming cost dominates |
| Faster deployment | Setup time (days or hours instead of weeks) improves return on investment |
| Process-owner empowerment | Operators who understand the task can adapt the program directly |
| Standardization | Reusable templates and libraries reduce variability across cells |
| Training cost | Shorter learning curves reduce onboarding time |
| Peripheral integration | Plug-and-play grippers, vision, and sensors ship with pre-built programming components |

Programming effort is a substantial part of total robot-cell cost in many applications, which is why programming-time reduction is a headline value proposition of cobot vendors. [Inference] Exact cost proportions vary widely by application and are not universally quantified.

---

### Programming Paradigm Spectrum

```mermaid
flowchart LR
    A["Teach Pendant Text Programming"] --> B["Script / SDK Programming"]
    B --> C["Low-Code: Visual + Scripting"]
    C --> D["No-Code: Blocks / Wizards / Templates"]
    D --> E["Programming by Demonstration"]
    E --> F["Natural-Language / AI-Assisted"]

    A -. "Highest flexibility, highest skill" .-> B
    E -. "Lowest skill barrier, narrower scope" .-> F
```

| Paradigm | Interaction | Typical Skill Required | Flexibility | Typical Use |
| --- | --- | --- | --- | --- |
| Text programming (URScript, RAPID, KRL) | Editor, syntax | High | Very high | Complex logic, custom algorithms |
| SDK/API (Python, C++, ROS 2) | Code against libraries | High | Very high | Research, system integration |
| Low-code (visual + script nodes) | Program tree + expressions | Medium | High | Custom logic within guided structure |
| No-code (block-based, wizard-based) | Drag-and-drop, forms | Low | Medium | Standard applications (pick-and-place, palletizing) |
| Programming by demonstration (PbD) | Hand guiding, waypoint recording | Very low | Medium | Path teaching, simple tasks |
| Natural-language / AI-assisted | Text or voice prompts | Very low | Emerging | Program generation and modification [Unverified maturity] |

---

### Core Interaction Modalities

#### 1. Graphical Program Trees and Flowcharts

A **program tree** is a hierarchical, top-to-bottom sequence of instructions (move, set output, wait, if/else, loop, call subprogram). It is the dominant paradigm on many cobot teach pendants.

Typical node categories:

| Category | Examples |
| --- | --- |
| Motion | Move to joint pose, linear move, circular move, blended waypoints |
| I/O | Set digital/analog output, wait for input |
| Flow control | If/else, loop, switch, thread/parallel, timer |
| Variables | Assignments, arithmetic, arrays |
| Tool control | Open/close gripper, set tool center point (TCP), set payload |
| Force/compliance | Force mode, contact detection, compliant insertion |
| Vision | Locate part, get pose, calibrate |
| Communication | Modbus, socket, fieldbus commands |
| Templates/wizards | Palletizing, machine tending, screwdriving, dispensing |
| Custom script | Embedded text code for advanced logic |

A generic program tree for a pick-and-place task:

```text
Program
├─ BeforeStart
│   ├─ Set payload = 0.5 kg
│   └─ Move to Home (joint)
├─ Robot Program
│   ├─ Loop (until stop signal)
│   │   ├─ Wait until DI[Part_Present] = True
│   │   ├─ MoveJ Approach_Pick
│   │   ├─ MoveL Pick
│   │   ├─ Gripper Close
│   │   ├─ MoveL Approach_Pick
│   │   ├─ MoveJ Approach_Place
│   │   ├─ MoveL Place
│   │   ├─ Gripper Open
│   │   └─ MoveL Approach_Place
│   └─ MoveJ Home
└─ Error Handling
    └─ If Gripper_Fault → Stop and notify operator
```

#### 2. Block-Based (Scratch/Blockly-Style) Programming

Block-based environments render programming constructs as interlocking visual blocks, preventing syntax errors by construction. They are common in education and in some industrial products.

- Blocks snap together only when types are compatible.
- Blocks can be nested (loops, conditionals) and parameterized.
- Blockly-based tools can generate underlying text code (e.g., Python or a vendor language), giving an on-ramp from no-code to low-code.

#### 3. Programming by Demonstration (PbD) and Kinesthetic Teaching

The user physically guides the robot (hand guiding, "free-drive" mode) or uses a handheld teaching device, and the system records poses or trajectories.

Modes:

| Mode | Description | Notes |
| --- | --- | --- |
| Waypoint teaching | Guide to pose, press button to record | Most common; motion between waypoints is generated by the controller |
| Continuous path recording | Record the entire guided trajectory | Suited for painting, gluing, polishing; may require smoothing and resampling |
| Handheld teaching device | Tracked tool or wand recorded by external tracking | Enables teaching without touching the robot |
| Demonstration + generalization | Learn a skill from multiple demonstrations | Uses probabilistic or learning methods (e.g., movement primitives) |

Recorded path processing typically includes filtering and resampling. A simple moving-average smoothing over $N$ samples of a recorded pose sequence $x_i$ is:

$$\bar{x}_i = \frac{1}{N}\sum_{k=-\lfloor N/2 \rfloor}^{\lfloor N/2 \rfloor} x_{i+k}$$

Orientation data (quaternions) requires appropriate interpolation (e.g., spherical linear interpolation, SLERP) rather than component-wise averaging:

$$\text{slerp}(q_0, q_1; t) = \frac{\sin((1-t)\Omega)}{\sin\Omega}\,q_0 + \frac{\sin(t\Omega)}{\sin\Omega}\,q_1, \qquad \Omega = \arccos(q_0 \cdot q_1)$$

**Example** — Post-processing a recorded hand-guided trajectory in Python (conceptual illustration of what a platform does internally):

```python
import numpy as np


def resample_by_distance(points, spacing):
    """Resample a Cartesian polyline to roughly uniform spacing (meters)."""
    points = np.asarray(points, dtype=float)
    seg = np.linalg.norm(np.diff(points, axis=0), axis=1)
    s = np.concatenate([[0.0], np.cumsum(seg)])
    s_new = np.arange(0.0, s[-1], spacing)
    return np.column_stack([np.interp(s_new, s, points[:, i]) for i in range(3)])


def smooth(points, window=5):
    """Moving-average smoothing of positions."""
    points = np.asarray(points, dtype=float)
    kernel = np.ones(window) / window
    padded = np.pad(points, ((window // 2, window // 2), (0, 0)), mode='edge')
    return np.column_stack(
        [np.convolve(padded[:, i], kernel, mode='valid') for i in range(3)]
    )


recorded = np.cumsum(np.random.default_rng(1).normal(0, 0.002, (500, 3)), axis=0)
clean = resample_by_distance(smooth(recorded, 7), spacing=0.005)
print(f'{len(recorded)} raw samples -> {len(clean)} resampled waypoints')
```

**Key Points**

- Hand-guided teaching is only as safe as the **hand-guiding configuration** (enabling device, speed limits, force limits) required by ISO 10218 and ISO/TS 15066.
- Recorded demonstration data often includes human tremor and hesitation; smoothing and validation against joint and velocity limits are standard steps.

#### 4. Wizards, Templates, and Application Kits

Application-specific wizards ask structured questions and generate a complete program.

Common wizard-based applications:

| Application | Parameters Typically Requested |
| --- | --- |
| Palletizing | Pallet dimensions, box size, pattern, layers, approach heights, stacking order |
| Machine tending | Door handshake signals, fixture pose, part orientation, cycle synchronization |
| Screwdriving | Screw pattern, torque, feed method, retry logic |
| Dispensing/gluing | Path, flow rate, start/stop offsets |
| Polishing/sanding | Contact force, path, tool wear compensation |
| Pick and place with vision | Camera calibration, part model, pick strategy |
| Quality inspection | Inspection poses, image trigger, pass/fail logic |
| Welding | Seam definition, welding parameters, sensing |

Palletizing wizards typically compute placement positions from a grid definition. For a rectangular grid with $n_x \times n_y$ boxes of size $(l, w)$ and spacing $g$, the position of box $(i, j)$ on layer $k$ of height $h$ is:

$$\mathbf{p}_{ijk} = \mathbf{p}_0 + \begin{bmatrix} i\,(l + g) \\ j\,(w + g) \\ k\,h \end{bmatrix}, \quad i \in [0, n_x), \; j \in [0, n_y), \; k \in [0, n_z)$$

**Example** — Generating palletizing waypoints (illustrative of what the wizard computes):

```python
import numpy as np


def palletize_positions(origin, box, gap, grid, layer_height):
    """origin: (x, y, z) of first slot; box: (l, w); gap: float;
    grid: (nx, ny, nz); returns list of (x, y, z) place positions."""
    l, w = box
    nx, ny, nz = grid
    positions = []
    for k in range(nz):
        for j in range(ny):
            for i in range(nx):
                positions.append((
                    origin[0] + i * (l + gap),
                    origin[1] + j * (w + gap),
                    origin[2] + k * layer_height,
                ))
    return positions


slots = palletize_positions(origin=(0.4, -0.2, 0.05),
                            box=(0.20, 0.15), gap=0.005,
                            grid=(3, 4, 3), layer_height=0.12)
print(f'{len(slots)} placement positions generated')
```

**Output**

```text
36 placement positions generated
```

#### 5. Skill-Based and Behavior-Tree Programming

**Skill-based programming** encapsulates robot capabilities as parameterized, reusable *skills* (e.g., `Pick(object)`, `Place(location)`, `Insert(part, hole)`, `Screw(pattern)`), and the user composes tasks by sequencing skills. Behavior trees (BTs) and state machines provide reactive composition with clear semantics for success, failure, and retry.

```mermaid
flowchart TD
    ROOT["Sequence: Assemble Part"] --> S1["Skill: Pick(part_A)"]
    ROOT --> FB["Fallback: Insert Strategy"]
    ROOT --> S3["Skill: Place(fixture)"]
    FB --> S2A["Skill: Insert(part_A, hole) - force-guided"]
    FB --> S2B["Skill: Wiggle-Insert(part_A, hole)"]
    FB --> S2C["Action: Request Human Assistance"]
```

In behavior-tree semantics:

- **Sequence** succeeds only if all children succeed in order.
- **Fallback (Selector)** tries children in order until one succeeds.
- **Decorators** modify child behavior (retry N times, timeout, invert).

The skill abstraction hides low-level details (approach, force thresholds, error recovery) behind a parameter form, which is the key mechanism enabling no-code assembly of applications.

**Example** — A behavior-tree-style skill definition (conceptual XML in the style of BehaviorTree.CPP):

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="AssemblyTask">
    <Sequence>
      <Action ID="PickPart" part_id="{part}" grasp_force="30"/>
      <Fallback>
        <RetryUntilSuccessful num_attempts="3">
          <Action ID="InsertForceGuided" target="{hole}" max_force="25" timeout="8.0"/>
        </RetryUntilSuccessful>
        <Action ID="RequestHumanAssist" message="Insertion failed, please assist"/>
      </Fallback>
      <Action ID="PlaceInFixture" fixture_id="{fixture}"/>
    </Sequence>
  </BehaviorTree>
</root>
```

#### 6. AI-Assisted and Natural-Language Programming

Emerging platforms allow users to describe tasks in natural language or provide examples, with a model generating program structures, waypoints, or code. Typical patterns:

| Pattern | Description | Caution |
| --- | --- | --- |
| Natural language → program tree | LLM generates blocks or script from a text prompt | Generated logic requires review; may contain unsafe motions or invalid parameters |
| Vision-language grounding | Model identifies objects/regions in camera images for pick targets | Perception errors and ambiguity |
| Demonstration + language | User demonstrates and annotates; system generalizes | Generalization limits, dataset requirements |
| Copilot-style assistants | Suggest next block, detect errors, explain program | Assistive; user remains accountable |
| Code generation for SDK | LLM produces Python/ROS 2 code for advanced users | Requires testing in simulation |

[Speculation] LLM-driven robot programming is evolving rapidly; capabilities, reliability, and vendor support differ significantly and are not yet established as a substitute for verified industrial programming workflows. Any AI-generated program should be reviewed, simulated, and validated before execution, and constrained by an independent safety layer.

---

### Platform Landscape

The landscape includes cobot-vendor native environments, third-party universal programming layers, ecosystem plug-in frameworks, and open-source tools.

| Category | Examples | Notes |
| --- | --- | --- |
| **Cobot-vendor native (pendant/tablet)** | Universal Robots PolyScope / PolyScope X, FANUC CRX tablet programming (with icon-based programming), ABB (Wizard Easy Programming, on GoFa/SWIFTI/YuMi), KUKA (iisy / smartPAD-based), Doosan Robotics (DART-Platform), Techman (TMflow flowchart programming), Franka Emika (Desk, app-based programming), Kinova (web app), Neura, Rainbow, Elite | Tight integration with controller and safety system; capabilities depend on model and software version |
| **Third-party universal / multi-brand platforms** | Wandelbots (Teaching/No-code), READY Robotics (ForgeOS), Flexxbotics, Robotiq (Robotiq Copilot/URCaps for its peripherals), Energid Actin, RoboDK (offline), Visual Components (offline simulation with programming) [Unverified: current commercial status of individual vendors] | Aim at vendor-agnostic programming across robot brands |
| **Ecosystem plug-in frameworks** | UR+ (URCaps), Doosan/Techman add-on ecosystems, Franka Apps | Peripheral vendors ship graphical programming nodes for grippers, vision, screwdrivers |
| **Application-specific no-code** | Palletizing (e.g., vendor palletizing wizards), welding cobot packages, screwdriving kits, dispensing packages | Pre-engineered for a use case |
| **Open-source and research** | BehaviorTree.CPP, py_trees, Blockly, Node-RED, ROS 2 with MoveIt Task Constructor and RViz plugins, CoBot Studio–style research frameworks, SkiROS2, Pilz manipulator-based tooling | Flexible but require integration effort |
| **Industrial IoT / automation IDEs with robot blocks** | PLCopen Motion Control function blocks inside PLC environments (Siemens TIA Portal, Beckhoff TwinCAT, CODESYS), Node-RED for orchestration | Lets automation engineers program robots in the PLC language they already know |

**Key Points**

- **Vendor lock-in vs. portability** is a central trade-off. Native environments give best integration; universal platforms trade some depth for multi-brand consistency.
- Products, names, and ownership in this market change often (acquisitions, rebranding); verify current availability. [Unverified]

---

### Architecture of a Low-Code/No-Code Platform

```mermaid
flowchart TB
    subgraph UX["User Interface Layer"]
        GUI["Program Tree / Blocks / Flowchart"]
        WIZ["Wizards and Templates"]
        DEMO["Demonstration Capture (hand guiding, tracked tool)"]
        NL["Natural-Language Assistant (optional)"]
    end

    subgraph MODEL["Application Model Layer"]
        AST["Intermediate Representation (program graph / skills)"]
        VAR["Variables, Frames, Tool Data"]
        LIB["Skill and Template Library"]
        VAL["Static Validator (limits, reachability, types)"]
    end

    subgraph EXEC["Execution Layer"]
        COMP["Compiler / Interpreter → Robot Program"]
        SIM["Simulation / Preview"]
        RUN["Runtime Engine"]
    end

    subgraph HW["Device Layer"]
        CTRL["Robot Controller"]
        SAFE["Safety System (independent)"]
        PER["Peripherals: gripper, vision, F/T sensor, PLC"]
    end

    UX --> MODEL
    MODEL --> EXEC
    EXEC --> HW
    VAL -. "warnings / blocks" .-> UX
    SAFE -. "independent of program logic" .-> CTRL
```

Layer responsibilities:

- **User interface layer**: Presents programming constructs and captures user intent. Aims to minimize cognitive load and prevent invalid constructs.
- **Application model layer**: A vendor-neutral intermediate representation (IR), such as a graph or tree of typed nodes, that separates *what the user specified* from *how it runs*. Enables validation, simulation, versioning, and multi-target compilation.
- **Execution layer**: Translates the IR into controller-native code (e.g., URScript) or interprets it at runtime through a robot API.
- **Device layer**: Real hardware, including an independent safety system.

#### Intermediate Representation Example

A platform might serialize a program as JSON, which enables version control, diffing, and transformation:

```json
{
  "program": "pick_place_v3",
  "variables": {
    "pick_pose": {"type": "pose", "value": [0.42, -0.10, 0.18, 3.14, 0.0, 0.0]},
    "place_pose": {"type": "pose", "value": [0.15, 0.35, 0.18, 3.14, 0.0, 0.0]},
    "cycle_count": {"type": "int", "value": 0}
  },
  "nodes": [
    {"id": "n1", "type": "wait_input", "input": "DI_part_present", "value": true, "timeout_s": 30},
    {"id": "n2", "type": "move_l", "target": "pick_pose", "speed": 0.25, "accel": 0.5},
    {"id": "n3", "type": "gripper", "action": "close", "force_N": 30},
    {"id": "n4", "type": "move_l", "target": "place_pose", "speed": 0.25, "accel": 0.5},
    {"id": "n5", "type": "gripper", "action": "open"},
    {"id": "n6", "type": "assign", "var": "cycle_count", "expr": "cycle_count + 1"}
  ],
  "edges": [["n1","n2"],["n2","n3"],["n3","n4"],["n4","n5"],["n5","n6"]]
}
```

#### Code Generation from the IR

**Example** — A small generator translating the IR into a UR-style script (illustrative; production platforms handle many more node types and validation):

```python
import json


TEMPLATES = {
    'wait_input': 'while (get_digital_in({idx}) != {val}):\n  sleep(0.01)\nend',
    'move_l': 'movel({pose}, a={accel}, v={speed})',
    'gripper': 'gripper_{action}({force})',
    'assign': '{var} = {expr}',
}

INPUT_MAP = {'DI_part_present': 0}


def gen_node(node, variables):
    t = node['type']
    if t == 'wait_input':
        return TEMPLATES[t].format(
            idx=INPUT_MAP[node['input']], val='True' if node['value'] else 'False')
    if t == 'move_l':
        pose = variables[node['target']]['value']
        return TEMPLATES[t].format(pose=f'p{pose}', accel=node['accel'], speed=node['speed'])
    if t == 'gripper':
        force = node.get('force_N', 20)
        return TEMPLATES[t].format(action=node['action'], force=force)
    if t == 'assign':
        return TEMPLATES[t].format(var=node['var'], expr=node['expr'])
    raise ValueError(f'Unsupported node type: {t}')


def generate(program_json):
    prog = json.loads(program_json)
    lines = [f'# Generated from {prog["program"]}']
    for name, var in prog['variables'].items():
        if var['type'] == 'int':
            lines.append(f'{name} = {var["value"]}')
    for node in prog['nodes']:
        lines.append(gen_node(node, prog['variables']))
    return '\n'.join(lines)
```

The function names and syntax above are illustrative rather than exact controller syntax; real generators target the specific controller language and API.

---

### Safety, Compliance, and Validation

LCNC changes *who* programs and *how quickly* changes are made, which makes governance more important, not less.

#### Separation of Program and Safety Configuration

| Element | Where It Should Live | Who Can Change It |
| --- | --- | --- |
| Motion, logic, I/O, process parameters | LCNC program | Authorized operators/technicians within defined bounds |
| Safety-rated limits (joint limits, speed/force limits, safety planes, safety-rated zones, stopping behavior) | Controller's safety configuration | Authorized safety personnel; password/checksum protected |
| Safety I/O (e-stop, safeguard inputs, safety scanner) | Safety controller/PLC | Safety engineers only |
| Application risk assessment | Documentation and process | Risk-assessment team |

Many cobot controllers store a **safety checksum**; changing safety parameters modifies it, prompting reverification. Program edits made through the LCNC layer should not silently alter safety-rated settings.

#### Risk Assessment and Change Management

- **Risk assessment** (ISO 12100, ISO 10218-2, ISO/TS 15066) is an application-level activity, and modifications made by LCNC users (new tool, new path near a human, higher speed) can change the risk profile.
- **Permission tiers**: Common patterns include *operator* (run and select programs), *technician* (adjust waypoints and parameters within limits), *integrator/engineer* (create and edit programs), and *safety officer* (change safety configuration).
- **Parameter guardrails**: Constrain user-editable values (speed, force, zone size) to pre-approved ranges.
- **Versioning and audit trail**: Record who changed what and when; support rollback.
- **Validation before release**: Simulation, dry run at reduced speed, then measured verification (e.g., force/pressure measurements for contact applications) where required.

**Example** — A validator that enforces parameter guardrails before a program is released to production (illustrative):

```python
LIMITS = {
    'tcp_speed_mps':     (0.0, 0.25),   # example limits set by safety officer
    'contact_force_N':   (0.0, 60.0),
    'payload_kg':        (0.0, 3.0),
}


def validate_program(program):
    """Returns a list of violations; empty list means the program passes."""
    problems = []
    for node in program['nodes']:
        if node['type'] in ('move_l', 'move_j'):
            v = node.get('speed', 0.0)
            lo, hi = LIMITS['tcp_speed_mps']
            if not (lo <= v <= hi):
                problems.append(f'{node["id"]}: speed {v} m/s outside [{lo}, {hi}]')
        if node['type'] == 'gripper' and node.get('action') == 'close':
            f = node.get('force_N', 0.0)
            lo, hi = LIMITS['contact_force_N']
            if not (lo <= f <= hi):
                problems.append(f'{node["id"]}: grip force {f} N outside [{lo}, {hi}]')
    return problems
```

The numeric limits are placeholders; actual values must derive from the application's risk assessment and applicable standards.

#### Standards Context

| Standard | Relevance |
| --- | --- |
| ISO 10218-1/-2 | Safety requirements for industrial robots and robot systems (including programming and teach modes) |
| ISO/TS 15066 | Collaborative operation, including hand guiding and contact limits |
| ISO 12100 | Risk assessment and risk reduction |
| ISO 13849-1 / IEC 62061 | Functional safety of control systems |
| IEC 62443 | Industrial cybersecurity, relevant to networked programming tools |
| IEC 61131-3 / PLCopen Motion Control | Programming languages and function blocks for PLC-based robot control |
| ISO 9241 series / IEC 62366 (analogies) | Usability engineering principles that inform HMI design |

Standard editions and numbering change over time; verify against current published versions. [Unverified]

---

### Usability and Human Factors

The value of LCNC depends on whether users can build correct programs quickly and reliably.

#### Design Principles

| Principle | Application to Cobot Programming |
| --- | --- |
| Visibility of system state | Show current program line, robot mode, safety state, active tool, and connected devices |
| Error prevention | Type-checked blocks, range-limited inputs, disabled invalid actions |
| Immediate feedback | 3D preview, ghost robot, simulation before execution |
| Recognition over recall | Icon-based commands, searchable skill library |
| Progressive disclosure | Simple defaults with advanced options hidden until needed |
| Reversibility | Undo/redo, versioning, safe "dry run" |
| Consistency | Same interaction pattern across applications and peripherals |
| Explainability | Show why a move failed (reach limit, collision, singularity) in plain language |

#### Evaluation Methods

- **Task completion time and error rate** for standard tasks (e.g., program a pick-and-place)
- **System Usability Scale (SUS)**: A 10-item questionnaire producing a score from 0 to 100
- **NASA-TLX**: Workload assessment across mental demand, physical demand, temporal demand, performance, effort, and frustration
- **Think-aloud and observation studies** with representative users (operators, not only engineers)
- **Learnability curves**: Performance across repeated attempts

The SUS score is computed as:

$$\text{SUS} = 2.5\left[\sum_{i \in \text{odd}}(s_i - 1) + \sum_{i \in \text{even}}(5 - s_i)\right]$$

where $s_i \in \{1,\dots,5\}$ is the response to item $i$.

**Key Points**

- Evaluate with **target users** in realistic conditions (gloves, noise, time pressure), not only with engineers.
- Common usability failures include ambiguous frame/coordinate concepts (base vs. tool vs. user frame), unclear TCP and payload setup, and insufficient feedback on why a motion was rejected.

---

### Integrating Peripherals and Sensors

Peripheral integration is often the main practical benefit of LCNC ecosystems.

| Peripheral | Integration Pattern |
| --- | --- |
| Electric grippers | Plug-in node with a parameter form (force, speed, position); automatic TCP and payload update |
| Vacuum grippers | Nodes for vacuum on/off, pressure check, part-present detection |
| Force/torque sensors | Force-mode and search-pattern nodes, guarded moves, calibration wizards |
| 2D/3D vision | Calibration wizard (hand-eye), part teaching, "locate → pick" nodes |
| Screwdrivers, dispensers, welders | Process-specific nodes and parameter sets |
| PLC/fieldbus | Signal mapping wizards, handshake templates |
| Conveyors and feeders | Tracking nodes, synchronized pick/place |
| Safety scanners / light curtains | Connected to the safety controller; program reads status but does not bypass it |

**Typical Vision-Guided Pick Workflow (No-Code)**

1. Mount camera and run the **hand-eye calibration wizard** (robot moves through poses viewing a calibration target).
2. **Teach the part** (capture a reference image or 3D model; define a grasp pose relative to the part).
3. Insert a **"Locate part"** node that returns a pose in the robot base frame.
4. Insert a **"Pick"** skill that consumes that pose.
5. Set **failure handling** (no part found, ambiguous detection, timeout).

The transformation from camera-detected pose to the robot base frame uses homogeneous transforms:

$${}^{B}T_{P} = {}^{B}T_{C}\;{}^{C}T_{P}$$

where ${}^{B}T_{C}$ is the calibrated camera-to-base transform (hand-eye calibration result) and ${}^{C}T_{P}$ is the detected part pose in the camera frame. Calibration accuracy directly limits pick accuracy.

---

### Extending No-Code Platforms with Code (Low-Code Escape Hatches)

Real applications frequently need logic that pre-built nodes do not cover. Common extension mechanisms:

| Mechanism | Description | Example |
| --- | --- | --- |
| **Script/expression nodes** | Embedded text code within a visual program | Custom calculation of a pick offset |
| **Plug-ins / URCap-style extensions** | Packaged add-ons providing new nodes, UI panels, and services | Gripper or vision integration |
| **REST/socket/Modbus APIs** | External applications command the robot | MES triggers a job |
| **SDKs (Python, C++)** | Programmatic control from an external computer | Advanced perception + planning |
| **ROS 2 bridges** | Robot exposes ROS 2 interfaces | MoveIt planning integrated with a vendor pendant |
| **Webhooks / Node-RED flows** | Low-code orchestration across systems | Trigger robot job when a sensor event arrives |

**Example** — Triggering a robot program from an external system via a simple REST wrapper (conceptual; endpoints and payloads are platform-specific):

```python
import requests

BASE = 'http://cobot-cell-01.local:8080/api/v1'
HEADERS = {'Authorization': 'Bearer <token>', 'Content-Type': 'application/json'}


def start_job(program_name, params):
    r = requests.post(f'{BASE}/programs/{program_name}/start',
                      json={'parameters': params}, headers=HEADERS, timeout=5)
    r.raise_for_status()
    return r.json()['job_id']


def job_status(job_id):
    r = requests.get(f'{BASE}/jobs/{job_id}', headers=HEADERS, timeout=5)
    r.raise_for_status()
    return r.json()['state']   # e.g., "queued", "running", "completed", "faulted"


job = start_job('pick_place_v3', {'batch_size': 24, 'speed_scale': 0.8})
print('Job status:', job_status(job))
```

**Example** — A Node-RED-style orchestration flow expressed as JSON (conceptual):

```json
[
  {"id": "mqtt_in", "type": "mqtt in", "topic": "factory/line1/part_ready", "broker": "local"},
  {"id": "fn_map", "type": "function", "func": "msg.payload = {program:'pick_place_v3', parameters:{batch_size:1}}; return msg;"},
  {"id": "http_req", "type": "http request", "method": "POST", "url": "http://cobot-cell-01.local:8080/api/v1/programs/start"},
  {"id": "debug", "type": "debug"}
]
```

**Key Points**

- Extension code should be **reviewed, versioned, and tested** with the same rigor as pro-code, since it bypasses the guardrails of the visual layer.
- Every network-facing interface is a cybersecurity surface; authenticate and authorize commands and restrict them to the cell network segment.

---

### Simulation, Offline Programming, and Digital Twins with LCNC

| Capability | Benefit |
| --- | --- |
| Built-in 3D simulation/preview | Check reachability and collisions before running on hardware |
| Offline programming environments | Create and test programs without stopping production |
| Virtual controller | Runs the actual controller software for accurate motion timing and I/O logic |
| Digital twin linkage | Program changes validated on the twin, then pushed to the cell through a governed process |
| Program import from CAD/CAM | Generate paths from CAD features (e.g., holes, seams) with minimal manual teaching |

Cycle-time estimation for a program with $n$ motion segments, each with distance $d_i$, peak speed $v_i$, and acceleration $a_i$ (trapezoidal velocity profile, assuming the peak is reached), is:

$$t_i = \frac{d_i}{v_i} + \frac{v_i}{a_i}$$

and total cycle time is approximately $T = \sum_i t_i + \sum_j t_{\text{wait},j}$, where $t_{\text{wait},j}$ covers gripper actuation, sensor waits, and handshakes. Simulation platforms use more detailed models, but this expression is useful for quick estimates. If the distance is too short to reach $v_i$, a triangular profile applies instead: $t_i = 2\sqrt{d_i/a_i}$.

**Example** — Quick cycle-time estimate:

```python
import math


def segment_time(d, v, a):
    d_accel = v * v / a           # distance used to accelerate and decelerate
    if d >= d_accel:
        return d / v + v / a      # trapezoidal profile
    return 2.0 * math.sqrt(d / a) # triangular profile


segments = [(0.30, 0.25, 1.0), (0.10, 0.25, 1.0), (0.45, 0.25, 1.0), (0.10, 0.25, 1.0)]
waits = [0.4, 0.4]  # gripper close/open
total = sum(segment_time(*s) for s in segments) + sum(waits)
print(f'Estimated cycle time: {total:.2f} s')
```

---

### Comparing Platform Approaches

| Criterion | Vendor-Native | Universal Multi-Brand | Open-Source / Framework-Based | PLC-Centric |
| --- | --- | --- | --- | --- |
| Integration depth with controller | Very high | Medium to high (driver-dependent) | Varies | Medium |
| Multi-brand consistency | Low | High | High (with effort) | High (within PLC vendor) |
| Skill-based/BT support | Varies | Often | Strong | Limited |
| Customizability | Medium | Medium | Very high | High for automation engineers |
| Support and certification | Vendor-provided | Vendor-provided | Community / self-supported | PLC vendor |
| Time to first application | Fast | Fast | Slower | Medium |
| Best for | Single-brand cells | Mixed fleets, integrators | Research, custom systems | Plants with PLC-centric culture |

---

### Selection Criteria and Evaluation Checklist

| Category | Questions to Ask |
| --- | --- |
| **Application fit** | Does it cover required processes (palletizing, machine tending, force-controlled tasks, vision)? |
| **Robot coverage** | Which robot brands and models are supported? Does it support the controller's safety features? |
| **Programming model** | Program tree, flowchart, blocks, skills, PbD? Is there an escape hatch to code? |
| **Safety integration** | Does it respect the controller's safety configuration? Are safety-related settings separated and access-controlled? |
| **Validation tools** | 3D simulation, collision checking, reachability analysis, dry run mode |
| **Governance** | User roles, parameter guardrails, audit logs, versioning, rollback |
| **Peripheral ecosystem** | Availability of plug-ins for the grippers, cameras, and tools in use |
| **Connectivity** | OPC UA, Modbus, PROFINET/EtherNet/IP, REST, MQTT support |
| **Fleet management** | Program deployment and updates across multiple robots |
| **Security** | Authentication, encryption, patching, network segmentation support |
| **Total cost** | Licenses, per-robot fees, training, support, hardware requirements |
| **Vendor viability** | Roadmap, support responsiveness, lock-in risk, data export options |
| **Usability** | Learnability for target users, documentation, localization |
| **Performance** | Cycle-time overhead versus native code, real-time guarantees |

---

### Implementation Workflow for an LCNC Cobot Application

```mermaid
flowchart TD
    A["1. Define Task and Success Criteria"] --> B["2. Risk Assessment and Safety Concept"]
    B --> C["3. Select Platform, Robot, Tooling"]
    C --> D["4. Configure Robot: TCP, payload, frames, safety settings"]
    D --> E["5. Build Program: wizard / blocks / demonstration"]
    E --> F["6. Simulate and Static Validation"]
    F --> G["7. Dry Run at Reduced Speed (no human)"]
    G --> H["8. Tune Parameters and Error Handling"]
    H --> I["9. Verification of Safety Functions and Contact Measurements"]
    I --> J{"Acceptance Criteria Met?"}
    J -- "No" --> E
    J -- "Yes" --> K["10. Release with Version Control and Documentation"]
    K --> L["11. Train Operators / Technicians"]
    L --> M["12. Monitor, Log, and Manage Changes"]
```

**Detailed Steps**

1. **Define the task and success criteria**: Cycle time, quality, uptime, ergonomics, and safety objectives.
2. **Risk assessment and safety concept**: Identify hazards, select collaborative operation modes, define zones and limits.
3. **Select platform, robot, and tooling**: Check payload, reach, repeatability, and peripheral compatibility.
4. **Configure the robot**: Mounting orientation, TCP, payload, coordinate frames, safety parameters.
5. **Build the program**: Use wizards for standard operations, blocks for logic, and demonstration for paths.
6. **Simulate and validate**: Verify reachability, joint limits, collisions, and singularities.
7. **Dry-run**: Execute at low speed with no human present; verify I/O handshakes and error paths.
8. **Tune**: Adjust approach heights, speeds, forces, and retry logic.
9. **Verify**: Test safety functions (protective stops, zone triggers) and, where applicable, measure contact forces/pressures against permitted values.
10. **Release**: Lock the program version, store documentation, and set permissions.
11. **Train**: Cover normal operation, changeover, fault recovery, and limits of what may be modified.
12. **Monitor and manage change**: Log performance, track modifications, re-assess risk when the application changes.

---

### Common Pitfalls and Limitations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming "no-code" means "no engineering" | Poor process design, unsafe configurations | Keep engineering review and risk assessment in the workflow |
| Incorrect TCP/payload/frame setup | Inaccurate motion, false collision detection, poor force control | Use calibration wizards, verify with test motions |
| Waypoint-only teaching without process knowledge | Fragile programs that fail with part variation | Add sensing, tolerance handling, and error recovery |
| No error handling | Cell stops on every anomaly | Add retry, fallback, and operator-assist branches |
| Unbounded operator edits | Speeds or forces exceed approved limits | Role-based permissions and parameter guardrails |
| Over-reliance on hand guiding for precision | Position errors from human variability | Refine waypoints numerically; use fixtures or vision |
| Spaghetti program trees | Hard to maintain | Use subprograms, naming conventions, templates, and skills |
| Ignoring cycle-time overhead | Interpreted execution or many small blocks slow throughput | Profile; use blended motions and native motion commands |
| Platform lock-in | Migration cost | Prefer open interfaces, export formats, and documented IRs |
| Unversioned changes | No traceability or rollback | Version control and audit trail |
| Trusting AI-generated programs blindly | Unsafe or incorrect motion | Mandatory review, simulation, and independent safety layer |
| Network exposure of programming interfaces | Cybersecurity risk | Segmentation, authentication, and disabling unused services |
| Poor singularity/joint-limit awareness | Faults mid-cycle | Simulation warnings, alternative waypoints, joint-space moves |

---

### Emerging Trends

- **Skill marketplaces and app stores**: Peripheral and integrator-provided reusable skills distributed as installable packages.
- **Universal, vendor-agnostic robot operating layers**: Abstractions enabling one program to run across brands. [Unverified] The degree of true portability varies by vendor.
- **Task-level programming from CAD/CAM and product data**: Auto-generating paths and sequences from part models.
- **Digital-twin-integrated programming**: Program in the twin, validate virtually, deploy through a governed pipeline.
- **AI copilots and natural-language interfaces**: Assistants that propose blocks, explain errors, or generate programs. [Speculation] Reliability and certification implications for industrial use are still evolving.
- **Learning from demonstration and imitation learning**: Training policies from human demonstrations for tasks hard to script.
- **AR-based programming**: Defining waypoints and zones in augmented reality, overlaying planned motion on the real cell.
- **Cloud-based fleet programming and analytics**: Centralized program management and monitoring, with attendant data-governance and cybersecurity considerations.
- **Standardized information models**: OPC UA Robotics companion specifications enabling interoperable status and job interfaces.

---

### Worked Example: No-Code Machine Tending Setup

**Scenario**: A cobot loads raw parts into a CNC machine, waits for the cycle to finish, and unloads finished parts to a tray, using a vendor's machine-tending wizard.

**Steps**

1. **Configure robot and gripper**: Select gripper plug-in; wizard sets TCP and payload.
2. **Define frames**: Teach the fixture frame at the CNC vise (three-point method) and the tray frame.
3. **Teach poses by hand guiding**: Approach, pick, and place poses for raw and finished parts.
4. **Map signals**: Wizard links `DO_cycle_start`, `DI_cycle_done`, `DI_door_open`, `DO_door_request` to PLC/CNC I/O.
5. **Define the handshake**: Wait for `DI_door_open`, load, retract, request close, start cycle.
6. **Add tray logic**: Grid definition for part positions (palletizing-style), counter variable, "tray full" operator notification.
7. **Error handling**: Timeout on `DI_cycle_done`, gripper part-lost detection, retry logic, and operator prompt.
8. **Simulate and dry-run**: Verify collision-free approach into the machine envelope.
9. **Safety verification**: Confirm the safeguarded-space interlocks between machine door and robot operation according to the risk assessment.
10. **Release and document**.

**Output** (illustrative wizard-generated program summary; values are examples only)

```text
Program: CNC_Tending_v2
Cycle steps: 14 | Subprograms: 3 | Variables: 6
Estimated cycle overhead (robot): 18.4 s
Signals mapped: 4 inputs / 3 outputs
Validation: 0 errors, 1 warning (approach height near reach limit at Tray slot 12)
Safety config checksum: unchanged
```

---

**Conclusion**

Low-code and no-code cobot programming platforms lower the barrier to deploying collaborative robots by replacing text programming with program trees, blocks, wizards, skills, demonstration, and increasingly AI-assisted interaction. Their strengths are rapid deployment, accessibility to process owners, and peripheral ecosystems, while their limits are flexibility, portability, and the temptation to treat ease of programming as a substitute for engineering rigor. Effective use combines the right paradigm for the task, guardrails and governance around who can change what, simulation and staged validation, low-code extension points for advanced logic, and a safety architecture that remains independent of the programming layer and verified against the relevant standards.

---

### Related Topics

- Programming by Demonstration and Kinesthetic Teaching Algorithms
- Behavior Trees and Skill-Based Architectures for Collaborative Task Programming
- Vendor Ecosystem Extension Frameworks (URCaps, Franka Apps, Doosan/Techman Add-ons)
- Offline Programming and Virtual Controllers for Cobots
- Wizard-Based Application Kits: Palletizing, Machine Tending, Screwdriving, Dispensing
- Vision-Guided Robotics Calibration and Hand-Eye Workflows in No-Code Tools
- OPC UA Robotics Companion Specification and Interoperable Job Interfaces
- PLC-Based Robot Programming with PLCopen Motion Control
- Role-Based Access Control, Versioning, and Audit Trails for Robot Programs
- LLM-Assisted Robot Programming: Safety, Validation, and Guardrails
- Usability Evaluation of Robot Programming Interfaces (SUS, NASA-TLX)
- AR-Based Robot Programming Interfaces
- Imitation Learning and Learning from Demonstration for Cobots
- Cybersecurity for Networked Cobot Programming Interfaces (IEC 62443)