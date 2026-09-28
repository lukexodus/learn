## Prediction Models for MPC

### Overview

The prediction model is the mathematical description of plant dynamics that Model Predictive Control uses internally to forecast future states over the prediction horizon before solving its optimization problem. Model Predictive Control is defined by this repeated predict-then-optimize-then-apply-first-step cycle, refreshed at every sampling instant; this reference assumes that receding-horizon structure and focuses specifically on the modeling choices that feed the prediction step. The choice of prediction model fundamentally determines the resulting optimization problem's complexity (convex QP vs. nonlinear NLP), the achievable control rate, and the fidelity of the controller's forecasts.

### Role of the Prediction Model in the MPC Loop

```mermaid
flowchart TD
    A[Current state x_k] --> B["Prediction Model f(x,u)"]
    B --> C["Predicted trajectory x_k+1 ... x_k+N"]
    C --> D["Optimizer evaluates cost over predicted trajectory"]
    D --> E["Optimal input sequence found"]
    E --> F["Apply first input u_k"]
    F --> G["Plant evolves, new x_k+1 measured"]
    G --> A
```

**Key Points:**

- The prediction model is used purely for forecasting inside the optimizer; the actual plant evolves according to its true (generally different) dynamics.
- Model-plant mismatch is a normal and expected condition in MPC, not a special failure case — this is precisely why the receding-horizon re-solve at every step exists, functioning as implicit feedback correction against prediction errors.
- The heavier and more accurate the model, the more computational burden per solve — this tradeoff drives most model-selection decisions in practice.

### Categories of Prediction Models

#### 1. Linear Time-Invariant (LTI) Models

$$x_{k+1} = Ax_k + Bu_k, \qquad y_k = Cx_k$$

Obtained via first-principles linearization about an operating point, or via system identification (e.g., subspace identification, ARX/ARMAX estimation).

**Key Points:**

- Produces a convex Quadratic Program (QP) when paired with quadratic costs and linear constraints — solvable in real time with predictable worst-case solve times, making this the dominant choice for embedded and high-rate control loops.
- Accuracy degrades as the plant moves away from the linearization point; acceptable for regulation problems near a setpoint but often poor for large-excursion maneuvers.

#### 2. Linear Time-Varying (LTV) Models

$$x_{k+1} = A_k x_k + B_k u_k$$

The matrices $A_k, B_k$ are recomputed at each prediction step, typically by linearizing the nonlinear dynamics along a nominal or previously-optimized reference trajectory (successive linearization).

**Key Points:**

- Retains the computational advantages of a QP solve at each timestep while capturing more of the nonlinear behavior than a single fixed linearization.
- Common in trajectory-tracking robotics applications (e.g., ground vehicles, quadrotors following a planned path) where the operating trajectory is known in advance or updated iteratively.
- Accuracy depends heavily on how close the linearization trajectory is to the actual closed-loop trajectory; large deviations reintroduce the same mismatch problems as static LTI models.

#### 3. Nonlinear Models

$$x_{k+1} = f(x_k, u_k)$$

Used directly in Nonlinear MPC (NMPC), where $f$ may derive from first-principles physics (e.g., rigid-body dynamics, robot kinematics) or from a learned function approximator.

**Key Points:**

- Captures the true system behavior most faithfully, particularly important for systems with significant nonlinearities: manipulators at high speed/torque, legged robots, aggressive vehicle dynamics near friction limits.
- Requires nonlinear programming solvers (IPOPT, or real-time iteration schemes as in acados/ACADO), which are more computationally expensive and generally offer weaker real-time guarantees than QP solvers.
- The resulting optimization problem is generally non-convex, so solutions found are typically local optima, and solver initialization/warm-starting materially affects both convergence and solve time.

#### 4. Discrete-Time vs. Continuous-Time Formulation

Physical plants are usually modeled first in continuous time,

$$\dot{x} = f(x,u)$$

then discretized for use in a digital MPC controller via:

- **Forward Euler:** $x_{k+1} = x_k + \Delta t \, f(x_k, u_k)$ — simple, but can be numerically unstable for larger $\Delta t$ or stiff dynamics.
- **Exact/zero-order-hold discretization:** for LTI systems, $A_d = e^{A\Delta t}$, $B_d = A^{-1}(A_d - I)B$ — exact for piecewise-constant inputs held over each sample interval, standard for linear MPC.
- **Runge-Kutta (RK4) integration:** commonly used within NMPC solvers for nonlinear dynamics, offering a good accuracy/cost tradeoff for the horizon-length integration required at each solve.

### Model Sources

| Source | Description | Typical Fit |
| --- | --- | --- |
| First-principles physics | Derived from Newton-Euler/Lagrangian mechanics, circuit equations, etc. | Manipulators, vehicles, well-understood mechanical/electrical systems |
| System identification | Fit from input-output data (subspace methods, ARX/ARMAX, prediction error methods) | Plants with unknown or hard-to-derive dynamics; process control |
| Data-driven / learned models | Neural networks, Gaussian Processes, or other regression models trained on collected trajectories | Highly nonlinear or hard-to-model effects (e.g., friction, contact dynamics, aerodynamic drag) |
| Hybrid (physics + learned residual) | First-principles nominal model augmented with a learned correction term for unmodeled dynamics | Increasingly common in robotics research to combine model fidelity with data-driven correction |

**[Inference — reflects general practice trends in robotics MPC literature, not a fixed universal rule]** Learned and hybrid prediction models have grown in prevalence particularly for contact-rich or aerodynamically complex robotic systems where first-principles models are difficult to derive accurately, though first-principles and system-identification models remain the default starting point for most industrial and academic MPC deployments due to their interpretability and easier stability analysis.

### Worked Example: LTV Model via Successive Linearization

Consider a unicycle-model mobile robot with nonlinear kinematics:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \omega$$

with state $[x,y,\theta]^T$ and inputs $[v,\omega]^T$ (linear and angular velocity).

Linearizing about a nominal trajectory point $(\bar{x},\bar{y},\bar{\theta},\bar{v},\bar{\omega})$ gives the time-varying Jacobians:

$$A_k = \begin{bmatrix} 1 & 0 & -\bar{v}\sin\bar{\theta}\,\Delta t \\ 0 & 1 & \bar{v}\cos\bar{\theta}\,\Delta t \\ 0 & 0 & 1 \end{bmatrix}, \qquad B_k = \begin{bmatrix} \cos\bar{\theta}\,\Delta t & 0 \\ \sin\bar{\theta}\,\Delta t & 0 \\ 0 & \Delta t \end{bmatrix}$$

```python
import numpy as np

def linearize_unicycle(theta_bar, v_bar, dt):
    A = np.array([
        [1, 0, -v_bar * np.sin(theta_bar) * dt],
        [0, 1,  v_bar * np.cos(theta_bar) * dt],
        [0, 0, 1]
    ])
    B = np.array([
        [np.cos(theta_bar) * dt, 0],
        [np.sin(theta_bar) * dt, 0],
        [0, dt]
    ])
    return A, B

dt = 0.1
N = 10
# Nominal trajectory (e.g., from previous MPC solve or a reference path)
theta_nom = np.linspace(0, 0.5, N)
v_nom = np.full(N, 1.0)

A_list, B_list = [], []
for k in range(N):
    A_k, B_k = linearize_unicycle(theta_nom[k], v_nom[k], dt)
    A_list.append(A_k)
    B_list.append(B_k)

# A_list, B_list now feed a time-varying QP formulation for the MPC solve
```

**Output** [behavior may vary with how the nominal trajectory is chosen and re-linearization frequency]: `A_list` and `B_list` provide a per-step linear approximation of the unicycle dynamics along the nominal path; the predicted trajectory from this LTV model typically tracks the true nonlinear trajectory closely when the actual path stays near the nominal one, with accuracy degrading as the deviation grows.

### Model Complexity vs. Solve Time Tradeoff

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Model Fidelity vs. Computational Cost (svg_diagram)</text>
<line x1="70" y1="270" x2="600" y2="270" stroke="#1a1a1a" stroke-width="1.5" />
<line x1="70" y1="270" x2="70" y2="50" stroke="#1a1a1a" stroke-width="1.5" />
<text x="335" y="300" font-size="12" text-anchor="middle" fill="#1a1a1a">Model Fidelity / Nonlinearity Captured</text>
<text x="30" y="160" font-size="12" text-anchor="middle" fill="#1a1a1a" transform="rotate(-90 30 160)">Solve Time per Step</text>
<path d="M 90 260 Q 300 230, 450 150 T 580 60" fill="none" stroke="#1e40af" stroke-width="2.5" />
<circle cx="130" cy="250" r="6" fill="#0284c7" />
<text x="140" y="245" font-size="11" fill="#1a1a1a">LTI</text>
<circle cx="300" cy="210" r="6" fill="#16a34a" />
<text x="310" y="205" font-size="11" fill="#1a1a1a">LTV</text>
<circle cx="480" cy="120" r="6" fill="#ca8a04" />
<text x="490" y="115" font-size="11" fill="#1a1a1a">NMPC (RTI)</text>
<circle cx="560" cy="70" r="6" fill="#dc2626" />
<text x="480" y="65" font-size="11" fill="#1a1a1a">Full NMPC (IPOPT)</text>
</svg>

### Practical Selection Guidance

| Requirement | Suggested Model Type |
| --- | --- |
| High control rate (>1 kHz), embedded hardware | LTI, precomputed/explicit MPC |
| Trajectory tracking with known reference path | LTV via successive linearization |
| Aggressive maneuvers, large operating envelope | Nonlinear model (NMPC) |
| Poorly characterized dynamics (friction, contact) | System-identified or learned model, possibly hybrid |
| Safety-critical systems requiring formal guarantees | LTI or LTV with well-characterized bounded model uncertainty (favors robust MPC analysis) |

### Model Uncertainty and Robust/Stochastic Extensions

Because the prediction model rarely matches the true plant exactly, MPC variants exist specifically to account for this mismatch:

- **Robust MPC:** optimizes against worst-case model uncertainty or disturbance within a bounded set, guaranteeing constraint satisfaction under all admissible realizations.
- **Stochastic MPC:** treats model uncertainty or disturbances probabilistically, often enforcing constraints only up to a specified probability (chance constraints) rather than in the worst case, generally yielding less conservative behavior than robust MPC.
- **Tube MPC:** maintains a nominal prediction model plus a bounded "tube" around it within which the true trajectory is guaranteed to remain, given bounded disturbances.

[Inference — these are standard extensions documented across the MPC robustness literature; the specific choice among them involves a conservatism-vs-performance tradeoff that depends on the application's disturbance characteristics.]

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Nonlinear MPC and Real-Time Iteration Schemes
- System Identification Methods (ARX, ARMAX, Subspace Methods)
- Linearization and Jacobian Computation for Nonlinear Systems
- Robust MPC and Tube-Based MPC
- Stochastic MPC and Chance Constraints
- Learned/Data-Driven Dynamics Models in Control
- Discretization Methods (Zero-Order Hold, Runge-Kutta Integration)