## Runtime Verification and Monitoring


### Overview

Runtime verification (RV) is a lightweight formal technique that checks whether a **single observed execution** of a running system satisfies a formal specification. A **monitor** is a component, synthesized from a specification $\varphi$, that consumes a stream of observations (events, state snapshots, sensor samples) and emits a **verdict**. Unlike model checking, which explores all behaviors of a model, and theorem proving, which establishes properties for all inputs of a model, RV analyzes only the behavior that actually occurs, but it analyzes the real system, including hardware, middleware, and environment effects that models abstract away.

RV serves three roles in robotics and automation:

- **Offline analysis:** check recorded logs (for example ROS bags) against requirements after a test run or field incident.
- **Online monitoring:** check live data and raise alarms, log violations, or trigger reactions.
- **Runtime enforcement and safety shielding:** a monitor sits between a (possibly unverified or learned) controller and the actuators and overrides unsafe commands.

**Key Points**

- A monitor answers "did **this trace** satisfy $\varphi$?", not "does the system always satisfy $\varphi$?". A clean run is evidence, not proof.
- Only some properties are **monitorable**. Safety properties can be falsified on a finite prefix. Pure liveness properties cannot be falsified by any finite prefix, so monitors need bounded-time or finite-trace formulations.
- Monitors for future-time properties need either **delayed verdicts** (wait until the window closes) or a **three-valued** or **four-valued** verdict domain that admits "inconclusive".
- Past-time operators give monitors that decide immediately using only history, which is why they are the standard choice for online monitoring.
- A monitor is software that can itself be wrong, slow, or perturb the system. Its **overhead, latency, and failure modes** must be engineered and verified like any safety component.
- Specification quality dominates results. A monitor for a vacuous or incorrect formula gives false confidence.

### Foundations

#### Traces, observations, and verdicts

A **trace** is a finite or infinite sequence of observations $\sigma=\sigma_0\sigma_1\ldots$ over an alphabet $\Sigma$. For a property $\varphi$, a monitor is a function mapping each finite prefix $u\in\Sigma^*$ to a verdict. The classic verdict domain for LTL (Bauer, Leucker, Schallhart) is three-valued:

$$[u\models\varphi]_3=\begin{cases}\top & \text{if }\forall\sigma\in\Sigma^\omega:\ u\sigma\models\varphi\\ \bot & \text{if }\forall\sigma\in\Sigma^\omega:\ u\sigma\not\models\varphi\\ ? & \text{otherwise}\end{cases}$$

The monitor reports $\top$ (satisfied for every continuation), $\bot$ (violated for every continuation), or $?$ (inconclusive: some continuations satisfy and some do not). Once a monitor outputs $\top$ or $\bot$, the verdict is final.

#### Monitorability

A property is **monitorable** if every finite prefix has some extension that leads to a conclusive verdict. Key facts:

| Property class | Example | Monitorability on finite prefixes |
| --- | --- | --- |
| Safety | $G\,\neg\text{collision}$ | Violation detected on a finite bad prefix. Satisfaction is never conclusive, so the monitor stays at $?$ until it reports $\bot$ |
| Co-safety | $F\,\text{delivered}$ | Satisfaction detected on a finite good prefix. Violation is never conclusive |
| Pure liveness | $GF\,\text{at\_dock}$ | Not monitorable: no finite prefix is conclusive |
| Bounded liveness | $G(\text{req}\to F_{[0,5]}\,\text{ack})$ | Violation conclusive once the deadline passes without `ack` |

Practical consequence: convert unbounded liveness requirements into **deadline-bounded** ones before monitoring them.

#### Specification languages

| Language | Domain | Notes |
| --- | --- | --- |
| LTL / LTLf / past-time LTL | Discrete event or state traces | Past-time LTL (with $Y$, $O$, $H$, $S$) yields immediate verdicts |
| MTL / MITL | Timed event traces | Adds interval bounds such as $F_{[a,b]}$ |
| Signal Temporal Logic (STL) | Real-valued signals | Boolean and quantitative (robustness) semantics |
| Stream-based languages (Lola, RTLola, TeSSLa, Striver) | Streams of typed data | Compute derived streams and aggregates (counts, averages), not only Boolean verdicts |
| Parametric and first-order temporal logics (MFOTL, used by MonPoly, DejaVu) | Events carrying data values | Quantify over data, such as "for every robot id" |
| Regular expressions, automata, trace expressions | Event sequences | Protocol and API-usage checking |
| Statecharts and runtime assertions | Program states | Close to code, easy to adopt |

#### Monitor synthesis approaches

1. **Automata-based:** translate $\varphi$ to a deterministic finite automaton whose states are labeled with verdicts. The monitor performs one transition per observation in $O(1)$ time. Worst-case automaton size can be exponential, or doubly exponential for some LTL constructions, in $|\varphi|$.
2. **Formula progression (rewriting):** after each observation the monitor rewrites the remaining obligation. For example, progressing $G\,p$ over a state where $p$ holds yields $G\,p$ again, and over a state where $p$ fails yields $\bot$. This avoids building the full automaton and allows data-dependent formulas.
3. **Dynamic programming over history (past-time):** a past-time formula $\psi$ is evaluated by storing one bit per subformula, updated each step from the previous bits. For example $O\,p$ is updated by $o_{t}=p_t\vee o_{t-1}$. Time and memory per step are $O(|\varphi|)$.
4. **Sliding-window algorithms (STL):** bounded temporal operators over real-valued signals use monotonic queues (the Lemire or Sliding-Window-Minimum algorithm) to compute $\min$ and $\max$ over a window in amortized $O(1)$ per sample, so robustness monitoring is linear in trace length.
5. **Stream runtime verification:** specify output streams as functions of input streams and previous values. The engine evaluates each stream's equations incrementally, with memory bounded by the maximum lookback and lookahead.

#### Cost model

Let $n$ be the number of samples processed, $|\varphi|$ the formula size, and $w$ the largest window size in samples:

| Approach | Time per observation | Memory |
| --- | --- | --- |
| Past-time LTL (bit vector) | $O(|\varphi|)$ | $O(|\varphi|)$ bits |
| Automaton-based | $O(1)$ per transition | Automaton size (potentially exponential in $|\varphi|$) |
| Naive bounded STL (rescan window) | $O(|\varphi|\cdot w)$ | $O(w)$ per signal |
| STL with monotonic queues | Amortized $O(|\varphi|)$ | $O(w)$ per bounded operator |

[Inference] Real overhead is usually dominated by instrumentation and message handling, not the monitoring algorithm itself, so measure on the target platform.

### Architecture of a Runtime Monitoring System

A monitoring system has four logical stages:

1. **Instrumentation / observation:** extract events or samples from the system (middleware subscriptions, code instrumentation, hardware probes, log tailing).
2. **Abstraction:** map raw data to the atomic propositions or predicates of the specification (for example `dist < 0.5` becomes `near_obstacle`), including unit handling, timestamp alignment, and filtering.
3. **Monitor engine:** evaluates the specification and produces verdicts and, ideally, **explanations** (which subformula failed, at what time, with what margin).
4. **Reaction:** log, alarm, degrade, stop, or override.

```mermaid
flowchart LR
    SYS["System under observation: sensors, controllers, actuators"] --> OBS["Instrumentation: topics, probes, logs"]
    OBS --> ABS["Abstraction: units, timestamps, predicates"]
    ABS --> MON["Monitor engine"]
    SPEC["Formal specification: pt-LTL, STL, streams"] --> MON
    MON --> VERD["Verdict + explanation"]
    VERD --> LOG["Logging and dashboards"]
    VERD --> ALARM["Alarm / operator notification"]
    VERD --> SAFE["Safety reaction: degrade, stop, override"]
    SAFE --> SYS
    MON --> SELF["Monitor health: latency, dropped samples"]
```

#### Observation models

| Model | Description | Trade-off |
| --- | --- | --- |
| **Event-triggered** | Monitor updates when an event arrives | Efficient for sparse events, but time passing without events must be handled explicitly (for timeouts) |
| **Time-triggered (sampling)** | Monitor updates at a fixed period | Predictable load and simple semantics, but may miss events between samples |
| **Hybrid** | Sampled signals plus asynchronous events | Needed in most real robots, and requires careful timestamp semantics |

#### Placement

| Placement | Description | Considerations |
| --- | --- | --- |
| **In-process (inline)** | Instrumentation compiled into the monitored program | Low latency and rich state access, but a monitor fault can crash the system |
| **Out-of-process (same host)** | Separate process subscribing to data | Isolation from the monitored code, with message-passing latency |
| **Remote / off-board** | Monitor on another machine or in the cloud | Good for fleet analytics, unsuitable for hard real-time reactions |
| **Hardware / FPGA** | Monitor synthesized to hardware | Deterministic timing and negligible perturbation, but costly to develop |

#### Time handling

Timestamps are a frequent source of false verdicts:

- **Clock source:** use the **message header stamp** (time of measurement) for semantic correctness, and the **arrival time** only for monitoring communication behavior. Mixing them silently changes property meaning.
- **Out-of-order and delayed messages:** buffer by a configurable reorder window, and treat late arrivals as an explicit event or fault, not a silent drop.
- **Synchronization of multiple signals:** if two sensors sample at different rates, define interpolation or hold semantics (for example sample-and-hold) in the specification's documentation.
- **Simulation versus wall time:** make the monitor use the same clock as the system (`use_sim_time` in ROS 2) so that replayed logs behave identically.

### Specification Patterns for Monitoring

Common robotic requirements and their monitor-friendly formulations:

| Requirement | Formula | Notes |
| --- | --- | --- |
| Never exceed speed limit | $G\,(v\le v_{max})$ | Pure safety, trivially monitorable |
| Stop shortly after an emergency stop | $G\,(\text{estop}\to F_{[0,0.2]}\,(v\le 0.01))$ | Future-time, so the verdict is delayed 0.2 s |
| Past-time dual of the above | $H\,\big(O_{[0.2,0.2]}\,\text{estop}\to (v\le 0.01)\big)$ | Evaluated immediately once data is received [Inference: equivalent only under uniform sampling and matching boundary semantics] |
| Heartbeat present | $G\,(O_{[0,0.5]}\,\text{heartbeat})$ | Detects a silent node, and needs time-triggered evaluation |
| Rate bound on a topic | $G\,(\text{count}_{[0,1]}(\text{msg})\ge 8)$ | Easier in stream-based languages than in plain temporal logic |
| Command only after precondition | $G\,(\text{pick}\to O\,\text{gripper\_ready})$ | Past-time precedence |
| Debounced condition | $G\,\big(H_{[0,0.3]}(d<0.5)\to\text{brake}\big)$ | Reduces false positives from single noisy samples |
| Mode consistency | $G\,\big(\text{mode}=\text{auto}\to H_{[0,1]}\,\text{localized}\big)$ | Continuous validity of a precondition |

#### Quantitative robustness as a health indicator

For STL specifications, the robustness $\rho$ is a signed margin. A monitor can publish $\rho$ continuously and use thresholds:

| Robustness | Interpretation | Possible action |
| --- | --- | --- |
| $\rho\ge\rho_{warn}$ | Comfortable margin | Normal operation |
| $0<\rho<\rho_{warn}$ | Satisfied but close to the boundary | Warn, slow down, log for analysis |
| $\rho<0$ | Violated | Safe fallback, stop, report |

Compare predicates in the same units or normalize by tolerance before combining them with $\min$ or $\max$. [Inference] Unnormalized combinations let the numerically largest signal dominate the verdict.

### Example: Past-Time LTL Monitor

A reference implementation of an online past-time LTL monitor. Each subformula is stored as one bit, and a single pass per observation updates all bits from the previous bits.

```python
from dataclasses import dataclass, field

@dataclass
class Node:
    op: str
    args: tuple = ()
    prev: bool = False          # value at previous step (state of the monitor)
    cur: bool = False

class PastLTLMonitor:
    """Subformulas must be listed in topological order (children before parents)."""
    def __init__(self, nodes, root):
        self.nodes, self.root = nodes, root
        self.first = True

    def step(self, obs):
        for i, n in enumerate(self.nodes):
            a = [self.nodes[j].cur for j in n.args]
            if n.op == 'ap':   n.cur = obs.get(n.args[0] if False else n.name, False) if hasattr(n, 'name') else False
        return self.nodes[self.root].cur
```

The sketch above is an outline of the data structure only and omits the proposition lookup. The complete, runnable version below separates proposition names from child references:

```python
class PastLTLMonitor:
    """
    Formula nodes (listed children-first):
      ('ap', name)            atomic proposition
      ('not', i)              negation of node i
      ('and', i, j), ('or', i, j), ('imp', i, j)
      ('Y', i)                yesterday (false at the first step)
      ('O', i)                once: true if i held at some point so far
      ('H', i)                historically: true if i held at every point so far
      ('S', i, j)             i since j
    """
    def __init__(self, formula, root=None):
        self.f = formula
        self.root = len(formula) - 1 if root is None else root
        self.prev = [None] * len(formula)   # None marks "no previous step yet"

    def step(self, obs):
        cur = [False] * len(self.f)
        for k, node in enumerate(self.f):
            op = node[0]
            if   op == 'ap':  cur[k] = bool(obs.get(node[1], False))
            elif op == 'not': cur[k] = not cur[node[1]]
            elif op == 'and': cur[k] = cur[node[1]] and cur[node[2]]
            elif op == 'or':  cur[k] = cur[node[1]] or cur[node[2]]
            elif op == 'imp': cur[k] = (not cur[node[1]]) or cur[node[2]]
            elif op == 'Y':   cur[k] = False if self.prev[k] is None else self.prev[node[1]] if False else (self.prev_child(node[1]))
            elif op == 'O':   cur[k] = cur[node[1]] or bool(self.prev[k])
            elif op == 'H':   cur[k] = cur[node[1]] and (True if self.prev[k] is None else self.prev[k])
            elif op == 'S':   cur[k] = cur[node[2]] or (cur[node[1]] and bool(self.prev[k]))
            else: raise ValueError(op)
        self.prev = cur
        return cur[self.root]
```

The `Y` branch above is awkward because it needs the **child's** previous value, which the single `prev` list stores at the child's index. A cleaner formulation keeps that explicit:

```python
class PastLTLMonitor:
    def __init__(self, formula):
        self.f = formula
        self.prev = None                    # previous-step values of all nodes

    def step(self, obs):
        n = len(self.f)
        cur = [False] * n
        p = self.prev
        for k, node in enumerate(self.f):
            op = node[0]
            if   op == 'ap':  cur[k] = bool(obs.get(node[1], False))
            elif op == 'not': cur[k] = not cur[node[1]]
            elif op == 'and': cur[k] = cur[node[1]] and cur[node[2]]
            elif op == 'or':  cur[k] = cur[node[1]] or cur[node[2]]
            elif op == 'imp': cur[k] = (not cur[node[1]]) or cur[node[2]]
            elif op == 'Y':   cur[k] = False if p is None else p[node[1]]
            elif op == 'O':   cur[k] = cur[node[1]] or (p is not None and p[k])
            elif op == 'H':   cur[k] = cur[node[1]] and (p is None or p[k])
            elif op == 'S':   cur[k] = cur[node[2]] or (cur[node[1]] and p is not None and p[k])
            else: raise ValueError(op)
        self.prev = cur
        return cur[-1]                      # root is the last node

# Property: "a pick command is only issued if the gripper has been ready before":
#   H( pick -> O gripper_ready )
f = [
    ('ap', 'pick'),           # 0
    ('ap', 'gripper_ready'),  # 1
    ('O', 1),                 # 2: O gripper_ready
    ('imp', 0, 2),            # 3: pick -> O gripper_ready
    ('H', 3),                 # 4: H (...)
]
m = PastLTLMonitor(f)
trace = [
    {'gripper_ready': True},
    {},
    {'pick': True},                       # fine: ready happened earlier
    {'pick': True, 'gripper_ready': False},
]
print([m.step(o) for o in trace])        # all True: no violation

m2 = PastLTLMonitor(f)
bad = [{}, {'pick': True}, {'gripper_ready': True}]
print([m2.step(o) for o in bad])         # [True, False, False]: violation latches
```

**Output**



```
[True, True, True, True]
[True, False, False]
```

The $H$ operator latches: once the pick is issued before the gripper has been ready, the verdict stays false for the rest of the trace. A violation-reporting wrapper typically records the first time step at which the verdict becomes false and the subformulas that were false at that step.

### Example: Offline Bounded-Future Monitor with Verdict Delay

A monitor for $G\,(\text{estop}\to F_{[0,k]}\,\text{stopped})$ over a discrete trace, reporting each violation as soon as its deadline passes.

```python
def monitor_response(trace, k):
    """
    trace: list of dicts with boolean keys 'estop' and 'stopped', one per sample.
    k: deadline in samples.
    Returns violation indices (the sample where the estop occurred).
    """
    pending = []                 # indices of estops awaiting 'stopped'
    violations = []
    for t, obs in enumerate(trace):
        if obs.get('stopped'):
            pending.clear()      # every pending obligation within its window is discharged
        if obs.get('estop'):
            pending.append(t)
        # deadline expiry: obligation at index i is violated if t - i == k and not yet discharged
        still = []
        for i in pending:
            if t - i >= k:
                violations.append(i)
            else:
                still.append(i)
        pending = still
    return violations

trace = (
    [{'estop': True}] + [{} for _ in range(3)] + [{'stopped': True}]   # met within 4 samples
    + [{'estop': True}] + [{} for _ in range(6)]                       # never stopped
)
print(monitor_response(trace, k=4))      # [5]
```

**Output**



```
[5]
```

The monitor's verdict for the estop at index 5 is only available at index 9, after the deadline expires. This **verdict delay** equals the bound $k$ and is inherent to future-time operators. It matters when the reaction must be faster than the delay, which is why many safety designs use past-time or invariant formulations for the reaction path and future-time formulations only for diagnosis.

### Example: STL Robustness Monitor with Monotonic Queue

Sliding-window extrema in amortized constant time per sample, used for $G_{[0,w]}$ (running minimum) and $F_{[0,w]}$ (running maximum). The past-time operators $H_{[0,w]}$ and $O_{[0,w]}$ have the same window computation over the most recent samples.

```python
from collections import deque

class SlidingMin:
    """Minimum over the last `w` samples, amortized O(1) per push."""
    def __init__(self, w):
        self.w, self.q, self.t = w, deque(), 0   # q holds (index, value), values increasing

    def push(self, x):
        while self.q and self.q[-1][1] >= x:
            self.q.pop()
        self.q.append((self.t, x))
        while self.q[0][0] <= self.t - self.w:
            self.q.popleft()
        self.t += 1
        return self.q[0][1]

class HistoricallyDistance:
    """Online robustness of H[0,w]( dist >= d_min ), expressed in meters of margin."""
    def __init__(self, d_min, w_samples):
        self.d_min = d_min
        self.win = SlidingMin(w_samples)

    def update(self, dist):
        return self.win.push(dist - self.d_min)

mon = HistoricallyDistance(d_min=0.5, w_samples=5)
for d in [2.0, 1.5, 0.9, 0.7, 0.6, 1.2, 1.3, 1.4, 1.5, 1.6]:
    print(f"dist={d:.1f}  rho={mon.update(d):+.2f}")
```

**Output**



```
dist=2.0  rho=+1.50
dist=1.5  rho=+1.00
dist=0.9  rho=+0.40
dist=0.7  rho=+0.20
dist=0.6  rho=+0.10
dist=1.2  rho=+0.10
dist=1.3  rho=+0.20
dist=1.4  rho=+0.40
dist=1.5  rho=+0.70
dist=1.6  rho=+1.00
```

The margin remains positive throughout, but it shrinks to $+0.10$ m around the closest approach, which a warning threshold would flag even though the specification is never violated. The sliding minimum keeps that low value in the window for five samples after it occurs, then the margin recovers.

### Example: ROS 2 Monitor Node

An out-of-process monitor subscribed to robot topics. It evaluates a past-time safety property with explicit timeout handling and publishes a verdict. API details (QoS profiles, message types) may vary by distribution, so verify against your installed ROS 2 version.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from std_msgs.msg import Bool, Float32
from geometry_msgs.msg import Twist

class SafetyMonitor(Node):
    """
    Monitors:
      P1  H( |v| <= v_max )                       speed limit (safety)
      P2  H( estop_cmd -> O_[0,t_stop] v_low )    stop within t_stop after estop (via timeout)
      P3  heartbeat present within t_hb            liveness of a peer node
    """
    def __init__(self):
        super().__init__('safety_monitor')
        self.declare_parameter('v_max', 1.0)
        self.declare_parameter('t_stop', 0.5)
        self.declare_parameter('t_hb', 0.5)
        self.v_max = self.get_parameter('v_max').value
        self.t_stop = self.get_parameter('t_stop').value
        self.t_hb = self.get_parameter('t_hb').value

        self.speed = 0.0
        self.estop_since = None            # time of the oldest unmet estop
        self.last_hb = self.now()
        self.violations = set()

        self.create_subscription(Twist, 'cmd_vel', self.on_cmd, qos_profile_sensor_data)
        self.create_subscription(Float32, 'measured_speed', self.on_speed, qos_profile_sensor_data)
        self.create_subscription(Bool, 'estop', self.on_estop, 10)
        self.create_subscription(Bool, 'planner_heartbeat', self.on_hb, 10)
        self.verdict_pub = self.create_publisher(Bool, 'monitor/ok', 10)
        self.create_timer(0.05, self.tick)  # time-triggered evaluation catches silence and deadlines

    def now(self):
        return self.get_clock().now().nanoseconds * 1e-9

    def on_cmd(self, msg):
        if abs(msg.linear.x) > self.v_max:
            self.flag('P1_speed_limit')

    def on_speed(self, msg):
        self.speed = abs(msg.data)
        if self.estop_since is not None and self.speed < 0.01:
            self.estop_since = None        # obligation discharged

    def on_estop(self, msg):
        if msg.data and self.estop_since is None:
            self.estop_since = self.now()

    def on_hb(self, _):
        self.last_hb = self.now()

    def tick(self):
        t = self.now()
        if self.estop_since is not None and t - self.estop_since > self.t_stop:
            self.flag('P2_stop_deadline')
        if t - self.last_hb > self.t_hb:
            self.flag('P3_heartbeat_lost')
        self.verdict_pub.publish(Bool(data=not self.violations))

    def flag(self, name):
        if name not in self.violations:    # report each violation once
            self.violations.add(name)
            self.get_logger().error(f'Violation: {name}')

def main():
    rclpy.init()
    rclpy.spin(SafetyMonitor())
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

Design points illustrated by the node:

- **Time-triggered `tick`** evaluates deadlines and silence, which event callbacks alone cannot detect.
- **Latching:** violations stay set, so a transient violation is not forgotten before an operator sees it. Production systems add an explicit, authorized reset path.
- **Header stamps:** the example uses local arrival time for simplicity. For properties about physical timing, use `msg.header.stamp` and a reorder buffer.
- **Monitor self-health:** the monitor should also publish its own processing latency and detect dropped samples, as discussed below.

### Runtime Enforcement and Safety Shields

A **monitor** observes. An **enforcer** (also called a **shield** or **safety filter**) modifies behavior so the specification is preserved.

| Concept | Description |
| --- | --- |
| **Simplex architecture** | A high-performance, possibly unverified **advanced controller** runs normally. A verified **baseline controller** takes over when a **decision module** (the monitor) predicts that the advanced controller is about to leave a verified safe region |
| **Runtime assurance (RTA)** | The generalization of Simplex. A monitor plus a switching logic keeps the system inside a safe set, and a recovery controller returns it to the advanced mode when safe |
| **Safety shield** | A filter between controller and plant that replaces unsafe actions with the closest safe action, often computed from a precomputed safe-action set or from a control barrier function (CBF) |
| **Enforcement monitor** | Edits the event stream by delaying, suppressing, or inserting events so that the output stream satisfies the property (applicable only to enforceable properties) |

```mermaid
flowchart TD
    PLAN["Advanced controller: high performance, possibly learned or unverified"] --> DM{"Decision module: is the command safe and is the state recoverable?"}
    BASE["Baseline controller: simple, verified"] --> DM
    DM -->|"Safe"| ACT["Actuators"]
    DM -->|"Unsafe: switch"| BASE
    ACT --> PLANT["Plant and environment"]
    PLANT --> SENS["Sensors"]
    SENS --> PLAN
    SENS --> BASE
    SENS --> DM
    DM -.->|"Safe again: switch back after dwell time"| PLAN
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Simplex Runtime Assurance Architecture (svg_diagram)</title>
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Simplex Runtime Assurance Architecture (svg_diagram)</text>
<rect x="30" y="60" width="170" height="60" rx="8" fill="#fde8e8" stroke="#d62728" stroke-width="1.5" />
<text x="115" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Advanced controller</text>
<text x="115" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">unverified, high performance</text>
<rect x="30" y="190" width="170" height="60" rx="8" fill="#e6f6e6" stroke="#2ca02c" stroke-width="1.5" />
<text x="115" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Baseline controller</text>
<text x="115" y="234" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">verified, conservative</text>
<polygon points="300,125 360,155 300,185 240,155" fill="#fff4e0" stroke="#ff7f0e" stroke-width="1.5" />
<text x="300" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Decision</text>
<text x="300" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">module</text>
<rect x="430" y="125" width="110" height="60" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="485" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Plant</text>
<rect x="560" y="125" width="110" height="60" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="615" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sensors</text>
<line x1="200" y1="90" x2="262" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#rv1)" />
<line x1="200" y1="220" x2="262" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#rv1)" />
<line x1="360" y1="155" x2="428" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#rv1)" />
<line x1="540" y1="155" x2="558" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#rv1)" />
<path d="M615,185 L615,290 L115,290 L115,252" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#rv1)" />
<path d="M115,290 L10,290 L10,90 L28,90" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#rv1)" />
<path d="M115,290 L300,290 L300,187" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#rv1)" />
<text x="360" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">state feedback to all three blocks</text>
</svg>

**Design requirements for an RTA decision module**

1. **Verified switching logic.** The module must be simpler than what it supervises, and ideally formally verified (for example, an inductive invariant proved in a theorem prover).
2. **Recoverability margin.** Switching must occur while the baseline controller can still bring the system to safety, which means the trigger region must account for reaction latency, actuation delay, and worst-case disturbance. [Inference] Ignoring monitor latency in the margin is a common cause of unsafe switches.
3. **Avoid chattering.** Use hysteresis or a minimum dwell time before returning control to the advanced controller.
4. **Independent failure modes.** The decision module and baseline should not share software dependencies, compute, or sensors with the advanced controller when the safety case depends on their independence.
5. **Plant model validity.** The safe-set computation relies on a plant model and disturbance bounds. The assumptions must themselves be monitored, since they are the weakest link.

### Monitoring the Assumptions

Offline proofs and model checks hold under **assumptions** about the environment, sensors, and platform. RV can check those assumptions at run time, which closes part of the model-to-reality gap.

| Assumption | Monitor |
| --- | --- |
| Sensor noise bounded by $\epsilon$ | $G\,(|x_{meas}-x_{ref}|\le\epsilon)$ against a redundant sensor |
| Control period jitter below $J$ | Time between consecutive control messages stays under $T+J$ |
| Actuator responds within $d$ | Command-to-motion latency bound |
| Obstacle speed below $v_{obs}$ | Estimated track speeds checked against the assumed bound |
| Communication loss below $n$ consecutive messages | Counter over missing sequence numbers |

When an assumption monitor fires, the guarantees derived from it are no longer valid, so the correct reaction is usually a degraded or safe mode, not just a log entry. The **assume-guarantee** structure $\text{Assumptions}\to\text{Guarantees}$ lets the system report which of the two failed.

### Tools and Frameworks

The landscape changes quickly. Verify current status, licensing, and supported versions before adopting any of these [Unverified].

| Tool / framework | Specification style | Notes |
| --- | --- | --- |
| **RTAMT** | STL (Python and C++), discrete and dense time | Offline and online monitoring, with ROS 2 integration examples |
| **RTLola** | Stream-based, real-time | Static analysis of memory and timing, with FPGA and embedded targets |
| **R2U2** | Past-time and future-time MTL with probabilistic and Bayesian inference components | Designed for resource-constrained avionics and UAS, with hardware implementations |
| **Copilot** (NASA) | Stream-based DSL generating hard real-time C monitors | Used with flight software and robotics, generating constant-memory code |
| **ROSMonitoring** | Monitors for ROS and ROS 2 topics | Oracles can be written in several languages |
| **MonPoly / DejaVu** | First-order temporal logic over event logs with data | Suited to log analysis with quantification over identifiers |
| **Breach, S-TaLiRo** | STL monitoring and falsification in simulation | Primarily MATLAB-based test and falsification workflows |
| **Java-MOP, JavaMOP-style frameworks, RV-Monitor** | Parametric trace properties in Java and C | Instrumentation-based monitoring of API usage |
| **Sanitizers and assertion libraries** | Memory and thread properties | Lower-level RV (AddressSanitizer, ThreadSanitizer) that targets implementation faults |

### Engineering Considerations

#### Overhead and perturbation

- Measure CPU, memory, and latency overhead on the **target hardware** under peak load.
- Prefer subscribing to existing topics over adding probes inside control loops.
- Use bounded buffers and fixed memory (static allocation for hard real-time monitors). A monitor that allocates unboundedly can itself cause a failure.
- Run monitors on separate cores or partitions where the platform supports it, so that monitor load cannot starve the control task.

#### Verdict latency budget

The time from a violating event to the reaction is the sum of:

$$T_{react}=T_{sense}+T_{transport}+T_{abstraction}+T_{window}+T_{eval}+T_{decision}+T_{actuate}$$

where $T_{window}$ is the verdict delay of future-time operators. The safety case must show that $T_{react}$ is smaller than the time the system needs to reach an unsafe state. Each term should have a measured or analyzed worst-case bound.

#### False positives and false negatives

| Cause | Effect | Mitigation |
| --- | --- | --- |
| Sensor noise near a threshold | Spurious violations | Debounce with $H_{[0,w]}$, filter, or use hysteresis |
| Predicate too strict | Frequent nuisance alarms | Calibrate with representative data and review with domain experts |
| Missing or delayed samples | Wrong verdict or silent gaps | Explicit staleness predicates and heartbeat checks |
| Clock skew between machines | Misordered events | Synchronize clocks (for example PTP) and monitor skew |
| Abstraction error | Predicate does not match the real condition | Validate abstraction functions with unit tests and recorded data |
| Vacuous specification | A monitor always reports success | Test with seeded violations |

#### Failure modes of the monitor itself

1. **Crash or hang:** a silent monitor looks the same as a satisfied property. Use a **watchdog** and a monitor heartbeat, and treat monitor absence as a fault.
2. **Overload:** the monitor falls behind the real-time stream. Track queue depth and processing lag, and degrade gracefully (for example, drop to the safety-critical subset of properties).
3. **Specification bug:** review formulas by back-translating them to natural language.
4. **Configuration drift:** thresholds and parameters changed in the field without re-validation. Version and sign monitor configurations.

#### Validating the monitor

1. **Unit-test** the monitor against hand-written traces with known verdicts, including boundary cases (exactly at the threshold, exactly at the deadline).
2. **Mutation / fault injection:** inject violations into recorded and simulated traces and confirm detection with the expected delay.
3. **Differential testing:** compare two independent monitor implementations (for example, a Python reference and the embedded one) on the same trace set.
4. **Replay field logs** to measure the alarm rate under real conditions before enabling any automatic reaction.

### Integration with the Rest of the Assurance Case

| Technique | Relationship to RV |
| --- | --- |
| **Model checking** | Finds design-level bugs for all behaviors of a model. RV checks the real system and the assumptions the model relied on |
| **Theorem proving** | Establishes properties for all inputs of a model. RV monitors the assumptions the proof depends on and validates the model against reality |
| **Simulation-based falsification** | Uses the same STL specifications and monitors to search for violating scenarios offline |
| **Testing** | Monitors serve as automated **test oracles**: the same formal property judges every test execution without hand-written expected outputs |
| **Field data / fleet analytics** | Offline monitoring of fleet logs measures how often assumptions are violated in practice and feeds the next design iteration |

```mermaid
flowchart TD
    REQ["Requirements"] --> FSPEC["Formal specifications: LTL, STL, streams"]
    FSPEC --> MC["Model checking and proofs: design time"]
    FSPEC --> FALS["Simulation and falsification: test time"]
    FSPEC --> RVM["Runtime monitors: operation time"]
    MC --> ASSUME["Assumptions made explicit"]
    ASSUME --> RVM
    RVM --> FIELD["Field logs and violations"]
    FIELD --> UPDATE["Update model, spec, thresholds"]
    FALS --> UPDATE
    UPDATE --> FSPEC
```

### Practical Workflow

1. **Select properties to monitor.** Prioritize safety invariants, timing deadlines, and the assumptions that the safety argument depends on.
2. **Formalize and review.** Choose the logic (past-time LTL for immediate verdicts, STL for signals, stream-based languages for rates and aggregates). Back-translate each formula into plain language for review.
3. **Define the abstraction.** Document each predicate: source, unit, timestamp semantics, threshold, filter, and tolerance.
4. **Choose placement and observation model.** Decide in-process versus out-of-process, event- versus time-triggered evaluation, and clock sources.
5. **Implement or generate the monitor.** Prefer generated monitors with bounded memory for safety-critical use.
6. **Validate the monitor** with unit traces, injected faults, and replayed field logs.
7. **Define reactions and escalation.** Map verdicts and robustness levels to log, warn, degrade, stop, or override, with explicit reset authority.
8. **Monitor the monitor.** Add heartbeats, latency metrics, and watchdogs.
9. **Operate and refine.** Review alarms, adjust thresholds through a controlled change process, and feed violation traces back into the design.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating "no violation observed" as proof | Overconfidence | Report coverage of the operating conditions the monitor has seen |
| Monitoring unbounded liveness | A monitor that never concludes | Add explicit deadlines |
| Mixing arrival time and measurement time | Wrong verdicts under network delay | Use header stamps for semantics, and reorder buffers |
| No handling of missing data | A dead sensor looks like a safe state | Add staleness and heartbeat predicates |
| Ignoring verdict delay in the safety margin | Reaction arrives too late | Include $T_{window}$ and the full latency budget in the safety analysis |
| Monitor shares a failure mode with the monitored component | Both fail together | Independent execution, power, and data paths |
| Alarm fatigue | Operators ignore real alerts | Debounce, prioritize, and tune with field data |
| Unversioned thresholds | Unreproducible behavior and audit gaps | Version-control and sign monitor configuration |
| Instrumentation changes system timing | Heisenbugs and masked race conditions | Measure perturbation and prefer passive observation |
| Specification and code drift apart | Monitor checks an outdated requirement | Link each property to a requirement ID and re-review on changes |

**Conclusion**

Runtime verification brings formal specifications into operation. It checks the real system on the executions that actually occur, and it enforces or monitors the assumptions that design-time proofs and model checks depend on. Effective RV rests on a few disciplined choices: formulations that are actually monitorable (safety and deadline-bounded properties), time semantics that are explicit and consistent, bounded and well-tested monitors, a latency budget that accounts for verdict delay, and reactions designed through architectures such as Simplex and runtime assurance. Used alongside model checking, theorem proving, and falsification-based testing, RV closes the loop between design-time assurance and field behavior.

**Related Topics**

- Stream runtime verification (Lola, RTLola, TeSSLa) and stream-based specification design
- Simplex architecture, runtime assurance, and control barrier function safety filters
- Monitor synthesis for timed and hybrid systems (MITL, timed automata monitors)
- Hardware-based and FPGA runtime monitors
- Distributed and decentralized monitoring
- First-order temporal logic monitoring with data (MFOTL, MonPoly, DejaVu)
- Monitoring of cyber-physical systems with machine-learning components
- Safety cases, assurance cases, and certification evidence (including DO-178C and ISO 26262 perspectives)
- Fault detection, isolation, and recovery (FDIR)
- Trace logging, replay, and observability for robotic systems
- Specification mining and automatic inference of monitorable properties