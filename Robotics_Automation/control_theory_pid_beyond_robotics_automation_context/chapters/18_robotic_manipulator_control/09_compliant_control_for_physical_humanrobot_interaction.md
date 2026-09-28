## Compliant Control for Physical Human-Robot Interaction


### Overview

Compliant control governs how a robotic manipulator responds to physical contact forces rather than rigidly rejecting them. In physical human-robot interaction (pHRI), the manipulator must yield predictably to human-applied forces to guarantee safety, enable cooperative manipulation, and support applications such as collaborative assembly, rehabilitation robotics, and haptic teleoperation. This stands in contrast to classical position control, where a stiff controller treats any deviation from a reference trajectory as an error to be aggressively corrected — a behavior that becomes dangerous or counterproductive when a human is in the loop.

### Key Points

- **Compliance vs. rigidity**: A rigid position controller exhibits high effective stiffness $K$, generating large restoring forces $F = K \Delta x$ for small position errors. Compliant control intentionally lowers this stiffness (or reshapes it dynamically) so contact forces remain bounded.
- **Passivity**: A cornerstone requirement for pHRI is that the controller renders the manipulator passive with respect to the port of interaction — it must not inject net energy into the human-robot interface, which is the primary theoretical safeguard against unstable or dangerous behavior during contact.
- **Two dominant paradigms**: Impedance control (regulating the dynamic relationship between position error and interaction force) and admittance control (regulating the dynamic relationship between measured force and resulting motion) are the two principal architectures. They are mathematically dual but differ substantially in implementation and hardware requirements.
- **Variable and task-dependent compliance**: Real pHRI tasks (e.g., wiping a surface, guiding a patient's limb) require different stiffness along different task directions and often time-varying stiffness profiles.

### Impedance Control

Impedance control shapes the manipulator's apparent mechanical impedance — how it resists motion in response to an external force — rather than commanding position directly. The target dynamic behavior at the end-effector is typically specified as a mass-spring-damper system:

$$M_d \ddot{e} + D_d \dot{e} + K_d e = F_{ext}$$

where $e = x - x_d$ is the position error relative to a desired trajectory, $M_d$, $D_d$, $K_d$ are desired (virtual) inertia, damping, and stiffness matrices, and $F_{ext}$ is the measured external force/torque wrench at the end-effector.

**Key characteristics:**

- Impedance control does not require an accurate environment model; it defines how the robot *should feel* to whatever it contacts.
- It is naturally suited to torque-controlled manipulators with direct-drive or series-elastic actuation, since it requires computing and commanding joint torques via the manipulator Jacobian $J(q)$:

$$\tau = J^T(q) \left[ M_d \ddot{e} + D_d \dot{e} + K_d e \right] + \tau_{dynamics}$$

- $\tau_{dynamics}$ typically includes gravity compensation $g(q)$ and, in full model-based formulations, Coriolis/centrifugal compensation $C(q,\dot{q})\dot{q}$.
- Setting $K_d \to 0$ along a direction yields near-zero resistance to motion (useful for "guiding" the robot by hand); setting $K_d$ high along another direction preserves positional accuracy for the task.

**[Inference]** In practice, $M_d$ is often set lower than the robot's true reflected inertia to improve responsiveness, though this trades off against stability margins near hard contact.

### Admittance Control

Admittance control inverts the causality: it measures external force (via a force/torque sensor, typically wrist-mounted) and computes a corrective position/velocity command that is then tracked by an inner, high-bandwidth position controller.

$$M_d \ddot{x}_c + D_d \dot{x}_c + K_d (x_c - x_d) = F_{ext}$$

The resulting $x_c$ (or $\dot{x}_c$) becomes the reference for a standard inner position-control loop.

**Key characteristics:**

- Well-suited to manipulators that are only position/velocity-controllable at the joint level (e.g., many industrial arms with proprietary, closed motor controllers), since it does not require direct torque commanding.
- Requires a force/torque sensor at the interaction point; sensor noise and bandwidth limits directly constrain achievable compliance quality.
- The stiffness of the *inner* position loop effectively upper-bounds how "soft" the admittance behavior can feel, since the inner loop still resists disturbances the outer admittance loop hasn't yet compensated for.

### Impedance vs. Admittance: Comparative Summary

| Aspect | Impedance Control | Admittance Control |
| --- | --- | --- |
| Causality | Position error → force output | Force input → position/velocity output |
| Actuation requirement | Torque-controlled joints | Position/velocity-controlled joints acceptable |
| Sensing requirement | Often sensorless (uses dynamic model) or with F/T sensor | Requires F/T sensor |
| Best for | Direct-drive, series-elastic, torque-controlled arms | Stiff industrial arms with high-gain internal position loops |
| Achievable compliance in free space | Very good (can approach zero apparent stiffness) | Limited by inner-loop stiffness and sensor bandwidth |
| Stability risk regime | Free-space motion, low-stiffness environments | Contact with stiff/rigid environments |

**[Inference]** As a general rule of thumb established in the pHRI literature, impedance control tends to be more stable in free space and light contact, while admittance control tends to be more stable against stiff/rigid environmental contact — motivating hybrid or switching schemes in some implementations.

### Variable Impedance Control

Fixed-gain impedance/admittance controllers are often insufficient because task requirements change within a single motion (e.g., approach phase needs stiffness for accuracy, contact phase needs compliance for safety). Variable impedance control (VIC) modulates $K_d$, $D_d$ (and sometimes $M_d$) online.

Modulation strategies include:

- **Trajectory-indexed scheduling**: Predefined stiffness profiles keyed to task phase (e.g., stiff during free-space reach, soft during insertion).
- **Force-error-based adaptation**: Stiffness is reduced when unexpected force spikes are detected, implementing a soft "virtual force limiting" behavior.
- **Learning-based approaches**: Stiffness profiles learned from human demonstration (e.g., via electromyography-informed teaching or learning from demonstration frameworks), where a human teacher's own arm stiffness during a task is estimated and transferred to the robot's virtual impedance parameters.

**[Speculation]** Some recent research directions explore reinforcement-learning-tuned variable impedance policies for contact-rich assembly, though these remain less mature for safety-critical pHRI deployment compared to hand-tuned or demonstration-derived profiles.

### Safety-Oriented Mechanisms in pHRI

- **Series Elastic Actuators (SEAs)**: Introduce a compliant element (spring) between motor and joint output, providing passive mechanical compliance as a hardware-level safety layer independent of software/control-loop bandwidth, and enabling accurate torque sensing via spring deflection.
- **Collision detection and reaction**: Momentum-observer-based or residual-based methods estimate external joint torques without dedicated force sensors, triggering safe-stop or compliant-reaction behaviors upon detecting unexpected contact.
- **Power and force limiting**: Standards-driven approaches (relevant to collaborative robot deployments) cap the maximum quasi-static and transient contact force/pressure a manipulator may exert, which directly constrains achievable/allowed stiffness in certain body regions.
- **Energy tanks**: A passivity-enforcement technique that tracks a bounded "energy tank" the controller may draw from, preventing the controller from injecting more energy into the interaction than physically available — used to allow performance-enhancing (potentially non-passive) control augmentations while still guaranteeing an overall passive bound.

### Worked Example: 1-DOF Compliant Contact

Consider a simplified 1-DOF end-effector implementing impedance control with $M_d = 1\,\text{kg}$, $D_d = 20\,\text{Ns/m}$, $K_d = 200\,\text{N/m}$, in contact with a rigid wall at $x_d$. If a human pushes with a step force $F_{ext} = 20\,\text{N}$:

- Steady-state deflection: $e_{ss} = F_{ext}/K_d = 20/200 = 0.1\,\text{m}$
- The system behaves as a standard second-order system with natural frequency $\omega_n = \sqrt{K_d/M_d} = \sqrt{200} \approx 14.14\,\text{rad/s}$ and damping ratio $\zeta = D_d / (2\sqrt{M_d K_d}) = 20 / (2\sqrt{200}) \approx 0.707$.
- This damping ratio corresponds to a well-damped response with minimal overshoot — a common design target since underdamped oscillatory contact behavior is undesirable and potentially unsafe in pHRI.

**[Inference]** Real robots also carry unmodeled dynamics (friction, actuator saturation, sensor delay) that shift the effective closed-loop damping away from this ideal linear prediction; behavior may vary with implementation.

### Diagram: Impedance Control Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Impedance Control Architecture (svg_diagram)</text>
<rect x="30" y="70" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="1.5" />
<text x="100" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Desired</text>
<text x="100" y="110" font-size="12" text-anchor="middle" fill="#1a1a1a">trajectory x_d</text>
<rect x="230" y="70" width="160" height="80" rx="6" fill="#fef3e0" stroke="#c08a3b" stroke-width="1.5" />
<text x="310" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Impedance Law</text>
<text x="310" y="112" font-size="11" text-anchor="middle" fill="#1a1a1a">M_d e_dd + D_d e_d</text>
<text x="310" y="127" font-size="11" text-anchor="middle" fill="#1a1a1a">+ K_d e = F_ext</text>
<rect x="450" y="70" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="1.5" />
<text x="525" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Jacobian Transpose</text>
<text x="525" y="110" font-size="12" text-anchor="middle" fill="#1a1a1a">tau = J^T(q) F</text>
<rect x="650" y="70" width="120" height="60" rx="6" fill="#e6f4ea" stroke="#3b8a4a" stroke-width="1.5" />
<text x="710" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Robot Arm</text>
<text x="710" y="110" font-size="12" text-anchor="middle" fill="#1a1a1a">(torque ctrl)</text>
<rect x="450" y="200" width="150" height="60" rx="6" fill="#fce8e6" stroke="#c0453b" stroke-width="1.5" />
<text x="525" y="225" font-size="12" text-anchor="middle" fill="#1a1a1a">F/T Sensor or</text>
<text x="525" y="240" font-size="12" text-anchor="middle" fill="#1a1a1a">Momentum Observer</text>
<rect x="650" y="200" width="120" height="60" rx="6" fill="#f3e6fb" stroke="#7a3bc0" stroke-width="1.5" />
<text x="710" y="225" font-size="12" text-anchor="middle" fill="#1a1a1a">Human</text>
<text x="710" y="240" font-size="12" text-anchor="middle" fill="#1a1a1a">Contact F_ext</text>
<line x1="170" y1="100" x2="230" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="390" y1="100" x2="450" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="600" y1="100" x2="650" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="710" y1="130" x2="710" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="650" y1="230" x2="600" y2="230" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="450" y1="230" x2="330" y2="230" stroke="#333" stroke-width="1.5" />
<line x1="330" y1="230" x2="330" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="345" y="270" font-size="11" fill="#333">F_ext feedback into impedance law</text>
</svg>

### Diagram: Impedance vs. Admittance Signal Flow

```mermaid
flowchart LR
    subgraph Impedance["Impedance Control"]
        A1[Position error e] --> A2[Impedance Law] --> A3[Torque command tau]
        A3 --> A4[Torque-controlled joints]
        A4 --> A5[Contact force F_ext]
        A5 -.feedback.-> A1
    end
    subgraph Admittance["Admittance Control"]
        B1[Measured F_ext] --> B2[Admittance Law] --> B3[Position/velocity command]
        B3 --> B4[Inner position-control loop]
        B4 --> B5[Joint motion]
        B5 -.contact.-> B1
    end
```

### Common Pitfalls

- **Confusing compliance with weak control**: Compliant control is a deliberately shaped dynamic response, not merely low-gain or poorly-tuned control; the two produce superficially similar softness but very different stability and predictability guarantees.
- **Ignoring sensor/actuator bandwidth limits**: Admittance schemes pushed to very low apparent stiffness can become unstable if the inner position loop or force sensor cannot respond fast enough — contact with stiff environments is the classical failure mode.
- **Neglecting gravity/dynamics compensation**: Omitting $g(q)$ compensation in impedance control causes the arm to sag or drift, which is perceived by the human as unintended and unpredictable compliance.
- **Treating passivity as automatically guaranteed**: Adding performance-enhancing terms (e.g., feedforward, adaptive gains) can break passivity even when the nominal impedance law is passive; this must be re-verified or bounded (e.g., via energy tanks).

**Next Steps**

- Force/torque sensing and momentum-observer-based collision detection
- Series elastic and variable stiffness actuator hardware design
- Hybrid position/force control for constrained-motion tasks
- Passivity-based control and energy-tank stabilization techniques
- Learning-based impedance/stiffness profile estimation from human demonstration
- Safety standards for collaborative robots (power and force limiting, speed and separation monitoring)