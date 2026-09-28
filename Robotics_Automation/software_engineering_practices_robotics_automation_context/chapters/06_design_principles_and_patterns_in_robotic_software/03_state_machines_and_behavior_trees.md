## State Machines and Behavior Trees


### Overview

State machines and behavior trees are the two dominant structured techniques for sequencing and arbitrating robotic decision-making at the executive/task-coordination layer, sitting between reactive control loops and deliberative planning in a layered architecture. Both provide a formal, inspectable alternative to unstructured conditional logic ("if/else spaghetti") for representing a robot's behavior over time, but they differ substantially in their composability, modularity, and suitability for different classes of task-sequencing problems.

### Finite State Machines (FSMs)

**Definition**: A state machine represents behavior as a set of discrete states, with transitions between states triggered by events or conditions, and typically an action associated with being in (or entering/exiting) each state.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Approaching: pick_command_received
    Approaching --> Grasping: object_in_reach
    Grasping --> Transporting: grasp_confirmed
    Grasping --> Approaching: grasp_failed_retry
    Transporting --> Releasing: destination_reached
    Releasing --> Idle: release_confirmed
    Approaching --> Fault: timeout_exceeded
    Grasping --> Fault: force_limit_exceeded
    Fault --> Idle: operator_reset
```

**Key Points**

- FSMs are well-suited to representing a bounded, well-understood sequence of discrete operational modes with clear transition triggers—the pick-and-place cycle example above maps naturally to an FSM because the task genuinely progresses through a fixed sequence of named states.
- FSMs make **all reachable states and transitions explicit and enumerable**, which is valuable for safety analysis and verification—a reviewer can systematically confirm that every state has a defined fault-transition path, and that no reachable state combination is left unhandled, directly supporting the completeness that hazard-derived requirement verification calls for.

**Hierarchical State Machines (HSMs)**

To manage complexity as the state count grows, states can be nested—a "superstate" containing sub-states, where transitions common to all sub-states (e.g., "any sub-state of Active can transition to Fault on an e-stop signal") are defined once at the superstate level rather than repeated in every sub-state.

```mermaid
stateDiagram-v2
    [*] --> Active
    state Active {
        [*] --> Approaching
        Approaching --> Grasping
        Grasping --> Transporting
    }
    Active --> Fault: emergency_stop_triggered
    Fault --> [*]: operator_reset
```

**Key Points**

- HSMs reduce the transition-count explosion that flat FSMs suffer as more fault/interrupt conditions are added, since a shared transition (like an e-stop) is defined once at the superstate level rather than duplicated across every leaf state—directly relevant to keeping a safety-relevant FSM's transition table maintainable and reviewable as complexity grows.

### Behavior Trees (BTs)

**Definition**: A behavior tree represents behavior as a hierarchical tree of nodes, where leaf nodes are actions or conditions, and internal nodes are control-flow constructs (Sequence, Selector/Fallback, Parallel, Decorator) that determine how child nodes are executed and how their results (Success/Failure/Running) propagate upward.

```mermaid
graph TD
    Root[Selector: Pick and Place] --> Seq1[Sequence: Attempt Pick]
    Root --> Fallback1[Request Human Intervention]
    Seq1 --> C1[Condition: Object Detected?]
    Seq1 --> A1[Action: Approach]
    Seq1 --> A2[Action: Grasp]
    Seq1 --> Dec1[Decorator: Retry x2]
    Dec1 --> A3[Action: Verify Grasp]
    Seq1 --> A4[Action: Transport and Place]
```

**Key Points**

- **Sequence** node: executes children in order, succeeding only if all children succeed; fails immediately if any child fails (analogous to logical AND).
- **Selector/Fallback** node: executes children in order, succeeding as soon as any child succeeds; fails only if all children fail (analogous to logical OR)—this is what provides the "try the primary approach, fall back to an alternative" structure.
- **Parallel** node: executes multiple children concurrently, with configurable success/failure conditions based on how many children must succeed.
- **Decorator** node: modifies a single child's behavior or return status (e.g., Retry, Inverter, Timeout)—the `Retry x2` decorator above wraps the grasp-verification action to retry it up to twice before propagating failure upward.

**Key Points**

- Behavior trees are **modular and composable by construction**: a subtree (e.g., an "Approach and Grasp" subtree) can be reused across multiple higher-level behaviors, and can be modified or extended by adding new children/subtrees without needing to redefine transitions the way adding a new state to an FSM would require touching every existing state's transition table.
- The `Running` return status (indicating a node is still executing, not yet succeeded or failed) is central to BTs' fit for asynchronous, long-running robotic actions—the tree is typically "ticked" (re-evaluated) at a regular rate, with `Running` nodes simply re-ticked on the next cycle until they resolve, integrating naturally with the Action pattern's progress-feedback and cancellation semantics from client-server/service-oriented patterns.

### Comparing FSMs and Behavior Trees

| Dimension | Finite State Machines | Behavior Trees |
| --- | --- | --- |
| Modularity/reuse | Transitions are state-pair-specific; reuse requires careful refactoring | Subtrees are naturally reusable and composable |
| Explicit enumerability | All states/transitions explicit and enumerable — strong for exhaustive safety review | Reachable behavior combinations less directly enumerable from the tree structure alone |
| Scalability with complexity | Transition count can grow combinatorially without hierarchical structuring (HSM) | Scales more gracefully via subtree composition, but deep trees can become hard to trace at runtime |
| Best fit | Bounded, well-understood operational mode sequences; safety-relevant mode management | Complex, combinatorial task logic with fallback/retry structure; frequently modified/extended behavior sets |
| Tooling ecosystem in robotics | Native support in most middleware (e.g., ROS 2 lifecycle states); often hand-rolled for task logic | Purpose-built libraries widely used in robotics (e.g., BehaviorTree.CPP, py_trees), often with visual editors |

**Key Points**

- [Inference] In practice, many robotics systems use both: FSMs (often hierarchical) for safety-relevant operational mode management (READY/ACTIVE/FAULT/E-STOPPED, closely tied to component lifecycle models), where explicit, exhaustively-reviewable transitions matter most, and behavior trees for task-level decision logic (how to accomplish a pick-and-place goal, including retries and fallbacks), where composability and ease of extension matter most.
- This combination reflects a broader pattern: use the structuring technique whose strengths match the problem's actual shape, rather than defaulting to one technique for all executive-layer logic.

### Design Practices for Both Techniques

**For State Machines:**

- Explicitly define fault/error transitions from every state, rather than leaving unhandled states with only their "happy path" transitions defined—an omitted fault transition is effectively an unhandled hazard case.
- Use hierarchical structuring once flat transition count becomes difficult to review, rather than allowing an ever-growing flat transition table.
- Log every state transition with a timestamp for post-incident diagnosis, since transition history is often the first thing investigated after an unexpected robot behavior.

**For Behavior Trees:**

- Keep subtrees focused on a single coherent sub-goal (mirroring Single Responsibility Principle at the tree-node level) to maximize reuse potential across different higher-level trees.
- Use explicit condition nodes rather than embedding conditional logic inside action nodes, keeping the tree's decision structure visible in its shape rather than hidden inside opaque action implementations.
- Bound retry decorators with explicit limits (as in the `Retry x2` example) rather than unbounded retry loops that could mask a persistent underlying fault as transient.

### Verification Implications

**Key Points**

- Because FSMs make state/transition enumeration explicit, they lend themselves more directly to formal verification techniques (model checking against a defined transition table) for safety-relevant mode management—directly useful when demonstrating hazard-mitigation completeness for a certification audit.
- Behavior trees, being more dynamically composed, are typically verified more through extensive scenario-based testing (see operational scenario modeling) exercising the tree's actual runtime behavior across many input combinations, rather than through exhaustive static transition enumeration—since the full space of `Running`/`Success`/`Failure` combinations across a deep tree is less directly enumerable than an FSM's transition table.
- Safety-relevant logic is more commonly implemented as (or reduced to) an explicitly verifiable FSM specifically because of this verification-tractability difference, even in systems that use behavior trees extensively for non-safety task logic.

### Common Anti-Patterns

- **Using a flat FSM for complex, frequently-extended task logic**, resulting in a combinatorially exploding, hard-to-maintain transition table where behavior trees' composability would serve better.
- **Using a behavior tree for safety-relevant mode management**, sacrificing the exhaustive-enumerability and formal-verification tractability that an FSM provides for exactly the kind of logic where that tractability matters most.
- **Omitting explicit fault transitions in an FSM**, leaving certain reachable conditions with undefined behavior.
- **Embedding complex conditional logic inside BT action node implementations** rather than as explicit condition nodes, obscuring the tree's actual decision structure from anyone reading the tree shape alone.
- **Unbounded retry decorators in behavior trees**, masking a persistent fault as an indefinitely-retried transient failure rather than surfacing it for diagnosis or human intervention.

**Conclusion**

State machines and behavior trees both provide structured alternatives to unstructured conditional logic for robotic executive-layer decision-making, but suit different problem shapes: state machines (particularly hierarchical variants) excel at bounded, exhaustively-enumerable operational mode management where safety-relevant completeness and formal verification tractability matter most, while behavior trees excel at composable, frequently-extended task-level decision logic with natural fallback/retry structure. Many robotics systems productively combine both—FSMs for safety/mode management, behavior trees for task sequencing—rather than treating them as competing alternatives for the same problem.

**Related Topics**

- Layered and Modular Architectures for Robotic Systems
- Component-Based Software Engineering for Robots (lifecycle state machines)
- Behavior-Based and Subsumption Architectures
- Safety and Hazard-Derived Requirements
- Use Case and Operational Scenario Modeling
- BehaviorTree.CPP and py_trees libraries for robotics task sequencing