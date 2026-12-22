## Verification of Behavior Models


### Overview

A **behavior model** is an executable specification of how a robot or automation system decides what to do next. Common families are:

- **Finite State Machines (FSM)** and **Hierarchical State Machines (HSM)**: explicit modes with guarded transitions.
- **Behavior Trees (BT)**: a tree of control nodes (Sequence, Fallback, Parallel), decorators, conditions, and actions. Each control cycle ("tick") propagates from the root to the leaves, and every node returns `SUCCESS`, `FAILURE`, or `RUNNING`.
- **Task networks, plans, and Petri nets**: declarative or concurrent task structures.

**Verification** asks whether the model satisfies its requirements ("are we building the model right?"). **Validation** asks whether the requirements capture what is actually needed ("are we building the right model?"). **Testing** samples behaviors, while **formal verification** reasons about all behaviors of an abstraction.

Behavior models are good verification targets for three reasons:

- They are discrete and finite-branching, so model checking is feasible.
- They sit between perception and actuation, so a decision-logic bug can cause unsafe motion even when every low-level controller is correct.
- They change often (new missions, new fallbacks), so verification must be automatable and repeatable.

**Key Points**

- No single technique is sufficient. Practical assurance combines static checks, testing, model checking, probabilistic or statistical analysis, and runtime monitoring.
- Results hold for the *model and its assumptions about the environment*, not for the physical robot. Tool behavior varies by version and configuration.
- A verification result is only as strong as the specification. Writing precise, non-vacuous properties is half the work.

---

### Property Classes

| Class | Informal meaning | Robotics example | Typical formalism |
| --- | --- | --- | --- |
| Safety | Something bad never happens | Never drive while the gripper holds an unsecured load | LTL `G`, CTL `AG` |
| Liveness | Something good eventually happens | A requested pick is eventually completed | LTL `G(p -> F q)` |
| Reachability | A state can be reached | The "delivered" state is reachable | CTL `EF` |
| Recoverability | The system can always return to a safe state | From any state, "idle" stays reachable | CTL `AG EF` |
| Deadlock/livelock freedom | Progress is always possible | The tree never ticks forever without changing state | Model checker deadlock check, LTL |
| Real-time | Bounded reaction | Stop within 200 ms of an obstacle | MTL, STL, TCTL |
| Probabilistic | Likelihood bounds | Mission success probability at least 0.99 | PCTL, CSL |
| Consistency | Deterministic, well-formed model | No unreachable nodes, no reads of unset blackboard keys | Static analysis |

---

### Temporal Logic Specification

**Refresher: Linear Temporal Logic (LTL)** describes properties of infinite execution traces using the operators $\mathbf{G}$ (globally), $\mathbf{F}$ (eventually), $\mathbf{X}$ (next), $\mathbf{U}$ (until), and $\mathbf{W}$ (weak until). **Computation Tree Logic (CTL)** adds path quantifiers: $\mathbf{A}$ (all paths) and $\mathbf{E}$ (some path).

**Specification patterns for robotic missions**

- Absence (safety): $\mathbf{G}\,\neg(\text{gripper\_open} \wedge \text{arm\_fast})$
- Response: $\mathbf{G}\,(\text{pick\_request} \rightarrow \mathbf{F}\,\text{pick\_done})$
- Precedence: $\neg\,\text{grasp}\;\mathbf{W}\;\text{object\_detected}$
- Recurrence (patrol): $\mathbf{G}\,\mathbf{F}\,\text{at\_waypoint}_i$
- Stabilization: $\mathbf{F}\,\mathbf{G}\,\text{docked}$
- Recoverability (CTL): $\mathbf{AG}\,\mathbf{EF}\,\text{idle}$

**Timed and probabilistic extensions**

- Metric Temporal Logic (MTL) bounds the delay of a response:

$$\mathbf{G}\,\big(\text{obstacle} \rightarrow \mathbf{F}_{[0,\,0.2\,\text{s}]}\,\text{stopped}\big)$$

- Signal Temporal Logic (STL) adds real-valued predicates over signals, for example $\mathbf{G}_{[0,T]}\,(d(t) \ge d_{safe})$. Its quantitative *robustness* value measures how strongly a trace satisfies or violates a property.
- Probabilistic CTL (PCTL) bounds probabilities:

$$P_{\ge 0.99}\big[\,\mathbf{F}^{\le 120}\ \text{delivered}\,\big]$$

**Key Points**

- Check every property for **vacuity**. $\mathbf{G}(a \rightarrow \mathbf{F}\,b)$ holds trivially if $a$ is never true. Pair each implication with a witness query (for example CTL `EF a`) to confirm the antecedent is reachable.
- Liveness properties usually need **fairness or environment assumptions**. An environment that holds an obstacle in view forever can legitimately starve any mission.

---

### Formal Semantics of Behavior Models

Verification starts by mapping the behavior model onto a **transition system** (Kripke structure):

$$M = (S,\ S_0,\ \rightarrow,\ AP,\ L)$$

where $S$ is the set of states, $S_0 \subseteq S$ the initial states, $\rightarrow \subseteq S \times S$ the transition relation, $AP$ the atomic propositions, and $L : S \rightarrow 2^{AP}$ the labeling function.

| Behavior model | State $s \in S$ | One transition |
| --- | --- | --- |
| FSM / HSM | Active state(s) + variable valuation | One event or guard firing |
| Behavior tree | Blackboard valuation + per-node memory (running child index, retry counters, timers) | One full tick, root to leaves |
| Petri net | Marking | One transition firing |

**Behavior tree tick semantics.** Child statuses are evaluated left to right.

$$\sigma_{\text{Sequence}}(c_1,\dots,c_n)=\begin{cases} s_i & \text{for the minimal } i \text{ with } s_i \neq \text{SUCCESS}\\ \text{SUCCESS} & \text{if all } s_i = \text{SUCCESS}\end{cases}$$

A Fallback is the dual: it returns the first status that is not `FAILURE`. Reactive variants re-evaluate earlier children on every tick, while "memory" variants resume at the `RUNNING` child. This distinction changes the transition relation and therefore the verification result.

**Abstraction rules**

- **Action nodes** become nondeterministic: each tick may return `RUNNING`, `SUCCESS`, or `FAILURE`, constrained by what the real action server can do.
- **Sensor conditions** become free (nondeterministic) Boolean inputs, optionally constrained by environment assumptions.
- **Continuous quantities** (battery, distance) are discretized into predicates such as `battery_low` or `obstacle_near`.
- **Time** is either abstracted to tick counts or modeled with clocks (timed automata).

The size of the state space is bounded by the product of the variable domains $D_v$:

$$|S| \le \prod_{v \in V} |D_v|$$

This is why abstraction and compositional reasoning matter: the bound grows exponentially with the number of variables.

---

### Technique Landscape

| Technique | Establishes | Strength | Limitation | Example tools |
| --- | --- | --- | --- | --- |
| Static analysis / linting | Well-formedness | Fast, no environment model | Cannot check semantics | Custom linters, HAROS for ROS code [Unverified: current maintenance status] |
| Unit and property-based tests | Behavior on sampled inputs | Easy, runs on real code | Not exhaustive | pytest, Hypothesis, py_trees |
| Simulation regression | Behavior in scenarios | Realistic dynamics | Coverage depends on scenarios | Gazebo, Isaac Sim, CARLA |
| Explicit/symbolic model checking | All traces of the abstraction | Counterexamples | State explosion, abstraction gap | SPIN, NuSMV/nuXmv, mCRL2, TLA+/TLC |
| Timed model checking | Timing properties | Clocks, TCTL | Limited data complexity | UPPAAL |
| Probabilistic model checking | Probability and expected reward | Quantified guarantees | Needs probability estimates | PRISM, Storm |
| Statistical model checking | Probability estimates with confidence | Scales to simulators | Rare events are expensive | Custom Monte Carlo, UPPAAL SMC |
| Theorem proving | Unbounded or parametric claims | Strongest guarantees | High effort | Coq, Isabelle, Event-B/Rodin, Dafny |
| Runtime verification | Properties on actual executions | Catches model-reality gap | Detects only after the fact | Custom monitors, ROSMonitoring [Unverified: current maintenance status] |

---

### Static Analysis and Linting

Structural checks are cheap and catch many defects before any formal tool runs.

**Checklist for behavior trees**

- Undefined `SubTree` references or unknown node types.
- Decorators without exactly one child.
- Unbounded retry or repeat (`num_attempts="-1"` or `num_cycles="-1"`) without a guarding timeout.
- Dead branches: a Sequence child after an always-failing node, or a Fallback child after an always-succeeding node.
- Blackboard keys read before any node writes them.
- Long-running actions without a `Timeout` decorator or a halt handler.
- Blocking calls inside a node's tick (breaks the bounded-tick assumption).

**Example: lint a BehaviorTree.CPP XML file**

Node names follow BehaviorTree.CPP v4 conventions and may differ across versions.

```python
import sys
import xml.etree.ElementTree as ET

SEQUENCES = {"Sequence", "ReactiveSequence", "SequenceWithMemory"}
FALLBACKS = {"Fallback", "ReactiveFallback"}
DECORATORS = {"Inverter", "ForceSuccess", "ForceFailure", "Repeat",
              "RetryUntilSuccessful", "Timeout", "Delay", "KeepRunningUntilFailure"}
UNBOUNDED = {"RetryUntilSuccessful": "num_attempts", "Repeat": "num_cycles"}


def lint(path):
    root = ET.parse(path).getroot()
    defined = {bt.get("ID") for bt in root.iter("BehaviorTree")}
    issues = []

    def walk(node, trail):
        tag, kids = node.tag, list(node)
        where = "/".join(trail + [tag])

        if tag == "SubTree" and node.get("ID") not in defined:
            issues.append((where, f"undefined SubTree '{node.get('ID')}'"))
        if tag in DECORATORS and len(kids) != 1:
            issues.append((where, f"decorator has {len(kids)} children, expected 1"))
        if tag in UNBOUNDED and node.get(UNBOUNDED[tag]) == "-1":
            issues.append((where, "unbounded loop; add a Timeout or a finite bound"))
        if tag in SEQUENCES:
            for i, c in enumerate(kids[:-1]):
                if c.tag == "AlwaysFailure":
                    issues.append((where, f"children after index {i} are unreachable"))
        if tag in FALLBACKS:
            for i, c in enumerate(kids[:-1]):
                if c.tag == "AlwaysSuccess":
                    issues.append((where, f"children after index {i} are unreachable"))
        for c in kids:
            walk(c, trail + [tag])

    for bt in root.iter("BehaviorTree"):
        for child in bt:
            walk(child, [bt.get("ID", "?")])
    return issues


if __name__ == "__main__":
    problems = lint(sys.argv[1])
    for loc, msg in problems:
        print(f"{loc}: {msg}")
    sys.exit(1 if problems else 0)
```

Run the linter as the first gate of a CI pipeline. Its non-zero exit code fails the build.

---

### Model Checking

**Refresher: model checking** exhaustively explores the reachable states of a finite transition system and either proves that a temporal property holds or returns a **counterexample trace**. *Explicit-state* checkers (SPIN) enumerate states, *symbolic* checkers (NuSMV, nuXmv) use BDDs or SAT/SMT, and *bounded model checking (BMC)* searches for violations up to depth $k$.

**Example: mobile manipulator mode logic in NuSMV/nuXmv**

The environment inputs (`estop_btn`, `obstacle`, `battery_low`) are modeled as free state variables, and the action outcomes (`at_goal`, `grasped`) are nondeterministic.

```smv
MODULE main
VAR
  state       : {idle, navigate, grasp, charge, estop};
  estop_btn   : boolean;
  obstacle    : boolean;
  battery_low : boolean;
  at_goal     : boolean;
  grasped     : boolean;

ASSIGN
  init(state)       := idle;
  init(estop_btn)   := FALSE;
  init(obstacle)    := FALSE;
  init(battery_low) := FALSE;
  init(at_goal)     := FALSE;
  init(grasped)     := FALSE;

  -- Environment: unconstrained inputs
  next(estop_btn) := {TRUE, FALSE};
  next(obstacle)  := {TRUE, FALSE};
  next(battery_low) := case
      state = charge : FALSE;          -- charging clears the flag
      TRUE           : {TRUE, FALSE};
  esac;

  -- Action outcomes: nondeterministic while the action is active
  next(at_goal) := case
      state = navigate : {TRUE, FALSE};
      TRUE             : FALSE;
  esac;
  next(grasped) := case
      state = grasp : {TRUE, FALSE};
      TRUE          : FALSE;
  esac;

  -- Decision logic (version 1): priorities are top to bottom
  next(state) := case
      estop_btn                         : estop;
      state = estop                     : idle;     -- reached only if !estop_btn
      battery_low & state != charge     : charge;
      state = charge & !battery_low     : idle;
      state = idle                      : navigate;
      state = navigate & obstacle       : idle;
      state = navigate & at_goal        : grasp;
      state = grasp & grasped           : idle;
      TRUE                              : state;
  esac;

-- P1 (holds): the emergency stop always takes priority
LTLSPEC G (estop_btn -> X (state = estop))
-- P2 (holds): an obstacle during navigation never leads to a grasp
LTLSPEC G ((obstacle & state = navigate) -> X (state != grasp))
-- P3 (fails in version 1): never drive to the charger while holding a grasp
LTLSPEC G !(state = charge & grasped)
-- P4 (holds): emergency-stop recovery goes only through idle
LTLSPEC G (state = estop -> X (state = estop | state = idle))
-- P5 (CTL, holds): idle is always reachable (recoverability)
SPEC AG EF (state = idle)
```

Run it in batch mode with `nuXmv model.smv` (or `NuSMV model.smv`). In interactive mode, use `go` followed by `check_ltlspec`. For BMC, use `check_ltlspec_bmc -k <bound>`. Command names and flags vary by version.

**Output** (abridged and reformatted counterexample for P3; the real output format varies by tool version)

| Step | state | at_goal | battery_low | grasped |
| --- | --- | --- | --- | --- |
| 0 | idle | F | F | F |
| 1 | navigate | F | F | F |
| 2 | navigate | T | F | F |
| 3 | grasp | F | T | F |
| 4 | charge | F | T | T |

The `battery_low` event preempts the grasp action at step 3. The grasp outcome is still "in flight", so the robot enters the `charge` mode while holding a grasp. This is a priority-ordering defect in the decision logic that is easy to miss in testing, because it requires a specific interleaving.

**Fix (version 2):** forbid battery preemption while grasping.

```smv
      battery_low & state != charge & state != grasp : charge;
```

After the change, P3 holds. P1, P2, P4, and P5 must be re-checked, because any modification invalidates earlier verdicts. This regression discipline is why the model check belongs in CI.

**Key Points**

- Counterexamples are the most valuable output. Convert each one into a regression test.
- The same priority-ordering question appears in behavior trees as the *order of children* and as *reactive vs. memory control nodes*.
- Model checking proves properties of the abstraction. If the abstraction under-approximates the real action outcomes, the proof does not transfer.

---

### Timed Verification

**Refresher: timed automata** extend finite automata with real-valued clocks:

$$A = (L,\ l_0,\ C,\ \Sigma,\ E,\ I)$$

where $L$ is the set of locations, $l_0$ the initial location, $C$ the clocks, $\Sigma$ the actions, $E$ the edges (with guards and clock resets), and $I$ the location invariants. Invariants force the system to leave a location in time, which is how deadlines are expressed.

**Modeling pattern in UPPAAL** (conceptual description)

- A `Robot` template with locations `Idle`, `Navigating` (invariant `x <= 30`), `Grasping` (invariant `y <= 5`), `Stopped`, and `Done`.
- A clock `y` reset on entering `Grasping`, so the grasp deadline is enforced by the invariant.
- An `Environment` template that nondeterministically raises `obstacle` and `estop` events.
- The 200 ms reaction deadline is modeled with a clock `r` reset on the obstacle event and an invariant `r <= 200` (in a chosen time unit) on the location where the robot has not yet stopped.

**Queries (UPPAAL TCTL subset)**



```
A[] not deadlock
A[] (Robot.Grasping imply y <= 5)
E<>  Robot.Done
Robot.Navigating --> Robot.Done
A[] (Environment.ObstacleSeen imply r <= 200)
```

`A[]` means "for all paths, always", `E<>` means "there exists a path where eventually", and `p --> q` means "leads to". The leads-to query only holds if the model forces progress through invariants or fairness. UPPAAL's query language is a restricted subset of TCTL, so nested properties may need to be rewritten as observer automata.

---

### Probabilistic Verification

**Refresher: Discrete-Time Markov Chains (DTMC)** are transition systems whose transitions carry probabilities summing to 1 per state. Probabilistic model checkers compute exact probabilities and expected rewards for PCTL queries, which suits behaviors with retries, noisy sensing, and stochastic action success.

**Example: grasp with up to 3 attempts in PRISM**



```
dtmc

const double p_succ = 0.8;
const int MAX_TRIES = 3;

module grasp
  s : [0..2] init 0;           // 0 = trying, 1 = success, 2 = failed
  n : [0..MAX_TRIES] init 0;   // failed attempts so far

  [] s=0 & n<MAX_TRIES  -> p_succ : (s'=1) + (1-p_succ) : (n'=n+1);
  [] s=0 & n=MAX_TRIES  -> 1 : (s'=2);
  [] s=1 -> 1 : (s'=1);
  [] s=2 -> 1 : (s'=2);
endmodule

label "success" = (s=1);
rewards "attempts"
  s=0 & n<MAX_TRIES : 1;
endrewards
```

**Queries**



```
P=? [ F "success" ]
P>=0.99 [ F "success" ]
R{"attempts"}=? [ F (s=1 | s=2) ]
```

For $k$ independent attempts with per-attempt success probability $p$:

$$P_{\text{succ}} = 1 - (1-p)^k$$

With $p = 0.8$ and $k = 3$, $P_{\text{succ}} = 1 - 0.2^3 = 0.992$, so the first query returns 0.992 and the second holds. To reach a target $\theta$, the required number of retries is:

$$k \ge \frac{\ln(1-\theta)}{\ln(1-p)}$$

For $\theta = 0.999$ and $p = 0.8$, $k \ge 4.29$, so 5 attempts are needed.

**Key Points**

- The probability $p$ must come from data (field logs, benchmark runs). The verified guarantee is conditional on that estimate. Use confidence intervals or parametric analysis for sensitivity.
- Independence of retries is an assumption. Correlated failures (for example a persistently occluded object) invalidate the formula.

---

### Statistical Model Checking and Simulation-Based Verification

When the system is too large for exhaustive analysis (for example a full simulator in the loop), estimate the probability of satisfying a property by sampling runs. By the Chernoff–Hoeffding bound, the number of runs $N$ needed so that the estimate $\hat{p}$ satisfies $P(|\hat{p} - p| > \varepsilon) \le \delta$ is:

$$N \ge \frac{\ln(2/\delta)}{2\varepsilon^{2}}$$

For $\varepsilon = 0.01$ and $\delta = 0.05$, $N = 18{,}445$ runs.

```python
import math
import random


def n_samples(eps: float, delta: float) -> int:
    return math.ceil(math.log(2.0 / delta) / (2.0 * eps ** 2))


def episode(rng: random.Random, p_grasp=0.8, p_obstacle=0.05,
            p_replan_ok=0.9, max_retries=3, nav_steps=50) -> bool:
    """Abstract stochastic mission: navigate with replanning, then grasp with retries."""
    for _ in range(nav_steps):
        if rng.random() < p_obstacle and rng.random() > p_replan_ok:
            return False                      # replanning failed
    return any(rng.random() < p_grasp for _ in range(max_retries))


def estimate(eps=0.01, delta=0.05, seed=1234):
    rng = random.Random(seed)                 # fixed seed: reproducible CI result
    n = n_samples(eps, delta)
    hits = sum(episode(rng) for _ in range(n))
    return hits / n, n


if __name__ == "__main__":
    p_hat, n = estimate()
    print(f"P(success) ~ {p_hat:.3f} from {n} runs "
          f"(within 0.01 with 95% confidence)")
```

The analytic value for this abstract model is $0.995^{50} \times 0.992 \approx 0.772$, so the printed estimate should land close to 0.77.

**Key Points**

- Hoeffding-style bounds are distribution-free but conservative. Sequential tests (for example SPRT) can need fewer runs when the true probability is far from the threshold.
- Rare-event properties (failure probability around $10^{-6}$) need importance sampling or splitting. Naive sampling is impractical.
- Always record seeds, simulator version, and scenario parameters so results are reproducible.

---

### Testing Behavior Models

**Unit tests for behavior tree logic (py_trees).** The API shown follows py_trees 2.x and may differ in other versions.

```python
import py_trees
import pytest
from py_trees.common import Access, Status


class BatteryLow(py_trees.behaviour.Behaviour):
    def __init__(self, name="BatteryLow"):
        super().__init__(name)
        self.bb = self.attach_blackboard_client(name=name)
        self.bb.register_key(key="battery", access=Access.READ)

    def update(self):
        return Status.SUCCESS if self.bb.battery < 0.2 else Status.FAILURE


class Stub(py_trees.behaviour.Behaviour):
    def __init__(self, name, result):
        super().__init__(name)
        self.result = result
        self.ticks = 0

    def update(self):
        self.ticks += 1
        return self.result


@pytest.fixture(autouse=True)
def clean_blackboard():
    py_trees.blackboard.Blackboard.clear()
    yield
    py_trees.blackboard.Blackboard.clear()


def build():
    charge = Stub("GoCharge", Status.RUNNING)
    mission = Stub("Mission", Status.RUNNING)
    root = py_trees.composites.Selector(
        name="Root", memory=False,
        children=[
            py_trees.composites.Sequence(
                name="LowBatteryBranch", memory=False,
                children=[BatteryLow(), charge]),
            mission,
        ],
    )
    tree = py_trees.trees.BehaviourTree(root)
    tree.setup(timeout=5)
    return tree, charge, mission


def set_battery(value):
    writer = py_trees.blackboard.Client(name="test_writer")
    writer.register_key(key="battery", access=Access.WRITE)
    writer.battery = value


def test_low_battery_preempts_mission():
    set_battery(0.1)
    tree, charge, mission = build()
    tree.tick()
    assert charge.ticks == 1 and mission.ticks == 0


def test_normal_battery_runs_mission():
    set_battery(0.9)
    tree, charge, mission = build()
    tree.tick()
    assert mission.ticks == 1 and charge.ticks == 0
```

**Property-based testing of an FSM (Hypothesis).** Invariants are checked over randomly generated event sequences, with automatic shrinking of failing inputs.

```python
from enum import Enum, auto
from hypothesis import given, strategies as st


class S(Enum):
    IDLE = auto(); NAVIGATE = auto(); GRASP = auto(); CHARGE = auto(); ESTOP = auto()


class Ev(Enum):
    START = auto(); AT_GOAL = auto(); OBSTACLE = auto(); GRASPED = auto()
    BATTERY_LOW = auto(); CHARGED = auto(); ESTOP_ON = auto(); ESTOP_OFF = auto()


TABLE = {
    (S.IDLE, Ev.START): S.NAVIGATE,
    (S.NAVIGATE, Ev.AT_GOAL): S.GRASP,
    (S.NAVIGATE, Ev.OBSTACLE): S.IDLE,
    (S.GRASP, Ev.GRASPED): S.IDLE,
    (S.IDLE, Ev.BATTERY_LOW): S.CHARGE,
    (S.NAVIGATE, Ev.BATTERY_LOW): S.CHARGE,
    (S.CHARGE, Ev.CHARGED): S.IDLE,
    (S.ESTOP, Ev.ESTOP_OFF): S.IDLE,
}


def step(state: S, ev: Ev) -> S:
    if ev is Ev.ESTOP_ON:
        return S.ESTOP                      # highest priority
    return TABLE.get((state, ev), state)    # unlisted events are ignored


events = st.lists(st.sampled_from(list(Ev)), max_size=200)


@given(events)
def test_estop_always_wins(seq):
    state = S.IDLE
    for ev in seq:
        state = step(state, ev)
        if ev is Ev.ESTOP_ON:
            assert state is S.ESTOP


@given(events)
def test_never_charge_while_grasping(seq):
    state = S.IDLE
    for ev in seq:
        prev, state = state, step(state, ev)
        assert not (prev is S.GRASP and state is S.CHARGE)


@given(events)
def test_estop_exits_only_to_idle(seq):
    state = S.IDLE
    for ev in seq:
        prev, state = state, step(state, ev)
        if prev is S.ESTOP and state is not S.ESTOP:
            assert state is S.IDLE
```

**Coverage criteria for behavior models**

- **Node coverage:** every BT node or FSM state is executed.
- **Branch/decision coverage:** every Fallback child is both entered and bypassed; every guard is both true and false.
- **Transition coverage:** every FSM transition is taken.
- **Scenario coverage:** combinations of environment conditions (obstacle, low battery, sensor dropout) in simulation.
- **Mutation score:** inject faults into the model (swap child order, flip a guard, drop a decorator) and check that the test suite detects them. For Python, `mutmut` can drive this.

**Other practices**

- *Metamorphic testing*: relate runs without needing an oracle (for example, adding an irrelevant obstacle far away should not change the mission outcome).
- *Fault injection*: force action failures, sensor timeouts, and message drops to exercise fallback branches.
- *Hardware-in-the-loop* runs close the gap between simulation and the real timing of the stack.

---

### Runtime Verification

**Refresher: runtime verification (RV)** checks the actual execution trace against a property using a **monitor**. Because a finite prefix of an infinite trace may not decide the property, monitors often use three-valued semantics (true, false, inconclusive). RV is the safety net for everything the offline abstraction missed.

**Monitored property** (response with a deadline):

$$\mathbf{G}\,\big(d_{\min} < 0.3 \rightarrow \mathbf{F}_{[0,\,0.2\,\text{s}]}\ |v| \le 0.05\big)$$

```python
from dataclasses import dataclass
from typing import Optional


@dataclass
class ResponseMonitor:
    """Monitors G( d_min < d_th -> F[0, horizon] |v| <= v_stop )."""
    d_th: float = 0.30
    v_stop: float = 0.05
    horizon: float = 0.20
    deadline: Optional[float] = None
    violated: bool = False

    def on_scan(self, t: float, d_min: float) -> None:
        if d_min < self.d_th and self.deadline is None:
            self.deadline = t + self.horizon      # open a response obligation

    def on_cmd(self, t: float, v: float) -> None:
        if abs(v) <= self.v_stop:
            self.deadline = None                  # obligation discharged

    def tick(self, t: float) -> bool:
        if self.deadline is not None and t > self.deadline:
            self.violated = True
        return not self.violated
```

**ROS 2 wrapper**

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist


class SafetyMonitorNode(Node):
    def __init__(self):
        super().__init__("safety_monitor")
        self.mon = ResponseMonitor()
        self._reported = False
        self.create_subscription(LaserScan, "scan", self.on_scan, 10)
        self.create_subscription(Twist, "cmd_vel", self.on_cmd, 10)
        self.create_timer(0.05, self.on_timer)

    def now(self) -> float:
        return self.get_clock().now().nanoseconds * 1e-9

    def on_scan(self, msg: LaserScan):
        valid = [r for r in msg.ranges if msg.range_min <= r <= msg.range_max]
        if valid:
            self.mon.on_scan(self.now(), min(valid))

    def on_cmd(self, msg: Twist):
        self.mon.on_cmd(self.now(), msg.linear.x)

    def on_timer(self):
        if not self.mon.tick(self.now()) and not self._reported:
            self._reported = True
            self.get_logger().error("Violation: no stop command within deadline")
            # Hook: publish a safety event that triggers a safe-stop behavior


def main():
    rclpy.init()
    rclpy.spin(SafetyMonitorNode())


if __name__ == "__main__":
    main()
```

**Key Points**

- Run monitors in a separate process or node from the behavior executor, so a hang in the decision logic does not also disable the monitor.
- A monitor verdict should trigger a defined **safe-state behavior**, not just a log line.
- Use the same property text for offline model checking and for the monitor. This keeps the specification single-sourced.

---

### Behavior-Tree-Specific Concerns

- **Tick boundedness:** every node must return within bounded time. Long actions must use the asynchronous `RUNNING` pattern, never block the tick.
- **Preemption and halting:** when a higher-priority branch interrupts a `RUNNING` action, the action must be halted cleanly (for example `onHalted` in a stateful action node, version-dependent). Verify that halting leaves hardware in a safe state.
- **Reactive vs. memory semantics:** a reactive Sequence re-checks its conditions every tick, while a memory Sequence does not. A safety condition placed in a memory Sequence is not re-evaluated while a later child runs, which is a frequent source of safety defects.
- **Blackboard data-flow:** each key must be written before it is read on every path, and concurrent writers in a Parallel node should be flagged.
- **Retry and repeat bounds:** loops must have a finite bound or a timeout to avoid livelock.
- **Determinism:** with identical blackboard state and identical child results, a tick must produce the same status. Hidden state (random numbers, wall-clock reads) should be explicit inputs to the model.

Research tools exist that translate BTs (for example py_trees-based trees) into model-checker input such as nuXmv, for example BehaVerify [Unverified: feature coverage and maintenance status]. A hand-written translation per control-node type is also straightforward: one module per node, with the tick modeled as a synchronous composition.

---

### Compositional Reasoning and Scalability

**Techniques against state explosion**

- **Abstraction:** drop irrelevant variables; discretize continuous values into predicates.
- **Counterexample-Guided Abstraction Refinement (CEGAR):** start coarse, refine only when a counterexample is spurious.
- **Symmetry and partial-order reduction:** exploit identical robots or independent interleavings.
- **Slicing:** remove behavior that cannot influence the property.
- **Assume–guarantee reasoning:** verify components separately against contracts. A contract $\langle A \rangle\, M\, \langle G \rangle$ states that component $M$ guarantees $G$ whenever its environment satisfies assumption $A$. Composition is sound only if each component's assumptions are discharged by the guarantees of the others.
- **Bounded model checking:** gives fast bug-finding up to depth $k$ but is not a proof unless $k$ reaches the completeness threshold.

**Environment modeling.** An overly permissive environment produces spurious counterexamples. An overly restrictive environment gives unsound proofs. Document every assumption (sensor latency, maximum obstacle rate, action server guarantees) as a checkable constraint, and monitor those assumptions at runtime.

---

### Verification Workflow and Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="100%" role="img" aria-labelledby="vl-title">
<title id="vl-title">Verification Loop for Behavior Models (svg_diagram)</title>
<text x="450" y="18" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Verification Loop (svg_diagram)</text>
<rect x="20" y="40" width="170" height="60" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="105" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Requirements</text>
<rect x="270" y="40" width="170" height="60" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="355" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Temporal-logic</text>
<text x="355" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">properties</text>
<rect x="20" y="200" width="170" height="60" rx="8" fill="#fff4e0" stroke="#333333" />
<text x="105" y="228" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Behavior model</text>
<text x="105" y="245" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">(BT / FSM)</text>
<rect x="270" y="200" width="170" height="60" rx="8" fill="#fff4e0" stroke="#333333" />
<text x="355" y="228" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Formal model</text>
<text x="355" y="245" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">(transition system)</text>
<rect x="520" y="115" width="150" height="70" rx="8" fill="#f0e8ff" stroke="#333333" />
<text x="595" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Model checker</text>
<text x="595" y="163" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">+ simulation</text>
<rect x="730" y="40" width="150" height="70" rx="8" fill="#e6f6e6" stroke="#333333" />
<text x="805" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Property holds:</text>
<text x="805" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">deploy + monitors</text>
<rect x="730" y="190" width="150" height="70" rx="8" fill="#fde8e8" stroke="#333333" />
<text x="805" y="218" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Counterexample:</text>
<text x="805" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">fix model or spec</text>
<line x1="190" y1="70" x2="268" y2="70" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="190" y1="230" x2="268" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="440" y1="75" x2="518" y2="135" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="440" y1="225" x2="518" y2="168" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="670" y1="135" x2="728" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="670" y1="168" x2="728" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<path d="M805,260 L805,305 L105,305 L105,262" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<text x="455" y="321" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">refine and re-verify</text>
</svg>

**Continuous-integration pipeline**

```mermaid
flowchart LR
    A["Commit: BT or FSM change"] --> B["Static lint"]
    B --> C["Unit and property tests"]
    C --> D["Export to formal model"]
    D --> E["Model checking"]
    E -->|"counterexample"| X["Fail build and attach trace"]
    E -->|"holds"| F["Simulation regression"]
    F --> G["Statistical checks"]
    G --> H["Deploy with runtime monitors"]
    X --> A
```

---

### Worked Requirement Catalog

Example traceability for a mobile manipulator, from requirement to formal property to technique:

| ID | Requirement | Formal property | Technique |
| --- | --- | --- | --- |
| R1 | Emergency stop dominates every other behavior | $\mathbf{G}(\text{estop} \rightarrow \mathbf{X}\,\text{stopped})$ | Model checking + runtime monitor |
| R2 | Never drive to the charger while holding a grasp | $\mathbf{G}\,\neg(\text{charge} \wedge \text{grasped})$ | Model checking |
| R3 | Stop within 200 ms of an obstacle | $\mathbf{G}(\text{obstacle} \rightarrow \mathbf{F}_{[0,0.2]}\text{stopped})$ | UPPAAL + runtime monitor |
| R4 | Mission succeeds with probability at least 0.99 | $P_{\ge 0.99}[\mathbf{F}\,\text{delivered}]$ | PRISM / statistical model checking |
| R5 | No unbounded retry loops | Structural rule | Static lint |
| R6 | Robot can always return to idle | $\mathbf{AG}\,\mathbf{EF}\,\text{idle}$ | Model checking |
| R7 | Every blackboard read has a prior write | Data-flow rule | Static analysis |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Vacuous properties | A "proved" property that never constrains anything | Witness queries; check that antecedents are reachable |
| Over-constrained environment | Unsound proofs | Document assumptions; monitor them at runtime |
| Under-constrained environment | Spurious counterexamples, ignored results | Add justified assumptions; review with domain experts |
| Abstraction gap | Verified model differs from deployed code | Generate the model from the same source; add conformance tests |
| Ignoring `RUNNING` semantics | Missed preemption and halting bugs | Model all three statuses nondeterministically |
| Tick-rate dependence | Timing proofs fail on real hardware | Model tick period and latency explicitly; measure worst-case execution time |
| Stale verdicts | Model edited after verification | Re-run the full pipeline on every change |
| Simulation overfitting | Passing only in curated scenarios | Randomized and adversarial scenario generation; scenario coverage metrics |
| Unestimated probabilities | Probabilistic guarantees without a data basis | Estimate from logs; report confidence intervals |

---

### Standards and Assurance Context

Verification evidence typically feeds a **safety case**, a structured argument (often in Goal Structuring Notation) that the system is acceptably safe. Relevant standards include ISO 10218 (industrial robots), ISO 13482 (personal care robots), ISO 13849-1 (safety-related control systems), IEC 61508 (functional safety), ISO 26262 (automotive), and UL 4600 (autonomous products). Required rigor and evidence types depend on the applicable standard and safety integrity level, so consult the current edition for the exact obligations.

---

### Conclusion

Verifying a behavior model means turning requirements into precise temporal properties, mapping the model to a transition system with an explicit environment, and applying layered techniques. Static linting catches structural defects, tests and simulations sample realistic behavior, model checking exhaustively covers the abstraction, probabilistic and statistical methods quantify uncertainty, and runtime monitors guard the gap between model and reality. Counterexamples become regression tests, and the whole pipeline runs automatically on every model change.

**Next Steps**

- Translate an existing behavior tree into a nuXmv or UPPAAL model and check recoverability and priority properties.
- Add STL monitors with quantitative robustness for continuous safety margins.
- Explore assume–guarantee contracts for multi-robot or multi-component behavior models.
- Build a scenario-generation framework with coverage metrics for simulation regression.

**Related Topics**

- Behavior Tree Design Patterns
- Hierarchical State Machines and Statecharts
- Temporal Logic Specification Patterns
- Probabilistic Model Checking with PRISM and Storm
- Runtime Monitoring and Safe-State Fallbacks
- Simulation-Based Testing and Scenario Generation
- Safety Cases and Functional Safety Standards
- Hybrid Systems Verification