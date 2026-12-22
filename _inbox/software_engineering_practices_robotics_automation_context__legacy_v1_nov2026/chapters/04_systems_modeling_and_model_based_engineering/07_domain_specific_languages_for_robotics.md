## Domain Specific Languages for Robotics


### Overview

A **Domain Specific Language (DSL)** is a computer language whose notation, abstractions, and constraints are specialized for one problem domain, in contrast to a General Purpose Language (GPL) such as C++ or Python. In robotics, DSLs capture concepts such as kinematic structures, coordinate frames, sensor and actuator interfaces, components and their communication, task and mission plans, behaviors, safety constraints, and deployment. Each DSL is typically processed by tooling that validates models and generates code, configuration, documentation, simulation scenes, or formal-verification artifacts.

Within **Model-Based Engineering (MBE)**, DSLs are the concrete syntax through which domain experts (roboticists, application integrators, safety engineers) write models. Those models are then transformed by **model-to-text** or **model-to-model** transformations into executable or analyzable artifacts.

**Key Points**

- A DSL trades generality for expressiveness, safety, and productivity within a narrow domain.
- Robotics is a multi-concern domain, so no single DSL covers it. Separate DSLs (or sub-languages) typically address robot description, component architecture, coordination and behavior, mission specification, and verification.
- A DSL is defined by its **abstract syntax** (metamodel), **concrete syntax** (textual or graphical), **static semantics** (well-formedness constraints), and **dynamic semantics** (meaning, usually via code generation, interpretation, or a formal mapping).
- Well-known robotics description languages include URDF, Xacro, SDF, and MJCF. Behavior Tree XML, ROS 2 launch files, and vendor languages (KRL, RAPID, URScript) are also DSL-like in practice.
- Language workbenches (Xtext, JetBrains MPS, Spoofax, Langium, textX) reduce the cost of building custom DSLs and their tooling.
- Static checks such as unit consistency, frame consistency, and interface compatibility catch classes of errors before deployment.

---

### Motivation and Rationale

Robotic software is difficult to build and maintain for several reasons:

- **Heterogeneous expertise:** kinematics, control, perception, planning, and safety involve different specialists who use different vocabularies.
- **Platform coupling:** code written directly against one middleware or vendor controller is hard to port.
- **Implicit domain knowledge:** frames, units, timing, and resource assumptions are often buried in code, which produces subtle bugs.
- **Verification demand:** safety-critical robots (collaborative arms, mobile manipulators, medical robots) require analyzable specifications.

DSLs address these problems through:

| Benefit | Explanation |
| --- | --- |
| Abstraction | Domain concepts are first-class language constructs rather than idioms. |
| Separation of concerns | Different roles edit different models, which are later composed. |
| Early validation | Constraints are checked at model time, not at run time. |
| Platform independence | One model can target multiple middlewares or controllers through different generators. |
| Automation | Boilerplate (message glue, launch files, skeletons) is generated. |
| Traceability | Models serve as living documentation linked to generated artifacts. |

**Costs and risks** include the effort to design and maintain the language and its tools, the learning curve for users, language evolution and model migration, and the risk of over-specialization that produces a language nobody else uses.

---

### Anatomy of a DSL

A DSL can be described informally as a tuple:

$$L = (A, C, S, \mathcal{M})$$

where $A$ is the abstract syntax (metamodel), $C$ is one or more concrete syntaxes, $S$ is the set of static semantic constraints, and $\mathcal{M}$ is a semantic mapping from valid models to a semantic domain $D$ (for example, generated code, a labelled transition system, or a process algebra term):

$$\mathcal{M} : \{ m \in A \mid S(m) \} \to D$$

#### Abstract Syntax

The abstract syntax defines the concepts and relationships of the domain, usually as a **metamodel** (for example, in Ecore/EMOF, or as a grammar-derived class model). It contains no notational detail.

#### Concrete Syntax

- **Textual:** grammar-based, editable in ordinary editors, easy to diff and version-control.
- **Graphical:** node-and-edge or block diagrams, useful for architectures and state machines.
- **Block-based / projectional:** editors that manipulate the abstract syntax tree directly (Blockly, JetBrains MPS), often used for end-user programming.
- **Tabular / form-based:** common for configuration-style models.

#### Static Semantics

Well-formedness rules that cannot be expressed in the grammar alone, for example:

- Every referenced robot must be declared.
- A component's required port must be connected to a compatible provided port.
- Physical quantities must have compatible units.
- Poses must be expressed in known, connected coordinate frames.

#### Dynamic Semantics

The meaning of a model is typically provided by one of:

1. **Code generation** (model-to-text) to a target GPL, middleware configuration, or controller program.
2. **Interpretation** by a runtime engine that loads the model.
3. **Translation to a formal language** for verification (for example, CSP, timed automata, Petri nets, or temporal logic).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="sans-serif" font-size="13">
<title>DSL Definition and Processing Layers (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-weight="bold">DSL Definition and Processing Layers (svg_diagram)</text>
<rect x="20" y="50" width="150" height="60" fill="#eef" stroke="#333" stroke-width="2" />
<text x="95" y="76" text-anchor="middle">Metamodel /</text>
<text x="95" y="94" text-anchor="middle">Grammar (abstract syntax)</text>
<rect x="20" y="150" width="150" height="60" fill="#eef" stroke="#333" stroke-width="2" />
<text x="95" y="176" text-anchor="middle">Static semantics</text>
<text x="95" y="194" text-anchor="middle">(constraints)</text>
<rect x="260" y="100" width="150" height="60" fill="#efe" stroke="#333" stroke-width="2" />
<text x="335" y="126" text-anchor="middle">Model (instance)</text>
<text x="335" y="144" text-anchor="middle">written by domain expert</text>
<rect x="510" y="40" width="170" height="44" fill="#fee" stroke="#333" stroke-width="2" />
<text x="595" y="67" text-anchor="middle">Generated source code</text>
<rect x="510" y="106" width="170" height="44" fill="#fee" stroke="#333" stroke-width="2" />
<text x="595" y="133" text-anchor="middle">Config / launch / SDF</text>
<rect x="510" y="172" width="170" height="44" fill="#fee" stroke="#333" stroke-width="2" />
<text x="595" y="199" text-anchor="middle">Formal verification model</text>
<line x1="170" y1="80" x2="258" y2="120" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="170" y1="180" x2="258" y2="145" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="410" y1="120" x2="508" y2="66" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="410" y1="130" x2="508" y2="128" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="410" y1="142" x2="508" y2="194" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
</svg>

**Explanation:** The metamodel and constraints define which models are valid. A domain expert writes a model conforming to them. Transformations then map the validated model to multiple target artifacts.

---

### Classification of DSLs

#### Internal vs. External

| Aspect | Internal (Embedded) DSL | External DSL |
| --- | --- | --- |
| Host | Built inside a host language (Python, C++, Kotlin, Scala) | Standalone language with its own parser |
| Syntax freedom | Limited by host syntax | Fully custom |
| Tooling cost | Low (reuse host IDE, compiler) | Higher (parser, editor, validator) |
| Static checking | Host type system plus custom checks | Custom validators |
| Robotics examples | Fluent Python APIs, C++ template libraries, Kotlin-based DSLs, Python `launch` files | RoboChart, SmartSoft component DSLs, GenoM, URDF/SDF (XML-based) |

#### Textual vs. Graphical vs. Projectional

Choose textual for version control and diffing, graphical for architecture and state-based behavior, and projectional or block-based for end-user or educational settings.

#### Concern-Based Classification

| Concern | Purpose | Examples |
| --- | --- | --- |
| Robot structure | Links, joints, sensors, inertial and visual properties | URDF, Xacro, SDF, MJCF |
| Component architecture | Components, ports, services, deployment | SmartSoft/SmartMDSD, RobotML, BRICS Component Model, GenoM3, Orocos component specifications |
| Coordination and behavior | State machines, behavior trees, task plans | SMACH, FlexBE, Behavior Tree XML, RoboChart, SkiROS |
| Mission specification | High-level goals and constraints | Mission specification patterns, temporal logic front-ends, PDDL for planning |
| Robot programming | Manipulator motion and I/O | KRL (KUKA), RAPID (ABB), URScript (Universal Robots), KAREL / TP (FANUC) |
| Verification | Formal semantics and properties | RoboChart / RoboSim, timed automata, Petri net front-ends |
| End-user programming | Programming by non-experts | Blockly-style environments, graphical behavior editors |
| Deployment and launch | Process orchestration and parameters | ROS 2 launch (Python, XML, YAML), Docker and orchestration descriptors |

This concern-based view aligns with the robotics separation-of-concerns principle, commonly described in terms of the "5C" concerns: **Computation, Communication, Coordination, Configuration, and Composition**. Each concern benefits from a different language style. Surveys of the field (for example, the survey work by Nordmann, Hochgeschwender, and Wrede) organize robotics DSLs along similar lines.

---

### Robot Description DSLs

#### URDF

The **Unified Robot Description Format (URDF)** is an XML-based language describing a robot as a tree of **links** connected by **joints**.

**Example**

```xml
<?xml version="1.0"?>
<robot name="two_link_arm">
  <link name="base_link">
    <visual>
      <geometry><cylinder radius="0.08" length="0.05"/></geometry>
    </visual>
    <inertial>
      <mass value="2.0"/>
      <inertia ixx="0.005" ixy="0" ixz="0" iyy="0.005" iyz="0" izz="0.008"/>
    </inertial>
  </link>

  <link name="upper_arm">
    <visual>
      <origin xyz="0 0 0.15" rpy="0 0 0"/>
      <geometry><box size="0.05 0.05 0.3"/></geometry>
    </visual>
  </link>

  <joint name="shoulder" type="revolute">
    <parent link="base_link"/>
    <child link="upper_arm"/>
    <origin xyz="0 0 0.05" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-1.57" upper="1.57" effort="20" velocity="1.0"/>
  </joint>
</robot>
```

**Explanation:** The kinematic tree is defined by `parent`/`child` relations. Joint limits, axes, and transforms are declared, and tools derive forward kinematics, visualization, and the coordinate frame tree from this model. URDF describes a tree, so closed kinematic loops are not directly expressible, and it has limited support for describing entire simulation worlds.

#### Xacro

**Xacro** is an XML macro language that extends URDF with properties, macros, and simple expressions, reducing duplication.

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="diff_drive">
  <xacro:property name="wheel_radius" value="0.05"/>
  <xacro:property name="wheel_width"  value="0.03"/>

  <xacro:macro name="wheel" params="prefix y_offset">
    <link name="${prefix}_wheel">
      <visual>
        <origin rpy="1.5708 0 0"/>
        <geometry>
          <cylinder radius="${wheel_radius}" length="${wheel_width}"/>
        </geometry>
      </visual>
    </link>
    <joint name="${prefix}_wheel_joint" type="continuous">
      <parent link="base_link"/>
      <child link="${prefix}_wheel"/>
      <origin xyz="0 ${y_offset} 0"/>
      <axis xyz="0 1 0"/>
    </joint>
  </xacro:macro>

  <link name="base_link"/>
  <xacro:wheel prefix="left"  y_offset="0.15"/>
  <xacro:wheel prefix="right" y_offset="-0.15"/>
</robot>
```

**Explanation:** The `wheel` macro is instantiated twice with different parameters. Xacro is an example of a *macro-expansion* DSL layer: the expansion output is plain URDF.

#### SDF and MJCF

- **SDF (Simulation Description Format)** describes robots, environments, lighting, physics, and sensors for the Gazebo simulators. It supports closed-loop kinematic structures and world-level description.
- **MJCF** is the XML model format of the MuJoCo physics engine, describing bodies, joints, actuators, sensors, and contact parameters.

Exact element sets and supported features vary between versions of each format and tool, so consult the documentation of the installed version.

---

### Component and Architecture DSLs

Component-based robotics frameworks define DSLs to describe **components**, **ports/interfaces**, **communication patterns**, **lifecycle**, and **deployment**.

| Framework / Language | Focus |
| --- | --- |
| **SmartSoft / SmartMDSD** | Component model with a small set of communication patterns (for example, request/response, publish/subscribe-style patterns), modeled with a toolchain based on Eclipse tooling, generating component skeletons |
| **RobotML** | Model-based design and simulation of robotic systems using a modeling profile approach |
| **BRICS Component Model (BCM)** | Metamodel for components supporting the 5C separation of concerns |
| **GenoM / GenoM3** | Template-based language for functional-layer modules with formally specified execution semantics |
| **Orocos** | Real-time component framework with component interface and deployment descriptors |
| **HyperFlex** | Model-driven variability management for robotic architectures |
| **ROS 2 interface definitions** | `.msg`, `.srv`, `.action` files: small DSLs for typed interfaces, from which language bindings are generated |

#### Example: ROS 2 Interface DSL

A `.action` file defines a goal, a result, and feedback:



```
# NavigateToPose.action (simplified illustration)
geometry_msgs/PoseStamped pose
---
bool success
float32 total_distance
---
float32 distance_remaining
```

**Explanation:** The `---` separators divide the goal, result, and feedback sections. Code generators produce message types and client/server stubs for supported languages.

#### Example: Component Model (Illustrative Pseudo-Syntax)



```
component LaserObstacleMonitor {
    provides   port SafetyStatus  : Publisher<SafetyState>
    requires   port RangeScan     : Subscriber<LaserScan>
    parameter  stop_distance_m    : Length = 0.5 m
    activity   monitor  period 20 ms priority high
}
```

**Explanation:** This notation is illustrative pseudo-syntax to show typical elements (typed ports, parameters with units, periodic activities). Actual syntax depends on the specific toolchain.

---

### Coordination and Behavior DSLs

#### Behavior Trees

A **behavior tree** is a tree of nodes evaluated periodically ("ticked"), where each node returns SUCCESS, FAILURE, or RUNNING. Control nodes (Sequence, Fallback, Parallel) compose leaf nodes (Actions, Conditions). Libraries such as BehaviorTree.CPP and Nav2's behavior tree navigator load trees from XML.

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="MainTree">
    <Sequence>
      <CheckBattery min_level="0.2"/>
      <Fallback>
        <Sequence>
          <IsObjectVisible object="box"/>
          <Grasp object="box"/>
        </Sequence>
        <SearchForObject object="box"/>
      </Fallback>
      <MoveTo x="2.0" y="1.5"/>
      <Release/>
    </Sequence>
  </BehaviorTree>
</root>
```

**Explanation:** The `Sequence` succeeds only if all children succeed in order. The inner `Fallback` tries to grasp a visible object and otherwise falls back to searching. Node names such as `CheckBattery` correspond to user-registered C++ or plugin node classes, not built-in nodes. The XML schema and attributes vary between library versions.

#### State Machines

Hierarchical state machines are supported through libraries such as SMACH and FlexBE (which adds a graphical editor). Frameworks differ in whether the state machine is a Python API (an internal DSL) or a graphical model (an external DSL).

#### Task-Level and Planning Languages

**PDDL (Planning Domain Definition Language)** describes actions with preconditions and effects, and planners synthesize action sequences.

```lisp
(define (domain delivery)
  (:requirements :strips :typing)
  (:types robot location)
  (:predicates (at ?r - robot ?l - location)
               (connected ?a ?b - location))
  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (and (at ?r ?from) (connected ?from ?to))
    :effect (and (not (at ?r ?from)) (at ?r ?to))))
```

**Explanation:** The `move` action is applicable only when the robot is at `?from` and the locations are connected. The effect updates the world state. Frameworks such as ROSPlan and SkiROS integrate planning-domain models into robotic architectures.

---

### Mission Specification DSLs

Mission specification languages let non-programmers state *what* a robot should achieve. They are often based on **specification patterns** that map to temporal logic.

#### Temporal Logic Basis

**Linear Temporal Logic (LTL)** formulas describe properties over infinite execution traces using operators such as $\Box$ (always), $\Diamond$ (eventually), and $\bigcirc$ (next).

- Safety, "never enter a forbidden zone": $\Box\, \neg \text{in\_forbidden\_zone}$
- Response, "whenever the battery is low, the robot eventually reaches the dock": $\Box(\text{battery\_low} \rightarrow \Diamond\, \text{at\_dock})$
- Patrolling, "visit locations A and B infinitely often": \Box\Diamond\, \text{at\_A} \wedge \Box\Diamond\, \text{at_B}

Writing raw temporal logic is error-prone for practitioners, so mission DSLs provide **pattern-based templates** (for example, *Visit*, *Sequenced Visit*, *Patrolling*, *Avoidance*, *Coverage*, *Trigger-Response*) that generate the underlying formulas. Catalogs of robotic mission specification patterns exist in the research literature, along with tools such as PsALM that provide a pattern-based front-end.

#### Example: Pattern-Based Mission (Illustrative Pseudo-Syntax)



```
mission WarehouseInspection for robot R1 {
    patrol [aisle_A, aisle_B, aisle_C]
    avoid  zone loading_dock while forklift_active
    when battery < 20% do go_to charging_station
}
```

**Explanation:** Each line instantiates a pattern. A back-end translates them into temporal logic or an automaton for synthesis or verification, or into a behavior tree for execution. This syntax is illustrative.

---

### Formal Modeling DSLs: RoboChart and RoboSim

**RoboChart** is a graphical and textual DSL from the RoboStar framework for modeling robot controllers with a UML-like flavor. It provides state machines, modules, controllers, robotic platforms, events, operations, and timing constructs, and has a formal semantics defined by translation to the process algebra **CSP** (with timed extensions). **RoboSim** is a companion language for simulation-level models. Models can be checked with model checkers such as FDR, and properties like deadlock freedom can be verified.

**Illustrative structure (pseudo-syntax based on RoboChart concepts):**



```
module PatrolModule {
    robotic platform Rover { event obstacleDetected; event moveCmd }
    controller PatrolCtrl {
        stm Patrol {
            initial i0
            state Moving { entry moveCmd }
            state Avoiding { }
            transition t0 { from i0 to Moving }
            transition t1 { from Moving to Avoiding trigger obstacleDetected }
            transition t2 { from Avoiding to Moving }
        }
    }
}
```

**Explanation:** The structure shows the typical layering of platform (events from hardware) and controller (behavior as state machines). Exact keywords and syntax differ from the actual RoboChart notation, which is defined in its own documentation.

**Key Points**

- Formal semantics turn a DSL model into a mathematical object, enabling deadlock, reachability, and timing checks.
- Such approaches require the DSL to be restricted enough that a formal semantics remains tractable.
- Verified models cover the *model*, not the entire deployed system, so validating the fit between the model and the real robot remains necessary.

---

### Vendor Robot Programming Languages

Industrial manipulator vendors ship proprietary DSLs designed around motion commands, I/O, and program flow. They are typically interpreted by the robot controller.

| Language | Vendor | Characteristics |
| --- | --- | --- |
| **KRL (KUKA Robot Language)** | KUKA | Motion instructions such as PTP, LIN, CIRC, plus structured programming |
| **RAPID** | ABB | Structured language with motion instructions such as `MoveJ` and `MoveL`, and typed robot targets |
| **URScript** | Universal Robots | Python-like scripting for motion and I/O |
| **KAREL / TP** | FANUC | Pascal-like KAREL and the teach-pendant TP language |
| **IEC 61131-3** | Standard (PLCs) | Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart |

**Example (RAPID-like, illustrative):**



```
PROC pickAndPlace()
    MoveJ pApproach, v1000, z50, tool0;
    MoveL pPick, v200, fine, tool0;
    SetDO doGripper, 1;
    WaitTime 0.5;
    MoveL pApproach, v200, z50, tool0;
    MoveJ pPlace, v1000, fine, tool0;
    SetDO doGripper, 0;
ENDPROC
```

**Explanation:** Motion primitives take a target, speed data, zone data, and tool. The example illustrates the style. Exact syntax, arguments, and semantics vary by controller version, so consult the vendor manual. A recurring problem is **vendor lock-in**, which motivates vendor-neutral DSLs and generators that emit several vendor dialects from one model.

---

### End-User and Educational DSLs

Block-based languages (built with libraries such as Blockly) and graphical behavior editors lower the barrier for non-programmers, for example in education, service-robot application authoring, and collaborative-robot task setup. Typical design choices include:

- Constrained block palettes limited to safe, meaningful robot actions.
- Type-compatible blocks that only connect where semantics allow.
- Live feedback through simulation or a digital twin.
- Generation of an underlying textual language (for example, a behavior tree or vendor program) for expert refinement.

---

### Building a DSL: Language Workbenches

| Tool | Approach | Notes |
| --- | --- | --- |
| **Xtext** (Eclipse) | Grammar-based textual DSLs with generated editors, EMF metamodel | Commonly used in model-driven robotics toolchains |
| **JetBrains MPS** | Projectional editing, supports mixed textual/tabular/graphical notations | Language composition and extension are strengths |
| **Spoofax** | Declarative language definition (syntax, name binding, types, transformations) | Research-oriented |
| **Langium** | TypeScript-based, Xtext-inspired, language-server oriented | Fits VS Code and web-based tools |
| **textX** (Python) | Concise grammar-to-Python-metamodel | Lightweight for prototyping |
| **Sirius / GMF / Eclipse GLSP** | Graphical modeling editors | For diagram-based DSLs |
| **EMF / Ecore** | Metamodeling foundation | Used for interchange and transformation |
| **Acceleo / Xtend / Jinja2** | Model-to-text templating | Code generation back-ends |

#### Development Workflow

```mermaid
flowchart TD
    A[Domain analysis: vocabulary, concerns, users] --> B[Design metamodel / abstract syntax]
    B --> C[Define concrete syntax]
    C --> D[Specify static semantics / validators]
    D --> E[Implement generators or interpreter]
    E --> F[Build editor tooling: highlighting, completion, diagnostics]
    F --> G[Test language with example models]
    G --> H{Users satisfied?}
    H -->|no| A
    H -->|yes| I[Release, document, version, maintain]
```

**Explanation:** DSL engineering is iterative. Domain analysis and usability feedback repeatedly reshape the language, and evolution of the language requires model migration support.

---

### Worked Example: A Mission DSL with textX

The following example defines a small external DSL for robot missions, validates it, and generates a behavior tree XML file.

#### Step 1: Grammar and Model

```python
from textx import metamodel_from_str
from textx.exceptions import TextXSemanticError

GRAMMAR = r'''
Mission:
    'mission' name=ID '{'
        robots+=Robot
        tasks+=Task
    '}'
;

Robot:
    'robot' name=ID 'max_speed' speed=NUMBER
;

Task:
    'task' name=ID 'by' robot=[Robot] '{'
        actions+=Action
    '}'
;

Action:
    MoveTo | Wait | Grasp
;

MoveTo:
    'move_to' '(' x=NUMBER ',' y=NUMBER ')'
;

Wait:
    'wait' seconds=NUMBER
;

Grasp:
    'grasp' target=STRING
;
'''

MODEL_SOURCE = r'''
mission Inspection {
    robot R1 max_speed 1.2
    task fetch_box by R1 {
        move_to (2.0, 1.5)
        grasp "box"
        move_to (0.0, 0.0)
        wait 0.5
    }
}
'''
```

**Explanation:** `robot=[Robot]` is a **cross-reference** resolved by name, so a task referencing an undeclared robot produces an error at load time. `NUMBER` is a textX built-in base type matching integer or floating-point literals.

#### Step 2: Static Semantics (Object Processors)

```python
def check_wait(wait):
    if wait.seconds < 0:
        raise TextXSemanticError(
            f"wait duration must be non-negative, got {wait.seconds}")

def check_robot(robot):
    if robot.speed <= 0:
        raise TextXSemanticError(
            f"robot {robot.name}: max_speed must be positive")

mm = metamodel_from_str(GRAMMAR)
mm.register_obj_processors({
    'Wait': check_wait,
    'Robot': check_robot,
})
```

**Explanation:** Object processors run after a model element is constructed and are a standard mechanism for well-formedness checks that grammar rules cannot express.

#### Step 3: Code Generator (Model-to-Text)

```python
from xml.sax.saxutils import quoteattr

def action_to_xml(action, indent):
    pad = "  " * indent
    cls = action.__class__.__name__
    if cls == "MoveTo":
        return f'{pad}<MoveTo x="{action.x}" y="{action.y}"/>'
    if cls == "Wait":
        return f'{pad}<Wait seconds="{action.seconds}"/>'
    if cls == "Grasp":
        return f'{pad}<Grasp object={quoteattr(action.target)}/>'
    raise ValueError(f"Unsupported action type: {cls}")

def generate_bt(model):
    lines = ['<root BTCPP_format="4">']
    for task in model.tasks:
        lines.append(f'  <BehaviorTree ID="{task.name}">')
        lines.append('    <Sequence>')
        for a in task.actions:
            lines.append(action_to_xml(a, 3))
        lines.append('    </Sequence>')
        lines.append('  </BehaviorTree>')
    lines.append('</root>')
    return "\n".join(lines)

model = mm.model_from_str(MODEL_SOURCE)
print(generate_bt(model))
```

**Output**

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="fetch_box">
    <Sequence>
      <MoveTo x="2.0" y="1.5"/>
      <Grasp object="box"/>
      <MoveTo x="0.0" y="0.0"/>
      <Wait seconds="0.5"/>
    </Sequence>
  </BehaviorTree>
</root>
```

The generated XML depends on the numeric formatting of parsed values and on the textX version. The `BTCPP_format` attribute and node names must match what the target behavior tree runtime expects, and the corresponding node classes must be registered in that runtime.

---

### Worked Example: An Internal DSL in Python

An internal DSL embeds domain notation in a host language. This example uses operator overloading to compose behavior-tree-like structures.

```python
class Node:
    def __rshift__(self, other):          # a >> b : sequence
        return Sequence([self, other])

    def __or__(self, other):              # a | b : fallback
        return Fallback([self, other])

class Action(Node):
    def __init__(self, name, **params):
        self.name, self.params = name, params
    def render(self, depth=0):
        attrs = " ".join(f'{k}="{v}"' for k, v in self.params.items())
        return "  " * depth + f"<{self.name} {attrs}/>"

class Composite(Node):
    tag = ""
    def __init__(self, children):
        self.children = children
    def __rshift__(self, other):
        if isinstance(self, Sequence):
            return Sequence(self.children + [other])
        return super().__rshift__(other)
    def __or__(self, other):
        if isinstance(self, Fallback):
            return Fallback(self.children + [other])
        return super().__or__(other)
    def render(self, depth=0):
        pad = "  " * depth
        inner = "\n".join(c.render(depth + 1) for c in self.children)
        return f"{pad}<{self.tag}>\n{inner}\n{pad}</{self.tag}>"

class Sequence(Composite): tag = "Sequence"
class Fallback(Composite): tag = "Fallback"

grasp = Action("Grasp", object="box")
search = Action("SearchForObject", object="box")
visible = Action("IsObjectVisible", object="box")
move = Action("MoveTo", x=2.0, y=1.5)

tree = ((visible >> grasp) | search) >> move
print(tree.render())
```

**Explanation:** `>>` denotes sequence and `|` denotes fallback. Python's standard operator precedence applies (`>>` binds tighter than `|`), so parentheses are used explicitly for clarity. Internal DSLs are cheap to build and benefit from host tooling but inherit the host's syntax limits and error messages.

---

### Static Semantics for Robotics: Units and Frames

Two recurring error sources in robotics software are **unit mismatches** and **coordinate frame mismatches**. DSLs can promote both to first-class checked concepts.

#### Dimensional Analysis

A quantity has a value and a dimension vector over base dimensions (length $L$, mass $M$, time $T$, ...). Multiplication adds exponents and addition requires identical dimensions:

$$[v] = L\,T^{-1}, \qquad [a] = L\,T^{-2}, \qquad v + a \text{ is ill-typed}$$

A DSL with unit types rejects an expression that adds a velocity to an acceleration, or passes centimeters where meters are required, at model time.

#### Frame-Aware Typing

A pose is meaningful only relative to a coordinate frame. A rigid transform from frame $B$ to frame $A$ is written ${}^{A}T_{B}$, and composition requires matching intermediate frames:

$${}^{A}T_{C} = {}^{A}T_{B}\; {}^{B}T_{C}$$

A frame-aware DSL can check that composition chains are consistent, for example rejecting a composition of ${}^{A}T_{B}$ with ${}^{D}T_{C}$ because $B \ne D$. Modeling frames as type parameters is one way to enforce this. Research prototypes for such checking exist, but support in mainstream toolchains is uneven.

---

### Code Generation and Model Transformation Patterns

| Pattern | Description | Robotics Use |
| --- | --- | --- |
| **Template-based generation** | Text templates filled from model data (Jinja2, Xtend, Acceleo) | Component skeletons, launch files, message glue |
| **Model-to-model transformation** | Map one model to another metamodel (ATL, QVT, custom code) | Architecture model to deployment model; behavior model to formal model |
| **Interpretation** | Runtime engine reads the model | Behavior tree engines, mission executors |
| **Generation gap pattern** | Generated base classes plus hand-written subclasses | Keeps user code separate from regenerated code |
| **Multi-target generation** | One model, several back-ends | ROS 2 code, simulation config, vendor program, verification model |

**Best practice:** Keep generated code out of manual edit paths (mark files as generated, use the generation gap pattern), and version the generator together with the models so that results are reproducible.

---

### Quality Evaluation of Robotics DSLs

Criteria commonly used to assess DSLs include:

- **Expressiveness:** Can the target concerns and variability be captured?
- **Conciseness:** Are models materially shorter than equivalent GPL code?
- **Learnability and usability:** Can the intended users read and write models with modest training? (Cognitive dimensions of notations offer a vocabulary for this.)
- **Error prevention and diagnostics:** Are errors caught early with actionable messages?
- **Tool support:** Editors, validators, debuggers, simulators.
- **Interoperability:** Import/export with other formats and frameworks.
- **Evolvability:** Migration support when the language changes.
- **Runtime performance:** Especially for interpreted DSLs used in real-time loops.

---

### Common Pitfalls

- **Leaky abstraction:** The DSL forces users to write target-platform details, which defeats the purpose.
- **Kitchen-sink language:** Adding features until the DSL becomes a poor GPL. Prefer composition of small languages by concern.
- **Ignoring users:** Designing without involving domain experts leads to unused languages.
- **No verification story:** Generating code without validating semantics gives a false sense of safety.
- **Unmanaged evolution:** Language changes without migration tools strand existing models.
- **Generated-code drift:** Manual edits to generated files are lost on regeneration.
- **Semantic gap in simulation vs. reality:** A model validated in simulation may behave differently on hardware. Behavioral claims about real systems may vary with hardware, timing, and environment.
- **Vendor and tool lock-in:** A DSL tied to one workbench or middleware limits portability. Prefer open interchange formats where possible.

---

### Conclusion

Domain specific languages give robotics teams a way to express robot structure, architecture, behavior, and missions at the level of domain concepts while retaining machine-processable precision. Effective robotics DSL practice combines a well-scoped metamodel, static checks for domain hazards such as units and frames, generators targeting multiple platforms, and, where safety demands it, a formal semantics that supports verification. Because robotics spans many concerns, a toolchain usually composes several focused DSLs rather than relying on one universal language. Details of specific tools, file-format schemas, and language syntax evolve between versions and should be confirmed against current documentation.

**Next Steps**

**Related Topics**

- Metamodeling with Ecore and MOF
- Model-to-model transformation languages (ATL, QVT)
- Language workbenches in depth: Xtext, JetBrains MPS, Langium
- Behavior Trees vs. hierarchical state machines for robot control
- Specification patterns and temporal logic for mission specification
- RoboChart, RoboSim, and CSP-based verification
- Component-based robotics frameworks and the 5C separation of concerns
- SysML v2 and its textual notation for robotic systems engineering
- Digital twins and simulation model interchange (URDF, SDF, MJCF, USD)
- IEC 61131-3 languages and PLC code generation
- Model versioning, differencing, and language evolution
- Runtime models and [models@run.time](mailto:models@run.time) for adaptive robots