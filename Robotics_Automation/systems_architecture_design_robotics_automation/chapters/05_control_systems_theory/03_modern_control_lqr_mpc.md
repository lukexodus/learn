## Modern Control (LQR, MPC)


### Definition and Scope

Modern control refers to optimal and predictive control methods built on the state-space formulation, in which controller design is framed explicitly as an optimization problem rather than as frequency-domain loop shaping. The two dominant methods covered here — the Linear-Quadratic Regulator (LQR) and Model Predictive Control (MPC) — both compute control actions by minimizing a cost function over the system's predicted trajectory, but differ fundamentally in whether constraints are handled and whether the optimization is solved once (offline) or repeatedly (online, receding-horizon).

**Key Points**

- Both LQR and MPC require an explicit state-space (or equivalent) dynamic model of the plant, unlike PID
- LQR produces a fixed, closed-form optimal gain matrix computed once offline; MPC re-solves a constrained optimization problem at every control cycle
- MPC's defining advantage over LQR is native, explicit handling of input and state constraints (actuator limits, safety bounds) within the optimization itself

---

### 1. Linear Quadratic Regulator (LQR)

#### 1.1 Problem Formulation

Given the linear state-space system $\dot{x} = Ax + Bu$, LQR finds the state-feedback control law $u = -Kx$ that minimizes the infinite-horizon quadratic cost:

$$J = \int_0^\infty \left( x^T Q x + u^T R u \right) dt$$

where $Q$ (positive semi-definite) penalizes state deviation from the origin/equilibrium, and $R$ (positive definite) penalizes control effort. The relative magnitudes of $Q$ and $R$ directly encode the designer's trade-off between fast/tight state regulation and conservative/low control effort — this is the primary tuning mechanism in LQR design, analogous to but more systematic than manual PID gain tuning.

#### 1.2 Solution via the Algebraic Riccati Equation

The optimal gain is $K = R^{-1}B^T P$, where $P$ is the unique positive semi-definite solution to the continuous-time Algebraic Riccati Equation (ARE):

$$A^T P + PA - PBR^{-1}B^T P + Q = 0$$

This is solved numerically (standard linear algebra library routines) given $A, B, Q, R$ — the resulting $K$ is computed once, offline, and the same fixed gain matrix is applied at every timestep during operation (assuming the linear model remains valid).

#### 1.3 Guaranteed Stability Margins

A notable classical result: LQR-optimal full-state-feedback control guarantees, for the nominal linear system, an infinite gain margin and at least 60° phase margin at each control input — a robustness guarantee that does not automatically hold for arbitrarily-tuned pole-placement or PID designs. This guarantee is specific to the full-state-feedback LQR formulation and does not directly carry over once an observer is introduced in place of true state feedback (the LQG combination does not retain the same guaranteed margins without additional loop-transfer-recovery design effort). [Unverified: exact preserved margins under LQG depend on specific observer design and are not automatic]

#### 1.4 Q and R Tuning

- **Diagonal $Q, R$:** The most common starting point, penalizing each state/input independently; diagonal entries are often chosen via Bryson's rule — setting each diagonal entry to the inverse square of that state or input's maximum acceptable deviation, providing a principled starting point before iterative refinement.
- **Iterative Tuning:** In practice, $Q$ and $R$ are adjusted iteratively based on simulated or experimental closed-loop performance, since the mapping from $(Q, R)$ to resulting transient response, while systematic, is not always immediately intuitive for complex multi-state systems.

**Example**

For an inverted pendulum on a cart (state: cart position, cart velocity, pendulum angle, angular velocity), a designer sets a relatively large $Q$ entry for pendulum angle (heavily penalizing tilt, since falling over is catastrophic) and a comparatively smaller entry for cart position (since drifting slowly is acceptable), while $R$ penalizes the cart's driving force to avoid excessive actuator effort. Solving the Riccati equation for this $(A, B, Q, R)$ yields a single fixed gain matrix $K$ that, applied as $u = -Kx$, balances the pendulum with the specified trade-off between stabilization aggressiveness and control effort — without requiring the manual frequency-domain shaping that a comparable classical multi-loop PID design would need.

---

### 2. Model Predictive Control (MPC)

#### 2.1 Core Concept: Receding Horizon Optimization

At each control timestep, MPC solves a finite-horizon optimal control problem — predicting the system's trajectory forward over a horizon of $N$ steps given the current state, optimizing a sequence of future control inputs to minimize a cost function subject to constraints — but applies *only the first* computed control input, then re-solves the entire optimization at the next timestep with the newly measured (or estimated) state. This receding-horizon re-solving is MPC's defining structural feature, distinguishing it from LQR's single offline gain computation.

#### 2.2 Finite-Horizon Optimization Problem

$$\min_{u_0, \ldots, u_{N-1}} \sum_{k=0}^{N-1} \left( x_k^T Q x_k + u_k^T R u_k \right) + x_N^T Q_f x_N$$

subject to:

$$x_{k+1} = Ax_k + Bu_k, \qquad x_0 = x(t)$$



$$u_{min} \leq u_k \leq u_{max}, \qquad x_{min} \leq x_k \leq x_{max}$$

where $Q_f$ is a terminal cost weighting the predicted final state (often chosen as the LQR-optimal cost-to-go matrix $P$ to provide stability guarantees when the horizon is finite), and the explicit inequality constraints on $u_k$ and $x_k$ are the central feature distinguishing MPC from LQR.

#### 2.3 Constraint Handling

MPC's principal advantage over LQR is that hard input and state constraints — actuator saturation limits, joint angle limits, safety-critical state bounds, obstacle-avoidance region exclusions — are incorporated directly into the optimization problem itself, so the computed control sequence is guaranteed feasible with respect to these constraints (within the model's validity and the solver's convergence). LQR, in contrast, has no native constraint-handling mechanism; constraints must be handled through indirect means (e.g., very high $R$ penalties as a soft discouragement, or post-hoc saturation of the LQR output, neither of which is constraint-optimal in the way MPC's explicit formulation is).

#### 2.4 Linear vs. Nonlinear MPC

- **Linear MPC:** Uses a linear (or linearized) plant model, resulting in a convex quadratic program (QP) at each timestep — solvable reliably and efficiently with mature QP solvers, making linear MPC broadly deployable at real-time robotic control rates for moderately-sized problems.
- **Nonlinear MPC (NMPC):** Uses the true nonlinear plant dynamics directly within the optimization, typically solved via sequential quadratic programming (SQP) or interior-point methods, iteratively linearizing about the current predicted trajectory. Captures genuinely nonlinear dynamics more accurately than repeatedly linearizing about a single fixed operating point, at substantially higher computational cost — a major factor in real-time NMPC feasibility for fast robotic systems (legged robots, aggressive quadrotor maneuvers), where solver speed and horizon length must be carefully balanced against the available control loop rate.

#### 2.5 Stability Guarantees

Unlike LQR's guaranteed infinite-horizon optimality and margin properties, finite-horizon MPC does not automatically guarantee closed-loop stability — a poorly chosen horizon length or terminal cost can produce an unstable closed loop even though each individual finite-horizon optimization is solved exactly. Standard remedies include: choosing the terminal cost $Q_f$ as the LQR-optimal Riccati solution $P$ (effectively appending an infinite-horizon LQR "tail" to the finite predicted horizon), and/or imposing an explicit terminal state constraint (requiring the predicted trajectory to reach a known stabilizable terminal set). These techniques underlie the formal stability guarantees available for suitably designed MPC formulations. [Inference: the specific stability proof techniques and required conditions vary across the MPC formulation literature and should be verified against the specific formulation used]

**Key Points**

- MPC's receding-horizon re-optimization allows it to react to newly measured disturbances and re-plan around constraints at every control cycle, unlike LQR's fixed offline gain
- Real-time computational cost is MPC's principal practical limitation, particularly for nonlinear MPC on fast robotic systems, whereas LQR's fixed gain matrix is essentially free to evaluate online
- MPC stability is not automatic and requires deliberate horizon/terminal-cost/terminal-constraint design, in contrast to LQR's built-in infinite-horizon guarantees

---

### 3. Comparative Analysis: LQR vs. MPC

| Aspect | LQR | MPC |
| --- | --- | --- |
| Optimization timing | Solved once, offline | Re-solved every control cycle (online) |
| Constraint handling | None native (indirect only) | Native, explicit (hard constraints) |
| Computational cost online | Very low (fixed gain lookup) | Moderate-high (online optimization) |
| Stability guarantee | Built-in (infinite horizon) | Requires deliberate design (terminal cost/constraint) |
| Model type | Linear (or linearized) | Linear or nonlinear |
| Typical use case | Fast inner-loop stabilization (e.g., attitude control) | Constrained trajectory tracking, obstacle-aware planning |

---

### 4. MPC Receding Horizon Concept Diagram

```mermaid
flowchart TD
    A[Measure Current State x_t] --> B[Predict Trajectory over Horizon N]
    B --> C[Solve Constrained Optimization: min Cost s.t. dynamics + constraints]
    C --> D[Obtain Optimal Control Sequence u_0...u_N-1]
    D --> E[Apply ONLY u_0 to Plant]
    E --> F[Plant Evolves One Timestep]
    F --> A
    C -.->|Predicted future trajectory, discarded after this cycle| G[Not Applied - Replanned Next Cycle]
```

---

### 5. LQR Cost Trade-off and MPC Horizon Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<title>LQR Fixed Gain vs MPC Receding Horizon (svg_diagram)</title>
<rect x="10" y="10" width="680" height="300" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">LQR vs MPC: Computation Structure (svg_diagram)</text>

<text x="170" y="60" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">LQR</text>

<rect x="80" y="80" width="180" height="50" rx="6" fill="`#dceefb`" stroke="`#1f6f9f`" stroke-width="2" />

<text x="170" y="110" font-size="12" text-anchor="middle" font-family="sans-serif">Solve Riccati ONCE (offline)</text>

<line x1="170" y1="130" x2="170" y2="160" stroke="`#1f6f9f`" stroke-width="2" marker-end="url(#arrowM)" />

<rect x="80" y="165" width="180" height="50" rx="6" fill="`#dceefb`" stroke="`#1f6f9f`" stroke-width="2" />

<text x="170" y="195" font-size="12" text-anchor="middle" font-family="sans-serif">Apply u=-Kx every step (cheap)</text>

<text x="530" y="60" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">MPC</text>

<rect x="440" y="80" width="180" height="50" rx="6" fill="`#fde8e8`" stroke="`#d9534f`" stroke-width="2" />

<text x="530" y="110" font-size="12" text-anchor="middle" font-family="sans-serif">Predict + Optimize over horizon N</text>

<line x1="530" y1="130" x2="530" y2="160" stroke="`#d9534f`" stroke-width="2" marker-end="url(#arrowM)" />

<rect x="440" y="165" width="180" height="50" rx="6" fill="`#fde8e8`" stroke="`#d9534f`" stroke-width="2" />

<text x="530" y="187" font-size="12" text-anchor="middle" font-family="sans-serif">Apply u_0 only, discard rest,</text>

<text x="530" y="203" font-size="12" text-anchor="middle" font-family="sans-serif">re-solve next step</text>

<path d="M260,190 C320,240 380,240 440,190" fill="none" stroke="#999999" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arrowM)" />
<text x="350" y="255" font-size="11" text-anchor="middle" font-family="sans-serif">MPC repeats this entire cycle every timestep;</text>
<text x="350" y="270" font-size="11" text-anchor="middle" font-family="sans-serif">LQR repeats only the cheap bottom step</text>
</svg>

---

### 6. Practical Selection Guidance

- **Prefer LQR when:** the system is well-approximated as linear near an operating point, constraints are soft or rarely active, and minimal online computation is required (high control rates, limited embedded compute).
- **Prefer MPC when:** hard constraints (actuator limits, safety bounds, obstacle avoidance) are central to the control problem, the system operates across a wide enough range that a single linearization is inadequate (motivating nonlinear MPC), or the task inherently involves predictive/planning behavior (trajectory tracking with lookahead).
- **Hybrid Approaches:** It is common to use MPC for outer-loop trajectory/reference generation (where constraints and planning matter most, and slower re-solve rates are acceptable) combined with a fast inner-loop LQR or PID controller for high-rate stabilization around the MPC-generated reference — leveraging each method's relative strengths at the appropriate control loop timescale.

**Conclusion**

LQR and MPC both formalize controller design as explicit optimization over the state-space model, but occupy distinct positions in the trade-off between computational simplicity and constraint-handling capability: LQR provides a computationally free, provably robust fixed-gain controller with strong theoretical guarantees but no native constraint handling, while MPC's receding-horizon re-optimization directly incorporates hard constraints and can extend naturally to nonlinear dynamics at the cost of significant online computational demand and the need for deliberate stability-preserving design. In practice, many robotic control architectures combine both, using MPC where constraint-aware planning is essential and LQR (or PID) for fast, low-overhead inner-loop stabilization.

**Related Topics**

- Algebraic Riccati Equation solution methods and numerical implementation
- Linear-Quadratic-Gaussian (LQG) control combining LQR with Kalman filtering
- Nonlinear MPC solvers: sequential quadratic programming, interior-point methods
- Terminal cost and terminal constraint design for guaranteed MPC stability
- Explicit MPC and computational speedup techniques for embedded real-time control
- Whole-body MPC for legged robot locomotion
- Robust and tube-based MPC under model uncertainty
- Trajectory optimization methods (direct collocation, differential dynamic programming) as MPC-adjacent techniques