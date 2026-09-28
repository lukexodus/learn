## Quadratic Programming for Linear MPC

### Overview

When a Model Predictive Control problem uses a linear prediction model together with a quadratic stage cost and linear constraints, the resulting finite-horizon optimization problem is a convex **Quadratic Program (QP)**. This convexity is what makes linear MPC practically deployable in real time: QPs admit reliable, efficient, and in many cases predictable-worst-case-time solution methods, in contrast to the generally non-convex nonlinear programs arising in Nonlinear MPC. This reference assumes the cost function and constraint formulation are already established and focuses specifically on how that formulation is converted into and solved as a QP.

### From MPC Problem to Standard QP Form

The linear MPC problem:

$$\min_{u_0,\dots,u_{N-1}} \sum_{i=0}^{N-1}\left[(x_i-x_{ref})^TQ(x_i-x_{ref}) + u_i^TRu_i\right] + x_N^TPx_N$$

subject to $x_{i+1}=Ax_i+Bu_i$, $u_{min}\leq u_i\leq u_{max}$, $x_{min}\leq x_i\leq x_{max}$

is reformulated into the standard QP form:

$$\min_{z} \; \frac{1}{2}z^TH z + f^Tz \quad \text{subject to} \quad Gz \leq h, \quad Az_{eq} = b$$

where $z$ is the vector of decision variables. Two common formulations exist for constructing $z$, $H$, $G$:

#### Dense (Condensed) Formulation

States $x_i$ are eliminated by substituting the dynamics recursively, so the only decision variables are the control inputs:

$$z = [u_0, u_1, \dots, u_{N-1}]^T$$

Predicted states are expressed purely as functions of $x_0$ and $z$: $x_i = A^i x_0 + \sum_{j=0}^{i-1} A^{i-1-j}Bu_j$. Substituting into the cost yields a QP in $z$ alone, with $H$ typically dense (fully populated) since every predicted state depends on all prior inputs.

**Key Points:**

- Fewer decision variables ($m \cdot N$ for input dimension $m$), which can be advantageous for very short horizons.
- The Hessian $H$ becomes dense and its condition number generally worsens with longer horizons, since later-horizon states involve products of many $A$ matrices — this can degrade numerical conditioning for large $N$.

#### Sparse Formulation

Both states and inputs remain as decision variables, with the dynamics enforced as explicit equality constraints:

$$z = [x_0,u_0,x_1,u_1,\dots,x_{N-1},u_{N-1},x_N]^T$$



$$x_{i+1} - Ax_i - Bu_i = 0 \quad \text{(equality constraints)}$$

**Key Points:**

- More decision variables overall, but $H$ and $G$ retain a block-diagonal/banded sparsity structure reflecting the sequential dynamics.
- Sparse-exploiting solvers (e.g., interior-point methods with sparse linear algebra) scale substantially better with horizon length $N$ than dense formulations, which is why most modern embedded MPC solvers (OSQP, qpOASES, HPIPM) use sparse or structure-exploiting formulations rather than fully condensed ones.

### Structure of the QP Matrices (Condensed Form)

Given prediction matrices such that $\mathbf{x} = \mathcal{S}_x x_0 + \mathcal{S}_u \mathbf{u}$ (stacking all predicted states), where $\mathcal{S}_x, \mathcal{S}_u$ are built from powers of $A$ and products with $B$:

$$H = \mathcal{S}_u^T \bar{Q} \mathcal{S}_u + \bar{R}, \qquad f = \mathcal{S}_u^T \bar{Q}(\mathcal{S}_x x_0 - \bar{x}_{ref})$$

where $\bar{Q} = \text{blkdiag}(Q,\dots,Q,P)$ and $\bar{R} = \text{blkdiag}(R,\dots,R)$ are block-diagonal stacked weight matrices over the horizon.

**Key Points:**

- $H$ must be positive definite (guaranteed when $R \succ 0$, since $R$ appears additively even if $Q$ is only positive semi-definite) for the QP to have a unique minimizer and for most QP solvers to converge reliably.
- $f$ depends explicitly on the current state $x_0$ — this is precisely why the QP must be re-solved from scratch (or re-parameterized) at every timestep in the receding-horizon loop, since $x_0$ changes at each step.

### QP Solver Algorithm Families

```mermaid
flowchart TD
    A[QP Solver Families] --> B["Active-Set Methods"]
    A --> C["Interior-Point Methods"]
    A --> D["First-Order / Operator-Splitting Methods"]
    B --> B1["qpOASES: warm-start friendly, good for small-medium QPs"]
    C --> C1["Fast, structure-exploiting, e.g., HPIPM, FORCES Pro"]
    D --> D1["OSQP: ADMM-based, handles large sparse problems well"]
```

#### Active-Set Methods

Iteratively guess which inequality constraints are active (binding) at the solution, solve the resulting equality-constrained QP, and update the active set until optimality conditions are satisfied. **qpOASES** is a widely used embedded active-set QP solver, particularly well suited to MPC because it supports efficient **warm-starting**: since consecutive receding-horizon QPs are typically very similar (the problem only shifts by one step), starting from the previous solution's active set dramatically reduces the number of iterations needed.

#### Interior-Point Methods

Approach the solution by traversing the interior of the feasible region, using barrier functions to handle inequality constraints, typically converging in a small and relatively predictable number of iterations regardless of problem size, which is attractive for real-time applications with hard timing deadlines. **HPIPM** and commercial code generators like **FORCES Pro** implement structure-exploiting interior-point methods tailored to the block-sparse structure of MPC problems.

#### First-Order / Operator-Splitting Methods

**OSQP** (Operator Splitting Quadratic Program solver) uses the **Alternating Direction Method of Multipliers (ADMM)** to solve general sparse QPs efficiently, handling large problems well and offering robust performance across a wide range of problem conditioning, though often requiring more iterations than interior-point methods for high-accuracy solutions. OSQP is widely adopted in both robotics and embedded MPC applications due to its open-source availability, warm-starting support, and ability to detect infeasibility.

### Worked Example: Building and Solving a Condensed QP

```python
import numpy as np
from scipy.linalg import block_diag
import osqp
from scipy import sparse

# --- Plant: double integrator ---
dt = 0.1
A = np.array([[1, dt], [0, 1]])
B = np.array([[0.5*dt**2], [dt]])
n, m = 2, 1

N = 10
Q = np.diag([10.0, 1.0])
R = np.array([[0.1]])
P = Q  # simple terminal cost choice (could be Riccati solution instead)

# --- Build condensed prediction matrices ---
Sx = np.vstack([np.linalg.matrix_power(A, i+1) for i in range(N)])
Su = np.zeros((n*N, m*N))
for i in range(N):
    for j in range(i+1):
        Su[i*n:(i+1)*n, j*m:(j+1)*m] = np.linalg.matrix_power(A, i-j) @ B

Qbar = block_diag(*([Q]*(N-1) + [P]))
Rbar = block_diag(*([R]*N))

H = Su.T @ Qbar @ Su + Rbar
H = 0.5 * (H + H.T)  # enforce exact symmetry for solver numerical stability

x0 = np.array([5.0, 0.0])
x_ref_stack = np.zeros(n*N)  # regulate to origin

f = Su.T @ Qbar @ (Sx @ x0 - x_ref_stack)

# --- Input constraints: |u_i| <= 2.0 ---
u_max = 2.0
G = np.vstack([np.eye(N*m), -np.eye(N*m)])
h = np.hstack([np.full(N*m, u_max), np.full(N*m, u_max)])

# --- Solve with OSQP ---
P_sp = sparse.csc_matrix(H)
A_sp = sparse.csc_matrix(G)

solver = osqp.OSQP()
solver.setup(P=P_sp, q=f, A=A_sp, l=-np.inf*np.ones_like(h), u=h, verbose=False)
result = solver.solve()

u_apply = result.x[0]  # first control action of optimal sequence
print(f"First control action: {u_apply:.4f}")
print(f"Solver status: {result.info.status}")
```

**Output** [behavior may vary with solver tolerances, warm-start state, and problem conditioning]: for this well-posed, positive-definite QP, OSQP typically converges to `solved` status within a small number of iterations, and `u_apply` gives the acceleration command applied for the current timestep before the QP is rebuilt and re-solved at the next sample with an updated `x0`.

### Warm-Starting Across Receding-Horizon Iterations

Because consecutive MPC problems at steps $k$ and $k+1$ differ only by the updated initial state $x_0$ (and a horizon shift), a standard acceleration technique is to initialize the solver at step $k+1$ using the **shifted solution** from step $k$:

$$u_i^{(k+1),\text{init}} = u_{i+1}^{(k),*}, \quad i=0,\dots,N-2, \qquad u_{N-1}^{(k+1),\text{init}} = u_{N-1}^{(k),*}$$

This typically reduces the number of solver iterations substantially compared to a cold start, which is often the difference between meeting and missing a real-time control deadline on embedded hardware.

### Solver Selection Guidance

| Requirement | Suggested Solver Family |
| --- | --- |
| Small-to-medium QP, frequent warm starts | Active-set (qpOASES) |
| Hard real-time deadline, predictable iteration count needed | Interior-point (HPIPM, FORCES Pro) |
| Large sparse problem, open-source requirement | First-order/ADMM (OSQP) |
| Code generation for microcontroller deployment | FORCES Pro, or qpOASES with code export |
| Rapid prototyping in Python/MATLAB before embedded deployment | OSQP (widely available bindings), CVXPY as a modeling layer |

### Numerical Considerations

- **Conditioning:** longer horizons in the condensed formulation can produce poorly conditioned Hessians; the sparse formulation is generally preferred for numerical robustness at longer horizons.
- **Constraint scaling:** mixing constraints of very different physical units/magnitudes (e.g., position in meters vs. torque in newton-meters) without scaling can degrade solver convergence; many production QP solvers apply automatic problem scaling internally.
- **Infeasibility detection:** a robust MPC implementation should explicitly check solver status at every step and have a defined fallback behavior (e.g., holding the previous input, or relaxing soft constraints further) if the QP reports infeasibility, since infeasibility can occur transiently under disturbances even with a generally well-designed controller.

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Cost Function Formulation and Constraints
- Nonlinear MPC and Real-Time Iteration Schemes (for non-convex NLP counterparts)
- Explicit MPC and Precomputed Piecewise-Affine Control Laws
- Active-Set vs. Interior-Point Methods in Convex Optimization
- ADMM (Alternating Direction Method of Multipliers)
- Warm-Starting Strategies in Real-Time Optimization
- Terminal Cost Design via the Discrete Algebraic Riccati Equation