## Ackermann Steering Kinematics

### Overview

Ackermann steering kinematics describes the geometric relationship governing wheeled vehicles that steer via two front (or rear) pivoting wheels while maintaining pure rolling motion without lateral slip. For Autonomous Mobile Robots (AMRs) built on car-like chassis, this model provides the basis for path planning, motion control, and low-level actuation of steering angle and wheel speed.

The core principle: for a vehicle to turn without any wheel skidding, all wheels must trace circular arcs sharing a **common instantaneous center of rotation (ICR)**, sometimes called the instantaneous center of curvature (ICC).

### Geometric Foundations

**Key Points**

- The vehicle has a wheelbase $L$ (distance between front and rear axles) and track width $W$ (distance between left/right wheels on the same axle).
- The rear axle wheels are typically fixed (non-steering) and drive along the direction of the chassis heading.
- The front wheels steer at different angles: the inner wheel (closer to the turn center) steers at a sharper angle than the outer wheel.

For a rear-wheel-reference bicycle model, the ICR lies on the extension of the rear axle line. If $\delta$ is the effective (bicycle-model) steering angle of a virtual center front wheel, the turning radius measured at the rear axle midpoint is:

$$R = \frac{L}{\tan(\delta)}$$

**Ackermann Condition**

For the two physical front wheels, correct no-slip geometry requires distinct angles $\delta_i$ (inner) and $\delta_o$ (outer) satisfying:

$$\cot(\delta_o) - \cot(\delta_i) = \frac{W}{L}$$

This is the defining relationship of true Ackermann geometry, derived from the requirement that both front wheel axes and the rear axle all intersect at the single ICR point.

### The Bicycle Model Simplification

Most AMR motion planners abstract the two front wheels into a single "virtual" wheel at the midpoint of the front axle, governed by one steering angle $\delta$. This is the **bicycle model**, and it is the standard simplification used in path tracking (Pure Pursuit, Stanley controller) and trajectory optimization.

Kinematic equations of motion under the bicycle model, with state $(x, y, \theta)$ for position and heading, and control inputs $(v, \delta)$ for speed and steering angle:

$$\dot{x} = v \cos(\theta)$$



$$\dot{y} = v \sin(\theta)$$



$$\dot{\theta} = \frac{v}{L} \tan(\delta)$$

Here $v$ is the speed of the rear axle midpoint (the drive reference point), and $\theta$ is the heading of the chassis relative to a global frame.

**Angular velocity and curvature**

The chassis yaw rate relates to curvature $\kappa$ by:

$$\dot{\theta} = v \kappa, \quad \kappa = \frac{\tan(\delta)}{L}$$

This curvature relationship is the direct link between the geometric steering command and the trajectory shape used by path-following controllers.

### Per-Wheel Steering Angles

Given the desired bicycle-model curvature $\kappa$ (or turning radius $R = 1/\kappa$), the actual left and right front wheel angles for an Ackermann-compliant mechanism are derived from the geometry of the ICR relative to each wheel's position:

For a left turn ($R > 0$, ICR to the left of the vehicle):

$$\delta_{\text{inner}} = \arctan\left(\frac{L}{R - W/2}\right)$$



$$\delta_{\text{outer}} = \arctan\left(\frac{L}{R + W/2}\right)$$

where "inner" and "outer" swap sides depending on turn direction. This is the calculation performed by the steering linkage geometry (or, in steer-by-wire AMRs, computed directly in firmware) to send distinct commands to each steering actuator.

### Turning Radius Constraints

**Key Points**

- Minimum turning radius $R_{\min}$ is set by the maximum mechanical steering angle $\delta_{\max}$: $R_{\min} = L / \tan(\delta_{\max})$.
- Larger wheelbase $L$ increases $R_{\min}$ for a given $\delta_{\max}$, trading maneuverability for straight-line stability.
- Path planners for Ackermann-steered AMRs (e.g., Hybrid A*, Reeds-Shepp) must enforce $R \geq R_{\min}$ as a hard kinematic constraint, since these vehicles are **nonholonomic**: they cannot move laterally without following a curved path.

### Nonholonomic Constraint

The Ackermann/bicycle model is nonholonomic because the rear axle's velocity is constrained to point along the chassis heading — lateral (sideways) motion at the rear wheels is physically impossible without slip:

$$\dot{x}\sin(\theta) - \dot{y}\cos(\theta) = 0$$

This constraint is why Ackermann-steered AMRs cannot perform arbitrary point-to-point motion without maneuvering (e.g., three-point turns), unlike omnidirectional or differential-drive platforms with fewer motion restrictions in the lateral axis.

### System Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Ackermann Steering Geometry (svg_diagram)</text>

<circle cx="150" cy="350" r="4" fill="#000" />
<text x="120" y="345" font-size="12">ICR</text>

<line x1="400" y1="300" x2="400" y2="380" stroke="#333" stroke-width="4" />
<circle cx="400" cy="300" r="8" fill="#555" />
<circle cx="400" cy="380" r="8" fill="#555" />
<text x="410" y="345" font-size="12">Rear axle (fixed)</text>

<g transform="translate(560,300) rotate(35)">
<rect x="-6" y="-16" width="12" height="32" fill="#1f6feb" />
</g>
<text x="540" y="270" font-size="12">Outer wheel (δo)</text>
<g transform="translate(560,380) rotate(55)">
<rect x="-6" y="-16" width="12" height="32" fill="#1f6feb" />
</g>
<text x="540" y="405" font-size="12">Inner wheel (δi)</text>

<line x1="400" y1="300" x2="560" y2="300" stroke="#999" stroke-width="2" stroke-dasharray="4,4" />
<line x1="400" y1="380" x2="560" y2="380" stroke="#999" stroke-width="2" stroke-dasharray="4,4" />

<line x1="150" y1="350" x2="400" y2="300" stroke="#e05d44" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="150" y1="350" x2="400" y2="380" stroke="#e05d44" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="150" y1="350" x2="560" y2="300" stroke="#e05d44" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="150" y1="350" x2="560" y2="380" stroke="#e05d44" stroke-width="1.5" stroke-dasharray="3,3" />


<text x="240" y="290" font-size="12">R (to rear axle midpoint)</text>

<text x="380" y="410" font-size="12">L (wheelbase)</text>

<text x="470" y="395" font-size="12">W (track width)</text>


<line x1="420" y1="300" x2="420" y2="380" stroke="#000" stroke-width="1" />
</svg>

All four dashed red lines converge at the single ICR point — the defining visual signature of correct Ackermann geometry. If the front wheel angles do not satisfy the Ackermann condition, these lines would not intersect at one point, and the wheels would scrub laterally during the turn.

### Kinematic Block Diagram

```mermaid
flowchart LR
    A[Desired curvature κ or radius R] --> B[Bicycle model: δ = arctan of L·κ]
    B --> C[Ackermann linkage / per-wheel solver]
    C --> D[δ_inner via arctan of L over R minus W/2]
    C --> E[δ_outer via arctan of L over R plus W/2]
    D --> F[Left steering actuator]
    E --> G[Right steering actuator]
    F --> H[Vehicle motion: dx, dy, dθ]
    G --> H
```

### Worked Example

**Example**

Given: wheelbase $L = 1.0\ \text{m}$, track width $W = 0.6\ \text{m}$, desired turning radius $R = 3.0\ \text{m}$ (turning left).

Bicycle-model steering angle:

$$\delta = \arctan\left(\frac{L}{R}\right) = \arctan\left(\frac{1.0}{3.0}\right) \approx 18.43°$$

Per-wheel angles:

$$\delta_{\text{inner}} = \arctan\left(\frac{1.0}{3.0 - 0.3}\right) = \arctan\left(\frac{1.0}{2.7}\right) \approx 20.32°$$



$$\delta_{\text{outer}} = \arctan\left(\frac{1.0}{3.0 + 0.3}\right) = \arctan\left(\frac{1.0}{3.3}\right) \approx 16.83°$$

**Output**

The inner wheel steers roughly 3.5° sharper than the outer wheel — this angular offset is what real Ackermann linkages (trapezoidal steering arms) are mechanically designed to reproduce automatically as the tie rod moves, without an electronic controller for each wheel individually. In steer-by-wire AMRs, this offset must instead be computed explicitly and sent to two independent actuators.

### Implementation Notes for AMR Control Stacks

**Key Points**

- Most motion planning stacks (ROS 2 `nav2`, Autoware) plan and represent trajectories in the simplified bicycle-model frame ($v, \delta$) and only expand to per-wheel angles at the final actuation layer.
- Steering angle rate limits ($\dot{\delta}_{\max}$) must be respected by the trajectory optimizer, since abrupt steering commands are physically unrealizable and induce tracking error.
- [Inference] Real Ackermann linkages (mechanical four-bar trapezoids) only approximate the ideal Ackermann condition exactly at a few steering angles by design; at other angles there is a small geometric error, though this deviation is generally small enough to be ignored in most path-tracking applications.
- Odometry integration for Ackermann-steered AMRs commonly uses the bicycle-model differential equations directly, integrated via Euler or Runge-Kutta methods, using measured $v$ (from wheel encoders) and $\delta$ (from a steering angle sensor/encoder).

### Comparison to Other Steering Geometries

| Property | Ackermann (car-like) | Differential Drive | Omnidirectional |
| --- | --- | --- | --- |
| Nonholonomic | Yes | Yes | No |
| Min turning radius | $R_{\min} = L/\tan(\delta_{\max}) > 0$ | Can rotate in place ($R=0$) | Zero (any direction) |
| Mechanical complexity | Higher (steering linkage) | Lower | Highest (mecanum/omni wheels) |
| Common AMR use case | Outdoor/warehouse tow tractors, forklifts | Indoor service robots | Tight-space warehouse shuttles |

**Related Topics**

- Bicycle model vs. unicycle model distinctions
- Ackermann-compliant path planning (Hybrid A*, Reeds-Shepp curves)
- Pure Pursuit and Stanley controller path-tracking algorithms
- Differential drive kinematics
- Trapezoidal steering linkage mechanical design
- Odometry estimation for car-like robots
- Steering actuator control (steer-by-wire systems)
- Curvature-constrained trajectory optimization