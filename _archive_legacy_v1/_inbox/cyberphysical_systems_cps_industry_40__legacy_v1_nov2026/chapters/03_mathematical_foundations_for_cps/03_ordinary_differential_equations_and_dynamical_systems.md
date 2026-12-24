## Ordinary Differential Equations and Dynamical Systems


### Overview and Role in CPS

A Cyber-Physical System (CPS) closes a feedback loop between computation and physical processes: motors spin, tanks fill, batteries heat, and robots move. The physical side is described by rates of change, so its natural language is the **ordinary differential equation (ODE)**. A **dynamical system** is the broader framework of state, evolution law, and long-term behavior (equilibria, oscillations, stability, bifurcations, chaos).

| Question a CPS engineer asks | Tool from this topic |
| --- | --- |
| How does the plant respond to an input? | Solving ODEs, state-space models |
| Will the system settle or blow up? | Eigenvalues, Lyapunov stability |
| Does the model have a unique, well-defined solution? | Picard-Lindelöf existence and uniqueness |
| How do I simulate it on a computer? | Numerical integration, stiffness, discretization |
| What happens when logic switches modes? | Hybrid systems, Zeno behavior |
| How do I calibrate a digital twin? | Sensitivity equations, parameter estimation |

```mermaid
flowchart TD
    A["Physical process"] --> B["Write ODE model: x' = f(x,u)"]
    B --> C["Find equilibria: f(x*,u*) = 0"]
    C --> D["Linearize: A = df/dx at x*"]
    D --> E{"All Re(lambda) < 0 ?"}
    E -->|Yes| F["Locally asymptotically stable"]
    E -->|Any Re > 0| G["Unstable"]
    E -->|Some Re = 0| H["Inconclusive: use Lyapunov function"]
    B --> I["Discretize: Euler, RK4, ZOH"]
    I --> J["Simulation, digital twin, controller code"]
    H --> K["Lyapunov direct method / LaSalle"]
```

### Fundamentals

#### Definitions

An ODE relates an unknown function of one independent variable (usually time) to its derivatives. An **initial value problem (IVP)** adds a starting condition:

$$\dot x = f(t,x), \qquad x(t_0) = x_0, \qquad x \in \mathbb{R}^n$$

Key classifications:

- **Order**: the highest derivative present.
- **Autonomous**: $f$ has no explicit dependence on $t$, so $\dot x = f(x)$. Otherwise it is **non-autonomous** (time-varying).
- **Linear**: $f$ is linear in $x$, so $\dot x = A(t)x + B(t)u$. Otherwise **nonlinear**.
- **Forced**: contains an input $u(t)$, typically a control signal or disturbance.

#### State-Space Form

Any higher-order ODE reduces to a first-order system by introducing derivatives as states. For $m\ddot q + c\dot q + kq = F$, let $x_1 = q$, $x_2 = \dot q$:

$$\begin{bmatrix}\dot x_1\\ \dot x_2\end{bmatrix} = \begin{bmatrix}0 & 1\\ -k/m & -c/m\end{bmatrix}\begin{bmatrix}x_1\\ x_2\end{bmatrix} + \begin{bmatrix}0\\ 1/m\end{bmatrix}F, \qquad y = Cx + Du$$

The state $x$ contains exactly the information needed to predict future behavior given future inputs.

#### Existence and Uniqueness

**Picard-Lindelöf theorem.** If $f(t,x)$ is continuous in $t$ and locally Lipschitz in $x$ (meaning $\|f(t,x)-f(t,y)\| \le L\|x-y\|$ nearby), then the IVP has a unique solution on some interval around $t_0$. Continuously differentiable $f$ is locally Lipschitz. Continuity alone (Peano's theorem) guarantees existence but not uniqueness.

Two cautionary examples:

- **Finite escape time**: $\dot x = x^2$, $x(0)=1$ has solution $x(t) = 1/(1-t)$, which diverges at $t=1$. Local Lipschitz does not imply global existence.
- **Non-uniqueness**: $\dot x = 3x^{2/3}$, $x(0)=0$ has both $x(t)\equiv 0$ and $x(t)=t^3$ as solutions, because $x^{2/3}$ is not Lipschitz at 0. Square-root outflow laws (such as $\sqrt{h}$ for a draining tank) have this feature at zero level.

**Continuous dependence.** Under Lipschitz conditions with constant $L$, solutions from nearby initial conditions satisfy (Grönwall bound):

$$\|x(t)-y(t)\| \le \|x_0-y_0\|\,e^{L(t-t_0)}$$

Well-posed models therefore respond continuously to small perturbations over finite horizons, though errors can grow exponentially with time.

### Analytical Solution Techniques

**Separable equations.** $\dot x = g(x)h(t)$ gives $\int dx/g(x) = \int h\,dt$. Example: $\dot x = -ax$ gives $x = x_0e^{-at}$.

**First-order linear equations.** $\dot x + p(t)x = q(t)$ is solved with the integrating factor $\mu(t)=e^{\int p\,dt}$, giving $\frac{d}{dt}(\mu x) = \mu q$.

**Example: RC low-pass circuit (sensor front end)**

$RC\,\dot v_c + v_c = v_{in}$ with time constant $\tau = RC$. For a step input of size $V$ from rest, $v_c(t) = V(1-e^{-t/\tau})$. The response reaches 63.2% of the final value at $t=\tau$ and about 98.2% at $t=4\tau$.

**Logistic growth** (saturating processes such as adoption or wear): $\dot x = rx(1-x/K)$ has closed form $x(t) = \dfrac{K}{1+\frac{K-x_0}{x_0}e^{-rt}}$.

**Second-order linear with constant coefficients.** The characteristic equation $ms^2+cs+k=0$ has roots $s_{1,2} = -\zeta\omega_n \pm \omega_n\sqrt{\zeta^2-1}$ where

$$\omega_n = \sqrt{k/m}, \qquad \zeta = \frac{c}{2\sqrt{km}}$$

| Damping ratio | Behavior | Root type |
| --- | --- | --- |
| $\zeta = 0$ | Sustained oscillation | Purely imaginary |
| $0<\zeta<1$ | Underdamped, decaying oscillation | Complex pair, negative real part |
| $\zeta = 1$ | Critically damped | Repeated real root |
| $\zeta > 1$ | Overdamped | Two distinct negative real roots |

**Example: Mass-spring-damper** with $m=1$, $k=4$, $c=1$: $\omega_n = 2$, $\zeta = 0.25$, poles $-0.5 \pm 1.94j$. The standard underdamped step-response overshoot formula is $e^{-\pi\zeta/\sqrt{1-\zeta^2}} \approx 0.444$ (about 44%), and the 2% settling time is approximately $4/(\zeta\omega_n) = 8$ s.

### Linear Dynamical Systems

For $\dot x = Ax + Bu$ the solution is given by the **variation of constants** formula:

$$x(t) = e^{At}x_0 + \int_0^t e^{A(t-s)}Bu(s)\,ds$$

The **matrix exponential** is $e^{At} = \sum_{k\ge0}\frac{(At)^k}{k!}$. If $A = V\Lambda V^{-1}$ is diagonalizable, then $e^{At} = Ve^{\Lambda t}V^{-1}$, and the state decomposes into **modes** $e^{\lambda_i t}$ along eigenvectors $v_i$. Repeated eigenvalues with defective Jordan blocks add terms like $te^{\lambda t}$.

**Stability of linear systems**

- Asymptotically stable if and only if every eigenvalue has $\mathrm{Re}(\lambda_i) < 0$.
- Unstable if any eigenvalue has $\mathrm{Re}(\lambda_i) > 0$.
- Marginally stable when eigenvalues lie on the imaginary axis (and any with $\mathrm{Re}=0$ are semisimple, meaning no Jordan-block growth).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" width="400" height="260" role="img">
<title>Complex s-plane stability regions and example poles (svg_diagram)</title>
<text x="200" y="16" text-anchor="middle" font-size="13" fill="currentColor">s-plane stability regions (svg_diagram)</text>
<rect x="20" y="30" width="180" height="200" fill="currentColor" fill-opacity="0.08" />
<line x1="20" y1="140" x2="380" y2="140" stroke="currentColor" stroke-width="1" />
<line x1="200" y1="30" x2="200" y2="230" stroke="currentColor" stroke-width="1" />
<text x="372" y="156" font-size="11" fill="currentColor">Re</text>
<text x="206" y="42" font-size="11" fill="currentColor">Im</text>
<text x="30" y="52" font-size="11" fill="currentColor">stable: Re(s) &lt; 0</text>
<text x="240" y="52" font-size="11" fill="currentColor">unstable: Re(s) &gt; 0</text>
<text x="212" y="156" font-size="11" fill="currentColor">jw axis: marginal</text>
<path d="M174,56 l12,12 m0,-12 l-12,12" stroke="currentColor" stroke-width="2" />
<path d="M174,212 l12,12 m0,-12 l-12,12" stroke="currentColor" stroke-width="2" />
<path d="M74,134 l12,12 m0,-12 l-12,12" stroke="currentColor" stroke-width="2" />
<text x="34" y="128" font-size="10" fill="currentColor">real pole</text>
<text x="100" y="64" font-size="10" fill="currentColor">-0.5 + 1.94j</text>
<text x="100" y="222" font-size="10" fill="currentColor">-0.5 - 1.94j</text>
<text x="200" y="252" text-anchor="middle" font-size="11" fill="currentColor">poles of the mass-spring-damper example</text>
</svg>

**Two-dimensional classification** using trace $\tau = \mathrm{tr}(A)$ and determinant $\Delta = \det(A)$:

| Condition | Equilibrium type |
| --- | --- |
| $\Delta < 0$ | Saddle (unstable) |
| $\Delta>0,\ \tau^2 > 4\Delta$ | Node: stable if $\tau<0$, unstable if $\tau>0$ |
| $\Delta>0,\ \tau^2 < 4\Delta$ | Spiral (focus): stable if $\tau<0$, unstable if $\tau>0$ |
| $\Delta>0,\ \tau = 0$ | Center (neutral oscillation) |

**Controllability and observability.** The pair $(A,B)$ is controllable if $\mathrm{rank}\,[B\ \ AB\ \cdots\ A^{n-1}B] = n$, meaning inputs can steer the state anywhere. The pair $(A,C)$ is observable if $\mathrm{rank}\,[C;\ CA;\ \cdots;\ CA^{n-1}] = n$, meaning the state can be reconstructed from outputs. A **Luenberger observer** $\dot{\hat x} = A\hat x + Bu + L(y - C\hat x)$ has error dynamics $\dot e = (A-LC)e$, so $L$ is chosen to place the eigenvalues of $A-LC$ in the left half-plane.

**Example: DC motor (electrical plus mechanical dynamics)**

With states $x=[i,\ \omega]^\top$ (armature current, shaft speed) and input voltage $v$:

$$L\dot i = -Ri - K\omega + v, \qquad J\dot\omega = Ki - b\omega - \tau_L$$

For $R=1\ \Omega$, $L=0.01$ H, $K=0.1$, $J=0.01$, $b=0.001$, and $\tau_L=0$:

$$A = \begin{bmatrix}-100 & -10\\ 10 & -0.1\end{bmatrix}, \qquad B=\begin{bmatrix}100\\0\end{bmatrix}$$

The eigenvalues are about $-1.11$ and $-98.99$. The system is stable and has a slow mechanical mode (time constant about 0.9 s) and a fast electrical mode (about 10 ms). The steady-state speed for $v=1$ V is $100/11 \approx 9.09$ rad/s. The ratio of about 89 between the fast and slow modes makes the system **stiff**, which matters for numerical integration.

### Nonlinear Dynamical Systems

#### Equilibria and Linearization

An equilibrium $x^*$ satisfies $f(x^*)=0$. The **Jacobian** $A = \partial f/\partial x|_{x^*}$ (the matrix of first partial derivatives of $f$) gives the linearization $\dot{\delta x} = A\,\delta x$.

**Hartman-Grobman theorem.** Near a *hyperbolic* equilibrium (no eigenvalue with zero real part), the nonlinear flow is topologically equivalent to the linearized flow. If some eigenvalue has zero real part, linearization is inconclusive, and higher-order terms decide stability.

#### Phase Portraits and Limit Cycles

A **phase portrait** plots trajectories in state space. A **limit cycle** is an isolated closed trajectory, a self-sustained oscillation that linear systems cannot produce robustly. Relevant results:

- **Poincaré-Bendixson theorem**: in a planar autonomous system, a bounded trajectory whose limit set contains no equilibrium approaches a periodic orbit.
- **Bendixson-Dulac criterion**: if $\nabla\cdot(Bf)$ has a constant sign on a simply connected region for some smooth $B$, no closed orbit lies entirely in it.
- Continuous autonomous systems need at least three dimensions to exhibit chaos.

**Example: Van der Pol oscillator** $\ddot x - \mu(1-x^2)\dot x + x = 0$ with $\mu>0$. The linearization at the origin is $A=\begin{bmatrix}0&1\\-1&\mu\end{bmatrix}$ with eigenvalues $\frac{\mu\pm\sqrt{\mu^2-4}}{2}$, whose real part is $\mu/2>0$. The origin is unstable, and trajectories settle onto a limit cycle (amplitude near 2 for small $\mu$). This models relaxation oscillators and self-excited vibration.

#### Bifurcations

A **bifurcation** is a qualitative change in behavior as a parameter $\mu$ varies.

| Type | Normal form | Behavior |
| --- | --- | --- |
| Saddle-node | $\dot x = \mu + x^2$ | Two equilibria ($\pm\sqrt{-\mu}$) exist for $\mu<0$ and collide and vanish at $\mu=0$ |
| Pitchfork (supercritical) | $\dot x = \mu x - x^3$ | One equilibrium splits into three ($0,\pm\sqrt\mu$) at $\mu=0$ |
| Hopf (supercritical) | $\dot r = \mu r - r^3,\ \dot\theta=\omega$ | A stable limit cycle of radius $\sqrt\mu$ is born when a complex pair of eigenvalues crosses the imaginary axis |

CPS relevance: increasing controller gain, delay, or load can push eigenvalues across the imaginary axis (Hopf), producing oscillations such as hunting in a regulator or chatter in a machining process.

#### Chaos

Chaotic systems show sensitive dependence on initial conditions, meaning nearby trajectories separate at a rate given by a positive maximal Lyapunov exponent $\lambda_{\max}>0$. The Lorenz system

$$\dot x = \sigma(y-x),\quad \dot y = x(\rho-z)-y,\quad \dot z = xy-\beta z$$

with $\sigma=10$, $\rho=28$, $\beta=8/3$ is the classic example. Long-horizon prediction of chaotic plants is fundamentally limited, so digital twins of such processes need frequent state re-synchronization with measurements.

### Stability Theory

#### Definitions

For an equilibrium at the origin of $\dot x = f(x)$:

- **Stable** (in the sense of Lyapunov): for every $\varepsilon>0$ there exists $\delta>0$ such that $\|x_0\|<\delta$ implies $\|x(t)\|<\varepsilon$ for all $t\ge0$.
- **Asymptotically stable**: stable, and $x(t)\to0$ for initial conditions near the origin.
- **Exponentially stable**: $\|x(t)\|\le c\|x_0\|e^{-\gamma t}$ locally.

#### Lyapunov's Direct Method

Find a scalar function $V(x)$ with $V(0)=0$, $V(x)>0$ for $x\ne0$ (positive definite), such that along trajectories

$$\dot V(x) = \nabla V(x)^\top f(x) \le 0$$

Then the origin is stable. If $\dot V<0$ for $x\neq0$ (negative definite), it is asymptotically stable. If $V$ is also radially unbounded ($V\to\infty$ as $\|x\|\to\infty$), the result is global.

**LaSalle's invariance principle.** If $\dot V\le0$ only (negative semidefinite), trajectories converge to the largest invariant set inside $\{\dot V=0\}$. If that set contains only the origin, the origin is asymptotically stable.

**Example: Damped pendulum.** With state $(\theta,\omega)$ and dynamics $\dot\theta=\omega$, $\dot\omega=-\frac gL\sin\theta-\frac{b}{mL^2}\omega$, take the energy $V=\tfrac12\omega^2+\frac gL(1-\cos\theta)$. Then $\dot V=-\frac{b}{mL^2}\omega^2\le0$. The set $\{\dot V=0\}=\{\omega=0\}$ contains no full trajectory other than the equilibrium for $|\theta|<\pi$, so LaSalle gives asymptotic stability of the downward position.

#### Lyapunov Equation for Linear Systems

For $\dot x=Ax$, the quadratic $V=x^\top Px$ with $P\succ0$ gives $\dot V=-x^\top Qx$ where

$$A^\top P+PA=-Q$$

$A$ is Hurwitz (all eigenvalues in the open left half-plane) if and only if, for any $Q\succ0$, this equation has a unique solution $P\succ0$.

**Example.** For $A=\begin{bmatrix}0&1\\-2&-3\end{bmatrix}$ (eigenvalues $-1,-2$) and $Q=I$, solving gives $P=\begin{bmatrix}1.25&0.25\\0.25&0.25\end{bmatrix}$, which is positive definite ($1.25>0$, $\det P=0.25>0$).

**Region of attraction.** An estimate is the largest level set $\{V\le c\}$ contained in the region where $\dot V<0$. This gives certified safe operating envelopes.

#### Input-to-State Stability

A system $\dot x=f(x,u)$ is **input-to-state stable (ISS)** if $\|x(t)\|\le\beta(\|x_0\|,t)+\gamma(\sup_{s\le t}\|u(s)\|)$ for a class-$\mathcal{KL}$ function $\beta$ and class-$\mathcal{K}$ function $\gamma$. ISS formalizes "bounded disturbance in, bounded state out," which is the basis for robustness to sensor noise, actuator faults, and cyber-attacks.

### Numerical Solution

Closed-form solutions rarely exist for realistic CPS models, so simulation is central to digital twins and hardware-in-the-loop testing.

| Method | Update | Global error order |
| --- | --- | --- |
| Explicit Euler | $x_{k+1}=x_k+hf(x_k)$ | $O(h)$ |
| Heun (improved Euler) | average of two slope estimates | $O(h^2)$ |
| Classical RK4 | weighted average of four slopes | $O(h^4)$ |
| Implicit (backward) Euler | $x_{k+1}=x_k+hf(x_{k+1})$ | $O(h)$ |

**Stability of explicit Euler.** For $\dot x=\lambda x$ with $\lambda<0$, explicit Euler is stable only if $|1+h\lambda|<1$, i.e. $h<2/|\lambda|$. For the DC motor, the fast eigenvalue $-98.99$ limits $h$ to about 0.02 s even though the interesting motion evolves over seconds.

**Stiffness.** A system is stiff when widely separated time scales force explicit solvers to take tiny steps for stability rather than accuracy. Implicit methods (backward Euler, BDF, Radau) are A-stable or nearly so and handle stiffness at the cost of solving nonlinear equations each step. Implicit Euler on $\dot x=Ax$ reads $x_{k+1}=(I-hA)^{-1}x_k$.

**Adaptive step-size control.** Embedded pairs (such as Dormand-Prince RK45) estimate local error and adjust $h$ to meet tolerances `rtol` and `atol`. Behavior of specific solvers and defaults may vary with library version.

**Exact discretization of linear plants (zero-order hold).** For a controller updating every $h$ seconds with piecewise-constant input:

$$A_d=e^{Ah},\qquad B_d=\int_0^he^{As}ds\,B=A^{-1}(A_d-I)B\ \ (A\text{ invertible})$$

The discrete system $x_{k+1}=A_dx_k+B_du_k$ is stable if and only if all eigenvalues satisfy $|z_i|<1$. Continuous poles map to discrete poles by $z=e^{\lambda h}$.

**Event detection.** Solvers can locate zero-crossings of guard functions (a valve reaching a limit, a ball hitting the floor) to terminate or restart integration accurately at mode switches.

### Sensitivity and Parameter Estimation for Digital Twins

Given $\dot x=f(x,u;\theta)$ with parameters $\theta$, the **sensitivity matrix** $S(t)=\partial x/\partial\theta$ satisfies the linear ODE

$$\dot S=\frac{\partial f}{\partial x}S+\frac{\partial f}{\partial\theta},\qquad S(0)=\frac{\partial x_0}{\partial\theta}$$

Calibrating a twin means minimizing $\sum_k\|y_k^{\text{meas}}-y(t_k;\theta)\|^2$. Gauss-Newton or Levenberg-Marquardt updates use $S$ to build the Jacobian of the residuals. Parameters with near-zero sensitivity columns (or nearly collinear columns) are poorly identifiable from the available data, a practical check before trusting fitted values.

**Example: Remaining useful life from fatigue crack growth (predictive maintenance).** A widely used empirical law (Paris' law) models crack length $a$ per load cycle $N$:

$$\frac{da}{dN}=C(\Delta K)^m,\qquad \Delta K=Y\Delta\sigma\sqrt{\pi a}$$

For $m\ne2$ this is separable, and integrating from initial length $a_0$ to critical length $a_c$ gives the cycles to failure:

$$N_f=\frac{a_c^{\,1-m/2}-a_0^{\,1-m/2}}{\left(1-\frac m2\right)C\,(Y\Delta\sigma\sqrt\pi)^m}$$

The constants $C$, $m$, and $Y$ are material and geometry dependent and are typically fitted from test data or updated online from inspection and sensor measurements.

### Hybrid Systems

Most CPS combine continuous flows with discrete logic (controllers, state machines, relays, network events). A **hybrid automaton** has discrete modes $q$, each with its own ODE $\dot x=f_q(x)$, guards that trigger transitions, and reset maps applied at jumps.

**Example: Thermostat with hysteresis.** Heater on drives temperature toward 30, off toward 10, with $\dot T=-0.1\,(T-(10+20u))$. The controller turns on when $T<19$ and off when $T>21$. Solving each mode in closed form, the time to move between 19 and 21 in either direction is $10\ln(11/9)\approx2.0$ s, so the limit-cycle period is about 4.0 s with a 50% duty cycle. Hysteresis prevents infinitely fast switching (chattering) at the threshold.

**Zeno behavior.** A hybrid system is **Zeno** if it undergoes infinitely many jumps in finite time. For a bouncing ball dropped from height $h_0$ with restitution coefficient $e\in(0,1)$, let $t_0=\sqrt{2h_0/g}$. The flight times form a geometric series, so all bounces finish by

$$T=t_0\,\frac{1+e}{1-e}$$

Simulators can stall near Zeno points, so models often add a minimum dwell time or a rest-state rule.

### Python Implementation

The code below computes the DC motor's eigenvalues and step response with an explicit and an implicit solver, solves a Lyapunov equation, and simulates a hysteretic thermostat. Numerical details may vary with library versions and floating-point environments.

```python
import numpy as np
from scipy.integrate import solve_ivp
from scipy.linalg import solve_continuous_lyapunov

# ---------- 1. DC motor: linear state-space model ----------
R, Lm, K, J, b = 1.0, 0.01, 0.1, 0.01, 0.001
A = np.array([[-R / Lm, -K / Lm],
              [ K / J,  -b / J ]])
B = np.array([1.0 / Lm, 0.0])
v = 1.0  # step voltage

print("eigenvalues:", np.linalg.eigvals(A))

def motor(t, x):
    return A @ x + B * v

for method in ("RK45", "BDF"):
    sol = solve_ivp(motor, [0, 10], [0.0, 0.0], method=method,
                    rtol=1e-6, atol=1e-9)
    print(f"{method}: omega(10 s) = {sol.y[1, -1]:.3f} rad/s, "
          f"function evaluations = {sol.nfev}")

# ---------- 2. Lyapunov equation A^T P + P A = -Q ----------
A2 = np.array([[0.0, 1.0], [-2.0, -3.0]])
Q = np.eye(2)
P = solve_continuous_lyapunov(A2.T, -Q)
print("P =\n", np.round(P, 4))
print("P positive definite:", np.all(np.linalg.eigvalsh(P) > 0))

# ---------- 3. Hybrid thermostat with hysteresis ----------
dt, T, u = 0.001, 20.0, 1
switch_times = []
for k in range(int(40 / dt)):
    T += dt * (-0.1) * (T - (10 + 20 * u))
    if u == 1 and T > 21:
        u = 0
        switch_times.append(k * dt)
    elif u == 0 and T < 19:
        u = 1
        switch_times.append(k * dt)
periods = np.diff(switch_times[::2])
print("approx period (s):", periods[-1] if len(periods) else None)
```

**Output**

Expected values are approximate (last digits may differ):

```text
eigenvalues: [ -1.1115 -98.9885 ]        # order may vary
RK45: omega(10 s) = 9.091 rad/s, function evaluations = (larger, due to stiffness)
BDF:  omega(10 s) = 9.091 rad/s, function evaluations = (smaller)
P =
 [[1.25 0.25]
 [0.25 0.25]]
P positive definite: True
approx period (s): ~4.01
```

The explicit RK45 solver generally needs more function evaluations than BDF on this stiff model, though exact counts depend on the solver version and tolerances.

### Common Pitfalls

- **Assuming linearization proves global behavior.** It gives only local stability, and only at hyperbolic equilibria.
- **Zero-real-part eigenvalues.** Marginal cases require Lyapunov or center-manifold analysis.
- **Using an explicit solver on a stiff model.** Results either blow up or force very small steps. Diagnose by comparing the eigenvalue spread of the Jacobian.
- **Confusing continuous and discrete stability tests.** The continuous condition is $\mathrm{Re}(\lambda)<0$, while the sampled condition is $|z|<1$.
- **Ignoring non-Lipschitz terms** (such as $\sqrt{h}$ near zero level), which can break uniqueness and slow solver convergence.
- **Choosing a controller sampling period too long** relative to fast dynamics, which can destabilize a loop that is stable in continuous time.
- **Trusting long-horizon simulation of chaotic or unstable systems** without measurement updates.
- **Overlooking Zeno and chattering** in hybrid models with instantaneous switching.
- **Fitting parameters that are not identifiable** from the available data.

**Key Points**

- ODEs in state-space form $\dot x=f(x,u)$ capture the continuous-time behavior of physical CPS components. Any higher-order ODE reduces to first-order form.
- Locally Lipschitz right-hand sides guarantee unique local solutions, and Grönwall's inequality bounds error growth.
- Linear systems are fully characterized by the matrix exponential and eigenvalues. Stability requires all eigenvalues in the open left half-plane.
- Nonlinear systems can exhibit multiple equilibria, limit cycles, bifurcations, and chaos. Linearization via the Jacobian is valid locally near hyperbolic equilibria.
- Lyapunov functions certify stability without solving the ODE, and the Lyapunov equation makes this constructive for linear systems.
- Numerical solvers must be matched to the problem. Stiffness favors implicit methods, and zero-order-hold discretization gives exact sampled models for linear plants.
- Hybrid behavior (switching, jumps, Zeno) is central to CPS and needs event-aware simulation.
- Sensitivity equations connect ODE models to parameter estimation and digital twin calibration.

**Conclusion**

Ordinary differential equations and dynamical systems theory turn physical intuition about motors, thermal processes, fluids, and mechanisms into models that can be analyzed, simulated, and controlled. Understanding well-posedness, equilibria, stability, numerical integration, and hybrid switching lets a CPS engineer decide whether a design is safe, choose sampling and solver settings sensibly, and keep a digital twin faithful to its physical counterpart.

**Related Topics**

- Linear Algebra for state-space analysis (eigen-decomposition, Jordan form, matrix exponential computation)
- Laplace transforms, transfer functions, and frequency-domain analysis
- Feedback control design (PID, state feedback, pole placement, LQR)
- Observers and Kalman filtering (Extended and Unscented Kalman Filters)
- Model Predictive Control and constrained optimal control
- Delay differential equations (network and actuation delays in CPS)
- Differential-algebraic equations (constrained mechanisms, circuit networks)
- Partial differential equations and model order reduction for distributed processes
- Hybrid automata, formal verification, and reachability analysis
- Stochastic differential equations and noise modeling
- Nonlinear control (feedback linearization, sliding mode, backstepping)