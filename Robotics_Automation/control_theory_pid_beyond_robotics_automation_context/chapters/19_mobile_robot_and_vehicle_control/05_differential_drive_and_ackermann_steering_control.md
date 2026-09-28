## Differential Drive and Ackermann Steering Control

### Overview

Differential drive and Ackermann steering represent the two most widely deployed low-level actuation and control architectures for wheeled mobile robots. Differential drive achieves motion and turning purely through independent control of two (or more) parallel driven wheels, while Ackermann steering achieves turning through a dedicated steering mechanism that coordinates front-wheel angles to a common front axle while rear (or all) wheels remain driven. Both build directly on their respective kinematic models (unicycle and bicycle models), but the *control* problem — how to actually command actuators to realize desired motion, including the low-level considerations specific to each mechanism — extends beyond the kinematics into velocity control loops, steering geometry, and actuator coordination.

### Key Points

- **Differential drive control** reduces to independently commanding two wheel velocities (or torques); no mechanical steering linkage exists, so all turning behavior emerges from the *difference* between left and right wheel speeds.
- **Ackermann steering control** requires coordinating a steering actuator (angle command) with drive actuator(s) (speed/torque command), and — critically — must respect the **Ackermann steering geometry constraint** to avoid tire scrubbing during turns.
- **Actuator-level vs. kinematic-level commands**: Both architectures require a control layer beneath the kinematic model that converts the abstract $(v,\omega)$ or $(v,\phi)$ commands into individual motor commands, closing velocity loops with encoder feedback.

### Differential Drive Control Architecture

**Command generation**: Given a desired body-frame velocity $(v, \omega)$ from a higher-level planner or tracking controller, the wheel speed commands are computed via the inverse kinematic mapping:

$$\omega_r = \frac{v + L\omega}{r}, \qquad \omega_l = \frac{v - L\omega}{r}$$

where $r$ is wheel radius and $L$ is half the wheelbase (track width / 2).

**Low-level velocity control loop**: Each wheel typically has its own closed-loop velocity controller (commonly PID) tracking the commanded $\omega_r$ or $\omega_l$ using encoder feedback:

$$\tau_{motor} = K_p(\omega_{cmd} - \omega_{meas}) + K_i\int(\omega_{cmd}-\omega_{meas})\,dt + K_d\frac{d}{dt}(\omega_{cmd}-\omega_{meas})$$

**Key characteristics:**

- Because the two wheels are controlled independently, any mismatch between the actual and modeled wheel radii, or between the two motors' response characteristics, directly introduces heading drift — this is why differential-drive robots typically require careful calibration of the effective wheel radius and track width, often through empirical procedures (e.g., UMBmark-style systematic odometry calibration).
- Actuator saturation must be handled by *scaling both wheel speeds together* rather than independently clipping each: if $|\omega_r|$ or $|\omega_l|$ exceeds the motor's maximum, both are scaled by the same factor to preserve the commanded turning radius (ratio of $v$ to $\omega$), rather than distorting the intended path.
- In-place rotation ($v=0$) is a distinct and useful control mode unavailable to Ackermann vehicles, commonly used for final heading alignment in docking or narrow-space maneuvering.

### Ackermann Steering Geometry and Control

**The Ackermann condition**: For a four-wheeled vehicle to turn without any wheel scrubbing (lateral tire slip due to geometric inconsistency), all four wheels must rotate about a **common instantaneous center of rotation (ICR)**, which lies on the extension of the rear axle. This requires the inner and outer front wheels to be steered at *different* angles — the inner wheel turning more sharply than the outer wheel.

For a vehicle with wheelbase $L$ and track width $W$, given a desired average/virtual steering angle $\phi$ (as used in the bicycle model), the individual left and right front wheel angles satisfying the Ackermann condition are:

$$\phi_{inner} = \arctan\left(\frac{L}{\frac{L}{\tan\phi} - \frac{W}{2}}\right), \qquad \phi_{outer} = \arctan\left(\frac{L}{\frac{L}{\tan\phi} + \frac{W}{2}}\right)$$

**Key characteristics:**

- Physical Ackermann steering linkages (trapezoidal linkage geometry) are mechanically designed to *approximate* this ideal relationship across the steering range; exact satisfaction at all angles is generally not achievable with a simple four-bar linkage, so real vehicles exhibit small deviations except at specifically designed angles.
- **[Inference]** For most control purposes at the kinematic/path-planning level, the bicycle-model single "virtual" steering angle $\phi$ is sufficient and the underlying Ackermann linkage is treated as a solved mechanical/lower-level detail; explicit dual-angle computation becomes relevant mainly in steering actuator command generation or detailed tire-slip analysis.
- Minimum turning radius is directly determined by maximum steering angle: $R_{min} = L/\tan\phi_{max}$, a key vehicle specification for maneuverability in constrained spaces.

### Ackermann Control Architecture

**Command generation**: Given desired $(v, \phi)$ from a bicycle-model tracking or path-following controller (e.g., pure pursuit, Stanley controller):

1. **Steering actuator command**: $\phi$ (or the derived $\phi_{inner}, \phi_{outer}$ pair) is sent to a steering position-control loop, typically a fast inner-loop PID or dedicated steering motor controller, since steering angle is a position (not velocity) quantity in most implementations.
2. **Drive actuator command**: $v$ is converted to individual wheel angular velocities for the driven wheel(s)/axle, accounting for the fact that during a turn, the inner and outer *rear* wheels (if both driven) must also rotate at different speeds proportional to their respective turning radii — a requirement typically handled mechanically by a **differential gear** in vehicles with a shared drive axle, or electronically in independently-driven-wheel vehicles.

**Key characteristics:**

- Steering angle rate is physically bounded by the steering actuator's maximum angular velocity, which constrains how quickly $\phi$ can change — this becomes a binding constraint in aggressive path tracking and must be respected by upstream trajectory generation (jerk/curvature-rate limits) to avoid actuator saturation and consequent tracking error.
- Unlike differential drive, Ackermann vehicles cannot instantaneously change turning radius; because $\phi$ is a position variable typically driven by its own actuator dynamics (not directly and instantaneously settable), realistic control design often models steering as a first-order (or higher) lag rather than an idealized instantaneous input.
- **[Inference]** Front-wheel steering with rear-wheel drive is the dominant automotive convention due to well-understood handling characteristics; some robotic platforms instead use rear-wheel steering or four-wheel steering for tighter turning radii or crab-steering capability, trading off standard-handling intuition for maneuverability.

### Comparative Summary

| Aspect | Differential Drive | Ackermann Steering |
| --- | --- | --- |
| Turning mechanism | Differential wheel speed | Dedicated steering actuator, front wheel angle |
| Control inputs | $(\omega_l, \omega_r)$ or $(v, \omega)$ | $(v, \phi)$ |
| In-place rotation | Yes | No — bounded minimum turning radius |
| Mechanical complexity | Lower (no steering linkage) | Higher (steering linkage, often differential gear) |
| Actuator command types | Both wheels: velocity/torque | Steering: position; drive: velocity/torque |
| Saturation handling | Joint scaling of both wheel speeds | Steering-rate limiting; speed reduction in tight turns |
| Typical platforms | Indoor service robots, warehouse AGVs, research platforms | Automobiles, forklifts, some outdoor AGVs |

### Worked Example: Ackermann Inner/Outer Wheel Angles

Given wheelbase $L = 2.5\,\text{m}$, track width $W = 1.5\,\text{m}$, and a desired virtual steering angle $\phi = 20°$ ($\tan 20° \approx 0.364$):

$$\frac{L}{\tan\phi} = \frac{2.5}{0.364} \approx 6.87\,\text{m} \quad \text{(virtual turning radius at rear axle)}$$



$$\phi_{inner} = \arctan\left(\frac{2.5}{6.87 - 0.75}\right) = \arctan\left(\frac{2.5}{6.12}\right) \approx \arctan(0.408) \approx 22.2°$$



$$\phi_{outer} = \arctan\left(\frac{2.5}{6.87 + 0.75}\right) = \arctan\left(\frac{2.5}{7.62}\right) \approx \arctan(0.328) \approx 18.2°$$

The inner wheel is steered roughly $4°$ more sharply than the outer wheel — this difference is exactly what a physical Ackermann linkage is mechanically designed to approximate across the steering range.

### Diagram: Ackermann Steering Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 420">
<text x="310" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Ackermann Steering Geometry (svg_diagram)</text>
<line x1="150" y1="300" x2="350" y2="300" stroke="#333" stroke-width="3" />
<text x="240" y="320" font-size="11" fill="#333">rear axle</text>
<circle cx="150" cy="300" r="4" fill="#000" />
<circle cx="350" cy="300" r="4" fill="#000" />
<g transform="translate(150,150) rotate(25)">
<line x1="0" y1="-15" x2="0" y2="15" stroke="#c0453b" stroke-width="4" />
</g>
<g transform="translate(350,150) rotate(18)">
<line x1="0" y1="-15" x2="0" y2="15" stroke="#3b5fc0" stroke-width="4" />
</g>
<line x1="150" y1="150" x2="150" y2="300" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="350" y1="150" x2="350" y2="300" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="240" y="140" font-size="11" fill="#666">front axle</text>
<circle cx="80" cy="300" r="4" fill="#7a3bc0" />
<text x="30" y="325" font-size="11" fill="#7a3bc0">ICR (common center)</text>
<line x1="80" y1="300" x2="150" y2="150" stroke="#c0453b" stroke-width="1" stroke-dasharray="3,2" />
<line x1="80" y1="300" x2="350" y2="150" stroke="#3b5fc0" stroke-width="1" stroke-dasharray="3,2" />

<text x="90" y="180" font-size="11" fill="`#c0453b`">phi_inner (larger angle)</text>

<text x="360" y="180" font-size="11" fill="`#3b5fc0`">phi_outer (smaller angle)</text>

<text x="60" y="380" font-size="12" fill="`#1a1a1a`">All four wheel axes intersect at the ICR --</text>

<text x="60" y="398" font-size="12" fill="`#1a1a1a`">the defining condition of Ackermann geometry.</text>

</svg>

### Diagram: Control Signal Flow Comparison

```mermaid
flowchart TD
    subgraph DiffDrive["Differential Drive Control"]
        A1[Desired v, omega] --> A2[Inverse kinematics] --> A3[omega_l, omega_r commands]
        A3 --> A4[Left wheel velocity PID]
        A3 --> A5[Right wheel velocity PID]
        A4 --> A6[Left motor]
        A5 --> A7[Right motor]
    end
    subgraph Ackermann["Ackermann Steering Control"]
        B1[Desired v, phi] --> B2[Steering angle command]
        B1 --> B3[Drive speed command]
        B2 --> B4[Steering position control loop]
        B3 --> B5[Drive wheel velocity control]
        B4 --> B6[Steering actuator, respects rate limit]
        B5 --> B7[Driven wheels, differential gear if shared axle]
    end
```

### Common Pitfalls

- **Independently clipping differential-drive wheel speeds at saturation**: Clipping $\omega_l$ and $\omega_r$ separately without joint scaling distorts the intended $v/\omega$ ratio, causing the robot to follow an unintended curvature during aggressive commands.
- **Ignoring steering actuator rate limits in Ackermann path tracking**: Commanding steering angle changes faster than the actuator can physically achieve causes accumulating tracking error that a purely kinematic controller design will not predict.
- **Treating the bicycle model's single steering angle as directly commandable on a real Ackermann vehicle**: The physical vehicle has two front wheel angles related by the (approximately) Ackermann-consistent linkage; conflating the virtual bicycle-model angle with either physical wheel angle without proper conversion introduces small but compounding tracking errors.
- **Neglecting wheel radius/track calibration in differential drive**: Uncalibrated or drifting wheel radius estimates are a primary source of heading (odometry) drift, distinct from and often larger than sensor noise contributions.

**Next Steps**

- Odometry and dead-reckoning error propagation and calibration procedures
- Steering actuator dynamics and rate-limited path/trajectory generation
- Differential gear mechanisms and traction control in shared-axle drivetrains
- Four-wheel and rear-wheel steering architectures
- Low-level PID velocity control tuning for wheel actuators
- Tire slip and dynamic-level vehicle models for high-speed Ackermann control