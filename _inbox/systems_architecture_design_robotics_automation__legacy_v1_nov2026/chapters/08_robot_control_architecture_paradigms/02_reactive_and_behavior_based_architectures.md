## Reactive and Behavior Based Architectures


### Scope and Context

**Reactive architectures** couple sensing directly to acting through fast, simple computations with little or no internal world model and no explicit deliberative planning. **Behavior-based architectures** extend this idea: the robot's control system is decomposed into a collection of concurrently active **behaviors** (each a sensor-to-actuator mapping with its own goal), and overall robot performance emerges from their **coordination**, not from a central plan.

These paradigms were developed in the mid-1980s in response to the latency, brittleness, and open-loop weaknesses of Sense-Plan-Act (SPA) systems. Their guiding slogans ("the world is its own best model", "intelligence without representation") argue that frequent, direct sampling of the environment can replace expensive and error-prone internal modeling.

**Terminology refresher:**

- **Behavior**: A control law mapping sensory input (and possibly internal state) to an action or actuator command, designed to achieve or maintain a particular goal (for example, avoid obstacles, follow a wall).
- **Situatedness**: The robot is embedded in and interacts directly with its environment, rather than reasoning about an abstract model.
- **Emergence**: Complex global behavior arising from the interaction of simple local behaviors with each other and the environment.
- **Arbitration**: Selecting one behavior's output among competing candidates.
- **Command fusion**: Combining several behaviors' outputs into a single command.
- **Local minimum**: A configuration where behaviors cancel or trap the robot so it makes no progress toward its goal.

---

### 1. Reactive Control Fundamentals

#### 1.1 Sense-Act Coupling

```mermaid
flowchart LR
    ENV[Environment] --> S[Sensors]
    S --> R[Reactive Mapping<br/>stimulus to response]
    R --> A[Actuators]
    A --> ENV
```

A pure reactive controller is a function $a_k = \pi(z_k)$ from the current percept $z_k$ to action $a_k$ (memoryless), or $a_k = \pi(z_k, s_k)$ with a small internal state $s_k$. The cycle time is essentially sensor read time plus a short computation, often milliseconds.

**Key Points**

- Response latency is bounded by sensing and a trivial computation, unlike SPA's sense + model + plan latency.
- No world model means no model-mismatch failure, but also no look-ahead or memory of past events.
- Robustness arises from continuous re-sensing: transient errors are corrected on the next cycle.

#### 1.2 Example: Reactive Obstacle Avoidance

```python
def reactive_avoid(ranges, v_max=0.5, w_max=1.0, d_stop=0.3, d_slow=1.0):
    """ranges: dict with 'left', 'front', 'right' distances in meters."""
    front, left, right = ranges["front"], ranges["left"], ranges["right"]
    if front < d_stop:
        v = 0.0
        w = w_max if left > right else -w_max     # rotate toward more open side
    elif front < d_slow:
        v = v_max * (front - d_stop) / (d_slow - d_stop)   # slow proportionally
        w = 0.5 * w_max * (1 if left > right else -1)
    else:
        v, w = v_max, 0.0
    return v, w
```

No map, no path, no state: the entire controller is a piecewise function of three range readings.

#### 1.3 Braitenberg Vehicles

Braitenberg's thought-experiment vehicles wire sensors to motors directly. With two light sensors and two motors:

| Wiring | Behavior |
| --- | --- |
| Ipsilateral, excitatory | Turns away from stimulus (appears "fearful") |
| Contralateral, excitatory | Turns toward stimulus (appears "aggressive") |
| Ipsilateral, inhibitory | Approaches and slows near stimulus (appears "loving") |

Purely by wiring, apparently goal-directed behavior emerges, a demonstration of emergence without representation.

#### 1.4 Reactive Formalisms

| Formalism | Description |
| --- | --- |
| Stimulus-response rules | Condition-action tables (`IF obstacle-near THEN turn`) |
| Finite-state reactive automata | Small FSM whose transitions are driven by sensor predicates |
| Potential fields | Goal attracts, obstacles repel; robot follows the gradient of a scalar field |
| Vector Field Histogram (VFH) family | Polar histogram of obstacle density; steer toward best free sector |
| Dynamic-window / velocity-obstacle style local avoidance | Choose velocity command by scoring reachable velocities against obstacles [these blend reactive and short-horizon planning] |

---

### 2. Subsumption Architecture

#### 2.1 Core Idea

Rodney Brooks' **subsumption architecture** (mid-1980s) organizes control into **layers of competence**, each a network of augmented finite-state machines (AFSMs) running asynchronously. Higher layers can **subsume** lower ones by:

- **Suppression**: Replacing the input signal to a lower-layer module with the higher layer's signal for a period.
- **Inhibition**: Blocking the output of a lower-layer module for a period.

Lower layers remain functional on their own, so the robot degrades gracefully if higher layers fail.

```mermaid
flowchart BT
    S[Sensors] --> L0[Layer 0: Avoid Obstacles]
    S --> L1[Layer 1: Wander]
    S --> L2[Layer 2: Explore / Seek Goal]
    L1 -->|suppress input| L0
    L2 -->|suppress input| L1
    L0 --> M[Motor Command]
    L1 --> M
    L2 --> M
```

#### 2.2 Layers of Competence (Classic Example)

| Layer | Competence | Depends on |
| --- | --- | --- |
| 0 | Avoid contact with objects | Range sensors |
| 1 | Wander randomly | Layer 0 remains active for safety |
| 2 | Explore, head toward distant places | Layers 0 and 1 |
| 3+ | Map building, goal reasoning (in extensions) | Lower layers |

New layers are added incrementally without modifying working lower layers, which is a central engineering claim of the approach.

#### 2.3 Augmented Finite State Machine

Each module is a small FSM augmented with timers and registers. Modules communicate by asynchronous message passing over fixed wires, with no shared global state.

```python
class AFSM:
    """Minimal augmented FSM with a suppressible input and an inhibitable output."""
    def __init__(self):
        self.state = "IDLE"
        self.timer = 0.0
        self.suppress_until = 0.0
        self.suppress_value = None
        self.inhibit_until = 0.0

    def read_input(self, raw, now):
        return self.suppress_value if now < self.suppress_until else raw

    def step(self, raw_input, now):
        x = self.read_input(raw_input, now)
        out = self.transition(x, now)                 # subclass logic
        return None if now < self.inhibit_until else out
```

#### 2.4 Subsumption Example: Wander with Avoid

```python
def layer0_avoid(ranges):
    if ranges["front"] < 0.4:
        return (0.0, 1.0 if ranges["left"] > ranges["right"] else -1.0)  # turn away
    return None                                    # no opinion

def layer1_wander(t):
    return (0.3, 0.4 * math.sin(0.5 * t))          # meander forward

def subsumption_step(ranges, t):
    # Layer 0 (safety) overrides wander when triggered
    cmd = layer0_avoid(ranges)
    return cmd if cmd is not None else layer1_wander(t)
```

**Key Points**

- Strictly ordered priorities give predictable arbitration but limited flexibility.
- No shared world model; coordination is by wiring and priority.
- Design difficulty increases with layer count because interactions among suppression and inhibition links become hard to reason about [common criticism of the approach].

---

### 3. Behavior-Based Architecture Design

#### 3.1 Behavior Definition

A behavior can be formalized as a triple $(S, R, \beta)$: a **stimulus** space $S$, a **response** space $R$, and a mapping $\beta: S \to R$. In the schema-based (motor schema) view, the response is a vector; in the robot-control literature Arkin distinguishes **perceptual schemas** (extract percepts) from **motor schemas** (produce action).

Design principles commonly applied:

- Each behavior is **simple, modular, and independently testable**.
- Behaviors run **concurrently** and asynchronously at their own rates.
- Behaviors are **tightly coupled to sensing** and can hold small amounts of state.
- Behaviors are **organized by task competence**, not by functional modules (perception, planning, control).

```mermaid
flowchart LR
    SENS[Sensors] --> B1[Behavior: Avoid Obstacle]
    SENS --> B2[Behavior: Go To Goal]
    SENS --> B3[Behavior: Follow Wall]
    SENS --> B4[Behavior: Maintain Battery]
    B1 --> COORD[Coordination<br/>arbitration or fusion]
    B2 --> COORD
    B3 --> COORD
    B4 --> COORD
    COORD --> ACT[Actuators]
```

#### 3.2 Behavior Coordination Mechanisms

Coordination is the defining design problem, since multiple behaviors simultaneously propose conflicting actions. Two families exist.

**Competitive methods (arbitration)**: One behavior wins.

| Method | Mechanism |
| --- | --- |
| Fixed priority (subsumption) | Highest-priority active behavior wins |
| Action selection / activation networks (Maes) | Behaviors compete via activation energy that spreads through a network based on goals and state |
| Winner-take-all voting | Behavior with highest activation or utility controls actuators |
| Finite-state / temporal sequencing | Discrete states select which behavior subset is active |

**Cooperative methods (command fusion)**: Outputs are combined.

| Method | Mechanism |
| --- | --- |
| Vector summation (potential fields, motor schemas) | Weighted sum of behavior vectors |
| Voting (for example, DAMN-style arbiters) | Each behavior votes over candidate actions; the winning action maximizes the weighted vote |
| Fuzzy or utility-based blending | Fuzzy rule sets or utility functions merge preferences |
| Context-dependent blending | Weights adapt to context (for example, obstacle proximity) |

#### 3.3 Motor Schema Vector Summation

Each behavior $i$ produces a vector $\mathbf{v}_i$ with gain $g_i$. The commanded velocity direction is

$$\mathbf{v}_{\text{cmd}} = \operatorname{sat}\!\left(\sum_{i=1}^{n} g_i\, \mathbf{v}_i\right)$$

where $\operatorname{sat}(\cdot)$ limits magnitude to actuator constraints. Typical component behaviors:

- **Move-to-goal**: constant-magnitude or distance-scaled vector toward the goal.
- **Avoid-obstacle**: repulsive vector with magnitude growing as distance decreases.
- **Noise**: small random vector to escape local minima.

A common repulsive magnitude (linearly decaying within influence radius $d_0$):

$$\lVert \mathbf{v}_{\text{avoid}} \rVert = \begin{cases} 0 & d > d_0 \\ \dfrac{d_0 - d}{d_0 - r} & r < d \le d_0 \\ v_{\max} & d \le r \end{cases}$$

where $d$ is distance to the obstacle and $r$ is a safety radius.

```python
import numpy as np

def move_to_goal(pos, goal, gain=1.0):
    d = goal - pos
    n = np.linalg.norm(d)
    return gain * d / n if n > 1e-6 else np.zeros(2)

def avoid_obstacle(pos, obs, d0=1.0, r=0.3, gain=1.5):
    d = np.linalg.norm(pos - obs)
    if d > d0: return np.zeros(2)
    mag = 1.0 if d <= r else (d0 - d) / (d0 - r)
    return gain * mag * (pos - obs) / max(d, 1e-6)

def coordinate(pos, goal, obstacles, noise_gain=0.1, vmax=0.6):
    v = move_to_goal(pos, goal)
    for o in obstacles:
        v += avoid_obstacle(pos, o)
    v += noise_gain * np.random.randn(2)
    n = np.linalg.norm(v)
    return v if n <= vmax else vmax * v / n       # saturate
```

**Output** (behavior): the robot moves toward the goal while bending around obstacles. Exact trajectories depend on gains, noise, and obstacle layout.

#### 3.4 Potential Field Formulation

An artificial potential field defines

$$U(\mathbf{q}) = U_{\text{att}}(\mathbf{q}) + U_{\text{rep}}(\mathbf{q}), \qquad \mathbf{F}(\mathbf{q}) = -\nabla U(\mathbf{q})$$

with a quadratic attractive term

$$U_{\text{att}}(\mathbf{q}) = \tfrac{1}{2}\,k_a\,\lVert \mathbf{q} - \mathbf{q}_g \rVert^2$$

and a repulsive term for each obstacle within influence distance $\rho_0$

$$U_{\text{rep}}(\mathbf{q}) = \begin{cases} \tfrac{1}{2}\,k_r \left(\dfrac{1}{\rho(\mathbf{q})} - \dfrac{1}{\rho_0}\right)^2 & \rho(\mathbf{q}) \le \rho_0 \\ 0 & \rho(\mathbf{q}) > \rho_0 \end{cases}$$

where $\rho(\mathbf{q})$ is the distance to the nearest obstacle. The robot follows the negative gradient.

**Known failure modes**: local minima where attractive and repulsive forces cancel (for example, a U-shaped obstacle or a symmetric corridor), oscillation in narrow passages, and no path through gaps when repulsion fields overlap. Mitigations include noise or random walk escape behaviors, navigation functions (which are free of spurious minima under assumptions on the environment), and a higher-level layer that detects lack of progress.

---

### 4. Prominent Behavior-Based Frameworks

| Framework | Key ideas |
| --- | --- |
| Subsumption (Brooks) | Layered AFSMs, suppression and inhibition, no world model |
| Motor schemas (Arkin) | Perceptual and motor schemas, vector summation, gains adapted by context |
| Activation networks (Maes) | Behaviors linked by predecessor, successor, and conflictor links; activation spreads to select actions |
| DAMN (Rosenblatt) | Distributed arbiter: behaviors vote on actions, a mode manager weights behaviors |
| Colony architecture (Connell) | Subsumption variant using suppression only |
| Behavior trees | Hierarchical, modular execution structure (see below) |
| Learning-based behavior selection | Behaviors or coordination weights learned by reinforcement learning |

---

### 5. Behavior Trees as a Modern Behavior-Based Structure

A **behavior tree (BT)** is a directed tree evaluated by periodic **ticks** from the root. Each node returns `SUCCESS`, `FAILURE`, or `RUNNING`.

| Node type | Semantics |
| --- | --- |
| Sequence (→) | Ticks children in order; fails on first failure, succeeds when all succeed |
| Fallback / Selector (?) | Ticks children in order; succeeds on first success, fails when all fail |
| Parallel | Ticks multiple children, succeeds or fails by a threshold policy |
| Decorator | Modifies one child (invert, retry, timeout, rate limit) |
| Condition | Reads state, returns `SUCCESS` or `FAILURE`, no side effects |
| Action | Performs work, returns `RUNNING` until done |

```mermaid
flowchart TD
    ROOT[Fallback] --> SAFE[Sequence: Safety]
    ROOT --> TASK[Sequence: Task]
    ROOT --> IDLE[Action: Idle]
    SAFE --> C1{Condition: Obstacle Near?}
    SAFE --> A1[Action: Stop and Back Off]
    TASK --> C2{Condition: Goal Known?}
    TASK --> A2[Action: Navigate To Goal]
```

Because the tree is re-ticked from the root at each cycle, high-priority reactive branches (safety) are re-evaluated continually and can preempt lower-priority ongoing actions, giving reactive responsiveness with hierarchical structure. BTs are widely used in game AI and robotics (for example, in ROS 2 navigation stacks through BehaviorTree.CPP-style libraries).

```python
class Sequence:
    def __init__(self, *children): self.children = children
    def tick(self, bb):
        for c in self.children:
            s = c.tick(bb)
            if s != "SUCCESS":
                return s            # FAILURE or RUNNING propagates
        return "SUCCESS"

class Fallback:
    def __init__(self, *children): self.children = children
    def tick(self, bb):
        for c in self.children:
            s = c.tick(bb)
            if s != "FAILURE":
                return s            # SUCCESS or RUNNING stops evaluation
        return "FAILURE"
```

---

### 6. Comparing Coordination Strategies

| Criterion | Priority arbitration | Vector fusion | Voting | Behavior tree |
| --- | --- | --- | --- | --- |
| Predictability | High | Moderate | Moderate | High |
| Smooth blended motion | Low | High | Moderate to high | Low (switching) |
| Behaviors conflict | One wins | May cancel (local minima) | Compromise action chosen | Priority order decides |
| Tuning burden | Low | High (gains) | Moderate (weights) | Moderate (structure) |
| Verifiability | Easier | Harder (emergent) | Moderate | Easier (explicit structure) |

---

### 7. Strengths of Reactive and Behavior-Based Architectures

- **Fast response**: Latency limited to sensing and simple computation.
- **Robustness to model error and noise**: No brittle world model; continuous re-sensing corrects errors.
- **Graceful degradation**: Lower layers continue functioning if higher ones fail.
- **Modularity and incremental development**: Behaviors can be developed, tested, and added independently on real hardware.
- **Low computational and memory cost**: Suitable for small microcontrollers.
- **Parallelism**: Natural mapping to concurrent processes or hardware.
- **Suitability for dynamic, unstructured environments** where models quickly become stale.

---

### 8. Limitations and Failure Modes

#### 8.1 No Look-Ahead or Long-Term Reasoning

Reactive systems cannot reason about distant goals, resources, or multi-step tasks, so they can wander, loop, or take suboptimal routes. Sequencing tasks (fetch, then deliver) requires added state or a higher layer.

#### 8.2 Local Minima and Livelock

Behaviors may cancel each other's outputs, trapping the robot. Example: attraction toward a goal behind a wall balances against repulsion from the wall. Mitigation: escape behaviors, random noise, progress monitors, and hybrid planning.

#### 8.3 Unpredictable Emergent Behavior

Global behavior is a consequence of interactions among behaviors and the environment, so it is hard to predict analytically and hard to verify or certify. Design typically relies on empirical tuning and extensive testing rather than formal guarantees [general characterization; formal methods for specific behavior compositions exist].

#### 8.4 Coordination and Scalability

As behavior count grows, the number of potential interactions grows combinatorially, and hand-tuned priorities or gains become fragile. Subsumption layers beyond a modest number are noted in the literature as difficult to manage.

#### 8.5 Sensor Aliasing and Perceptual Limits

With no memory or model, distinct situations that produce identical percepts (perceptual aliasing) receive identical responses, even when different actions would be appropriate. Adding internal state or history resolves some cases.

#### 8.6 Limited Learning, Explanation, and Communication

There is no explicit representation to explain decisions to a human, exchange information with other robots, or reuse knowledge across tasks.

---

### 9. Timing and Stability Analysis

For a purely reactive proportional steering law with a sensing-to-actuation delay $\tau$ and gain $K$, a simple linearized heading loop $\dot\theta = K(\theta_d - \theta)$ has response time constant $1/K$. Adding a pure delay $\tau$ contributes phase lag $\omega\tau$ at frequency $\omega$, so the loop remains stable only if $K\tau$ is sufficiently small. A widely used sufficient condition for the first-order-plus-delay loop $G(s) = K e^{-s\tau}/s$ is

$$K\tau < \frac{\pi}{2}$$

**Example**: With a sensing-plus-actuation delay of $\tau = 50\ \text{ms}$, the gain must satisfy $K < \pi / (2 \times 0.05) \approx 31.4\ \text{s}^{-1}$ for the linearized loop to be stable; practical designs use a much lower value to retain phase margin. A reactive layer with 50 ms delay and a 1.5 m/s robot reacts after $1.5 \times 0.05 = 0.075\ \text{m}$ of travel, far less than an SPA loop with an 800 ms latency ($1.2\ \text{m}$).

---

### 10. Worked Example: Reactive Delivery Robot in a Corridor

**Task**: Move along a corridor toward a target while avoiding people and walls, with no map.

**Behaviors**

| Behavior | Input | Output | Priority |
| --- | --- | --- | --- |
| Emergency stop | Front range < 0.25 m | Zero velocity | 1 (highest) |
| Avoid obstacle | Range array | Repulsive vector | 2 |
| Follow corridor center | Left/right wall distances | Steering to balance distances | 3 |
| Go forward | None | Constant forward velocity | 4 (lowest) |

```python
def corridor_controller(ranges):
    # 1. emergency stop (highest priority, arbitration)
    if ranges["front"] < 0.25:
        return 0.0, 0.0
    # 2-4. cooperative fusion of lower behaviors
    v = 0.4                                          # go forward
    w = 1.2 * (ranges["left"] - ranges["right"])     # center in corridor (P control)
    if ranges["front"] < 1.0:
        v *= (ranges["front"] - 0.25) / 0.75         # slow near obstacles
        w += 0.8 * (1 if ranges["left"] > ranges["right"] else -1)
    return v, max(-1.0, min(1.0, w))
```

This mixed design uses **priority arbitration** for safety and **command fusion** for smooth motion. Failure case: a dead-end corridor produces a stop or oscillation, because no behavior reasons about the route. A hybrid extension adds a deliberative or sequencing layer that detects the lack of progress and triggers a turnaround behavior.

---

### 11. Design Methodology for Behavior-Based Systems

1. **Define the task and environment**, and enumerate needed competences (survival, navigation, task).
2. **Identify behaviors** and assign them to layers or groups, with safety-related behaviors at the highest priority.
3. **Specify each behavior** by stimulus, response, and activation conditions.
4. **Select a coordination method** (priority, fusion, voting, behavior tree).
5. **Implement and test each behavior in isolation** on hardware or simulation, then in combination.
6. **Add behaviors incrementally**, re-validating lower competences after each addition.
7. **Instrument**: log behavior activations, outputs, and arbitration results for diagnosis.
8. **Tune** gains and thresholds using recorded data and randomized scenarios.
9. **Add progress monitoring** to detect livelock and trigger escape strategies.

**Testing checklist**: each behavior in isolation; pairwise interactions; overload of sensory input; sensor dropouts; symmetric obstacle configurations that provoke local minima; latency and jitter injection.

---

### 12. Relationship to Deliberative and Hybrid Architectures

| Aspect | Reactive | Behavior-Based | Deliberative (SPA) | Hybrid |
| --- | --- | --- | --- | --- |
| World model | None | Minimal or distributed | Central, explicit | Present in upper layer |
| Planning | None | None or limited | Core mechanism | Upper layer |
| Response time | Very fast | Fast | Slow | Fast low-level, slow high-level |
| Goal handling | Implicit | Emergent, coordinated | Explicit | Explicit |
| Scalability to complex tasks | Low | Moderate | High | High |
| Robustness to model error | High | High | Low | High |

```mermaid
flowchart TB
    DELIB[Deliberative Layer<br/>planning, goals]
    SEQ[Sequencer<br/>activates and configures behaviors]
    BEH[Behavior Layer<br/>concurrent reactive behaviors]
    DELIB --> SEQ --> BEH
    BEH -->|status, failures| SEQ
    BEH --> ACT[Actuators]
    SENS[Sensors] --> BEH
```

Most practical systems combine both: the behavior layer provides fast, robust, safety-critical responses, while a sequencer or planner selects and parameterizes behaviors (for example, changing gains or enabling behaviors depending on the current task phase). This is the structure of three-layer and many modern robotic software stacks.

---

### 13. Modern Relevance and Extensions

- **Local navigation and collision avoidance** in mobile robots (dynamic-window, velocity-obstacle, and VFH-style reactive layers under global planners).
- **Behavior trees** as the dominant task-level structure in current ROS 2-based systems and game AI.
- **Reflex and safety layers** in manipulators and collaborative robots (collision reaction, force and torque limits, speed and separation monitoring).
- **Swarm and multi-robot systems**: Simple local rules produce collective behaviors (flocking, aggregation, formation).
- **Learned behaviors**: Reinforcement or imitation learning produces low-level skills, with reactive coordination or a symbolic layer selecting among them. Learned policies are often reactive functions $a = \pi_\theta(o)$, inheriting both the speed and the lack of guarantees of reactive control unless combined with safety filters or monitors.
- **Control barrier functions and shielding** as formal safety layers over reactive or learned controllers.

**Key Points**

- Reactive architectures map sensing directly to action with minimal or no internal model, achieving fast response and robustness at the cost of look-ahead and long-term reasoning.
- Behavior-based architectures decompose control into concurrent behaviors and rely on coordination (arbitration or fusion) to produce coherent overall behavior.
- Subsumption uses layered competences with suppression and inhibition; motor schemas use vector summation; behavior trees provide a hierarchical, re-evaluated structure with explicit priority.
- The central design difficulties are coordination, local minima, emergent-behavior predictability, and scalability of hand-tuned interactions.
- Safety-critical reflexes benefit from the reactive approach because their latency is bounded and short, while goal-directed reasoning is best handled by a deliberative or sequencing layer.
- Timing analysis must include sensing and actuation delays, since a fast reactive loop can still destabilize if gain and delay are mismatched.

**Conclusion**

Reactive and behavior-based architectures established that tight, continuous sensor-action coupling can deliver robust, real-time robot behavior without an elaborate world model. Their limits (no foresight, local minima, hard-to-predict emergence) explain why modern systems place them beneath sequencing and deliberative layers rather than in isolation. Effective practice treats behaviors as reusable, testable competences, chooses coordination mechanisms deliberately, monitors for lack of progress, and validates timing and interaction effects on the target platform, since behavior varies with sensors, actuators, tuning, and environment.

**Related Topics**

- Hybrid Three-Layer Architectures (Controller, Sequencer, Deliberator)
- Behavior Trees and Hierarchical State Machines
- Potential Fields, Navigation Functions, and Local Minima Escape
- Dynamic Window Approach and Velocity Obstacles
- Swarm Robotics and Collective Behavior
- Reinforcement Learning for Robot Skills
- Control Barrier Functions and Runtime Safety Shields
- Perceptual Aliasing and Memory in Reactive Systems
- Action Selection and Utility-Based Arbitration
- Subsumption Implementation on Microcontrollers