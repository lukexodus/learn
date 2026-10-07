## Ordinary Differential Equations for Dynamic Systems


### Foundations: What ODEs Model

An **ordinary differential equation (ODE)** relates a function to its derivatives with respect to a single independent variable (typically time $t$). In robotics and control, ODEs describe how a system's state evolves continuously over time:

$$\dot{x}(t) = f(x(t), u(t), t)$$

where $x \in \mathbb{R}^n$ is the state vector (e.g., position, velocity, joint angles), $u$ is a control input, and $f$ defines the system dynamics.

**Key Points**

- The **order** of an ODE is the highest derivative present. Newton's second law, $m\ddot{x} = F$, is second-order; it is standard practice to convert higher-order ODEs into an equivalent system of first-order ODEs by introducing velocity as an auxiliary state: $\dot{x}=v,\ \dot{v}=F/m$.
- A system is **autonomous** if $f$ does not depend explicitly on $t$ (only on $x$ and $u$) — most robot dynamics models are treated as autonomous or control-affine autonomous systems.
- A **linear** ODE has $f(x) = Ax$ (plus possibly $Bu$); a **nonlinear** ODE has $f$ containing nonlinear terms in $x$ (e.g., $\sin(x)$ in pendulum dynamics, or cross-product terms in rigid-body rotational dynamics).

### Linear Systems and Analytical Solutions

For a linear time-invariant (LTI) system $\dot{x} = Ax$, the solution has closed form:

$$x(t) = e^{At}x(0)$$

where $e^{At}$ is the matrix exponential.

**Key Points**

- Using the eigendecomposition $A = V\Lambda V^{-1}$ (see eigendecomposition), $e^{At} = Ve^{\Lambda t}V^{-1}$, where $e^{\Lambda t}$ is diagonal with entries $e^{\lambda_i t}$ — reducing the matrix exponential to $n$ independent scalar exponentials along eigenvector directions.
- **Stability** is determined entirely by the eigenvalues of $A$: if all eigenvalues have negative real part, $x(t) \to 0$ as $t \to \infty$ (asymptotically stable); if any eigenvalue has positive real part, the system diverges; purely imaginary eigenvalues (zero real part) produce sustained oscillation (marginal stability).
- For $\dot{x} = Ax + Bu$ (linear control systems), the solution becomes $x(t) = e^{At}x(0) + \int_0^t e^{A(t-\tau)}Bu(\tau)\,d\tau$ — the basis of linear control theory (e.g., LQR, pole placement).

**Example**

A damped spring-mass system, $m\ddot{x} + c\dot{x} + kx = 0$, converted to state-space form with $x_1 = x$, $x_2 = \dot{x}$:

$$\begin{bmatrix}\dot{x}_1\\\dot{x}_2\end{bmatrix} = \begin{bmatrix}0 & 1\\ -k/m & -c/m\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix}$$

The eigenvalues of this matrix determine whether the system is underdamped (oscillatory decay, complex eigenvalues with negative real part), overdamped (pure decay, two negative real eigenvalues), or critically damped (repeated negative real eigenvalue).

### Nonlinear Dynamics and Linearization

Most real robotic systems (manipulator arms, mobile robot kinematics, aerial vehicle dynamics) are governed by nonlinear ODEs with no general closed-form solution.

**Key Points**

- **Equilibrium points** $x_{eq}$ satisfy $f(x_{eq}) = 0$ — points where the system, if placed there exactly, remains stationary.
- **Local linearization**: near an equilibrium, the nonlinear system can be approximated by its first-order Taylor expansion using the Jacobian of $f$: $\dot{\delta x} \approx J_f(x_{eq})\,\delta x$, where $\delta x = x - x_{eq}$. The eigenvalues of $J_f(x_{eq})$ then determine **local** stability of that equilibrium (Lyapunov's indirect/first method).
- Linearization is valid only in a neighborhood of the equilibrium; for large deviations, the nonlinear terms dominate and the linear approximation's stability conclusions may not hold.
- **Lyapunov's direct method** assesses global or regional stability without linearizing, by constructing a scalar "energy-like" function $V(x) > 0$ (zero only at equilibrium) such that $\dot{V}(x) = \nabla V \cdot f(x) \leq 0$ along trajectories — if $\dot V$ is strictly negative away from equilibrium, the equilibrium is asymptotically stable. This technique underlies stability proofs for many nonlinear robot controllers.

**Example**

The simple pendulum, $\ddot\theta + \frac{g}{L}\sin\theta = 0$, has equilibria at $\theta=0$ (hanging down, stable) and $\theta=\pi$ (inverted, unstable). Linearizing about $\theta=0$ using $\sin\theta \approx \theta$ gives the simple harmonic oscillator $\ddot\theta + \frac{g}{L}\theta = 0$, valid only for small-angle deviations.

### Numerical Integration Methods

Since most nonlinear robotic ODEs lack closed-form solutions, they must be integrated numerically to simulate or predict state evolution.

**Key Points**

- **Euler's method** (forward Euler): $x_{k+1} = x_k + h\,f(x_k, u_k)$, where $h$ is the timestep. Simple and computationally cheap (a single function evaluation per step) but only first-order accurate (global error $O(h)$), and can become numerically unstable for stiff systems or large $h$.
- **Runge-Kutta methods** (notably RK4) achieve higher accuracy by evaluating $f$ at multiple intermediate points within each step and combining them in a weighted average, achieving fourth-order accuracy (global error $O(h^4)$) at the cost of four function evaluations per step — a standard default for simulating robot dynamics and physics engines.
- **Implicit methods** (e.g., backward Euler) solve an implicit equation at each step (requiring root-finding or fixed-point iteration) but offer superior numerical stability for **stiff systems** (systems with widely varying time constants, common in systems with both fast electrical and slow mechanical dynamics).
- **Adaptive step-size solvers** (e.g., Dormand-Prince, used in many general-purpose ODE solvers) adjust $h$ dynamically to maintain a target error tolerance, balancing accuracy against computational cost — standard in scientific computing libraries (e.g., `scipy.integrate.solve_ivp`).
- Discretization introduces the choice between modeling in continuous time (ODEs) and the discrete-time state-space models actually implemented in digital robot controllers, which run at a fixed sample rate; the **zero-order hold** discretization is a standard technique for converting continuous linear dynamics into an exact discrete-time equivalent between sample instants.

### ODEs in Robot Dynamics and Control

**Key Points**

- **Rigid-body dynamics** are governed by the Newton-Euler or Euler-Lagrange equations, producing coupled nonlinear second-order ODEs in joint positions, commonly written in the manipulator equation form:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = \tau$$

where $M$ is the mass/inertia matrix, $C$ captures Coriolis/centrifugal effects, $G$ is gravitational torque, and $\tau$ is applied joint torque.

- **Forward dynamics** (given $\tau$, solve for $\ddot q$) requires inverting $M(q)$ and numerically integrating the resulting ODE — used in physics-based simulation.
- **Inverse dynamics** (given a desired trajectory $q(t)$, solve for required $\tau$) is algebraic (no integration needed) and is used directly in feedforward torque control (e.g., computed-torque control).
- Feedback control of nonlinear dynamic systems (e.g., PID, computed-torque control, sliding mode control) is designed and stability-analyzed by treating the closed-loop system as a new ODE (the original dynamics plus the control law) and applying Lyapunov-based stability analysis.

### Diagram: Numerical Integration Step (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Numerical Integration Step (svg_diagram)</text>
<line x1="50" y1="250" x2="460" y2="250" stroke="#999" stroke-width="1" />
<line x1="50" y1="250" x2="50" y2="40" stroke="#999" stroke-width="1" />
<text x="255" y="275" text-anchor="middle" font-size="12" fill="#555">time t</text>
<path d="M 60 220 C 150 60, 300 60, 450 180" fill="none" stroke="#2b8a3e" stroke-width="2.5" />
<text x="380" y="150" font-size="12" fill="#2b8a3e">true trajectory x(t)</text>
<circle cx="120" cy="180" r="4" fill="#2166ac" />
<text x="100" y="200" font-size="11" fill="#2166ac">x_k</text>
<line x1="120" y1="180" x2="220" y2="150" stroke="#b2182b" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="220" cy="150" r="4" fill="#b2182b" />
<text x="225" y="145" font-size="11" fill="#b2182b">x_(k+1) = x_k + h f(x_k)</text>
<line x1="220" y1="150" x2="320" y2="145" stroke="#b2182b" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="320" cy="145" r="4" fill="#b2182b" />
<text x="130" y="230" font-size="11" fill="#999">Euler steps drift from true curve; smaller h reduces error</text>
</svg>

### Diagram: ODE Analysis and Simulation Pipeline

```mermaid
flowchart TD
    A["Physical system"] --> B["Derive equations of motion (Newton-Euler / Euler-Lagrange)"]
    B --> C["Nonlinear ODE: x_dot = f(x, u, t)"]
    C --> D["Find equilibria: f(x_eq) = 0"]
    D --> E["Linearize via Jacobian at x_eq"]
    E --> F["Eigenvalue-based local stability"]
    C --> G["Numerical integration (Euler, RK4, adaptive solvers)"]
    G --> H["Simulated trajectory for control design / testing"]
    C --> I["Lyapunov function search"]
    I --> J["Global/regional stability guarantee"]
```

### Computational Considerations

- Fixed-step Euler integration is rarely adequate for production robot simulation due to accumulated discretization error and potential instability; RK4 or adaptive solvers are the practical standard.
- Stiff dynamic systems (common when simulating stiff contact forces or high-gain feedback loops) require implicit or specialized stiff solvers; using an explicit method on a stiff system can force an impractically small timestep or produce numerically unstable results.
- [Unverified] The appropriate integration timestep for a given robotic system depends on the system's fastest relevant time constant and the specific solver's stability region, and is typically determined empirically or via stability margin analysis rather than a fixed universal rule.

**Related Topics**

- Euler-Lagrange and Newton-Euler formulations of robot dynamics
- Lyapunov stability theory (direct and indirect methods)
- State-space representation and discretization (zero-order hold)
- Linear Quadratic Regulator (LQR) and pole placement control
- Numerical methods: Runge-Kutta family, implicit solvers, stiff ODE handling
- Model Predictive Control using discretized dynamics
- Partial differential equations for continuum/soft robotics
- Kalman filtering as state estimation over a dynamic system model