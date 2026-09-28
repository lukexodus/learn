## Physics Informed Neural Network Fundamentals

### Overview

A Physics Informed Neural Network (PINN) is a neural network trained to satisfy both observed data and the governing physical laws of a system, typically expressed as ordinary or partial differential equations (ODEs/PDEs). Rather than learning purely from labeled examples, a PINN embeds the residual of a differential equation directly into the loss function, so the network is penalized whenever its output violates known physics. In predictive maintenance, this allows a model of degradation, heat transfer, vibration, or fatigue to remain physically consistent even when sensor data is sparse, noisy, or incomplete — a common situation with industrial assets where failure events are rare and instrumentation is limited.

### Motivation for Predictive Maintenance

Conventional data-driven models (e.g., LSTMs, gradient boosted trees) require large volumes of labeled run-to-failure data to learn degradation trajectories. Most industrial assets rarely fail, so labeled degradation curves are scarce. Physical laws — heat diffusion, crack propagation (Paris' law), bearing wear kinetics, thermodynamic cycles — are well understood and equation-based. PINNs combine both sources of information:

- **Data term**: fits available sensor measurements (temperature, vibration amplitude, pressure).
- **Physics term**: enforces that predictions obey the differential equation governing the degradation or thermal/mechanical process.

This hybrid supervision typically improves extrapolation beyond the observed data range, which is critical for remaining-useful-life (RUL) estimation where the model must predict behavior near and beyond failure — a region with little or no training data.

### Core Formulation

Consider a physical system governed by a PDE of the general form:

$$\mathcal{N}[u(x,t)] = 0, \quad x \in \Omega, \, t \in [0, T]$$

where $u(x,t)$ is the physical quantity of interest (e.g., temperature, displacement, crack length) and $\mathcal{N}$ is a differential operator (possibly nonlinear) involving spatial and temporal derivatives.

A PINN approximates $u(x,t)$ with a neural network $u_\theta(x,t)$, parameterized by weights $\theta$. Automatic differentiation is used to compute the required derivatives of $u_\theta$ with respect to $x$ and $t$ analytically (not numerically), which is what makes embedding arbitrary differential operators into a loss function tractable.

The total loss function is a weighted sum of multiple residual terms:

$$\mathcal{L}(\theta) = w_{data}\mathcal{L}_{data} + w_{phys}\mathcal{L}_{phys} + w_{bc}\mathcal{L}_{bc} + w_{ic}\mathcal{L}_{ic}$$

- $\mathcal{L}_{data}$: mean squared error between $u_\theta$ and observed sensor measurements at labeled points.
- $\mathcal{L}_{phys}$: mean squared residual of $\mathcal{N}[u_\theta]$ evaluated at randomly sampled "collocation points" (points where no data exists but the PDE must still hold).
- $\mathcal{L}_{bc}$: penalizes violation of boundary conditions.
- $\mathcal{L}_{ic}$: penalizes violation of initial conditions.

The weights $w_{data}, w_{phys}, w_{bc}, w_{ic}$ balance the relative influence of each term; poor weighting is a well-documented source of training instability in PINNs.

### Architecture

```mermaid
flowchart TD
    A["Input: spatial coord x, time t"] --> B["Fully Connected Neural Network u_theta(x,t)"]
    B --> C["Predicted output u_theta"]
    C --> D["Automatic Differentiation"]
    D --> E["Compute du/dt, du/dx, d2u/dx2, ..."]
    E --> F["Physics Residual: N[u_theta]"]
    C --> G["Data Loss: compare to sensor labels"]
    F --> H["Physics Loss: residual should equal 0"]
    G --> I["Total Loss = w_data*L_data + w_phys*L_phys + w_bc*L_bc + w_ic*L_ic"]
    H --> I
    I --> J["Backpropagation updates theta"]
    J --> B
```

The base network is typically a standard multilayer perceptron (MLP) with smooth, infinitely differentiable activation functions such as $\tanh$ or sine (SIREN-style), since ReLU's piecewise-linear output has zero or undefined second derivatives, which breaks physics residuals involving second-order terms (e.g., diffusion, wave equations).

### Worked Example: 1D Heat Equation for Bearing Temperature

Consider a simplified case of predicting internal bearing temperature $u(x,t)$ governed by the 1D heat diffusion equation:

$$\frac{\partial u}{\partial t} = \alpha \frac{\partial^2 u}{\partial x^2}$$

where $\alpha$ is the thermal diffusivity of the bearing material.

The PDE residual function is:

$$f(x,t) = \frac{\partial u_\theta}{\partial t} - \alpha \frac{\partial^2 u_\theta}{\partial x^2}$$

**Example** (PyTorch-style pseudocode):

```python
import torch
import torch.nn as nn

class PINN(nn.Module):
    def __init__(self, layers=[2, 64, 64, 64, 1]):
        super().__init__()
        modules = []
        for i in range(len(layers) - 1):
            modules.append(nn.Linear(layers[i], layers[i+1]))
            if i < len(layers) - 2:
                modules.append(nn.Tanh())
        self.net = nn.Sequential(*modules)

    def forward(self, x, t):
        inputs = torch.cat([x, t], dim=1)
        return self.net(inputs)

def physics_residual(model, x, t, alpha):
    x.requires_grad_(True)
    t.requires_grad_(True)
    u = model(x, t)

    u_t = torch.autograd.grad(u, t, grad_outputs=torch.ones_like(u),
                               create_graph=True)[0]
    u_x = torch.autograd.grad(u, x, grad_outputs=torch.ones_like(u),
                               create_graph=True)[0]
    u_xx = torch.autograd.grad(u_x, x, grad_outputs=torch.ones_like(u_x),
                                create_graph=True)[0]

    residual = u_t - alpha * u_xx
    return residual

def total_loss(model, x_data, t_data, u_data, x_col, t_col, alpha,
               w_data=1.0, w_phys=1.0):
    u_pred = model(x_data, t_data)
    loss_data = torch.mean((u_pred - u_data) ** 2)

    f = physics_residual(model, x_col, t_col, alpha)
    loss_phys = torch.mean(f ** 2)

    return w_data * loss_data + w_phys * loss_phys
```

**Key Points**

- `x_col, t_col` are collocation points sampled across the domain (often via Latin Hypercube Sampling) where no sensor data exists but the PDE must be satisfied.
- `create_graph=True` retains the computation graph so second derivatives can be computed via another call to `torch.autograd.grad`.
- The network never sees explicit derivative labels; it learns to satisfy the differential equation purely through the gradient penalty embedded in `loss_phys`.

### Training Point Types

| Point Type | Purpose | Typical Source |
| --- | --- | --- |
| Data points | Fit observed sensor readings | Real sensor logs (temperature, vibration, strain) |
| Collocation points | Enforce PDE residual = 0 | Randomly sampled in the domain interior, no ground truth needed |
| Boundary points | Enforce boundary conditions | Sampled on domain boundary ($x=0$, $x=L$) |
| Initial points | Enforce initial state | Sampled at $t=0$ |

### Common Applications in Predictive Maintenance

- **Thermal degradation modeling**: predicting hotspot temperatures in electrical motors or transformers using heat-diffusion PINNs constrained by real thermocouple readings.
- **Fatigue crack growth**: embedding Paris' law $\frac{da}{dN} = C(\Delta K)^m$ as the physics residual, where $a$ is crack length, $N$ is load cycles, and $C, m$ are material constants, to estimate remaining useful life of structural components.
- **Vibration-based bearing wear**: incorporating simplified Hertzian contact mechanics or beam-vibration PDEs alongside accelerometer data to detect early-stage spalling.
- **Battery degradation**: coupling electrochemical PDEs (e.g., simplified single-particle models) with voltage/current sensor data to estimate state-of-health.
- **Digital twins**: PINNs serve as fast surrogate solvers for physics simulations that would otherwise require expensive finite-element analysis (FEA) at inference time, enabling near real-time RUL updates.

### Advantages over Purely Data-Driven Models

- Requires substantially fewer labeled failure examples because physics constraints regularize the solution space.
- Produces predictions consistent with conservation laws (energy, mass, momentum), reducing physically implausible extrapolations.
- Can operate as a mesh-free surrogate for PDE solvers, avoiding the computational cost of traditional numerical methods (finite element/finite difference) at inference time.
- Naturally handles missing or irregularly sampled sensor data, since collocation points are independent of sensor placement.

### Limitations and Known Challenges

- **Training instability**: gradient magnitudes from $\mathcal{L}_{data}$ and $\mathcal{L}_{phys}$ can differ by orders of magnitude, causing one term to dominate. Adaptive loss weighting schemes (e.g., NTK-based weighting, gradient normalization) are active mitigation strategies. [Inference: the optimal weighting scheme is problem-dependent and typically requires empirical tuning or adaptive algorithms rather than a fixed universal formula.]
- **Stiff PDEs and multiscale physics**: PINNs often struggle to converge on problems with widely separated time or length scales (e.g., fast electrochemical reactions coupled with slow thermal drift) without specialized architectures (e.g., domain decomposition, Fourier feature embeddings).
- **Spectral bias**: standard MLPs tend to learn low-frequency components faster than high-frequency ones, which can cause slow convergence on solutions with sharp gradients. This has led to techniques like Fourier feature mappings and SIREN activations.
- **Unknown or uncertain physical parameters**: if material constants like thermal diffusivity $\alpha$ or Paris' law coefficients $C, m$ are not precisely known for a specific asset, they can be treated as trainable parameters in "inverse PINNs," jointly optimized alongside network weights — but this adds identifiability challenges.
- **Computational cost**: computing higher-order derivatives via automatic differentiation for every collocation point at every training step is more expensive than a standard supervised loss, which can slow training relative to conventional regression models. [Unverified: exact overhead varies significantly with network depth, PDE order, and framework implementation.]

### Illustrative Diagram: Loss Composition (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">PINN Loss Composition (svg_diagram)</text>
<rect x="20" y="60" width="140" height="60" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="90" y="85" font-size="12" text-anchor="middle" fill="#1e3a8a">Sensor Data</text>
<text x="90" y="102" font-size="12" text-anchor="middle" fill="#1e3a8a">Points</text>
<rect x="20" y="150" width="140" height="60" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="90" y="175" font-size="12" text-anchor="middle" fill="#14532d">Collocation</text>
<text x="90" y="192" font-size="12" text-anchor="middle" fill="#14532d">Points (PDE)</text>
<rect x="20" y="230" width="140" height="50" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="90" y="253" font-size="12" text-anchor="middle" fill="#78350f">Boundary/</text>
<text x="90" y="268" font-size="12" text-anchor="middle" fill="#78350f">Initial Points</text>
<rect x="250" y="120" width="140" height="70" rx="8" fill="#ede9fe" stroke="#7c3aed" />
<text x="320" y="150" font-size="12" text-anchor="middle" fill="#4c1d95">Weighted Sum</text>
<text x="320" y="168" font-size="12" text-anchor="middle" fill="#4c1d95">Total Loss L(θ)</text>
<rect x="470" y="120" width="140" height="70" rx="8" fill="#fee2e2" stroke="#dc2626" />
<text x="540" y="150" font-size="12" text-anchor="middle" fill="#7f1d1d">Backprop</text>
<text x="540" y="168" font-size="12" text-anchor="middle" fill="#7f1d1d">Update θ</text>
<line x1="160" y1="90" x2="250" y2="140" stroke="#666" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="160" y1="180" x2="250" y2="160" stroke="#666" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="160" y1="255" x2="250" y2="180" stroke="#666" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="390" y1="155" x2="470" y2="155" stroke="#666" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

### Best Practices

- Normalize spatial and temporal input coordinates to comparable scales (e.g., $[-1, 1]$ or $[0, 1]$) before feeding into the network to stabilize gradient computation.
- Use adaptive collocation point sampling (residual-based adaptive refinement) to concentrate points in regions of high residual error rather than uniform random sampling.
- Start with a simpler, well-posed version of the physics (e.g., linear PDE) before extending to full nonlinear governing equations, to validate the implementation.
- Monitor $\mathcal{L}_{data}$ and $\mathcal{L}_{phys}$ separately during training, not just the combined loss, to detect when one term is being neglected.
- Consider L-BFGS as a second-stage optimizer after Adam, since PINNs often benefit from L-BFGS's higher-precision convergence near the loss minimum. [Inference: this two-stage Adam-then-L-BFGS pattern is a commonly reported practice in PINN literature, though its benefit is problem-dependent.]

**Related Topics**

- Physics Informed Neural Networks for Inverse Problems (parameter estimation)
- Fourier Feature Embeddings and Spectral Bias Mitigation
- Domain Decomposition Methods for PINNs (XPINN, cPINN)
- Digital Twin Architectures for Predictive Maintenance
- Remaining Useful Life (RUL) Estimation with Hybrid Physics-ML Models
- Uncertainty Quantification in Physics Informed Networks (Bayesian PINNs)
- Neural Operators (DeepONet, Fourier Neural Operator) as PDE Surrogates
- Automatic Differentiation Internals in Deep Learning Frameworks