## Simulation Verification, Validation, and Credibility


### Overview and Motivation

**Simulation Verification, Validation, and Credibility** is the body of practice that answers a single question: *can the results of this simulation be trusted for the decision it is meant to support?* A simulation is a model executed on a computer, and every stage from conceptual abstraction to numerical solution to data input can introduce error. Credibility activities identify, quantify, and communicate that error and the uncertainty around it.

The three terms have distinct meanings:

| Term | Question answered | Compares | Nature |
| --- | --- | --- | --- |
| **Verification** | "Are we solving the equations (or implementing the specification) correctly?" | Code and numerical solution against the conceptual model and mathematical specification | Mathematics and software engineering |
| **Validation** | "Are we solving the right equations?" | Simulation results against experimental or operational reality | Physics and evidence |
| **Credibility** | "Is the evidence sufficient for the intended use, at the risk level involved?" | The totality of V&V and UQ evidence against decision requirements | Judgment and risk management |

A commonly cited formulation separates the model-development path from the evidence path: reality is abstracted into a conceptual model, implemented as a computerized model, and executed to produce results. Verification checks the implementation steps, and validation checks the results against reality.

**Why it matters for Cyber-Physical Systems (CPS) and Industry 4.0**

- A CPS couples computation, networking, and physical processes. A digital twin used for predictive maintenance, virtual commissioning, or closed-loop optimization influences real assets, so an unjustified model can cause damage, downtime, or safety incidents.
- Co-simulation composes several models, each with its own validity range, solvers, and time steps. Errors can originate in the coupling itself (step-size choice, extrapolation of inputs, algebraic loops), not only in the components.
- Hardware-in-the-loop (HIL), software-in-the-loop (SIL), and model-in-the-loop (MIL) testing are only meaningful if the virtual parts are credible representations of the plant they replace.
- Regulators and standards bodies increasingly expect documented simulation credibility in safety-relevant domains such as automotive, aerospace, medical devices, and functional safety.

**Key Points**

- Credibility is always relative to an **intended use**. A model credible for ranking design alternatives may be unfit for predicting absolute failure loads.
- Verification must precede validation. If the numerical error is unknown, agreement or disagreement with experiments cannot be interpreted.
- Agreement with data is necessary but not sufficient. A model can match data for the wrong reasons (compensating errors, over-calibration).

### Core Terminology

| Term | Definition |
| --- | --- |
| **Intended use** | The specific decision or purpose the simulation supports, including the quantities of interest (QoI) and the operating domain |
| **Quantity of Interest (QoI)** | The output(s) that matter for the decision, such as peak temperature, settling time, or throughput |
| **Application domain** | The range of inputs, parameters, and conditions where the model will actually be used |
| **Validation domain** | The range covered by validation experiments; may be smaller than the application domain |
| **Conceptual model** | The abstraction of reality (assumptions, equations, simplifications) |
| **Computerized model** | The software implementation of the conceptual model |
| **Code verification** | Evidence that the software correctly implements the intended numerical algorithms |
| **Solution (calculation) verification** | Estimation of the numerical error in a particular simulation (discretization, iteration, round-off) |
| **Model calibration** | Adjustment of model parameters to improve agreement with data |
| **Validation metric** | A quantitative measure of agreement between simulation and experiment, accounting for uncertainty |
| **Aleatory uncertainty** | Irreducible variability inherent in the system (for example, manufacturing tolerances, sensor noise) |
| **Epistemic uncertainty** | Reducible uncertainty from lack of knowledge (for example, an unknown parameter value, model-form ignorance) |
| **Uncertainty Quantification (UQ)** | The process of characterizing and propagating uncertainties to the outputs |
| **Credibility** | The degree of trust in the predictive capability of the model for the intended use |
| **Accreditation** | An official determination that a model is acceptable for a specific purpose (common in defense modeling and simulation) |

**Refresher: VV&A.** The defense modeling and simulation community uses the acronym **VV&A** (Verification, Validation, and Accreditation). Accreditation adds a formal management decision on top of the technical V&V evidence.

### Conceptual Framework

(svg_diagram) The diagram below shows how verification and validation relate to the model-development chain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Verification and Validation in the Modeling Chain (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Verification and Validation in the Modeling Chain (svg_diagram)</text>
<rect x="290" y="45" width="200" height="50" rx="6" fill="#f3e8fb" stroke="#6b46c1" />
<text x="390" y="66" text-anchor="middle" font-weight="bold">Reality of Interest</text>
<text x="390" y="84" text-anchor="middle">(physical system, experiments)</text>
<rect x="40" y="170" width="200" height="55" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="140" y="192" text-anchor="middle" font-weight="bold">Conceptual Model</text>
<text x="140" y="210" text-anchor="middle">(assumptions, equations)</text>
<rect x="290" y="170" width="200" height="55" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="390" y="192" text-anchor="middle" font-weight="bold">Computerized Model</text>
<text x="390" y="210" text-anchor="middle">(code, solvers, data)</text>
<rect x="540" y="170" width="200" height="55" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="640" y="192" text-anchor="middle" font-weight="bold">Simulation Results</text>
<text x="640" y="210" text-anchor="middle">(QoI with numerical error)</text>
<line x1="330" y1="95" x2="170" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<text x="215" y="125" text-anchor="middle" font-style="italic">Analysis / abstraction</text>
<line x1="240" y1="198" x2="288" y2="198" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="490" y1="198" x2="538" y2="198" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<text x="264" y="190" text-anchor="middle" font-size="11">Programming</text>
<text x="514" y="190" text-anchor="middle" font-size="11">Execution</text>
<rect x="150" y="285" width="190" height="45" rx="6" fill="#e6f6ec" stroke="#2f855a" stroke-width="2" />
<text x="245" y="305" text-anchor="middle" font-weight="bold">Code Verification</text>
<text x="245" y="321" text-anchor="middle">(correct implementation)</text>
<rect x="400" y="285" width="190" height="45" rx="6" fill="#e6f6ec" stroke="#2f855a" stroke-width="2" />
<text x="495" y="305" text-anchor="middle" font-weight="bold">Solution Verification</text>
<text x="495" y="321" text-anchor="middle">(numerical error estimate)</text>
<line x1="245" y1="285" x2="265" y2="228" stroke="#2f855a" stroke-dasharray="4,3" />
<line x1="495" y1="285" x2="560" y2="228" stroke="#2f855a" stroke-dasharray="4,3" />
<path d="M640 225 L640 262 L700 262 L700 70 L492 70" fill="none" stroke="#b7791f" stroke-width="2" marker-end="url(#ar)" />
<rect x="610" y="345" width="150" height="40" rx="6" fill="#fff4dc" stroke="#b7791f" />
<text x="685" y="362" text-anchor="middle" font-weight="bold">Validation</text>
<text x="685" y="377" text-anchor="middle">(results vs. reality)</text>
<line x1="700" y1="262" x2="700" y2="345" stroke="#b7791f" stroke-dasharray="4,3" />
</svg>

### Verification

#### Code Verification

Code verification asks whether the software faithfully implements the intended mathematical model and numerical scheme. It is concerned with **bugs and algorithmic mistakes**, and uses problems where the exact answer is known.

| Technique | Description |
| --- | --- |
| **Analytical benchmarks** | Compare against closed-form solutions of simplified cases (for example, an RC circuit step response, a damped oscillator) |
| **Method of Manufactured Solutions (MMS)** | Choose an arbitrary smooth solution, substitute it into the governing equations to derive a source term, add that term to the code, and check that the code recovers the chosen solution at the theoretical rate |
| **Order-of-accuracy testing** | Refine the mesh or time step systematically and confirm the observed convergence order matches the theoretical order of the scheme |
| **Conservation and symmetry checks** | Verify that quantities that must be conserved (mass, energy, charge) or symmetric behaviors are reproduced within tolerance |
| **Unit and regression testing** | Automated tests on individual functions and on previously verified outputs |
| **Code-to-code comparison** | Compare against an independently developed code; agreement increases confidence but does not prove correctness, since both could share an error |
| **Static analysis and code review** | Detect defects without executing the code |

**Observed order of accuracy.** With solutions $f_1, f_2, f_3$ on three systematically refined grids with constant refinement ratio $r$ (from finest to coarsest), the observed order $p$ is:

$$p = \frac{\ln\left(\dfrac{f_3 - f_2}{f_2 - f_1}\right)}{\ln r}$$

If $p$ differs substantially from the formal order of the scheme, suspect an implementation bug, a solution outside the asymptotic range, or a nonsmooth problem. For time integration, the same idea applies with time steps $\Delta t$, $\Delta t/r$, $\Delta t/r^2$.

**Method of Manufactured Solutions example.** Suppose the code solves the 1D heat equation $u_t = \alpha u_{xx} + s(x,t)$. Choose $u_m(x,t) = e^{-t}\sin(\pi x)$. Substituting gives the required source:

$$s(x,t) = \frac{\partial u_m}{\partial t} - \alpha\frac{\partial^2 u_m}{\partial x^2} = \left(-1 + \alpha\pi^2\right)e^{-t}\sin(\pi x)$$

Run the code with this $s$ and boundary conditions taken from $u_m$, then measure the error against $u_m$ as the grid is refined. The manufactured solution does not need to be physically realistic, because the goal is to test the code, not the physics.

#### Solution (Calculation) Verification

Solution verification estimates the numerical error in a **specific** simulation. Sources include:

- **Spatial discretization error** (mesh size)
- **Temporal discretization error** (integration step size)
- **Iterative convergence error** (nonlinear or linear solver tolerance)
- **Round-off error** (finite precision)
- **Coupling error** in co-simulation (communication step size, input extrapolation, loop iteration)

**Richardson extrapolation and the Grid Convergence Index (GCI).** For a scheme of observed order $p$ and refinement ratio $r$, the extrapolated estimate of the exact solution is:

$$f_{\text{exact}} \approx f_1 + \frac{f_1 - f_2}{r^p - 1}$$

The Grid Convergence Index expresses the numerical uncertainty as a banded estimate on the fine-grid solution:

$$\text{GCI}_{\text{fine}} = \frac{F_s\,|\epsilon|}{r^p - 1}, \qquad \epsilon = \frac{f_2 - f_1}{f_1}$$

where $F_s$ is a safety factor, commonly 1.25 when three or more grids are used and 3.0 for two grids. These procedures assume the solutions lie in the asymptotic convergence range and are smooth, which should be checked rather than assumed.

**Key Points**

- Code verification is done once per code version (and repeated after changes). Solution verification is done for each application problem.
- If numerical error is comparable to the validation tolerance, the validation comparison is inconclusive.

#### Verification of Co-Simulation Specifically

Co-simulation introduces error sources that do not exist inside a monolithic solver. The table lists checks relevant to master-algorithm and coupling verification.

| Concern | Verification approach |
| --- | --- |
| Communication step size | Repeat the run at progressively smaller communication steps and observe convergence of the QoI |
| Input extrapolation | Compare zero-order hold with higher-order extrapolation or interpolation where the interface supports it |
| Algebraic loops | Check that fixed-point or Newton iteration converges and quantify the residual |
| Energy conservation across interfaces | Monitor power or energy balance at coupling variables; a persistent imbalance indicates coupling error |
| Component FMU correctness | Verify each component standalone against its own reference before coupling |
| Reproducibility | Confirm that repeated runs with identical settings give identical (or tolerance-bounded) results, including on different machines |
| Time-stamp and event handling | Verify that discrete events (state events, controller samples) occur at the intended times |

The Functional Mock-up Interface community provides tooling for checking FMU compliance against the standard, such as the FMI Compliance Checker. The tool set and features change over time [Unverified: check the current FMI standard website for the maintained tooling].

**Example: energy-balance check at a coupling interface.** For a mechanical coupling with force $F$ and velocity $v$ exchanged between two subsystems, the net power flowing through the interface should be near zero. A simple monitor accumulates the energy residual:

$$E_{\text{err}}(t) = \int_0^t \left( F_A v_A - F_B v_B \right) dt$$

where subscripts $A$ and $B$ denote the values as seen by each subsystem. Growth of $|E_{\text{err}}|$ with time indicates that the coupling is injecting or dissipating spurious energy. This monitor does not by itself prove correctness, but a drifting value is a clear warning.

### Validation

#### Validation Experiments

Validation compares simulation to **evidence about reality**. A good validation experiment is designed with the model in mind:

- It measures the same QoI the model predicts, with documented measurement uncertainty.
- Its boundary and initial conditions are measured well enough to be used as model inputs.
- It covers a range of conditions relevant to the application domain.
- It is **blind or partially blind** where possible, meaning that model parameters were not tuned after seeing the result.

Common data sources in an Industry 4.0 context include laboratory test rigs, instrumented production assets, historians and SCADA records, and HIL experiments.

#### Validation Hierarchy

Complex systems are usually validated in tiers, because full-system tests are expensive and give less diagnostic information.

| Tier | Scope | Data availability | Diagnostic power |
| --- | --- | --- | --- |
| Unit / material | Constitutive laws, individual components | High, cheap, controlled | High |
| Benchmark case | Simplified subsystem with key physics | Moderate | Moderate to high |
| Subsystem | Interacting components, such as a drive train | Fewer experiments | Moderate |
| Complete system | Full machine, line, or plant | Scarce and expensive | Low (many effects mixed) |

(svg_diagram) The following schematic shows the pyramid structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Validation Hierarchy Pyramid (svg_diagram)</title>
<rect x="0" y="0" width="640" height="330" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Validation Hierarchy Pyramid (svg_diagram)</text>
<polygon points="320,45 400,105 240,105" fill="#f3e8fb" stroke="#6b46c1" />
<text x="320" y="92" text-anchor="middle" font-weight="bold">System</text>
<polygon points="240,105 400,105 450,165 190,165" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="320" y="140" text-anchor="middle" font-weight="bold">Subsystem</text>
<polygon points="190,165 450,165 500,225 140,225" fill="#fff4dc" stroke="#b7791f" />
<text x="320" y="200" text-anchor="middle" font-weight="bold">Benchmark cases</text>
<polygon points="140,225 500,225 550,285 90,285" fill="#e6f6ec" stroke="#2f855a" />
<text x="320" y="260" text-anchor="middle" font-weight="bold">Unit / material tests</text>
<text x="590" y="75" text-anchor="end" font-size="11">fewer tests, higher cost</text>
<text x="590" y="275" text-anchor="end" font-size="11">more tests, lower cost</text>
</svg>

#### Validation Metrics

A validation metric turns the visual comparison of curves into a number that accounts for uncertainty in both the simulation and the experiment.

| Metric type | Example | Comment |
| --- | --- | --- |
| Point-wise error | Relative error at a single QoI value | Simple, but ignores uncertainty |
| Norm-based error | Relative $L_2$ error over a time series | Common; hides local deviations |
| Maximum deviation | $\max_t \lvert y_{\text{sim}} - y_{\text{exp}} \rvert$ | Important for limit checks and safety |
| Confidence-interval based | Compare the experimental confidence interval with the interval from UQ | Accounts for uncertainty on both sides |
| Area (probability-box) metric | Distance between simulated and experimental cumulative distribution functions | Handles aleatory and epistemic uncertainty |
| Correlation-based | Pearson coefficient, coefficient of determination $R^2$ | Detects shape agreement; insensitive to offset or scale unless combined with others |
| Frequency-domain or feature-based | Compare spectra, peak frequencies, damping ratios | Suited to dynamic and vibratory systems |

A classic confidence-interval metric compares the mean error to its uncertainty. Let $\bar{E} = \bar{y}_{\text{sim}} - \bar{y}_{\text{exp}}$ and let $u_E$ combine the numerical, input, and experimental uncertainty. The simulation is judged consistent with data within the stated uncertainty when:

$$|\bar{E}| \le k\,u_E$$

where $k$ is a coverage factor chosen to match the desired confidence level (for example about 2 for roughly 95% under normality). The acceptance criterion should be defined before the comparison is made and should derive from the intended use, not from whatever agreement the model happens to achieve.

**Time-series validation caveat.** For dynamic systems, a small phase shift can produce a large point-wise error even if the waveform shape is right, while a model with the wrong dynamics can still produce a low norm-based error on a slowly varying signal. Combine amplitude, phase, and feature-based metrics.

#### Calibration versus Validation

| Aspect | Calibration | Validation |
| --- | --- | --- |
| Purpose | Tune parameters to match data | Test the predictive capability |
| Data use | Training data | **Independent** data not used for tuning |
| Risk | Overfitting, compensating errors | Declaring success from data already used |

The key discipline is to **separate calibration data from validation data**. A model validated only on its calibration set has not been validated in a predictive sense.

### Uncertainty Quantification (UQ)

UQ supplies the uncertainty bands that make validation metrics meaningful and that turn a simulation result into a decision-ready statement.

**Sources of uncertainty in a simulation**

| Source | Examples | Typical treatment |
| --- | --- | --- |
| Input / parameter uncertainty | Material properties, manufacturing tolerances, sensor bias | Probability distributions (aleatory) or intervals (epistemic) |
| Model-form uncertainty | Neglected physics, simplified constitutive law | Model discrepancy terms, comparison of alternative models |
| Numerical uncertainty | Discretization, iteration, coupling error | Solution verification estimates |
| Experimental uncertainty | Measurement noise, calibration, repeatability | Uncertainty budget per GUM-style practice |
| Extrapolation uncertainty | Application domain outside validation domain | Expert judgment, extrapolation bounds, conservatism |

**Propagation methods**

| Method | Idea | Strength | Limitation |
| --- | --- | --- | --- |
| Monte Carlo | Sample inputs, run the model, collect output statistics | Simple, dimension-independent convergence | Slow convergence, $O(N^{-1/2})$; costly for expensive models |
| Latin Hypercube Sampling | Stratified sampling | Better coverage than plain Monte Carlo for the same $N$ | Still many runs |
| Polynomial chaos | Orthogonal polynomial expansion in random inputs | Few runs for smooth responses; yields sensitivities | Degrades in high dimension or nonsmooth responses |
| Surrogate-assisted sampling | Monte Carlo on a fast surrogate of the model | Cheap | Surrogate error must be controlled |
| Interval / probability-box analysis | Bounds for epistemic quantities | Honest when distributions are unknown | Bounds can be wide |
| Bayesian calibration | Posterior distribution of parameters given data | Quantifies parameter uncertainty and discrepancy | Computationally demanding |

**Sensitivity analysis.** Variance-based global sensitivity (Sobol indices) shows which inputs dominate output variance. The first-order index for input $X_i$ is:

$$S_i = \frac{\mathrm{Var}\left(\mathbb{E}[Y \mid X_i]\right)}{\mathrm{Var}(Y)}$$

Sensitivity results guide where to invest validation and measurement effort: inputs with large indices deserve better data.

**Example: Monte Carlo UQ for a first-order system.** The following Python code propagates uncertain parameters through a simple thermal model and compares the resulting confidence band with a hypothetical measurement. All numbers are illustrative.

```python
import numpy as np

rng = np.random.default_rng(42)

def thermal_model(t, R, C, T_amb, P):
    """First-order thermal response: C dT/dt = P - (T - T_amb)/R, T(0)=T_amb."""
    tau = R * C
    return T_amb + P * R * (1.0 - np.exp(-t / tau))

t = np.linspace(0, 600, 121)                        # seconds

# Uncertain parameters (aleatory: tolerances; assumed distributions)
N = 5000
R   = rng.normal(0.50, 0.03, N)                     # K/W
C   = rng.normal(400.0, 25.0, N)                    # J/K
Tam = rng.normal(22.0, 1.0, N)                      # deg C
P   = 40.0                                          # W (treated as known)

T = np.array([thermal_model(t, R[i], C[i], Tam[i], P) for i in range(N)])

mean = T.mean(axis=0)
lo, hi = np.percentile(T, [2.5, 97.5], axis=0)       # 95% band

# Hypothetical experimental data (illustrative only)
t_exp = np.array([60, 180, 300, 420, 600])
T_exp = np.array([29.1, 36.8, 40.9, 42.3, 42.6])
u_exp = 0.4                                          # measurement std. dev., deg C

idx = np.searchsorted(t, t_exp)
for ti, Ti, k in zip(t_exp, T_exp, idx):
    # Combine model band half-width and measurement uncertainty
    u_model = (hi[k] - lo[k]) / (2 * 1.96)
    u_tot = np.hypot(u_model, u_exp)
    E = mean[k] - Ti
    status = "consistent" if abs(E) <= 2 * u_tot else "INCONSISTENT"
    print(f"t={ti:4d}s  sim={mean[k]:.2f}  exp={Ti:.2f}  "
          f"E={E:+.2f}  u_tot={u_tot:.2f}  -> {status}")
```

**Output** (illustrative; values depend on seed and assumed distributions)



```
t=  60s  sim=28.70  exp=29.10  E=-0.40  u_tot=1.10  -> consistent
t= 180s  sim=36.20  exp=36.80  E=-0.60  u_tot=1.30  -> consistent
t= 300s  sim=40.10  exp=40.90  E=-0.80  u_tot=1.40  -> consistent
t= 420s  sim=41.80  exp=42.30  E=-0.50  u_tot=1.50  -> consistent
t= 600s  sim=42.70  exp=42.60  E=+0.10  u_tot=1.55  -> consistent
```

**Explanation.** The check is run point by point and combines model uncertainty with measurement uncertainty before judging consistency. Because the model band is wide relative to the measurement noise, "consistent" here is a weak statement: a wide band passes almost anything. A credibility review should therefore also ask whether the band is narrow enough for the intended use.

### Credibility Assessment Frameworks

Several standards and guidance documents provide structured ways to demonstrate and rate credibility. The summaries below describe their general approach. Details and current versions should be checked against the source documents [Unverified: edition and numbering can change].

| Framework | Origin / domain | Core idea |
| --- | --- | --- |
| **ASME V&V 10** | Computational solid mechanics | Process for verification, validation, and UQ in solid mechanics |
| **ASME V&V 20** | Computational fluid dynamics and heat transfer | Standard for the verification and validation of CFD and heat-transfer models, with a quantitative comparison framework |
| **ASME V&V 40** | Medical devices | **Risk-informed credibility**: required credibility depends on the model's influence on the decision and the consequence of a wrong decision |
| **NASA-STD-7009** | Aerospace models and simulations | Defines a Credibility Assessment Scale rated across several factors, with reporting of results and caveats |
| **AIAA G-077** | Aerospace CFD | Guide for V&V of computational fluid dynamics simulations |
| **IEEE 1516.4 / DoD VV&A practice** | Distributed and defense simulation | Recommended practice for VV&A of federations |
| **ISO 26262, ISO 21448 (SOTIF)** | Automotive functional safety and safety of the intended function | Include requirements for tool qualification and for simulation used to support safety arguments |
| **ISO/IEC 25010 and software V&V standards** | Software quality | Software-level verification practices applicable to simulation codes |
| **ASAM OpenSCENARIO / OSI and related** | Automotive simulation interfaces | Interface standards that support reproducible, interoperable scenario simulation [Unverified: scope of credibility guidance varies] |

#### Risk-Informed Credibility (ASME V&V 40 Approach)

The central idea is that the effort spent on credibility should scale with the **risk** associated with using the model.

| Step | Activity |
| --- | --- |
| 1. State the question of interest | The decision to be informed |
| 2. Define the context of use | Role of the model and QoI; what else informs the decision |
| 3. Assess **model risk** | Combination of **model influence** (how much the decision relies on the model) and **decision consequence** (impact of a wrong decision) |
| 4. Set **credibility goals** | Required rigor for each credibility factor |
| 5. Plan and execute credibility activities | Verification, validation, UQ to the planned depth |
| 6. Compare evidence with goals | Judge whether credibility is sufficient |
| 7. Decide and document | Accept, refine, or restrict the context of use |

A model used only to screen early design options has low risk and needs lighter evidence. A model that replaces a physical safety test has high influence and high consequence and needs stronger evidence.

(svg_diagram) The following matrix illustrates the risk logic.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Model Risk Matrix (svg_diagram)</title>
<rect x="0" y="0" width="560" height="340" fill="#ffffff" />
<text x="280" y="24" text-anchor="middle" font-size="16" font-weight="bold">Model Risk Matrix (svg_diagram)</text>

<text x="300" y="320" text-anchor="middle" font-weight="bold">Model influence on the decision</text>

<text x="95" y="62" text-anchor="middle" font-weight="bold" transform="rotate(-90 95 62)"> </text>

<text x="30" y="175" text-anchor="middle" font-weight="bold" transform="rotate(-90 30 175)">Decision consequence</text>

<text x="195" y="285" text-anchor="middle">Low</text>

<text x="305" y="285" text-anchor="middle">Medium</text>

<text x="415" y="285" text-anchor="middle">High</text>

<text x="115" y="235" text-anchor="end">Low</text>

<text x="115" y="180" text-anchor="end">Medium</text>

<text x="115" y="125" text-anchor="end">High</text>

<rect x="140" y="210" width="110" height="50" fill="#e6f6ec" stroke="#2f855a" />
<rect x="250" y="210" width="110" height="50" fill="#e6f6ec" stroke="#2f855a" />
<rect x="360" y="210" width="110" height="50" fill="#fff4dc" stroke="#b7791f" />
<rect x="140" y="155" width="110" height="50" fill="#e6f6ec" stroke="#2f855a" />
<rect x="250" y="155" width="110" height="50" fill="#fff4dc" stroke="#b7791f" />
<rect x="360" y="155" width="110" height="50" fill="#fbe3e3" stroke="#c53030" />
<rect x="140" y="100" width="110" height="50" fill="#fff4dc" stroke="#b7791f" />
<rect x="250" y="100" width="110" height="50" fill="#fbe3e3" stroke="#c53030" />
<rect x="360" y="100" width="110" height="50" fill="#fbe3e3" stroke="#c53030" />

<text x="195" y="240" text-anchor="middle" font-size="11">low risk</text>

<text x="305" y="240" text-anchor="middle" font-size="11">low risk</text>

<text x="415" y="240" text-anchor="middle" font-size="11">medium</text>

<text x="195" y="185" text-anchor="middle" font-size="11">low risk</text>

<text x="305" y="185" text-anchor="middle" font-size="11">medium</text>

<text x="415" y="185" text-anchor="middle" font-size="11">high</text>

<text x="195" y="130" text-anchor="middle" font-size="11">medium</text>

<text x="305" y="130" text-anchor="middle" font-size="11">high</text>

<text x="415" y="130" text-anchor="middle" font-size="11">high</text>

</svg>

The exact mapping of influence and consequence levels to risk is set by the project or governing standard. The matrix above is illustrative.

#### Credibility Factors

A multi-factor view, as used in NASA-STD-7009-style assessments, rates each factor on an ordinal scale and reports the lowest or most limiting factors, rather than averaging them into a single comforting number.

| Factor group | Typical factors |
| --- | --- |
| Technical review and development | Verification, validation, input pedigree, results uncertainty |
| Process and management | Use history, model/simulation management, people qualifications |
| Reporting | Results robustness, assumptions and limitations documented |

### Validation and Credibility Across the CPS Lifecycle

| Stage | Simulation role | Credibility emphasis |
| --- | --- | --- |
| Concept and design | Trade studies, architecture comparison | Relative accuracy, ranking fidelity |
| Detailed design | Performance prediction, control design | Quantitative accuracy within the operating envelope |
| Virtual commissioning | Test PLC and robot programs against a plant model | Timing and I/O behavior fidelity, fault behavior |
| Verification and certification | Replace or supplement physical tests | Highest rigor, traceable evidence, tool qualification |
| Operation (digital twin) | State estimation, prediction, optimization | Continuous validation against live data, drift detection |
| Maintenance and retrofit | What-if analysis on modified assets | Re-validation after any change in plant or model |

**Continuous validation for digital twins.** A twin in operation has an advantage: it can be compared with real measurements continuously. A drift monitor computes the residual between predicted and measured signals and raises an alert when it leaves its expected band.

```python
import numpy as np
from collections import deque

class TwinCredibilityMonitor:
    """Rolling residual monitor for a digital twin signal."""
    def __init__(self, window=200, k_sigma=3.0, baseline_std=None):
        self.buf = deque(maxlen=window)
        self.k = k_sigma
        self.baseline_std = baseline_std   # residual std from validation phase

    def update(self, y_meas, y_pred):
        r = y_meas - y_pred
        self.buf.append(r)
        if len(self.buf) < self.buf.maxlen:
            return "warming_up"
        arr = np.asarray(self.buf)
        mean_shift = abs(arr.mean())
        std_now = arr.std(ddof=1)
        if self.baseline_std is None:
            self.baseline_std = std_now    # first full window defines baseline
            return "baseline_set"
        if mean_shift > self.k * self.baseline_std / np.sqrt(len(arr)):
            return "bias_drift"
        if std_now > 1.5 * self.baseline_std:
            return "variance_increase"
        return "ok"
```

**Explanation.** The monitor distinguishes a **bias shift** (mean residual moves away from zero, suggesting a changed parameter or sensor offset) from a **variance increase** (noisier residuals, suggesting a degraded sensor or unmodeled dynamics). The thresholds here are examples. In practice they should be derived from the validation phase and tuned to acceptable false-alarm rates. Using the first full window as the baseline is a simplification and assumes the system is healthy at that time.

### Practical V&V Workflow

```mermaid
flowchart TD
    A[Define intended use, QoI, and application domain] --> B[Assess model risk: influence and consequence]
    B --> C[Set credibility goals and acceptance criteria]
    C --> D[Code verification: MMS, benchmarks, order of accuracy]
    D --> E[Solution verification: convergence, GCI, coupling error]
    E --> F[Plan validation experiments and hierarchy]
    F --> G[Calibrate using calibration data only]
    G --> H[Quantify uncertainty: inputs, model form, numerical, experimental]
    H --> I[Validate on independent data with metrics]
    I --> J{Acceptance criteria met?}
    J -- No --> K[Diagnose: model form, inputs, numerics, or experiment]
    K --> D
    J -- Yes --> L[Assess extrapolation to application domain]
    L --> M[Document evidence, assumptions, limitations]
    M --> N[Decision: accept, restrict use, or gather more evidence]
    N --> O[Operate with monitoring and re-validation triggers]
```

### Documentation and Traceability

Credibility is communicated through documentation. A model credibility report typically includes:

| Section | Content |
| --- | --- |
| Intended use and scope | Question of interest, QoI, application domain |
| Model description | Assumptions, governing equations, parameters, version |
| Verification evidence | Test cases, observed orders, GCI or equivalent, coupling studies |
| Validation evidence | Experimental setup, uncertainty budget, metrics, results |
| UQ and sensitivity | Input distributions and their sources, propagation method, sensitivity ranking |
| Limitations | Known weaknesses, unvalidated regions, excluded physics |
| Configuration control | Code and model versions, solver settings, input data hashes, environment |
| Decision and sign-off | Acceptance decision and responsible parties |

**Reproducibility practices**

- Pin software versions, solver settings, random seeds, and FMU versions. Containerization helps reproduce the execution environment.
- Store input datasets with checksums and record their provenance (source, date, preprocessing).
- Automate the V&V suite in a continuous integration pipeline so regression in a verification metric is caught on every change.
- Record the master-algorithm configuration (step size, extrapolation order, iteration tolerances) for each co-simulation run, since results depend on it.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Validating before verifying | Agreement or disagreement cannot be interpreted | Complete code and solution verification first |
| Using calibration data as validation data | Overstated predictive credibility | Hold out independent data |
| Compensating errors | Right answer for the wrong reasons; fails outside the tuned case | Validate at several hierarchy tiers and conditions |
| Ignoring numerical error in validation | Model-form error misattributed or masked | Report numerical uncertainty and include it in $u_E$ |
| Acceptance criteria set after seeing results | Biased judgment | Define criteria beforehand, from the intended use |
| Wide UQ band that passes any data | False impression of validation | Check that the band is tight enough for the decision |
| Extrapolating beyond the validation domain | Unquantified error | Map the application domain against validation coverage, and add conservatism or new experiments |
| Single-number credibility score | Hides the weakest factor | Report factor-level results and the limiting factor |
| Code-to-code comparison treated as proof | Shared errors undetected | Combine with analytical benchmarks and MMS |
| Neglecting coupling error in co-simulation | Error attributed to component models | Run communication-step and extrapolation studies |
| One-time validation of an evolving system | Credibility decays as the asset or model changes | Re-validation triggers and continuous monitoring |
| Experimental uncertainty undocumented | Metric cannot be interpreted | Maintain an uncertainty budget for every data set |

**Conclusion**

Verification establishes that the model is solved correctly, validation establishes that it represents reality well enough, and credibility assessment weighs the combined evidence against the risk of the decision the simulation will inform. For CPS and Industry 4.0 systems, the layered structure of co-simulation, the coupling to real hardware, and the continuous operation of digital twins add extra sources of error and extra opportunities for evidence. Credible practice therefore combines rigorous code and solution verification (including coupling studies), validation against independent data organized in a hierarchy, explicit uncertainty quantification, risk-scaled acceptance criteria defined in advance, thorough documentation, and ongoing monitoring after deployment.

**Related Topics**

- Method of Manufactured Solutions and order-of-accuracy testing
- Richardson extrapolation and Grid Convergence Index
- Co-simulation master algorithms, step-size control, and coupling error
- FMI compliance checking and FMU verification
- Uncertainty quantification: Monte Carlo, polynomial chaos, Bayesian calibration
- Global sensitivity analysis (Sobol indices)
- Validation metrics and probability-box methods
- ASME V&V 10, V&V 20, and V&V 40
- NASA-STD-7009 credibility assessment
- VV&A of distributed simulation federations
- Digital twin drift detection and continuous validation
- Tool qualification and simulation credibility in functional safety (ISO 26262, SOTIF)
- Scenario-based testing and simulation-based certification
- Surrogate and reduced order model validation