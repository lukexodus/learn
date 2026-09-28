## Control of Underactuated Systems


### Overview

An underactuated system is one in which the number of independent control inputs is strictly less than the number of degrees of freedom (DOF) that must be controlled: $m < n$, where $m$ is the input dimension and $n$ is the configuration space dimension. This is distinct from the nonholonomic case in an important way — underactuation is fundamentally a statement about the *dynamics* (insufficient actuators to independently accelerate every DOF), whereas nonholonomicity is a statement about *velocity-level constraints*; some systems are underactuated without being nonholonomic (e.g., a two-link acrobot with only one actuated joint) and some nonholonomic systems are, in a kinematic sense, "fully actuated" at the velocity level yet still exhibit the same fundamental controllability challenges. In mobile robot and vehicle control, underactuation appears prominently in aerial vehicles, underactuated surface/underwater vehicles, and systems with passive joints or unactuated momentum wheels.

### Key Points

- **Underactuation definition**: A mechanical system with generalized coordinates $q \in \mathbb{R}^n$ and dynamics $M(q)\ddot q + C(q,\dot q)\dot q + G(q) = B(q)u$ is underactuated when $\text{rank}(B(q)) = m < n$, meaning at least one DOF has no direct actuator acting on it and can only be influenced indirectly through the system's coupled dynamics.
- **Indirect controllability via coupling**: Despite lacking direct actuation on some DOF, an underactuated system can still be controllable if the dynamic coupling terms (via $M(q)$, $C(q,\dot q)$, or $G(q)$) allow actuated DOFs to indirectly influence unactuated ones — this is the mechanism by which a quadrotor achieves lateral translation despite having only four direct actuator inputs (rotor thrusts) for six spatial DOF.
- **Nonlinear controllability tools required**: Because the coupling is generally nonlinear, linear controllability tests (e.g., the Kalman rank condition) are frequently inconclusive or inapplicable at certain configurations, requiring nonlinear controllability analysis (e.g., Lie algebra rank conditions analogous to, but distinct from, those used for nonholonomic systems).

### Canonical Examples in Mobile Robotics and Vehicle Control

**Quadrotor UAV**: Six spatial DOF (position + orientation), four direct inputs (total thrust + three body torques from differential rotor speeds). Lateral and forward translation are achieved *indirectly* — the vehicle must first tilt (rotate) to redirect its thrust vector, then translate. This coupling between attitude and translational dynamics is the defining underactuation structure exploited by essentially all quadrotor control architectures.

**Underactuated marine surface vessel**: Many surface vessels have only two independent actuator inputs (e.g., surge thrust and yaw moment) controlling three planar DOF (surge, sway, yaw) — sway (lateral) motion is unactuated and must be induced indirectly via coupled yaw/surge dynamics, a structure with strong parallels to nonholonomic wheeled-robot control despite arising from dynamic rather than purely kinematic constraints.

**Acrobot / Pendubot**: Two-link planar manipulators with only one of the two joints actuated, used as canonical underactuated benchmark systems in nonlinear control research; swing-up and stabilization tasks for these systems are standard testbeds for energy-based and partial feedback linearization techniques.

**Inverted pendulum on a cart**: The cart position is directly actuated; the pendulum angle is not, and must be stabilized indirectly through cart acceleration — a benchmark problem underlying much of underactuated control theory and directly analogous to balancing-type mobile robots (e.g., two-wheeled self-balancing platforms).

### Control Strategy: Partial Feedback Linearization

For underactuated systems partitioned into actuated coordinates $q_a$ and unactuated coordinates $q_u$, partial feedback linearization exactly linearizes the dynamics of the *actuated* subsystem while leaving the unactuated subsystem's dynamics nonlinear (since it cannot be directly commanded). The dynamics are rearranged as:

$$M_{aa}\ddot q_a + M_{au}\ddot q_u + h_a = u$$



$$M_{ua}\ddot q_a + M_{uu}\ddot q_u + h_u = 0$$

Solving the second equation for $\ddot q_u$ and substituting into the first allows the actuated coordinates $q_a$ to be driven by an exactly linearizing feedback law, while $\ddot q_u$ evolves according to the (now nonlinear, but explicit) relation derived from the second equation — this is the standard technique underlying acrobot/pendubot swing-up controllers and cart-pole stabilization.

**Key characteristics:**

- This technique requires $M_{uu}$ to be invertible at the operating configuration; loss of invertibility corresponds to a **kinematic/dynamic singularity** where partial feedback linearization breaks down.
- **[Inference]** Partial feedback linearization is most tractable for systems with a clean actuated/unactuated partition and relatively simple coupling terms; for highly coupled, high-DOF underactuated systems, energy-based or optimization-based (trajectory optimization, MPC) methods are often preferred in practice.

### Control Strategy: Energy-Based (Passivity-Based) Control

For swing-up and stabilization of underactuated systems near an unstable equilibrium (e.g., inverted pendulum, acrobot), energy-based control regulates the system's total mechanical energy $E(q,\dot q) = \frac{1}{2}\dot q^T M(q) \dot q + V(q)$ toward the energy level of the desired equilibrium, rather than directly tracking a reference trajectory.

A representative energy-shaping control law for swing-up takes the form:

$$u = k(E - E_d)\,\dot q_a \, \text{sign-consistent term}$$

driving $E \to E_d$ (the energy at the upright/desired equilibrium) using only the actuated coordinate's velocity as the control lever, exploiting the fact that pumping energy into the actuated DOF at the right phase indirectly pumps energy into the coupled unactuated DOF.

**Key characteristics:**

- Energy-based swing-up is typically followed by a **switching controller**: once the system enters a neighborhood of the desired (usually unstable) equilibrium, control switches to a local stabilizing linear controller (e.g., LQR) designed around the linearized dynamics at that equilibrium — a standard "swing-up + balance" architecture.
- **[Inference]** The switching threshold (basin-of-attraction boundary for the local stabilizer) is typically determined empirically or via Lyapunov-based region-of-attraction estimation, and represents a key tuning parameter trading off robustness against premature/late switching.

### Control Strategy: Backstepping for Cascaded Underactuated Systems

When underactuated dynamics naturally decompose into a cascade (the unactuated subsystem's dynamics depend on the actuated subsystem's state, but not vice versa), **backstepping** provides a systematic recursive Lyapunov-based design: a virtual control law is first designed for the "outer" unactuated subsystem as if the actuated subsystem's state were a free input, then a real control law is derived for the actuated subsystem to track that virtual reference, with the composite Lyapunov function certifying stability of the full cascade.

**Key characteristics:**

- This is the dominant technique for underactuated marine vessel control (e.g., stabilizing sway indirectly by commanding yaw/surge to track virtual references derived from the sway dynamics) and is widely used in underactuated spacecraft and quadrotor position control (where attitude is commanded as a virtual input to achieve desired translational acceleration).
- Backstepping for quadrotors specifically underlies the common **cascaded control architecture**: an outer position-control loop computes a desired thrust vector (magnitude and direction), which is decomposed into a desired attitude (roll/pitch) that an inner, faster attitude-control loop then tracks — directly reflecting the underactuation structure (translation is achieved only via commanded attitude changes).

### Comparative Summary

| Method | Best Suited For | Key Requirement | Typical Application |
| --- | --- | --- | --- |
| Partial feedback linearization | Systems with clean actuated/unactuated partition | Invertible $M_{uu}$ at operating point | Acrobot/pendubot, cart-pole |
| Energy-based (passivity) control | Swing-up / large-angle maneuvers near unstable equilibria | Well-defined energy function; switching logic for final stabilization | Pendulum swing-up, underactuated manipulators |
| Backstepping | Cascaded dynamic structure (unactuated depends on actuated state) | Cascade structure identifiable in the dynamics | Marine vessels, quadrotor position/attitude cascades |
| LQR / local linear control | Stabilization near a fixed operating point | Valid linearization, small-signal operation | Final balancing stage after swing-up, hover stabilization |
| Trajectory optimization / MPC | Complex, highly coupled, constrained systems | Computational budget for online (or offline) optimization | Legged robots, aggressive quadrotor maneuvers |

### Worked Example: Quadrotor Cascaded Underactuation

A quadrotor's translational dynamics in the world frame are:

$$m\ddot{\mathbf{p}} = \begin{bmatrix}0\\0\\-mg\end{bmatrix} + R(\phi,\theta,\psi)\begin{bmatrix}0\\0\\T\end{bmatrix}$$

where $T$ is total thrust (one scalar input) and $R$ is the rotation matrix parameterized by roll $\phi$, pitch $\theta$, yaw $\psi$. To achieve a desired horizontal acceleration $\ddot x_d, \ddot y_d$, the *only* mechanism available is tilting the thrust vector — there is no direct horizontal-force actuator. The outer-loop controller therefore computes a desired roll/pitch pair (treating attitude as the "virtual input" to translational dynamics):

$$\theta_d \approx \frac{\ddot x_d}{g}, \qquad \phi_d \approx -\frac{\ddot y_d}{g}$$

(small-angle approximation, yaw-aligned frame), and a separate, much faster inner-loop attitude controller then drives the actual $(\phi,\theta)$ to track $(\phi_d,\theta_d)$. This is the direct practical embodiment of the underactuation-driven cascaded/backstepping architecture: horizontal position is controlled *indirectly*, through commanded attitude, which is itself a controlled quantity — not a physically direct DOF-to-actuator mapping.

### Diagram: Underactuated Quadrotor Cascade (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Underactuated Quadrotor Control Cascade (svg_diagram)</text>
<rect x="30" y="70" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="1.5" />
<text x="110" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Position error</text>
<text x="110" y="112" font-size="12" text-anchor="middle" fill="#1a1a1a">(x,y,z desired vs actual)</text>
<rect x="240" y="70" width="160" height="60" rx="6" fill="#fef3e0" stroke="#c08a3b" stroke-width="1.5" />
<text x="320" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Outer loop:</text>
<text x="320" y="112" font-size="12" text-anchor="middle" fill="#1a1a1a">desired thrust T, tilt (phi_d, theta_d)</text>
<rect x="450" y="70" width="160" height="60" rx="6" fill="#fce8e6" stroke="#c0453b" stroke-width="1.5" />
<text x="530" y="95" font-size="12" text-anchor="middle" fill="#1a1a1a">Inner loop:</text>
<text x="530" y="112" font-size="12" text-anchor="middle" fill="#1a1a1a">attitude control (fast)</text>
<rect x="240" y="220" width="160" height="60" rx="6" fill="#e6f4ea" stroke="#3b8a4a" stroke-width="1.5" />
<text x="320" y="245" font-size="12" text-anchor="middle" fill="#1a1a1a">Rotor speed</text>
<text x="320" y="262" font-size="12" text-anchor="middle" fill="#1a1a1a">commands (4 inputs)</text>
<line x1="190" y1="100" x2="240" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow6)" />
<line x1="400" y1="100" x2="450" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow6)" />
<line x1="530" y1="130" x2="530" y2="180" stroke="#333" stroke-width="1.5" />
<line x1="530" y1="180" x2="320" y2="180" stroke="#333" stroke-width="1.5" />
<line x1="320" y1="180" x2="320" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#arrow6)" />

<text x="60" y="330" font-size="12" fill="`#1a1a1a`">Horizontal translation has NO direct actuator --</text>

<text x="60" y="348" font-size="12" fill="`#1a1a1a`">it is achieved only by commanding attitude (virtual input),</text>

<text x="60" y="366" font-size="12" fill="`#1a1a1a`">the defining signature of underactuated cascaded control.</text>

</svg>

### Diagram: Underactuated Control Strategy Selection

```mermaid
flowchart TD
    A[Underactuated system: m inputs less than n DOF] --> B{Cascaded structure identifiable?}
    B -->|Yes: unactuated depends on actuated state| C[Backstepping]
    B -->|No, or swing-up from rest required| D{Task type}
    D -->|Large-angle swing-up near unstable equilibrium| E[Energy-based / passivity control]
    D -->|Small-signal stabilization near operating point| F[Partial feedback linearization or LQR]
    E --> G[Switch to local stabilizer near target equilibrium]
    C --> H[Cascaded architecture: outer virtual reference, inner tracking loop]
```

### Common Pitfalls

- **Assuming linear controllability tests settle nonlinear underactuated controllability**: The Kalman rank condition applies only to linearized dynamics at a specific operating point and can be misleading (e.g., appearing uncontrollable) for a system that is genuinely nonlinearly controllable via coupling effects away from that point.
- **Neglecting the invertibility requirement of $M_{uu}$ in partial feedback linearization**: Configurations where this submatrix becomes singular represent genuine control-design singularities, not merely numerical inconveniences, and must be explicitly avoided or handled with alternative strategies near those configurations.
- **Applying a single global controller across swing-up and stabilization phases**: Because energy-based swing-up and linear local stabilization solve fundamentally different sub-problems (large-signal energy regulation vs. small-signal equilibrium tracking), a single fixed-structure controller is rarely effective across both regimes — switching architectures are the standard practical solution.
- **Ignoring actuator bandwidth separation requirements in cascaded designs**: Backstepping and cascaded architectures (e.g., quadrotor position/attitude loops) implicitly assume the inner loop is significantly faster than the outer loop; violating this time-scale separation can destabilize the cascade even when each loop is individually well-tuned.

**Next Steps**

- Quadrotor and multirotor UAV control architectures in depth
- Underactuated marine and underwater vehicle control
- Legged robot underactuation and hybrid dynamics (contact switching)
- LQR and linear-quadratic control near equilibrium points
- Trajectory optimization and differential flatness for underactuated systems
- Lyapunov stability theory and region-of-attraction estimation