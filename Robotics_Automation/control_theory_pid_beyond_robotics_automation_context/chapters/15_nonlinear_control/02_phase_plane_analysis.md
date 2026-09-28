## Phase Plane Analysis

### Overview

Phase plane analysis is a graphical technique for studying the qualitative and quantitative behavior of second-order nonlinear dynamical systems by plotting trajectories directly in the state space spanned by a variable and its derivative (e.g., position and velocity), without requiring closed-form solution of the governing differential equations. Developed as one of the earliest systematic tools for nonlinear system analysis (predating the state-space and Lyapunov machinery that later generalized it to higher dimensions), phase plane methods remain widely used in robotics and controls education and practice because they provide direct visual insight into equilibria, stability, limit cycles, and the qualitative effect of nonlinearities like those catalogued in Common Nonlinearities in Robotic Actuators — insight that is often obscured by purely analytical or numerical time-domain methods.

### The Phase Plane and Phase Portrait

For a second-order autonomous system:

$$\ddot{x} = f(x, \dot{x})$$

define the state variables $x_1 = x$, $x_2 = \dot{x}$, giving the first-order state-space form:

$$\dot{x}_1 = x_2, \qquad \dot{x}_2 = f(x_1, x_2)$$

The **phase plane** is the $(x_1, x_2)$ plane. A solution trajectory starting from any initial condition $(x_1(0), x_2(0))$ traces a curve in this plane as time evolves — this curve is called a **trajectory** or **orbit**. The **phase portrait** is the complete family of trajectories for a representative set of initial conditions, giving a global qualitative picture of the system's dynamics without solving for any individual trajectory in closed form.

### Constructing Phase Portraits: The Isocline Method

Before modern numerical ODE solvers, phase portraits were constructed graphically via the **method of isoclines**. Along any trajectory, the local slope is:

$$\frac{dx_2}{dx_1} = \frac{\dot{x}_2}{\dot{x}_1} = \frac{f(x_1, x_2)}{x_2}$$

An **isocline** is the locus of points in the phase plane where this slope takes a fixed value $c$: setting $f(x_1,x_2)/x_2 = c$ defines a curve along which every trajectory crossing it has the same local slope $c$. By plotting several isoclines for a range of $c$ values and drawing short line segments of slope $c$ at multiple points along each isocline, a dense field of local slope directions is built up, from which approximate trajectories can be sketched by hand, connecting segments smoothly from a chosen initial condition.

```mermaid
flowchart TD
    A[Choose a range of slope values c] --> B[For each c, solve f x1,x2 / x2 = c for the isocline curve]
    B --> C[Draw short slope-c line segments along each isocline]
    C --> D[Connect segments smoothly from a starting point to sketch a trajectory]
    D --> E[Repeat for multiple initial conditions to build full phase portrait]
```

While largely superseded by direct numerical integration (e.g., `ode45` in MATLAB, `scipy.integrate.solve_ivp` in Python) for actually generating trajectories today, the isocline concept remains conceptually important: the **nullclines** ($\dot{x}_1 = 0$ and $\dot{x}_2 = 0$, i.e., the isoclines for $c=0$ and $c=\infty$ respectively) are still the standard starting point for qualitative analysis, since their intersections locate the system's **equilibrium points**.

### Equilibrium Points and Local Classification

Equilibria occur where $\dot{x}_1 = \dot{x}_2 = 0$ simultaneously, i.e., $x_2 = 0$ and $f(x_1, 0) = 0$. Near an equilibrium $(x_1^*, x_2^*)$, the local behavior is characterized by linearizing $f$ via the Jacobian and examining the eigenvalues $\lambda_{1,2}$ of the resulting linear system — this is the direct two-dimensional specialization of the general linearization-based local stability analysis:

| Eigenvalue Pattern | Equilibrium Type | Local Phase Portrait Behavior |
| --- | --- | --- |
| Real, both negative | Stable node | Trajectories converge directly, no oscillation |
| Real, both positive | Unstable node | Trajectories diverge directly |
| Real, opposite signs | Saddle point | Trajectories converge along one direction, diverge along another |
| Complex, negative real part | Stable focus (spiral) | Trajectories spiral inward |
| Complex, positive real part | Unstable focus (spiral) | Trajectories spiral outward |
| Purely imaginary | Center | Trajectories form closed orbits around the equilibrium (marginal case, structurally fragile) |

This classification, while derived from linearization and thus strictly valid only locally, frequently governs the qualitative structure of the full nonlinear phase portrait in a neighborhood of each equilibrium, and multiple equilibria of different types (e.g., a saddle separating two stable foci) are common in robotic systems with multiple physical equilibria (e.g., a pendulum's upright and hanging positions).

### Worked Example: Undamped and Damped Pendulum

The simple pendulum, $\ddot\theta + \frac{g}{L}\sin\theta = 0$, with state $x_1 = \theta$, $x_2 = \dot\theta$:

$$\dot{x}_1 = x_2, \qquad \dot{x}_2 = -\frac{g}{L}\sin x_1$$

Equilibria occur at $x_2 = 0$, $\sin x_1 = 0$, i.e., $x_1 = n\pi$ for integer $n$. At $x_1 = 0$ (hanging down), linearization gives $\dot x_2 \approx -\frac{g}{L}x_1$, a **center** (purely imaginary eigenvalues $\pm j\sqrt{g/L}$) — consistent with the physical expectation of undamped oscillation around the stable hanging equilibrium. At $x_1 = \pi$ (inverted), linearization gives $\dot x_2 \approx \frac{g}{L}(x_1-\pi)$, a **saddle point** — consistent with the inverted pendulum's well-known instability, with trajectories that can approach the inverted position along a special curve (the **separatrix**) but only asymptotically, never actually converging to it, before diverging away.

Adding linear damping, $\ddot\theta + b\dot\theta + \frac{g}{L}\sin\theta = 0$, converts the center at $\theta=0$ into a **stable focus** (spiral), since the eigenvalues now acquire a negative real part from the damping term — physically, energy dissipation causes the oscillation amplitude to decay toward the equilibrium rather than persist indefinitely, exactly the qualitative change phase plane classification predicts directly from the eigenvalue pattern.

### The Separatrix and Basins of Attraction

A **separatrix** is a trajectory (often passing through or emanating from a saddle point) that divides the phase plane into regions of qualitatively different long-term behavior — most commonly, into distinct **basins of attraction**, each converging to a different stable equilibrium or limit cycle. For the damped pendulum, the separatrix associated with the saddle at the inverted position divides initial conditions that will settle into oscillation-and-decay toward $\theta=0$ from those with enough energy to swing past the inverted position into the next full rotation. Identifying the separatrix is often the single most practically important piece of information a phase portrait provides for a robotic system with multiple possible long-term behaviors (e.g., a robot balancing task where "falls over" and "recovers" are separated by a specific initial-condition boundary).

### Limit Cycles

A **limit cycle** is an isolated closed trajectory: nearby trajectories either spiral toward it (stable limit cycle) or away from it (unstable limit cycle), distinguishing it from a center's family of nested closed orbits (where every nearby initial condition produces its own distinct closed orbit, none of them isolated). Limit cycles are a genuinely nonlinear phenomenon — linear systems cannot exhibit isolated closed orbits (a linear center has a continuum of nested orbits, not one isolated cycle) — and are frequently the phase-plane signature of the friction-induced stick-slip oscillation or backlash-induced dead-zone limit cycling discussed in Common Nonlinearities in Robotic Actuators.

**Poincaré-Bendixson Theorem**: for a two-dimensional continuous system, if a trajectory remains confined within a closed, bounded region containing no equilibrium points, it must approach either a periodic orbit (limit cycle) or a sequence of equilibria connected by trajectories — this theorem is a distinctly two-dimensional result (it does not generalize to three or more dimensions, where chaotic behavior becomes possible instead) and provides one of the few general existence guarantees for limit cycles in second-order systems.

```mermaid
flowchart LR
    A[Trajectory confined to bounded region] --> B{Region contains equilibria?}
    B -->|No| C[Poincare-Bendixson: trajectory approaches a limit cycle]
    B -->|Yes| D[Trajectory may approach equilibrium or a more complex bounded structure]
```

### Diagram: Phase Portrait Structure — Saddle, Focus, Limit Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 380" font-family="sans-serif">
<text x="370" y="24" font-size="16" font-weight="bold" text-anchor="middle">Phase Portrait: Saddle, Stable Focus, Limit Cycle (svg_diagram)</text>
<line x1="60" y1="200" x2="700" y2="200" stroke="#999" stroke-width="1" />
<line x1="380" y1="50" x2="380" y2="350" stroke="#999" stroke-width="1" />
<text x="700" y="215" font-size="11">x1</text>
<text x="390" y="60" font-size="11">x2</text>
<circle cx="200" cy="200" r="5" fill="#c92a2a" />
<text x="200" y="230" font-size="11" text-anchor="middle" fill="#c92a2a">Saddle point</text>
<path d="M 140 260 L 200 200 L 260 140" fill="none" stroke="#c92a2a" stroke-width="2" stroke-dasharray="4,3" />
<path d="M 140 140 L 200 200 L 260 260" fill="none" stroke="#c92a2a" stroke-width="2" stroke-dasharray="4,3" />
<text x="150" y="130" font-size="9" fill="#555">separatrix</text>
<circle cx="380" cy="200" r="5" fill="#3b5bdb" />
<text x="380" y="230" font-size="11" text-anchor="middle" fill="#3b5bdb">Stable focus</text>
<path d="M 380 200 C 410 195, 415 165, 390 155 C 365 145, 350 170, 365 190 C 378 207, 400 200, 400 200" fill="none" stroke="#3b5bdb" stroke-width="1.8" />
<path d="M 380 200 C 430 190, 440 130, 390 110 C 340 90, 310 150, 340 185" fill="none" stroke="#3b5bdb" stroke-width="1.5" opacity="0.6" />
<ellipse cx="570" cy="200" rx="70" ry="55" fill="none" stroke="#2f9e44" stroke-width="2.5" />
<text x="570" y="270" font-size="11" text-anchor="middle" fill="#2f9e44">Stable limit cycle</text>
<ellipse cx="570" cy="200" rx="40" ry="30" fill="none" stroke="#2f9e44" stroke-width="1.3" stroke-dasharray="3,3" opacity="0.6" />
<ellipse cx="570" cy="200" rx="95" ry="75" fill="none" stroke="#2f9e44" stroke-width="1.3" stroke-dasharray="3,3" opacity="0.6" />
</svg>

### Relationship to Higher-Dimensional Methods

Phase plane analysis is intrinsically limited to second-order (two-state) systems, since it relies on the ability to directly visualize the state space as a two-dimensional plane. For robotic systems of higher order (essentially all multi-joint manipulators, mobile robots with orientation and multiple velocity states, etc.), phase plane methods do not directly apply, motivating the more general (but less visually direct) tools:

- **Lyapunov's direct method**: generalizes stability analysis to arbitrary dimension using an energy-like scalar function, without requiring visualization of the full state space — the natural successor to phase-plane equilibrium classification for higher-order systems.
- **Describing function analysis**: extends the qualitative limit-cycle prediction capability of phase plane analysis (for systems with a single dominant nonlinearity in an otherwise linear loop) to arbitrary system order, by working in the frequency domain rather than the state-space plane.
- **Numerical simulation and Poincaré sections**: for third-order-and-higher systems, direct phase-plane visualization is replaced by numerical trajectory simulation and, when periodic or quasi-periodic behavior is suspected, lower-dimensional Poincaré section slices through the higher-dimensional state space.

[Inference] Despite this dimensional limitation, phase plane analysis remains pedagogically central and practically useful even for higher-order systems, because many robotic subsystems can be usefully approximated or decoupled into second-order-dominant behavior (e.g., a single joint's position-velocity dynamics, approximately decoupled from other joints under a well-designed controller) — the specific validity of such a reduction depends on the actual coupling strength in any given system and should be checked rather than assumed.

### Application to Robotics and Automation

- **Single-joint and single-axis controller analysis**: phase plane analysis of position-velocity behavior is a standard first analysis tool for tuning and diagnosing a single robotic joint's response, particularly for identifying friction-induced limit cycling or backlash-related oscillation directly from a measured or simulated $(\theta, \dot\theta)$ trajectory plot.
- **Inverted pendulum and balancing robot analysis**: the saddle-point/separatrix structure of the (undamped or lightly damped) inverted pendulum phase portrait is the direct theoretical basis for understanding the "region of attraction" of balancing controllers (segways, humanoid balance, inverted-pendulum cart systems) — the separatrix approximates the boundary beyond which a balancing controller cannot recover.
- **Bang-bang and sliding-mode trajectory visualization**: phase-plane trajectories are the standard way to visualize and design switching surfaces in sliding mode control (a later topic in this chapter) and to confirm the parabolic-arc structure of minimum-time bang-bang trajectories derived via Pontryagin's Minimum Principle for a double-integrator-type joint model.
- **Grip/contact stick-slip diagnosis**: phase plane plots of relative sliding velocity vs. contact force are used to diagnose and characterize stick-slip limit cycling in robotic grasping and manipulation tasks involving friction-dominated contact.

### Key Points

- Phase plane analysis visualizes second-order system behavior directly as trajectories in the $(x, \dot x)$ plane, using nullclines to locate equilibria and eigenvalue-based local classification (node, saddle, focus, center) to characterize behavior near each.
- The separatrix, typically associated with a saddle point, delineates basins of attraction and is often the most practically important structural feature for robotic systems with multiple qualitatively different long-term outcomes.
- Limit cycles are isolated closed orbits, a genuinely nonlinear phenomenon (impossible in linear systems) directly linked to friction stick-slip and backlash effects; the Poincaré-Bendixson theorem gives existence conditions specific to two-dimensional systems.
- Phase plane methods are strictly limited to second-order systems, motivating Lyapunov, describing-function, and numerical-simulation-based methods for higher-order robotic systems, though many robotic subsystems can be usefully approximated as second-order dominant.

**Related Topics**

- Lyapunov Stability Theory and the Direct Method
- Describing Function Analysis for Nonlinear Systems
- Sliding Mode Control and Switching Surfaces
- Common Nonlinearities in Robotic Actuators
- Pontryagin's Minimum Principle
- Limit Cycles and the Poincaré-Bendixson Theorem
- Bifurcation Analysis in Nonlinear Dynamical Systems