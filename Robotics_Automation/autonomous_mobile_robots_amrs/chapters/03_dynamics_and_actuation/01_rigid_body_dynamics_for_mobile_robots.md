## Rigid Body Dynamics for Mobile Robots


### Overview

While kinematics describes motion in terms of position, velocity, and acceleration without reference to the forces that cause it, **dynamics** relates motion to the forces and torques (moments) responsible for it — mass, inertia, and applied forces. For Autonomous Mobile Robots (AMRs), rigid body dynamics underlies torque/power sizing of actuators, realistic trajectory feasibility (can the robot actually accelerate this fast?), simulation fidelity, and model-based control approaches such as model predictive control (MPC).

### Newton-Euler Equations

**Key Points**

- A rigid body's motion is fully described by two coupled vector equations: **Newton's second law** for translational motion and **Euler's equation** for rotational motion.
- **Translational (Newton)**:

$$\mathbf{F} = m\,\mathbf{a} = m\,\dot{\mathbf{v}}$$

where $\mathbf{F}$ is net applied force, $m$ is total mass, and $\mathbf{a}$ is the linear acceleration of the center of mass (CoM).

- **Rotational (Euler)**, expressed in a body-fixed frame aligned with the principal axes of inertia:

$$\boldsymbol{\tau} = I\,\dot{\boldsymbol{\omega}} + \boldsymbol{\omega} \times (I\,\boldsymbol{\omega})$$

where $\boldsymbol{\tau}$ is net applied torque about the CoM, $I$ is the (3×3) inertia tensor, and $\boldsymbol{\omega}$ is angular velocity. The cross-product term $\boldsymbol{\omega} \times (I\boldsymbol{\omega})$ is the **gyroscopic/Coriolis coupling term**, capturing the fact that angular momentum direction changes even under zero applied torque when the body is rotating about a non-principal axis.

- For most ground AMRs operating in the horizontal plane with motion largely constrained to 2D (planar translation plus yaw rotation), the full 3D Euler equation simplifies considerably, since angular velocity is dominated by a single yaw component and the gyroscopic cross-coupling term becomes negligible for near-planar motion — a simplification exploited heavily in planar mobile robot dynamic models.

### Planar Rigid Body Model for Ground AMRs

For a ground AMR with planar configuration $(x, y, \theta)$, mass $m$, and yaw moment of inertia $I_z$ (about the vertical axis through the CoM), the simplified planar dynamics are:

$$F_x = m\,\ddot{x}, \quad F_y = m\,\ddot{y}, \quad \tau_z = I_z\,\ddot{\theta}$$

**Key Points**

- $I_z$ (yaw moment of inertia) is the single most important inertial parameter for planar ground AMR dynamics, governing how much torque is required to achieve a desired angular acceleration $\ddot\theta$ — a heavier or more elongated chassis (mass distributed farther from the yaw axis) requires proportionally more torque for the same angular acceleration.
- These equations are typically expressed in the **body-fixed frame** (aligned with the chassis) rather than the world frame for control purposes, since applied wheel/track forces naturally act along body-fixed directions (forward/lateral relative to the chassis), requiring a rotation transformation to relate body-frame forces to world-frame acceleration.

### Center of Mass and Moment of Inertia

**Key Points**

- The **center of mass (CoM)** location relative to the chassis geometric center directly affects both static stability (as covered under support polygons in this curriculum's legged locomotion material) and dynamic behavior (e.g., weight transfer during acceleration/braking, covered below).
- The **moment of inertia** $I_z$ about the yaw axis can be estimated analytically for simple geometric mass distributions (e.g., treating the chassis as a uniform rectangular prism: $I_z = \frac{m}{12}(w^2 + l^2)$ for a rectangular plate of width $w$ and length $l$) or measured empirically via a **bifilar/trifilar pendulum test**, where the robot chassis is suspended and its torsional oscillation period is used to back-calculate $I_z$.
- Payload placement significantly affects both CoM location and $I_z$ — AMRs designed for variable or off-center payloads (e.g., forklift-style or tow-tractor AMRs) often require online estimation or worst-case bounding of these parameters for safe, well-tuned dynamic control, since a fixed nominal-mass controller may be poorly tuned once a heavy or eccentrically-placed payload is added.

### Weight Transfer During Acceleration/Braking

For a ground vehicle accelerating or braking, longitudinal weight transfer between front and rear axles is a first-order dynamic effect arising from the moment balance about the contact patch, driven by CoM height $h$ above the ground and wheelbase $L$:

$$\Delta F_z = \frac{m\,a_x\,h}{L}$$

where $\Delta F_z$ is the change in normal load transferred from one axle to the other, and $a_x$ is longitudinal acceleration (positive for acceleration, negative for braking).

**Key Points**

- Under acceleration, normal load transfers **rearward** (increasing rear axle load, decreasing front); under braking, load transfers **forward**. This directly affects the traction available at each axle (per this chapter's traction/friction modeling, since available force scales with normal load $N$), meaning peak achievable acceleration/deceleration is itself a function of $h$ and $L$, not just the nominal friction coefficient.
- AMRs with high CoM height (e.g., tall, top-heavy payload configurations) experience more pronounced weight transfer and are correspondingly more prone to wheel slip during aggressive acceleration/braking, and in extreme cases, tip-over risk — a critical safety consideration for AMR speed/acceleration profile design, especially for platforms carrying variable-height loads.

### System Diagram: Force/Torque Balance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Planar Rigid Body Force/Torque Balance (svg_diagram)</text>
<rect x="220" y="160" width="260" height="100" rx="10" fill="#eef2ff" stroke="#333" stroke-width="2" />
<circle cx="350" cy="210" r="6" fill="#333" />
<text x="350" y="235" text-anchor="middle" font-size="12">CoM</text>

<line x1="350" y1="210" x2="450" y2="210" stroke="#1f6feb" stroke-width="3" marker-end="url(#af)" />
<text x="460" y="215" font-size="12" fill="#1f6feb">F_x</text>

<line x1="350" y1="210" x2="350" y2="140" stroke="#1f6feb" stroke-width="3" marker-end="url(#af)" />
<text x="358" y="130" font-size="12" fill="#1f6feb">F_y</text>

<path d="M 320,180 A 40 40 0 1 1 320,240" fill="none" stroke="#e05d44" stroke-width="3" marker-end="url(#ar)" />
<text x="280" y="215" font-size="12" fill="#e05d44">τ_z</text>

<rect x="230" y="255" width="16" height="30" fill="#555" />
<rect x="454" y="255" width="16" height="30" fill="#555" />
<text x="350" y="330" text-anchor="middle" font-size="11" fill="#555">m·ẍ = F_x, m·ÿ = F_y, I_z·θ̈ = τ_z</text>

</svg>

### Relating Wheel-Level Forces to Body Dynamics

**Key Points**

- The net body-frame force/torque $(F_x, F_y, \tau_z)$ used in the planar rigid-body equations is produced by summing the contribution of every individual wheel/track ground-contact force, each transformed from its local application point and direction into the body frame — this is the dynamic-level counterpart to the kinematic Jacobian relating wheel speeds to chassis velocity covered earlier in this chapter.
- For a differential-drive robot with left/right wheel forces $F_L, F_R$ (both acting along the forward direction at their respective wheel positions) and wheel separation $W$:

$$F_x = F_L + F_R, \quad \tau_z = \frac{W}{2}(F_R - F_L)$$

- This relationship is the basis for **dynamic (as opposed to purely kinematic) motor torque allocation**: given a desired body-frame acceleration and angular acceleration, the required per-wheel force/torque commands can be back-calculated, which is essential for control approaches that must respect actuator torque limits or that actively compensate for disturbances (e.g., uneven floor incline, payload shifts) rather than assuming ideal kinematic tracking.

### Worked Example: Required Wheel Torque for Target Acceleration

**Example**

Given: AMR mass $m = 60\ \text{kg}$, desired forward acceleration $a_x = 0.8\ \text{m/s}^2$, wheel radius $r = 0.08\ \text{m}$, two driven wheels sharing load equally, no rotational acceleration demand ($\tau_z = 0$).

Required total forward force:

$$F_x = m\,a_x = 60 \times 0.8 = 48\ \text{N}$$

With $\tau_z = 0$, forces are equal: $F_L = F_R = F_x/2 = 24\ \text{N}$ each.

Required torque per wheel:

$$\tau_{\text{wheel}} = F \times r = 24 \times 0.08 = 1.92\ \text{N·m}$$

**Output**

Each drive motor (through its gearbox) must deliver approximately 1.92 N·m of torque at the wheel to achieve the target acceleration — this torque figure, combined with the wheel's required angular velocity at target speed, is the standard starting point for **motor and gearbox selection** during AMR drivetrain design, and must additionally account for rolling resistance, incline, and desired safety margin beyond this idealized flat-ground, zero-friction-loss calculation.

### Dynamics vs. Kinematics: Practical Distinction in Control Design

| Aspect | Kinematic model | Dynamic model |
| --- | --- | --- |
| Relates | Position/velocity to actuator rates | Forces/torques to acceleration |
| Requires mass/inertia parameters? | No | Yes |
| Typical use | Low-speed path tracking, odometry | Torque/motor sizing, aggressive maneuvers, MPC |
| Common AMR applicability | Sufficient for most indoor low-speed AMRs | Necessary for high-speed, high-payload, or high-precision force control |

### Dynamic Modeling Data Flow

```mermaid
flowchart TD
    A[Desired chassis acceleration: ax, ay, angular accel] --> B[Newton-Euler equations: compute required Fx, Fy, tau_z]
    B --> C[Force/torque allocation across wheels or tracks]
    C --> D[Per-wheel required force or torque]
    D --> E[Motor torque command via gearbox ratio]
    E --> F[Physical actuator output]
    F --> G[Sensed wheel forces or motor current feedback]
    G --> H[Disturbance or model-mismatch estimate]
    H --> B
```

### Practical Implementation Notes

**Key Points**

- Full 3D rigid body dynamics (6 DOF: 3 translational, 3 rotational) is generally unnecessary for ground AMRs confined to planar motion on flat or gently sloped terrain, where the reduced 3-DOF planar model $(F_x, F_y, \tau_z)$ suffices; the full 3D formulation becomes relevant for legged robots, aerial AMRs, or ground robots on significantly uneven/inclined terrain where roll and pitch dynamics are non-negligible.
- [Inference] The accuracy of any dynamic model is only as good as its mass/inertia parameter estimates; poorly characterized or highly variable payloads (common in logistics AMR applications) are a frequent source of degraded model-based control performance in practice, motivating either conservative worst-case tuning or online parameter adaptation/estimation approaches.
- Rigid body dynamics forms the foundation for more advanced dynamic control techniques covered later in this chapter, including full dynamic modeling with actuator/motor dynamics, and model-based control approaches such as computed-torque control and model predictive control (MPC).

**Related Topics**

- Motor and gearbox selection and sizing
- Wheel slippage and traction modeling
- Computed-torque and model-based feedback control
- Model Predictive Control (MPC) for mobile robots
- Moment of inertia estimation techniques (bifilar/trifilar pendulum)
- Full dynamic modeling with actuator and drivetrain dynamics
- Tip-over stability analysis for high-CoM payload AMRs