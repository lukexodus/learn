## Lyapunov Function Construction Methods

### Overview

Lyapunov stability theory (formal name: **Lyapunov's Direct Method**) certifies stability of a nonlinear system $\dot{x}=f(x)$ by exhibiting a positive-definite scalar function $V(x)$ whose derivative along trajectories is negative (semi-)definite. The theory itself does not prescribe *how* to find such a $V(x)$ — this is the central practical bottleneck. This reference surveys the systematic and heuristic construction methods used in practice, particularly as applied to robotic and automation control systems.

### The Construction Problem

Given $\dot{x}=f(x)$, the goal is to find $V(x)$ satisfying:

1. $V(0)=0$, $V(x)>0$ for $x\neq0$ in some domain $D$
2. $\dot{V}(x)=\nabla V(x)\cdot f(x)\leq0$ (or $<0$ for asymptotic stability) in $D$

**Key Points**

- No general algorithm exists for arbitrary nonlinear $f(x)$; construction is domain- and structure-dependent.
- A failed candidate does not prove instability — it only means that *particular* $V(x)$ was insufficient.
- Different valid $V(x)$ choices for the same system can yield different (over- or under-conservative) estimates of the region of attraction.

### Method 1: The Variable Gradient Method

This method constructs $V(x)$ by first assuming a structured form for its gradient, then integrating to recover $V(x)$ itself.

**Procedure**

1. Assume $\nabla V(x)=\left[\sum_j a_{1j}x_j,\ \sum_j a_{2j}x_j,\ \ldots\right]^T$ (a linear-in-state ansatz, generalizable to nonlinear terms).
2. Impose the **curl condition** (symmetry of mixed partials) so that a valid scalar $V(x)$ exists: $\frac{\partial(\nabla V)_i}{\partial x_j}=\frac{\partial(\nabla V)_j}{\partial x_i}$.
3. Choose the free coefficients $a_{ij}$ so that $\dot{V}=\nabla V(x)\cdot f(x)$ is negative (semi-)definite.
4. Integrate $\nabla V(x)$ along a path from the origin to recover $V(x)=\int_0^x \nabla V(\xi)\cdot d\xi$.

**Example**

For $\dot{x}_1=-x_1+2x_1^2x_2$, $\dot{x}_2=-x_2$, assume $\nabla V=[a_{11}x_1+a_{12}x_2,\ a_{21}x_1+a_{22}x_2]$. Applying the curl condition and choosing $a_{12}=a_{21}=0$ simplifies the search; substituting into $\dot V\leq0$ constrains $a_{11},a_{22}>0$, and integrating yields a quadratic candidate $V=\frac{1}{2}(a_{11}x_1^2+a_{22}x_2^2)$.

**Output**: The variable gradient method is most tractable for systems with polynomial or low-order nonlinearities; it becomes unwieldy as state dimension grows.

### Method 2: Krasovskii's Method

Krasovskii's method proposes a candidate directly from the system Jacobian, avoiding a separate ansatz step.

**Procedure**

Given $\dot{x}=f(x)$ with Jacobian $J(x)=\frac{\partial f}{\partial x}$, define:

$$V(x)=f(x)^TPf(x)$$

for some symmetric positive-definite $P$ (often $P=I$). Sufficient condition for asymptotic stability: the symmetric matrix

$$F(x)=J(x)^TP+PJ(x)$$

is negative definite for all $x\neq0$ in the domain of interest.

**Key Points**

- Krasovskii's method is most effective when $J(x)$ is not too state-dependent (near-linear-like structure).
- It tends to be conservative — many systems that are genuinely stable fail Krasovskii's negative-definiteness test with $P=I$, requiring a different $P$ or an entirely different method.
- Rarely used directly for high-order robotic dynamics due to conservatism, but valuable pedagogically and for low-order subsystems.

### Method 3: Physical Energy-Based Construction

For mechanical and electromechanical systems (the dominant case in robotics), the natural Lyapunov function candidate is **total system energy** — kinetic plus potential:

$$V(x)=\underbrace{\frac{1}{2}\dot{q}^TM(q)\dot{q}}_{\text{kinetic}}+\underbrace{P(q)}_{\text{potential}}$$

where $M(q)$ is the (positive-definite) mass/inertia matrix and $q$ is the generalized coordinate vector.

**Procedure**

1. Write the Euler-Lagrange equations of motion: $M(q)\ddot{q}+C(q,\dot{q})\dot{q}+G(q)=\tau$.
2. Use total mechanical energy as $V$.
3. Differentiate using the property that $\dot{M}(q)-2C(q,\dot{q})$ is skew-symmetric (a structural property of Lagrangian mechanical systems), which causes kinetic-coupling cross-terms to cancel.
4. The resulting $\dot{V}$ typically reduces to a function of dissipative/control terms only (e.g., damping or applied torque power).

**Example**: For PD control of a robotic manipulator with gravity compensation, $\tau=-K_p\tilde{q}-K_d\dot{q}+G(q)$ (where $\tilde{q}=q-q_d$ is position error), the augmented Lyapunov candidate

$$V=\frac{1}{2}\dot{q}^TM(q)\dot{q}+\frac{1}{2}\tilde{q}^TK_p\tilde{q}$$

yields $\dot{V}=-\dot{q}^TK_d\dot{q}\leq0$, directly proving stability of the closed-loop tracking error dynamics — this is the standard textbook proof structure for robot PD+gravity-compensation control [Inference — the exact form assumes ideal gravity cancellation and no unmodeled friction/flexibility].

### Method 4: Quadratic Forms for Linear(izable) Systems

For linear systems $\dot{x}=Ax$, the standard candidate is $V(x)=x^TPx$ with $P=P^T\succ0$. Asymptotic stability holds iff there exists $P\succ0$ solving the **Lyapunov equation**:

$$A^TP+PA=-Q$$

for some chosen $Q=Q^T\succ0$ (often $Q=I$).

**Key Points**

- This is solvable via standard numerical linear algebra (e.g., `scipy.linalg.solve_lyapunov` / `solve_continuous_lyapunov`, MATLAB's `lyap`), not iterative search.
- For locally linearized nonlinear systems, the resulting quadratic $V(x)=x^TPx$ often serves as an effective *local* Lyapunov function candidate; whether it extends to a useful region of attraction estimate for the full nonlinear system must be checked separately by verifying $\dot V<0$ using the true nonlinear $f(x)$, not just the linearization.

### Method 5: Sum-of-Squares (SOS) Programming

A modern, computationally-driven approach: search for a polynomial $V(x)$ such that both $V(x)$ and $-\dot{V}(x)$ can be certified positive (semi-)definite by expressing them as a **sum of squares of polynomials**, which is a convex (semidefinite programming) feasibility condition.

**Procedure**

1. Fix a polynomial degree and basis of monomials for $V(x)$.
2. Formulate SOS constraints for $V(x)\succeq0$ and $-\dot{V}(x)\succeq0$ as semidefinite programs (SDPs).
3. Solve using SOS toolchains (e.g., SOSTOOLS, YALMIP with SDP solvers such as MOSEK/SeDuMi).

**Key Points**

- SOS relaxes the manual-guesswork nature of construction into a systematic (though computationally intensive) search.
- Applicable primarily to polynomial (or polynomial-approximable) vector fields; trigonometric/rational dynamics require approximation or recasting.
- [Unverified] Scalability to high-dimensional robotic state spaces (e.g., full-body humanoid dynamics) is often limited in practice by SDP solver complexity, and results are problem- and solver-dependent.

```mermaid
flowchart TD
    A["System dynamics xdot = f(x)"] --> B{"System structure?"}
    B -->|"Linear or linearized"| C["Solve Lyapunov equation: A'P + PA = -Q"]
    B -->|"Mechanical/Lagrangian"| D["Use total energy: kinetic + potential"]
    B -->|"Low-order polynomial, near-linear Jacobian"| E["Krasovskii's method"]
    B -->|"General polynomial/structured nonlinear"| F["Variable gradient method"]
    B -->|"Polynomial, computationally tractable"| G["Sum-of-Squares (SOS) programming"]
    C --> H["Verify Vdot negative (semi-)definite"]
    D --> H
    E --> H
    F --> H
    G --> H
    H -->|"Fails"| I["Try alternate P, Q, or structural modification"]
    H -->|"Succeeds"| J["Stability certified; estimate region of attraction"]
    I --> B
```

### Estimating the Region of Attraction

Once a valid local $V(x)$ is found, a common follow-up is estimating the **region of attraction (ROA)**: the largest sublevel set $\Omega_c=\{x:V(x)\leq c\}$ contained entirely within the domain $D$ where $\dot{V}(x)<0$ holds. This ROA estimate is generally conservative — the true basin of attraction of the nonlinear system is typically larger than what any single $V(x)$ certifies.

### Practical Guidance for Robotics Applications

**Key Points**

- Start with the **physical energy method** for any Euler-Lagrange mechanical system (manipulators, mobile robot dynamics, legged systems) — it is the most reliable and interpretable starting point.
- Fall back to **quadratic forms via linearization** for local stability certificates around a fixed operating point (e.g., a hovering quadrotor trim condition).
- Reserve **SOS programming** for cases requiring formal, computer-verified certificates over larger regions, accepting the higher computational and tooling overhead.
- **Krasovskii's** and **variable gradient methods** are primarily of theoretical/pedagogical value for low-order systems; they are rarely the first choice for practical high-DOF robotic controllers.

**Conclusion**: Lyapunov function construction remains part art, part systematic procedure. Physical insight (energy, dissipation structure) combined with the constraint-satisfaction methods above (variable gradient, Krasovskii, SOS) forms the practical toolkit; no single method dominates across all nonlinear system classes.

**Related Topics**

- Sum-of-Squares Programming and Semidefinite Relaxations
- Region-of-Attraction Estimation Techniques
- LaSalle's Invariance Principle
- Control Lyapunov Functions and Feedback Synthesis
- Euler-Lagrange Formulation of Robotic Manipulator Dynamics
- Linear Matrix Inequalities (LMIs) in Control Design
- Backstepping and Recursive Lyapunov Construction for Cascaded Systems