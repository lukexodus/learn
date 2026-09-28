## Feedforward Control Combined with Feedback

### Overview

Feedforward control adds an anticipatory control contribution computed directly from a known reference trajectory or measured disturbance, applied **in addition to** standard feedback (PID) control, rather than relying on feedback error alone to drive the correction. Since feedback control can only react after an error has already occurred, feedforward — when an accurate model of the required control effort is available — can substantially reduce tracking error and improve disturbance rejection beyond what feedback alone achieves, particularly for known, predictable trajectories or disturbances.

### The Core Limitation of Feedback-Only Control

**Key Points**

- A pure feedback controller (P, PI, PD, or PID) computes its output solely from the error $e(t)=r(t)-y(t)$ — it has no explicit knowledge of *why* the error exists or what control effort would be needed to eliminate it in advance; it can only react to error that has already manifested.
- This reactive nature means that even a well-tuned feedback controller inherently produces some tracking lag or transient error whenever the reference changes or a disturbance occurs, since some nonzero error must first exist to drive the corrective control action.
- If the required control effort for a given reference trajectory or disturbance is **known or predictable** in advance (from a plant model or direct disturbance measurement), this reactive limitation can be substantially reduced by directly computing and applying that known effort, rather than waiting for feedback to discover and correct the resulting error.

### General Feedforward + Feedback Structure

$$u(t)=u_{FB}(t)+u_{FF}(t)$$

where $u_{FB}(t)$ is the standard feedback control law (e.g., PID acting on $e(t)$) and $u_{FF}(t)$ is the feedforward contribution, computed independently from the feedback loop.

**Key Points**

- Because feedforward acts in an **open-loop** manner (computed from the reference/disturbance directly, not from measured error), it does not affect the closed-loop system's stability properties — the feedback loop's poles remain governed entirely by the feedback controller and plant, exactly as analyzed in earlier chapters (see The Complete PID Control Law).
- This is a key structural advantage: feedforward can be added or removed, or its model refined, without needing to re-derive or re-verify the feedback loop's stability margins, since it operates as a parallel, additive signal rather than modifying the feedback path itself.
- The feedback controller's role, once feedforward is added, shifts toward correcting the **residual** error — whatever the feedforward term's model does not perfectly capture (model mismatch, unmodeled disturbances, plant variation) — rather than having to drive the entire tracking/disturbance-rejection effort alone.

```mermaid
flowchart TD
    A["Reference trajectory r(t)"] --> B["Feedforward model: compute u_FF from r(t)"]
    A --> C["Error: e(t) = r(t) - y(t)"]
    C --> D["Feedback controller (PID): compute u_FB"]
    B --> E["Sum: u(t) = u_FF + u_FB"]
    D --> E
    E --> F["Plant"]
    F --> G["Output y(t)"]
    G --> C
    H["Known/measured disturbance"] -.->|"Optional disturbance feedforward"| B
```

### Trajectory (Reference) Feedforward

**Key Points**

- For a known, planned reference trajectory $r(t)$ (common in robotics: a pre-computed motion trajectory for a manipulator or mobile robot), feedforward computes the control effort that an idealized plant model would require to track $r(t)$ exactly, using knowledge of the trajectory's derivatives (velocity, acceleration) rather than just its instantaneous value.
- For a simple inertial plant $\ddot{y}=u/m$ (Newton's second law form), feedforward for a desired trajectory $q_d(t)$ can be computed directly as $u_{FF}(t)=m\ddot{q}_d(t)$ — commanding exactly the force/torque needed to produce the desired acceleration, independent of any measured tracking error.
- In robotic manipulator control, this generalizes to **computed-torque control** (also called inverse dynamics control): $u_{FF}=M(q)\ddot{q}_d+C(q,\dot{q})\dot{q}+G(q)$, using the full nonlinear rigid-body dynamics model (mass/inertia matrix $M$, Coriolis/centrifugal terms $C$, gravity vector $G$ — see the Euler-Lagrange formulation referenced in the Lyapunov stability discussion) evaluated along the desired trajectory, directly computing the joint torques the idealized model predicts are needed.

### Worked Example: Feedforward for Trajectory Tracking

Consider a robotic joint with known inertia $J$ and a desired trajectory $q_d(t)$ with known, precomputed velocity $\dot{q}_d(t)$ and acceleration $\ddot{q}_d(t)$ profiles (e.g., from a trapezoidal or S-curve motion planner).

**Example**

Feedforward torque: $\tau_{FF}(t)=J\ddot{q}_d(t)+G(q_d(t))$ (inertial acceleration term plus gravity compensation).

Feedback torque: $\tau_{FB}(t)=K_p(q_d(t)-q(t))+K_d(\dot{q}_d(t)-\dot{q}(t))$ (standard PD feedback on tracking error).

Total commanded torque: $\tau(t)=\tau_{FF}(t)+\tau_{FB}(t)$.

**Output**: If the plant model ($J$, $G(q)$) is reasonably accurate, $\tau_{FF}(t)$ alone would drive the joint very close to the desired trajectory even with zero feedback gain — the feedback term then only needs to correct the comparatively small residual error arising from model inaccuracy, unmodeled friction, or external disturbances, rather than having to generate the entire trajectory-following effort from tracking error alone. This typically allows **lower feedback gains** than would be needed without feedforward, for the same tracking accuracy — directly reducing the stability-margin/aggressiveness tradeoff inherent to feedback-only tuning (see Proportional Control and Its Limitations, Effect of Each PID Term on Transient Response).

### Disturbance Feedforward

**Key Points**

- When a disturbance affecting the plant can be **measured directly** (rather than only inferred indirectly through its effect on the controlled output), a feedforward term can be computed from that direct measurement to counteract the disturbance's known effect before it significantly impacts the controlled variable.
- Example: if a robotic end-effector's payload mass is known or measured (e.g., via a load cell), the corresponding gravitational/inertial loading effect on joint torques can be directly compensated via feedforward, rather than relying on the feedback loop to detect and correct the resulting position error after the fact.
- Disturbance feedforward requires both (a) direct measurement or reliable estimation of the disturbance, and (b) a sufficiently accurate model of how that disturbance affects the plant — without both, disturbance feedforward is not applicable, and feedback-only rejection (relying on the mechanisms discussed in Integral Control and Elimination of Steady-State Error) remains the available approach.

### Relationship to Setpoint Weighting

**Key Points**

- Setpoint weighting (see Setpoint Weighting) can be understood as a simpler, model-free approximation to some of feedforward's benefits — softening the feedback controller's aggressive response to setpoint changes without requiring an explicit plant model, but without providing the more precise, model-informed anticipatory correction full feedforward offers.
- Where an accurate plant model is available, full feedforward generally outperforms setpoint weighting alone for trajectory-tracking applications, since feedforward directly computes the model-predicted required effort rather than merely softening the feedback term's reaction; the two techniques are not mutually exclusive and are often used together (feedforward for the bulk of the anticipatory effort, setpoint weighting to further smooth the feedback term's residual-error response).

### Practical Limitations of Feedforward

**Key Points**

- **Model accuracy is essential**: feedforward's benefit is directly proportional to how accurately the underlying model (inertia, gravity, disturbance relationship) represents the true plant — a poor model can produce feedforward commands that are actively counterproductive, in the worst case increasing rather than decreasing tracking error compared to feedback alone.
- **Does not eliminate the need for feedback**: feedforward addresses the *known, predictable* component of required control effort; it cannot compensate for unmodeled dynamics, unexpected disturbances, or model parameter drift (e.g., changing friction over time, unexpected contact forces) — feedback remains essential for robustness to these unmodeled effects.
- **Requires trajectory derivative information**: trajectory feedforward requires not just the desired position but also velocity and (for inertial feedforward) acceleration profiles — if these derivatives are not available or are noisy/poorly estimated, feedforward's benefit is correspondingly degraded or can introduce its own noise into the control signal.
- **Does not affect stability margins directly, but model mismatch can still cause practical issues**: while feedforward doesn't alter the closed-loop pole locations (an open-loop addition), a poorly modeled feedforward term can still produce large transient control efforts or actuator saturation if grossly mismatched to the true plant, which can then interact with the feedback loop's anti-windup and saturation handling.

### Practical Considerations for Robotics

**Key Points**

- **Computed-torque / inverse dynamics control** is a standard, widely used feedforward approach in robotic manipulator control, particularly for applications requiring precise, fast trajectory tracking (e.g., pick-and-place, welding, machining tasks) where feedback-only PID control would require impractically high gains to achieve comparable tracking accuracy.
- **Gravity compensation feedforward** alone (even without full inverse-dynamics feedforward) is extremely common and valuable in robotic manipulator control, directly addressing the persistent, well-characterized gravitational loading that would otherwise require integral action (with its associated windup/phase-lag tradeoffs, see Integral Control and Elimination of Steady-State Error) to eliminate via feedback alone — this is the mechanism referenced in PID Variants' discussion of PD-with-feedforward control.
- Feedforward model parameters (mass, inertia, friction coefficients) are often obtained through a dedicated **system identification** process (see Software and Simulation-Based Tuning Workflows) rather than assumed from nominal design specifications, since actual physical parameters can differ meaningfully from nominal/CAD-derived values, and feedforward's benefit depends directly on this model accuracy.

**Conclusion**: Combining feedforward with feedback control leverages known trajectory or disturbance information to anticipate and directly compensate for predictable control requirements, substantially reducing the burden placed on reactive feedback correction and often enabling both faster, more accurate tracking and lower, less aggressive feedback gains than feedback alone would require for comparable performance. Feedforward's benefit is fundamentally bounded by model accuracy, and it does not replace feedback's essential role in handling unmodeled dynamics and unexpected disturbances — the combination, rather than either technique alone, represents standard best practice for demanding robotic trajectory-tracking and disturbance-rejection applications.

**Related Topics**

- Computed-Torque / Inverse Dynamics Control for Robotic Manipulators
- Setpoint Weighting (Model-Free Approximation to Feedforward Benefits)
- System Identification for Feedforward Model Parameter Estimation
- Euler-Lagrange Dynamics and Gravity Compensation
- Cascade Control Structures Combined with Feedforward Layering