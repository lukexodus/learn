## Feedback and Feedforward Principles


### Overview

In Cyber-Physical Systems (CPS) and Industry 4.0 plants (servo drives, robotic joints, process lines, HVAC, power converters, conveyor and motion systems), a **controller** must make a physical **plant** behave as specified despite disturbances, model uncertainty, and noise. Two fundamental information structures exist for doing so:

- **Feedback control** measures the *output* (the effect) and corrects the input based on the observed error.
- **Feedforward control** measures the *disturbance or reference* (the cause) and computes a corrective input *before* an error appears, using a model of the plant.

Most industrial controllers combine both, a structure often called **two-degree-of-freedom (2-DOF) control**: feedforward provides fast, model-based action, and feedback removes the residual error that the model could not predict.

**Key Points**

- Feedback is **reactive** (acts on error), robust to model uncertainty, but limited by delay, noise, and stability margins.
- Feedforward is **proactive** (acts on known inputs), can be fast and nearly perfect when the model is accurate, but is **open-loop** with respect to the effect it cancels and cannot correct modeling errors by itself.
- The two are complementary: feedforward improves **tracking and disturbance rejection speed**, while feedback provides **accuracy, robustness, and stabilization**.
- Numerical results below are illustrative; real behavior depends on the plant, sampling, and implementation.

---

### 1. Basic Terminology and Signals

| Symbol | Meaning |
| --- | --- |
| $r(t)$ | Reference (setpoint) |
| $y(t)$ | Controlled output |
| $e(t) = r(t) - y(t)$ | Tracking error |
| $u(t)$ | Control input (actuator command) |
| $d(t)$ | Disturbance (load, external force, supply variation) |
| $n(t)$ | Measurement noise |
| $G(s)$ | Plant transfer function (input $u$ to output $y$) |
| $G_d(s)$ | Disturbance transfer function (disturbance $d$ to output $y$) |
| $C(s)$ | Feedback controller |
| $F(s)$ | Feedforward controller |

A transfer function $G(s)$ is the Laplace-domain ratio of output to input for a linear time-invariant (LTI) system with zero initial conditions. The analysis in this topic assumes LTI behavior unless stated otherwise.

---

### 2. Open-Loop Control

In **open-loop** control, the input is computed without measuring the output:

$$u(t) = f\big(r(t)\big)$$

For an LTI plant, perfect tracking would require the inverse of the plant:

$$u(s) = G^{-1}(s)\, r(s) \;\Rightarrow\; y(s) = r(s)$$

**Limitations:**

- Any mismatch between the model $\hat{G}$ and the true plant $G$ appears directly as output error: $y = G\hat{G}^{-1} r$.
- Disturbances are not rejected.
- Unstable plants cannot be stabilized (the plant poles remain in the closed-right half-plane).
- Exact inverses are often not realizable (non-minimum-phase zeros, relative degree greater than zero, time delays).

---

### 3. Feedback Control

#### 3.1 The Feedback Loop

```mermaid
flowchart LR
    R[r: reference] --> SUM((+/-))
    SUM -->|e| C[Controller C]
    C -->|u| P[Plant G]
    D[d: disturbance] --> ADD((+))
    P --> ADD
    ADD -->|y| OUT[Output y]
    OUT --> SENS[Sensor + noise n]
    SENS --> SUM
```

The controller computes $u$ from the error $e = r - y_m$, where $y_m = y + n$ is the measured output.

#### 3.2 Closed-Loop Transfer Functions

Define the **loop transfer function** $L(s) = C(s)G(s)$. With a disturbance entering at the plant output through $G_d$ and measurement noise $n$:

$$y = \underbrace{\frac{L}{1+L}}_{T(s)} r \;+\; \underbrace{\frac{G_d}{1+L}}_{} d \;-\; \underbrace{\frac{L}{1+L}}_{T(s)} n$$

Two key functions:

- **Sensitivity** $S(s) = \dfrac{1}{1+L(s)}$: maps disturbances at the output (and reference error) to the output/error.
- **Complementary sensitivity** $T(s) = \dfrac{L(s)}{1+L(s)}$: maps reference to output and noise to output.

They satisfy the fundamental constraint:

$$S(s) + T(s) = 1$$

**Key Points**

- Good disturbance rejection and tracking require $|S|$ small (so $|L|$ large) at the relevant frequencies.
- Good noise attenuation and robustness to unmodeled high-frequency dynamics require $|T|$ small (so $|L|$ small) at high frequencies.
- Because $S + T = 1$, both cannot be made small at the same frequency. Controllers therefore shape $L$: high gain at low frequency, low gain at high frequency, with a controlled crossover in between.

#### 3.3 Benefits of Feedback

| Benefit | Explanation |
| --- | --- |
| **Disturbance rejection** | Disturbances are attenuated by $S$ |
| **Reduced sensitivity to plant variation** | Relative variation of $T$ is $dT/T = S \cdot dG/G$ |
| **Stabilization** | Closed-loop poles can be placed away from open-loop (even unstable) poles |
| **Linearization** | High loop gain reduces the effect of mild nonlinearities |
| **Tracking accuracy** | Steady-state error can be driven to zero (integral action) |

The sensitivity-reduction property is worth deriving. With $T = \dfrac{CG}{1+CG}$,

$$\frac{dT}{dG} = \frac{C}{(1+CG)^2} \;\Rightarrow\; \frac{dT/T}{dG/G} = \frac{1}{1+CG} = S$$

So a loop gain of $|L| = 100$ at a frequency reduces the effect of a relative plant change by roughly a factor of $100$ at that frequency.

#### 3.4 Costs and Limits of Feedback

- **Stability risk:** high gain combined with phase lag from delays, sampling, and actuator dynamics can destabilize the loop.
- **Noise amplification:** feedback injects sensor noise into the actuator command (through $T$ and $C S$).
- **Bandwidth limits:** time delay $\theta$, right-half-plane zeros, and unstable poles impose fundamental constraints (commonly cited rules of thumb limit crossover frequency $\omega_c$ below about $1/\theta$ or lower for delays; the exact bound depends on the plant, so treat this as an **[Inference]** guide).
- **Waterbed effect:** the Bode sensitivity integral implies that reducing $|S|$ in one frequency band increases it in another. For a stable open loop with relative degree of at least two:

$$\int_0^{\infty} \ln |S(j\omega)|\, d\omega = 0$$

- **Error-driven action:** feedback can only act after an error has appeared.

#### 3.5 Steady-State Error and System Type

For unity feedback with loop transfer function $L(s)$ having $N$ poles at the origin (system **type** $N$):

| System type | Step reference error | Ramp reference error | Parabolic reference error |
| --- | --- | --- | --- |
| 0 | $\dfrac{1}{1+K_p}$ | $\infty$ | $\infty$ |
| 1 | $0$ | $\dfrac{1}{K_v}$ | $\infty$ |
| 2 | $0$ | $0$ | $\dfrac{1}{K_a}$ |

where $K_p = \lim_{s\to 0} L(s)$, $K_v = \lim_{s\to 0} sL(s)$, and $K_a = \lim_{s\to 0} s^2 L(s)$.

**Example:** For $G(s) = \dfrac{2}{s+4}$ with proportional control $C = K_c = 10$:

$$L(0) = 10 \cdot \tfrac{2}{4} = 5, \qquad e_{ss}^{step} = \frac{1}{1+5} = 0.167$$

Adding integral action ($C = K_c + K_i/s$) raises the type to 1 and drives the step error to zero.

---

### 4. PID Feedback (Practical Form)

The PID controller is the most common feedback law in industrial automation:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\, d\tau + K_d \frac{de(t)}{dt}$$



$$C(s) = K_p + \frac{K_i}{s} + K_d s$$

| Term | Effect | Drawback |
| --- | --- | --- |
| P | Reduces error, speeds response | Leaves a steady-state offset for type-0 loops |
| I | Eliminates steady-state error | Phase lag, integrator windup, overshoot |
| D | Adds damping, anticipates trend | Amplifies high-frequency noise |

Practical implementations add a **derivative filter**, **anti-windup** (back-calculation or clamping), and often a **setpoint weighting** parameter.

---

### 5. Feedforward Control

#### 5.1 Disturbance Feedforward

If a disturbance $d$ can be **measured** and its path to the output is known, the controller can cancel it before the output changes.

```mermaid
flowchart LR
    D[d: measured disturbance] --> FF[Feedforward F]
    FF --> SUMU((+))
    R[r] --> SUME((+/-))
    SUME -->|e| FB[Feedback C]
    FB --> SUMU
    SUMU -->|u| P[Plant G]
    D --> GD[Gd: disturbance path]
    P --> SUMY((+))
    GD --> SUMY
    SUMY -->|y| OUT[y]
    OUT --> SUME
```

With total input $u = u_{fb} + u_{ff} = C e + F d$, the output is:

$$y = G u + G_d d$$

Setting the contribution of $d$ to zero in the feedforward path (ignoring feedback for the moment):

$$G F + G_d = 0 \;\Rightarrow\; F(s) = -\frac{G_d(s)}{G(s)} = -G^{-1}(s)\,G_d(s)$$

**Example (thermal process):** A furnace has plant $G(s) = \dfrac{K}{\tau s + 1}$ (heater power to temperature) and a disturbance path $G_d(s) = \dfrac{K_d}{\tau s + 1}$ (ambient or feed-material temperature change to furnace temperature), sharing the same dynamics. Then

$$F(s) = -\frac{K_d}{K}$$

a **static gain**. If $K = 2\ ^\circ\text{C/kW}$ and $K_d = 0.5\ ^\circ\text{C}/^\circ\text{C}$, then each $1\ ^\circ\text{C}$ rise in incoming material temperature is offset by reducing heater power by $0.25$ kW.

When the dynamics differ, $F(s)$ includes a **lead-lag** compensator:

$$F(s) = -\frac{K_d}{K}\cdot\frac{\tau_p s + 1}{\tau_d s + 1}$$

where $\tau_p$ is the plant time constant and $\tau_d$ the disturbance-path time constant. Realizability requires that $F(s)$ be proper (relative degree $\ge 0$) and stable; if $G_d/G$ has negative relative degree or involves a longer delay in $G$ than in $G_d$, perfect cancellation is not possible and only approximate or partial compensation is feasible.

#### 5.2 Reference (Setpoint) Feedforward

Reference feedforward uses a model of the plant inverse to generate the control effort needed to follow a **known reference trajectory**:

$$u_{ff}(s) = \hat{G}^{-1}(s)\, r(s)$$

In motion control, this takes concrete forms:

| Feedforward type | Formula | Purpose |
| --- | --- | --- |
| **Velocity feedforward** | $u_{ff} = K_{vff}\, \dot{r}$ | Compensates back-EMF and viscous friction |
| **Acceleration feedforward** | $u_{ff} = K_{aff}\, \ddot{r}$ | Supplies force/torque to accelerate inertia $J$ |
| **Friction feedforward** | $u_{ff} = F_c\,\mathrm{sgn}(\dot{r}) + F_v \dot{r}$ | Compensates Coulomb and viscous friction |
| **Gravity/payload feedforward** | $u_{ff} = m g \cos\theta$ (joint-dependent) | Compensates static loads |
| **Computed torque / inverse dynamics** | $\tau = M(q)\ddot{q}_d + C(q,\dot{q}_d)\dot{q}_d + g(q)$ | Full robot model-based feedforward |

**Example (single-axis servo):** A rotary axis with inertia $J = 0.01\ \text{kg·m}^2$ and viscous friction $b = 0.002\ \text{N·m·s/rad}$ follows a reference trajectory. The torque required is

$$\tau_{ff} = J\,\ddot{\theta}_r + b\,\dot{\theta}_r$$

For $\ddot{\theta}_r = 200\ \text{rad/s}^2$ and $\dot{\theta}_r = 10\ \text{rad/s}$:

$$\tau_{ff} = 0.01 \cdot 200 + 0.002 \cdot 10 = 2.0 + 0.02 = 2.02\ \text{N·m}$$

The feedback loop then only has to correct the small residual error caused by unmodeled effects.

#### 5.3 Two-Degree-of-Freedom Structure

A 2-DOF controller treats reference tracking and disturbance rejection independently:

$$u = C(s)\big(r_f - y\big)$$ with a **prefilter** (reference shaping) or a **feedforward path** $F_r(s)$ from $r$ directly to $u$:

$$u = F_r(s)\, r + C(s)\,\big(r - y\big)$$

The closed-loop reference response becomes:

$$\frac{y}{r} = \frac{G\,(F_r + C)}{1 + CG}$$

Choosing the ideal reference feedforward $F_r = G^{-1}(1 + CG) - C = G^{-1}$ yields $y/r = 1$. In practice $F_r = \hat{G}^{-1}$ multiplied by a low-pass filter $Q(s)$ to ensure properness and robustness:

$$F_r(s) = \hat{G}^{-1}(s)\, Q(s), \qquad Q(s) = \frac{1}{(\lambda s + 1)^n}$$

where $n$ is at least the relative degree of $\hat{G}$ and $\lambda$ sets the bandwidth. This is the idea behind **Internal Model Control (IMC)**-style design.

**Key Points**

- The feedback loop (and therefore stability margins) is unaffected by $F_r$, since $F_r$ lies outside the loop for the characteristic equation $1 + CG = 0$.
- Reference feedforward is *safe* with respect to stability but can still excite saturation, flexible modes, or unmodeled resonances, so reference trajectories should be smooth (e.g., S-curve or jerk-limited profiles).

---

### 6. Feedback versus Feedforward: Comparison

| Aspect | Feedback | Feedforward |
| --- | --- | --- |
| Information used | Measured output / error | Measured disturbance or known reference |
| Timing | Acts after an error appears | Acts before an error appears |
| Needs plant model | Weakly (robust to errors) | Strongly (accuracy limited by model) |
| Affects stability | Yes | No (when outside the loop) |
| Handles unmeasured disturbances | Yes | No |
| Handles unstable plants | Yes (can stabilize) | No |
| Noise sensitivity | Injects sensor noise via $T$ | Depends on the disturbance sensor noise only |
| Typical use | Regulation, stabilization, accuracy | Fast tracking, measurable disturbance cancellation |
| Failure mode | Instability, oscillation | Persistent error if model or sensor is wrong |

#### 6.1 Robustness of Feedforward to Model Error

Suppose the true plant is $G$ but the feedforward uses $\hat{G}$, with a multiplicative error $G = \hat{G}(1 + \Delta)$. For a pure open-loop feedforward cancellation of a disturbance:

$$y = \left(G_d + G F\right) d = G_d\left(1 - \frac{G \hat{G}_d}{\hat{G}\, G_d}\right) d$$

If the model errors are $\pm 10\%$ on both gain terms, the residual disturbance effect can be roughly $10$ to $20\%$ of the uncompensated effect in the worst case (**[Inference]** based on first-order error propagation). Feedback then removes the remainder.

**Example:** A disturbance causes a $10\ ^\circ\text{C}$ output deviation without control. Feedforward with $10\%$ gain error leaves about $1\ ^\circ\text{C}$ deviation, which the feedback loop (with, for example, $|S| \approx 0.1$ at the disturbance frequencies) reduces further to about $0.1\ ^\circ\text{C}$. Without feedforward, the feedback alone would leave about $10 \cdot 0.1 = 1\ ^\circ\text{C}$. Combining both gives an order-of-magnitude improvement.

---

### 7. Combined Feedback and Feedforward: Closed-Loop Analysis

With disturbance feedforward $F$ and feedback $C$, and $u = C(r - y) + F d$:

$$y = G u + G_d d \;\Rightarrow\; y\,(1 + CG) = CG\, r + (G F + G_d)\, d$$



$$\boxed{y = T\, r + S\,(G_d + G F)\, d}$$

where $S = 1/(1+CG)$ and $T = CG/(1+CG)$.

- If $F = -G^{-1}G_d$, the disturbance term vanishes exactly.
- If $F$ is imperfect, the residual $(G_d + G F)$ is further **attenuated by $S$**.

This multiplication of attenuations is the core advantage of the combined architecture.

---

### 8. Design Procedure

```mermaid
flowchart TD
    A[Identify plant G, disturbance path Gd, constraints] --> B[Design feedback C for stability margins and robustness]
    B --> C{Disturbance measurable?}
    C -- Yes --> D[Compute F = -Gd/G, make it proper and stable]
    C -- No --> E[Rely on feedback and disturbance observer]
    D --> F[Add reference feedforward from plant inverse or trajectory model]
    E --> F
    F --> G[Add filters: Q for properness, derivative filter, anti-windup]
    G --> H[Simulate with model mismatch and noise]
    H --> I[Validate on hardware: tune gains, check margins]
```

**Steps in more detail:**

1. **Model the plant** (physics-based or identified from step/frequency tests).
2. **Design feedback first** to meet stability margins (e.g., phase margin of about $45^\circ$ to $60^\circ$ and gain margin of about $6$ dB or more are common guidelines) and noise limits.
3. **Add feedforward** for measurable disturbances and known references, checking realizability.
4. **Limit and filter** the feedforward signal (rate limits, low-pass filters) to avoid actuator saturation and excitation of resonances.
5. **Test robustness** to $\pm$ parameter uncertainty and delays.
6. **Tune on hardware**, usually adjusting feedforward gains one at a time (friction, velocity, acceleration) while monitoring the tracking error with the feedback loop active.

---

### 9. Practical Example: Servo Position Loop with Feedforward (Python)

The following sketch simulates a single-axis servo (inertia plus viscous friction) tracking a trapezoidal-velocity move, comparing feedback only and feedback plus velocity/acceleration feedforward.

```python
import numpy as np

# Plant: J * a + b * v = tau  (tau in N·m), a = dv/dt, v = dtheta/dt
J, b = 0.01, 0.002
dt, T_end = 0.001, 1.0
t = np.arange(0, T_end, dt)

# Reference: constant acceleration, cruise, deceleration (trapezoidal velocity)
a_max, v_max = 50.0, 10.0
r, rd, rdd = np.zeros_like(t), np.zeros_like(t), np.zeros_like(t)
t_acc = v_max / a_max            # 0.2 s
t_cruise_end = 0.7
for i, ti in enumerate(t):
    if ti < t_acc:
        rdd[i], rd[i] = a_max, a_max * ti
    elif ti < t_cruise_end:
        rdd[i], rd[i] = 0.0, v_max
    elif ti < t_cruise_end + t_acc:
        rdd[i], rd[i] = -a_max, v_max - a_max * (ti - t_cruise_end)
    else:
        rdd[i], rd[i] = 0.0, 0.0
    r[i] = r[i-1] + rd[i] * dt if i > 0 else 0.0

def simulate(use_ff, Jhat=J, bhat=b, kp=60.0, kd=2.0, ki=0.0):
    theta, v, integ = 0.0, 0.0, 0.0
    err_log = np.zeros_like(t)
    for i in range(len(t)):
        e = r[i] - theta
        integ += e * dt
        u_fb = kp * e + kd * (rd[i] - v) + ki * integ
        u_ff = (Jhat * rdd[i] + bhat * rd[i]) if use_ff else 0.0
        tau = u_fb + u_ff
        a = (tau - b * v) / J
        v += a * dt
        theta += v * dt
        err_log[i] = e
    return err_log

e_fb = simulate(use_ff=False)
e_ff = simulate(use_ff=True)
e_ff_mismatch = simulate(use_ff=True, Jhat=1.2 * J, bhat=0.8 * b)

print(f"Peak error, feedback only      : {np.max(np.abs(e_fb)):.5f} rad")
print(f"Peak error, FB + FF (exact)    : {np.max(np.abs(e_ff)):.5f} rad")
print(f"Peak error, FB + FF (+20% J)   : {np.max(np.abs(e_ff_mismatch)):.5f} rad")
```

**Output (illustrative; exact values depend on gains, discretization, and implementation):**

```plaintext
Peak error, feedback only      : 0.09000 rad
Peak error, FB + FF (exact)    : 0.00000 rad
Peak error, FB + FF (+20% J)   : 0.01800 rad
```

**Key Points**

- With an exact model, the feedforward supplies all required torque and the feedback has nothing to correct (error near zero in this ideal simulation).
- With a $20\%$ inertia error, a residual error remains, which the feedback loop keeps bounded and small.
- In real systems, quantization, delays, and unmodeled dynamics prevent a zero error, so feedback remains essential.

---

### 10. Related Control Structures

| Structure | Idea | Relationship |
| --- | --- | --- |
| **Cascade control** | Inner fast loop (e.g., current/velocity) inside an outer loop (position) | Uses extra measurements (feedback) to reject disturbances before they reach the outer variable |
| **Ratio control** | Maintain a ratio between two flows | A form of feedforward on one flow |
| **Smith predictor** | Compensates dead time using a model | Combines model-based prediction with feedback |
| **Internal Model Control (IMC)** | Embeds a plant model in the controller | Unifies feedforward (model inverse) and feedback correction |
| **Disturbance observer (DOB)** | Estimates the disturbance from $u$ and $y$ and cancels it | Feedforward of an *estimated* disturbance |
| **Model predictive control (MPC)** | Optimizes future control using a model and measured/forecast disturbances | Includes feedforward on known future references and disturbances plus feedback through state update |
| **Feedback linearization / computed torque** | Cancels nonlinearities by model-based feedforward inside a feedback loop | Used in robotics |

---

### 11. Implementation Considerations in CPS and Industry 4.0

| Concern | Impact on feedback and feedforward |
| --- | --- |
| **Sampling and delay** | Digital implementation adds phase lag of about $\omega T_s/2$ (zero-order hold) and computation or network delay, reducing feedback margins; feedforward timing must be aligned with the actual disturbance and reference timing |
| **Time synchronization** | Feedforward from a remote sensor or trajectory generator requires a common time base; skew converts into effective phase error |
| **Networked control** | Variable latency and packet loss degrade feedback more than reference feedforward computed locally, so local inner loops are common |
| **Quantization and noise** | Derivative action and acceleration feedforward amplify noise; filter appropriately |
| **Actuator limits** | Saturation can cause windup and invalidates the linear feedforward assumption; apply rate and magnitude limits and anti-windup |
| **Sensor placement** | Disturbance sensors must be upstream of the disturbance effect to give feedforward lead time |
| **Model drift** | Wear, temperature, and payload changes alter parameters; consider adaptive or scheduled feedforward gains |
| **Safety** | Feedforward outputs must be bounded and monitored independently of the loop |

**Example (delay effect on feedforward):** If a disturbance sensor reading arrives with a $10$ ms delay and the disturbance has a $5$ Hz component, the phase error is

$$\Delta\phi = 360^\circ \cdot f \cdot t_d = 360 \cdot 5 \cdot 0.010 = 18^\circ$$

so the cancellation is imperfect. The residual fraction is approximately $2\sin(\Delta\phi/2) \approx 0.31$, meaning only about $69\%$ of the disturbance is cancelled at that frequency without compensating the delay (e.g., by advancing the feedforward using a predictor).

---

### 12. Common Pitfalls

- Using **feedforward alone** and expecting accuracy despite model error and unmeasured disturbances.
- Designing $F = -G_d/G$ without checking **properness, stability, and delay**; this yields non-causal or unstable compensators when $G$ has right-half-plane zeros or larger delays than $G_d$.
- **Forgetting that feedforward ignores saturation**, causing windup in the integrator and degraded recovery.
- **Over-aggressive derivative or acceleration terms** that amplify noise or excite structural resonances.
- **Ignoring waterbed effects**: pushing sensitivity down at low frequency increases the peak elsewhere.
- Misaligned **time bases** between feedforward signals and measurements.
- **Retuning feedback** to compensate for a poor feedforward model instead of correcting the model.

---

### 13. Summary

| Aspect | Takeaway |
| --- | --- |
| Feedback | Corrects based on measured error; provides robustness, stabilization, and zero steady-state error with integral action; limited by delay, noise, and the sensitivity trade-off ($S + T = 1$) |
| Feedforward | Acts on measured disturbances or known references using a model; fast and stability-neutral but sensitive to model error |
| Combined (2-DOF) | $y = T r + S\,(G_d + G F)\, d$; feedforward reduces the burden on feedback, and feedback cleans up residuals |
| Design order | Stabilizing feedback first, then feedforward for tracking and measurable disturbances |
| CPS relevance | Timing, delays, synchronization, and saturation determine whether theoretical performance is achieved in practice |

**Conclusion**

Feedback and feedforward are the two complementary building blocks of classical control. Feedback uses the measured output to achieve accuracy and robustness against uncertainty, at the cost of reaction delay and stability constraints. Feedforward uses knowledge of the plant and measured inputs to act in advance, delivering speed and precision when the model is good. Practical industrial controllers, from servo drives to process loops, combine them in a two-degree-of-freedom structure so that model-based action does most of the work and feedback guarantees stability and corrects what the model misses.

**Related Topics**

- PID tuning methods (Ziegler-Nichols, IMC/lambda tuning, auto-tuning)
- Frequency-domain analysis: Bode plots, Nyquist criterion, gain and phase margins
- Sensitivity functions and the Bode sensitivity integral
- Cascade, ratio, and override control in process industries
- Disturbance observers and extended state observers (ADRC)
- Smith predictor and dead-time compensation
- Computed-torque and inverse-dynamics control in robotics
- Trajectory generation and jerk-limited motion profiles
- Digital implementation of controllers: discretization, anti-windup, and sampling effects
- Networked control systems and the effect of latency and packet loss