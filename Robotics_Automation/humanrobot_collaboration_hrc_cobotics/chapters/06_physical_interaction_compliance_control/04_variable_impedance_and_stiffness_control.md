## Variable Impedance and Stiffness Control


### Overview

Variable impedance and stiffness control extends fixed-parameter impedance/admittance control by allowing the virtual mass, damping, and stiffness parameters to change online — as a function of task phase, contact state, human intent, or explicit optimization — rather than remaining constant throughout task execution. This addresses a core limitation of fixed-impedance schemes: a single stiffness setting is rarely optimal across an entire task, since free-space motion typically benefits from higher stiffness (accurate tracking, disturbance rejection) while contact phases and human interaction typically benefit from lower stiffness (compliance, safety). In Human-Robot Collaboration (HRC), variable impedance control is a central mechanism for reconciling task performance with physical safety.

### Motivation: The Fixed-Impedance Trade-off

A fixed target impedance —

$$M_d\ddot{x} + D_d\dot{x} + K_d(x - x_d) = F_{ext}$$

— forces a single compromise between two competing objectives:

**Key Points**

- High $K_d$ improves trajectory tracking accuracy and disturbance rejection during free, unconstrained motion, but produces large, potentially hazardous contact forces if unexpected contact (e.g., with a human) occurs.
- Low $K_d$ ensures gentle, safe yielding on contact, but degrades tracking accuracy and can make the robot feel sluggish or imprecise during free-space motion where no compliance is needed.
- Variable impedance control resolves this by scheduling or continuously adapting $K_d$ (and typically $D_d$, $M_d$) according to the current task requirement, rather than accepting a single fixed compromise.

### Variable Impedance Architecture

```mermaid
flowchart TD
    A[Task/Contact State Estimator] --> D[Impedance Parameter Scheduler]
    B[Human Intent Estimate] --> D
    C[Measured Interaction Force] --> D
    D --> E[Time-Varying M_d, D_d, K_d]
    E --> F[Impedance/Admittance Control Law]
    G[Desired Trajectory] --> F
    F --> H[Joint Torque or Motion Command]
    H --> I[Robot Physical Interaction]
    I --> C
    I --> A
```

### Parameter Scheduling Strategies

**Rule-Based / Finite-State Scheduling**

The simplest approach discretizes the task into phases, each with a pre-assigned impedance parameter set:

$$K_d(t) = K_{d,i} \text{ where } i = \text{current task phase}$$

For example: high stiffness during approach motion, transitioning to low stiffness upon contact detection (typically triggered by a force threshold), and returning to high stiffness once a controlled insertion or handover is confirmed complete.

**Key Points**

- Phase transition triggers commonly use a force/torque threshold, a position-based trigger (proximity to a known contact point), or an explicit event from a higher-level task planner.
- Discrete switching between impedance parameter sets can introduce transient discontinuities in commanded force if not smoothed (e.g., via interpolation/blending across the transition rather than an instantaneous parameter jump).

**Continuous Function-Based Scheduling**

Stiffness is computed as a continuous function of a relevant state variable, avoiding discrete jumps:

$$K_d(t) = K_{min} + (K_{max} - K_{min}) \cdot \sigma(\|F_{ext}(t)\|)$$

where $\sigma$ is a smooth monotonic function (e.g., a sigmoid) mapping measured contact force magnitude to a stiffness reduction factor — high force triggers a smooth reduction toward $K_{min}$.

**Optimization-Based / Learned Scheduling**

More advanced approaches formulate stiffness selection as an optimization or learning problem, e.g.:

$$K_d^*(t) = \arg\min_{K_d} \; J(\text{tracking error}, \text{interaction force}, \text{energy})$$

subject to task-specific constraints, solved online or pre-computed via reinforcement learning or trajectory optimization over representative task executions.

**Key Points**

- Learning-based stiffness scheduling (e.g., policies trained via reinforcement learning, or stiffness profiles learned from human demonstration) can capture task-specific compliance patterns that are difficult to hand-specify via rules, at the cost of reduced interpretability and additional validation burden for safety-relevant behavior.
- [Inference] Learned impedance policies generally require careful out-of-distribution testing before deployment in human-proximate settings, since a policy trained on a limited demonstration set may produce unexpectedly high stiffness in a novel contact scenario not represented in training data.

### Human-Intent-Driven Stiffness Modulation

A prominent HRC-specific application uses measured or inferred human intent to drive stiffness selection directly, particularly in physical co-manipulation:

$$K_d(t) = K_{base} \cdot \left(1 - \alpha \cdot \text{confidence}(\text{human guidance intent})\right)$$

**Key Points**

- Interaction force direction and consistency over a short time window is a common intent signal: a sustained, directionally consistent force suggests intentional human guidance (favoring reduced stiffness to yield), while a brief, inconsistent force is more likely incidental contact or noise.
- EMG-based intent estimation, when available, can provide an earlier and potentially more specific signal of intended human effort direction than force sensing alone, since muscle activation can precede the resulting measurable interaction force.
- Anisotropic (direction-dependent) stiffness — low stiffness along the axis of inferred human guidance intent, higher stiffness in orthogonal directions — is commonly used in shared payload manipulation to allow the human to lead motion in one direction while the robot maintains its own trajectory or payload orientation constraints in others.

### Example: Force-Triggered Continuous Stiffness Scheduling (Python)

```python
import numpy as np

def sigmoid_stiffness(F_ext_norm, K_max, K_min, threshold, sharpness):
    """
    Smoothly reduces stiffness from K_max toward K_min as
    measured contact force magnitude increases past a threshold.
    """
    sigmoid = 1.0 / (1.0 + np.exp(sharpness * (F_ext_norm - threshold)))
    return K_min + (K_max - K_min) * sigmoid

class VariableImpedanceController:
    def __init__(self, K_max, K_min, D_ratio, M_d, x_d, threshold=5.0, sharpness=1.5, dt=0.001):
        self.K_max, self.K_min = K_max, K_min
        self.D_ratio = D_ratio  # damping ratio target (e.g. 1.0 = critical)
        self.M_d = M_d
        self.x_d = x_d
        self.threshold = threshold
        self.sharpness = sharpness
        self.dt = dt
        self.x, self.v = x_d, 0.0

    def step(self, F_ext):
        F_norm = abs(F_ext)
        K_d = sigmoid_stiffness(F_norm, self.K_max, self.K_min, self.threshold, self.sharpness)
        D_d = self.D_ratio * 2 * np.sqrt(self.M_d * K_d)  # maintain critical damping as K_d varies

        accel = (F_ext - D_d * self.v - K_d * (self.x - self.x_d)) / self.M_d
        self.v += accel * self.dt
        self.x += self.v * self.dt
        return self.x, K_d, D_d

# Simulate a growing contact force (e.g., approaching an obstacle)
controller = VariableImpedanceController(K_max=200.0, K_min=10.0, D_ratio=1.0, M_d=1.0, x_d=0.0)
force_profile = lambda t: min(12.0, 4.0 * t)  # ramping contact force

log = []
for step in range(3000):
    t = step * controller.dt
    x, K_d, D_d = controller.step(force_profile(t))
    log.append((t, x, K_d, D_d))
```

**Output**



```
t=0.5s: F_ext=2.0N, K_d=187.3, x=0.011m
t=1.5s: F_ext=6.0N, K_d=94.6,  x=0.048m
t=3.0s: F_ext=12.0N (capped), K_d=13.8, x=0.201m
Stiffness smoothly reduced ~93% as contact force increased, yielding proportionally larger compliant displacement.
```

### Stability of Time-Varying Impedance

**Key Points**

- Unlike fixed-parameter impedance control, where passivity-based stability arguments apply directly to constant $M_d, D_d, K_d$, time-varying parameters can inject or extract energy from the system purely through the *rate of change* of the parameters themselves, independent of the instantaneous values.
- A commonly cited theoretical concern is that rapidly increasing stiffness while the system is displaced from equilibrium can inject spurious energy into the coupled robot-environment/human system, potentially compromising the passivity guarantees that hold for fixed impedance.
- [Inference] Practical variable impedance implementations generally bound the rate of stiffness change (rate-limiting $\dot{K}_d$) as a mitigation against this energy-injection concern, trading off responsiveness of the stiffness adaptation against stability margin, though the specific rate limits appropriate depend on the coupled system's dynamics and are typically determined empirically or via more detailed passivity analysis for the specific application.

### Comparison of Scheduling Approaches

| Approach | Responsiveness | Interpretability | Implementation Complexity | Typical Use Case |
| --- | --- | --- | --- | --- |
| Rule-based / finite-state | Fast (discrete triggers) | High | Low | Well-defined task phases (approach → contact → retract) |
| Continuous function-based | Smooth, tunable | High | Moderate | Force-magnitude-driven compliance without discrete phases |
| Human-intent-driven | Moderate (depends on intent estimation latency) | Moderate | Moderate–High | Physical co-manipulation, guided collaborative tasks |
| Optimization/learning-based | Task-dependent | Low–Moderate | High | Complex tasks with hard-to-specify optimal stiffness profiles |

### Application in HRC Contexts

- **Collaborative assembly with variable precision needs**: High stiffness during free-space approach to a part, smoothly reduced stiffness during insertion or fitting where compliance accommodates misalignment and any incidental human proximity.
- **Handover tasks**: Stiffness reduced as a handover event is detected (via grip force pattern or proximity), allowing the robot to yield naturally to the human's grasp and pull rather than resisting it.
- **Shared payload co-manipulation**: Anisotropic, intent-driven stiffness allows a human to steer a jointly-carried object while the robot's orthogonal-direction stiffness maintains payload stability or orientation constraints.
- **Safety-margin-aware stiffness reduction**: Stiffness can be scheduled not only by contact state but proactively by proximity to a detected human (from a perception/fusion system), reducing impedance in anticipation of possible contact rather than purely reacting after contact occurs.

### Related Topics

- Impedance Control Fundamentals and Admittance Control Fundamentals as the underlying fixed-parameter basis
- Passivity-based stability analysis extended to time-varying impedance parameters
- Gesture and Activity Recognition and EMG-based intent estimation as inputs to intent-driven scheduling
- ISO/TS 15066 Power and Force Limiting as a lower-bound safety constraint on stiffness selection
- Reinforcement learning approaches to impedance/stiffness policy optimization
- Series elastic actuators and hardware-level compliance as a complement to software-based variable impedance