## Derivative Free and Stochastic Optimization


### Overview

Derivative-free optimization (DFO), also called zeroth-order optimization or black-box optimization, solves

$$\min_{x \in \mathcal{X} \subseteq \mathbb{R}^d} f(x)$$

using only evaluations of $f(x)$, never gradients $\nabla f(x)$ or Hessians. Stochastic optimization handles objectives that are noisy or defined as expectations:

$$\min_{x} F(x) = \mathbb{E}_{\xi}\left[f(x, \xi)\right]$$

where $\xi$ is a random disturbance (sensor noise, stochastic simulator seed, terrain variation, human behavior, and so on). Most practical robotics and automation problems fall in the overlap: black-box *and* noisy.

**Why this matters in robotics and automation systems architecture**

- The objective is often a **hardware experiment or a non-differentiable simulation** (a robot walks for 10 seconds and the traveled distance is recorded).
- The objective may involve **discontinuities** (contact events, collisions, discrete mode switches, saturating actuators, state machines).
- The objective may be computed by **legacy or proprietary code** (a vendor physics engine, a PLC program, a CFD solver) that offers no autodiff.
- Each evaluation can be **expensive** (minutes of wall-clock time, wear on hardware) or **noisy** (the same parameters give different outcomes).
- The decision variables may be **mixed or structured** (continuous gains, integer counts, categorical choices, graph topology).

**Key Points**

- DFO trades per-iteration cost for generality: it needs more function evaluations than gradient methods, and the cost generally grows with dimension $d$.
- Noise changes the algorithm design: averaging, resampling, step-size decay, and statistical comparison become part of the optimizer.
- Parallelism is natural: many methods (evolution strategies, random search, population methods) evaluate candidates independently across simulators or robot fleets.
- Behavior (convergence speed, robustness) is problem dependent and varies with implementation and hyperparameters.

### Problem Formulation and Taxonomy

#### Black-Box Evaluation Model

An evaluation oracle returns $y = f(x) + \epsilon$, where $\epsilon$ is zero-mean noise (often assumed, but frequently violated in practice, for example by heteroscedastic or heavy-tailed noise). The optimizer chooses queries $x_1, x_2, \dots$ under a budget of $N$ evaluations.

#### Taxonomy

| Family | Representative Methods | Uses Model of $f$? | Handles Noise | Typical Dimension |
| --- | --- | --- | --- | --- |
| Simplex / direct search | Nelder-Mead, Hooke-Jeeves, pattern search, MADS | No | Poor to moderate | Low (under about 20) |
| Model-based trust region | Powell's COBYLA, BOBYQA, NEWUOA, DFO-TR | Local interpolation model | Poor (noise-free assumed) | Low to medium |
| Stochastic gradient estimators | Kiefer-Wolfowitz, SPSA, Gaussian smoothing | Implicit gradient estimate | Good | Medium to high |
| Evolutionary / population | CMA-ES, (mu, lambda)-ES, GA, differential evolution, PSO | Implicit distribution | Good | Low to medium (CMA-ES), high with simple ES |
| Random search / annealing | Pure random search, simulated annealing, cross-entropy method | No / sampling distribution | Moderate | Any (slow) |
| Global surrogate | Bayesian optimization (GP, TPE, random forest surrogates) | Global probabilistic model | Very good | Low (under about 20 to 50) |
| Sampling-based control | MPPI, CEM-MPC | Sampling distribution over trajectories | Good | Moderate (horizon times control dimension) |

```mermaid
flowchart TD
    A[Black-box objective f] --> B{Noisy evaluations?}
    B -- No --> C{Dimension d}
    B -- Yes --> D{Evaluation cost}
    C -- d small --> E[Nelder-Mead / BOBYQA / Pattern Search]
    C -- d large --> F[CMA-ES / Random Search]
    D -- Very expensive --> G[Bayesian Optimization]
    D -- Cheap, parallel --> H[SPSA / Evolution Strategies / CEM]
    D -- Online control loop --> I[MPPI / CEM-MPC]
    E --> J[Constraint handling and restarts]
    F --> J
    G --> J
    H --> J
    I --> J
```

### Deterministic Derivative-Free Methods

#### Nelder-Mead Simplex

Maintains a simplex of $d+1$ points in $\mathbb{R}^d$. At each iteration it ranks vertices by $f$ and applies reflection, expansion, contraction, or shrink operations on the worst vertex.

Standard coefficients: reflection $\alpha = 1$, expansion $\gamma = 2$, contraction $\rho = 0.5$, shrink $\sigma = 0.5$.

Reflected point, with centroid $\bar{x}$ of all vertices except the worst $x_{d+1}$:

$$x_r = \bar{x} + \alpha(\bar{x} - x_{d+1})$$

**Properties and caveats**

- Needs no derivatives and is simple to implement; commonly used for low-dimensional tuning.
- It has no general convergence guarantee for arbitrary smooth functions in more than one dimension (there are known counterexamples where it converges to a non-stationary point).
- It is sensitive to noise, because noisy ranking can distort the simplex. Use restarts or avoid it on noisy objectives.

**Example**: tuning PID gains with Nelder-Mead on a simulated step response.

```python
import numpy as np
from scipy.optimize import minimize

def simulate_step_response(kp, ki, kd, dt=0.001, T=5.0):
    """Toy second-order plant: x'' = -2*zeta*wn*x' - wn^2*x + wn^2*u."""
    wn, zeta = 4.0, 0.2
    x, v, integ, prev_err = 0.0, 0.0, 0.0, 1.0
    ise = 0.0
    for _ in range(int(T / dt)):
        err = 1.0 - x
        integ += err * dt
        deriv = (err - prev_err) / dt
        u = kp * err + ki * integ + kd * deriv
        a = -2 * zeta * wn * v - wn**2 * x + wn**2 * u
        v += a * dt
        x += v * dt
        prev_err = err
        ise += err**2 * dt
        if abs(x) > 1e3:           # divergence guard
            return 1e6
    return ise

def cost(theta):
    kp, ki, kd = np.abs(theta)     # simple positivity handling
    return simulate_step_response(kp, ki, kd)

res = minimize(cost, x0=[1.0, 0.1, 0.05], method="Nelder-Mead",
               options={"xatol": 1e-3, "fatol": 1e-4, "maxfev": 400})
print(res.x, res.fun, res.nfev)
```

**Output** (illustrative; actual values depend on plant and SciPy version): optimized gains $(K_p, K_i, K_d)$, the integral squared error (ISE), and the number of function evaluations.

#### Pattern Search and Mesh Adaptive Direct Search (MADS)

Pattern search polls a set of directions $\{d_1,\dots,d_m\}$ that positively span $\mathbb{R}^d$ at mesh size $\Delta_k$:

- If a poll point $x_k + \Delta_k d_i$ improves $f$, move there (and optionally expand $\Delta_k$).
- Otherwise shrink $\Delta_k$.

Under standard assumptions (smooth $f$, bounded level sets) the mesh size goes to zero and limit points are stationary. MADS generalizes this to nonsmooth and constrained problems with convergence results based on Clarke calculus. Pattern search is robust to modest discontinuities and is easy to parallelize (evaluate all poll points concurrently).

#### Model-Based Trust-Region Methods (COBYLA, BOBYQA, NEWUOA)

These build a local interpolation model (linear for COBYLA, quadratic for BOBYQA and NEWUOA) from recent function values, then minimize it within a trust region of radius $\Delta_k$:

$$\min_{s} m_k(x_k + s) \quad \text{s.t.} \quad \|s\| \le \Delta_k$$

The ratio of actual to predicted reduction updates $\Delta_k$:

$$\rho_k = \frac{f(x_k) - f(x_k + s_k)}{m_k(x_k) - m_k(x_k + s_k)}$$

They are typically very sample-efficient on smooth, low-noise, low-dimensional problems. COBYLA supports general inequality constraints; BOBYQA supports bound constraints.

```python
from scipy.optimize import minimize

res = minimize(cost, x0=[1.0, 0.1, 0.05], method="COBYLA",
               constraints=[{"type": "ineq", "fun": lambda t: t}],  # t >= 0
               options={"rhobeg": 0.5, "maxiter": 300})
```

### Stochastic Gradient Estimation from Function Values

#### Finite-Difference Stochastic Approximation (Kiefer-Wolfowitz)

The central difference estimate per coordinate:

$$\hat{g}_i(x) = \frac{y(x + c\,e_i) - y(x - c\,e_i)}{2c}$$

This needs $2d$ evaluations per gradient, which is costly in high dimension.

#### Simultaneous Perturbation Stochastic Approximation (SPSA)

SPSA perturbs **all** coordinates simultaneously using a random vector $\Delta_k$ with independent, symmetric, zero-mean entries (commonly Rademacher, $\pm 1$):

$$\hat{g}_k(\theta_k) = \frac{y(\theta_k + c_k \Delta_k) - y(\theta_k - c_k \Delta_k)}{2 c_k} \begin{bmatrix} \Delta_{k1}^{-1} \\ \vdots \\ \Delta_{kd}^{-1} \end{bmatrix}$$



$$\theta_{k+1} = \theta_k - a_k \hat{g}_k(\theta_k)$$

with gain sequences

$$a_k = \frac{a}{(k + 1 + A)^{\alpha}}, \qquad c_k = \frac{c}{(k+1)^{\gamma}}$$

Commonly recommended practical values from the SPSA literature are $\alpha = 0.602$ and $\gamma = 0.101$. Only **two** evaluations per iteration are required regardless of $d$, which makes SPSA attractive for high-dimensional noisy problems such as neural controller parameters or large calibration vectors.

**Key Points**

- The estimate is approximately unbiased for small $c_k$ (bias of order $c_k^2$ for smooth $f$).
- The perturbation distribution must have finite inverse moments, so uniform or Gaussian perturbations are not valid choices. Rademacher or segmented uniform are.
- Gain tuning matters: choose $a$ so that the initial step $a_0 |\hat{g}|$ moves parameters by a modest, physically safe amount; choose $c$ near the noise standard deviation of $y$ so the difference exceeds noise.

```python
import numpy as np

def spsa(f, theta0, iters=300, a=0.2, c=0.1, A=30, alpha=0.602, gamma=0.101,
         bounds=None, seed=0):
    rng = np.random.default_rng(seed)
    theta = np.asarray(theta0, dtype=float).copy()
    best_theta, best_val = theta.copy(), np.inf
    for k in range(iters):
        ak = a / (k + 1 + A) ** alpha
        ck = c / (k + 1) ** gamma
        delta = rng.choice([-1.0, 1.0], size=theta.shape)
        y_plus = f(theta + ck * delta)
        y_minus = f(theta - ck * delta)
        g_hat = (y_plus - y_minus) / (2.0 * ck * delta)
        theta = theta - ak * g_hat
        if bounds is not None:
            theta = np.clip(theta, bounds[0], bounds[1])
        # Track the best *estimated* point (noisy; re-evaluate before deployment)
        val = 0.5 * (y_plus + y_minus)
        if val < best_val:
            best_val, best_theta = val, theta.copy()
    return theta, best_theta

# Noisy quadratic test
rng_noise = np.random.default_rng(1)
f_noisy = lambda x: np.sum((x - 1.5) ** 2) + 0.05 * rng_noise.standard_normal()
theta, _ = spsa(f_noisy, np.zeros(50), iters=500)
print(np.round(theta[:5], 2))
```

#### Gaussian Smoothing and Evolution Strategies Gradient

Define the smoothed objective

$$f_\sigma(x) = \mathbb{E}_{\epsilon \sim \mathcal{N}(0, I)}\left[f(x + \sigma \epsilon)\right]$$

Its gradient has a function-value-only form:

$$\nabla f_\sigma(x) = \frac{1}{\sigma} \mathbb{E}_{\epsilon}\left[f(x + \sigma \epsilon)\,\epsilon\right]$$

A Monte Carlo estimator with antithetic (mirrored) sampling and $n$ pairs:

$$\hat{g} = \frac{1}{2 n \sigma} \sum_{i=1}^{n} \left(f(x + \sigma\epsilon_i) - f(x - \sigma\epsilon_i)\right)\epsilon_i$$

Smoothing also makes discontinuous objectives (contact-rich locomotion rewards, for example) amenable to gradient-style updates, at the cost of optimizing a blurred version of $f$.

```python
import numpy as np

def es_optimize(f, x0, sigma=0.1, lr=0.05, pairs=16, iters=200, seed=0):
    rng = np.random.default_rng(seed)
    x = np.asarray(x0, float).copy()
    for _ in range(iters):
        eps = rng.standard_normal((pairs, x.size))
        fp = np.array([f(x + sigma * e) for e in eps])   # parallelizable
        fm = np.array([f(x - sigma * e) for e in eps])   # parallelizable
        # Rank-based shaping improves robustness to outliers and reward scale
        both = np.concatenate([fp, fm])
        ranks = both.argsort().argsort() / (both.size - 1) - 0.5
        rp, rm = ranks[:pairs], ranks[pairs:]
        g = ((rp - rm)[:, None] * eps).sum(0) / (2 * pairs * sigma)
        x -= lr * g          # minimization: lower f gets lower rank
    return x
```

### Evolutionary and Population-Based Methods

#### Evolution Strategies and CMA-ES

An $(\mu/\mu_w, \lambda)$ evolution strategy samples $\lambda$ candidates from a multivariate Gaussian, selects the best $\mu$, and updates the distribution parameters.

$$x_k^{(i)} = m_k + \sigma_k\, y_i, \quad y_i \sim \mathcal{N}(0, C_k), \quad i = 1,\dots,\lambda$$



$$m_{k+1} = \sum_{i=1}^{\mu} w_i\, x_{k}^{(i:\lambda)}$$

where $x^{(i:\lambda)}$ is the $i$-th best candidate and $w_i$ are positive recombination weights. CMA-ES (Covariance Matrix Adaptation) additionally adapts the covariance $C_k$ using evolution paths and rank-$\mu$ updates, and adapts the global step size $\sigma_k$ via cumulative step-size adaptation. It is invariant to monotonic transformations of $f$ (rank-based selection) and to rotations of the search space for suitable initializations, which makes it a strong default for moderate-dimension black-box problems (roughly 5 to a few hundred variables; exact limits depend on budget).

```python
import cma  # pip install cma

def objective(theta):
    # theta: controller parameters; returns average cost over several rollouts
    return run_rollouts(theta, n=5)

es = cma.CMAEvolutionStrategy(x0=[0.0] * 12, sigma0=0.3,
                              inopts={"popsize": 16, "bounds": [-1, 1],
                                      "maxfevals": 4000})
while not es.stop():
    candidates = es.ask()
    costs = [objective(c) for c in candidates]   # evaluate in parallel in practice
    es.tell(candidates, costs)
es.result_pretty()
```

#### Genetic Algorithms and Differential Evolution

- **Genetic algorithms** encode solutions as genomes (bit strings, real vectors, trees) and apply selection, crossover, and mutation. They are useful for mixed discrete and continuous design spaces (for example, robot morphology, task allocation, layout design).
- **Differential evolution** forms mutants as $v_i = x_{r1} + F(x_{r2} - x_{r3})$, then applies crossover with probability $CR$ and greedy selection. It has few hyperparameters and works well on multimodal low-to-moderate dimension problems.

#### Particle Swarm Optimization (PSO)

Each particle has position $x_i$ and velocity $v_i$:

$$v_i \leftarrow w\,v_i + c_1 r_1 (p_i - x_i) + c_2 r_2 (g - x_i), \qquad x_i \leftarrow x_i + v_i$$

where $p_i$ is the particle's best position and $g$ is the swarm's best. It is simple and parallel but has weaker theoretical grounding and can stagnate prematurely; behavior is sensitive to parameters.

### Stochastic Search Heuristics

#### Simulated Annealing

Accept a proposed move $x'$ from $x$ with probability

$$P(\text{accept}) = \min\left(1, \exp\left(-\frac{f(x') - f(x)}{T_k}\right)\right)$$

with a cooling schedule $T_k$ (for example geometric, $T_k = T_0 \beta^k$). It can escape local minima and handles discrete spaces (scheduling, routing, layout). Logarithmic cooling has asymptotic convergence guarantees to a global optimum, but practical schedules are much faster and carry no such guarantee.

#### Cross-Entropy Method (CEM)

Maintain a parametric sampling distribution $p(x; v)$ (for example, Gaussian). Each iteration: sample $N$ points, keep the elite fraction (lowest $f$), refit $v$ to the elites by maximum likelihood, and optionally smooth the update $v \leftarrow (1-\beta) v + \beta v_{new}$. CEM is widely used for planning in robotics (CEM-based MPC) because it is simple, parallel, and robust.

#### Random Search

Pure random search and its refinements (adaptive random search, basic random search for policy parameters) are surprisingly competitive baselines for policy optimization on benchmark locomotion tasks; they should be included as baselines before adopting more complex machinery.

### Bayesian Optimization for Expensive Evaluations

Bayesian optimization (BO) builds a probabilistic surrogate (typically a Gaussian process, GP) of $f$ and selects the next query via an acquisition function that balances exploration and exploitation.

GP posterior at $x$ given data $\mathcal{D}$: mean $\mu(x)$ and standard deviation $\sigma(x)$.

For minimization with incumbent best $f^*$ and trade-off parameter $\xi \ge 0$, define $Z = \frac{f^* - \mu(x) - \xi}{\sigma(x)}$. Expected improvement:

$$\mathrm{EI}(x) = \left(f^* - \mu(x) - \xi\right)\Phi(Z) + \sigma(x)\,\phi(Z)$$

where $\Phi$ and $\phi$ are the standard normal CDF and PDF. Alternatives include the lower confidence bound $\mu(x) - \kappa\,\sigma(x)$, Thompson sampling, and knowledge gradient.

**Typical robotics use cases**: tuning gait parameters on a physical legged robot, calibrating a manipulator controller, tuning process parameters on a production line, where each trial may take minutes and only tens to hundreds of trials are affordable. Safe variants (for example, constraint-aware or safety-aware acquisition functions) restrict queries to parameters predicted to satisfy safety constraints with high probability.

**Limitations**: GP scaling is cubic in the number of observations $n$ without approximations; standard BO degrades above a few tens of dimensions unless structure is exploited (trust-region BO, additive kernels, low-dimensional embeddings).

```python
# Using scikit-optimize style API (library availability and API may vary by version)
from skopt import gp_minimize
from skopt.space import Real

space = [Real(0.1, 10.0, name="kp", prior="log-uniform"),
         Real(0.0, 5.0, name="ki"),
         Real(0.0, 1.0, name="kd")]

def hw_cost(params):
    kp, ki, kd = params
    return run_robot_trial(kp, ki, kd)   # returns scalar, averaged over a few repeats

res = gp_minimize(hw_cost, space, n_calls=40, n_initial_points=8,
                  acq_func="EI", noise="gaussian", random_state=0)
print(res.x, res.fun)
```

### Sampling-Based Optimal Control: MPPI

Model Predictive Path Integral (MPPI) control is a stochastic, derivative-free trajectory optimizer used in real-time robot control. With nominal control sequence $U = (u_0,\dots,u_{H-1})$, sample $K$ noise sequences $\delta u^{k}$, roll out the dynamics, and compute trajectory costs $S_k$. The update is

$$w_k = \exp\left(-\frac{1}{\lambda}\left(S_k - \min_j S_j\right)\right), \qquad U \leftarrow U + \frac{\sum_k w_k\, \delta u^{k}}{\sum_k w_k}$$

where $\lambda$ is a temperature. Because only forward rollouts are needed, MPPI works with non-differentiable dynamics and costs (collision indicators, contact models) and parallelizes well on GPUs.

```python
import numpy as np

def mppi_step(x0, U, dynamics, cost_fn, K=512, lam=1.0, sigma=0.5, rng=None):
    rng = rng or np.random.default_rng()
    H, nu = U.shape
    noise = rng.normal(0.0, sigma, size=(K, H, nu))
    S = np.zeros(K)
    for k in range(K):                       # vectorize or run on GPU in practice
        x = x0.copy()
        for t in range(H):
            u = U[t] + noise[k, t]
            x = dynamics(x, u)
            S[k] += cost_fn(x, u)
    w = np.exp(-(S - S.min()) / lam)
    w /= w.sum()
    U = U + np.tensordot(w, noise, axes=1)
    u_apply, U = U[0], np.roll(U, -1, axis=0)   # shift for warm start
    U[-1] = U[-2]
    return u_apply, U
```

### Handling Noise

| Technique | Description | Trade-off |
| --- | --- | --- |
| Resampling / averaging | Evaluate each candidate $r$ times; noise variance falls as $\sigma^2 / r$ | Multiplies cost |
| Adaptive resampling (racing) | Stop evaluating a candidate once statistically dominated (for example, via confidence intervals) | More bookkeeping |
| Common random numbers (CRN) | Use the same random seeds/scenarios when comparing candidates | Strongly reduces variance of differences; may overfit to the seeds |
| Rank-based or utility shaping | Replace $f$ by ranks | Robust to outliers; discards magnitude information |
| Decaying step sizes | Stochastic approximation gain conditions $\sum a_k = \infty$, $\sum a_k^2 < \infty$ | Slow late-stage progress |
| Surrogate noise modeling | GP with noise term (heteroscedastic variants available) | Model misspecification risk |
| Final re-evaluation | Re-test the selected solution with many repeats before deployment | Extra evaluations |

**Winner's curse**: the best *observed* value in a noisy search is biased optimistic. Always re-evaluate the final candidates independently.

### Constraint Handling

- **Bounds**: clipping, reflection, or reparameterization (for example, $\theta = \theta_{min} + (\theta_{max} - \theta_{min})\,\text{sigmoid}(z)$, log-transform for positive gains).
- **Penalty methods**: $f_{pen}(x) = f(x) + \mu \sum_j \max(0, g_j(x))^2$. Simple, but $\mu$ needs tuning.
- **Augmented Lagrangian** and **filter methods**: more principled for COBYLA-style and pattern-search solvers.
- **Extreme barrier**: return $+\infty$ (or a large value) for infeasible points; used with MADS.
- **Safety-critical hardware tuning**: reject unsafe candidates *before* execution via a simulator, a verified controller envelope, or a safety layer; never rely on the optimizer to learn safety by failing on real hardware.

### Method Selection Guidance

| Situation | Suggested Starting Point |
| --- | --- |
| 2 to 10 parameters, smooth, deterministic simulator | BOBYQA / Nelder-Mead with restarts |
| 2 to 10 parameters, noisy, evaluations costly | Bayesian optimization |
| 10 to 200 parameters, noisy, cheap parallel simulation | CMA-ES |
| 1,000+ parameters (neural policies), parallel rollouts | Evolution strategies with antithetic sampling, or SPSA |
| Discrete or combinatorial structure | Simulated annealing, genetic algorithm, local search |
| Real-time control with non-smooth cost | MPPI or CEM-MPC |
| Non-smooth with constraints | MADS (for example, NOMAD) |

[Inference] These recommendations reflect common practice; the best method on a specific problem depends on noise level, budget, landscape, and implementation quality, and should be validated with benchmarks.

### Systems Architecture for Optimization Pipelines

A robust black-box optimization system separates the **optimizer**, the **evaluation workers**, and the **experiment store**.

```mermaid
flowchart LR
    subgraph Optimizer
        O1[Ask: propose candidates]
        O2[Tell: update state]
    end
    subgraph Scheduler
        S1[Job queue]
        S2[Retry and timeout policy]
    end
    subgraph Workers
        W1[Simulator instance 1..N]
        W2[Hardware test bench]
    end
    subgraph Store
        D1[(Trial database)]
        D2[(Artifacts and logs)]
    end
    O1 --> S1
    S1 --> W1
    S1 --> W2
    W1 --> D1
    W2 --> D1
    W1 --> D2
    D1 --> O2
    O2 --> O1
    S2 --> S1
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" role="img">
<title>Ask-Tell Optimization Loop (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Ask-Tell Optimization Loop (svg_diagram)</text>
<rect x="30" y="80" width="140" height="60" rx="8" fill="#e8f1ff" stroke="#333" />
<text x="100" y="106" text-anchor="middle" font-family="sans-serif" font-size="13">Optimizer</text>
<text x="100" y="124" text-anchor="middle" font-family="sans-serif" font-size="11">CMA-ES / SPSA / BO</text>
<rect x="250" y="80" width="140" height="60" rx="8" fill="#fff4e0" stroke="#333" />
<text x="320" y="106" text-anchor="middle" font-family="sans-serif" font-size="13">Evaluator</text>
<text x="320" y="124" text-anchor="middle" font-family="sans-serif" font-size="11">Sim or robot rollout</text>
<rect x="470" y="80" width="140" height="60" rx="8" fill="#e9f7ea" stroke="#333" />
<text x="540" y="106" text-anchor="middle" font-family="sans-serif" font-size="13">Trial Store</text>
<text x="540" y="124" text-anchor="middle" font-family="sans-serif" font-size="11">params, cost, seeds</text>
<line x1="170" y1="100" x2="248" y2="100" stroke="#333" marker-end="url(#arrow)" />
<text x="209" y="94" text-anchor="middle" font-family="sans-serif" font-size="11">candidates x</text>
<line x1="390" y1="100" x2="468" y2="100" stroke="#333" marker-end="url(#arrow)" />
<text x="429" y="94" text-anchor="middle" font-family="sans-serif" font-size="11">cost y</text>
<path d="M540,140 L540,185 L100,185 L100,142" fill="none" stroke="#333" marker-end="url(#arrow)" />
<text x="320" y="202" text-anchor="middle" font-family="sans-serif" font-size="11">tell(x, y): update distribution / surrogate / iterate</text>
</svg>

**Design Patterns**

- **Ask-tell interface**: decouple proposal from evaluation so the optimizer never blocks on workers (supported by CMA-ES, many BO libraries, and Nevergrad/Optuna-style APIs).
- **Asynchronous evaluation**: for BO use constant-liar or batch acquisition; for ES tolerate stragglers by updating with the first $m$ of $n$ results (accepting some bias).
- **Reproducibility**: log parameters, seeds, software and simulator versions, and hardware identifiers for every trial.
- **Fidelity ladders (multi-fidelity)**: screen candidates in a fast, low-fidelity simulator, promote survivors to high-fidelity simulation, then to hardware. Methods such as successive halving and multi-fidelity BO formalize this.
- **Failure-aware evaluation**: wrap evaluators with timeouts, divergence detection, and a defined penalty value for crashed or unsafe trials so failures do not poison the optimizer state.
- **Sim-to-real gap**: optimized parameters can exploit simulator inaccuracies. Use domain randomization within the objective, evaluate on held-out scenarios, and validate on hardware before deployment.

### Practical Applications in Robotics and Automation

- **Controller tuning**: PID, LQR weights, impedance parameters, and feedforward terms.
- **Locomotion gait optimization**: stride frequency, foot clearance, and phase offsets for legged robots, using BO or CMA-ES on hardware or simulation.
- **System identification and calibration**: fitting dynamics parameters, friction, and camera-robot extrinsics by minimizing prediction error with non-differentiable simulators.
- **Policy search**: evolution strategies and random search for neural or linear policies.
- **Motion planning with sampling**: CEM and MPPI for manipulation and mobile navigation with non-smooth costs.
- **Process and production tuning**: setpoints for welding, dispensing, or injection molding where the process model is unknown.
- **Design optimization**: gripper geometry, link lengths, sensor placement, and workcell layout via evolutionary or BO methods.
- **Scheduling and allocation**: multi-robot task assignment and warehouse layout via simulated annealing or genetic algorithms.

### Complexity and Convergence Considerations

- **Query complexity** of zeroth-order methods generally grows polynomially with the dimension $d$ relative to first-order methods, because gradient information must be inferred statistically; SPSA's two-evaluation gradient estimate has higher variance than a true gradient, so it often needs more iterations to compensate.
- **Stochastic approximation conditions**: with step sizes satisfying $\sum_k a_k = \infty$ and $\sum_k a_k^2 < \infty$, plus standard smoothness and noise assumptions, SPSA and Kiefer-Wolfowitz converge almost surely to a stationary point; the precise conditions are in the stochastic approximation literature.
- **Global convergence**: evolutionary methods and simulated annealing offer global exploration, but finite-budget performance is typically established empirically rather than by theory.
- **Local vs. global**: most DFO methods find local optima; multi-start strategies (for example, restarts with increasing population in IPOP-CMA-ES) improve coverage of multimodal landscapes.

### Common Pitfalls

- Treating a single noisy evaluation as ground truth (winner's curse).
- Poorly scaled parameters; always normalize variables to comparable ranges (for example, $[0, 1]$ or standardized log scale).
- Setting the SPSA perturbation $c$ below the noise floor, so gradient estimates are noise-dominated.
- Using Nelder-Mead on high-dimensional or noisy objectives.
- Overfitting to a fixed set of simulator seeds or scenarios.
- Ignoring safety limits during hardware trials.
- Comparing algorithms without equal evaluation budgets, repeated runs, and statistical tests.
- Not including a random-search baseline.

### Benchmarking and Validation

1. Fix an evaluation budget (number of function calls, not iterations) shared by all methods.
2. Run multiple independent seeds (commonly 10 to 30) and report median and interquartile range of the best-found value versus evaluations.
3. Use **data profiles** or **performance profiles** to compare across problem sets.
4. Validate final solutions on a held-out set of conditions, then on hardware.
5. Record wall-clock time as well as evaluation count, since parallelism changes the practical ranking.

### Common Libraries and Tools

| Tool | Purpose |
| --- | --- |
| SciPy (`scipy.optimize`) | Nelder-Mead, Powell, COBYLA, differential evolution, dual annealing |
| `cma` | CMA-ES reference implementation |
| Nevergrad | Wide collection of derivative-free optimizers with an ask-tell API |
| Optuna | Hyperparameter and black-box optimization (TPE, CMA-ES samplers) |
| BoTorch / GPyTorch | Research-grade Bayesian optimization on PyTorch |
| scikit-optimize, Ax | Bayesian optimization frameworks |
| NOMAD | MADS implementation for constrained black-box problems |
| PRIMA (BOBYQA, COBYLA, etc.) | Modern reimplementation of Powell's methods |

[Unverified] Library APIs and maintenance status change over time; consult current documentation before adopting a tool.

**Conclusion**

Derivative-free and stochastic optimization provides the toolkit for tuning and designing robotic and automated systems when gradients are unavailable, unreliable, or meaningless. Direct-search and model-based trust-region methods suit small smooth problems; SPSA and evolution strategies scale to many parameters under noise; CMA-ES is a strong general-purpose default; Bayesian optimization is the choice when each evaluation is expensive; and MPPI/CEM bring the same ideas into real-time control. A sound architecture separates optimizer, scheduler, evaluators, and trial storage, handles noise explicitly, enforces safety constraints outside the optimizer, and validates results beyond the search budget.

**Related Topics**

- Gradient-based and quasi-Newton optimization (for comparison and hybrid use)
- Stochastic gradient descent and variance reduction
- Multi-objective optimization and Pareto front search (NSGA-II, MOEA/D)
- Safe Bayesian optimization and constrained black-box optimization
- Multi-fidelity optimization and successive halving
- Trajectory optimization and model predictive control
- Reinforcement learning policy search and evolutionary RL
- Domain randomization and sim-to-real transfer
- Surrogate modeling and Gaussian processes
- Distributed and asynchronous optimization infrastructure