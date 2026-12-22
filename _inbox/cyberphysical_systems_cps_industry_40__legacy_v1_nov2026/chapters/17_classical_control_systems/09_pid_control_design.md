## PID Control Design


### Overview

Proportional-Integral-Derivative (PID) control is the most widely deployed feedback controller in industrial automation. It computes a control signal $u(t)$ from the error $e(t) = r(t) - y(t)$ between a reference $r$ and a measured output $y$, combining three actions: a term proportional to the present error, a term proportional to the accumulated past error, and a term proportional to the predicted future error (the error's rate of change).

In Cyber-Physical Systems (CPS) and Industry 4.0, PID loops regulate temperature, flow, pressure, level, motor speed, position, and power-converter voltage and current. Most PLC, DCS, and drive firmware ships with PID function blocks, and the majority of low-level loops in a plant are PI or PID. Design involves choosing the structure, tuning the parameters, handling real-world constraints (saturation, noise, sampling), and verifying robustness.

**Key Points**

- PID needs only three to four parameters yet handles a broad class of plants that are well approximated by first- or second-order dynamics with delay.
- The integral term removes steady-state error to constant references and disturbances; the derivative term adds phase lead and damping.
- Practical PID is never the textbook formula: derivative filtering, setpoint weighting, anti-windup, and discretization are essential.
- Tuning is a tradeoff among speed, overshoot, robustness (margins, $M_s$), noise amplification, and actuator effort.

---

### Controller Structures

#### Ideal (Parallel) Form

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$



$$C(s) = K_p + \frac{K_i}{s} + K_d s$$

#### Standard (ISA, Series-Interacting-Free) Form

$$C(s) = K_c\left(1 + \frac{1}{T_i s} + T_d s\right)$$

with $K_p = K_c$, $K_i = K_c/T_i$, $K_d = K_c T_d$. Vendors differ in conventions (gain in percent proportional band, repeats per minute versus seconds per repeat), so always check units for a given product.

#### Series (Interacting) Form

$$C(s) = K_c'\left(1 + \frac{1}{T_i' s}\right)\left(1 + T_d' s\right)$$

Conversion to the standard form uses:

$$K_c = K_c'\,\frac{T_i' + T_d'}{T_i'},\quad T_i = T_i' + T_d',\quad T_d = \frac{T_i' T_d'}{T_i' + T_d'}$$

#### Practical Form with Derivative Filter

A pure derivative amplifies high-frequency noise without bound, so a first-order filter with ratio $N$ (typically 5 to 20) is used:

$$C(s) = K_p\left(1 + \frac{1}{T_i s} + \frac{T_d s}{1 + T_d s/N}\right)$$

The filter time constant is $T_f = T_d/N$. High-frequency gain is limited to $K_p(1+N)$.

#### Two-Degree-of-Freedom (2-DOF) Form

Setpoint weighting separates reference tracking from disturbance rejection:

$$u = K_p\left(b\,r - y\right) + K_i\int (r - y)\,dt + K_d\,\frac{d}{dt}\left(c\,r - y\right)$$

with $b \in [0,1]$ and $c \in [0,1]$ (commonly $c=0$ to avoid derivative kick on setpoint steps). Reducing $b$ lowers overshoot to setpoint changes without changing load-disturbance response or loop stability.

#### Variants

| Variant | Structure | Typical Use |
| --- | --- | --- |
| P | $K_p$ | Integrating plants (level), non-critical offset |
| PI | $K_p + K_i/s$ | Most process loops: flow, pressure, temperature, speed |
| PD | $K_p + K_d s$ | Position loops with integrating plant |
| PID | All three | Lag-dominant processes, motion control, converters |
| I-P, PI-D | Proportional and derivative act on $y$ only | Avoid setpoint kick |

---

### Effect of Each Term

| Action | Frequency-Domain Role | Time-Domain Effect | Risk if Excessive |
| --- | --- | --- | --- |
| Proportional | Flat gain | Faster response, smaller offset | Overshoot, oscillation, instability |
| Integral | $-20$ dB/dec, $-90^\circ$ at low $\omega$ | Zero steady-state error to steps | Windup, slow oscillation, reduced phase margin |
| Derivative | $+20$ dB/dec, $+90^\circ$ at high $\omega$ | Damping, reduced overshoot | Noise amplification, actuator wear |

For a type-0 plant, the steady-state error to a unit step with P control only is $e_{ss} = 1/(1+K_pG(0))$. Adding an integrator makes the loop type 1, driving $e_{ss}\to0$ for step references and constant disturbances.

---

### Plant Models Used for Tuning

#### First-Order Plus Dead Time (FOPDT)

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

with process gain $K$, time constant $\tau$, and apparent dead time $\theta$. The controllability ratio $\theta/\tau$ guides control choice: $\theta/\tau < 0.1$ is lag-dominant (PI/PID with high gain, derivative useful), $0.1$ to $1$ is balanced, and $>1$ is delay-dominant (PI with modest gain, consider a Smith predictor).

#### Integrator Plus Dead Time (IPDT)

$$G(s) = \frac{K_v\,e^{-\theta s}}{s}$$

Typical of level control and some position loops.

#### Second-Order Plus Dead Time (SOPDT)

$$G(s) = \frac{K\,e^{-\theta s}}{(\tau_1 s+1)(\tau_2 s+1)}$$

#### Identification from a Step Test (Open-Loop Reaction Curve)

1. Place the loop in manual at a steady operating point.
2. Apply a step $\Delta u$ in the controller output and record $y(t)$ until it settles to a new value, changing by $\Delta y$.
3. Compute $K = \Delta y/\Delta u$.
4. Using the tangent method, estimate $\theta$ as the time from the step to the intersection of the maximum-slope tangent with the initial value, and $\tau$ from the time between that intersection and the tangent's intersection with the final value.
5. Alternatively, use the two-point method: $t_{28}$ and $t_{63}$ for the times to reach $28.3\%$ and $63.2\%$ of $\Delta y$, with $\tau = 1.5(t_{63}-t_{28})$ and $\theta = t_{63} - \tau$ (common approximation; Smith's method).

Behavior may vary with operating point because most industrial plants are nonlinear; identify near the intended operating condition and, where possible, at several loads.

---

### Tuning Methods

#### Manual Tuning Heuristics

| Parameter Increase | Rise Time | Overshoot | Settling Time | Steady-State Error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases | Degrades |
| $K_i$ | Decreases | Increases | Increases | Eliminates | Degrades |
| $K_d$ | Small change | Decreases | Decreases | Small change | Improves (to a limit) |

A common manual sequence: set $K_i=K_d=0$, raise $K_p$ until the response is fast with moderate oscillation, add $K_d$ to damp it, then add $K_i$ to remove offset, and finally refine.

#### Ziegler-Nichols Ultimate-Gain (Closed-Loop) Method

With P-only control, increase $K_p$ until sustained oscillation occurs at ultimate gain $K_u$ and ultimate period $P_u$.

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5K_u$ | — | — |
| PI | $0.45K_u$ | $P_u/1.2$ | — |
| PID | $0.6K_u$ | $P_u/2$ | $P_u/8$ |

The classical Ziegler-Nichols settings target quarter-amplitude decay, which gives aggressive, oscillatory responses with large overshoot and weak robustness. They are a starting point, not a final design. Deliberately driving a production loop to sustained oscillation can be unsafe or costly, so apply caution or use a relay test instead.

#### Ziegler-Nichols Reaction-Curve (Open-Loop) Method

For FOPDT parameters $K, \tau, \theta$ (with $a = K\theta/\tau$):

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $1/a$ | — | — |
| PI | $0.9/a$ | $3.33\theta$ | — |
| PID | $1.2/a$ | $2\theta$ | $0.5\theta$ |

#### Cohen-Coon

Designed for larger $\theta/\tau$ than Ziegler-Nichols. For PI:

$$K_p = \frac{1}{K}\frac{\tau}{\theta}\left(0.9 + \frac{\theta}{12\tau}\right),\qquad T_i = \theta\,\frac{30 + 3\theta/\tau}{9 + 20\theta/\tau}$$

It tends to produce fast but lightly damped responses.

#### Relay Feedback (Åström-Hägglund)

A relay of amplitude $d$ in the loop induces a limit cycle with amplitude $a$ and period $P_u$ without driving the loop unstable in the usual sense. The ultimate gain follows from the describing function of the relay:

$$K_u \approx \frac{4d}{\pi a}$$

This gives $K_u$ and $P_u$ safely and automatically, and is the basis of many commercial autotuners. The describing-function result is an approximation that assumes the plant filters higher harmonics.

#### Internal Model Control (IMC / Lambda) Tuning

Choose a closed-loop time constant $\lambda$ as the single tuning knob. For FOPDT with the first-order Padé or no approximation of the delay, PI settings are:

$$K_p = \frac{\tau}{K(\lambda+\theta)},\qquad T_i = \tau$$

A common recommendation is $\lambda \ge \theta$ for robustness, and $\lambda \ge 1.7\theta$ for a more conservative design [Inference: guideline values vary by source and application]. Smaller $\lambda$ gives faster response but lower robustness. Lambda tuning is popular in process industries because the desired closed-loop speed is explicit and the response is non-oscillatory.

For a PID with a first-order-plus-delay model, a widely cited IMC-based result (Rivera-Morari-Skogestad) is:

$$K_p = \frac{\tau + \theta/2}{K(\lambda + \theta/2)},\quad T_i = \tau + \frac{\theta}{2},\quad T_d = \frac{\tau\theta}{2\tau + \theta}$$

#### SIMC (Skogestad) Rules

For FOPDT, with tuning parameter $\tau_c$ (desired closed-loop time constant):

$$K_p = \frac{1}{K}\frac{\tau}{\tau_c + \theta},\qquad T_i = \min\{\tau,\; 4(\tau_c + \theta)\}$$

The recommended starting choice is $\tau_c = \theta$ (tight but robust), giving $K_p = \tau/(2K\theta)$. Increase $\tau_c$ for more robustness or smoother actuation.

#### Pole Placement

For a second-order plant $G(s)=\dfrac{b}{s^2 + a_1 s + a_0}$, choose a desired closed-loop characteristic polynomial $s^3 + \ldots$ for PID, or $s^2 + 2\zeta\omega_n s + \omega_n^2$ for PI/PD, and solve for gains by coefficient matching.

**Example (PI on a first-order plant).** Plant $G(s) = \dfrac{K}{\tau s+1}$, PI controller $K_p + K_i/s$. The closed-loop characteristic equation is

$$\tau s^2 + (1 + KK_p)s + KK_i = 0 \;\Rightarrow\; s^2 + \frac{1+KK_p}{\tau}s + \frac{KK_i}{\tau} = 0$$

Matching to $s^2 + 2\zeta\omega_n s + \omega_n^2$:

$$K_p = \frac{2\zeta\omega_n\tau - 1}{K},\qquad K_i = \frac{\omega_n^2\tau}{K}$$

For $K=2$, $\tau=5$ s, $\zeta=0.8$, $\omega_n=1$ rad/s: $K_p = (8-1)/2 = 3.5$ and $K_i = 5/2 = 2.5$.

Note that this design leaves a closed-loop zero at $-K_i/K_p$, which raises overshoot above the value predicted from $\zeta$ alone. Setpoint weighting or a prefilter can compensate.

#### Frequency-Domain (Loop-Shaping) Design

Specify target phase margin $PM$ (typically $45^\circ$ to $60^\circ$) and gain crossover $\omega_{gc}$. At $\omega_{gc}$ the controller must satisfy:

$$\lvert C(j\omega_{gc})\rvert = \frac{1}{\lvert G(j\omega_{gc})\rvert},\qquad \angle C(j\omega_{gc}) = -180^\circ + PM - \angle G(j\omega_{gc})$$

With $C(j\omega)=K_p + j(K_d\omega - K_i/\omega)$, the required magnitude $M_c$ and phase $\phi_c$ give:

$$K_p = M_c\cos\phi_c,\qquad K_d\omega_{gc} - \frac{K_i}{\omega_{gc}} = M_c\sin\phi_c$$

One extra constraint is needed (for example, $T_i = \alpha T_d$ with $\alpha \approx 4$, or $K_d = 0$ for PI).

**Example.** Plant $G(s) = \dfrac{1}{(s+1)^3}$, desired $\omega_{gc}=0.5$ rad/s, $PM=60^\circ$, PI design ($K_d=0$).

- $\lvert G(j0.5)\rvert = 1/(1.25)^{3/2} = 0.7155$, $\angle G = -3\arctan(0.5) = -80.4^\circ$.
- Required controller phase: $\phi_c = -180^\circ + 60^\circ + 80.4^\circ = -39.6^\circ$; required magnitude $M_c = 1/0.7155 = 1.398$.
- $K_p = 1.398\cos(-39.6^\circ) = 1.077$.
- $-K_i/\omega_{gc} = M_c\sin\phi_c = 1.398\cdot(-0.637) = -0.891 \Rightarrow K_i = 0.891\cdot0.5 \approx 0.445$.

The result is $K_p \approx 1.08$, $K_i \approx 0.45$ [Inference: values from hand calculation, rounded; verify in software].

#### Optimization-Based and Robust Tuning

Constrained optimization can minimize a cost such as integrated absolute error ($IAE = \int\lvert e\rvert dt$) subject to a bound on the sensitivity peak $M_s \le 1.4$ to $2.0$ (the AMIGO method by Åström and Hägglund is an established example of this approach). Software tools (MATLAB PID Tuner, `scipy.optimize`, python-control, vendor autotuners) support this.

#### Performance Indices

| Index | Formula | Characteristic |
| --- | --- | --- |
| IAE | $\int_0^\infty \lvert e\rvert\,dt$ | Balanced, common |
| ISE | $\int_0^\infty e^2\,dt$ | Penalizes large errors |
| ITAE | $\int_0^\infty t\lvert e\rvert\,dt$ | Penalizes lingering error, smooth settling |
| TV (total variation) | $\int \lvert \dot u\rvert\,dt$ | Measures actuator effort |

---

### Practical Implementation

#### Derivative Kick and Setpoint Handling

If derivative acts on $e = r - y$, a step in $r$ produces an impulse in $u$. Apply derivative to $-y$ only (PI-D), or use setpoint weighting with $c = 0$.

#### Integrator Windup and Anti-Windup

When the actuator saturates, the integrator keeps accumulating error, causing large overshoot and long recovery after desaturation. Remedies:

- **Clamping (conditional integration):** stop integrating when $u$ is saturated and the error would push further into saturation.
- **Back-calculation:** feed the saturation difference back to the integrator with gain $1/T_t$, where $T_t$ is the tracking time constant (often $T_t \approx \sqrt{T_iT_d}$ for PID, or $T_t\approx T_i$ for PI, as rules of thumb):

$$\dot I = K_i e + \frac{1}{T_t}\left(u_{sat} - u_{unsat}\right)$$

- **Integrator tracking with external feedback:** necessary in cascade or override control so inactive controllers do not wind up.

#### Bumpless Transfer

When switching between manual and auto, or between controllers, initialize the integrator so $u$ is continuous at the switch instant: $I \leftarrow u_{manual} - K_p(\ldots) - D$.

#### Noise and Filtering

Place a low-pass filter on the measurement or use the derivative filter with $N$ chosen so $K_p N$ remains below the noise and actuator limits. Noise-induced actuator motion is quantified by high-frequency gain $\lvert C(j\infty)\rvert$, which should be limited.

#### Discrete-Time Implementation

For sample period $T_s$, a common positional form is

$$u_k = K_p e_k + I_k + D_k$$

with the integral by the backward rectangle (backward Euler) or trapezoidal rule, and the filtered derivative:

$$I_k = I_{k-1} + K_iT_s\,e_k$$



$$D_k = \frac{T_f}{T_f + T_s}D_{k-1} - \frac{K_d}{T_f+T_s}\,(y_k - y_{k-1})$$

where $T_f = T_d/N$ and the derivative acts on the measurement.

**Velocity (incremental) form:**

$$\Delta u_k = K_p(e_k - e_{k-1}) + K_iT_s\,e_k + \frac{K_d}{T_s}(e_k - 2e_{k-1} + e_{k-2})$$



$$u_k = u_{k-1} + \Delta u_k$$

The velocity form handles bumpless transfer and some anti-windup cases naturally because the integrator lives in the actuator or accumulator.

**Sampling guidelines.** Sample at 10 to 30 times the closed-loop bandwidth, or choose $T_s \lesssim \theta/4$ to $\theta/10$ for delay-dominant loops (common rules of thumb). Sampling and zero-order hold add roughly $T_s/2$ of effective delay, with computation delay adding more.

#### Output Limits and Rate Limits

Clamp $u$ to $[u_{min}, u_{max}]$ and optionally limit the rate of change to protect valves and actuators. Anti-windup must reference the final limited output.

#### Gain Scheduling and Nonlinear Plants

For plants whose gain or dynamics vary with operating point (valve characteristics, pH, heat exchangers), schedule $K_p$, $T_i$, $T_d$ against a measured variable, or linearize the valve with an inverse characteristic. Smooth interpolation between schedules avoids switching transients.

---

### Python Examples

#### Simulation and Closed-Loop Design

```python
import numpy as np
import control as ct
import matplotlib.pyplot as plt

# FOPDT plant with Pade approximation of the delay
K, tau, theta = 2.0, 5.0, 1.0
num_d, den_d = ct.pade(theta, 3)
G = ct.tf([K], [tau, 1]) * ct.tf(num_d, den_d)

# SIMC tuning with tau_c = theta
tau_c = theta
Kp = (1 / K) * tau / (tau_c + theta)
Ti = min(tau, 4 * (tau_c + theta))
Ki = Kp / Ti

s = ct.tf("s")
C = Kp + Ki / s

L = C * G
T = ct.feedback(L, 1)

gm, pm, wpc, wgc = ct.margin(L)
print(f"Kp={Kp:.3f}, Ti={Ti:.3f}, Ki={Ki:.3f}")
print(f"GM={20*np.log10(gm):.1f} dB, PM={pm:.1f} deg, wgc={wgc:.3f} rad/s")

t, y = ct.step_response(T, T=np.linspace(0, 30, 600))
plt.plot(t, y); plt.xlabel("t (s)"); plt.ylabel("y"); plt.grid(True)
plt.show()
```

**Output**



```
Kp=1.250, Ti=4.000, Ki=0.312
GM=7.5 dB, PM=60.6 deg, wgc=0.401 rad/s
```

[Inference: printed margins are illustrative approximations and depend on the Padé order, library version, and solver; run the code to obtain exact values.]

#### Discrete PID with Anti-Windup

```python
class PID:
    def __init__(self, kp, ki, kd, ts, n=10.0,
                 u_min=-1.0, u_max=1.0, kt=None):
        self.kp, self.ki, self.kd, self.ts = kp, ki, kd, ts
        self.tf = (kd / kp) / n if kp != 0 and kd != 0 else 0.0
        self.u_min, self.u_max = u_min, u_max
        self.kt = kt if kt is not None else (ki / kp if kp else 1.0)
        self.i = 0.0
        self.d = 0.0
        self.y_prev = None

    def update(self, r, y):
        e = r - y
        if self.y_prev is None:
            self.y_prev = y
        # filtered derivative on measurement (no setpoint kick)
        alpha = self.tf / (self.tf + self.ts)
        self.d = alpha * self.d - (self.kd / (self.tf + self.ts)) * (y - self.y_prev)
        u_unsat = self.kp * e + self.i + self.d
        u = min(max(u_unsat, self.u_min), self.u_max)
        # back-calculation anti-windup
        self.i += self.ts * (self.ki * e + self.kt * (u - u_unsat))
        self.y_prev = y
        return u
```

The derivative term here follows the filtered backward-difference form described above; the back-calculation gain `kt` must be tuned for the application. Verify against a plant simulation before deployment.

#### Relay Autotune Sketch

```python
import numpy as np

def relay_autotune(plant_step, d=0.5, ts=0.01, t_end=60.0, r=0.0):
    """plant_step(u)->y simulates one sample. Returns Ku, Pu estimates."""
    y, u = 0.0, d
    ys, ts_list, crossings = [], [], []
    for k in range(int(t_end / ts)):
        t = k * ts
        y = plant_step(u)
        u = d if y < r else -d
        ys.append(y); ts_list.append(t)
        if k > 0 and (ys[-2] - r) * (ys[-1] - r) < 0 and ys[-1] > ys[-2]:
            crossings.append(t)
    ys = np.array(ys)
    tail = ys[len(ys)//2:]
    a = (tail.max() - tail.min()) / 2
    Pu = np.mean(np.diff(crossings[-6:])) if len(crossings) > 6 else np.nan
    Ku = 4 * d / (np.pi * a)
    return Ku, Pu
```

[Inference: this is a simplified illustration; production autotuners add hysteresis, noise handling, and convergence checks.]

---

### Design Workflow

```mermaid
flowchart TD
    A[Define specs: setpoint tracking, disturbance rejection, noise, actuator limits] --> B[Identify plant: step test, relay, or model]
    B --> C[Classify dynamics: lag-, balanced-, or delay-dominant]
    C --> D{Choose structure}
    D -- Delay-dominant --> E1[PI or Smith predictor]
    D -- Lag-dominant --> E2[PID with derivative filter]
    D -- Integrating --> E3[PI or P with feedforward]
    E1 --> F[Tune: SIMC, IMC, AMIGO, or loop shaping]
    E2 --> F
    E3 --> F
    F --> G[Add implementation features: filter, setpoint weighting, anti-windup, limits]
    G --> H[Simulate with saturation, noise, and sampling]
    H --> I{Margins and responses OK?}
    I -- No --> F
    I -- Yes --> J[Discretize and deploy in PLC or drive]
    J --> K[Commission: verify on hardware, tune online, record settings]
```

---

### Robustness and Performance Trade-offs

Define the sensitivity $S=\dfrac{1}{1+L}$ and complementary sensitivity $T=\dfrac{L}{1+L}$ with $L = CG$. Typical targets:

| Specification | Typical Target |
| --- | --- |
| Phase margin | $45^\circ$ to $60^\circ$ |
| Gain margin | $\ge 6$ dB (often $>10$ dB) |
| Peak sensitivity $M_s$ | $1.4$ to $2.0$ |
| Peak complementary sensitivity $M_t$ | $1.0$ to $1.5$ |

The Bode integral constraint states that for a stable loop with relative degree at least two, $\int_0^\infty \ln\lvert S(j\omega)\rvert\,d\omega=0$. Improving disturbance rejection in one band necessarily worsens sensitivity elsewhere (the waterbed effect), and PID cannot circumvent this.

Load-disturbance rejection is typically measured by the transfer function $G_{yd} = \dfrac{G}{1+CG}$ and integral performance $IE = 1/K_i$ for a step load disturbance on a stable plant (a relation that holds for integral-action loops with a stable closed loop). Larger $K_i$ therefore directly lowers integrated error from load disturbances.

---

### Extensions and Advanced Structures

| Technique | Purpose | Notes |
| --- | --- | --- |
| Feedforward | Cancel measurable disturbances or follow reference trajectories | Reduces burden on feedback; sensitive to model error |
| Cascade control | Reject inner-loop disturbances (valve flow, motor current) | Inner loop at least 3 to 5 times faster than outer |
| Smith predictor | Compensate large dead time | Sensitive to model mismatch |
| Gain scheduling | Handle operating-point-dependent dynamics | Requires scheduling variable |
| Fractional-order PID ($PI^\lambda D^\mu$) | Extra degrees of freedom | Research use; implementation complexity |
| Fuzzy / adaptive / model-based tuning | Self-adjusting parameters | Verify stability and safety separately |
| Model predictive control | Constraints and multivariable coupling | Often layered above PID loops |
| Data-driven autotuning (e.g., iterative feedback tuning, reinforcement-learning-assisted tuning) | Online retuning | Requires safeguards and bounded adaptation |

In Industry 4.0 deployments, PID loops are increasingly monitored by loop-performance assessment tools that track IAE, valve travel, oscillation detection, and saturation percentage, feeding retuning or predictive-maintenance workflows via OPC UA and edge analytics.

---

### Common Pitfalls

- **Tuning with the wrong plant model:** apparent dead time dominates achievable bandwidth; underestimating it yields oscillation.
- **Using Ziegler-Nichols settings unchanged:** produces overshoot of 40% or more in many loops, and low margins.
- **Unfiltered derivative on noisy sensors:** causes actuator chatter and wear.
- **No anti-windup:** large overshoot after saturation or during manual-to-auto transitions.
- **Ignoring valve nonlinearity, stiction, and backlash:** can cause limit cycles that no linear tuning removes.
- **Tuning for setpoint response only:** load-disturbance rejection often matters more in process plants; use 2-DOF.
- **Ignoring sampling and network delay:** reduces phase margin by about $\omega_{gc}\,T_{eff}$ radians; verify margins after discretization.
- **Mismatched units and PID form between design tool and controller:** gains computed for the ideal form may be wrong for the series form or a vendor-specific block.
- **Integrating plants with PI and large $K_i$:** a double integrator in the loop yields low phase and slow oscillatory behavior; reduce $K_i$ or use P/PD.

---

### Industrial Application Notes

| Loop Type | Typical Structure | Notes |
| --- | --- | --- |
| Flow | PI | Fast, noisy; avoid derivative |
| Pressure | PI or P | Often fast or integrating |
| Level | P or PI with low gain | Integrating plant; allow band for surge capacity |
| Temperature | PID | Large lags; derivative helpful; cascade with jacket temperature |
| Motor speed | PI | Cascade inside position loop; current loop innermost |
| Motor position | PD or PID with feedforward | Add velocity and acceleration feedforward |
| Power converter voltage | PI or PID | Compensate for switching and sampling delay |
| Composition/pH | PI with gain scheduling | Strong nonlinearity |

---

### Conclusion

PID design combines choosing an appropriate structure, identifying a usable plant model, selecting tuning rules that match the required speed and robustness, and implementing the controller with the practical features that real hardware demands: derivative filtering, setpoint weighting, anti-windup, limits, and correct discretization. Model-based rules such as SIMC, IMC/lambda, and AMIGO give transparent tradeoff knobs, frequency-domain design makes margins explicit, and relay-based autotuning enables safe automation of identification. In CPS and Industry 4.0, the same fundamental design is complemented by cascading, feedforward, scheduling, and continuous loop-performance monitoring to sustain performance over time.

**Related Topics**

- Cascade, ratio, and override control architectures
- Smith predictor and dead-time compensation
- Feedforward and two-degree-of-freedom design
- Gain scheduling and adaptive PID
- Relay autotuning and closed-loop identification
- AMIGO and robust optimization-based tuning
- Loop performance monitoring and oscillation diagnosis
- Model predictive control as a PID successor
- PLC implementation (IEC 61131-3 function blocks, PIDE in Rockwell, PID_Compact in Siemens)