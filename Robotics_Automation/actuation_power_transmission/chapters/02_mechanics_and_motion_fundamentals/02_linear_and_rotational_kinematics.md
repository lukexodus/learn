## Linear and Rotational Kinematics


### Overview

Kinematics is the branch of mechanics that describes motion — position, velocity, and acceleration — without regard to the forces or torques causing it. In actuation and power transmission systems, kinematic analysis establishes the motion profiles that actuators must produce and that transmission elements must convert between linear and rotational forms, serving as the geometric foundation upon which force and torque (kinetic) analysis is subsequently built.

### Linear Kinematics Fundamentals

Linear (translational) kinematics describes motion along a straight or curved path using three related quantities: position $x$, velocity $v$, and acceleration $a$, connected through differentiation and integration:

$$v = \frac{dx}{dt}, \qquad a = \frac{dv}{dt} = \frac{d^2x}{dt^2}$$

For the common case of constant acceleration, the kinematic equations reduce to:

$$v = v_0 + at$$



$$x = x_0 + v_0 t + \frac{1}{2}at^2$$



$$v^2 = v_0^2 + 2a(x - x_0)$$

These equations are directly applicable to linear actuators (hydraulic/pneumatic cylinders, linear motors, screw-driven sliders) where stroke length, target velocity, and available acceleration determine cycle time.

### Rotational Kinematics Fundamentals

Rotational kinematics is the direct angular analog of linear kinematics, describing angular position $\theta$, angular velocity $\omega$, and angular acceleration $\alpha$:

$$\omega = \frac{d\theta}{dt}, \qquad \alpha = \frac{d\omega}{dt} = \frac{d^2\theta}{dt^2}$$

Under constant angular acceleration, the analogous equations hold:

$$\omega = \omega_0 + \alpha t$$



$$\theta = \theta_0 + \omega_0 t + \frac{1}{2}\alpha t^2$$



$$\omega^2 = \omega_0^2 + 2\alpha(\theta - \theta_0)$$

This linear-rotational correspondence is summarized in the following mapping:

| Linear Quantity | Rotational Quantity | Relationship |
| --- | --- | --- |
| Position $x$ (m) | Angular position $\theta$ (rad) | $x = r\theta$ |
| Velocity $v$ (m/s) | Angular velocity $\omega$ (rad/s) | $v = r\omega$ |
| Acceleration $a$ (m/s²) | Angular acceleration $\alpha$ (rad/s²) | $a = r\alpha$ |
| Mass $m$ (kg) | Moment of inertia $I$ (kg·m²) | $I = \int r^2\, dm$ |
| Force $F$ (N) | Torque $T$ (N·m) | $T = Fr$ |

where $r$ is the radius from the axis of rotation to the point of interest — the geometric link that transmission elements (pulleys, gears, screw leads) exploit to convert between linear and rotational motion domains.

```mermaid
flowchart LR
    A["Rotational Motion<br/>theta, omega, alpha"] -->|"x = r*theta<br/>v = r*omega<br/>a = r*alpha"| B["Linear Motion<br/>x, v, a"]
    B -->|"inverse via r"| A
```

### Motion Profile Design

In actuation systems, a **motion profile** defines how position, velocity, and acceleration evolve over a move cycle, chosen to balance speed, smoothness, and mechanical stress. Common profile types include:

- **Trapezoidal velocity profile**: constant acceleration ramp, constant velocity cruise, constant deceleration ramp — simple to compute and widely used, but produces a discontinuous acceleration (infinite jerk) at transition points.
- **S-curve (jerk-limited) profile**: acceleration itself ramps smoothly rather than stepping instantly, limiting **jerk** (the rate of change of acceleration, $j = da/dt$), reducing mechanical shock, vibration, and wear at the cost of longer cycle time for a given peak velocity and acceleration.
- **Triangular profile**: used when the required travel distance is too short to reach a constant-velocity cruise phase before deceleration must begin, with acceleration and deceleration phases meeting directly at peak velocity.

```mermaid
flowchart TD
    A[Trapezoidal Profile] --> A1[Accelerate]
    A1 --> A2[Constant Velocity]
    A2 --> A3[Decelerate]
    B[S-Curve Profile] --> B1[Jerk-Limited Accel Ramp-Up]
    B1 --> B2[Constant Acceleration]
    B2 --> B3[Jerk-Limited Accel Ramp-Down]
    B3 --> B4[Constant Velocity]
```

### Kinematics of Common Transmission Mechanisms

- **Rack and pinion**: converts rotary pinion motion to linear rack motion via $v_{linear} = \omega_{pinion} \times r_{pitch}$, where $r_{pitch}$ is the pinion's pitch radius.
- **Lead screw / ball screw**: converts rotary motion to linear motion via the screw's lead $L$ (linear travel per revolution), $v_{linear} = \frac{\omega \times L}{2\pi}$.
- **Cam-follower mechanisms**: produce a non-uniform, application-specific output displacement as a function of cam rotation angle, $x_{follower} = f(\theta_{cam})$, where $f$ is the cam profile function — used when a specific non-constant motion trajectory (e.g., dwell-rise-return) is required.
- **Crank-slider linkage**: converts continuous rotary crank motion into reciprocating linear slider motion via geometric relationships involving crank length, connecting rod length, and crank angle, producing a non-sinusoidal (though periodic) linear velocity profile even under constant crank angular velocity.

### Relative Motion and Reference Frames

Kinematic analysis of multi-body mechanisms (linkages, robotic manipulators) often requires relating motion between different reference frames. The relative velocity equation for two points on a rigid body is:

$$\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{B/A}$$

where $\vec{v}_A$ and $\vec{v}_B$ are velocities of points A and B on the same rigid body, $\vec{\omega}$ is the body's angular velocity, and $\vec{r}_{B/A}$ is the position vector from A to B. This relationship underlies velocity analysis in linkages, gear trains, and robotic joint chains where multiple rotating and translating elements interact.

### System-Level Framing

**Key Points**

- Linear and rotational kinematics share a directly analogous mathematical structure, with radius $r$ serving as the conversion factor between the two domains — the same geometric relationship that transmission elements (pulleys, screws, racks) physically implement.
- Motion profile choice (trapezoidal vs. S-curve vs. triangular) directly affects mechanical stress, vibration, and cycle time, independent of the actuator or transmission technology used to execute the profile.
- Jerk-limited (S-curve) profiles trade increased cycle time for reduced mechanical shock and are commonly favored in precision positioning and applications sensitive to vibration or wear.
- Kinematics describes motion without reference to the forces/torques causing it; a complete actuator sizing analysis requires combining kinematic requirements (from this topic) with kinetic analysis (force, torque, and inertia) to determine whether a given actuator can actually produce the required motion profile.

### Illustrative Example

A ball screw with a 10 mm lead must move a linear stage 100 mm in a trapezoidal profile, reaching a maximum linear velocity of 0.5 m/s, in minimum time, with the motor limited to a maximum angular acceleration of 500 rad/s².

Converting the required linear velocity to angular velocity:

$$\omega_{max} = \frac{v_{linear} \times 2\pi}{L} = \frac{0.5 \times 2\pi}{0.01} \approx 314.2\ \text{rad/s}$$

Time to reach maximum angular velocity under the acceleration limit:

$$t_{accel} = \frac{\omega_{max}}{\alpha} = \frac{314.2}{500} \approx 0.628\ \text{s}$$

Distance covered during acceleration (converted back to linear travel) determines whether the 100 mm move reaches cruise velocity or remains triangular; [Inference] a full profile determination would require checking whether the acceleration and deceleration distances alone already exceed 100 mm of linear travel — if so, the profile would be triangular rather than trapezoidal, and peak velocity would be lower than the nominal 0.5 m/s target.

**Related Topics**

- Motion Profile Generation: Trapezoidal vs. S-Curve
- Rack-and-Pinion and Lead Screw Kinematic Conversion
- Cam-Follower Profile Design
- Crank-Slider Mechanism Analysis
- Relative Velocity and Angular Velocity in Linkages
- Jerk Limiting and Mechanical Vibration Reduction
- Kinetics: Force, Torque, and Inertia in Dynamic Systems