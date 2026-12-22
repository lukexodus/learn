## Utility Based and Reactive Decision Systems


### Introduction and Scope

Decision systems in robotics determine **what the robot does next** given what it senses and what it is trying to achieve. Two foundational families sit at opposite ends of the deliberation spectrum:

- **Reactive decision systems** map the current percept directly to an action with little or no internal world model, trading flexibility for speed, robustness, and predictability.
- **Utility-based decision systems** score candidate actions or behaviors with numeric utility functions and select the best-scoring one, trading some predictability for graceful handling of competing goals.

In practice, production robot stacks combine both: a fast reactive layer protects the robot, and a utility-based arbiter chooses among behaviors. This reference covers theory, formal models, architectures, implementation patterns, ROS 2 integration, tuning, verification, and failure modes. Behavior of real systems varies with platform, sensors, middleware, and tuning, so validate every pattern here against your own hardware and simulation.

### Agent Taxonomy Context

A widely used classification of agent designs (Russell and Norvig) provides vocabulary for this topic:

| Agent type | Decision basis | Internal state | Typical robotics analogue |
| --- | --- | --- | --- |
| Simple reflex | Current percept only | None | Bumper-triggered stop, Braitenberg vehicle |
| Model-based reflex | Percept plus tracked state | Estimated world state | Reactive avoidance with obstacle memory |
| Goal-based | Whether an action achieves a goal | Model plus goal | Planner-driven navigation |
| Utility-based | Degree of desirability of outcomes | Model plus utility function | Behavior arbiters, task allocation, trajectory scoring |

Two supporting definitions are used throughout:

- A **finite state machine (FSM)** is a model with a finite set of discrete states and explicit transitions triggered by events or conditions.
- A **behavior tree (BT)** is a tree of control-flow and action/condition nodes that is "ticked" at a fixed rate; each node returns SUCCESS, FAILURE, or RUNNING.

---

### Part 1: Reactive Decision Systems

#### Core Concept

A reactive system computes its action from the present sensor reading, optionally with a very small amount of state:

$$a_t = \pi(o_t)$$

where $o_t$ is the observation at time $t$ and $\pi$ is a fixed mapping (a policy). The model-based variant adds a compact internal state $s_t$:

$$s_t = f(s_{t-1}, o_t), \qquad a_t = \pi(s_t, o_t)$$

**Defining characteristics**

- **Low latency:** no search or planning in the loop.
- **Bounded computation:** constant or near-constant time per cycle, which suits hard real-time scheduling.
- **Robustness to change:** because the robot re-senses every cycle, it adapts to dynamic environments without replanning.
- **Locality:** decisions rely on local information, so global optimality is not pursued.

#### Classic Reactive Architectures

**1. Braitenberg vehicles.** Sensors are wired directly to motors with excitatory or inhibitory connections. Cross-wiring an excitatory light sensor to the opposite wheel produces light-seeking; same-side wiring produces light-avoidance. They show that simple stimulus-response couplings generate apparently goal-directed behavior.

**2. Subsumption architecture (Brooks, 1986).** Behavior is decomposed into layers of competence, where each layer is a network of augmented finite state machines. Higher layers can:

- **Suppress** the input of a lower-layer module (replace what the module receives), or
- **Inhibit** the output of a lower-layer module (block what it emits).

Typical layer stack: Level 0 avoid obstacles, Level 1 wander, Level 2 explore or head toward goals. Lower layers keep working even if higher layers fail.

**3. Motor schemas (Arkin).** Each behavior (schema) emits a *vector* in the motion space. A perceptual schema supplies inputs, and the output vectors are **summed with gains** into one command. This gives smooth blending rather than winner-take-all switching.

**4. Artificial potential fields (Khatib).** The robot is treated as a particle in a field made of an attractive goal potential and repulsive obstacle potentials:

$$F(q) = F_{att}(q) + \sum_i F_{rep,i}(q)$$



$$F_{att}(q) = -k_a (q - q_{goal})$$



$$F_{rep,i}(q) = \begin{cases} k_r \left(\dfrac{1}{\rho_i} - \dfrac{1}{\rho_0}\right)\dfrac{1}{\rho_i^{2}}\,\hat{n}_i & \rho_i \le \rho_0 \\ 0 & \rho_i > \rho_0 \end{cases}$$

Here $\rho_i$ is the distance to obstacle $i$, $\rho_0$ is the influence radius, $\hat{n}_i$ is the unit vector pointing away from the obstacle, and $k_a, k_r$ are gains. The field direction gives the commanded heading. A well-known weakness is **local minima** (for example, a concave obstacle between robot and goal).

**5. Voting-based arbitration (DAMN, Rosenblatt).** Several behaviors vote on candidate actions (for example, candidate steering arcs), and the command with the highest weighted vote total wins. Unlike winner-take-all arbitration, every behavior can influence the result.

#### Arbitration Mechanisms for Reactive Behaviors

| Mechanism | How the command is chosen | Strength | Weakness |
| --- | --- | --- | --- |
| Fixed priority | Highest-priority active behavior wins | Deterministic, easy to verify | Starves lower behaviors; no blending |
| Suppression/inhibition | Higher layer overrides wires of lower layer | Incremental development | Wiring complexity grows with layers |
| Vector summation | Weighted sum of behavior vectors | Smooth blending | Cancellation can cause deadlock or oscillation |
| Voting | Weighted votes over candidate actions | Soft compromise | Needs a discretized action space |
| Activation-level (winner-take-all) | Highest activation level wins | Handles dynamic relevance | Activation tuning needed |

#### Example: Layered Reactive Controller

The following Python sketch implements fixed-priority arbitration, a simplification of full subsumption (which uses explicit suppression and inhibition nodes between modules).

```python
from dataclasses import dataclass
from typing import Optional

@dataclass
class Command:
    v: float  # linear velocity, m/s
    w: float  # angular velocity, rad/s (positive = counter-clockwise)

@dataclass
class Percept:
    min_range: float                 # nearest obstacle distance, m
    min_range_bearing: float         # rad, 0 = straight ahead, + = left
    bumper: bool
    goal_bearing: Optional[float] = None   # rad
    goal_dist: Optional[float] = None      # m

def clamp(x, lo, hi):
    return max(lo, min(hi, x))

def layer_halt(p: Percept) -> Optional[Command]:
    if p.bumper or p.min_range < 0.25:
        return Command(0.0, 0.0)
    return None

def layer_avoid(p: Percept) -> Optional[Command]:
    if p.min_range < 0.8:
        turn_dir = -1.0 if p.min_range_bearing >= 0.0 else 1.0  # turn away
        urgency = clamp((0.8 - p.min_range) / (0.8 - 0.25), 0.0, 1.0)
        return Command(0.1, turn_dir * 1.2 * urgency)
    return None

def layer_goal(p: Percept) -> Optional[Command]:
    if p.goal_dist is None or p.goal_bearing is None:
        return None
    v = min(0.5, 0.5 * p.goal_dist)
    w = clamp(1.5 * p.goal_bearing, -1.0, 1.0)
    return Command(v, w)

def layer_wander(p: Percept) -> Optional[Command]:
    return Command(0.3, 0.2)

LAYERS = [("halt", layer_halt), ("avoid", layer_avoid),
          ("goal", layer_goal), ("wander", layer_wander)]

def arbitrate(p: Percept):
    for name, layer in LAYERS:          # ordered highest priority first
        cmd = layer(p)
        if cmd is not None:
            return name, cmd
    return "none", Command(0.0, 0.0)

tests = [
    Percept(0.20, 0.0, False),
    Percept(0.50, 0.3, False),
    Percept(3.00, 0.0, False, goal_bearing=0.4, goal_dist=4.0),
    Percept(3.00, 0.0, False),
]
for p in tests:
    name, cmd = arbitrate(p)
    print(f"{name:<7} v={cmd.v:.2f} w={cmd.w:.2f}")
```

**Output**



```
halt    v=0.00 w=0.00
avoid   v=0.10 w=-0.65
goal    v=0.50 w=0.60
wander  v=0.30 w=0.20
```

#### Strengths and Limitations

**Strengths**

- Predictable worst-case latency and easy timing analysis.
- Small code surface, which makes review and formal verification more tractable.
- Graceful degradation: lower layers continue if upper layers fail.
- No dependency on a global map, localization, or a long planning horizon.

**Limitations**

- No lookahead, so the robot cannot reason about consequences beyond the sensing horizon.
- Local minima and limit cycles (for example, oscillating between two obstacles).
- Priority schemes cannot trade off competing goals quantitatively.
- Emergent behavior from many interacting rules is hard to predict and tune.

#### Standard Mitigations

- **Hysteresis and debouncing:** use different thresholds for entering and leaving a behavior, and require the condition to hold for $N$ consecutive cycles.
- **Escape behaviors:** detect "stuck" conditions (low displacement over a time window) and trigger random turns or wall-following.
- **Minimal memory:** record recent positions or blocked headings to break cycles (the model-based reflex pattern).
- **Low-pass filtering of percepts:** reduce chatter from noisy range data.

---

### Part 2: Utility-Based Decision Systems

#### Utility Theory Foundations

A **utility function** $U$ assigns a real number to an outcome or state such that preferred outcomes receive higher values. Under uncertainty, a rational agent maximizes **expected utility (MEU)**:

$$EU(a) = \sum_{s'} P(s' \mid s, a)\,U(s')$$



$$a^* = \arg\max_a EU(a)$$

Key properties relevant to robotics:

- **Ordinal vs cardinal:** argmax selection only needs a consistent ranking, but mixing uncertainty or combining criteria requires meaningful magnitudes (cardinal utilities).
- **Risk attitude:** a concave utility over a quantity (for example, remaining battery) gives risk-averse behavior; a convex one gives risk-seeking behavior.
- **Link to reinforcement learning and MDPs:** the state-value function $V^\pi(s)$ is an expected discounted cumulative reward and plays the role of utility over states. Hand-authored utility systems are effectively a manually designed, myopic (single-step) approximation of this idea.

#### Multi-Attribute Utility

Real decisions weigh several criteria (safety, energy, time, task priority). A common additive form is:

$$U(a) = \sum_{i=1}^{n} w_i\,u_i(x_i(a)), \qquad \sum_i w_i = 1$$

where $x_i(a)$ is the raw measurement of attribute $i$ for action $a$, $u_i$ is a single-attribute utility (normalized to $[0,1]$), and $w_i$ is its weight. Additive models allow full compensation (a high score in one attribute can offset a very low score in another), which is often undesirable for safety-critical attributes. A multiplicative form removes compensation:

$$U(a) = \prod_{i=1}^{n} u_i(x_i(a))$$

Here any attribute near zero vetoes the action, which suits hard preconditions such as "battery sufficient" or "path not blocked."

#### Considerations and Response Curves

In the widely used "utility AI" pattern (popularized in game AI as Dave Mark's Infinite Axis Utility System), each action owns a set of **considerations**. Each consideration:

1. Reads a raw input (distance, battery level, time since last visit).
2. Normalizes it to $[0,1]$: $x = \mathrm{clamp}\!\left(\dfrac{raw - lo}{hi - lo}\right)$.
3. Maps it through a **response curve** to a score in $[0,1]$.

| Curve | Form | Typical use |
| --- | --- | --- |
| Linear | $y = mx + b$ | Proportional desirability |
| Quadratic / power | $y = x^p$ | Urgency that grows slowly then sharply |
| Inverse | $y = 1 - x$ | "Closer is better" for distances |
| Logistic | $y = \dfrac{1}{1 + e^{-k(x - x_0)}}$ | Soft threshold (battery "low" around 30%) |
| Step | $y = [x \ge x_0]$ | Hard preconditions |

#### Aggregation with Compensation

Multiplying many scores in $[0,1]$ biases results against actions that have more considerations, since the product shrinks with every added factor. A common correction (a "compensation factor") for $n$ considerations with raw product $S$ is:

$$m = 1 - \frac{1}{n}, \qquad S' = S + (1 - S)\,m\,S$$

For $n = 1$, $m = 0$ and the score is unchanged. For larger $n$, scores are lifted slightly toward 1 so action complexity does not penalize selection.

#### Selection Policies

| Policy | Rule | When to use |
| --- | --- | --- |
| Argmax | Highest utility wins | Deterministic, safety-relevant selection |
| Weighted random | Sample proportionally to utility | Variety, exploration, anti-predictability |
| Top-$k$ random | Pick uniformly among best $k$ | Mild variation without bad choices |
| Argmax with inertia | Boost the current action's score | Reduces dithering (recommended default) |

#### Example: Utility Arbiter for a Delivery Robot

```python
import math
from dataclasses import dataclass
from typing import Callable, List, Optional

def clamp01(x: float) -> float:
    return max(0.0, min(1.0, x))

@dataclass
class Consideration:
    name: str
    read: Callable[[dict], float]     # raw input from context
    lo: float
    hi: float
    curve: Callable[[float], float]   # maps normalized [0,1] -> [0,1]

    def score(self, ctx: dict) -> float:
        x = clamp01((self.read(ctx) - self.lo) / (self.hi - self.lo))
        return clamp01(self.curve(x))

@dataclass
class Action:
    name: str
    considerations: List[Consideration]
    weight: float = 1.0

    def utility(self, ctx: dict) -> float:
        n = len(self.considerations)
        s = 1.0
        for c in self.considerations:
            s *= c.score(ctx)
            if s == 0.0:
                return 0.0                    # veto
        m = 1.0 - 1.0 / n                     # compensation factor
        s = s + (1.0 - s) * m * s
        return s * self.weight

class UtilitySelector:
    def __init__(self, actions: List[Action], inertia: float = 1.15):
        self.actions = actions
        self.inertia = inertia
        self.current: Optional[str] = None

    def choose(self, ctx: dict):
        scores = {}
        for a in self.actions:
            u = a.utility(ctx)
            if a.name == self.current:
                u *= self.inertia             # commitment bonus
            scores[a.name] = u
        best = max(scores, key=scores.get)
        self.current = best
        return best, scores

linear = lambda x: x
inverse = lambda x: 1.0 - x
squared_inverse = lambda x: (1.0 - x) ** 2

actions = [
    Action("charge", [
        Consideration("battery_low", lambda c: c["battery"], 0, 1, squared_inverse),
    ]),
    Action("deliver", [
        Consideration("battery_ok", lambda c: c["battery"], 0, 1, linear),
        Consideration("priority", lambda c: c["priority"], 0, 10, linear),
        Consideration("proximity", lambda c: c["dist"], 0, 50, inverse),
    ]),
    Action("explore", [
        Consideration("unexplored", lambda c: c["unexplored"], 0, 1, linear),
    ], weight=0.5),
]

scenarios = {
    "A": {"battery": 0.80, "priority": 8, "dist": 10, "unexplored": 0.5},
    "B": {"battery": 0.15, "priority": 8, "dist": 10, "unexplored": 0.5},
}
for label, ctx in scenarios.items():
    best, scores = UtilitySelector(actions).choose(ctx)
    ranked = sorted(scores.items(), key=lambda kv: -kv[1])
    detail = " | ".join(f"{n} {u:.3f}" for n, u in ranked)
    print(f"{label} -> {best}: {detail}")
```

**Output**



```
A -> deliver: deliver 0.679 | explore 0.250 | charge 0.040
B -> charge: charge 0.723 | explore 0.250 | deliver 0.154
```

**Explanation:** In scenario A, the multiplicative aggregation yields $0.8 \times 0.8 \times 0.8 = 0.512$ for `deliver`, lifted to about $0.679$ by the compensation factor ($n=3$, $m \approx 0.667$). In scenario B, the low battery drives the `charge` score up through the squared-inverse curve, and simultaneously collapses `deliver` because its `battery_ok` consideration is near zero.

#### Utility in Control and Planning Layers

Utility scoring appears well beyond behavior selection:

**Trajectory scoring (Dynamic Window Approach).** DWA, a reactive local planner, samples admissible velocity pairs $(v,\omega)$ and picks the best according to a weighted objective of the form:

$$G(v,\omega) = \sigma\big(\alpha\,\mathrm{heading}(v,\omega) + \beta\,\mathrm{dist}(v,\omega) + \gamma\,\mathrm{vel}(v,\omega)\big)$$

where heading rewards alignment with the goal, dist rewards clearance from obstacles, vel rewards speed, and $\sigma$ is a smoothing or normalizing operator. This is a utility function applied to a reactive control loop, which shows the two paradigms are complementary.

**Multi-robot task allocation.** With robots $i$ and tasks $j$, a standard utility is reward minus cost:

$$u_{ij} = R_j - \lambda\,C_{ij}$$

The allocator maximizes total utility $\sum u_{ij}$ over assignments. Approaches include market-based auctions (for example, MURDOCH, TraderBots), sequential single-item auctions, consensus-based bundle algorithms (CBBA), and optimal assignment via the Hungarian algorithm when tasks and robots are one-to-one.

**Risk-aware navigation.** Costmap-based planners fold collision risk, energy, and time into a single traversal cost, which is a utility with a negative sign.

#### Stability: Preventing Dithering

When two actions have similar utilities, noise can cause rapid switching ("dithering"). Standard remedies:

- **Inertia / commitment bonus:** multiply the current action's utility by a factor greater than 1, as in the code above.
- **Switching margin:** switch from the current action $c$ to a challenger $j$ only if

$$U_j > U_c + \delta$$

- **Minimum dwell time:** forbid switching for a fixed interval after a switch (unless a safety override fires).
- **Input filtering:** apply exponential smoothing $\hat{x}_t = \alpha x_t + (1-\alpha)\hat{x}_{t-1}$ to noisy considerations.
- **Cooldowns:** prevent immediate re-selection of actions that just completed.

#### Tuning and Observability

**Tuning procedure**

1. Define each action's purpose and its **veto conditions** (hard preconditions) first.
2. Choose normalization ranges from physical limits (battery 0 to 100%, distance up to the operating radius).
3. Pick curve shapes to match intuition, then plot each curve before integrating.
4. Assign weights to express *ranking between actions*, for example "safety actions can outscore everything."
5. Run scenario sweeps in simulation, varying one input at a time, and check that decisions flip where expected.
6. Add inertia and dwell constraints last, after the raw decision boundaries look right.

**Observability.** Log, for every decision cycle, the raw inputs, each consideration score, each action utility, the chosen action, and whether inertia applied. A "utility trace" published as a ROS 2 diagnostic or JSON log turns opaque behavior into debuggable data.

---

### Part 3: Comparison of Decision Paradigms

| Property | Reactive (priority) | FSM | Behavior tree | Utility-based | Deliberative planner |
| --- | --- | --- | --- | --- | --- |
| Decision basis | Fixed rules on percept | Current state plus events | Tree structure plus conditions | Numeric scores | Search over models |
| Handles competing goals | Poorly (priority only) | Manual transitions | Manual ordering | Natively (trade-offs) | Via cost function |
| Predictability | Very high | High | High | Medium (depends on tuning) | Medium |
| Verification effort | Low | Low to medium | Medium | High (continuous space) | High |
| Scaling with behaviors | Wiring complexity | State explosion | Good (modular) | Good (add action plus considerations) | Model complexity |
| Typical latency | Microseconds to milliseconds | Milliseconds | Milliseconds | Milliseconds | Tens of ms to seconds |

**Choosing between them**

- Use **reactive priority logic** for reflexes, safety stops, and lowest-level collision avoidance.
- Use **FSMs or BTs** when task flow is explicit, ordered, and needs auditability.
- Use **utility scoring** when many behaviors compete, conditions vary continuously, and fixed priorities produce brittle behavior.
- Use **planners** when multi-step lookahead is required.

---

### Part 4: Hybrid Architecture

Practical robots layer these paradigms. The classic three-layer pattern separates a **controller** (reactive, fast), a **sequencer** (selects and sequences behaviors), and a **deliberator** (planning). Utility scoring most often lives in the sequencer role, and the reactive safety layer is deliberately kept *outside* the utility arbiter so that no tuning mistake can disable it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="780" height="440" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Hybrid Decision Stack (svg_diagram)</text>
<rect x="20" y="150" width="120" height="140" rx="8" fill="#e8f1fb" stroke="#2b5a8a" stroke-width="1.5" />
<text x="80" y="212" text-anchor="middle" fill="#111111" font-weight="bold">Sensors</text>
<text x="80" y="232" text-anchor="middle" fill="#111111">State</text>
<text x="80" y="249" text-anchor="middle" fill="#111111">Estimation</text>
<rect x="190" y="60" width="320" height="90" rx="8" fill="#fff4d6" stroke="#b58900" stroke-width="1.5" />
<text x="350" y="95" text-anchor="middle" fill="#111111" font-weight="bold">Utility Arbiter (about 5-20 Hz)</text>
<text x="350" y="117" text-anchor="middle" fill="#111111">Considerations, curves, inertia</text>
<rect x="190" y="175" width="320" height="90" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="1.5" />
<text x="350" y="210" text-anchor="middle" fill="#111111" font-weight="bold">Behavior Library (about 10-50 Hz)</text>
<text x="350" y="232" text-anchor="middle" fill="#111111">Goto, Dock, Explore, Deliver</text>
<rect x="190" y="290" width="320" height="90" rx="8" fill="#fde8e8" stroke="#c62828" stroke-width="1.5" />
<text x="350" y="325" text-anchor="middle" fill="#111111" font-weight="bold">Reactive Safety Layer (fastest)</text>
<text x="350" y="347" text-anchor="middle" fill="#111111">Stop, slow, avoid; no tuning dependency</text>
<rect x="545" y="150" width="70" height="140" rx="8" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="580" y="212" text-anchor="middle" fill="#111111" font-weight="bold">Priority</text>
<text x="580" y="232" text-anchor="middle" fill="#111111" font-weight="bold">Mux</text>
<rect x="650" y="150" width="110" height="140" rx="8" fill="#e8f1fb" stroke="#2b5a8a" stroke-width="1.5" />
<text x="705" y="212" text-anchor="middle" fill="#111111" font-weight="bold">Actuators</text>
<text x="705" y="232" text-anchor="middle" fill="#111111">Drive, Arm</text>
<line x1="140" y1="190" x2="188" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="140" y1="220" x2="188" y2="220" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="140" y1="250" x2="188" y2="335" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="350" y1="150" x2="350" y2="173" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="362" y="167" fill="#111111" font-size="11">select</text>
<line x1="510" y1="105" x2="543" y2="185" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="510" y1="220" x2="543" y2="220" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="510" y1="335" x2="543" y2="255" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="615" y1="220" x2="648" y2="220" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />

<text x="390" y="415" text-anchor="middle" fill="`#111111`" font-size="12">The safety layer bypasses the arbiter and wins at the mux (highest priority).</text>

</svg>

The following diagram shows one utility selection cycle.

```mermaid
flowchart TD
    A[Read sensors and state estimate] --> B[Filter and normalize inputs]
    B --> C[For each action: evaluate considerations]
    C --> D{Any veto score equals 0?}
    D -- Yes --> E[Action utility = 0]
    D -- No --> F[Aggregate scores with compensation]
    E --> G[Apply weights]
    F --> G
    G --> H[Apply inertia to current action]
    H --> I{Challenger exceeds current by margin and dwell time elapsed?}
    I -- Yes --> J[Switch to challenger]
    I -- No --> K[Keep current action]
    J --> L[Log utility trace and dispatch behavior]
    K --> L
    L --> A
```

#### ROS 2 Integration Pattern

A common deployment splits responsibilities across nodes:

- `reflex_layer` node: subscribes to `scan`, publishes `cmd_vel_safety` only when a hazard exists.
- `utility_arbiter` node: timer-driven (for example 10 Hz), reads state topics, selects a behavior, and activates it (for example via actions or lifecycle transitions).
- `behavior` nodes: produce `cmd_vel_nav` or manipulator commands.
- A velocity multiplexer (such as the `twist_mux` package) arbitrates command topics by priority and timeout.

**Example: reflex node**

```python
import math
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class ReflexNode(Node):
    def __init__(self):
        super().__init__("reflex_layer")
        self.declare_parameter("stop_dist", 0.35)
        self.declare_parameter("front_half_angle_deg", 40.0)
        self.sub = self.create_subscription(LaserScan, "scan", self.on_scan, 10)
        self.pub = self.create_publisher(Twist, "cmd_vel_safety", 10)

    def on_scan(self, msg: LaserScan):
        stop_dist = self.get_parameter("stop_dist").value
        half = math.radians(self.get_parameter("front_half_angle_deg").value)
        d_front = float("inf")
        for i, r in enumerate(msg.ranges):
            if not math.isfinite(r) or r < msg.range_min or r > msg.range_max:
                continue
            ang = msg.angle_min + i * msg.angle_increment
            if abs(ang) < half:
                d_front = min(d_front, r)
        if d_front < stop_dist:
            self.pub.publish(Twist())   # zero velocity; publish nothing when clear

def main():
    rclpy.init()
    rclpy.spin(ReflexNode())
    rclpy.shutdown()
```

**Example: multiplexer priorities** (parameter structure may differ across `twist_mux` versions; verify against your distribution's documentation)

```yaml
twist_mux:
  ros__parameters:
    topics:
      navigation:
        topic: cmd_vel_nav
        timeout: 0.5
        priority: 10
      safety:
        topic: cmd_vel_safety
        timeout: 0.2
        priority: 100
```

Because the safety topic publishes only when a hazard is detected and times out otherwise, the multiplexer falls back to the navigation command automatically.

---

### Safety, Real-Time, and Verification Considerations

**Safety separation**

- Implement protective stops and emergency stops in **safety-rated hardware or certified safety controllers**, not solely in application-level arbiters. Relevant standards families include ISO 13849 and IEC 61508 for safety-related control functions, ISO 10218 for industrial robots, and ISO 3691-4 for driverless industrial trucks. Editions and applicability vary, so consult current versions and a qualified safety engineer.
- A utility arbiter can *recommend* slowing or yielding, but a veto path independent of utility tuning should guarantee safe stopping.

**Timing**

- Run reflex logic at the highest rate with bounded execution time and no dynamic memory allocation in the hot path where possible.
- Utility arbiters are cheap per evaluation (roughly $O(A \cdot C)$ for $A$ actions and $C$ considerations each), so they usually run at a modest rate. Typical rate ranges are project-dependent [Inference].
- Use real-time-capable executors or dedicated threads for the reflex path, and avoid blocking calls in callbacks.

**Verification and testing**

- **Unit tests:** assert curve boundaries, monotonicity, and veto behavior.
- **Scenario tests in simulation:** sweep inputs and assert expected decision flips.
- **Property-based tests:** for example, "decreasing battery never increases the utility of `deliver`" and "the safety layer output wins whenever an obstacle is inside stop distance."
- **Replay tests:** feed recorded sensor logs through the arbiter and compare decision traces after tuning changes.

```python
def test_low_battery_prefers_charge():
    sel = UtilitySelector(actions)
    best, _ = sel.choose({"battery": 0.10, "priority": 9, "dist": 5, "unexplored": 0.9})
    assert best == "charge"

def test_deliver_utility_monotonic_in_battery():
    d = next(a for a in actions if a.name == "deliver")
    ctx = {"priority": 8, "dist": 10, "unexplored": 0.5}
    values = [d.utility({**ctx, "battery": b / 10}) for b in range(11)]
    assert all(x <= y + 1e-9 for x, y in zip(values, values[1:]))
```

---

### Common Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Oscillation between two behaviors | Near-equal utilities plus sensor noise | Inertia, margin $\delta$, dwell time, input filtering |
| Local minimum or deadlock | Cancelling vectors, concave obstacles | Stuck detection, escape behaviors, global planner assist |
| Starvation of a low-priority behavior | Fixed priority arbitration | Utility growth over time (for example, "time since last done" consideration) |
| Unexpected action chosen | Unscaled or inconsistent considerations | Normalize to $[0,1]$, plot curves, add trace logging |
| Complex actions undervalued | Product of many scores shrinks | Compensation factor or geometric mean |
| Weight creep during tuning | Ad-hoc fixes to individual scenarios | Regression scenario suite, version-controlled parameters |
| Safety behavior disabled by tuning | Safety implemented as ordinary utility action | Independent reflex layer and multiplexer priority |
| Stale inputs | Missing timestamps or dropped topics | Staleness checks that force utility to zero or trigger fallback |

---

### Design Checklist

1. Separate **hard constraints** (vetoes, reflexes) from **soft preferences** (utilities).
2. Keep the safety path simple, fast, and independent of the arbiter.
3. Normalize every consideration and document its units and range.
4. Prefer a small number of well-understood considerations per action over many marginal ones.
5. Add inertia, dwell time, and cooldowns before field tests.
6. Log full utility traces and make them replayable.
7. Maintain a scenario regression suite and re-run it after each tuning change.
8. Define fallback behavior for stale sensors and failed behaviors.

---

**Key Points**

- Reactive systems compute actions directly from current percepts, giving speed, simplicity, and predictability at the cost of foresight.
- Subsumption, motor schemas, potential fields, and voting are the canonical reactive architectures, differing mainly in how behaviors are arbitrated or blended.
- Utility-based systems score actions with considerations and response curves, then select by argmax, optionally with randomness.
- Multiplicative aggregation provides veto semantics; additive aggregation allows compensation; a compensation factor corrects the bias against actions with many considerations.
- Dithering is the characteristic failure of both paradigms, and inertia, margins, dwell times, and filtering are the standard remedies.
- The strongest designs are hybrid: a reactive safety layer with top priority, a utility arbiter for behavior selection, and optional deliberative planning above.
- Safety functions belong in independent, ideally certified, mechanisms rather than in tunable utility logic.

**Conclusion**

Reactive and utility-based decision systems solve complementary problems. Reactive logic supplies fast, verifiable protection and basic competence, while utility scoring supplies principled trade-offs among competing goals as conditions change continuously. Architects should combine them deliberately: keep reflexes simple and independent, express soft preferences through well-normalized utilities, and invest in observability and scenario-based testing so that tuned behavior remains explainable and maintainable.

**Related Topics**

- Behavior trees and hierarchical task networks as structured alternatives or complements to utility selection
- Finite state machines and hierarchical state machines for task sequencing
- Three-layer and hybrid deliberative/reactive architectures
- Dynamic Window Approach, Vector Field Histogram, and other reactive local planners
- Markov decision processes, reinforcement learning, and learned utility or value functions
- Multi-robot task allocation (auctions, CBBA, Hungarian assignment)
- Risk-aware and multi-objective decision making
- Safety architectures, safety-rated monitoring, and functional safety standards
- Decision observability, diagnostics, and replay-based testing in ROS 2
- Nav2 collision monitoring and behavior tree integration