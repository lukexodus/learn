## Setpoint Weighting

### Overview

Setpoint weighting is a practical refinement to the standard PID structure that decouples the controller's response to **setpoint changes** from its response to **disturbances and measurement-driven error**. It addresses a specific limitation of the standard PID law: the same error signal $e(t)=r(t)-y(t)$ drives all three terms, forcing a single tuning to simultaneously handle both setpoint tracking and disturbance rejection — objectives that often call for different transient behavior.

### The Underlying Problem

In the standard PID law (see The Complete PID Control Law), all three terms act on the identical error $e(t)=r(t)-y(t)$:

$$u(t)=K_pe(t)+K_i\int e(t)\,dt+K_d\frac{de(t)}{dt}$$

**Key Points**

- A controller tuned for good **disturbance rejection** (responding well to load disturbances entering the plant) may produce excessive overshoot when the **setpoint** itself changes, since the same aggressive proportional response applies to both cases.
- Conversely, a controller tuned to avoid setpoint-change overshoot may be too sluggish in rejecting load disturbances.
- Derivative-on-measurement (see Derivative Kick and Filtering the Derivative Term) already addresses this specifically for the derivative term by removing $r(t)$'s derivative from the calculation entirely. Setpoint weighting extends a similar, more graduated idea to the proportional (and optionally integral) term.

### Setpoint-Weighted PID Structure

Setpoint weighting introduces separate weighting factors $b$ (for the proportional term) and $c$ (for the derivative term, though $c=0$ — i.e., full derivative-on-measurement — is by far the most common choice) applied to the setpoint within each term's error calculation:

$$u(t)=K_p\left(br(t)-y(t)\right)+K_i\int_0^t\left(r(\tau)-y(\tau)\right)d\tau+K_d\frac{d}{dt}\left(cr(t)-y(t)\right)$$

**Key Points**

- The **integral term always uses the full, unweighted error** $e(t)=r(t)-y(t)$ — this is essential to preserve zero steady-state error (see Integral Control and Elimination of Steady-State Error); weighting the integral term's setpoint input would reintroduce steady-state offset.
- $b$ ranges typically from 0 to 1: $b=1$ recovers standard proportional action on the full error (maximum setpoint responsiveness); $b=0$ means the proportional term responds only to $-y(t)$ (ignoring the setpoint entirely in the P-term, similar in spirit to proportional-on-measurement), producing a much gentler, less aggressive response to setpoint changes while retaining full disturbance-rejection responsiveness.
- $c$ almost universally set to 0 in practice, since this is exactly the derivative-on-measurement modification already established as standard practice — the setpoint-weighting framework simply generalizes and formalizes that specific choice within a broader parametrization.

### Two-Degree-of-Freedom (2DOF) Control Interpretation

**Key Points**

- Setpoint weighting is one instance of a broader class called **two-degree-of-freedom (2DOF) control structures**, which use separate transfer functions/paths for setpoint tracking versus disturbance rejection, rather than forcing a single feedback law to handle both.
- The core insight: a standard single-degree-of-freedom PID controller has only $K_p$, $K_i$, $K_d$ to simultaneously shape both the disturbance-rejection transfer function ($y$ in response to a disturbance) and the setpoint-tracking transfer function ($y$ in response to $r$) — these two transfer functions are mathematically coupled through the same feedback gains in the standard structure.
- Setpoint weighting decouples them partially: the disturbance-rejection behavior (governed by the closed-loop poles, which depend on $K_p$, $K_i$, $K_d$ as usual) remains unchanged by $b$ and $c$, while the setpoint-tracking behavior can be independently shaped by adjusting $b$ (and $c$) without altering the closed-loop pole locations or disturbance-rejection performance.

### Worked Example: Effect on Step Response

Consider a well-damped closed loop tuned primarily for good disturbance rejection, exhibiting some overshoot when tracking a setpoint step due to the proportional term's full-strength reaction to the initial large error.

**Example**

With $b=1$ (standard PID): a setpoint step immediately produces a large proportional-term contribution $K_p\times(r_{new}-y_{old})$, driving an aggressive initial control effort and often overshoot.

With $b=0.5$: the proportional term's response to the same setpoint step is halved in its setpoint-driven component — $K_p(0.5r_{new}-y_{old})$ instead of $K_p(r_{new}-y_{old})$ — producing a gentler initial push while the integral term (still using full error) continues driving the output to the correct final setpoint over time.

**Output**: The disturbance-rejection dynamics (how the loop responds to a load disturbance while holding a fixed setpoint) are **unchanged** between these two cases, since $K_p$, $K_i$, $K_d$ themselves are unchanged — only the setpoint-tracking transient is softened. This is precisely the decoupling setpoint weighting is designed to provide.

```mermaid
flowchart TD
    A["Setpoint r(t)"] --> B["Proportional path: Kp*(b*r - y)"]
    A --> C["Integral path: Ki * integral of (r - y)"]
    A --> D["Derivative path: Kd * d/dt(c*r - y), typically c=0"]
    E["Measurement y(t)"] --> B
    E --> C
    E --> D
    B --> F["Sum: u(t) = P + I + D"]
    C --> F
    D --> F
    F --> G["Plant"]
    G --> E
    F --> H["Disturbance rejection dynamics: governed by Kp, Ki, Kd (unaffected by b, c)"]
    F --> I["Setpoint tracking dynamics: shaped independently by b, c"]
```

### Choosing Setpoint Weighting Values

**Key Points**

- $b=1$ (standard, no weighting) is appropriate when setpoint changes are infrequent or when fast, aggressive setpoint tracking is explicitly desired despite some overshoot.
- $b$ in the range 0 to 1 (commonly 0 to 0.5 in practice) softens setpoint-change transients while preserving disturbance-rejection performance — appropriate for applications with frequent setpoint changes where overshoot on each change is undesirable, but disturbance rejection must remain robust.
- $c=0$ (derivative-on-measurement) is the near-universal default; nonzero $c$ is rarely used in standard practice since it reintroduces at least partial derivative-kick sensitivity, defeating much of the purpose of the derivative-filtering discussion in Derivative Kick and Filtering the Derivative Term [Inference — the rarity of nonzero c in standard practice is a general characterization from the process control and robotics tuning literature, not a strict rule, and some specialized applications may still employ small nonzero c values].
- The specific optimal $b$ value for a given application is typically determined empirically (adjusting and observing setpoint-response overshoot) rather than from a closed-form formula, since it depends on the balance between setpoint-tracking crispness and gentleness desired for the specific application.

### Relationship to Feedforward Control

**Key Points**

- Setpoint weighting is a simpler, more limited alternative to full **feedforward control**, which uses an explicit model of the desired reference trajectory to compute an anticipatory control contribution added directly to the feedback PID output, rather than merely reshaping how the feedback terms respond to the setpoint.
- Feedforward, where a sufficiently accurate plant/trajectory model is available (common in robotic trajectory tracking, e.g., computed-torque control), generally provides more precise, model-informed setpoint tracking than setpoint weighting's simpler linear blending — but requires the additional modeling effort that setpoint weighting avoids.
- Setpoint weighting can be viewed as a lightweight, model-free approximation to some of feedforward's benefits, useful when a full dynamic model is unavailable or when the added implementation complexity of feedforward is not justified for the application.

### Practical Implementation Notes

**Key Points**

- Implementing setpoint weighting requires only a small modification to the standard discrete-time PID computation (see Discrete-Time PID Implementation): computing the proportional term from $(b\cdot r_k-y_k)$ instead of $(r_k-y_k)$, while leaving the integral term's error calculation unchanged.
- Because the integral term still uses full error, steady-state accuracy is entirely unaffected by the choice of $b$ — this is an important point to verify when implementing or debugging setpoint weighting, since an implementation error that also weights the integral term's setpoint input would introduce unintended steady-state offset.
- Many industrial and commercial PID controller/library implementations expose $b$ (and sometimes $c$) as configurable parameters, often under names like "setpoint weight," "proportional weighting factor," or similar — checking the specific controller's documentation for its exact parametrization and default value is advisable rather than assuming a specific convention [Unverified — exact parameter naming and default values vary across different vendors' PID implementations].

### Practical Considerations for Robotics

**Key Points**

- Setpoint weighting is particularly useful in robotic **trajectory tracking** applications where the reference position changes frequently (e.g., following a series of waypoints or a continuously updating trajectory) — reducing $b$ can smooth the response to each incremental reference update without sacrificing the controller's ability to reject unexpected disturbances (contact forces, payload changes) with full proportional strength.
- In applications combined with explicit feedforward (e.g., computed-torque control for a robotic manipulator, where feedforward already handles the bulk of trajectory-following effort), setpoint weighting on the feedback PID term becomes less critical, since the feedforward path already anticipates the desired motion and the feedback term's role shifts primarily toward disturbance/error correction.
- Behavior of setpoint weighting under large, infrequent setpoint jumps (as opposed to smooth, frequent trajectory updates) may warrant different $b$ tuning than for continuous trajectory tracking, since the appropriate balance between responsiveness and smoothness can differ across these two operating regimes [Inference — this distinction follows from setpoint weighting's general design purpose rather than being a formally established rule, and specific tuning remains application-dependent].

**Conclusion**: Setpoint weighting provides a lightweight, easily implemented mechanism for decoupling a PID controller's setpoint-tracking behavior from its disturbance-rejection behavior, addressing a real limitation of the standard single-error-signal PID structure without requiring the additional modeling effort of full feedforward control. Combined with the already-standard derivative-on-measurement practice (its $c=0$ special case), it represents one of the most practically valuable refinements available for improving perceived controller behavior across varying operational scenarios, at very low implementation cost.

**Related Topics**

- Derivative Kick and Filtering the Derivative Term (the $c=0$ Special Case)
- Two-Degree-of-Freedom (2DOF) Control Structures
- Feedforward and Computed-Torque Control for Trajectory Tracking
- Discrete-Time PID Implementation and Parametrization
- Cascade Control Architectures and Reference Trajectory Shaping