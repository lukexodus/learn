## Implementing MPC for an Autonomous Vehicle

### Problem Definition

Model Predictive Control (MPC) is well-suited to autonomous vehicle trajectory tracking and path following because it explicitly handles actuator constraints (steering angle limits, acceleration/deceleration limits), can incorporate a preview of the intended path, and naturally accommodates multi-input, multi-output coupled dynamics (longitudinal and lateral motion) within a single optimization-based control law — in contrast to the PID and LQR approaches used in the preceding case studies, which do not natively enforce hard input/state constraints.

### MPC Core Concept

**Key Points**

- At each control-loop timestep, MPC solves a finite-horizon optimal control problem: given the current state, it predicts the system's future behavior over a horizon of $N$ steps for a candidate sequence of control inputs, selects the input sequence minimizing a cost function (tracking error, control effort, or both), applies only the first input in that sequence, then re-solves the entire optimization at the next timestep with updated state feedback — a receding-horizon strategy.
- This receding-horizon re-optimization at every step is what distinguishes MPC from open-loop optimal control: even though a full sequence is computed, only the immediate next action is used, and continuous re-planning against updated measurements provides feedback-driven robustness to model mismatch and disturbances.

```mermaid
flowchart LR
    A[Current State Measurement] --> B[Predict Future States over Horizon N]
    B --> C[Optimize Control Sequence Minimizing Cost + Constraints]
    C --> D[Apply First Control Input Only]
    D --> E[Vehicle Executes Command]
    E -->|Updated State| A
```

### Vehicle Model: Kinematic Bicycle Model

A widely used simplified vehicle model for MPC-based path tracking, particularly at low-to-moderate speeds where tire slip dynamics are less dominant, is the kinematic bicycle model:

$$\dot{x} = v\cos(\psi), \quad \dot{y} = v\sin(\psi), \quad \dot{\psi} = \frac{v}{L}\tan(\delta), \quad \dot{v} = a$$

where $(x, y)$ is vehicle position, $\psi$ is heading angle, $v$ is speed, $L$ is wheelbase length, $\delta$ is steering angle (control input), and $a$ is longitudinal acceleration (control input).

**Key Points**

- The kinematic bicycle model neglects tire slip angle and lateral force dynamics, making it adequate for lower-speed, lower-lateral-acceleration scenarios but increasingly inaccurate at higher speeds or aggressive maneuvering, where a **dynamic bicycle model** (incorporating tire slip angles and cornering stiffness) is typically substituted instead. [Inference: the specific speed/acceleration threshold at which the kinematic model becomes inadequate is vehicle- and tire-dependent.]
- This is a nonlinear model (due to the $\cos$, $\sin$, and $\tan$ terms), meaning direct application requires either nonlinear MPC (solving a nonconvex optimization at each step) or linearization around a reference trajectory at each timestep to obtain a locally valid linear time-varying (LTV) model amenable to efficient convex quadratic programming.

### Linearization for Linear Time-Varying MPC

A common practical approach linearizes the kinematic bicycle model around the current reference trajectory point at each control step, yielding a discrete-time linear state-space model:

$$x_{k+1} = A_k x_k + B_k u_k$$

which changes at each timestep as the reference point moves, hence "linear time-varying" (LTV) MPC — this substantially reduces computational cost compared to solving the full nonlinear optimization at every step, at the cost of some accuracy loss from the linearization approximation, particularly during sharp turns or rapid reference-trajectory curvature changes.

### Cost Function Formulation

$$J = \sum_{k=0}^{N-1} \left[ (x_k - x_{ref,k})^T Q (x_k - x_{ref,k}) + u_k^T R u_k \right] + (x_N - x_{ref,N})^T Q_f (x_N - x_{ref,N})$$

subject to:

$$x_{k+1} = A_k x_k + B_k u_k, \quad u_{min} \le u_k \le u_max, \quad x_{min} \le x_k \le x_{max}$$

**Key Points**

- $Q$ penalizes deviation from the reference trajectory (position, heading, speed tracking error) at each predicted step, $R$ penalizes control effort (discouraging aggressive steering/acceleration commands), and $Q_f$ is a terminal cost weighting the final predicted state, often set higher than $Q$ to encourage the predicted trajectory to converge toward the reference by the horizon's end.
- Explicit input constraints ($u_{min}, u_{max}$, i.e., maximum steering angle and acceleration/braking limits) and, optionally, state constraints (e.g., staying within lane boundaries, expressed as bounds on lateral position) are enforced directly within the optimization — a capability not natively available in the PID or LQR formulations used in earlier case studies in this chapter.

### Example Implementation Structure (Python, using CVXPY for the QP)

```python
import numpy as np
import cvxpy as cp

def solve_mpc(x0, A_list, B_list, x_ref, N, Q, R, Qf, u_min, u_max):
    nx = x0.shape[0]
    nu = B_list[0].shape[1]

    x = cp.Variable((N+1, nx))
    u = cp.Variable((N, nu))

    cost = 0
    constraints = [x[0] == x0]

    for k in range(N):
        cost += cp.quad_form(x[k] - x_ref[k], Q) + cp.quad_form(u[k], R)
        constraints += [x[k+1] == A_list[k] @ x[k] + B_list[k] @ u[k]]
        constraints += [u[k] >= u_min, u[k] <= u_max]

    cost += cp.quad_form(x[N] - x_ref[N], Qf)

    problem = cp.Problem(cp.Minimize(cost), constraints)
    problem.solve(solver=cp.OSQP)

    return u.value[0]  # Apply only the first control input (receding horizon)
```

**Key Points**

- This formulation is a Quadratic Program (QP) — a convex optimization problem — made possible by the linear (or linearized) dynamics and quadratic cost, allowing use of efficient, real-time-capable QP solvers (OSQP, qpOASES, HPIPM) rather than general nonlinear optimization, which is significantly more computationally expensive and less predictable in solve time.
- Real-time feasibility (the QP must solve within the control loop's sample period, connecting directly to the real-time scheduling requirements discussed in Real-Time Operating Systems for Control) is a primary practical concern in MPC deployment; solver choice, horizon length $N$, and problem sparsity structure all directly affect achievable solve time.

### Reference Trajectory Generation

**Key Points**

- MPC requires a reference trajectory (the sequence $x_{ref,k}$ over the prediction horizon) as an input, typically generated by an upstream path-planning module producing a geometric path, subsequently combined with a speed profile to produce the full state reference (position, heading, speed) at each predicted timestep.
- The reference trajectory's fidelity and smoothness directly affect MPC tracking quality; a jagged or discontinuous reference path can induce oscillatory or aggressive control commands, motivating spline-based or otherwise smoothed trajectory representations upstream of the MPC controller.

### Tuning Considerations

| Parameter | Effect of Increasing | Effect of Decreasing |
| --- | --- | --- |
| Horizon length $N$ | Better anticipation of upcoming path curvature; higher computational cost | Lower computational cost; more myopic, potentially cutting corners on sharp turns |
| $Q$ (state tracking weight) | Tighter path tracking; more aggressive control effort | Looser tracking; smoother but less precise following |
| $R$ (control effort weight) | Smoother, less aggressive steering/acceleration; slower tracking response | More aggressive tracking; risk of oscillatory or jerky control commands |
| $Q_f$ (terminal weight) | Stronger convergence pressure toward reference by horizon end; can improve stability properties | Weaker terminal constraint; may reduce solver robustness for some formulations |

[Inference: precise tuning values are vehicle-, sensor-, and application-specific; the directional trends shown are general MPC design principles rather than universal numeric guidance.]

### Constraint Handling: A Key MPC Differentiator

Applying the diagnostic mindset from Debugging and Diagnosing Control Loop Performance to MPC-specific behavior: unlike a PID controller, which requires separate anti-windup logic (as discussed in Controller Deployment on Embedded Platforms and the joint-controller case study) to handle actuator saturation gracefully, MPC incorporates saturation limits directly as hard constraints within the optimization, meaning the computed control sequence never requests an infeasible input in the first place — eliminating the windup phenomenon by construction rather than compensating for it after the fact.

**Key Points**

- This constraint-handling capability is often cited as MPC's primary practical advantage over PID/LQR for autonomous vehicle applications, since steering angle and acceleration limits are hard physical constraints that must never be violated regardless of tracking error magnitude.
- Infeasibility (a scenario where no control sequence satisfies all constraints, e.g., an overly aggressive reference trajectory combined with tight state constraints) is a practical failure mode specific to constrained MPC that does not arise in unconstrained PID/LQR control; production implementations typically include constraint-relaxation (soft constraints with penalty terms) or fallback behaviors to handle this gracefully rather than allowing solver failure to leave the vehicle without a valid control command.

### Real-Time Deployment Considerations

- Connecting to Real-Time Operating Systems for Control and Controller Deployment on Embedded Platforms: MPC's per-timestep optimization solve time must fit within the control loop's real-time budget, motivating solver selection (embedded QP solvers like qpOASES or HPIPM designed for deterministic, bounded solve times) and often necessitating solver warm-starting (initializing the optimization from the previous timestep's solution) to reduce iteration count and improve solve-time predictability.
- Horizon length $N$ and model complexity (kinematic versus dynamic bicycle model) directly trade off against achievable control-loop rate; a common practical approach uses a shorter horizon and simpler model for higher-rate execution, validated against Hardware-in-the-Loop Testing before full deployment.

### Common Pitfalls

- Using the kinematic bicycle model at speeds or lateral accelerations where tire slip becomes significant, resulting in systematic prediction error that degrades tracking accuracy despite a theoretically well-formulated MPC.
- Selecting a horizon length without regard for real-time solve-time constraints, resulting in an MPC formulation that performs well in offline simulation but cannot execute within the required control-loop period on target hardware.
- Neglecting to handle solver infeasibility gracefully, risking an undefined or last-known control command being applied when the optimization fails to find a feasible solution under unusual reference or constraint conditions.
- Using an overly coarse or jagged reference trajectory, inducing oscillatory control commands that are misdiagnosed as an MPC tuning issue rather than a trajectory-generation quality issue.

**Related Topics**

- Dynamic bicycle model formulation incorporating tire slip angle and cornering stiffness for higher-speed applications
- Nonlinear MPC (NMPC) formulations and real-time iteration schemes for directly handling nonlinear vehicle dynamics
- Soft-constraint formulations and infeasibility handling strategies for robust MPC deployment
- Embedded QP solver selection and warm-starting techniques for real-time MPC execution
- Path-planning and trajectory-generation methods providing the reference trajectory input to the MPC layer