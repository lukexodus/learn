## Physics-Informed Machine Learning


### Overview

**Physics-informed machine learning (PIML)** is the family of methods that build prior physical knowledge into machine learning models: governing equations, conservation laws, symmetries, constraints, or partially known mechanistic models. The goal is a model that fits data and also respects the laws the physical system must obey. Related terms include *physics-guided*, *physics-constrained*, *scientific machine learning (SciML)*, *gray-box modeling*, and *hybrid modeling*.

In Cyber-Physical Systems (CPS), meaning systems that couple sensing, computation, networking, and physical actuation, pure data-driven models face four recurring problems: labeled data (especially failures) is scarce, models must extrapolate beyond the operating conditions seen in training, outputs that violate physics can be unsafe, and engineers and regulators need to understand and trust the model. Physical knowledge addresses all four. It acts as a strong prior that reduces the amount of data needed, constrains what the model can output, and makes parts of the model interpretable.

**Key Points**

- PIML is a spectrum, not a single algorithm. Knowledge can enter through features, loss functions, architecture, hybrid structure, data generation, or post-hoc constraints.
- **Soft constraints** (penalties in the loss) are easy to add but are not guaranteed to hold. **Hard constraints** (built into the architecture or output transform) hold exactly but need more design.
- Correct physics helps most when data is scarce and when extrapolation matters. Incorrect or misspecified physics can hurt, so the physics itself must be validated.
- Physics-informed models need physics-aware evaluation: constraint violation, conservation error, long-horizon rollout error, extrapolation tests, and parameter identifiability, in addition to ordinary prediction error.
- A trusted first-principles model is often the best baseline. A learned component should demonstrably improve on it.

### Why Physics Knowledge Matters in CPS

| CPS challenge | How physics knowledge helps |
| --- | --- |
| Few labeled faults or run-to-failure trajectories | Physics generates or constrains data and reduces the number of parameters to learn |
| Extrapolation to new operating points | Mechanistic structure extrapolates more reliably than a black-box fit |
| Safety and plausibility | Hard constraints keep outputs within physical bounds (positive mass, conserved energy, bounded temperatures) |
| Unit-to-unit variability | Physical parameters (inertia, thermal resistance) differ between units while the equations stay the same, so only parameters need adapting |
| Interpretability and certification | Learned parameters have physical meaning, and residuals relative to a physical model are interpretable |
| Real-time constraints | Compact hybrid models are cheaper than large black-box networks, and reduced-order surrogates replace slow simulators |
| Digital twins | Physics-based twins are updated by learning (parameter estimation, residual learning) |
| Noisy, partial sensing | Physics couples measured and unmeasured states, enabling state estimation and virtual sensing |

### The Spectrum of Physics Integration

| Level | Mechanism | Constraint type | Typical methods |
| --- | --- | --- | --- |
| Physics-guided inputs | Compute physically meaningful features or normalizations | Implicit | Order-tracked spectra, dimensionless numbers, kinematic fault frequencies, physics-model residuals as features |
| Physics-informed loss | Penalize violation of equations or constraints | Soft | PINNs, conservation penalties, monotonicity and bound penalties |
| Physics-informed architecture | Build structure into the network | Hard | Output transforms, Hamiltonian, Lagrangian and port-Hamiltonian networks, monotonic and input-convex networks, equivariant networks |
| Hybrid / gray-box models | Combine a mechanistic model with a learned component | Structural | Residual learning, universal differential equations, neural ODEs with physical terms |
| Physics-based data | Generate or augment data with simulation | Indirect | Simulation-trained models, domain randomization, fault injection |
| Equation discovery | Identify governing equations from data | Structural | SINDy, symbolic regression, Koopman and dynamic mode decomposition |
| Surrogates and reduced-order models | Learn fast approximations of expensive simulators | Data-driven with physics-based training data | Operator learning (DeepONet, Fourier neural operators), POD with neural networks |
| Physics-informed inference | Combine models with measurements recursively | Structural | Kalman filters, data assimilation, learned observers |

```mermaid
flowchart TD
    A["How much is known about the physics?"] --> B{"Governing equations known and trusted?"}
    B -- "Fully, with known parameters" --> C["Use the physics model directly with state estimation, learn only residual or uncertainty"]
    B -- "Structure known, parameters uncertain" --> D["Gray-box identification: fit parameters, add small learned residual, differentiable simulation"]
    B -- "Partly known, closure terms unknown" --> E["Universal differential equations, residual learning, physics-informed loss"]
    B -- "Only constraints or qualitative knowledge" --> F["Hard or soft constraints: conservation, monotonicity, bounds, symmetry, structure-preserving networks"]
    B -- "Equations unknown, system low-dimensional" --> G["Equation discovery: SINDy, symbolic regression, Koopman or DMD"]
    B -- "Simulator exists but is too slow" --> H["Surrogate or reduced-order model: operator learning, POD plus neural network"]
    C --> I["Validate: physics residual, conservation, rollout error, extrapolation, identifiability"]
    D --> I
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J["Deploy with runtime monitors, physics-model fallback, and drift monitoring"]
```

### Physics-Informed Neural Networks (PINNs)

#### Formulation

A **physics-informed neural network** represents an unknown field $u(t,x)$ with a neural network $u_\theta(t,x)$ and trains it so that it satisfies a differential equation at a set of **collocation points**, together with initial and boundary conditions and any available measurements. Consider a general equation

$$\mathcal{F}[u](t,x;%5Clambda) = u_t + \mathcal{N}[u;\lambda] = 0$$

where $\mathcal{N}$ is a (possibly nonlinear) differential operator and $\lambda$ are physical parameters (known or unknown). The training objective is a weighted sum of terms:

$$\mathcal{L}(\theta) = w_d,\frac{1}{N_d}\sum_{i=1}^{N_d}\big|u_\theta(t_i,x_i) - u_i\big|^2 + w_r,\frac{1}{N_r}\sum_{j=1}^{N_r}\big|\mathcal{F}[u_\theta](t_j,x_j;%5Clambda)\big|^2 + w_b,\frac{1}{N_b}\sum_{k=1}^{N_b}\big|\mathcal{B}[u_\theta](t_k,x_k) - g_k\big|^2$$

The first term fits measurements, the second enforces the equation at collocation points, and the third enforces initial and boundary conditions $\mathcal{B}[u]=g$. The derivatives needed in $\mathcal{F}$ are computed exactly (up to floating-point precision) with **automatic differentiation (AD)**, the same machinery that computes gradients for training, applied here with respect to the network's inputs rather than its weights.

Two problem types share this formulation:

- **Forward problem**: parameters $\lambda$ are known, and the task is to solve for $u$ (a mesh-free PDE or ODE solver).
- **Inverse problem**: $\lambda$ (or an unknown source or coefficient field) is unknown and is estimated jointly with $\theta$ from measurements. This is the more common and more valuable use in CPS, for parameter identification and virtual sensing.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" role="img" aria-labelledby="pinn-title">
<title id="pinn-title">Physics-Informed Neural Network Training Structure (svg_diagram)</title>
<rect x="0" y="0" width="820" height="360" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Physics-Informed Neural Network Training Structure (svg_diagram)</text>
<rect x="20" y="150" width="110" height="50" fill="#E8E8E8" stroke="#222222" />
<text x="75" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Inputs</text>
<text x="75" y="189" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">(t, x)</text>
<line x1="130" y1="175" x2="158" y2="175" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="160" y="135" width="150" height="80" fill="#CFE3F7" stroke="#2F5D8A" stroke-width="2" />
<text x="235" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Neural network</text>
<text x="235" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">u_theta(t, x)</text>
<line x1="310" y1="160" x2="358" y2="85" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="310" y1="175" x2="358" y2="175" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="310" y1="190" x2="358" y2="265" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="360" y="55" width="180" height="60" fill="#D5EBD0" stroke="#3C7A2F" stroke-width="2" />
<text x="450" y="80" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Data loss</text>
<text x="450" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">fit to sensor measurements</text>
<rect x="360" y="140" width="180" height="70" fill="#FBE3C8" stroke="#B8651B" stroke-width="2" />
<text x="450" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Autodiff: u_t, u_x, u_xx</text>
<text x="450" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">then PDE residual loss</text>
<text x="450" y="201" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">at collocation points</text>
<rect x="360" y="240" width="180" height="60" fill="#F6D5D5" stroke="#A33333" stroke-width="2" />
<text x="450" y="265" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Initial / boundary loss</text>
<text x="450" y="283" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">IC and BC mismatch</text>
<line x1="540" y1="85" x2="578" y2="160" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="540" y1="175" x2="578" y2="175" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="540" y1="270" x2="578" y2="190" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="580" y="130" width="220" height="90" fill="#F2F2F2" stroke="#222222" stroke-width="2" />
<text x="690" y="158" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#222222">Total loss</text>
<text x="690" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">w_d L_data + w_r L_pde</text>
<text x="690" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">+ w_b L_bc/ic</text>
<text x="410" y="335" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Backpropagation updates the network weights and any unknown physical parameters lambda</text>
</svg>

#### Example: PINN for a Damped Oscillator

A damped mass-spring system (a model of a vibrating machine element, a suspension, or a mechanical load) obeys

$$\ddot{x} + 2\zeta\omega_0\,\dot{x} + \omega_0^2\,x = 0, \qquad x(0)=1,\quad \dot{x}(0)=0$$

with natural frequency $\omega_0$ and damping ratio $\zeta$. For $\zeta<1$ the exact solution is

$$x(t) = e^{-\zeta\omega_0 t}\left(\cos\omega_d t + \frac{\zeta\omega_0}{\omega_d}\sin\omega_d t\right), \qquad \omega_d = \omega_0\sqrt{1-\zeta^2}$$

The forward problem below enforces the initial conditions **exactly** through an output transform, so that the only loss term is the ODE residual. With $\hat{x}(t) = 1 + (t/T)^2\,\mathcal{N}_\theta(t)$, we get $\hat{x}(0)=1$ and $\dot{\hat{x}}(0)=0$ for any network output $\mathcal{N}_\theta$.

```python
import numpy as np
import torch
import torch.nn as nn

torch.manual_seed(0)
omega0, zeta = 2.0, 0.1
T_END = 10.0

def grad(y, x):
    """d y / d x via automatic differentiation, keeping the graph for higher derivatives."""
    return torch.autograd.grad(y, x, torch.ones_like(y), create_graph=True)[0]

class MLP(nn.Module):
    def __init__(self, d_in=1, width=64, depth=3, d_out=1):
        super().__init__()
        layers, d = [], d_in
        for _ in range(depth):
            layers += [nn.Linear(d, width), nn.Tanh()]    # smooth activation: second derivatives are nonzero
            d = width
        layers.append(nn.Linear(d, d_out))
        self.net = nn.Sequential(*layers)

    def forward(self, t):
        return self.net(t / T_END)                         # input scaling to [0, 1]

class HardIC(nn.Module):
    """x(t) = 1 + (t/T)^2 * N(t): satisfies x(0)=1 and x'(0)=0 exactly."""
    def __init__(self, net):
        super().__init__()
        self.net = net

    def forward(self, t):
        return 1.0 + (t / T_END) ** 2 * self.net(t)

model = HardIC(MLP())
t_c = torch.linspace(0, T_END, 400).view(-1, 1).requires_grad_(True)   # collocation points
opt = torch.optim.Adam(model.parameters(), lr=1e-3)

for step in range(10000):
    opt.zero_grad()
    x = model(t_c)
    dx = grad(x, t_c)
    d2x = grad(dx, t_c)
    residual = d2x + 2 * zeta * omega0 * dx + omega0 ** 2 * x
    loss = (residual ** 2).mean()
    loss.backward()
    opt.step()

# --- Compare with the analytic solution ---
wd = omega0 * np.sqrt(1 - zeta ** 2)
def exact(t):
    return np.exp(-zeta * omega0 * t) * (np.cos(wd * t) + zeta * omega0 / wd * np.sin(wd * t))

t_test = torch.linspace(0, T_END, 1000).view(-1, 1)
with torch.no_grad():
    pred = model(t_test).squeeze().numpy()
print("max abs error:", np.max(np.abs(pred - exact(t_test.squeeze().numpy()))))
```

**Output**

The script prints the maximum absolute error between the PINN and the analytic solution. For a short, lightly oscillating horizon like this one, the error is typically small, but it grows with longer horizons, higher frequencies, or stiffer dynamics. Exact values depend on the random seed, optimizer settings, and library version, and PINNs can fail to converge on harder problems (see the training-pathology section).

**Inverse problem.** Suppose the damping ratio is unknown, and noisy position measurements are available only for $t\in[0,6]$. Treat $\zeta$ as a trainable parameter and add a data term. The residual still acts over $[0,10]$, so the physics extends the solution beyond the measured window.

```python
np.random.seed(0)
zeta_hat = nn.Parameter(torch.tensor(0.4))                  # unknown damping ratio, initial guess
model_inv = MLP()

t_obs = torch.linspace(0, 6, 40).view(-1, 1)
x_obs = torch.tensor(exact(t_obs.numpy().ravel()) + 0.02 * np.random.randn(40),
                     dtype=torch.float32).view(-1, 1)

opt = torch.optim.Adam(list(model_inv.parameters()) + [zeta_hat], lr=1e-3)
for step in range(15000):
    opt.zero_grad()
    x = model_inv(t_c)
    dx = grad(x, t_c)
    d2x = grad(dx, t_c)
    residual = d2x + 2 * zeta_hat * omega0 * dx + omega0 ** 2 * x
    loss = ((model_inv(t_obs) - x_obs) ** 2).mean() + (residual ** 2).mean()
    loss.backward()
    opt.step()

print("estimated zeta:", zeta_hat.item(), " (true value 0.1)")
```

The estimate is usually close to the true value when noise is moderate and the loss terms are reasonably balanced, but it depends on initialization, noise level, and weighting. A parameter estimate from a PINN should be accompanied by an uncertainty assessment (see the validation section).

For a PDE, the same pattern applies with partial derivatives. A one-dimensional heat equation $T_t = \alpha T_{xx}$ (a heated rod, a battery cell cross-section, a machine housing) has the residual

```python
def heat_residual(model, t, x, alpha):
    t = t.clone().requires_grad_(True)
    x = x.clone().requires_grad_(True)
    u = model(torch.cat([t, x], dim=1))
    u_t = grad(u, t)
    u_x = grad(u, x)
    u_xx = grad(u_x, x)
    return u_t - alpha * u_xx
```

with boundary and initial conditions added as additional loss terms or output transforms.

#### Training Pathologies and Remedies

PINNs are notably harder to optimize than ordinary regression networks. Common failure modes:

| Problem | Symptom | Remedies |
| --- | --- | --- |
| Loss-term imbalance | One term (often the residual or the boundary term) dominates gradients, so the other is ignored | Adaptive weighting from gradient statistics, hard-enforce conditions, balance terms by non-dimensionalization |
| Spectral bias | The network learns low frequencies first and misses high-frequency or multi-scale behavior | Fourier feature embeddings, domain decomposition, multi-scale architectures |
| Causality violation | The network fits late times while early times are still wrong, which satisfies the residual with a trivial or incorrect solution | Causal weighting along time, time marching in successive windows |
| Stiffness | Widely separated time scales make the residual landscape ill-conditioned | Non-dimensionalization, double precision, implicit-style formulations, hybrid solvers |
| Poor collocation coverage | Residual is small at sampled points but large elsewhere | Resample points each iteration, residual-based adaptive refinement, low-discrepancy sequences |
| Non-smooth activations | Second derivatives vanish (ReLU) | Use tanh, SiLU, or sine activations |
| Optimization difficulty | Adam stalls at a plateau | Adam followed by L-BFGS, learning-rate schedules, multiple restarts |

A representative gradient-balancing rule rescales the weight of loss term $i$ using the largest gradient magnitude among the terms and a moving average:

$$\hat{w}_i = \frac{\max_k\big\|\nabla_\theta \mathcal{L}_k\big\|}{\big\|\nabla_\theta \mathcal{L}_i\big\|}$$

Causal training weights the residual at time $t_i$ by how well earlier times are already satisfied:

$$w_i = \exp\Big(-\varepsilon\sum_{k<i}\mathcal{L}_r(t_k)\Big)$$

so the optimizer works through time in order. Exact hyperparameters ($\varepsilon$, averaging factors) are problem-dependent.

**Key Points**

- For well-posed forward problems with fast classical solvers (finite element, finite volume, standard ODE integrators), PINNs are often not faster or more accurate than those solvers in reported comparisons [Inference: this varies by problem, and mesh-free or high-dimensional settings can favor PINNs].
- PINNs are most attractive for inverse problems, noisy or sparse data, parameter estimation, and settings where a mesh or full model is unavailable.
- Always validate a PINN against a trusted reference (classical solver, analytic solution, or held-out measurements) before relying on it.

### Physics-Guided Losses and Soft Constraints for Non-PDE Models

Physics can also regularize ordinary regression and classification models by penalizing violations of known relations. For an equality constraint $h(\hat{y},x)=0$ and an inequality $g(\hat{y},x)\le 0$:

$$\mathcal{L}_{\text{phys}} = \mathbb{E}\big[h(\hat{y},x)^2\big] + \mathbb{E}\big[\max\big(0,\,g(\hat{y},x)\big)^2\big]$$

Typical constraints in CPS include energy and mass balances, non-negativity, monotonic degradation, bounded rates of change, and ordering relations (an outlet temperature cannot exceed the hot inlet temperature).

**Example**

A counter-flow heat exchanger model predicts hot and cold outlet temperatures from flow rates and inlet temperatures. The energy balance requires the heat released by the hot stream to equal the heat absorbed by the cold stream:

$$\dot{m}_h c_{p,h}\,(T_{h,\text{in}} - T_{h,\text{out}}) = \dot{m}_c c_{p,c}\,(T_{c,\text{out}} - T_{c,\text{in}})$$

```python
import torch

def exchanger_physics_loss(pred, inputs, cp_h=4180.0, cp_c=4180.0, eps=1e-6):
    """pred: (B, 2) = [T_h_out, T_c_out]. inputs: (B, 4) = [m_h, m_c, T_h_in, T_c_in]."""
    m_h, m_c, Th_in, Tc_in = inputs.unbind(dim=1)
    Th_out, Tc_out = pred.unbind(dim=1)

    q_h = m_h * cp_h * (Th_in - Th_out)          # heat released by the hot stream
    q_c = m_c * cp_c * (Tc_out - Tc_in)          # heat absorbed by the cold stream
    q_scale = m_h * cp_h * (Th_in - Tc_in).abs() + eps
    balance = ((q_h - q_c) / q_scale) ** 2       # normalized energy-balance residual

    dT = (Th_in - Tc_in).abs() + eps
    bounds = (torch.relu(Tc_out - Th_in) ** 2 +  # cold outlet cannot exceed hot inlet
              torch.relu(Tc_in - Th_out) ** 2 +  # hot outlet cannot fall below cold inlet
              torch.relu(Th_out - Th_in) ** 2 +  # hot stream cannot gain heat
              torch.relu(Tc_in - Tc_out) ** 2    # cold stream cannot lose heat
              ) / dT ** 2
    return balance.mean() + bounds.mean()

# total_loss = mse(pred, y_true) + lambda_phys * exchanger_physics_loss(pred, x)
```

The bound terms assume the hot inlet is warmer than the cold inlet. Handle the reverse case (or filter such samples) in real data. The penalty weight `lambda_phys` is a hyperparameter, and the constraint is only enforced approximately, so check the violation rate on held-out data.

#### Soft vs. Hard Constraint Enforcement

| Aspect | Soft (penalty) | Hard (by construction) |
| --- | --- | --- |
| Guarantee | None. Constraint violated by a residual amount | Exact, within numerical precision |
| Implementation | Add a loss term | Change output layer, parameterization, or add a projection |
| Tuning | Penalty weight, competing gradients | Architecture design |
| Flexibility | Handles arbitrary differentiable constraints | Limited to constraint types that can be parameterized |
| Risk | Constraint trades off against data fit, may fail silently | May restrict model capacity if the constraint is wrong |

### Hard Constraints and Structure-Preserving Architectures

#### Output Transforms and Layers

- **Positivity**: pass the output through softplus or an exponential (mass, absolute temperature, concentration, power in a unidirectional flow).
- **Bounds**: sigmoid scaled to $[a,b]$ (valve position, state of charge in $[0,1]$).
- **Simplex constraints**: softmax (mass fractions summing to one).
- **Initial or boundary conditions**: multiply the network output by a function that vanishes on the boundary and add a known particular solution (as in the oscillator example).
- **Optimization layers and differentiable projections**: solve a small convex program inside the network to project predictions onto a feasible set (libraries for differentiable convex optimization exist, with solve-time cost).
- **Monotonic networks**: constrain weights to be non-negative with monotone activations so the output is non-decreasing in chosen inputs (useful for degradation indicators and dose-response relations).
- **Input-convex neural networks (ICNN)**: guarantee convexity in the input, useful for learned energy or cost functions in optimization-based control.
- **Equivariance and symmetry**: build in invariance to rotation, translation, permutation of identical sensors, or sign symmetries that the physics respects.

#### Energy-Based Structure: Hamiltonian, Lagrangian, and Port-Hamiltonian Networks

For conservative mechanical systems with generalized coordinates $q$ and momenta $p$, **Hamilton's equations** describe the dynamics from a scalar energy function $H(q,p)$:

$$\dot{q} = \frac{\partial H}{\partial p}, \qquad \dot{p} = -\frac{\partial H}{\partial q}$$

A **Hamiltonian neural network (HNN)** learns $H_\theta(q,p)$ with a neural network and obtains the dynamics by differentiating it. Because the vector field is derived from a scalar, the learned dynamics conserve $H_\theta$ along exact trajectories by construction, and numerical integration with a good integrator keeps energy drift small. **Lagrangian neural networks** learn a Lagrangian $L(q,\dot q)$ and derive the equations of motion from the Euler-Lagrange equation, which avoids needing canonical momenta.

```python
import torch
import torch.nn as nn

class HNN(nn.Module):
    """Learns a scalar Hamiltonian H(q, p) and returns (dq/dt, dp/dt) from it."""
    def __init__(self, hidden=64):
        super().__init__()
        self.H = nn.Sequential(nn.Linear(2, hidden), nn.Tanh(),
                               nn.Linear(hidden, hidden), nn.Tanh(),
                               nn.Linear(hidden, 1))

    def time_derivative(self, z):                 # z: (B, 2) holding [q, p]
        with torch.enable_grad():
            if not z.requires_grad:
                z = z.requires_grad_(True)
            H = self.H(z).sum()
            dH = torch.autograd.grad(H, z, create_graph=True)[0]
        dHdq, dHdp = dH[:, 0:1], dH[:, 1:2]
        return torch.cat([dHdp, -dHdq], dim=1)    # symplectic gradient

# Training data for an ideal pendulum (m = l = g = 1): H = p^2/2 + (1 - cos q)
torch.manual_seed(0)
z = (torch.rand(2000, 2) * 4 - 2)                 # random states in [-2, 2]^2
q, p = z[:, 0:1], z[:, 1:2]
target = torch.cat([p, -torch.sin(q)], dim=1) + 0.01 * torch.randn(2000, 2)   # noisy (dq/dt, dp/dt)

model = HNN()
opt = torch.optim.Adam(model.parameters(), lr=1e-3)
for step in range(3000):
    opt.zero_grad()
    loss = ((model.time_derivative(z.clone()) - target) ** 2).mean()
    loss.backward()
    opt.step()
```

Learning only $H_\theta$ (up to an additive constant) means the model cannot represent dissipation, so it is suited to conservative subsystems or to cases where friction is modeled separately. For real machines, add dissipation and actuation with the port-Hamiltonian form:

$$\dot{x} = \big(J(x) - R(x)\big)\nabla H(x) + G(x)\,u, \qquad y = G(x)^{\top}\nabla H(x)$$

where $J(x)=-J(x)^\top$ is skew-symmetric (energy-routing), $R(x)\succeq 0$ is positive semidefinite (dissipation), $G(x)$ maps inputs to states, and $u$, $y$ are port variables. Along trajectories,

$$\dot{H} = -\nabla H^\top R\,\nabla H + y^\top u \le y^\top u$$

so the stored energy can only increase through the supplied power $y^\top u$, which is **passivity** by construction. A learned port-Hamiltonian model can parameterize $J = A - A^\top$ and $R = BB^\top$ with unconstrained matrices $A$ and $B$, and $H$ with a network that is bounded below. Passivity is a valuable property for stability analysis of interconnected CPS and for safe learning-based control.

### Hybrid and Gray-Box Models

A hybrid model keeps a mechanistic model for what is understood and adds a learned component for what is not:

$$\dot{x} = f_{\text{phys}}(x,u;\theta_p) + f_{\text{NN}}(x,u;\theta_n)$$

Variants:

- **Parameter identification (white/gray box)**: learn only $\theta_p$ (resistances, capacities, inertias, friction coefficients) from data, with no network.
- **Residual (additive) learning**: the network corrects the output or the derivative of the physics model.
- **Universal differential equations (UDE) and neural ODEs**: embed neural networks inside differential equations and train through a differentiable solver.
- **Closure models**: the network models one unknown term (friction law, heat-transfer coefficient, reaction rate) inside otherwise known equations.
- **Serial vs. parallel hybrids**: in a serial hybrid the network output feeds a physical model (for example, learned parameters passed to a simulator), and in a parallel hybrid the two outputs are added.

**Identifiability warning.** A flexible network can absorb errors of the physical part (or the physical parameters can drift to compensate for network behavior), which leaves the physical parameters meaningless. Mitigations: bound or penalize the learned term (for instance $\|f_{\text{NN}}\|^2$), scale the network output, constrain physical parameters to plausible ranges (softplus or log-parameterization), and fit physical parameters first before enabling the residual.

**Example**

A single-zone thermal model (a room, an enclosure, a battery pack) has temperature $T$, heating power $u$, and ambient temperature $T_a$:

$$C\,\dot{T} = \frac{T_a - T}{R} + u \quad\Longleftrightarrow\quad \dot{T} = \frac{T_a - T}{RC} + \frac{u}{C}$$

with thermal resistance $R$ and capacitance $C$. The learned residual covers effects the model ignores, such as solar gain, radiative terms, and unmodeled airflow. Training uses multi-step rollouts over short windows (multiple shooting) so that errors accumulate as they would at deployment.

```python
import torch
import torch.nn as nn

class HybridThermal(nn.Module):
    def __init__(self, hidden=16, resid_scale=0.1):
        super().__init__()
        self.log_RC = nn.Parameter(torch.log(torch.tensor(50.0)))     # time constant R*C, in time units
        self.log_C = nn.Parameter(torch.log(torch.tensor(1000.0)))    # thermal capacity C
        self.resid = nn.Sequential(nn.Linear(3, hidden), nn.Tanh(), nn.Linear(hidden, 1))
        self.resid_scale = resid_scale                                # keeps the learned term small

    def f(self, T, u, Ta):                                            # all tensors: (B, 1)
        RC, C = self.log_RC.exp(), self.log_C.exp()                   # positive by construction
        phys = (Ta - T) / RC + u / C
        feat = torch.cat([T / 50.0, u / 1000.0, Ta / 50.0], dim=-1)   # crude feature scaling
        return phys + self.resid_scale * self.resid(feat)

    def rollout(self, T0, u_seq, Ta_seq, dt):                         # u_seq, Ta_seq: (B, H, 1)
        T, out = T0, []
        for k in range(u_seq.shape[1]):
            u, Ta = u_seq[:, k], Ta_seq[:, k]
            k1 = self.f(T, u, Ta)
            k2 = self.f(T + 0.5 * dt * k1, u, Ta)
            k3 = self.f(T + 0.5 * dt * k2, u, Ta)
            k4 = self.f(T + dt * k3, u, Ta)
            T = T + dt / 6.0 * (k1 + 2 * k2 + 2 * k3 + k4)            # RK4 step
            out.append(T)
        return torch.stack(out, dim=1)                                # (B, H, 1)

# Training sketch: windows of length H with measured T[0], inputs, and target temperatures.
# loss = mse(model.rollout(T0, u_seq, Ta_seq, dt), T_true)
#        + lam * (model.resid_scale * model.resid(feat)).pow(2).mean()   # penalize the learned term
```

Training in two phases (physical parameters only, then the residual enabled with a small penalty) usually yields more interpretable parameters. Differentiable ODE solver libraries exist for PyTorch and JAX (and for Julia in the SciML ecosystem), including adaptive and stiff solvers, which matter when time scales differ widely.

### Equation Discovery and Koopman Methods

When the governing equations are unknown but the system is low-dimensional and well observed, data can be used to identify them.

**Sparse Identification of Nonlinear Dynamics (SINDy)** assumes the dynamics are a sparse combination of candidate functions. With a state matrix $X$ (rows are time samples), a library $\Theta(X)$ of candidate terms (constants, polynomials, trigonometric terms), and derivative estimates $\dot{X}$:

$$\dot{X} = \Theta(X)\,\Xi$$

where the coefficient matrix $\Xi$ is estimated with a sparsity-promoting regression, for example sequentially thresholded least squares (STLSQ).

```python
import numpy as np
from itertools import combinations_with_replacement
from scipy.integrate import solve_ivp

def poly_library(X, degree=2):
    n, d = X.shape
    cols, names = [np.ones(n)], ["1"]
    for deg in range(1, degree + 1):
        for idx in combinations_with_replacement(range(d), deg):
            cols.append(np.prod(X[:, idx], axis=1))
            names.append("*".join(f"x{i}" for i in idx))
    return np.column_stack(cols), names

def stlsq(Theta, dXdt, threshold=0.05, n_iter=10):
    """Sequentially thresholded least squares."""
    Xi = np.linalg.lstsq(Theta, dXdt, rcond=None)[0]
    for _ in range(n_iter):
        small = np.abs(Xi) < threshold
        Xi[small] = 0.0
        for j in range(dXdt.shape[1]):
            big = ~small[:, j]
            if big.any():
                Xi[big, j] = np.linalg.lstsq(Theta[:, big], dXdt[:, j], rcond=None)[0]
    return Xi

# Data from a damped oscillator: x0' = x1 (velocity), x1' = -4 x0 - 0.4 x1
def rhs(t, s):
    return [s[1], -4.0 * s[0] - 0.4 * s[1]]

sol = solve_ivp(rhs, (0, 20), [1.0, 0.0], t_eval=np.linspace(0, 20, 2000), rtol=1e-10, atol=1e-12)
X = sol.y.T
dXdt = np.array([rhs(0, s) for s in X])        # exact derivatives, for a noise-free illustration

Theta, names = poly_library(X, degree=2)
Xi = stlsq(Theta, dXdt, threshold=0.05)
for j in range(2):
    terms = [f"{Xi[i, j]:+.3f} {names[i]}" for i in range(len(names)) if Xi[i, j] != 0]
    print(f"x{j}' =", " ".join(terms))
```

**Output**

```plaintext
x0' = +1.000 x1
x1' = -4.000 x0 -0.400 x1
```

With noise-free data and exact derivatives, the regression recovers the governing equations. Real measurements need extra care: derivative estimates amplify noise (use smoothing, total-variation differentiation, or the weak (integral) form of SINDy), threshold choice affects which terms survive, and library choice limits what can be found. Ensemble variants and information criteria help assess which terms are reliable. Libraries such as PySINDy implement these methods, and their APIs may vary by version.

**Koopman and dynamic mode decomposition (DMD).** The Koopman viewpoint represents nonlinear dynamics as a linear operator acting on a lifted space of observable functions. **DMD** fits a linear model $x_{k+1}\approx A x_k$ from snapshot data, and extended DMD (EDMD) applies it to a dictionary of nonlinear observables. With inputs, DMD with control (DMDc) fits $x_{k+1}\approx Ax_k+Bu_k$. These give linear, analyzable surrogates suitable for model-predictive control, spectral analysis (frequencies and damping of modes), and fast prediction. The finite-dimensional approximation can be poor for systems with continuous spectra or strong nonlinearity, so check multi-step prediction error on held-out trajectories.

### Surrogates, Reduced-Order Models, and Operator Learning

High-fidelity simulators (finite element, computational fluid dynamics, multi-body dynamics) are often too slow for real-time CPS use, optimization loops, or large fleets.

| Approach | Idea | Notes |
| --- | --- | --- |
| Proper Orthogonal Decomposition (POD) with regression | Project snapshots to a low-dimensional basis, learn the reduced dynamics or the mapping from parameters to coefficients | Linear basis limits representation of strongly nonlinear or transport-dominated behavior |
| Autoencoder latent dynamics | Learn a nonlinear low-dimensional manifold and dynamics on it | Needs enough diverse simulation data |
| DeepONet | Learn an operator mapping input functions (loads, boundary conditions) to solution functions, with branch and trunk networks | Data from the simulator, resolution-flexible in evaluation points |
| Fourier neural operator (FNO) | Learn the operator via convolutions in Fourier space | Efficient on regular grids, resolution-flexible |
| Physics-informed operator learning | Add residual terms to operator-learning losses | Reduces simulation-data needs, inherits PINN optimization difficulties |
| Gaussian-process or polynomial-chaos surrogates | Classical surrogates with uncertainty estimates | Good for low-dimensional parameter spaces |

A surrogate is valid only inside the region of parameter and input space covered by its training simulations. Detect and reject out-of-range queries, and compare surrogate outputs to the full simulator on held-out cases (including edge cases) before deployment.

### Physics-Guided Features and Residual-Based Fault Detection

Even with no change to the learning algorithm, physics knowledge can improve inputs.

- **Kinematic fault frequencies.** For a rolling-element bearing with $N_b$ rolling elements, shaft frequency $f_r$, ball diameter $B_d$, pitch diameter $P_d$, and contact angle $\phi$, the outer-race defect frequency is

$$\text{BPFO} = \frac{N_b}{2}\,f_r\left(1 - \frac{B_d}{P_d}\cos\phi\right)$$

Envelope-spectrum energy near this frequency and its harmonics is a compact, physically meaningful feature that transfers across speeds when frequencies are expressed in shaft orders.

- **Dimensionless and normalized quantities** (per-unit values, Reynolds-type numbers, efficiency ratios) remove scale differences between units.
- **Operating-condition compensation**: subtract the physics-predicted baseline for the current load and speed so that the ML model sees only the deviation.

**Analytical redundancy** uses a physics model to predict a measured signal and treats the residual as a fault indicator:

$$r(t) = y(t) - \hat{y}_{\text{phys}}\big(x(t),u(t)\big)$$

Residuals near zero indicate nominal behavior, and persistent deviations point to faults, with different fault types producing different residual patterns across sensors. A learned classifier or anomaly detector on residual features (instead of raw signals) generalizes better across operating conditions, because the model absorbs the operating-condition dependence. Residuals need thresholds that account for model error and noise, and a biased physics model produces false alarms.

### Physics-Informed Estimation and Control

- **State estimation**: a **Kalman filter** (and its nonlinear variants, the extended and unscented Kalman filters) recursively combines a model-based prediction with measurements, weighting each by its uncertainty. Learned components can supply the process model, the noise covariances, or a correction term, while the filter keeps the estimate consistent with the physical model structure. The same idea underlies **data assimilation** for large systems and **learned observers** with stability guarantees.
- **Virtual sensing**: estimate unmeasured quantities (internal temperature, bearing load, battery internal states) from available sensors using a physics-based observer, a PINN, or a hybrid model.
- **Learning-based model predictive control (MPC)**: use a hybrid or learned dynamics model with constraints in an optimization loop. Physical structure improves long-horizon prediction accuracy, which matters because prediction errors compound over the horizon.
- **Safety-certified learning**: learn Lyapunov functions or control barrier functions with networks, use passivity-based structure (port-Hamiltonian models), or wrap a learned controller with a safety filter that projects commands into a certified safe set.
- **Reinforcement learning with physical priors**: model-based RL with physics-structured dynamics, action constraints, and simulators for pretraining, followed by real-world adaptation.

### Application Examples in CPS

| Domain | Physical knowledge | Learned part | Typical goal |
| --- | --- | --- | --- |
| Rotating machinery | Kinematic fault frequencies, order analysis, rotor dynamics | Classifier or detector on physics-guided features, residual learning of friction or damping | Fault diagnosis across speeds and units |
| Robotics | Rigid-body dynamics $\tau = M(q)\ddot q + C(q,\dot q)\dot q + g(q)$, linear in inertial parameters ($\tau = Y(q,\dot q,\ddot q)\,\pi$) | Friction, flexibility, payload and unmodeled effects | Inverse dynamics, collision detection, learning-based control |
| Power systems | Swing equation $M\dot\omega = P_m - P_e - D\omega$, power-flow equations | Parameter estimation, surrogate for stability assessment | State estimation, inertia and damping estimation, dynamic security |
| Batteries | Equivalent-circuit or electrochemical models, thermal model | Degradation and capacity-fade residuals, parameter drift | State of charge and health estimation, thermal management |
| Thermal and HVAC systems | Energy balance, RC network models | Disturbance and occupant effects | Forecasting, MPC |
| Process industry | Mass and energy balances, reaction kinetics | Soft sensors, closure terms | Quality prediction, optimization |
| Structural health monitoring | Modal analysis, fatigue and crack growth (Paris law $da/dN = C(\Delta K)^m$) | Damage indicators, uncertainty in material parameters | Remaining life, damage localization |
| Manufacturing processes (for example additive manufacturing, machining) | Heat conduction, melt-pool or cutting-force models | Closure terms, process drift | In-process monitoring, quality prediction |
| Fluid and pipe networks | Conservation laws, hydraulic network equations | Leakage and friction parameters | Leak detection, state estimation |
| Predictive maintenance | Degradation physics, monotonic health indicators | Parameter updates per unit, residual learning | Remaining useful life with uncertainty |

### Evaluating Physics-Informed Models

Ordinary test error is not enough. A physics-informed model should be evaluated on several axes.

| Axis | Measures | Why it matters |
| --- | --- | --- |
| Predictive accuracy | Error on held-out data split by unit and time | Baseline requirement |
| Physics consistency | Residual norm of the governing equations on **held-out** collocation points, constraint-violation rate and magnitude | Low training residual at sampled points does not guarantee low residual elsewhere |
| Conservation | Energy, mass, or momentum drift over long rollouts | Detects slow unphysical behavior |
| Long-horizon behavior | Rollout error as a function of horizon, stability of closed-loop simulation | One-step accuracy can hide divergence |
| Extrapolation | Error outside the training range of inputs, operating conditions, or time | The main claimed benefit of physics priors |
| Robustness to misspecified physics | Performance when physical parameters or equations are perturbed | Real physics models are approximate |
| Noise robustness | Degradation with measurement noise, sensor bias, missing data | Real data is imperfect |
| Parameter identifiability | Confidence intervals, profile likelihood, sensitivity or Fisher-information analysis, agreement across random restarts | Learned parameters must be physically meaningful to be trusted |
| Uncertainty quality | Calibration and coverage of predictive intervals (ensembles, Bayesian PINNs, conformal methods) | Safe decision-making needs reliable uncertainty |
| Computational cost | Training time, inference latency, memory on target hardware | Real-time and edge feasibility |

**Baselines and ablations.** Compare a pure physics model (calibrated), a purely data-driven model of comparable capacity, and the hybrid. Run ablations: remove the physics term, remove the learned term, vary the physics weight, and perturb the physics. If the hybrid does not beat the better of the first two, the added complexity is not justified. Use splits that respect units and time order (train on earlier periods and some units, test on later periods and unseen units), because random splits overstate performance for autocorrelated sensor data.

**Key Points**

- Check physics consistency on points not used for training, since a network can satisfy the equation at the sampled points and violate it between them.
- A model with a small error on the training distribution but a large error outside it provides no evidence that the physics prior helped. Test extrapolation explicitly.
- Wrong physics is not harmless. Quantify how sensitive results are to plausible model errors.

### Implementation Considerations

- **Non-dimensionalize and scale** inputs, outputs, and equation terms so that residual terms and parameters are order one. Badly scaled problems account for many PINN training failures.
- **Smooth activations** (tanh, SiLU, sine) for any model whose derivatives enter the loss.
- **Double precision** for stiff problems or when residuals are very small.
- **Collocation sampling**: uniform, Latin hypercube, Sobol or Halton sequences, and adaptive refinement concentrating points where the residual is large. Resample during training to prevent overfitting to fixed points.
- **Optimizers**: Adam for exploration, followed by L-BFGS for refinement, is a common recipe for PINNs. Learning-rate schedules and multiple restarts help.
- **Cost**: higher-order derivatives through AD increase memory and time. Mini-batching collocation points is standard.
- **Deployment**: inference of a trained PINN or hybrid model needs only forward evaluation, but models that embed solvers (neural ODEs, optimization layers) cost more at inference. Measure latency on the target hardware against the control-loop deadline.
- **Tooling** (APIs change quickly, so verify current versions): general frameworks (PyTorch, JAX), PINN-focused libraries (DeepXDE, NVIDIA's Modulus/PhysicsNeMo line), differentiable ODE solvers (torchdiffeq, diffrax, Julia SciML), equation discovery (PySINDy), and differentiable convex optimization layers.
- **Reproducibility**: record the physics version, parameter bounds, nondimensionalization, loss weights, sampling scheme, seeds, and solver tolerances.

### Recommended Workflow

1. **Inventory the knowledge**: which equations, parameters, constraints, and symmetries are trusted, and how uncertain they are.
2. **Establish baselines**: a calibrated physics model and a data-driven model with unit- and time-aware validation.
3. **Choose the integration level** (features, loss, architecture, hybrid, discovery, surrogate) with the decision flow, preferring hard constraints for safety-critical properties and soft constraints for approximate knowledge.
4. **Scale and non-dimensionalize** the problem before training.
5. **Fit physical parameters first**, then enable learned components with bounds and penalties to preserve identifiability.
6. **Train with care**: loss balancing, causal or progressive training, collocation resampling, optimizer schedule.
7. **Evaluate on all axes**: held-out residuals, conservation, rollout error, extrapolation, noise and misspecification sensitivity, uncertainty.
8. **Quantify uncertainty** in parameters and predictions (ensembles, Bayesian approaches, conformal prediction on residuals).
9. **Deploy with guardrails**: runtime monitors that compare the model with the physics baseline, a fallback to the physical model or a safe controller, and drift monitoring.
10. **Update continually**: re-estimate unit-specific physical parameters as the asset ages, with checks that the physics assumptions still hold.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Treating the physics model as ground truth | Systematic bias that the learned part cannot explain | Validate the physics against data, include a learned residual with bounds, test misspecification |
| Network absorbs physical errors | Plausible fit, meaningless parameters | Penalize and scale the learned term, bound parameters, identifiability analysis |
| Unbalanced loss terms | Boundary or data terms ignored | Adaptive weighting, hard-enforced conditions, non-dimensionalization |
| PINN converges to a trivial or wrong solution | Small residual but wrong behavior | Causal training, enforce initial conditions exactly, compare to a reference solver |
| Evaluating residual only at training points | Residual small there, large elsewhere | Held-out collocation points |
| One-step evaluation of dynamics models | Rollouts diverge | Multi-step training and long-horizon rollout tests |
| Random train/test splits on time series | Over-optimistic metrics | Split by unit and time with a gap |
| ReLU in networks whose derivatives are used | Second-derivative terms vanish | Smooth activations |
| Soft constraint presented as guaranteed | Violations in the field | Measure violation rates, use hard constraints for safety-critical limits |
| Extrapolation claims without tests | Failure outside the training range | Explicit out-of-range evaluation |
| Ignoring numerical solver errors | Gradient and accuracy issues from loose tolerances | Tighten tolerances, compare solvers, use stiff solvers when needed |
| Differentiating noisy data for equation discovery | Spurious terms | Smoothing, weak-form methods, ensembles, thresholds validated on held-out trajectories |
| Surrogate used outside its training region | Silent large errors | Input-range checks, uncertainty estimates, fallback to the full simulator |

**Conclusion**

Physics-informed machine learning combines the flexibility of learned models with the reliability of physical laws, which makes it well suited to CPS, where data is scarce, extrapolation and safety matter, and models must be understood by engineers. The central design decision is how and where physics enters: as features, as a loss, as architecture, as a hybrid structure, as a source of data, or as a discovery target. Hard constraints guard safety-critical properties, and soft constraints and residual learning absorb approximate knowledge. Success depends on careful scaling, loss balancing, and optimization, and on evaluating beyond prediction error: held-out physics residuals, conservation, long-horizon rollouts, extrapolation, parameter identifiability, and uncertainty. A hybrid model earns its place only when it beats both a calibrated physics model and a comparable data-driven model under unit- and time-aware validation.

**Related Topics**

- Digital twins and model calibration
- Differentiable simulation and neural ODEs
- Port-Hamiltonian systems and passivity-based control
- Koopman operator methods and dynamic mode decomposition
- Operator learning: DeepONet and Fourier neural operators
- Bayesian PINNs and uncertainty quantification for scientific machine learning
- Kalman filtering, observers, and data assimilation
- Learning-based and safe model predictive control
- Neural Lyapunov functions and control barrier functions
- Sparse identification and symbolic regression for dynamical systems
- Reduced-order modeling and surrogate-assisted optimization
- Prognostics and physics-based degradation models