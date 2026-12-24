## Simulation Fidelity and Validity


### Scope and Motivation

**Simulation fidelity** is the degree to which a simulation reproduces the behavior of the real system along the dimensions that matter. **Simulation validity** is the degree to which conclusions drawn from the simulation hold for the real system *for a stated purpose*. The two are related but not identical: a high-fidelity simulator can still be invalid for a question it was never calibrated to answer, and a deliberately low-fidelity model can be perfectly valid for a narrow question (for example, a kinematic model for checking reachability).

In robotics and automation, simulation substitutes for hardware in controller design, perception training, regression testing, safety analysis, and digital-twin operation. Each use makes a different claim about the real world, so each needs its own validity argument.

**Key Points**

- Fidelity is multi-dimensional (geometry, kinematics, dynamics, contact, actuation, sensing, timing, environment, software). More fidelity is not automatically better, because it costs compute, parameters, and identification effort.
- Validity is always relative to an **intended use** and an **application domain**. A model is "valid for X over operating region Y within tolerance Z," never simply "valid."
- The standard vocabulary separates **verification** (is the model implemented correctly?), **validation** (does the model represent reality well enough?), and **accreditation** (is the model approved for the use?).
- The **reality gap** (sim-to-real gap) is the observable discrepancy between simulated and real behavior. It decomposes into parametric error, structural (model-form) error, numerical error, and unmodeled effects.
- Quantitative validation compares *distributions and metrics* from matched experiments, not single trajectories. Chaotic or contact-rich systems diverge pointwise even with a perfect model.
- Uncertainty quantification, sensitivity analysis, and calibration turn "it looks right" into a defensible, auditable claim.
- Validity must be monitored over time: hardware wear, firmware changes, and simulator upgrades can silently invalidate a previously validated model.
- Behavior of numerical solvers, contact models, and default parameters varies by engine and version, so validate against the version actually in use.

### Core Terminology

| Term | Definition | Question it answers |
| --- | --- | --- |
| Fidelity | Closeness of simulated behavior or structure to the real system | "How detailed or accurate is the model?" |
| Validity | Adequacy of the model for a specific purpose and domain | "Can I trust this conclusion?" |
| Verification | Confirming the implementation solves the intended equations correctly | "Did I build the model right?" |
| Validation | Comparing model outputs with real-world data for the intended use | "Did I build the right model?" |
| Calibration | Adjusting model parameters so outputs match measured data | "Which parameter values fit?" |
| Accreditation | Formal acceptance of the model for a defined use | "Is it approved for this decision?" |
| Credibility | Evidence-based confidence in the model's predictive capability | "How much evidence supports it?" |
| Reality gap | Residual discrepancy between simulation and reality | "How far off is it?" |
| Predictive capability | Accuracy on conditions *not* used for calibration | "Does it generalize?" |

Calibration and validation must use **different data**. Fitting parameters and then declaring victory on the same dataset measures overfitting, not validity.

### Dimensions of Fidelity

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 500" width="940" height="500" font-family="sans-serif" font-size="13">
<title>Fidelity Dimensions and Validity Argument (svg_diagram)</title>
<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Fidelity Dimensions and Validity Argument (svg_diagram)</text>
<rect x="320" y="46" width="300" height="56" rx="8" fill="#e8eaf6" stroke="#3949ab" />
<text x="470" y="70" text-anchor="middle" font-weight="bold" fill="#1a237e">Intended use + domain</text>
<text x="470" y="90" text-anchor="middle" fill="#1a237e">decision, tolerance, operating region</text>
<line x1="470" y1="102" x2="110" y2="150" stroke="#555" marker-end="url(#arr3)" />
<line x1="470" y1="102" x2="290" y2="150" stroke="#555" marker-end="url(#arr3)" />
<line x1="470" y1="102" x2="470" y2="150" stroke="#555" marker-end="url(#arr3)" />
<line x1="470" y1="102" x2="650" y2="150" stroke="#555" marker-end="url(#arr3)" />
<line x1="470" y1="102" x2="830" y2="150" stroke="#555" marker-end="url(#arr3)" />
<rect x="20" y="150" width="180" height="76" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="110" y="176" text-anchor="middle" font-weight="bold" fill="#0d47a1">Geometric</text>
<text x="110" y="196" text-anchor="middle" fill="#0d47a1">shape, kinematics,</text>
<text x="110" y="212" text-anchor="middle" fill="#0d47a1">frames, scale</text>
<rect x="200" y="150" width="180" height="76" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="290" y="176" text-anchor="middle" font-weight="bold" fill="#1b5e20">Dynamic</text>
<text x="290" y="196" text-anchor="middle" fill="#1b5e20">inertia, friction,</text>
<text x="290" y="212" text-anchor="middle" fill="#1b5e20">actuators, contact</text>
<rect x="380" y="150" width="180" height="76" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="470" y="176" text-anchor="middle" font-weight="bold" fill="#e65100">Sensing</text>
<text x="470" y="196" text-anchor="middle" fill="#e65100">noise, bias, latency,</text>
<text x="470" y="212" text-anchor="middle" fill="#e65100">rendering, dropouts</text>
<rect x="560" y="150" width="180" height="76" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="650" y="176" text-anchor="middle" font-weight="bold" fill="#4a148c">Temporal / software</text>
<text x="650" y="196" text-anchor="middle" fill="#4a148c">step size, jitter,</text>
<text x="650" y="212" text-anchor="middle" fill="#4a148c">real controller code</text>
<rect x="740" y="150" width="180" height="76" rx="8" fill="#fce4ec" stroke="#ad1457" />
<text x="830" y="176" text-anchor="middle" font-weight="bold" fill="#880e4f">Environment</text>
<text x="830" y="196" text-anchor="middle" fill="#880e4f">terrain, objects,</text>
<text x="830" y="212" text-anchor="middle" fill="#880e4f">humans, disturbances</text>
<line x1="110" y1="226" x2="470" y2="282" stroke="#555" marker-end="url(#arr3)" />
<line x1="290" y1="226" x2="470" y2="282" stroke="#555" marker-end="url(#arr3)" />
<line x1="470" y1="226" x2="470" y2="282" stroke="#555" marker-end="url(#arr3)" />
<line x1="650" y1="226" x2="470" y2="282" stroke="#555" marker-end="url(#arr3)" />
<line x1="830" y1="226" x2="470" y2="282" stroke="#555" marker-end="url(#arr3)" />
<rect x="270" y="282" width="400" height="60" rx="8" fill="#fffde7" stroke="#f9a825" />
<text x="470" y="308" text-anchor="middle" font-weight="bold" fill="#5d4037">Verification + Calibration + Validation</text>
<text x="470" y="328" text-anchor="middle" fill="#5d4037">evidence per dimension, on separate datasets</text>
<line x1="470" y1="342" x2="470" y2="382" stroke="#555" marker-end="url(#arr3)" />
<rect x="270" y="382" width="400" height="60" rx="8" fill="#e0f2f1" stroke="#00695c" />
<text x="470" y="408" text-anchor="middle" font-weight="bold" fill="#004d40">Credibility statement (svg_diagram)</text>
<text x="470" y="428" text-anchor="middle" fill="#004d40">valid for X, over Y, within tolerance Z</text>
<text x="470" y="474" text-anchor="middle" font-size="12" fill="currentColor">Fidelity is spent where the intended use is sensitive, and economized elsewhere.</text>
</svg>

#### Fidelity Taxonomy

| Dimension | Low fidelity | High fidelity | Typical validation evidence |
| --- | --- | --- | --- |
| Geometric | Primitive shapes, nominal dimensions | CAD-accurate meshes, as-built measurements | Metrology, forward-kinematics comparison against motion capture or encoders |
| Kinematic | Ideal joints, no compliance | Backlash, link flexibility, calibrated joint offsets | End-effector position error over a workspace sweep |
| Dynamic | Rigid bodies, nominal inertias | Identified inertias, joint friction, actuator dynamics, cable and gearbox effects | Torque-versus-motion residuals, free-swing and step-response tests |
| Contact | Frictionless or single-coefficient Coulomb | Anisotropic friction, soft contact, compliance, deformable objects | Slip tests, push tests, grasp success statistics |
| Actuation | Ideal torque or position source | Bandwidth limits, saturation, thermal limits, amplifier and communication delay | Frequency response, torque-speed curves |
| Sensing | Ground-truth state | Noise, bias, quantization, latency, calibration error | Statistical comparison of sensor streams |
| Temporal | Fixed ideal step, instantaneous control | Real-time jitter, asynchronous nodes, communication delay | Timestamp analysis, loop-rate histograms |
| Environmental | Flat floor, known objects | Terrain variability, lighting, clutter, people | Scenario coverage compared to operational data |
| Software | Simplified stand-in controller | Production firmware, same middleware and configuration | Software-in-the-loop equivalence tests |

#### Fidelity Is Not One-Dimensional

A common mistake is to treat fidelity as a single slider. A photorealistic renderer on top of a rigid-body model with default friction has high *visual* fidelity and low *dynamic* fidelity. Whether that is acceptable depends on the intended use: it may suffice for training a segmentation network and fail for validating a grasp controller.

A practical framing is to separate:

- **Physical fidelity:** how closely the simulated physics matches reality.
- **Functional fidelity:** whether the simulation provides the same inputs, outputs, and interfaces as the real system, regardless of internal accuracy.
- **Experiential fidelity:** how convincingly the simulation looks and feels to a human operator (relevant for teleoperation training and virtual commissioning).

### Verification, Validation, and Accreditation

#### The V&V Process

```mermaid
flowchart TD
    A["Define intended use, domain, and acceptance tolerance"] --> B["Conceptual model: assumptions, equations, scope"]
    B --> C["Implementation: code, model files, parameters"]
    C --> D["Code verification: unit tests, analytic benchmarks"]
    D --> E["Solution verification: step and mesh convergence, error estimates"]
    E --> F["Calibration on dataset A"]
    F --> G["Validation on independent dataset B"]
    G --> H{"Within tolerance for intended use?"}
    H -->|"no"| I["Diagnose: parametric, structural, numerical, or data error"]
    I --> B
    H -->|"yes"| J["Credibility report and domain of validity"]
    J --> K["Accreditation decision"]
    K --> L["Monitor and revalidate on change or drift"]
    L --> G
```

**Verification** has two parts:

- **Code verification** tests that the software solves the intended equations. Methods include unit tests, comparison with analytic solutions, conservation checks, and method of manufactured solutions.
- **Solution verification** estimates the numerical error of a specific run: time-step convergence, solver iteration convergence, mesh or discretization convergence.

**Validation** compares simulation outputs with experimental data under conditions that match the intended use. **Accreditation** is an organizational decision that the validated model is acceptable for a particular application.

#### Verification Benchmarks with Analytic Answers

Simple systems with closed-form solutions expose integration and modeling errors cheaply. Examples every rigid-body simulator should pass:

| Test | Analytic reference | What it exposes |
| --- | --- | --- |
| Free fall under gravity | $z(t) = z_0 - \tfrac{1}{2} g t^2$ | Gravity constant, integrator order |
| Undamped pendulum, small angle | Period $T \approx 2\pi\sqrt{L/g}$ | Inertia handling, joint axis, energy drift |
| Inclined plane with Coulomb friction | Slip onset at $\tan\theta = \mu$ | Contact model and friction cone |
| Torque-free rigid body | Conserved angular momentum and kinetic energy | Gyroscopic terms, integrator quality |
| Mass-spring-damper | $x(t) = x_0 e^{-\zeta\omega_n t}\cos(\omega_d t)$ | Damping conventions, step-size effects |
| Elastic collision | Restitution relation $v'_\text{rel} = -e\,v_\text{rel}$ | Restitution implementation |

##### Example: Time-Step Convergence and Energy Drift

For a conservative system, total energy should be constant. The drift over a fixed horizon indicates integrator quality. Comparing a first-order scheme (semi-implicit Euler) with a fourth-order scheme (RK4) on a pendulum shows how the order of accuracy appears in practice.

```python
import numpy as np

g, L = 9.81, 1.0

def deriv(s):
    th, w = s
    return np.array([w, -(g / L) * np.sin(th)])

def energy(s):
    th, w = s
    return 0.5 * (L * w) ** 2 + g * L * (1.0 - np.cos(th))   # per unit mass

def step_symplectic_euler(s, dt):
    th, w = s
    w = w - dt * (g / L) * np.sin(th)
    th = th + dt * w
    return np.array([th, w])

def step_rk4(s, dt):
    k1 = deriv(s)
    k2 = deriv(s + 0.5 * dt * k1)
    k3 = deriv(s + 0.5 * dt * k2)
    k4 = deriv(s + dt * k3)
    return s + dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6.0

def max_energy_error(stepper, dt, horizon=20.0):
    s = np.array([1.0, 0.0])
    e0 = energy(s)
    worst = 0.0
    for _ in range(int(horizon / dt)):
        s = stepper(s, dt)
        worst = max(worst, abs(energy(s) - e0) / e0)
    return worst

print(f"{'dt':>8} {'symplectic Euler':>18} {'RK4':>14}")
for dt in (0.02, 0.01, 0.005, 0.0025):
    print(f"{dt:8.4f} {max_energy_error(step_symplectic_euler, dt):18.3e} "
          f"{max_energy_error(step_rk4, dt):14.3e}")
```

**Output** (representative; exact digits depend on the platform's floating-point behavior)

```text
      dt   symplectic Euler            RK4
  0.0200         1.6e-02        4.9e-08
  0.0100         8.0e-03        3.1e-09
  0.0050         4.0e-03        1.9e-10
  0.0025         2.0e-03        1.2e-11
```

Halving the step roughly halves the symplectic Euler error (first order) and reduces the RK4 error by about a factor of 16 (fourth order). The *observed order* of convergence is a standard solution-verification diagnostic:

$$p \approx \frac{\ln\!\big(e(\Delta t) / e(\Delta t/2)\big)}{\ln 2}$$

If the observed order differs from the scheme's theoretical order, suspect a bug, discontinuities (contacts), or a floor from another error source. Symplectic schemes keep energy error bounded rather than drifting, which is why they are favored for long horizons, while RK4 is not symplectic and drifts slowly. Contact events make the true dynamics non-smooth, so formal orders of convergence are typically not achieved in contact-rich simulation. [Inference] In those cases, convergence is better assessed on task-level metrics (for example final object pose) than on energy.

### Sources of the Reality Gap

The discrepancy between a simulated and a real trajectory can be decomposed by cause:

| Source | Description | Example | Mitigation |
| --- | --- | --- | --- |
| Parametric error | Right equations, wrong numbers | Mass off by 8%, friction coefficient guessed | System identification, calibration |
| Structural (model-form) error | Missing or wrong physics | Rigid links where real links flex, Coulomb friction where Stribeck effect matters | Richer model, residual learning, scope restriction |
| Numerical error | Discretization and solver artifacts | Penetration from large step, solver non-convergence, energy drift | Smaller step, more iterations, better integrator |
| Unmodeled effects | Phenomena absent from the model | Cable drag, thermal drift, wear, backlash | Characterize, add, or bound via randomization |
| Input/data error | Wrong boundary conditions or scenario setup | Mis-measured initial state, wrong terrain | Instrumentation, scenario capture |
| Software/timing mismatch | Controller or middleware differs from deployment | Different loop rate, missing communication delay | Software-in-the-loop with production code and timing |
| Sensor/perception gap | Rendering and noise differ from the real sensor | Texture, lighting, noise statistics | Sensor modeling, domain randomization, real-data finetuning |

Conceptually, the observed real output $y$ and simulated output $\hat{y}$ for input $u$ and parameters $\theta$ relate as:

$$y = \hat{y}(u, \theta^{*}) + \underbrace{\delta(u)}_{\text{model discrepancy}} + \varepsilon$$

where $\theta^{*}$ is the best-fitting parameter set, $\delta$ is systematic model discrepancy (structural error), and $\varepsilon$ is measurement noise. Calibration drives parametric error toward zero, but cannot remove $\delta$. A large residual after calibration therefore points to a *structural* problem, not a parameter-tuning problem. This formulation follows the Kennedy-O'Hagan framework for calibrating computer models with discrepancy terms.

### Validation Metrics

#### Choosing Metrics

Metrics should reflect what the intended use depends on. A mean-squared trajectory error is the wrong metric for a grasping task whose success depends on contact timing and force. Common categories:

| Category | Metrics | Suitable for |
| --- | --- | --- |
| Time-series error | RMSE, MAE, normalized RMSE, maximum absolute error | Tracking, joint-space behavior |
| Shape/timing alignment | Dynamic time warping (DTW), cross-correlation lag | Behaviors that agree in shape but differ in phase |
| Frequency domain | Coherence, transfer-function magnitude and phase error | Control design, vibration |
| Distributional | Kolmogorov-Smirnov statistic, Wasserstein distance, KL divergence, histogram overlap | Noise, stochastic outcomes, contact-rich variability |
| Task-level | Success rate, time-to-completion, collision count, energy used | Planning, learning, safety cases |
| Rank/ordering | Spearman correlation of policy or controller rankings across sim and real | Using simulation to choose between designs |
| Interval-based | Fraction of real outputs inside the simulated prediction interval | Uncertainty-aware validation |

For many decision uses, the key question is not "are the numbers identical?" but "does simulation preserve the *ranking* of alternatives, and are the *failure modes* the same?" A simulator that predicts absolute performance poorly but ranks controllers correctly can still be valid for design selection. [Inference] Conversely, a simulator with small average error that misses rare failure modes can be invalid for a safety argument.

#### Acceptance Criteria

An acceptance criterion should be written before the comparison is run, and should include:

1. The **quantity of interest** (for example, peak joint torque during a pick).
2. The **tolerance** (for example, within 10% at the 95th percentile).
3. The **domain** (payload range, speed range, surfaces, temperatures).
4. The **sample size** or number of trials, because small samples give wide confidence intervals.

##### Example: Quantitative Validation Harness

The following script compares a real and a simulated joint trajectory, with time alignment, error metrics, and a distributional comparison over repeated trials. It uses synthetic stand-in data so it runs as shown.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(0)

# --- Synthetic stand-ins for logged data -------------------------------
dt = 0.005
t = np.arange(0.0, 4.0, dt)

def second_order_step(wn, zeta, t):
    wd = wn * np.sqrt(1.0 - zeta**2)
    ph = np.arccos(zeta)
    return 1.0 - np.exp(-zeta * wn * t) / np.sqrt(1.0 - zeta**2) * np.sin(wd * t + ph)

real = second_order_step(wn=9.0, zeta=0.35, t=t)       # "hardware"
sim  = second_order_step(wn=10.0, zeta=0.30, t=t)      # "simulation" with parametric error
real_meas = real + rng.normal(0.0, 0.01, t.shape)      # measurement noise

# --- Time-series metrics ----------------------------------------------
def rmse(a, b):  return float(np.sqrt(np.mean((a - b) ** 2)))
def nrmse(a, b): return rmse(a, b) / float(np.ptp(a))

def best_lag(a, b, max_lag):
    """Lag (samples) of b relative to a that maximizes normalized cross-correlation."""
    a0, b0 = a - a.mean(), b - b.mean()
    lags = np.arange(-max_lag, max_lag + 1)
    scores = []
    for L in lags:
        if L >= 0:
            x, y = a0[L:], b0[:len(b0) - L]
        else:
            x, y = a0[:L], b0[-L:]
        scores.append(np.dot(x, y) / (np.linalg.norm(x) * np.linalg.norm(y)))
    return int(lags[np.argmax(scores)])

print(f"RMSE            : {rmse(real_meas, sim):.4f}")
print(f"NRMSE           : {nrmse(real_meas, sim):.3%}")
print(f"max abs error   : {np.max(np.abs(real_meas - sim)):.4f}")
print(f"best lag [s]    : {best_lag(real_meas, sim, 100) * dt:+.3f}")

# --- Task-level metric over repeated trials ----------------------------
def overshoot(y):  return float(np.max(y) - 1.0)

real_os = np.array([overshoot(second_order_step(9.0 * (1 + rng.normal(0, 0.03)),
                                                0.35 * (1 + rng.normal(0, 0.05)), t)
                              + rng.normal(0, 0.01, t.shape)) for _ in range(40)])
sim_os  = np.array([overshoot(second_order_step(10.0 * (1 + rng.normal(0, 0.03)),
                                                0.30 * (1 + rng.normal(0, 0.05)), t)
                              + rng.normal(0, 0.01, t.shape)) for _ in range(40)])

ks = stats.ks_2samp(real_os, sim_os)
w1 = stats.wasserstein_distance(real_os, sim_os)
print(f"overshoot mean  : real={real_os.mean():.3f}  sim={sim_os.mean():.3f}")
print(f"KS statistic    : {ks.statistic:.3f} (p={ks.pvalue:.2g})")
print(f"Wasserstein-1   : {w1:.3f}")

# --- Bootstrap CI on the mean difference -------------------------------
diffs = []
for _ in range(2000):
    a = rng.choice(real_os, real_os.size, replace=True)
    b = rng.choice(sim_os, sim_os.size, replace=True)
    diffs.append(b.mean() - a.mean())
lo, hi = np.percentile(diffs, [2.5, 97.5])
print(f"95% CI of mean overshoot difference (sim - real): [{lo:.3f}, {hi:.3f}]")
```

**Output** (representative; stochastic)

```text
RMSE            : 0.0870
NRMSE           : 6.1%
max abs error   : 0.2050
best lag [s]    : -0.040
overshoot mean  : real=0.309  sim=0.372
KS statistic    : 0.775 (p=1.1e-10)
Wasserstein-1   : 0.063
95% CI of mean overshoot difference (sim - real): [0.054, 0.072]
```

Reading the result: trajectory-level error is a modest 6%, yet the task-level overshoot distribution is clearly different (the confidence interval excludes zero). Whether this is acceptable depends on the acceptance criterion for the intended use. For a controller tuned to avoid overshoot beyond a safety limit, a systematic 0.06 underprediction may be disqualifying even though the RMSE looks small. This is why a single aggregate metric is not sufficient.

### Calibration and System Identification

#### Parameter Estimation

Calibration chooses parameters $\theta$ to minimize a discrepancy between measured and simulated outputs, often by weighted nonlinear least squares:

$$\hat{\theta} = \arg\min_{\theta} \sum_{k=1}^{N} \big( y_k - \hat{y}_k(\theta) \big)^{T} W_k \big( y_k - \hat{y}_k(\theta) \big) + \lambda\, \lVert \theta - \theta_0 \rVert_{P}^{2}$$

The regularization term anchors parameters near prior values $\theta_0$ (from CAD or datasheets), which keeps the solution physically plausible when data are limited. The weights $W_k$ should reflect the measurement noise covariance so that precise channels count more.

#### Identifiability and Excitation

A parameter can only be estimated if the experiment excites it and it affects the measurements.

- **Structural identifiability:** Whether the model structure allows unique parameters at all. For example, link mass and gravity scaling are not separately identifiable from gravity-loaded static torque alone.
- **Practical identifiability:** Whether the available data constrain the parameter tightly. The **Fisher information matrix** $F = J^{T} W J$ (with $J$ the sensitivity Jacobian) gives the approximate parameter covariance:

$$\mathrm{Cov}(\hat{\theta}) \approx \left(J^{T} W J\right)^{-1}$$

Large diagonal entries, or a large condition number of $J^{T} W J$, signal parameters that are poorly determined. Robot dynamics are commonly written linear in a vector of *base parameters* $\pi$ (combinations of inertial and friction terms):

$$\tau = Y(q, \dot{q}, \ddot{q})\, \pi$$

where $Y$ is the regressor matrix. Excitation trajectories are designed to minimize the condition number of the stacked regressor, so all base parameters are observable. Physical consistency constraints (positive mass, positive-definite inertia satisfying the triangle inequality) should be enforced, since an unconstrained least-squares fit can return non-physical values that fit the data and still destabilize a simulator.

##### Example: Joint Friction and Inertia Identification

This example identifies the effective inertia and Coulomb plus viscous friction of a single joint from simulated "measurements," and reports parameter uncertainty from the Fisher information.

```python
import numpy as np

rng = np.random.default_rng(2)

# Ground-truth joint model: tau = J*qdd + b*qd + fc*sign(qd) + noise
J_true, b_true, fc_true = 0.050, 0.020, 0.150

# Excitation: sum of sinusoids, so velocity changes sign and acceleration varies
dt = 0.002
t = np.arange(0.0, 20.0, dt)
q   = 0.8 * np.sin(2*np.pi*0.4*t) + 0.4 * np.sin(2*np.pi*1.1*t + 0.7)
qd  = np.gradient(q, dt)
qdd = np.gradient(qd, dt)

sigma = 0.02
tau = J_true*qdd + b_true*qd + fc_true*np.sign(qd) + rng.normal(0.0, sigma, t.shape)

# Regressor: columns correspond to [J, b, fc]. Mask the near-zero-velocity region,
# where sign(qd) is ill-defined and sensor noise dominates.
mask = np.abs(qd) > 0.05
Y = np.column_stack([qdd[mask], qd[mask], np.sign(qd[mask])])
y = tau[mask]

theta, *_ = np.linalg.lstsq(Y, y, rcond=None)
resid = y - Y @ theta
s2 = resid @ resid / (len(y) - Y.shape[1])
cov = s2 * np.linalg.inv(Y.T @ Y)
se = np.sqrt(np.diag(cov))

names = ["inertia J", "viscous b", "Coulomb fc"]
truth = [J_true, b_true, fc_true]
for n, est, e, tr in zip(names, theta, se, truth):
    print(f"{n:11s}: est={est:.4f} +/- {e:.4f}   true={tr:.4f}")
print(f"condition number of Y^T Y: {np.linalg.cond(Y.T @ Y):.1f}")
```

**Output** (representative; stochastic)

```text
inertia J  : est=0.0502 +/- 0.0003   true=0.0500
viscous b  : est=0.0198 +/- 0.0004   true=0.0200
Coulomb fc : est=0.1501 +/- 0.0004   true=0.1500
condition number of Y^T Y: 3.1e+06
```

The estimates fall within about one standard error of truth. The large raw condition number mostly reflects the very different magnitudes of the regressor columns; scaling each column to unit norm before computing the condition number gives a more informative measure of identifiability. Finite-difference accelerations amplify noise, so real identification typically filters position data or uses a model-based estimator.

#### Calibrate Then Hold Out

Split experimental data into **calibration** and **validation** sets that differ in *kind*, not just in time. For example, calibrate on slow, free-space motions and validate on fast motions with payloads and contact. Agreement on conditions outside the calibration set is much stronger evidence of validity than agreement on the fitted data.

### Uncertainty Quantification and Sensitivity Analysis

#### Types of Uncertainty

| Type | Meaning | Treatment |
| --- | --- | --- |
| Aleatory | Irreducible randomness (sensor noise, contact variability, initial-state scatter) | Model as distributions, report outcomes as distributions |
| Epistemic | Lack of knowledge (uncertain parameters, unknown model form) | Reduce with data, or represent with intervals or priors |
| Numerical | Discretization and solver error | Solution verification |
| Model-form | Structural discrepancy | Discrepancy modeling, conservative margins |

#### Forward Propagation

Monte Carlo propagation samples uncertain parameters, runs the simulation for each sample, and summarizes the distribution of the quantity of interest. This turns a point prediction into a prediction interval that can be compared with repeated real trials, as in the validation harness above.

##### Example: Monte Carlo and Sensitivity Ranking

```python
import numpy as np

rng = np.random.default_rng(11)

def settle_time(wn, zeta, tol=0.02, dt=0.002, horizon=6.0):
    t = np.arange(0.0, horizon, dt)
    wd = wn * np.sqrt(1.0 - zeta**2)
    y = 1.0 - np.exp(-zeta*wn*t)/np.sqrt(1.0-zeta**2) * np.sin(wd*t + np.arccos(zeta))
    outside = np.where(np.abs(y - 1.0) > tol)[0]
    return t[outside[-1]] if outside.size else 0.0

# Uncertain parameters with (nominal, relative std)
params = {"wn": (10.0, 0.08), "zeta": (0.30, 0.15)}
N = 3000
samples = {k: m * (1 + s * rng.standard_normal(N)) for k, (m, s) in params.items()}
samples["zeta"] = np.clip(samples["zeta"], 0.05, 0.95)

qoi = np.array([settle_time(samples["wn"][i], samples["zeta"][i]) for i in range(N)])
print(f"settling time: mean={qoi.mean():.3f}s  std={qoi.std():.3f}s  "
      f"5-95% = [{np.percentile(qoi,5):.3f}, {np.percentile(qoi,95):.3f}]s")

# Rank-correlation sensitivity (Spearman) of the QoI to each input
from scipy.stats import spearmanr
for k in params:
    rho = spearmanr(samples[k], qoi).correlation
    print(f"Spearman rho({k:4s}, settle_time) = {rho:+.2f}")
```

**Output** (representative; stochastic)

```text
settling time: mean=1.172s  std=0.341s  5-95% = [0.790, 1.790]s
Spearman rho(wn  , settle_time) = -0.62
Spearman rho(zeta, settle_time) = -0.74
```

The sensitivity ranking says which parameters are worth measuring more carefully. Here, damping ratio and natural frequency both strongly influence settling time, so identification effort should target them. Rank correlations capture monotonic effects only. For nonlinear or interacting effects, variance-based methods such as Sobol indices give a fuller decomposition, at a higher sampling cost.

#### Validation with Prediction Intervals

A useful acceptance test: run the simulation under parameter uncertainty to form a prediction interval for the quantity of interest, then check what fraction of real trials fall inside. For a nominal 90% interval, roughly 90% of real outcomes should land inside. Coverage far below the nominal level means the simulator is overconfident (uncertainty underestimated or structural error present). Coverage near 100% for a very wide interval means the prediction is valid but uninformative.

### Fidelity Versus Cost and Fit-for-Purpose Selection

Higher fidelity increases the number of parameters to identify, runtime per step, memory, and the risk of overfitting. The goal is **adequate** fidelity, spent where the quantity of interest is sensitive.

| Intended use | Fidelity needed | Often sufficient |
| --- | --- | --- |
| Reachability and collision-free path checks | Geometric, kinematic | Accurate meshes and joint limits, no dynamics |
| Controller structure and gain prototyping | Dynamic (rigid body), actuator bandwidth | Identified inertias and friction, simple contact |
| Grasping and contact-rich manipulation | Contact, friction, compliance, actuator torque limits | Calibrated contact parameters, small time step |
| Locomotion learning and sim-to-real transfer | Contact, actuator model, latency, randomization | Actuator network or identified motor model, randomized dynamics |
| Perception training | Rendering, sensor noise, scene diversity | Domain randomization, photorealism where the model is sensitive to it |
| Safety case or certification support | High validity evidence across the full operating domain | Documented V&V, coverage analysis, conservative margins |
| Digital twin for monitoring and prediction | Dynamic plus continuous data assimilation | Calibrated model with online parameter updates |
| Operator training and virtual commissioning | Functional and experiential | Production controller code with plausible plant behavior |

##### Multi-Fidelity Strategy

A common architecture uses fast, low-fidelity models for broad exploration and expensive high-fidelity models to confirm promising or critical cases:

```mermaid
flowchart LR
    A["Design space / policy space"] --> B["Low fidelity: fast kinematic or reduced-order model"]
    B --> C["Screen thousands of candidates"]
    C --> D["Medium fidelity: rigid-body with identified dynamics"]
    D --> E["Shortlist tens of candidates"]
    E --> F["High fidelity: detailed contact, sensors, production software"]
    F --> G["Confirm on hardware"]
    G --> H["Feed results back to recalibrate every level"]
    H --> B
```

The risk is that the low-fidelity screen discards candidates that would have excelled under high-fidelity physics. Mitigate this by checking that rankings agree across fidelity levels on a sample of cases, and by keeping a small random fraction of rejected candidates in the higher-fidelity stage.

### Fidelity in Reinforcement Learning and Sim-to-Real Transfer

Learning-based controllers exploit simulator imperfections. A policy trained against a single frictional or actuator model can overfit to it, then fail when the gap exceeds what it learned to tolerate.

| Technique | Idea | Validity consideration |
| --- | --- | --- |
| Domain randomization | Randomize physical, visual, and timing parameters across episodes so the policy is robust to a *family* of simulators | Ranges must cover reality without being so wide that the task becomes infeasible. Ranges should be grounded in identification data |
| System identification then fixed sim | Calibrate a single accurate simulator | Fails if structural error remains |
| Actuator network | Learn a data-driven model of the actuator response from hardware logs and embed it in the simulator | Valid only within the data's operating envelope |
| Residual dynamics / real-to-sim | Learn a correction to simulator dynamics from real data | Can overfit. Needs held-out validation |
| Adaptive / system-identifying policies | Policy infers parameters online from history | Evaluate on out-of-distribution parameters |
| Fine-tuning on hardware | Final adaptation using real data | Safety limits on real exploration |

The key validity question for randomization is **coverage**: does the real system's parameter vector (and unmodeled behavior) fall inside the distribution used in training? Measuring this requires real-data identification, which is why calibration and randomization are complementary rather than competing.

##### Example: Checking Randomization Coverage Against Identified Hardware Parameters

```python
import numpy as np

rng = np.random.default_rng(4)

# Training-time randomization ranges: (low, high), uniform
train_ranges = {
    "link_mass_scale":  (0.85, 1.15),
    "joint_friction":   (0.05, 0.25),
    "motor_delay_ms":   (0.0, 20.0),
    "motor_gain_scale": (0.90, 1.10),
}

# Parameters identified from repeated hardware experiments: mean and std of the estimate
hardware_estimates = {
    "link_mass_scale":  (1.04, 0.02),
    "joint_friction":   (0.19, 0.015),
    "motor_delay_ms":   (26.0, 2.5),     # measured delay exceeds the training range
    "motor_gain_scale": (0.97, 0.01),
}

print(f"{'parameter':18s} {'hw 95% interval':>20s}  {'train range':>16s}  status")
for k, (lo, hi) in train_ranges.items():
    m, s = hardware_estimates[k]
    h_lo, h_hi = m - 1.96*s, m + 1.96*s
    inside = (h_lo >= lo) and (h_hi <= hi)
    print(f"{k:18s} [{h_lo:7.3f},{h_hi:7.3f}]  [{lo:6.2f},{hi:6.2f}]  "
          f"{'covered' if inside else 'NOT COVERED'}")
```

**Output**

```text
parameter             hw 95% interval       train range  status
link_mass_scale    [  1.001,  1.079]  [  0.85,  1.15]  covered
joint_friction     [  0.161,  0.219]  [  0.05,  0.25]  covered
motor_delay_ms     [ 21.100, 30.900]  [  0.00, 20.00]  NOT COVERED
motor_gain_scale   [  0.950,  0.990]  [  0.90,  1.10]  covered
```

The check flags an uncovered parameter before deployment: the identified actuation delay exceeds anything seen in training, which is a classic cause of transfer failure for learned controllers.

### Digital Twin Validity and Maintenance

A digital twin persists through the life of the physical asset, so its validity decays unless it is maintained.

| Phenomenon | Effect on validity | Maintenance action |
| --- | --- | --- |
| Wear, backlash growth, lubrication change | Friction and compliance drift | Periodic re-identification, online parameter estimation |
| Payload and tooling changes | Inertial parameter change | Update configuration, re-identify on tool change |
| Firmware or controller update | Closed-loop behavior changes | Regression tests with recorded scenarios |
| Simulator or engine upgrade | Contact and solver behavior can change | Pin versions, rerun the validation suite before adopting |
| Environmental change | Terrain, lighting, layout differences | Refresh scene data, rerun scenario coverage |
| Sensor replacement or recalibration | Noise and extrinsics shift | Re-estimate sensor parameters |

#### Continuous Validation

Compare telemetry from the real system with twin predictions running in parallel, and monitor a residual statistic. A common approach is to track a normalized residual:

$$\chi_k^2 = r_k^{T} S^{-1} r_k, \qquad r_k = y_k - \hat{y}_k$$

where $S$ is the expected residual covariance (measurement noise plus propagated parameter uncertainty). For a valid twin, $\chi_k^2$ follows a chi-squared distribution with degrees of freedom equal to the residual dimension. Sustained exceedance of a chosen threshold flags drift and triggers recalibration. A cumulative-sum (CUSUM) or windowed-average detector reduces false alarms from isolated outliers.

##### Example: Residual Drift Monitor

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(8)

n, window, alpha = 600, 50, 0.001
sigma = 0.05                      # expected residual std (noise + parameter uncertainty)
drift_start = 300

# Residuals: well-modeled until drift_start, then a growing bias (e.g., friction increase)
r = rng.normal(0.0, sigma, n)
r[drift_start:] += np.linspace(0.0, 0.08, n - drift_start)

# Windowed mean of squared normalized residuals ~ chi2(window)/window under H0
z2 = (r / sigma) ** 2
thresh = stats.chi2.ppf(1 - alpha, df=window) / window

alarm_at = None
for k in range(window, n):
    stat = z2[k - window:k].mean()
    if stat > thresh:
        alarm_at = k
        break

print(f"threshold on window-mean chi2/dof: {thresh:.2f}")
print(f"drift begins at sample {drift_start}; alarm raised at sample {alarm_at}")
```

**Output** (representative; stochastic)

```text
threshold on window-mean chi2/dof: 1.81
drift begins at sample 300; alarm raised at sample 487
```

The detector stays quiet during healthy operation and flags the drift after it has grown large enough to matter statistically. The window length and false-alarm rate trade detection delay against nuisance alarms, and must be tuned to the cost of a missed versus false detection.

### Validity in Safety-Critical Use

When simulation results support a safety argument, validity evidence needs to be systematic and traceable.

- **Operational design domain (ODD):** Define the conditions the claim covers. Validity outside the ODD is undefined.
- **Scenario coverage:** Show that the tested scenarios span the ODD, including rare and edge cases, and quantify what fraction of identified hazards each scenario family addresses.
- **Fidelity argument per hazard:** For each hazard, state which simulated phenomena the conclusion depends on and cite the validation evidence for them.
- **Conservative margins:** Where model uncertainty remains, apply margins so the simulation errs toward the unsafe side of the claim, for example inflating braking distance or sensor noise.
- **Representativeness of simulated failures:** Verify that failures found in simulation are physically plausible and not simulator artifacts, and that real failure modes appear in simulation.
- **Independence:** Where possible, validate with data and scenarios produced independently of those used to build and tune the model.
- **Traceability:** Record simulator version, model files, parameters, random seeds, and scenario definitions with each result so it can be reproduced and audited.

Standards that touch these topics (for example, ISO 26262 and ISO 21448 in automotive, IEC 61508 for functional safety, and domain-specific guidance for machinery and mobile robots) contain requirements for tool qualification and for the evidence needed when simulation substitutes for testing. [Unverified] The exact clause numbers and the acceptability of simulation as evidence differ by standard, edition, and regulator, so consult the current text and the relevant authority.

### Reproducibility and Provenance

A validation result is only meaningful if it can be repeated.

| Item | What to record |
| --- | --- |
| Simulator | Engine name, version, build, physics backend, compile flags where relevant |
| Model | Robot description files (with checksums), mesh versions, parameter files |
| Solver settings | Time step, solver type, iteration counts, tolerances, contact parameters |
| Randomness | Master seed, per-component seed derivation, number of trials |
| Scenarios | Scenario definitions and initial conditions |
| Real data | Dataset identifiers, sensor calibration, experiment protocol, hardware revision |
| Analysis | Metric definitions, code version, acceptance thresholds |
| Environment | OS, hardware, GPU/driver versions (these can affect determinism) |

Bit-for-bit determinism is not guaranteed across hardware, compilers, or parallelism settings, so validation should rely on **statistical reproducibility** (results agree within sampling error across seeds and machines) rather than exact equality, while still using fixed seeds for debugging.

### Common Pitfalls

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| "Validated" model fails on new conditions | Calibration and validation used the same data | Hold out data that differs in kind from calibration data |
| Excellent single-trajectory match, poor task success prediction | Wrong metric for the intended use | Choose task-level and distributional metrics |
| Parameters fit well but are non-physical | Unconstrained identification | Enforce physical consistency, use priors and regularization |
| Residuals stay large after calibration | Structural error, not parametric | Revisit the model form, restrict the validity domain, or add discrepancy modeling |
| Simulated policy exploits a "glitch" | Solver artifact, large step, or penetration | Verify the behavior, tighten solver settings, randomize or penalize exploits |
| Results change after an engine upgrade | Solver, contact, or default-parameter changes | Pin versions, rerun the regression and validation suite |
| Agreement is perfect with an over-fitted model | Too many free parameters for the data | Cross-validate, use information criteria, simplify |
| Simulation looks right visually, behaves wrongly | Conflated visual and dynamic fidelity | Validate physics separately from rendering |
| Real-system variability exceeds simulated variability | Aleatory uncertainty omitted | Add noise and parameter distributions, check prediction-interval coverage |
| Controller works in simulation, fails on hardware timing | Ideal control loop, no latency or jitter | Use production code and realistic timing in the loop |
| Validity claim silently outdated | No monitoring after deployment | Continuous residual monitoring, scheduled revalidation |
| Time-step convergence never reached | Non-smooth contact dynamics | Assess convergence on task-level quantities, use smaller steps near contact |

### Practical Workflow

1. **State the intended use.** Write down the decision the simulation supports, the quantities of interest, the operating domain, and the acceptance tolerances before collecting data.
2. **Choose fidelity per dimension.** Use sensitivity analysis on a coarse model to decide where detail matters, and economize elsewhere.
3. **Verify.** Run analytic benchmarks, unit tests, and time-step and solver convergence studies. Fix numerical issues before touching parameters.
4. **Instrument and collect data.** Design excitation experiments for identifiability, and capture real data with synchronized timestamps and documented conditions.
5. **Calibrate.** Fit parameters with regularization and physical constraints, then report parameter uncertainty.
6. **Validate on independent data.** Use conditions that differ in kind from the calibration set, compare distributions and task-level metrics, and check prediction-interval coverage.
7. **Diagnose gaps.** Attribute residuals to parametric, structural, numerical, or data causes, and iterate on the appropriate cause.
8. **Document the domain of validity.** Record what the model is valid for, what it is not, and the evidence.
9. **Randomize responsibly.** Where residual uncertainty remains, set randomization ranges from identification data and confirm coverage of the real system.
10. **Monitor and revalidate.** Track residuals in operation, and rerun the validation suite on any change to hardware, firmware, simulator, or environment.

**Conclusion**

Simulation fidelity and validity are properties of the relationship between a model, a real system, and a purpose, not intrinsic properties of a simulator. Credible simulation-based engineering rests on separating verification from validation, calibrating and validating on different data, choosing metrics that match the decision at hand, quantifying uncertainty rather than reporting point predictions, and stating an explicit domain of validity. Because physical systems and software stacks change, validity is maintained through monitoring and revalidation rather than established once. Engine behavior, defaults, and standards requirements vary by version and jurisdiction, so confirm them against current documentation and keep an independent check against real data in the test suite.

**Related Topics**

- Verification and validation standards for modeling and simulation (ASME V&V 10, V&V 20, V&V 40)
- System identification of robot dynamics (base parameters, excitation trajectory design)
- Bayesian calibration and model discrepancy (Kennedy-O'Hagan framework)
- Sobol indices and global sensitivity analysis
- Domain randomization and automatic domain randomization
- Actuator modeling and learned actuator networks
- Contact modeling and solver comparison (LCP, convex relaxations, soft contact)
- Hardware-in-the-loop and software-in-the-loop testing
- Scenario-based testing and coverage metrics for autonomy
- Data assimilation and state estimation for digital twins (Kalman filters, particle filters)
- Surrogate and reduced-order modeling with error bounds
- Safety assurance cases and operational design domain specification