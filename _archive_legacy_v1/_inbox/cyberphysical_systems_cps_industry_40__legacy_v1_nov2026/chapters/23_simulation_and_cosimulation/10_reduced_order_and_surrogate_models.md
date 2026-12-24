## Reduced Order and Surrogate Models


### Overview and Motivation

**Reduced Order Models (ROMs)** and **surrogate models** are cheap approximations of expensive high-fidelity simulations. They trade a controlled amount of accuracy for large reductions in computation time and memory, which makes tasks that need thousands of model evaluations tractable: real-time control, digital-twin synchronization, optimization, uncertainty quantification, and co-simulation with fast federates.

The two terms overlap but have different emphasis:

| Aspect | Reduced Order Model (ROM) | Surrogate Model (metamodel) |
| --- | --- | --- |
| Core idea | Reduce the **state dimension** of the governing equations while keeping their structure | Learn an **input-output map** from data, ignoring internal structure |
| Typical access | Intrusive (needs the full-order operators) or non-intrusive | Non-intrusive (black-box sampling) |
| Physics retained | High (projection onto a subspace of the original equations) | Low to moderate (unless physics-informed) |
| Typical methods | POD-Galerkin, balanced truncation, Krylov, DEIM, reduced basis | Gaussian processes, polynomial chaos, neural networks, radial basis functions |
| Extrapolation | Better, because the structure is preserved | Usually poor outside the training domain |

**Why they matter for Cyber-Physical Systems (CPS) and Industry 4.0**

- A finite element thermal or structural model of a machine tool may have $10^5$ to $10^7$ degrees of freedom and cannot run inside a 1 ms control loop. A ROM with tens of states can.
- A digital twin must track a physical asset in near real time. A surrogate replaces the expensive solver in the twin's inner loop.
- In co-simulation, one slow component limits the pace of the entire coupled system. Replacing it with a ROM or surrogate often removes that bottleneck.
- Design-space exploration, predictive maintenance, and what-if analysis need many evaluations, which is where surrogates pay off most.

**Key Points**

- A ROM or surrogate is valid only over a defined **operating envelope**. Quantifying that envelope is as important as building the model.
- The standard workflow has an **offline phase** (expensive: data generation, training or basis construction) and an **online phase** (cheap: evaluation).
- Error estimation and validation against the full-order model (FOM) are part of the model, not an afterthought.

### Taxonomy

(svg_diagram) The diagram below organizes the main families.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Taxonomy of Reduced Order and Surrogate Models (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Taxonomy of Reduced Order and Surrogate Models (svg_diagram)</text>
<rect x="280" y="42" width="200" height="40" rx="6" fill="#e6f6ec" stroke="#2f855a" stroke-width="2" />
<text x="380" y="67" text-anchor="middle" font-weight="bold">Fast Approximate Models</text>
<line x1="380" y1="82" x2="380" y2="100" stroke="#333333" />
<line x1="130" y1="100" x2="630" y2="100" stroke="#333333" />
<line x1="130" y1="100" x2="130" y2="118" stroke="#333333" />
<line x1="380" y1="100" x2="380" y2="118" stroke="#333333" />
<line x1="630" y1="100" x2="630" y2="118" stroke="#333333" />
<rect x="30" y="118" width="200" height="50" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="130" y="140" text-anchor="middle" font-weight="bold">Projection-based ROMs</text>
<text x="130" y="157" text-anchor="middle">(structure-preserving)</text>
<rect x="280" y="118" width="200" height="50" rx="6" fill="#fff4dc" stroke="#b7791f" />
<text x="380" y="140" text-anchor="middle" font-weight="bold">Data-driven Surrogates</text>
<text x="380" y="157" text-anchor="middle">(input-output maps)</text>
<rect x="530" y="118" width="200" height="50" rx="6" fill="#f3e8fb" stroke="#6b46c1" />
<text x="630" y="140" text-anchor="middle" font-weight="bold">Hybrid / Physics-informed</text>
<text x="630" y="157" text-anchor="middle">(data + governing equations)</text>

<text x="130" y="195" text-anchor="middle">POD-Galerkin</text>

<text x="130" y="215" text-anchor="middle">Balanced truncation</text>

<text x="130" y="235" text-anchor="middle">Krylov / moment matching</text>

<text x="130" y="255" text-anchor="middle">Reduced basis, DEIM</text>

<text x="380" y="195" text-anchor="middle">Gaussian process / Kriging</text>

<text x="380" y="215" text-anchor="middle">Polynomial chaos</text>

<text x="380" y="235" text-anchor="middle">Neural networks, RBF, SVR</text>

<text x="380" y="255" text-anchor="middle">DMD, Koopman, SINDy</text>

<text x="630" y="195" text-anchor="middle">Physics-informed NNs</text>

<text x="630" y="215" text-anchor="middle">Operator learning (DeepONet, FNO)</text>

<text x="630" y="235" text-anchor="middle">Grey-box / residual models</text>

<text x="630" y="255" text-anchor="middle">Autoencoder + latent ODE</text>

<rect x="30" y="285" width="700" height="55" rx="6" fill="#f7f7f7" stroke="#999999" stroke-dasharray="5,3" />
<text x="380" y="308" text-anchor="middle" font-weight="bold">Common workflow</text>
<text x="380" y="328" text-anchor="middle">Sample / snapshot generation → basis or model fitting → error estimation → validation → deployment</text>
</svg>

### Mathematical Foundations

**Refresher: full-order model (FOM).** A FOM is the original high-fidelity model, for example a semi-discretized PDE or a large ODE system. Here it is written as a state-space system with $n$ states.

A parametric nonlinear FOM can be written as:

$$\dot{\mathbf{x}}(t) = \mathbf{f}(\mathbf{x}(t), \mathbf{u}(t); \boldsymbol{\mu}), \qquad \mathbf{y}(t) = \mathbf{g}(\mathbf{x}(t))$$

where $\mathbf{x} \in \mathbb{R}^n$ is the state, $\mathbf{u}$ the input, $\boldsymbol{\mu}$ a vector of parameters, and $\mathbf{y}$ the output.

**Projection-based reduction.** Choose a trial basis $\mathbf{V} \in \mathbb{R}^{n \times r}$ and a test basis $\mathbf{W} \in \mathbb{R}^{n \times r}$ with $r \ll n$ and $\mathbf{W}^T\mathbf{V} = \mathbf{I}_r$. Approximate the state as $\mathbf{x} \approx \mathbf{V}\mathbf{x}_r$ and project the dynamics:

$$\dot{\mathbf{x}}_r = \mathbf{W}^T \mathbf{f}(\mathbf{V}\mathbf{x}_r, \mathbf{u}; \boldsymbol{\mu})$$

When $\mathbf{W} = \mathbf{V}$ with orthonormal columns this is a **Galerkin** projection. When $\mathbf{W} \neq \mathbf{V}$ it is a **Petrov-Galerkin** projection.

For a linear time-invariant (LTI) system $\dot{\mathbf{x}} = \mathbf{A}\mathbf{x} + \mathbf{B}\mathbf{u}$, $\mathbf{y} = \mathbf{C}\mathbf{x}$, the reduced system is:

$$\mathbf{A}_r = \mathbf{W}^T\mathbf{A}\mathbf{V}, \quad \mathbf{B}_r = \mathbf{W}^T\mathbf{B}, \quad \mathbf{C}_r = \mathbf{C}\mathbf{V}$$

**Offline/online decomposition.** For an affinely parametrized linear system, such as $\mathbf{A}(\boldsymbol{\mu}) = \sum_q \theta_q(\boldsymbol{\mu})\mathbf{A}_q$, the reduced matrices $\mathbf{W}^T\mathbf{A}_q\mathbf{V}$ are computed once offline. Online, only $r \times r$ operations remain, independent of $n$.

**Key Points**

- Projection preserves the model's equation structure, so stability, passivity, or conservation properties can sometimes be retained by choosing the projection carefully. Plain Galerkin projection does not guarantee this in general.
- For nonlinear $\mathbf{f}$, evaluating $\mathbf{f}(\mathbf{V}\mathbf{x}_r)$ still costs $O(n)$ unless a **hyper-reduction** method is applied (see below).

### Projection-Based ROM Methods

#### Proper Orthogonal Decomposition (POD)

POD builds a basis from **snapshots**, which are FOM states sampled across time and parameters. Collect snapshots as columns of $\mathbf{S} = [\mathbf{x}_1, \dots, \mathbf{x}_m] \in \mathbb{R}^{n \times m}$ and compute the singular value decomposition:

$$\mathbf{S} = \mathbf{U}\boldsymbol{\Sigma}\mathbf{Z}^T$$

The POD basis is the first $r$ columns of $\mathbf{U}$. The retained "energy" fraction guides the choice of $r$:

$$E(r) = \frac{\sum_{i=1}^{r}\sigma_i^2}{\sum_{i=1}^{m}\sigma_i^2}$$

A common heuristic is to pick the smallest $r$ with $E(r) \ge 0.999$ or similar, though the right threshold is problem-dependent and energy capture does not by itself guarantee low output error.

POD is optimal in the least-squares sense: among all rank-$r$ orthonormal bases, it minimizes the mean squared projection error of the snapshot set.

**Weaknesses.** The basis is only as representative as the snapshots. Transport-dominated problems (sharp moving fronts, advection) have slowly decaying singular values and need large $r$.

#### Balanced Truncation (LTI systems)

Balanced truncation transforms an LTI system so that the states that are hardest to reach are also hardest to observe, then discards them. It uses the controllability and observability Gramians $\mathbf{P}$ and $\mathbf{Q}$, which solve the Lyapunov equations:

$$\mathbf{A}\mathbf{P} + \mathbf{P}\mathbf{A}^T + \mathbf{B}\mathbf{B}^T = 0, \qquad \mathbf{A}^T\mathbf{Q} + \mathbf{Q}\mathbf{A} + \mathbf{C}^T\mathbf{C} = 0$$

The **Hankel singular values** $\sigma_i = \sqrt{\lambda_i(\mathbf{P}\mathbf{Q})}$ rank the states. For a stable system, balanced truncation preserves stability and has an a priori error bound on the $\mathcal{H}_\infty$ norm:

$$\|G - G_r\|_{\mathcal{H}_\infty} \le 2\sum_{i=r+1}^{n}\sigma_i$$

The cost of solving Lyapunov equations grows roughly as $O(n^3)$ for dense methods, so very large systems need low-rank solvers.

#### Krylov Subspace and Moment Matching

Krylov methods choose $\mathbf{V}$ (and $\mathbf{W}$) so that the first moments of the reduced transfer function match those of the full one around chosen expansion points. They scale to very large sparse systems because they need only matrix-vector products or sparse solves. Variants include the Arnoldi and Lanczos processes and the Iterative Rational Krylov Algorithm (IRKA). Unlike balanced truncation, standard Krylov reduction does not come with a simple global error bound, and stability is not automatically preserved.

#### Reduced Basis Method (parametric PDEs)

The reduced basis method builds the basis greedily. At each iteration it finds the parameter value where an inexpensive **a posteriori error estimator** is largest, solves the FOM there, and adds that solution to the basis. The estimator provides certified error control for problems where rigorous bounds are available, such as coercive elliptic problems.

#### Hyper-reduction for Nonlinear Terms

Hyper-reduction approximates the nonlinear term using only a few of its entries so the online cost is independent of $n$:

| Method | Idea |
| --- | --- |
| **DEIM** (Discrete Empirical Interpolation Method) | Approximates $\mathbf{f}\approx\mathbf{\Phi}(\mathbf{P}^T\mathbf{\Phi})^{-1}\mathbf{P}^T\mathbf{f}$ using a basis $\mathbf{\Phi}$ for the nonlinear term and a small set of selected rows (selection matrix $\mathbf{P}$) |
| **QDEIM** | Selects the interpolation rows using QR with column pivoting |
| **Gappy POD** | Reconstructs the full vector from partial entries by least squares |
| **ECSW** (Energy-Conserving Sampling and Weighting) | Selects weighted sample elements; designed to preserve the structure of mechanical systems |

Hyper-reduction adds its own approximation error on top of projection error, so both should be validated.

### Data-Driven and Non-Intrusive Methods

#### Dynamic Mode Decomposition (DMD)

**Refresher: DMD.** Dynamic Mode Decomposition fits a best-fit linear operator $\mathbf{A}_{\text{DMD}}$ to snapshot pairs such that $\mathbf{x}_{k+1} \approx \mathbf{A}_{\text{DMD}}\mathbf{x}_k$, then extracts eigenvalues and modes that describe the dynamics.

Given snapshot matrices $\mathbf{X}_1 = [\mathbf{x}_1, \dots, \mathbf{x}_{m-1}]$ and $\mathbf{X}_2 = [\mathbf{x}_2, \dots, \mathbf{x}_m]$:

$$\mathbf{A}_{\text{DMD}} = \mathbf{X}_2\mathbf{X}_1^{\dagger}$$

where $\dagger$ is the Moore-Penrose pseudoinverse (in practice computed through a truncated SVD). Variants include DMD with control (DMDc) for systems with inputs and extended DMD (EDMD) for nonlinear observables. These methods target the **Koopman operator** viewpoint, where nonlinear dynamics are represented as linear in a lifted observable space.

#### Operator Inference

**Operator Inference** fits the reduced operators from projected snapshot data by regression, without access to the FOM's source code. For a system with polynomial nonlinearity, such as quadratic, the reduced model has the form:

$$\dot{\mathbf{x}}_r = \mathbf{A}_r\mathbf{x}_r + \mathbf{H}_r(\mathbf{x}_r\otimes\mathbf{x}_r) + \mathbf{B}_r\mathbf{u} + \mathbf{c}_r$$

The unknown $\mathbf{A}_r$, $\mathbf{H}_r$, $\mathbf{B}_r$, $\mathbf{c}_r$ are found by (regularized) least squares on the projected snapshots and their time derivatives. It retains a physically interpretable structure while being non-intrusive.

#### SINDy

**Sparse Identification of Nonlinear Dynamics (SINDy)** regresses $\dot{\mathbf{x}}$ onto a library of candidate functions with a sparsity-promoting penalty. It produces compact, human-readable equations but needs reasonably clean derivative estimates and a library that contains the true terms.

### Surrogate Models

#### Design of Experiments (DoE)

Surrogate quality depends on where the training samples are placed. Common sampling strategies:

| Strategy | Notes |
| --- | --- |
| Full factorial grid | Simple, but the sample count grows exponentially with input dimension |
| Latin Hypercube Sampling (LHS) | Stratified in each dimension; widely used default |
| Sobol / Halton sequences | Low-discrepancy quasi-random sequences with good space filling |
| Adaptive / active learning | Adds samples where model uncertainty or error is high |

#### Gaussian Process Regression (Kriging)

A Gaussian process (GP) places a prior over functions defined by a mean function and a kernel $k(\mathbf{x},\mathbf{x}')$. With training inputs $\mathbf{X}$, targets $\mathbf{y}$, and noise variance $\sigma_n^2$, the posterior mean and variance at a test point $\mathbf{x}_*$ are:

$$\mu_*(\mathbf{x}_*) = \mathbf{k}_*^T(\mathbf{K}+\sigma_n^2\mathbf{I})^{-1}\mathbf{y}$$



$$\sigma_*^2(\mathbf{x}_*) = k(\mathbf{x}_*,\mathbf{x}_*) - \mathbf{k}_*^T(\mathbf{K}+\sigma_n^2\mathbf{I})^{-1}\mathbf{k}_*$$

The predictive variance is the main attraction: it provides built-in uncertainty quantification and drives active learning and Bayesian optimization. The drawback is training cost of $O(N^3)$ in the number of samples $N$ for exact GPs, which limits use to roughly thousands of samples without sparse approximations.

#### Polynomial Chaos Expansion (PCE)

PCE represents the output as a series of orthogonal polynomials in the (random) inputs. Its coefficients directly yield the mean and variance, and Sobol sensitivity indices come almost for free:

$$y(\boldsymbol{\xi}) \approx \sum_{\alpha}c_\alpha\Psi_\alpha(\boldsymbol{\xi})$$

PCE works best for smooth responses in low-to-moderate dimension. Sparse and adaptive variants extend it to higher dimensions.

#### Neural Network Surrogates

Feed-forward networks map inputs (parameters, operating conditions) to outputs. They scale to large datasets and high-dimensional inputs, but need considerable training data, offer no built-in uncertainty estimate (ensembles, MC dropout, or Bayesian layers can add one), and can behave unpredictably outside the training range.

For time-dependent behavior, recurrent networks, temporal convolutional networks, or **neural ODEs** are used. A common design is the **autoencoder + latent dynamics** pattern: an encoder compresses the state to a low-dimensional latent vector, a learned model advances the latent state, and a decoder reconstructs the state.

#### Operator Learning

**Operator learning** methods learn mappings between function spaces rather than between finite vectors. **DeepONet** and the **Fourier Neural Operator (FNO)** are the best-known examples. They can generalize across discretizations and input functions, which suits parametric PDE surrogates, though generalization to unseen regimes still depends on the training distribution.

#### Other Surrogates

| Model | Strength | Limitation |
| --- | --- | --- |
| Radial Basis Functions | Simple, good for scattered data | Dense systems for many samples |
| Support Vector Regression | Robust with small datasets | Kernel and hyperparameter tuning |
| Random forests / gradient boosting | Handles mixed variable types, little tuning | Piecewise constant output, poor extrapolation |
| Multi-fidelity models (for example co-kriging) | Combine many cheap and few expensive runs | Requires well-correlated fidelities |

#### Physics-Informed Surrogates

**Physics-Informed Neural Networks (PINNs)** add the residual of the governing equations to the loss:

$$\mathcal{L} = \mathcal{L}_{\text{data}} + \lambda\,\mathcal{L}_{\text{physics}}$$

This regularizes training and can reduce the data needed. Training can be difficult for stiff or multi-scale problems, and the weighting $\lambda$ often requires tuning. **Grey-box** or **residual** models keep a simple physics model and learn only the discrepancy between it and measurements, which tends to extrapolate more gracefully than a purely black-box model.

### Comparing the Approaches

| Criterion | POD-Galerkin | Balanced truncation | DMD / Operator Inference | Gaussian process | Neural network |
| --- | --- | --- | --- | --- | --- |
| Intrusive | Yes | Yes (needs $\mathbf{A},\mathbf{B},\mathbf{C}$) | No | No | No |
| Nonlinear systems | With hyper-reduction | Linear only (nonlinear variants exist) | Yes (approximate) | Yes | Yes |
| Error guarantee | Possible with a posteriori estimators | A priori $\mathcal{H}_\infty$ bound | None in general | Predictive variance (model-based) | None in general |
| Data need | Snapshots | None beyond the model | Snapshots | Few hundred to few thousand | Often large |
| Online cost | $O(r^2)$ to $O(r^3)$ | $O(r^2)$ | $O(r^2)$ | $O(N)$ to $O(N^2)$ per prediction | Small, fixed |
| Extrapolation | Moderate | Good (linear) | Limited | Reverts to prior | Often poor |

### Workflow for Building a ROM or Surrogate

```mermaid
flowchart TD
    A[Define quantities of interest and operating envelope] --> B[Choose sampling plan: LHS, Sobol, trajectories]
    B --> C[Run high-fidelity FOM at sample points]
    C --> D{Model family}
    D -- Structure available --> E[Projection ROM: POD, balanced truncation, Krylov]
    D -- Black box --> F[Data-driven surrogate: GP, PCE, NN, DMD]
    E --> G[Hyper-reduction for nonlinear terms]
    F --> H[Hyperparameter tuning and training]
    G --> I[Validate on held-out parameters and trajectories]
    H --> I
    I --> J{Error within tolerance?}
    J -- No --> K[Add samples or enrich basis or change model class]
    K --> C
    J -- Yes --> L[Package model: FMU, ONNX, code]
    L --> M[Deploy in co-simulation, digital twin, or controller]
    M --> N[Monitor residuals and drift]
    N --> O{Outside validated envelope?}
    O -- Yes --> K
    O -- No --> M
```

### Example 1: POD ROM of a Linear Thermal System

This Python example builds a POD reduced model of a 1D heat conduction rod (a simple stand-in for a machine-tool thermal model) and compares it against the full model. Numerical results depend on the library versions and random seeds.

```python
import numpy as np
from scipy.linalg import expm

# --- Full-order model: 1D heat equation, finite differences ---
n = 400                       # number of states
L, alpha = 1.0, 1e-3          # rod length, diffusivity
dx = L / (n + 1)
A = alpha / dx**2 * (np.diag(-2*np.ones(n)) +
                     np.diag(np.ones(n-1), 1) +
                     np.diag(np.ones(n-1), -1))
B = np.zeros((n, 1)); B[n//4, 0] = 1.0 / dx     # localized heat source
C = np.zeros((1, n)); C[0, 3*n//4] = 1.0        # sensor location

dt, steps = 0.05, 400
Ad = expm(A * dt)                                # exact discrete propagator
Bd = np.linalg.solve(A, (Ad - np.eye(n)) @ B)    # zero-order-hold input

def simulate(Ad, Bd, C, u_seq, x0):
    x = x0.copy(); ys = []
    for u in u_seq:
        x = Ad @ x + Bd @ np.array([u])
        ys.append((C @ x).item())
    return np.array(ys), x

rng = np.random.default_rng(0)

# --- Offline phase: collect snapshots with varied inputs ---
snapshots = []
for k in range(8):
    amp, freq = rng.uniform(0.5, 2.0), rng.uniform(0.01, 0.2)
    u_seq = amp * (1 + np.sin(2*np.pi*freq*dt*np.arange(steps)))
    x = np.zeros(n)
    for u in u_seq:
        x = Ad @ x + Bd @ np.array([u])
        snapshots.append(x.copy())
S = np.array(snapshots).T                         # n x m

U, sig, _ = np.linalg.svd(S, full_matrices=False)
energy = np.cumsum(sig**2) / np.sum(sig**2)
r = int(np.searchsorted(energy, 0.99999) + 1)
V = U[:, :r]
print(f"Retained modes r = {r} of n = {n}")

# --- Galerkin projection (W = V) ---
Ar = V.T @ Ad @ V
Br = V.T @ Bd
Cr = C @ V

# --- Online phase: test on an unseen input ---
u_test = 1.3 * (1 + np.sin(2*np.pi*0.07*dt*np.arange(steps)))
y_full, _ = simulate(Ad, Bd, C, u_test, np.zeros(n))

xr = np.zeros(r); y_rom = []
for u in u_test:
    xr = Ar @ xr + Br @ np.array([u])
    y_rom.append((Cr @ xr).item())
y_rom = np.array(y_rom)

rel_err = np.linalg.norm(y_full - y_rom) / np.linalg.norm(y_full)
print(f"Relative output error: {rel_err:.2e}")
```

**Output** (illustrative; exact values vary with settings)



```
Retained modes r = 9 of n = 400
Relative output error: 3.41e-05
```

**Explanation.** The offline phase costs several full simulations plus one SVD. The online ROM works with a $9 \times 9$ system instead of $400 \times 400$. The test input is not in the training set, so the low error indicates the snapshot set covered the relevant dynamics. A test input with much faster dynamics than any training signal would likely produce larger error.

### Example 2: Gaussian Process Surrogate with Uncertainty

This example uses `scikit-learn` to build a surrogate of an expensive function, for instance a peak temperature as a function of spindle speed and coolant flow. The expensive function is replaced by a cheap analytic placeholder.

```python
import numpy as np
from scipy.stats import qmc
from sklearn.gaussian_process import GaussianProcessRegressor
from sklearn.gaussian_process.kernels import Matern, ConstantKernel, WhiteKernel

def expensive_sim(X):
    """Placeholder for a costly solver: X[:,0]=speed, X[:,1]=coolant."""
    s, c = X[:, 0], X[:, 1]
    return 40 + 25*s**2 - 15*c + 8*np.sin(3*s)*c

# Design of experiments: Latin Hypercube over normalized inputs
sampler = qmc.LatinHypercube(d=2, seed=1)
X_train = sampler.random(n=40)
y_train = expensive_sim(X_train)

kernel = (ConstantKernel(1.0) * Matern(length_scale=[0.3, 0.3], nu=2.5)
          + WhiteKernel(noise_level=1e-6))
gp = GaussianProcessRegressor(kernel=kernel, normalize_y=True,
                              n_restarts_optimizer=5, random_state=0)
gp.fit(X_train, y_train)

# Validate on independent test points
X_test = qmc.LatinHypercube(d=2, seed=99).random(n=200)
y_pred, y_std = gp.predict(X_test, return_std=True)
y_true = expensive_sim(X_test)

rmse = np.sqrt(np.mean((y_pred - y_true)**2))
coverage = np.mean(np.abs(y_pred - y_true) <= 2*y_std)
print(f"RMSE = {rmse:.3f}")
print(f"Fraction of test points inside the 2-sigma band = {coverage:.2f}")
print("Learned kernel:", gp.kernel_)
```

**Explanation.** The `coverage` metric checks calibration: for a well-calibrated GP, roughly 95% of the points should fall inside the 2-sigma band if the noise model is appropriate. A much lower value is a warning that the uncertainty estimate is unreliable, for instance because the test points lie outside the training region or the kernel is mismatched.

### Example 3: Autoencoder with Latent Dynamics (Sketch)

```python
import torch, torch.nn as nn

class LatentROM(nn.Module):
    def __init__(self, n_state, r=8, hidden=128):
        super().__init__()
        self.enc = nn.Sequential(nn.Linear(n_state, hidden), nn.ELU(),
                                 nn.Linear(hidden, r))
        self.dec = nn.Sequential(nn.Linear(r, hidden), nn.ELU(),
                                 nn.Linear(hidden, n_state))
        # latent dynamics z_{k+1} = z_k + dt * f(z_k, u_k)
        self.f = nn.Sequential(nn.Linear(r + 1, hidden), nn.ELU(),
                               nn.Linear(hidden, r))

    def step(self, z, u, dt):
        return z + dt * self.f(torch.cat([z, u], dim=-1))

    def forward(self, x0, u_seq, dt):
        z = self.enc(x0)
        xs = []
        for u in u_seq:                 # u: (batch, 1)
            z = self.step(z, u, dt)
            xs.append(self.dec(z))
        return torch.stack(xs, dim=0)

# Loss combines reconstruction and multi-step prediction error:
# loss = mse(dec(enc(x)), x) + mse(rollout, x_future)
```

This is a structural sketch. A production model needs normalization, a training loop with multi-step rollouts, a validation split, and stability checks, since learned latent dynamics can drift or diverge over long horizons.

### Error Estimation and Validation

| Technique | Purpose |
| --- | --- |
| Hold-out / k-fold cross-validation | Estimate generalization error of data-driven surrogates |
| Leave-one-out (closed form for GPs) | Cheap validation for small datasets |
| A posteriori residual estimators | Bound or estimate ROM error without solving the FOM |
| Dual-weighted residual (output-oriented) | Estimate error in specific quantities of interest |
| Validation on **trajectories**, not just points | Detect error accumulation in time-dependent models |
| Out-of-distribution tests | Characterize the edge of the valid envelope |

**Metrics.** Common choices are relative $L_2$ error, RMSE, maximum absolute error (important for safety-critical limits), the coefficient of determination $R^2$, and the calibration of predictive intervals. For control and safety use, the worst-case error over the operating envelope usually matters more than the average.

**Key Points**

- A low error on the training set says little. Always validate on parameters and trajectories withheld from training.
- Time-dependent surrogates should be tested with long rollouts, because small per-step errors compound.
- Track error as a function of distance from the training distribution and define a guard (a "trust region") that triggers fallback to the FOM.

### Stability, Passivity, and Structure Preservation

Reduced models can be unstable even when the FOM is stable. Approaches to improve robustness:

- **Structure-preserving projection** for Hamiltonian, port-Hamiltonian, or mechanical second-order systems keeps energy-related properties.
- **Stabilization post-processing**, such as projecting unstable eigenvalues, or constrained fitting in Operator Inference.
- **Passivity-preserving reduction** (for example PRIMA for circuits) keeps the reduced model from generating energy it should dissipate, which matters when the ROM is coupled to other components.
- **Enforcing conservation laws** through constraints or loss terms in learned models.

In co-simulation this matters because the reduced component is coupled to others, and a non-passive or unstable ROM can destabilize the whole coupled simulation even when each model looks accurate in isolation [Inference: widely observed in coupled-simulation practice, but not guaranteed to occur in any specific system].

### Integration into Co-Simulation and Digital Twins

#### Packaging as FMUs

**Refresher: FMI and FMUs.** The Functional Mock-up Interface (FMI) is a standard for exchanging dynamic models as **Functional Mock-up Units (FMUs)**, which a co-simulation master can step through communication intervals. A ROM or surrogate can be exported as an FMU so it appears to the master like any other component.

| Step | Practice |
| --- | --- |
| Define interface | Inputs, outputs, parameters, and units as FMI variables |
| Choose FMU type | Co-Simulation FMU with an internal fixed step, or Model Exchange FMU when the ROM is an ODE exposed to the master's solver |
| Embed the model | Compile matrices (linear ROM) into C code, or embed a runtime for a neural network (for example an ONNX-based runtime) |
| Declare capabilities | State whether the FMU supports variable step size, rollback (`canGetAndSetFMUstate`), and directional derivatives, since these affect which master algorithms can use it |
| Document the envelope | Record the validated range of inputs and parameters in the model description or accompanying documentation |

Tooling for FMU export from Python-based or Simulink-based models exists, but the supported features vary by tool and version [Unverified: check the current documentation of your export tool].

#### Role in Coupled Simulation

- **Replace a slow component** to reach real-time or faster-than-real-time execution in a co-simulation or hardware-in-the-loop setting.
- **Choose the communication step** with the ROM's dynamics in mind. A surrogate trained at one sampling interval may behave poorly if the master calls it at a different interval.
- **Mind algebraic loops and direct feedthrough.** A purely static surrogate (output depends only on current input) introduces direct feedthrough, which can create algebraic loops in the coupling graph and requires iteration or a delay.
- **Fallback to the FOM.** A hybrid strategy runs the surrogate by default and invokes the high-fidelity model when an uncertainty or out-of-envelope indicator fires.

#### Digital Twin Pattern

```mermaid
flowchart LR
    P[Physical asset sensors] --> I[Data ingestion and cleaning]
    I --> S[State estimator: Kalman filter or moving horizon]
    S --> R[ROM / surrogate in the loop]
    R --> D[Prediction, optimization, anomaly detection]
    D --> A[Operator dashboard and control recommendations]
    I --> M[Drift monitor: residual between model and measurement]
    M -->|drift above threshold| U[Recalibrate or retrain]
    U --> R
    M -->|out of envelope| F[Invoke full-order model]
    F --> R
```

The state estimator keeps the ROM synchronized with the physical asset, and the drift monitor compares model predictions with measurements to decide when to recalibrate. Residual-based drift detection is a common approach, but thresholds are application-specific.

### Industry 4.0 Application Examples

| Domain | Full-order model | Reduced model use |
| --- | --- | --- |
| Machine tools | FE thermal and structural models | Real-time thermal-error compensation |
| Battery systems | Electrochemical-thermal PDEs | Reduced electrochemical models and data-driven state estimators in the battery management system |
| Power electronics and grids | Detailed circuit or network models | Reduced circuit models, surrogates for fast power-flow screening |
| Process industry | CFD of reactors and heat exchangers | Surrogates for real-time optimization |
| Robotics and AGVs | Multibody dynamics with contact | Learned dynamics models for model-predictive control |
| Structural health monitoring | FE models of bridges, turbines | Parametric ROMs for damage identification and fatigue estimation |
| Wireless and industrial networks | Packet-level network simulation | Surrogates of latency and loss as functions of load |

### Practical Selection Guide

| Situation | Suggested starting point |
| --- | --- |
| Linear, large, sparse FOM with accessible matrices | Balanced truncation (with low-rank solvers) or Krylov / IRKA |
| Parametric PDE with many queries | POD-Galerkin or reduced basis with an error estimator |
| Nonlinear FOM with source access | POD with DEIM, QDEIM, or ECSW |
| Black-box simulator, few expensive runs | Gaussian process with active learning |
| Black-box simulator, many cheap runs, high-dimensional input | Neural network surrogate with ensembles for uncertainty |
| Measurement data only, unknown model | DMD, SINDy, or grey-box identification |
| Need sensitivity analysis or moment statistics | Polynomial chaos |
| Need to respect physical conservation laws | Structure-preserving ROM or physics-informed model |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Snapshots do not cover the operating envelope | Large error on unseen conditions | Broaden DoE; use greedy or adaptive sampling |
| Selecting $r$ only from the energy criterion | Low energy loss but poor output accuracy | Validate quantities of interest directly |
| Unstable reduced dynamics | Divergence in long simulations or in coupled loops | Structure-preserving methods, stabilization, long-horizon tests |
| Nonlinear term evaluated at full cost | No speedup | Apply hyper-reduction |
| Overfitting a neural surrogate | Excellent training fit, poor generalization | Regularization, validation split, early stopping |
| Extrapolating beyond training data | Unreliable predictions with false confidence | Envelope guard, uncertainty-aware fallback |
| Mismatched time step between training and deployment | Wrong dynamics | Train at the deployment step, or use continuous-time models |
| Ignoring input-output scaling | Poor conditioning, slow training | Normalize inputs and outputs |
| No monitoring after deployment | Silent degradation as the asset ages | Residual-based drift detection and scheduled recalibration |
| Comparing speedup without accounting for offline cost | Misleading break-even claims | Report total cost, including data generation and training |

**Conclusion**

Reduced order and surrogate models turn expensive high-fidelity simulations into components fast enough for real-time control, digital twins, optimization, and large co-simulations. Projection-based ROMs keep the physics and often admit error estimates, while data-driven surrogates need only input-output samples and handle black-box tools. Hybrid and physics-informed approaches sit between the two. In every case, success depends on disciplined sampling, validation on unseen conditions and trajectories, explicit definition of the valid envelope, and monitoring after deployment.

**Related Topics**

- Proper Orthogonal Decomposition and the Singular Value Decomposition
- Hyper-reduction (DEIM, QDEIM, ECSW)
- Balanced truncation, Krylov methods, and IRKA
- Reduced basis methods and a posteriori error estimation
- Dynamic Mode Decomposition and Koopman operator theory
- Operator Inference and SINDy
- Gaussian process regression and Bayesian optimization
- Polynomial chaos and global sensitivity analysis
- Physics-informed neural networks and neural operators (DeepONet, FNO)
- Multi-fidelity modeling and active learning
- Uncertainty quantification for surrogate models
- Functional Mock-up Interface and FMU export of reduced models
- Passivity- and structure-preserving model reduction
- Digital twin synchronization and drift detection
- Model validation, verification, and accreditation