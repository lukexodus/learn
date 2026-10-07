## Validation of Simulation against Physical Testing


### Overview

Validation is the process of determining how well a simulation represents the real system for its intended use. For end-effectors and tooling, this means comparing simulated predictions (grasp success, holding force, closing time, tool center point (TCP) position, cycle time, deflection, contact force, vacuum build-up) with measurements from physical tests, and then deciding whether the model is trustworthy enough to support a specific engineering decision.

Validation answers a different question from verification. **Verification** asks "did we solve the equations correctly?" (code correctness, numerical convergence). **Validation** asks "did we solve the correct equations?" (model fidelity relative to reality). A third activity, **calibration**, adjusts model parameters so the simulation matches measured data. Calibration is not validation: a model tuned to one dataset must be tested against independent data to be considered validated.

The widely used frameworks for this discipline include ASME V&V 10 (computational solid mechanics), ASME V&V 20 (computational fluid dynamics and heat transfer), ASME V&V 40 (credibility of computational models, originally for medical devices), AIAA G-077, and the NASA-STD-7009 standard for models and simulations [Unverified: confirm current editions and scope before citing]. These share a common structure: define the intended use, quantify uncertainty, compare with experiments using defined metrics, and judge adequacy against acceptance criteria.

**Key Points**

- A model is validated **for an intended use and within a stated domain**, not in general. A gripper model validated for 0.2 kg parts at 5 m/s² may say nothing about 2 kg parts at 20 m/s².
- Validation requires **uncertainty quantification on both sides**: the simulation (parameter, numerical, and model-form uncertainty) and the experiment (measurement, repeatability, and environmental uncertainty). Comparing two numbers without error bars is not validation.
- Use **independent validation data**: data not used for calibration.
- Define **acceptance criteria before** running the comparison, to avoid retrofitting the criteria to the result.
- Validation is hierarchical. Start with unit-level physics and component tests, then subsystem and system-level tests (the validation pyramid).
- Simulation supports but does not replace physical testing and safety validation. Safety-related claims require measurement-based verification under applicable standards.

### Terminology

| Term | Definition |
| --- | --- |
| Verification | Confirming that the model implementation solves the intended equations correctly (code and numerical accuracy) |
| Validation | Assessing the degree to which the model represents reality for the intended use |
| Calibration | Adjusting model parameters to improve agreement with data |
| Accreditation / credibility assessment | Formal judgment that a model is adequate for a purpose |
| Intended use / context of use | The decision the model will inform and the conditions under which it will be used |
| Quantity of interest (QoI) | The output that the decision depends on (for example, holding force margin) |
| System response quantity (SRQ) | A measurable output compared between simulation and experiment |
| Validation domain | The range of inputs and conditions covered by validation experiments |
| Application domain | The range over which the model will actually be used |
| Aleatory uncertainty | Irreducible variability (part-to-part variation, friction scatter) |
| Epistemic uncertainty | Reducible lack of knowledge (unknown parameter, missing physics) |
| Model-form uncertainty | Error from simplifications in the model structure itself |
| Validation metric | Quantitative measure of agreement between simulation and experiment |
| Validation hierarchy | Staged testing from components to full system |
| Sim-to-real gap | Residual discrepancy between simulated and physical behavior |

### Validation Process

```mermaid
flowchart TD
    A["Define intended use and quantities of interest"] --> B["Define application domain and risk of wrong decision"]
    B --> C["Set acceptance criteria and required credibility"]
    C --> D["Plan validation hierarchy and experiments"]
    D --> E["Verify code and numerical convergence"]
    E --> F["Characterize parameters: measure, then calibrate on calibration set"]
    F --> G["Run physical tests: validation set independent of calibration"]
    G --> H["Quantify experimental and simulation uncertainty"]
    H --> I["Compute validation metrics"]
    I --> J{"Acceptance criteria met?"}
    J -- "No" --> K["Diagnose: parameters, model form, test quality"]
    K --> L["Improve model or experiment"]
    L --> E
    J -- "Yes" --> M["Document validated domain and limitations"]
    M --> N["Release model version; monitor in service"]
```

#### Step 1: Define the Intended Use

State the decision the simulation supports and what error is tolerable. Examples for tooling:

| Intended Use | Quantity of Interest | Typical Decision |
| --- | --- | --- |
| Choose gripper force for a part family | Grasp margin versus acceleration | Specify force setting and finger pad |
| Verify cycle time of a pick-and-place cell | Cycle time distribution | Confirm takt time is met |
| Select robot base position | Reachability and clearance margins | Approve layout |
| Size a compliant finger | Force-displacement curve, peak stress | Release geometry for manufacture |
| Predict vacuum holding | Pull-off force, build-up time | Choose cup and ejector |
| Verify TCP accuracy of an offline program | TCP position error at process points | Decide whether touch-up is needed |

The higher the consequence of a wrong prediction (for example, dropping a heavy part near people), the higher the required credibility and the tighter the acceptance criteria.

#### Step 2: Risk-Informed Credibility

ASME V&V 40-style thinking links required rigor to **model influence** (how much the decision relies on the model rather than other evidence) and **decision consequence** (the harm if the model is wrong). A model that is the sole basis for a safety-relevant decision needs stronger validation evidence than one that merely helps rank design options which will be physically tested anyway.

#### Step 3: Plan the Validation Hierarchy

```mermaid
flowchart TD
    S["System level: full cell, cycle time, grasp success on real parts"]
    SS["Subsystem level: gripper on robot, pick-transfer-place with payload"]
    C["Component level: finger force vs command, closing time, vacuum build-up, stiffness"]
    U["Unit physics: friction coefficient, mass, COG, material properties"]
    U --> C --> SS --> S
```

Lower levels give cleaner, more controllable experiments with fewer interacting effects, so errors can be attributed. Upper levels test whether the integrated model predicts emergent behavior. A model failing at the top level should be diagnosed by dropping to lower levels.

### Sources of Discrepancy

| Source | Examples in Tooling Simulation |
| --- | --- |
| Parameter error | Wrong friction coefficient, mass, COG, stiffness, damping |
| Geometry error | CAD versus as-built dimensions, finger pad wear, tolerance stack-up |
| Model-form error | Rigid-body assumption for a compliant finger, point contact instead of patch contact, Coulomb friction for a rate-dependent elastomer |
| Numerical error | Time step too large, insufficient solver iterations, mesh too coarse, contact softness artifacts |
| Actuator error | Missing force saturation, delay, backlash, supply pressure variation |
| Controller error | Simulated controller differs from real firmware or controller version |
| Measurement error | Sensor calibration, resolution, noise, synchronization, fixture compliance |
| Environmental error | Temperature, humidity, surface contamination, lubricant, dust |
| Test repeatability | Part-to-part and run-to-run variation |
| Boundary condition mismatch | Idealized clamping or mounting in simulation versus real compliant mounts |

The practical lesson is that many apparent "model errors" are test errors, and vice versa. Quantify both before drawing conclusions.

### Verification First: Numerical Credibility

Before comparing with experiments, confirm that numerical error is small. Otherwise a lucky cancellation between numerical and model error can masquerade as validation.

#### Code Verification

- Compare against analytical solutions: free fall ($\Delta z = \tfrac12 g t^2$), block on incline (slip at $\tan\theta = \mu$), cantilever tip deflection ($\delta = FL^3/(3EI)$), pendulum period.
- Check conservation laws (energy in elastic scenarios, momentum in isolated collisions) within tolerance.
- Use the method of manufactured solutions for continuum codes where applicable.

#### Solution Verification (Convergence)

Refine the time step or mesh and confirm the QoI converges. For a quantity $f$ computed at three systematically refined resolutions with refinement ratio $r$ and values $f_1$ (finest), $f_2$, $f_3$ (coarsest), the observed order of convergence is:

$$p = \frac{\ln\left(\dfrac{f_3 - f_2}{f_2 - f_1}\right)}{\ln r}$$

The Richardson-extrapolated estimate is:

$$f_{exact} \approx f_1 + \frac{f_1 - f_2}{r^{p} - 1}$$

The Grid Convergence Index (GCI) with safety factor $F_s$ (commonly 1.25 for three grids) expresses the numerical uncertainty band on the fine-grid solution:

$$GCI_{fine} = F_s\,\frac{\left|\dfrac{f_2 - f_1}{f_1}\right|}{r^{p} - 1}$$

For contact-rich rigid-body simulation, results are often non-smooth in the time step, so formal order estimates can be unreliable [Inference: convergence in contact simulations may be erratic; in that case, report the spread of results across a range of time steps and solver settings as the numerical uncertainty instead]. Document the engine version, time step, solver iterations, and contact parameters.

### Designing Physical Experiments

#### Principles

1. **Measure the QoI directly** where possible, not only a proxy.
2. **Control and record boundary conditions** (mounting, supply pressure, temperature, part condition) so they can be replicated in the model.
3. **Replicate** each condition several times to estimate repeatability. Randomize run order to avoid drift confounding.
4. **Separate calibration and validation experiments.** Calibration data fix parameters; validation data, taken under different conditions, test prediction.
5. **Cover the application domain**, including its edges, where models usually fail first.
6. **Include blind prediction when possible**: run the simulation before seeing the test result.
7. **Instrument with known accuracy** and traceable calibration; synchronize clocks across sensors.

#### Typical Tests for End-Effectors

| Test | Measured Quantities | Typical Equipment | Model Aspect Validated |
| --- | --- | --- | --- |
| Static friction (inclined plane or pull test) | Slip angle, pull force | Tilt table, force gauge | Friction coefficient pad-on-part |
| Grip force versus command | Normal force between fingers across stroke | Load cell or force-sensing fixture between fingers | Actuator and force model |
| Closing/opening time | Position versus time | Encoder log, high-speed camera, laser sensor | Actuator dynamics, delays |
| Finger stiffness and compliance | Force-displacement curve | Universal testing machine, micro-force gauge | Flexure and pad stiffness |
| Vacuum build-up and release | Pressure versus time, flow | Pressure transducer, flow meter | Vacuum gripper timing model |
| Vacuum holding (pull-off) force | Peak pull-off force | Force gauge with tension fixture | Suction force model |
| Payload and COG | Mass, COG location | Scale, balance or pendulum method | Mass properties |
| TCP location | TCP position and orientation relative to flange | Pivot calibration, touch probe, laser tracker, camera | Tool frame accuracy |
| Dynamic grasp retention | Slip or drop onset versus acceleration | Robot trajectory with accelerometer, high-speed video | Grasp margin model |
| Natural frequency and damping | Frequency response | Impact hammer or shaker, accelerometer, laser vibrometer | Dynamic model of flexible tools |
| Deflection under load | Tool tip displacement vs load | Dial indicator, laser displacement sensor | Structural stiffness |
| Cycle time | Segment times, total time | Controller logs, PLC timestamps, I/O timing | Motion plus tool timing model |
| Collision/clearance | Minimum measured gap | Feeler gauge, scan, or contact sensing | Collision geometry |
| Temperature rise | Temperature versus duty | Thermocouple, thermal camera | Thermal model |
| Cable/hose behavior | Interference, strain over wrist range | Slow full-range motion with visual check | Cable envelope assumptions |

#### How Many Tests?

For success/failure outcomes (grasp holds or not), the number of trials determines how precisely a success probability can be established. With $n$ trials and $s$ successes, the Wilson score interval ($z = 1.96$ for 95% confidence) is:

$$\hat{p} = \frac{s}{n}, \qquad \frac{\hat{p} + \dfrac{z^2}{2n} \pm z\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n} + \dfrac{z^2}{4n^2}}}{1 + \dfrac{z^2}{n}}$$

When zero failures are observed in $n$ trials, the upper 95% bound on the failure probability is approximately $3/n$ (the "rule of three"). Demonstrating a failure rate below 1 in 1000 at 95% confidence therefore needs roughly 3000 consecutive successful trials, which illustrates why simulation-supported statistics must themselves be anchored to a sufficiently sized physical sample [Inference: the rule of three is an approximation valid for independent trials with a constant failure probability].

For continuous measurements, the required number of replicates $n$ to estimate a mean within a half-width $h$ at confidence level $1-\alpha$, given an estimated standard deviation $s$, is approximately:

$$n \approx \left(\frac{t_{\alpha/2,\,n-1}\,s}{h}\right)^{2}$$

which is solved iteratively since $t$ depends on $n$. A pilot run of 5 to 10 replicates provides an initial $s$.

### Uncertainty Quantification

#### Experimental Uncertainty

Combine uncertainty sources following the GUM (Guide to the Expression of Uncertainty in Measurement). For a measurand $y = f(x_1, \ldots, x_N)$ with uncorrelated inputs, the combined standard uncertainty is:

$$u_c(y) = \sqrt{\sum_{i=1}^{N}\left(\frac{\partial f}{\partial x_i}\right)^{2} u^{2}(x_i)}$$

with expanded uncertainty $U = k\,u_c$ ($k = 2$ for roughly 95% coverage under approximately normal conditions). Type A components come from statistical analysis of repeated measurements, and Type B components come from calibration certificates, resolution, and engineering judgment.

Example: friction coefficient from an incline test, $\mu = \tan\theta_c$, with angle uncertainty $u(\theta_c)$:

$$u(\mu) = \sec^{2}\theta_c\;u(\theta_c) = (1 + \mu^{2})\,u(\theta_c)$$

For $\mu = 0.8$ and $u(\theta_c) = 0.5° = 0.00873$ rad, $u(\mu) = 1.64 \times 0.00873 \approx 0.014$.

#### Simulation Uncertainty

| Type | Treatment |
| --- | --- |
| Parameter uncertainty | Propagate measured distributions of inputs (friction, mass, stiffness, delay) through the model |
| Numerical uncertainty | Convergence study, GCI, or spread over solver settings |
| Model-form uncertainty | Compare alternative model structures; treat discrepancy as an explicit term |
| Input variability (aleatory) | Sample from distributions of part pose, mass, friction in Monte Carlo runs |

**Monte Carlo propagation.** Draw $N$ parameter sets from their joint distribution, run the simulation for each, and form the output distribution. The standard error of the estimated mean scales as $\sigma/\sqrt{N}$. Latin hypercube or Sobol sampling gives better coverage than plain random sampling for the same $N$. For expensive simulations, a surrogate model (polynomial chaos, Gaussian process) fitted to a modest number of runs permits cheap propagation.

**Sensitivity analysis.** Identify the dominant parameters so effort goes where it matters. First-order Sobol indices:

$$S_i = \frac{\operatorname{Var}_{x_i}\!\left(\mathbb{E}\left[y \mid x_i\right]\right)}{\operatorname{Var}(y)}$$

with total-effect indices capturing interactions. Simple one-at-a-time (OAT) perturbation gives local sensitivities cheaply but misses interactions.

### Validation Metrics

#### Point and Time-Series Comparison

For $n$ paired measurements $y_k^{exp}$ and predictions $y_k^{sim}$:

| Metric | Formula | Notes |
| --- | --- | --- |
| Error | $e_k = y_k^{sim} - y_k^{exp}$ | Signed error shows bias |
| Mean bias error | $\dfrac{1}{n}\sum_k e_k$ | Systematic over/under-prediction |
| RMSE | $\sqrt{\dfrac{1}{n}\sum_k e_k^{2}}$ | In the units of the quantity |
| Normalized RMSE | $\mathrm{RMSE}/(y_{max}-y_{min})$ or $\mathrm{RMSE}/\bar{y}^{exp}$ | Choose and state the normalization |
| Mean absolute percentage error | $\dfrac{100}{n}\sum_k \left|\dfrac{e_k}{y_k^{exp}}\right|$ | Unstable when $y^{exp}$ is near zero |
| Coefficient of determination | $R^{2} = 1 - \dfrac{\sum_k e_k^{2}}{\sum_k (y_k^{exp}-\bar{y}^{exp})^{2}}$ | Can be high despite bias or scale error |
| Pearson correlation | $r = \dfrac{\operatorname{cov}(y^{sim},y^{exp})}{\sigma_{sim}\sigma_{exp}}$ | Insensitive to offset and scale, so use with bias metrics |
| Peak error | $\left|\max y^{sim} - \max y^{exp}\right|$ | Important for force peaks and stress |
| Timing error | Difference in event times (contact onset, settling, peak) | Important for actuator and controller behavior |

Correlation or $R^2$ alone are weak validation evidence. A simulation that is correct in shape but scaled by 30% has $r = 1$.

#### Time-Series Alignment and Shape Metrics

When signals have timing offsets (for example, force traces during grasp closure), compute metrics after estimating the lag that maximizes cross-correlation, and report the lag separately because a timing error is itself a finding. Dynamic time warping (DTW) tolerates variable timing but can hide timing errors that matter, so report both aligned and unaligned metrics. The Sprague-Geers metric, which separates magnitude error $M$ and phase error $P$, is used in structural dynamics:

$$M = \sqrt{\frac{\sum y_{sim}^{2}}{\sum y_{exp}^{2}}} - 1, \qquad P = \frac{1}{\pi}\arccos\!\left(\frac{\sum y_{sim}\,y_{exp}}{\sqrt{\sum y_{sim}^{2}\sum y_{exp}^{2}}}\right), \qquad C = \sqrt{M^{2}+P^{2}}$$

with sums over uniformly sampled points [Unverified: confirm the exact definition and acceptance bands in the source standard or paper before use].

#### Comparison with Uncertainty

A meaningful validation comparison accounts for the uncertainty of both sides. A simple consistency test for a scalar quantity: the comparison error $E = S - D$ (simulation minus data) has combined uncertainty:

$$u_{val} = \sqrt{u_{num}^{2} + u_{input}^{2} + u_{D}^{2}}$$

where $u_{num}$ is numerical uncertainty, $u_{input}$ is simulation uncertainty from input parameters, and $u_D$ is the experimental uncertainty (ASME V&V 20 formulation). If $|E| \le k\,u_{val}$ (with $k$ near 2), the model error is not distinguishable from the uncertainty at that coverage, so no model-form error is demonstrated. If $|E|$ is much larger, the residual is attributed to model-form error, bounded by roughly $|E| \pm k\,u_{val}$.

#### Distribution-Level Comparison

For stochastic outputs (cycle time, grasp force across part variation), compare distributions rather than only means:

| Method | Use |
| --- | --- |
| Two-sample Kolmogorov-Smirnov test | Whether simulated and measured samples could come from the same distribution |
| Area validation metric (area between empirical CDFs) | Quantifies discrepancy in the same units as the QoI, preserving the aleatory uncertainty |
| Percentile comparison | Compare the 5th, 50th, 95th percentiles directly, relevant to worst-case acceptance |
| Probability of success comparison with Wilson intervals | Binary outcomes such as grasp hold |

The area validation metric is:

$$d = \int_{-\infty}^{\infty}\left|F_{sim}(y) - F_{exp}(y)\right|\,dy$$

with $F$ the empirical cumulative distribution functions. For small experimental sample sizes, the metric includes sampling error and should be reported with a confidence band, for example via bootstrap resampling.

#### Binary Outcome Validation

For grasp success predictions, treat the simulation as a classifier and build a confusion matrix against physical outcomes:

|  | Physical: held | Physical: dropped |
| --- | --- | --- |
| **Sim predicts held** | True positive | False positive (dangerous: sim optimistic) |
| **Sim predicts dropped** | False negative (conservative) | True negative |

Report sensitivity, specificity, and the false-positive rate separately because the cost of the two errors differs. A model used for release decisions should be judged primarily on false positives (predicting a hold that fails in reality). Calibrate the predicted grasp margin to the observed probability of success, since a margin of 1.5 in simulation may correspond to a different real-world success probability.

### Component-Level Validation Procedures

#### Friction and Contact

1. Measure pad-on-part friction with an incline or pull test across at least the materials, surface conditions (clean, oily, dusty), and normal loads in the application. Record scatter.
2. Compare simulated slip onset in a replica of the test (same geometry, mass, and pad). Quasi-static check: slip at $\theta_c = \arctan\mu$.
3. Test rate dependence if the pad is elastomeric (friction typically varies with sliding speed and temperature).
4. If simulated slip occurs at a different load than measured with the true $\mu$, investigate friction cone approximation, contact stiffness, and time step before changing $\mu$.

#### Actuator and Gripper Force

1. Measure grip force versus command at several finger positions, with a load cell or force-sensing fixture.
2. Fit the actuator model (force saturation, gain, delay, speed limit) to a calibration subset.
3. Validate on a separate subset: different commands, supply pressures, or part widths.
4. Compare closing and release time with a high-rate position log. Report mean and spread.

#### Compliance and Flexures

1. Measure force-displacement across loading and unloading to detect hysteresis.
2. Compare to the beam, pseudo-rigid-body, or finite element prediction. Stiffness scales with thickness cubed, so measure the actual thickness of the tested specimen.
3. Verify range and stress limits only through conservative testing approaches (cyclic tests to target life), not by simulation alone.

#### Vacuum Tools

1. Measure build-up time to a threshold pressure, release time, and steady-state vacuum level on the actual surfaces (surface roughness, porosity, and contamination dominate).
2. Measure pull-off force for each surface and tilt angle.
3. Compare to the force model $F_{hold} = N\,A\,\Delta p\,\eta$, then identify the effective leakage factor $\eta$ per surface class as a calibration parameter and validate it on additional surfaces.

#### Tool Geometry and TCP

1. Compare the digital tool's overall dimensions, TCP, and mass against the physical tool (calipers, coordinate measuring machine (CMM), 3D scan).
2. Measure TCP by pivot calibration and compare to the model value. The lever-arm relation means an angular mounting error $\delta\theta$ yields $\delta p \approx L\,\delta\theta$ at TCP distance $L$.
3. For collision geometry, verify minimum clearance in a few tight configurations using feeler gauges or contact sensing, because collision geometry is deliberately conservative and the real gap should be at least the simulated gap.

### System-Level Validation

#### Grasp and Transfer

1. Select a representative object set, including worst-case variants (heaviest, slipperiest, most irregular).
2. Run the physical pick-transfer-place at several accelerations, including beyond the planned operating point, and log slip or drop onset.
3. Run the simulation with the same grasp poses, trajectory, and parameters. Compare success outcomes and failure modes (slip, rotation, drop).
4. Compute classifier metrics and compare slip-onset accelerations. A useful result is the acceleration at which failure begins; the simulated onset should not exceed the measured onset by more than the allowed margin.

#### Cycle Time

1. Log real segment times from the controller and PLC for many cycles.
2. Compare simulated and real times per segment and in total. Segment-level comparison localizes error to motion planning, tool timing, or handshakes.
3. Check that simulation uses the same controller software version, speed override, payload data, and blend settings as the real system.
4. Report the real cycle-time distribution; compare percentile values to the simulated nominal and to the takt requirement.

#### Reachability and Collision

1. Run the real program at reduced speed and compare configurations and clearances against the simulation's predicted configurations.
2. Record any joint limits, singularity warnings, or collisions that occurred but were not predicted.
3. Use measured TCP and work-object calibration in the simulation before comparing, otherwise calibration error is mistaken for model error.

### Calibration versus Validation

```mermaid
flowchart LR
    D["All experimental data"] --> C["Calibration set"]
    D --> V["Validation set: held out"]
    C --> P["Fit model parameters"]
    P --> M["Calibrated model"]
    M --> Q["Predict validation conditions"]
    V --> R["Compare predictions with held-out measurements"]
    Q --> R
    R --> S{"Acceptance criteria met?"}
    S -- "Yes" --> T["Model validated for stated domain"]
    S -- "No" --> U["Revisit model form or collect more data"]
```

Parameter fitting minimizes a weighted residual:

$$\theta^{*} = \arg\min_{\theta}\;\sum_{k}\left(\frac{y_k^{exp} - y_k^{sim}(\theta)}{\sigma_k}\right)^{2}$$

with $\sigma_k$ the measurement uncertainty of each point. Guidelines:

- Hold out data from different conditions (not just random points of the same run) to detect overfitting and non-identifiability.
- Check **identifiability**: if several parameters trade off (for example, contact stiffness and damping, or friction and grip force), calibration can match one dataset with physically meaningless values that fail elsewhere.
- Prefer **measured** values for parameters that can be measured independently (mass, friction), and calibrate only the remaining lumped parameters.
- Cross-validation: with $K$ experimental conditions, calibrate on $K-1$ and predict the remaining one, cycling through. The spread of prediction errors is an estimate of predictive performance.
- Bayesian calibration gives posterior distributions rather than point values and can include an explicit model-discrepancy term; it is more expensive and needs care with priors [Inference: use only when the data volume and expertise justify the added complexity].

### Acceptance Criteria

Acceptance criteria are set from the decision, not from what the model happens to achieve. Typical forms:

| Criterion Type | Example |
| --- | --- |
| Tolerance on error | Predicted peak grip force within ±10% of measured mean, beyond measurement uncertainty |
| Conservatism requirement | Predicted holding margin must not exceed measured margin (no optimistic bias) |
| Statistical agreement | Simulated and measured cycle-time 95th percentiles differ by less than 5% |
| Classification performance | False-positive rate for grasp success below a stated bound at a stated confidence |
| Threshold crossing | Simulated slip-onset acceleration within ±15% of measured onset |
| Timing | Closing time within ±20 ms of measured mean |

The numbers above are illustrative examples of how to state criteria and are not recommendations [Inference: appropriate values come from the application's tolerance, consequence of error, and organizational standards]. Where the decision is safety-relevant, the criterion should be conservative, and the model's contribution should be backed by independent evidence.

### Example: Validation Metrics and Uncertainty-Aware Comparison (Python)

The following self-contained code computes standard metrics, an uncertainty-aware consistency check, Wilson intervals for binary outcomes, and an area validation metric with a bootstrap confidence band. The data are synthetic and illustrative.

**Example**

```python
import numpy as np


def metrics(y_sim, y_exp):
    y_sim = np.asarray(y_sim, float)
    y_exp = np.asarray(y_exp, float)
    e = y_sim - y_exp
    rmse = float(np.sqrt(np.mean(e**2)))
    ss_res = float(np.sum(e**2))
    ss_tot = float(np.sum((y_exp - y_exp.mean())**2))
    return {
        "bias": float(e.mean()),
        "rmse": rmse,
        "nrmse_range": rmse / float(y_exp.max() - y_exp.min()),
        "r2": 1.0 - ss_res / ss_tot,
        "peak_err": float(y_sim.max() - y_exp.max()),
    }


def consistency_check(S, D, u_num, u_input, u_D, k=2.0):
    """ASME V&V 20 style: is |E| within k * u_val?"""
    E = S - D
    u_val = float(np.sqrt(u_num**2 + u_input**2 + u_D**2))
    return E, u_val, abs(E) <= k * u_val


def wilson(s, n, z=1.96):
    p = s / n
    den = 1 + z**2 / n
    centre = (p + z**2 / (2 * n)) / den
    half = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / den
    return centre - half, centre + half


def area_validation_metric(sim, exp):
    """Area between empirical CDFs (same units as the quantity)."""
    sim = np.sort(np.asarray(sim, float))
    exp = np.sort(np.asarray(exp, float))
    xs = np.sort(np.concatenate([sim, exp]))
    F_s = np.searchsorted(sim, xs, side="right") / len(sim)
    F_e = np.searchsorted(exp, xs, side="right") / len(exp)
    dx = np.diff(xs)
    return float(np.sum(np.abs(F_s[:-1] - F_e[:-1]) * dx))


def bootstrap_avm(sim, exp, n_boot=2000, seed=0):
    rng = np.random.default_rng(seed)
    sim = np.asarray(sim, float)
    exp = np.asarray(exp, float)
    vals = []
    for _ in range(n_boot):
        s = rng.choice(sim, size=len(sim), replace=True)
        e = rng.choice(exp, size=len(exp), replace=True)
        vals.append(area_validation_metric(s, e))
    return np.percentile(vals, [2.5, 97.5])


if __name__ == "__main__":
    rng = np.random.default_rng(1)

    # Scalar comparison: peak grip force (N)
    S, D = 61.0, 57.5
    E, u_val, ok = consistency_check(S, D, u_num=0.8, u_input=2.0, u_D=1.2)
    print(f"E = {E:.2f} N, u_val = {u_val:.2f} N, |E| <= 2 u_val: {ok}")

    # Time-series metrics: grip force trace
    t = np.linspace(0, 1, 200)
    exp_trace = 58 * (1 - np.exp(-t / 0.08)) + rng.normal(0, 0.5, t.size)
    sim_trace = 60 * (1 - np.exp(-t / 0.07))
    m = metrics(sim_trace, exp_trace)
    print({k: round(v, 3) for k, v in m.items()})

    # Binary outcomes: physical holds vs simulation prediction
    s_phys, n_phys = 47, 50
    lo, hi = wilson(s_phys, n_phys)
    print(f"physical success = {s_phys}/{n_phys}, 95% Wilson = [{lo:.3f}, {hi:.3f}]")

    # Distribution comparison: cycle time (s)
    sim_ct = rng.normal(2.50, 0.05, 200)
    exp_ct = rng.normal(2.58, 0.08, 40)
    avm = area_validation_metric(sim_ct, exp_ct)
    lo_b, hi_b = bootstrap_avm(sim_ct, exp_ct)
    print(f"area validation metric = {avm:.3f} s, bootstrap 95% = [{lo_b:.3f}, {hi_b:.3f}] s")
```

The numeric outputs vary with the random seed and are not reproduced here. For the scalar example, $u_{val} = \sqrt{0.8^2 + 2.0^2 + 1.2^2} \approx 2.49$ N, so $2u_{val} \approx 4.98$ N, and the error $E = 3.5$ N is within that band, meaning no model-form error is demonstrated at that coverage. For the Wilson example, 47 of 50 successes gives an interval of roughly 0.84 to 0.98.

### Example: Predicted vs Measured Grasp-Slip Onset

A common system-level validation compares the acceleration at which a part first slips. For a two-finger friction grasp with normal force $F_n$ per finger and friction coefficient $\mu$, the quasi-static slip acceleration (acceleration of the gripper added to gravity along the slip direction) is:

$$a_{slip} = \frac{2\,\mu\,F_n}{m} - g$$

for a vertical lift. With $\mu = 0.6$, $F_n = 30$ N, $m = 0.8$ kg: $a_{slip} = 2(0.6)(30)/0.8 - 9.81 = 45 - 9.81 = 35.2$ m/s². The simulation should reproduce this order of magnitude; a measured onset far below it signals friction overestimation, force loss through finger compliance, or pad conditions not modeled. Because the formula neglects torque effects, finite contact patches, and dynamics, treat it as a sanity bound rather than a prediction [Inference: real onsets are commonly lower than the idealized bound because of off-center loading and force dynamics].

### Visual and Qualitative Comparison

Quantitative metrics should be supported by qualitative evidence:

- Overlay simulated and measured traces with uncertainty bands.
- Synchronized video of the test and the simulation playback, to compare failure modes (slip direction, rotation, bounce).
- Residual plots versus input variables, which reveal systematic trends (for example, error growing with speed).
- Parity plots (simulated versus measured) with the identity line and uncertainty bars.
- Bland-Altman style plots (difference versus mean) to expose proportional bias.

Systematic structure in residuals (trend, correlation with an input, periodic content) indicates model-form error or an omitted effect, while structureless scatter consistent with measurement noise indicates the model has captured the dominant physics.

### Domain of Validity and Extrapolation

Document the **validated domain** explicitly:

| Dimension | Example Entry |
| --- | --- |
| Part mass | 0.05 to 1.0 kg |
| Part materials and surface condition | Anodized aluminum, painted steel, clean and lightly oiled |
| Gripper force setting | 20 to 80 N |
| Peak acceleration | up to 15 m/s² |
| Temperature | 15 to 35 °C |
| Supply pressure | 5.5 to 6.5 bar |
| Gripper age | Up to 500,000 cycles |
| Software versions | Simulation engine and controller versions tested |

Using the model outside this domain is **extrapolation**. Extrapolated predictions need extra caution, additional tests at the new conditions, or explicit inflation of uncertainty. Treat any change in hardware (new finger pads, different cup material), software (controller or engine version), or process conditions as a trigger for re-validation of the affected aspects.

### Continuous Validation in Service

Validation continues after deployment, particularly when the simulation is used as a digital twin:

- Compare predicted and measured cycle times, grip times, and vacuum levels during production; track residuals over time.
- Flag drift: persistent residual growth means the tool changed (wear, contamination) or the model no longer fits.
- Re-run regression simulations on every model, parameter, or software change, with fixed seeds and logged settings, against a stored benchmark set of validated cases.
- Version models and link each to its validation record, so a result can always be traced to the evidence that supported it.

A normalized residual flag for monitoring:

$$r_k = \frac{y_k^{meas} - y_k^{pred}}{\sigma_k}, \qquad |r_k| > r_{thr}$$

with $r_{thr}$ typically between 3 and 4 for roughly Gaussian noise [Inference: real residuals are rarely Gaussian, so tune thresholds on historical data].

### Documentation and Reporting

A validation report should contain, at minimum:

1. **Intended use and application domain**, with the decision supported and its consequence.
2. **Model description**: engine and version, model format, geometry source, all parameters with values, units, sources (measured, datasheet, calibrated), and uncertainties.
3. **Verification evidence**: code checks, convergence studies, numerical uncertainty.
4. **Experimental design**: setup, instrumentation with calibration status and accuracy, number of replicates, randomization, environmental conditions.
5. **Calibration versus validation data split**, stated explicitly.
6. **Results**: metrics with uncertainty, plots, failure-mode comparison, classification performance where relevant.
7. **Acceptance criteria** (written beforehand) and the pass/fail outcome for each.
8. **Limitations and validated domain**, including known discrepancies and unmodeled effects.
9. **Traceability**: raw data location, scripts, seeds, software versions, and the model revision validated.
10. **Residual risk and recommended physical checks** for conditions not covered.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Calibrating and validating on the same data | Overstated predictive accuracy | Hold out independent validation data |
| Comparing without uncertainty | Cannot tell model error from noise | Quantify experimental and simulation uncertainty |
| Reporting only $R^2$ or correlation | Hides bias and scale error | Use bias, RMSE, peak error, and timing metrics together |
| Setting acceptance criteria after seeing results | Confirmation bias | Define criteria in advance |
| Validating a nominal model for a worst-case decision | Optimistic prediction in the cases that matter | Validate at domain edges and worst-case conditions |
| Ignoring numerical error | Compensating errors masquerade as validity | Convergence study first |
| Tuning physically meaningless parameters | Good fit, poor generalization | Check identifiability; prefer measured parameters |
| Too few replicates | Wide, uninformative intervals | Plan sample size; use confidence intervals |
| Using wrong TCP or work-object frame in the comparison | Calibration error mistaken for model error | Apply measured frames in the simulation |
| Mismatched controller or software versions | Timing and motion differ | Match versions between simulation and hardware |
| Test fixture compliance ignored | Apparent model error | Characterize fixture stiffness and model it |
| Unsynchronized sensors | Misleading lag and phase errors | Common clock, timestamps at source |
| Single successful demo treated as validation | No statistical meaning | Run enough trials and report intervals |
| No re-validation after hardware change | Stale evidence | Tie validation record to model revision and hardware configuration |
| Treating a validated simulation as safety certification | Unsafe deployment | Follow applicable safety standards with measurement-based verification |

### Safety Considerations

Validation of simulation does not substitute for safety validation. Force and pressure limits for collaborative operation are verified with calibrated measurement devices under ISO/TS 15066 and ISO 10218, not by simulated contact results. Safety functions remain in certified hardware and controllers designed to standards such as ISO 13849-1 and IEC 62061. Simulation may inform the design of safety measures and the choice of test configurations, but the physical test evidence governs.

### Standards and References

- ASME V&V 10: verification and validation in computational solid mechanics.
- ASME V&V 20: verification and validation in computational fluid dynamics and heat transfer.
- ASME V&V 40: assessing credibility of computational modeling through verification and validation.
- AIAA G-077: guide for the verification and validation of computational fluid dynamics simulations.
- NASA-STD-7009: standard for models and simulations.
- JCGM 100 (GUM): evaluation of measurement data, guide to the expression of uncertainty in measurement.
- ISO 5725: accuracy (trueness and precision) of measurement methods and results.
- ISO/IEC 17025: competence of testing and calibration laboratories.
- ISO 9283: performance criteria and test methods for manipulating industrial robots.
- ISO 9409-1: mechanical interface for end-effectors.
- ISO 10218-1 and -2, ISO/TS 15066: robot and collaborative robot safety.
- ISO 13849-1, IEC 62061: safety-related control systems.
- Roache, *Verification and Validation in Computational Science and Engineering*; Oberkampf and Roy, *Verification and Validation in Scientific Computing*.

[Unverified: standard numbering, scope, and current editions change over time; confirm applicability before citing in project documentation.]

**Conclusion**

Validating simulation against physical testing is an evidence-building process, not a single comparison. Start from the intended use and the consequence of being wrong, verify numerical accuracy, characterize parameters through measurement, calibrate on one dataset, and test predictions on independent data across a hierarchy from unit physics to the full cell. Quantify uncertainty on both the simulation and experimental sides, use metrics that expose bias, timing, peaks, and distributions rather than correlation alone, and fix acceptance criteria in advance. State the validated domain, treat any change in hardware, software, or process conditions as a trigger to re-validate, and keep monitoring residuals in service. The result is a model whose credibility is documented and bounded, which supports engineering decisions without replacing physical testing and safety validation.

**Related Topics**

- Uncertainty quantification and Monte Carlo propagation for robotic cells
- Sensitivity analysis methods (Sobol indices, Morris screening)
- Bayesian calibration and model discrepancy
- System identification of grippers and contact parameters
- Measurement systems analysis and sensor calibration
- Design of experiments for tooling tests
- Sim-to-real transfer and domain randomization
- Digital twin residual monitoring and drift detection
- Grasp success statistics and reliability demonstration
- Metrology of TCP and work-object calibration (laser tracker, CMM)
- High-speed video and force-sensing test fixtures
- Credibility assessment frameworks (ASME V&V 40, NASA-STD-7009)