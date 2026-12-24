## System Identification


### Definition and Scope

System identification is the process of constructing a mathematical model of a dynamic system's behavior from measured input-output data, rather than deriving the model purely from first-principles physics. It provides the plant models ($A, B, C, D$ matrices, transfer functions, or nonlinear model structures) that essentially every control design technique covered elsewhere in this domain — PID, LQR, MPC, state observers — requires as an input, making system identification the empirical counterpart and frequent complement to first-principles physical modeling.

**Key Points**

- System identification is necessary whenever a system's dynamics are too complex to derive analytically, involve unknown or hard-to-measure physical parameters, or when a validated model is required to match observed behavior more closely than first-principles derivation alone can achieve
- The choice of model structure (parametric transfer function, state-space, nonlinear, black-box) and identification method is driven by the intended use of the model — control design, simulation, fault diagnosis — and by how much prior physical knowledge of the system is available
- Model validation against data withheld from the identification process itself is essential; a model that fits its own training data well can still generalize poorly

---

### 1. Categories of System Identification

#### 1.1 White-Box, Grey-Box, and Black-Box Modeling

- **White-Box Modeling:** The model structure and all parameters are derived entirely from first-principles physics (e.g., Newton-Euler or Lagrangian mechanics for a robotic manipulator), with system identification playing no role — included here only to establish the spectrum's opposite endpoint from pure black-box identification.
- **Grey-Box Modeling:** The model *structure* is derived from physical first principles (e.g., the known form of a robot's equations of motion), but specific numerical *parameters* (masses, inertias, friction coefficients, motor constants) are unknown or imprecisely known and are estimated from measured data — combining physical interpretability with data-driven parameter accuracy. Grey-box identification is the dominant approach in robotics, since the general structure of rigid-body or actuator dynamics is typically well understood even when specific parameter values are not.
- **Black-Box Modeling:** Neither model structure nor parameters are assumed from physical principles; a generic, flexible model structure (e.g., a high-order transfer function, state-space model of assumed order, or neural network) is fit purely to match observed input-output data, with parameters lacking direct physical interpretation. Used when the underlying physics is too complex, poorly understood, or unnecessary to model explicitly for the control task at hand.

#### 1.2 Parametric vs. Non-Parametric Identification

- **Parametric Identification:** Fits a finite set of parameters within an assumed model structure (transfer function order, state-space dimension) to the data, typically via least-squares or maximum-likelihood-based optimization.
- **Non-Parametric Identification:** Estimates the system's input-output behavior directly (e.g., frequency response at a set of tested frequencies, or an impulse/step response curve) without committing to a specific finite-parameter model structure — often used as a preliminary step informing appropriate parametric model order/structure selection, or when a full parametric model is not required for the intended use.

---

### 2. Experiment Design

#### 2.1 Persistent Excitation

As introduced under adaptive control, the input signal used for identification must be "persistently exciting" — containing sufficient frequency content relative to the model order and the dynamics of interest — for the resulting parameter estimates to be well-conditioned and uniquely identifiable, rather than merely fitting the specific (potentially non-generalizable) input-output pattern observed during a poorly-designed experiment.

#### 2.2 Common Test Input Signals

- **Step Input:** Simple to generate and interpret (rise time, overshoot, settling time directly visible), but excites only a limited frequency range and provides comparatively little information for higher-order model identification.
- **Pseudo-Random Binary Sequence (PRBS):** A deterministic signal switching between two levels according to a maximal-length shift-register sequence, approximating white-noise-like broadband frequency excitation while remaining simple to generate and exactly reproducible — a standard input choice for parametric system identification precisely because of its broadband, persistently-exciting frequency content.
- **Chirp (Frequency Sweep):** A sinusoid whose frequency varies continuously (typically logarithmically) over a specified range and duration, directly suited to frequency-response (non-parametric) identification by sweeping through the frequency range of interest in a single, controlled experiment.
- **Multisine Signals:** A sum of sinusoids at multiple simultaneous frequencies with designed amplitude/phase relationships, offering more direct control over the excited frequency content and power spectrum shape than PRBS, at greater signal design complexity.

#### 2.3 Practical Experiment Design Constraints

- **Amplitude Constraints:** Test signal amplitude must be large enough to produce a measurable, above-noise-floor response, but small enough to remain within the linear operating region if a linear model is being identified (or to avoid damaging/saturating the physical system) — a direct trade-off between signal-to-noise ratio and model validity/safety.
- **Duration and Sample Rate:** Experiment duration must be sufficient to capture the slowest dynamics of interest (low-frequency content requires proportionally longer test duration to resolve), while sample rate must satisfy the same practical guidelines as digital control sample-rate selection (well above the fastest dynamics of interest) to avoid aliasing and adequately resolve the system's frequency response.

**Example**

Identifying the transfer function relating commanded motor voltage to joint angular velocity for a robotic actuator, an engineer applies a PRBS voltage signal spanning a frequency range from below the expected mechanical bandwidth to above it, recording the resulting velocity response. Because the PRBS excites a broad frequency range simultaneously (unlike a sequence of individual step tests, which would require many separate experiments to cover the same frequency range), a single well-designed PRBS experiment can provide sufficient data to identify a reasonably accurate parametric transfer function model in one test.

---

### 3. Parameter Estimation Methods

#### 3.1 Least Squares Estimation

For a model linear in its unknown parameters, $y_k = \phi_k^T \theta + e_k$ (where $\phi_k$ is a regressor vector of known past inputs/outputs and $\theta$ is the unknown parameter vector), the least-squares estimate minimizing squared prediction error over $N$ data points is:

$$\hat{\theta} = \left(\Phi^T \Phi\right)^{-1} \Phi^T Y$$

where $\Phi$ stacks the regressor vectors $\phi_k^T$ as rows and $Y$ stacks the corresponding outputs $y_k$. This closed-form solution is the foundation of the most common parametric identification methods (e.g., ARX model identification, described below) due to its computational simplicity and well-understood statistical properties under standard noise assumptions.

#### 3.2 Recursive Least Squares (RLS)

An online, incremental reformulation of least squares that updates the parameter estimate $\hat{\theta}_k$ at each new data sample without re-processing the entire historical dataset, using a recursively updated covariance matrix and a forgetting factor $\lambda \leq 1$ (values below 1 progressively down-weight older data, enabling tracking of slowly time-varying parameters). RLS is the standard estimation engine underlying self-tuning regulator-style adaptive control architectures, directly connecting system identification to the online adaptive control methods covered separately.

#### 3.3 Model Structures for Linear Identification

- **ARX (AutoRegressive with eXogenous input):** $A(z)y_k = B(z)u_k + e_k$, where the noise term enters through the same dynamics ($A(z)$) as the output — the simplest standard linear black-box structure, directly solvable via linear least squares, but with a noise model that is often not physically realistic.
- **ARMAX (AutoRegressive Moving Average with eXogenous input):** Extends ARX with a separate moving-average noise model $C(z)e_k$, providing a more flexible (and often more realistic) noise structure at the cost of requiring nonlinear (iterative) optimization rather than direct linear least squares, since the noise model parameters enter nonlinearly into the prediction error.
- **Output-Error (OE) Model:** Models only the deterministic input-output relationship $B(z)/F(z)$ with noise added directly and independently at the output, appropriate when measurement noise (rather than process disturbance entering through the system dynamics) is the dominant noise source.
- **Box-Jenkins Model:** The most general standard linear structure, separately parameterizing both the deterministic transfer function and the noise model, subsuming ARX, ARMAX, and OE as special cases at the cost of the most complex (fully nonlinear) parameter optimization among these standard structures.

#### 3.4 Subspace Identification Methods

Directly identify a state-space model $(A, B, C, D)$ from input-output data using numerical linear algebra techniques (singular value decomposition of data-derived matrices) rather than first identifying a transfer function/polynomial model and subsequently realizing it in state-space form. Subspace methods (e.g., N4SID) are particularly well suited to multi-input-multi-output (MIMO) system identification, where they are often more numerically robust and require less manual model-order selection guesswork than classical polynomial-model identification extended to the MIMO case.

**Key Points**

- ARX's direct linear-least-squares solvability makes it the most computationally straightforward standard structure, but its restrictive noise model can bias parameter estimates when that assumption is violated
- Recursive Least Squares directly bridges offline system identification and online adaptive control/self-tuning regulator architectures
- Subspace methods are generally preferred for MIMO state-space identification given their more direct, numerically robust path to a state-space realization compared to identifying and then realizing a MIMO transfer function matrix

---

### 4. Nonlinear System Identification

#### 4.1 Grey-Box Nonlinear Parameter Estimation

When the nonlinear model structure is known from physics (e.g., a robot's rigid-body dynamics equations with unknown mass/inertia/friction parameters), nonlinear least-squares (or, for parameters entering linearly despite an otherwise nonlinear model — as is often the case for rigid-body inertial parameters via appropriate regressor reformulation — ordinary linear least squares) estimates the unknown physical parameters directly, retaining full physical interpretability of the resulting model.

#### 4.2 Black-Box Nonlinear Identification

- **NARX/NARMAX Models:** Nonlinear extensions of the ARX/ARMAX polynomial structures, incorporating nonlinear (typically polynomial) combinations of past inputs/outputs as regressors.
- **Neural Network-Based Identification:** Uses a neural network (feedforward, recurrent, or more recent architectures) trained on input-output data to approximate the system's dynamics, offering high representational flexibility for complex, poorly-understood nonlinearities at the cost of reduced interpretability and typically requiring substantially more data than a well-chosen grey-box parametric structure. [Inference: appropriate architecture and training data requirements are highly application-specific and an area of active development]

---

### 5. Model Validation

#### 5.1 Cross-Validation

The standard safeguard against overfitting: identified model parameters are evaluated on a data set held out from (not used in) the identification/estimation process itself, ensuring the reported model accuracy reflects genuine predictive capability rather than merely a good fit to the specific noise realization present in the training data.

#### 5.2 Residual Analysis

Examines the identification residuals (the difference between actual measured output and the model's predicted output) for statistical whiteness (lack of remaining structure/correlation) — residuals that remain significantly correlated with past inputs or outputs indicate the model has not captured all systematic dynamics present in the data, suggesting the model structure or order should be reconsidered.

#### 5.3 Model Order Selection

Selecting an appropriate model order (number of poles/states) balances fitting accuracy against overfitting risk and unnecessary model complexity; standard information-theoretic criteria (Akaike Information Criterion, AIC; Bayesian Information Criterion, BIC) penalize model complexity alongside fit quality, providing a principled, automatable basis for order selection rather than relying purely on visual inspection of fit quality as model order increases.

**Key Points**

- Cross-validation on held-out data is essential because in-sample fit quality alone cannot distinguish a genuinely accurate model from one that has simply fit the specific noise in the training data
- Residual whiteness testing diagnoses *why* a model might be inadequate (remaining structure not yet captured), distinct from simply quantifying *how much* prediction error remains
- Information-theoretic order-selection criteria formalize the fit-versus-complexity trade-off rather than leaving model order selection to unaided visual judgment

---

### 6. System Identification Workflow Diagram

```mermaid
flowchart TD
    A[Prior Physical Knowledge Available?] --> B{Modeling Approach}
    B -->|Structure Known, Params Unknown| C[Grey-Box: Physical Model + Parameter Estimation]
    B -->|No Physical Structure Assumed| D[Black-Box: Generic Model Structure]
    E[Design Excitation Signal: PRBS/Chirp/Multisine] --> F[Run Identification Experiment]
    F --> G[Collect Input-Output Data]
    G --> C
    G --> D
    C --> H[Nonlinear/Linear Least Squares Parameter Fit]
    D --> I{Model Structure}
    I -->|Linear| J[ARX/ARMAX/OE/Box-Jenkins or Subspace]
    I -->|Nonlinear| K[NARX/Neural Network]
    H --> L[Candidate Model]
    J --> L
    K --> L
    L --> M[Validate on Held-Out Data]
    M --> N{Residuals White? Fit Adequate?}
    N -->|No| O[Reconsider Model Order/Structure]
    O --> B
    N -->|Yes| P[Validated Model for Control Design]
```

---

### 7. Excitation Signal Comparison (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>Test Signal Comparison: Step, PRBS, Chirp (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="30" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Identification Test Signals (svg_diagram)</text>

<text x="150" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Step</text>

<line x1="60" y1="100" x2="640" y2="100" stroke="`#eeeeee`" stroke-width="1" />

<path d="M60,90 L150,90 L150,70 L250,70" fill="none" stroke="`#1f6f9f`" stroke-width="2" />

<text x="380" y="85" font-size="10" font-family="sans-serif">narrow frequency content</text>

<text x="150" y="140" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">PRBS</text>

<path d="M60,170 L90,170 L90,150 L140,150 L140,170 L160,170 L160,150 L220,150 L220,170 L260,170 L260,150 L300,150 L300,170 L340,170" fill="none" stroke="`#d9534f`" stroke-width="2" />

<text x="480" y="160" font-size="10" font-family="sans-serif">broadband, pseudo-random</text>

<text x="150" y="215" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Chirp</text>

<polyline points="60,230 65,210 70,240 78,205 88,235 100,200 115,238 132,198 152,240 175,195 200,242 228,192 260,244 296,190 336,246" fill="none" stroke="`#5cb85c`" stroke-width="2" />

<text x="480" y="225" font-size="10" font-family="sans-serif">swept frequency, controlled range</text>

</svg>

---

### 8. Comparative Summary

| Method / Structure | Model Type | Solve Method | Best Suited For |
| --- | --- | --- | --- |
| Grey-box parametric | Physically interpretable | Linear/nonlinear least squares | Robotic systems with known dynamic structure, unknown parameters |
| ARX | Black-box linear | Direct linear least squares | Simple, fast identification when ARX noise assumption is acceptable |
| ARMAX / Box-Jenkins | Black-box linear, flexible noise model | Iterative nonlinear optimization | More realistic noise environments, higher accuracy needs |
| Subspace (N4SID-type) | Black-box state-space | Numerical linear algebra (SVD-based) | MIMO systems, direct state-space model needs |
| NARX / Neural network | Black-box nonlinear | Nonlinear optimization / training | Complex nonlinearities without known physical structure |

**Conclusion**

System identification provides the empirically-validated plant models required by virtually every model-based control technique, spanning a spectrum from physically-interpretable grey-box parameter estimation (well suited to robotic systems whose dynamic structure is known from mechanics) through standard black-box linear model structures (ARX, ARMAX, Box-Jenkins, subspace methods) to nonlinear black-box approaches for systems whose dynamics resist convenient physical modeling. Rigorous experiment design (persistent excitation via PRBS, chirp, or multisine signals) and disciplined model validation (cross-validation, residual whiteness testing, information-theoretic order selection) are as essential to producing a genuinely useful identified model as the parameter estimation method itself, since a model that fits its own training data does not guarantee a model suitable for control design or prediction.

**Related Topics**

- Recursive Least Squares (RLS) as the estimation engine for self-tuning regulators
- Persistent excitation conditions and their connection to adaptive control convergence
- Subspace identification (N4SID) for MIMO state-space model recovery
- Robotic rigid-body dynamic parameter identification (inertial parameter regressors)
- Frequency-response (non-parametric) identification via chirp/sine-sweep testing
- Akaike/Bayesian Information Criteria for model order selection
- Neural network and Gaussian process-based nonlinear system identification
- Closed-loop system identification challenges and dedicated closed-loop methods