## Subsumption and Behavior Based Architectures


### Overview

**Behavior-based robotics** is a control paradigm in which a robot's overall competence emerges from the concurrent operation of many simple, tightly coupled **behaviors**, each mapping sensing to action for one specific purpose. The **subsumption architecture**, introduced by Rodney Brooks in the mid-1980s at MIT, is the most influential concrete instance. It organizes behaviors into **layers of competence**, where higher layers can override (subsume) lower layers without the lower layers needing to know about them.

Behavior-based approaches emerged as a reaction to the limitations of Sense-Plan-Act (SPA) control, a sequential cycle in which sensors update an explicit world model, a planner computes actions, and an executor carries them out. Brooks argued that explicit world models are costly, fragile, and slow, and that "the world is its own best model."

**Key Points**

- Behaviors are the fundamental unit: small, reusable, sensor-to-actuator control laws.
- Subsumption stacks behaviors into layers of competence with priority-based override.
- Behavior-based architectures generally avoid a central, symbolic world model.
- Complex overall behavior is *emergent* from behavior interaction and environment interaction.
- The approach yields fast reaction, robustness, and incremental extensibility, at the cost of foresight and predictability.

### Foundational Principles

| Principle | Meaning |
| --- | --- |
| **Situatedness** | The robot acts within the real world and responds to its immediate stimuli rather than to abstract descriptions |
| **Embodiment** | The robot has a physical body whose dynamics and sensing shape its behavior |
| **Decomposition by activity** | The system is split into behaviors (avoid, wander, follow) rather than functional modules (perceive, model, plan, act) |
| **Incremental construction** | Build and debug a lower layer completely before adding the next |
| **Minimal representation** | Use little or no global state; let the environment supply information through sensing |
| **Emergence** | Sophisticated behavior arises from the interplay of simple behaviors and the world |

```mermaid
flowchart LR
    subgraph SPA[Functional decomposition - SPA]
        direction LR
        A1[Perceive] --> A2[Model] --> A3[Plan] --> A4[Execute] --> A5[Act]
    end
    subgraph BB[Behavioral decomposition - Subsumption]
        direction TB
        B1[Explore]
        B2[Wander]
        B3[Avoid Obstacles]
    end
```

In the functional view, all data flows through one pipeline. In the behavioral view, each behavior connects sensing to action independently and in parallel.

### Core Concepts and Terminology

**Behavior**

A control law that maps sensor input to actuator output to achieve or maintain a goal (for example, "keep distance from wall").

**Layer of Competence**

A level of overall behavior the robot can exhibit (avoid collisions, wander, explore, build maps). Each level includes the ones below it.

**Augmented Finite State Machine (AFSM)**

The original implementation unit of subsumption: a finite state machine augmented with registers, timers, and the ability to receive suppression and inhibition signals on its wires.

**Suppression**

A higher-layer signal that replaces the *input* to a lower-layer module for a period of time.

**Inhibition**

A higher-layer signal that blocks the *output* of a lower-layer module for a period of time.

**Arbitration (Action Selection / Command Fusion)**

The mechanism that combines or selects among behavior outputs when several are active.

**Emergent Behavior**

Behavior of the whole system that is not explicitly programmed in any single component.

**Local Minimum**

A configuration in which behaviors cancel each other or trap the robot with no means of escape.

### The Subsumption Architecture

#### Layers of Competence

Brooks described building a mobile robot in incremental levels. A representative decomposition:

| Level | Competence | Example Behavior |
| --- | --- | --- |
| 0 | Avoid contact with objects | Halt or turn away when range sensors detect a close object |
| 1 | Wander aimlessly | Choose a random heading periodically |
| 2 | Explore the world | Head toward distant, reachable places |
| 3 | Build and use a map | Record and navigate between landmarks |

Each level is a complete, working control system. Adding level *n+1* never requires modifying level *n*, only interfacing to it.

```mermaid
flowchart BT
    S[Sensors] --> L0
    S --> L1
    S --> L2
    L0[Level 0: Avoid Obstacles] --> M[Motors]
    L1[Level 1: Wander] -- suppress input / inhibit output --> L0
    L2[Level 2: Explore] -- suppress input / inhibit output --> L1
    L1 --> M
    L2 --> M
```

#### Suppression and Inhibition

These two operators are the defining mechanism of subsumption.

| Operator | Acts On | Effect |
| --- | --- | --- |
| **Suppress** | Input wire of a lower module | The higher-layer signal *replaces* the lower module's normal input for a time interval |
| **Inhibit** | Output wire of a lower module | The lower module's output is *blocked* for a time interval |

Both operators are typically **time-limited**: if the higher layer stops asserting the signal, the lower layer resumes its normal function. This property gives graceful fallback, because lower layers continue to function independently if higher layers fail or fall silent.

#### Architectural Properties

- **No central controller and no shared global state.** Modules communicate through simple message wires.
- **Asynchronous, concurrent execution.** Each AFSM runs independently.
- **Bottom-up robustness.** A working level 0 is preserved regardless of what higher levels do.
- **Layered independence.** Higher layers may use lower layers as "skills" but the lower layers do not depend on higher ones.

### Implementing Subsumption

#### AFSM Sketch

The following Python sketch models an AFSM with a timed suppression on its input. It illustrates the concept and is not a faithful reproduction of Brooks' original behavior language.

```python
import time

class Wire:
    """A message wire carrying the latest value with a timestamp."""
    def __init__(self):
        self.value = None
        self.stamp = 0.0

    def write(self, value):
        self.value = value
        self.stamp = time.monotonic()

    def read(self, max_age=None):
        if self.value is None:
            return None
        if max_age is not None and time.monotonic() - self.stamp > max_age:
            return None
        return self.value


class SuppressNode:
    """
    Output = suppressor value if the suppressor is recently active,
    otherwise the normal input. Suppression expires after `duration` seconds.
    """
    def __init__(self, normal, suppressor, duration=0.5):
        self.normal = normal
        self.suppressor = suppressor
        self.duration = duration

    def output(self):
        override = self.suppressor.read(max_age=self.duration)
        return override if override is not None else self.normal.read()


class InhibitNode:
    """Output is blocked while the inhibitor is recently active."""
    def __init__(self, source, inhibitor, duration=0.5):
        self.source = source
        self.inhibitor = inhibitor
        self.duration = duration

    def output(self):
        if self.inhibitor.read(max_age=self.duration) is not None:
            return None
        return self.source.read()
```

#### A Three-Layer Mobile Robot

```python
import random

def avoid(sensors):
    """Level 0: back away and turn when something is very close."""
    if sensors["front_range_m"] < 0.35:
        return {"v": -0.05, "omega": 1.2}
    return None

class Wander:
    """Level 1: pick a random heading every few seconds."""
    def __init__(self, period_s=3.0):
        self.period_s = period_s
        self.last = 0.0
        self.omega = 0.0

    def __call__(self, sensors, now):
        if now - self.last > self.period_s:
            self.omega = random.uniform(-0.8, 0.8)
            self.last = now
        return {"v": 0.25, "omega": self.omega}

def explore(sensors):
    """Level 2: head toward a distant open direction if one is known."""
    heading = sensors.get("open_space_bearing_rad")
    if heading is None:
        return None
    return {"v": 0.35, "omega": 1.0 * heading}

def subsumption_step(sensors, wander, now):
    # Highest layer that speaks wins, except level 0 reflexes always override motion
    reflex = avoid(sensors)
    if reflex is not None:
        return reflex                       # level 0 protects the robot
    goal_cmd = explore(sensors)
    if goal_cmd is not None:
        return goal_cmd                     # level 2 suppresses level 1
    return wander(sensors, now)             # level 1
```

Notice a subtlety: in Brooks' formulation, *higher layers subsume lower ones*, yet in practice most implementations keep collision-avoidance reflexes able to override everything. Different implementations resolve this differently (through inhibiting the higher layer's outputs from within level 0, or through a dedicated safety layer), and the choice is a design decision rather than a fixed rule.

### The Broader Behavior-Based Family

Subsumption is one member of a larger family. The key design question in any behavior-based system is **how behavior outputs are combined**.

| Architecture | Arbitration Mechanism | Key Idea |
| --- | --- | --- |
| **Subsumption (Brooks)** | Priority-based suppression and inhibition | Layered competence, wire-level override |
| **Motor Schemas (Arkin)** | Vector summation with gains | Each behavior emits a vector; the weighted sum is the command |
| **Potential Fields** | Vector summation | Attractive goal and repulsive obstacles as a field |
| **DAMN (Rosenblatt)** | Voting | Behaviors vote over candidate actions; a mediator selects the winner |
| **Activation Networks (Maes)** | Winner-take-all via activation spreading | Behaviors compete based on activation levels |
| **Fuzzy Behavior Blending** | Fuzzy rule combination | Context-dependent weighting of behaviors |
| **Colony Architecture (Connell)** | Subsumption variant | Simplified suppression with more flexible layering |
| **Circuit Architecture (Kaelbling and Rosenschein)** | Compiled logical circuits | Declarative specification compiled to reactive circuits |

```mermaid
flowchart TD
    B[Behavior Outputs] --> AR{Arbitration Type}
    AR --> PR[Priority-based]
    AR --> SUM[Vector Summation]
    AR --> VOTE[Voting]
    AR --> ACT[Activation-based Selection]
    PR --> P1[Subsumption]
    SUM --> S1[Motor Schemas]
    SUM --> S2[Potential Fields]
    VOTE --> V1[DAMN]
    ACT --> A1[Maes Networks]
```

### Arbitration Approaches in Detail

#### Priority-Based (Competitive)

Only one behavior controls the actuators at a time, chosen by fixed or dynamic priority.

- **Pros:** predictable, simple, easy to reason about safety overrides.
- **Cons:** discards information from losing behaviors; can produce abrupt switching.

#### Vector Summation (Cooperative)

All active behaviors contribute simultaneously, and their outputs are combined.

$$\vec{u} = \sum_{i=1}^{n} g_i \, \vec{v}_i$$

Here $\vec{v}_i$ is the output vector of behavior $i$ and $g_i$ is its gain.

- **Pros:** smooth blended motion; uses information from all behaviors.
- **Cons:** conflicting vectors can cancel (local minima); gain tuning is laborious.

**Example: motor-schema style blending**

```python
import numpy as np

def move_to_goal(robot, goal, gain=1.0):
    v = np.asarray(goal, float) - np.asarray(robot, float)
    n = np.linalg.norm(v)
    return gain * v / n if n > 1e-6 else np.zeros(2)

def avoid_obstacle(robot, obstacle, radius=1.0, gain=1.5):
    diff = np.asarray(robot, float) - np.asarray(obstacle, float)
    d = np.linalg.norm(diff)
    if d >= radius or d < 1e-6:
        return np.zeros(2)
    return gain * (radius - d) / radius * (diff / d)

def noise(rng, gain=0.15):
    return gain * rng.normal(size=2)

def blend(robot, goal, obstacles, rng):
    command = move_to_goal(robot, goal)
    for obs in obstacles:
        command += avoid_obstacle(robot, obs)
    command += noise(rng)      # noise helps escape shallow local minima
    return command
```

Adding small random noise is a known technique for escaping some local minima, though it offers no guarantee.

#### Voting

Each behavior scores or votes on a discrete set of candidate actions (for example, steering angles), and the action with the highest combined score is executed.

$$a^{*} = \arg\max_{a \in A} \sum_{i=1}^{n} w_i \, s_i(a)$$

Here $s_i(a)$ is behavior $i$'s score for action $a$ and $w_i$ is its weight.

**Example: steering-angle voting**

```python
import numpy as np

ANGLES = np.linspace(-np.pi / 3, np.pi / 3, 25)

def vote_goal(goal_bearing):
    return np.exp(-((ANGLES - goal_bearing) ** 2) / 0.2)

def vote_avoid(range_by_angle, safe=0.8):
    # low score for headings pointing at close obstacles
    return np.clip(range_by_angle / safe, 0.0, 1.0)

def select_heading(goal_bearing, range_by_angle, w_goal=1.0, w_avoid=2.0):
    total = w_goal * vote_goal(goal_bearing) + w_avoid * vote_avoid(range_by_angle)
    return ANGLES[np.argmax(total)]
```

#### Activation-Based Selection

Behaviors accumulate activation from sensor conditions and goals, and the most activated behavior acts. This supports opportunistic and goal-sensitive switching but is harder to tune and analyze.

### Comparison of Arbitration Strategies

| Criterion | Priority-Based | Vector Summation | Voting | Activation-Based |
| --- | --- | --- | --- | --- |
| **Output smoothness** | Low (switching) | High | Medium to high | Low to medium |
| **Predictability** | High | Medium | Medium | Low |
| **Uses all behaviors' information** | No | Yes | Yes | Partial |
| **Tuning effort** | Low | High (gains) | Medium (weights) | High |
| **Local-minimum risk** | Medium | High | Medium | Medium |
| **Safety override clarity** | Very clear | Weak unless separated | Moderate | Weak |
| **Typical fit** | Reflex safety layers | Continuous navigation | Steering selection | Goal-driven action choice |

### Behavior-Based Architecture Structure

```mermaid
flowchart LR
    SENS[Sensors] --> PERC[Behavior-specific perception]
    PERC --> B1[Behavior 1]
    PERC --> B2[Behavior 2]
    PERC --> B3[Behavior 3]
    B1 --> COORD[Coordination / Arbitration]
    B2 --> COORD
    B3 --> COORD
    COORD --> ACT[Actuator commands]
    ACT --> ENV[Environment]
    ENV --> SENS
```

A distinguishing feature: **perception is behavior-specific.** Each behavior extracts only the information it needs (for example, "distance to nearest obstacle ahead") rather than sharing a single unified world model.

### Designing a Behavior-Based System

Follow a repeatable design process.

1. **Define the task and environment.** Identify hazards, dynamics, and what "success" looks like.
2. **Enumerate behaviors** by asking what the robot must *do* (avoid, follow, dock, seek), not what it must *compute*.
3. **Specify each behavior's stimulus and response.** Define the sensor conditions and resulting motion.
4. **Choose an arbitration scheme** based on how behaviors should combine.
5. **Order or weight behaviors.** Place safety behaviors at the highest override authority.
6. **Build and test bottom-up.** Verify each behavior alone, then combinations, then the complete system.
7. **Tune in the target environment,** using simulation first and hardware next.

**Example: behavior specification table (warehouse cart robot)**

| Behavior | Stimulus | Response | Priority |
| --- | --- | --- | --- |
| EmergencyStop | Bumper pressed or range under 0.15 m | Zero velocity | 1 (highest) |
| AvoidObstacle | Range under 0.6 m | Slow and steer away | 2 |
| FollowLine | Line sensor offset | Steer to null offset | 3 |
| DockToCharger | Battery low and charger beacon seen | Approach beacon | 4 |
| Idle | None active | Stop or creep | 5 (lowest) |

### Strengths and Limitations

**Strengths**

- **Fast response:** no planning bottleneck between sensing and action.
- **Robustness:** works with noisy sensors and changing environments.
- **Modularity:** behaviors are developed, tested, and reused independently.
- **Incremental extensibility:** new competence is added without restructuring the old.
- **Low compute needs:** suitable for microcontrollers.
- **Graceful degradation:** lower layers keep working if higher layers fail.

**Limitations**

- **No foresight:** cannot reason about distant goals, sequencing, or resource use.
- **Local minima and oscillation:** conflicting behaviors can stall or dither.
- **Emergent behavior is hard to predict and verify,** and formal guarantees are difficult.
- **Scaling difficulty:** interaction complexity among behaviors can grow quickly as their number increases [Inference: the growth rate depends on the coupling pattern].
- **Limited memory and representation:** poor fit for tasks needing maps, symbols, or long-term state.
- **Parameter tuning burden:** especially for vector-summation schemes.

### Common Pitfalls

**Key Points**

- **Oscillation near obstacles:** competing avoid and goal behaviors cause dithering. Use hysteresis, damping, or a persistence timer.
- **Local-minimum entrapment:** add escape behaviors (random walk, wall-follow, backtrack) or a higher-level planner.
- **Priority inversion in design:** placing a non-safety behavior above a safety behavior.
- **Hidden shared state:** behaviors secretly coupling through global variables defeats modularity.
- **Untested behavior interactions:** each behavior passes alone but combinations fail. Test pairs and triples.
- **Timing assumptions:** suppression durations that are too short cause flicker; too long cause sluggishness.
- **Gain drift across platforms:** tuned constants rarely transfer between robots without re-tuning.

**Example: hysteresis to reduce behavior chatter**

```python
class LatchedBehavior:
    """Keeps a behavior active for a minimum time after triggering."""
    def __init__(self, behavior, min_active_s=0.7):
        self.behavior = behavior
        self.min_active_s = min_active_s
        self.active_until = 0.0

    def __call__(self, sensors, now):
        cmd = self.behavior(sensors)
        if cmd is not None:
            self.active_until = now + self.min_active_s
            self.last_cmd = cmd
            return cmd
        if now < self.active_until:
            return self.last_cmd
        return None
```

### Worked Example: Wall-Following Delivery Robot

**Scenario:** A small robot must travel along corridors, avoid obstacles, and dock at a charger when its battery is low.

**Behaviors and layers**

| Layer | Behavior | Notes |
| --- | --- | --- |
| 0 | Avoid | Reflex: stop and turn away when near an obstacle |
| 1 | Follow wall | Maintain a fixed lateral distance to the wall |
| 2 | Dock | Suppress wall following when battery is low and beacon is visible |

```mermaid
flowchart TD
    RANGE[Range sensors] --> AVOID[Level 0: Avoid]
    RANGE --> WALL[Level 1: Follow Wall]
    BEACON[Beacon sensor] --> DOCK[Level 2: Dock]
    BATT[Battery level] --> DOCK
    DOCK -- suppress --> WALL
    AVOID -- inhibit --> WALL
    AVOID --> MUX[Output selection]
    WALL --> MUX
    DOCK --> MUX
    MUX --> MOTORS[Motors]
```

**Example implementation**

```python
def avoid(s):
    if s["front_m"] < 0.30:
        return {"v": 0.0, "omega": 1.0 if s["left_m"] > s["right_m"] else -1.0}
    return None

def follow_wall(s, target=0.5, kp=2.0):
    error = s["right_m"] - target
    return {"v": 0.3, "omega": -kp * error}

def dock(s):
    if s["battery_pct"] < 20 and s.get("beacon_bearing_rad") is not None:
        return {"v": 0.2, "omega": 1.5 * s["beacon_bearing_rad"]}
    return None

def control(s):
    return (
        avoid(s)                # reflex has final authority over motion
        or dock(s)              # low battery suppresses wall following
        or follow_wall(s)       # default competence
    )
```

**Output** (representative behavior on the sensor readings shown):

| Sensor State | Selected Command |
| --- | --- |
| front 0.25 m, left 0.8 m, right 0.4 m, battery 80% | Avoid: v 0.0, omega +1.0 (turn left) |
| front 2.0 m, right 0.6 m, battery 80% | Follow wall: v 0.3, omega -0.2 |
| front 2.0 m, right 0.5 m, battery 15%, beacon at 0.2 rad | Dock: v 0.2, omega 0.3 |

Exact numeric outputs depend on the thresholds and gains chosen; the table demonstrates which behavior wins in each condition.

### Behavior-Based Systems in Modern Robotics Practice

Pure subsumption is uncommon in current large systems, but its ideas persist in several forms.

| Modern Practice | Behavior-Based Idea Preserved |
| --- | --- |
| **Reactive safety layers** (collision monitors, velocity limiters) | Highest-priority reflex overriding higher-level commands |
| **Behavior trees** (BehaviorTree.CPP, py_trees, Nav2) | Modular, reusable, reactive behaviors with priority-like fallbacks |
| **Local planners and controllers** (DWA, TEB, MPPI) | Continuous sensor-driven reactive navigation |
| **Hybrid three-layer architectures** | Behavior-based reactive layer beneath a planner and sequencer |
| **Swarm and multi-robot systems** | Simple local behaviors producing collective emergent behavior |
| **Learned policies** (reinforcement or imitation learning) | Sensor-to-action mapping without explicit world model, often wrapped by safety layers |

**Example: ROS 2 style safety override (conceptual)**

```plaintext
Nav2 controller  --(cmd_vel_nav)-->  Velocity Smoother  --> Collision Monitor --(cmd_vel)--> Base driver
                                                              ^
                                        Laser / point cloud --+   (reflex: slow, stop, or limit velocity)
```

The collision monitor plays the role of a level-0 behavior: it can modify or stop motion regardless of what higher layers command. Package names and topic names vary by ROS 2 distribution and configuration.

### Testing and Verification

| Technique | Purpose |
| --- | --- |
| **Per-behavior unit tests** | Verify stimulus-response for each behavior in isolation |
| **Pairwise interaction tests** | Detect oscillation and cancellation between behaviors |
| **Scenario simulation** | Exercise U-shaped traps, narrow doors, dynamic obstacles |
| **Monte Carlo and randomized runs** | Expose rare emergent failures |
| **Hardware-in-the-loop** | Validate timing and real sensor characteristics |
| **Runtime monitors** | Detect stalls, oscillation, and priority violations in the field |

**Example: oscillation detector**

```python
def detect_oscillation(omega_history, window=20, flips_threshold=8):
    """Flag chatter: rapid sign flips in angular velocity commands."""
    recent = omega_history[-window:]
    flips = sum(
        1 for a, b in zip(recent, recent[1:]) if a * b < 0
    )
    return flips >= flips_threshold
```

Because emergent behavior resists exhaustive analysis, safety-critical deployments typically confine the behavior-based portion beneath independently verified safety functions.

### Conclusion

Subsumption and behavior-based architectures decompose robot control by activity rather than by function, layering simple, concurrent sensor-to-action behaviors and coordinating them through priority, vector summation, voting, or activation-based arbitration. They deliver fast, robust, incrementally extensible control with modest computing needs, but they lack foresight, can trap or oscillate, and make formal verification difficult. In modern practice the paradigm lives on as reactive safety layers, behavior trees, local controllers, and the reactive tier of hybrid architectures, where its strengths are combined with deliberative planning.

**Related Topics**

- Reactive, Deliberative, and Hybrid Control Architectures
- Behavior Trees and Hierarchical Finite State Machines
- Motor Schemas and Potential Field Navigation
- Action Selection and Behavior Arbitration Methods
- Swarm Robotics and Emergent Collective Behavior
- Safety Controllers and Runtime Monitoring Patterns
- Local Planners and Reactive Obstacle Avoidance (DWA, MPPI)
- Reinforcement Learning Policies within Behavior-Based Systems
- Escape Strategies for Local Minima and Deadlocks
- Simulation-Based Testing of Emergent Behavior