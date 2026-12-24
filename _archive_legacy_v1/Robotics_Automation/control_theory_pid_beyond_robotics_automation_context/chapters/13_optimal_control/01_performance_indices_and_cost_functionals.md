## Performance Indices and Cost Functionals


### Definition and Core Concept

A performance index (also called a cost functional or objective functional) is a scalar-valued mathematical expression that quantifies the "goodness" of a control system's trajectory over time, mapping an entire state and input trajectory to a single number that optimal control design seeks to minimize (or, in some formulations, maximize). Rather than specifying performance through discrete metrics like overshoot, settling time, or phase margin (as in classical control design techniques), optimal control formulates the design problem as: find the control input $u(t)$ that minimizes a chosen cost functional $J$, subject to the system dynamics $\dot{x}=f(x,u,t)$ acting as a constraint. The choice of cost functional is the central design decision in optimal control — different functionals encode different trade-offs and produce entirely different optimal controllers for the same plant.

### Key Points

- A performance index is typically expressed as an integral (for continuous-time systems) accumulating a running cost over the trajectory, often combined with a terminal cost evaluating the final state:

$$J = \phi\big(x(t_f),t_f\big) + \int_{t_0}^{t_f} L\big(x(t),u(t),t\big)\,dt$$

where $L(\cdot)$ is the **running cost** (or Lagrangian, in the calculus-of-variations sense) and $\phi(\cdot)$ is the **terminal cost** (or Mayer term), evaluated only at the final time $t_f$.

- The choice of cost functional determines the **category** of optimal control problem: a **Bolza problem** includes both a running cost and a terminal cost (the general form above); a **Lagrange problem** includes only the running-cost integral ($\phi=0$); a **Mayer problem** includes only the terminal cost ($L=0$). These three forms are mathematically interconvertible (a Lagrange-form cost can always be rewritten as an equivalent Mayer-form cost by introducing an additional state that integrates the running cost, and vice versa), so the distinction is a matter of formulation convenience rather than fundamentally different problem classes.
- **Free versus fixed final time and state**: cost functionals are further categorized by whether $t_f$ is fixed or free (to be optimized), and whether the final state $x(t_f)$ is constrained to a specific target, free, or constrained to a manifold — these boundary-condition choices interact directly with the necessary conditions for optimality (via the transversality conditions in the calculus of variations / Pontryagin's minimum principle, a related topic) and must be specified as part of the complete problem statement, not left implicit.
- Cost functionals are chosen to reflect genuine engineering trade-offs, most commonly a **trade-off between control performance and control effort**: penalizing large state deviations (poor tracking, poor regulation) competes directly against penalizing large control inputs (high actuator effort, energy consumption, wear); the relative weighting between these two penalty types is itself a design parameter that shapes the resulting optimal controller's aggressiveness.

### The Quadratic Cost Functional (LQR Form)

The most widely used performance index in linear optimal control is the **quadratic cost functional**, forming the basis of the Linear Quadratic Regulator (a related, separate topic):

$$J = \dfrac{1}{2}x(t_f)^TS_fx(t_f) + \dfrac{1}{2}\int_{t_0}^{t_f}\Big(x(t)^TQx(t)+u(t)^TRu(t)\Big)dt$$

where $Q$ (symmetric, positive semi-definite) penalizes state deviation from the origin (or from a reference trajectory, in a tracking formulation), $R$ (symmetric, positive definite) penalizes control effort, and $S_f$ (symmetric, positive semi-definite) penalizes final-state deviation. The quadratic form is chosen specifically because it yields a **tractable, closed-form solution** (via the Riccati differential/algebraic equation, a related topic) for linear systems, unlike more general nonlinear cost functionals, which typically require numerical optimization.

### Weighting Matrix Selection and Its Effect

- **$Q$ (state weighting)**: larger diagonal entries in $Q$ penalize deviations of the corresponding state variables more heavily, driving the optimal controller to regulate those states more aggressively (faster convergence to zero, at the cost of larger control effort); off-diagonal entries in $Q$ penalize combinations of states jointly, which is used when a specific linear combination (rather than individual states) is the quantity of true engineering interest.
- **$R$ (control weighting)**: larger entries in $R$ penalize control effort more heavily, producing a more conservative (slower, lower-amplitude) optimal control law; for MIMO systems, off-diagonal entries in $R$ penalize the joint use of multiple actuators simultaneously, which can be used to discourage certain combinations of actuator usage (e.g., simultaneous opposing thruster firings).
- The **ratio between $Q$ and $R$** (rather than their absolute magnitudes) is what fundamentally determines the character of the resulting optimal closed-loop poles: scaling both $Q$ and $R$ by the same positive constant leaves the optimal control law $u=-Kx$ unchanged, since the optimization problem's minimizer is invariant to a uniform positive rescaling of the entire cost functional.
- Weighting matrix selection is typically **iterative and interactive** in practice: an initial guess for $Q$ and $R$ (often diagonal, sometimes based on the inverse of the square of acceptable state and input deviation magnitudes — a heuristic known as **Bryson's rule**) is used to compute the resulting closed-loop response, which is then inspected and the weights adjusted until the resulting time-domain behavior (settling time, overshoot, control effort magnitude) is judged acceptable. [Inference: while Bryson's rule is a commonly cited starting-point heuristic, no universal closed-form procedure converts arbitrary desired time-domain specifications directly into optimal $Q,R$ weights — the iterative tuning process described is standard engineering practice rather than a deterministic algorithm.]

### Cost Functional Structure Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Quadratic Cost Functional Components (svg_diagram)</text>

<text x="450" y="60" text-anchor="middle" font-size="14">J = terminal cost + running cost (state penalty + control penalty)</text>


<rect x="60" y="100" width="200" height="90" fill="#ffe6e6" stroke="black" />
<text x="160" y="130" text-anchor="middle">Terminal Cost</text>
<text x="160" y="150" text-anchor="middle">(1/2) x(tf)^T Sf x(tf)</text>
<text x="160" y="170" text-anchor="middle">penalizes final state</text>

<rect x="320" y="100" width="220" height="90" fill="#e6f0ff" stroke="black" />
<text x="430" y="130" text-anchor="middle">State Penalty</text>
<text x="430" y="150" text-anchor="middle">integral of x^T Q x dt</text>
<text x="430" y="170" text-anchor="middle">penalizes tracking/regulation error</text>

<rect x="600" y="100" width="220" height="90" fill="#fff2cc" stroke="black" />
<text x="710" y="130" text-anchor="middle">Control Penalty</text>
<text x="710" y="150" text-anchor="middle">integral of u^T R u dt</text>
<text x="710" y="170" text-anchor="middle">penalizes actuator effort</text>

<line x1="440" y1="230" x2="440" y2="270" stroke="black" />
<text x="440" y="290" text-anchor="middle" font-size="13" font-weight="bold">Q/R ratio determines aggressiveness</text>
<text x="440" y="310" text-anchor="middle" font-size="12">large Q/R → fast, aggressive, high effort</text>
<text x="440" y="330" text-anchor="middle" font-size="12">small Q/R → slow, conservative, low effort</text>
</svg>

### Worked Example: Constructing a Cost Functional for a Motor Position Servo

Consider a DC motor position servo with state $x=\begin{bmatrix}\theta\\\dot{\theta}\end{bmatrix}$ (angular position and velocity) and scalar input $u$ (motor voltage/torque command). Suppose the design objective is: prioritize accurate position tracking, tolerate moderate velocity, and keep control effort within reasonable actuator limits.

**Choosing $Q$ (diagonal, per Bryson's rule):** if acceptable position deviation is $\theta_{max}=0.05\ \text{rad}$ and acceptable velocity deviation is $\dot{\theta}_{max}=2\ \text{rad/s}$:

$$Q = \begin{bmatrix} \dfrac{1}{\theta_{max}^2} & 0 \\ 0 & \dfrac{1}{\dot{\theta}_{max}^2}\end{bmatrix} = \begin{bmatrix}400 & 0\\0&0.25\end{bmatrix}$$

**Choosing $R$ (scalar, per Bryson's rule):** if acceptable control effort magnitude is $u_{max}=10\ \text{V}$:

$$R = \dfrac{1}{u_{max}^2} = \dfrac{1}{100} = 0.01$$

**Resulting cost functional:**

$$J = \int_0^\infty \Big(400\,\theta(t)^2+0.25\,\dot{\theta}(t)^2+0.01\,u(t)^2\Big)dt$$

(an infinite-horizon formulation, common when only the steady-state/regulator behavior is of interest, discussed further in the LQR topic). The large coefficient on $\theta^2$ relative to $u^2$ (a ratio of $400{:}0.01=40{,}000{:}1$) reflects that position error is judged far more costly than control effort in this Bryson's-rule-derived weighting, which will produce an optimal controller that aggressively drives position error to zero, using relatively large control effort to do so, up to the point where the chosen weighting balances the two penalties. [Inference: the exact resulting closed-loop pole locations and control-law gains depend on solving the associated Riccati equation for the specific plant $(A,B)$ matrices, which are not specified numerically in this illustrative weighting-selection example.]

### Other Common Cost Functional Forms

- **Minimum-time problems**: $J=\int_{t_0}^{t_f}1\,dt = t_f-t_0$, minimizing the time to reach a target state — this produces bang-bang (on-off, saturating) optimal controls rather than the smooth, proportional-style control laws typical of quadratic cost formulations, a qualitatively different character arising directly from the non-quadratic (linear-in-time) cost structure.
- **Minimum-fuel/minimum-effort problems**: $J=\int_{t_0}^{t_f}|u(t)|\,dt$ (an $L_1$-type penalty rather than quadratic), also typically producing bang-bang or bang-off-bang optimal controls, relevant in aerospace applications where propellant/fuel consumption is the dominant cost driver.
- **Tracking cost functionals**: replacing $x(t)$ in the quadratic form with the tracking error $x(t)-x_{ref}(t)$ relative to a time-varying reference trajectory, extending the basic regulator-style quadratic cost to trajectory-tracking problems.

### Performance Index Category Comparison

| Cost Functional Type | Mathematical Form | Typical Resulting Control Character |
| --- | --- | --- |
| Quadratic (LQR-style) | $\int (x^TQx+u^TRu)\,dt$ | Smooth, proportional-to-state linear feedback law |
| Minimum-time | $\int 1\,dt = t_f$ | Bang-bang (saturating) control |
| Minimum-fuel/effort | $\int \lvert u\rvert\,dt$ | Bang-bang or bang-off-bang control |
| Mayer (terminal only) | $\phi(x(t_f),t_f)$ | Depends entirely on terminal cost structure; no running-cost shaping of the transient |

### Related Topics

- Linear Quadratic Regulator (LQR) and the algebraic/differential Riccati equation
- Pontryagin's minimum principle and necessary conditions for optimality
- Bryson's rule and practical weighting-matrix selection heuristics
- Bang-bang control and minimum-time optimal control problems
- Linear Quadratic Gaussian (LQG) control (cost functionals under stochastic disturbances)
- Model predictive control (finite-horizon, receding-horizon cost functional optimization)