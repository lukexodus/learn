## Behavior Specification Languages


### Introduction and Scope

A **behavior specification language** is a formal or semi-formal notation used to describe *what a robot should do*, *in what order*, *under which conditions*, and *how failures are handled*, separately from the low-level code that implements perception, planning, and control. The goal is to separate **coordination logic** (the "what and when") from **computation** (the "how"), so that task logic can be inspected, verified, reused, and modified without rewriting the underlying skills.

Behavior specification languages occupy a spectrum:

| Category | Primary question answered | Representative notations and tools |
| --- | --- | --- |
| Graph and state-based | "Which mode is the robot in, and what triggers a change?" | Finite state machines, hierarchical state machines, statecharts, Petri nets, SMACH, FlexBE, YASMIN |
| Tree and reactive-control | "Which behavior should be ticked this cycle?" | Behavior trees (BehaviorTree.CPP, py_trees), XML-defined trees |
| Procedural and reactive-plan | "What procedure achieves this goal, given the current context?" | PRS, RAP, TDL, GOLOG/ReadyLog, CRAM, Behavior-oriented scripts |
| Planning-domain | "Which action sequence reaches the goal state?" | PDDL, PDDL2.1, HTN formalisms, ANML, PlanSys2 |
| Temporal-logic and formal | "Which properties must always, eventually, or never hold?" | LTL, CTL, MTL, STL, signal-based specifications, GR(1) synthesis |
| Robotics DSLs and model-driven | "How do I describe tasks at a domain level and generate code?" | RoboChart, BRICS/RobMoSys models, SkiROS, Rosbag-free mission DSLs (for example, PROMISE-style mission specifications), GenoM |
| Declarative scripting and data-driven | "How do domain experts adjust behavior without code changes?" | JSON/YAML/XML mission files, block-based editors |

Design choices differ in expressiveness, verifiability, readability, and runtime cost. Behavior of any specific tool varies by version and distribution, so verify syntax and APIs against current documentation before adoption.

### Why Specification Languages Matter

- **Separation of concerns:** Skills (navigate, grasp, dock) are implemented once; missions are composed from them.
- **Verifiability:** A constrained notation can be model-checked or statically analyzed; arbitrary code generally cannot.
- **Reusability:** The same mission structure can target different robots by rebinding skills.
- **Accessibility:** Operators and domain experts can read or edit declarative missions without writing C++ or Python.
- **Traceability:** Requirements map to explicit specification elements, which supports certification arguments.
- **Runtime introspection:** Structured models can be visualized, logged, and replayed.

### Language Design Dimensions

When evaluating or designing a behavior specification language, the following axes determine fitness for a given system.

**Key Points**

- **Control-flow model:** sequential, reactive (tick-driven), event-driven, or goal-driven (planner-driven).
- **Concurrency model:** none, parallel composition, orthogonal regions, or asynchronous message passing.
- **Reactivity:** whether a running task is re-evaluated each cycle or runs to completion before conditions are rechecked.
- **Modularity:** subtrees, sub-state-machines, parameterized macros, and namespaces.
- **Data model:** typed blackboard, message-based, or implicit shared variables.
- **Temporal semantics:** time-outs, deadlines, durations, and real-time guarantees.
- **Failure semantics:** how failure and exceptions propagate and how recovery is expressed.
- **Formal semantics:** whether the language has a precise mathematical meaning enabling verification.
- **Tooling:** editors, visual debuggers, simulators, code generators, and logging.

---

### Part 1: Finite State Machines and Statecharts

#### Finite State Machines

A **finite state machine (FSM)** is a 5-tuple:

$$M = (S, \Sigma, \delta, s_0, F)$$

where $S$ is a finite set of states, $\Sigma$ the set of input events or conditions, $\delta : S \times \Sigma \to S$ the transition function, $s_0 \in S$ the initial state, and $F \subseteq S$ the set of accepting or terminal states. A **Mealy** machine additionally attaches outputs (actions) to transitions; a **Moore** machine attaches outputs to states. In robotics, states typically correspond to running skills ("Navigate", "Grasp") and transitions to outcomes ("succeeded", "aborted") or events.

**Strengths**

- Intuitive and widely understood; easily visualized.
- Easy to verify exhaustively because the state space is finite.
- Deterministic and cheap to execute.

**Limitations**

- **State explosion:** flat FSMs grow combinatorially when modeling concurrent concerns.
- **Reactivity is awkward:** adding a "battery low" interrupt requires transitions from every state.
- **Poor reuse:** transitions are wired to specific states, making fragments hard to lift into other machines.

#### Hierarchical State Machines and Statecharts

**Statecharts** (Harel) extend FSMs with three mechanisms that tame state explosion:

1. **Hierarchy (nested states):** a superstate groups substates, and a transition defined on the superstate applies to all substates.
2. **Orthogonal regions (concurrency):** a state can contain parallel regions that run simultaneously.
3. **History pseudostates:** re-entering a superstate resumes in the last active substate.

This addresses the interrupt problem: a single "battery low" transition on the top-level state covers every nested substate.

#### Example: SMACH-Style State Machine (ROS 1 / Python)

SMACH is a Python library for hierarchical state machines widely used in ROS 1 systems; it is largely legacy in ROS 2 contexts, where alternatives such as FlexBE and YASMIN are used. API details vary by version.

```python
import smach

class Navigate(smach.State):
    def __init__(self):
        smach.State.__init__(self, outcomes=["succeeded", "aborted"],
                             input_keys=["goal"])
    def execute(self, userdata):
        ok = send_nav_goal(userdata.goal)   # placeholder skill call
        return "succeeded" if ok else "aborted"

class Grasp(smach.State):
    def __init__(self):
        smach.State.__init__(self, outcomes=["succeeded", "aborted"])
    def execute(self, userdata):
        return "succeeded" if run_grasp() else "aborted"  # placeholder

sm = smach.StateMachine(outcomes=["mission_done", "mission_failed"])
sm.userdata.goal = "shelf_A"
with sm:
    smach.StateMachine.add("NAVIGATE", Navigate(),
        transitions={"succeeded": "GRASP", "aborted": "mission_failed"})
    smach.StateMachine.add("GRASP", Grasp(),
        transitions={"succeeded": "mission_done", "aborted": "NAVIGATE"})

outcome = sm.execute()
```

**Explanation:** Each state declares its possible outcomes, and the `transitions` dictionary maps every outcome to a next state or terminal outcome. Retrying navigation after a failed grasp is expressed as an explicit transition.

#### Petri Nets

A **Petri net** is a bipartite graph of *places* and *transitions* with tokens marking the state. A transition fires when all its input places hold tokens, consuming them and producing tokens in output places. Petri nets natively model concurrency, synchronization, and resource sharing (for example, two robots competing for a charger), and support analyses such as reachability, boundedness, and deadlock detection. They are less common as direct authoring languages in robotics but appear in multi-robot coordination and workflow verification.

---

### Part 2: Behavior Trees

#### Definition and Execution Semantics

A **behavior tree (BT)** is a directed tree whose internal nodes are control-flow nodes and whose leaves are **condition** or **action** nodes. The tree is **ticked** from the root at a fixed rate (or on demand). Each node returns one of three statuses: `SUCCESS`, `FAILURE`, or `RUNNING` (many implementations also provide `SKIPPED` and `IDLE`).

| Node type | Behavior |
| --- | --- |
| **Sequence** | Ticks children left to right; returns `FAILURE` at the first failing child, `RUNNING` if a child is running, `SUCCESS` if all succeed |
| **Fallback (Selector)** | Ticks children left to right; returns `SUCCESS` at the first succeeding child, `RUNNING` if a child is running, `FAILURE` if all fail |
| **Parallel** | Ticks all children each cycle; success/failure determined by a threshold policy |
| **Decorator** | Wraps one child and modifies it (Inverter, Retry, Timeout, Repeat, ForceSuccess) |
| **Condition** | Leaf that checks a predicate and returns `SUCCESS` or `FAILURE` immediately |
| **Action** | Leaf that performs work; may return `RUNNING` across several ticks |

**Reactive vs memory variants.** A *reactive* sequence restarts from the first child every tick, re-checking earlier conditions. A *sequence with memory* resumes from the child that was running. Reactivity gives fast interrupt response; memory avoids redundant re-evaluation. Exact node names and semantics differ between libraries (for example, `ReactiveSequence`, `SequenceWithMemory`, and `Sequence` in BehaviorTree.CPP).

#### Why BTs Are Popular for Behavior Specification

- **Modularity:** any subtree can be lifted out and reused, because composition is by hierarchy rather than by wiring transitions.
- **Reactivity:** conditions placed ahead of actions are re-evaluated each tick, so interruption is built in.
- **Readability:** the tree reads top-down as a prioritized plan.
- **Scalability:** adding a behavior generally means adding a subtree, not rewiring many states.

#### Example: XML Behavior Tree (BehaviorTree.CPP Style)

BehaviorTree.CPP defines trees in XML. The format below follows the version 4 schema in general shape; attribute names and available nodes vary by library version, so verify against the installed release.

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="MainMission">
    <ReactiveFallback>
      <Sequence name="EmergencyCharge">
        <Condition ID="BatteryLow" threshold="0.2"/>
        <SubTree ID="GoCharge"/>
      </Sequence>
      <Sequence name="DeliverTask">
        <Action ID="PickTask" task="{task}"/>
        <RetryUntilSuccessful num_attempts="3">
          <Action ID="NavigateTo" target="{task}"/>
        </RetryUntilSuccessful>
        <Action ID="Handover" item="{task}"/>
      </Sequence>
      <Action ID="Idle"/>
    </ReactiveFallback>
  </BehaviorTree>

  <BehaviorTree ID="GoCharge">
    <Sequence>
      <Action ID="NavigateTo" target="dock"/>
      <Action ID="Dock"/>
    </Sequence>
  </BehaviorTree>
</root>
```

**Explanation:** The top-level `ReactiveFallback` re-evaluates `EmergencyCharge` every tick, so a low battery interrupts a delivery in progress. The `{task}` notation reads and writes entries on the **blackboard**, the tree's shared key-value store.

#### Example: Python Behavior Tree with py_trees

```python
import py_trees
from py_trees.common import Status

class BatteryLow(py_trees.behaviour.Behaviour):
    def __init__(self, name="BatteryLow", threshold=0.2):
        super().__init__(name)
        self.threshold = threshold
        self.blackboard = self.attach_blackboard_client(name=name)
        self.blackboard.register_key("battery", access=py_trees.common.Access.READ)

    def update(self):
        return Status.SUCCESS if self.blackboard.battery < self.threshold else Status.FAILURE

class Work(py_trees.behaviour.Behaviour):
    def __init__(self, name="Work"):
        super().__init__(name)
        self.ticks = 0
    def update(self):
        self.ticks += 1
        return Status.SUCCESS if self.ticks >= 3 else Status.RUNNING

class Charge(py_trees.behaviour.Behaviour):
    def update(self):
        return Status.SUCCESS

writer = py_trees.blackboard.Client(name="writer")
writer.register_key("battery", access=py_trees.common.Access.WRITE)
writer.battery = 0.9

charge_branch = py_trees.composites.Sequence(name="ChargeBranch", memory=False)
charge_branch.add_children([BatteryLow(), Charge(name="Charge")])
root = py_trees.composites.Selector(name="Root", memory=False)
root.add_children([charge_branch, Work()])

tree = py_trees.trees.BehaviourTree(root)
tree.setup(timeout=5)
for tick in range(4):
    tree.tick()
    print(f"tick {tick}: root={root.status.name}")
```

**Output** (for the battery value fixed at 0.9)



```
tick 0: root=RUNNING
tick 1: root=RUNNING
tick 2: root=SUCCESS
tick 3: root=SUCCESS
```

**Explanation:** `BatteryLow` fails because the battery is above the threshold, so the selector proceeds to `Work`, which returns `RUNNING` for two ticks and then `SUCCESS`. Writing a battery value below 0.2 to the blackboard would cause the charge branch to take priority on the next tick. Printed status values for ticks after completion depend on library version and reset semantics [Inference].

#### Behavior Trees vs State Machines

| Aspect | FSM / Statechart | Behavior tree |
| --- | --- | --- |
| Control structure | Graph with explicit transitions | Tree with implicit hierarchical control flow |
| Reactivity | Requires transitions on each state (or superstates) | Built in through tick re-evaluation |
| Reuse | Tied to transition wiring | Subtrees are self-contained |
| Event handling | Natural (event-driven) | Poll-based by default; events need adapters |
| Verification | Mature model-checking tooling | Growing; formal semantics exist in research literature |
| Typical weakness | State explosion, spaghetti transitions | Hidden data dependencies via blackboard, tick-rate coupling |

Both are often combined: an FSM manages high-level operating modes while BTs implement behavior inside each mode.

---

### Part 3: Procedural and Reactive-Plan Languages

These languages describe **procedures** (recipes) that are selected by context, bridging reactive execution and deliberation.

- **PRS (Procedural Reasoning System):** a BDI-style architecture with a library of plans (Knowledge Areas), each with an invocation condition, context, and body. The interpreter matches goals and events to applicable plans at runtime.
- **RAP (Reactive Action Packages):** task descriptions with multiple methods, each guarded by a context test, plus success tests.
- **TDL (Task Description Language):** a C++ extension for task-level control with task trees, synchronization constraints, and exception handling.
- **GOLOG / ReadyLog:** logic-programming languages built on the situation calculus; programs combine procedural constructs with nondeterministic choice, resolved by planning.
- **CRAM:** a Lisp-based framework with *designators* (symbolic descriptions resolved to concrete parameters at runtime) used heavily in mobile manipulation research.

**Key shared idea:** a *goal* can be achieved by several alternative *methods*, and the runtime chooses the first applicable one, enabling both reactivity and recovery. A generic pseudo-notation:



```
PROCEDURE fetch_object(obj, loc)
  CONTEXT   known_location(obj, loc) AND battery > 0.25
  BODY      navigate(loc) ; detect(obj) ; grasp(obj)
  FAILURE   try_alternative(search_room(obj))

PROCEDURE fetch_object(obj, loc)
  CONTEXT   NOT known_location(obj, loc)
  BODY      ask_user(obj) ; fetch_object(obj, answer)
```

---

### Part 4: Planning-Domain Languages

#### PDDL

The **Planning Domain Definition Language (PDDL)** separates a **domain** (types, predicates, actions) from a **problem** (objects, initial state, goal). A classical planner searches for an action sequence transforming the initial state into a state satisfying the goal. An action is defined by preconditions and effects:

$$a = (\mathrm{pre}(a), \mathrm{eff}^{+}(a), \mathrm{eff}^{-}(a))$$

with state transition

$$s' = (s \setminus \mathrm{eff}^{-}(a)) \cup \mathrm{eff}^{+}(a)$$

whenever $\mathrm{pre}(a) \subseteq s$.

```lisp
(define (domain delivery)
  (:requirements :strips :typing)
  (:types robot location item)
  (:predicates
    (at ?r - robot ?l - location)
    (item-at ?i - item ?l - location)
    (holding ?r - robot ?i - item)
    (connected ?a ?b - location))

  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (and (at ?r ?from) (connected ?from ?to))
    :effect (and (not (at ?r ?from)) (at ?r ?to)))

  (:action pick
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and (at ?r ?l) (item-at ?i ?l))
    :effect (and (holding ?r ?i) (not (item-at ?i ?l))))

  (:action drop
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and (at ?r ?l) (holding ?r ?i))
    :effect (and (item-at ?i ?l) (not (holding ?r ?i)))))

(define (problem deliver-box)
  (:domain delivery)
  (:objects r1 - robot dock shelf desk - location box - item)
  (:init (at r1 dock) (item-at box shelf)
         (connected dock shelf) (connected shelf desk))
  (:goal (item-at box desk)))
```

A planner would return a plan equivalent to: `move r1 dock shelf`, `pick r1 box shelf`, `move r1 shelf desk`, `drop r1 box desk`.

**Extensions relevant to robotics:** durative actions and numeric fluents (PDDL 2.1), timed initial literals and derived predicates (PDDL 2.2), preferences and soft constraints (PDDL 3), and probabilistic variants (PPDDL, RDDL).

**ROS 2 integration.** PlanSys2 is a ROS 2 planning framework that takes PDDL domains and executes plan actions through ROS 2 action-style nodes; consult its current documentation for node and launch conventions.

#### Hierarchical Task Networks

An **HTN** specification defines *compound tasks* decomposed through *methods* into subtasks until *primitive tasks* (executable actions) remain. HTNs encode domain knowledge about *how* to achieve tasks, which prunes search heavily and mirrors how operators think about procedures. SHOP2, HDDL, and SkiROS-style task decomposition are representative.

#### PDDL vs Behavior Trees

| Aspect | PDDL planning | Behavior trees |
| --- | --- | --- |
| Authoring burden | Model the world (predicates, actions) | Author the control flow directly |
| Flexibility to new goals | High (planner finds new sequences) | Low (each flow is authored) |
| Predictability | Plan may be surprising | Highly predictable |
| Runtime cost | Search (can be expensive) | Cheap per tick |
| Typical combination | Planner produces the plan; BT or executive executes and monitors it |  |

---

### Part 5: Temporal-Logic Specifications

#### Linear Temporal Logic

**Linear temporal logic (LTL)** specifies properties over infinite execution traces using Boolean operators plus temporal operators:

| Operator | Symbol | Meaning |
| --- | --- | --- |
| Next | $\mathbf{X}\,\varphi$ | $\varphi$ holds at the next step |
| Eventually | $\mathbf{F}\,\varphi$ | $\varphi$ holds at some future step |
| Always | $\mathbf{G}\,\varphi$ | $\varphi$ holds at every step |
| Until | $\varphi\,\mathbf{U}\,\psi$ | $\varphi$ holds until $\psi$ becomes true (and $\psi$ eventually does) |

Typical robot mission requirements expressed in LTL:

- **Safety (nothing bad):** $\mathbf{G}\,\neg\mathrm{collision}$
- **Liveness (something good):** $\mathbf{G}\,\mathbf{F}\,\mathrm{at\_charger}$ (visit the charger infinitely often)
- **Response:** $\mathbf{G}\,(\mathrm{request} \rightarrow \mathbf{F}\,\mathrm{served})$
- **Precedence:** $\neg\mathrm{enter\_lab}\ \mathbf{U}\ \mathrm{badge\_scanned}$
- **Priority:** $\mathbf{G}\,(\mathrm{battery\_low} \rightarrow \mathbf{F}\,\mathrm{charging})$

#### Other Logics

- **CTL (computation tree logic):** quantifies over branching futures (for example, "there exists a path where the goal is reachable"), common in model checking of state-machine models.
- **MTL / STL (metric and signal temporal logic):** add real-time bounds, such as $\mathbf{F}_{[0,10]}\,\mathrm{goal}$ ("reach the goal within 10 seconds"); STL additionally supports real-valued signals and *robustness* measures indicating how strongly a property is satisfied or violated.
- **GR(1):** a tractable fragment of LTL (generalized reactivity of rank 1) for which controller synthesis is polynomial in the state space, enabling automatic generation of correct-by-construction reactive controllers.

#### Verification and Synthesis Workflow

```mermaid
flowchart LR
    A[Mission requirements in natural language] --> B[Formalize as LTL / STL properties]
    B --> C{Goal}
    C -- Verify existing design --> D[Model of FSM or BT]
    D --> E[Model checker: SPIN, NuSMV, UPPAAL, Storm]
    E --> F{Property holds?}
    F -- No --> G[Counterexample trace]
    G --> D
    F -- Yes --> H[Deploy with runtime monitor]
    C -- Generate new controller --> I[Synthesis tool: Slugs, Strix, TuLiP]
    I --> J[Automaton / controller]
    J --> H
```

#### Runtime Verification

**Runtime monitors** observe execution traces and flag violations of temporal properties online. Monitors can be generated from LTL/MTL/STL formulas (for example, the ROSMonitoring tool for ROS), serve as safety shields that block or override unsafe commands, and complement offline verification when models cannot capture all real-world behavior.

#### Specification Patterns

Writing raw temporal logic is error-prone. **Specification patterns** (for example, Dwyer's property patterns and the robotic mission specification patterns catalog by Menghi et al.) provide templates with natural-language descriptions that map to logic formulas. Typical mission patterns include *patrolling*, *visit in order*, *sequenced visit*, *avoidance*, *global avoidance*, *trigger*, *delayed reaction*, and *recurrent* visit.

---

### Part 6: Robotics Domain-Specific Languages and Model-Driven Engineering

#### Why DSLs

A **domain-specific language (DSL)** offers constructs tailored to robotics (skills, missions, robots, locations, capabilities) so users express intent at the abstraction level of the task. Typical benefits include shorter specifications, early validation, and code generation to executable artifacts (BT XML, ROS 2 nodes, PDDL).

#### Structure of a Typical Mission DSL

A DSL stack usually consists of:

1. **Abstract syntax (metamodel):** concepts and relations (Mission, Task, Location, Robot, Constraint).
2. **Concrete syntax:** textual grammar or graphical editor.
3. **Static semantics:** type checks, consistency rules, validation of capability bindings.
4. **Dynamic semantics:** execution meaning, usually defined through transformation to a target runtime or interpreter.
5. **Generators:** model-to-text or model-to-model transformations.

A representative illustrative (non-standard) mission DSL:



```
robot r1 capabilities [navigate, grasp]
locations { dock: (0,0), shelf: (4,2), desk: (8,5) }

mission DeliverBox {
  require battery >= 25%
  sequence {
    goto shelf
    pick box
    goto desk
    place box
  }
  on failure(goto) retry 2 then abort
  always avoid zone("restricted")
  within 300s
}
```

#### Representative Approaches

- **RoboChart and RoboSim:** UML-like state-machine-based notations with formal semantics (CSP-based) for verification.
- **RobMoSys and BRICS component models:** model-driven composition with separation of roles (component developers, system builders, domain experts).
- **SkiROS / SkiROS2:** a skill-based architecture using ontologies and task planning, where tasks are specified at a semantic level and grounded to skills.
- **GenoM:** generates real-time functional-layer components from formal descriptions, designed to link with formal verification toolchains.
- **Mission specification tools (for example, PROMISE-style approaches):** domain-specific mission descriptions for multi-robot systems that compile to executable behavior.

Ecosystem status and maintenance of individual projects vary over time [Inference]; confirm current activity before depending on any one tool.

#### Block-Based and Visual Languages

Visual editors (for example, Groot for BehaviorTree.CPP, FlexBE's behavior editor, and Blockly-style environments) lower the barrier for non-programmers and provide live monitoring. They must still map faithfully to an underlying semantic model; otherwise the visual representation and executed behavior may diverge.

---

### Part 7: Declarative Configuration as Specification

Many production systems encode missions in **YAML, JSON, or XML** configuration files interpreted by a generic engine. This is the lightest-weight "language", yet still needs a defined schema and validation.

```yaml
mission:
  name: warehouse_patrol
  preconditions:
    - battery_min: 0.30
  steps:
    - skill: navigate
      params: { waypoint: aisle_1 }
      on_failure: { retry: 2, then: skip }
    - skill: scan_shelf
      params: { tag_type: rfid }
      timeout_s: 20
    - skill: navigate
      params: { waypoint: aisle_2 }
  loop: true
  interrupts:
    - when: battery < 0.20
      do: go_charge
      priority: 100
```

**Good practices**

- Define a machine-checkable **schema** (JSON Schema, XSD) and validate files at load time and in CI.
- Version the schema and include a version field in every file.
- Reject unknown keys rather than silently ignoring them.
- Keep logic out of configuration: if conditionals and loops proliferate, a real language with proper semantics is the better choice.

---

### Part 8: Architectural Integration

#### Layered Use of Specification Languages

No single language fits every layer. A typical decomposition assigns notations by abstraction level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="800" height="460" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Specification Languages by Layer (svg_diagram)</text>
<rect x="40" y="50" width="520" height="70" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="1.5" />
<text x="300" y="78" text-anchor="middle" fill="#111111" font-weight="bold">Mission / Requirements Layer</text>
<text x="300" y="100" text-anchor="middle" fill="#111111">Mission DSLs, LTL/STL, specification patterns</text>
<rect x="40" y="135" width="520" height="70" rx="8" fill="#fff4d6" stroke="#b58900" stroke-width="1.5" />
<text x="300" y="163" text-anchor="middle" fill="#111111" font-weight="bold">Task Planning Layer</text>
<text x="300" y="185" text-anchor="middle" fill="#111111">PDDL, HDDL / HTN, goal-method procedures</text>
<rect x="40" y="220" width="520" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="1.5" />
<text x="300" y="248" text-anchor="middle" fill="#111111" font-weight="bold">Task Execution Layer</text>
<text x="300" y="270" text-anchor="middle" fill="#111111">Behavior trees, statecharts, FSMs</text>
<rect x="40" y="305" width="520" height="70" rx="8" fill="#e8f1fb" stroke="#2b5a8a" stroke-width="1.5" />
<text x="300" y="333" text-anchor="middle" fill="#111111" font-weight="bold">Skill / Functional Layer</text>
<text x="300" y="355" text-anchor="middle" fill="#111111">ROS 2 actions, services, controllers (C++/Python)</text>
<rect x="40" y="390" width="520" height="50" rx="8" fill="#fde8e8" stroke="#c62828" stroke-width="1.5" />
<text x="300" y="420" text-anchor="middle" fill="#111111" font-weight="bold">Safety Layer: independent monitors and safety controllers</text>
<rect x="600" y="135" width="170" height="155" rx="8" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="685" y="170" text-anchor="middle" fill="#111111" font-weight="bold">Cross-Cutting</text>
<text x="685" y="195" text-anchor="middle" fill="#111111">Schema validation</text>
<text x="685" y="215" text-anchor="middle" fill="#111111">Model checking</text>
<text x="685" y="235" text-anchor="middle" fill="#111111">Runtime monitors</text>
<text x="685" y="255" text-anchor="middle" fill="#111111">Logging / replay</text>
<line x1="300" y1="120" x2="300" y2="133" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="300" y1="205" x2="300" y2="218" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="300" y1="290" x2="300" y2="303" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="560" y1="212" x2="598" y2="212" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
</svg>

#### Compilation and Interpretation Pipelines

Specifications reach runtime in one of two ways:

- **Interpreted:** a generic engine loads the specification (BT XML, YAML mission) and executes it directly. This supports hot reload and field editing.
- **Compiled/generated:** a generator emits code or an intermediate artifact (C++ nodes, BT XML, PDDL) from a higher-level model. This enables optimization and static checking at build time.

A common pipeline: DSL mission → static validation → generated BT XML plus PDDL problem → planner/executor → ROS 2 skill invocations.

#### Skill Interface Contracts

Languages bind to implementations through **skill interfaces**. A robust skill contract specifies:

- Name and parameters (typed).
- Preconditions and postconditions (what must hold before and after).
- Outcomes (success, failure categories, cancellation).
- Timing bounds and resource usage.
- Cancellation (preemption) semantics.

In ROS 2, skills are typically implemented as **action servers** because actions provide goals, feedback, results, and cancellation. A BT leaf node or FSM state wraps an action client.

```python
# Skeleton of a generic skill adapter wrapping a ROS 2 action client (pseudo-structure)
class SkillAdapter:
    def start(self, params):      # send goal, return immediately
        ...
    def poll(self):               # return RUNNING / SUCCESS / FAILURE
        ...
    def cancel(self):             # preempt cleanly when parent stops ticking it
        ...
```

Correct handling of **halt/cancel** is critical: when a BT branch is interrupted, the running leaf must cancel its underlying action; otherwise orphaned actions continue executing.

---

### Part 9: Comparing Languages

| Language family | Expressiveness for reactivity | Ease of verification | Authoring ease | Planner integration | Typical use |
| --- | --- | --- | --- | --- | --- |
| FSM | Low (flat) to medium (hierarchical) | High | High | Low | Mode management, simple tasks |
| Statecharts | Medium to high | High with tool support | Medium | Low | Complex modal systems |
| Behavior trees | High | Medium | High | Medium (as plan executors) | Autonomous task execution |
| Procedural (PRS, TDL, CRAM) | High | Medium | Medium | High | Research-grade deliberative execution |
| PDDL / HTN | Low (offline plan) | Medium | Medium to low | Native | Goal-driven task planning |
| LTL / STL | N/A (property language) | Native (specification) | Low without patterns | Synthesis possible | Requirements, verification, monitors |
| Mission DSLs | Depends on target | Depends on semantics | Highest for domain experts | Often generates PDDL/BT | Operator-facing mission definition |
| YAML/JSON configs | Low | Schema-level only | Highest | Low | Parameterized, repeatable missions |

**Selection guidance**

1. Need operators to author missions without code: mission DSL or constrained configuration plus validation.
2. Need strong reactivity and modular reuse: behavior trees.
3. Need modal behavior with clear events and formal analysis: statecharts.
4. Need automatic sequence generation for varied goals: PDDL or HTN planning, executed through a BT or executive.
5. Need provable guarantees or certification evidence: temporal-logic specifications, model checking, runtime monitors.
6. Combine layers: a mission DSL feeding a planner, whose plan is executed by a BT, protected by runtime monitors and an independent safety layer.

---

### Part 10: Verification, Testing, and Quality

#### Static Checks

- **Schema validation** of XML, YAML, and JSON specifications.
- **Reachability and dead-state analysis:** detect states, nodes, or branches that can never execute.
- **Type and port checks:** ensure BT blackboard keys and ports are consistently typed and written before being read.
- **Capability binding checks:** each referenced skill exists and its parameters match its interface.
- **Cycle and termination analysis:** detect unbounded loops lacking retry limits or time-outs.

#### Dynamic Checks

- **Simulation-based scenario testing** with fault injection (sensor dropout, skill failure, time-outs).
- **Coverage metrics:** node coverage, transition coverage, and branch coverage of the behavior model.
- **Replay testing:** re-run recorded blackboard and event logs through the behavior engine to confirm determinism.
- **Property-based testing:** generate random sequences of skill outcomes and assert invariants (for example, "after any failure sequence the robot ends in a safe state").

```python
import itertools

def test_all_outcome_combinations_end_safe():
    outcomes = ["succeeded", "aborted"]
    for combo in itertools.product(outcomes, repeat=3):
        final = run_mission_with_scripted_outcomes(combo)   # placeholder harness
        assert final.robot_state in {"idle", "docked", "stopped"}
        assert final.actuators_enabled is False or final.robot_state == "idle"
```

#### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Spaghetti FSM | Transitions added ad hoc for every exception | Move to hierarchical states or behavior trees |
| Blackboard coupling | Nodes communicate through undeclared global keys | Declare ports and types; namespace keys; lint in CI |
| Tick-rate dependence | Behavior timing tied to tick frequency | Use time-based decorators; measure tick duration |
| Blocking leaf nodes | Synchronous calls inside a tick | Use asynchronous actions returning `RUNNING` |
| Orphaned actions | Missing cancel on halt | Implement and test halt/cancel for every leaf |
| Over-specified logic | Mission written in a language lacking needed abstractions | Introduce a DSL layer or subtree library |
| Specification drift | Visual diagram and executed model diverge | Treat the specification file as the single source of truth |
| Unverifiable temporal formulas | Hand-written LTL with unintended semantics | Use specification patterns and review with counterexamples |
| Infinite retry loops | Missing bounds on retry or repeat | Enforce maximum attempts and global mission time-outs |

---

### Part 11: Practical Design Procedure

1. **Gather requirements** and classify them: safety (must never), liveness (must eventually), ordering, timing, resource, and recovery.
2. **Define the skill library** with typed interfaces, preconditions, postconditions, and cancel semantics.
3. **Choose the execution model** (BT, statechart, or hybrid) based on reactivity and event needs.
4. **Choose the authoring level:** direct XML/code for developers, a DSL or visual editor for operators.
5. **Formalize critical requirements** in temporal logic using specification patterns; model-check the execution model where feasible.
6. **Implement and unit-test skills** independently of coordination logic.
7. **Build behavior models incrementally,** testing each subtree or sub-state-machine in isolation with mocked skills.
8. **Add recovery policies** (retry, fallback, alternate method, escalate, safe stop) explicitly, with bounds.
9. **Deploy runtime monitors and logging** for specification properties and decision traces.
10. **Version and review** specifications as controlled artifacts with CI validation and regression scenarios.

---

**Key Points**

- A behavior specification language separates coordination logic from skill implementation, enabling verification, reuse, and operator accessibility.
- FSMs and statecharts suit modal, event-driven behavior; hierarchy and orthogonal regions mitigate state explosion.
- Behavior trees provide modular, reactive task execution through tick-based control flow with SUCCESS, FAILURE, and RUNNING statuses.
- Procedural languages (PRS, TDL, CRAM) select among alternative methods by context, supporting both reactivity and recovery.
- PDDL and HTN describe *what is possible* and let a planner find sequences, typically executed and monitored by a BT or executive.
- Temporal logics (LTL, CTL, MTL, STL) specify properties rather than procedures, enabling model checking, controller synthesis, and runtime monitoring.
- Domain-specific languages and model-driven engineering raise abstraction and generate executable artifacts, but depend on well-defined semantics and maintained tooling.
- Robust systems layer several languages and keep an independent safety layer outside tunable mission logic.
- Correct handling of cancellation, bounded retries, and typed interfaces matters as much as language choice.

**Conclusion**

Behavior specification languages are the contract between mission intent and robot execution. No single notation is best across all layers: temporal logics capture requirements, planning languages generate sequences, behavior trees and statecharts execute and react, and skill interfaces ground everything in real actuation. Effective architectures choose notations by layer, enforce schema and semantic validation, verify critical properties formally where practical, and monitor behavior at runtime, while retaining an independent safety mechanism that does not depend on the correctness of the mission specification.

**Related Topics**

- Behavior trees in depth: BehaviorTree.CPP, py_trees, Nav2 BT navigator, custom node development
- Hierarchical state machines and statechart tools (FlexBE, YASMIN, SCXML)
- Task planning with PDDL, HDDL, and PlanSys2
- Temporal logic synthesis and model checking tools (SPIN, NuSMV, UPPAAL, Storm, Slugs, Strix)
- Runtime verification and monitoring for ROS 2 (ROSMonitoring and safety shields)
- Robotic mission specification patterns and mission DSL design
- Model-driven engineering for robotics (RoboChart, RobMoSys, SkiROS2)
- Skill-based architectures and capability ontologies
- Utility-based and reactive decision systems
- Failure handling, recovery, and exception semantics in task execution
- Multi-robot mission specification and task allocation languages