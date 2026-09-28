## MPC Fundamentals and Receding Horizon Concept


### Overview

Model Predictive Control (MPC) is an optimization-based control strategy that, at each sampling instant, uses an explicit dynamic model of the plant to predict future behavior over a finite horizon, solves an optimization problem to find the best sequence of future control actions, applies only the first control action from that sequence, and then repeats the entire process at the next sampling instant with updated measurements. This repeated re-solving is called the **receding horizon principle**, and it is the defining structural feature that distinguishes MPC from open-loop optimal control.

### Core Idea: The Receding Horizon Principle

Unlike classical feedback controllers (PID) that react to instantaneous error, or optimal control solved once offline (e.g., a fixed LQR gain), MPC re-plans at every timestep using the latest state measurement, which implicitly provides feedback and disturbance rejection even though each individual optimization is solved as if it were open-loop.

```mermaid
flowchart TD
    A[Measure current state x_k] --> B["Predict future outputs over horizon N using plant model"]
    B --> C["Solve optimization problem for control sequence u_k...u_k+N-1"]
    C --> D["Apply only first control action u_k to plant"]
    D --> E[Plant evolves one timestep]
    E --> F["Advance horizon: k = k+1"]
    F --> A
```

**Key Points:**

- Only the **first** element of the optimized control sequence is ever applied; the rest of the plan is discarded and recomputed.
- The horizon "recedes" forward by one step at each iteration — hence "receding horizon control" is used interchangeably with "model predictive control" in most literature.
- Re-solving at every step is what gives MPC its closed-loop, feedback-corrective character despite internally solving an open-loop problem each time.

### Mathematical Formulation

At time step $k$, given current state $x_k$, MPC solves:

$$\min_{u_k, u_{k+1}, \dots, u_{k+N-1}} \; \sum_{i=0}^{N-1} \ell(x_{k+i}, u_{k+i}) + V_f(x_{k+N})$$

subject to:

$$x_{k+i+1} = f(x_{k+i}, u_{k+i}), \quad i = 0,\dots,N-1$$



$$x_{k+i} \in \mathcal{X}, \quad u_{k+i} \in \mathcal{U}, \quad i = 0,\dots,N-1$$



$$x_{k+N} \in \mathcal{X}_f$$

where:

- $N$ is the **prediction horizon**
- $\ell(\cdot,\cdot)$ is the **stage cost** (typically penalizing state deviation and control effort)
- $V_f(\cdot)$ is a **terminal cost**, often used to approximate the cost-to-go beyond the horizon
- $\mathcal{X}, \mathcal{U}$ are state and input **constraint sets**
- $\mathcal{X}_f$ is a **terminal constraint set**, often used to enforce recursive feasibility and stability guarantees

A common quadratic stage cost for linear MPC is:

$$\ell(x,u) = (x - x_{ref})^T Q (x - x_{ref}) + u^T R u$$

with $Q \succeq 0$ and $R \succ 0$ weighting matrices.

### Why Constraints Matter: MPC's Defining Advantage

The single most important practical distinction between MPC and classical control methods like PID or LQR is **explicit, systematic constraint handling**. Actuator saturation, safety envelopes, and state limits are incorporated directly into the optimization problem rather than handled via ad hoc mechanisms (e.g., anti-windup in PID). This makes MPC particularly well suited to robotics and automation problems where hard physical limits (joint angle limits, torque limits, collision-avoidance zones) are safety-critical.

### Prediction Model Types

| Model Type | Formulation | Typical Use Case |
| --- | --- | --- |
| Linear MPC | $x_{k+1} = Ax_k + Bu_k$ | Well-behaved plants near an operating point; convex QP solvable in real time |
| Linear Time-Varying (LTV) MPC | $A_k, B_k$ updated per step via linearization | Trajectory tracking for mildly nonlinear systems (e.g., mobile robots) |
| Nonlinear MPC (NMPC) | $x_{k+1} = f(x_k,u_k)$, $f$ nonlinear | Manipulators, legged robots, aggressive vehicle maneuvers |
| Explicit MPC | Precomputed piecewise-affine control law | Fast embedded systems where online solve is infeasible |

### Horizon Selection

- **Prediction horizon $N$:** longer horizons generally improve performance and stability margins but increase computational cost roughly with polynomial or worse complexity depending on the solver; short horizons can lead to myopic, potentially unstable behavior.
- **Control horizon $N_u \leq N$:** in some formulations, the control input is held constant (or the optimization variables are reduced) after $N_u$ steps to reduce the number of decision variables, while predictions still run out to $N$.
- **Terminal ingredients ($V_f$, $\mathcal{X}_f$):** a well-designed terminal cost and terminal constraint set are the standard theoretical tools used to prove **recursive feasibility** (if the problem is feasible at step $k$, it remains feasible at step $k+1$) and **closed-loop stability** of the receding-horizon scheme, typically by ensuring $V_f$ upper-bounds the true infinite-horizon cost-to-go.

### Worked Example: Linear MPC for Double-Integrator Position Control

Plant (discretized double integrator, representing a simplified point-mass robot along one axis):

$$x_{k+1} = \begin{bmatrix}1 & \Delta t \\ 0 & 1\end{bmatrix} x_k + \begin{bmatrix}\Delta t^2/2 \\ \Delta t\end{bmatrix} u_k$$

where $x_k = [\text{position}, \text{velocity}]^T$ and $u_k$ is acceleration, constrained to $|u_k| \leq u_{max}$.

```python
import numpy as np
import cvxpy as cp

dt = 0.1
A = np.array([[1, dt], [0, 1]])
B = np.array([[0.5*dt**2], [dt]])

N = 15          # prediction horizon
Q = np.diag([10.0, 1.0])
R = np.array([[0.1]])
u_max = 2.0

x0 = np.array([5.0, 0.0])   # start 5m away from target, at rest
x_ref = np.array([0.0, 0.0])  # target: position 0, velocity 0

x = cp.Variable((2, N+1))
u = cp.Variable((1, N))

cost = 0
constraints = [x[:, 0] == x0]

for k in range(N):
    cost += cp.quad_form(x[:, k] - x_ref, Q) + cp.quad_form(u[:, k], R)
    constraints += [x[:, k+1] == A @ x[:, k] + B @ u[:, k]]
    constraints += [cp.abs(u[:, k]) <= u_max]

cost += cp.quad_form(x[:, N] - x_ref, Q)  # terminal cost

problem = cp.Problem(cp.Minimize(cost), constraints)
problem.solve()

u_apply = u.value[0, 0]   # only the FIRST control action is applied
print(f"Optimal first control action: {u_apply:.4f}")
```

**Output** [behavior may vary with solver, horizon length, and weighting]: the solver typically returns a control sequence that decelerates smoothly into the target, with `u_apply` being the acceleration command sent to the robot for this single timestep; the entire problem is re-solved from the new state at the next timestep, which is the receding-horizon loop in practice.

### Solver Considerations

- **Linear MPC with quadratic cost and linear constraints** reduces to a **Quadratic Program (QP)**, solvable in real time using solvers such as OSQP, qpOASES, or interior-point methods, and is the most common form deployed on embedded robotics hardware due to predictable solve times.
- **Nonlinear MPC** typically requires nonlinear programming (NLP) solvers such as IPOPT, or specialized real-time iteration schemes (e.g., the **Real-Time Iteration (RTI)** scheme used in frameworks such as ACADO and acados) that perform a single Newton-type step per control cycle rather than solving to full convergence, trading optimality for computational speed suitable for high control rates.
- **Warm-starting** the optimizer with the previous solution's shifted sequence is a standard technique to reduce solve time, since consecutive receding-horizon problems are typically very similar.

### Stability: A Note on Guarantees

**[Inference — standard result from MPC stability theory, not automatic in every implementation]** Nominal closed-loop stability of MPC is not automatic simply because an optimization is being solved online; it requires a properly designed terminal cost and/or terminal constraint set (or a sufficiently long horizon under certain conditions) to formally guarantee stability via Lyapunov-type arguments. Naively truncating the horizon without terminal ingredients can yield a controller that performs reasonably in simulation but lacks formal stability guarantees.

### MPC vs. Other Control Paradigms

| Property | PID | LQR | MPC |
| --- | --- | --- | --- |
| Explicit constraint handling | No (ad hoc, e.g. anti-windup) | No | Yes, native to formulation |
| Uses predictive model | No | Indirect (via Riccati solution) | Yes, explicit finite-horizon prediction |
| Recomputation | Continuous, reactive | Offline gain, fixed | Online, every timestep |
| Handles nonlinear dynamics | Poorly, without gain scheduling | Poorly (linear only) | Yes (NMPC), with higher computational cost |
| Computational cost | Very low | Low (offline computation) | Medium–high, real-time solve required |

### Robotics & Automation Applications

- **Autonomous vehicle trajectory tracking:** MPC naturally incorporates steering angle and acceleration limits, along with lane-boundary constraints, directly into the control law.
- **Legged robot locomotion:** short-horizon NMPC is widely used for real-time foothold and center-of-mass trajectory optimization subject to friction-cone and kinematic constraints.
- **Manipulator control with obstacle avoidance:** constraints on joint limits and Cartesian keep-out zones can be embedded directly into the MPC constraint set $\mathcal{X}$.
- **Process automation:** MPC originated largely in the chemical process industry, where multi-variable interacting loops with slow dynamics and hard operational constraints made it a natural fit; this remains one of MPC's most mature application domains.

### Practical Implementation Considerations

- **Model mismatch:** since MPC relies explicitly on a plant model, prediction accuracy directly affects control quality; robust MPC and stochastic MPC variants explicitly account for model uncertainty and disturbances.
- **Real-time feasibility:** the optimization must solve within one sampling period; this is often the binding practical constraint determining whether NMPC is viable for a given robot's control rate.
- **State estimation dependency:** MPC requires accurate state feedback at every step (often via an observer/Kalman filter), since the entire receding-horizon loop is built around re-planning from the current measured/estimated state.

### Related Topics

- Linear Quadratic Regulator (LQR) as a special case of unconstrained infinite-horizon MPC
- Nonlinear Model Predictive Control (NMPC) and Real-Time Iteration schemes
- Robust and Stochastic MPC
- Terminal Cost and Terminal Constraint Set Design for Stability
- Quadratic Programming (QP) Solvers for Embedded MPC
- State Estimation and Kalman Filtering as MPC prerequisites
- Explicit MPC for Fast Embedded Systems
- Model Reference Adaptive Control (comparison of adaptive vs. predictive paradigms)