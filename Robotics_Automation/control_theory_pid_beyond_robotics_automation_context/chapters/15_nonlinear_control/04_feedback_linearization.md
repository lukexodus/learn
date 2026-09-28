## Feedback Linearization

### Overview

Feedback linearization is a nonlinear control design technique that algebraically transforms a nonlinear system's dynamics into an equivalent (fully or partially) linear form through a suitable state transformation and nonlinear feedback control law, after which standard linear control design tools (pole placement, LQR, or the robust methods in earlier chapters) can be applied to the resulting linear system. Unlike Jacobian linearization (which produces only a local, small-signal approximation valid near a single operating point), feedback linearization is an **exact** transformation, valid over the entire region where the transformation is well-defined — making it one of the most widely used nonlinear control techniques in robotics, where manipulator and vehicle dynamics are nonlinear but often possess the specific algebraic structure the method exploits.

### Motivating Contrast: Jacobian Linearization vs. Feedback Linearization

Jacobian (Taylor-series) linearization approximates $\dot x = f(x,u)$ near an operating point $(x_0, u_0)$ by discarding higher-order terms, producing $\dot{\delta x} = A\delta x + B\delta u$ — valid only locally, with accuracy degrading as the state departs from $x_0$ (this is precisely the "linearization error" source of model uncertainty discussed in Sources of Model Uncertainty). Feedback linearization instead uses **exact cancellation** of nonlinear terms via a cleverly chosen nonlinear control law $u = \alpha(x) + \beta(x)v$, producing an *exact* linear relationship between a new input $v$ and the (possibly transformed) state, valid over the entire domain where $\alpha(x)$, $\beta(x)$ are well-defined — not merely a local approximation. This distinction is the method's central appeal: for a robotic system whose dynamics are known with reasonable accuracy, feedback linearization can deliver linear closed-loop behavior across the full operating envelope, not just near a single trim point.

### Input-State Linearization: The Single-Input Case

Consider a single-input nonlinear system in the affine-in-control form:

$$\dot{x} = f(x) + g(x)u$$

**Relative degree**: the system has **relative degree** $r$ with respect to an output $y = h(x)$ if $u$ first appears (with nonzero coefficient) after differentiating $y$ exactly $r$ times:

$$y = h(x), \quad \dot y = L_f h(x), \quad \ddot y = L_f^2 h(x), \quad \ldots, \quad y^{(r)} = L_f^r h(x) + L_g L_f^{r-1} h(x) \, u$$

where $L_f h(x) = \frac{\partial h}{\partial x} f(x)$ denotes the **Lie derivative** of $h$ along $f$ (the directional derivative of $h$ in the direction of the vector field $f$), and $L_g L_f^{r-1} h(x) \ne 0$ in the region of interest (this nonvanishing condition is what defines relative degree $r$, and its violation is precisely where the feedback linearization procedure below breaks down).

**Linearizing control law**: choosing

$$u = \frac{1}{L_g L_f^{r-1} h(x)}\Big(-L_f^r h(x) + v\Big)$$

exactly cancels the nonlinear terms and yields:

$$y^{(r)} = v$$

a **chain of $r$ pure integrators** from the new input $v$ to the output $y$ — an exactly linear relationship, valid everywhere $L_g L_f^{r-1}h(x) \ne 0$. If $r$ equals the full system order $n$, this is called **full-state (input-state) linearization**: the entire state has been transformed into an exactly linear, controllable chain of integrators, and any linear technique (pole placement on $v = -k_1 y - k_2 \dot y - \cdots$, LQR on the linear integrator-chain model) can now be designed directly.

```mermaid
flowchart TD
    A[Nonlinear system: xdot = f x + g x u] --> B[Choose output y = h x]
    B --> C[Differentiate y repeatedly until u appears: relative degree r]
    C --> D[Check L_g L_f^r-1 h x is nonzero in operating region]
    D --> E[Apply u = 1/L_g L_f^r-1 h x times, -L_f^r h x + v]
    E --> F[Resulting exact linear system: y^r = v]
    F --> G[Design v via pole placement or LQR on linear chain]
```

### Worked Example: Manipulator Joint with Nonlinear Gravity/Friction

Consider a single robot joint with dynamics:

$$J\ddot\theta + b\dot\theta + mgl\sin\theta = \tau$$

(inertia $J$, viscous friction $b$, gravity torque term $mgl\sin\theta$, control torque $\tau$). Choosing output $y = \theta$, this already has relative degree $r=2$ (since $\tau$ appears directly in $\ddot\theta$). The exact linearizing control law is:

$$\tau = J v + b\dot\theta + mgl\sin\theta$$

Substituting back: $J\ddot\theta + b\dot\theta + mgl\sin\theta = Jv + b\dot\theta + mgl\sin\theta \implies \ddot\theta = v$, exactly, for **any** $\theta, \dot\theta$ — not just near a single operating point. This is precisely the standard **computed torque control** (also called inverse dynamics control) used throughout robotic manipulator control: the controller directly cancels gravity, friction, and (for multi-link arms) Coriolis/centripetal nonlinear coupling terms, leaving a simple double-integrator $\ddot\theta = v$ to be closed with, e.g., a PD law $v = -k_p(\theta-\theta_d) - k_d\dot\theta$, which places the closed-loop poles at any desired location, exactly, over the entire operating range — a substantially stronger guarantee than a PD controller designed via Jacobian linearization at a single joint angle.

### Zero Dynamics and Internal Stability

When the output relative degree $r$ is **less than** the full system order $n$, full-state linearization is not achieved — only $r$ of the $n$ states are directly linearized by the input-output map $y^{(r)}=v$. The remaining $n-r$ states evolve according to internal dynamics not directly observed or controlled through $y$, called the **zero dynamics** (the dynamics that remain when the output and its derivatives up to order $r-1$ are held identically at zero).

**This is the single most important caveat in feedback linearization**: the linearizing control law only guarantees the *output* $y$ behaves linearly; it says nothing directly about the internal states governing the zero dynamics. If the zero dynamics are **unstable** (a **non-minimum-phase** system, in the nonlinear generalization of the linear-systems term), the linearizing controller can drive $y$ to perfect linear behavior while the internal states diverge unboundedly — a controller that "works" by the output measure while silently destabilizing the plant. Checking that the zero dynamics are stable (or, more precisely, that the system is minimum-phase) is therefore a mandatory verification step whenever $r < n$, not an optional refinement.

```mermaid
flowchart TD
    A[Determine relative degree r vs full order n] --> B{r equals n?}
    B -->|Yes| C[Full-state linearization: all states directly linearized]
    B -->|No, r less than n| D[Partial linearization: y-chain linearized, n-r states form zero dynamics]
    D --> E{Zero dynamics stable?}
    E -->|Yes, minimum phase| F[Controller safe to use]
    E -->|No, non-minimum phase| G[Output looks linear but internal states may diverge - unsafe]
```

### Input-Output vs. Input-State Linearization (MIMO Case)

For multi-input, multi-output (MIMO) systems — the standard case for multi-joint robot manipulators — each output $y_i = h_i(x)$ has its own relative degree $r_i$, and the linearizing feedback law involves the **decoupling matrix**:

$$E(x) = \begin{bmatrix} L_{g_1}L_f^{r_1-1}h_1 & \cdots & L_{g_m}L_f^{r_1-1}h_1 \\ \vdots & & \vdots \\ L_{g_1}L_f^{r_m-1}h_m & \cdots & L_{g_m}L_f^{r_m-1}h_m \end{bmatrix}$$

The linearizing control law requires $E(x)$ to be **invertible** in the operating region (the MIMO generalization of the nonvanishing $L_gL_f^{r-1}h$ condition), yielding $\dot y_i^{(r_i)} = v_i$ for each output independently — this is exactly the structure that makes computed-torque control of a multi-link manipulator's joint-space dynamics tractable: the manipulator's mass matrix $M(q)$ (always invertible, for a well-posed mechanical system) plays the role of the decoupling matrix $E(x)$'s inverse.

If $\sum_i r_i = n$ (relative degrees sum to the full state dimension), the system is **fully linearizable** with no zero dynamics to worry about; if $\sum_i r_i < n$, zero dynamics exist and must be checked exactly as in the SISO case.

### Computed Torque Control for Robot Manipulators (Standard Application)

For an $n$-link rigid manipulator, the equations of motion (Euler-Lagrange form) are:

$$M(q)\ddot q + C(q,\dot q)\dot q + G(q) = \tau$$

with $M(q)$ the (always positive-definite, hence invertible) mass/inertia matrix, $C(q,\dot q)\dot q$ the Coriolis/centripetal terms, and $G(q)$ the gravity vector. This equation is already in exactly the feedback-linearizable form with output $y = q$ (full-state linearization, $r=2$ for each joint, $\sum r_i = 2n = $ full state dimension, so **no zero dynamics exist** for the standard rigid manipulator model — the entire state is linearized). The **computed torque control law**:

$$\tau = M(q)\big(\ddot q_d + K_d(\dot q_d - \dot q) + K_p(q_d - q)\big) + C(q,\dot q)\dot q + G(q)$$

exactly cancels $M$, $C$, $G$ (given accurate knowledge of these terms) and reduces the closed-loop tracking error dynamics to:

$$\ddot e + K_d \dot e + K_p e = 0, \qquad e = q_d - q$$

a **linear, decoupled, second-order error dynamic per joint**, with $K_p$, $K_d$ chosen freely (e.g., for critical damping) exactly as in linear design — despite the original manipulator dynamics being fully nonlinear and coupled across joints. This is the most widely deployed instance of feedback linearization in robotics, used (in exact or approximate form) throughout industrial and research manipulator control.

### Robustness Sensitivity: The Central Practical Limitation

Feedback linearization's exact cancellation depends entirely on **accurate knowledge of the nonlinear model** ($f(x)$, $g(x)$, or equivalently $M(q)$, $C(q,\dot q)$, $G(q)$ for computed torque control). Any model mismatch (see Sources of Model Uncertainty — unmodeled friction, unknown payload mass affecting $M(q)$, unmodeled joint flexibility) means the cancellation is **imperfect**, and residual nonlinear terms remain in the closed loop rather than being exactly removed. Unlike the robust control methods of the Robust Control chapter, standard feedback linearization provides **no explicit robustness guarantee** against this model mismatch — a plain feedback-linearizing controller can perform poorly, or even destabilize, a plant whose true dynamics differ significantly from the assumed model.

This limitation directly motivates two standard extensions:

- **Robust feedback linearization**: augmenting the nominal cancellation with a robustifying term (e.g., a sliding-mode-like switching term, or an $H_\infty$/small-gain-bounded correction) sized to dominate the worst-case residual model mismatch, restoring a robustness guarantee at the cost of some performance (chattering, conservatism).
- **Adaptive feedback linearization**: when the model mismatch arises from unknown but constant (or slowly varying) parameters (e.g., unknown payload mass, unknown friction coefficients), an online parameter estimator can be combined with the linearizing control law, updating $\hat M(q)$, $\hat C(q,\dot q)$, $\hat G(q)$ in real time so the cancellation improves as the estimate converges — this is the standard approach when parametric uncertainty (see Sources of Model Uncertainty) is the dominant concern rather than unstructured unmodeled dynamics.

### Comparison: Feedback Linearization vs. Jacobian Linearization vs. Robust Linear Control

| Aspect | Jacobian Linearization | Feedback Linearization | Robust Linear Control ($H_\infty$/$\mu$) |
| --- | --- | --- | --- |
| Validity region | Local (near one operating point) | Global/large region (wherever decoupling matrix is invertible) | Local (linearized plant) but robust to specified uncertainty |
| Exactness | Approximate (discards higher-order terms) | Exact (algebraic cancellation) | Approximate (linear model) with guaranteed margin |
| Requires accurate model | Mildly (only near operating point) | Strongly (exact cancellation needs accurate $f, g$) | Explicitly accounts for model inaccuracy |
| Robustness guarantee | None inherent | None inherent (needs augmentation) | Explicit, by design |
| Typical robotic use | Simple joint PD near a setpoint | Computed torque control, full-envelope tracking | Precision/safety-critical control under known uncertainty bounds |

[Inference] These three approaches are frequently complementary rather than mutually exclusive in practice — e.g., a computed-torque (feedback-linearizing) inner loop combined with a robust or adaptive outer correction is a common architecture, using feedback linearization to remove the "easy," well-known nonlinearity (rigid-body dynamics) while robust/adaptive methods handle the residual, harder-to-model uncertainty (friction, unmodeled flexibility).

### Diagram: Feedback Linearization Control Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 340" font-family="sans-serif">
<text x="370" y="24" font-size="16" font-weight="bold" text-anchor="middle">Feedback Linearization Architecture (svg_diagram)</text>
<rect x="40" y="130" width="150" height="60" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="115" y="155" font-size="12" text-anchor="middle" font-weight="bold">Outer Loop</text>
<text x="115" y="173" font-size="11" text-anchor="middle">v = linear controller (q_d, q)</text>
<rect x="230" y="130" width="200" height="60" rx="8" fill="#fef3e6" stroke="#e8730c" stroke-width="1.5" />
<text x="330" y="150" font-size="12" text-anchor="middle" font-weight="bold">Linearizing Law</text>
<text x="330" y="168" font-size="10" text-anchor="middle">tau = M(q) v + C(q,qdot)qdot + G(q)</text>
<text x="330" y="182" font-size="9" text-anchor="middle" fill="#555">exact nonlinear cancellation</text>
<rect x="470" y="130" width="180" height="60" rx="8" fill="#eafaf0" stroke="#2f9e44" stroke-width="1.5" />
<text x="560" y="155" font-size="12" text-anchor="middle" font-weight="bold">True Plant</text>
<text x="560" y="173" font-size="11" text-anchor="middle">M(q)qddot + C qdot + G = tau</text>
<line x1="190" y1="160" x2="228" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrow6)" />
<line x1="430" y1="160" x2="468" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrow6)" />
<line x1="560" y1="190" x2="560" y2="240" stroke="#333" stroke-width="1.5" />
<line x1="560" y1="240" x2="115" y2="240" stroke="#333" stroke-width="1.5" />
<line x1="115" y1="240" x2="115" y2="192" stroke="#333" stroke-width="1.5" marker-end="url(#arrow6)" />
<text x="330" y="255" font-size="10" text-anchor="middle" fill="#555">q, qdot feedback</text>
<rect x="230" y="270" width="280" height="45" rx="6" fill="#fff5f5" stroke="#c92a2a" stroke-width="1.3" />
<text x="370" y="297" font-size="11" text-anchor="middle" fill="#c92a2a">Result exact only if M, C, G perfectly known</text>
</svg>

### Application to Robotics and Automation

- **Computed torque / inverse dynamics control**: the canonical application, deployed (in nominal or model-based-adaptive form) in industrial robot arm controllers to achieve fast, accurate trajectory tracking across the full workspace, rather than being restricted to slow motion near a single linearization point.
- **Quadrotor/UAV attitude and position control**: feedback linearization (often applied hierarchically — first linearizing rotational dynamics, then treating the resulting linear attitude loop as an inner loop for a linearized translational outer loop) is standard in aggressive drone flight control, where the full nonlinear rotational dynamics must be handled accurately across large attitude excursions.
- **Underactuated and non-minimum-phase robotic systems**: the zero-dynamics caveat is directly critical for underactuated robots (e.g., certain legged robot models, the cart-pole system, some flexible-joint arm models) where naive output selection can produce unstable zero dynamics — correct output/coordinate selection to ensure minimum-phase behavior is an active area of underactuated robotics design.
- **Combined feedback-linearization/robust or adaptive architectures**: widely used in manipulator control research and increasingly in production systems to combine feedback linearization's exact cancellation of well-known rigid-body dynamics with adaptive payload/friction estimation or robust/sliding-mode correction for the remaining uncertainty.

### Key Points

- Feedback linearization achieves an exact (not merely local) linear input-output relationship via algebraic cancellation of nonlinear terms, using Lie derivatives and relative degree to construct the linearizing control law.
- Computed torque control for robot manipulators is the standard robotics instance: the mass matrix $M(q)$ is always invertible for a well-posed mechanical system, and the full rigid-body dynamics typically admit full-state linearization with no zero dynamics.
- When relative degree is less than full system order, unobserved zero dynamics remain; verifying these are stable (minimum-phase) is mandatory, since the linearizing law only certifies output behavior, not internal state boundedness.
- The method's central practical weakness is its dependence on accurate model knowledge — unlike $H_\infty$/$\mu$-synthesis, it provides no inherent robustness guarantee, motivating robust or adaptive augmentation when significant model uncertainty is present.
- Feedback linearization and robust/adaptive control are frequently combined in practice rather than treated as competing alternatives.

**Related Topics**

- Common Nonlinearities in Robotic Actuators
- Sources of Model Uncertainty
- Computed Torque Control and Inverse Dynamics
- Sliding Mode Control
- Adaptive Control for Parametric Uncertainty
- Zero Dynamics and Minimum-Phase Nonlinear Systems
- Lie Derivatives and Differential Geometric Control Theory