## The Sense-Plan-Act Paradigm

### Overview

The Sense-Plan-Act (SPA) paradigm is the foundational architectural pattern for autonomous robotic systems, structuring robot intelligence as a sequential pipeline: perceive the environment, deliberate about a course of action, and execute that action in the physical world. Originating in early robotics research (notably Shakey the Robot at SRI in the late 1960s), SPA remains a core organizing concept even as modern architectures introduce parallelism, hierarchy, and reactive shortcuts around the strict sequential pipeline. This section covers the canonical SPA model, its architectural variants, and the tradeoffs that motivated its evolution.

### The Canonical SPA Pipeline

**Key Points**

- **Sense**: Acquire raw data from sensors (cameras, LiDAR, encoders, IMUs) and transform it into a structured, usable representation of the environment and robot state.
- **Plan**: Given the current state representation and a goal, deliberate to produce a sequence of actions (a plan) expected to achieve that goal.
- **Act**: Execute the planned actions by issuing commands to actuators, translating abstract plan steps into physical motion.

```mermaid
flowchart LR
    Env[Environment] -->|raw sensor data| Sense
    Sense -->|world model / state| Plan
    Plan -->|action sequence| Act
    Act -->|actuator commands| Env
```

Each stage in the canonical model completes before the next begins, and the entire cycle typically repeats once a plan has been formed and at least partially executed—though update frequency varies significantly depending on implementation.

### The Sense Stage

The Sense stage is responsible for converting raw, noisy sensor signals into a structured internal representation of the world, commonly called a **world model** or **state estimate**. This typically involves:

- **Signal acquisition**: reading raw data from sensor drivers (e.g., camera frames, LiDAR point clouds, wheel encoder ticks).
- **Filtering and noise reduction**: applying signal processing techniques to remove sensor noise.
- **State estimation**: fusing multiple sensor sources into a coherent estimate of robot pose and environment state, commonly via Bayesian filtering techniques such as the Kalman filter or particle filter.
- **Feature extraction and semantic interpretation**: identifying relevant entities (obstacles, landmarks, objects) from raw data, often using computer vision or point-cloud processing algorithms.

A simplified state estimation update, characteristic of a Kalman filter's predict-correct cycle, is expressed as:

$$\hat{x}_{k} = \hat{x}_{k}^{-} + K_k \left( z_k - H \hat{x}_{k}^{-} \right)$$

where $\hat{x}_{k}^{-}$ is the predicted state, $z_k$ is the sensor measurement, $H$ is the observation model, and $K_k$ is the Kalman gain. The Sense stage's output—typically a probabilistic state estimate rather than a single deterministic value—is what the Plan stage consumes.

### The Plan Stage

The Plan stage takes the current state estimate and a goal specification, then searches for a sequence of actions expected to reach that goal. Planning approaches vary substantially by problem class:

- **Path/motion planning**: computing a collision-free trajectory through the robot's configuration space, using algorithms such as A*, Rapidly-exploring Random Trees (RRT), or Probabilistic Roadmaps (PRM).
- **Task planning**: sequencing higher-level discrete actions (e.g., "pick up object," "navigate to charging station") using symbolic planners (e.g., STRIPS-style planning, PDDL-based solvers).
- **Hierarchical planning**: decomposing a complex goal into a hierarchy of subgoals at different abstraction levels, common in systems that must plan both task-level and motion-level actions.

**Example**



```
// Simplified planning interface contract
interface Planner {
    Plan generatePlan(WorldState currentState, Goal goal);
}

class AStarMotionPlanner implements Planner {
    Plan generatePlan(WorldState currentState, Goal goal) {
        // search configuration space using A* with a cost heuristic
        // returns an ordered waypoint sequence
    }
}
```

Planning is often the most computationally expensive stage of the SPA loop, which is a central motivation for architectural variants discussed below.

### The Act Stage

The Act stage translates the abstract plan into physical actuator commands and executes them, typically involving:

- **Trajectory/setpoint generation**: converting waypoints or discrete actions into continuous actuator setpoints (e.g., joint angle targets, wheel velocities).
- **Low-level control**: closed-loop control (commonly PID or model-based control) that drives actuators toward the commanded setpoints while compensating for disturbances.
- **Execution monitoring**: detecting when execution deviates significantly from the plan (e.g., an unexpected obstacle), which may trigger a re-sense/re-plan cycle.

### Limitations of the Canonical Sequential Model

The strict sequential SPA model, while conceptually clear, exhibits a well-documented limitation: **latency between sensing and acting**. If the Plan stage is computationally expensive, the world may change materially between when data was sensed and when the resulting action is finally executed—a critical problem in dynamic environments (e.g., a robot navigating among moving obstacles).

[Inference] The severity of this latency problem is environment-dependent: a slow-moving industrial arm in a static workcell tolerates sequential SPA far better than a mobile robot navigating a crowded, dynamic space, where the effective "world model staleness" becomes a first-order design concern.

This limitation directly motivated the development of alternative and hybrid architectures.

### Architectural Variants

**Reactive/Behavior-Based Architectures**

Introduced prominently by Rodney Brooks' subsumption architecture (1986), reactive architectures bypass explicit world-modeling and deliberative planning almost entirely, instead wiring sensors directly to behaviors ("if obstacle detected, turn away") arranged in layers of increasing priority. This trades deliberative capability for very low latency and robustness to world-model inaccuracy.

```mermaid
flowchart TD
    S1[Sensor: Proximity] --> B1[Behavior: Avoid Obstacle]
    S2[Sensor: Goal Bearing] --> B2[Behavior: Seek Goal]
    S3[Sensor: Battery Level] --> B3[Behavior: Return to Dock]
    B3 -->|highest priority| Out[Actuator Output]
    B1 -->|subsumes B2| Out
    B2 -->|lowest priority| Out
```

**Three-Layer / Hybrid Deliberative-Reactive Architectures**

Most practical modern robotic systems adopt a hybrid structure that combines deliberative planning with reactive execution, commonly organized into three layers:

1. **Deliberative layer** — Slow, computationally expensive planning (task planning, global path planning) operating on a longer time horizon.
2. **Sequencing/executive layer** — Manages the execution of the current plan, monitoring for the need to re-plan and coordinating between deliberation and reaction.
3. **Reactive/control layer** — Fast, tightly-coupled sense-act behaviors (e.g., local obstacle avoidance, low-level control loops) that respond immediately to sensor input without waiting for the deliberative layer.

```mermaid
flowchart TD
    D["Deliberative Layer (Task/Global Planning)"]
    E["Sequencing / Executive Layer"]
    R["Reactive Layer (Local Avoidance, Control)"]
    Sensors --> R
    Sensors --> D
    D <--> E
    E <--> R
    R --> Actuators
```

This layered structure directly addresses the latency problem: the reactive layer can respond to immediate hazards (e.g., a sudden obstacle) within milliseconds, while the deliberative layer continues refining longer-term plans in parallel, updating the reactive layer's parameters asynchronously.

**Parallel/Concurrent SPA**

Rather than a strict Sense → Plan → Act sequence, modern implementations frequently run Sense, Plan, and Act as concurrent processes (often as separate nodes in a middleware framework such as ROS 2), each operating at its own natural frequency and communicating via asynchronous message passing. Sensing may run at hundreds of Hz, low-level Act loops similarly fast, while Plan runs at a much lower frequency (e.g., 1–10Hz), continuously updating a plan that the Act stage consumes incrementally.

### Choosing an Architecture

**Key Points**

- Pure deliberative SPA suits static, well-modeled, low-dynamism environments where planning correctness matters more than reaction speed (e.g., industrial pick-and-place in a controlled cell).
- Pure reactive architectures suit environments demanding very low-latency response with limited need for complex deliberation (e.g., simple obstacle-avoidance behaviors).
- Hybrid/layered architectures are the dominant choice for general-purpose autonomous robots (mobile robots, autonomous vehicles, legged robots) operating in dynamic, only partially predictable environments.

### Illustration: Sequential vs. Layered SPA Latency (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Sequential vs. Layered SPA Latency (svg_diagram)</text>

<text x="20" y="60" font-size="12" font-weight="bold" fill="`#1a1a1a`">Sequential SPA:</text>

<rect x="20" y="70" width="120" height="30" fill="`#dbeafe`" stroke="`#2563eb`" />

<text x="80" y="90" text-anchor="middle" font-size="11">Sense</text>

<rect x="150" y="70" width="220" height="30" fill="`#fef9c3`" stroke="`#ca8a04`" />

<text x="260" y="90" text-anchor="middle" font-size="11">Plan (slow, blocking)</text>

<rect x="380" y="70" width="120" height="30" fill="`#fee2e2`" stroke="`#dc2626`" />

<text x="440" y="90" text-anchor="middle" font-size="11">Act</text>

<text x="510" y="90" font-size="10" fill="`#374151`">← long total latency</text>

<text x="20" y="140" font-size="12" font-weight="bold" fill="`#1a1a1a`">Layered SPA:</text>

<rect x="20" y="150" width="120" height="26" fill="`#dbeafe`" stroke="`#2563eb`" />

<text x="80" y="168" text-anchor="middle" font-size="11">Sense (fast)</text>

<rect x="150" y="150" width="120" height="26" fill="`#fee2e2`" stroke="`#dc2626`" />

<text x="210" y="168" text-anchor="middle" font-size="11">React (fast)</text>

<rect x="280" y="150" width="120" height="26" fill="`#fee2e2`" stroke="`#dc2626`" />

<text x="340" y="168" text-anchor="middle" font-size="11">Act (fast)</text>

<rect x="150" y="190" width="250" height="26" fill="#fef9c3" stroke="#ca8a04" />
<text x="275" y="208" text-anchor="middle" font-size="11">Deliberate / Plan (slow, async, parallel)</text>
<line x1="275" y1="190" x2="210" y2="176" stroke="#374151" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="430" y="168" font-size="10" fill="#374151">← low reactive latency</text>
</svg>

### Common Pitfalls

- Implementing a strictly sequential SPA loop for a dynamic environment, causing the robot to act on stale world-model data.
- Conflating the reactive layer's simplicity with an excuse to omit deliberative planning entirely, resulting in a robot incapable of goal-directed, long-horizon behavior.
- Failing to define clear interfaces and update contracts between concurrently running Sense, Plan, and Act processes, leading to race conditions or inconsistent state reads.
- Neglecting to design an explicit re-planning trigger (e.g., "re-plan if the deviation from the current plan exceeds threshold $\epsilon$"), leaving the system unable to recover gracefully when execution diverges from the plan.

**Related Topics**

- Subsumption Architecture and Behavior-Based Robotics
- Motion Planning Algorithms (A*, RRT, PRM)
- Bayesian State Estimation: Kalman and Particle Filters
- Three-Layer Robotic Software Architectures
- Task and Motion Planning (TAMP) Integration
- Real-Time Middleware for Concurrent Robotic Processes (ROS 2, DDS)
- Reactive Control and Closed-Loop Feedback Systems
- World Modeling and Semantic Mapping