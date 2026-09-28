## Stability Guarantees in MPC

### Overview

Model Predictive Control solves a finite-horizon optimization problem at every timestep, but this repeated finite-horizon optimization does not automatically guarantee that the resulting closed-loop system is stable. Establishing formal stability guarantees for MPC requires specific theoretical ingredients — terminal costs, terminal constraint sets, and horizon-length conditions — that connect the finite-horizon optimization to Lyapunov-based stability theory. This reference covers the theoretical machinery used to prove nominal closed-loop stability of receding-horizon control.

### Why Finite-Horizon Optimization Alone Does Not Guarantee Stability

A naive finite-horizon MPC formulation — minimizing stage cost over $N$ steps with no terminal cost or terminal constraint — can produce closed-loop behavior that performs well for the *predicted* horizon but behaves poorly once that horizon recedes, because the optimizer has no incentive to consider what happens beyond step $N$. A classic illustrative failure mode is a controller that drives the state toward the boundary of a constraint set near the end of the horizon simply because the cost accumulated no penalty for doing so, only to find itself in a difficult or infeasible position once the horizon shifts forward.

**Key Points:**

- **Recursive feasibility** — the property that if the optimization problem is feasible at step $k$, it remains feasible at step $k+1$ under the resulting closed-loop trajectory — is a prerequisite for meaningful stability guarantees; a controller that can become infeasible partway through operation has no coherent notion of "stable" behavior to speak of.
- Stability and recursive feasibility are related but distinct properties: recursive feasibility ensures the controller always has *some* valid action to take, while stability further ensures the state trajectory converges toward (and remains near) the desired equilibrium or reference.

### The Standard Theoretical Framework: Terminal Ingredients

The most widely used approach to proving nominal MPC stability relies on three connected design choices, collectively known as **terminal ingredients**:

```mermaid
flowchart TD
    A["Terminal Ingredients for MPC Stability"] --> B["Terminal Cost V_f(x_N)"]
    A --> C["Terminal Constraint Set X_f"]
    A --> D["Local Terminal Controller (implicit)"]
    B --> E["Upper-bounds true infinite-horizon cost-to-go within X_f"]
    C --> F["Control-invariant set containing the target equilibrium"]
    D --> G["Used in the proof to construct a decrease certificate, not necessarily applied online"]
    E --> H["Together: finite-horizon cost becomes a valid Lyapunov function candidate"]
    F --> H
```

#### 1. Terminal Constraint Set $\mathcal{X}_f$

A **control-invariant set** around the target equilibrium: once the predicted trajectory enters $\mathcal{X}_f$ at the end of the horizon, there exists *some* admissible control action that keeps future trajectories within $\mathcal{X}_f$ indefinitely while satisfying all constraints. This is the key structural property exploited to prove recursive feasibility — if $x_N \in \mathcal{X}_f$, a feasible (though not necessarily reoptimized) continuation of the control sequence can always be constructed for the next step.

#### 2. Terminal Cost $V_f(x_N)$

A cost term added to the finite-horizon objective that is designed to approximate or upper-bound the true infinite-horizon cost-to-go from $x_N$ onward, under the assumption that a specific (often linear, LQR-derived) local controller is used beyond the horizon.

For linear MPC with quadratic stage costs, the standard choice is:

$$V_f(x_N) = x_N^TPx_N$$

where $P$ solves the discrete-time algebraic Riccati equation for the same $(A,B,Q,R)$, making $V_f$ the exact infinite-horizon LQR cost-to-go — a mathematically convenient and standard choice precisely because it makes the terminal cost an exact (not merely approximate) bound in the region where the LQR controller is valid and constraints are inactive.

#### 3. Local Terminal Controller

Implicitly, the terminal cost and terminal set are constructed with reference to some local stabilizing controller (e.g., the LQR gain $K$ associated with $P$) that is assumed to operate within $\mathcal{X}_f$. This controller is typically **not actually applied online** — it exists only as a theoretical device used within the stability proof to demonstrate that a feasible, cost-decreasing continuation always exists.

### The Lyapunov Decrease Argument

The core proof technique treats the MPC's optimal value function $J^*(x_k)$ (the optimal cost achieved by solving the finite-horizon problem from state $x_k$) as a Lyapunov function candidate for the closed-loop system:

$$J^*(x_{k+1}) \leq J^*(x_k) - \ell(x_k, u_k^*)$$

**Key Points:**

- This inequality states that the optimal cost strictly decreases (by at least the stage cost incurred) at each step, which — combined with $\ell(x,u)$ being positive definite with respect to the target equilibrium — is exactly the structure of a Lyapunov decrease condition, allowing standard Lyapunov stability theorems to be invoked directly.
- The proof of this inequality relies critically on the terminal ingredients: informally, the candidate solution at step $k+1$ is constructed by taking the optimal sequence from step $k$, shifting it forward, discarding the now-applied first input, and appending one additional step using the terminal controller within $\mathcal{X}_f$ — this candidate is feasible by construction (due to $\mathcal{X}_f$'s control-invariance) and its cost can be bounded using $V_f$'s cost-to-go property, together yielding the decrease inequality.
- This is why the terminal cost and terminal set must be designed *together* and consistently with each other and with the underlying dynamics — an arbitrary terminal cost paired with an arbitrary terminal set does not, in general, produce a valid stability proof.

### Alternative Approaches to Stability

#### Sufficiently Long Horizon (No Terminal Ingredients)

**[Inference — this is a recognized alternative in MPC stability literature, though results are typically more conservative or harder to verify than the terminal-ingredients approach]** Under certain technical conditions (e.g., controllability and appropriate cost structure), stability can sometimes be established for MPC without explicit terminal costs or constraints, provided the horizon $N$ is chosen sufficiently long — the intuition being that a long enough horizon implicitly approximates the infinite-horizon optimal controller closely enough for stability to hold. This approach avoids the design burden of constructing valid terminal ingredients but generally offers less explicit, less easily verified stability margins, and determining "sufficiently long" analytically can be difficult in practice.

#### Zero Terminal Constraint

A simpler (but more restrictive) special case sets $\mathcal{X}_f = \{0\}$ (or the equilibrium point exactly), forcing the predicted state to reach the target exactly by the end of the horizon. This trivially satisfies control-invariance but can be highly restrictive on feasibility and often results in a much smaller feasible region than a more general terminal set, particularly for systems with meaningful input constraints.

#### Lyapunov-Based MPC (for Nonlinear/Economic MPC)

For nonlinear or economic MPC where standard LQR-based terminal costs don't directly apply, terminal ingredients are typically constructed using a local nonlinear control Lyapunov function and an associated locally stabilizing controller, with the terminal set chosen as a sublevel set of that Lyapunov function within which the local controller is verified to satisfy all constraints and produce cost decrease.

### Worked Example: Verifying Terminal Ingredients for a Linear System

```python
import numpy as np
from scipy.linalg import solve_discrete_are

# Plant: double integrator
dt = 0.1
A = np.array([[1, dt], [0, 1]])
B = np.array([[0.5*dt**2], [dt]])

Q = np.diag([10.0, 1.0])
R = np.array([[0.1]])

# --- Solve discrete-time algebraic Riccati equation for terminal cost P ---
P = solve_discrete_are(A, B, Q, R)
K = np.linalg.inv(R + B.T @ P @ B) @ (B.T @ P @ A)   # LQR gain (u = -Kx)

print("Terminal cost matrix P:")
print(P)
print("Associated LQR terminal gain K:")
print(K)

# --- Verify closed-loop terminal dynamics are stable (eigenvalues inside unit circle) ---
A_cl = A - B @ K
eigvals = np.linalg.eigvals(A_cl)
print(f"Closed-loop terminal eigenvalues: {eigvals}")
print(f"All within unit circle (stable): {np.all(np.abs(eigvals) < 1.0)}")
```

**Output** [behavior may vary with specific Q, R weight choices]: the Riccati solve produces a positive-definite $P$ and associated gain $K$ such that the terminal closed-loop dynamics $A - BK$ have eigenvalues strictly inside the unit circle, confirming that the implicit terminal controller is locally stabilizing — a necessary (though not by itself sufficient, since the terminal *set* must also be verified as control-invariant and constraint-admissible) condition for the standard terminal-ingredients stability argument to hold.

### Practical Gap Between Theory and Deployed Systems

**Key Points:**

- **[Inference — reflects commonly observed practice in applied MPC, not a universal rule]** In many practical robotics and industrial MPC deployments, formal terminal-ingredient stability proofs are not always explicitly constructed; instead, sufficiently long horizons combined with extensive empirical testing and simulation are often used as a practical substitute, particularly in applications where the theoretical machinery (constructing a valid, verifiably control-invariant terminal set for a complex nonlinear system) would be substantially more difficult than the engineering effort saved.
- This gap does not mean stability is absent in such deployments — many systems using empirically-tuned MPC (without a formal terminal-ingredients proof) perform stably and reliably in operation — but it does mean formal, provable guarantees are traded for empirical confidence, a distinction worth being explicit about in safety-critical contexts.
- **Robust MPC and Input-to-State Stability (ISS):** because nominal stability proofs (as described above) assume a perfect model with no disturbances, real deployed systems generally require additional robustness analysis (e.g., ISS-based arguments) to extend nominal stability guarantees to the presence of bounded disturbances and model mismatch.

### Nominal Stability vs. Robust Stability

| Property | Nominal Stability | Robust Stability (e.g., ISS) |
| --- | --- | --- |
| Assumes perfect model | Yes | No — explicitly accounts for bounded disturbance/mismatch |
| Typical proof technique | Lyapunov decrease via terminal ingredients | ISS-Lyapunov functions, tube-based bounding |
| Practical relevance | Baseline theoretical guarantee | Closer to real deployed-system behavior |
| Common associated MPC variant | Standard/nominal MPC | Robust MPC, Tube MPC |

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Cost Function Formulation and Constraints
- Recursive Feasibility and Terminal Set Design
- Linear Quadratic Regulator (LQR) and the Discrete Algebraic Riccati Equation
- Lyapunov Stability Theory
- Robust MPC and Tube-Based MPC
- Input-to-State Stability (ISS)
- Nonlinear MPC Formulation (terminal ingredients in the nonlinear case)