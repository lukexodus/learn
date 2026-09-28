## The Complete PID Control Law

### Overview

The Proportional-Integral-Derivative (PID) control law combines the three fundamental feedback actions — proportional (present error), integral (accumulated past error), and derivative (predicted future error trend) — into a single controller structure. It remains the most widely deployed feedback control algorithm in industrial automation and robotics due to its interpretability, moderate parameter count, and effectiveness across a broad class of plants without requiring an explicit process model.

### Standard (Ideal/Non-Interacting) Form

$$u(t)=K_pe(t)+K_i\int_0^te(\tau)\,d\tau+K_d\frac{de(t)}{dt}$$

with error $e(t)=r(t)-y(t)$. In the Laplace domain:

$$C(s)=K_p+\frac{K_i}{s}+K_ds=\frac{K_ds^2+K_ps+K_i}{s}$$

**Key Points**

- This form has one zero at the origin (the pole from the integrator) and two zeros (generally complex or real, depending on discriminant $K_p^2-4K_dK_i$) contributed by the numerator.
- It is called "non-interacting" because $K_p$, $K_i$, $K_d$ each independently scale their respective term without cross-coupling in this parametrization.

### Time-Constant (Standard/ISA) Form

An equivalent and very common industrial parametrization uses gain and time constants:

$$C(s)=K_p\left(1+\frac{1}{T_is}+T_ds\right)$$

where $T_i=K_p/K_i$ is the **integral (reset) time** and $T_d=K_d/K_p$ is the **derivative time**. This form is favored in process control because $T_i$ and $T_d$ have direct physical/temporal interpretation (e.g., "the controller repeats the proportional action's effect every $T_i$ seconds due to integral action").

### Parallel vs. Series (Interacting) Forms

**Key Points**

- The **parallel form** (shown above) is the modern default in most digital controllers and software libraries — the three terms are computed and summed independently.
- The **series (interacting) form**, historically arising from analog pneumatic/electronic controller implementations, cascades a PI element and a PD element:



  $$C(s)=K_p'\left(1+\frac{1}{T_i's}\right)(1+T_d's)$$

  Here, changing $T_d'$ slightly affects the effective integral action and vice versa (interaction), unlike the parallel form.
- Conversion formulas exist between series and parallel parameters, but they are only valid when the series form's discriminant condition allows real-valued equivalent parallel gains [Inference — exact convertibility depends on the specific $T_i'$, $T_d'$ ratio and is not guaranteed for all parameter choices].
- Nearly all modern embedded and software PID implementations (robotics middleware, motor drives, PLCs) use the parallel form; the series form persists mainly in legacy process-control literature and older analog hardware documentation.

### Closed-Loop Characteristic Equation

For a plant $G(s)$ under unity feedback with PID control $C(s)$, the closed-loop characteristic equation is:

$$1+C(s)G(s)=0$$

Multiplying through by $s$ (from the $C(s)$ denominator) and the plant's own denominator gives a polynomial whose root locations determine stability and transient behavior. The three PID gains together shape:

- **$K_p$**: effective stiffness/bandwidth (dominant pole placement)
- **$K_i$**: eliminates steady-state error, but adds low-frequency phase lag
- **$K_d$**: adds damping via high-frequency phase lead, but requires filtering (see Derivative Control and Damping Improvement)

### Worked Example: Second-Order Plant Under Full PID

Using the same plant as before, $G(s)=\frac{1}{ms^2+bs+k}$:

**Example**

With PID control, the closed-loop characteristic polynomial becomes third-order (due to the added integrator pole):

$$ms^3+(b+K_d)s^2+(k+K_p)s+K_i=0$$

**Output**: Unlike the pure-PD case (second-order, always stabilizable for positive gains with a stable plant), this third-order system's stability must be checked explicitly — e.g., via the **Routh-Hurwitz criterion**. For this polynomial, stability requires all coefficients positive **and** the Routh-Hurwitz condition:

$$(b+K_d)(k+K_p)>mK_i$$

This shows explicitly that **excessive integral gain $K_i$ relative to the proportional/derivative-shaped stiffness and damping can destabilize an otherwise well-tuned PD design** — a concrete illustration of the integral term's stability cost discussed in Integral Control and Elimination of Steady-State Error.

```mermaid
flowchart TD
    A["Reference r(t)"] --> B["Error e(t) = r(t) - y(t)"]
    B --> C["Proportional: Kp * e(t)"]
    B --> D["Integral: Ki * integral of e dtau"]
    B --> E["Derivative (on measurement): -Kd * dy/dt"]
    C --> F["Sum u(t) = P + I + D"]
    D --> F
    E --> F
    F --> G{"Actuator saturation check"}
    G -->|"Saturated"| H["Anti-windup logic"]
    G -->|"Not saturated"| I["Plant G(s)"]
    H --> I
    I --> J["Output y(t)"]
    J --> B
```

### Frequency-Domain Interpretation

**Key Points**

- At **low frequency**, PID behaves like an integrator dominant term: $C(j\omega)\approx K_i/(j\omega)$, giving high loop gain for steady-state error elimination.
- At **mid frequency** (near crossover), the proportional term dominates, setting the effective loop gain and crossover frequency.
- At **high frequency**, the (filtered) derivative term dominates, adding phase lead to boost phase margin at crossover — provided the derivative filter cutoff is placed appropriately above crossover but below the noise-dominated frequency range.
- This structure is why PID is sometimes described as a simplified **lag-lead compensator**: the integral term acts as a lag element (improving low-frequency accuracy) and the derivative term acts as a lead element (improving high-frequency phase/stability).

### Tuning Overview (Summary Only)

| Gain | Increasing it tends to... | Primary risk of excess |
| --- | --- | --- |
| $K_p$ | Speed up response, reduce (not eliminate) offset | Reduced stability margin, overshoot |
| $K_i$ | Eliminate steady-state error faster | Increased low-frequency phase lag, oscillatory overshoot, windup |
| $K_d$ | Increase damping, reduce overshoot | Noise amplification, actuator chatter |

[Inference] These are general tendencies; actual closed-loop behavior for any specific gain change depends on the full plant dynamics and the operating point, and is not guaranteed to be monotonic across the entire gain range for all plants.

### Practical Implementation Details

**Key Points**

- **Derivative on measurement** ($-K_d\,dy/dt$) rather than on error is standard to avoid setpoint kick (see Derivative Control and Damping Improvement).
- **Anti-windup** (clamping or back-calculation) is standard to prevent integral term runaway under actuator saturation (see Integral Control and Elimination of Steady-State Error).
- **Setpoint weighting** is a common refinement: apply the proportional term to a weighted combination $b\cdot r(t)-y(t)$ (with $0\leq b\leq1$) rather than the raw error, reducing proportional-term overshoot on setpoint changes while preserving full-error integral action for disturbance rejection.
- **Bumpless transfer**: when switching between manual and automatic control modes, or when re-tuning gains online, the integral term must be initialized/adjusted to avoid a discontinuous jump in control output.

### Discrete-Time Implementation

A common **incremental (velocity) form**, avoiding integral windup bookkeeping and directly suited to actuators expecting incremental commands, is:

$$\Delta u_k=K_p(e_k-e_{k-1})+K_iT_se_k+\frac{K_d}{T_s}(e_k-2e_{k-1}+e_{k-2})$$



$$u_k=u_{k-1}+\Delta u_k$$

This form has the practical advantage that actuator saturation naturally limits $\Delta u_k$ without requiring separate anti-windup logic in some implementations [Unverified — anti-windup behavior of the incremental form still requires explicit handling in most practical implementations when saturation is severe or prolonged, and is not a complete substitute for dedicated anti-windup logic].

### Practical Considerations for Robotics

**Key Points**

- PID remains the default choice for the majority of single-axis robotic joint control loops (position, velocity, torque/current) due to its low computational cost and well-understood tuning behavior.
- For coupled multi-axis systems (e.g., manipulator arms with significant dynamic coupling between joints), independent per-joint PID loops are a common baseline but can be dynamically insufficient at high speed/acceleration — motivating model-based augmentation (feedforward, computed-torque control) layered on top of PID feedback.
- Discretization sample rate $T_s$ must be chosen small relative to the closed-loop bandwidth (a common guideline is $T_s\leq\frac{1}{10}$ of the closed-loop time constant) to avoid discretization-induced instability or performance degradation [Inference — this is a widely used rule of thumb, not a strict mathematical requirement, and appropriate margins vary by application].

**Conclusion**: The complete PID law synthesizes the complementary strengths of its three terms — offset elimination (I), responsiveness (P), and damping (D) — into a single, tunable structure, at the cost of introducing genuine three-way tuning tradeoffs and several well-known practical pitfalls (windup, derivative kick, noise sensitivity) that must be explicitly engineered around in any real implementation.

**Related Topics**

- PID Tuning Methods: Ziegler-Nichols, Cohen-Coon, and Relay Feedback
- Anti-Windup Architectures in Depth
- Setpoint Weighting and Two-Degree-of-Freedom PID Structures
- Cascade Control Architectures for Robotic Actuators
- Feedforward and Computed-Torque Control Augmenting PID
- Discrete-Time Controller Design and Sample-Rate Selection