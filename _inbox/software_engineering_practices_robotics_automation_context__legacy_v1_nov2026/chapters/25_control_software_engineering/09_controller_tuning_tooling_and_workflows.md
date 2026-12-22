## Controller Tuning Tooling and Workflows


### Overview

**Controller tuning** is the process of choosing controller parameters (gains, filter constants, feedforward terms, limits) so a closed-loop system meets its requirements for tracking accuracy, speed, disturbance rejection, noise sensitivity, actuator effort, and robustness to model error. A **PID controller** computes its command from the error $e = r - y$ (reference minus measurement) as proportional, integral, and derivative action:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\dot{e}(t)$$

An equivalent "standard" form uses an integral time $T_i = K_p/K_i$ and a derivative time $T_d = K_d/K_p$. Many tools report gains in one form and controllers consume the other, so confirming the parameterization is part of every workflow.

**Tooling** covers everything around the tuning decision: data capture, system identification, design calculators, simulation, live parameter editing, performance scoring, regression tests, and tuning records. A **workflow** is the repeatable sequence that turns an untuned axis into a documented, verified controller.

```mermaid
flowchart TD
    A["Readiness and safety checks"] --> B["Instrument and log signals"]
    B --> C["Excite the plant: step, chirp, relay"]
    C --> D["Identify model or measure frequency response"]
    D --> E["Compute initial gains: rules or design tools"]
    E --> F["Validate in simulation"]
    F --> G["Commission on hardware at reduced limits"]
    G --> H["Evaluate: time-domain metrics and margins"]
    H --> I{"Requirements met?"}
    I -- No --> J["Adjust gains, filters, feedforward"]
    J --> G
    I -- Yes --> K["Widen limits, test full envelope and payloads"]
    K --> L["Freeze parameters, version and document"]
    L --> M["Regression tests in CI and periodic re-verification"]
```

**Key Points**

- Tuning is an engineering loop of measure, model, compute, test, and verify. Guessing gains on live hardware is the slowest and riskiest path.
- Good tuning data requires deterministic timing, time-aligned logging of reference, measurement, command, and saturation flags, and excitation large enough to overcome friction and quantization.
- Rule-based formulas (Ziegler–Nichols, Cohen–Coon, SIMC) give starting points. Frequency-domain margins and sensitivity peaks tell you whether those starting points are robust.
- Tuning interacts with discrete-time implementation: sample time, computation delay, derivative filtering, and anti-windup all change the result.
- Every tuning session should end with versioned parameters, a stored dataset, and automated tests that can detect regressions.

---

### Readiness and Safety Before Tuning

Tuning excites the system deliberately and often pushes gains toward the stability boundary, so safety and sanity checks come first.

| Check | Why it matters |
| --- | --- |
| Sign and polarity | A positive command must produce a positive change in the measurement. Reversed polarity turns negative feedback into positive feedback and the axis runs away. Verify at a low current or torque limit. |
| Units and scaling | Gains are meaningful only for known units (rad, m, N·m, A, counts). A scaling error of 10× or 1000× looks like a bad tuning but is a bug. |
| Sensor validity | Confirm encoder direction, resolution, index/homing state, and that readings are finite and within physical range. |
| Loop timing | Measure period and jitter of the control loop. A jittery or overrunning loop makes the plant look time-varying and invalidates identification. |
| Limits in place | Set reduced current/torque limit, velocity limit, software position limits, and a following-error trip before the first excitation. |
| Stop path | Test emergency stop and quick-stop first. Keep a hardware stop within reach for the first closed-loop moves. |
| Feedforward state | Disable feedforward terms while tuning feedback, so feedback behavior can be isolated. Enable them afterward. |
| Mechanical condition | Check backlash, loose couplings, belt tension, and known resonances. Tuning around a mechanical defect produces conservative gains that hide it. |
| Thermal and payload state | Tune at representative temperature and across the payload range, because inertia and friction vary. |
| Disturbance log | Note anything that changes plant behavior: cable drag, gravity direction, contact with the environment. |

**Tuning-mode practice:** run commissioning with deliberately restricted limits (a fraction of rated current, small step sizes, slow velocity cap) and widen them in stages only after each stage passes its checks.

---

### Instrumentation and Data Acquisition

#### Signals to Capture

| Signal | Purpose |
| --- | --- |
| Reference $r$ (after trajectory generator and any filter) | Defines the intended response |
| Measurement $y$ (raw and filtered) | Defines the actual response |
| Error $e$ | Direct input to tuning metrics |
| Controller output $u$ (before and after saturation) | Reveals saturation and windup |
| Individual terms $P$, $I$, $D$, and feedforward | Shows which term drives behavior |
| Saturation, rate-limit, and mode flags | Explains nonlinear behavior |
| Loop timestamps or measured period | Detects jitter and overruns |
| Disturbance proxies (load current, payload ID, temperature) | Explains operating-point dependence |

#### Logging Rules

- **Log at the control rate** (or a known integer fraction) with timestamps generated by the same clock that drives the loop. Resampling later destroys timing information.
- **Never block the control thread to log.** Write to a pre-allocated ring buffer in the real-time context and drain it from a non-real-time thread. Many servo drives also provide a built-in oscilloscope function whose capture is synchronous with the drive's internal loops.
- **Choose the logging rate from the dynamics.** To resolve a closed-loop bandwidth $f_{bw}$, log at roughly 10× that frequency or more. Resonance diagnosis needs more.
- **Store raw data in an open format** (for example, CSV/Parquet for tabular data, or a bag/MCAP-style file for message streams) together with the configuration and parameter set active when it was recorded.
- **Record metadata:** firmware/software version, gains, limits, payload, temperature, and the test procedure. Data without its parameter set cannot be reproduced.

#### Visualization and Analysis Tools

| Category | Examples | Typical use |
| --- | --- | --- |
| Time-series viewers | PlotJuggler, Foxglove, rqt_plot, Grafana, matplotlib notebooks | Overlay $r$, $y$, $u$; zoom into transients; compare runs |
| Recorded-data frameworks | rosbag2 with MCAP or SQLite storage, vendor drive scopes | Capture synchronized multi-topic data |
| Analysis environments | Python (NumPy, SciPy, python-control), MATLAB, Julia ControlSystems.jl, GNU Octave control package | Identification, design, margin analysis |
| Live parameter editors | `ros2 param`, rqt_reconfigure, web dashboards, drive vendor commissioning software | Change gains during a session |
| Simulation | Simulink, Gazebo, MuJoCo, Drake, custom plant models | Pre-validate gains offline |

[Inference] Tool names, capabilities, and file formats vary between versions and vendors. Confirm the feature set of the installed release.

---

### System Identification for Tuning

Model-based tuning begins with a model good enough to predict loop behavior near the crossover frequency. Three experiments cover most needs.

#### Step-Response Identification (FOPDT)

Many axes and process loops are well approximated near their operating point by a **first-order-plus-dead-time (FOPDT)** model:

$$P(s) = \frac{K}{\tau s + 1}e^{-\theta s}$$

where $K$ is the steady-state gain (output change per unit input change), $\tau$ is the time constant, and $\theta$ is the effective dead time. Dead time lumps together true transport delay, sensor and communication latency, computation delay, and unmodeled fast dynamics. For a plant with an integrator (for example, a velocity-commanded position axis), the model is the **integrating-plus-delay** form $P(s) = \dfrac{K'}{s}e^{-\theta s}$, where $K'$ is the output slope per unit input.

**Two-point (Smith) method:** find the times at which the normalized step response first crosses 28.3% and 63.2% of its final change, $t_{28}$ and $t_{63}$:

$$\tau = 1.5\,(t_{63} - t_{28}), \qquad \theta = t_{63} - \tau$$

**Higher-order plants:** the *half rule* approximates a second-order lag by moving half of the smaller time constant into the delay: $\tau_1' = \tau_1 + \tau_2/2$ and $\theta' = \theta + \tau_2/2$, with any further small time constants added to the delay.

**Example**

```python
import numpy as np

def first_crossing(t, f, level):
    """Time of the first upward crossing of `level`, linearly interpolated."""
    idx = np.flatnonzero(f >= level)
    if idx.size == 0:
        raise ValueError("response never reaches the requested level")
    i = idx[0]
    if i == 0:
        return t[0]
    return t[i - 1] + (level - f[i - 1]) * (t[i] - t[i - 1]) / (f[i] - f[i - 1])

def fit_fopdt_two_point(t, y, u_step, t_step):
    """Estimate (K, tau, theta) from a recorded open-loop step response.

    t, y   : time and output arrays (output assumed to start settled)
    u_step : size of the input step
    t_step : time at which the step was applied
    """
    t = np.asarray(t) - t_step
    keep = t >= 0.0
    t, y = t[keep], np.asarray(y)[keep]
    y0 = np.mean(y[: max(5, len(y) // 50)])          # initial level
    y_inf = np.mean(y[-max(5, len(y) // 20):])       # settled tail
    K = (y_inf - y0) / u_step
    frac = (y - y0) / (y_inf - y0)
    t28 = first_crossing(t, frac, 0.283)
    t63 = first_crossing(t, frac, 0.632)
    tau = 1.5 * (t63 - t28)
    theta = max(t63 - tau, 0.0)
    return K, tau, theta
```

Practical guidance for step tests:

- Apply a step large enough to exceed friction deadband and sensor quantization, and small enough to stay in the linear range and within safety limits.
- Run steps in both directions and at more than one operating point. Differences reveal friction asymmetry, gravity loading, or nonlinearity.
- Filter noisy data before computing crossings, or use a least-squares fit (for example, `scipy.optimize.least_squares` on the FOPDT response) instead of two points.
- Identify the plant between the *controller output* and the *measurement*, including actuator, drive, sensor, and filter dynamics.

#### Relay-Feedback Auto-Tuning (Åström–Hägglund)

Replace the controller with a relay of amplitude $d$ (with small hysteresis to reject noise). Most processes settle into a stable limit cycle. Measure the oscillation amplitude $a$ and period $P_u$, then estimate the ultimate gain:

$$K_u \approx \frac{4d}{\pi a}, \qquad P_u = \text{measured oscillation period}$$

This identifies the point where the Nyquist curve crosses the negative real axis, using a short, bounded experiment that keeps the output near the setpoint. It underlies the auto-tune function of many commercial controllers and drives. Output amplitude is controllable through $d$, which makes it safer than increasing gain until sustained oscillation.

#### Frequency-Response Identification

Excite the plant with a sine sweep (chirp), multisine, or PRBS and estimate the frequency response function (FRF). A linear chirp from $f_0$ to $f_1$ over duration $T$ is:

$$x(t) = A\sin\!\Big(2\pi\Big(f_0 t + \frac{f_1 - f_0}{2T}t^2\Big)\Big)$$

The H1 estimator divides the cross-spectrum of input and output by the input auto-spectrum, and the coherence indicates how trustworthy each frequency bin is:

$$\hat{H}(f) = \frac{P_{uy}(f)}{P_{uu}(f)}, \qquad \gamma^2(f) = \frac{|P_{uy}(f)|^2}{P_{uu}(f)\,P_{yy}(f)}$$

```python
from scipy import signal

def estimate_frf(u, y, fs, nperseg=4096):
    f, Puu = signal.welch(u, fs, nperseg=nperseg)
    _, Puy = signal.csd(u, y, fs, nperseg=nperseg)   # SciPy convention: conj(U) * Y
    _, coh = signal.coherence(u, y, fs, nperseg=nperseg)
    H = Puy / Puu
    return f, H, coh   # trust bins where coh is close to 1
```

Frequency-response data directly exposes resonances, anti-resonances, delay-induced phase roll-off, and the achievable crossover frequency, none of which an FOPDT fit shows.

**Closed-loop identification caution:** when the loop must stay closed (unstable plant, vertical axis under gravity), inject the excitation at the controller output summing point and use the signal *after* injection as the plant input $u$. Using the reference as the input produces the closed-loop transfer function, not the plant.

#### Excitation Design Summary

| Experiment | Reveals | Cost/risk | Notes |
| --- | --- | --- | --- |
| Open-loop step | $K,\tau,\theta$ | Low, unless the plant is integrating or unstable | Quick; sensitive to noise and nonlinearity |
| Closed-loop step | Overall loop quality | Low | Direct performance evidence, but not a plant model |
| Relay feedback | $K_u, P_u$ | Low to moderate | Needs limit cycle; friction can distort it |
| Chirp / multisine | Full FRF, resonances | Moderate | Needs amplitude planning and averaging |
| PRBS | Broadband FRF | Moderate | Good for identification toolboxes |
| Disturbance injection | Load-disturbance response | Moderate | Tests rejection directly |

---

### Tuning Methods and Rules

#### Selecting a Method

```mermaid
flowchart TD
    A["Need initial gains"] --> B{"Model or FRF available?"}
    B -- No --> C{"Safe to oscillate or run relay test?"}
    C -- Yes --> D["Ultimate-gain or relay method"]
    C -- No --> E["Manual tuning at reduced limits"]
    B -- Yes --> F{"Plant close to FOPDT?"}
    F -- Yes --> G["SIMC / IMC / lambda rules"]
    F -- No --> H{"Resonances or high order?"}
    H -- Yes --> I["Loop shaping with notch and margin targets"]
    H -- No --> J["Pole placement or optimization-based design"]
    D --> K["Verify margins and step response"]
    E --> K
    G --> K
    I --> K
    J --> K
```

#### Empirical Rules from an FOPDT Model

| Method | Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- | --- |
| Ziegler–Nichols (reaction curve) | P | $\dfrac{\tau}{K\theta}$ | n/a | n/a |
| Ziegler–Nichols (reaction curve) | PI | $\dfrac{0.9\,\tau}{K\theta}$ | $3.33\,\theta$ | n/a |
| Ziegler–Nichols (reaction curve) | PID | $\dfrac{1.2\,\tau}{K\theta}$ | $2\theta$ | $0.5\,\theta$ |
| Cohen–Coon | PI | $\dfrac{1}{K}\dfrac{\tau}{\theta}\Big(0.9+\dfrac{\theta}{12\tau}\Big)$ | $\theta\,\dfrac{30+3\theta/\tau}{9+20\theta/\tau}$ | n/a |
| SIMC | PI | $\dfrac{\tau}{K(\tau_c+\theta)}$ | $\min\{\tau,\,4(\tau_c+\theta)\}$ | n/a |

SIMC (Skogestad's IMC-derived rules) has one explicit tuning knob, the desired closed-loop time constant $\tau_c$. Setting $\tau_c=\theta$ is a commonly recommended compromise between speed and robustness. A smaller $\tau_c$ gives faster response and less robustness. For integrating-plus-delay plants, SIMC uses $K_p = \dfrac{1}{K'(\tau_c+\theta)}$ and $T_i = 4(\tau_c+\theta)$.

#### Ultimate-Gain (Closed-Loop) Ziegler–Nichols

Raise proportional gain with integral and derivative off until sustained oscillation occurs at ultimate gain $K_u$ with period $P_u$:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5\,K_u$ | n/a | n/a |
| PI | $0.45\,K_u$ | $P_u/1.2$ | n/a |
| PID | $0.6\,K_u$ | $P_u/2$ | $P_u/8$ |

These rules target quarter-amplitude decay, so they typically give aggressive responses with substantial overshoot and modest robustness. Treat results as a starting point, and verify margins before using them on hardware. Driving a real machine to sustained oscillation can damage it, so a relay test or reduced limits is usually preferable.

**Example**

```python
def simc_pi(K, tau, theta, tau_c=None):
    tau_c = theta if tau_c is None else tau_c
    kp = tau / (K * (tau_c + theta))
    ti = min(tau, 4.0 * (tau_c + theta))
    return kp, ti, kp / ti                      # kp, Ti, ki = kp/Ti

def zn_open_loop_pid(K, tau, theta):
    kp = 1.2 * tau / (K * theta)
    return kp, 2.0 * theta, 0.5 * theta         # kp, Ti, Td

def cohen_coon_pi(K, tau, theta):
    r = theta / tau
    kp = (1.0 / K) * (tau / theta) * (0.9 + r / 12.0)
    ti = theta * (30.0 + 3.0 * r) / (9.0 + 20.0 * r)
    return kp, ti

K, tau, theta = 2.0, 5.0, 1.0
kp, ti, ki = simc_pi(K, tau, theta)
print(f"SIMC PI : kp={kp:.3f} Ti={ti:.3f} ki={ki:.3f}")
kp, ti, td = zn_open_loop_pid(K, tau, theta)
print(f"ZN  PID : kp={kp:.3f} Ti={ti:.3f} Td={td:.3f}")
kp, ti = cohen_coon_pi(K, tau, theta)
print(f"CC  PI  : kp={kp:.3f} Ti={ti:.3f}")
```

**Output**

```text
SIMC PI : kp=1.250 Ti=5.000 ki=0.250
ZN  PID : kp=3.000 Ti=2.000 Td=0.500
CC  PI  : kp=2.292 Ti=2.354
```

Hand check for SIMC: with $\tau_c=\theta=1$, $K_p = 5/(2\cdot 2) = 1.25$ and $T_i=\min\{5,\,8\}=5$. The ZN and Cohen–Coon gains are noticeably higher than SIMC's, which is consistent with their more aggressive design targets.

#### Manual Tuning Procedure

When no model is available, a disciplined manual sequence is safer than random adjustment:

1. Set $K_i = K_d = 0$ and use a conservative current/torque limit.
2. Raise $K_p$ in steps while applying small reference steps, until the response becomes oscillatory or noisy, then reduce to roughly half of that value.
3. Add derivative action (or velocity feedback) to damp overshoot, increasing until noise or audible buzz appears, then back off.
4. Add integral action to remove steady-state error, using the smallest $K_i$ that corrects drift in acceptable time.
5. Add feedforward (velocity, acceleration, friction, gravity) to reduce tracking error without raising feedback gain.
6. Test across amplitudes, directions, payloads, and operating points.

| Increasing | Rise time | Overshoot | Settling time | Steady-state error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases | Degrades |
| $K_i$ | Decreases slightly | Increases | Increases | Eliminated for constant references | Degrades |
| $K_d$ | Small change | Decreases | Decreases | No change | Improves, but amplifies noise |

[Inference] The table gives typical trends for well-behaved plants. Delay-dominated, resonant, or nonlinear systems can deviate.

---

### Frequency-Domain Verification and Robustness

Time-domain responses can look acceptable while the loop sits close to instability. Frequency-domain metrics quantify the margin. The **loop transfer function** is $L(s)=C(s)P(s)$ (controller times plant). The **sensitivity** $S$ and **complementary sensitivity** $T$ are:

$$S(s)=\frac{1}{1+L(s)}, \qquad T(s)=\frac{L(s)}{1+L(s)}, \qquad M_s=\max_\omega |S(j\omega)|$$

| Metric | Meaning | Common rule of thumb |
| --- | --- | --- |
| Gain margin (GM) | Factor by which loop gain can rise before instability | At least 2 (6 dB) |
| Phase margin (PM) | Extra phase lag tolerable at crossover | Roughly 30° to 60°, depending on application |
| Delay margin | Extra delay tolerable: $\text{PM (rad)}/\omega_c$ | Compare with worst-case latency and jitter |
| Peak sensitivity $M_s$ | Closest approach of the Nyquist curve to $-1$ | About 1.4 to 2.0 |
| Crossover $\omega_c$ | Where $|L(j\omega)|=1$; closely tied to closed-loop bandwidth | Must stay well below resonances and delay limits |

These are rules of thumb. Acceptable margins depend on plant uncertainty and consequences of failure.

**Effect of delay:** a dead time $\theta$ removes $\omega_c\theta$ radians of phase at crossover. This is why added communication latency, a slower filter, or a one-sample computation delay can turn a good tuning into an oscillatory one.

**Discretization and delay:** a zero-order hold adds about half a sample of equivalent delay, and applying the computed output on the next cycle adds one more sample, so the effective delay is often approximated as $1.5\,T_s$. Include this in the plant model before computing margins. Continuous-time designs transferred to a slow sample rate lose margin.

**Robustness checks to run:**

- Sweep the plant gain and delay by ±20% to ±50% and confirm stability and acceptable margins.
- Re-check at the highest inertia and the lowest inertia expected, and at both friction extremes.
- Confirm that the controller attenuates sensor noise at high frequencies (inspect $|C S|$ or the control sensitivity).

---

### Time-Domain Performance Evaluation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Closed-Loop Step Response Metrics (svg_diagram)</text>
<line x1="60" y1="260" x2="610" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="260" x2="60" y2="40" stroke="currentColor" stroke-width="1.5" />
<rect x="60" y="96.8" width="550" height="6.4" fill="rgba(80,170,120,0.30)" />
<line x1="60" y1="100" x2="610" y2="100" stroke="currentColor" stroke-opacity="0.6" stroke-dasharray="6,4" />
<path d="M60,260 C105,255 140,68 200,68 C250,68 260,108 300,108 C340,108 350,98 380,98 C420,98 440,100 500,100 L610,100" fill="none" stroke="#4a8cdc" stroke-width="2.5" />
<line x1="215" y1="100" x2="215" y2="68" stroke="#d9534f" stroke-width="2" />
<text x="222" y="86" fill="#d9534f">overshoot</text>
<line x1="85" y1="272" x2="160" y2="272" stroke="currentColor" stroke-width="1.5" />
<line x1="85" y1="266" x2="85" y2="278" stroke="currentColor" />
<line x1="160" y1="266" x2="160" y2="278" stroke="currentColor" />
<text x="122" y="292" text-anchor="middle" fill="currentColor">rise time (10% to 90%)</text>
<line x1="335" y1="60" x2="335" y2="260" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.7" />
<text x="340" y="56" fill="currentColor">settling time (enters band for good)</text>
<text x="612" y="94" text-anchor="end" fill="currentColor">setpoint</text>
<text x="612" y="116" text-anchor="end" fill="currentColor">±2% band</text>
<text x="600" y="278" text-anchor="end" fill="currentColor">time</text>
<text x="68" y="52" fill="currentColor">output</text>
</svg>

#### Standard Metrics

| Metric | Definition |
| --- | --- |
| Rise time | Time to go from 10% to 90% of the final change |
| Percent overshoot | $100\,(y_{peak}-y_{final})/(y_{final}-y_{initial})$ |
| Settling time | Time after which the response stays within a tolerance band (commonly ±2% or ±5%) |
| Steady-state error | Final difference between reference and measurement |
| Peak tracking error | Largest $|e|$ during a trajectory |
| IAE | $\int_0^T |e|\,dt$, total absolute error |
| ISE | $\int_0^T e^2\,dt$, penalizes large errors heavily |
| ITAE | $\int_0^T t\,|e|\,dt$, penalizes errors that persist late |
| Total variation of $u$ | $\sum_k |u_k-u_{k-1}|$, a proxy for actuator wear and noise amplification |
| Saturation fraction | Share of time the command is clipped |

A tuning that only minimizes error will often trade away noise sensitivity and actuator effort, so score tracking and effort together.

**Example**

```python
import numpy as np

def step_metrics(t, y, r, band=0.02):
    """Metrics for a step from y[0] to reference r (assumes r != y[0])."""
    t, y = np.asarray(t, float), np.asarray(y, float)
    y0, span = y[0], r - y[0]
    f = (y - y0) / span                              # normalized response
    def cross(level):
        idx = np.flatnonzero(f >= level)
        return t[idx[0]] if idx.size else np.nan
    rise = cross(0.9) - cross(0.1)
    overshoot = max(0.0, 100.0 * (f.max() - 1.0))
    outside = np.flatnonzero(np.abs(f - 1.0) > band)
    if outside.size == 0:
        settling = t[0]
    elif outside[-1] + 1 < len(t):
        settling = t[outside[-1] + 1]
    else:
        settling = np.nan                            # never settled in the record
    e = r - y
    dt = np.diff(t, prepend=t[0])
    return {
        "rise_time": rise,
        "overshoot_pct": overshoot,
        "settling_time": settling,
        "iae": float(np.sum(np.abs(e) * dt)),
        "itae": float(np.sum(t * np.abs(e) * dt)),
        "final_error": float(e[-1]),
    }
```

Evaluate metrics for each axis, direction, amplitude, and payload, and keep the worst case, not the average.

---

### Cascaded and Multi-Axis Tuning Order

A **cascaded** servo has nested loops: an inner current (torque) loop, a velocity loop around it, and a position loop outside. Each outer loop treats the inner loop as an approximately unity-gain actuator, which holds only if the inner loop is meaningfully faster.

```mermaid
flowchart LR
    A["1. Current loop: step test, verify bandwidth"] --> B["2. Velocity loop: tune with position loop open"]
    B --> C["3. Position loop: tune with inner loops closed"]
    C --> D["4. Feedforward: velocity, acceleration, friction, gravity"]
    D --> E["5. Notch / low-pass filters for resonances"]
    E --> F["6. Re-verify all loops and full motion envelope"]
```

- **Tune from the inside out.** Verify each inner loop before closing the next.
- **Keep bandwidth separation** of roughly 3× to 10× between successive loops, depending on required phase margin.
- **Re-check inner loops after adding filters** to the outer loop, because filters add lag that moves the effective crossover.
- **Multi-axis robots:** inertia seen by each joint depends on the pose of the other joints, and gravity torque varies with configuration. Tune at the worst-case (highest inertia) pose for stability and verify at the lightest pose for noise and chatter. If one fixed tuning cannot cover the range, use gain scheduling on a measured or computed variable (such as effective inertia), with smooth interpolation and bounded gain changes.
- **Coupling:** decoupling by model-based feedforward (computed torque) reduces cross-axis effects. Verify that each joint loop is still tuned for the residual dynamics.

---

### Implementation Details That Change Tuning Results

Tuning tools produce ideal-form gains. The implementation determines whether those gains behave as predicted.

| Implementation element | Effect on tuning |
| --- | --- |
| Derivative on measurement | Avoids derivative kick when the setpoint steps |
| Derivative filter time constant $T_f$ | Limits noise gain at high frequency; adds lag. A common starting point is $T_f \approx T_d/N$ with $N$ between 5 and 20 |
| Setpoint weighting $b$ on the proportional term | Reduces overshoot for reference steps without changing disturbance response |
| Anti-windup (back-calculation or clamping) | Prevents integrator growth while saturated |
| Integrator stored as an output contribution | Changing $K_i$ online does not cause a command jump |
| Output saturation and rate limiting | Nonlinear; large steps behave differently than small ones |
| Sample time and computation delay | Reduce phase margin; matter most for fast loops |
| Fixed-point or low-precision arithmetic | Quantization can cause limit cycles and dead zones |

**Example**

```cpp
#include <algorithm>
#include <cmath>

struct PidParams {
    double kp = 0.0, ki = 0.0, kd = 0.0;
    double tf = 0.01;           // derivative filter time constant [s]
    double b  = 1.0;            // setpoint weight on P term
    double u_min = -1.0, u_max = 1.0;
    double tt = 1.0;            // anti-windup tracking time constant [s]
};

class Pid {
public:
    explicit Pid(const PidParams& p) : p_(p) {}

    // Returns the saturated command. Call at a fixed rate with dt > 0.
    double update(double r, double y, double dt) noexcept {
        if (!(dt > 0.0) || !std::isfinite(r) || !std::isfinite(y)) return last_u_; // hold on bad input
        if (first_) { y_prev_ = y; first_ = false; }

        const double e = r - y;
        const double p_term = p_.kp * (p_.b * r - y);

        // Filtered derivative on the measurement (not the error)
        const double alpha = p_.tf / (p_.tf + dt);
        const double d_raw = -p_.kd * (y - y_prev_) / dt;
        d_term_ = alpha * d_term_ + (1.0 - alpha) * d_raw;
        y_prev_ = y;

        const double u_unsat = p_term + i_term_ + d_term_;
        const double u = std::clamp(u_unsat, p_.u_min, p_.u_max);

        // Integral stored as an output contribution, with back-calculation anti-windup
        i_term_ += dt * (p_.ki * e + (u - u_unsat) / p_.tt);
        last_u_ = u;
        return u;
    }

    void set_params(const PidParams& p) noexcept { p_ = p; } // apply at a cycle boundary

private:
    PidParams p_;
    double i_term_ = 0.0, d_term_ = 0.0, y_prev_ = 0.0, last_u_ = 0.0;
    bool first_ = true;
};
```

Storing the integrator as a contribution to the output (rather than as a raw $\int e\,dt$) means a live change to $K_i$ does not instantly change $u$, which keeps online tuning bumpless. Parameter updates should still be applied at a cycle boundary and validated before use.

---

### Tooling Landscape

| Need | Representative tools | Notes |
| --- | --- | --- |
| Plant identification | MATLAB System Identification Toolbox, SciPy `signal`/`optimize`, python-control, Julia ControlSystems.jl | FOPDT fitting, FRF estimation, state-space fits |
| Controller design | MATLAB Control System Toolbox and PID Tuner, python-control, Octave control package | Root locus, Bode, loop shaping, automated PID design |
| Time-series inspection | PlotJuggler, Foxglove, rqt_plot, matplotlib | Compare runs; overlay commands, errors, and flags |
| Live gains | `ros2 param`, rqt_reconfigure, vendor commissioning suites, custom dashboards | Edit gains during tests with range checks |
| Drive-side tools | Vendor auto-tune, built-in scope, Bode plot/FRF measurement | Often the best option for current and velocity loops, because they sample at the drive's internal rate |
| Simulation | Simulink, Gazebo, MuJoCo, Drake, custom Python/C++ plant models | Pre-validate gains and test limits safely |
| Optimization | SciPy, CMA-ES libraries, Bayesian optimization libraries | Automated search over gains against a scored cost |
| Experiment management | Version control, structured run folders, notebooks | Reproducible record of what was tried |

[Inference] Vendor auto-tuners are generally convenient and well matched to the drive's own loops, but they may assume rigid loads. Validate their output with a step and a frequency measurement before accepting it, especially on flexible mechanisms.

---

### Live Tuning and Parameter Management

#### ROS 2 and ros2_control Parameters

In ROS 2, controller gains are typically exposed as node parameters, loaded from YAML at startup and editable at runtime:

```yaml
position_controller:
  ros__parameters:
    gains:
      joint1: {p: 40.0, i: 5.0, d: 0.8}
      joint2: {p: 35.0, i: 4.0, d: 0.6}
```

```bash
ros2 param get  /position_controller gains.joint1.p
ros2 param set  /position_controller gains.joint1.p 42.0
ros2 param dump /position_controller > tuned_gains.yaml
```

[Inference] Parameter names, nesting, and which controllers support runtime reconfiguration differ between controllers and distributions (for example, `joint_trajectory_controller` versus `pid_controller` in ros2_controllers). Check the installed controller's documentation.

#### Safe Live-Tuning Practices

- **Declare valid ranges** for every gain and reject out-of-range or non-finite values in the parameter-set callback.
- **Apply changes atomically at a cycle boundary.** Updating $K_p$, $K_i$, and $K_d$ one at a time from separate threads can briefly create an unintended combination.
- **Rate-limit large changes** or ramp them over several cycles, particularly while the axis is moving.
- **Restrict live tuning to a tuning mode** that has reduced limits and requires deliberate entry.
- **Log every change** with a timestamp, old value, new value, and operator, so recorded data can be matched to the active parameters.
- **Keep a known-good parameter set** and provide a one-step rollback.
- **Persist only validated sets.** Writing live edits straight into production configuration is a common source of untested gains reaching a machine.

#### Configuration Management

| Practice | Reason |
| --- | --- |
| Parameters in version-controlled files, not in code constants | Reviewable history and reproducibility |
| One parameter set per hardware variant, with explicit selection | Prevents loading gains for a different motor or gearbox |
| Schema validation at load time | Catches typos, missing joints, wrong units |
| Parameter checksum or version in logs | Links each recorded run to its exact configuration |
| Separate "tuned values" from "limits and safety settings" | Prevents tuning changes from relaxing safety limits |

---

### Optimization-Based and Automated Tuning

When the number of parameters grows (multi-axis, feedforward plus feedback plus filters) or requirements are numeric, an automated search can outperform manual iteration.

**Formulate a cost** that blends tracking, effort, and robustness:

$$J(\boldsymbol{\theta}) = w_1\,\text{IAE} + w_2\,\text{TV}(u) + w_3\,\max(0,\,M_s - M_s^{target})^2 + w_4\,\text{(constraint violations)}$$

| Approach | Description | Considerations |
| --- | --- | --- |
| Gradient-based on a simulation | Differentiate through a model or use finite differences | Efficient, but only as good as the model |
| Derivative-free (CMA-ES, Nelder–Mead, random search) | Evaluate candidate gains in simulation or on hardware | Robust to non-smooth costs; many evaluations |
| Bayesian optimization | Fit a surrogate (such as a Gaussian process) to costs and choose the next trial by an acquisition function | Sample efficient, suited to expensive hardware trials |
| Safe Bayesian optimization | Restrict trials to parameters predicted to be safe | Needed when bad gains could damage equipment |
| Iterative learning control | Refine feedforward over repeated identical trajectories | Gains accuracy for repetitive tasks |
| Model-based design (pole placement, LQR, $H_\infty$) | Compute gains from an explicit model and weights | Strong guarantees if the model is good |

Guidelines for automated tuning on hardware:

- Bound the search space tightly and include a hard stability screen (reject candidates whose measured error or command exceeds limits, and abort immediately).
- Evaluate each candidate on the same reference trajectory and a fixed settling period, and repeat to estimate noise.
- Include a robustness term or evaluate under perturbation. A gain set that is optimal for one nominal run is often fragile.
- Simulation-optimized gains require validation on hardware, because friction, backlash, delay, and sensor noise are usually modeled imperfectly.

---

### Simulation and Hardware-in-the-Loop Workflows

| Stage | What it validates | Limits |
| --- | --- | --- |
| Model-in-the-loop (MIL) | Control law and gains against a plant model | Only as accurate as the model |
| Software-in-the-loop (SIL) | The real controller code against a simulated plant | Does not capture real-time scheduling |
| Hardware-in-the-loop (HIL) | Real controller hardware and timing against a simulated plant | Plant model fidelity still limits conclusions |
| Hardware, unloaded then loaded | Actual dynamics, friction, sensors, and noise | Risk and cost of failures |

To make simulation informative, include the effects that most often break a tuning: dead time (including the sample-and-hold delay), actuator saturation and rate limits, sensor quantization and noise, Coulomb and static friction, backlash, and a representative resonance.

---

### Regression Testing and CI for Controllers

Tuning is not a one-time event. Firmware updates, mechanical changes, and refactors alter loop behavior. Automated tests make that visible.

**Example**

```python
import numpy as np
from collections import deque

def simulate_fopdt_pi(K, tau, theta, kp, ti, r=1.0, dt=0.001, t_end=60.0,
                      u_lim=(-10.0, 10.0)):
    """Discrete PI with back-calculation anti-windup on a FOPDT plant."""
    d = max(1, int(round(theta / dt)))               # delay in samples (>= 1)
    buf = deque([0.0] * d)
    n = int(t_end / dt)
    t = np.arange(n) * dt
    y_log = np.empty(n)
    y = 0.0
    i_term = 0.0
    for k in range(n):
        e = r - y
        u_unsat = kp * e + i_term
        u = min(max(u_unsat, u_lim[0]), u_lim[1])
        i_term += dt * (kp / ti * e + (u - u_unsat) / ti)
        buf.append(u)
        u_delayed = buf.popleft()
        y += dt * (K * u_delayed - y) / tau          # forward-Euler plant update
        y_log[k] = y
    return t, y_log

SPEC = {"overshoot_pct": 25.0, "settling_time": 40.0, "final_error": 0.02}  # from requirements

def test_step_response_meets_spec():
    t, y = simulate_fopdt_pi(K=2.0, tau=5.0, theta=1.0, kp=1.25, ti=5.0)
    m = step_metrics(t, y, r=1.0)                    # metric helper from the evaluation section
    assert m["overshoot_pct"] <= SPEC["overshoot_pct"]
    assert m["settling_time"] <= SPEC["settling_time"]
    assert abs(m["final_error"]) <= SPEC["final_error"]
```

The threshold values in `SPEC` are illustrative placeholders. Derive real thresholds from the application requirements, and treat test failures as a prompt to inspect the response, not only to loosen the limit.

**What to automate:**

- Step and trajectory-tracking tests in simulation, with metrics compared to numeric limits and to a stored baseline.
- Robustness sweeps (plant gain, delay, inertia, friction) asserting stability and minimum margins.
- Static checks on parameter files: ranges, units, completeness for every joint, and forbidden changes to safety limits.
- Nightly or pre-release HIL runs that record data and plot response overlays against the previous release.
- Timing tests: assert that loop period, jitter, and computation time stay within budget, because a timing regression can look like a tuning problem.

---

### Documentation and Traceability

A tuning record should let another engineer reproduce and audit the result. A practical template:

| Field | Content |
| --- | --- |
| Identification | Axis/joint, hardware revision, firmware/software version, date, operator |
| Conditions | Payload, temperature, supply voltage, mechanical configuration, limits used |
| Data | Location and checksum of raw logs for each experiment |
| Model | Identified parameters ($K,\tau,\theta$ or FRF), fit quality, validity range |
| Method | Rule or design method used, target margins, design knobs ($\tau_c$, bandwidth, $N$) |
| Final parameters | Gains, filters, feedforward terms, limits, with units and form (parallel or standard) |
| Results | Metrics, margins, worst-case operating point, comparison with requirements |
| Known limitations | Operating regions with weaker performance, mechanical issues, pending items |
| Approval | Reviewer and sign-off, plus rollback parameter set |

---

### Troubleshooting Guide

| Symptom | Likely causes | Typical actions |
| --- | --- | --- |
| High-frequency buzz or audible noise | $K_d$ or $K_p$ too high, noisy sensor, unfiltered derivative, structural resonance | Lower gain, increase derivative filter, add notch or low-pass, improve sensor signal |
| Oscillation at a mid frequency | Too little phase margin, delay larger than assumed | Reduce $K_p$, verify loop delay, add lead or derivative action |
| Slow oscillation (low frequency) | Integral gain too high for the available phase | Raise $T_i$ (reduce $K_i$) |
| Slow creep toward setpoint | $K_i$ too low, or friction | Increase $K_i$ moderately, add friction feedforward |
| Hunting around setpoint (limit cycle) | Static friction with integral action, encoder quantization | Apply a deadband, reduce $K_i$, add dither, improve resolution |
| Large overshoot after saturation | Integrator windup | Add or fix anti-windup, limit step size or reference rate |
| Good in one pose, poor in another | Configuration-dependent inertia or gravity | Tune for the worst case, add gravity compensation, schedule gains |
| Tracking error grows with speed | Missing velocity or acceleration feedforward | Add feedforward terms, ensure smooth references |
| Behavior differs between runs | Timing jitter, thermal drift, unlogged parameter changes | Measure loop timing, log parameters, standardize test conditions |
| Instability after a software update | Changed delay, filter, or sample rate | Re-measure delay and margins, rerun regression tests |
| Excellent in simulation, poor on hardware | Unmodeled delay, friction, backlash, noise | Refine the model with measured FRF and friction data, re-tune |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Tuning with loose limits on first power-up | Hardware damage on a bad guess | Staged limits, low current for first closed-loop tests |
| Wrong polarity or scaling | Runaway or meaningless gains | Verify sign and units before any gain adjustment |
| Mixing parallel and standard PID forms | Gains off by $K_p$ or $T_i$ factors | Record the form and convert explicitly |
| Identifying from noisy or saturated data | Biased models and wrong gains | Excite above the noise floor but within the linear range; inspect saturation flags |
| Ignoring sample-and-hold and computation delay | Lower real margins than predicted | Add $\approx 1.5\,T_s$ delay to the model |
| Tuning only at one operating point | Failure at other loads and poses | Test the worst-case and extreme conditions |
| Using aggressive rules (quarter decay) without checking margins | Oscillatory or fragile loops | Compute $M_s$, GM, and PM; reduce gains if needed |
| Differentiating the error with no filter | Derivative kick and noise amplification | Filtered derivative on the measurement |
| No anti-windup | Large overshoot after saturation | Back-calculation or conditional integration |
| Changing several parameters at once | Cannot attribute effects | Change one factor per experiment and log it |
| Tuning feedback with feedforward enabled | Hides feedback weaknesses | Tune feedback alone first, then add feedforward |
| Live edits that never get recorded | Irreproducible results | Log parameter changes; commit tuned sets to version control |
| Optimizing a cost without effort or robustness terms | Noisy, fragile "best" gains | Include actuator effort and margin terms |
| Loop timing not checked | Phantom time-varying behavior | Measure period and jitter before tuning |
| No re-verification after changes | Silent performance regressions | Automate regression tests and periodic hardware checks |

---

**Conclusion**

Effective controller tuning is a workflow built on measurement and verification rather than gain guessing. A sound process starts with readiness and safety checks, captures time-aligned data with deterministic timing, identifies the plant using step, relay, or frequency-response experiments, and computes initial gains from rules or design tools. It then validates those gains in simulation, commissions them on hardware under staged limits, and judges them with both time-domain metrics and frequency-domain margins. Implementation details such as derivative filtering, anti-windup, sample delay, and bumpless parameter updates materially change the outcome and must be included in the design. Cascaded loops are tuned inside out with bandwidth separation, live tuning is range-checked and logged, and optimization can refine larger parameter sets when bounded by safety constraints. Versioned parameters, stored datasets, tuning reports, and automated regression tests make the result reproducible and protect it against later software or hardware changes.

---

**Related Topics**

- Gain scheduling and adaptive control for configuration-dependent plants
- Notch filter, lead-lag, and loop-shaping design for flexible mechanisms
- Feedforward design: friction, gravity, inertia, and computed-torque methods
- Input shaping and vibration suppression
- Impedance and admittance control tuning for contact tasks
- Disturbance observers and two-degree-of-freedom control structures
- Bayesian optimization and safe learning for on-hardware tuning
- Model predictive control tuning (weights, horizons, constraint handling)
- Servo drive commissioning: current-loop auto-tune and encoder alignment
- Timing analysis, jitter measurement, and real-time Linux for control loops
- Statistical process control and long-term performance monitoring of tuned loops
- Hardware-in-the-loop test benches and plant model validation