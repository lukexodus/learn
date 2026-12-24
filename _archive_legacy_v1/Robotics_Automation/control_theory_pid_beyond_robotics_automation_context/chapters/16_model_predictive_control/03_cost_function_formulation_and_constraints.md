## Cost Function Formulation and Constraints

### Overview

The cost function (objective) and constraint set together define *what* a Model Predictive Control problem is optimizing at each receding-horizon solve — the prediction model defines the forecasting mechanism, but the cost and constraints determine what the controller considers "good" behavior and what behavior is physically or operationally forbidden. This reference assumes the receding-horizon loop and prediction model are already established, and focuses on how to formulate the stage cost, terminal cost, and constraint set that the optimizer solves at each step.

### General MPC Optimization Problem

$$\min_{u_0,\dots,u_{N-1}} \; \sum_{i=0}^{N-1} \ell(x_i, u_i) \;+\; V_f(x_N)$$

subject to:

$$x_{i+1} = f(x_i, u_i), \quad i=0,\dots,N-1$$



$$x_i \in \mathcal{X}, \quad u_i \in \mathcal{U}, \quad i=0,\dots,N-1$$



$$x_N \in \mathcal{X}_f$$

The cost function is composed of the **stage cost** $\ell(x,u)$ (penalizing deviation and effort at each step) and the **terminal cost** $V_f(x_N)$ (approximating the cost-to-go beyond the horizon). The constraints define $\mathcal{X}$ (state constraints), $\mathcal{U}$ (input constraints), and $\mathcal{X}_f$ (terminal constraint set).

### Stage Cost Formulation

#### Quadratic Tracking Cost (Most Common Form)

$$\ell(x_i, u_i) = (x_i - x_{ref,i})^T Q (x_i - x_{ref,i}) + (u_i - u_{ref,i})^T R (u_i - u_{ref,i})$$

- $Q \succeq 0$: state weighting matrix — penalizes deviation from the reference trajectory.
- $R \succ 0$: input weighting matrix — penalizes control effort; strict positive-definiteness is typically required to keep the optimization problem well-posed (avoiding unbounded or non-unique optimal inputs).
- $x_{ref,i}, u_{ref,i}$: reference (setpoint or trajectory) values at step $i$.

**Key Points:**

- Diagonal $Q$ and $R$ are the most common practical choice, where each diagonal entry weights an individual state or input channel independently; off-diagonal terms allow penalizing combinations of states (e.g., coupling position and velocity error) but are used less frequently in practice.
- The relative magnitude of $Q$ versus $R$ directly trades off tracking aggressiveness against control effort/smoothness — larger $Q$ relative to $R$ produces tighter tracking at the cost of more aggressive (and potentially saturating) control actions.

#### Input Rate (Move Suppression) Penalty

$$\ell(x_i,u_i) = (x_i-x_{ref})^TQ(x_i-x_{ref}) + \Delta u_i^T S \Delta u_i, \quad \Delta u_i = u_i - u_{i-1}$$

Penalizing the *change* in control input (rather than, or in addition to, its absolute magnitude) discourages abrupt control action changes between consecutive timesteps, which is particularly valuable for actuators sensitive to wear from rapid command changes (e.g., valve actuators in process control, or joint actuators in robotics).

#### Terminal Cost

$$V_f(x_N) = x_N^T P x_N$$

For linear systems with quadratic stage costs, $P$ is frequently chosen as the solution to the discrete-time algebraic Riccati equation associated with the infinite-horizon LQR problem for the same $(A,B,Q,R)$. This choice is standard because it makes the finite-horizon terminal cost an accurate upper bound on the true infinite-horizon cost-to-go, which is the mechanism most commonly used to establish formal closed-loop stability guarantees for the receding-horizon scheme.

#### Nonlinear / Economic Cost Formulations

Not all MPC applications use quadratic tracking costs. **Economic MPC** directly optimizes an economically or physically meaningful objective (e.g., energy consumption, production throughput, time-to-completion) rather than tracking a predefined reference trajectory:

$$\ell(x_i,u_i) = \text{energy}(u_i) \quad \text{or} \quad \ell(x_i,u_i) = -\text{throughput}(x_i,u_i)$$

**[Inference — economic MPC stability analysis is a more specialized and less standardized area than tracking MPC]** Economic MPC generally requires different theoretical tools for stability analysis (e.g., dissipativity-based conditions) than the standard tracking-cost case, since the cost is no longer guaranteed to be minimized at a fixed equilibrium point.

### Constraint Types

```mermaid
flowchart TD
    C[Constraints in MPC] --> C1["State Constraints: x in X"]
    C --> C2["Input Constraints: u in U"]
    C --> C3["Terminal Constraint: x_N in X_f"]
    C --> C4["Rate Constraints: delta_u bounds"]
    C --> C5["Soft Constraints: slack-penalized"]
    C1 --> C1a["Joint limits, position bounds, safety envelopes"]
    C2 --> C2a["Actuator saturation, torque/voltage limits"]
    C3 --> C3a["Invariant set ensuring recursive feasibility"]
    C4 --> C4a["Actuator slew-rate limits"]
    C5 --> C5a["Avoids infeasibility from disturbances/noise"]
```

#### Input Constraints

$$u_{min} \leq u_i \leq u_{max}, \quad i = 0,\dots,N-1$$

Represent hard physical actuator limits (maximum torque, maximum voltage, maximum velocity command). These are typically the simplest constraint type since they apply directly to decision variables without needing to be propagated through the dynamics.

#### State Constraints

$$x_{min} \leq x_i \leq x_{max}, \quad i=1,\dots,N$$

Represent safety envelopes, joint limits, or operational bounds (e.g., a robotic arm's joint angle range, a maximum allowable temperature in a process). Because $x_i$ depends on the predicted trajectory through the dynamics model, these constraints propagate through the entire prediction horizon and are more sensitive to model mismatch than input constraints.

#### Terminal Constraints

$$x_N \in \mathcal{X}_f$$

A terminal constraint set, often chosen as a **control-invariant set** around the target equilibrium, is a standard theoretical device used to guarantee **recursive feasibility** — meaning that if the optimization problem is feasible at step $k$, it remains feasible at step $k+1$ under the resulting closed-loop trajectory. Without a properly designed terminal set (or a sufficiently long horizon under specific conditions), recursive feasibility and stability are not automatically guaranteed.

#### Rate Constraints

$$\Delta u_{min} \leq u_i - u_{i-1} \leq \Delta u_{max}$$

Directly bound how quickly control inputs can change between consecutive timesteps, distinct from bounding the absolute input magnitude.

### Soft Constraints and Slack Variables

Hard state constraints can render the optimization problem **infeasible** if disturbances, model mismatch, or an overly aggressive reference push the predicted trajectory outside $\mathcal{X}$ with no feasible input sequence able to satisfy it. **Soft constraints** address this by introducing slack variables that allow limited constraint violation at a heavy cost penalty:

$$x_{min} - \epsilon_i \leq x_i \leq x_{max} + \epsilon_i, \qquad \epsilon_i \geq 0$$

with an added penalty term in the cost:

$$\ell(x_i,u_i) + \rho \, \epsilon_i^T \epsilon_i \quad \text{or} \quad \ell(x_i,u_i) + \rho \, \mathbf{1}^T\epsilon_i$$

where $\rho$ is chosen large enough that the optimizer only violates the constraint when strictly necessary for feasibility.

**Key Points:**

- Input constraints are typically kept hard (never softened), since actuator saturation limits are physically inviolable regardless of cost.
- State constraints are frequently softened in practice, especially for safety-adjacent bounds where infeasibility (the controller having no valid solution at all) is a worse outcome than a small, penalized, temporary violation.
- The slack penalty weight $\rho$ must be tuned carefully — too small and the optimizer routinely "cheats" by violating constraints; too large and the slack variables become effectively hard again, reintroducing infeasibility risk under the same disturbance conditions.

### Worked Example: Quadratic Cost with Soft State Constraints

Extending a double-integrator position control problem with a soft maximum-position constraint:

```python
import numpy as np
import cvxpy as cp

dt = 0.1
A = np.array([[1, dt], [0, 1]])
B = np.array([[0.5*dt**2], [dt]])

N = 15
Q = np.diag([10.0, 1.0])
R = np.array([[0.1]])
S = np.array([[0.5]])   # input rate penalty weight
rho = 1000.0            # slack penalty weight

u_max = 2.0
x_max_soft = 4.0        # soft position bound

x0 = np.array([5.0, 0.0])
x_ref = np.array([0.0, 0.0])

x = cp.Variable((2, N+1))
u = cp.Variable((1, N))
eps = cp.Variable(N+1, nonneg=True)   # slack for soft state constraint

cost = 0
constraints = [x[:, 0] == x0]

for k in range(N):
    cost += cp.quad_form(x[:, k] - x_ref, Q) + cp.quad_form(u[:, k], R)
    if k > 0:
        cost += cp.quad_form(u[:, k] - u[:, k-1], S)   # rate penalty
    constraints += [x[:, k+1] == A @ x[:, k] + B @ u[:, k]]
    constraints += [cp.abs(u[:, k]) <= u_max]           # hard input constraint

for k in range(N+1):
    cost += rho * cp.square(eps[k])
    constraints += [x[0, k] <= x_max_soft + eps[k]]      # soft position bound

cost += cp.quad_form(x[:, N] - x_ref, Q)   # terminal cost

problem = cp.Problem(cp.Minimize(cost), constraints)
problem.solve()

print(f"First control action: {u.value[0,0]:.4f}")
print(f"Max slack used: {np.max(eps.value):.4f}")
```

**Output** [behavior may vary with weight tuning and initial state]: under normal conditions where the trajectory stays within `x_max_soft`, the slack variables typically remain at or near zero; if the starting state or a disturbance pushes the trajectory toward the soft bound, small nonzero slack values appear rather than causing solver infeasibility, illustrating the practical robustness benefit of soft constraints over strictly hard ones.

### Weight Tuning Guidance

| Symptom | Likely Adjustment |
| --- | --- |
| Sluggish tracking, slow convergence to reference | Increase $Q$ relative to $R$ |
| Aggressive, jittery, or saturating control action | Increase $R$ relative to $Q$, or add/increase rate penalty $S$ |
| Frequent solver infeasibility | Soften relevant state constraints, or verify terminal set feasibility |
| Solver returns feasible but visibly constraint-hugging behavior | Reduce $\rho$ slightly to allow legitimate small violations, or inspect if hard constraints are too tight for reachable dynamics |
| Poor long-horizon behavior despite good short-term tracking | Reconsider terminal cost $V_f$/terminal set design rather than stage weights alone |

### Constraint Set Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340">
<text x="310" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Feasible Region and Terminal Set (svg_diagram)</text>
<rect x="60" y="60" width="500" height="240" fill="#f8fafc" stroke="#334155" stroke-width="1.5" />
<text x="80" y="80" font-size="11" fill="#1a1a1a">State constraint set X</text>
<polygon points="150,250 450,250 420,110 180,110" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="180" y="130" font-size="11" fill="#1a1a1a">Reachable predicted states</text>
<ellipse cx="310" cy="200" rx="60" ry="40" fill="#bbf7d0" stroke="#15803d" stroke-width="1.5" />
<text x="270" y="200" font-size="10" fill="#1a1a1a">Terminal set X_f</text>
<circle cx="310" cy="200" r="4" fill="#15803d" />
<text x="320" y="215" font-size="10" fill="#1a1a1a">equilibrium</text>
<path d="M 160 245 C 220 220, 260 210, 300 202" fill="none" stroke="#dc2626" stroke-width="2" marker-end="url(#arrow2)" />
<text x="140" y="260" font-size="10" fill="#1a1a1a">Predicted trajectory</text>
</svg>

### Robotics & Automation Application Notes

- **Manipulator control:** joint torque limits (input constraints) and joint angle limits (state constraints) are typically both hard, since violating either represents a genuine physical impossibility or damage risk; Cartesian keep-out zones for collision avoidance are often formulated as soft constraints when obstacle positions carry sensor uncertainty.
- **Autonomous vehicles:** lane-boundary constraints are frequently soft (allowing brief, penalized excursions under emergency maneuvers), while steering-angle and acceleration input limits remain hard.
- **Process automation:** rate constraints (move suppression) are especially important for valves and other mechanically wearing actuators, where minimizing $\Delta u$ directly extends equipment service life.

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Prediction Models for MPC
- Recursive Feasibility and Terminal Set Design
- Linear Quadratic Regulator (LQR) and the Discrete Algebraic Riccati Equation
- Quadratic Programming (QP) Solvers for Embedded MPC
- Robust and Stochastic MPC (handling constraint satisfaction under uncertainty)
- Economic Model Predictive Control
- Explicit MPC and Precomputed Control Laws