## Explicit MPC for Embedded Applications

### Overview

Explicit MPC replaces the online optimization solve that standard ("implicit") MPC performs at every control cycle with an **offline-precomputed control law**, evaluated online as a simple function lookup rather than a real-time optimization. For linear MPC problems with quadratic costs and polyhedral constraints, the optimal control input turns out to be a **piecewise affine (PWA) function** of the current state, and explicit MPC exploits this structure by computing that entire function in advance, storing it as a lookup table of regions and corresponding affine gain laws.

### Motivation: Why Precompute the Control Law?

```mermaid
flowchart LR
    A["Implicit MPC: solve QP online every cycle"] --> B["Requires QP solver on embedded target"]
    C["Explicit MPC: precompute PWA law offline"] --> D["Online: identify active region, evaluate affine gain"]
    B --> E["Higher per-cycle compute, solver code/library needed"]
    D --> F["Lower per-cycle compute, simple arithmetic only"]
```

**Key Points:**

- On resource-constrained embedded hardware (low-cost microcontrollers, FPGAs, systems without a floating-point unit or with very limited memory/clock speed), running a full QP solver at kHz-range rates may be infeasible; explicit MPC shifts nearly all computational burden to offline design time.
- The online computation for explicit MPC reduces to: determine which polyhedral region of state-space the current state falls into, then evaluate a simple affine function $u = K_j x + g_j$ associated with that region — arithmetically trivial compared to iterative QP solving.
- This approach is only tractable for problems where the offline-computed PWA law has a manageable number of regions; the number of regions can grow rapidly (in the worst case, combinatorially) with state dimension, horizon length, and number of constraints, which is the primary practical limitation of explicit MPC.

### Theoretical Basis: Parametric Programming

Explicit MPC is derived from **multi-parametric quadratic programming (mp-QP)**. The standard linear MPC QP:

$$\min_z \frac{1}{2}z^THz + f(x_0)^Tz \quad \text{s.t.} \quad Gz\leq h$$

is treated as a QP parameterized by the current state $x_0$ (since $f$ depends linearly on $x_0$, as shown in the condensed QP formulation). Multi-parametric programming theory shows that for this problem class, the optimal solution $z^*(x_0)$ and optimal cost $J^*(x_0)$ are both **continuous, piecewise affine functions of $x_0$** over a polyhedral partition of the feasible state space:

$$u^*(x_0) = K_j x_0 + g_j \quad \text{if} \quad x_0 \in \mathcal{R}_j$$

where $\mathcal{R}_1,\dots,\mathcal{R}_M$ are polyhedral **critical regions** partitioning the feasible state space, each corresponding to a specific active set of constraints at the optimum.

**Key Points:**

- Each critical region $\mathcal{R}_j$ corresponds to one particular combination of active (binding) inequality constraints; within a region, the active set doesn't change, so the optimal solution varies affinely with $x_0$.
- Only the **first** control move $u_0^*(x_0)$ (consistent with the receding-horizon principle) is typically what gets stored and evaluated online — the remainder of the optimal input sequence is discarded exactly as in implicit MPC, since it would be recomputed at the next step regardless.

### Offline Computation Workflow

```mermaid
flowchart TD
    A["Define MPC problem: model, cost, constraints, horizon"] --> B["Formulate as parametric QP in x0"]
    B --> C["Run mp-QP algorithm to partition state space into critical regions"]
    C --> D["For each region, compute affine gain K_j, g_j"]
    D --> E["Store region definitions + gains as lookup table"]
    E --> F["Deploy table to embedded target"]
    F --> G["Online: point location + affine evaluation"]
```

**Key Points:**

- The mp-QP algorithm itself (computing the full polyhedral partition and associated gains) is computationally intensive and is run entirely offline during controller design, using standard PC-class computing resources — the embedded target never runs this computation.
- Common tools for offline explicit MPC computation include the **Multi-Parametric Toolbox (MPT)** for MATLAB, which implements algorithms for computing and simplifying the critical-region partition.

### Online Evaluation: Point Location

The real-time online computation reduces to a **point location problem**: given the current measured state $x_0$, determine which region $\mathcal{R}_j$ it belongs to, then apply that region's affine gain.

**Key Points:**

- Naive point location checks each region's defining inequalities sequentially, with worst-case cost growing linearly with the number of regions $M$ — acceptable for small $M$ but potentially problematic as $M$ grows large.
- More sophisticated point-location data structures (e.g., binary search trees over the region boundaries) can reduce online lookup complexity to logarithmic in $M$, which is standard practice in explicit MPC toolchains targeting larger region counts.
- Because point location plus an affine evaluation is essentially the entire online computation, execution time is typically extremely fast and highly predictable — a significant advantage for hard real-time embedded deployment where worst-case timing must be bounded and verified.

### Worked Example: Conceptual Explicit MPC via MPT-Style Workflow

```python
# Conceptual illustration of explicit MPC structure (not a full mp-QP implementation,
# which requires specialized geometric algorithms typically found in tools like MPT)

import numpy as np

# --- Precomputed offline: critical regions and their affine gains ---
# In practice these come from an mp-QP solve (e.g., via MPT); here illustrated
# with a small illustrative set for a 1D-state simplified example.

class Region:
    def __init__(self, A_ineq, b_ineq, K, g):
        self.A_ineq = A_ineq  # region defined by A_ineq @ x <= b_ineq
        self.b_ineq = b_ineq
        self.K = K            # affine gain: u = K @ x + g
        self.g = g

    def contains(self, x):
        return np.all(self.A_ineq @ x <= self.b_ineq)

    def evaluate(self, x):
        return self.K @ x + self.g

# Example: three regions over a 2D state space (illustrative structure only)
regions = [
    Region(np.array([[1, 0]]), np.array([2.0]),
           K=np.array([-0.8, -0.3]), g=np.array([0.0])),
    Region(np.array([[-1, 0], [1, 0]]), np.array([-2.0, 5.0]),
           K=np.array([-0.5, -0.2]), g=np.array([0.5])),
    Region(np.array([[-1, 0]]), np.array([-5.0]),
           K=np.array([-0.3, -0.1]), g=np.array([1.2])),
]

def explicit_mpc_lookup(x, regions):
    for region in regions:
        if region.contains(x):
            return region.evaluate(x)
    raise ValueError("State outside precomputed feasible partition")

# --- Online evaluation (this is essentially the entire embedded runtime cost) ---
x_current = np.array([3.5, 0.2])
u = explicit_mpc_lookup(x_current, regions)
print(f"Control action: {u}")
```

**Output** [illustrative structure only — actual region geometry, count, and gains depend entirely on the specific MPC problem and would be generated by an mp-QP solver such as MPT, not hand-specified]: the online lookup identifies the containing region via the sequential `contains` checks and returns the corresponding affine control law evaluation, demonstrating that runtime cost is dominated by simple linear inequality checks and one affine evaluation, rather than any iterative optimization.

### Explicit MPC vs. Implicit (Online) MPC

| Property | Implicit MPC | Explicit MPC |
| --- | --- | --- |
| Online computation | Solve QP/NLP every cycle | Point location + affine evaluation |
| Offline computation | None (or minimal, e.g. Riccati solve) | Full mp-QP partition computation |
| Memory footprint | Low (solver code + problem data) | Can be large — grows with number of regions |
| Scalability with problem size | Solver iteration count grows moderately | Region count can grow rapidly (worst-case combinatorial) with state dimension, horizon, constraints |
| Real-time predictability | Depends on solver (iterative methods have variable iteration counts, though RTI/interior-point offer bounds) | Extremely predictable — near-constant-time evaluation given a good point-location structure |
| Flexibility to change constraints/cost online | Straightforward — just update QP data | Requires full offline recomputation of the partition |
| Typical target | Moderate-to-high compute embedded platforms | Very low-power/low-compute microcontrollers, FPGAs |

### Practical Limitations

**Key Points:**

- **Region explosion:** the number of critical regions can grow rapidly with state dimension, prediction horizon, and number of constraints — in the worst case this growth is combinatorial in the number of constraints, which practically limits explicit MPC to relatively small/moderate-sized problems (few states, short-to-moderate horizons) unless region-reduction techniques are applied.
- **Memory constraints:** storing potentially many regions' defining inequalities and gain matrices can exceed the memory budget of very small microcontrollers, partially offsetting the computational savings with a storage cost — this tradeoff must be evaluated per target platform.
- **Static problem structure:** because the entire partition is computed for a fixed cost/constraint/model structure, online adaptation of weights or constraints (as might be desired in some adaptive MPC schemes) is not directly compatible with explicit MPC without offline recomputation.
- **Suboptimal-region approximation:** some explicit MPC toolchains offer approximate explicit MPC, deliberately merging or simplifying regions to trade small suboptimality for a substantially reduced region count and memory footprint — a practical technique when exact mp-QP results in an unmanageably large partition. [Inference — approximate explicit MPC is a recognized technique in the literature and toolchains such as MPT, though its use depends on the specific problem's tolerance for suboptimality.]

### Robotics & Automation Applications

- **Low-power embedded actuators:** explicit MPC is well suited to small robotic subsystems (e.g., a single-joint controller, a small mobile robot's low-level velocity controller) with modest state dimension, where a microcontroller without dedicated optimization-solving capability must still achieve MPC-quality constrained control.
- **High-rate safety-critical loops:** the deterministic, bounded online execution time of explicit MPC is attractive where certifiable worst-case timing is required and problem size permits a manageable region count.
- **Sensor/actuator-constrained platforms:** platforms without a floating-point unit can sometimes implement explicit MPC's simple affine evaluations using fixed-point arithmetic more readily than a full QP solver's iterative floating-point computations. [Inference — feasibility depends heavily on the specific fixed-point implementation and numerical precision requirements of the given problem.]

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Quadratic Programming for Linear MPC
- Real-Time Optimization Solvers for MPC
- Multi-Parametric Programming Theory
- Cost Function Formulation and Constraints
- Point Location Algorithms and Computational Geometry
- Fixed-Point Arithmetic for Embedded Control
- Approximate Explicit MPC and Region Reduction Techniques