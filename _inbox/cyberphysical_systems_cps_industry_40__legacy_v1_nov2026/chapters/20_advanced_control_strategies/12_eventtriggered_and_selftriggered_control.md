## Event-Triggered and Self-Triggered Control


### Overview

**Event-triggered control (ETC)** replaces time-driven (periodic) sampling with a *state-dependent* rule: the sensor, controller, or actuator communicates and updates the control input only when a triggering condition on the plant signals indicates that doing so is necessary for a performance guarantee (stability, decay rate, bounded error). **Self-triggered control (STC)** goes one step further: at each update instant, the controller uses a plant model and the freshly measured state to *predict* the next update time, so no continuous monitoring is required and sensors or radios can sleep between updates.

In Cyber-Physical Systems (CPS) and Industry 4.0, the motivation is resource scarcity:

- **Network bandwidth**: shared fieldbus, TSN (Time-Sensitive Networking) schedules, industrial Ethernet, wireless 5G/URLLC slices.
- **Energy**: battery-powered WirelessHART/ISA100 sensors, where radio transmissions dominate energy use.
- **Computation**: edge/cloud-offloaded controllers, where each control evaluation consumes shared compute.
- **Actuator wear**: valves, relays, and contactors that degrade with every actuation.

**Key Points**

- Periodic sampling is conservative: the period must be sized for the worst-case state, so most samples are redundant when the plant is near equilibrium.
- ETC trades *a-priori* periodicity for *a-posteriori* guarantees: the inter-event time is variable and state-dependent.
- STC trades continuous monitoring for model-based prediction: it needs a model but no sensing between events.
- A mandatory design obligation is to exclude **Zeno behavior** (infinitely many events in finite time).

### Taxonomy of Sampling Paradigms

| Paradigm | Who decides the next update | Monitoring between updates | Needs plant model | Typical hardware fit |
| --- | --- | --- | --- | --- |
| Time-triggered (periodic) | Clock | None | Design-time only | PLC scan cycle, fixed TSN slots |
| Continuous ETC | Triggering condition on live signals | Continuous | Design-time only | Analog/comparator-based, high-rate ADC |
| Periodic ETC (PETC) | Condition checked every $h$ seconds | Periodic, local | Design-time only | PLC/MCU with fixed scan, transmit only on violation |
| Self-triggered (STC) | Controller computes $t_{k+1}$ from $x(t_k)$ | None | Runtime prediction | Sleeping sensors, duty-cycled radios |
| Send-on-delta / level-crossing | Output deviates by $\Delta$ from last sent value | Continuous (local) | Often none | Smart sensors, OPC UA PubSub with deadband |

### System Model and Notation

Consider the continuous-time plant with sampled state feedback and zero-order hold (ZOH):

$$\dot x(t) = f\big(x(t), u(t)\big), \qquad u(t) = \kappa\big(x(t_k)\big), \quad t \in [t_k, t_{k+1})$$

where $\{t_k\}_{k\in\mathbb{N}}$ are the **event (update) instants**. Define the **measurement error**

$$e(t) = x(t_k) - x(t), \qquad t \in [t_k, t_{k+1})$$

so $e(t_k) = 0$ immediately after every update, and the closed loop can be written in the perturbation form

$$\dot x = f\big(x, \kappa(x + e)\big).$$

An **event-triggering rule** defines

$$t_{k+1} = \inf\{\, t > t_k \;:\; \Psi\big(x(t), e(t)\big) \ge 0 \,\}.$$

The **inter-event time** is $\tau_k = t_{k+1} - t_k$. A **minimum inter-event time (MIET)** $\tau_{\min} > 0$ with $\tau_k \ge \tau_{\min}$ for all $k$ rules out Zeno behavior.

### Stability Foundation: Input-to-State Stability

The standard design route assumes the closed loop is **input-to-state stable (ISS) with respect to the error $e$**. A *Lyapunov function* $V$ certifies this if there exist class-$\mathcal{K}_\infty$ functions $\alpha, \gamma$ such that

$$\dot V \le -\alpha\big(\|x\|\big) + \gamma\big(\|e\|\big).$$

(A class-$\mathcal{K}_\infty$ function is continuous, strictly increasing, zero at zero, and unbounded.)

The triggering rule is then chosen so that the error is never allowed to cancel the nominal decay:

$$\gamma\big(\|e\|\big) \le \sigma\,\alpha\big(\|x\|\big), \qquad 0 < \sigma < 1,$$

which gives

$$\dot V \le -(1-\sigma)\,\alpha\big(\|x\|\big).$$

The parameter $\sigma$ is the central tuning knob: small $\sigma$ means more events and a faster guaranteed decay; $\sigma \to 1$ means fewer events and a slower guaranteed decay.

### Linear Time-Invariant Case

Take $\dot x = Ax + Bu$, $u = Kx(t_k)$ with $A_K = A + BK$ Hurwitz. Let $P \succ 0$ solve the Lyapunov equation

$$A_K^\top P + P A_K = -Q, \qquad Q \succ 0.$$

Since $x(t_k) = x(t) + e(t)$, the closed loop is $\dot x = A_K x + BK e$. With $V = x^\top P x$:

$$\dot V = -x^\top Q x + 2 x^\top P B K e \;\le\; -\lambda_{\min}(Q)\|x\|^2 + 2\|PBK\|\,\|x\|\,\|e\|.$$

Enforcing the **relative threshold**

$$\|e\| \le \bar\sigma\,\|x\|, \qquad \bar\sigma = \frac{\sigma\,\lambda_{\min}(Q)}{2\|PBK\|}$$

yields

$$\dot V \le -(1-\sigma)\,\lambda_{\min}(Q)\,\|x\|^2,$$

i.e., exponential stability. The event rule is therefore: **transmit when $\|x(t_k) - x(t)\| > \bar\sigma\|x(t)\|$.**

### Excluding Zeno Behavior

Between events $x(t_k)$ is constant, so $\dot e = -\dot x = -(A_K x + BKe)$. Let $y = \|e\|/\|x\|$, $a = \|A_K\|$, $b = \|BK\|$. A standard comparison argument gives

$$\dot y \le a + (a+b)\,y + b\,y^2 = (a + b\,y)(1 + y), \qquad y(t_k) = 0.$$

The next event cannot occur before $y$ reaches $\bar\sigma$, hence

$$\tau_{\min} \;\ge\; \int_0^{\bar\sigma} \frac{d\phi}{(a + b\phi)(1+\phi)} \;=\; \frac{1}{a-b}\left[\ln(1+\bar\sigma) - \ln\!\frac{a + b\bar\sigma}{a}\right] \quad (a \ne b).$$

For $a = b$ the integral evaluates to $\dfrac{\bar\sigma}{a(1+\bar\sigma)}$. This bound is **conservative** (it uses worst-case norm inequalities); actual inter-event times are typically several times larger (see the numerical example below).

**Mechanisms to guarantee a positive MIET in general:**

1. **Relative threshold with Lipschitz dynamics** (as above): MIET scales with the state, remains positive for $x \ne 0$.
2. **Absolute (mixed) threshold**: $\|e\| \le \bar\sigma\|x\| + \delta$ with $\delta > 0$ trades asymptotic stability for *practical* stability (convergence to a ball of radius depending on $\delta$) and gives a uniform MIET.
3. **Dwell-time (time regularization)**: forbid events for $\tau_d$ seconds after each update, then apply the triggering condition.
4. **Periodic event-triggered control**: events can only happen on a $h$-grid, so $\tau_{\min} \ge h$ by construction.
5. **Dynamic triggering**: an auxiliary state accumulates unused "slack" and provably enlarges inter-event times.

### Triggering Rule Families

#### Static Relative-Error Rule

$$\|e(t)\| > \bar\sigma\,\|x(t)\|$$

Simple, state-scaled; events keep occurring at a positive rate even near the origin (the rate does not vanish).

#### Mixed (Relative + Absolute) Rule

$$\|e(t)\| > \bar\sigma\,\|x(t)\| + \delta$$

Suppresses chatter near equilibrium (sensor noise, quantization) at the cost of a residual ball.

#### Dynamic Triggering

An internal variable $\eta \ge 0$ with, in one common formulation,

$$\dot\eta = -\lambda\eta + \sigma\,\alpha\big(\|x\|\big) - \gamma\big(\|e\|\big), \qquad \eta(0) \ge 0,$$

and the event condition

$$\eta + \theta\big(\sigma\,\alpha(\|x\|) - \gamma(\|e\|)\big) < 0, \qquad \theta > 0, \; \lambda > 0.$$

The variable $\eta$ stores how much "margin" was left unused earlier, so the rule fires later than the static rule. [Inference] Exact formulations (gain placement, choice of $\theta$, $\lambda$) differ across the literature; the form above is representative, not canonical.

#### Output-Based and Observer-Based Rules

When only $y = Cx$ is measured, a state observer $\hat x$ runs at the controller. The event rule monitors the *output* error $\|y(t_k) - y(t)\|$ against a threshold that includes the observer estimate $\hat x$; the separation principle does not hold automatically for event-triggered implementations, so the observer gain and trigger parameters must be co-designed.

#### Send-on-Delta (Level-Crossing / Lebesgue Sampling)

$$|y(t) - y(t_k)| \ge \Delta$$

Used widely in smart sensors and OPC UA PubSub deadband filtering. It is simple and model-free but gives only *practical* stability guarantees that depend on $\Delta$.

#### Model-Based Event-Triggered Control

Between events, the controller propagates a copy of the plant model, $\dot{\hat x} = A\hat x + Bu$, and the sensor transmits only when $\|x - \hat x\| > \bar\sigma\|x\|$. A good model drastically lowers event rate relative to ZOH, since the "error" is model mismatch rather than raw state drift. This pattern maps directly onto a **digital twin** that runs alongside the physical asset.

### Periodic Event-Triggered Control (PETC)

Continuous monitoring of $e(t)$ is rarely available on digital platforms. PETC checks the condition only at multiples of a base period $h$:

$$t_{k+1} = \inf\{\, jh > t_k \;:\; \xi(jh)^\top Q_\xi\, \xi(jh) > 0 \,\}, \qquad \xi = \begin{bmatrix} x(jh) \\ x(t_k)\end{bmatrix}.$$

A frequently used special case is the relative rule evaluated at $jh$:

$$\|x(t_k) - x(jh)\| > \bar\sigma\,\|x(jh)\|.$$

**Key Points**

- Sensing/computation runs at period $h$ (aligned with a PLC scan cycle or a TSN cycle), but *communication/actuation* happens only on violations.
- The guarantee of stability must account for inter-sample behavior; the allowable $h$ is bounded by a Lyapunov/LMI (linear matrix inequality) condition.
- This is the form that most directly fits IEC 61131-3 PLC execution.

### Self-Triggered Control

At each event $t_k$, the controller has $x(t_k)$ and must output $t_{k+1}$ **without** measuring anything in between. The prediction can be:

- **Exact (LTI, nominal)**: use the matrix exponential.
- **Bound-based (nonlinear)**: use Lipschitz constants, reachable-set over-approximations, or homogeneity properties of the Lyapunov function to compute a lower bound on the time at which the event rule could first be violated.
- **Robust**: inflate the prediction by a bound on disturbance $\|w\| \le \bar w$ so that the computed $\tau$ is safe for all admissible disturbances.

#### Exact Prediction for LTI Plants

With constant input $u = Kx_k$ on $[t_k, t_k+\tau)$ and $x_k = x(t_k)$:

$$x(t_k + \tau) = \Phi(\tau)\,x_k, \qquad \Phi(\tau) = e^{A\tau} + \left(\int_0^\tau e^{As}\,ds\right) BK.$$

Therefore the error is $e = (I - \Phi(\tau))x_k$ and the event rule depends on $x_k$ only:

$$\tau(x_k) = \inf\Big\{\tau > 0 \;:\; \big\|(I - \Phi(\tau))x_k\big\| \ge \bar\sigma\,\big\|\Phi(\tau)x_k\big\|\Big\}.$$

In practice, $\Phi(\tau)$ is evaluated via the augmented matrix exponential

$$\exp\!\left(\begin{bmatrix} A & B \\ 0 & 0 \end{bmatrix}\tau\right) = \begin{bmatrix} e^{A\tau} & \int_0^\tau e^{As}\,ds\,B \\ 0 & I \end{bmatrix},$$

and the first crossing is found by a grid scan or bisection, with an upper cap $\tau_{\max}$ to bound the worst-case silence period (a *watchdog*).

**Key Points**

- Under a perfect model and no disturbance, the self-triggered schedule coincides with the event-triggered one.
- With model error or disturbance, a pure STC loses guarantees; practical systems add a **hybrid fallback** (a local event-triggered check or a heartbeat at $\tau_{\max}$).
- The prediction cost is paid at the controller (edge/cloud), while the sensor stays in a low-power state.

### Event-Triggered vs. Self-Triggered Control

| Aspect | Event-triggered | Self-triggered |
| --- | --- | --- |
| Trigger evaluated | Continuously (or every $h$) at sensor/controller | Once per update, at controller |
| Sensor duty cycle | High (must monitor) | Low (sleeps between updates) |
| Reaction to unmodeled disturbance | Immediate (error grows → event) | Delayed until the next scheduled update |
| Model dependence | Mild (design-time) | Strong (runtime prediction) |
| Typical inter-event times | Longer (uses actual signals) | Shorter/conservative if bounds are used |
| Best fit | Fast, disturbance-prone loops | Energy-constrained, predictable loops |

### Distributed and Multi-Agent Triggering

For a networked system of $N$ subsystems/agents, each node $i$ keeps its own broadcast state $\hat x_i$ and local error $e_i = \hat x_i - x_i$. A **decentralized** rule uses only local information:

$$\|e_i(t)\|^2 > \sigma_i\, \rho_i\big(\text{local signals}\big), \qquad \sum_i \sigma_i \text{ chosen to preserve the global Lyapunov decrease}.$$

Examples relevant to Industry 4.0: coordinated AGV (automated guided vehicle) fleets, multi-robot cells, smart-grid microgrids, and consensus-based production-line balancing, where each node broadcasts only when its local deviation justifies it. Design issues: asynchronous triggering, scalability of the Zeno-exclusion proof, and the need for neighbor-based rather than global information.

### Delays, Packet Loss, and Network Effects

- **Delay** $\tau_d$ between event generation and actuation: the triggering threshold must be tightened so that stability holds over the worst-case delay; the MIET must exceed $\tau_d$ for the "one update in flight" assumption to hold.
- **Packet loss**: events are *not* periodic, so a lost packet is not automatically detected; designs add acknowledgments or a heartbeat/timeout that forces an update after $\tau_{\max}$.
- **Quantization**: combine with quantizers (e.g., logarithmic); the absolute threshold $\delta$ is then tied to the quantization step.
- **Clock synchronization**: PETC and STC rely on a common time base (IEEE 802.1AS gPTP in TSN); jitter must be included in the margin.

### Industry 4.0 Integration

| Layer / Technology | Role in event-based control |
| --- | --- |
| IEC 61131-3 PLC scan cycle | Natural host for PETC: evaluate the condition each scan, publish only on violation |
| IEC 61499 function blocks | Native event-driven execution model; event inputs/outputs map directly to trigger signals |
| OPC UA PubSub (with deadband / `MonitoredItem` filters) | Send-on-delta publishing of process variables |
| MQTT / MQTT-SN | Publish-on-change telemetry from constrained devices |
| TSN (IEEE 802.1Qbv/Qbu) | Reserve slots for worst-case event bursts, best-effort for the remainder |
| 5G URLLC / WirelessHART | Energy- and spectrum-limited links benefiting from STC |
| Digital twin / edge compute | Hosts the model used for model-based ETC and for STC prediction |

### Implementation Example (Python)

The script below compares four update policies on an unstable second-order plant $\dot x = Ax + Bu$ with $A = \begin{bmatrix}0&1\\1&-0.5\end{bmatrix}$, $B = \begin{bmatrix}0\\1\end{bmatrix}$: periodic sampling, continuous ETC (approximated by 1 ms monitoring), PETC, and exact self-triggered control. The gain $K$ is obtained from an LQR design, and the trigger threshold from the Lyapunov construction above.

**Example**

```python
import numpy as np
from scipy.linalg import expm, solve_continuous_are, solve_continuous_lyapunov

# Plant: unstable 2nd-order LTI
A = np.array([[0., 1.], [1., -0.5]])
B = np.array([[0.], [1.]])
n = 2

# Nominal stabilizing gain (LQR) and Lyapunov matrix for the closed loop
Pare = solve_continuous_are(A, B, np.eye(n), np.array([[1.]]))
K = -B.T @ Pare
AK = A + B @ K
Q = np.eye(n)
P = solve_continuous_lyapunov(AK.T, -Q)

sigma = 0.5
sbar = sigma * np.linalg.eigvalsh(Q).min() / (2 * np.linalg.norm(P @ B @ K, 2))

# Conservative minimum inter-event time bound
a, b = np.linalg.norm(AK, 2), np.linalg.norm(B @ K, 2)
tau_min = ((np.log(1 + sbar) - np.log((a + b * sbar) / a)) / (a - b)
           if abs(a - b) > 1e-9 else sbar / (a * (1 + sbar)))

dt, T = 1e-3, 10.0
N = int(T / dt)
M = np.zeros((n + 1, n + 1)); M[:n, :n] = A; M[:n, n:] = B
Md = expm(M * dt); Ad, Bd = Md[:n, :n], Md[:n, n:]   # exact ZOH discretization
x0 = np.array([1.0, 0.0])

# Precompute Phi(tau) = e^{A tau} + (int_0^tau e^{As} ds) B K on the grid
NMAX = 500                                            # tau_max = 0.5 s watchdog
Phis = np.empty((NMAX, n, n)); Mn = np.eye(n + 1)
for i in range(NMAX):
    Mn = Mn @ Md
    Phis[i] = Mn[:n, :n] + Mn[:n, n:] @ K

def self_trigger_idx(xk):
    xs = Phis @ xk                                    # predicted x(t_k + tau)
    viol = np.linalg.norm(xk - xs, axis=1) > sbar * np.linalg.norm(xs, axis=1)
    return int(np.argmax(viol)) + 1 if viol.any() else NMAX

def simulate(policy, m=1):
    x, xk = x0.copy(), x0.copy()
    ev, J, nxt = [], 0.0, 0
    for i in range(N):
        if policy == "periodic":
            upd = (i % m == 0)
        elif policy == "etc":
            upd = (i == 0) or (np.linalg.norm(xk - x) > sbar * np.linalg.norm(x))
        elif policy == "petc":
            upd = (i == 0) or (i % m == 0 and np.linalg.norm(xk - x) > sbar * np.linalg.norm(x))
        elif policy == "self":
            upd = (i == nxt)
        if upd:
            xk = x.copy(); ev.append(i * dt)
            if policy == "self":
                nxt = i + self_trigger_idx(xk)
        J += float(x @ x) * dt
        x = Ad @ x + Bd @ (K @ xk)
    d = np.diff(ev) if len(ev) > 1 else np.array([np.nan])
    return len(ev), np.linalg.norm(x), J, d.min(), d.max()

print(f"K={K.ravel()}, sbar={sbar:.4f}, tau_min_bound={tau_min*1e3:.3f} ms")
print("policy, updates, |x(T)|, J, min_dt[ms], max_dt[ms]")
for name, pol, m in [("periodic h=10ms", "periodic", 10),
                     ("ETC (1 ms monitoring)", "etc", 1),
                     ("PETC h=20ms", "petc", 20),
                     ("self-triggered", "self", 1)]:
    c, xf, J, dmin, dmax = simulate(pol, m)
    print(f"{name}, {c}, {xf:.2e}, {J:.4f}, {dmin*1e3:.1f}, {dmax*1e3:.1f}")
```

**Output**

```text
K=[-2.41421356 -1.96544664], sbar=0.1623, tau_min_bound=46.778 ms
policy, updates, |x(T)|, J, min_dt[ms], max_dt[ms]
periodic h=10ms, 1000, 3.53e-04, 1.3579, 10.0, 10.0
ETC (1 ms monitoring), 61, 1.73e-04, 1.2964, 119.0, 287.0
PETC h=20ms, 59, 1.68e-04, 1.2934, 120.0, 300.0
self-triggered, 61, 1.73e-04, 1.2964, 119.0, 287.0
```

**Key Points (interpretation)**

- The event-based policies use roughly **6% of the updates** of 10 ms periodic sampling (61 vs. 1000 over 10 s) while reaching a comparable final state and cost $J = \int \|x\|^2\,dt$.
- Observed minimum inter-event time (119 ms) is well above the analytical lower bound (about 46.8 ms), confirming the bound's conservatism.
- The self-triggered schedule reproduces the ETC schedule exactly because the model is perfect and no disturbance acts; this equality is *not* expected under model mismatch.
- PETC at $h = 20$ ms gives nearly the same update count, with checks on a coarse grid only.
- Numerical values depend on the plant, $\sigma$, $Q$, and the 1 ms simulation grid; they are illustrative rather than universal.

### Architecture Diagrams

Event-triggered control loop with continuous or periodic monitoring:

```mermaid
flowchart LR
    P[Plant] -->|x t| S[Sensor + Event Generator]
    S -->|"x(t_k) only on event"| N[Network / TSN / 5G]
    N --> C[Controller]
    C -->|"u = K x(t_k)"| Z[ZOH Actuator]
    Z -->|u t| P
    S -. "e = x(t_k) - x(t) > sigma_bar * norm(x)" .-> S
```

Self-triggered control loop:

```mermaid
flowchart LR
    P[Plant] -->|"x(t_k)"| S[Sensor sleeps between updates]
    S --> N[Network]
    N --> C[Controller + Model]
    C -->|"tau = g(x(t_k))"| SCH[Next-update scheduler]
    SCH -->|"wake at t_k + tau"| S
    C -->|"u = K x(t_k)"| Z[ZOH Actuator]
    Z --> P
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<title>Periodic vs Event-Triggered Updates (svg_diagram)</title>
<text x="320" y="18" text-anchor="middle" font-weight="bold">Periodic vs Event-Triggered Updates (svg_diagram)</text>
<line x1="50" y1="90" x2="610" y2="90" stroke="#444" stroke-width="1.5" />
<text x="50" y="50" font-weight="bold">Periodic (fixed h)</text>
<g stroke="#1f77b4" stroke-width="2">
<line x1="60" y1="75" x2="60" y2="90" /><line x1="90" y1="75" x2="90" y2="90" />
<line x1="120" y1="75" x2="120" y2="90" /><line x1="150" y1="75" x2="150" y2="90" />
<line x1="180" y1="75" x2="180" y2="90" /><line x1="210" y1="75" x2="210" y2="90" />
<line x1="240" y1="75" x2="240" y2="90" /><line x1="270" y1="75" x2="270" y2="90" />
<line x1="300" y1="75" x2="300" y2="90" /><line x1="330" y1="75" x2="330" y2="90" />
<line x1="360" y1="75" x2="360" y2="90" /><line x1="390" y1="75" x2="390" y2="90" />
<line x1="420" y1="75" x2="420" y2="90" /><line x1="450" y1="75" x2="450" y2="90" />
<line x1="480" y1="75" x2="480" y2="90" /><line x1="510" y1="75" x2="510" y2="90" />
<line x1="540" y1="75" x2="540" y2="90" /><line x1="570" y1="75" x2="570" y2="90" />
<line x1="600" y1="75" x2="600" y2="90" />
</g>
<line x1="50" y1="210" x2="610" y2="210" stroke="#444" stroke-width="1.5" />
<text x="50" y="140" font-weight="bold">Event-triggered (growing inter-event times as x → 0)</text>
<g stroke="#d62728" stroke-width="2">
<line x1="60" y1="195" x2="60" y2="210" /><line x1="100" y1="195" x2="100" y2="210" />
<line x1="150" y1="195" x2="150" y2="210" /><line x1="215" y1="195" x2="215" y2="210" />
<line x1="300" y1="195" x2="300" y2="210" /><line x1="410" y1="195" x2="410" y2="210" />
<line x1="560" y1="195" x2="560" y2="210" />
</g>
<text x="50" y="235" fill="#444">Illustrative only: tick positions are schematic, not simulation data.</text>
<text x="590" y="108" fill="#444" text-anchor="end">time →</text>
</svg>

### Design Procedure

1. **Model and stabilize**: identify $A, B$ (or $f$), design a stabilizing controller $K$ for the continuous-time loop.
2. **Certify ISS w.r.t. error**: find $V$ and $\alpha, \gamma$ (for LTI: solve the Lyapunov equation).
3. **Choose $\sigma$**: select the trade-off between decay rate and communication rate.
4. **Select the rule family**: relative, mixed, dynamic, PETC, or send-on-delta, depending on available sensing and hardware.
5. **Guarantee a MIET**: analytic bound, dwell time, or PETC period.
6. **Add network safeguards**: heartbeat/watchdog $\tau_{\max}$, delay margin, acknowledgment strategy.
7. **Validate in simulation**: hybrid-system simulation including delays, quantization, and noise.
8. **Deploy**: map to PLC scan cycle, IEC 61499 events, or edge runtime; log event statistics for tuning.

### Common Pitfalls

- **Zeno chattering from sensor noise**: a purely relative rule with a noisy measurement near the origin can trigger rapidly; use an absolute threshold or a dwell time.
- **Assuming the separation principle**: observer-based ETC requires joint design.
- **Ignoring the worst-case silence period**: an ETC with no watchdog can stay silent after sensor failure; always add $\tau_{\max}$.
- **Unmodeled disturbances in STC**: the controller is "blind" between updates; use robust prediction or a hybrid check.
- **Clock jitter in PETC/STC**: unaccounted jitter erodes the Lyapunov margin.
- **Overstating the bound**: the analytical MIET is a safe lower bound, not an estimate of typical behavior.

**Conclusion**

Event-triggered control replaces fixed-rate sampling with a state-dependent communication rule derived from a Lyapunov/ISS argument, cutting network and computing load by an order of magnitude in the numerical example while retaining stability and comparable cost. Self-triggered control removes continuous monitoring by predicting the next update from a model, which suits energy-limited wireless nodes. Periodic event-triggered control bridges both paradigms to real digital hardware such as PLC scan cycles. Behavior in a real deployment depends on model quality, disturbances, delays, and clock accuracy, so every design needs an explicit MIET argument and a watchdog fallback.

**Related Topics**

- Periodic event-triggered control: LMI-based co-design of $h$ and $\sigma$
- Dynamic and adaptive triggering mechanisms
- Output-feedback and observer-based event-triggered control
- Event-triggered model predictive control (MPC)
- Self-triggered control for nonlinear and disturbed systems
- Distributed event-triggered consensus and formation control
- Networked control systems: delays, dropouts, and co-design with TSN scheduling
- Hybrid-systems modeling of event-triggered loops and Zeno analysis
- Event-based state estimation (send-on-delta Kalman filtering)
- IEC 61499 event-driven function-block implementation of triggering logic
- Learning-based and data-driven triggering rules