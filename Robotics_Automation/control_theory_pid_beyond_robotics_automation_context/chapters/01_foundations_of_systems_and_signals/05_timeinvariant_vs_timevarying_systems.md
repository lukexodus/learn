## Time-Invariant vs Time-Varying Systems


### Definitions

A system $\mathcal{H}$ is **time-invariant** if a time shift in the input produces an identical time shift in the output, with no other change in the response's shape:

$$\text{If } \mathcal{H}\{u(t)\} = y(t), \text{ then } \mathcal{H}\{u(t - \tau)\} = y(t - \tau) \quad \forall \tau$$

A **time-varying system** violates this property — the system's own internal parameters or structure change as a function of time, so identical inputs applied at different moments produce differently shaped outputs.

This refines the general system-classification framework (linearity, time-invariance, causality, stability) introduced when covering systems in the abstract; here the time-invariance axis is examined in isolation and combined with the linearity property already covered separately.

### Testing for Time-Invariance

**Key Points**

To test time-invariance formally: apply a delayed input $u(t-\tau)$ to the system equation, then separately delay the original output $y(t-\tau)$, and check whether the two expressions are identical.

**Example**

Consider $y(t) = t \cdot u(t)$ (input scaled by the current time).

- Delayed-input response: $\mathcal{H}\{u(t-\tau)\} = t \cdot u(t-\tau)$
- Delayed-output: $y(t-\tau) = (t-\tau)\cdot u(t-\tau)$

Since $t \cdot u(t-\tau) \neq (t-\tau) \cdot u(t-\tau)$ except at $\tau = 0$, this system is **time-varying** — the explicit $t$ multiplier means the system behaves differently depending on when the input is applied, independent of the input's shape.

By contrast, $y(t) = 3u(t) + 2\dot{u}(t)$ has coefficients that do not depend on $t$, and is time-invariant.

### State-Space Formalization

A general time-varying dynamical system is written with explicit time-dependence in the state matrices:

$$\dot{x}(t) = A(t)x(t) + B(t)u(t)$$



$$y(t) = C(t)x(t) + D(t)u(t)$$

When $A$, $B$, $C$, $D$ are constant matrices (no explicit $t$ dependence), this reduces to the standard **LTI** state-space form covered when defining dynamical systems and when distinguishing linear from nonlinear systems. The combination of linearity and time-invariance (**LTI**) is what permits the use of transfer functions, Laplace/Z-transforms, and convolution — none of which apply directly to a linear time-varying (LTV) system, since a transfer function assumes a fixed input-output relationship independent of when the input is applied.

### LTI vs LTV vs Nonlinear: Orthogonal Classifications

**Key Points**

Linearity and time-invariance are independent (orthogonal) properties — a system can fall into any of four combinations:

|  | Time-Invariant | Time-Varying |
| --- | --- | --- |
| **Linear** | LTI (e.g., $\ddot{y} + 3\dot{y} + 2y = u$) | LTV (e.g., $\ddot{y} + 3\dot{y} + 2y = u$, but with a mass $m(t)$ that varies with time, appearing as a coefficient) |
| **Nonlinear** | Time-invariant nonlinear (e.g., pendulum $\ddot{\theta} + \frac{g}{L}\sin\theta = \tau$) | Nonlinear time-varying (e.g., a robot arm with a time-varying, moving payload and nonlinear joint coupling) |

This table extends the linear/nonlinear classification directly: that topic addressed the vertical axis (superposition), while time-invariance addresses the horizontal axis (whether the governing equation's coefficients depend explicitly on $t$).

### Sources of Time-Variation in Physical Systems

**Key Points**

Common physical origins of time-varying behavior in robotics and automation:

- **Changing mass/inertia**: A rocket burning fuel (mass decreases over time), a robot arm carrying a payload that is picked up or released mid-task, a crane lifting a variable load.
- **Wear and aging**: Motor brush wear, bearing degradation, battery voltage sag over a discharge cycle — parameters that drift slowly over the system's operational lifetime.
- **Temperature-dependent parameters**: Resistance, damping coefficients, or material stiffness that change with ambient or operating temperature.
- **Explicit scheduling**: A system deliberately engineered to change behavior at specific times (e.g., a controller gain that is intentionally scheduled to change based on flight phase in an aircraft).
- **Structural changes**: A legged robot transitioning between different numbers of ground-contact legs during a gait cycle, changing the effective dynamics equations that apply.

### Visualizing Time-Invariance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Time-Invariant Response Shift Property (svg_diagram)</text>

<text x="150" y="45" font-size="12" font-weight="bold" text-anchor="middle">Input applied at t=0</text>

<line x1="30" y1="100" x2="270" y2="100" stroke="black" />

<path d="M 40 90 L 60 90 L 60 70 L 140 70 L 140 90 L 260 90" stroke="black" fill="none" stroke-width="2" />

<text x="150" y="115" font-size="10" text-anchor="middle">u(t)</text>

<line x1="30" y1="170" x2="270" y2="170" stroke="black" />
<path d="M 60 160 C 90 160, 100 120, 140 120 S 200 160, 260 160" stroke="black" fill="none" stroke-width="2" />
<text x="150" y="185" font-size="10" text-anchor="middle">y(t)</text>
<line x1="330" y1="130" x2="390" y2="130" stroke="black" marker-end="url(#ar2)" />
<text x="360" y="120" font-size="10" text-anchor="middle">shift by τ</text>

<text x="540" y="45" font-size="12" font-weight="bold" text-anchor="middle">Same input, delayed by τ</text>

<line x1="420" y1="100" x2="660" y2="100" stroke="black" />

<path d="M 460 90 L 480 90 L 480 70 L 560 70 L 560 90 L 660 90" stroke="black" fill="none" stroke-width="2" />

<text x="540" y="115" font-size="10" text-anchor="middle">u(t-τ)</text>

<line x1="420" y1="170" x2="660" y2="170" stroke="black" />
<path d="M 480 160 C 510 160, 520 120, 560 120 S 620 160, 660 160" stroke="black" fill="none" stroke-width="2" />
<text x="540" y="185" font-size="10" text-anchor="middle">y(t-τ) — identical shape, just shifted</text>

</svg>

The key visual signature of time-invariance: the output waveform shape is preserved exactly, merely translated along the time axis. For a time-varying system, the same delayed input would produce a differently-shaped output curve, not merely a shifted copy.

### Why Time-Invariance Matters for Control Design

| Consequence | LTI | LTV |
| --- | --- | --- |
| Transfer function $G(s)$ | Well-defined, fixed | Not well-defined (impulse response depends on injection time $\tau$, not just elapsed time $t - \tau$) |
| Impulse response | $h(t)$, single function | $h(t, \tau)$, a function of two variables |
| Frequency response (Bode) | Valid | Not directly applicable |
| Stability analysis | Eigenvalues of constant $A$ | Requires more advanced tools (e.g., Lyapunov methods with time-varying Lyapunov functions, or "frozen-time" eigenvalue analysis as an approximation) |
| Controller design | PID, pole placement, LQR (constant gains) | Gain scheduling, adaptive control, time-varying LQR (Riccati differential equation) |
| Analysis tractability | High — closed-form solutions common | Lower — often requires numerical simulation or specialized theory |

For a general LTV system, the state transition is described not by a simple matrix exponential $e^{At}$ but by a **state transition matrix** $\Phi(t, t_0)$ satisfying:

$$\frac{\partial \Phi(t, t_0)}{\partial t} = A(t)\Phi(t, t_0), \qquad \Phi(t_0, t_0) = I$$

with the solution $x(t) = \Phi(t, t_0)x(t_0) + \int_{t_0}^{t} \Phi(t, \sigma)B(\sigma)u(\sigma)\,d\sigma$. Unlike the LTI case, $\Phi(t, t_0)$ generally has no closed-form expression and depends on both the current time $t$ and the initial reference time $t_0$ independently, not merely on the elapsed duration $t - t_0$.

### Practical Handling of Time-Varying Systems

**Key Points**

- **Quasi-static / "frozen-time" approximation**: If parameters vary slowly relative to the system's own dynamic response time, treat the system as LTI at each instant, design a controller for that "frozen" snapshot, and update periodically — the basis of **gain scheduling**.
- **Adaptive control**: The controller itself estimates changing plant parameters online and adjusts its gains in real time, rather than relying on a pre-computed schedule.
- **Robust control**: Design a single fixed controller that maintains acceptable (though not necessarily optimal) performance across the entire expected range of parameter variation, avoiding the need to explicitly track time-variation at all.
- **Time-varying LQR**: For systems with known, predictable time-variation (e.g., a spacecraft with a known fuel-burn profile), the Riccati differential equation can be solved to yield optimal time-varying feedback gains $K(t)$.

### Relevance to PID and Beyond

Standard fixed-gain PID control assumes an LTI plant — the same $K_p$, $K_i$, $K_d$ gains are expected to perform well regardless of when they are applied. When a robotic system's dynamics genuinely change over time (changing payload, battery-driven parameter drift, mechanical wear), naive fixed-gain PID degrades or becomes unstable, motivating gain scheduling and adaptive control extensions that explicitly account for the time-varying nature of the plant — a direct generalization of the LTI assumption underlying classical PID design.

**Related Topics**

- State transition matrices and time-varying state-space analysis
- Gain scheduling
- Adaptive control
- Time-varying LQR and the Riccati differential equation
- Frozen-time stability approximations
- Robust control under parameter uncertainty