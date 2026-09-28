## Displacement Diagrams for Machine Elements

### Overview

A **displacement diagram** is a plot of a machine element's output displacement (linear or angular) as a function of the input variable — most commonly the rotation angle of a driving shaft or cam. Displacement diagrams are the primary design tool for **cam mechanisms** specifically, since a cam's entire function is defined by the desired follower displacement profile, and the diagram serves as the direct blueprint from which the physical cam surface geometry is derived. Beyond cams, displacement diagrams are also used generally to visualize and analyze the position behavior of any mechanism element across its motion cycle (e.g., a slider-crank's piston position, or a four-bar linkage's rocker angle) as a function of the crank angle.

---

### Structure of a Displacement Diagram

A displacement diagram plots the follower (or output element) displacement $s$ on the vertical axis against the cam rotation angle $\theta$ (typically spanning $0°$ to $360°$) on the horizontal axis.

**Key Points**

- [Confirmed] The diagram is conventionally divided into distinct **motion segments**, each corresponding to a specific phase of the cam cycle: **rise** (follower moves outward from the base circle), **dwell** (follower remains stationary), **fall/return** (follower moves back toward the base circle), and additional dwell periods as required by the application.
- [Confirmed] The total displacement diagram must be a **single-valued function** of $\theta$ — for every cam angle, there is exactly one corresponding follower displacement, since a physical cam surface can only have one radius at each angular position (for a plate cam with a single follower contact).
- The vertical axis is typically labeled in terms of **follower lift** or **stroke** $h$ (the maximum displacement from the base circle position), with the displacement often normalized as a fraction of total lift for generality across different cam sizes.

```mermaid
flowchart LR
    A[Dwell 1: theta = 0 to theta1] --> B[Rise: theta1 to theta2, displacement 0 to h]
    B --> C[Dwell 2: theta2 to theta3, displacement = h]
    C --> D[Fall/Return: theta3 to theta4, displacement h to 0]
    D --> E[Dwell 3: theta4 to 360 degrees, displacement = 0]
```

---

### Common Motion Curve Types Used in Displacement Diagrams

The choice of mathematical function describing the rise or fall segment directly determines the resulting velocity, acceleration, and jerk profiles experienced by the follower — a critical consideration since abrupt changes in these derivatives cause vibration, noise, and mechanical wear.

**Uniform (Constant) Velocity Motion**

$$s(\theta) = \frac{h}{\beta}\theta$$

where $\beta$ is the total angular duration of the rise. This produces a linear displacement diagram, but the velocity is discontinuous (a step function) at the start and end of the motion segment, causing theoretically infinite acceleration (an "acceleration impulse") at those transition points.

**Uniform Acceleration and Deceleration (Parabolic Motion)**

$$s(\theta) = \frac{2h}{\beta^2}\theta^2 \quad \text{(first half, } 0 \leq \theta \leq \beta/2\text{)}$$



$$s(\theta) = h - \frac{2h}{\beta^2}(\beta - \theta)^2 \quad \text{(second half, } \beta/2 \leq \theta \leq \beta\text{)}$$

This produces continuous velocity (no step discontinuity), but acceleration is discontinuous at the start, midpoint, and end — a finite acceleration "jump" rather than the infinite impulse of uniform-velocity motion.

**Simple Harmonic Motion (SHM)**

$$s(\theta) = \frac{h}{2}\left[1 - \cos\left(\frac{\pi\theta}{\beta}\right)\right]$$

Both displacement and velocity are continuous, and acceleration varies smoothly as a cosine function — however, acceleration is still discontinuous at the junctions between a dwell segment and an SHM rise/fall segment, since the dwell has zero acceleration while SHM has nonzero acceleration at its endpoints.

**Cycloidal Motion**

$$s(\theta) = h\left[\frac{\theta}{\beta} - \frac{1}{2\pi}\sin\left(\frac{2\pi\theta}{\beta}\right)\right]$$

**Key Points**

- [Confirmed] Cycloidal motion produces continuous displacement, velocity, **and** acceleration throughout the entire motion segment, including at the junctions with adjacent dwell periods (both velocity and acceleration reach exactly zero at the start and end of the cycloidal segment) — this makes it the smoothest of the four standard motion types with respect to acceleration continuity.
- [Confirmed] Because jerk (the rate of change of acceleration) remains finite (though not necessarily zero) throughout cycloidal motion, it is widely favored in high-speed cam applications specifically to minimize vibration, noise, and dynamic loading compared to uniform-velocity or parabolic motion profiles.

```mermaid
flowchart TD
    A[Motion Curve Type] --> B[Uniform Velocity]
    A --> C[Parabolic - Uniform Accel/Decel]
    A --> D[Simple Harmonic Motion]
    A --> E[Cycloidal]
    B --> B1[Displacement continuous; velocity discontinuous; infinite accel spikes]
    C --> C1[Displacement and velocity continuous; accel discontinuous at 3 points]
    D --> D1[Displacement and velocity continuous; accel discontinuous at dwell junctions]
    E --> E1[Displacement, velocity, AND acceleration all continuous]
```

---

### Comparison of Standard Motion Curves

| Motion Type | Displacement Continuity | Velocity Continuity | Acceleration Continuity | Typical Application |
| --- | --- | --- | --- | --- |
| Uniform velocity | Yes | No (step discontinuity) | No (infinite impulse) | Rarely used alone; sometimes blended with other curves for constant-speed transfer segments |
| Parabolic (uniform accel) | Yes | Yes | No (finite jumps at 3 points) | Moderate-speed applications where some acceleration discontinuity is tolerable |
| Simple harmonic motion | Yes | Yes | No (discontinuous at dwell junctions) | Common general-purpose cam motion; simple to compute and manufacture |
| Cycloidal | Yes | Yes | Yes | High-speed cam applications requiring minimal vibration and noise |

**Key Points**

- [Inference] Selecting a motion curve type in practice is generally a trade-off between manufacturing/computational simplicity (favoring uniform velocity or SHM) and dynamic smoothness at higher operating speeds (favoring cycloidal or other polynomial-blended curves), with the specific choice depending on the target cam rotational speed, follower mass, and acceptable vibration/noise levels for the application.
- [Unverified] Beyond the four classical curves above, modern cam design commonly employs polynomial ("3-4-5" or "4-5-6-7") motion curves specifically engineered to satisfy multiple boundary conditions (zero velocity and acceleration at both ends of a segment) simultaneously; the specific polynomial order and coefficients used vary by design software and application requirements.

---

### From Displacement Diagram to Physical Cam Profile

**Key Points**

- [Confirmed] For a **radial plate cam with a knife-edge follower**, the displacement diagram translates directly into the cam's physical radius as a function of angle: $r(\theta) = r_0 + s(\theta)$, where $r_0$ is the base circle radius — the cam profile is literally the displacement diagram redrawn in polar coordinates.
- [Confirmed] For a **roller follower**, the physical cam surface (the **pitch curve** offset by the roller radius) requires additional geometric construction beyond the simple polar transformation, since the cam surface that actually contacts the roller is offset from the theoretical center-of-roller path by the roller's radius, and this offset construction can introduce **undercutting** (a manufacturing defect where the actual cam surface deviates from the intended pitch curve) if the roller radius is too large relative to the pitch curve's minimum radius of curvature.
- The displacement diagram must be established and analyzed **before** any physical cam geometry is generated, since the entire cam profile — and the resulting velocity/acceleration/jerk behavior of the follower — is a direct mathematical consequence of the chosen displacement function.

---

### Displacement Diagrams Beyond Cam Design

**Key Points**

- [Confirmed] For any mechanism, plotting an output element's displacement against the input variable (typically crank angle) — such as a slider-crank's piston position $d(\theta_2)$ or a four-bar linkage's rocker angle $\theta_4(\theta_2)$, both obtainable from analytical position analysis using loop equations — produces a displacement diagram in the same general sense as the cam-specific usage above, even though the term is most strongly associated with cam design specifically.
- [Confirmed] Differentiating any displacement diagram with respect to time (or with respect to the input angle, then multiplying by the input angular velocity) produces the corresponding velocity diagram, and differentiating again produces the acceleration diagram — this is the same differentiation principle applied throughout position, velocity, and acceleration analysis of mechanisms generally, whether the displacement function originates from a cam design specification or from solving a linkage's loop-closure equation.

**Related Topics**

- Analytical position analysis using loop equations
- Cam profile design and follower motion synthesis
- Cam pressure angle and undercutting
- Toggle positions and limit positions
- Simple harmonic, cycloidal, and polynomial motion curves
- Jerk and its role in high-speed machine design