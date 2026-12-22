## Hierarchical Task Networks and PDDL Integration


### Overview

Robot task planning has two broad families.

- **Classical and temporal planning**, typically expressed in the **Planning Domain Definition Language (PDDL)**, searches for a sequence of primitive actions that transforms an initial state into a state satisfying a goal. The domain model describes only *what actions are possible* (preconditions and effects), and the planner discovers *how* to combine them.
- **Hierarchical Task Network (HTN) planning** starts from a network of abstract *tasks* and repeatedly refines them using *methods* (recipes) until only executable primitive actions remain. The domain model contains procedural knowledge about *how* tasks should be accomplished, and search is confined to the plans those recipes can generate.

Integrating the two combines the strengths of each. PDDL supplies a declarative action model and mature domain-independent planners and validators. HTN supplies human-authored structure, search-space pruning, and a natural mapping from mission-level tasks to robot skills.

**Key Points**

- PDDL actions and HTN primitive tasks are the *same artifact*: a named operator with preconditions and effects. A shared action model is the foundation of every integration pattern.
- HTN methods encode task knowledge such as "to deliver a package, fetch it, carry it, and drop it". They restrict the planner to sensible plans and can embed arbitrary computation (routing, geometry queries) in precondition checks in progression-style planners such as SHOP.
- Classical planners are better when the set of useful action combinations is unknown or hard to enumerate. HTN planners are better when the organization's know-how is available as recipes.
- The **Hierarchical Domain Definition Language (HDDL)** extends PDDL with tasks and methods, so a single action definition can serve both classical and hierarchical planners.
- Planning is only half of the problem. A plan must be dispatched to skills, monitored against a symbolic world model, and repaired by replanning when execution deviates.
- Plan existence for classical propositional planning is PSPACE-complete. For HTN planning it is undecidable in the unrestricted case, with decidable fragments depending on ordering, recursion, and whether task insertion is allowed.

### Formal Foundations

#### Classical Planning

A classical planning task is a tuple over propositional facts $F$, actions $A$, initial state $s_0$, and goal $g$:

$$\Pi = \langle F, A, s_0, g \rangle, \qquad a = (\text{pre}(a), \text{add}(a), \text{del}(a))$$

An action is applicable in state $s$ if $\text{pre}(a) \subseteq s$, and its result is:

$$\gamma(s, a) = \big(s \setminus \text{del}(a)\big) \cup \text{add}(a)$$

A plan $\pi = \langle a_1, \dots, a_k \rangle$ is a solution if applying the actions in sequence from $s_0$ is valid at every step and the final state satisfies $g$. Plan cost is $c(\pi) = \sum_i c(a_i)$. In temporal planning, each durative action has a duration, and the objective is typically the makespan (total plan duration).

#### HTN Planning

An HTN planning problem is a tuple:

$$\mathcal{P} = \langle L, C, A, M, s_0, tn_0 \rangle$$

- $L$ is the state language, and $A$ is the set of primitive actions as above.
- $C$ is the set of **compound (abstract) tasks**, which have no direct preconditions or effects.
- $M$ is the set of **methods**. Each method $m = (c, tn_m)$ pairs a compound task $c \in C$ with a task network $tn_m$, which is a set of subtasks with ordering constraints (and usually method preconditions).
- $tn_0$ is the initial task network, the mission to be accomplished.

**Decomposition** replaces a compound task $c$ in a network $tn$ by the subtasks of a method for $c$, inheriting the ordering constraints:

$$tn' = \big(tn \setminus \{c\}\big) \cup tn_m$$

A **solution** is an executable sequence of primitive actions that is a linearization of a primitive task network reachable from $tn_0$ by repeated decomposition. In the classical formulation the goal is the mission itself, not a state condition, although most languages permit an additional goal.

#### Terminology

| Term | Meaning |
| --- | --- |
| Primitive task | An action with preconditions and effects, executable by a robot skill. |
| Compound task | An abstract task that must be decomposed by a method. |
| Method | A recipe that refines a compound task into a task network. |
| Total-order | Subtasks are executed in a fixed sequence. Methods list their subtasks in order. |
| Partial-order | Subtasks have a partial ordering, so some may interleave. |
| Progression search | Decomposes the first unprocessed task and applies actions forward, so the current state is always known. |
| Task insertion (TIHTN) | A relaxed HTN where the planner may add actions that no method produced. It sits between classical and strict HTN planning. |
| Method precondition | A condition on the state, evaluated when a method is chosen. |

#### Relationship to Grammars

A totally ordered HTN domain behaves like a **context-free grammar over actions** with state-dependent applicability. Compound tasks are nonterminals, primitive actions are terminals, and methods are production rules guarded by preconditions. This explains both the expressive power (recursion) and the risk (non-terminating decomposition if recursion makes no progress).

### PDDL Essentials

PDDL separates a **domain** (types, predicates, actions) from a **problem** (objects, initial state, goal).

| Feature | Requirement flag | Purpose |
| --- | --- | --- |
| STRIPS actions | `:strips` | Preconditions and add/delete effects over predicates. |
| Typing | `:typing` | Typed objects and parameters, with a type hierarchy. |
| Negative preconditions | `:negative-preconditions` | Conditions of the form `(not (p))`. |
| Conditional effects | `:conditional-effects` | Effects that apply only when a condition holds. |
| Numeric fluents | `:fluents` | Numeric state variables and metrics, such as battery level or distance. |
| Durative actions | `:durative-actions` | Actions with durations and conditions or effects at start, over all, and at end. |

**Example** (a classical delivery domain)

```pddl
(define (domain delivery)
  (:requirements :strips :typing)
  (:types location package)
  (:predicates
    (robot-at ?l - location)
    (pkg-at ?p - package ?l - location)
    (holding ?p - package)
    (hand-free)
    (connected ?a ?b - location))

  (:action move
    :parameters (?from ?to - location)
    :precondition (and (robot-at ?from) (connected ?from ?to))
    :effect (and (not (robot-at ?from)) (robot-at ?to)))

  (:action pickup
    :parameters (?p - package ?l - location)
    :precondition (and (robot-at ?l) (pkg-at ?p ?l) (hand-free))
    :effect (and (holding ?p) (not (pkg-at ?p ?l)) (not (hand-free))))

  (:action drop
    :parameters (?p - package ?l - location)
    :precondition (and (robot-at ?l) (holding ?p))
    :effect (and (pkg-at ?p ?l) (not (holding ?p)) (hand-free))))
```

```pddl
(define (problem deliver-two)
  (:domain delivery)
  (:objects dock hall room-a room-b - location
            p1 p2 - package)
  (:init
    (robot-at dock) (hand-free)
    (pkg-at p1 room-a) (pkg-at p2 room-a)
    (connected dock hall) (connected hall dock)
    (connected hall room-a) (connected room-a hall)
    (connected hall room-b) (connected room-b hall))
  (:goal (and (pkg-at p1 room-b) (pkg-at p2 room-b))))
```

#### Temporal Actions

```pddl
(:durative-action move
  :parameters (?r - robot ?from ?to - location)
  :duration (= ?duration 5)
  :condition (and (at start (robot_at ?r ?from))
                  (over all (connected ?from ?to)))
  :effect (and (at start (not (robot_at ?r ?from)))
               (at end (robot_at ?r ?to))))
```

Durative actions let a planner reason about concurrency and makespan, for example with several robots. In ROS 2 settings it is conventional to use underscores in predicate names, as in `robot_at`, to match the identifier rules of surrounding tooling.

### HTN Modeling and HDDL

HDDL adds `:task` declarations, `:method` definitions, and an `:htn` section in the problem. It keeps PDDL's `:action` syntax, so the same primitive operators serve both formalisms. The language was introduced to standardize HTN benchmarks, notably for the HTN track of the International Planning Competition in 2020.

**Example** (the same delivery problem as an HDDL domain)

```pddl
(define (domain delivery-htn)
  (:requirements :typing :negative-preconditions :hierarchy :method-preconditions)
  (:types location package)
  (:predicates
    (robot-at ?l - location)
    (pkg-at ?p - package ?l - location)
    (holding ?p - package)
    (hand-free)
    (connected ?a ?b - location))

  (:task go-to :parameters (?to - location))
  (:task deliver :parameters (?p - package ?to - location))

  ;; --- go-to: already there, direct hop, or hop then continue
  (:method m-go-here
    :parameters (?to - location)
    :task (go-to ?to)
    :precondition (robot-at ?to)
    :subtasks ())

  (:method m-go-direct
    :parameters (?from ?to - location)
    :task (go-to ?to)
    :precondition (and (robot-at ?from) (connected ?from ?to))
    :ordered-subtasks (move ?from ?to))

  (:method m-go-via
    :parameters (?from ?mid ?to - location)
    :task (go-to ?to)
    :precondition (and (robot-at ?from) (connected ?from ?mid))
    :ordered-subtasks (and (move ?from ?mid) (go-to ?to)))

  ;; --- deliver: already there, or fetch-carry-drop
  (:method m-deliver-done
    :parameters (?p - package ?to - location)
    :task (deliver ?p ?to)
    :precondition (pkg-at ?p ?to)
    :subtasks ())

  (:method m-deliver-fetch
    :parameters (?p - package ?from ?to - location)
    :task (deliver ?p ?to)
    :precondition (pkg-at ?p ?from)
    :ordered-subtasks (and (go-to ?from) (pickup ?p ?from)
                           (go-to ?to) (drop ?p ?to)))

  ;; --- primitive actions: identical to the classical PDDL domain
  (:action move
    :parameters (?from ?to - location)
    :precondition (and (robot-at ?from) (connected ?from ?to))
    :effect (and (not (robot-at ?from)) (robot-at ?to)))

  (:action pickup
    :parameters (?p - package ?l - location)
    :precondition (and (robot-at ?l) (pkg-at ?p ?l) (hand-free))
    :effect (and (holding ?p) (not (pkg-at ?p ?l)) (not (hand-free))))

  (:action drop
    :parameters (?p - package ?l - location)
    :precondition (and (robot-at ?l) (holding ?p))
    :effect (and (pkg-at ?p ?l) (not (holding ?p)) (hand-free))))
```

```pddl
(define (problem deliver-two-htn)
  (:domain delivery-htn)
  (:objects dock hall room-a room-b - location
            p1 p2 - package)
  (:htn
    :parameters ()
    :ordered-subtasks (and (deliver p1 room-b) (deliver p2 room-b)))
  (:init
    (robot-at dock) (hand-free)
    (pkg-at p1 room-a) (pkg-at p2 room-a)
    (connected dock hall) (connected hall dock)
    (connected hall room-a) (connected room-a hall)
    (connected hall room-b) (connected room-b hall)))
```

Parsers differ in how strictly they enforce HDDL details (empty subtask lists, ordering syntax, and requirement flags), so validate the files with the parser of your chosen planner. The recursive `m-go-via` method must make progress on every application. On a graph with cycles it can generate unbounded decompositions unless the planner prunes revisits.

#### Decomposition Structure

```mermaid
flowchart TD
    T0["Initial network: deliver p1 room-b, then deliver p2 room-b"] --> D1["deliver p1 room-b"]
    T0 --> D2["deliver p2 room-b (decomposed the same way)"]
    D1 -->|"method m-deliver-fetch"| G1["go-to room-a"]
    D1 --> P1["pickup p1 room-a"]
    D1 --> G2["go-to room-b"]
    D1 --> R1["drop p1 room-b"]
    G1 -->|"method m-go-via"| M1["move dock hall"]
    G1 --> G1b["go-to room-a"]
    G1b -->|"method m-go-direct"| M2["move hall room-a"]
    G2 -->|"method m-go-via"| M3["move room-a hall"]
    G2 --> G2b["go-to room-b"]
    G2b -->|"method m-go-direct"| M4["move hall room-b"]
```

Rectangles with a chosen method label are compound tasks. The leaves, read left to right, form the primitive plan.

### The Same Problem in Python

Mechanisms are clearest in a small total-order HTN planner. The planner below uses progression with backtracking. Methods are ordinary functions that inspect the current state and return a list of subtasks, or `None` if they are not applicable. The `go_to` method calls a breadth-first routing routine, which shows how method preconditions and bodies can embed arbitrary computation.

**Example**

```python
import copy
from collections import deque

# ---------------- World model ----------------
EDGES = [("dock", "hall"), ("hall", "room-a"), ("hall", "room-b")]
NEIGHBORS = {}
for a, b in EDGES:
    NEIGHBORS.setdefault(a, set()).add(b)
    NEIGHBORS.setdefault(b, set()).add(a)


def initial_state():
    return {"at": "dock", "holding": None,
            "loc": {"p1": "room-a", "p2": "room-a"}}  # "robot" = carried


# ---------------- Primitive actions (preconditions + effects) ----------------
def move(s, frm, to):
    if s["at"] == frm and to in NEIGHBORS.get(frm, ()):
        s = copy.deepcopy(s)
        s["at"] = to
        return s
    return None


def pickup(s, p):
    if s["holding"] is None and s["loc"].get(p) == s["at"]:
        s = copy.deepcopy(s)
        s["holding"] = p
        s["loc"][p] = "robot"
        return s
    return None


def drop(s, p):
    if s["holding"] == p:
        s = copy.deepcopy(s)
        s["holding"] = None
        s["loc"][p] = s["at"]
        return s
    return None


ACTIONS = {"move": move, "pickup": pickup, "drop": drop}


# ---------------- Methods (task knowledge) ----------------
def shortest_path(src, dst):
    if src == dst:
        return [src]
    queue, seen = deque([[src]]), {src}
    while queue:
        path = queue.popleft()
        for n in sorted(NEIGHBORS.get(path[-1], ())):
            if n in seen:
                continue
            if n == dst:
                return path + [n]
            seen.add(n)
            queue.append(path + [n])
    return None


def m_go_to(s, dest):
    path = shortest_path(s["at"], dest)
    if path is None:
        return None
    return [("move", a, b) for a, b in zip(path, path[1:])]  # [] if already there


def m_deliver_done(s, p, dest):
    return [] if s["loc"].get(p) == dest else None


def m_deliver_carrying(s, p, dest):
    if s["holding"] == p:
        return [("go_to", dest), ("drop", p)]
    return None


def m_deliver_fetch(s, p, dest):
    where = s["loc"].get(p)
    if s["holding"] is None and where not in (None, dest, "robot"):
        return [("go_to", where), ("pickup", p), ("go_to", dest), ("drop", p)]
    return None


METHODS = {
    "go_to": [m_go_to],
    "deliver": [m_deliver_done, m_deliver_carrying, m_deliver_fetch],
}


# ---------------- Progression search with backtracking ----------------
def seek_plan(state, tasks, plan):
    if not tasks:
        return plan
    task, rest = tasks[0], tasks[1:]
    name, args = task[0], task[1:]
    if name in ACTIONS:
        new_state = ACTIONS[name](state, *args)
        if new_state is None:
            return None
        return seek_plan(new_state, rest, plan + [task])
    if name in METHODS:
        for method in METHODS[name]:
            subtasks = method(state, *args)
            if subtasks is None:
                continue
            result = seek_plan(state, subtasks + rest, plan)
            if result is not None:
                return result
        return None
    raise ValueError(f"unknown task: {name}")


# ---------------- Execution with monitoring and replanning ----------------
def run(state, tasks, disturbances):
    """disturbances: {step_number: fn(state) -> state}, applied after that step."""
    log = []
    plan = seek_plan(state, tasks, [])
    executed = 0
    while plan:
        step = plan.pop(0)
        state = ACTIONS[step[0]](state, *step[1:])
        executed += 1
        log.append(f"{executed}. {' '.join(map(str, step))}")
        if executed in disturbances:
            state = disturbances[executed](state)
            log.append(f"-- disturbance after step {executed}: replanning")
            plan = seek_plan(state, tasks, [])  # same mission, current state
    return state, log


if __name__ == "__main__":
    mission = [("deliver", "p1", "room-b"), ("deliver", "p2", "room-b")]

    print("--- Plan ---")
    plan = seek_plan(initial_state(), mission, [])
    for i, step in enumerate(plan, 1):
        print(f"{i}. {' '.join(map(str, step))}")

    def someone_moves_p2(s):
        s = copy.deepcopy(s)
        s["loc"]["p2"] = "hall"
        return s

    print("--- Execution with disturbance ---")
    _, log = run(initial_state(), mission, {6: someone_moves_p2})
    print("\n".join(log))
```

**Output**

```text
--- Plan ---
1. move dock hall
2. move hall room-a
3. pickup p1
4. move room-a hall
5. move hall room-b
6. drop p1
7. move room-b hall
8. move hall room-a
9. pickup p2
10. move room-a hall
11. move hall room-b
12. drop p2
--- Execution with disturbance ---
1. move dock hall
2. move hall room-a
3. pickup p1
4. move room-a hall
5. move hall room-b
6. drop p1
-- disturbance after step 6: replanning
7. move room-b hall
8. pickup p2
9. move hall room-b
10. drop p2
```

**Observations**

- The mission list is never rewritten. After the disturbance, the `m_deliver_done` method makes the completed delivery of `p1` decompose into nothing, and `m_deliver_fetch` re-derives the fetch of `p2` from its new location. **Idempotent task methods** make "replan from the same mission" a simple and robust repair strategy.
- The three methods for `deliver` are ordered by preference. Backtracking tries the next method when a decomposition fails.
- The routing logic lives in a method body. A PDDL action model cannot express a BFS inside an action, though a classical planner would discover equivalent routes through search.

### Planners and Tooling

| Category | Tool | Notes |
| --- | --- | --- |
| Classical | Fast Downward (including the LAMA configuration) | Widely used heuristic search planner. |
| Classical | FF, Metric-FF | Relaxed-plan heuristics, with numeric extensions in Metric-FF. |
| Temporal | POPF, OPTIC, TFD | Handle durative actions. POPF is the default planner in PlanSys2. |
| Numeric | ENHSP | Expressive numeric planning. |
| HTN | SHOP2, SHOP3 | Lisp, total-order progression with arbitrary computation in preconditions. |
| HTN | Pyhop, GTPyhop | Python, a SHOP-like progression style where tasks and methods are plain functions. GTPyhop also supports goals and multigoals. |
| HTN (HDDL) | PANDA framework | Parser and planners for HDDL, with heuristics based on task decomposition graphs. |
| HTN (HDDL) | Lilotane and other HDDL planners | SAT-based and other approaches, tested on standard HDDL benchmarks. |
| Validation | VAL | Validates PDDL plans against domains and problems. HDDL verification support varies by toolchain. [Unverified] |

The list of competitive HDDL planners changes with each competition cycle, so check current results before committing to one.

### Integration Patterns

#### Pattern 1: Shared Action Model

Define primitive operators once (in PDDL syntax) and reuse them in the HTN domain. Both planners and the runtime executor then agree on action names, parameters, preconditions, and effects. This also gives a single place to align the model with the real robot skills.

#### Pattern 2: HTN on Top, Classical Planner Below

The HTN layer decomposes the mission into *subgoals*. A leaf of the HTN is a call to a classical or temporal planner that solves a bounded subproblem such as "arm at pre-grasp pose" or "all tools stowed". This lets HTN methods fix the mission structure while the classical planner handles combinatorial detail that is awkward to write as methods.

#### Pattern 3: Classical Planner with HTN Guidance

Methods act as search control that prunes the action space. SHOP-style planners use this approach directly. Task insertion variants allow the planner to add helper actions that the recipes did not anticipate, which makes the model more forgiving of incomplete method libraries.

#### Pattern 4: Compilation

Some restricted classes of HTN problems (for example, tail-recursive ones) can be translated into classical planning problems so that classical heuristics apply. General HTN problems cannot be compiled this way without restrictions, since the expressive power differs.

#### Pattern 5: Planner as an Executive Service

The planner, a world model, and an executor run as separate services. A mission controller sets goals or tasks, requests a plan, hands the plan to the executor, and monitors the result.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="sans-serif" font-size="13">
<title>HTN and PDDL Integration Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">HTN and PDDL Integration Architecture (svg_diagram)</text>
<rect x="10" y="70" width="128" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="74" y="104" text-anchor="middle" font-weight="bold" fill="currentColor">Mission</text>
<text x="74" y="124" text-anchor="middle" font-size="11" fill="currentColor">goals and tasks</text>
<rect x="163" y="70" width="128" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="227" y="104" text-anchor="middle" font-weight="bold" fill="currentColor">HTN layer</text>
<text x="227" y="124" text-anchor="middle" font-size="11" fill="currentColor">methods, decomposition</text>
<rect x="316" y="70" width="128" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="104" text-anchor="middle" font-weight="bold" fill="currentColor">PDDL planner</text>
<text x="380" y="124" text-anchor="middle" font-size="11" fill="currentColor">classical / temporal</text>
<rect x="469" y="70" width="128" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="533" y="104" text-anchor="middle" font-weight="bold" fill="currentColor">Plan executor</text>
<text x="533" y="124" text-anchor="middle" font-size="11" fill="currentColor">dispatch, monitoring</text>
<rect x="622" y="70" width="128" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="686" y="104" text-anchor="middle" font-weight="bold" fill="currentColor">Skills</text>
<text x="686" y="124" text-anchor="middle" font-size="11" fill="currentColor">ROS 2 actions</text>
<line x1="138" y1="110" x2="163" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<line x1="291" y1="110" x2="316" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<line x1="444" y1="110" x2="469" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<line x1="597" y1="110" x2="622" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<rect x="163" y="210" width="587" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="456" y="240" text-anchor="middle" font-weight="bold" fill="currentColor">Symbolic world model (domain, problem, current state)</text>
<line x1="227" y1="210" x2="227" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<line x1="380" y1="210" x2="380" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<line x1="533" y1="210" x2="533" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<line x1="686" y1="150" x2="686" y2="210" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<text x="696" y="185" font-size="11" fill="currentColor">effects, perception</text>
<text x="390" y="285" text-anchor="middle" font-size="12" fill="currentColor">Planners read the state; skills and perception write it back; the executor compares expected and observed state.</text>
</svg>

#### Mapping Layers to Execution Structures

| Planning artifact | Typical runtime counterpart |
| --- | --- |
| HTN primitive task or PDDL action | A skill: a ROS 2 action server, a behavior tree leaf, or a state machine state. |
| HTN method with preconditions | Conceptually similar to a sequence guarded by a condition. A set of alternative methods resembles a fallback. The difference is that a planner searches over methods *before* execution, while a behavior tree evaluates them at run time without lookahead. |
| Plan (action sequence) | A dispatch queue for an executor, or a generated behavior tree or state machine. |
| Predicate in the world model | A grounded perception or state estimate, such as `robot-at` derived from localization and a region map. |

A **behavior tree** is a tree of control and leaf nodes that is ticked from the root and returns success, failure, or running. A **finite state machine** is a set of states with outcome-labeled transitions. Both can serve as the execution layer under a planner. Generating a behavior tree from a plan gives reactive execution with the planner's structure, while the planner is re-invoked only for failures the tree cannot handle locally.

### ROS 2 Integration with PlanSys2

PlanSys2 is a ROS 2 planning framework built around PDDL. Its architecture has four core services.

| Component | Role |
| --- | --- |
| Domain Expert | Maintains the PDDL domain: types, predicates, functions, and actions. |
| Problem Expert | Maintains the problem: instances, predicate and function values, and goals. Updates are checked against the domain. |
| Planner | Wraps a PDDL planner. POPF is the default, and others can be plugged in. |
| Executor | Runs a plan by coordinating action performers, checking requirements, and reporting results. |

Actions are implemented as lifecycle nodes derived from `ActionExecutorClient`, one per PDDL action (or a behavior-tree-based performer for actions that need richer logic). A user-written **mission controller** sets goals and starts execution. PlanSys2 supports classical and temporal PDDL. It does not consume HDDL, so an HTN layer integrates *above* it (Pattern 2), converting HTN decomposition results into goals in the problem expert.

**Example** (an action performer, sketched; method signatures vary by release)

```cpp
#include <chrono>
#include <memory>
#include "plansys2_executor/ActionExecutorClient.hpp"
#include "rclcpp/rclcpp.hpp"

using namespace std::chrono_literals;

class MoveAction : public plansys2::ActionExecutorClient
{
public:
  MoveAction() : plansys2::ActionExecutorClient("move", 500ms) {}

private:
  void do_work() override
  {
    if (progress_ < 1.0f) {
      progress_ += 0.1f;
      send_feedback(progress_, "move running");  // replace with a real navigation client
    } else {
      finish(true, 1.0f, "move completed");
    }
  }
  float progress_ = 0.0f;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<MoveAction>();
  node->set_parameter(rclcpp::Parameter("action_name", "move"));
  node->trigger_transition(lifecycle_msgs::msg::Transition::TRANSITION_CONFIGURE);
  rclcpp::spin(node->get_node_base_interface());
  rclcpp::shutdown();
  return 0;
}
```

**Example** (a mission controller that sets a goal and runs a plan, sketched)

```cpp
auto domain_expert  = std::make_shared<plansys2::DomainExpertClient>();
auto problem_expert = std::make_shared<plansys2::ProblemExpertClient>();
auto planner_client = std::make_shared<plansys2::PlannerClient>();
auto executor       = std::make_shared<plansys2::ExecutorClient>();

problem_expert->addInstance(plansys2::Instance{"robot1", "robot"});
problem_expert->addInstance(plansys2::Instance{"p1", "package"});
problem_expert->addPredicate(plansys2::Predicate("(robot_at robot1 dock)"));
problem_expert->addPredicate(plansys2::Predicate("(pkg_at p1 room_a)"));
problem_expert->setGoal(plansys2::Goal("(and (pkg_at p1 room_b))"));

auto plan = planner_client->getPlan(domain_expert->getDomain(),
                                    problem_expert->getProblem());
if (plan.has_value()) {
  executor->start_plan_execution(plan.value());
}
```

Operational commands (names are version-dependent):

```bash
# Start the planning stack with a domain file
ros2 launch plansys2_bringup plansys2_bringup_launch_monolithic.py \
  model_file:=/path/to/domain.pddl

# Inspect and drive the problem interactively
ros2 run plansys2_terminal plansys2_terminal
```

**Key Points (PlanSys2)**

- The Problem Expert is the symbolic world model. Keep it synchronized with perception by writing predicates when skills finish and when sensors change the situation.
- The action name in the domain, the performer node's `action_name`, and the launch configuration must match exactly.
- Separate plan creation from plan execution. A plan is a value that can be inspected, logged, validated, and re-created.
- Because PlanSys2 plans from PDDL, task structure that you want preserved (ordering of phases, mandatory sequences) must come from the HTN layer or be encoded as goals and constraints.

### Execution Monitoring and Replanning

```mermaid
flowchart TD
    A["Receive mission tasks"] --> B["Snapshot world state"]
    B --> C["Decompose and plan"]
    C -->|"plan found"| D["Dispatch next primitive action"]
    C -->|"no plan"| X["Report infeasible and escalate"]
    D --> E{"Observed effects match expected?"}
    E -->|"yes, steps remain"| D
    E -->|"yes, plan complete"| F["Mission done"]
    E -->|"no"| B
```

| Deviation | Typical response |
| --- | --- |
| Action failed with a recoverable cause | Retry the primitive locally, then replan if the retry budget is exhausted. |
| Action succeeded, but the world differs from expectation | Re-snapshot and replan from the current state, as in the Python example. |
| Precondition of an upcoming action no longer holds | Replan, optionally keeping a plan-repair step that reuses the unaffected suffix. |
| Goal or mission changed | Replace the task network and replan. |
| No plan exists | Report infeasibility with the failing task, and escalate to an operator or a fallback mission. |

**Key Points**

- **Plan validity** can be checked by simulating the symbolic effects step by step. Every step's preconditions must hold in the simulated state.
- Replanning from the original mission with *idempotent methods* (a completed task decomposes into nothing) is simpler than patching a plan.
- Replanning costs time, so bound replans per mission and define what the robot does while it waits for a new plan (hold position, stop actuators).
- Closed-world assumptions are a risk. A predicate that is merely *unobserved* is treated as false by most planners, so ground perception conservatively.

### Modeling Guidelines

| Guideline | Rationale |
| --- | --- |
| Make every primitive action correspond to an executable, testable skill | A plan is only as reliable as the skills it dispatches. |
| Keep action granularity coarse enough to monitor, fine enough to recover | Too coarse hides failures, too fine inflates plan length and replanning cost. |
| Order methods from most to least preferred | Backtracking tries methods in sequence, so ordering encodes preference. |
| Make method preconditions mutually exclusive where possible | Reduces backtracking and makes domain behavior predictable. |
| Guarantee progress in recursive methods | Prevents infinite decomposition. Use a decreasing measure, a visited set, or a bounded depth. |
| Prefer total-order methods unless concurrency is required | Total-order decomposition is simpler to author, analyze, and execute. |
| Keep goals in the problem and procedures in methods | Mixing the two makes the model hard to reuse across missions. |
| Encode safety conditions as preconditions or invariants, and also enforce them in the runtime layer | A plan model is an abstraction. Hard safety belongs in a layer that does not trust the plan. |
| Version the domain together with the skill library | Domain and skills drift apart silently otherwise. |

### Testing and Validation

- **Domain checks:** parse the domain and problem with the target planner's parser, and run a plan validator such as VAL for PDDL plans.
- **Method coverage tests:** for each compound task, assert that at least one method is applicable in each expected situation, and that none are applicable in situations where the task should be rejected.
- **Golden plans:** store plans for canonical missions and assert on regressions when the domain changes. Compare action sequences, not just plan length.
- **Property tests:** generate random valid initial states and assert that every returned plan is valid under the symbolic simulator.
- **Disturbance tests:** script world changes at each step of a plan and assert that replanning either completes the mission or reports infeasibility.
- **Scalability tests:** measure planning time as objects, locations, and mission length grow, and set a time budget that fits the executive's responsiveness requirements.
- **Model-to-skill conformance:** in simulation, execute each primitive skill and compare the effects it produces against the effects the domain declares.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Domain actions drift from the real skills | Valid plans fail at execution time | Test conformance in simulation and version both together. |
| Unbounded recursive methods | Non-terminating planning | Add progress measures or depth limits. |
| Treating unobserved facts as false | Wrong plans, repeated failures | Ground perception conservatively and handle unknown values explicitly. |
| Overly detailed methods that hard-code one scenario | Brittle domains, poor reuse | Parameterize tasks and keep scenario data in the problem. |
| Using HTN where the structure is unknown | Missing methods yield no plan | Use a classical planner or task insertion for under-specified parts. |
| Ignoring planning latency | Robot idles or acts on stale plans | Bound planning time and define a safe waiting behavior. |
| Relying on the plan for safety | Unsafe behavior if the model is wrong | Enforce safety in a layer beneath the planner. |
| Dispatching a plan without monitoring | Failures propagate silently | Compare expected and observed effects after each step. |
| Mismatched naming between domain and performers | Actions never start | Centralize action names and check them at startup. |

### Selection Guide

| Situation | Suggested approach |
| --- | --- |
| Structure of good plans is unknown, and the state space is combinatorial | Classical or temporal PDDL planning |
| The organization has reliable procedures, and plans must follow them | HTN planning with a shared action model |
| Mission structure is fixed but subproblems are open-ended | HTN on top, with PDDL planner calls at the leaves |
| Methods are incomplete and unforeseen helper actions are needed | Task insertion or a classical planner with HTN guidance |
| Strict real-time reaction to world changes | Keep the planner above a reactive layer such as behavior trees, and replan only on structural failure |
| Multi-robot concurrency and makespan matter | Temporal PDDL planning, optionally with an HTN layer assigning roles |
| Need for explanation to operators | HTN decomposition trees give an explicit "why" for each action |

**Conclusion**

PDDL and HTN planning address complementary aspects of robot task coordination. PDDL provides a declarative action model with mature planners and validators. HTN planning contributes human-authored task structure that prunes search and explains plans through decomposition. The most useful integrations share one primitive action model, place HTN decomposition above classical or temporal planning when subproblems are open-ended, and connect plans to skills through an executor that monitors effects against a symbolic world model. Reliable systems keep methods idempotent, guarantee progress in recursion, align the domain with the real skill library, and enforce safety below the planning layer.

**Related Topics**

- HDDL syntax details and HTN benchmark domains
- Task insertion HTN (TIHTN) and hybrid planning
- Temporal planning, concurrency, and scheduling in multi-robot settings
- PlanSys2 behavior-tree-based action performers
- ROSPlan and other plan-execution frameworks for ROS
- Plan repair versus replanning strategies
- Grounding perception into symbolic state
- Behavior trees and finite state machines as execution layers
- Planning under uncertainty and contingent planning
- Plan validation tools and domain debugging workflows