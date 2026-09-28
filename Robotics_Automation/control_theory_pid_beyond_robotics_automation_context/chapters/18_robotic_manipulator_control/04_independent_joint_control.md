## Independent Joint Control

### Overview

Independent joint control is the simplest and most widely deployed approach to robotic manipulator control: each joint is controlled by its own local feedback loop (typically PID) as if it were a completely separate, decoupled single-input single-output system, deliberately ignoring the dynamic coupling between joints described by the full manipulator dynamics equations. Despite this simplification, independent joint control remains the practical foundation of most industrial robot controllers, making it essential to understand both why it works reasonably well in many cases and precisely where its underlying assumptions break down.

### The Core Simplifying Assumption

The full manipulator dynamics are:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = \boldsymbol{\tau}$$

Independent joint control treats each joint $i$ as an isolated single-degree-of-freedom system:

$$J_{eff,i}\ddot{q}_i + b_i\dot{q}_i = \tau_i$$

where $J_{eff,i}$ is a fixed **effective inertia** for joint $i$ (typically dominated by the actuator's own rotor inertia and gearbox reflected inertia, rather than the full configuration-dependent link inertia from $M(\mathbf{q})$) and $b_i$ is an effective viscous friction/damping coefficient.

```mermaid
flowchart TD
    A["Full Coupled Manipulator Dynamics"] --> B["Independent Joint Control Assumption"]
    B --> C["Joint 1: treated as isolated 2nd-order SISO system"]
    B --> D["Joint 2: treated as isolated 2nd-order SISO system"]
    B --> E["Joint n: treated as isolated 2nd-order SISO system"]
    C --> F["Local PID controller per joint"]
    D --> F
    E --> F
    G["Coupling terms C(q,qdot)qdot, off-diagonal M(q) terms"] -.->|"treated as disturbance"| C
    G -.->|"treated as disturbance"| D
    G -.->|"treated as disturbance"| E
```

### Why This Simplification Is Often Practically Reasonable

**Key Points:**

- **High gear reduction ratios:** many industrial manipulators use high-ratio gearboxes (harmonic drives, cycloidal drives) between the actuator motor and the joint output; gear reduction scales the *reflected* load inertia seen by the motor down by the square of the gear ratio, meaning the motor's own rotor inertia can dominate the effective inertia at the motor shaft, substantially reducing the relative significance of the configuration-dependent link inertia and inter-joint coupling terms from the motor's perspective.
- **Actuator bandwidth vs. coupling dynamics:** if the local joint servo loop bandwidth is much faster than the rate at which coupling disturbances (from other joints' motion) change, the local controller can often reject these coupling effects as if they were a relatively slow, bounded disturbance, similar in spirit to how a fast inner control loop can reject slower external disturbances in general feedback control.
- **[Inference — general robotics engineering practice, reflecting reduced practical need for full dynamic decoupling in many gear-reduced industrial designs]** These two factors combine to make independent joint PID control a genuinely adequate solution for many industrial manipulator applications with moderate-to-high gear ratios and moderate speed/precision requirements, which is a substantial part of why it remains the dominant approach in industrial robot controllers despite the theoretical availability of more sophisticated model-based alternatives like computed torque control.

### Where the Assumption Breaks Down

**Key Points:**

- **Direct-drive or low-reduction-ratio manipulators:** without significant gear reduction to attenuate the reflected link inertia and coupling terms, the full configuration-dependent, coupled dynamics are felt much more directly at the joint level, and independent joint control's fixed-inertia assumption becomes substantially less accurate.
- **High-speed or high-precision motion:** as commanded joint velocities and accelerations increase, the magnitude of the neglected Coriolis/centrifugal coupling terms (which scale with velocity, in some cases with velocity squared or products of joint velocities) grows, increasing tracking error unaccounted for by the fixed local per-joint model.
- **Large payload or reach variation:** since independent joint control uses a fixed effective inertia per joint, significant changes in payload mass or manipulator configuration (arm extended vs. folded) — both of which substantially change the true configuration-dependent inertia $M(\mathbf{q})$ — are not accounted for, potentially requiring conservative (lower-performance) fixed gains to maintain stability and acceptable tracking across the full range of expected operating conditions.
- **Lightweight, flexible-link manipulators:** designs favoring low mass (e.g., for safety in human-robot collaboration or for reduced actuator sizing) often have lower gear ratios and more pronounced structural flexibility, both of which push against the assumptions that make independent joint control adequate.

### Standard Independent Joint Controller Structure

The most common structure for each joint's local controller is a **cascaded control loop**: an inner (fast) velocity loop nested within an outer (slower) position loop, sometimes with an innermost current/torque loop as well.

```mermaid
flowchart LR
    A["Desired position q_des"] --> B["Position Loop (PID or PD)"]
    B -->|"velocity command"| C["Velocity Loop (PI)"]
    C -->|"torque/current command"| D["Current/Torque Loop (PI, fastest)"]
    D --> E["Motor + Gearbox + Joint"]
    E -->|"position feedback"| B
    E -->|"velocity feedback"| C
    E -->|"current feedback"| D
```

**Key Points:**

- **Cascaded loop bandwidth ordering:** the innermost loop (current/torque) is designed to be the fastest, followed by the velocity loop, followed by the (slowest) position loop — this ordering is standard practice because it allows each outer loop to treat the inner loop's dynamics as effectively instantaneous relative to its own timescale, simplifying the outer loop's design and improving overall disturbance rejection.
- **Feedforward augmentation:** independent joint control is frequently augmented with velocity and acceleration feedforward terms (using the desired trajectory's $\dot{q}_{des}, \ddot{q}_{des}$ directly, scaled by nominal per-joint inertia/friction estimates) to reduce reliance on feedback error alone for tracking a moving trajectory — this is a lightweight, partial step toward model-based control without requiring the full coupled dynamics model used in computed torque control.
- **Gravity compensation as a common enhancement:** because gravity torque $G(\mathbf{q})$ is often the single largest, most predictable, and most configuration-dependent disturbance affecting joint tracking (particularly for joints supporting significant static load against gravity), adding a gravity-compensation feedforward term to an otherwise independent joint PID controller is one of the most common and effective low-cost enhancements, without requiring the full computed-torque control complexity.

### Worked Example: Independent Joint PID with Coupling Disturbance

```python
import numpy as np

def true_2link_dynamics(q, qd, tau, m1, m2, l1, l2, g=9.81):
    """True coupled dynamics, used only to simulate the 'real' plant."""
    q1, q2 = q
    qd1, qd2 = qd
    M = np.array([
        [(m1+m2)*l1**2 + m2*l2**2 + 2*m2*l1*l2*np.cos(q2),
         m2*l2**2 + m2*l1*l2*np.cos(q2)],
        [m2*l2**2 + m2*l1*l2*np.cos(q2), m2*l2**2]
    ])
    Cqd = np.array([
        -m2*l1*l2*np.sin(q2)*(2*qd1*qd2 + qd2**2),
        m2*l1*l2*np.sin(q2)*qd1**2
    ])
    G = np.array([
        (m1+m2)*g*l1*np.cos(q1) + m2*g*l2*np.cos(q1+q2),
        m2*g*l2*np.cos(q1+q2)
    ])
    qdd = np.linalg.solve(M, tau - Cqd - G)
    return qdd

# Independent joint PID: each joint controlled with NO knowledge of the other joint
Kp = np.array([80.0, 80.0])
Kd = np.array([15.0, 15.0])

m1, m2, l1, l2 = 2.0, 1.0, 1.0, 0.7  # joint 2 significantly lighter/shorter than joint 1
dt = 0.001
T = 2.0
steps = int(T/dt)

q = np.array([0.0, 0.0])
qd = np.array([0.0, 0.0])
q_des = np.radians([45, 20])

q_history = []
for k in range(steps):
    e = q_des - q
    tau = Kp * e - Kd * qd   # independent PD per joint, no coupling/gravity compensation
    qdd = true_2link_dynamics(q, qd, tau, m1, m2, l1, l2)
    qd = qd + dt*qdd
    q = q + dt*qd
    q_history.append(q.copy())

q_history = np.array(q_history)
print(f"Final joint position: {np.degrees(q)} degrees")
print(f"Target: {np.degrees(q_des)} degrees")
print(f"Final error: {np.degrees(q_des - q)} degrees")
print(f"\nSteady-state error is expected to be nonzero due to uncompensated gravity torque G(q),")
print(f"since this simple PD law has no integral action or gravity feedforward term.")
```

**Output** [behavior may vary with gain selection and the specific dynamics parameters]: because this example uses pure PD control with no gravity compensation and no coupling awareness, a persistent nonzero steady-state error is typically observed (consistent with the well-known limitation that a pure proportional/derivative controller cannot fully reject a constant disturbance like gravity torque without integral action or explicit feedforward compensation), and transient tracking during motion may show cross-coupling artifacts (joint 2's motion affecting joint 1's transient response and vice versa) that a fully coupled controller like computed torque control would explicitly cancel.

### Independent Joint Control vs. Model-Based Control

| Property | Independent Joint Control | Computed Torque Control |
| --- | --- | --- |
| Uses full manipulator dynamics model | No | Yes (M, C, G) |
| Computational cost per cycle | Very low | Higher (full dynamics evaluation) |
| Accuracy at low speed, high gear ratio | Generally adequate | Provides margin but may be unnecessary |
| Accuracy at high speed / direct-drive / heavy payload variation | Degrades significantly | Maintains decoupled linear error dynamics (given accurate model) |
| Typical deployment | Most industrial robot controllers (as a baseline) | Research, high-performance, or direct-drive systems |
| Tuning complexity | Simple, per-joint, well-understood | Requires accurate dynamics model identification |

### Practical Design Guidance

**Key Points:**

- **When independent joint control is likely sufficient:** moderate-to-high gear reduction, moderate speed/acceleration requirements, relatively fixed or well-characterized payload, and applications where per-joint PID tuning margin can comfortably absorb the neglected coupling effects.
- **When to consider upgrading to model-based control:** direct-drive or low-reduction actuators, high-speed/high-precision trajectory tracking requirements, significant payload variability, or applications (e.g., collaborative/lightweight arms) where reduced gear ratios are chosen deliberately for other reasons (backdrivability, safety), removing the mechanical "free" decoupling that gear reduction otherwise provides.
- **Incremental enhancement path:** gravity compensation feedforward is typically the first and highest-value addition to a base independent joint PID controller before considering the full complexity of computed torque control, since gravity torque is often the single largest and most easily modeled disturbance affecting steady-state tracking accuracy.

### Related Topics

- Computed Torque Control
- Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)
- Gravity Compensation and Feedforward Control
- Cascaded Control Loop Design (Position/Velocity/Current)
- Kinematics Review for Control Context
- PID Anti-Windup Techniques
- Operational-Space (Task-Space) Control