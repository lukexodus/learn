## Linear vs Nonlinear Systems


### Definitions

A system $\mathcal{H}$ is **linear** if it satisfies the **superposition principle**, which combines two properties:

- **Additivity**: $\mathcal{H}\{u_1(t) + u_2(t)\} = \mathcal{H}\{u_1(t)\} + \mathcal{H}\{u_2(t)\}$
- **Homogeneity (scaling)**: $\mathcal{H}\{a \, u(t)\} = a \, \mathcal{H}\{u(t)\}$

Combined:

$$\mathcal{H}\{a\,u_1(t) + b\,u_2(t)\} = a\,\mathcal{H}\{u_1(t)\} + b\,\mathcal{H}\{u_2(t)\}$$

A **nonlinear system** violates superposition — the response to a combined input cannot be predicted by simply combining the individual responses.

This is a refinement of the general system-classification concepts (linearity, time-invariance, causality, stability) introduced when covering systems in the abstract; here the focus narrows specifically to the linear/nonlinear axis and its consequences for control design.

### Testing for Linearity

**Key Points**

To verify linearity, check both conditions against the system equation directly rather than relying on visual inspection of the input-output relationship.

**Example**

Consider $y(t) = 2u(t) + 3$ (an affine, not purely linear, map).

Test homogeneity with $a = 2$: expected output is $2y(t) = 4u(t) + 6$. Actual output from $\mathcal{H}\{2u(t)\} = 2(2u(t)) + 3 = 4u(t) + 3$. Since $4u(t) + 3 \neq 4u(t) + 6$, homogeneity fails — the constant offset makes this system **nonlinear** despite its straight-line appearance. This is a common trap: "linear-looking" graphs (i.e., affine functions) are not linear systems in the formal sense unless the line passes through the origin.

By contrast, $y(t) = 5u(t)$ passes both tests trivially and is linear.

### State-Space Formalization

A general nonlinear dynamical system is written as:

$$\dot{x}(t) = f(x(t), u(t))$$



$$y(t) = h(x(t), u(t))$$

If $f$ and $h$ are linear functions of $x$ and $u$, this reduces to the familiar LTI state-space form:

$$\dot{x}(t) = Ax(t) + Bu(t)$$



$$y(t) = Cx(t) + Du(t)$$

This connects directly to the LTI state-space representation established when defining dynamical systems: linearity is precisely the condition under which that matrix form is valid.

### Sources of Nonlinearity in Physical Systems

**Key Points**

Real-world robotic and mechanical systems are almost universally nonlinear at some level. Common physical sources include:

- **Trigonometric coupling**: Robot arm dynamics involve $\sin(\theta)$ and $\cos(\theta)$ terms from joint geometry (e.g., pendulum dynamics: $\ddot{\theta} + \frac{g}{L}\sin(\theta) = 0$).
- **Products of state variables**: Centrifugal and Coriolis terms in multi-link manipulators involve products like $\dot{\theta}_1 \dot{\theta}_2$.
- **Saturation**: Actuators (motors, valves) have finite physical limits; output cannot exceed a maximum regardless of input magnitude.
- **Dead zone**: A range of input values (e.g., near-zero motor voltage) produces no output due to static friction or mechanical backlash.
- **Hysteresis**: Output depends on the history of the input, not just its current value (common in gear backlash, magnetic materials).
- **Quantization**: Digital sensors and actuators introduce discrete steps rather than continuous response.
- **Friction (Coulomb/static)**: Nonlinear, discontinuous force opposing motion, distinct from linear viscous friction.

### Visualizing Common Nonlinearities

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Common Actuator Nonlinearities (svg_diagram)</text>


<text x="90" y="45" font-size="12" font-weight="bold" text-anchor="middle">Saturation</text>

<line x1="30" y1="130" x2="170" y2="130" stroke="black" />

<line x1="90" y1="60" x2="90" y2="200" stroke="black" />

<path d="M 40 180 L 70 100 L 140 100 L 150 60" stroke="black" fill="none" stroke-width="2" />

<text x="90" y="215" font-size="10" text-anchor="middle">input</text>



<text x="310" y="45" font-size="12" font-weight="bold" text-anchor="middle">Dead Zone</text>

<line x1="250" y1="130" x2="390" y2="130" stroke="black" />

<line x1="310" y1="60" x2="310" y2="200" stroke="black" />

<path d="M 260 180 L 290 130 L 330 130 L 360 60" stroke="black" fill="none" stroke-width="2" />

<text x="310" y="215" font-size="10" text-anchor="middle">input</text>



<text x="540" y="45" font-size="12" font-weight="bold" text-anchor="middle">Hysteresis</text>

<line x1="470" y1="130" x2="610" y2="130" stroke="black" />

<line x1="540" y1="60" x2="540" y2="200" stroke="black" />

<path d="M 490 160 C 520 90, 560 90, 590 100" stroke="black" fill="none" stroke-width="2" />

<path d="M 590 100 C 560 170, 520 170, 490 160" stroke="black" fill="none" stroke-width="2" stroke-dasharray="3,2" />

<text x="540" y="215" font-size="10" text-anchor="middle">input</text>

</svg>

### Linearization

**Key Points**

Since nonlinear dynamics are difficult to analyze with the full arsenal of classical control tools (transfer functions, root locus, Bode plots — all of which assume LTI systems), engineers frequently **linearize** a nonlinear system around an equilibrium or operating point using a first-order Taylor series (Jacobian) expansion.

For $\dot{x} = f(x, u)$ around equilibrium $(x_e, u_e)$ where $f(x_e, u_e) = 0$, define perturbation variables $\delta x = x - x_e$, $\delta u = u - u_e$. Then:

$$\dot{\delta x} \approx \underbrace{\left.\frac{\partial f}{\partial x}\right|_{x_e, u_e}}_{A} \delta x + \underbrace{\left.\frac{\partial f}{\partial u}\right|_{x_e, u_e}}_{B} \delta u$$

This yields a locally valid LTI approximation $\dot{\delta x} = A \delta x + B \delta u$, to which standard linear control design (PID, LQR, pole placement) can be applied.

**Example**

For the simple pendulum $\ddot{\theta} + \frac{g}{L}\sin(\theta) = \frac{1}{mL^2} \tau$, linearizing around the downward equilibrium $\theta_e = 0$ uses the small-angle approximation $\sin(\theta) \approx \theta$, giving the linear equation:

$$\ddot{\theta} + \frac{g}{L}\theta = \frac{1}{mL^2}\tau$$

This linear approximation is accurate only for small deviations from $\theta_e = 0$; for large swings (e.g., a robotic pendulum-cart system attempting a swing-up maneuver) the linearization breaks down and nonlinear control techniques are required.

### Why Linearity Matters for Control Design

| Property | Linear Systems | Nonlinear Systems |
| --- | --- | --- |
| Superposition | Holds | Does not hold |
| Analysis tools | Transfer functions, Laplace/Z-transform, Bode, root locus | Phase plane analysis, Lyapunov methods, numerical simulation |
| Stability analysis | Eigenvalues of $A$ fully determine stability | Local stability only (via linearization); global behavior requires Lyapunov theory or simulation |
| Controller design | Closed-form (PID, pole placement, LQR) | Often requires gain scheduling, feedback linearization, sliding mode, or adaptive control |
| Solution existence | Guaranteed, unique for well-posed LTI systems | Can exhibit multiple equilibria, limit cycles, chaos |
| Superposable responses | Step + ramp response predictable from components | Response to combined inputs must be computed directly |

**Nonlinear-specific phenomena** that have no linear-system analogue include:

- **Limit cycles**: Sustained, bounded oscillations independent of initial conditions (cannot occur in stable LTI systems).
- **Finite escape time**: State diverges to infinity in finite time (impossible for LTI systems, which diverge at most exponentially).
- **Multiple equilibria**: Nonlinear systems can have several equilibrium points with different stability properties (linear systems have at most one isolated equilibrium, ignoring the trivial origin-only case for non-singular $A$).
- **Chaos**: Extreme sensitivity to initial conditions in certain nonlinear systems (e.g., double pendulum).

### Handling Nonlinearity in Practice

**Key Points**

Common engineering strategies when a system is significantly nonlinear:

- **Operate in a small region**: Design a linear controller (e.g., PID) valid only near a specific operating point, accepting degraded performance elsewhere.
- **Gain scheduling**: Linearize at multiple operating points and interpolate/switch controller gains as the system moves between regions.
- **Feedback linearization**: Algebraically cancel nonlinear terms using a nonlinear control law, transforming the closed-loop system into an equivalent linear one.
- **Sliding mode control**: A robust nonlinear technique that drives the system state onto a designed sliding surface, insensitive to certain classes of nonlinearity and disturbance.
- **Direct nonlinear/numerical design**: Use Lyapunov-based design or model predictive control (MPC) with the full nonlinear model.

### Relevance to PID and Beyond

Standard PID control theory — including all of the classical stability, performance, and tuning tools built on transfer functions — is fundamentally derived for **linear** systems. Applying PID to a nonlinear plant (the overwhelmingly common case in robotics) works only within the validity region of a linearization around the operating point; understanding this boundary is essential context for later topics such as gain scheduling, feedback linearization, and nonlinear control methods that extend beyond PID's assumptions.

**Related Topics**

- Jacobian linearization and equilibrium point analysis
- Lyapunov stability theory for nonlinear systems
- Phase plane analysis and limit cycles
- Gain scheduling
- Feedback linearization
- Sliding mode control
- Actuator saturation and anti-windup