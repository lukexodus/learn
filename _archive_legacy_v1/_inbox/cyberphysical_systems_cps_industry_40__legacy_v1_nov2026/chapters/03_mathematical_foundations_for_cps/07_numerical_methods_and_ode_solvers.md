## Numerical Methods and ODE Solvers


### Overview and Role in CPS

Closed-form solutions exist only for a small class of models, so nearly every Cyber-Physical System (CPS) simulation, digital twin, estimator, or model-based controller relies on numerical algorithms. The central task is solving an **initial value problem (IVP)**: given $\dot y=f(t,y)$ and $y(t_0)=y_0$, compute $y(t)$ at later times. Around it sit supporting numerical tools: floating-point arithmetic, nonlinear solvers, linear algebra, and quadrature.

| CPS task | Numerical tool |
| --- | --- |
| Plant simulation, digital twin | Adaptive explicit or implicit ODE solvers |
| Hardware-in-the-loop (HIL) testing | Fixed-step solvers with bounded execution time |
| Mode switching, impacts, relays | Event detection and integrator restarts |
| Sampled-data controller design | Exact discretization via the matrix exponential |
| Constrained mechanisms, circuits | Differential-algebraic equation (DAE) solvers |
| Distributed thermal or fluid processes | Method of lines, stiff solvers |
| Parameter calibration | Sensitivity computation, nonlinear least squares |
| Co-simulation of subsystems | Master algorithms with coupling step control |

```mermaid
flowchart TD
    A["Model plus accuracy target"] --> B{"Stiff?"}
    B -->|"No"| C{"Real-time fixed step required?"}
    C -->|"Yes"| D["Fixed-step RK4 or lower order; choose h from fastest dynamics"]
    C -->|"No"| E["Adaptive explicit RK: RK45 or DOP853"]
    B -->|"Yes"| F{"Algebraic constraints?"}
    F -->|"Yes"| G["DAE solver: BDF (IDA, DASSL) or Radau"]
    F -->|"No"| H["Implicit: BDF, Radau, Rosenbrock; supply Jacobian"]
    D --> I{"Events or discontinuities?"}
    E --> I
    G --> I
    H --> I
    I -->|"Yes"| J["Event detection and restart at discontinuity"]
    I -->|"No"| K["Validate: tolerance study, order check, invariants"]
    J --> K
```

### Floating-Point Arithmetic and Error

Computers store real numbers in finite precision. IEEE 754 double precision uses 53 significant bits, giving **machine epsilon** $\varepsilon_{mach}=2^{-52}\approx2.2\times10^{-16}$ (the gap between 1 and the next representable number). Single precision has $\varepsilon_{mach}\approx1.2\times10^{-7}$.

**Error types**

- **Roundoff error:** from finite-precision arithmetic.
- **Truncation error:** from approximating an infinite or continuous process, such as cutting off a Taylor series or replacing a derivative by a difference.
- **Absolute error** $\lvert\hat x-x\rvert$ and **relative error** $\lvert\hat x-x\rvert/\lvert x\rvert$.

**Order of accuracy.** A method has order $p$ if its error scales as $O(h^p)$ in the step size $h$. Halving $h$ reduces the error by about $2^p$. The observed order from two runs is $p\approx\log_2(e_h/e_{h/2})$.

**Conditioning and stability.** The **condition number** $\kappa$ of a problem measures how much relative input perturbations are amplified into relative output error. An algorithm is **backward stable** if it returns the exact answer to a slightly perturbed problem. Roughly, forward error $\lesssim\kappa\times$ backward error.

**Typical pitfalls**

- **Catastrophic cancellation:** subtracting nearly equal numbers loses significant digits, for example $\sqrt{x+1}-\sqrt x$ for large $x$. Reformulate as $1/(\sqrt{x+1}+\sqrt x)$.
- **Non-associativity:** floating-point addition is not associative, and `0.1 + 0.2` is not exactly `0.3` in binary arithmetic. Summing many values benefits from compensated (Kahan) summation.
- **Step-size trade-off in finite differences:** forward differences have truncation error $O(h)$ and roundoff error about $\varepsilon_{mach}/h$, so a good step is near $\sqrt{\varepsilon_{mach}}\approx10^{-8}$ (scaled to the variable). Central differences (error $O(h^2)$) favor about $\varepsilon_{mach}^{1/3}\approx6\times10^{-6}$.

**Richardson extrapolation.** If a method of order $p$ gives results $A(h)$ and $A(h/2)$, then $\dfrac{2^pA(h/2)-A(h)}{2^p-1}$ eliminates the leading error term and estimates the true value.

### Nonlinear Equations and Root Finding

Solving $g(x)=0$ appears in equilibrium computation, implicit time stepping, and boundary-value problems.

| Method | Update | Convergence |
| --- | --- | --- |
| Bisection | Halve a bracketing interval | Linear (about 34 iterations for $10^{-10}$ relative interval reduction), always converges given a sign change |
| Newton | $x_{k+1}=x_k-g(x_k)/g'(x_k)$ | Quadratic near a simple root, needs derivative |
| Secant | Newton with finite-difference slope | Order $(1+\sqrt5)/2\approx1.618$ |
| Fixed-point | $x_{k+1}=\Phi(x_k)$ | Linear if $\Phi$ is a contraction ($\lvert\Phi'\rvert<1$) |

For systems $G(x)=0$, Newton's method solves $J(x_k)\,\delta=-G(x_k)$ and sets $x_{k+1}=x_k+\delta$, where $J=\partial G/\partial x$ is the **Jacobian** (matrix of first partial derivatives). Practical safeguards include line search or damping, Jacobian reuse across iterations, finite-difference or quasi-Newton (Broyden) Jacobian approximations, and a good initial guess. Newton can diverge or converge to an unintended root from a poor start.

**Example: Newton's method for $\sqrt2$** (solve $x^2-2=0$, $x_0=1$):

| Iteration | $x_k$ | Error |
| --- | --- | --- |
| 0 | 1.000000 | $4.1\times10^{-1}$ |
| 1 | 1.500000 | $8.6\times10^{-2}$ |
| 2 | 1.416667 | $2.5\times10^{-3}$ |
| 3 | 1.414216 | $2.1\times10^{-6}$ |
| 4 | 1.41421356 | $1.6\times10^{-12}$ |

The number of correct digits roughly doubles each step, which is the signature of quadratic convergence.

### Numerical Linear Algebra Essentials

Implicit ODE solvers, least squares, Kalman filters, and model predictive control repeatedly solve linear systems $Ax=b$.

- **LU factorization with partial pivoting** solves general square systems in $O(n^3)$ operations. Pivoting protects against growth of rounding errors.
- **Cholesky factorization** ($A=LL^\top$) handles symmetric positive definite matrices at about half the cost, and is used for covariance matrices.
- **QR factorization and SVD** solve least-squares problems stably. Forming $A^\top A$ squares the condition number and should be avoided for ill-conditioned problems.
- **Sparse and structured solvers** (banded, sparse LU, Krylov iterations such as conjugate gradient for symmetric positive definite systems and GMRES for general systems) are essential for large discretized models.
- **Matrix exponential** $e^{At}$ is computed robustly by scaling and squaring with Padé approximants, not by the raw Taylor series or by eigen-decomposition for non-normal matrices.

### Differentiation, Quadrature, and Interpolation

**Quadrature (numerical integration)**

- Trapezoidal rule: error $O(h^2)$.
- Simpson's rule: error $O(h^4)$.
- Gauss-Legendre quadrature with $m$ points integrates polynomials up to degree $2m-1$ exactly and is efficient for smooth integrands.
- Adaptive quadrature refines the mesh where the integrand varies quickly.

**Interpolation.** Cubic splines give smooth ($C^2$) curves through data and are common for lookup tables (efficiency maps, valve characteristics) and trajectories. High-degree polynomial interpolation on equally spaced nodes can oscillate wildly (Runge phenomenon), so low-degree splines or Chebyshev nodes are preferred.

**Complex-step differentiation.** For an analytic function, $f'(x)\approx\mathrm{Im}\,f(x+ih)/h$ with tiny $h$ (for example $10^{-20}$) avoids subtractive cancellation entirely, provided the code supports complex arithmetic.

### ODE Initial Value Problems: Theory of Numerical Solution

A numerical method advances $y_n\approx y(t_n)$ to $y_{n+1}\approx y(t_{n+1})$ with step $h=t_{n+1}-t_n$. Well-posedness of the underlying problem (unique solution depending continuously on data) is guaranteed when $f$ is locally Lipschitz in $y$.

**Key concepts**

- **Local truncation error (LTE):** the error made in one step assuming the previous value is exact. For a method of order $p$, LTE is $O(h^{p+1})$.
- **Global error:** accumulated error at a fixed final time, $O(h^p)$ for a convergent method of order $p$.
- **Convergence** requires **consistency** (LTE $\to0$ faster than $h$) and **stability** (errors do not grow uncontrollably). This is the Dahlquist equivalence principle for multistep methods, and it has an analogous statement for one-step methods.
- **Test equation.** Stability is analyzed on $\dot y=\lambda y$ with $\mathrm{Re}(\lambda)<0$. A one-step method gives $y_{n+1}=R(z)\,y_n$ with $z=h\lambda$, where $R$ is the **stability function**. The **region of absolute stability** is $\{z:\lvert R(z)\rvert\le1\}$. The exact solution multiplies by $e^{z}$ each step, so $R(z)$ should approximate $e^z$.

### One-Step Methods

**Explicit (forward) Euler**

$$y_{n+1}=y_n+h\,f(t_n,y_n)$$

Order 1 and $R(z)=1+z$. Its stability region is the disk $\lvert1+z\rvert\le1$. For real $\lambda<0$ this requires $h<2/\lvert\lambda\rvert$.

**Explicit Runge-Kutta (RK) methods.** A general $s$-stage method is

$$k_i=f\Big(t_n+c_ih,\ y_n+h\sum_{j<i}a_{ij}k_j\Big),\qquad y_{n+1}=y_n+h\sum_{i=1}^sb_ik_i$$

specified by a Butcher tableau $(A,b,c)$. Consistency requires $\sum b_i=1$. Explicit methods of order $p\le4$ need $p$ stages, while order 5 needs at least 6 stages (a known order barrier).

**Heun's method (explicit trapezoid, order 2):**

$$k_1=f(t_n,y_n),\quad k_2=f(t_n+h,\ y_n+hk_1),\quad y_{n+1}=y_n+\tfrac h2(k_1+k_2)$$

**Classical RK4 (order 4):**

$$k_1=f(t_n,y_n),\quad k_2=f\big(t_n+\tfrac h2,\ y_n+\tfrac h2k_1\big),\quad k_3=f\big(t_n+\tfrac h2,\ y_n+\tfrac h2k_2\big),\quad k_4=f(t_n+h,\ y_n+hk_3)$$



$$y_{n+1}=y_n+\tfrac h6(k_1+2k_2+2k_3+k_4)$$

Four function evaluations per step. Its real-axis stability limit is about $z>-2.785$, so $h\lesssim2.785/\lvert\lambda\rvert$, only modestly larger than that of Euler.

**Worked comparison on $\dot y=-y$, $y(0)=1$, $h=0.5$ to $t=1$** (exact $e^{-1}=0.3679$). Each method multiplies by $R(-0.5)$ per step:

| Method | $R(-0.5)$ | $y(1)$ | Error |
| --- | --- | --- | --- |
| Euler | 0.5 | 0.2500 | 0.118 |
| Heun | 0.625 | 0.3906 | 0.023 |
| RK4 | 0.6068 | 0.3682 | 0.0003 |

**Adaptive step-size control with embedded pairs.** An embedded RK pair computes two solutions of orders $p$ and $p-1$ from the same stages, and their difference estimates the local error. The error is scaled componentwise by a tolerance $\mathrm{atol}_i+\mathrm{rtol}\,\lvert y_i\rvert$, so an estimated error norm $\mathrm{err}\le1$ means the step is accepted. A standard controller is

$$h_{new}=h\cdot\min\Big(f_{max},\ \max\big(f_{min},\ \gamma\,\mathrm{err}^{-1/(q+1)}\big)\Big)$$

where $q$ is the order of the error-estimating formula, $\gamma\approx0.9$ is a safety factor, and $f_{min},f_{max}$ bound step changes. Rejected steps are retried with smaller $h$. The widely used **Dormand-Prince 5(4)** pair has the FSAL ("first same as last") property, reusing its last stage as the next step's first. Higher-order pairs (for example 8th-order DOP853) are efficient at tight tolerances for smooth problems, while low-order pairs (Bogacki-Shampine 3(2)) suit loose tolerances.

**Tolerance is not global error.** The user-specified tolerances control local error per step. Global error can be larger, grows with integration length and problem sensitivity, and should be checked by rerunning with tighter tolerances. Commonly documented defaults in popular libraries are `rtol` about $10^{-3}$ and `atol` about $10^{-6}$, but defaults may change between versions and are rarely adequate for validation studies.

**Dense output.** Many solvers provide a continuous interpolant within each step, allowing evaluation at arbitrary times and accurate event location without shortening steps.

### Multistep Methods

Multistep methods reuse past values and derivatives, needing one new function evaluation per step (explicit) or one implicit solve.

- **Adams-Bashforth (explicit):** AB2 is $y_{n+1}=y_n+h\big(\tfrac32f_n-\tfrac12f_{n-1}\big)$.
- **Adams-Moulton (implicit):** higher accuracy and stability than the explicit counterpart of the same order. Often combined with Adams-Bashforth as a predictor-corrector pair, suitable for non-stiff problems.
- **Backward differentiation formulas (BDF):** implicit methods designed for stiff problems. BDF1 is implicit Euler and BDF2 is

$$y_{n+1}-\tfrac43y_n+\tfrac13y_{n-1}=\tfrac23h\,f(t_{n+1},y_{n+1})$$

BDF methods are zero-stable for orders 1 to 6. Only orders 1 and 2 are A-stable, and orders 3 to 6 are A($\alpha$)-stable with shrinking angle $\alpha$. By Dahlquist's second barrier, no A-stable linear multistep method has order above 2.

Production codes (for example LSODE/CVODE-type solvers) vary both step size and order automatically and start with a low-order method because history is not available initially. Multistep methods handle discontinuities less gracefully than one-step methods because the stored history spans the discontinuity, so they must be restarted at events.

### Stiffness and Implicit Methods

A problem is **stiff** when stability, not accuracy, restricts the step size of an explicit method. This typically occurs when the Jacobian has eigenvalues with widely separated negative real parts (fast transients that decay quickly alongside slow dynamics of interest). Examples include electrical-mechanical coupling, chemical kinetics, thermal networks, and fine spatial discretizations.

**Example.** For $\dot y=-100\,y$ with $h=0.05$ ($z=-5$), integrated to $t=1$ (20 steps):

| Method | $R(-5)$ | Behavior |
| --- | --- | --- |
| Explicit Euler | $-4$ | $(-4)^{20}\approx1.1\times10^{12}$, diverges |
| RK4 | $\approx13.7$ | Diverges |
| Implicit Euler | $1/6$ | Decays monotonically, $(1/6)^{20}\approx3\times10^{-16}$ |
| Trapezoidal (Tustin) | $\approx-0.43$ | Decays with sign alternation |

The true solution decays to essentially zero ($e^{-100}\approx4\times10^{-44}$), so the implicit methods behave qualitatively correctly with a step that is 40 times larger than the accuracy alone would require for the slow scale.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 260" width="420" height="260" role="img">
<title>Stability regions of explicit and implicit Euler in the h-lambda plane (svg_diagram)</title>
<text x="210" y="16" text-anchor="middle" font-size="13" fill="currentColor">Euler stability regions in the z = h*lambda plane (svg_diagram)</text>
<line x1="20" y1="130" x2="410" y2="130" stroke="currentColor" stroke-width="1" />
<line x1="250" y1="40" x2="250" y2="230" stroke="currentColor" stroke-width="1" />
<text x="380" y="146" font-size="11" fill="currentColor">Re(z)</text>
<text x="256" y="52" font-size="11" fill="currentColor">Im(z)</text>
<circle cx="210" cy="130" r="40" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<circle cx="290" cy="130" r="40" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="150" y="82" font-size="11" fill="currentColor">explicit Euler: stable inside</text>
<text x="150" y="96" font-size="11" fill="currentColor">the shaded disk |1+z| &lt; 1</text>
<text x="262" y="200" font-size="11" fill="currentColor">implicit Euler: unstable only inside</text>
<text x="262" y="214" font-size="11" fill="currentColor">the dashed disk |1-z| &lt; 1</text>
<line x1="139" y1="123" x2="139" y2="137" stroke="currentColor" stroke-width="2" />
<text x="139" y="152" text-anchor="middle" font-size="10" fill="currentColor">-2.78 (RK4 limit)</text>
<text x="170" y="122" text-anchor="middle" font-size="10" fill="currentColor">-2</text>
<text x="250" y="122" text-anchor="middle" font-size="10" fill="currentColor">0</text>
</svg>

**Stability concepts for stiff problems**

- **A-stable:** the stability region contains the whole left half-plane. There is no step-size restriction for stable linear problems.
- **L-stable:** A-stable and $R(z)\to0$ as $z\to-\infty$, so very fast modes are damped immediately. Implicit Euler ($R=1/(1-z)$) is L-stable.
- The trapezoidal rule ($R=\frac{1+z/2}{1-z/2}$) is A-stable but not L-stable, since $R\to-1$. Very stiff transients can persist as undamped, sign-alternating oscillations (ringing).

**Families used for stiff problems:** BDF, Radau IIA (implicit Runge-Kutta, order 5 for the 3-stage version, L-stable), singly diagonally implicit RK (SDIRK), and Rosenbrock (linearly implicit) methods.

**Solving the implicit equations.** Each step requires solving $y_{n+1}=y_n+h\,f(t_{n+1},y_{n+1})$ (implicit Euler). Fixed-point iteration converges only if $h\,L<1$ for Lipschitz constant $L$, which defeats the purpose. Stiff solvers use **Newton iteration** with the iteration matrix $I-h\,J$, where $J=\partial f/\partial y$. Efficiency comes from reusing the Jacobian and its factorization across steps ("modified Newton"), supplying analytic or sparse Jacobians, and exploiting banded structure. Poor Jacobian information is a common cause of slow stiff integration.

**Choosing a solver family**

| Problem characteristic | Suitable choice |
| --- | --- |
| Smooth, non-stiff, moderate accuracy | Adaptive RK45, RK23 |
| Smooth, non-stiff, tight accuracy | DOP853, high-order Adams |
| Stiff, moderate to low accuracy | BDF |
| Stiff, higher accuracy | Radau, Rosenbrock, SDIRK |
| Unknown stiffness | Automatic switching (LSODA-type) |
| Algebraic constraints (DAE) | BDF with index handling (DASSL/IDA-type), Radau |
| Real-time, fixed step | Fixed-step RK (order 2 to 4) if non-stiff, or implicit fixed-step with a bounded number of Newton iterations |

### Structure-Preserving Integration

Some physical systems have invariants (energy, momentum, symplectic structure) that generic solvers do not respect.

**Example: Harmonic oscillator** $\dot x=v$, $\dot v=-x$ (energy $E=\tfrac12(x^2+v^2)$ is conserved).

- Explicit Euler multiplies the energy by exactly $(1+h^2)$ every step, so it grows without bound.
- Implicit Euler multiplies the energy by $1/(1+h^2)$ per step, so it damps artificially.
- The implicit midpoint rule and trapezoidal rule preserve quadratic invariants such as this energy exactly (up to solver tolerance and roundoff).
- The **Störmer-Verlet (leapfrog)** scheme is second-order, symplectic, and explicit for separable Hamiltonians. For $\ddot x=a(x)$:

$$v_{n+1/2}=v_n+\tfrac h2a(x_n),\quad x_{n+1}=x_n+h\,v_{n+1/2},\quad v_{n+1}=v_{n+1/2}+\tfrac h2a(x_{n+1})$$

Symplectic integrators keep energy error bounded over very long runs for conservative systems, unlike high-order general-purpose methods, whose energy error typically drifts. This matters for long-horizon simulation of oscillatory mechanical or electrical systems, though it does not apply when the model has significant dissipation or external forcing.

### Discontinuities, Events, and Hybrid Simulation

Real CPS models contain mode switches, saturation, impacts, relays, and logic. Standard solver theory assumes a smooth right-hand side.

**Event detection.** Define an event function $g(t,y)$ whose sign change marks an event, such as a ball height crossing zero or a temperature crossing a threshold. The solver checks for sign changes after each step and locates the crossing accurately by root finding (bisection or Brent's method) on the dense output. Options include terminal events (stop integration), direction filters (only rising or only falling crossings), and state resets after the event.

**Restarting at discontinuities.** Integrating across a discontinuity degrades order, forces tiny steps, and can produce misleading results because error estimators assume smoothness. The correct approach is to stop at the event, apply the reset or mode change, and restart the integration with fresh step-size and history information. Replacing switching by a steep smooth approximation creates stiffness and should be a deliberate modeling decision.

**Zeno behavior.** Models with infinitely many events in finite time (for example a bouncing ball with restitution coefficient $e<1$) cause event-based simulation to stall. For a ball dropped from height $h_0$ with first impact time $t_1=\sqrt{2h_0/g}$, all bounces finish at $T=t_1\frac{1+e}{1-e}$. Practical models add a minimum event separation, a rest-state rule, or a velocity threshold below which the ball is declared at rest.

**Sampled-data simulation.** A digital controller updates at fixed period $T_s$ and holds its output constant (zero-order hold, ZOH) between samples. Simulate by advancing the plant ODE over each interval with the input frozen. Force solver output at sample instants by integrating interval by interval, rather than hoping the adaptive solver lands on them.

**Exact discretization of linear plants.** For $\dot x=Ax+Bu$ with piecewise-constant input over $T_s$, the discrete model $x_{k+1}=A_dx_k+B_du_k$ has $A_d=e^{AT_s}$ and $B_d=\int_0^{T_s}e^{As}ds\,B$. Both come from one matrix exponential of an augmented matrix:

$$\exp\!\left(\begin{bmatrix}A&B\\0&0\end{bmatrix}T_s\right)=\begin{bmatrix}A_d&B_d\\0&I\end{bmatrix}$$

which is valid even when $A$ is singular.

**Multi-rate systems.** When subsystems run at different rates, the fast subsystem is sub-stepped inside the slow one, and the interpolation or hold applied to shared signals determines coupling accuracy.

### Differential-Algebraic and Delay Equations

**Differential-algebraic equations (DAEs)** mix differential and algebraic constraints, $F(t,y,\dot y)=0$ with $\partial F/\partial\dot y$ singular. They arise in circuit networks (Kirchhoff laws), multibody mechanisms with joints, and thermal-hydraulic networks. The **differential index** measures how many differentiations are needed to convert the DAE into an ODE. Higher-index problems (index 2 and above) are numerically delicate, and standard practice is index reduction, constraint stabilization, or specialized solvers. BDF-based codes (DASSL/IDA-type) and Radau methods handle index-1 problems well, and modeling tools based on Modelica automate much of the preprocessing.

**Delay differential equations (DDEs)** $\dot y(t)=f(t,y(t),y(t-\tau))$ model transport delays, communication latency, and actuation lag. They need a history function for $t\le t_0$. The **method of steps** integrates interval by interval using the previous interval as known input, and solvers must handle the discontinuities that propagate through the solution at multiples of the delay.

### Spatial Discretization and the Method of Lines

Distributed processes described by partial differential equations (PDEs) are converted to ODE systems by discretizing space, the **method of lines**. For the heat equation $u_t=\alpha\,u_{xx}$ with spacing $\Delta x$, central differences give $\dot u_i=\frac{\alpha}{\Delta x^2}(u_{i-1}-2u_i+u_{i+1})$. The Jacobian eigenvalues lie in $\big[-4\alpha/\Delta x^2,\ 0\big)$, so refining the mesh makes the system stiffer.

- **Explicit Euler** in time is stable only if $\alpha\,\Delta t/\Delta x^2\le\tfrac12$. For $\alpha=10^{-5}$ m$^2$/s and $\Delta x=1$ mm, $\Delta t\le\frac{(10^{-3})^2}{2\times10^{-5}}=0.05$ s. Halving $\Delta x$ cuts the allowed $\Delta t$ by a factor of 4.
- **Crank-Nicolson** (trapezoidal in time) is unconditionally stable for this problem but can ring for large steps, and **implicit Euler or BDF** damps the stiff modes at some accuracy cost.
- For advection-dominated problems, the choice of spatial scheme (upwinding, flux limiters) matters for stability and to avoid spurious oscillations.

Boundary-value problems (conditions specified at both ends) use shooting methods, collocation, or finite differences with Newton iteration.

### Real-Time, Embedded, and Co-Simulation Considerations

**Fixed-step solvers for real-time and HIL.** Real-time execution demands a bounded computation time per step. Adaptive solvers vary work per step and cannot guarantee deadlines, so real-time simulators use fixed-step methods.

- Choose $h$ from the fastest dynamics that matter, keeping $h\lvert\lambda\rvert_{max}$ inside the stability region of the method with margin.
- Overrun (missing a deadline) is a correctness failure in HIL, so budget worst-case execution time.
- For stiff real-time models, use implicit fixed-step schemes with a fixed number of Newton iterations, or reduce or decouple the stiff part, accepting a bounded error.
- Embedded targets may use single precision or fixed-point arithmetic, which reduces the achievable accuracy and increases roundoff sensitivity for long runs.

**Co-simulation.** Large CPS models combine tools and subsystems. The Functional Mock-up Interface (FMI) standard defines Model Exchange (the tool provides the solver) and Co-Simulation (each unit brings its own solver). A **master algorithm** advances units in communication steps and exchanges data.

- Jacobi-style coupling (all units step in parallel with old inputs) and Gauss-Seidel-style coupling (units step sequentially with fresh inputs) introduce coupling error, effectively a delay of one communication step.
- Explicit coupling can destabilize tightly coupled subsystems even when each is stable. Reduce the communication step, use input extrapolation, or use iterative coupling.
- Algebraic loops between units require special handling.

### Sensitivity Analysis and Parameter Calibration

Calibrating a digital twin means adjusting parameters $\theta$ so simulated outputs match measurements, which requires derivatives of the solution with respect to parameters.

- **Forward sensitivities:** the matrix $S=\partial y/\partial\theta$ satisfies $\dot S=\frac{\partial f}{\partial y}S+\frac{\partial f}{\partial\theta}$, integrated together with the state.
- **Finite differences on solver output** are noisy if an adaptive solver changes its step sequence between runs. Use tight tolerances and a step size well above the noise floor, or use fixed-step solvers for comparison.
- **Automatic differentiation** through the solver, or **adjoint methods** for many parameters and few outputs, give accurate gradients at cost independent of the number of parameters (adjoint).
- **Identifiability:** parameters with nearly zero or collinear sensitivity columns cannot be estimated reliably from the data.

### Software Ecosystem

| Environment | Commonly documented solvers |
| --- | --- |
| SciPy (`solve_ivp`) | RK45, RK23, DOP853 (explicit); Radau, BDF (implicit); LSODA (automatic stiff/non-stiff switching) |
| MATLAB | `ode45`, `ode23`, `ode113` (non-stiff); `ode15s`, `ode23s`, `ode23t`, `ode23tb` (stiff) |
| SUNDIALS | CVODE (ODE), IDA (DAE), ARKODE (Runge-Kutta), sensitivity analysis variants |
| Julia (`DifferentialEquations.jl`) | Large solver collection including explicit RK, Rosenbrock, SDIRK, BDF, and DAE/DDE solvers |
| Modelica tools | DAE solvers (DASSL/IDA-type), with automatic index reduction |

Solver names, options, and defaults may vary by version, so consult current documentation.

### Python Implementation

The code below verifies convergence order, demonstrates explicit versus implicit behavior on a stiff test problem, compares library solvers on a stiff benchmark, detects impact events, and builds an exact zero-order-hold discretization. Numerical behavior may vary with library versions and floating-point environment.

```python
import numpy as np
from scipy.integrate import solve_ivp
from scipy.linalg import expm

# ---------- 1. Empirical order of convergence on y' = -y, y(0)=1, T=1 ----------
def integrate_fixed(step, h, T=1.0):
    n = int(round(T / h))
    y = 1.0
    for _ in range(n):
        y = step(y, h)
    return y

f = lambda y: -y
euler = lambda y, h: y + h * f(y)
heun  = lambda y, h: y + 0.5 * h * (f(y) + f(y + h * f(y)))
def rk4(y, h):
    k1 = f(y); k2 = f(y + 0.5*h*k1); k3 = f(y + 0.5*h*k2); k4 = f(y + h*k3)
    return y + h/6 * (k1 + 2*k2 + 2*k3 + k4)

exact = np.exp(-1.0)
for name, step in [("Euler", euler), ("Heun", heun), ("RK4", rk4)]:
    e1 = abs(integrate_fixed(step, 0.1) - exact)
    e2 = abs(integrate_fixed(step, 0.05) - exact)
    print(f"{name:5s}: err(h=0.1)={e1:.2e}, err(h=0.05)={e2:.2e}, order~{np.log2(e1/e2):.2f}")

# ---------- 2. Stiff test y' = -100 y, h = 0.05, t in [0, 1] ----------
h, n = 0.05, 20
y_exp, y_imp = 1.0, 1.0
for _ in range(n):
    y_exp = y_exp + h * (-100.0) * y_exp        # explicit Euler
    y_imp = y_imp / (1.0 + 100.0 * h)           # implicit Euler (solved exactly)
print(f"explicit Euler y(1) = {y_exp:.3e}, implicit Euler y(1) = {y_imp:.3e}")

# ---------- 3. Stiff benchmark: Van der Pol with mu = 1000 ----------
mu = 1000.0
def vdp(t, s):
    return [s[1], mu * (1 - s[0]**2) * s[1] - s[0]]
for method in ("RK45", "BDF", "Radau"):
    sol = solve_ivp(vdp, (0, 3000), [2.0, 0.0], method=method, rtol=1e-6, atol=1e-9)
    print(f"{method:5s}: success={sol.success}, steps={len(sol.t)}, f-evals={sol.nfev}")

# ---------- 4. Event detection: bouncing ball (e = 0.8) ----------
def ball(t, s):
    return [s[1], -9.81]
def hit_ground(t, s):
    return s[0]
hit_ground.terminal = True
hit_ground.direction = -1

t, state, impacts = 0.0, [1.0, 0.0], []
for _ in range(5):
    sol = solve_ivp(ball, [t, t + 10], state, events=hit_ground, rtol=1e-10, atol=1e-12)
    t = float(sol.t_events[0][0])
    v = float(sol.y_events[0][0][1])
    impacts.append(round(t, 4))
    state = [0.0, -0.8 * v]                      # restart after the reset map
print("impact times:", impacts, " Zeno limit:", round(np.sqrt(2/9.81) * 1.8 / 0.2, 4))

# ---------- 5. Exact ZOH discretization via one matrix exponential ----------
A = np.array([[-1.0]]); B = np.array([[1.0]]); Ts = 0.1
M = np.block([[A, B], [np.zeros((1, 1)), np.zeros((1, 1))]]) * Ts
E = expm(M)
Ad, Bd = E[:1, :1], E[:1, 1:]
print("Ad =", np.round(Ad, 4), " Bd =", np.round(Bd, 4))
```

**Output**

Expected values are approximate. The step and evaluation counts for the benchmark depend on solver version and tolerances:

```text
Euler: err(h=0.1)=1.92e-02, err(h=0.05)=9.39e-03, order~1.03
Heun : err(h=0.1)=6.61e-04, err(h=0.05)=1.59e-04, order~2.06
RK4  : err(h=0.1)=3.4e-07,  err(h=0.05)=2.0e-08,  order~4.1
explicit Euler y(1) = 1.100e+12, implicit Euler y(1) = 2.735e-16
RK45 : success=True, steps=(much larger), f-evals=(much larger)
BDF  : success=True, steps=(smaller), f-evals=(smaller)
Radau: success=True, steps=(smaller), f-evals=(smaller)
impact times: [0.4515, 1.174, 1.752, 2.2143, 2.5843]  Zeno limit: 4.0639
Ad = [[0.9048]]  Bd = [[0.0952]]
```

The explicit RK45 run on the stiff Van der Pol problem is expected to require far more steps than the implicit solvers [Unverified: exact counts depend on version, tolerances, and hardware].

### Validation Practices

- **Tolerance study:** rerun with tolerances tightened by 10 or 100 times and confirm that quantities of interest change by less than the required accuracy.
- **Step-size convergence:** for fixed-step methods, halve $h$ and confirm the expected observed order.
- **Compare solvers of different type** (explicit versus stiff) as a cross-check. Disagreement signals stiffness, discontinuity, or an error in the model.
- **Check invariants and limits:** conservation laws, steady states, known analytical special cases, and physical bounds (for example non-negative concentrations or levels).
- **Test with the extreme parameters** the CPS may encounter, since stiffness can appear only at particular operating conditions.
- **Monitor solver statistics** (rejected steps, Jacobian evaluations, step-size history). A step size collapsing toward the machine limit usually signals a discontinuity, singularity, or unresolved stiffness.

### Common Pitfalls

- **Using an explicit solver on a stiff model,** producing extremely small steps or divergence.
- **Equating the tolerance with the achieved global error,** or using default tolerances for validation.
- **Integrating through discontinuities** (switches, saturation, impacts) without event handling and restarts.
- **Fixed step too large** relative to the fastest dynamics, breaking stability or aliasing fast behavior.
- **Ignoring sample instants in sampled-data simulations,** so that controller updates occur at wrong times.
- **Zeno behavior and chattering** stalling event-driven simulation.
- **Fixed-point iteration for implicit steps** on stiff problems, which negates the stability benefit.
- **Poor or missing Jacobian information** in stiff solvers, causing slow convergence or failure.
- **Applying non-symplectic methods for long conservative simulations,** allowing energy drift.
- **Confusing A-stability with accuracy.** A stable step can still be inaccurate, and the trapezoidal rule can ring on stiff transients.
- **Noisy finite-difference sensitivities** from adaptive solver step-sequence changes.
- **Co-simulation instability** from explicit coupling with a large communication step.
- **Overlooking roundoff** in very long runs, single-precision embedded targets, and subtractive cancellation in model expressions.
- **Treating the numerical solution as ground truth** for chaotic or extremely sensitive systems, where trajectories can diverge from the true solution while statistical properties remain meaningful.

**Key Points**

- Numerical solutions have truncation and roundoff errors. Order $p$ means global error $\propto h^p$ and can be verified empirically.
- Convergence requires consistency plus stability, and stability is analyzed with the test equation $\dot y=\lambda y$ and the region $\lvert R(z)\rvert\le1$.
- Explicit RK methods (Euler, Heun, RK4, Dormand-Prince) are efficient for non-stiff problems, and embedded pairs provide adaptive step control.
- Stiffness is a stability limitation on the step size. Implicit methods (implicit Euler, BDF, Radau, Rosenbrock) with Newton iteration and good Jacobians handle it, and L-stability damps very fast modes.
- Multistep methods (Adams, BDF) are efficient but need restarts at discontinuities, and only orders 1 and 2 of BDF are A-stable.
- Event detection with restarts is essential for hybrid CPS behavior. Zero-order-hold discretization via the matrix exponential is exact for linear plants with piecewise-constant inputs.
- Structure-preserving integrators (symplectic or invariant-preserving) matter for long conservative simulations.
- DAEs, delays, and PDE discretizations extend the ODE toolbox and often produce stiffness.
- Real-time and co-simulation contexts impose fixed-step, bounded-time, and coupling-stability constraints.
- Validate through tolerance studies, order checks, cross-solver comparison, and physical invariants.

**Conclusion**

Numerical methods turn mathematical models of physical processes into computations that can run inside simulators, digital twins, estimators, and real-time test benches. Choosing an integrator means matching method properties (order, stability region, implicitness, structure preservation, determinism) to the problem's features (stiffness, discontinuities, constraints, invariants, deadlines). Verifying results through tolerance and convergence studies protects against solver artifacts that can otherwise be mistaken for system behavior.

**Related Topics**

- Linear algebra for numerical computation (factorizations, sparse and iterative solvers, matrix functions)
- Discretization of control laws and observers, including multi-rate implementation
- Model predictive control and numerical optimal control (direct collocation, multiple shooting)
- Optimization algorithms (Gauss-Newton, Levenberg-Marquardt, interior-point methods)
- Finite element and finite volume methods for distributed CPS models
- Model order reduction for real-time digital twins
- Hybrid systems verification and reachability analysis
- Co-simulation standards and master algorithm design (FMI, SSP)
- Stochastic differential equation solvers (Euler-Maruyama, Milstein)
- Automatic differentiation and differentiable simulation
- Uncertainty quantification and polynomial chaos expansions
- Floating-point error analysis and mixed-precision computing