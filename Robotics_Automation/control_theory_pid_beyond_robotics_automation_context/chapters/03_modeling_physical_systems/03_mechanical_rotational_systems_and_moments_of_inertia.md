## Mechanical Rotational Systems and Moments of Inertia

### Purpose and Context

Rotational mechanical systems form the direct angular analog of translational mass-spring-damper systems and are the standard modeling foundation for motor-driven loads, robotic joints, flywheels, and any actuator producing torque rather than linear force. The transfer function structure is mathematically identical in form to the translational case, but with mass replaced by moment of inertia, force by torque, and displacement by angular position — making this topic largely a re-application of previously established second-order system methodology to a rotational context.

### Moment of Inertia: Definition and Physical Meaning

Moment of inertia $J$ (also denoted $I$) quantifies a rigid body's resistance to angular acceleration, playing the rotational role that mass plays in translation:

$$J = \int r^2\, dm$$

where $r$ is the perpendicular distance from each mass element $dm$ to the axis of rotation. Unlike mass, $J$ depends on both the amount of mass **and** its distribution relative to the rotation axis — mass concentrated far from the axis contributes disproportionately (quadratically in $r$).

**Standard moment of inertia formulas** for common rigid bodies (rotation about the indicated axis):

| Body | Axis | Formula |
| --- | --- | --- |
| Solid cylinder/disk | Central, through symmetry axis | $J = \frac{1}{2}mr^2$ |
| Solid sphere | Through center | $J = \frac{2}{5}mr^2$ |
| Thin rod | Through center, perpendicular to length | $J = \frac{1}{12}mL^2$ |
| Thin rod | Through one end, perpendicular to length | $J = \frac{1}{3}mL^2$ |
| Hollow cylinder (thin shell) | Central | $J = mr^2$ |
| Point mass | Distance $r$ from axis | $J = mr^2$ |

**Parallel Axis Theorem**: for an axis parallel to and displaced by distance $d$ from the centroidal axis:

$$J = J_{cm} + md^2$$

This is essential when computing the effective inertia of a robot link or gear about a joint axis that does not pass through the link's center of mass.

**Composite bodies**: moments of inertia of rigidly connected sub-components sum directly (after applying the parallel axis theorem to each as needed):

$$J_{total} = \sum_i \left(J_{cm,i} + m_i d_i^2\right)$$

### Rotational Analog of Newton's Second Law

$$\sum \tau = J\ddot\theta = J\alpha$$

where $\theta$ is angular position, $\dot\theta = \omega$ angular velocity, $\ddot\theta = \alpha$ angular acceleration.

### System Description: Rotational Spring-Damper-Inertia

Analogous to the translational mass-spring-damper, consider a rotational inertia $J$ connected to a fixed reference via a torsional spring (stiffness $k_t$) and a rotational damper (viscous coefficient $b_t$), driven by applied torque $\tau(t)$:

- **Torsional spring restoring torque**: $-k_t\theta$
- **Rotational viscous damping torque**: $-b_t\dot\theta$
- **Applied torque**: $\tau(t)$

### Deriving the Equation of Motion

$$J\ddot\theta(t) = \tau(t) - k_t\theta(t) - b_t\dot\theta(t)$$

Rearranged:

$$J\ddot\theta(t) + b_t\dot\theta(t) + k_t\theta(t) = \tau(t)$$

This equation is structurally identical to the translational mass-spring-damper equation of motion, with the substitutions $m \to J$, $b \to b_t$, $k \to k_t$, $x \to \theta$, $f \to \tau$.

### Transfer Function

Laplace transform under zero initial conditions:

$$\frac{\Theta(s)}{T(s)} = \frac{1}{Js^2 + b_ts + k_t}$$

Mapping to standard second-order form:

$$\omega_n = \sqrt{\frac{k_t}{J}}, \qquad \zeta = \frac{b_t}{2\sqrt{Jk_t}}, \qquad K = \frac{1}{k_t}$$

All standard second-order performance analysis (damping regimes, overshoot, settling time, pole locations) applies identically to this system by direct substitution — see the standard second-order system response characterization for full detail, which carries over without modification.

### Special Case: No Torsional Spring (Pure Inertial-Damped Load)

A very common robotics scenario — a motor shaft driving a load through a bearing with viscous friction, with no restoring spring term ($k_t = 0$):

$$J\ddot\theta + b_t\dot\theta = \tau(t)$$



$$\frac{\Theta(s)}{T(s)} = \frac{1}{s(Js+b_t)}$$

This is the same integrator-plus-first-order-lag transfer function derived for the single-link Newtonian mechanics case, confirming the equivalence between that earlier derivation and this general rotational framework. Physically, this describes a system with **no restoring position force** — the load can rotate freely to any final angle for a given applied torque profile, unlike the spring-restrained case, which settles to a specific $\theta$.

### Worked Example: Motor-Driven Inertial Load

A DC motor drives a solid cylindrical flywheel of mass $m = 2\ \text{kg}$, radius $r = 0.1\ \text{m}$, through a shaft with bearing friction $b_t = 0.5\ \text{N·m·s/rad}$, no torsional spring.

**Step 1 — Compute moment of inertia:**

$$J = \frac{1}{2}mr^2 = \frac{1}{2}(2)(0.1)^2 = 0.01\ \text{kg·m}^2$$

**Step 2 — Transfer function:**

$$\frac{\Theta(s)}{T(s)} = \frac{1}{s(0.01s + 0.5)} = \frac{100}{s(s+50)}$$

**Step 3 — Pole locations**: $s = 0$ (free integrator, rigid-body rotation mode) and $s = -50$ (fast first-order decay of angular velocity toward its torque-driven steady state).

**[Inference]** This exact transfer function form — an integrator cascaded with a real pole — is the standard textbook plant used to demonstrate why proportional-only control of a rigid rotational load produces steady-state error under disturbance torque, motivating the integral term in PID design.

### Gear Trains and Reflected Inertia

When a motor drives a load through a gear ratio $N = \theta_{motor}/\theta_{load}$, the load's inertia and damping, as "seen" by the motor, are scaled by $N^2$:

$$J_{eff} = J_{motor} + \frac{J_{load}}{N^2}, \qquad b_{eff} = b_{motor} + \frac{b_{load}}{N^2}$$

This reflected-inertia relationship is critical in robotics: high gear ratios substantially reduce the effective load inertia felt by the motor, which is why geared actuators can control large loads with comparatively small motors, at the cost of backdrivability and increased friction/backlash. **[Inference]** Backlash and friction nonlinearities introduced by real gear trains are commonly neglected in the idealized linear model above and treated separately in more advanced nonlinear modeling contexts.

### Diagram: Rotational System Analogy

```mermaid
flowchart LR
    subgraph Translational
    A1[Mass m] --> A2[Force f]
    A3[Damping b] --> A2
    A4[Spring k] --> A2
    A2 --> A5[Displacement x]
    end
    subgraph Rotational
    B1[Inertia J] --> B2[Torque tau]
    B3[Rotational damping b_t] --> B2
    B4[Torsional spring k_t] --> B2
    B2 --> B5[Angular position theta]
    end
    A1 -.analog.-> B1
    A3 -.analog.-> B3
    A4 -.analog.-> B4
    A5 -.analog.-> B5
```

### Translational-Rotational Analogy Table

| Translational quantity | Rotational quantity |
| --- | --- |
| Mass $m$ | Moment of inertia $J$ |
| Force $f$ | Torque $\tau$ |
| Displacement $x$ | Angular displacement $\theta$ |
| Velocity $\dot x$ | Angular velocity $\omega = \dot\theta$ |
| Spring constant $k$ | Torsional spring constant $k_t$ |
| Damping coefficient $b$ | Rotational damping coefficient $b_t$ |
| Linear momentum $p = mv$ | Angular momentum $L = J\omega$ |

### State-Space Representation

With $x_1 = \theta$, $x_2 = \dot\theta$:

$$\begin{bmatrix}\dot x_1 \\ \dot x_2\end{bmatrix} = \begin{bmatrix}0 & 1 \\ -k_t/J & -b_t/J\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix} + \begin{bmatrix}0\\1/J\end{bmatrix}\tau$$

### Common Pitfalls

- **Confusing mass and moment of inertia units**: $J$ carries units of $\text{kg·m}^2$, not $\text{kg}$ — dimensional consistency should always be checked when substituting into the standard second-order formulas.
- **Neglecting the parallel axis theorem** when the rotation axis is not through the center of mass, leading to underestimated effective inertia.
- **Forgetting reflected inertia scaling ($N^2$)** in geared systems, which can produce transfer functions off by orders of magnitude if the gear ratio is ignored or misapplied.
- **Applying rigid-body $J$ formulas to flexible or distributed-mass robotic links** without justification — real robot links often require finite-element or lumped-parameter approximation rather than simple closed-form $J$ formulas. **[Unverified]** The degree of error introduced depends heavily on the specific link geometry and material distribution.

**Related Topics**

- Standard second-order system response (overshoot, settling time formulas)
- DC motor electromechanical modeling (armature circuit coupled to rotational load)
- Gear trains, backlash, and reflected parameters
- Newtonian mechanics for robotic systems (multi-link coupling)
- State-space representation and pole placement
- PID control tuning for inertial rotational plants