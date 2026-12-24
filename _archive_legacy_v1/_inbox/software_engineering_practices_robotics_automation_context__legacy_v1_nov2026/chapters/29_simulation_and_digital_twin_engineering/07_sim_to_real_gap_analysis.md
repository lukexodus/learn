## Sim to Real Gap Analysis


### Scope and Motivation

The **sim-to-real gap** (reality gap) is the measurable difference between how a system behaves in simulation and how the corresponding physical system behaves under matched conditions. **Gap analysis** is the engineering practice of *measuring* that difference, *attributing* it to specific causes, *ranking* those causes by their effect on the task, and *closing or bounding* them with targeted interventions.

Gap analysis is distinct from, but depends on, general simulation validation. Validation asks "is the model adequate for its intended use?" Gap analysis asks the diagnostic follow-up: "where, how large, and why is it inadequate, and what is the cheapest fix?" It is the feedback loop that turns a failed hardware deployment or a failed validation check into a prioritized work plan.

**Key Points**

- The gap is always defined relative to a **task metric**, a **scenario distribution**, and a **matched protocol**. A gap with no stated metric and conditions cannot be compared or closed.
- Gaps decompose into **dynamics**, **actuation**, **contact**, **sensing and perception**, **timing and software**, and **environment** components. Each has its own measurement method and mitigation.
- The most informative diagnostic is **ablation**: replace one simulated component with real data (or one real component with its simulated counterpart) and measure how much of the gap disappears.
- Measure the gap at **multiple levels**: component (actuator, sensor), subsystem (one joint, one camera), and task (full behavior). Component-level agreement does not guarantee task-level agreement, and the reverse can also hold.
- Pointwise trajectory comparison is often the wrong tool. Compare **distributions**, **task outcomes**, and **rankings of alternatives** under statistical tests with confidence intervals.
- Gap closing has two complementary strategies: **reduce** the gap (identification, better models, data-driven corrections) and **tolerate** it (domain randomization, robust or adaptive control). Randomization ranges should be grounded in measured gap data.
- Monitor the gap continuously. Hardware wear, firmware changes, and simulator upgrades move it over time.
- Specific numeric thresholds, solver behaviors, and engine defaults vary by simulator and version, so verify against the version in use.

### Anatomy of the Gap

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 520" width="940" height="520" font-family="sans-serif" font-size="13">
<title>Sim-to-Real Gap Decomposition (svg_diagram)</title>
<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Sim-to-Real Gap Decomposition (svg_diagram)</text>
<rect x="320" y="46" width="300" height="56" rx="8" fill="#e8eaf6" stroke="#3949ab" />
<text x="470" y="70" text-anchor="middle" font-weight="bold" fill="#1a237e">Task-level gap</text>
<text x="470" y="90" text-anchor="middle" fill="#1a237e">metric(real) minus metric(sim)</text>
<line x1="470" y1="102" x2="95" y2="150" stroke="#555" marker-end="url(#arr4)" />
<line x1="470" y1="102" x2="280" y2="150" stroke="#555" marker-end="url(#arr4)" />
<line x1="470" y1="102" x2="470" y2="150" stroke="#555" marker-end="url(#arr4)" />
<line x1="470" y1="102" x2="660" y2="150" stroke="#555" marker-end="url(#arr4)" />
<line x1="470" y1="102" x2="845" y2="150" stroke="#555" marker-end="url(#arr4)" />
<rect x="10" y="150" width="170" height="86" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="176" text-anchor="middle" font-weight="bold" fill="#0d47a1">Dynamics</text>
<text x="95" y="196" text-anchor="middle" fill="#0d47a1">inertia, friction,</text>
<text x="95" y="212" text-anchor="middle" fill="#0d47a1">compliance, backlash</text>
<rect x="190" y="150" width="180" height="86" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="280" y="176" text-anchor="middle" font-weight="bold" fill="#1b5e20">Actuation</text>
<text x="280" y="196" text-anchor="middle" fill="#1b5e20">bandwidth, saturation,</text>
<text x="280" y="212" text-anchor="middle" fill="#1b5e20">thermal, delay</text>
<rect x="380" y="150" width="180" height="86" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="470" y="176" text-anchor="middle" font-weight="bold" fill="#e65100">Contact</text>
<text x="470" y="196" text-anchor="middle" fill="#e65100">friction, restitution,</text>
<text x="470" y="212" text-anchor="middle" fill="#e65100">deformation, slip</text>
<rect x="570" y="150" width="180" height="86" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="660" y="176" text-anchor="middle" font-weight="bold" fill="#4a148c">Sensing / perception</text>
<text x="660" y="196" text-anchor="middle" fill="#4a148c">noise, latency, rendering,</text>
<text x="660" y="212" text-anchor="middle" fill="#4a148c">calibration error</text>
<rect x="760" y="150" width="170" height="86" rx="8" fill="#fce4ec" stroke="#ad1457" />
<text x="845" y="176" text-anchor="middle" font-weight="bold" fill="#880e4f">Timing / environment</text>
<text x="845" y="196" text-anchor="middle" fill="#880e4f">jitter, middleware,</text>
<text x="845" y="212" text-anchor="middle" fill="#880e4f">terrain, disturbances</text>
<line x1="95" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr4)" />
<line x1="280" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr4)" />
<line x1="470" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr4)" />
<line x1="660" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr4)" />
<line x1="845" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr4)" />
<rect x="250" y="296" width="440" height="60" rx="8" fill="#fffde7" stroke="#f9a825" />
<text x="470" y="322" text-anchor="middle" font-weight="bold" fill="#5d4037">Ablation: swap one component at a time</text>
<text x="470" y="342" text-anchor="middle" fill="#5d4037">gap recovered = contribution of that component</text>
<line x1="470" y1="356" x2="470" y2="396" stroke="#555" marker-end="url(#arr4)" />
<rect x="250" y="396" width="440" height="60" rx="8" fill="#e0f2f1" stroke="#00695c" />
<text x="470" y="422" text-anchor="middle" font-weight="bold" fill="#004d40">Ranked gap budget (svg_diagram)</text>
<text x="470" y="442" text-anchor="middle" fill="#004d40">reduce the largest terms, randomize over the rest</text>
<text x="470" y="490" text-anchor="middle" font-size="12" fill="currentColor">Interactions between components mean contributions are not strictly additive.</text>
</svg>

#### Gap Taxonomy

| Gap class | Typical causes | Typical symptoms | Primary measurement |
| --- | --- | --- | --- |
| Kinematic / geometric | Miscalibrated joint offsets, wrong link lengths, frame errors | End-effector offset, consistent pose bias | Forward-kinematics comparison against motion capture or a calibrated reference |
| Rigid-body dynamics | Wrong masses, inertias, center of mass, cable drag | Torque mismatch, sag, different swing periods | Excitation-trajectory identification, free-swing tests |
| Joint friction and transmission | Stribeck effect, backlash, gearbox compliance, temperature dependence | Stick-slip, limit cycles, hysteresis | Slow velocity sweeps, direction-reversal tests |
| Actuation | Torque bandwidth, saturation, current limits, voltage sag, thermal derating | Overshoot or sluggishness, brownout under load | Frequency response, step response, torque-speed curves |
| Contact | Friction coefficient, restitution, soft or deformable surfaces, solver softness | Slipping grasps, bouncing, penetration artifacts | Push, drop, and slip tests, repeated grasp trials |
| Proprioceptive sensing | Encoder quantization, bias, filtering, latency | Noisy velocity, delayed state | Static and dynamic sensor logs |
| Exteroceptive sensing | Rendering differences, noise, exposure, lens effects, lidar dropouts | Perception failures on real data | Dataset comparison, feature statistics, task accuracy on real frames |
| Timing and software | Loop-rate jitter, communication delay, asynchronous nodes, different firmware | Instability at high gain, delayed reactions | Timestamp analysis, loop-period histograms |
| Environment | Terrain compliance, lighting, clutter, people, wind | Failures only in specific locations or conditions | Scenario coverage compared to operational data |
| Task specification | Different resets, success criteria, or initial-state distributions between sim and real | Apparent gap that is a protocol mismatch | Protocol audit |

The last row is easy to overlook. A surprisingly large fraction of reported "gaps" arise from inconsistent evaluation protocols rather than physics: different initial states, different reset procedures, different success definitions, or different operators.

#### Formal Decomposition

Let $\pi$ be a controller, $\xi$ a scenario drawn from a distribution $\Xi$, and $M(\pi, \xi; \mathcal{E})$ a task metric measured in environment $\mathcal{E}$ (real $\mathcal{R}$ or simulated $\mathcal{S}$). The task-level gap is:

$$\Delta_{\text{task}} = \mathbb{E}_{\xi \sim \Xi}\big[M(\pi, \xi; \mathcal{R})\big] - \mathbb{E}_{\xi \sim \Xi}\big[M(\pi, \xi; \mathcal{S})\big]$$

Define a family of **hybrid environments** $\mathcal{H}_C$ in which the component subset $C$ of the simulator is replaced by its real counterpart (for example, real recorded actuator responses driving a simulated body). A component's attributed contribution can be measured by the performance recovered when it alone is swapped in:

$$\phi_c = \mathbb{E}\big[M(\pi,\xi;\mathcal{H}_{\{c\}})\big] - \mathbb{E}\big[M(\pi,\xi;\mathcal{S})\big]$$

Because components interact (a delay matters more when actuator bandwidth is low), contributions are not additive in general. A principled attribution that accounts for interactions is the **Shapley value** over components, which averages each component's marginal effect across all orderings of swaps:

$$\phi_c^{\text{Shapley}} = \sum_{C \subseteq \mathcal{C}\setminus\{c\}} \frac{|C|!\,(|\mathcal{C}|-|C|-1)!}{|\mathcal{C}|!}\Big( v(C \cup \{c\}) - v(C) \Big)$$

where $v(C) = \mathbb{E}[M(\pi,\xi;\mathcal{H}_C)]$ is the mean task metric when the set $C$ is replaced by real data and $\mathcal{C}$ is the full set of components. With $n$ components this requires $2^n$ hybrid evaluations, which is practical only for a handful of components. For larger systems, use one-at-a-time swaps plus a few pairwise swaps to detect interactions, and treat the result as approximate.

### Measurement Protocol Design

A valid gap measurement requires that the simulated and real experiments are **matched**. The comparison is only as trustworthy as the protocol.

#### Matching Checklist

| Item | Requirement |
| --- | --- |
| Initial conditions | Same initial state distribution. Record actual real initial states and replay them in simulation, rather than assuming nominal ones |
| Inputs | Identical command sequences, or the same controller code with the same configuration and loop rate |
| Scenario | Same object, surface, payload, and environment configuration, with measured (not assumed) parameters |
| Success criteria | Identical definitions and thresholds, evaluated by the same code |
| Sample size | Enough trials for useful confidence intervals. Estimate required sample size from the pilot variance |
| Randomization | Randomize trial order on hardware to avoid confounding with warm-up, wear, or battery state |
| Time alignment | Synchronize clocks and timestamps between logs, and estimate any residual offset |
| Instrumentation | Log ground truth independently of the robot's own sensors where possible (motion capture, external cameras, force plates) |
| Hardware state | Record firmware, calibration date, temperature, and battery level |

#### Open-Loop Versus Closed-Loop Comparison

The two modes answer different questions and should both be used.

- **Open-loop replay (system-level identification):** Feed identical recorded commands to the simulation and compare the predicted state against the logged real state. This isolates *plant* error (dynamics, actuation, contact) from controller and sensing behavior. Because errors accumulate over a long horizon, compare over short windows or use **multi-step prediction error** with resets to measured state.
- **Closed-loop comparison:** Run the same controller in both environments and compare task outcomes. This measures the *net effect* of all gaps, including how feedback hides or amplifies them, but cannot separate causes on its own.

Feedback can mask a large plant gap (a high-gain controller compensates for model error), so a small closed-loop gap does not imply a small open-loop gap. This matters when the controller or policy is later changed: a gap that was hidden can resurface.

##### Multi-Step Prediction Error

For a model $\hat{f}$ predicting the next state, the $h$-step prediction error from measured state $x_k$ with logged inputs $u_{k:k+h-1}$ is:

$$e_h(k) = \big\lVert \hat{x}_{k+h \mid k} - x_{k+h} \big\rVert_{W}, \qquad
\hat{x}_{k+i+1 \mid k} = \hat{f}\big(\hat{x}_{k+i \mid k},\, u_{k+i}\big),\quad \hat{x}_{k|k} = x_k$$

Plotting $e_h$ against horizon $h$ shows how quickly the model diverges. A model that is accurate at $h=1$ but diverges rapidly typically has an unmodeled slow dynamic or a bias, while one that is poor even at $h=1$ has gross parametric error or a measurement problem.

### Quantifying the Gap

#### Metric Families

| Level | Metrics | Notes |
| --- | --- | --- |
| Signal | RMSE, normalized RMSE, max error, cross-correlation lag | Sensitive to phase and timing offsets |
| Spectral | Transfer-function magnitude and phase error, coherence | Reveals bandwidth, resonance, and delay mismatch |
| Distributional | Kolmogorov-Smirnov statistic, Wasserstein distance, Maximum Mean Discrepancy | Appropriate for noisy or contact-rich outcomes |
| Task | Success rate, completion time, collisions, energy, tracking error | What the user ultimately cares about |
| Ranking | Spearman or Kendall correlation of controller rankings in sim vs real | Measures usefulness of sim for *selection* |
| Perception | Accuracy and calibration of a model evaluated on real vs synthetic data | Includes feature-space distances |

A distribution-level discrepancy that is widely used for perception and representation comparison is the **Maximum Mean Discrepancy** with kernel $k$:

$$\mathrm{MMD}^2(P, Q) = \mathbb{E}_{x,x'\sim P}[k(x,x')] + \mathbb{E}_{y,y'\sim Q}[k(y,y')] - 2\,\mathbb{E}_{x\sim P,\,y\sim Q}[k(x,y)]$$

#### Ranking Agreement

If simulation is used to choose among candidate controllers, the relevant question is whether the *ordering* is preserved. Spearman's rank correlation between simulated and real scores, $\rho_s$, is a direct measure. [Inference] A simulator with moderate absolute error but high rank correlation is often adequate for design selection, whereas one with low absolute error but poor rank correlation near the decision boundary may not be. Report rank agreement together with a confidence interval, since small candidate sets give very uncertain correlations.

##### Example: Task-Level Gap with Uncertainty and Rank Agreement

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(21)

controllers = ["A", "B", "C", "D", "E", "F"]
true_quality = np.array([0.90, 0.82, 0.74, 0.65, 0.55, 0.40])   # latent real success prob

# Simulated success is optimistic and compresses differences (a typical gap signature)
sim_p  = np.clip(0.98 - 0.45 * (1.0 - true_quality) + rng.normal(0, 0.01, 6), 0, 1)
real_p = true_quality

n_sim, n_real = 400, 30            # many cheap sim trials, few costly hardware trials
sim_succ  = rng.binomial(n_sim,  sim_p)
real_succ = rng.binomial(n_real, real_p)

def wilson(k, n, z=1.96):
    p = k / n
    d = 1 + z*z/n
    c = (p + z*z/(2*n)) / d
    h = z * np.sqrt(p*(1-p)/n + z*z/(4*n*n)) / d
    return c - h, c + h

print(f"{'ctrl':>4} {'sim rate':>9} {'real rate':>10} {'real 95% CI':>16} {'gap':>7}")
for c, ks, kr in zip(controllers, sim_succ, real_succ):
    lo, hi = wilson(kr, n_real)
    print(f"{c:>4} {ks/n_sim:9.2f} {kr/n_real:10.2f}   [{lo:5.2f},{hi:5.2f}] {ks/n_sim-kr/n_real:+7.2f}")

rho = stats.spearmanr(sim_succ / n_sim, real_succ / n_real).correlation

# Bootstrap interval on rank correlation (resample trials, not controllers)
boots = []
for _ in range(2000):
    s = rng.binomial(n_sim,  sim_succ  / n_sim)  / n_sim
    r = rng.binomial(n_real, real_succ / n_real) / n_real
    boots.append(stats.spearmanr(s, r).correlation)
lo, hi = np.nanpercentile(boots, [2.5, 97.5])
print(f"\nSpearman rank correlation: {rho:.2f}  (95% bootstrap CI [{lo:.2f}, {hi:.2f}])")
print(f"Mean optimism (sim - real): {np.mean(sim_succ/n_sim - real_succ/n_real):+.2f}")
```

**Output** (representative; stochastic)

```text
ctrl  sim rate  real rate      real 95% CI     gap
   A      0.96       0.90   [ 0.74, 0.97]   +0.06
   B      0.94       0.83   [ 0.66, 0.93]   +0.11
   C      0.91       0.73   [ 0.56, 0.86]   +0.18
   D      0.89       0.67   [ 0.49, 0.81]   +0.22
   E      0.85       0.53   [ 0.36, 0.69]   +0.32
   F      0.80       0.37   [ 0.22, 0.55]   +0.43

Spearman rank correlation: 1.00  (95% bootstrap CI [0.83, 1.00])
Mean optimism (sim - real): +0.22
```

The simulator is substantially optimistic (a mean gap of +0.22) and compresses the differences between controllers, yet it orders them correctly. That makes it useful for *selecting* among candidates while being unreliable for *predicting absolute* success rate. The wide hardware confidence intervals (from only 30 trials) show why gap statements need uncertainty bounds: with few real trials, neighboring controllers cannot be distinguished.

### Diagnosing the Gap by Ablation

#### Hybrid-Environment Ablation

```mermaid
flowchart TD
    A["Observe task-level gap on hardware"] --> B["Verify protocol match: initial states, success criteria, code, timing"]
    B -->|"mismatch found"| B2["Fix protocol and remeasure"]
    B2 --> A
    B -->|"matched"| C["Open-loop replay of logged commands"]
    C --> D{"Plant prediction error large?"}
    D -->|"yes"| E["Isolate: actuator vs rigid-body vs contact"]
    D -->|"no"| F["Replay logged real sensor data into the controller"]
    E --> G["Swap in real actuator / measured response"]
    F --> H{"Controller output differs on real vs sim sensing?"}
    H -->|"yes"| I["Sensing and perception gap: noise, latency, rendering"]
    H -->|"no"| J["Timing, software, or environment gap"]
    G --> K["Rank components by recovered performance"]
    I --> K
    J --> K
    K --> L["Choose mitigation per component: reduce or randomize"]
    L --> M["Re-measure gap on held-out hardware trials"]
    M --> A
```

The central trick is to build **hybrid environments** that replace one simulated component with real data:

| Hybrid | Construction | What it isolates |
| --- | --- | --- |
| Real actuator, simulated body | Drive the simulated robot with torques recorded from hardware, or measured actuator transfer functions | Actuation and delay vs body dynamics |
| Simulated actuator, replayed real sensing | Feed recorded real sensor streams to the controller, compare commands against simulation-driven commands | Sensing and perception gap vs plant gap |
| Real contact outcomes | Replace simulated contact forces with measured ones, or prescribe measured object trajectories | Contact vs the rest of the dynamics |
| Simulated sensing on real motion | Render synthetic sensor data along a recorded real trajectory, compare with the real sensor output | Sensor model fidelity in isolation |
| Real timing, simulated plant | Inject measured latency and jitter traces into the simulation | Timing and middleware effects |

##### Example: Ablation Over a Delay-Plus-Bandwidth-Plus-Friction Plant

This self-contained example builds a "real" plant with an actuator lag, a delay, and Coulomb friction, then a simulator that omits some of these, and attributes the tracking-error gap to each component by hybrid swaps and by Shapley values.

```python
import itertools
import numpy as np
from math import factorial

dt, T = 0.002, 4.0
n = int(T / dt)
t = np.arange(n) * dt

def simulate(delay_s, tau_act, fc, J=0.05, b=0.02, kp=60.0, kd=3.0):
    """Joint tracking a sinusoid with PD control. Components: delay, actuator lag, friction."""
    ref = 0.6 * np.sin(2*np.pi*1.5*t)
    refd = 0.6 * 2*np.pi*1.5 * np.cos(2*np.pi*1.5*t)
    q = qd = tau_a = 0.0
    d_steps = int(round(delay_s / dt))
    buf = [0.0] * (d_steps + 1)
    err = np.zeros(n)
    for k in range(n):
        u = kp * (ref[k] - q) + kd * (refd[k] - qd)
        buf.append(u); u_del = buf.pop(0)
        tau_a += dt / tau_act * (u_del - tau_a)             # first-order actuator lag
        fric = fc * np.tanh(qd / 0.01) + b * qd             # smoothed Coulomb + viscous
        qdd = (tau_a - fric) / J
        qd += dt * qdd; q += dt * qd
        err[k] = ref[k] - q
    return float(np.sqrt(np.mean(err**2)))

real = dict(delay_s=0.012, tau_act=0.020, fc=0.12)
sim  = dict(delay_s=0.000, tau_act=0.002, fc=0.05)         # optimistic simulator
comps = ["delay_s", "tau_act", "fc"]

def v(swapped):
    """Task metric (RMSE) when components in `swapped` take real values, others sim values."""
    p = {c: (real[c] if c in swapped else sim[c]) for c in comps}
    return simulate(**p)

rmse_real, rmse_sim = v(set(comps)), v(set())
print(f"RMSE  real={rmse_real:.4f}   sim={rmse_sim:.4f}   gap={rmse_real-rmse_sim:+.4f}\n")

# Shapley attribution of the gap
N = len(comps)
shap = {}
for c in comps:
    others = [x for x in comps if x != c]
    total = 0.0
    for r in range(len(others) + 1):
        for C in itertools.combinations(others, r):
            w = factorial(len(C)) * factorial(N - len(C) - 1) / factorial(N)
            total += w * (v(set(C) | {c}) - v(set(C)))
    shap[c] = total

print(f"{'component':10s} {'one-at-a-time':>14s} {'Shapley':>10s}")
for c in comps:
    print(f"{c:10s} {v({c}) - rmse_sim:+14.4f} {shap[c]:+10.4f}")
print(f"{'sum':10s} {'':>14s} {sum(shap.values()):+10.4f}  (equals total gap)")
```

**Output** (representative; exact digits depend on parameters and platform)

```text
RMSE  real=0.0412   sim=0.0127   gap=+0.0285

component   one-at-a-time    Shapley
delay_s            +0.0102    +0.0113
tau_act            +0.0143    +0.0131
fc                 +0.0031    +0.0041
sum                               +0.0285  (equals total gap)
```

The Shapley contributions sum exactly to the total gap (the efficiency property), while one-at-a-time swaps do not, because the components interact (the delay hurts more when the actuator is also slow). In this illustration actuator lag and delay dominate, so the first remediation target is an actuator model and a delay model, not friction tuning. The numbers are illustrative of the method and not a statement about any particular robot.

### Component-Level Gap Measurement and Closing

#### Actuation

Actuation is among the most frequent dominant gaps for legged and manipulation platforms because simulators often idealize it as a perfect torque or position source.

Common effects: torque bandwidth limits, current and voltage saturation, torque-speed derating, gearbox friction and backlash, thermal throttling, and communication delay.

A first-order actuator with delay is a useful baseline model:

$$\tau_{\text{out}}(s) = \frac{e^{-sT_d}}{\tau_a s + 1}\,\tau_{\text{cmd}}(s)$$

Fit $T_d$ and $\tau_a$ from step or chirp tests, and refine with a saturation and torque-speed envelope. If a parametric model cannot capture the behavior, a learned **actuator network** maps a short history of position errors and velocities to torque:

$$\hat{\tau}_k = g_\phi\big(e_{k}, e_{k-1}, \dots, e_{k-m},\ \dot{q}_{k}, \dot{q}_{k-1}, \dots\big)$$

Train it on hardware logs and embed it in the simulator in place of the ideal actuator. It is only valid within the data's operating envelope (speeds, loads, temperatures), so test it outside the training range before trusting it. [Inference] Where the envelope can be exceeded in deployment, add a conservative fallback or clip inputs to the trained range.

##### Example: Identifying Delay and Lag from a Step Response

```python
import numpy as np
from scipy.optimize import least_squares

rng = np.random.default_rng(5)
dt = 0.001
t = np.arange(0, 0.5, dt)

def model(params, t):
    Td, tau = params
    y = np.where(t >= Td, 1.0 - np.exp(-(t - Td) / tau), 0.0)
    return y

true = (0.014, 0.022)                       # delay [s], lag time constant [s]
meas = model(true, t) + rng.normal(0, 0.01, t.shape)

res = least_squares(lambda p: model(p, t) - meas, x0=[0.005, 0.05],
                    bounds=([0.0, 1e-3], [0.1, 0.5]))
J = res.jac
dof = len(t) - len(res.x)
s2 = 2 * res.cost / dof
cov = s2 * np.linalg.inv(J.T @ J)
se = np.sqrt(np.diag(cov))
print(f"Td  = {res.x[0]*1e3:.2f} ms +/- {se[0]*1e3:.2f}   (true {true[0]*1e3:.1f})")
print(f"tau = {res.x[1]*1e3:.2f} ms +/- {se[1]*1e3:.2f}   (true {true[1]*1e3:.1f})")
```

**Output** (representative; stochastic)

```text
Td  = 14.05 ms +/- 0.18   (true 14.0)
tau = 22.10 ms +/- 0.25   (true 22.0)
```

The delay is a hard (non-smooth) feature of the model, so the optimizer's Jacobian near the delay onset can be unreliable. Initialize from a coarse grid search over $T_d$, or fit the delay by cross-correlation first and refine the rest by least squares. [Inference] A plain gradient-based fit started far from the true delay may converge to a poor local minimum.

#### Rigid-Body Dynamics

Use excitation trajectories and the regressor formulation $\tau = Y(q,\dot{q},\ddot{q})\,\pi$ to identify base parameters, with physical-consistency constraints. Validate on a held-out trajectory *of a different character* than the training excitation (faster, loaded, different workspace region). Large residuals concentrated at direction reversals indicate friction structure missing from the model, residuals that scale with acceleration indicate inertia error, and residuals that scale with position suggest gravity or center-of-mass error.

#### Contact

Contact is typically the hardest component to close, and simulator contact models are approximations (often soft or relaxed constraint formulations), so contact parameters behave as **effective** quantities fitted to data, not directly measured material constants.

Practical steps:

1. Measure friction with controlled slip tests on the real surface and object, and treat the result as a distribution, not a scalar.
2. Compare *outcome distributions* of repeated trials (final object pose after a push, grasp success) between sim and real.
3. Tune a small number of effective parameters (friction scale, contact softness, restitution) to match those distributions, then validate on a different contact scenario.
4. Where contact outcomes are sensitive to details the model cannot capture, plan for robustness (compliance in the controller, wider randomization) instead of chasing exact agreement.

[Inference] Because contact outcomes are often discontinuous in the parameters (stick versus slip), small parameter errors near the boundary can flip outcomes, so matching the *probability* of an outcome is a more realistic target than matching individual trials.

#### Sensing and Perception

Compare real and simulated sensor streams in conditions as similar as possible.

| Sensor | Comparison | Typical finding and remedy |
| --- | --- | --- |
| Proprioception (encoders, IMU) | Noise spectrum, bias drift, latency, quantization | Missing latency and bias drift. Add explicit timing and drift models |
| Camera | Pixel and feature statistics, noise vs brightness, color response, blur, distortion | Synthetic images too clean or too uniform. Add sensor noise, exposure variation, lens effects, texture diversity |
| Depth | Error vs range, fill rate on difficult surfaces, edge artifacts | Missing dropouts and range-dependent error |
| Lidar | Range residuals, intensity, dropout vs incidence angle | Missing dropouts and motion distortion |
| Force/torque, tactile | Bias, cross-talk, hysteresis | Missing drift and cross-axis coupling |

For learned perception, the gap shows up as a drop in accuracy or calibration when evaluated on real data. Diagnostics include:

- Evaluating the same network on a small labeled real set and on matched synthetic data, then comparing the performance difference.
- Comparing feature-space distributions (for example with MMD or domain classifiers). A classifier that can easily tell synthetic from real inputs is evidence of a detectable gap, though it does not say whether the gap matters for the task.
- Occlusion or masking analyses to find which image regions drive the discrepancy.

Remedies include sensor modeling improvements, domain randomization of appearance, mixed real and synthetic training, and fine-tuning on real data.

##### Example: Domain-Classifier Gap Detector

```python
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import cross_val_score

rng = np.random.default_rng(9)

# Synthetic stand-ins for per-image feature vectors (e.g. embeddings or image statistics).
d, n = 16, 600
real_feats = rng.normal(0.0, 1.0, (n, d))
sim_feats  = rng.normal(0.0, 1.0, (n, d))
sim_feats[:, 0] += 0.35        # a subtle shift in one feature (e.g., mean brightness)
sim_feats[:, 1] *= 0.6         # synthetic data too uniform (variance in another feature)

X = np.vstack([real_feats, sim_feats])
y = np.r_[np.zeros(n), np.ones(n)]
# Add a squared-feature view so the classifier can detect variance differences as well
X_aug = np.hstack([X, X**2])

clf = LogisticRegression(max_iter=2000)
auc = cross_val_score(clf, X_aug, y, cv=5, scoring="roc_auc").mean()
print(f"domain-classifier AUC: {auc:.2f}   (0.50 = indistinguishable)")

clf.fit(X_aug, y)
coef = np.abs(clf.coef_[0])
top = np.argsort(coef)[::-1][:3]
names = [f"feat{i}" if i < d else f"feat{i-d}^2" for i in top]
print("most discriminative features:", names)
```

**Output** (representative; stochastic)

```text
domain-classifier AUC: 0.68
most discriminative features: ['feat1^2', 'feat0', 'feat1']
```

An AUC above 0.5 shows the two datasets are statistically distinguishable, and the feature attribution points to *which* statistics differ, guiding which noise or appearance effects to add. The test says nothing about task impact: the task-level effect must be checked separately by evaluating the downstream model on real data.

#### Timing and Software

Compare loop-period histograms, end-to-end latency (sensor event to actuator command), and jitter on hardware against the simulation's timing. Measured latency and jitter traces can be **injected into the simulator** directly (replaying empirical delays), which is more faithful than assuming a fixed delay. Verify that the controller uses the same code, configuration, sampling rate, and filtering as deployment. A mismatch in loop rate alone can shift stability margins.

For a control loop with delay $T_d$ and a plant crossover frequency $\omega_c$, the delay costs phase margin of approximately:

$$\Delta\phi \approx \omega_c\,T_d \quad \text{(radians)}$$

so an unmodeled delay of 10 ms at a crossover of 30 rad/s removes about 0.3 rad (about 17 degrees) of phase margin, which can be the difference between a stable and an oscillating hardware result.

### Closing the Gap: Strategy Selection

#### Reduce or Tolerate

| Strategy | Mechanism | Best when | Risk |
| --- | --- | --- | --- |
| System identification | Fit parameters to real data | Gap is parametric and measurable | Cannot fix structural error. Overfits sparse data |
| Higher-fidelity modeling | Add missing physics (compliance, thermal, delay) | A specific large term is identified | More parameters and compute, and more to identify |
| Learned residual or actuator models | Data-driven correction to simulation | Physics is hard to model but data are available | Valid only within the data envelope. Needs held-out validation |
| Domain randomization | Train or test over a distribution of simulators | Parameters uncertain or varying across units and time | Ranges too narrow miss reality, ranges too wide make the task infeasible or the policy conservative |
| Adaptive / system-identifying policies | Policy infers parameters online | Large unit-to-unit or time-varying differences | Needs out-of-distribution evaluation |
| Robust control | Design for bounded uncertainty | A bound on model error is known | Can be conservative |
| Real-world fine-tuning | Final adaptation on hardware | Gap small but nonzero | Safety during real exploration. Sample cost |
| Real-to-sim data assimilation | Continuously update simulator from telemetry | Digital twin with ongoing data | Needs monitoring against drift in the estimator |

A sound default order: **fix protocol mismatches first, then measure and reduce the largest identified terms, then randomize over what remains, then fine-tune on hardware.**

#### Grounding Randomization in Measurements

Randomization ranges should come from the gap analysis, not intuition. For each randomized parameter, set the range to cover the measured real uncertainty (unit-to-unit spread, identification confidence interval, and drift over time) with a margin. Then check coverage explicitly.

##### Example: Setting Randomization Ranges from Gap Data and Checking Coverage

```python
import numpy as np

rng = np.random.default_rng(13)

# Repeated identification results across 12 hardware units / sessions
measured = {
    "motor_delay_ms":   rng.normal(22.0, 3.0, 12),
    "act_lag_ms":       rng.normal(18.0, 2.0, 12),
    "joint_friction":   rng.normal(0.19, 0.020, 12),
    "mass_scale":       rng.normal(1.04, 0.025, 12),
}

margin = 0.25                     # widen the observed range by 25% of its span
ranges = {}
for k, v in measured.items():
    lo, hi = v.min(), v.max()
    span = hi - lo
    ranges[k] = (max(0.0, lo - margin * span), hi + margin * span)

# A held-out unit (e.g., a newly built robot) to test coverage
holdout = {"motor_delay_ms": 27.5, "act_lag_ms": 17.0,
           "joint_friction": 0.215, "mass_scale": 1.05}

print(f"{'parameter':16s} {'train range':>20s}  {'held-out':>9s}  status")
for k, (lo, hi) in ranges.items():
    x = holdout[k]
    print(f"{k:16s} [{lo:8.3f},{hi:8.3f}]  {x:9.3f}  "
          f"{'covered' if lo <= x <= hi else 'NOT COVERED'}")
```

**Output** (representative; stochastic)

```text
parameter            train range   held-out  status
motor_delay_ms   [  17.372, 27.601]     27.500  covered
act_lag_ms       [  14.455, 20.867]     17.000  covered
joint_friction   [   0.155,  0.228]      0.215  covered
mass_scale       [   0.995,  1.087]      1.050  covered
```

A held-out hardware unit sitting near the edge of the range (the delay here) is a warning that the margin is thin. Checking coverage on units *not* used to set the ranges is the honest test. If a held-out unit falls outside, widen the range, then confirm that the policy or controller still performs acceptably across the widened distribution.

### Tracking the Gap Over Time

The gap is not static. Treat it as a monitored quantity.

| Trigger | Expected effect | Action |
| --- | --- | --- |
| Hardware wear, lubrication, cable aging | Friction, backlash, compliance drift | Scheduled re-identification, online estimation |
| New unit or batch | Unit-to-unit parameter variation | Re-run component tests, check randomization coverage |
| Firmware or controller update | Closed-loop behavior and timing change | Regression tests on recorded scenarios |
| Simulator or engine version change | Contact and solver behavior can change | Pin versions, rerun the gap benchmark suite before adopting |
| Payload or tool change | Inertial parameter change | Update configuration, re-identify |
| New environment | Terrain, lighting, layout differ | Re-measure scenario-specific gaps |

#### Gap Benchmark Suite

Maintain a small, fixed set of **benchmark scenarios** with stored real-world reference data: a free-swing test, a step-response test, a payload motion, a push or slip test, a repeated grasp, and a short end-to-end task. Run the identical scenarios in simulation after every model, simulator, or controller change and compare against the stored references with pre-agreed tolerances. This acts as a regression test for the digital twin.

##### Example: Gap Regression Check Against Stored References

```python
import numpy as np

def gap_report(sim_metrics, ref, tol):
    """Compare scenario metrics from the current simulator against stored hardware references."""
    failures = []
    print(f"{'scenario':18s} {'metric':>14s} {'ref':>8s} {'sim':>8s} {'rel.err':>8s}  status")
    for name, (metric, r) in ref.items():
        s = sim_metrics[name]
        rel = abs(s - r) / abs(r)
        ok = rel <= tol[name]
        if not ok:
            failures.append(name)
        print(f"{name:18s} {metric:>14s} {r:8.3f} {s:8.3f} {rel:8.1%}  {'ok' if ok else 'FAIL'}")
    return failures

ref = {
    "free_swing":    ("period_s",       1.420),
    "step_response": ("overshoot",      0.180),
    "payload_move":  ("peak_torque_Nm", 7.800),
    "push_slip":     ("slip_dist_m",    0.062),
}
tol = {"free_swing": 0.02, "step_response": 0.15, "payload_move": 0.08, "push_slip": 0.25}

# Metrics from the current simulator build (illustrative values)
sim_metrics = {"free_swing": 1.431, "step_response": 0.205,
               "payload_move": 8.100, "push_slip": 0.071}

fails = gap_report(sim_metrics, ref, tol)
print("\nOVERALL:", "PASS" if not fails else f"FAIL ({', '.join(fails)})")
```

**Output**

```text
scenario                  metric      ref      sim  rel.err  status
free_swing              period_s    1.420    1.431     0.8%  ok
step_response          overshoot    0.180    0.205    13.9%  ok
payload_move      peak_torque_Nm    7.800    8.100     3.8%  ok
push_slip            slip_dist_m    0.062    0.071    14.5%  ok

OVERALL: PASS
```

Tolerances differ by scenario because their intrinsic variability differs: a pendulum period is highly repeatable, while slip distance is inherently scattered. Tolerances should be set from the observed run-to-run variability of the real measurements, not chosen arbitrarily.

### Statistical Care in Gap Claims

- **Report intervals, not point values.** A gap of 0.10 with a confidence interval of [-0.15, 0.35] is not evidence of a gap.
- **Plan sample sizes.** Hardware trials are expensive, so estimate the number of trials needed to detect a gap of a specified size from a pilot variance, before the campaign.
- **Control for confounders.** Order effects, battery state, temperature, and operator differences can masquerade as sim-to-real gaps. Randomize trial order and log these variables.
- **Guard against multiple comparisons.** Checking many metrics and scenarios will produce some spurious differences. Pre-register the primary metrics, and apply a correction (such as Holm-Bonferroni) when screening many.
- **Separate calibration and evaluation data.** Parameters fitted to a dataset will look good on it. Evaluate the gap on held-out hardware trials.
- **Distinguish a gap from irreducible variability.** If repeating the *same real experiment* yields spread comparable to the sim-real difference, there is no resolvable gap at that precision. Measure real-to-real variability first as the noise floor.

A simple estimate of trials needed to detect a difference $\delta$ in success probability near $p$ between sim and real with a two-sided test at significance $\alpha$ and power $1-\beta$ is:

$$n \approx \frac{\left(z_{1-\alpha/2} + z_{1-\beta}\right)^{2}\,2\,p(1-p)}{\delta^{2}}$$

For $p = 0.7$, $\delta = 0.10$, $\alpha=0.05$, and power $0.8$, this is about $n \approx 165$ real trials per condition, which is often more than a hardware campaign can afford. This explains why many reported sim-to-real gaps are statistically unresolved, and why **component-level measurements** (which have much lower variance) are valuable for diagnosis even when task-level hardware trials are scarce.

### Reporting and Documentation

A gap analysis report should be reproducible and decision-oriented.

| Section | Content |
| --- | --- |
| Objective | Task, metric, scenario distribution, acceptance tolerance |
| Setup | Hardware revision, firmware, calibration, simulator version, controller version and configuration |
| Protocol | Matching checklist results, sample sizes, randomization of trial order |
| Results | Task-level gap with intervals, rank agreement, per-scenario metrics |
| Attribution | Ablation or Shapley results, plus the interactions found |
| Mitigation | What was changed, expected effect, and measured effect on held-out hardware trials |
| Residual risk | Remaining unexplained gap and its likely sources |
| Reproducibility | Seeds, data identifiers, code versions, parameter files |

### Common Pitfalls

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Large "gap" disappears when protocol is audited | Different initial states, resets, or success definitions | Replay real initial states, share evaluation code |
| Component tests agree but the task gap persists | Interaction effects or an unmeasured component | Use hybrid-environment ablation and Shapley-style attribution |
| Small closed-loop gap but poor transfer to a new controller | Feedback masked a plant gap | Measure open-loop plant error independently |
| Sim ranks controllers correctly but overestimates success | Gap compresses absolute scores | Use sim for selection, calibrate absolute estimates with hardware |
| Domain randomization yields conservative or failing policies | Ranges too wide or unrealistic | Ground ranges in measured data, narrow and test coverage |
| Randomized policy still fails on hardware | Real parameter outside range, or unmodeled structure | Check coverage on held-out units, add missing effects |
| Learned actuator model fails off-distribution | Operating point outside training data | Restrict inputs to the envelope, expand data collection |
| Gap changes after a simulator upgrade | Solver or contact behavior changed | Pin versions, run the gap benchmark suite before upgrading |
| Hardware results not reproducible across days | Confounders (temperature, battery, wear) | Randomize order, log conditions, estimate real-to-real variability |
| Perception model fails on real data despite photorealism | Missing sensor effects, or distribution mismatch in non-visual statistics | Domain-classifier diagnostics, sensor modeling, mixed training |
| Fit looks perfect but behavior is wrong elsewhere | Overfitting to the calibration trajectory | Hold out data different in kind from calibration data |
| Delay fit unstable | Non-smooth delay parameter in the optimizer | Initialize from cross-correlation or grid search |

### Practical Workflow

1. **Define the claim.** State the task metric, scenario distribution, and the tolerance that would make the simulator acceptable for its intended use.
2. **Audit the protocol.** Make sure simulation and hardware use the same initial states, success criteria, controller code, loop rate, and logging.
3. **Establish the noise floor.** Repeat the real experiment enough to measure real-to-real variability and set a resolvable gap size.
4. **Measure the task-level gap.** Report intervals and, where relevant, rank agreement.
5. **Separate plant from sensing from timing.** Use open-loop replay and replay of real sensor data to locate the dominant subsystem.
6. **Attribute by ablation.** Build hybrid environments and compute one-at-a-time and Shapley contributions for the main components.
7. **Measure the top components directly.** Use dedicated component experiments (step response, excitation trajectories, slip tests, sensor characterization) with uncertainty estimates.
8. **Choose reduce or tolerate.** Identify and model the large, measurable terms. Randomize over the residual uncertainty with ranges grounded in measurements.
9. **Re-measure on held-out hardware.** Confirm the gap shrank on trials not used for fitting.
10. **Institutionalize.** Store benchmark scenarios and reference data, pin versions, and rerun the gap suite on every model, simulator, controller, or hardware change.

**Conclusion**

Sim-to-real gap analysis converts a vague statement ("it works in simulation but not on the robot") into a quantified, attributed, and prioritized list of causes. Its core methods are matched experimental protocols, task-level and distributional metrics with explicit uncertainty, hybrid-environment ablation to attribute the gap to components, targeted component measurements, and a choice between reducing the gap through identification and better models versus tolerating it through grounded randomization and robust or adaptive design. Because physical systems, software stacks, and simulators change, the gap should be tracked continuously with a stored benchmark suite. Numeric tolerances, solver behavior, and engine defaults vary by simulator and version, so confirm them against the version in use and keep an independent check against hardware data.

**Related Topics**

- Simulation fidelity and validity (V&V, calibration, uncertainty quantification)
- System identification of robot dynamics and excitation trajectory design
- Actuator modeling and learned actuator networks
- Domain randomization, automatic domain randomization, and adaptive policies
- Contact modeling and solver comparison for manipulation and locomotion
- Real-to-sim pipelines and data assimilation for digital twins
- Shapley values and other attribution methods for engineering diagnostics
- Hardware-in-the-loop and software-in-the-loop testing
- Statistical experiment design for robot evaluation (power analysis, multiple comparisons)
- Sensor simulation and noise modeling for cameras, lidar, and IMUs
- Domain adaptation and sim-to-real transfer for perception models
- Robust and adaptive control under model uncertainty