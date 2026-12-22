## Automatic Differentiation


### Overview

**Automatic Differentiation (AD)**, also called algorithmic differentiation, is a family of techniques that computes exact derivatives of functions expressed as computer programs. AD applies the chain rule systematically to the elementary operations (addition, multiplication, `sin`, `exp`, and so on) that make up a program, producing derivatives accurate to machine precision with a cost that is a small constant multiple of the cost of evaluating the function itself.

AD differs from the other two common ways of obtaining derivatives:

| Approach | Mechanism | Accuracy | Cost for $f:\mathbb{R}^n \to \mathbb{R}^m$ | Main Drawback |
| --- | --- | --- | --- | --- |
| **Symbolic differentiation** | Manipulates closed-form expressions | Exact | Can suffer expression swell | Expressions grow exponentially; poor fit for control flow and loops |
| **Numerical (finite) differences** | $\dfrac{f(x + h) - f(x)}{h}$ | Approximate (truncation + round-off) | $n + 1$ function evaluations for a full gradient | Step-size sensitivity; accuracy limited to roughly half the digits of machine precision for forward differences |
| **Automatic differentiation** | Chain rule on elementary operations | Exact up to floating point | Forward: $O(n)$ passes for a Jacobian; reverse: $O(m)$ passes | Requires access to program structure; reverse mode needs memory |

In robotics and automation, derivatives are needed constantly: Jacobians for inverse kinematics and visual servoing, gradients and Hessians for trajectory optimization and nonlinear model predictive control, sensitivities for system identification, linearizations for extended Kalman filters and iLQR, and gradients for training learned models and policies.

**Key Points**

- AD computes exact derivatives of the *program as written*, including loops, branches, and subroutines, without symbolic expression swell or step-size tuning.
- **Forward mode** propagates derivatives alongside values and suits functions with few inputs and many outputs; **reverse mode** propagates adjoints backward and suits functions with many inputs and few outputs (such as scalar losses).
- Reverse mode is the algorithm behind backpropagation in deep learning.
- Practical AD frameworks trade off memory, speed, and flexibility through tape-based, source-transformation, or operator-overloading implementations.

---

### Mathematical Foundations

#### Computational Graphs and the Chain Rule

Any program that evaluates $y = f(x)$ can be decomposed into a sequence of **elementary operations** producing **intermediate variables** $v_i$:

$$v_{i-n} = x_i \;\; (i = 1, \dots, n), \qquad v_i = \varphi_i\big(v_j : j \prec i\big) \;\; (i = 1, \dots, l), \qquad y_{m-i} = v_{l-i}$$

Here $j \prec i$ means that $v_i$ depends directly on $v_j$. This sequence (the **evaluation trace** or **Wengert list**) forms a directed acyclic graph called the **computational graph**. The chain rule states that the derivative of an output with respect to an input is the sum, over all paths through the graph, of the product of local partial derivatives along each path.

#### Jacobian Structure

For $f:\mathbb{R}^n \to \mathbb{R}^m$, the Jacobian is:

$$J(x) = \frac{\partial f}{\partial x} \in \mathbb{R}^{m \times n}, \qquad J_{ij} = \frac{\partial f_i}{\partial x_j}$$

AD does not usually form $J$ explicitly. Instead it computes products of $J$ with vectors:

- **Jacobian-vector product (JVP):** $J\,\dot{x}$ for a seed direction $\dot{x} \in \mathbb{R}^n$ (forward mode).
- **Vector-Jacobian product (VJP):** $\bar{y}^\top J$ for a seed covector $\bar{y} \in \mathbb{R}^m$ (reverse mode).

---

### Forward Mode

Forward mode attaches a **tangent** $\dot{v}_i = \frac{\partial v_i}{\partial x}\dot{x}$ to each intermediate variable and propagates it with the value:

$$\dot{v}_i = \sum_{j \prec i} \frac{\partial \varphi_i}{\partial v_j}\, \dot{v}_j$$

One forward pass with seed $\dot{x} = e_k$ (the $k$-th unit vector) yields the $k$-th column of the Jacobian. A full Jacobian therefore needs $n$ passes, each costing a small constant multiple of the original function evaluation.

#### Dual Numbers

Forward mode is equivalent to arithmetic on **dual numbers** $a + b\varepsilon$ with $\varepsilon^2 = 0$. Evaluating $f(a + \varepsilon)$ gives:

$$f(a + \varepsilon) = f(a) + f'(a)\,\varepsilon$$

so the coefficient of $\varepsilon$ is the derivative. Operations follow from the algebra:

$$(a + b\varepsilon)(c + d\varepsilon) = ac + (ad + bc)\varepsilon, \qquad \sin(a + b\varepsilon) = \sin a + b\cos a \;\varepsilon$$

#### Worked Example: Forward Mode by Hand

**Example**

Compute $f(x_1, x_2) = x_1 x_2 + \sin(x_1)$ and $\partial f / \partial x_1$ at $(x_1, x_2) = (2, 3)$, seeding $\dot{x}_1 = 1$, $\dot{x}_2 = 0$.

| Step | Operation | Value | Tangent |
| --- | --- | --- | --- |
| $v_1$ | $x_1$ | $2$ | $1$ |
| $v_2$ | $x_2$ | $3$ | $0$ |
| $v_3$ | $v_1 v_2$ | $6$ | $\dot{v}_1 v_2 + v_1 \dot{v}_2 = 3$ |
| $v_4$ | $\sin v_1$ | $\sin 2 \approx 0.9093$ | $\cos(v_1)\,\dot{v}_1 = \cos 2 \approx -0.4161$ |
| $v_5$ | $v_3 + v_4$ | $\approx 6.9093$ | $3 - 0.4161 = 2.5839$ |

**Output**

$$f(2, 3) \approx 6.9093, \qquad \frac{\partial f}{\partial x_1} = x_2 + \cos x_1 \approx 2.5839$$

The result matches the analytic derivative $x_2 + \cos(x_1)$.

#### Minimal Dual-Number Implementation

```python
import math

class Dual:
    def __init__(self, val, dot=0.0):
        self.val, self.dot = val, dot

    def _lift(self, o):
        return o if isinstance(o, Dual) else Dual(o, 0.0)

    def __add__(self, o):
        o = self._lift(o); return Dual(self.val + o.val, self.dot + o.dot)
    __radd__ = __add__

    def __mul__(self, o):
        o = self._lift(o)
        return Dual(self.val * o.val, self.dot * o.val + self.val * o.dot)
    __rmul__ = __mul__

    def __sub__(self, o):
        o = self._lift(o); return Dual(self.val - o.val, self.dot - o.dot)

    def __truediv__(self, o):
        o = self._lift(o)
        return Dual(self.val / o.val,
                    (self.dot * o.val - self.val * o.dot) / o.val ** 2)

def sin(x): return Dual(math.sin(x.val), math.cos(x.val) * x.dot)
def exp(x): return Dual(math.exp(x.val), math.exp(x.val) * x.dot)

def f(x1, x2):
    return x1 * x2 + sin(x1)

# d f / d x1 at (2, 3): seed x1 with tangent 1
out = f(Dual(2.0, 1.0), Dual(3.0, 0.0))
print(out.val, out.dot)
```

**Output**

```plaintext
6.909297426825682 2.5838531634528574
```

---

### Reverse Mode

Reverse mode first executes the program forward while recording the computational graph (or the operations and needed intermediate values), then sweeps backward propagating **adjoints** $\bar{v}_i = \partial y / \partial v_i$, the sensitivity of the chosen output with respect to each intermediate variable:

$$\bar{v}_j \mathrel{+}= \bar{v}_i \, \frac{\partial \varphi_i}{\partial v_j} \quad \text{for each } j \prec i$$

One backward pass with seed $\bar{y} = e_k$ produces the $k$-th **row** of the Jacobian. For a scalar function ($m = 1$), a single backward pass yields the **entire gradient**, at a cost that is a small constant multiple of one function evaluation, regardless of $n$. This is often called the **cheap gradient principle**; commonly cited bounds place the cost of the gradient at roughly 3 to 5 times the cost of evaluating the function (implementation-dependent).

The price is memory: the backward sweep needs intermediate values from the forward pass, so storage typically grows in proportion to the number of operations executed.

#### Worked Example: Reverse Mode by Hand

**Example**

For the same function $f(x_1, x_2) = x_1 x_2 + \sin(x_1)$ at $(2, 3)$:

*Forward sweep (record values):* $v_1 = 2$, $v_2 = 3$, $v_3 = v_1 v_2 = 6$, $v_4 = \sin v_1 \approx 0.9093$, $v_5 = v_3 + v_4 \approx 6.9093$.

*Backward sweep* (seed $\bar{v}_5 = 1$, all other adjoints initialized to 0):

| Step | Adjoint Update |
| --- | --- |
| $v_5 = v_3 + v_4$ | $\bar{v}_3 \mathrel{+}= \bar{v}_5 = 1$; $\bar{v}_4 \mathrel{+}= \bar{v}_5 = 1$ |
| $v_4 = \sin v_1$ | $\bar{v}_1 \mathrel{+}= \bar{v}_4 \cos v_1 = \cos 2 \approx -0.4161$ |
| $v_3 = v_1 v_2$ | $\bar{v}_1 \mathrel{+}= \bar{v}_3 v_2 = 3$; $\bar{v}_2 \mathrel{+}= \bar{v}_3 v_1 = 2$ |

**Output**

$$\nabla f(2, 3) = [\bar{v}_1,\; \bar{v}_2] \approx [2.5839,\; 2.0]$$

Both partial derivatives come from a single backward pass, whereas forward mode required one pass per input.

```mermaid
flowchart LR
    subgraph Forward Sweep
        X1[x1] --> M[v3 = x1 * x2]
        X2[x2] --> M
        X1 --> S[v4 = sin x1]
        M --> A[v5 = v3 + v4]
        S --> A
    end
    subgraph Backward Sweep
        A2[adj v5 = 1] --> M2[adj v3 = 1]
        A2 --> S2[adj v4 = 1]
        S2 --> X1b[adj x1 += cos x1]
        M2 --> X1c[adj x1 += x2]
        M2 --> X2b[adj x2 += x1]
    end
```

#### Minimal Tape-Based Reverse Mode

```python
import math

class Var:
    """Scalar reverse-mode node. Each node stores parents and local partials."""
    def __init__(self, val, parents=()):
        self.val = val
        self.parents = parents      # tuple of (parent_node, local_partial)
        self.grad = 0.0

    def __add__(self, o):
        o = o if isinstance(o, Var) else Var(o)
        return Var(self.val + o.val, ((self, 1.0), (o, 1.0)))
    __radd__ = __add__

    def __mul__(self, o):
        o = o if isinstance(o, Var) else Var(o)
        return Var(self.val * o.val, ((self, o.val), (o, self.val)))
    __rmul__ = __mul__

def sin(x):
    return Var(math.sin(x.val), ((x, math.cos(x.val)),))

def backward(out):
    # Topological order via DFS, then reverse sweep
    order, seen = [], set()
    def visit(n):
        if id(n) in seen: return
        seen.add(id(n))
        for p, _ in n.parents: visit(p)
        order.append(n)
    visit(out)
    out.grad = 1.0
    for node in reversed(order):
        for parent, partial in node.parents:
            parent.grad += node.grad * partial

x1, x2 = Var(2.0), Var(3.0)
y = x1 * x2 + sin(x1)
backward(y)
print(y.val, x1.grad, x2.grad)
```

**Output**

```plaintext
6.909297426825682 2.5838531634528574 2.0
```

---

### Choosing Between Forward and Reverse Mode

The cost to build a full Jacobian $J \in \mathbb{R}^{m \times n}$:

| Mode | Passes Needed | Cost (in function evaluations, approximate) | Best When |
| --- | --- | --- | --- |
| **Forward** | $n$ (one per input) | $\approx n \cdot c_f$ | $n \ll m$, or $n$ small (for example a 6-DoF pose) |
| **Reverse** | $m$ (one per output) | $\approx m \cdot c_r$ | $m \ll n$ (scalar losses, many parameters) |

where $c_f$ and $c_r$ are the (implementation-dependent) overheads of a forward and reverse pass. For square or moderately sized Jacobians (such as robot kinematics with a handful of joints), forward mode often wins because it needs no tape and has lower overhead.

**Hessians** ($\nabla^2 f$ for scalar $f$) are obtained by composing modes:

- **Forward-over-reverse:** differentiate the reverse-mode gradient in forward mode. This is usually the most efficient way to get Hessian-vector products and full Hessians.
- **Reverse-over-reverse:** flexible but more memory-hungry.
- **Forward-over-forward:** simple but costs $O(n^2)$ passes for a dense Hessian.

A **Hessian-vector product** $\nabla^2 f(x)\, v$ costs only a small constant multiple of a function evaluation, so Newton-CG and trust-region methods can use exact curvature without ever forming the Hessian.

---

### Implementation Strategies

| Strategy | How It Works | Advantages | Disadvantages | Examples |
| --- | --- | --- | --- | --- |
| **Operator overloading** | Overloaded arithmetic records operations at runtime (dynamic tape) | Flexible; handles native control flow; easy to adopt | Runtime overhead; tape memory; harder to optimize globally | PyTorch autograd, ADOL-C, autograd |
| **Source transformation** | Compiler or preprocessor generates derivative code | Fast, optimizable; no runtime tape for forward mode | Harder tooling; language restrictions | Tapenade, Enzyme (LLVM-level), Zygote.jl |
| **Tracing and functional transformation** | Program is traced into an IR and transformed (`grad`, `jvp`, `vjp`) | Composable transformations; compiles well (XLA/JIT) | Restrictions on data-dependent Python control flow when tracing | JAX |
| **Code generation from symbolic graphs** | Symbolic expression graphs (SX/MX) are differentiated and emitted as C | Very fast, allocation-free code for embedded deployment | Model must be expressible in the symbolic framework | CasADi |
| **Template-based (C++)** | Scalar types replaced by templated AD types | Works with existing generic C++ code | Compile times; code must be templated | Eigen with autodiff, Ceres `Jet`, Drake `AutoDiffXd` |

Behavior and performance differ across implementations and versions.

#### Memory Management in Reverse Mode

Reverse mode stores intermediate values. Strategies to control memory:

- **Checkpointing (rematerialization):** store values only at selected points and recompute segments during the backward sweep, trading extra computation for memory. For a computation of $T$ sequential steps, storing $O(\sqrt{T})$ checkpoints gives roughly one extra forward pass in exchange for $O(\sqrt{T})$ memory, and recursive schemes such as **binomial checkpointing (Revolve)** achieve optimal trade-offs for a given budget.
- **Reversible computation:** design steps so intermediates can be reconstructed from outputs.
- **Implicit function theorem for solves:** do not differentiate *through* iterations; differentiate the fixed-point or optimality condition instead (see the section on differentiating through solvers).

---

### Higher-Order and Vectorized Differentiation

- **Taylor-mode AD** propagates truncated Taylor series, giving derivatives of arbitrary order efficiently for functions of a scalar variable, such as ODE-solution Taylor coefficients.
- **Batching (`vmap`-style)** applies a derivative computation across many inputs (for example many trajectory points or many rollouts) in a vectorized fashion.
- **Sparsity exploitation:** Jacobians in trajectory optimization are typically **block-banded** or sparse. **Graph coloring** groups structurally orthogonal columns (or rows) so that one forward (or reverse) pass recovers multiple columns at once, reducing the number of passes from $n$ to the chromatic number of the sparsity pattern's column-intersection graph. Tools for sparsity detection and coloring are available in several frameworks.

---

### Differentiating Through Algorithms

#### Control Flow

AD differentiates the execution path taken for the given input. Branches (`if`), loops, and recursion are handled naturally because the trace records only what executed. The consequence is that AD yields the derivative of the *particular path*, so derivatives at points where control flow changes (for example `abs(x)` at 0, or `max`) are one-sided or arbitrary conventions rather than true derivatives.

#### Non-Differentiable Operations

Contact, `sign`, `floor`, `argmax`, and thresholding produce zero or undefined gradients almost everywhere. Common remedies include:

- **Smoothing** (`tanh`, softplus, log-sum-exp) with a temperature parameter.
- **Straight-through estimators** or surrogate gradients in learning.
- **Analytical or implicit contact gradients** from the complementarity structure instead of unrolled derivatives.
- **Stochastic smoothing** (randomized smoothing) [Inference: gradient quality then depends on the smoothing scale and sample count].

#### Differentiating Through Iterative Solvers and ODE Integrators

Unrolling an iterative solver (for example a Newton loop or a physics engine's constraint solver) and differentiating through every iteration is possible but can be costly and can yield unstable or biased gradients if the solver is not converged. Alternatives:

- **Implicit differentiation.** If a solver returns $z^*(\theta)$ satisfying $F(z^*, \theta) = 0$, the implicit function theorem gives:

$$\frac{\partial z^*}{\partial \theta} = -\left(\frac{\partial F}{\partial z}\right)^{-1} \frac{\partial F}{\partial \theta}$$

Reverse mode needs only a linear solve with $\left(\partial F / \partial z\right)^\top$, independent of the number of solver iterations.

- **Adjoint sensitivity for ODEs.** For $\dot{x} = f(x, \theta, t)$, the adjoint state $\lambda(t)$ satisfies a backward-in-time ODE, giving gradients of a terminal or integral cost with respect to $\theta$ with memory independent of the number of integration steps (but requiring care about numerical consistency between the continuous adjoint and the discrete forward solve).
- **Discretize-then-differentiate vs. differentiate-then-discretize:** the first gives gradients exactly consistent with the discrete model (preferred for optimization), while the second can give slightly inconsistent gradients that harm line-search convergence.
- **KKT-based differentiation of optimization layers** differentiates the optimality conditions of an inner QP or NLP, enabling optimization problems to be embedded as layers (for example differentiable MPC).

```mermaid
flowchart TD
    A[Need gradient through a computation] --> B{Contains an iterative solver or fixed point?}
    B -- No --> C[Standard forward or reverse AD]
    B -- Yes --> D{Converged solution with smooth optimality condition?}
    D -- Yes --> E[Implicit differentiation: one linear solve]
    D -- No --> F{Few iterations, unrolling is the model?}
    F -- Yes --> G[Unroll and differentiate, with checkpointing]
    F -- No --> H[Smooth or relax the problem, then apply implicit differentiation]
```

---

### Worked Example: Robot Kinematics Jacobian with JAX

**Example**

A planar 2-link arm with link lengths $l_1, l_2$ has end-effector position:

$$p(q) = \begin{bmatrix} l_1 \cos q_1 + l_2 \cos(q_1 + q_2) \\ l_1 \sin q_1 + l_2 \sin(q_1 + q_2) \end{bmatrix}$$

The analytic Jacobian is:

$$J(q) = \begin{bmatrix}
-l_1 \sin q_1 - l_2 \sin(q_1 + q_2) & -l_2 \sin(q_1 + q_2) \\
l_1 \cos q_1 + l_2 \cos(q_1 + q_2) & l_2 \cos(q_1 + q_2)
\end{bmatrix}$$

The same Jacobian, and an inverse-kinematics solver built on it, follow from AD without deriving anything by hand:

```python
import jax
import jax.numpy as jnp

L1, L2 = 1.0, 0.8

def fk(q):
    x = L1 * jnp.cos(q[0]) + L2 * jnp.cos(q[0] + q[1])
    y = L1 * jnp.sin(q[0]) + L2 * jnp.sin(q[0] + q[1])
    return jnp.array([x, y])

jac_fk = jax.jacfwd(fk)          # forward mode: 2 inputs, 2 outputs

q = jnp.array([0.4, 0.9])
J_ad = jac_fk(q)

# Analytic reference
s1, c1 = jnp.sin(q[0]), jnp.cos(q[0])
s12, c12 = jnp.sin(q[0] + q[1]), jnp.cos(q[0] + q[1])
J_true = jnp.array([[-L1 * s1 - L2 * s12, -L2 * s12],
                    [ L1 * c1 + L2 * c12,  L2 * c12]])
print("max |J_ad - J_true| =", float(jnp.max(jnp.abs(J_ad - J_true))))

# Damped least-squares inverse kinematics using the AD Jacobian
@jax.jit
def ik_step(q, target, lam=1e-3):
    err = target - fk(q)
    J = jac_fk(q)
    dq = jnp.linalg.solve(J.T @ J + lam * jnp.eye(2), J.T @ err)
    return q + dq

target = jnp.array([1.2, 0.9])
q_i = jnp.array([0.1, 0.1])
for _ in range(30):
    q_i = ik_step(q_i, target)
print("IK solution:", q_i, "-> position", fk(q_i))
```

**Output** (approximate; float32 by default in JAX, so agreement is at roughly 1e-7)

```plaintext
max |J_ad - J_true| = ~1e-7 (float32 round-off level)
IK solution: [joint angles reaching the target]
position: approximately [1.2, 0.9]
```

---

### Worked Example: Gradient of a Trajectory Cost with Reverse Mode

**Example**

For a discrete-time system $x_{k+1} = F(x_k, u_k)$ with cost $J(u_{0:N-1}) = \sum_{k} \ell(x_k, u_k) + \ell_N(x_N)$, reverse-mode AD through the rollout yields the gradient with respect to all $N \cdot n_u$ controls at a cost of about one extra pass. This is the computation known as **backpropagation through time** in learning and as the **adjoint method** in optimal control.

```python
import jax
import jax.numpy as jnp

dt = 0.05

def step(x, u):
    # Pendulum: x = [theta, omega]; damped, torque-actuated
    th, om = x
    return jnp.array([th + dt * om,
                      om + dt * (-9.81 * jnp.sin(th) - 0.1 * om + u[0])])

def rollout_cost(U, x0, target):
    def body(x, u):
        x_next = step(x, u)
        stage = 0.01 * jnp.sum(u ** 2) + jnp.sum((x_next - target) ** 2)
        return x_next, stage
    _, stage_costs = jax.lax.scan(body, x0, U)
    return jnp.sum(stage_costs)

grad_fn = jax.jit(jax.grad(rollout_cost))       # d cost / d U, reverse mode

N = 100
U = jnp.zeros((N, 1))
x0 = jnp.array([0.0, 0.0])
target = jnp.array([jnp.pi, 0.0])

for it in range(200):                            # plain gradient descent
    U = U - 0.01 * grad_fn(U, x0, target)

print("Final cost:", float(rollout_cost(U, x0, target)))
```

**Output** (approximate; depends on step size and iteration count)

```plaintext
Final cost: decreases compared with the zero-control initial guess,
            reflecting an improved swing-up attempt.
```

Second-order methods can use `jax.hessian` (forward-over-reverse) or Hessian-vector products to accelerate convergence.

---

### Applications in Robotics and Automation

| Application | Role of AD |
| --- | --- |
| **Kinematics and dynamics** | Jacobians of forward kinematics; derivatives of rigid-body algorithms (RNEA, ABA, CRBA) for gradient-based control (rigid-body dynamics libraries offer analytical derivatives, and AD is commonly used to cross-check them) |
| **Trajectory optimization and NMPC** | Exact Jacobians and Hessians of dynamics and constraints for SQP and interior-point solvers (CasADi, acados) |
| **iLQR / DDP** | Dynamics linearization $f_x, f_u$ and cost expansions without manual derivation |
| **State estimation** | Jacobians for EKF, iterated EKF, and factor-graph optimization (for example on-manifold Jacobians in SLAM and bundle adjustment through Ceres `Jet`-style types) |
| **System identification** | Gradients of prediction error with respect to physical parameters |
| **Differentiable simulation** | Gradients through physics for policy optimization and design optimization |
| **Differentiable rendering and vision** | Gradients from images to poses and scene parameters |
| **Learning** | Backpropagation for neural network policies, dynamics models, and perception |
| **Sensitivity analysis and calibration** | Derivatives of outputs with respect to sensor or kinematic parameters |

#### Derivatives on Manifolds

Rotations and poses live on manifolds (SO(3), SE(3)), so a naive derivative with respect to matrix entries or quaternion components does not respect the constraint. Practitioners differentiate with respect to a **local tangent-space perturbation** $\delta \in \mathbb{R}^3$ (for example $R \exp([\delta]_\times)$) and use the resulting minimal Jacobians in optimization and filtering. Quaternion components should not be treated as free optimization variables without handling the unit-norm constraint. Libraries such as Sophus, manif, GTSAM, and Drake provide Lie-group types with AD-compatible Jacobians.

---

### Numerical Considerations and Pitfalls

- **AD is exact for the program, not necessarily for the mathematics.** Derivatives of truncated series, iterative solvers, or discretized dynamics are derivatives of the computed approximation, which can differ from the derivative of the true underlying quantity (for example a solver stopped at a loose tolerance yields a gradient that inherits that error).
- **Non-differentiable points:** `abs`, `sqrt` at 0, `norm` at the zero vector, and `arccos` near $\pm 1$ can yield `NaN` or infinite derivatives. Use safe formulations (for example `sqrt(x**2 + eps)`), the "double where" pattern in masked computations, or special-case handling near singularities.
- **Small-angle singularities:** functions like $\sin\theta / \theta$ need series expansions near zero, and both the value and its derivative must use the stable branch.
- **Accumulation of round-off in long reverse sweeps:** adjoints can grow or decay exponentially through long or chaotic rollouts (**exploding and vanishing gradients**). Gradients through chaotic or contact-rich dynamics may be large and uninformative even when technically correct.
- **Aliasing and in-place mutation:** in-place array updates can invalidate stored intermediates in tape-based systems. Functional-style code avoids this.
- **Tracing pitfalls (JAX-style):** Python control flow that depends on traced values fails or gets frozen at trace time; use `jax.lax.cond`, `jax.lax.scan`, and similar structured primitives. Side effects inside traced functions do not behave as in ordinary Python.
- **Precision:** many accelerators and frameworks default to 32-bit floats; use 64-bit for optimization and estimation where conditioning matters. [Inference: whether 32 bits suffices depends on problem scaling and required accuracy.]
- **Cost expectations vary:** overhead factors depend on implementation, data types, compilation, and memory behavior; benchmark on the target problem.
- **Validation:** check AD outputs against finite differences (central differences with a step near $\epsilon_{\text{mach}}^{1/3}$ times the variable scale) or a complex-step derivative $f'(x) \approx \operatorname{Im} f(x + ih)/h$, which avoids subtractive cancellation and permits very small $h$ when the function is analytic.

```python
import numpy as np

def check_gradient(f, grad, x, eps=1e-6):
    """Compare an AD gradient with central finite differences."""
    g_ad = grad(x)
    g_fd = np.zeros_like(g_ad)
    for i in range(x.size):
        e = np.zeros_like(x); e[i] = eps
        g_fd[i] = (f(x + e) - f(x - e)) / (2 * eps)
    rel = np.linalg.norm(g_ad - g_fd) / (np.linalg.norm(g_fd) + 1e-12)
    return rel   # values around 1e-6 to 1e-8 indicate agreement
```

---

### Tools and Libraries

| Tool | Language | Mode / Strategy | Notes |
| --- | --- | --- | --- |
| **JAX** | Python | Forward and reverse via tracing (`jvp`, `vjp`, `grad`, `jacfwd`, `jacrev`, `hessian`) | Composable transforms, JIT via XLA, `vmap`; widely used for differentiable simulation and learning |
| **PyTorch (autograd)** | Python/C++ | Reverse (dynamic tape), forward-mode support (`torch.func`) | Dominant in deep learning; supports higher-order gradients |
| **TensorFlow (GradientTape)** | Python/C++ | Reverse (tape) | Graph and eager modes |
| **CasADi** | C++/Python/MATLAB | Forward and reverse on symbolic SX/MX graphs; C code generation | Standard for optimal control and NMPC |
| **Ceres Solver (`Jet`)** | C++ | Forward mode via templated dual numbers | Common in SLAM and bundle adjustment |
| **Eigen `autodiff`, `autodiff` library, CppAD** | C++ | Forward and reverse | Header-only and template-based options |
| **Drake (`AutoDiffXd`)** | C++/Python | Forward mode | Multibody dynamics and optimization |
| **Enzyme** | LLVM (C/C++/Rust/Julia) | Source-level transformation at IR level | High performance on optimized code |
| **Tapenade** | Fortran/C | Source transformation | Established in scientific computing |
| **ForwardDiff.jl, Zygote.jl, Enzyme.jl** | Julia | Forward, reverse, IR-level | Integrated with DifferentialEquations.jl |
| **ADOL-C** | C++ | Tape-based forward/reverse, higher order | Mature research tool |
| **Pinocchio** | C++/Python | Analytical derivatives of rigid-body algorithms, plus AD-compatible scalar types (CppAD, CasADi) | Fast robot dynamics derivatives |
| **MuJoCo MJX, Brax, Warp, Genesis-style simulators** | Python | Differentiable physics via JAX/Warp autodiff | Availability of gradients and their quality varies by contact model and version |

Available features and interfaces may differ across versions.

---

### Implementation Guidelines

- **Pick the mode from the shape of the problem.** Scalar objective with many parameters: reverse. Few inputs, many outputs (kinematic Jacobians, ODE sensitivities with few parameters): forward.
- **Use products, not full matrices, when possible.** JVPs, VJPs, and Hessian-vector products scale better than forming dense Jacobians and Hessians.
- **Exploit sparsity and structure.** Use coloring, block structure of time-staged problems, and specialized rigid-body derivative algorithms where available.
- **Prefer analytical or hand-optimized derivatives on the hottest embedded paths** when profiling shows AD overhead matters, and use AD as the verification oracle. For real-time deployment, code-generated derivatives (CasADi, acados, Enzyme-compiled code) avoid runtime tape allocation.
- **Control memory** in long horizons via checkpointing, chunked (multiple-shooting-style) rollouts, or implicit differentiation.
- **Test derivatives routinely:** unit-test AD-based gradients against finite differences or complex-step at random points, including near singularities.
- **Keep functions pure and array-oriented** to make transformation, vectorization, and compilation straightforward.
- **Handle manifolds explicitly** with tangent-space parameterizations.
- **Document smoothing and convention choices** at non-differentiable points so downstream optimizers know what gradients mean.

**Common pitfalls**

- Assuming AD gradients are meaningful through discontinuous or chaotic processes just because they are computed without error.
- Differentiating through a loosely converged solver instead of using implicit differentiation.
- Silent `NaN` gradients from `sqrt(0)`, `norm(0)`, or `0 * inf` patterns.
- Running out of memory on long reverse-mode rollouts without checkpointing.
- Using single precision for ill-conditioned optimization.
- Treating quaternion or rotation-matrix entries as unconstrained variables.
- Expecting identical performance across AD frameworks; measure on the actual workload.

---

### Conclusion

Automatic Differentiation gives exact, efficient derivatives of arbitrary numerical programs by applying the chain rule to elementary operations. Forward mode (dual numbers, JVPs) and reverse mode (adjoints, VJPs, backpropagation) cover complementary regimes, and their compositions yield Hessians and Hessian-vector products. For robotics and automation, AD removes the burden and error risk of hand-derived Jacobians and sensitivities across kinematics, dynamics, estimation, optimal control, and learning. Effective use depends on choosing the right mode, exploiting sparsity and structure, managing memory with checkpointing, differentiating iterative solvers implicitly, respecting manifold geometry, and validating gradients near non-smooth points.

**Key Points**

- AD is exact to floating-point precision and avoids both symbolic expression swell and finite-difference step-size problems.
- Forward mode costs one pass per input; reverse mode costs one pass per output, with memory as the trade-off.
- Hessian-vector products cost a small constant multiple of a function evaluation, enabling second-order methods without forming Hessians.
- Non-smooth operations, chaotic dynamics, and iterative solvers require deliberate treatment (smoothing, implicit differentiation, checkpointing).
- Code generation and structure exploitation make AD viable in real-time embedded optimization.

**Related Topics**

- Forward-Mode and Reverse-Mode Differentiation Internals
- Jacobians, Hessians, and Hessian-Vector Products
- Backpropagation Through Time and Adjoint Methods
- Implicit Differentiation and Differentiable Optimization Layers
- Checkpointing and Memory-Efficient Gradients
- Sparse Jacobian Detection and Graph Coloring
- Analytical Derivatives of Rigid-Body Dynamics
- Differentiable Simulation and Contact Gradients
- Lie Group Calculus and On-Manifold Jacobians
- Sequential Quadratic Programming and Nonlinear MPC
- Sensitivity Analysis for ODEs and DAEs