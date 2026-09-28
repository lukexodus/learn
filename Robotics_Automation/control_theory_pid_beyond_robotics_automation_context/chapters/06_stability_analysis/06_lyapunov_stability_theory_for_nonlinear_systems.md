## Lyapunov Stability Theory for Nonlinear Systems


### Overview

Lyapunov stability theory provides a framework for analyzing the stability of nonlinear dynamical systems **without solving their differential equations explicitly**. Introduced by Aleksandr Lyapunov, the method generalizes the energy-based intuition that a system settles to equilibrium if some scalar "energy-like" function continuously decreases along trajectories. This is foundational in robotics for analyzing controllers where linearization fails or is insufficiently informative (e.g., large-angle manipulator dynamics, legged locomotion, adaptive control).

### System Representation

Consider an autonomous nonlinear system:

$$\dot{x}=f(x),\quad f(0)=0$$

where $x\in\mathbb{R}^n$ is the state vector and the origin is an equilibrium point (any equilibrium can be shifted to the origin via change of variables).

### Definitions of Stability

**Key Points**

- **Stable (in the sense of Lyapunov)**: for every $\epsilon>0$, there exists $\delta>0$ such that $\|x(0)\|<\delta \Rightarrow \|x(t)\|<\epsilon$ for all $t\geq0$.
- **Asymptotically stable**: stable, and additionally $\|x(t)\|\to0$ as $t\to\infty$.
- **Exponentially stable**: asymptotically stable with a bound $\|x(t)\|\leq k\|x(0)\|e^{-\lambda t}$ for constants $k,\lambda>0$.
- **Globally asymptotically stable (GAS)**: asymptotic stability holds for any initial condition in $\mathbb{R}^n$, not just a local neighborhood.
- **Unstable**: fails the stability condition — trajectories can diverge from arbitrarily close initial conditions.

### Lyapunov's Direct (Second) Method

The core idea avoids solving $\dot{x}=f(x)$ by instead finding a scalar function $V(x)$ — a **Lyapunov function candidate** — satisfying certain sign conditions.

**Lyapunov Function Requirements**

A function $V:\mathbb{R}^n\to\mathbb{R}$ is a valid Lyapunov function candidate on a domain $D$ containing the origin if:

1. $V(0)=0$
2. $V(x)>0$ for all $x\in D\setminus\{0\}$ (positive definite)

**Stability Theorem (Lyapunov's Direct Method)**

Given such $V(x)$, compute its derivative along system trajectories:

$$\dot{V}(x)=\frac{\partial V}{\partial x}f(x)$$

| Condition on $\dot{V}(x)$ | Conclusion |
| --- | --- |
| $\dot{V}(x)\leq0$ in $D$ | Origin is stable |
| $\dot{V}(x)<0$ in $D\setminus\{0\}$ | Origin is asymptotically stable |
| $\dot{V}(x)<0$ for all $x\in\mathbb{R}^n\setminus\{0\}$, and $V(x)\to\infty$ as $\|x\|\to\infty$ (radially unbounded) | Origin is globally asymptotically stable |

**Critical Note**: This method proves stability if a suitable $V$ is *found* — failure to find one does **not** prove instability. Lyapunov's direct method is a sufficient, not necessary, test [Inference — this is a well-established theoretical caveat, standard in the nonlinear control literature].

### Worked Example: Pendulum with Damping

Consider a damped pendulum (relevant to robotic joint dynamics):

$$\ddot\theta+b\dot\theta+\frac{g}{L}\sin\theta=0$$

Define state variables $x_1=\theta$, $x_2=\dot\theta$:

$$\dot{x}_1=x_2,\quad \dot{x}_2=-b x_2-\frac{g}{L}\sin x_1$$

**Example**

Candidate Lyapunov function (total mechanical energy):

$$V(x)=\frac{1}{2}x_2^2+\frac{g}{L}(1-\cos x_1)$$

- $V(0)=0$, and $V(x)>0$ for $x\neq0$ locally (positive definite near origin).

Differentiate along trajectories:

$$\dot{V}=x_2\dot{x}_2+\frac{g}{L}\sin(x_1)\dot{x}_1=x_2\left(-bx_2-\frac{g}{L}\sin x_1\right)+\frac{g}{L}\sin(x_1)x_2$$



$$\dot{V}=-bx_2^2$$

**Output**: $\dot{V}=-bx_2^2\leq0$, proving **stability** (not yet asymptotic, since $\dot{V}=0$ whenever $x_2=0$ regardless of $x_1$). Asymptotic stability requires invoking **LaSalle's Invariance Principle** (below) to rule out trajectories that stay on the $x_2=0$ manifold indefinitely.

### LaSalle's Invariance Principle

When $\dot{V}(x)\leq0$ (only negative *semi*-definite, as in the pendulum example), LaSalle's principle extends the conclusion: trajectories converge to the **largest invariant set** contained within $\{x:\dot{V}(x)=0\}$.

For the damped pendulum, the set $\{x_2=0\}$ is analyzed for invariance: substituting $x_2=0$ into the dynamics gives $\dot{x}_2=-\frac{g}{L}\sin x_1$, which is nonzero unless $x_1=0$ (or $\pi$, an unstable equilibrium). Thus the only invariant subset is the origin, confirming **local asymptotic stability**.

```mermaid
flowchart TD
    A["Nonlinear system: xdot = f(x)"] --> B["Propose candidate V(x)"]
    B --> C["Check V(0)=0 and V(x) > 0 for x != 0"]
    C --> D["Compute Vdot(x) = dV/dx * f(x)"]
    D --> E{"Sign of Vdot(x)?"}
    E -->|"Vdot <= 0"| F["Stable; apply LaSalle if Vdot=0 on nontrivial set"]
    E -->|"Vdot < 0 strictly"| G["Asymptotically stable"]
    E -->|"Vdot indefinite"| H["Try a different V(x) candidate"]
    F --> I["Check largest invariant set in {Vdot=0}"]
    I --> G
```

### Lyapunov's Indirect (Linearization) Method

For local stability analysis near an equilibrium, linearize $f(x)$ via the Jacobian:

$$A=\left.\frac{\partial f}{\partial x}\right|_{x=0}$$

**Key Points**

- If all eigenvalues of $A$ have strictly negative real parts, the origin is **locally asymptotically stable** for the nonlinear system.
- If any eigenvalue has strictly positive real part, the origin is **unstable**.
- If eigenvalues lie on the imaginary axis with none having positive real part, linearization is **inconclusive** — the direct method (or higher-order analysis) is required.

This connects directly to classical linear stability analysis (eigenvalues, root locus) but only certifies *local* behavior, unlike direct-method GAS results.

### Control Lyapunov Functions (CLFs)

In control design (as opposed to pure analysis), a **Control Lyapunov Function** is used to synthesize a stabilizing controller: given $\dot{x}=f(x)+g(x)u$, find $V(x)$ and a control law $u(x)$ such that $\dot{V}<0$ is enforced by choice of $u$. This underlies:

- **Sontag's formula** for CLF-based feedback synthesis
- **Backstepping** control design for cascaded nonlinear systems
- **Sliding mode control**, where $V$ is often chosen as the squared distance to a sliding surface

### Relevance to Robotics & Automation

**Key Points**

- **Manipulator control**: PD control with gravity compensation for robotic arms is commonly proven stable via a Lyapunov function combining kinetic energy and a quadratic position-error term.
- **Adaptive control**: parameter update laws (e.g., in adaptive robot control with uncertain payload mass) are explicitly derived by choosing $V$ to include a parameter-error term, ensuring $\dot{V}\leq0$ drives both tracking error and parameter estimates appropriately.
- **Legged locomotion and balance**: Lyapunov-based methods underpin formal stability certificates for underactuated bipedal/quadrupedal systems, often combined with **Control Barrier Functions (CBFs)** for safety constraints.
- Behavior of Lyapunov-based controllers under actuator saturation, discretization (digital implementation), or unmodeled friction may deviate from the continuous-time theoretical guarantee (behavior may vary depending on implementation fidelity).

### Common Difficulties

**Conclusion**: The primary practical challenge in applying Lyapunov theory is that **there is no general algorithm for constructing $V(x)$** for arbitrary nonlinear systems. Common candidate structures include:

- Quadratic forms $V=x^TPx$ (natural for systems near-linear or with known structure)
- Physical energy functions (kinetic + potential, as in mechanical systems)
- Sum-of-squares (SOS) programming — a modern computational technique that searches for polynomial Lyapunov functions via convex optimization [Unverified — SOS tooling and applicability vary significantly by system and solver, and results are problem-dependent]

**Related Topics**

- LaSalle's Invariance Principle (extended treatment)
- Control Barrier Functions and Safety-Critical Control
- Backstepping Control Design for Cascaded Systems
- Sliding Mode Control and Reaching Conditions
- Sum-of-Squares Programming for Lyapunov Function Search
- Input-to-State Stability (ISS) for Systems with Disturbances
- Adaptive Control with Lyapunov-Based Parameter Estimation