## Optimal Control: LQR and LQG

### Overview

Optimal control formulates controller design as a mathematical optimization problem, seeking gains (or control policies) that minimize a specified cost function rather than directly specifying pole locations as in the pole placement approach. The Linear Quadratic Regulator (LQR) is the foundational optimal control technique for linear systems with a quadratic cost, extended to the output-feedback case combined with state estimation as the Linear Quadratic Gaussian (LQG) framework — both widely applied in robotic joint and whole-body control where explicit tradeoffs between control effort and tracking performance must be balanced systematically.

### Linear Quadratic Regulator (LQR)

**Problem Formulation**

For the linear system $\dot{x} = Ax + Bu$, LQR seeks the feedback control law $u = -Kx$ minimizing the infinite-horizon quadratic cost:

$$J = \int_0^\infty (x^TQx + u^TRu)\,dt$$

**Key Points**

- $Q \succeq 0$ (positive semi-definite) penalizes state deviation from zero (or from a reference, in the tracking formulation) — larger $Q$ entries penalize corresponding state errors more heavily, driving faster convergence for those states
- $R \succ 0$ (positive definite) penalizes control effort — larger $R$ entries produce more conservative, lower-magnitude control action for the corresponding input, directly trading response speed against actuator effort/energy
- The optimal gain is $K = R^{-1}B^TP$, where $P$ solves the **algebraic Riccati equation**:

$$A^TP + PA - PBR^{-1}B^TP + Q = 0$$

- Unlike arbitrary pole placement (which can, in principle, request pole locations that may require excessive control effort or be poorly numerically conditioned), LQR guarantees the resulting closed-loop system is stable (given standard controllability/observability conditions) and represents the *optimal* tradeoff between state regulation and control effort for the chosen $Q, R$ weighting — though "optimal" here is specifically with respect to the chosen quadratic cost, not an inherently unique or universally "correct" performance criterion

### LQR Design as a Tuning Problem

**Key Points**

- While LQR removes the need to directly guess pole locations, it introduces a related design freedom: selecting $Q$ and $R$ weighting matrices, which is itself often an iterative, engineering-judgment-driven process rather than a fully prescriptive procedure
- **Bryson's rule** is a common heuristic starting point: set diagonal entries of $Q$ and $R$ inversely proportional to the square of the maximum acceptable deviation for each state/input, providing a normalized initial weighting before further iterative adjustment
- Increasing relative weighting on $Q$ (versus $R$) produces faster, more aggressive state convergence at the cost of higher control effort; increasing relative weighting on $R$ produces smoother, lower-effort control at the cost of slower convergence — this tradeoff is the central practical lever in LQR tuning, analogous in spirit to (but more systematically structured than) the aggressiveness/smoothness tradeoff in PID tuning

### LQR Cost Tradeoff Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.curve { fill: none; stroke-width: 2.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
\</style\>
<line class="axis" x1="60" y1="280" x2="650" y2="280" />
<line class="axis" x1="60" y1="30" x2="60" y2="280" />
<text class="label" x="655" y="285">control effort</text>
<text class="label" x="20" y="25">state error</text>
<path class="curve" stroke="#4a6fa5" d="M 80,50 C 150,60 250,100 400,180 S 600,260 630,270" />
<text class="label" x="350" y="130" fill="#4a6fa5">Achievable performance frontier</text>
<circle cx="200" cy="90" r="6" fill="#c62828" />
<text class="label" x="210" y="85">High Q/R: fast, costly</text>
<circle cx="480" cy="230" r="6" fill="#2e7d32" />
<text class="label" x="380" y="255">Low Q/R: slow, efficient</text>
</svg>

### Linear Quadratic Gaussian (LQG)

Extends LQR to the realistic case where the full state is not directly measurable and measurements/dynamics are corrupted by noise.

**Problem Formulation**

For the stochastic system:

$$\dot{x} = Ax + Bu + w, \quad y = Cx + v$$

where $w$ is process noise and $v$ is measurement noise (both typically modeled as zero-mean Gaussian white noise with known covariance matrices), LQG combines:

1. A **Kalman filter** (optimal state estimator under the Gaussian noise assumptions) producing state estimate $\hat{x}$
2. An **LQR controller** applied to the estimate: $u = -K\hat{x}$

**Key Points**

- **Separation principle**: as with pole placement plus observer design, the Kalman filter and LQR controller can be designed independently, and the combination remains optimal for the combined stochastic linear-quadratic problem — a notable theoretical result (not generally true for nonlinear systems) that significantly simplifies the design process
- The Kalman filter gain is computed by solving a second algebraic Riccati equation (dual to the LQR Riccati equation), using the process and measurement noise covariances in place of the $Q, R$ cost weighting matrices — a mathematical duality between optimal control and optimal estimation
- **Practical noise covariance tuning**: similar to LQR's $Q,R$ design freedom, the Kalman filter's noise covariance matrices are often not perfectly known a priori and are tuned (or estimated from sensor datasheets/empirical noise characterization) to achieve desired filter responsiveness versus noise-rejection tradeoffs

### LQG Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.est { fill: #fdeecd; stroke: #b8860b; stroke-width: 1.5; }
.ctrl { fill: #e6f4ea; stroke: #2e7d32; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
\</style\>
<rect class="node" x="480" y="30" width="160" height="50" />
<text class="label" x="560" y="60" text-anchor="middle">Plant (robot)</text>
<rect class="node" x="680" y="30" width="90" height="50" />
<text class="label" x="725" y="60" text-anchor="middle">y (noisy)</text>
<rect class="est" x="480" y="150" width="160" height="55" />
<text class="label" x="560" y="175" text-anchor="middle">Kalman Filter</text>
<text class="label" x="560" y="192" text-anchor="middle" font-size="10">Estimates x̂</text>
<rect class="ctrl" x="230" y="150" width="160" height="55" />
<text class="label" x="310" y="175" text-anchor="middle">LQR: u = -K·x̂</text>
<line x1="640" y1="55" x2="680" y2="55" stroke="#555" stroke-width="1.5" marker-end="url(#lg)" />
<line x1="725" y1="80" x2="725" y2="177" stroke="#555" stroke-width="1.5" />
<line x1="725" y1="177" x2="640" y2="177" stroke="#555" stroke-width="1.5" marker-end="url(#lg)" />
<line x1="480" y1="175" x2="390" y2="175" stroke="#555" stroke-width="1.5" marker-end="url(#lg)" />
<line x1="310" y1="150" x2="480" y2="60" stroke="#555" stroke-width="1.5" marker-end="url(#lg)" />
<text class="label" x="330" y="110">u</text>
</svg>

### LQR/LQG Design Flow

```mermaid
flowchart TD
    A[Obtain or linearize state-space model A, B, C] --> B[Select Q, R weighting matrices]
    B --> C[Solve algebraic Riccati equation for LQR gain K]
    C --> D{Full state directly measurable?}
    D -->|Yes| E[Implement u = -Kx directly, LQR complete]
    D -->|No| F[Specify process/measurement noise covariances]
    F --> G[Solve dual Riccati equation for Kalman filter gain L]
    G --> H[Implement Kalman filter to estimate x_hat from y, u]
    H --> I[Implement u = -K * x_hat]
    I --> J[LQG complete: validate combined performance]
    E --> K[Validate closed-loop performance, iterate Q/R if needed]
    J --> K
```

### Robustness Considerations

**Key Points**

- LQR possesses well-known guaranteed robustness margins (specifically, guaranteed gain margin and phase margin properties) for the *full-state-feedback* case — a theoretically attractive property distinguishing it from arbitrary pole placement, which offers no inherent robustness guarantee
- **LQG does not inherit these same guaranteed robustness margins** — combining an optimal estimator with an optimal (full-state) controller does not, in general, preserve the LQR-alone robustness guarantees, a historically significant and somewhat counter-intuitive result (sometimes summarized as "LQG has no guaranteed margins") that motivated subsequent research into robust control extensions (e.g., $H_\infty$ control, loop-transfer recovery techniques) addressing this gap
- [Inference] In practice, LQG-based controllers still commonly perform well on physical robotic systems despite the lack of formal guaranteed margins, though careful validation (simulation, gradual gain increase during commissioning, monitoring for unexpected sensitivity to model/noise-covariance mismatch) is generally advisable precisely because the formal guarantees do not automatically carry over from the LQR component alone

### Practical Considerations

- **Computational cost**: solving the algebraic Riccati equation is a one-time offline computation (given a linear/linearized model), making LQR/LQG runtime-cheap (simple matrix-vector multiplication for the control law) despite requiring more upfront mathematical machinery than PID design
- **Nonlinear extensions**: for robots operating across a wide range of configurations where linearization validity is limited, LQR is often applied in a **gain-scheduled** fashion (re-linearizing and re-solving the Riccati equation at multiple operating points, interpolating gains between them) or as the local stabilizing component within a broader nonlinear control/trajectory optimization framework (e.g., LQR-trees, iterative LQR/differential dynamic programming for trajectory optimization)
- **Tracking vs. regulation**: the formulations above describe *regulation* (driving state to zero/equilibrium); practical robot control more often requires *tracking* a time-varying reference trajectory, requiring a straightforward extension defining error states relative to the (possibly time-varying) reference and applying the same LQR/LQG machinery to the resulting error-state system

### Example

For a robot joint state-space model with $Q = \text{diag}(100, 1)$ (heavily penalizing position error, lightly penalizing velocity error) and $R = 0.1$ (moderate control effort penalty):

1. Solving the Riccati equation yields gain $K = [k_1, k_2]$ with the position-error gain $k_1$ substantially larger than would result from a more balanced $Q$, reflecting the heavier position-tracking weighting relative to control effort cost
2. If subsequent testing reveals excessive control effort/actuator strain, increasing $R$ (e.g., to $R=1$) and re-solving the Riccati equation directly yields a lower-effort, somewhat slower-converging gain — illustrating the direct, quantifiable tradeoff mechanism LQR provides compared to the more indirect gain adjustments in PID or pole placement tuning

### Conclusion

LQR and LQG provide a systematic, optimization-based alternative to both PID heuristic tuning and direct pole placement, explicitly formalizing the tradeoff between state-tracking performance and control effort via quadratic cost weighting, and extending cleanly to noisy, partially-observed systems via the Kalman filter and separation principle. While LQR alone offers strong guaranteed robustness properties, the combined LQG framework does not automatically inherit these guarantees, motivating careful practical validation and, in some applications, further robust-control extensions when guaranteed margins are operationally required.

### Related Topics

- State space representation and pole placement
- Kalman filtering and state estimation
- Robust control ($H_\infty$, guaranteed margins) extensions to LQG
- Gain scheduling for nonlinear/wide-operating-range systems
- Model predictive control as a constraint-aware optimal control alternative
- Iterative LQR and differential dynamic programming for trajectory optimization
- Computed-torque control (nonlinear model-based alternative)