## Lyapunov Stability Theory


### Overview

**Lyapunov stability theory** provides tools for proving that a dynamical system's state stays near an equilibrium (stability) and converges to it (asymptotic stability) **without solving the differential equations**. The central idea is to find a scalar "energy-like" function $V(x)$ that is positive away from the equilibrium and does not increase along trajectories. If such a function exists, the system's behavior is constrained by the geometry of the level sets of $V$.

Lyapunov theory is the standard framework for:

- Certifying stability of nonlinear and uncertain systems where eigenvalue analysis does not apply.
- Designing stabilizing controllers (control Lyapunov functions, backstepping, adaptive control).
- Analyzing robustness (input-to-state stability), switched and hybrid systems, and networked control with delays.
- Producing machine-checkable safety and stability certificates for Cyber-Physical Systems (CPS), which is increasingly relevant in Industry 4.0 where controllers run on shared networks and edge hardware.

### Prerequisite Refresher: State-Space Models and Equilibria

A **state-space model** describes a system by its state vector $x \in \mathbb{R}^n$ and a vector field $f$:

$$\dot{x} = f(x), \qquad x(0) = x_0$$

for an autonomous (time-invariant) system, or $\dot{x} = f(t,x)$ for a time-varying one. An **equilibrium point** $x^*$ satisfies $f(x^*) = 0$. Without loss of generality, an equilibrium can be shifted to the origin by the change of variables $\tilde{x} = x - x^*$, so the theory is usually stated for $x = 0$. A system with a controller $u = \kappa(x)$ is analyzed through its closed-loop vector field $f(x,\kappa(x))$.

The **Lie derivative** (derivative of $V$ along trajectories) is

$$\dot{V}(x) = \frac{\partial V}{\partial x} f(x) = \nabla V(x)^\top f(x)$$

It can be computed without knowing the solution $x(t)$, which is the key computational advantage.

### Stability Definitions

For $\dot{x} = f(x)$ with $f(0)=0$ and $f$ locally Lipschitz, the equilibrium $x=0$ is:

| Property | Definition |
| --- | --- |
| **Stable** (in the sense of Lyapunov) | For every $\varepsilon>0$ there exists $\delta>0$ such that $\lVert x(0)\rVert<\delta \Rightarrow \lVert x(t)\rVert<\varepsilon$ for all $t\ge 0$ |
| **Unstable** | Not stable |
| **Asymptotically stable (AS)** | Stable, and there is $\delta>0$ such that $\lVert x(0)\rVert<\delta \Rightarrow x(t)\to 0$ as $t\to\infty$ |
| **Globally asymptotically stable (GAS)** | Asymptotically stable, and $x(t)\to0$ for every initial condition $x(0)\in\mathbb{R}^n$ |
| **Exponentially stable (ES)** | There exist $k,\lambda,\delta>0$ such that $\lVert x(t)\rVert \le k\lVert x(0)\rVert e^{-\lambda t}$ whenever $\lVert x(0)\rVert<\delta$ |
| **Globally exponentially stable (GES)** | The ES bound holds for all initial conditions |

**Key Points**

- Stability and attractivity are independent concepts. Asymptotic stability requires both. Convergence of all trajectories to the origin does not by itself imply stability, because trajectories can make large excursions first.
- Exponential stability implies asymptotic stability, but not conversely. For example, $\dot{x}=-x^3$ is asymptotically stable but not exponentially stable.
- For linear time-invariant (LTI) systems, local and global properties coincide. For nonlinear systems they generally do not.

#### Comparison Function Classes

Modern statements of Lyapunov theory use comparison functions:

- A continuous function $\alpha:[0,a)\to[0,\infty)$ is **class $\mathcal{K}$** if it is strictly increasing with $\alpha(0)=0$. It is **class $\mathcal{K}_\infty$** if additionally $a=\infty$ and $\alpha(r)\to\infty$ as $r\to\infty$.
- A function $\beta(r,s)$ is **class $\mathcal{KL}$** if $\beta(\cdot,s)$ is class $\mathcal{K}$ for each fixed $s$ and $\beta(r,\cdot)$ is decreasing to $0$ for each fixed $r$.

Asymptotic stability is equivalent to the existence of a class $\mathcal{KL}$ function $\beta$ with $\lVert x(t)\rVert\le\beta(\lVert x(0)\rVert,t)$ for initial states in a neighborhood of the origin.

### Lyapunov's Direct Method

#### Definiteness

A $C^1$ function $V:D\to\mathbb{R}$ on a domain $D\ni0$ is:

- **Positive definite** if $V(0)=0$ and $V(x)>0$ for all $x\in D\setminus\{0\}$.
- **Positive semidefinite** if $V(x)\ge0$ on $D$.
- **Radially unbounded** if $V(x)\to\infty$ as $\lVert x\rVert\to\infty$.
- **Decrescent** (time-varying case) if $V(t,x)\le W(x)$ for some positive definite $W$.

#### Main Theorems

Let $x=0$ be an equilibrium of $\dot{x}=f(x)$, let $D\subset\mathbb{R}^n$ be a domain containing the origin, and let $V:D\to\mathbb{R}$ be continuously differentiable and positive definite.

| Condition on $\dot{V}$ | Conclusion |
| --- | --- |
| $\dot{V}(x)\le 0$ on $D$ | Origin is **stable** |
| $\dot{V}(x)<0$ on $D\setminus\{0\}$ | Origin is **asymptotically stable** |
| $D=\mathbb{R}^n$, $V$ radially unbounded, $\dot{V}(x)<0$ for all $x\ne0$ | Origin is **globally asymptotically stable** |
| $k_1\lVert x\rVert^p\le V(x)\le k_2\lVert x\rVert^p$ and $\dot{V}(x)\le-k_3\lVert x\rVert^p$ on $D$ ($k_1,k_2,k_3,p>0$) | Origin is **exponentially stable** (globally if $D=\mathbb{R}^n$) |

**Why it works (geometric intuition).** The sublevel set $\Omega_c=\{x : V(x)\le c\}$ is a "bowl". If $\dot{V}\le0$ on its boundary, a trajectory that starts inside can never cross out, because crossing outward would require $V$ to increase. Choosing $c$ small enough to fit within a ball of radius $\varepsilon$ and an inner ball inside $\Omega_c$ gives the $\varepsilon$-$\delta$ argument. Radial unboundedness guarantees that sublevel sets are bounded (compact), which is needed so that the argument holds globally.

**Key Points**

- A Lyapunov function is a **sufficient** condition. Failing to find one does not prove instability.
- Lyapunov functions are not unique. Different choices give different regions of attraction estimates and decay-rate bounds.
- Without radial unboundedness, $\dot{V}<0$ everywhere does not imply global asymptotic stability, since sublevel sets can be unbounded and trajectories can escape.

#### Diagram: Lyapunov Stability Picture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="520" height="340" role="img">
<rect x="0" y="0" width="520" height="340" fill="#ffffff" />
<text x="260" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Lyapunov Stability: ε-δ Picture (svg_diagram)</text>
<circle cx="260" cy="185" r="125" fill="#f4f8fd" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<circle cx="260" cy="185" r="50" fill="#e4f3e4" stroke="#333333" stroke-width="2" />
<path d="M285,200 C335,140 345,235 295,262 C245,290 180,240 210,195 C230,160 280,165 268,184 C262,194 258,188 260,185" fill="none" stroke="#c0392b" stroke-width="2.5" />
<circle cx="285" cy="200" r="4" fill="#c0392b" />
<circle cx="260" cy="185" r="4" fill="#111111" />
<text x="296" y="216" font-family="sans-serif" font-size="12" fill="#111111">x(0)</text>
<text x="238" y="176" font-family="sans-serif" font-size="12" fill="#111111">x = 0</text>
<text x="228" y="144" font-family="sans-serif" font-size="13" fill="#111111">δ (initial ball)</text>
<text x="352" y="104" font-family="sans-serif" font-size="13" fill="#111111">ε (trajectory stays inside)</text>
<text x="260" y="326" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Asymptotic stability: the trajectory also converges to x = 0</text>
</svg>

#### Diagram: Choosing a Stability Analysis Method

```mermaid
flowchart TD
    A["System x_dot = f(x), equilibrium at 0"] --> B{"Linear (or accurate linearization)?"}
    B -- "Yes" --> C["Eigenvalues of A, or solve A^T P + P A = -Q"]
    B -- "No" --> D["Indirect method: Jacobian eigenvalues at equilibrium"]
    D --> E{"All Re(lambda) < 0 or any Re(lambda) > 0?"}
    E -- "Yes" --> F["Local exponential stability or instability"]
    E -- "No: some Re(lambda) = 0" --> G["Inconclusive: use direct method"]
    C --> H["Quantify rate and region"]
    G --> I["Search for candidate V(x): energy, quadratic, SOS, learned"]
    I --> J{"V positive definite and V_dot negative definite?"}
    J -- "Yes" --> K["Asymptotic stability (global if radially unbounded)"]
    J -- "V_dot only negative semidefinite" --> L["LaSalle invariance principle"]
    J -- "No" --> M["Try different V, or instability theorem"]
    L --> K
    F --> H
    K --> H
```

### Worked Example 1: Scalar System With Vanishing Linearization

**Example**

Consider $\dot{x}=-x^3$. The linearization at $x=0$ is $\dot{x}=0$, which has a zero eigenvalue, so the indirect method is inconclusive. Choose $V(x)=x^2$:

$$\dot{V}=2x\cdot(-x^3)=-2x^4$$

$V$ is positive definite and radially unbounded, and $\dot{V}$ is negative definite for $x\neq0$. Therefore the origin is **globally asymptotically stable**. It is **not exponentially stable**: solving explicitly gives $x(t)=x_0/\sqrt{1+2x_0^2t}$, which decays like $t^{-1/2}$, slower than any exponential.

### Worked Example 2: Damped Pendulum

**Example**

A pendulum with unit-normalized dynamics, viscous damping coefficient $b>0$ and $g/\ell$ denoting gravity over length:

$$\dot{\theta}=\omega,\qquad \dot{\omega}=-b\,\omega-\frac{g}{\ell}\sin\theta$$

Choose the total mechanical energy as the candidate:

$$V(\theta,\omega)=\frac{g}{\ell}\left(1-\cos\theta\right)+\tfrac{1}{2}\omega^2$$

$V$ is positive definite on $D=\{\lvert\theta\rvert<\pi\}$. Its derivative along trajectories is

$$\dot{V}=\frac{g}{\ell}\sin\theta\;\omega+\omega\left(-b\omega-\frac{g}{\ell}\sin\theta\right)=-b\,\omega^2$$

Because $\dot{V}\le0$ but vanishes on the entire line $\omega=0$ (not just at the origin), $\dot{V}$ is only **negative semidefinite**. The direct theorem gives stability only. LaSalle's principle (next section) recovers asymptotic stability.

### LaSalle's Invariance Principle

When $\dot{V}$ is only negative semidefinite, **LaSalle's invariance principle** can still establish convergence.

**Theorem.** Let $\Omega\subset D$ be a compact set that is positively invariant for $\dot{x}=f(x)$. Let $V:D\to\mathbb{R}$ be $C^1$ with $\dot{V}(x)\le0$ on $\Omega$. Define $E=\{x\in\Omega:\dot{V}(x)=0\}$ and let $M$ be the largest invariant set contained in $E$. Then every solution starting in $\Omega$ approaches $M$ as $t\to\infty$.

**Corollaries.**

1. If $V$ is positive definite and $\dot{V}\le0$ near the origin, and no solution other than $x(t)\equiv0$ stays identically in $\{\dot{V}=0\}$, the origin is asymptotically stable.
2. If this holds on all of $\mathbb{R}^n$ and $V$ is radially unbounded, the origin is globally asymptotically stable.

**Completing the pendulum example.** On $E=\{\omega=0\}$, a trajectory can remain in $E$ only if $\dot{\omega}=0$ as well, which requires $\sin\theta=0$. Within $\lvert\theta\rvert<\pi$ this forces $\theta=0$. So $M=\{(0,0)\}$ and the origin is **asymptotically stable**.

**Estimating the region of attraction.** The sublevel set $\{V<2g/\ell\}$ (taking the connected component containing the origin) avoids the unstable equilibria at $\theta=\pm\pi$, where $V=2g/\ell$. So that component is contained in the region of attraction. Initial states with $V<2g/\ell$ converge to the origin.

LaSalle's principle applies to **autonomous** (and periodic) systems. For general time-varying systems, Barbalat's lemma is used instead.

### Lyapunov's Indirect Method (Linearization)

For $\dot{x}=f(x)$ with $f$ continuously differentiable and $f(0)=0$, let

$$A=\frac{\partial f}{\partial x}\bigg|_{x=0}$$

| Eigenvalues of $A$ | Conclusion for the nonlinear system |
| --- | --- |
| All with $\mathrm{Re}(\lambda_i)<0$ | Origin is locally **exponentially stable** |
| At least one with $\mathrm{Re}(\lambda_i)>0$ | Origin is **unstable** |
| Some with $\mathrm{Re}(\lambda_i)=0$, none positive | **Inconclusive**: higher-order terms decide |

The method is local only. It gives no information about the size of the region of attraction. In the pendulum, $A=\begin{bmatrix}0&1\\-g/\ell&-b\end{bmatrix}$ has eigenvalues with negative real part for $b>0$, confirming local exponential stability, consistent with the Lyapunov analysis.

### Linear Systems and the Lyapunov Equation

For $\dot{x}=Ax$, consider quadratic candidates $V(x)=x^\top Px$ with $P=P^\top\succ0$. Then

$$\dot{V}=x^\top\left(A^\top P+PA\right)x$$

**Theorem.** $A$ is Hurwitz (all eigenvalues have negative real part) if and only if for every $Q=Q^\top\succ0$ the **continuous-time Lyapunov equation**

$$A^\top P+PA=-Q$$

has a unique solution $P=P^\top\succ0$. In that case $P=\int_0^\infty e^{A^\top t}Qe^{At}\,dt$.

**Convergence-rate bound.** Since $\dot{V}\le-\frac{\lambda_{\min}(Q)}{\lambda_{\max}(P)}V$, the comparison lemma gives

$$\lVert x(t)\rVert\le\sqrt{\frac{\lambda_{\max}(P)}{\lambda_{\min}(P)}}\;e^{-\frac{\lambda_{\min}(Q)}{2\lambda_{\max}(P)}t}\,\lVert x(0)\rVert$$

**Example**

Take $A=\begin{bmatrix}0&1\\-2&-3\end{bmatrix}$ (eigenvalues $-1$ and $-2$) and $Q=I$. Writing $P=\begin{bmatrix}p_1&p_2\\p_2&p_3\end{bmatrix}$, the Lyapunov equation expands to:

$$-4p_2=-1,\qquad p_1-3p_2-2p_3=0,\qquad 2p_2-6p_3=-1$$

Solving gives $p_2=\tfrac14$, $p_3=\tfrac14$, $p_1=\tfrac54$:

$$P=\begin{bmatrix}1.25&0.25\\0.25&0.25\end{bmatrix}$$

$\det P=0.25>0$ and $\mathrm{tr}\,P>0$, so $P\succ0$. Its eigenvalues are approximately $1.309$ and $0.191$, giving the bound $\lVert x(t)\rVert\le2.618\,e^{-0.382\,t}\lVert x(0)\rVert$. The true slowest mode decays like $e^{-t}$, so the Lyapunov bound is valid but conservative. The result depends on the choice of $Q$.

### Discrete-Time Systems

For $x_{k+1}=f(x_k)$, the "derivative" is replaced by the difference

$$\Delta V(x)=V\!\left(f(x)\right)-V(x)$$

and asymptotic stability follows from $V$ positive definite with $\Delta V$ negative definite. For linear systems $x_{k+1}=Ax_k$ with $V=x^\top Px$, the **discrete Lyapunov (Stein) equation** is

$$A^\top PA-P=-Q$$

and $A$ is Schur (all eigenvalues satisfy $\lvert\lambda_i\rvert<1$) if and only if this has a solution $P\succ0$ for every $Q\succ0$. This form is directly relevant to sampled-data controllers running on PLCs and microcontrollers.

### Instability and Converse Theorems

**Chetaev's instability theorem.** Let $V$ be $C^1$ with $V(0)=0$, and suppose that every neighborhood of the origin contains a point where $V>0$. Define $U=\{x\in B_r: V(x)>0\}$. If $\dot{V}>0$ on $U$, the origin is unstable.

**Converse Lyapunov theorems.** If the origin is exponentially stable (and $f$ is suitably smooth), a Lyapunov function satisfying the exponential-stability inequalities exists. Similar results hold for asymptotic stability, with a smooth $V$ on the region of attraction. These are existence results: they do not provide a constructive recipe, which is why finding $V$ remains the central practical challenge.

### Time-Varying Systems and Barbalat's Lemma

For $\dot{x}=f(t,x)$, the notions become **uniform** in the initial time $t_0$. Uniform asymptotic stability holds if there exist class $\mathcal{K}$ functions $\alpha_1,\alpha_2,\alpha_3$ and a $C^1$ function $V(t,x)$ with

$$\alpha_1(\lVert x\rVert)\le V(t,x)\le\alpha_2(\lVert x\rVert),\qquad \frac{\partial V}{\partial t}+\frac{\partial V}{\partial x}f(t,x)\le-\alpha_3(\lVert x\rVert)$$

**Barbalat's lemma.** If $\phi:[0,\infty)\to\mathbb{R}$ is uniformly continuous and $\lim_{t\to\infty}\int_0^t\phi(\tau)\,d\tau$ exists and is finite, then $\phi(t)\to0$.

It is the standard tool in adaptive control, where the Lyapunov derivative is only negative semidefinite because parameter-error terms do not appear in $\dot{V}$. The usual argument shows $V$ is bounded, then $\int\lVert e\rVert^2<\infty$, then $\dot{e}$ bounded so $e$ is uniformly continuous, and finally $e\to0$ by Barbalat.

### Region of Attraction Estimation

The **region of attraction (ROA)** of an asymptotically stable equilibrium is the set of initial states whose trajectories converge to it. A Lyapunov-based inner estimate is the largest sublevel set that satisfies the decrease condition:

$$\Omega_{c^*}=\{x:V(x)\le c^*\},\qquad c^*=\sup\{c:\dot{V}(x)<0\ \ \forall x\in\Omega_c\setminus\{0\}\}$$

Practical methods:

- **Quadratic $V$ from linearization:** use $P$ from the Lyapunov equation and find the largest $c$ such that $\dot{V}<0$ on $\{x^\top Px\le c\}$.
- **Sum-of-squares (SOS) programming:** search for polynomial $V$ and SOS multipliers with semidefinite programming, which certifies set containment rigorously for polynomial dynamics.
- **Sampling-based estimates:** cheap, but they provide evidence rather than a proof.

### Control Lyapunov Functions and Controller Design

For $\dot{x}=f(x)+g(x)u$, a **control Lyapunov function (CLF)** is a positive definite, radially unbounded $V$ such that

$$\inf_{u}\left[L_fV(x)+L_gV(x)\,u\right]<0\qquad\forall x\ne0$$

where $L_fV=\nabla V^\top f$ and $L_gV=\nabla V^\top g$. A CLF exists if and only if the system is asymptotically stabilizable by a feedback (Artstein's theorem, with continuity at the origin handled by the small control property). For a single-input system, **Sontag's universal formula** with $a=L_fV$ and $b=L_gV$ gives

$$u=\begin{cases}-\dfrac{a+\sqrt{a^2+b^4}}{b}&b\ne0\\[2mm]0&b=0\end{cases}$$

**Example**

For $\dot{x}=x^2+u$ with $V=\tfrac12x^2$: $a=x^3$ and $b=x$. Sontag's formula yields

$$u=-x^2-x\sqrt{x^2+1}$$

so the closed loop is $\dot{x}=-x\sqrt{x^2+1}$, giving $\dot{V}=-x^2\sqrt{x^2+1}<0$ for $x\ne0$. The origin is globally asymptotically stable, and near the origin the closed loop behaves like $\dot{x}\approx-x$.

Related Lyapunov-based design techniques:

- **Backstepping:** recursively constructs a CLF for strict-feedback systems by adding one state at a time.
- **Passivity-based control:** shapes the energy function (for example, energy shaping plus damping injection in Euler-Lagrange systems).
- **Adaptive control:** extends $V$ with a parameter-error term $\tilde{\theta}^\top\Gamma^{-1}\tilde{\theta}$ so the update law cancels the unknown-parameter terms in $\dot{V}$.
- **Lyapunov-based MPC:** adds a CLF decrease constraint to guarantee closed-loop stability.

### Input-to-State Stability

For $\dot{x}=f(x,u)$ with exogenous input $u$ (disturbance, noise, or reference), **input-to-state stability (ISS)** requires a class $\mathcal{KL}$ function $\beta$ and a class $\mathcal{K}$ function $\gamma$ with

$$\lVert x(t)\rVert\le\beta(\lVert x(0)\rVert,t)+\gamma\!\left(\sup_{0\le\tau\le t}\lVert u(\tau)\rVert\right)$$

A sufficient condition is an **ISS-Lyapunov function**: a $C^1$ function $V$ with class $\mathcal{K}_\infty$ bounds $\alpha_1,\alpha_2$ and

$$\frac{\partial V}{\partial x}f(x,u)\le-\alpha_3(\lVert x\rVert)+\sigma(\lVert u\rVert)$$

with $\alpha_3\in\mathcal{K}_\infty$ and $\sigma\in\mathcal{K}$. The **small-gain theorem** gives ISS-based conditions for stability of interconnected subsystems, which is how large networked CPS are analyzed modularly.

### LMIs, Switched Systems, and SOS

**Linear matrix inequality (LMI) form.** Stability of $\dot{x}=Ax$ is equivalent to feasibility of

$$P\succ0,\qquad A^\top P+PA\prec0$$

which is a convex semidefinite program. This formulation extends to:

- **Uncertain systems (quadratic stability):** require a single $P$ with $A_i^\top P+PA_i\prec0$ at all vertices $A_i$ of a polytopic uncertainty set.
- **Switched linear systems:** a **common Lyapunov function** $V=x^\top Px$ satisfying $A_i^\top P+PA_i\prec0$ for all modes $i$ guarantees stability under arbitrary switching. If none exists, multiple Lyapunov functions with **dwell-time** or average dwell-time constraints can still certify stability for slow switching.
- **Controller synthesis:** with the change of variables $X=P^{-1}$ and $Y=KX$, state-feedback design $\dot{x}=(A+BK)x$ becomes the LMI $AX+XA^\top+BY+Y^\top B^\top\prec0$, $X\succ0$.
- **Delay systems:** Lyapunov-Krasovskii functionals (and Lyapunov-Razumikhin functions) handle time delays by including integral terms of the delayed state.

**Sum-of-squares programming** generalizes this to polynomial systems by searching for polynomial $V$ whose positivity and decrease conditions are written as SOS constraints. [Inference] Computational cost grows quickly with state dimension and polynomial degree, so SOS is typically practical for low-to-moderate dimensional models.

### Computational Implementation

#### Solving Lyapunov Equations

```python
import numpy as np
from scipy.linalg import solve_continuous_lyapunov, solve_discrete_lyapunov

A = np.array([[0.0, 1.0],
              [-2.0, -3.0]])
Q = np.eye(2)

# Continuous time: A^T P + P A = -Q
# SciPy solves a X + X a^H = q, so pass a = A^T and q = -Q
P = solve_continuous_lyapunov(A.T, -Q)
print("P =\n", P)                       # [[1.25, 0.25], [0.25, 0.25]]
print("eig(P) =", np.linalg.eigvalsh(P))  # approx [0.191, 1.309]
print("eig(A) =", np.linalg.eigvals(A))   # -1, -2

# Discrete time: A_d^T P A_d - P = -Q
Ad = np.array([[0.9, 0.2],
               [0.0, 0.8]])
Pd = solve_discrete_lyapunov(Ad.T, Q)   # solves a X a^H - X + q = 0
print("Pd positive definite:", np.all(np.linalg.eigvalsh(Pd) > 0))
```

**Output**

```plaintext
P =
 [[1.25 0.25]
 [0.25 0.25]]
eig(P) = [0.19098301 1.30901699]
eig(A) = [-1. -2.]
Pd positive definite: True
```

The values of $P$ match the hand calculation above. Formatting of the printed digits may vary slightly by NumPy version and eigenvalue ordering.

#### Numerically Checking a Lyapunov Function Along a Trajectory

```python
import numpy as np
from scipy.integrate import solve_ivp

g_over_l, b = 9.81, 0.5

def pendulum(t, s):
    theta, omega = s
    return [omega, -b * omega - g_over_l * np.sin(theta)]

def V(theta, omega):
    return g_over_l * (1.0 - np.cos(theta)) + 0.5 * omega**2

t_eval = np.linspace(0.0, 20.0, 2001)
sol = solve_ivp(pendulum, (0.0, 20.0), [2.0, 0.0],
                t_eval=t_eval, rtol=1e-9, atol=1e-12)

Vs = V(sol.y[0], sol.y[1])
print("max increase of V between samples:", np.max(np.diff(Vs)))
print("V(0) =", Vs[0], " V(T) =", Vs[-1])
```

**Output**

The starting energy is $V(0)=9.81(1-\cos 2)\approx13.9$, which is below the level $2g/\ell\approx19.6$ that bounds the guaranteed region. The largest sample-to-sample increase in $V$ should be zero or at the level of integration round-off, and $V(T)$ should be near zero because the trajectory converges to the origin. Exact printed digits depend on solver tolerances.

#### Heuristic Sampling-Based ROA Estimate

```python
import numpy as np

def estimate_roa_level(f, P, n_samples=200_000, radius=5.0, seed=0):
    """Largest c such that Vdot < 0 on all SAMPLED points with V <= c.
    Heuristic only: sampling does not certify the set."""
    rng = np.random.default_rng(seed)
    n = P.shape[0]
    X = rng.uniform(-radius, radius, size=(n_samples, n))
    V = np.einsum('ij,jk,ik->i', X, P, X)
    Vdot = np.array([2.0 * x @ P @ f(x) for x in X])
    bad = (Vdot >= 0.0) & (V > 1e-9)
    return V[bad].min() if bad.any() else np.inf   # c* estimate
```

A sampled estimate can miss thin bad regions. Treat it as a screening tool and confirm with SOS or interval-arithmetic verification when a certificate is required.

#### LMI Feasibility and a Common Lyapunov Function (Optional, Requires `cvxpy`)

```python
import numpy as np
import cvxpy as cp

A1 = np.array([[-1.0,  2.0], [0.0, -3.0]])
A2 = np.array([[-2.0,  0.0], [1.0, -1.0]])
n, eps = 2, 1e-6

P = cp.Variable((n, n), symmetric=True)
constraints = [P >> np.eye(n)]
for Ai in (A1, A2):
    constraints.append(Ai.T @ P + P @ Ai << -eps * np.eye(n))

prob = cp.Problem(cp.Minimize(0), constraints)
prob.solve()
print(prob.status)   # "optimal" if a common quadratic Lyapunov function exists
```

If the problem is infeasible, no **common quadratic** Lyapunov function exists. That does not by itself prove the switched system is unstable under arbitrary switching, because non-quadratic or multiple Lyapunov functions may still exist.

### Applications in CPS and Industry 4.0

| Domain | Lyapunov-based use | Typical function or tool |
| --- | --- | --- |
| Robot manipulators and AGVs | Stability of PD plus gravity-compensation and tracking controllers | Energy function $\tfrac12\dot{q}^\top M(q)\dot{q}+\tfrac12 e^\top K_pe$ |
| Power electronics (DC-DC converters, inverters) | Large-signal stability of switching converters beyond small-signal models | Energy-based or passivity-based $V$, LMIs |
| Microgrids and smart grids | Stability of droop-controlled inverters and network-coupled generators | Energy functions, ISS and small-gain arguments |
| Networked control systems | Stability under delays, packet drops, and sampling jitter | Lyapunov-Krasovskii functionals, switched-system Lyapunov functions |
| Adaptive and learning-based control | Guarantees for online parameter adaptation and neural-network controllers | Augmented $V$ with parameter error, Barbalat's lemma |
| Safety-critical autonomy | Stability and safety filters on controllers | CLF and control barrier function quadratic programs |
| Process control and chemical plants | Stability of nonlinear reactors and distributed processes | Entropy- or energy-like functions, SOS |
| Digital twins and runtime monitoring | Online checking that a deployed controller's certificate still holds when plant parameters drift | Quadratic $V$ re-verification, ISS margins |
| Multi-agent and swarm systems | Consensus and formation stability | Graph-Laplacian quadratic functions |

**Learned Lyapunov functions** are an active research area: neural networks are trained to satisfy the Lyapunov conditions on samples, then verified with SMT solvers or other formal methods. The training loss alone does not constitute a proof, so formal verification is a separate required step.

### Common Pitfalls

- **Using $\dot{V}\le0$ to claim asymptotic stability.** This establishes only stability, unless LaSalle's principle (or a similar argument) supplies convergence.
- **Forgetting radial unboundedness** when claiming global stability. A function such as $V=\dfrac{x^2}{1+x^2}$ is bounded and can make a false "global" argument.
- **Assuming a failed search implies instability.** Only an instability theorem (for example Chetaev's) proves instability.
- **Over-trusting linearization** when eigenvalues lie on the imaginary axis.
- **Applying LaSalle's principle without a compact positively invariant set** or to a non-autonomous system.
- **Treating the quadratic bound as the true decay rate.** Lyapunov bounds are sufficient and usually conservative.
- **Ignoring discretization.** A continuous-time certificate does not automatically transfer to a sampled implementation. Check the discrete-time condition or use a sufficiently small sampling period with an analysis that accounts for it.
- **Ignoring unmodeled dynamics.** Stability is a property of the model. Robustness margins (ISS gains, uncertainty sets) are needed to claim anything about the physical plant.

**Conclusion**

Lyapunov stability theory converts the question "does this system converge?" into the search for a scalar function with the right sign properties. The direct method certifies stability, asymptotic stability, and exponential stability for nonlinear systems without solving them. LaSalle's principle, Barbalat's lemma, and converse theorems extend it to semidefinite derivatives, time-varying systems, and existence guarantees. For linear systems the problem reduces to the Lyapunov equation and LMIs. In control design, control Lyapunov functions, backstepping, passivity, and ISS turn the same machinery into constructive synthesis tools. The main practical challenge is finding a good $V$, which is addressed through physical energy functions, convex optimization (LMIs and SOS), and emerging learning-based search with formal verification.

**Related Topics**

- Control Lyapunov Functions and Control Barrier Functions (safety-critical control)
- Backstepping and Lyapunov redesign
- Passivity, dissipativity, and port-Hamiltonian systems
- Input-to-state stability and small-gain theorems
- Sum-of-squares programming and region-of-attraction computation
- Lyapunov-Krasovskii functionals for time-delay systems
- Stability of switched and hybrid systems (dwell time, multiple Lyapunov functions)
- Adaptive control and persistence of excitation
- Lyapunov-based model predictive control and stability of MPC
- Neural Lyapunov functions and formal verification
- Lyapunov exponents and stability of chaotic systems
- Stability of networked and multi-agent consensus systems