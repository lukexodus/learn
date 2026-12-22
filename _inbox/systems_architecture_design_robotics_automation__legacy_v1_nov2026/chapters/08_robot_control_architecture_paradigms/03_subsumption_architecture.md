## Subsumption Architecture

### Scope and Context

The **subsumption architecture**, introduced by Rodney Brooks at MIT in the mid-1980s, is a behavior-based robot control architecture that decomposes control into **layers of competence**. Each layer is a network of small, asynchronous **augmented finite state machines (AFSMs)** connected by fixed wires. Higher layers achieve more sophisticated competence by **subsuming** (overriding or modifying) the signals of lower layers, while lower layers remain fully functional on their own.

It was proposed as an alternative to the Sense-Plan-Act pipeline. Rather than decomposing the system into functional modules (perception, world modeling, planning, execution), it decomposes by **task-achieving behavior**. Brooks' central claims were that intelligence can be built incrementally, that the world is its own best model, and that complex behavior can emerge from simple layers interacting with the environment.

**Terminology refresher:**

- **Layer of competence**: An informal specification of a class of desired behaviors, for example "avoid contact with objects." Higher levels imply more specific, more capable behavior classes.
- **AFSM (Augmented Finite State Machine)**: A finite state machine extended with timers and registers, running asynchronously, with input and output wires.
- **Suppression**: A higher-layer signal replaces the input to a lower-layer module for a period.
- **Inhibition**: A higher-layer signal blocks the output of a lower-layer module for a period.
- **Emergence**: Global behavior arising from the interaction of simple local behaviors and the environment.

---

### 1. Design Philosophy

The approach rests on several design principles:

1. **Situatedness**: The robot operates directly in the real world and reacts to it, rather than reasoning about an abstract model.
2. **Embodiment**: Sensing and acting through a physical body are central to intelligence.
3. **Decomposition by activity**: Layers correspond to behaviors (avoid, wander, explore), not to processing stages.
4. **Incremental construction**: Build and debug layer 0 completely on the real robot, then add layer 1 without modifying layer 0, and so on.
5. **No central world model**: State is distributed across the AFSMs, and coordination happens by wiring.
6. **Parallelism and asynchrony**: All modules run concurrently without global clock or shared memory.
7. **Graceful degradation**: If higher layers fail, lower layers continue to provide basic competence.

---

### 2. Architecture Overview

```mermaid
flowchart BT
    S[Sensors] --> L0[Layer 0: Avoid Obstacles]
    S --> L1[Layer 1: Wander]
    S --> L2[Layer 2: Explore / Seek Goal]
    L1 -->|suppress or inhibit| L0
    L2 -->|suppress or inhibit| L1
    L0 --> M[Actuators]
    L1 --> M
    L2 --> M
```

The architecture is a **vertical decomposition**: every layer connects sensors to actuators, in contrast to horizontal (pipeline) decomposition where data pass through all stages in sequence. Each layer can operate independently, and layers interact only through their wire interfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<title>Subsumption Layers with Suppression and Inhibition (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Subsumption Layers with Suppression and Inhibition (svg_diagram)</text>
<rect x="40" y="40" width="200" height="50" rx="6" fill="#e8f4fd" stroke="#2c7fb8" />
<text x="140" y="70" text-anchor="middle">Layer 2: Explore</text>
<rect x="40" y="110" width="200" height="50" rx="6" fill="#e6f7e6" stroke="#2e8b57" />
<text x="140" y="140" text-anchor="middle">Layer 1: Wander</text>
<rect x="40" y="180" width="200" height="50" rx="6" fill="#fff4d6" stroke="#d68910" />
<text x="140" y="210" text-anchor="middle">Layer 0: Avoid</text>
<rect x="300" y="180" width="110" height="50" rx="6" fill="#f0f0f0" stroke="#777" />
<text x="355" y="210" text-anchor="middle">Motor module</text>
<circle cx="300" cy="205" r="9" fill="#fff" stroke="#c0392b" />
<text x="300" y="209" text-anchor="middle" fill="#c0392b" font-weight="bold">S</text>
<line x1="240" y1="205" x2="291" y2="205" stroke="#333" stroke-width="1.5" />
<line x1="240" y1="135" x2="300" y2="135" stroke="#333" stroke-width="1.5" />
<line x1="300" y1="135" x2="300" y2="196" stroke="#c0392b" stroke-width="1.5" />
<line x1="240" y1="65" x2="330" y2="65" stroke="#333" stroke-width="1.5" />
<line x1="330" y1="65" x2="330" y2="180" stroke="#333" stroke-width="1.5" stroke-dasharray="4" />
<line x1="410" y1="205" x2="470" y2="205" stroke="#333" stroke-width="1.5" />
<text x="520" y="209" text-anchor="middle">Actuators</text>
<text x="40" y="270" fill="#555">S = suppression node: higher-layer signal replaces the lower-layer</text>
<text x="40" y="288" fill="#555">signal on the wire for a timed period. Dashed = inhibition (blocks output).</text>
<text x="40" y="320" fill="#555">Sensors feed every layer directly (not drawn for clarity).</text>
</svg>

---

### 3. Core Mechanisms

#### 3.1 Augmented Finite State Machines

Each module is an FSM whose behavior is defined by states, transitions triggered by input messages or timer expiry, and outputs sent along wires. The augmentation consists of:

- **Registers** that store values received on inputs.
- **Timers** that trigger transitions after fixed durations.
- **Message passing** over wires, with no shared global variables.

Modules run asynchronously, and messages are typically **non-blocking and possibly lost or overwritten** (the latest value replaces the earlier one), which matches the "sense the world again" philosophy.

```python
import time

class AFSM:
    """Minimal AFSM with named states, a register, and a timer."""
    def __init__(self, name, initial):
        self.name = name
        self.state = initial
        self.registers = {}
        self.deadline = None            # timer expiry (monotonic seconds)
        self.output = None

    def set_timer(self, seconds, now=None):
        now = now if now is not None else time.monotonic()
        self.deadline = now + seconds

    def timer_expired(self, now):
        return self.deadline is not None and now >= self.deadline

    def step(self, inputs, now):
        raise NotImplementedError       # subclasses define transitions
```

#### 3.2 Suppression and Inhibition

Let $x(t)$ be a wire signal from a lower-layer module and $y(t)$ a signal from a higher layer. The two mechanisms modify the wire as follows.

**Suppression** (replaces the input to the lower module) over a suppression window of length $\tau_s$ after $y$ arrives at time $t_0$:

$$x'(t) =
\begin{cases}
y(t_0) & t_0 \le t < t_0 + \tau_s \\
x(t) & \text{otherwise}
\end{cases}$$

**Inhibition** (blocks the output of the lower module) over window $\tau_i$ after an inhibiting signal arrives at time $t_0$:

$$x'(t) =
\begin{cases}
\varnothing & t_0 \le t < t_0 + \tau_i \\
x(t) & \text{otherwise}
\end{cases}$$

where $\varnothing$ denotes no message. Suppression **substitutes** a signal, whereas inhibition **removes** it. In both cases the window expires automatically unless refreshed, so a failed higher layer relinquishes control after a bounded time, which is what gives the architecture its graceful degradation.

```python
class SuppressibleWire:
    """Wire with suppression and inhibition nodes; windows expire automatically."""
    def __init__(self):
        self.value = None
        self.suppress_value = None
        self.suppress_until = 0.0
        self.inhibit_until = 0.0

    def write(self, v):
        self.value = v

    def suppress(self, v, now, duration):
        self.suppress_value = v
        self.suppress_until = now + duration

    def inhibit(self, now, duration):
        self.inhibit_until = now + duration

    def read(self, now):
        if now < self.inhibit_until:
            return None                      # inhibited: no message
        if now < self.suppress_until:
            return self.suppress_value       # suppressed: substituted value
        return self.value                    # pass-through
```

**Key Points**

- Suppression and inhibition are **time-limited**; a higher layer must continually refresh them to keep control.
- Layers do not need to know about the internals of the layers they subsume, only the wires they connect to.
- Original implementations expressed AFSMs in the **Behavior Language** and compiled them to run on small processors, in some cases directly to hardware; details varied across Brooks' systems [historical characterization].

---

### 4. Classic Layered Design Example

Brooks described layers of competence for a mobile robot such as Allen and Herbert. A commonly cited progression:

| Layer | Competence | Notes |
| --- | --- | --- |
| 0 | Avoid contact with objects (stationary or moving) | Repel from range readings, halt on collision |
| 1 | Wander aimlessly | Generates random heading, filtered by layer 0 for safety |
| 2 | Explore: head toward distant places that appear reachable | Suppresses wander heading |
| 3 | Build maps and plan routes (extension) | Adds representations without changing lower layers |

**Layer 0 internal module structure** (illustrative decomposition following the published description; exact module set varied by robot):

```mermaid
flowchart LR
    SONAR[Sonar Sensors] --> MAP[Sonar Map / Range Polar Plot]
    MAP --> COLLIDE[Collide: detect object ahead]
    MAP --> FEEL[Feelforce: compute repulsive force]
    COLLIDE --> HALT[Halt: stop robot]
    FEEL --> RUN[Runaway: turn and move away]
    RUN --> TURN[Turn]
    TURN --> FWD[Forward]
    HALT --> FWD
    FWD --> MOTORS[Motors]
```

- **Collide** detects an imminent collision and triggers **Halt**.
- **Feelforce** computes a net repulsive force from nearby readings.
- **Runaway** converts a sufficiently large force into a movement command, and **Turn** and **Forward** execute it.

---

### 5. Worked Example: Three-Layer Mobile Robot

**Goal**: A robot that avoids obstacles (layer 0), wanders (layer 1), and heads toward a beacon when visible (layer 2).

**Design**

| Layer | Modules | Interface |
| --- | --- | --- |
| 0 Avoid | `sense_front`, `repel`, `halt` | Input: range array. Output: `(v, w)` command |
| 1 Wander | `random_heading`, `move_ahead` | Output: `(v, w)` command to layer 0's command input via suppression |
| 2 Seek | `beacon_detect`, `steer_to_beacon` | Output: `(v, w)` suppressing layer 1's command |

The structure of priority is therefore: layer 0 safety behavior always wins when triggered, seeking overrides wandering when a beacon is visible, and wandering runs by default.

```python
import math, random

def layer0_avoid(ranges):
    """Return an override command when too close; None otherwise."""
    if ranges["front"] < 0.25:
        return (0.0, 1.0 if ranges["left"] > ranges["right"] else -1.0)   # pivot away
    if ranges["front"] < 0.6:
        return (0.1, 0.8 if ranges["left"] > ranges["right"] else -0.8)   # slow and veer
    return None

class Wander:
    def __init__(self, hold_time=2.0):
        self.hold_time = hold_time
        self.heading_rate = 0.0
        self.next_change = 0.0

    def step(self, now):
        if now >= self.next_change:
            self.heading_rate = random.uniform(-0.6, 0.6)
            self.next_change = now + self.hold_time
        return (0.3, self.heading_rate)

def layer2_seek(beacon_bearing):
    """beacon_bearing: radians relative to heading, or None if not visible."""
    if beacon_bearing is None:
        return None
    return (0.35, 1.5 * beacon_bearing)                                   # P steering

def subsumption_controller(ranges, beacon_bearing, wander, now):
    # Layer 1 provides default, layer 2 suppresses it when it has an opinion
    default_cmd = wander.step(now)
    seek_cmd = layer2_seek(beacon_bearing)
    cmd = seek_cmd if seek_cmd is not None else default_cmd     # suppression
    # Layer 0 overrides everything when safety is at stake
    avoid_cmd = layer0_avoid(ranges)
    return avoid_cmd if avoid_cmd is not None else cmd           # suppression
```

**Output** (behavior): the robot meanders when no beacon is seen, turns toward the beacon when visible, and always veers or halts to avoid obstacles. The specific trajectory depends on random headings, sensor noise, and tuning.

**Note on fidelity**: This function-style priority ladder captures the *outcome* of suppression but not the asynchronous, message-passing, timer-based implementation. A faithful implementation runs each module concurrently with wires like `SuppressibleWire` above.

**Concurrent skeleton with wires**

```python
import threading, time

def run_module(step_fn, period, stop):
    while not stop.is_set():
        step_fn(time.monotonic())
        time.sleep(period)          # each module runs at its own rate

stop = threading.Event()
threads = [
    threading.Thread(target=run_module, args=(layer0_step, 0.02, stop)),   # 50 Hz
    threading.Thread(target=run_module, args=(layer1_step, 0.10, stop)),   # 10 Hz
    threading.Thread(target=run_module, args=(layer2_step, 0.10, stop)),   # 10 Hz
]
for t in threads: t.start()
```

Wire accesses across threads need atomic reads and writes of the latest value; in Python this is safe for single reference assignment, whereas in C or C++ use atomics or a lock for multi-word messages.

---

### 6. Timing and Response Analysis

Because layer 0 connects sensors to actuators directly with a small, bounded computation, its worst-case response time is approximately

$$T_{\text{react}} \approx T_{\text{sense}} + T_{\text{module}} + T_{\text{act}}$$

with no planning term. Compare this to a Sense-Plan-Act pipeline whose latency includes $T_{\text{model}} + T_{\text{plan}}$.

**Example**: For layer 0 running at 50 Hz (period 20 ms) with sensing latency 10 ms and actuation latency 15 ms, the worst-case reaction is about $20 + 10 + 15 = 45\ \text{ms}$ (one full period of polling delay plus sensing and actuation). A robot at $v = 0.5\ \text{m/s}$ moves $0.5 \times 0.045 \approx 0.0225\ \text{m}$ before the response begins, small enough to make a $0.25\ \text{m}$ stop threshold realistic. These values are illustrative and must be measured on the actual hardware [Unverified].

**Stopping distance** with deceleration $a$:

$$d_{\text{stop}} = v\,T_{\text{react}} + \frac{v^2}{2a}$$

For $v = 0.5\ \text{m/s}$, $T_{\text{react}} = 0.045\ \text{s}$, $a = 1.0\ \text{m/s}^2$: $d_{\text{stop}} = 0.0225 + 0.125 = 0.1475\ \text{m}$, so a $0.25\ \text{m}$ trigger distance provides margin.

**Suppression window sizing**: The suppression duration $\tau_s$ must exceed the higher layer's update period $T_h$ plus jitter, or control will flicker back to the lower layer between updates:

$$\tau_s > T_h + J_{\max}$$

Conversely, an overly long $\tau_s$ delays the return to lower-layer control after the higher layer stops, hindering graceful degradation.

---

### 7. Implementation Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| Original Behavior Language / hardware compilation | AFSMs compiled to run on small processors or logic | Historical; elegant for tiny robots |
| Threads per module | Each module a thread with its own period | Simple; watch for priority inversion and non-deterministic timing |
| Single-threaded round-robin scheduler | Modules stepped in a fixed order each cycle | Deterministic; loses true asynchrony, timing depends on cycle length |
| Message-passing framework (for example, ROS 2 nodes) | Each behavior a node, wiring via topics, arbitration via a multiplexer node | Flexible; overhead and middleware latency |
| Behavior-tree or state-machine libraries | Emulate priority ordering with ticks | Similar priority semantics, explicit structure, no asynchronous wires |
| Microcontroller firmware | Behaviors as tasks or interrupt-driven state machines | Low resource use; requires timing analysis |

**ROS 2 mapping sketch**

```mermaid
flowchart LR
    R[/range topic/] --> A0[avoid_node]
    R --> W1[wander_node]
    B[/beacon topic/] --> S2[seek_node]
    A0 -->|cmd_avoid, priority 0| MUX[priority_mux_node]
    S2 -->|cmd_seek, priority 1| MUX
    W1 -->|cmd_wander, priority 2| MUX
    MUX -->|cmd_vel| BASE[base controller]
```

A **priority multiplexer** with per-input timeouts reproduces the suppression semantics: the highest-priority input that has published within its timeout window wins, and lower priorities take over when higher ones go silent. Middleware, executor, and QoS behavior vary by version and configuration, so timing must be validated.

---

### 8. Strengths

- **Very fast reaction** for safety-critical behaviors, with bounded, small latency.
- **Robustness**: No fragile global model; continuous re-sensing corrects transient errors.
- **Graceful degradation**: Failure or absence of higher layers leaves lower competences intact.
- **Incremental, testable development**: Each layer is validated on real hardware before the next is added.
- **Low computational cost**: Suits small processors and inexpensive robots.
- **Natural parallelism**: Maps to concurrent hardware or software.
- **Demonstrated on real robots**: Systems such as Allen, Herbert, Genghis (a legged walker), and later commercial products (for example, simple household robots) showed practical viability.

---

### 9. Limitations and Criticisms

#### 9.1 Limited Deliberation and Long-Term Goals

Pure subsumption offers no look-ahead or explicit goal reasoning. Multi-step tasks, optimization of routes, and resource-aware behavior are difficult without added representations.

#### 9.2 Scalability of Layers

Interactions among suppression and inhibition links grow harder to predict as layers accumulate. Critics note that pure subsumption systems have generally stayed at modest numbers of layers, and that hand-designed wiring becomes fragile [general characterization in the literature].

#### 9.3 Fixed Priority Rigidity

Strict priority ordering cannot blend behaviors smoothly or negotiate trade-offs; the winning behavior is all-or-nothing at each moment. Cooperative methods (vector summation, voting) address this at the cost of tuning burden.

#### 9.4 Local Minima and Livelock

Layers can trap the robot in cycles (for example, avoid pushes away, seek pulls back). Randomization in the wander layer and progress-monitoring behaviors are common mitigations.

#### 9.5 Emergent Behavior Is Hard to Predict and Verify

Global behavior emerges from interactions, so formal guarantees are difficult. Design depends heavily on empirical testing on hardware, and certification for safety-critical use requires additional evidence beyond testing alone.

#### 9.6 Perceptual Aliasing and Lack of Memory

Without a model or history, distinct situations that produce identical percepts elicit the same response. Distributed AFSM state can help but does not replace explicit memory for tasks needing long-term context.

#### 9.7 Reusability and Modularity Concerns

Layers are often tightly coupled to a particular robot's sensors and body, so modules are less portable than components in a functionally decomposed system. Wiring knowledge is implicit in the design.

---

### 10. Extensions and Related Approaches

| Approach | Relationship |
| --- | --- |
| Colony architecture (Connell) | Subsumption variant using suppression only, with modules more independent |
| Motor schemas (Arkin) | Cooperative vector fusion in place of priority arbitration |
| DAMN (Rosenblatt) | Distributed arbiter with voting over candidate actions |
| Activation networks (Maes) | Action selection via spreading activation |
| Hybrid three-layer architectures | Subsumption-like reactive layer under a sequencer and deliberator |
| Behavior trees | Priority-ordered, re-ticked hierarchy; similar preemption semantics, explicit structure |
| Learning within layers | Reinforcement or evolutionary learning of behavior parameters or module wiring |

Many modern systems retain the **subsumption principle** (fast, independent protective layers that override slower goal-directed ones) even when not using the original mechanism. Examples include collision reflexes and speed-limiting monitors beneath a motion planner.

---

### 11. Design Guidelines

1. **Enumerate competences** from the most basic survival behaviors upward, and assign safety behaviors to the lowest, highest-priority layers.
2. **Keep modules tiny**: each AFSM with few states and clear input and output contracts.
3. **Prefer sensor-driven triggers** over internal model queries.
4. **Give every suppression and inhibition a bounded duration** and require refresh, so failed layers relinquish control.
5. **Test each layer in isolation** on hardware, and freeze it before adding the next.
6. **Instrument the wires**: log messages, suppression and inhibition events, and which layer controlled the actuators over time.
7. **Randomize thoughtfully** to escape local minima, and add progress monitors to detect livelock.
8. **Validate timing** with measured worst-case latency and jitter, not assumed rates.
9. **Plan the interface to higher-level reasoning**: if deliberation is needed, provide it as a layer that configures or suppresses behaviors, not as a replacement for the reactive base.
10. **Do not rely on emergent behavior alone for safety**: pair with independent hardware and software safety mechanisms where hazards exist.

**Testing checklist**: layer in isolation; suppression window expiry; loss of higher-layer output; sensor dropout; symmetric obstacle layouts; rapid alternation of triggers (chatter); timing under maximum load.

---

**Key Points**

- Subsumption decomposes control into **layers of competence**, each a network of asynchronous **AFSMs** that connect sensing to action directly.
- Higher layers **suppress** (replace input) or **inhibit** (block output) lower-layer signals for bounded periods, which yields both priority-based arbitration and graceful degradation.
- Layers are built and tested incrementally on real hardware, and lower layers never depend on higher ones.
- The architecture achieves very low reaction latency and robustness without a world model, at the cost of limited deliberation, rigid priorities, and difficulty scaling and verifying emergent behavior.
- Modern equivalents include priority multiplexers with timeouts, behavior trees, and fast reflex layers beneath deliberative planners in hybrid architectures.
- Suppression window duration must be tuned relative to the higher layer's update period and jitter.

**Conclusion**

Subsumption architecture demonstrated that robust, real-time robot behavior can be built from simple, concurrently running, layered behaviors coordinated by wiring rather than by a central model. Its lasting influence lies less in the literal AFSM machinery than in its principles: vertical task-oriented decomposition, incremental hardware-tested development, bounded-time overrides, and independent low-level competences that keep working when higher layers fail. In practice it is most effective as the reactive foundation of a hybrid system, with timing, priority, and interaction behavior validated on the target platform.

**Related Topics**

- Behavior-Based Robotics and Motor Schemas
- Hybrid Three-Layer Architectures (Controller, Sequencer, Deliberator)
- Behavior Trees and Priority-Based Task Structures
- Command Arbitration and Priority Multiplexers in ROS 2
- Action Selection Mechanisms (Activation Networks, Utility-Based Arbitration)
- Colony Architecture and Suppression-Only Variants
- Local Minima Escape and Progress Monitoring
- Evolutionary and Learning-Based Behavior Design
- Reactive Safety Layers and Runtime Monitors
- Genghis and Legged-Robot Behavior Architectures