## Domain Specific Languages for Robotics


### Overview

A **Domain Specific Language (DSL)** is a language whose syntax, semantics, and tooling are deliberately restricted to one problem domain. In robotics, DSLs let engineers state *what* a robot should do, *what* it is made of, or *what* properties it must satisfy, at the vocabulary level of the domain (poses, frames, skills, missions, safety constraints, real-time deadlines) instead of the vocabulary of a general-purpose language (loops, pointers, threads).

Robotics motivates DSLs for several reasons:

- **Heterogeneous stakeholders.** Mechanical engineers, controls engineers, application integrators, and safety assessors each need a notation suited to their concerns.
- **Platform fragmentation.** Industrial vendors ship proprietary robot languages, and middleware ecosystems each define their own description formats.
- **Safety and verification.** Restricted languages are far easier to analyze statically, model-check, or simulate than arbitrary code.
- **Reuse and portability.** A platform-independent model can be compiled to several runtimes (ROS 2, vendor controllers, PLCs).
- **Productivity.** Generated boilerplate (message glue, state machines, launch files) removes error-prone hand-written code.

**Key Points**

- A DSL trades generality for expressiveness, analyzability, and safety within a narrow domain.
- Robotics DSLs appear at every layer, from kinematic description to motion programs, task planning, mission specification, and runtime verification.
- Most production robotics DSLs are **declarative** (data-like) or **reactive/state-based**, because those models are easier to validate than free-form imperative code.

---

### Taxonomy of DSLs

#### By implementation strategy

| Category | Description | Robotics example |
| --- | --- | --- |
| **External DSL** | Own syntax and parser, independent of any host language | URDF/SDF (XML), PDDL, ABB RAPID, Lingua Franca |
| **Internal (embedded) DSL** | Built inside a host language using its syntax (fluent APIs, operator overloading, decorators) | Python skill builders, Eigen-style C++ expression templates, SMACH-style state machine construction |
| **Model-driven DSL** | Graphical or metamodel-based, with code generators | RoboChart, Papyrus for Robotics, SmartMDSD (SmartSoft) |
| **Configuration DSL** | Structured data used as a language | ROS 2 launch files, YAML parameter files, XML behavior trees |

#### By purpose

| Concern | Typical DSL role |
| --- | --- |
| **Structure** | Describe robot geometry, kinematics, sensors, and scenes |
| **Interfaces** | Define messages, services, and actions (interface definition languages) |
| **Behavior** | Express state machines, behavior trees, skill compositions |
| **Motion** | Program manipulators and CNC machines |
| **Tasks and missions** | Specify goals, constraints, and temporal requirements |
| **Real-time and logic control** | Program PLCs and deterministic reactive systems |
| **Verification** | Specify properties for runtime monitoring or model checking |

---

### Abstraction Layers of Robotics Languages

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Abstraction Layers of Robotics Languages (svg_diagram)</text>
<rect x="40" y="40" width="560" height="48" fill="#e8f0fe" stroke="#3c5a99" />
<text x="320" y="62" text-anchor="middle" font-weight="bold">Mission / Property Specification</text>
<text x="320" y="79" text-anchor="middle">LTL, STL, mission patterns, PDDL goals</text>
<rect x="40" y="96" width="560" height="48" fill="#e6f4ea" stroke="#2e7d32" />
<text x="320" y="118" text-anchor="middle" font-weight="bold">Task and Behavior Coordination</text>
<text x="320" y="135" text-anchor="middle">Behavior trees, state machines, skill DSLs</text>
<rect x="40" y="152" width="560" height="48" fill="#fff4e5" stroke="#b26a00" />
<text x="320" y="174" text-anchor="middle" font-weight="bold">Motion and Control Programs</text>
<text x="320" y="191" text-anchor="middle">RAPID, KRL, URScript, G-code, IEC 61131-3</text>
<rect x="40" y="208" width="560" height="48" fill="#fde7f3" stroke="#a02060" />
<text x="320" y="230" text-anchor="middle" font-weight="bold">Component and Interface Description</text>
<text x="320" y="247" text-anchor="middle">msg/srv/action IDL, DDS IDL, launch files, component models</text>
<rect x="40" y="264" width="560" height="48" fill="#f1f1f1" stroke="#555555" />
<text x="320" y="286" text-anchor="middle" font-weight="bold">Physical and Environment Description</text>
<text x="320" y="303" text-anchor="middle">URDF, SDF, Xacro, MJCF, scene descriptions</text>
</svg>

Higher layers are more abstract and portable, and they are typically compiled or interpreted down to lower layers.

---

### Major Robotics DSL Families

#### 1. Robot and Environment Description

These are declarative XML-based formats that describe kinematic trees, inertial properties, collision geometry, and sensors. Examples are **URDF** (Unified Robot Description Format), **SDF** (Simulation Description Format), and **MJCF** (MuJoCo's format). **Xacro** adds macros, parameters, and math expressions on top of URDF XML, which makes it an XML-embedded DSL for URDF generation.

**Example**

```xml
<robot name="two_link_arm" xmlns:xacro="http://www.ros.org/wiki/xacro">
  <xacro:property name="link_len" value="0.4"/>

  <xacro:macro name="link" params="name length">
    <link name="${name}">
      <visual>
        <geometry><cylinder radius="0.03" length="${length}"/></geometry>
        <origin xyz="0 0 ${length/2}"/>
      </visual>
    </link>
  </xacro:macro>

  <link name="base_link"/>
  <xacro:link name="upper_arm" length="${link_len}"/>
  <xacro:link name="forearm" length="${link_len}"/>

  <joint name="shoulder" type="revolute">
    <parent link="base_link"/>
    <child link="upper_arm"/>
    <axis xyz="0 1 0"/>
    <limit lower="-1.57" upper="1.57" effort="50" velocity="2.0"/>
  </joint>
</robot>
```

The `xacro` tool expands macros and properties into plain URDF. Behavior of specific tags and attributes may vary between ROS distributions and simulators.

#### 2. Interface Definition Languages (IDLs)

IDLs define data types and communication contracts independent of programming language. ROS defines `.msg`, `.srv`, and `.action` files, and DDS uses OMG IDL. A code generator produces serialization code and typed bindings for each target language.

**Example** (a ROS 2 action definition)

```text
# NavigateToPose.action
geometry_msgs/PoseStamped pose
---
# result
bool success
float32 final_distance_error
---
# feedback
float32 distance_remaining
```

The three sections, separated by `---`, define the goal, result, and feedback structures.

#### 3. Vendor Robot Programming Languages

Industrial manipulator vendors ship proprietary external DSLs designed for motion programming and robust execution on their controllers: **ABB RAPID**, **KUKA KRL**, **Fanuc Karel/TP**, **Universal Robots URScript**, and **Yaskawa INFORM**. Their domain-specific features include built-in pose types, motion instructions with blending zones, tool and workobject frames, I/O instructions, and interrupt handling.

**Example** (ABB RAPID-style program)

```text
MODULE MainModule
  CONST robtarget pPick := [[500,0,300],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

  PROC main()
    MoveJ pPick, v1000, z50, tool0;
    MoveL Offs(pPick,0,0,-100), v200, fine, tool0;
    SetDO doGripper, 1;
    WaitTime 0.5;
    MoveL pPick, v200, z10, tool0;
  ENDPROC
ENDMODULE
```

**Example** (URScript)

```text
def pick_place():
  movej([0.0, -1.57, 1.57, -1.57, -1.57, 0.0], a=1.2, v=0.25)
  movel(p[0.40, -0.20, 0.30, 0.0, 3.14, 0.0], a=0.5, v=0.1)
  set_digital_out(0, True)
  sleep(0.5)
end
```

Exact syntax, data types, and instruction semantics are controller- and version-specific.

**G-code (RS-274)** is the analogous DSL for CNC and additive manufacturing:

```text
G21 G90          ; millimeters, absolute positioning
G0 X0 Y0 Z5      ; rapid move
G1 X50 Y20 F300  ; linear move at feed rate 300 mm/min
M3 S12000        ; spindle on
```

#### 4. PLC and Reactive Control Languages

**IEC 61131-3** standardizes five languages for programmable logic controllers: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and Instruction List (IL, deprecated in later editions of the standard). These dominate factory automation, where deterministic scan-cycle execution is required.

```text
(* Structured Text: simple conveyor interlock *)
IF start_btn AND NOT estop AND NOT jam_sensor THEN
    conveyor_run := TRUE;
ELSIF estop OR jam_sensor THEN
    conveyor_run := FALSE;
END_IF;
```

**Lingua Franca (LF)** is a reactor-oriented coordination language with deterministic semantics based on logical time. It targets several languages (such as C, C++, Python, and Rust) for the reaction bodies:

```text
target C;
main reactor {
  timer t(0, 100 msec);
  reaction(t) {=
    printf("control tick\n");
  =}
}
```

LF syntax and supported targets evolve between releases, so check the current documentation.

#### 5. Behavior Specification: State Machines and Behavior Trees

A **behavior tree (BT)** is a tree of control-flow nodes (Sequence, Fallback, Parallel) and leaf nodes (Actions, Conditions) that are *ticked* periodically. Each node returns SUCCESS, FAILURE, or RUNNING. BehaviorTree.CPP, which is widely used with Nav2 in ROS 2, defines a declarative XML DSL for trees, while the leaf nodes are implemented in C++.

**Example**

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="PickAndPlace">
    <Sequence>
      <Action ID="MoveTo" target="shelf_A"/>
      <Fallback>
        <Action ID="GraspObject" object="{target_object}"/>
        <RetryUntilSuccessful num_attempts="3">
          <Action ID="Regrasp" object="{target_object}"/>
        </RetryUntilSuccessful>
      </Fallback>
      <Action ID="MoveTo" target="bin_B"/>
      <Action ID="ReleaseObject"/>
    </Sequence>
  </BehaviorTree>
</root>
```

Values like `{target_object}` are blackboard references (a shared key-value store). The XML is the DSL, and the registered C++ node classes supply the semantics.

**State machines** (such as ROS 1's SMACH or SCXML-based approaches) use explicit states and transitions. A comparison:

| Property | Finite state machine | Behavior tree |
| --- | --- | --- |
| Modularity | Transitions couple states | Subtrees are self-contained |
| Reactivity | Requires explicit transitions | Re-evaluated every tick |
| Scalability | Transition count can grow quadratically | Tends to grow linearly with node count |
| Visualization | Graph | Hierarchical tree |

#### 6. Task Planning: PDDL

The **Planning Domain Definition Language (PDDL)** describes actions with preconditions and effects over a symbolic world state. A planner searches for an action sequence that reaches a goal.

```lisp
(define (domain delivery)
  (:requirements :strips :typing)
  (:types robot location item)
  (:predicates (at ?r - robot ?l - location)
               (item-at ?i - item ?l - location)
               (holding ?r - robot ?i - item))
  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (at ?r ?from)
    :effect (and (not (at ?r ?from)) (at ?r ?to)))
  (:action pick
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and (at ?r ?l) (item-at ?i ?l))
    :effect (and (holding ?r ?i) (not (item-at ?i ?l)))))
```

#### 7. Mission and Property Specification

Mission DSLs capture high-level requirements, often grounded in temporal logic. **Linear Temporal Logic (LTL)** reasons over infinite traces with operators $\Box$ (always), $\Diamond$ (eventually), and $\bigcirc$ (next). **Signal Temporal Logic (STL)** adds real-time intervals and real-valued signals.

Common mission patterns:

- Patrol: $\Box \Diamond\, \text{visit}_A \wedge \Box \Diamond\, \text{visit}_B$
- Reach with avoidance: $\Diamond\, \text{goal} \wedge \Box\, \neg \text{obstacle}$
- Response: $\Box\, (\text{request} \rightarrow \Diamond\, \text{served})$

An STL requirement for a mobile robot:

$$\varphi = \Box_{[0,60]}\,(d_{\text{obs}}(t) > 0.5) \;\wedge\; \Diamond_{[0,30]}\,(\lVert p(t) - p_{\text{goal}} \rVert < 0.1)$$

STL also supports a quantitative **robustness** value $\rho(\varphi, x, t)$, which is positive when a trace satisfies $\varphi$ and negative when it violates it. Its magnitude indicates how strongly. Research frameworks provide pattern catalogs and structured-English front ends that compile to these logics, so non-experts need not write formulas directly.

#### 8. Component-Based and Model-Driven Robotics DSLs

Model-driven engineering (MDE) frameworks provide metamodels for robotic components, ports, and deployments, with generators producing middleware code. Representative examples from the research literature include **RobotML**, **SmartSoft/SmartMDSD**, **BRICS Component Model**, **GenoM**, **Papyrus for Robotics**, and **RoboChart** (a state-machine-based notation with formal semantics that supports verification). A broad survey of this area is *A Survey on Domain-Specific Modeling and Languages in Robotics* (Nordmann, Hochgeschwender, Wrede, 2016).

---

### DSL Implementation Architecture

A typical external DSL toolchain converts source text into one or more artifacts through staged transformations.

```mermaid
flowchart LR
    SRC[DSL Source] --> PARSE[Lexer and Parser]
    PARSE --> AST[Abstract Syntax Tree]
    AST --> SEM[Semantic Model]
    SEM --> VAL[Validation and Type Checks]
    VAL --> GEN1[Generator: ROS 2 Code]
    VAL --> GEN2[Generator: Behavior Tree XML]
    VAL --> GEN3[Generator: Vendor Program]
    VAL --> SIM[Simulation and Verification]
    GEN1 --> RT[Runtime]
    GEN2 --> RT
    GEN3 --> RT
```

**Stages**

1. **Parsing:** convert text into an AST using a grammar.
2. **Linking and semantic modeling:** resolve references (such as a waypoint name) into typed objects.
3. **Validation:** enforce rules (joint limits, unit consistency, reachability, speed bounds).
4. **Generation or interpretation:** emit target code or execute the model directly.
5. **Verification and simulation:** check properties before deployment.

#### Tooling options

| Tool | Style | Notes |
| --- | --- | --- |
| ANTLR | Parser generator | Many target languages, grammar-centric |
| Lark, textX (Python) | Parser libraries | Rapid prototyping; textX adds metamodels and reference resolution |
| Xtext | Language workbench | Eclipse-based; generates editors and language-server support |
| JetBrains MPS | Projectional editor | Edits the AST directly, supports mixed notations |
| Langium | Language workbench | TypeScript-based with Language Server Protocol support |
| Host-language features | Internal DSL | Decorators, context managers, operator overloading, templates |

---

### Worked Example: An External Mission DSL with textX

This example defines a small mission language, validates it, and generates a Python navigation script.

#### Step 1: Grammar

```python
GRAMMAR = r'''
Mission:
    'mission' name=ID '{'
        waypoints*=Waypoint
        steps+=Step
    '}'
;
Waypoint:
    'waypoint' name=ID '=' '(' x=NUMBER ',' y=NUMBER ',' yaw=NUMBER ')'
;
Step:
    MoveStep | WaitStep | ActionStep
;
MoveStep:
    'move_to' target=[Waypoint] ('speed' speed=NUMBER)?
;
WaitStep:
    'wait' seconds=NUMBER 's'
;
ActionStep:
    'do' action=ID
;
'''
```

#### Step 2: Semantic validation

```python
from textx import metamodel_from_str, get_location
from textx.exceptions import TextXSemanticError

MAX_SPEED = 1.0  # m/s, platform limit (example value)

def validate_move(step):
    # textX gives optional base-type attributes a default (0 for numbers)
    if step.speed and step.speed > MAX_SPEED:
        raise TextXSemanticError(
            f"speed {step.speed} exceeds platform limit {MAX_SPEED} m/s",
            **get_location(step))

mm = metamodel_from_str(GRAMMAR)
mm.register_obj_processors({'MoveStep': validate_move})
```

#### Step 3: Code generator

```python
def generate(model):
    out = [f"# generated from mission '{model.name}'", "def run(nav, actions):"]
    for s in model.steps:
        kind = s.__class__.__name__
        if kind == 'MoveStep':
            w = s.target
            speed = s.speed if s.speed else 0.5   # default speed (example)
            out.append(f"    nav.go_to_pose(x={w.x}, y={w.y}, yaw={w.yaw}, max_speed={speed})")
        elif kind == 'WaitStep':
            out.append(f"    nav.wait({s.seconds})")
        elif kind == 'ActionStep':
            out.append(f"    actions.{s.action}()")
    return "\n".join(out)

SOURCE = '''
mission inspect_cell {
    waypoint dock   = (0.0, 0.0, 0.0)
    waypoint rack_a = (2.0, 1.5, 1.57)

    move_to rack_a speed 0.5
    do scan_barcode
    wait 2.0 s
    move_to dock
}
'''

print(generate(mm.model_from_str(SOURCE)))
```

**Output**

```python
# generated from mission 'inspect_cell'
def run(nav, actions):
    nav.go_to_pose(x=2.0, y=1.5, yaw=1.57, max_speed=0.5)
    actions.scan_barcode()
    nav.wait(2.0)
    nav.go_to_pose(x=0.0, y=0.0, yaw=0.0, max_speed=0.5)
```

The `nav` and `actions` objects are placeholders for an adapter layer. In a real system they would wrap a navigation stack (for example a Nav2 action client) and the robot's skill library. Because the DSL never exposes ROS APIs directly, the same mission file can target a different runtime by swapping the generator.

A semantic error is reported with source location. For example, `move_to rack_a speed 3.0` would raise a validation error stating that the speed exceeds the platform limit.

---

### Worked Example: An Internal DSL in Python

An **embedded DSL** reuses the host language's tooling (editor, debugger, type checker), at the cost of weaker static restrictions.

```python
from contextlib import contextmanager

class Skill:
    def __init__(self, name):
        self.name, self.steps = name, []

    def move_to(self, pose, speed=0.3):
        self.steps.append(("move", pose, speed)); return self

    def grip(self, force):
        self.steps.append(("grip", force)); return self

    def release(self):
        self.steps.append(("release",)); return self

    def then(self, other):
        self.steps += other.steps; return self

@contextmanager
def skill(name):
    s = Skill(name)
    yield s
    print(f"compiled {name}: {len(s.steps)} steps")

with skill("pick_place") as s:
    s.move_to("above_part").move_to("part", speed=0.05).grip(20).move_to("above_part").move_to("bin").release()
```

Design techniques for internal robotics DSLs include:

- **Fluent interfaces** (method chaining) for readable sequences.
- **Operator overloading** for frame composition, such as `world_T_tool = world_T_base * base_T_tool`.
- **Decorators** to register skills, nodes, or tasks.
- **Unit-aware types** (libraries such as `pint` in Python, `units`/`mp-units` in C++) so that `0.5 * m / s` cannot be mixed up with `0.5 * m`.

---

### Semantic Analysis Techniques in Robotics DSLs

DSLs gain value when the toolchain can reason about programs. Common analyses:

**Dimensional analysis.** Every quantity carries a physical dimension $[q]$, such as $[v] = L\,T^{-1}$ and $[a] = L\,T^{-2}$. The type checker rejects expressions whose dimensions do not match, which prevents unit-mixing errors.

**Reference-frame checking.** Transform types can encode source and target frames, so composing ${}^{A}T_{B}\,{}^{B}T_{C}$ is accepted yielding ${}^{A}T_{C}$, while an incompatible composition is rejected at compile time.

**Duration estimation.** A DSL compiler can estimate execution time from declared motion parameters. For a symmetric trapezoidal velocity profile with distance $d$, maximum velocity $v$, and acceleration $a$, when $d \ge v^2/a$ (the cruise phase exists):

$$t_{\text{move}} = \frac{d}{v} + \frac{v}{a}$$

If $d < v^2/a$, the profile is triangular and $t_{\text{move}} = 2\sqrt{d/a}$. Such estimates support scheduling and cycle-time checks, though real controller behavior (blending, jerk limits) will differ.

**Limit and reachability checks.** Validate joint limits, workspace bounds, and speed or force caps declared in the model.

**Deadlock and race detection.** Reactive languages with formal semantics (reactors, synchronous languages, process algebras such as CSP used by RoboChart) allow model checking and determinism arguments.

---

### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Identify the domain vocabulary first | Language constructs should mirror how domain experts talk |
| Keep the language small | Fewer constructs make validation and learning easier |
| Prefer declarative over imperative where possible | Declarative models are easier to analyze, merge, and generate from |
| Separate platform-independent from platform-specific models | Enables multi-target generation |
| Provide precise error messages with source locations | Directly affects adoption |
| Provide an escape hatch, deliberately limited | Real projects need custom logic, but unrestricted escapes weaken guarantees |
| Version the language and migrate models | Long-lived robot deployments outlive toolchains |
| Invest in tooling (syntax highlighting, language server, formatter, visualizer) | Tooling often decides whether a DSL is used |

**Common pitfalls**

- **Language creep:** a DSL gradually acquires loops, functions, and variables until it becomes a poor general-purpose language.
- **Leaky abstractions:** users must learn the generated code to debug problems.
- **Weak debugging story:** without source-level debugging or traceability from generated code back to DSL source, failures are hard to diagnose.
- **Semantics drift between interpreters and generators:** if two backends interpret the same construct differently, portability is lost.
- **Maintenance cost:** a custom DSL is a product that requires owners, documentation, and tests. [Inference] For small teams or single-project use, an internal DSL or a configuration schema is often a better cost-benefit choice than a full external language.

---

### Testing DSL Toolchains

- **Parser tests:** valid and invalid inputs, including boundary and malformed cases.
- **Golden-file tests:** compare generator output against reviewed reference files.
- **Property-based tests:** generate random valid models and assert invariants (for instance, generated code always respects declared speed limits).
- **Round-trip tests:** parse, pretty-print, and re-parse should yield an equivalent model.
- **Simulation-in-the-loop:** run generated programs in a simulator against scenarios and assert the mission or temporal properties.
- **Hardware-in-the-loop:** validate timing and I/O behavior on the real controller, since vendor-language semantics and timing can differ from simulation.

---

### Choosing a DSL Approach

| Situation | Suggested approach |
| --- | --- |
| Describing robot geometry for ROS and simulators | URDF/Xacro, SDF |
| Defining node-to-node data contracts | `.msg`/`.srv`/`.action` or DDS IDL |
| Programming a specific industrial arm | The vendor's native language, possibly generated from a neutral model |
| Factory logic with hard determinism | IEC 61131-3 |
| Composable robot behaviors that must stay reactive | Behavior trees |
| Deterministic multi-rate, multi-component coordination | Reactor-based or synchronous languages |
| Symbolic task planning | PDDL with a planner |
| Formal requirement specification and runtime monitoring | LTL/STL with a monitoring or model-checking tool |
| Rapid prototyping of a team-specific task language | Internal DSL or textX/Lark-based external DSL |

**Conclusion**

Robotics DSLs span the full stack, from describing physical structure to specifying temporal mission requirements. Their value comes from restricting what can be expressed so that tools can validate, generate, simulate, and verify programs. Effective DSL design starts from the domain vocabulary, keeps the language small, invests in tooling and error reporting, and separates platform-independent models from platform-specific generators.

**Related Topics**

- Behavior tree design patterns and blackboard architecture
- Model-driven engineering for robotic components (metamodels, code generators)
- Temporal logic specification and runtime verification of robot missions
- Language workbenches: Xtext, JetBrains MPS, and Langium
- Reactive and synchronous programming models for deterministic robot control
- IEC 61131-3 programming and PLC integration with robot cells
- Code generation pipelines and template engines for middleware glue
- Unit-aware and frame-aware type systems for robotics software