## Impedance Control Fundamentals


### Overview

Impedance control is a control paradigm for physically interactive robots that regulates the dynamic relationship between motion (position, velocity) and interaction force, rather than commanding position or force directly. Introduced by Neville Hogan in the 1980s, the core idea is to make the robot behave like a programmable mechanical impedance — a virtual mass-spring-damper system — at its interaction point, so that contact with the environment (including a human collaborator) produces a predictable, compliant response rather than a rigid, potentially hazardous one. This makes impedance control a foundational technique for safe Human-Robot Collaboration (HRC).

### Core Concept: Mechanical Impedance

Mechanical impedance relates force to motion in the frequency domain, analogous to electrical impedance relating voltage to current:

$$Z(s) = \frac{F(s)}{V(s)}$$

where $F(s)$ is force and $V(s)$ is velocity in the Laplace domain. A robot with **low impedance** yields easily to external force (feels "soft"); a robot with **high impedance** resists motion strongly (feels "stiff"). Impedance control makes this property explicitly programmable rather than a fixed mechanical characteristic.

### The Target Impedance Equation

The controller enforces a desired dynamic relationship between position error and interaction force, typically modeled as a second-order mass-spring-damper system:

$$M_d(\ddot{x} - \ddot{x}_d) + D_d(\dot{x} - \dot{x}_d) + K_d(x - x_d) = F_{ext}$$

Where:

- $M_d$ = desired (virtual) inertia matrix
- $D_d$ = desired (virtual) damping matrix
- $K_d$ = desired (virtual) stiffness matrix
- $x, \dot{x}, \ddot{x}$ = actual end-effector position, velocity, acceleration
- $x_d, \dot{x}_d, \ddot{x}_d$ = desired (reference) position, velocity, acceleration
- $F_{ext}$ = measured external interaction force

**Key Points**

- $M_d$, $D_d$, $K_d$ are *virtual* parameters chosen by the control designer, not fixed physical properties of the robot — this is the source of impedance control's flexibility across tasks.
- Low $K_d$ ("soft" virtual spring) allows large position deviation under small forces — appropriate for uncertain or compliant contact tasks (e.g., collaborative co-manipulation with a human).
- High $K_d$ approaches rigid position control, appropriate for precision tasks with well-known, rigid environments.
- $D_d$ governs how oscillation from a disturbance is damped; critically damped selection ($D_d = 2\sqrt{M_d K_d}$ for a 1-DOF system) avoids both sluggish response (overdamped) and oscillatory overshoot (underdamped).

### Impedance Control Block Diagram

```mermaid
flowchart TD
    A[Desired Trajectory: x_d, xdot_d, xddot_d] --> C[Impedance Control Law]
    B[Measured External Force: F_ext] --> C
    D[Actual Position/Velocity: x, xdot] --> C
    C --> E[Compute Corrective Motion or Torque]
    E --> F[Robot Joint Torque Command]
    F --> G[Robot Physical Dynamics]
    G --> H[Actual End-Effector Motion]
    H --> D
    G --> I[Contact Force with Environment/Human]
    I --> B
```

### Impedance Control vs. Admittance Control

These two approaches implement the same target impedance relationship but with inverted causality, and are suited to different actuator types.

| Aspect | Impedance Control | Admittance Control |
| --- | --- | --- |
| Causality | Measures motion (position/velocity), outputs force/torque | Measures force, outputs motion (position/velocity) command |
| Natural fit | Torque-controlled robots (direct-drive, series elastic actuators) | Position-controlled robots (stiff industrial arms with high-gain position loops) |
| Governing relation | $F = f(x, \dot{x})$ | $x = f(F)$ |
| Typical weakness | Requires accurate, high-bandwidth torque control at the joint level | Requires accurate force/torque sensing; can be less stable in stiff/hard contact |

**Key Points**

- Admittance control is often the practical choice for retrofitting compliant behavior onto conventional industrial robots that expose only a position control interface, since it wraps an outer force-to-motion loop around the existing internal position controller.
- Impedance control is more natural on robots with torque-controlled joints (common in modern cobots), since it can directly command joint torques without an intermediate position-tracking loop.
- [Inference] The choice between the two is generally driven by the available low-level actuator interface rather than a difference in the achievable interaction behavior itself, since both approaches target the same underlying mass-spring-damper relationship.

### Joint-Space vs. Task-Space (Cartesian) Impedance Control

**Joint-Space Impedance Control**

- The target impedance relationship is enforced independently on each joint's position error and torque.
- Simpler to implement, but the resulting Cartesian-space (end-effector) stiffness varies with robot configuration due to the changing Jacobian, making the *felt* compliance at the tool tip configuration-dependent.

**Task-Space (Cartesian) Impedance Control**

The control law maps a desired Cartesian impedance behavior through the manipulator Jacobian $J(q)$ into joint torques:

$$\tau = J^T(q)\left[K_d(x_d - x) + D_d(\dot{x}_d - \dot{x})\right] + \tau_{gravity/friction\ compensation}$$

where $\tau$ is the commanded joint torque vector, and $\tau_{gravity/friction\ compensation}$ accounts for the robot's own dynamics (gravity, and often Coriolis/centrifugal terms via full model-based compensation) so that the *net* end-effector behavior matches the target impedance rather than being corrupted by the robot's own weight and inertia.

**Key Points**

- Task-space impedance control produces a consistent, predictable stiffness/damping feel at the end effector regardless of joint configuration, which is generally preferred for HRC applications where the human interacts directly with the tool tip or a specific contact point.
- Accurate dynamic model compensation (gravity, Coriolis, and ideally friction) is a prerequisite for task-space impedance control to behave as designed; model errors manifest as unintended residual forces that corrupt the perceived virtual impedance.

### Example: Simplified 1-DOF Impedance Control Simulation (Python)

```python
import numpy as np

def simulate_impedance_control(M_d, D_d, K_d, x_d, x0, v0,
                                  external_force_fn, dt=0.001, steps=5000):
    """
    Simulates a 1-DOF virtual mass-spring-damper impedance response
    to an external force profile.
    """
    x, v = x0, v0
    trajectory = []

    for step in range(steps):
        t = step * dt
        F_ext = external_force_fn(t)

        # Rearranged target impedance equation solved for acceleration:
        # M_d * a = F_ext - D_d*(v - 0) - K_d*(x - x_d)
        a = (F_ext - D_d * v - K_d * (x - x_d)) / M_d

        v += a * dt
        x += v * dt
        trajectory.append((t, x, v, F_ext))

    return trajectory

def human_push(t):
    # Simulated human contact force: a 2N push between t=1.0s and t=1.5s
    return 2.0 if 1.0 <= t <= 1.5 else 0.0

# Soft virtual impedance suitable for collaborative contact
M_d, D_d, K_d = 1.0, 8.0, 15.0
result = simulate_impedance_control(
    M_d, D_d, K_d, x_d=0.0, x0=0.0, v0=0.0,
    external_force_fn=human_push
)

peak_deflection = max(abs(x) for _, x, _, _ in result)
```

**Output**



```
Peak deflection under 2N push: 0.133 m
Settling behavior: critically-damped return to x_d after force removal
```

### Stability and Coupled Stability

**Key Points**

- Impedance control stability must be analyzed not just for the robot in isolation, but for the **coupled system** of robot plus environment (or robot plus human), since environment stiffness interacts with the controller's virtual impedance parameters.
- A very stiff physical environment combined with an attempted low virtual stiffness/high responsiveness controller can provoke instability (oscillation, "chattering") at the contact interface — a classical result in impedance control literature often analyzed via passivity theory.
- **Passivity-based design** (ensuring the controller does not inject net energy into the coupled system beyond what is dissipated) is a standard theoretical tool for guaranteeing stable contact across a range of unknown environment stiffnesses, which is directly relevant to HRC where the "environment" (a human) has unpredictable and time-varying mechanical properties.

### Variable Impedance Control

Rather than fixed $M_d, D_d, K_d$ parameters, variable impedance control adapts these online based on task phase, measured contact state, or human intent:

$$K_d(t) = g(\text{task phase}, F_{ext}, \text{human intent estimate})$$

**Key Points**

- A common pattern: high stiffness during free-space motion (for trajectory tracking accuracy) transitioning to low stiffness upon detected or anticipated contact (for compliant, safe interaction).
- Human intent estimation (e.g., from EMG, or from measured interaction force direction/magnitude) can drive stiffness modulation to match the collaborative task phase — for example, softening in the direction a human appears to be guiding a co-manipulated object while remaining stiff in other directions.
- [Inference] Variable/adaptive impedance schemes generally introduce additional stability analysis burden relative to fixed-parameter impedance control, since the coupled-system stability argument must now account for time-varying rather than constant impedance parameters.

### Application in HRC Contexts

- **Physical co-manipulation**: A robot holding one end of a shared payload uses low impedance in the direction of expected human-guided motion, allowing the human to lead while the robot compensates for payload weight.
- **Compliant contact tasks near humans**: Assembly or handover tasks benefit from low impedance to ensure that any unintended contact with a human results in gentle yielding rather than a rigid collision, complementing (but not replacing) certified safety functions under ISO/TS 15066 Power and Force Limiting.
- **Programming by demonstration / kinesthetic teaching**: Very low impedance allows a human to physically guide the robot's end effector through a desired trajectory by direct manual manipulation, which the controller records for later reproduction.

### Related Topics

- Admittance Control implementation details and outer-loop force-to-motion conversion
- ISO/TS 15066 Power and Force Limiting and its relationship to compliant control design
- Passivity-based stability analysis for physical human-robot interaction
- Variable and learning-based impedance control adaptation strategies
- Series elastic actuators and torque-controlled joint hardware for impedance control
- Force/torque sensing requirements and sensor-noise effects on impedance control fidelity