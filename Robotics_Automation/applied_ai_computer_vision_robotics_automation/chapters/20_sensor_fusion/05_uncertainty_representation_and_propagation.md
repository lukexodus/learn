## Uncertainty Representation and Propagation


### Overview

Every estimator covered across probabilistic robotics fundamentals, SLAM back-ends, and multi sensor fusion architectures depends on a consistent way to represent uncertainty and propagate it through nonlinear functions — sensor models, motion models, coordinate transforms, and fusion updates. This topic consolidates that mathematical foundation: how uncertainty is parameterized, how it moves through nonlinear transformations, and how correctly (or incorrectly) propagated uncertainty determines whether a fusion system is statistically consistent — a property with direct practical consequences for filter and optimizer behavior across all of SLAM, VIO/LIO, and general sensor fusion.

### Uncertainty Representations

#### Parametric (Gaussian) Representation

The dominant representation in robotics: a distribution characterized fully by mean $\hat{x}$ and covariance $\Sigma$:

$$p(x) = \mathcal{N}(\hat{x}, \Sigma)$$

Compact, closed under linear transformation, and computationally efficient — the foundation of Kalman filters, EKF/UKF, and Gaussian-based SLAM/VIO back-ends. Its core limitation is the inability to represent multimodal beliefs (ambiguous data association, symmetric environments) or heavy-tailed/non-Gaussian error distributions.

#### Information Form

The dual parameterization using information matrix $\Omega = \Sigma^{-1}$ and information vector $\xi = \Omega \hat{x}$, as introduced under probabilistic robotics fundamentals. Measurement updates become additive in this form, which is computationally convenient for multi-sensor fusion (each independent measurement simply adds its information contribution) and underlies the sparse factor-graph representation used throughout graph based SLAM and multi-sensor factor graphs.

#### Non-Parametric / Sample-Based Representation

Particle-based representations (as in particle filter SLAM) represent arbitrary distributions via weighted samples, capable of representing multimodality and non-Gaussian shapes at the cost of requiring sample count scaling with dimensionality.

#### Manifold-Valued Uncertainty (Lie Groups)

Robot poses live on manifolds ($SO(3)$ for rotation, $SE(3)$ for full rigid-body pose) rather than flat Euclidean space, where naive vector-space Gaussian representations break down (e.g., a Gaussian over Euler angles suffers gimbal lock and non-uniqueness; a Gaussian directly over quaternion components doesn't respect the unit-norm constraint). Standard practice represents uncertainty in the **tangent space** at the mean: $x = \hat{x} \exp(\delta\xi)$, where $\delta\xi \in \mathbb{R}^n$ is a small perturbation in the tangent space (Lie algebra) treated as Gaussian, and $\exp$ maps it back onto the manifold via the exponential map. This "Gaussian on the tangent space" formulation correctly respects the manifold's geometric structure and is standard in modern SLAM/VIO libraries (GTSAM, Ceres with manifold parameterizations) for representing pose uncertainty.

### Propagating Uncertainty Through Nonlinear Functions

Given $y = f(x)$ with $x \sim \mathcal{N}(\hat{x}, \Sigma_x)$, the exact distribution of $y$ generally has no closed form for nonlinear $f$. Robotics estimators use one of several approximation strategies:

#### Linearization (First-Order / Jacobian-Based)

Approximates $f$ via first-order Taylor expansion around $\hat{x}$:

$$y \approx f(\hat{x}) + J \, \delta x, \quad \Sigma_y \approx J \, \Sigma_x \, J^T$$

where $J = \partial f / \partial x$ is the Jacobian evaluated at $\hat{x}$. This is the mechanism underlying EKF prediction/correction steps and Gauss-Newton/Levenberg-Marquardt optimization in graph-based SLAM. Its accuracy degrades with the degree of nonlinearity and the magnitude of uncertainty relative to the function's curvature — a single linearization point can be a poor approximation if $\Sigma_x$ is large or $f$ is highly curved over the relevant region, directly connecting to the EKF linearization-error pitfalls noted under probabilistic robotics fundamentals and graph based SLAM.

#### Unscented Transform (Sigma-Point Propagation)

Rather than linearizing $f$, the unscented transform deterministically selects a small set of "sigma points" from the input distribution (chosen to exactly capture the mean and covariance), passes each through the true nonlinear function $f$ directly (no linearization), and reconstructs the output mean/covariance from the transformed points:

$$\chi_i = \hat{x} \pm \left(\sqrt{(n+\lambda)\Sigma_x}\right)_i, \quad y_i = f(\chi_i), \quad \hat{y} = \sum_i w_i y_i$$

This underlies the UKF and generally achieves second-order (or better) accuracy in the propagated mean without requiring explicit Jacobian computation, at a modest computational overhead (evaluating $f$ at $2n+1$ sigma points instead of once).

#### Monte Carlo Propagation

Draws many samples from the input distribution, passes each through the exact nonlinear $f$, and empirically estimates the output distribution's moments (or full shape, for non-Gaussian representations) from the transformed samples — exact in the limit of infinite samples, used in particle filters and Monte Carlo-based uncertainty analysis, at higher computational cost than parametric propagation methods.

### Filter/Estimator Consistency

A filter or estimator is **consistent** if its reported uncertainty (covariance) accurately reflects its actual estimation error — informally, the filter "knows what it doesn't know." Consistency can be assessed via the **Normalized Estimation Error Squared (NEES)**:

$$\epsilon = (x - \hat{x})^T \Sigma^{-1} (x - \hat{x})$$

which should follow a chi-squared distribution with degrees of freedom equal to the state dimension, for a consistent filter, when the true state $x$ is known (e.g., in simulation with ground truth).

**Inconsistency failure modes**:

- **Overconfidence** (covariance too small relative to actual error): a common consequence of repeated linearization error accumulation in EKF-based systems — each linearization introduces a small approximation error, and because the filter treats its own linearized prediction as exact, these errors compound without the covariance appropriately inflating to reflect growing uncertainty. This is the mechanistic root of the EKF/EKF-SLAM overconfidence pitfalls noted in earlier topics.
- **Underconfidence** (covariance too large): generally safer than overconfidence (leads to overly conservative behavior rather than trusting wrong estimates) but degrades performance — e.g., overly wide chance-constraint margins in motion planning under uncertainty, or unnecessarily slow convergence in a fusion filter that distrusts good measurements.

### Practical Implications Across the SLAM/Fusion Stack

- **EKF-SLAM and EKF-based VIO**: consistency is a well-documented practical challenge; techniques like the First-Estimates Jacobian (FEJ) method fix the linearization point used for Jacobian computation across multiple updates (rather than re-linearizing at each new estimate), specifically to avoid introducing spurious observability that causes overconfidence in certain EKF-SLAM/VIO state dimensions (notably, incorrectly making global yaw appear observable when it should remain unobservable). [Inference — the specific magnitude of the resulting inconsistency and FEJ's correction is implementation- and trajectory-dependent]
- **Graph-based/optimization approaches**: re-linearize at every iteration around the current best estimate (rather than committing to one linearization point sequentially, as a filter does), generally giving better consistency for a given amount of computation, which is part of the broader motivation for graph based SLAM over EKF-SLAM.
- **Chance-constrained planning**: motion planning under uncertainty directly consumes propagated covariance to size obstacle-avoidance margins; an inconsistent (overconfident) upstream estimator directly undermines the safety guarantee chance-constrained planning is meant to provide, illustrating how uncertainty-propagation quality has consequences beyond the estimator itself.

### Comparative Table

| Propagation Method | Accuracy | Computational Cost | Requires Jacobians | Typical Use |
| --- | --- | --- | --- | --- |
| Linearization (first-order) | First-order accurate | Low | Yes | EKF, Gauss-Newton/LM optimization |
| Unscented transform | Second-order+ accurate | Moderate | No | UKF |
| Monte Carlo | Exact (asymptotically) | High | No | Particle filters, offline analysis |
| Manifold tangent-space Gaussian | First-order accurate on manifold | Low-moderate | Yes (manifold Jacobians) | Modern pose-graph/factor-graph systems |

### Illustration: Uncertainty Propagation Through a Nonlinear Function (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.box { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.dist { fill: #9c4221; opacity: 0.3; }
.arrow { stroke: #4a5568; stroke-width: 2; marker-end: url(#ahC); fill: none; }
\</style\>
<text x="220" y="20" class="title">Uncertainty Propagation Through f(x) (svg_diagram)</text>

<text x="60" y="60" class="txt">Input: x ~ N(x̂, Σx)</text>

<ellipse cx="120" cy="140" rx="60" ry="35" class="dist" />

<text x="90" y="145" class="txt">Σx</text>

<rect x="380" y="110" width="160" height="60" class="box" />
<text x="400" y="140" class="txt">Nonlinear f(x)</text>
<text x="400" y="157" class="txt">(motion/sensor model)</text>

<text x="660" y="60" class="txt">Output: y ≈ f(x̂), Σy</text>

<ellipse cx="740" cy="140" rx="90" ry="30" class="dist" />

<text x="700" y="145" class="txt">Σy = J Σx Jᵀ</text>

<path d="M180 140 H380" class="arrow" />
<path d="M540 140 H650" class="arrow" />

<text x="60" y="230" class="txt">Linearization: single Jacobian J at x̂ — fast, first-order accurate</text>

<text x="60" y="250" class="txt">Unscented: 2n+1 sigma points through true f — no Jacobian, higher accuracy</text>

<text x="60" y="270" class="txt">Monte Carlo: many samples through true f — exact asymptotically, highest cost</text>

</svg>

### Mermaid Diagram: Uncertainty Propagation Method Selection

```mermaid
flowchart TD
    A[Need to propagate uncertainty through f-x-] --> B{Function significantly nonlinear over the relevant uncertainty range?}
    B -->|No, mildly nonlinear| C[Linearization - Jacobian-based]
    B -->|Yes, moderately nonlinear| D{Jacobian computation costly or unavailable?}
    D -->|Yes| E[Unscented transform]
    D -->|No| F{Real-time constraint tight?}
    F -->|Yes| C
    F -->|No| E
    B -->|Yes, highly nonlinear or multimodal| G[Monte Carlo propagation]
    A --> H{State lives on a manifold - SO3/SE3?}
    H -->|Yes| I[Tangent-space Gaussian with manifold Jacobians]
    H -->|No| J[Standard Euclidean-space propagation]
    A --> K{Consistency verified against ground truth - NEES?}
    K -->|Overconfident| L[Consider FEJ or re-linearization strategy]
    K -->|Consistent/underconfident| M[Current propagation approach acceptable]
```

### Practical Example: Diagnosing Filter Inconsistency via NEES

**Scenario**: An EKF-based VIO system is evaluated in simulation (with known ground truth) over a repeated trajectory to assess estimator health.

1. **Collect estimates**: at each timestep, record the filter's state estimate $\hat{x}_t$, covariance $\Sigma_t$, and the (simulation-known) ground-truth state $x_t$.
2. **Compute NEES**: calculate $\epsilon_t = (x_t - \hat{x}_t)^T \Sigma_t^{-1} (x_t - \hat{x}_t)$ at each timestep.
3. **Compare against theoretical distribution**: for a consistent filter with state dimension $n$, $\epsilon_t$ should average to approximately $n$ (the chi-squared distribution's mean) across many independent trials/timesteps.
4. **Diagnose**: if the average NEES is substantially greater than $n$, the filter is overconfident (true error consistently exceeds what the reported covariance would predict) — a red flag prompting investigation of linearization strategy (e.g., adopting FEJ), noise parameter tuning, or reconsidering filter-based versus optimization-based estimation (per graph based SLAM's better re-linearization behavior).
5. **Action**: if overconfidence is confirmed and traced to repeated re-linearization at slightly-wrong estimates, switching to a fixed-linearization-point approach (FEJ) or transitioning to a sliding-window optimization-based estimator (which re-linearizes consistently each iteration) are standard corrective strategies.

### Common Pitfalls

- **Treating linearized covariance as exact**: EKF/graph-based systems propagate covariance under the first-order linearization assumption; when the true underlying distribution is significantly non-Gaussian or the function highly nonlinear over the relevant uncertainty scale, the reported covariance can silently diverge from actual error without any explicit failure signal — this is a root cause connecting many specific pitfalls already noted across EKF-SLAM, VIO initialization, and chance-constrained planning topics. [Inference — the practical magnitude of this divergence depends heavily on the specific nonlinearity and uncertainty scale involved]
- **Ignoring manifold structure**: applying naive Euclidean-space Gaussian assumptions directly to rotation/pose representations (e.g., raw quaternion component averaging) without respecting manifold constraints introduces systematic errors and potential constraint violations (non-unit quaternions), motivating the tangent-space formulation as standard practice.
- **Conflating consistency with accuracy**: a filter can be accurate (small actual error) while still being inconsistent (poorly calibrated covariance) or vice versa (large error but honestly reported large covariance); these are distinct properties, and downstream systems relying on covariance (e.g., chance-constrained planners) specifically require consistency, not merely low average error.
- **NEES evaluation requiring ground truth**: NEES-based consistency diagnosis requires known ground truth, generally available only in simulation or controlled testbed environments, not in typical field deployment — limiting when and how thoroughly consistency can be directly verified in practice.

### Related Topics

- Probabilistic robotics fundamentals (the Bayes filter and EKF/UKF/particle filter foundations)
- Graph based SLAM and pose graph optimization (re-linearization and manifold-aware optimization)
- Motion planning under uncertainty (chance-constrained planning's direct dependence on propagated covariance)
- Multi sensor fusion architectures and visual inertial fusion systems (where propagated uncertainty determines fusion weighting)
- Lie group and manifold optimization techniques (SO(3)/SE(3) parameterizations)
- Filter consistency and observability analysis (FEJ, observability-constrained EKF variants)