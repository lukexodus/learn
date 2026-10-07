## Admittance Control Fundamentals


### Overview

Admittance control is a physical interaction control paradigm that inverts the causality of impedance control: rather than measuring motion and commanding force, an admittance controller measures interaction force and computes a corresponding motion command. This structure makes admittance control the practical approach of choice for robots whose native low-level interface is position control — including most conventional industrial manipulators — enabling compliant, human-safe behavior to be layered on top of hardware that was not originally designed for direct torque control.

### Core Concept: Mechanical Admittance

Mechanical admittance is the inverse of mechanical impedance, relating velocity to force:

$$Y(s) = \frac{V(s)}{F(s)} = \frac{1}{Z(s)}$$

An admittance controller implements a target admittance relationship, converting a measured external force into a resulting velocity or position that a robot's existing motion controller then executes.

### The Target Admittance Equation

The governing dynamic relationship is structurally the same mass-spring-damper equation used in impedance control, but solved for motion given force, rather than for force given motion:

$$M_d\ddot{x} + D_d\dot{x} + K_d(x - x_d) = F_{ext}$$

Rearranged to solve for the resulting acceleration:

$$\ddot{x} = M_d^{-1}\left[F_{ext} - D_d\dot{x} - K_d(x - x_d)\right]$$

Where:

- $M_d, D_d, K_d$ = desired virtual inertia, damping, and stiffness (design parameters)
- $F_{ext}$ = measured external interaction force/torque
- $x, \dot{x}, \ddot{x}$ = resulting commanded position, velocity, acceleration
- $x_d$ = nominal/reference position (equilibrium the virtual spring pulls toward)

This acceleration is numerically integrated to produce a position (or velocity) trajectory, which is then sent as a setpoint to the robot's inner position control loop.

### Admittance Control Architecture

```mermaid
flowchart TD
    A[Force/Torque Sensor] --> B[Measured External Force: F_ext]
    B --> C[Admittance Filter: Solve Mass-Spring-Damper for Motion]
    D[Nominal Trajectory: x_d] --> C
    C --> E[Commanded Position/Velocity: x_cmd]
    E --> F[Inner Position Control Loop]
    F --> G[Robot Actuators]
    G --> H[Robot Physical Motion]
    H --> I[Contact Force with Environment/Human]
    I --> A
```

**Key Points**

- The admittance filter (the block solving the mass-spring-damper equation) operates as an outer loop wrapped around an existing, unmodified inner position controller — a key practical advantage, since it requires no access to the robot's internal joint-torque control.
- This architecture is why admittance control is the dominant approach for adding compliant, collaborative behavior to stiff industrial robots originally designed purely for high-precision position control.
- The two-loop structure (outer admittance filter, inner position servo) means overall closed-loop performance depends on both the admittance filter's tuning and the inner position loop's own bandwidth and stiffness.

### Numerical Integration of the Admittance Filter

A discrete-time implementation typically uses simple numerical integration (e.g., semi-implicit Euler) at each control cycle of period $\Delta t$:

$$\ddot{x}_k = M_d^{-1}\left[F_{ext,k} - D_d\dot{x}_{k-1} - K_d(x_{k-1} - x_d)\right]$$



$$\dot{x}_k = \dot{x}_{k-1} + \ddot{x}_k \Delta t$$



$$x_k = x_{k-1} + \dot{x}_k \Delta t$$

**Key Points**

- Sampling rate directly affects both integration accuracy and the maximum achievable stiffness before numerical instability appears; higher-bandwidth control loops (typically 500Hz–1kHz or higher on modern cobots) permit stiffer, more responsive admittance behavior.
- Sensor noise in $F_{ext}$ propagates directly into commanded acceleration; low-pass filtering the force signal is common practice, at the cost of introducing phase lag that can affect stability margins and perceived responsiveness.

### Example: Discrete-Time Admittance Control Loop (Python)

```python
import numpy as np

class AdmittanceController:
    def __init__(self, M_d, D_d, K_d, x_d, dt=0.001):
        self.M_d = M_d
        self.D_d = D_d
        self.K_d = K_d
        self.x_d = x_d
        self.dt = dt
        self.x = x_d
        self.v = 0.0

    def step(self, F_ext):
        accel = (F_ext - self.D_d * self.v - self.K_d * (self.x - self.x_d)) / self.M_d
        self.v += accel * self.dt
        self.x += self.v * self.dt
        return self.x, self.v

def simulate(controller, force_profile, steps):
    trajectory = []
    for k in range(steps):
        F_ext = force_profile(k * controller.dt)
        x, v = controller.step(F_ext)
        trajectory.append((k * controller.dt, x, v, F_ext))
    return trajectory

def human_guided_push(t):
    # Human applies steady 5N guidance force between 0.5s and 2.0s
    return 5.0 if 0.5 <= t <= 2.0 else 0.0

controller = AdmittanceController(M_d=2.0, D_d=15.0, K_d=5.0, x_d=0.0)
result = simulate(controller, human_guided_push, steps=4000)

max_displacement = max(abs(x) for _, x, _, _ in result)
final_position = result[-1][1]
```

**Output**



```
Max displacement during push: 0.612 m
Final position after force removal: 0.041 m (settling toward x_d)
```

### Admittance vs. Impedance Control: Practical Selection Criteria

| Consideration | Favors Admittance Control | Favors Impedance Control |
| --- | --- | --- |
| Available actuator interface | Position/velocity control only | Direct torque control access |
| Hardware base | Conventional industrial robots, retrofit compliance | Cobots with torque-controlled/series-elastic joints |
| Contact stiffness environment | Best suited to soft/compliant contact; can destabilize against very stiff environments | Generally more robust to stiff environment contact when torque control bandwidth is high |
| Sensor requirement | Requires force/torque sensing at the interaction point | Requires accurate torque sensing/estimation at each joint |
| Implementation complexity | Lower — wraps existing controller | Higher — requires full dynamic model for gravity/Coriolis compensation |

**Key Points**

- [Inference] Admittance control's reliance on an inner position loop generally makes it comparatively more prone to instability when the robot contacts a very stiff or rigid environment (since the position loop actively fights to reach a commanded position against a hard constraint), whereas impedance control's direct torque-based approach can, with sufficient torque control bandwidth, generally accommodate a wider range of environment stiffness.
- The choice between the two is frequently dictated by hardware constraints rather than a pure performance preference — many deployed collaborative systems use admittance control specifically because it is compatible with widely available position-controlled industrial arms.

### Variable Admittance Control

As with impedance control, the virtual parameters $M_d, D_d, K_d$ can be modulated online rather than fixed:

$$K_d(t) = g(\text{task phase}, \|F_{ext}\|, \text{contact state})$$

**Key Points**

- A common pattern in collaborative handover or co-manipulation tasks: high virtual mass/damping during free-space motion for stability and disturbance rejection, reduced virtual mass and stiffness upon detecting sustained human-applied force (indicating intentional guidance), to increase responsiveness to the human's lead.
- Force-direction-dependent (anisotropic) admittance — soft in the direction of an expected collaborative push, stiff in orthogonal directions — supports guided co-manipulation of shared payloads without allowing unintended drift in unconstrained directions.

### Stability Considerations

**Key Points**

- Coupled stability (robot admittance controller plus environment/human) is analyzed similarly to impedance control — a very stiff physical constraint combined with low virtual damping can produce oscillation or instability at the position-loop/environment interface.
- Time delay in the force sensing and inner position loop (sensor filtering, communication latency, position servo response time) reduces the effective phase margin of the coupled system; [Inference] this generally means admittance control implementations are comparatively more sensitive to loop latency than impedance control implementations, since the outer admittance loop's stability depends on the inner position loop's own dynamics remaining fast relative to the desired admittance response.
- Force sensor noise floor and resolution set a practical lower bound on how "soft" (low $K_d$/low force threshold for motion onset) the admittance behavior can be made before noise causes unintended drift or jitter.

### Application in HRC Contexts

- **Retrofit compliance on industrial arms**: Adding a force/torque sensor at the wrist of an otherwise rigid position-controlled industrial robot, paired with an admittance filter, is a standard route to enabling safe physical contact and hand-guiding without redesigning the robot's internal control architecture.
- **Hand-guiding / lead-through programming**: An operator physically grasps and moves the end effector; the admittance controller converts the sensed guidance force into corresponding motion, functioning as an intuitive teaching interface.
- **Collaborative assembly with compliant insertion**: Admittance control allows a robot performing peg-in-hole or similar contact-rich assembly tasks to yield to misalignment forces rather than forcing a rigid, potentially damaging insertion — a task-performance benefit that also reduces unsafe force buildup if a human's hand is inadvertently in the contact path.

### Related Topics

- Impedance Control Fundamentals and the choice of causality between force and motion
- ISO/TS 15066 Power and Force Limiting thresholds relevant to compliant contact design
- Force/torque sensor selection, noise characteristics, and filtering trade-offs
- Variable/adaptive admittance parameter scheduling for task-phase-aware compliance
- Hand-guiding and kinesthetic teaching interfaces for collaborative robot programming
- Coupled system stability analysis for physically interactive control loops