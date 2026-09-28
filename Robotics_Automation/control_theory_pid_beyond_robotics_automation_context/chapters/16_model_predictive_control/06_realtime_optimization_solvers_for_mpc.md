## Real-Time Optimization Solvers for MPC


### Overview

Real-time optimization solvers are the numerical engines that solve the MPC optimization problem within the strict timing constraints imposed by the control sampling period. Where the mathematical formulation of the cost, constraints, and prediction model define *what* problem is being solved, the solver determines whether that problem can actually be solved fast enough, reliably enough, and predictably enough to run as a real-world feedback controller rather than an offline computation. This reference surveys solver families across both linear (QP) and nonlinear (NLP) MPC, and the practical engineering techniques used to meet real-time deadlines.

### Why "Real-Time" Is a Distinct Concern from "Solvable"

A solver can find a mathematically correct optimal solution and still be unusable for MPC if it does not do so within one sampling period. Real-time MPC solver design is therefore governed by considerations beyond pure optimization theory:

**Key Points:**

- **Worst-case execution time (WCET)** matters as much as average solve time — a controller that usually solves in 1ms but occasionally spikes to 50ms can be worse than one with a stable but slower 5ms solve time, if the control loop has a hard 10ms deadline.
- **Warm-starting** across consecutive receding-horizon solves is one of the most impactful real-time techniques available, since consecutive problems differ only by an updated initial state and a horizon shift, making the previous solution an excellent initial guess.
- **Problem structure exploitation** (sparsity patterns arising from the sequential nature of MPC dynamics constraints) is what separates general-purpose optimization solvers from MPC-specialized ones — the latter typically achieve substantially better real-time performance by exploiting this structure directly rather than treating the problem as a generic dense optimization.

### Solver Landscape

```mermaid
flowchart TD
    A[Real-Time MPC Solvers] --> B["Convex QP Solvers"]
    A --> C["Nonlinear NLP Solvers"]
    A --> D["Code-Generated / Embedded Solvers"]
    B --> B1["OSQP - ADMM/first-order"]
    B --> B2["qpOASES - active-set"]
    B --> B3["HPIPM - structured interior-point"]
    C --> C1["IPOPT - general interior-point"]
    C --> C2["acados - SQP/RTI"]
    C --> C3["ACADO - RTI scheme"]
    D --> D1["FORCES Pro - commercial codegen"]
    D --> D2["CVXGEN - convex QP codegen"]
    D --> D3["acados codegen - C export for embedded targets"]
```

### QP Solvers (Linear MPC)

#### OSQP (Operator Splitting QP)

Uses the **Alternating Direction Method of Multipliers (ADMM)**, a first-order splitting method, to solve general sparse convex QPs. OSQP is widely adopted for its open-source availability, robust handling of a broad range of problem conditioning, native infeasibility detection, and strong warm-start support.

**Key Points:**

- First-order methods like ADMM typically require more iterations than interior-point methods to reach high-accuracy solutions, but each iteration is computationally cheap, which often makes OSQP competitive or superior for real-time use when moderate accuracy is acceptable.
- OSQP's factorization can be cached and reused across solves when only the right-hand side of the problem changes (as is common between consecutive receding-horizon steps with the same active constraint structure), further reducing per-step computation.

#### qpOASES

An **active-set method** solver specifically designed with embedded MPC in mind. Active-set methods iteratively determine which inequality constraints are binding at the optimum, and qpOASES is particularly efficient at **warm-starting from a previous active-set guess**, which is exactly the situation that arises at every receding-horizon step.

**Key Points:**

- Well suited to small-to-medium QPs with frequent, incremental changes between consecutive solves — precisely the MPC setting.
- Performance can degrade for QPs with a very large number of constraints relative to active-set methods' typically combinatorial worst-case behavior, though in practice with good warm-starting this is rarely the binding concern for well-posed MPC problems.

#### HPIPM (High-Performance Interior-Point Method)

A structure-exploiting interior-point QP solver designed specifically for the block-banded structure arising from MPC and optimal control problems, offering strong, predictable per-iteration cost scaling with horizon length due to its specialized handling of the sparse dynamics-constraint structure. HPIPM is commonly used as the inner QP solver within the **acados** NMPC framework's SQP/RTI scheme.

#### CVXGEN

A code-generation tool that produces custom, highly optimized C solver code for a *specific* small-to-medium convex QP problem structure specified in advance, trading generality for speed by hard-coding the problem's sparsity pattern directly into the generated solver.

### NLP Solvers (Nonlinear MPC)

#### IPOPT

A general-purpose **interior-point** NLP solver, widely used for its robustness and high-accuracy convergence on a broad class of nonlinear programs. Because it solves the full nonlinear program with rigorous convergence checking, IPOPT typically has higher per-solve computational cost than a single SQP/RTI step, making it more common for offline trajectory optimization, prototyping, or lower control-rate NMPC than for very high-rate embedded loops.

#### acados

A software framework implementing **SQP and the Real-Time Iteration (RTI) scheme**, built specifically for fast embedded NMPC with C code generation for deployment on real hardware. acados uses HPIPM (or other configurable QP solvers) internally as its per-iteration QP subproblem solver, and its multiple-shooting formulation exploits the sparse block structure of the NMPC problem directly.

#### ACADO Toolkit

An earlier framework (predecessor/complement to acados in the same research lineage) implementing the RTI scheme with automatic C code generation, historically influential in establishing the RTI approach as a standard technique for real-time NMPC.

#### FORCES Pro

A commercial solver and code-generation platform supporting both structured convex QPs and certain non-convex structured problems, generating custom embedded C code tailored to a specific problem's dimensions and structure, aimed at applications requiring certified real-time performance guarantees on embedded hardware.

### The Real-Time Iteration (RTI) Scheme in Detail

For NMPC specifically, the RTI scheme addresses the real-time challenge by performing exactly **one SQP-type iteration per control cycle** rather than iterating an NLP solver to full convergence:

```mermaid
flowchart LR
    A["Preparation Phase (offline-able): linearize model/cost using prior solution"] --> B["Feedback Phase: solve QP subproblem with new state x_k"]
    B --> C["Apply first control u_k"]
    C --> D["Shift solution, prepare next cycle"]
    D --> A
```

**Key Points:**

- The **preparation phase** — computing sensitivities and constructing the QP subproblem — can be performed using the *previous* cycle's information, ahead of the new state measurement arriving, effectively hiding most of the computational cost outside the critical timing path.
- The **feedback phase** — incorporating the freshly measured state and solving the resulting QP — is kept as small and fast as possible, since it is the only part that must complete within the strict control-loop deadline.
- Because the receding-horizon structure re-solves the problem every cycle regardless, small suboptimality introduced by taking only one SQP step per cycle is generally corrected in subsequent cycles — the same self-correcting property that gives standard MPC its robustness to prediction-model mismatch.

### Code Generation as a Real-Time Strategy

A recurring pattern across real-time MPC tooling (qpOASES export, acados codegen, FORCES Pro, CVXGEN) is generating problem-specific, self-contained C code ahead of deployment, rather than calling a general-purpose solver library at runtime.

**Key Points:**

- Code generation eliminates runtime overhead from dynamic memory allocation, generic matrix-size handling, and interpreted/high-level-language overhead, which matters significantly on resource-constrained embedded microcontrollers common in robotics.
- The tradeoff is reduced flexibility: changing problem dimensions (horizon length, state/input dimension) typically requires regenerating and recompiling the solver code, rather than simply reconfiguring a runtime parameter.

### Worked Example: Comparing Warm-Start Impact (Conceptual Benchmark Structure)

```python
import numpy as np
import osqp
from scipy import sparse
import time

def build_qp(x0, H, f_base, Sx, G, h):
    f = f_base @ x0
    return f

# Assume H, G, h, Sx, f_base precomputed from an MPC problem as shown in prior sections
# (condensed double-integrator QP structure)

solver = osqp.OSQP()
P_sp = sparse.csc_matrix(H)
A_sp = sparse.csc_matrix(G)
f0 = build_qp(np.array([5.0, 0.0]), H, f_base, Sx, G, h)
solver.setup(P=P_sp, q=f0, A=A_sp, l=-np.inf*np.ones_like(h), u=h, verbose=False,
             warm_start=True)

x_current = np.array([5.0, 0.0])
solve_times = []

for step in range(50):
    f = build_qp(x_current, H, f_base, Sx, G, h)
    solver.update(q=f)   # reuses factorization; warm-starts from previous solution

    t0 = time.perf_counter()
    result = solver.solve()
    solve_times.append(time.perf_counter() - t0)

    u0 = result.x[0]
    # simulate one step forward with true plant model (A, B) to get x_current for next iter
    A_plant = np.array([[1, 0.1], [0, 1]])
    B_plant = np.array([[0.005], [0.1]])
    x_current = A_plant @ x_current + B_plant.flatten() * u0

print(f"Mean solve time: {np.mean(solve_times)*1000:.3f} ms")
print(f"Max solve time:  {np.max(solve_times)*1000:.3f} ms")
```

**Output** [behavior may vary substantially with hardware, problem size, and solver configuration]: with warm-starting enabled via `solver.update()`, solve times after the first iteration are typically markedly lower and more consistent than a cold-start solve of the same problem, since OSQP reuses cached factorization and the previous iterate as its starting point — this consistency (low variance in solve time) is often as operationally important as the mean solve time itself for meeting real-time deadlines.

### Solver Selection Decision Guide

| Situation | Suggested Solver |
| --- | --- |
| Linear MPC, open-source requirement, large sparse problem | OSQP |
| Linear MPC, small-medium QP, frequent warm-starts, embedded target | qpOASES |
| Linear/NMPC inner QP subproblem, need structured sparse performance | HPIPM |
| NMPC, high control rate (100s of Hz+), embedded C deployment | acados (SQP/RTI) |
| NMPC, offline/prototyping, high solution accuracy needed | IPOPT |
| Certified real-time performance, willing to pay for commercial tooling | FORCES Pro |
| Very small, fixed-structure convex QP, maximal speed via codegen | CVXGEN |

### Practical Real-Time Deployment Considerations

- **Fixed-point vs. floating-point arithmetic:** some embedded targets (low-cost microcontrollers) may require fixed-point solver implementations for performance reasons; most modern MPC solver frameworks assume floating-point but this should be verified against target hardware capabilities.
- **Determinism and timing verification:** for safety-critical robotics applications, empirically profiling worst-case solve time across a representative range of operating conditions (not just average-case benchmarking) is standard practice before deployment.
- **Fallback behavior on solver failure or timeout:** a robust real-time MPC implementation typically defines an explicit fallback (e.g., apply the previous cycle's planned next input, or a safe braking/hold command) if the solver fails to return within the allotted time or reports infeasibility, since even well-engineered real-time solvers can occasionally exceed timing budgets under unusual conditions.

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Quadratic Programming for Linear MPC
- Nonlinear MPC Formulation
- Real-Time Iteration (RTI) Scheme
- Warm-Starting Strategies in Optimization
- Embedded Code Generation for Control Systems
- Active-Set vs. Interior-Point vs. First-Order Optimization Methods
- Fallback and Safety Strategies for Real-Time Control Failures