## Linearization of Nonlinear Models

### Purpose and Context

Nearly every physical system modeled so far — pendulum-arm gravity torques, manipulator mass/Coriolis/gravity terms, motor magnetic saturation — is fundamentally nonlinear. Classical control theory (transfer functions, root locus, frequency response, PID tuning rules) is built entirely on linear time-invariant (LTI) system theory. Linearization is the formal mathematical bridge that makes classical techniques applicable to nonlinear physical plants by producing a locally valid linear approximation about a chosen operating point.

### The Core Idea: First-Order Taylor Expansion

For a general nonlinear function $f(x)$, the first-order Taylor series expansion about an operating point $x_0$ is:

$$f(x) \approx f(x_0) + \frac{df}{dx}\bigg|_{x_0}(x - x_0)$$

Defining the deviation variable $\delta x = x - x_0$, this becomes:

$$f(x) \approx f(x_0) + \frac{df}{dx}\bigg|_{x_0}\delta x$$

The linearized model describes only the **incremental behavior** $\delta x$ around $x_0$ — it says nothing about behavior far from that point, and its accuracy degrades as $|\delta x|$ grows. **[Inference]** The practically acceptable range of $\delta x$ for a "good enough" linear approximation is system-specific and is typically validated empirically or via simulation rather than derived analytically in introductory treatments.

### Equilibrium Points

Linearization is almost always performed about an **equilibrium point** $(x_0, u_0)$ — a state and input combination at which the system is at rest, satisfying:

$$\dot{x} = f(x_0, u_0) = 0$$

For a nonlinear state-space system $\dot{\mathbf{x}} = f(\mathbf{x}, \mathbf{u})$, equilibria are found by solving $f(\mathbf{x}_0,\mathbf{u}_0) = \mathbf{0}$ for $\mathbf{x}_0$ given a chosen constant input $\mathbf{u}_0$ (or vice versa). A nonlinear system can have multiple equilibria — e.g., a pendulum has both a stable equilibrium (hanging down) and an unstable equilibrium (balanced upright).

### Multivariable Linearization: The Jacobian Method

For a general nonlinear state-space system:

$$\dot{\mathbf{x}} = f(\mathbf{x}, \mathbf{u}), \qquad \mathbf{y} = h(\mathbf{x}, \mathbf{u})$$

Linearizing about equilibrium $(\mathbf{x}_0, \mathbf{u}_0)$ via multivariable Taylor expansion, retaining only first-order terms, produces the standard linear state-space form:

$$\delta\dot{\mathbf{x}} = A\,\delta\mathbf{x} + B\,\delta\mathbf{u}, \qquad \delta\mathbf{y} = C\,\delta\mathbf{x} + D\,\delta\mathbf{u}$$

where the matrices are Jacobians evaluated at the equilibrium point:

$$A = \frac{\partial f}{\partial \mathbf{x}}\bigg|_{(\mathbf{x}_0,\mathbf{u}_0)}, \qquad B = \frac{\partial f}{\partial \mathbf{u}}\bigg|_{(\mathbf{x}_0,\mathbf{u}_0)}, \qquad C = \frac{\partial h}{\partial \mathbf{x}}\bigg|_{(\mathbf{x}_0,\mathbf{u}_0)}, \qquad D = \frac{\partial h}{\partial \mathbf{u}}\bigg|_{(\mathbf{x}_0,\mathbf{u}_0)}$$

For $\mathbf{x} = [x_1,\ldots,x_n]^T$ and $f = [f_1,\ldots,f_n]^T$, the $A$ matrix expands element-wise as:

$$A_{ij} = \frac{\partial f_i}{\partial x_j}\bigg|_{(\mathbf{x}_0,\mathbf{u}_0)}$$

and similarly for $B$, $C$, $D$ with respect to inputs.

### Worked Example: Simple Pendulum

The nonlinear pendulum equation of motion (a single-link rotational system with gravity, following directly from the Newtonian mechanics for robotic systems methodology):

$$J\ddot\theta + b\dot\theta + mg\ell\sin\theta = \tau(t)$$

In state-space form with $x_1 = \theta$, $x_2 = \dot\theta$, $u = \tau$:

$$\dot x_1 = x_2$$



$$\dot x_2 = -\frac{b}{J}x_2 - \frac{mg\ell}{J}\sin x_1 + \frac{1}{J}u$$

**Equilibrium 1 — hanging down** ($x_{10}=0$, $x_{20}=0$, $u_0=0$): $\sin(0)=0$ satisfies equilibrium.

**Equilibrium 2 — inverted/balanced** ($x_{10}=\pi$, $x_{20}=0$, $u_0=0$): $\sin(\pi)=0$ also satisfies equilibrium.

**Linearizing about $x_{10}=0$ (hanging down):**

$$\frac{\partial f_2}{\partial x_1}\bigg|_{x_1=0} = -\frac{mg\ell}{J}\cos(0) = -\frac{mg\ell}{J}$$



$$A = \begin{bmatrix}0 & 1\\ -\frac{mg\ell}{J} & -\frac{b}{J}\end{bmatrix}, \qquad B = \begin{bmatrix}0\\1/J\end{bmatrix}$$

The eigenvalues of $A$ (with $b$ small) are near $\pm j\sqrt{mg\ell/J}$ — **complex conjugate, stable oscillatory** poles, correctly predicting the pendulum's natural tendency to oscillate about the downward position.

**Linearizing about $x_{10}=\pi$ (inverted):**

$$\frac{\partial f_2}{\partial x_1}\bigg|_{x_1=\pi} = -\frac{mg\ell}{J}\cos(\pi) = +\frac{mg\ell}{J}$$



$$A = \begin{bmatrix}0 & 1\\ +\frac{mg\ell}{J} & -\frac{b}{J}\end{bmatrix}$$

Now the $(2,1)$ entry has flipped sign, producing one **positive real eigenvalue** — confirming the well-known physical fact that the inverted pendulum equilibrium is unstable, and that active feedback control is required to stabilize it. This example is the single clearest illustration in control theory of why **the choice of operating point fundamentally changes the qualitative stability behavior** of the linearized model, even though both points came from the identical underlying nonlinear equation.

### Converting the Linearized Model to a Transfer Function

Once $A$, $B$, $C$, $D$ are obtained, the standard Laplace-domain transfer function follows via the state-space-to-transfer-function formula:

$$G(s) = C(sI-A)^{-1}B + D$$

For the pendulum hanging-down case (with $C = [1\ 0]$, $D=0$, output $=\theta$):

$$\frac{\Theta(s)}{U(s)} = \frac{1/J}{s^2+\frac{b}{J}s+\frac{mg\ell}{J}}$$

matching the standard second-order form with $\omega_n = \sqrt{mg\ell/J}$, $\zeta = \dfrac{b}{2\sqrt{mgl\cdot J}}$ — directly reusing the standard second-order system analysis already established for mass-spring-damper and RLC systems.

### Linearizing Manipulator Dynamics

Applying the same Jacobian methodology to the general manipulator equation (previously derived):

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = \boldsymbol{\tau}$$

linearized about a fixed configuration $\mathbf{q}_0$ with $\dot{\mathbf{q}}_0 = 0$ (a common choice — the Coriolis term $C\dot{\mathbf{q}}$ is quadratic in velocity and therefore contributes **zero** to the first-order linearization about any zero-velocity equilibrium):

$$M(\mathbf{q}_0)\delta\ddot{\mathbf{q}} + B_{eff}\,\delta\dot{\mathbf{q}} + \left[\frac{\partial G}{\partial\mathbf{q}}\right]_{\mathbf{q}_0}\delta\mathbf{q} \approx \delta\boldsymbol{\tau}$$

This is a **coupled linear MIMO system** valid only near $\mathbf{q}_0$ — a key practical limitation motivating gain-scheduled control (re-linearizing and re-tuning at multiple operating points across the robot's workspace) for manipulators required to operate over a wide range of configurations.

### Diagram: Linearization Procedure

```mermaid
flowchart TD
    A[Nonlinear model: x_dot = f of x, u] --> B[Choose/find equilibrium point: f of x0, u0 = 0]
    B --> C[Compute Jacobian A = partial f / partial x at x0,u0]
    B --> D[Compute Jacobian B = partial f / partial u at x0,u0]
    C --> E[Linear model: delta x_dot = A delta x + B delta u]
    D --> E
    E --> F{Valid only near x0, u0}
    F --> G[Apply classical LTI control design: PID, root locus, frequency response]
    F --> H[If large excursions expected: consider gain scheduling or nonlinear control]
```

### Small-Angle Approximation as a Special Case

A frequently-encountered shortcut, especially in introductory coursework, is the **small-angle approximation** ($\sin\theta \approx \theta$, $\cos\theta \approx 1$ for small $\theta$), which is simply the Taylor-series linearization of trigonometric functions about $\theta_0 = 0$:

$$\sin\theta \approx \sin(0) + \cos(0)\cdot\theta = \theta$$

This is mathematically identical to the general Jacobian linearization procedure applied specifically to $\theta_0 = 0$ — recognizing this equivalence helps clarify that the "small-angle approximation" is not a separate technique but a specific, commonly-used instance of the general method.

### Validity and Limitations

- **Local validity only**: the linear model's accuracy degrades with distance from $(\mathbf{x}_0,\mathbf{u}_0)$; there is no universal threshold for "how far is too far" — this must be assessed per system, often via comparing linear and nonlinear simulation trajectories.
- **Qualitative behavior can change entirely between operating points** (as shown by the pendulum example — stable vs. unstable), so a single linearization is not necessarily representative of the full nonlinear system's global behavior.
- **Higher-order (quadratic and above) Taylor terms are discarded**, which is why linearized models fail to predict genuinely nonlinear phenomena such as limit cycles, chaos, or finite escape time, even in principle.
- **[Unverified]** For systems with fast-changing dynamics relative to the linearization point drift (e.g., a robot moving quickly through its workspace), the linearized model may become invalid faster than for slow, quasi-static motion — the specific bandwidth threshold depends on system-specific factors not captured by the general Jacobian formula alone.

### Common Pitfalls

- **Linearizing about a non-equilibrium point**: the Taylor expansion assumes $(\mathbf{x}_0,\mathbf{u}_0)$ satisfies $f(\mathbf{x}_0,\mathbf{u}_0)=0$; failing this leaves an unaccounted-for constant (bias) term in the "linear" model, which is not a valid LTI system in the standard sense.
- **Assuming the linearized model is universally valid**: forgetting to state or verify the operating range for which the approximation holds.
- **Sign errors evaluating trigonometric derivatives at nonzero equilibria** (as seen in the inverted pendulum case) — a very common source of incorrectly predicted stability.
- **Neglecting to re-derive $B$ (input Jacobian) when the nonlinearity also depends on the input**, not just the state — both partial derivatives must be evaluated at the same equilibrium point.

**Related Topics**

- Newtonian mechanics for robotic systems (source of nonlinear pendulum-type equations)
- Deriving equations of motion for robotic manipulators (nonlinear MIMO source model)
- State-space representation and the state-space-to-transfer-function relationship
- Gain scheduling and operating-point-dependent control
- Stability analysis via eigenvalues of the linearized $A$ matrix
- Feedback linearization (exact nonlinear cancellation, contrasted with approximate Taylor linearization)