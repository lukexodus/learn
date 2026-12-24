## Integral Control and Elimination of Steady-State Error

### Overview

Integral control augments proportional action by accumulating error over time, producing a control signal that continues to grow as long as any nonzero error persists. This accumulation is precisely what allows integral action to drive steady-state error to zero for constant (step-type) references and disturbances — a limitation that pure proportional control (see Proportional Control and Its Limitations) cannot resolve for finite gain.

### Mathematical Formulation

The integral control law is:

$$u(t)=K_i\int_0^te(\tau)\,d\tau$$

where $K_i$ is the integral gain and $e(t)=r(t)-y(t)$ is the tracking error. In the Laplace domain:

$$C(s)=\frac{K_i}{s}$$

Combined with proportional action, the standard **PI controller** is:

$$u(t)=K_pe(t)+K_i\int_0^te(\tau)\,d\tau \quad\Longleftrightarrow\quad C(s)=K_p+\frac{K_i}{s}=K_p\frac{s+K_i/K_p}{s}$$

The term $K_i/K_p$ defines the controller's zero location, often written as $1/T_i$ where $T_i$ is the **integral (reset) time**.

### Why Integral Action Eliminates Steady-State Error

**Key Points**

- The term $\frac{K_i}{s}$ introduces a pole at the origin ($s=0$) into the open-loop transfer function, making the loop **Type 1** (or higher) regardless of the plant's own type.
- By the **Final Value Theorem**, for a stable closed-loop system, steady-state error to a step reference is:



  $$e_{ss}=\lim_{s\to0}sE(s)=\lim_{s\to0}\frac{s\cdot R(s)}{1+C(s)G(s)}$$
- With $C(s)=K_p+K_i/s$, as $s\to0$, $C(s)\to\infty$ (due to the $1/s$ term), forcing $e_{ss}\to0$ for a step reference — **provided the closed-loop system remains stable**.
- This holds regardless of the plant's own type or DC gain, which is the essential advantage integral action provides over proportional-only control.

### Worked Example: First-Order Plant with Constant Disturbance

Consider the same first-order plant used previously, $G(s)=\frac{1}{\tau s+1}$, but now with a constant load disturbance $d$ entering at the plant input (e.g., gravitational torque bias on a robot joint, or steady friction).

**Example**

Under proportional-only control, steady-state error to this disturbance is $e_{ss}=\frac{d}{1+K_p}$ — nonzero for any finite $K_p$.

Under PI control, the closed-loop error transfer function from disturbance to error becomes:

$$E(s)=\frac{-G(s)}{1+C(s)G(s)}D(s)$$

Evaluating the final value theorem with $D(s)=d/s$ (a step disturbance) and $C(s)=K_p+K_i/s$:

$$e_{ss}=\lim_{s\to0}s\cdot\frac{-G(s)}{1+C(s)G(s)}\cdot\frac{d}{s}=\lim_{s\to0}\frac{-G(s)d}{1+C(s)G(s)}$$

Since $C(s)\to\infty$ as $s\to0$, the denominator dominates and $e_{ss}\to0$.

**Output**: PI control drives both step-reference tracking error and constant-disturbance-induced error to zero — a substantial practical benefit for robotic joints subject to gravity loading or steady friction, and for process control loops subject to constant load disturbances.

### Steady-State Error Table by System Type and Input

| Controller | Plant Type | Step Reference $e_{ss}$ | Ramp Reference $e_{ss}$ |
| --- | --- | --- | --- |
| P only | Type 0 | $\frac{1}{1+K_p}$ (nonzero) | Infinite |
| P only | Type 1 | 0 | Nonzero, finite |
| PI | Type 0 or higher | 0 | Nonzero, finite (Type 1 effective) |
| PI | Type 1 or higher | 0 | 0 |

**Key Points**

- Each additional pure integrator in the *loop* (whether from the controller or the plant) raises the system's effective Type by one, eliminating steady-state error to one additional polynomial order of reference input (step → ramp → parabola, etc.).
- This is the general **Internal Model Principle** intuition: to track or reject a given reference/disturbance class with zero steady-state error, the loop must contain a model of that signal's generating dynamics (a pure integrator models a step/constant-bias generator).

### The Cost of Integral Action: Stability and Dynamic Tradeoffs

**Key Points**

- The integrator contributes a constant $-90°$ phase lag at all frequencies, which reduces phase margin compared to a proportional-only design at the same crossover frequency — this directly couples to Stability Margins from Frequency Response.
- Excessive integral gain $K_i$ can cause slow oscillatory overshoot ("integrator windup" transient ringing) even when the proportional term alone would be well-damped.
- The integral **time constant** $T_i=K_p/K_i$ governs how aggressively past error is "forgotten" versus accumulated; smaller $T_i$ (larger $K_i$ relative to $K_p$) means faster error correction but greater risk of destabilizing phase lag near crossover.

### Integrator Windup

A critical practical limitation: when the actuator saturates (e.g., a motor driver hits its voltage/current limit, or a valve fully opens), the integral term continues accumulating error as if the actuator were still responsive. This causes the integral term to grow far beyond what is needed, producing large overshoot and sluggish recovery once the error reverses sign — the accumulated integral must "unwind" before the controller output re-enters the actuator's linear range.

**Key Points**

- This is one of the most common real-world PI/PID implementation defects, particularly acute in robotics with hard actuator torque/current limits.
- Standard mitigations include:
  - **Clamping (conditional integration)**: freeze integral accumulation whenever the actuator is saturated and the error would drive it further into saturation.
  - **Back-calculation**: feed back the difference between the saturated and unsaturated controller output through a gain to actively "unwind" the integral term.
  - **Integral limiting**: clip the integral term itself to a fixed bound, independent of actuator state.

```mermaid
flowchart TD
    A["Reference r(t)"] --> B["Error e(t) = r(t) - y(t)"]
    B --> C["Proportional term: Kp * e(t)"]
    B --> D["Integral term: Ki * integral of e(tau) dtau"]
    C --> E["Sum: u(t) = P + I"]
    D --> E
    E --> F{"Actuator saturated?"}
    F -->|"No"| G["Plant G(s)"]
    F -->|"Yes, integral still accumulating"| H["Anti-windup: clamp or back-calculate"]
    H --> G
    G --> I["Output y(t)"]
    I --> B
```

### Discrete-Time Implementation Note

In digital control systems (the standard implementation context for robotics and embedded automation), the continuous integral is approximated numerically, most commonly via the **trapezoidal** or **rectangular (Euler)** rule:

$$I_k=I_{k-1}+K_i\,e_k\,T_s$$

where $T_s$ is the sampling period. This recursive (incremental) form is preferred in embedded implementations because it avoids storing the full error history and naturally supports anti-windup clamping by simply limiting the update to $I_k$ [Inference — implementation details such as exact anti-windup logic and numerical integration scheme vary by platform and are not standardized across control libraries].

### Practical Considerations for Robotics

**Key Points**

- Integral action is essential wherever a **constant bias** must be rejected: gravity compensation residuals, static friction (stiction) offsets, sensor zero-offset drift.
- For **fast** robotic servo loops (e.g., current/torque loops in motor control operating at kHz+ rates), integral time constants must be tuned carefully — over-aggressive $K_i$ is a common source of low-frequency "hunting" oscillation in joint position control.
- Integral action should generally be paired with anti-windup logic in any system where actuator saturation is a realistic operating condition — omitting this is a frequent source of field failures in torque- and velocity-limited robotic actuators.

**Conclusion**: Integral control's defining strength — eliminating steady-state error to constant references and disturbances by raising the system's effective type — comes at the cost of added phase lag (reducing stability margins) and the practical hazard of windup under actuator saturation. It is rarely deployed alone; combined with proportional (PI) and often derivative (PID) action, it forms the standard workhorse controller structure across process control and robotics.

**Next Steps**

- Derivative action and phase lead compensation
- Full PID transfer function, tuning heuristics, and discretization
- Anti-windup architectures in depth (clamping vs. back-calculation vs. observer-based)
- Internal Model Principle and reference/disturbance rejection theory
- Cascade control structures separating fast inner (torque/current) and slow outer (position) loops