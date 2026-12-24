## State-Space Modeling


### Overview

State-space modeling represents a dynamic system as a set of first-order differential (or difference) equations written in matrix form. Instead of a single input-output transfer function, the model tracks an internal **state vector** $x(t)\in\mathbb{R}^n$ that summarizes everything about the past needed to predict future behavior given future inputs.

For a continuous-time linear time-invariant (LTI) system:

$$\dot{x}(t) = Ax(t) + Bu(t)$$



$$y(t) = Cx(t) + Du(t)$$

where $x\in\mathbb{R}^n$ is the state, $u\in\mathbb{R}^m$ the input, $y\in\mathbb{R}^p$ the output, $A\in\mathbb{R}^{n\times n}$ the system matrix, $B\in\mathbb{R}^{n\times m}$ the input matrix, $C\in\mathbb{R}^{p\times n}$ the output matrix, and $D\in\mathbb{R}^{p\times m}$ the feedthrough matrix.

In Cyber-Physical Systems (CPS) and Industry 4.0, state-space models are the foundation for multivariable control (LQR, MPC), state estimation (Kalman filtering), digital twins, fault detection, and model-based design of robots, drives, power electronics, thermal processes, and vehicles. They handle multiple-input multiple-output (MIMO) plants, internal variables that are not directly measured, and time-domain simulation naturally.

**Key Points**

- The state is not unique: any invertible change of coordinates $x=Tz$ gives an equivalent model with the same input-output behavior.
- The minimal number of states equals the order of the system; the transfer function $G(s)=C(sI-A)^{-1}B+D$ is invariant to the choice of coordinates.
- State-space handles MIMO systems, nonzero initial conditions, and time-varying or nonlinear extensions that transfer functions do not.
- Controllability and observability determine whether the state can be steered and reconstructed.

---

### State, Input, and Output Variables

#### Choosing States

States are typically energy-storing variables or quantities whose derivatives appear in the physical laws:

| Domain | Typical State Variables |
| --- | --- |
| Mechanical (translational) | Position, velocity |
| Mechanical (rotational) | Angle, angular velocity |
| Electrical | Capacitor voltage, inductor current |
| Thermal | Temperature of each thermal mass |
| Fluid / level | Tank level, pressure, volume |
| Chemical | Concentrations, reactor temperature |
| Electromechanical | Armature current, shaft speed, shaft position |

The number of independent energy-storing elements normally equals the model order $n$.

#### Inputs, Disturbances, and Outputs

- **Inputs** $u$: manipulated variables (voltage, torque, valve position, heater power).
- **Disturbances** $w$: exogenous signals entering through a matrix $E$: $\dot{x}=Ax+Bu+Ew$.
- **Outputs** $y$: measured or performance variables, which may be any linear combination of states and inputs.

---

### Deriving State-Space Models from Physics

#### Procedure

1. Write the governing physical laws (Newton, Kirchhoff, energy and mass balances).
2. Select state variables so that each independent energy storage has one state.
3. Express each $\dot{x}_i$ as a function of states and inputs.
4. Select outputs and form $C$ and $D$.
5. Check units, dimensions, and limiting behavior.

#### Example: Mass-Spring-Damper

A mass $m$ on a spring $k$ and damper $c$, driven by force $F$:

$$m\ddot{p} + c\dot{p} + kp = F$$

Choose $x_1=p$, $x_2=\dot{p}$, $u=F$, $y=p$:

$$\begin{bmatrix}\dot{x}_1\\\dot{x}_2\end{bmatrix}=\begin{bmatrix}0&1\\-k/m&-c/m\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix}+\begin{bmatrix}0\\1/m\end{bmatrix}u,\qquad y=\begin{bmatrix}1&0\end{bmatrix}x$$

For $m=1$ kg, $c=0.5$ N·s/m, $k=4$ N/m: eigenvalues of $A$ solve $\lambda^2+0.5\lambda+4=0$, giving $\lambda=-0.25\pm j1.98$ (a lightly damped oscillator with $\omega_n=2$ rad/s and $\zeta=0.125$).

#### Example: DC Motor

Armature voltage $v$, armature current $i$, shaft speed $\omega$, resistance $R$, inductance $L$, back-EMF constant $K_e$, torque constant $K_t$, inertia $J$, viscous friction $b$:

$$L\frac{di}{dt}=-Ri-K_e\omega+v,\qquad J\frac{d\omega}{dt}=K_ti-b\omega-\tau_L$$

With $x=[i,\ \omega]^T$, $u=v$, disturbance $w=\tau_L$:

$$\dot{x}=\begin{bmatrix}-R/L&-K_e/L\\K_t/J&-b/J\end{bmatrix}x+\begin{bmatrix}1/L\\0\end{bmatrix}v+\begin{bmatrix}0\\-1/J\end{bmatrix}\tau_L$$

Adding the shaft angle $\theta$ as a third state ($\dot\theta=\omega$) gives a position-servo model.

#### Example: Two-Tank Level System

Linearized about an operating point with tank cross-sections $A_1,A_2$ and linearized valve conductances $\alpha_1,\alpha_2$, level deviations $h_1,h_2$ and inflow deviation $q$:

$$A_1\dot{h}_1=q-\alpha_1h_1,\qquad A_2\dot{h}_2=\alpha_1h_1-\alpha_2h_2$$



$$\dot{x}=\begin{bmatrix}-\alpha_1/A_1&0\\\alpha_1/A_2&-\alpha_2/A_2\end{bmatrix}x+\begin{bmatrix}1/A_1\\0\end{bmatrix}q$$



---

### Conversion Between Transfer Functions and State Space

#### From State Space to Transfer Function

$$G(s)=C(sI-A)^{-1}B+D=\frac{C\,\mathrm{adj}(sI-A)\,B}{\det(sI-A)}+D$$

The poles of $G(s)$ are eigenvalues of $A$ (after cancellation of any uncontrollable or unobservable modes).

#### From Transfer Function to State Space (Realizations)

For $G(s)=\dfrac{b_{n-1}s^{n-1}+\dots+b_1s+b_0}{s^n+a_{n-1}s^{n-1}+\dots+a_1s+a_0}$ (strictly proper):

**Controllable canonical form:**

$$A_c=\begin{bmatrix}0&1&0&\cdots&0\\0&0&1&\cdots&0\\\vdots&&&\ddots&\vdots\\0&0&0&\cdots&1\\-a_0&-a_1&-a_2&\cdots&-a_{n-1}\end{bmatrix},\quad B_c=\begin{bmatrix}0\\0\\\vdots\\0\\1\end{bmatrix},\quad C_c=\begin{bmatrix}b_0&b_1&\cdots&b_{n-1}\end{bmatrix}$$

**Observable canonical form:** the transpose structure, $A_o=A_c^T$, $B_o=C_c^T$, $C_o=B_c^T$.

**Modal (diagonal) form:** for distinct eigenvalues, $A=\mathrm{diag}(\lambda_1,\dots,\lambda_n)$, and each state evolves independently. For complex pairs, a real block-diagonal form with $2\times2$ blocks is used.

**Example.** $G(s)=\dfrac{3s+5}{s^2+4s+6}$ gives

$$A=\begin{bmatrix}0&1\\-6&-4\end{bmatrix},\quad B=\begin{bmatrix}0\\1\end{bmatrix},\quad C=\begin{bmatrix}5&3\end{bmatrix},\quad D=0$$

If the numerator degree equals the denominator degree, first divide to extract the constant $D$.

#### Realizations of Time-Delay and MIMO Systems

- A pure delay is infinite-dimensional; use a Padé approximation of order $k$ to obtain a finite state-space model.
- MIMO transfer-function matrices are realized by Gilbert's method, block-canonical forms, or minimal-realization algorithms (Ho-Kalman, balanced truncation).

---

### Similarity Transformations

For invertible $T$ and $x=Tz$:

$$\dot z=T^{-1}ATz+T^{-1}Bu,\qquad y=CTz+Du$$



$$\tilde A=T^{-1}AT,\quad\tilde B=T^{-1}B,\quad\tilde C=CT,\quad\tilde D=D$$

Invariants under similarity: eigenvalues, transfer function, controllability and observability (as properties), and Markov parameters $CA^kB$.

**Why transform:**

- Diagonalization (decoupled modes): $T$ = matrix of eigenvectors.
- Canonical forms for controller and observer design.
- Balanced realizations (equal controllability and observability Gramians) for model reduction.
- Scaling for numerical conditioning.

---

### Solution of the State Equation

#### Continuous-Time

$$x(t)=e^{At}x(0)+\int_0^te^{A(t-\tau)}Bu(\tau)\,d\tau$$

The **state-transition matrix** $\Phi(t)=e^{At}=\mathcal{L}^{-1}\{(sI-A)^{-1}\}$ propagates the free response.

Computation methods:

| Method | Idea | Notes |
| --- | --- | --- |
| Eigen-decomposition | $e^{At}=Ve^{\Lambda t}V^{-1}$ | Fails or ill-conditions for defective or near-defective $A$ |
| Laplace inverse | $\mathcal{L}^{-1}\{(sI-A)^{-1}\}$ | Good for small symbolic problems |
| Cayley-Hamilton / series | $\sum A^kt^k/k!$ truncated | Poor for large $\|At\|$ |
| Scaling and squaring with Padé | Standard numerical method | Used by `scipy.linalg.expm` and MATLAB `expm` |

**Example.** For $A=\begin{bmatrix}0&1\\-2&-3\end{bmatrix}$ with eigenvalues $-1,-2$:

$$e^{At}=\begin{bmatrix}2e^{-t}-e^{-2t}&e^{-t}-e^{-2t}\\-2e^{-t}+2e^{-2t}&-e^{-t}+2e^{-2t}\end{bmatrix}$$

#### Stability

The system $\dot x=Ax$ is asymptotically stable if and only if all eigenvalues of $A$ have strictly negative real parts. Equivalently, for any $Q\succ0$ the Lyapunov equation $A^TP+PA=-Q$ has a unique solution $P\succ0$.

---

### Discrete-Time State-Space Models

$$x[k+1]=A_dx[k]+B_du[k],\qquad y[k]=Cx[k]+Du[k]$$

#### Exact Discretization (Zero-Order Hold)

For sample period $T_s$ with input held constant between samples:

$$A_d=e^{AT_s},\qquad B_d=\int_0^{T_s}e^{A\sigma}\,d\sigma\,B=A^{-1}(A_d-I)B\ \ (\text{if }A\text{ invertible})$$

A numerically robust approach computes both from one matrix exponential:

$$\exp\!\left(\begin{bmatrix}A&B\\0&0\end{bmatrix}T_s\right)=\begin{bmatrix}A_d&B_d\\0&I\end{bmatrix}$$

#### Other Methods

| Method | Mapping | Property |
| --- | --- | --- |
| Forward Euler | $A_d\approx I+AT_s$ | Can destabilize stable systems if $T_s$ is large |
| Backward Euler | $A_d\approx(I-AT_s)^{-1}$ | Stable for stable $A$, damps dynamics |
| Tustin (bilinear) | $s\to\frac{2}{T_s}\frac{z-1}{z+1}$ | Preserves stability, warps frequency |
| First-order hold | Linear interpolation of $u$ | Better for smooth inputs |

Discrete-time stability requires all eigenvalues of $A_d$ to lie strictly inside the unit circle.

#### Example

For $A=\begin{bmatrix}0&1\\-4&-0.5\end{bmatrix}$, $B=\begin{bmatrix}0\\1\end{bmatrix}$, $T_s=0.1$ s:

```python
import numpy as np
import control as ct

A = np.array([[0, 1], [-4, -0.5]])
B = np.array([[0], [1]])
C = np.array([[1, 0]])
D = np.array([[0]])

sys_c = ct.ss(A, B, C, D)
sys_d = ct.c2d(sys_c, 0.1, method="zoh")
print(sys_d.A)
print(sys_d.B)
print("eig(Ad):", np.linalg.eigvals(sys_d.A))
print("|eig|  :", np.abs(np.linalg.eigvals(sys_d.A)))
```

**Output**



```
[[ 0.98   0.0984]
 [-0.3936 0.9301]]    # approximate values
[[0.0049]
 [0.0984]]            # approximate values
|eig| ≈ 0.9753 for both complex eigenvalues
```

The eigenvalue magnitude satisfies $\lvert\lambda_d\rvert=e^{-\sigma T_s}=e^{-0.25\cdot0.1}\approx0.9753$ (the continuous real part is $-0.25$). [Inference: printed matrix entries are approximate and depend on the library version.]

---

### Controllability and Observability

#### Controllability

The pair $(A,B)$ is controllable if any initial state can be driven to any final state in finite time by some input. The controllability matrix is

$$\mathcal{C}=\begin{bmatrix}B&AB&A^2B&\cdots&A^{n-1}B\end{bmatrix}$$

and the system is controllable if and only if $\mathrm{rank}(\mathcal{C})=n$.

**PBH (Popov-Belevitch-Hautus) test:** $(A,B)$ is controllable iff $\mathrm{rank}[\lambda I-A\ \ B]=n$ for every eigenvalue $\lambda$ of $A$. It identifies which modes are uncontrollable.

#### Observability

The pair $(A,C)$ is observable if the initial state can be reconstructed from output and input histories. The observability matrix is

$$\mathcal{O}=\begin{bmatrix}C\\CA\\CA^2\\\vdots\\CA^{n-1}\end{bmatrix},\qquad\mathrm{rank}(\mathcal{O})=n\iff\text{observable}$$

**PBH test:** $\mathrm{rank}\begin{bmatrix}\lambda I-A\\C\end{bmatrix}=n$ for every eigenvalue $\lambda$.

#### Duality

$(A,B)$ is controllable iff $(A^T,B^T)$ is observable. Observer design for $(A,C)$ is therefore the dual of state-feedback design for $(A^T,C^T)$.

#### Gramians

For stable $A$, the controllability and observability Gramians solve Lyapunov equations:

$$AW_c+W_cA^T=-BB^T,\qquad A^TW_o+W_oA=-C^TC$$

Their eigenvalues quantify *how much* control or output energy is associated with each direction, which a rank test cannot. Near-rank-deficient matrices signal poorly conditioned designs even when the rank test passes.

#### Worked Example

$A=\begin{bmatrix}1&0\\0&2\end{bmatrix}$, $B=\begin{bmatrix}1\\0\end{bmatrix}$, $C=\begin{bmatrix}1&1\end{bmatrix}$:

$$\mathcal{C}=\begin{bmatrix}1&1\\0&0\end{bmatrix}\ (\text{rank }1),\qquad\mathcal{O}=\begin{bmatrix}1&1\\1&2\end{bmatrix}\ (\text{rank }2)$$

The system is observable but not controllable: the mode at $\lambda=2$ (state $x_2$) cannot be influenced by $u$. Because that mode is unstable, the system is not even stabilizable.

#### Related Notions

| Property | Definition |
| --- | --- |
| Stabilizable | All uncontrollable modes are stable |
| Detectable | All unobservable modes are stable |
| Minimal realization | Both controllable and observable; order equals McMillan degree |

---

### Kalman Decomposition

Any LTI system can be transformed into a block structure separating four subspaces:

- controllable and observable,
- controllable but unobservable,
- uncontrollable but observable,
- uncontrollable and unobservable.

The transfer function reflects only the controllable-and-observable part. Hidden modes (pole-zero cancellations) are invisible in $G(s)$ but still affect the internal state and can cause internal instability.

---

### Linearization of Nonlinear Systems

Most CPS plants are nonlinear:

$$\dot x=f(x,u),\qquad y=h(x,u)$$

Around an equilibrium $(x_0,u_0)$ where $f(x_0,u_0)=0$, define deviations $\delta x=x-x_0$, $\delta u=u-u_0$:

$$A=\left.\frac{\partial f}{\partial x}\right|_{(x_0,u_0)},\quad B=\left.\frac{\partial f}{\partial u}\right|_{(x_0,u_0)},\quad C=\left.\frac{\partial h}{\partial x}\right|_{(x_0,u_0)},\quad D=\left.\frac{\partial h}{\partial u}\right|_{(x_0,u_0)}$$

**Example: Pendulum.** $\ddot\theta=-\dfrac{g}{\ell}\sin\theta-\dfrac{b}{m\ell^2}\dot\theta+\dfrac{1}{m\ell^2}\tau$ with $x=[\theta,\dot\theta]^T$:

- At the downward equilibrium $\theta_0=0$: $A=\begin{bmatrix}0&1\\-g/\ell&-b/(m\ell^2)\end{bmatrix}$ (stable).
- At the inverted equilibrium $\theta_0=\pi$: $A=\begin{bmatrix}0&1\\g/\ell&-b/(m\ell^2)\end{bmatrix}$ (one positive eigenvalue, unstable).

The linear model is valid only near the operating point, and its accuracy degrades with distance from it. Gain scheduling, LPV models, or nonlinear methods are used when the operating range is wide.

---

### Time-Domain Simulation

```python
import numpy as np
import control as ct
import matplotlib.pyplot as plt

m, c, k = 1.0, 0.5, 4.0
A = np.array([[0, 1], [-k/m, -c/m]])
B = np.array([[0], [1/m]])
C = np.array([[1, 0]])
D = np.array([[0]])
sys = ct.ss(A, B, C, D)

# Step response and initial-condition response
t = np.linspace(0, 20, 2000)
t1, y1 = ct.step_response(sys, t)
t2, y2 = ct.initial_response(sys, t, X0=[1.0, 0.0])

# Controllability and observability
Co = ct.ctrb(A, B)
Ob = ct.obsv(A, C)
print("rank ctrb:", np.linalg.matrix_rank(Co))
print("rank obsv:", np.linalg.matrix_rank(Ob))
print("poles    :", ct.poles(sys))

# Transfer-function equivalent
print(ct.ss2tf(sys))

plt.plot(t1, y1, label="step")
plt.plot(t2, y2, label="initial x0=[1,0]")
plt.legend(); plt.grid(True); plt.xlabel("t (s)")
plt.show()
```

**Output**



```
rank ctrb: 2
rank obsv: 2
poles    : [-0.25+1.98431348j -0.25-1.98431348j]
G(s) = 1 / (s^2 + 0.5 s + 4)
```

[Inference: formatting of printed output varies by library version.]

#### Manual Simulation (Fixed-Step RK4)

```python
def rk4_step(f, x, u, h):
    k1 = f(x, u)
    k2 = f(x + 0.5 * h * k1, u)
    k3 = f(x + 0.5 * h * k2, u)
    k4 = f(x + h * k3, u)
    return x + (h / 6) * (k1 + 2 * k2 + 2 * k3 + k4)

f = lambda x, u: A @ x + (B @ np.atleast_1d(u))
x = np.array([1.0, 0.0])
h = 0.01
traj = []
for _ in range(2000):
    x = rk4_step(f, x, 0.0, h)
    traj.append(C @ x)
```

Stiff systems (widely separated eigenvalues, common in thermal-electrical couplings) require implicit solvers such as BDF or Radau instead of explicit RK methods.

---

### Model Identification and Parameter Sources

| Source | Method |
| --- | --- |
| First principles | Physical laws with parameters from datasheets, CAD, or measurements |
| Black-box identification | Subspace methods (N4SID, MOESP), prediction-error methods, ARX/ARMAX converted to state space |
| Gray-box | Physical structure with unknown parameters fitted to data |
| Frequency-response data | Vector fitting, loewner framework |
| Data-driven | Dynamic mode decomposition (DMD), SINDy, neural state-space models |

**Subspace identification outline (N4SID):**

1. Build block Hankel matrices from input and output data.
2. Compute an oblique projection to estimate the extended observability matrix.
3. Use an SVD to choose order $n$ and extract the state sequence or $(A,C)$ directly.
4. Estimate $B$ and $D$ by least squares.

```python
import numpy as np
import control as ct

# Simplified: identify a model from simulated data (requires the 'slycot' extras
# for ct.ssid in some versions, or use sippy / pysindy for alternatives).
```

[Inference: subspace identification APIs differ between toolboxes (MATLAB `n4sid`, Python `sippy`, `nfoursid`); consult the library documentation in use.]

Practical identification requires persistently exciting inputs, appropriate sampling rate (about 10 times the highest dynamics of interest), detrending, and validation on held-out data.

---

### Model Reduction

When a model has many states (finite-element models, digital twins), reduce it while preserving input-output behavior:

| Method | Idea | Property |
| --- | --- | --- |
| Modal truncation | Keep dominant eigenmodes | Simple, retains physical meaning |
| Balanced truncation | Remove states with small Hankel singular values | A priori error bound $\le2\sum_{i>r}\sigma_i$ for stable systems |
| Singular perturbation | Treat fast states as quasi-static | Preserves DC gain |
| Krylov / moment matching | Match transfer-function moments | Scales to very large systems |
| Proper orthogonal decomposition (POD) | Project onto data-derived basis | Common for nonlinear and PDE systems |

---

### Extensions

| Class | Form |
| --- | --- |
| Linear time-varying (LTV) | $\dot x=A(t)x+B(t)u$ |
| Linear parameter-varying (LPV) | $\dot x=A(\rho)x+B(\rho)u$ with measurable scheduling parameter $\rho$ |
| Descriptor / DAE | $E\dot x=Ax+Bu$ with singular $E$ (constraints) |
| Stochastic | $\dot x=Ax+Bu+Gw$, $y=Cx+v$ with noise (basis for Kalman filtering) |
| Hybrid / switched | Discrete modes with continuous dynamics, e.g., on/off actuators |
| Delay systems | $\dot x(t)=Ax(t)+A_dx(t-\theta)+Bu$ (infinite-dimensional) |
| Port-Hamiltonian | Energy-based structure preserving passivity |
| Nonlinear | $\dot x=f(x,u)$, $y=h(x,u)$ |

---

### Modeling Workflow

```mermaid
flowchart TD
    A[Define purpose: control, estimation, simulation, diagnosis] --> B[Select inputs, outputs, disturbances]
    B --> C[Derive physics or collect data]
    C --> D[Choose states and write state equations]
    D --> E{Nonlinear?}
    E -- Yes --> F[Linearize at operating points or keep nonlinear model]
    E -- No --> G[Form A, B, C, D]
    F --> G
    G --> H[Scale and non-dimensionalize states]
    H --> I[Check stability, controllability, observability]
    I --> J{Model too large or stiff?}
    J -- Yes --> K[Reduce order or use stiff solver]
    J -- No --> L[Discretize for digital implementation]
    K --> L
    L --> M[Validate against measurements]
    M --> N{Fit adequate?}
    N -- No --> C
    N -- Yes --> O[Use for controller, observer, or digital twin]
```

---

### Block Structure of a State-Space Model

(svg_diagram) The figure below shows the signal flow of the standard LTI state-space model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<title>State-Space Block Diagram (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">State-Space Signal Flow (svg_diagram)</text>

<text x="14" y="110">u</text>

<line x1="26" y1="106" x2="64" y2="106" stroke="#333" marker-end="url(#a1)" />

<rect x="66" y="86" width="50" height="40" fill="`#eaf2ff`" stroke="`#1f6feb`" />

<text x="91" y="111" text-anchor="middle">B</text>

<line x1="116" y1="106" x2="168" y2="106" stroke="#333" marker-end="url(#a1)" />

<circle cx="180" cy="106" r="12" fill="#fff" stroke="#333" />
<text x="176" y="110">+</text>
<line x1="192" y1="106" x2="240" y2="106" stroke="#333" marker-end="url(#a1)" />
<text x="206" y="98" font-size="10">ẋ</text>
<rect x="242" y="86" width="60" height="40" fill="#fdf3e1" stroke="#d97706" />
<text x="272" y="111" text-anchor="middle">∫ dt</text>
<line x1="302" y1="106" x2="420" y2="106" stroke="#333" />
<text x="330" y="98" font-size="10">x</text>
<circle cx="350" cy="106" r="3" fill="#333" />
<line x1="350" y1="106" x2="350" y2="190" stroke="#333" />
<line x1="350" y1="190" x2="180" y2="190" stroke="#333" />
<rect x="236" y="172" width="50" height="36" fill="#eaf2ff" stroke="#1f6feb" />
<text x="261" y="195" text-anchor="middle">A</text>
<line x1="180" y1="190" x2="180" y2="120" stroke="#333" marker-end="url(#a1)" />
<rect x="422" y="86" width="50" height="40" fill="#eaf2ff" stroke="#1f6feb" />
<text x="447" y="111" text-anchor="middle">C</text>
<line x1="472" y1="106" x2="528" y2="106" stroke="#333" marker-end="url(#a1)" />
<circle cx="540" cy="106" r="12" fill="#fff" stroke="#333" />
<text x="536" y="110">+</text>
<line x1="552" y1="106" x2="600" y2="106" stroke="#333" marker-end="url(#a1)" />
<text x="606" y="110">y</text>
<line x1="40" y1="106" x2="40" y2="50" stroke="#333" />
<line x1="40" y1="50" x2="540" y2="50" stroke="#333" />
<rect x="270" y="34" width="50" height="32" fill="#e8f7ee" stroke="#15803d" />
<text x="295" y="55" text-anchor="middle">D</text>
<line x1="540" y1="50" x2="540" y2="94" stroke="#333" marker-end="url(#a1)" />
<text x="14" y="248" font-size="11" fill="#555">Schematic; ẋ = Ax + Bu, y = Cx + Du.</text>
</svg>

---

### Practical Considerations in CPS and Industry 4.0

#### Scaling and Conditioning

States with very different magnitudes (for example, position in meters and current in amperes) cause ill-conditioned matrices. Scale states and inputs to comparable ranges, and use balancing or diagonal scaling before computing controllability matrices. The raw controllability matrix $\mathcal{C}$ becomes numerically rank-deficient for moderate $n$ even when the system is controllable, so prefer PBH tests, Gramian-based measures, or staircase (Hessenberg) algorithms for $n$ beyond about 6 to 8 [Inference: threshold depends on the matrix entries].

#### Digital Twins

A state-space model running in parallel with the physical asset, corrected by a state estimator, provides virtual sensors for unmeasured variables, fault residuals $r=y-\hat y$, and what-if simulation for predictive maintenance. Model drift (wear, fouling, temperature) requires periodic re-identification or online parameter estimation.

#### Sensors and Actuators

Include sensor and actuator dynamics (bandwidth, saturation, quantization, delay) as additional states or nonlinear blocks when they are within the control bandwidth. Unmodeled actuator lag is a common cause of discrepancy between simulation and hardware.

#### Sampling and Implementation

Choose $T_s$ about 10 to 30 times faster than the closed-loop bandwidth. Implement matrices as fixed-size arrays with precomputed values on the target controller (PLC, microcontroller, FPGA) and check fixed-point or single-precision rounding effects for ill-conditioned models.

#### Networked and Distributed Plants

Large plants are modeled as interconnected subsystems $\dot x_i=A_ix_i+B_iu_i+\sum_{j\ne i}A_{ij}x_j$, supporting decentralized and distributed control. Network delay and packet loss can be incorporated as extra states or as stochastic switching.

---

### Comparison with Transfer-Function Models

| Aspect | Transfer Function | State Space |
| --- | --- | --- |
| Representation | Input-output only | Internal states plus I/O |
| MIMO | Matrix of transfer functions, cumbersome | Natural |
| Initial conditions | Assumed zero | Included |
| Hidden modes | Cancel and disappear | Preserved and analyzable |
| Nonlinear / time-varying extension | Not directly | Direct |
| Frequency-domain intuition | Strong | Via $C(j\omega I-A)^{-1}B+D$ |
| Design methods | Root locus, Bode, PID | Pole placement, LQR, Kalman, MPC |
| Uniqueness | Unique (for given I/O) | Non-unique up to similarity |

---

### Common Pitfalls

- **Non-minimal models:** extra states from redundant coordinates create uncontrollable or unobservable modes that confuse design.
- **Wrong sign or unit conventions:** electromechanical back-EMF and torque constants must be consistent.
- **Applying linearized models far from the operating point:** the results can be qualitatively wrong.
- **Neglecting actuator dynamics and delay:** causes optimistic stability margins.
- **Numerically fragile tests:** rank decisions with default tolerances can mislead for large or badly scaled systems.
- **Direct matrix exponentials via eigen-decomposition for defective matrices:** use scaling-and-squaring Padé.
- **Discretizing with forward Euler at large $T_s$:** can destabilize a stable plant.
- **Confusing equilibrium and operating trajectory:** linearization about a non-equilibrium point requires including the drift term $f(x_0,u_0)\ne0$.
- **Treating transfer-function equivalence as full equivalence:** two models with the same $G(s)$ may differ in hidden modes and initial-condition response.

---

### Conclusion

State-space modeling provides a unified, matrix-based description of dynamic systems that captures internal behavior, supports MIMO structure, and scales from first-principles derivations to data-driven identification. Mastery involves choosing meaningful states, deriving or identifying $(A,B,C,D)$, converting between representations, discretizing correctly, and verifying controllability, observability, and stability. These models underpin modern control design (state feedback, observers, optimal and predictive control), digital twins, and diagnostics in CPS and Industry 4.0, provided that scaling, validity range, actuator and sensor dynamics, and sampling effects are respected.

**Related Topics**

- State feedback and pole placement
- State observers and the Luenberger observer
- Linear Quadratic Regulator (LQR) design
- Kalman filtering and the Linear Quadratic Gaussian (LQG) controller
- Model predictive control in state space
- Lyapunov stability theory
- Balanced realization and model order reduction
- Subspace system identification (N4SID, MOESP)
- Linear parameter-varying and switched systems
- Digital twins and state estimation for CPS