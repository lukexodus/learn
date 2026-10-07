## Mixed-Initiative Planning


### Overview

Mixed-initiative planning is a collaborative planning paradigm in which both the human and the autonomous system can initiate, propose, modify, and critique plan elements, rather than one party unilaterally generating a plan for the other to simply accept or follow. Where Human-Robot Task Allocation Strategies and Dynamic and Real-Time Task Scheduling address the resulting assignment and timing decisions, mixed-initiative planning addresses the *process* by which the plan itself is constructed — treating planning as a genuinely bidirectional, interactive activity rather than a one-shot computation the robot performs and presents. This is particularly relevant in Human-Robot Collaboration (HRC) settings where neither pure human planning (missing the robot's precise capability/constraint knowledge) nor pure autonomous planning (missing tacit human task knowledge, preferences, and contextual judgment) alone reliably produces the best plan.

### Core Concept: Initiative as a Distributed Capability

**Key Points**

- "Initiative" in this context refers to which party introduces a plan element, change, or question at a given point — mixed-initiative systems allow initiative to shift dynamically between human and robot based on who has relevant information or a preference to contribute, rather than fixing initiative entirely with one party throughout.
- This distinguishes mixed-initiative planning from pure human-directed planning (the robot passively executes a fully human-specified plan) and pure autonomous planning (the robot generates a complete plan the human either accepts or rejects wholesale) — mixed-initiative systems support partial, incremental, and bidirectional plan construction.
- [Inference] The underlying motivation is that human and autonomous planning capabilities are often complementary rather than substitutable: humans typically bring tacit contextual knowledge, preference information, and judgment about edge cases difficult to formally specify, while autonomous planners typically bring precise constraint satisfaction, exhaustive search over large combinatorial spaces, and freedom from human cognitive load limitations.

### Mixed-Initiative Planning Architecture

```mermaid
flowchart TD
    A[Human Plan Input/Constraints] --> C[Shared Plan Representation]
    B[Autonomous Plan Generation/Search] --> C
    C --> D[Plan Critiquing / Conflict Detection]
    D --> E{Conflict or Ambiguity Found?}
    E -->|Yes| F[Mixed-Initiative Dialogue: Clarify or Negotiate]
    F --> C
    E -->|No| G[Agreed Plan]
    G --> H[Execution]
    H --> I[Runtime Deviation Detected?]
    I -->|Yes| C
    I -->|No| H
```

**Key Points**

- A shared plan representation (accessible to and modifiable by both human and autonomous reasoning components) is a structural prerequisite for genuine mixed-initiative interaction, distinguishing it from systems where the robot's internal plan representation is opaque to the human beyond a final natural-language or visual summary.
- Conflict detection — identifying when human-specified and autonomously-generated plan elements are inconsistent, infeasible, or suboptimal relative to each other — is a core recurring function, since the entire premise of mixed-initiative interaction is that either party's contribution may need revision in light of the other's.

### Interaction Patterns in Mixed-Initiative Planning

**Human-Initiated Constraint Specification**

- The human specifies high-level goals, preferences, or hard constraints (e.g., "avoid using the robot for this specific step," "this task must finish before the shift's midpoint break") which the autonomous planner incorporates into its search or optimization, analogous to constraint injection in the optimization-based allocation formulations discussed earlier in this chapter.

**Robot-Initiated Clarification Requests**

- When the autonomous planner encounters ambiguity, an infeasible combination of constraints, or multiple similarly-scored plan candidates with no clear autonomous basis for choosing between them, it proactively queries the human rather than silently selecting an arbitrary resolution.

**Mixed Critiquing and Iterative Refinement**

- Either party can propose a full or partial plan, and the other critiques it — identifying constraint violations, inefficiencies, or undesirable elements — leading to iterative refinement rather than a single-shot proposal/acceptance cycle.

**Key Points**

- Robot-initiated clarification is particularly valuable precisely at points of genuine ambiguity or under-specification, since forcing an autonomous system to silently resolve such ambiguity (rather than surfacing it) risks the system confidently committing to a plan element the human would not have chosen, undermining trust and potentially producing an operationally poor outcome.
- [Inference] The frequency and granularity of clarification requests represents a design trade-off similar to other human-in-the-loop system design questions covered in this curriculum (e.g., confidence thresholds in intent classification, trade triggers in shared/traded control): too many low-value clarification requests impose cognitive burden and can lead to habituated dismissal, while too few risk silently committing to poor or unwanted plan elements.

### Plan Representation for Mixed-Initiative Interaction

A common underlying representation is a **hierarchical task network (HTN)** or similar structured plan graph, since its explicit decomposition into subtasks and precedence relationships is naturally legible and editable by a human, unlike an opaque optimization output:

```mermaid
flowchart TD
    A[Top-Level Goal: Complete Assembly] --> B[Subtask: Prepare Components]
    A --> C[Subtask: Join Components]
    A --> D[Subtask: Quality Verification]
    B --> B1[Fetch Part A]
    B --> B2[Fetch Part B]
    C --> C1[Align Parts]
    C --> C2[Fasten Joint]
    D --> D1[Visual Inspection]
    D --> D2[Functional Test]
```

**Key Points**

- Hierarchical representations allow the human to inspect, comment on, or modify the plan at whatever level of granularity is relevant to their contribution — a high-level reordering of subtasks versus a fine-grained adjustment to a single primitive action — supporting mixed-initiative interaction at multiple levels of abstraction simultaneously.
- [Inference] This is generally considered preferable to a flat, fully-expanded plan sequence for human-facing mixed-initiative interaction, since a flat representation obscures the structural relationships (which steps are genuinely interchangeable, which are rigidly ordered) that a human needs to understand in order to meaningfully critique or modify the plan.

### Mixed-Initiative Interaction During Execution (Runtime Replanning)

Mixed-initiative principles extend beyond initial plan construction into runtime, connecting directly to the dynamic scheduling and exception-handling concepts discussed in Dynamic and Real-Time Task Scheduling:

**Key Points**

- When a runtime deviation occurs (an exception, an unexpected delay, a quality issue), a mixed-initiative system can present the detected deviation and candidate replanning options to the human for input, rather than either autonomously replanning without consultation or halting entirely pending full human re-specification.
- This runtime extension treats plan repair as a continuation of the same mixed-initiative dialogue used for initial plan construction, rather than a categorically distinct failure-handling mode, providing architectural consistency between initial planning and runtime adaptation.

### Example: Simplified Mixed-Initiative Conflict Detection and Clarification (Python)

```python
from dataclasses import dataclass
from typing import Optional

@dataclass
class PlanConstraint:
    source: str  # "human" or "robot"
    constraint_type: str
    task: str
    detail: str

def detect_conflicts(constraints: list[PlanConstraint]) -> list[tuple]:
    """
    Simplified conflict check: flags when human and robot-originated
    constraints target the same task with incompatible requirements.
    """
    conflicts = []
    by_task = {}
    for c in constraints:
        by_task.setdefault(c.task, []).append(c)

    for task, task_constraints in by_task.items():
        types_by_source = {c.source: c.constraint_type for c in task_constraints}
        if "human" in types_by_source and "robot" in types_by_source:
            if types_by_source["human"] != types_by_source["robot"]:
                conflicts.append((task, types_by_source["human"], types_by_source["robot"]))

    return conflicts

def generate_clarification_request(conflict) -> str:
    task, human_pref, robot_pref = conflict
    return (
        f"Conflict on task '{task}': you specified '{human_pref}', "
        f"but the planner determined '{robot_pref}' is more efficient given "
        f"current constraints. Which would you like to proceed with?"
    )

constraints = [
    PlanConstraint("human", "assign_human", "fasten_bolt", "human prefers manual control here"),
    PlanConstraint("robot", "assign_robot", "fasten_bolt", "robot has higher precision/speed"),
    PlanConstraint("human", "assign_robot", "fetch_part", "no preference, robot default"),
    PlanConstraint("robot", "assign_robot", "fetch_part", "robot default assignment"),
]

conflicts = detect_conflicts(constraints)
for conflict in conflicts:
    print(generate_clarification_request(conflict))
```

**Output**



```
Conflict on task 'fasten_bolt': you specified 'assign_human', but the planner determined 'assign_robot' is more efficient given current constraints. Which would you like to proceed with?
(fetch_part generated no conflict, since human and robot constraints agreed)
```

### Trust and Transparency Considerations

**Key Points**

- Mixed-initiative planning inherently depends on the human having sufficient understanding of the autonomous planner's reasoning to meaningfully critique or contribute to it — an opaque planner that occasionally asks for input without explaining why undermines the collaborative premise of the interaction.
- Explanation generation (surfacing *why* the autonomous planner favors a particular plan element, e.g., "robot assignment is faster here because of tooling setup time") is commonly integrated alongside mixed-initiative interaction specifically to support this transparency requirement, connecting to broader explainable-AI considerations relevant whenever an autonomous system's reasoning must be legible to a human collaborator.
- [Unverified] The appropriate balance between full explanation detail and interaction efficiency (avoiding overwhelming the human with justification for every plan element) is highly task and context dependent, and general design guidance should be validated against the specific deployment's human factors requirements rather than assumed from generic principles.

### Comparative Positioning

| Paradigm | Initiative Distribution | Human Role | Robot Role |
| --- | --- | --- | --- |
| Pure autonomous planning | Robot only | Passive recipient/approver | Full plan generation |
| Pure human-directed planning | Human only | Full plan specification | Passive executor |
| Mixed-initiative planning | Dynamically shared | Active contributor, constraint-setter, critiquer | Active contributor, search/optimization engine, clarification-seeker |

### Related Topics

- Human-Robot Task Allocation Strategies and Dynamic and Real-Time Task Scheduling as the resulting decisions mixed-initiative planning helps construct collaboratively
- Shared and Traded Control Frameworks for the related but distinct question of execution-time authority, as opposed to planning-time initiative
- Hierarchical task network (HTN) planning representations and algorithms
- Explainable AI and plan explanation generation for autonomous reasoning transparency
- Human factors research on trust calibration in human-autonomy teaming
- Exception handling and runtime plan repair as a continuation of mixed-initiative interaction