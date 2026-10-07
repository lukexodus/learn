## Floating Base Dynamics for Legged Systems


### Overview

Floating base dynamics extends the fixed-base manipulator dynamics formulation to systems whose base link is not rigidly attached to a fixed reference frame — legged robots, in particular, have a free-floating torso/pelvis whose position and orientation relative to the world are themselves dynamic states, not directly actuated, and only indirectly influenced through ground contact forces transmitted via the legs. This fundamentally changes both the structure of the equations of motion and the character of the control problem compared to fixed-base manipulators.

### The Floating Base Model

**Key Points**

- The floating base is modeled as a virtual 6-DOF joint (3 translational + 3 rotational) connecting the robot's base link to a fixed inertial world frame, with **no actuator** at this virtual joint — the base cannot be directly commanded, unlike every other (actuated) joint in the kinematic tree
- Generalized coordinates extend to $q = [q_b, q_j]$, where $q_b \in SE(3)$ represents base position/orientation and $q_j \in \mathbb{R}^n$ represents the actuated joint angles
- The equation of motion retains the same general structure as the fixed-base case, but partitions into actuated and unactuated (base) rows:

$$\begin{bmatrix} \tau_b \\ \tau_j \end{bmatrix} = \begin{bmatrix} M_{bb} & M_{bj} \\ M_{jb} & M_{jj} \end{bmatrix}\begin{bmatrix} \ddot{q}_b \\ \ddot{q}_j \end{bmatrix} + \begin{bmatrix} C_b \\ C_j \end{bmatrix} + \begin{bmatrix} G_b \\ G_j \end{bmatrix} + J_c^T F_c$$

where $\tau_b = 0$ always (the base has no actuator), $\tau_j$ is the actual commanded joint torques, and $J_c^T F_c$ represents contact forces $F_c$ transmitted through contact Jacobians $J_c$ from the ground (or other environment contact points) into the generalized coordinate space

### The Underactuation Problem

**Key Points**

- Because $\tau_b = 0$ always, the base's motion cannot be directly commanded — it can only be influenced indirectly, through the reaction forces generated at ground contact points via the actuated legs. This is the defining characteristic of **underactuated** legged locomotion: the number of actuated degrees of freedom is strictly less than the total degrees of freedom of the system (base + joints)
- This underactuation is precisely why legged locomotion control (particularly for dynamically-balancing bipeds) is substantially more challenging than fixed-base or fully-actuated wheeled mobile robot control: achieving a desired *base* trajectory (e.g., walking forward while remaining upright) requires solving for a *sequence of contact forces and joint torques* that indirectly produces the desired unactuated base motion, rather than directly commanding it

### Contact Constraints in Floating Base Dynamics

**Key Points**

- Ground contact introduces additional constraint equations into the floating-base dynamics: when a foot is in stance, its contact point velocity (and typically acceleration) relative to the ground must be zero (assuming no slipping), which constrains the relationship between base motion and joint motion during that contact phase
- These contact constraints are what allow ground reaction forces to influence base motion at all — the constraint Jacobian $J_c$ maps generalized coordinate velocities to contact point velocities, and its transpose $J_c^T$ maps contact forces back into equivalent generalized forces/torques (following the identical virtual-work principle used for the Jacobian transpose in fixed-base manipulator force control)
- The specific set of active contact constraints changes discretely as the robot's feet make and break ground contact through the gait cycle, making the overall dynamics a **hybrid system**: continuous dynamics within each stance/swing configuration, punctuated by discrete transitions (impacts) at contact changes

### Impact Dynamics

**Key Points**

- When a swing foot makes contact with the ground, an idealized instantaneous "impact" is commonly assumed, causing a discontinuous change in generalized velocities (an impulsive contact force over infinitesimal time producing a finite velocity change) — modeled via impulse-momentum conservation with an assumed coefficient of restitution (often assumed perfectly inelastic, i.e., zero rebound velocity at the newly-formed contact, for walking robot analysis)
- [Inference] This idealized instantaneous-impact assumption simplifies analysis considerably but is itself an approximation of the true, finite-duration (though typically brief) contact transient that occurs on real hardware, with the practical accuracy of the idealization depending on foot/ground material properties and impact velocity

### Floating Base Kinematic Tree Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340">
\<style\>
.base { fill: #fdeecd; stroke: #b8860b; stroke-width: 2; }
.link { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.contact { fill: #f8d7da; stroke: #c62828; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.small { font-family: sans-serif; font-size: 10px; fill: #444; }
.virt { stroke: #b8860b; stroke-width: 2; stroke-dasharray: 5,3; }
\</style\>
<line class="virt" x1="60" y1="260" x2="60" y2="80" />
<text class="small" x="10" y="170" transform="rotate(-90 10 170)">virtual unactuated 6-DOF joint</text>
<rect class="base" x="300" y="60" width="180" height="60" />
<text class="label" x="390" y="95" text-anchor="middle">Floating Base (torso)</text>
<rect class="link" x="150" y="180" width="120" height="45" />
<text class="label" x="210" y="207" text-anchor="middle">Leg 1 (stance)</text>
<rect class="link" x="510" y="180" width="120" height="45" />
<text class="label" x="570" y="207" text-anchor="middle">Leg 2 (swing)</text>
<line x1="330" y1="120" x2="210" y2="180" stroke="#4a6fa5" stroke-width="1.5" />
<line x1="450" y1="120" x2="570" y2="180" stroke="#4a6fa5" stroke-width="1.5" />
<rect class="contact" x="170" y="270" width="80" height="30" />
<text class="label" x="210" y="290" text-anchor="middle">Contact</text>
<line x1="210" y1="225" x2="210" y2="270" stroke="#c62828" stroke-width="2" marker-end="url(#fc)" />
<text class="small" x="215" y="255">F_c (ground reaction)</text>

<text class="small" x="500" y="255">No contact — swing leg unconstrained</text>

</svg>

### Floating Base Dynamics Evaluation Flow

```mermaid
flowchart TD
    A[Extended generalized coordinates: base pose plus joint angles] --> B[Identify current stance/swing contact set]
    B --> C[Construct contact Jacobian J_c for active contacts]
    C --> D[Partition equation of motion: actuated joints vs unactuated base]
    D --> E{Solving inverse dynamics or forward dynamics?}
    E -->|Inverse: given desired qddot, find tau and contact forces| F[Solve constrained optimization: satisfy tau_b=0, contact constraints]
    E -->|Forward: given tau, find qddot| G[Solve floating-base forward dynamics with contact constraints]
    F --> H[Output: joint torques and required ground reaction forces]
    G --> I[Output: resulting base and joint accelerations]
    H --> J{Contact state changes this step?}
    I --> J
    J -->|Yes: foot touchdown/liftoff| K[Apply impact dynamics / update contact set]
    J -->|No| L[Continue within current contact phase]
    K --> B
```

### Whole-Body Control Implications

**Key Points**

- Controlling a floating-base legged robot typically requires solving, at each control cycle, a constrained optimization problem simultaneously determining joint torques and required ground reaction forces that (a) satisfy the underactuated base dynamics, (b) respect the friction cone constraint at each active contact (ground reaction forces cannot exceed the friction cone, or the foot will slip), and (c) achieve desired task objectives (center-of-mass trajectory, foot placement, torso orientation)
- This is the basis of modern **whole-body control** frameworks for legged robots, commonly formulated as quadratic programs (QP) solved in real-time, incorporating the floating-base dynamics, contact constraints, and task objectives as a unified optimization rather than treating balance and task execution as separate sequential problems
- Simpler, reduced-order models (e.g., the Linear Inverted Pendulum Model, LIPM, or the Zero Moment Point, ZMP, criterion) are frequently used as computationally cheaper approximations of full floating-base dynamics for real-time balance and footstep planning, trading some dynamic fidelity for substantially reduced computational cost

### Practical Considerations

- **Reduced-order vs. full-order models**: [Inference] while full floating-base rigid-body dynamics provides the most physically accurate model, its computational cost and the difficulty of solving the associated whole-body optimization in real time has historically motivated widespread practical reliance on reduced-order approximations (LIPM, ZMP) for balance-critical real-time control, with full-order models used more for offline trajectory optimization or where computational budgets permit
- **State estimation dependency**: unlike fixed-base manipulators (where base pose is known by definition), floating-base robots require **base state estimation** — typically fusing IMU data, leg kinematics (using stance leg contact as a de facto ground reference), and sometimes additional exteroceptive sensing — since the base pose is not directly measured and errors in this estimate propagate directly into the whole-body dynamics/control computation
- **Contact force sensing/estimation**: accurate whole-body control benefits from measuring or estimating actual ground reaction forces (via force/torque sensors in the feet, or inferred from joint torque sensing), since the assumed contact model may not perfectly match real ground compliance, friction, or unexpected terrain irregularities

### Example

For a bipedal robot in single-support stance (one foot on the ground, the other swinging) attempting to track a desired center-of-mass trajectory while maintaining balance:

1. The floating base's 6-DOF pose is included as unactuated generalized coordinates alongside the leg/arm joint angles
2. The stance foot's contact constraint (zero velocity/acceleration at the contact point, assuming no slip) is enforced via the contact Jacobian, and the associated ground reaction force is constrained to lie within the friction cone and to be non-negative (unilateral) in the normal direction
3. A whole-body QP solves simultaneously for joint torques and the (physically consistent) stance-foot ground reaction force that best tracks the desired center-of-mass and swing-foot trajectories, subject to these underactuation and contact constraints — rather than commanding torso motion directly, which the unactuated base dynamics does not permit

### Conclusion

Floating base dynamics generalizes fixed-base manipulator dynamics to systems where the base itself is a free, unactuated 6-DOF entity, introducing fundamental underactuation that can only be resolved through ground contact forces acting via constraint Jacobians. This structural distinction — and the resulting hybrid, contact-constrained, underactuated dynamics — underlies the substantially greater control complexity of legged locomotion relative to fixed-base or fully-actuated mobile robot systems, motivating both full whole-body optimization-based control and simplified reduced-order balance models in practical implementations.

### Related Topics

- Rigid body dynamics fundamentals and the manipulator equation of motion
- Kinematics of mobile and legged platforms (gait and support polygon)
- Contact and friction modeling (friction cone, unilateral constraints)
- Whole-body control and quadratic programming formulations
- Zero Moment Point (ZMP) and Linear Inverted Pendulum Model (LIPM)
- Base state estimation via IMU and leg kinematics fusion
- Impact dynamics and hybrid system modeling