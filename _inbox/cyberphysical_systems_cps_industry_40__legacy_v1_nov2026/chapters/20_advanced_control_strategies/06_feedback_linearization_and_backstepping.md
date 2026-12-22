## Feedback Linearization and Backstepping


Feedback linearization (FL) and backstepping are two model-based nonlinear control design methods. FL uses a nonlinear state or output transformation together with a nonlinear feedback law to cancel the plant's nonlinearities exactly. A linear controller then handles the resulting equivalent linear system. Backstepping builds a stabilizing controller recursively for systems in a cascade (strict-feedback) structure. At each stage a "virtual control" is designed for one subsystem and a Lyapunov function is extended with the next state. FL is an exact-cancellation technique. Backstepping is a constructive Lyapunov technique that can keep useful nonlinearities, handle uncertainty (adaptive and robust variants), and yield a provable stability certificate.

### Overview and Motivation

Many Industry 4.0 actuators and processes are inherently nonlinear: robot joints with gravity and Coriolis terms, PMSM drives in the $dq$ frame, magnetic levitation, hydraulic and pneumatic actuators, power converters, quadrotors, and AGVs with nonholonomic kinematics. Gain-scheduled linear control works near an operating point. When the plant must operate over wide ranges, nonlinear designs give a uniform, analyzable performance.

**Key Points**

- **Feedback linearization** converts a nonlinear plant into an (equivalent) linear one via a coordinate change and a state-feedback law; a linear controller is then designed on the result.
- **Backstepping** constructs the controller and a Lyapunov function simultaneously, one subsystem at a time, for plants in strict-feedback form.
- Both need a reasonably accurate model and (for the basic forms) full-state information.
- Exact cancellation is sensitive to model mismatch, while adaptive and robust backstepping variants explicitly address parametric uncertainty.
- In CPS, both are commonly implemented on drives, PLCs, or embedded controllers using code generated from symbolic models.
- The two methods are related. For some plants and gain choices they produce *identical* control laws, as the worked simulation below shows.

### Mathematical Preliminaries

**Lyapunov stability refresher.** A continuously differentiable, positive definite function $V(\mathbf{x})$ is a Lyapunov function for $\dot{\mathbf{x}} = F(\mathbf{x})$ if $\dot V \le 0$. If $\dot V < 0$ away from the equilibrium, the equilibrium is asymptotically stable. If $V$ is also radially unbounded ($V \to \infty$ as $\lVert\mathbf{x}\rVert \to \infty$), stability is global.

**LaSalle–Yoshizawa theorem.** If $V$ is positive definite and radially unbounded and $\dot V \le -W(\mathbf{x}) \le 0$ with $W$ continuous, then all trajectories are bounded and $W(\mathbf{x}(t)) \to 0$. It is the standard tool for adaptive backstepping proofs, where $\dot V$ is only negative semidefinite in the augmented state.

**Lie derivatives.** For a smooth scalar function $h(\mathbf{x})$ and vector field $f(\mathbf{x})$, the Lie derivative is the derivative of $h$ along the flow of $f$:

$$L_f h = \frac{\partial h}{\partial \mathbf{x}} f(\mathbf{x}), \qquad L_g L_f h = \frac{\partial (L_f h)}{\partial \mathbf{x}}\, g(\mathbf{x}), \qquad L_f^k h = L_f\!\left(L_f^{k-1} h\right)$$

**Lie bracket and $ad$ notation.** $[f,g] = \frac{\partial g}{\partial \mathbf{x}} f - \frac{\partial f}{\partial \mathbf{x}} g$, with $ad_f^0 g = g$ and $ad_f^{k} g = [f, ad_f^{k-1} g]$.

**Diffeomorphism.** A smooth map $\mathbf{z} = T(\mathbf{x})$ with a smooth inverse. It is used as the coordinate change that puts the system into a form where cancellation is possible.

**Control-affine single-input single-output (SISO) plant:**

$$\dot{\mathbf{x}} = f(\mathbf{x}) + g(\mathbf{x})\,u, \qquad y = h(\mathbf{x})$$

### Feedback Linearization

#### Input-Output Linearization and Relative Degree

The **relative degree** $r$ of the output $y = h(\mathbf{x})$ is the number of times $y$ must be differentiated before $u$ appears explicitly:

$$L_g L_f^{k} h(\mathbf{x}) = 0 \ \ (k = 0, \dots, r-2), \qquad L_g L_f^{r-1} h(\mathbf{x}) \neq 0$$

Then

$$y^{(r)} = L_f^{r} h(\mathbf{x}) + L_g L_f^{r-1} h(\mathbf{x})\,u$$

Choosing

$$u = \frac{1}{L_g L_f^{r-1} h(\mathbf{x})}\Big(v - L_f^{r} h(\mathbf{x})\Big)$$

gives the chain of integrators $y^{(r)} = v$. For output **tracking** of a reference $y_d(t)$ with tracking error $e = y - y_d$, set

$$v = y_d^{(r)} - k_{r-1} e^{(r-1)} - \dots - k_1 \dot e - k_0 e$$

so that $e^{(r)} + k_{r-1}e^{(r-1)} + \dots + k_0 e = 0$. The coefficients are chosen so that this polynomial is Hurwitz (all roots have negative real part).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img">
<title>Feedback linearization loop structure (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Feedback Linearization Loop Structure (svg_diagram)</text>
<rect x="30" y="95" width="140" height="60" rx="6" fill="none" stroke="#2a7ae2" stroke-width="2" />
<text x="100" y="120" text-anchor="middle" font-size="12" fill="currentColor">Outer linear law</text>
<text x="100" y="138" text-anchor="middle" font-size="11" fill="currentColor">v = y_d^(r) - K·ε</text>
<rect x="220" y="95" width="170" height="60" rx="6" fill="none" stroke="#d9534f" stroke-width="2" />
<text x="305" y="120" text-anchor="middle" font-size="12" fill="currentColor">Inner nonlinear law</text>
<text x="305" y="138" text-anchor="middle" font-size="11" fill="currentColor">u = (v - Lf^r h)/(Lg Lf^(r-1) h)</text>
<rect x="440" y="95" width="140" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="510" y="120" text-anchor="middle" font-size="12" fill="currentColor">Plant</text>
<text x="510" y="138" text-anchor="middle" font-size="11" fill="currentColor">x' = f(x) + g(x)u</text>
<line x1="6" y1="125" x2="28" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#flarr)" />
<text x="4" y="115" font-size="11" fill="currentColor">y_d</text>
<line x1="170" y1="125" x2="218" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#flarr)" />
<text x="190" y="117" font-size="11" fill="currentColor">v</text>
<line x1="390" y1="125" x2="438" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#flarr)" />
<text x="408" y="117" font-size="11" fill="currentColor">u</text>
<line x1="580" y1="125" x2="628" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#flarr)" />
<text x="606" y="117" font-size="11" fill="currentColor">y</text>
<path d="M600,125 L600,215 L100,215 L100,157" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#flarr)" />
<path d="M305,215 L305,157" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#flarr)" />
<text x="350" y="233" text-anchor="middle" font-size="11" fill="currentColor">state x (and ξ = T(x)) feedback</text>
<text x="320" y="252" text-anchor="middle" font-size="11" fill="currentColor">Inner loop + plant behave as y^(r) = v (chain of r integrators)</text>
</svg>

#### Normal Form, Internal Dynamics, and Zero Dynamics

If $r < n$, a coordinate change $[\boldsymbol\eta;\ \boldsymbol\xi] = T(\mathbf{x})$ with $\boldsymbol\xi = [y, \dot y, \dots, y^{(r-1)}]^T$ puts the system into **normal form**:

$$\dot{\boldsymbol\eta} = \Phi(\boldsymbol\eta, \boldsymbol\xi), \qquad \dot\xi_i = \xi_{i+1}\ (i<r), \qquad \dot\xi_r = b(\boldsymbol\eta,\boldsymbol\xi) + a(\boldsymbol\eta,\boldsymbol\xi)\,u$$

The $\boldsymbol\eta$ states are the **internal dynamics**. They are unobservable from $y$ and are not affected by the linearizing law. The **zero dynamics** are $\dot{\boldsymbol\eta} = \Phi(\boldsymbol\eta, \mathbf{0})$. If they are asymptotically stable, the plant is **minimum phase** and input-output linearization is safe to apply. If they are unstable (non-minimum phase, for example a plant with a right-half-plane zero), perfect output tracking drives the internal states to infinity. Alternative outputs, approximate linearization, or other methods are then required.

#### Input-State (Full) Linearization

Full-state linearization asks whether some output $h(\mathbf{x})$ gives relative degree $r = n$, so there are no internal dynamics. Such an $h$ exists if and only if both conditions hold:

1. $\operatorname{rank}\,[g,\ ad_f g,\ \dots,\ ad_f^{n-1} g] = n$ (a nonlinear controllability condition).
2. The distribution $\operatorname{span}\{g,\ ad_f g,\ \dots,\ ad_f^{n-2} g\}$ is **involutive** (closed under Lie brackets, a Frobenius-theorem condition).

The output is then found by solving $L_{ad_f^{k} g} h = 0$ for $k = 0,\dots,n-2$ with $L_{ad_f^{n-1} g}\, h \neq 0$.

#### Computed-Torque Control of Manipulators

For a robot with joint vector $\mathbf{q}$:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) = \boldsymbol\tau$$

The computed-torque law is a multi-input feedback linearization:

$$\boldsymbol\tau = M(\mathbf{q})\Big(\ddot{\mathbf{q}}_d - K_d\dot{\mathbf{e}} - K_p\mathbf{e}\Big) + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q})$$

which gives $\ddot{\mathbf{e}} + K_d\dot{\mathbf{e}} + K_p\mathbf{e} = \mathbf{0}$. For a single link, $J\ddot q + b\dot q + mgl\sin q = \tau$, the law is $\tau = J v + b\dot q + mgl\sin q$ with $v = \ddot q_d - k_d\dot e - k_p e$.

#### Multi-Input Multi-Output (MIMO) Extension

For $m$ outputs with vector relative degree $(r_1,\dots,r_m)$:

$$\begin{bmatrix} y_1^{(r_1)} \\ \vdots \\ y_m^{(r_m)} \end{bmatrix} = \boldsymbol\alpha(\mathbf{x}) + E(\mathbf{x})\,\mathbf{u}, \qquad \mathbf{u} = E(\mathbf{x})^{-1}\big(\mathbf{v} - \boldsymbol\alpha(\mathbf{x})\big)$$

$E(\mathbf{x})$ is the **decoupling matrix** and must be invertible over the operating region.

#### Robustness Limitations

With model estimates (hatted quantities), the cancellation is imperfect, and the tracking error obeys the linear dynamics driven by a residual:

$$e^{(r)} + k_{r-1}e^{(r-1)} + \dots + k_0 e = \Delta(\mathbf{x}, t)$$

where $\Delta$ collects the mismatch. A bounded $\Delta$ gives a bounded error that tends to shrink as $k_0$ grows. A *state-dependent* $\Delta$ (for example a mismatched quadratic term) can destabilize the loop, as the simulation below demonstrates.

Other practical issues:

- **Singularities**: $L_g L_f^{r-1}h = 0$ (or a singular $E(\mathbf{x})$) makes the control undefined or unbounded.
- **Cancellation of beneficial nonlinearity**: for example damping terms. Cancelling them costs control effort and removes natural robustness.
- **Derivative information**: $\dot e, \ddot e,\ \dots$ must come from sensors, observers, or model-based computation. Raw numerical differentiation amplifies noise.
- **Actuator saturation and unmodeled dynamics**: can invalidate the idealized integrator chain.
- **Sampled-data effects**: a continuous-time law applied via zero-order hold approximates the design only when the sample time is small relative to the closed-loop bandwidth. [Inference] A heuristic often used in practice is a sampling rate at least an order of magnitude above the closed-loop bandwidth.

#### Symbolic Derivation

Consider the plant used in the worked example below, with $\dot x_1 = \theta x_1^2 + x_2$, $\dot x_2 = u$, and output $y = x_1$:

```python
import sympy as sp
x1, x2, th, u = sp.symbols('x1 x2 theta u')
x = sp.Matrix([x1, x2])
f = sp.Matrix([th*x1**2 + x2, 0])
g = sp.Matrix([0, 1])
h = x1
def lie(vec, scalar): return (sp.Matrix([scalar]).jacobian(x) * vec)[0]
Lg_h  = sp.simplify(lie(g, h))
Lf_h  = sp.simplify(lie(f, h))
LgLfh = sp.simplify(lie(g, Lf_h))
Lf2_h = sp.simplify(lie(f, Lf_h))
print("L_g h        =", Lg_h)
print("L_f h        =", Lf_h)
print("L_g L_f h    =", LgLfh)
print("L_f^2 h      =", Lf2_h)
v = sp.symbols('v')
u_fl = sp.simplify((v - Lf2_h)/LgLfh)
print("u = (v - Lf^2 h)/(LgLf h) =", u_fl)
```

**Output**

```plaintext
L_g h        = 0
L_f h        = theta*x1**2 + x2
L_g L_f h    = 1
L_f^2 h      = 2*theta*x1*(theta*x1**2 + x2)
u = (v - Lf^2 h)/(LgLf h) = -2*theta*x1*(theta*x1**2 + x2) + v
```

$L_g h = 0$ and $L_g L_f h = 1 \neq 0$, so the relative degree is $r = 2 = n$ and the linearizing law is $u = -2\theta x_1(\theta x_1^2 + x_2) + v$. Symbolic generation of the Lie derivatives, followed by code generation to C, is a common workflow for embedded targets.

### Backstepping

#### Integrator Backstepping Lemma

Consider

$$\dot x_1 = F(x_1) + G(x_1)\,x_2, \qquad \dot x_2 = u$$

Suppose a smooth virtual control $x_2 = \alpha_1(x_1)$ stabilizes the first subsystem with a known Lyapunov function $V_1(x_1)$ satisfying $\dot V_1 \le -W(x_1)$. Define the error variable $z_2 = x_2 - \alpha_1(x_1)$. Then with $V_2 = V_1 + \tfrac{1}{2}z_2^2$ and a control

$$u = \dot\alpha_1 - \frac{\partial V_1}{\partial x_1}G(x_1) - c_2 z_2, \qquad c_2 > 0$$

the whole system is stabilized with $\dot V_2 \le -W(x_1) - c_2 z_2^2$. Repeating this "step back through an integrator" argument generates the recursive design.

#### General Recursion for Strict-Feedback Systems

A **strict-feedback** system has the structure

$$\dot x_i = f_i(\bar{\mathbf{x}}_i) + g_i(\bar{\mathbf{x}}_i)\,x_{i+1}\ (i = 1,\dots,n-1), \qquad \dot x_n = f_n(\mathbf{x}) + g_n(\mathbf{x})\,u$$

where $\bar{\mathbf{x}}_i = [x_1,\dots,x_i]^T$ and each $g_i \neq 0$. For tracking of $y_d(t)$, define $z_1 = x_1 - y_d$ and $z_i = x_i - \alpha_{i-1}$ for $i\ge 2$. The virtual controls are

$$\alpha_1 = \frac{1}{g_1}\big(-c_1 z_1 - f_1 + \dot y_d\big)$$



$$\alpha_i = \frac{1}{g_i}\big(-c_i z_i - g_{i-1}z_{i-1} - f_i + \dot\alpha_{i-1}\big), \qquad i = 2,\dots,n$$

and the actual control is $u = \alpha_n$. With $V_n = \tfrac{1}{2}\sum_{i=1}^{n} z_i^2$, the closed loop satisfies

$$\dot V_n = -\sum_{i=1}^{n} c_i z_i^2 \le 0$$

so $\mathbf{z} \to \mathbf{0}$ exponentially, with each $c_i > 0$ a design gain. The $-g_{i-1}z_{i-1}$ term cancels the cross-term created by the previous stage.

```mermaid
flowchart TD
    A["Verify strict-feedback structure: x_i' = f_i + g_i x(i+1)"] --> B["Step 1: z1 = x1 - y_d, design virtual control alpha_1 from V1"]
    B --> C["Step i: z_i = x_i - alpha_(i-1), design alpha_i, extend V_i"]
    C --> D{"i = n?"}
    D -- "No" --> C
    D -- "Yes" --> E["Real control u = alpha_n"]
    E --> F["Show V_n' = -sum of c_i z_i^2, which is <= 0"]
    F --> G["Add adaptation, robust terms, or command filters if needed"]
    G --> H["Discretize, code-generate, validate with actuator and sensor models"]
```

#### Worked Derivation

For the plant $\dot x_1 = \theta x_1^2 + x_2$, $\dot x_2 = u$ with known $\theta$, regulate to the origin:

1. Let $z_1 = x_1$ and $\alpha_1 = -c_1 x_1 - \theta x_1^2$. With $z_2 = x_2 - \alpha_1$, the first error dynamics become $\dot z_1 = -c_1 z_1 + z_2$.
2. Compute $\dot\alpha_1 = -(c_1 + 2\theta x_1)(\theta x_1^2 + x_2)$.
3. Take $V_2 = \tfrac12 z_1^2 + \tfrac12 z_2^2$ and $u = -z_1 - c_2 z_2 + \dot\alpha_1$. Then $\dot V_2 = -c_1 z_1^2 - c_2 z_2^2$, which gives global asymptotic stability.

The quadratic term $\theta x_1^2$ produces *finite escape time* in open loop. The backstepping law cancels it and still gives a global result.

#### Adaptive Backstepping

If $\theta$ is unknown, replace it by an estimate $\hat\theta$ with error $\tilde\theta = \theta - \hat\theta$:

$$\alpha_1 = -c_1 x_1 - \hat\theta x_1^2, \qquad z_2 = x_2 - \alpha_1, \qquad w = \frac{\partial\alpha_1}{\partial x_1} = -(c_1 + 2\hat\theta x_1)$$

The Lyapunov function is $V = \tfrac12 z_1^2 + \tfrac12 z_2^2 + \tfrac{1}{2\gamma}\tilde\theta^2$ with adaptation gain $\gamma > 0$. Choosing

$$\dot{\hat\theta} = \gamma\, x_1^2\,(z_1 - w z_2), \qquad u = -z_1 - c_2 z_2 + w(\hat\theta x_1^2 + x_2) - x_1^2\,\dot{\hat\theta}$$

cancels all terms containing $\tilde\theta$, leaving $\dot V = -c_1 z_1^2 - c_2 z_2^2$. By LaSalle–Yoshizawa, $z_1, z_2 \to 0$ and $\hat\theta$ stays bounded. The parameter estimate converges to the true value only under a persistent-excitation condition, which regulation to the origin does not provide.

#### Explosion of Complexity and Command Filtering

Each virtual-control derivative $\dot\alpha_{i}$ involves all earlier states, so analytic expressions grow rapidly with $n$. Two standard remedies:

- **Dynamic Surface Control (DSC)**: pass each virtual control through a first-order low-pass filter $\tau_i\dot\beta_i + \beta_i = \alpha_{i}$ and use $\beta_i$ and $\dot\beta_i = (\alpha_i - \beta_i)/\tau_i$ in the next step. The stability proof then holds in a semi-global, ultimately bounded sense.
- **Command-filtered backstepping**: filters the virtual commands as well, and adds compensating signals that remove the effect of filtering errors.

#### Robust Variants

- **Nonlinear damping**: adds a term such as $-\kappa_i\,(\partial\alpha_{i-1}/\partial \mathbf{x})^2 z_i$ to dominate bounded additive uncertainty.
- **Integral action**: prevents steady-state offset from constant disturbances.
- **Function approximators (neural or fuzzy)**: estimate unknown nonlinearities $f_i$ online. [Inference] Guarantees are typically ultimate boundedness within a compact set.

### Comparison and Combined Use

| Aspect | Feedback linearization | Backstepping |
| --- | --- | --- |
| Core idea | Cancel nonlinearities, then apply linear control | Recursive Lyapunov design through a cascade |
| Required structure | Relative degree, involutivity for full-state linearization | Strict-feedback (or pure-feedback) form |
| Handling of useful nonlinearity | Cancels it | Can keep it |
| Parametric uncertainty | Sensitive; needs adaptive or robust extension | Adaptive and robust forms are well developed |
| Stability certificate | Via linear error dynamics (exact only if cancellation is exact) | Lyapunov function constructed during design |
| Complexity growth | Lie derivatives of order $r$ | Virtual-control derivatives, can explode |
| Typical CPS use | Computed torque, motor drives with accurate models | Cascaded drives, flexible joints, UAV loops, adaptive designs |

A common combination is to apply FL to remove the dominant known nonlinearities, then use adaptive or robust backstepping for the residual uncertainty and the cascade structure. Sliding-mode terms can also be added to the outer linear law to harden the loop against cancellation error.

### CPS Application Patterns

- **PMSM drive**: speed (outer, mechanical) → $q$-axis current (inner, electrical) → voltage input. This is a natural two-step backstepping chain, with the $d$-axis current regulated alongside.
- **Flexible-joint robot**: link position, link velocity, motor position, and motor velocity form a four-state strict-feedback chain. FL requires accurate elasticity parameters, while backstepping can include them adaptively.
- **Quadrotor**: translational position → attitude → angular rate cascade, using backstepping or FL at each level.
- **Magnetic levitation and hydraulic actuators**: strongly nonlinear input maps are cancelled by FL or handled by backstepping.
- **DC-DC converters**: averaged models allow FL or backstepping with an adaptive load estimate.

### Simulation Study

**Example**

The plant is $\dot x_1 = \theta x_1^2 + x_2$, $\dot x_2 = u$, initialized at $\mathbf{x}(0) = (0.8, 0)$. Every controller uses the nominal value $\theta_0 = 1$; the true $\theta$ varies. Settings:

- FL gains: $k_1 = 5$, $k_2 = 4$, giving the characteristic polynomial $s^2 + 4s + 5$ (poles $-2 \pm j$).
- Backstepping gains: $c_1 = c_2 = 2$, which also give $s^2 + 4s + 5$ near the origin.
- Adaptive backstepping rate: $\gamma = 2$.
- Integration: RK4 with $dt = 1$ ms over 10 s.

```python
import numpy as np

# Plant: x1' = theta*x1^2 + x2 ; x2' = u   (strict-feedback, relative degree 2 from y = x1)
theta0 = 1.0                     # nominal parameter used by the controllers
c1, c2, gamma = 2.0, 2.0, 2.0    # backstepping gains and adaptation rate
k1, k2 = 5.0, 4.0                # feedback-linearization gains: s^2 + 4s + 5
dt, T = 1e-3, 10.0

def fl(x, th_hat):
    xi2 = theta0*x[0]**2 + x[1]                      # model-based estimate of x1'
    v = -k1*x[0] - k2*xi2
    return -2*theta0*x[0]*xi2 + v, th_hat, 0.0

def bs(x, th_hat):
    a1 = -c1*x[0] - theta0*x[0]**2
    z1, z2 = x[0], x[1] - a1
    w = -(c1 + 2*theta0*x[0])                        # d(alpha1)/d(x1)
    u = -z1 - c2*z2 + w*(theta0*x[0]**2 + x[1])
    return u, th_hat, 0.0

def abs_(x, th_hat):
    a1 = -c1*x[0] - th_hat*x[0]**2
    z1, z2 = x[0], x[1] - a1
    w = -(c1 + 2*th_hat*x[0])
    th_dot = gamma*x[0]**2*(z1 - w*z2)
    u = -z1 - c2*z2 + w*(th_hat*x[0]**2 + x[1]) - x[0]**2*th_dot
    return u, th_hat, th_dot

def simulate(ctrl, theta_true, x0=(0.8, 0.0)):
    x = np.array(x0, float); th_hat = theta0
    n = int(T/dt); iae = 0.0; umax = 0.0; escaped = False
    for _ in range(n):
        def f(x, th_hat):
            u, _, thd = ctrl(x, th_hat)
            return np.array([theta_true*x[0]**2 + x[1], u]), thd, u
        k1_, t1, u = f(x, th_hat)
        k2_, t2, _ = f(x + 0.5*dt*k1_, th_hat + 0.5*dt*t1)
        k3_, t3, _ = f(x + 0.5*dt*k2_, th_hat + 0.5*dt*t2)
        k4_, t4, _ = f(x + dt*k3_, th_hat + dt*t3)
        x = x + dt/6*(k1_ + 2*k2_ + 2*k3_ + k4_)
        th_hat = th_hat + dt/6*(t1 + 2*t2 + 2*t3 + t4)
        iae += abs(x[0])*dt; umax = max(umax, abs(u))
        if abs(x[0]) > 1e3: escaped = True; break
    return iae, umax, abs(x[0]), th_hat, escaped

print(f"{'theta_true':>10s} {'controller':>22s} {'IAE(x1)':>9s} {'max|u|':>9s} {'|x1(T)|':>10s} {'theta_hat(T)':>12s}")
for th in (1.0, 1.3, 2.0):
    for name, c in (("Feedback linearization", fl), ("Backstepping (nominal)", bs), ("Adaptive backstepping", abs_)):
        iae, um, xf, thh, esc = simulate(c, th)
        tail = "ESCAPED" if esc else f"{xf:10.2e}"
        print(f"{th:10.1f} {name:>22s} {iae:9.4f} {um:9.3f} {tail:>10s} {thh:12.4f}")
```

**Output**

IAE is the integral of $\lvert x_1\rvert$ over the run. "Escaped" means $\lvert x_1\rvert$ exceeded $10^3$ and the run was stopped.

| True $\theta$ | Controller | IAE of $x_1$ | Peak $\lvert u\rvert$ | $\lvert x_1(T)\rvert$ | $\hat\theta(T)$ |
| --- | --- | --- | --- | --- | --- |
| 1.0 | Feedback linearization | 0.7711 | 7.584 | $3.90\times10^{-9}$ | 1.0000 |
| 1.0 | Backstepping (nominal) | 0.7711 | 7.584 | $3.90\times10^{-9}$ | 1.0000 |
| 1.0 | Adaptive backstepping | 0.3709 | 15.176 | $1.40\times10^{-9}$ | 3.2946 |
| 1.3 | Feedback linearization | 0.9684 | 7.584 | $4.25\times10^{-9}$ | 1.0000 |
| 1.3 | Backstepping (nominal) | 0.9684 | 7.584 | $4.25\times10^{-9}$ | 1.0000 |
| 1.3 | Adaptive backstepping | 0.3800 | 15.756 | $1.43\times10^{-9}$ | 3.5333 |
| 2.0 | Feedback linearization | 5.9802 | $8.4\times10^{7}$ | escaped | 1.0000 |
| 2.0 | Backstepping (nominal) | 5.9802 | $8.4\times10^{7}$ | escaped | 1.0000 |
| 2.0 | Adaptive backstepping | 0.3990 | 19.075 | $1.47\times10^{-9}$ | 4.2025 |

**Interpretation**

- **FL and nominal backstepping coincide.** Expanding the backstepping law with $c_1 = c_2 = 2$ gives $u = -(1 + c_1c_2)x_1 - (c_1 + c_2)\xi_2 - 2\theta_0 x_1\xi_2$ with $\xi_2 = \theta_0 x_1^2 + x_2$. This is algebraically the FL law with $k_1 = 5$ and $k_2 = 4$. The two methods differ in how they are derived and extended, not in the control law for this plant and these gains.
- **Moderate mismatch ($\theta = 1.3$)** still converges, but the IAE grows by about 26% relative to the matched case.
- **Larger mismatch ($\theta = 2.0$)** causes finite escape from this initial condition. The mis-cancelled quadratic term leaves the region of attraction, and no amount of linear gain tuning changes the structure of the problem. Behavior at other initial conditions will differ.
- **Adaptive backstepping** converges in all three cases. Its final $\hat\theta$ values (3.29 to 4.20) do *not* equal the true $\theta$. The estimate is only guaranteed bounded because the regulation task provides no persistent excitation. [Inference] The lower IAE and roughly doubled peak control effort are consistent with the adaptation transient temporarily raising the effective feedback strength.
- These figures come from a specific plant, initial condition, and integrator setup, and will change with tuning and with real actuators, delays, and noise.

### Implementation Guidance for CPS

1. Derive the control law symbolically (for example with SymPy) and generate fixed-step C code, so the embedded implementation matches the analysis.
2. Prefer measured or observer-based derivative signals over numerical differentiation. State observers or high-gain observers can supply $\dot e$ and similar quantities.
3. Impose **time-scale separation** in cascades: inner loops should be several times faster than outer loops. [Inference] A factor of 5 to 10 is a common rule of thumb, not a guarantee.
4. Guard against singularities (for example $\lvert L_gL_f^{r-1}h\rvert$ near zero) with saturation or switching to a safe fallback law.
5. Account for actuator limits with explicit saturation handling. Saturation can invalidate the Lyapunov arguments, which assume the commanded control is applied.
6. Bound the adaptation with projection or leakage so $\hat\theta$ cannot drift in the presence of noise or disturbances.
7. Validate in simulation with sensor noise, quantization, sample-and-hold, and communication delay before commissioning.

### Common Pitfalls

- Assuming exact cancellation: parametric error in a quadratic or higher-order term can cause instability, not just degraded accuracy.
- Applying output linearization to a non-minimum-phase plant without examining the zero dynamics.
- Ignoring the growth of $\dot\alpha_i$ in long cascades. Use command filtering or a code generator.
- Reading adaptive convergence as parameter identification. Boundedness and tracking do not imply $\hat\theta \to \theta$.
- Choosing very high gains to counter mismatch. This amplifies noise and excites unmodeled dynamics.
- Applying the basic design to a plant that is not in strict-feedback form, without a suitable transformation.

**Conclusion**

Feedback linearization and backstepping give a systematic toolbox for controlling nonlinear CPS actuators over wide operating ranges. Feedback linearization is conceptually direct: it cancels nonlinearities and reduces the problem to linear design, but it depends heavily on model accuracy and on stable zero dynamics. Backstepping builds a Lyapunov certificate recursively, keeps useful structure, and extends naturally to adaptive and robust forms. The simulation shows that the two coincide on a known plant and diverge when the model is wrong. Practical deployments combine symbolic derivation, observer-based state information, saturation handling, and careful discretization.

**Related Topics**

- Adaptive Control and Model Reference Adaptive Control (MRAC)
- Dynamic Surface Control and Command-Filtered Backstepping
- Robust Nonlinear Control and Nonlinear Damping
- Zero Dynamics and Non-Minimum-Phase Systems
- Control Lyapunov Functions and Control Barrier Functions
- High-Gain and Nonlinear State Observers
- Passivity-Based Control and Energy Shaping
- Neural-Network and Fuzzy Approximation-Based Backstepping
- Nonlinear Model Predictive Control Versus Feedback Linearization
- Code Generation for Embedded Nonlinear Controllers