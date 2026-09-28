## Electromechanical Systems (DC Motors)

### Purpose and Context

The DC motor is the archetypal electromechanical actuator in control theory and the single most common plant model used in introductory robotics and control coursework, precisely because it couples the electrical circuit dynamics (established for RLC systems) with the rotational mechanical dynamics (established for inertia-damper systems) through a bidirectional energy-conversion relationship. Deriving its transfer function requires simultaneously modeling two physical domains and their coupling — making this the natural synthesis point after treating electrical and mechanical domains separately.

### Physical Structure and Coupling Mechanism

A DC motor's armature circuit consists of resistance $R_a$, inductance $L_a$, and a back-EMF source $e_b(t)$, driven by applied armature voltage $v_a(t)$. The motor shaft drives a mechanical load with inertia $J$ and viscous friction $b$. Two physical laws couple the domains:

**Torque generation** (motor constant $K_t$ converts armature current to torque):

$$\tau(t) = K_t\, i_a(t)$$

**Back-EMF generation** (motor constant $K_b$ converts shaft angular velocity to an opposing voltage):

$$e_b(t) = K_b\, \dot\theta(t)$$

**[Inference]** For an ideal motor operating in consistent SI units, $K_t = K_b$ numerically (often denoted simply $K$), a standard simplification used throughout most introductory derivations; discrepancies in practice arise from unit conventions (e.g., $K_t$ in N·m/A vs. $K_b$ in V·s/rad) rather than genuine physical asymmetry.

### Governing Equations

**Electrical loop (KVL on armature circuit):**

$$v_a(t) = R_a i_a(t) + L_a\frac{di_a(t)}{dt} + e_b(t) = R_a i_a(t) + L_a\frac{di_a(t)}{dt} + K_b\dot\theta(t)$$

**Mechanical rotational equation (Euler's second law on the shaft/load):**

$$J\ddot\theta(t) + b\dot\theta(t) = \tau(t) = K_t i_a(t)$$

These two coupled first-order-in-current, second-order-in-angle equations must be solved simultaneously — the electrical equation depends on mechanical velocity (via back-EMF) and the mechanical equation depends on electrical current (via torque generation), forming a closed coupling loop.

### Transfer Function Derivation

Laplace transform both equations under zero initial conditions:

$$V_a(s) = (R_a + L_a s)I_a(s) + K_b s\Theta(s) \quad \text{...(1)}$$



$$(Js^2 + bs)\Theta(s) = K_t I_a(s) \quad \text{...(2)}$$

From (2): $I_a(s) = \dfrac{(Js^2+bs)\Theta(s)}{K_t}$

Substitute into (1):

$$V_a(s) = (R_a+L_as)\frac{(Js^2+bs)\Theta(s)}{K_t} + K_bs\Theta(s)$$



$$V_a(s) = \Theta(s)\left[\frac{(R_a+L_as)(Js+b)s}{K_t} + K_bs\right]$$

Solving for the transfer function:

$$\boxed{\frac{\Theta(s)}{V_a(s)} = \frac{K_t}{s\left[(R_a+L_as)(Js+b) + K_tK_b\right]}}$$

Expanding the denominator:

$$\frac{\Theta(s)}{V_a(s)} = \frac{K_t}{s\left[L_aJs^2 + (L_ab+R_aJ)s + (R_ab+K_tK_b)\right]}$$

This is a **third-order** transfer function relating armature voltage to shaft angle — the extra order beyond the purely mechanical case arises directly from the armature inductance $L_a$.

### Standard Simplification: Negligible Armature Inductance

In most practical DC motors used in robotics, the electrical time constant ($L_a/R_a$) is significantly smaller than the mechanical time constant ($J/b$), so $L_a$ is commonly neglected ($L_a \approx 0$). **[Inference]** This is a standard modeling simplification widely used in introductory control coursework rather than a universal physical fact — its validity should be verified against actual motor time constants when precision matters.

With $L_a = 0$:

$$\frac{\Theta(s)}{V_a(s)} = \frac{K_t}{s\left[R_a(Js+b)+K_tK_b\right]} = \frac{K_t}{s\left[R_aJs + (R_ab+K_tK_b)\right]}$$

Dividing through and defining lumped parameters:

$$\frac{\Theta(s)}{V_a(s)} = \frac{K_m}{s(\tau_m s+1)}, \quad \text{where } K_m = \frac{K_t}{R_ab+K_tK_b}, \ \ \tau_m = \frac{R_aJ}{R_ab+K_tK_b}$$

This reduced second-order (integrator + first-order lag) form is the **standard DC motor position transfer function** used throughout classical PID design examples — structurally identical to the pure-inertia rotational case, but with the back-EMF term $K_tK_b$ acting as an **additional effective damping** term, since it electrically opposes shaft motion.

### Angular Velocity Transfer Function

Since $\Omega(s) = s\Theta(s)$, the velocity transfer function (relevant for velocity-controlled servo loops):

$$\frac{\Omega(s)}{V_a(s)} = \frac{K_m}{\tau_m s+1}$$

This is a pure first-order system — the standard model for DC motor speed control, distinct from the type-1 (integrator-containing) position transfer function above. This distinction matters directly for steady-state error analysis: velocity control of a constant reference has zero steady-state error with only proportional control (type-0 system, non-zero reference tracked exactly at DC gain $K_m$ only if unity gain — otherwise proportional error), while **position** control of a ramp reference benefits from the free integrator already embedded in the plant.

### Block Diagram Structure

```mermaid
flowchart LR
    A[V_a: Armature Voltage] --> B[Armature circuit: 1 / R_a + L_a s]
    B --> C[Current I_a]
    C --> D[Torque constant K_t]
    D --> E[Torque tau]
    E --> F[Mechanical load: 1 / Js + b]
    F --> G[Angular velocity Omega]
    G --> H[Integrator: 1/s]
    H --> I[Angular position Theta]
    G --> J[Back-EMF constant K_b]
    J --> K[e_b: Back-EMF voltage]
    K -->|negative feedback| B
```

This block diagram makes the coupling explicit: back-EMF forms an **inherent internal negative feedback loop** even before any external controller is added — meaning a DC motor is naturally self-regulating to some degree (approaching a terminal velocity for constant voltage) purely from its own electromechanical physics, independent of any control system wrapped around it.

### Worked Example: Parameter Extraction and Transfer Function

Given a DC motor with $R_a = 1\ \Omega$, $L_a \approx 0$ (neglected), $J = 0.01\ \text{kg·m}^2$, $b = 0.1\ \text{N·m·s/rad}$, $K_t = K_b = 0.05$ (SI-consistent units):

$$\tau_m = \frac{R_aJ}{R_ab+K_tK_b} = \frac{(1)(0.01)}{(1)(0.1)+(0.05)(0.05)} = \frac{0.01}{0.1025} \approx 0.0976\ \text{s}$$



$$K_m = \frac{K_t}{R_ab+K_tK_b} = \frac{0.05}{0.1025} \approx 0.488$$



$$\frac{\Theta(s)}{V_a(s)} = \frac{0.488}{s(0.0976s+1)} = \frac{5}{s(s+10.25)}$$

This form — pole at the origin, pole at $s\approx-10.25$ — is directly usable for root-locus or PID gain-tuning exercises for angular position control.

### State-Space Representation (Including Armature Inductance)

With states $x_1 = \theta$, $x_2=\dot\theta$, $x_3 = i_a$:

$$\begin{bmatrix}\dot x_1\\\dot x_2\\\dot x_3\end{bmatrix} = \begin{bmatrix}0 & 1 & 0\\ 0 & -b/J & K_t/J\\ 0 & -K_b/L_a & -R_a/L_a\end{bmatrix}\begin{bmatrix}x_1\\x_2\\x_3\end{bmatrix} + \begin{bmatrix}0\\0\\1/L_a\end{bmatrix}v_a(t)$$

This full third-order state-space form retains the electrical dynamics that the reduced transfer function discards, and is the standard starting point when armature inductance cannot be neglected (e.g., high-bandwidth current-loop control design).

### Electromechanical Analogy Extension

Building on the previously established mechanical-electrical analogy, the DC motor is the physical embodiment of the coupling itself:

| Domain | Quantity | Role |
| --- | --- | --- |
| Electrical | $v_a$, $i_a$, $R_a$, $L_a$ | Input energy, armature circuit dynamics |
| Coupling | $K_t$, $K_b$ | Bidirectional energy transduction |
| Mechanical | $J$, $b$, $\theta$, $\tau$ | Output motion, load dynamics |

### Common Pitfalls

- **Neglecting armature inductance without checking validity**: the reduced second-order model is an approximation; for motors with significant $L_a$ or applications requiring high-bandwidth current control, the full third-order model is necessary.
- **Confusing $K_t$ and $K_b$ units**: even when numerically equal in consistent SI units, keeping track of which constant applies in which equation (torque vs. back-EMF) is essential to avoid algebra errors during derivation.
- **Ignoring back-EMF's self-damping effect**: some derivations mistakenly treat the mechanical damping $b$ as the only damping source, missing that $K_tK_b$ contributes additional effective damping through the electrical coupling — this affects both $\tau_m$ and closed-loop stability margins.
- **[Unverified]** Motor nonlinearities such as magnetic saturation, cogging torque, and brush friction are not captured in this linear model and may cause deviation from predicted behavior, particularly at low speed or high current.

**Related Topics**

- Mechanical rotational systems and moments of inertia (mechanical half of this coupled system)
- Electrical circuit analogies (RLC systems) (electrical half of this coupled system)
- PID control tuning for motor position and velocity loops
- Root locus design applied to type-1 (integrator-containing) plants
- Current-loop (inner-loop) control and cascaded control architectures
- Motor drive electronics (PWM, H-bridge) as the practical voltage-source implementation