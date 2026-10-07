## Legged Locomotion Fundamentals


### Overview

Legged locomotion is a class of mobility for Autonomous Mobile Robots (AMRs) that uses discrete, articulated ground-contact points (feet) rather than continuous rolling contact. Unlike wheeled drive systems, legged robots can negotiate discontinuous, uneven, or unstructured terrain — stairs, rubble, gaps, and soft or loose ground — at the cost of substantially higher mechanical, actuation, and control complexity. This section covers the core concepts common across bipedal, quadrupedal, and hexapodal platforms.

### Core Kinematic Concepts

**Key Points**

- A leg is modeled as a **kinematic chain** of rigid links connected by actuated joints (typically revolute), terminating in a foot (end-effector) that contacts the ground.
- **Forward kinematics** computes foot position/orientation in the body frame given joint angles; **inverse kinematics** computes the joint angles required to place the foot at a desired position — the inverse problem is generally more computationally significant for legged control since gait planning specifies foot trajectories, not joint angles directly.
- **Degrees of freedom (DOF) per leg**: commonly 2–3 for simple hopping/quasi-static robots, and 3 for a fully expressive point-foot leg capable of arbitrary 3D foot placement (hip abduction/adduction, hip flexion/extension, knee flexion).
- The **support polygon** is the convex hull of all ground-contact points at a given instant; for static stability, the robot's projected center of mass (CoM) must remain within this polygon.

### Leg Kinematic Chain Example (3-DOF Leg)

For a common 3-DOF leg (hip abduction $\theta_1$, hip flexion $\theta_2$, knee flexion $\theta_3$), with link lengths $l_1$ (hip offset), $l_2$ (thigh), $l_3$ (shank), the forward kinematics for foot position $(x, y, z)$ relative to the hip frame is:

$$x = l_2 \sin(\theta_2) + l_3 \sin(\theta_2 + \theta_3)$$



$$y = l_1 \cos(\theta_1) + \left(l_2 \cos(\theta_2) + l_3 \cos(\theta_2+\theta_3)\right)\sin(\theta_1)$$



$$z = l_1 \sin(\theta_1) - \left(l_2 \cos(\theta_2) + l_3 \cos(\theta_2+\theta_3)\right)\cos(\theta_1)$$

**Inverse kinematics** for this configuration is typically solved analytically (closed-form, using the law of cosines for the knee angle) since a 3-DOF serial chain with this geometry is fully determined for a given target foot position:

$$\theta_3 = \pm\arccos\left(\frac{x^2+y^2+z^2 - l_2^2 - l_3^2}{2 l_2 l_3}\right)$$

The $\pm$ sign selects between "knee forward" and "knee backward" solution branches — the correct branch is chosen based on the physical joint limits and desired leg configuration (e.g., mammalian-like vs. avian-like knee bend).

### Static vs. Dynamic Stability

**Key Points**

- **Statically stable gaits** maintain the CoM projection within the support polygon at all times, permitting the robot to pause at any point in the gait cycle without falling. This requires at least 3 simultaneous ground-contact points (typically achieved with hexapod tripod gaits or slow quadrupedal walking gaits with 3+ legs down at any time).
- **Dynamically stable gaits** allow the CoM projection to leave the support polygon momentarily, relying on continued motion and active balance control to avoid falling (analogous to a human walking or running). This is necessary for bipedal locomotion (2 legs cannot maintain static stability while walking) and for fast quadrupedal gaits (trot, gallop).
- The transition from static to dynamic stability trades robustness-at-rest for speed and terrain adaptability, and requires substantially more sophisticated real-time balance control (vs. simple joint-angle sequencing for static gaits).

### Zero Moment Point (ZMP)

The **Zero Moment Point** is the point on the ground where the net moment of inertial and gravitational forces acting on the robot has no horizontal component — a widely used stability criterion for dynamically stable bipedal walking.

$$x_{\text{ZMP}} = x_{\text{CoM}} - \frac{z_{\text{CoM}}}{g}\ddot{x}_{\text{CoM}}$$



$$y_{\text{ZMP}} = y_{\text{CoM}} - \frac{z_{\text{CoM}}}{g}\ddot{y}_{\text{CoM}}$$

where $(x_{\text{CoM}}, y_{\text{CoM}}, z_{\text{CoM}})$ is the center of mass position and $g$ is gravitational acceleration.

**Key Points**

- If the ZMP remains within the support polygon, the robot will not tip over (rotate about a foot edge) — this is the standard criterion used in ZMP-based bipedal walking controllers (e.g., early Honda ASIMO-style gait generation).
- ZMP-based control is a **necessary but not sufficient condition** for dynamic stability in the broader sense — it governs tipping but does not by itself guarantee recovery from external pushes or account for underactuated dynamics during flight phases (e.g., running, where no foot is in contact).
- Modern legged control increasingly supplements or replaces pure ZMP approaches with model-predictive control (MPC) over full-body or reduced-order dynamics models (e.g., the Linear Inverted Pendulum Model, Spring-Loaded Inverted Pendulum model), particularly for quadrupeds and dynamic bipeds capable of running and jumping.

### Gait Patterns

**Key Points**

- A **gait** is a periodic pattern of leg lift-off (swing phase) and ground contact (stance phase) across all legs, typically parameterized by **duty factor** (fraction of the gait cycle each leg spends in stance) and **phase offsets** between legs.
- **Duty factor $> 0.5$**: statically stable, slower gaits (e.g., quadrupedal walk, hexapod wave gait).
- **Duty factor $< 0.5$**: dynamically stable, faster gaits with aerial/flight phases where fewer (or zero) feet are in contact (e.g., trot, gallop, bipedal running).

**Common gait types by platform:**

| Platform | Gait | Duty Factor | Stability |
| --- | --- | --- | --- |
| Hexapod | Tripod gait (3 legs down, alternating) | ~0.5 | Static |
| Hexapod | Wave gait (1 leg swings at a time) | ~0.83 | Static (highest margin) |
| Quadruped | Walk | > 0.5 | Static |
| Quadruped | Trot (diagonal leg pairs) | ~0.5 | Dynamic |
| Quadruped | Bound / Gallop | < 0.5 | Dynamic |
| Biped | Walk | ~0.5–0.6 (with double-support phase) | Dynamic |
| Biped | Run | < 0.5 (flight phase, no feet in contact) | Dynamic |

### Tripod Gait Diagram (Hexapod)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Hexapod Tripod Gait Phasing (svg_diagram)</text>

<rect x="500" y="50" width="16" height="16" fill="#1f6feb" />
<text x="522" y="63" font-size="12">Stance (ground contact)</text>
<rect x="500" y="72" width="16" height="16" fill="#e05d44" />
<text x="522" y="85" font-size="12">Swing (airborne)</text>

<g font-size="13">
<text x="40" y="70">L1</text>
<text x="40" y="105">L2</text>
<text x="40" y="140">L3</text>
<text x="40" y="175">R1</text>
<text x="40" y="210">R2</text>
<text x="40" y="245">R3</text>
</g>

<g>
<rect x="80" y="55" width="150" height="18" fill="#1f6feb" />
<rect x="80" y="90" width="150" height="18" fill="#e05d44" />
<rect x="80" y="125" width="150" height="18" fill="#1f6feb" />
<rect x="80" y="160" width="150" height="18" fill="#e05d44" />
<rect x="80" y="195" width="150" height="18" fill="#1f6feb" />
<rect x="80" y="230" width="150" height="18" fill="#e05d44" />
</g>

<g>
<rect x="240" y="55" width="150" height="18" fill="#e05d44" />
<rect x="240" y="90" width="150" height="18" fill="#1f6feb" />
<rect x="240" y="125" width="150" height="18" fill="#e05d44" />
<rect x="240" y="160" width="150" height="18" fill="#1f6feb" />
<rect x="240" y="195" width="150" height="18" fill="#e05d44" />
<rect x="240" y="230" width="150" height="18" fill="#1f6feb" />
</g>

<text x="155" y="270" text-anchor="middle" font-size="11">Phase A</text>

<text x="315" y="270" text-anchor="middle" font-size="11">Phase B</text>

</svg>

The tripod gait alternates two sets of three legs (L1/L3/R2 and L2/R1/R3) between stance and swing — at every instant, exactly one tripod set is in ground contact, forming a stable triangular support polygon while the other set repositions.

### Trajectory Generation for Swing Phase

**Key Points**

- The swing-phase foot trajectory is typically generated as a smooth curve (e.g., a **cycloid** or **Bezier curve**) from lift-off point to touchdown point, with a vertical "lift" component to provide ground clearance during the swing.
- A common simple choice for the vertical trajectory profile is a half-sinusoid or parabolic arc:

$$z_{\text{swing}}(t) = h_{\max}\sin\left(\pi \frac{t}{T_{\text{swing}}}\right), \quad 0 \le t \le T_{\text{swing}}$$

where $h_{\max}$ is the maximum foot lift height and $T_{\text{swing}}$ is the swing phase duration.

- Trajectory smoothness at touchdown (zero or low vertical velocity at contact) reduces impact forces and foot-slip risk — an important consideration distinct from wheeled odometry, since legged robots must actively manage discrete impact events at every step.

### Worked Example: Tripod Gait Timing

**Example**

Given: a hexapod using tripod gait at stride frequency $f = 2\ \text{Hz}$ (2 full gait cycles per second), with duty factor $D = 0.5$.

Gait cycle period: $T = 1/f = 0.5\ \text{s}$

Stance phase duration per leg: $T_{\text{stance}} = D \times T = 0.5 \times 0.5 = 0.25\ \text{s}$

Swing phase duration per leg: $T_{\text{swing}} = (1-D) \times T = 0.25\ \text{s}$

**Output**

Each leg spends 0.25 s on the ground and 0.25 s in the air per cycle, with the two tripod groups exactly out of phase by $T/2 = 0.25\ \text{s}$ — meaning as one tripod lifts off, the other is already mid-stance, ensuring continuous ground support from at least one full tripod at all times.

### Control Architecture Overview

```mermaid
flowchart TD
    A[High-level velocity/trajectory command] --> B[Gait scheduler: phase, duty factor, leg assignment]
    B --> C[Per-leg swing trajectory generator]
    B --> D[Per-leg stance trajectory / GRF allocation]
    C --> E[Inverse kinematics per leg]
    D --> E
    E --> F[Joint-level torque or position control]
    F --> G[Leg actuators]
    G --> H[Contact / force sensing feedback]
    H --> I[State estimator: CoM, orientation, contact state]
    I --> B
    I --> J[Balance controller: ZMP or MPC-based]
    J --> D
```

### Comparison to Wheeled Locomotion

| Property | Legged | Wheeled (general) |
| --- | --- | --- |
| Terrain adaptability | High (discrete footholds, obstacle stepping) | Low–moderate (requires continuous surface) |
| Mechanical complexity | High (multiple actuated joints per leg) | Lower (fewer actuators typically) |
| Energy efficiency on flat ground | Generally lower | Generally higher |
| Control complexity | High (real-time balance, contact scheduling) | Lower (kinematic models mostly sufficient) |
| Speed on smooth terrain | Generally lower | Generally higher |

**Related Topics**

- Zero Moment Point and Linear Inverted Pendulum Model control
- Model Predictive Control (MPC) for legged balance
- Whole-body dynamics and floating-base robot modeling
- Contact scheduling and gait generation algorithms
- Force/torque control at the joint level for compliant legged locomotion
- State estimation for legged robots (proprioceptive + IMU fusion)
- Terrain perception and foothold selection