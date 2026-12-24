## Kinematic Models for Wheeled Mobile Robots


### Overview

Kinematic models describe the relationship between a wheeled mobile robot's control inputs (wheel velocities, steering angles) and its resulting motion (position and orientation over time), without accounting for the forces and torques that produce that motion. These models form the foundation for motion planning, trajectory tracking, and low-level velocity control of ground vehicles ranging from differential-drive service robots to car-like autonomous vehicles. Unlike manipulator kinematics, mobile robot kinematics is complicated by the presence of **nonholonomic constraints** — restrictions on instantaneous velocity that cannot be integrated into equivalent restrictions on position alone.

### Key Points

- **Configuration space**: A planar wheeled robot's pose is typically represented as $q = [x, y, \theta]^T \in SE(2)$, denoting the position of a reference point (often the robot center or axle midpoint) and heading angle.
- **Nonholonomic constraint**: Most wheeled robots cannot move sideways (no lateral slip at the wheel contact point), imposing a velocity-level constraint of the form $\dot{x}\sin\theta - \dot{y}\cos\theta = 0$ that restricts the *reachable velocity directions* at each configuration but not the reachable configurations themselves — the robot can still reach any pose, just not along arbitrary paths.
- **Rolling without slipping** is the fundamental physical assumption underlying all the kinematic models below; when it is violated (e.g., on loose or icy surfaces), a purely kinematic model becomes inaccurate and dynamic/traction models are needed instead.
- **Kinematic vs. dynamic models**: Kinematic models map velocities to velocities (a first-order relationship); dynamic models additionally incorporate mass, inertia, and force/torque inputs (a second-order relationship). Kinematic models are typically sufficient for low-speed, low-acceleration motion planning and tracking control.

### Differential-Drive Robot

The differential-drive configuration uses two independently actuated wheels on a common axis, typically supplemented by passive caster wheel(s) for stability.

**Parameters**: wheel radius $r$, half the distance between wheels (track) $L$, left and right wheel angular velocities $\omega_l$, $\omega_r$.

**Wheel-to-body velocity mapping**:

$$v = \frac{r(\omega_r + \omega_l)}{2}, \qquad \omega = \frac{r(\omega_r - \omega_l)}{2L}$$

where $v$ is the linear velocity of the robot center and $\omega$ is its angular velocity (yaw rate).

**Full kinematic model** (unicycle form):

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \omega$$

**Key characteristics:**

- This is mathematically identical to the classical **unicycle model**, which is why differential-drive robots are the canonical physical realization of unicycle kinematics in mobile robotics.
- Pure rotation in place ($v=0$, $\omega \neq 0$) is achievable by commanding $\omega_r = -\omega_l$, a maneuver impossible for car-like robots.
- The mapping from $(\omega_l, \omega_r)$ to $(v, \omega)$ is linear and invertible, so velocity commands $(v, \omega)$ can always be converted back to individual wheel speeds:

$$\omega_r = \frac{v + L\omega}{r}, \qquad \omega_l = \frac{v - L\omega}{r}$$

### Bicycle Model (Car-Like Robot)

The bicycle model approximates a four-wheeled, front-steered vehicle by collapsing each axle's wheel pair into a single "virtual" wheel — valid under the Ackermann steering assumption that all wheels turn about a common instantaneous center of rotation.

**Parameters**: wheelbase $L$ (distance between front and rear axle), steering angle $\phi$ (front wheel angle relative to chassis heading), rear-axle reference point.

**Kinematic model (rear-axle reference)**:

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \frac{v}{L}\tan\phi$$

where $v$ is the speed of the rear-axle midpoint and $\phi$ is the steering angle (control input, typically bounded by $|\phi| \le \phi_{max}$).

**Key characteristics:**

- The turning radius at the rear axle is $R = L / \tan\phi$; as $\phi \to 0$, $R \to \infty$ (straight-line motion), and $\phi$ is mechanically bounded so the minimum turning radius is nonzero — unlike the differential-drive robot, a car-like robot cannot achieve in-place rotation.
- This model underlies the **Ackermann steering geometry** used in essentially all consumer and most autonomous road vehicles, where the actual left/right front wheels are commanded at slightly different angles so all four wheels roll without slip during a turn.
- A front-axle-referenced variant exists as well, with $\dot{\theta} = \frac{v \sin\phi}{L}$ when $v$ is the front-wheel speed; the choice of reference point changes the exact equations, so consistency in a given implementation is essential.

### Omnidirectional (Omniwheel/Mecanum) Robot

Omnidirectional platforms use specially constructed wheels (omniwheels with passive rollers at 45° or 90° to the main wheel axis, or mecanum wheels) that permit slip along one wheel-local direction, eliminating the nonholonomic constraint at the vehicle level.

**Key characteristics:**

- With three or more omniwheels arranged non-collinearly (or four mecanum wheels), the robot can achieve **holonomic** motion: independent, simultaneous control of $\dot{x}$, $\dot{y}$, and $\dot{\theta}$ without needing to reorient first.
- For a three-omniwheel robot with wheels mounted at $120°$ intervals, radius $R$ from the robot center, and wheel radius $r$, the forward kinematics take the general form:

$$\begin{bmatrix} \omega_1 \\ \omega_2 \\ \omega_3 \end{bmatrix} = \frac{1}{r} J(\theta) \begin{bmatrix} \dot{x} \\ \dot{y} \\ \dot{\theta} \end{bmatrix}$$

where $J(\theta)$ is a $3\times 3$ Jacobian encoding each wheel's mounting angle and roller orientation; the specific entries depend on the chosen wheel layout convention.

- **[Inference]** In practice, omnidirectional platforms trade this kinematic flexibility for reduced traction and higher mechanical complexity/cost relative to standard wheels, and are consequently more common in indoor, controlled-floor applications (warehouse robots, some service robots) than in outdoor or rough-terrain contexts.

### Comparative Summary

| Model | DOF Controllable Independently | Nonholonomic? | In-Place Rotation | Typical Platforms |
| --- | --- | --- | --- | --- |
| Differential-drive (unicycle) | 2 ($v$, $\omega$) | Yes | Yes | Service robots, vacuum robots, research platforms |
| Bicycle (car-like) | 2 ($v$, $\phi$) | Yes | No | Cars, forklifts, some AGVs |
| Omnidirectional (3+ omniwheels/mecanum) | 3 ($\dot{x}$, $\dot{y}$, $\dot{\theta}$) | No (holonomic) | Yes (and lateral) | Warehouse robots, soccer robots |

### Worked Example: Differential-Drive Wheel Speed Conversion

Given a differential-drive robot with wheel radius $r = 0.05\,\text{m}$ and half-track $L = 0.2\,\text{m}$, compute wheel speeds to achieve $v = 0.4\,\text{m/s}$, $\omega = 0.5\,\text{rad/s}$:

$$\omega_r = \frac{v + L\omega}{r} = \frac{0.4 + (0.2)(0.5)}{0.05} = \frac{0.5}{0.05} = 10\,\text{rad/s}$$



$$\omega_l = \frac{v - L\omega}{r} = \frac{0.4 - (0.2)(0.5)}{0.05} = \frac{0.3}{0.05} = 6\,\text{rad/s}$$

Verification via the forward mapping: $v = \frac{r(\omega_r+\omega_l)}{2} = \frac{0.05(16)}{2} = 0.4\,\text{m/s}$ ✓, $\omega = \frac{r(\omega_r-\omega_l)}{2L} = \frac{0.05(4)}{0.4} = 0.5\,\text{rad/s}$ ✓.

### Diagram: Unicycle/Differential-Drive Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400">
<text x="300" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Unicycle / Differential-Drive Geometry (svg_diagram)</text>
<line x1="80" y1="200" x2="520" y2="200" stroke="#ccc" stroke-width="1" stroke-dasharray="4,4" />
<line x1="300" y1="60" x2="300" y2="340" stroke="#ccc" stroke-width="1" stroke-dasharray="4,4" />
<g transform="translate(300,200) rotate(-30)">
<rect x="-40" y="-25" width="80" height="50" rx="6" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="2" />
<rect x="-45" y="-30" width="12" height="15" fill="#333" />
<rect x="-45" y="15" width="12" height="15" fill="#333" />
<line x1="0" y1="0" x2="60" y2="0" stroke="#c0453b" stroke-width="2" marker-end="url(#arrow2)" />
<text x="70" y="5" font-size="12" fill="#c0453b">v (heading)</text>
</g>

<text x="330" y="150" font-size="12" fill="#333">theta</text>

<path d="M 330 200 A 30 30 0 0 0 315 172" fill="none" stroke="`#3b8a4a`" stroke-width="1.5" />

<circle cx="300" cy="200" r="3" fill="#000" />
<text x="280" y="220" font-size="11" fill="#000">(x, y)</text>

<text x="90" y="195" font-size="11" fill="#555">X axis</text>

<text x="305" y="70" font-size="11" fill="#555">Y axis</text>

<text x="100" y="330" font-size="12" fill="`#1a1a1a`">x_dot = v cos(theta)</text>

<text x="100" y="350" font-size="12" fill="`#1a1a1a`">y_dot = v sin(theta)</text>

<text x="100" y="370" font-size="12" fill="`#1a1a1a`">theta_dot = omega</text>

</svg>

### Diagram: Kinematic Model Selection Flow

```mermaid
flowchart TD
    A[Wheeled robot platform] --> B{Wheel actuation type}
    B -->|Two independent driven wheels| C[Differential-drive / Unicycle model]
    B -->|Front-steered, fixed rear axle| D[Bicycle / Ackermann model]
    B -->|Omniwheels or mecanum wheels| E[Omnidirectional holonomic model]
    C --> F[Nonholonomic: v, omega inputs]
    D --> G[Nonholonomic: v, phi inputs, bounded turning radius]
    E --> H[Holonomic: independent x_dot, y_dot, theta_dot]
```

### Common Pitfalls

- **Assuming holonomic behavior for nonholonomic platforms**: Path planners that ignore the nonholonomic constraint on differential-drive or car-like robots can generate paths requiring instantaneous lateral motion, which the robot physically cannot execute.
- **Conflating kinematic feasibility with dynamic feasibility**: A kinematically valid path may still be infeasible at the commanded speed due to actuator torque limits, wheel slip, or tipping — kinematic models say nothing about these effects.
- **Ignoring the reference-point convention**: Bicycle-model equations differ depending on whether $v$ and the resulting equations are referenced to the front or rear axle; mixing conventions across a codebase is a frequent source of subtle heading-drift bugs.
- **Neglecting actuator saturation in the inverse mapping**: Converting a desired $(v, \omega)$ to wheel speeds can produce $\omega_l$ or $\omega_r$ exceeding motor capability even when $v$ and $\omega$ individually seem reasonable, requiring saturation-aware velocity scaling.

**Next Steps**

- Nonholonomic motion planning (e.g., Reeds-Shepp and Dubins path primitives)
- Dynamic models incorporating mass, inertia, and wheel-ground friction/slip
- Odometry and dead-reckoning error propagation for wheeled platforms
- Trajectory tracking control for unicycle and bicycle models (e.g., feedback linearization)
- Mecanum and omniwheel drive Jacobian derivation in detail
- Ackermann steering linkage mechanical design