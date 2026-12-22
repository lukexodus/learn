## Co-Simulation Methods and Master Algorithms


### Overview

**Co-simulation** is a technique for simulating a coupled system by dividing it into **subsystems**, each modeled and solved by its own simulator (with its own solver, step size, and often its own modeling tool), and coordinating them through a **master algorithm** (also called orchestrator, coordinator, or co-simulation engine). The subsystems exchange data only at discrete **communication points** (macro steps). Between those points, each subsystem integrates independently (micro steps) using held or extrapolated inputs.

This contrasts with **monolithic simulation**, where all equations are solved together by one solver. Co-simulation is used when:

- Subsystems come from **different vendors, tools, or domains** (multibody, hydraulics, thermal, electrical, controller code, discrete-event logistics).
- **Intellectual property** prevents sharing model internals (black-box models delivered as compiled units).
- Subsystems have **very different time scales**, so each benefits from its own solver and step size.
- A **hardware or software component** (PLC, ECU, physical test rig) must be included in the loop.
- Models must be reused and **composed** by different teams in a supply chain.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, co-simulation is the integration layer that couples the physical plant models (mechanics, drives, thermal, fluid), the cyber layer (controllers, PLC code, networks, software), and the logistics layer (discrete-event factory models, agent-based models) into one virtual system. It underpins **virtual commissioning**, **hardware-in-the-loop (HIL)** testing, and **digital twins**.

**Key Points**

- A co-simulation consists of **slaves** (subsystem simulators), a **coupling topology** (which outputs feed which inputs), and a **master algorithm** that schedules steps and exchanges data.
- Coupling introduces **numerical error** and can cause **instability** that does not exist in either subsystem alone, so the choice of master algorithm and macro step size is a first-order design decision.
- Main algorithm families: **explicit non-iterative** (Jacobi, Gauss-Seidel), **iterative / implicit** (fixed-point, relaxation, quasi-Newton), **extrapolation-based**, **adaptive step-size**, and **event-aware** schemes.
- The **Functional Mock-up Interface (FMI)** is the dominant standard for packaging subsystems as **FMUs**, and **SSP** describes the system structure. **HLA** and **DEVS**-based approaches serve distributed and discrete-event cases.
- Capabilities of slaves (rollback, input derivatives, variable step support) determine which master algorithms are applicable.
- **Algebraic loops** across the interface and **direct feedthrough** limit which explicit schemes are possible.
- Quality should be judged with convergence studies, **energy or power residuals**, comparison against a monolithic reference, and stability analysis.

### Terminology and Formal Setting

| Term | Meaning |
| --- | --- |
| **Subsystem / slave** | Independently solvable simulation unit with inputs $u_i$, outputs $y_i$, and internal states $x_i$ |
| **Master / orchestrator** | Algorithm that advances slaves and exchanges data |
| **Macro step $H$** | Communication step size between exchanges |
| **Micro step $h$** | Internal integration step of a slave ($h\le H$) |
| **Coupling variables** | Signals exchanged between slaves (e.g., force, velocity, temperature, heat flux) |
| **Coupling equation** | Algebraic relation linking outputs to inputs, e.g., $u_2=y_1$ |
| **Direct feedthrough** | Output depends algebraically on the current input (no state in between) |
| **Rollback / state save-restore** | Ability to return a slave to an earlier state and redo a step |
| **Communication grid** | Set of times $t_0<t_1<\dots<t_N$ at which data are exchanged |

Consider a system split into $N$ subsystems:

$$\dot x_i=f_i(x_i,u_i,t),\qquad y_i=g_i(x_i,u_i,t),\qquad i=1,\dots,N$$

with coupling conditions that, in the linear case, can be written as:

$$u=L\,y$$

where $L$ is the coupling matrix (a 0/1 or gain matrix). A **monolithic solution** solves all $f_i$ and the coupling equations simultaneously. A **co-simulation** instead advances each subsystem over $[t_k,t_{k+1}]$ with an approximation $\tilde u_i(t)$ of the true input trajectory, because the other subsystems' outputs over that interval are unknown in advance.

The central source of co-simulation error is this **input approximation**. Typical approximations:

| Input approximation | Formula on $[t_k,t_{k+1}]$ | Order of approximation |
| --- | --- | --- |
| **Zero-order hold (ZOH)** | $\tilde u(t)=u(t_k)$ | 0 (first-order accurate local error in time) |
| **Linear extrapolation** | $\tilde u(t)=u(t_k)+\dot u(t_k)(t-t_k)$ or from two past points | 1 |
| **Higher-order polynomial extrapolation** | Polynomial through several past communication points | $\ge 2$ |
| **Interpolation (iterative / with rollback)** | Uses the new value at $t_{k+1}$ from a previous iteration | Depends on iteration |

### Co-Simulation Architecture

```mermaid
flowchart TD
    subgraph MASTER["Master algorithm"]
        S["Scheduler: macro-step control, slave ordering"]
        X["Data exchange: signal routing, scaling, unit conversion"]
        E["Error / convergence estimator"]
        EV["Event handling and synchronization"]
    end
    SS["System structure: SSP / topology / parameters"] --> MASTER
    MASTER <-->|"set inputs, doStep, get outputs"| A["Slave A (FMU): mechanics"]
    MASTER <-->|"set inputs, doStep, get outputs"| B["Slave B (FMU): drive / hydraulics"]
    MASTER <-->|"set inputs, doStep, get outputs"| C["Slave C: controller / PLC code"]
    MASTER <-->|"events, messages"| D["Slave D: discrete-event factory model"]
    MASTER --> R["Results, logging, post-processing"]
```

#### Standards and Interfaces

| Standard | Role | Notes |
| --- | --- | --- |
| **FMI (Functional Mock-up Interface)** | Packages a simulation unit as an **FMU** (XML description plus binary or source) with a C API | Two interface types: **Model Exchange (ME)**, where the importer provides the solver, and **Co-Simulation (CS)**, where the FMU contains its own solver and exposes a step function. Versions 2.0 and 3.0 are in use. Version 3.0 adds features such as clocks, event mode handling, array variables, and better support for hybrid co-simulation. Tool support for specific features varies. |
| **SSP (System Structure and Parameterization)** | Describes how FMUs are connected, parameter sets, and system hierarchy | Complements FMI so the whole co-simulation setup is tool-neutral |
| **DCP (Distributed Co-Simulation Protocol)** | Protocol for coupling simulators, including real-time and embedded devices, over networks | Targets real-time and HIL-style setups |
| **HLA (High Level Architecture, IEEE 1516)** | Federation-based distributed simulation standard with time management services | Established in defense and distributed discrete-event simulation |
| **DEVS** | Formal framework for modular discrete-event and hybrid models | Provides a rigorous basis for composing heterogeneous components |
| **OPC UA, MQTT, DDS** | Industrial communication middleware | Used to couple simulators with real PLCs, SCADA, and IoT data streams |

#### Core FMI Co-Simulation Calls (Conceptual)

In FMI for Co-Simulation, the master repeatedly performs, for each slave:

1. **Set inputs** (`fmi2SetReal` and related functions) at the current communication point.
2. Call **`doStep(currentTime, communicationStepSize)`** to advance the slave.
3. **Get outputs** (`fmi2GetReal` and related functions) after the step.

Optional capabilities declared in the FMU description include: **variable communication step size support**, **state get/set (rollback)**, **input derivative support** (for higher-order input extrapolation), **output derivative retrieval**, and **asynchronous step execution**. Which master algorithms can be used depends directly on which capabilities the FMUs declare.

### Taxonomy of Master Algorithms

| Class | Representative methods | Needs rollback? | Typical strength | Typical weakness |
| --- | --- | --- | --- | --- |
| **Explicit non-iterative** | Jacobi (parallel), Gauss-Seidel (serial) | No | Simple, cheap, parallel (Jacobi) | Low order; instability for strong coupling and algebraic loops |
| **Explicit with extrapolation** | Polynomial extrapolation of inputs, using input derivatives | No | Higher accuracy for smooth signals | Can reduce stability; amplifies noise |
| **Iterative / implicit** | Fixed-point (Picard), relaxation (Aitken), Jacobi/Gauss-Seidel with iteration, quasi-Newton, Newton | Yes | Robust for strong coupling; resolves algebraic loops | More cost; needs state restore |
| **Adaptive step-size** | Error-estimator-based $H$ control, energy-residual control | Often yes | Efficient: small steps only when needed | Requires step rejection and error estimates |
| **Multi-rate** | Subcycling with different macro steps per slave | Sometimes | Matches different time scales | Interpolation errors and scheduling complexity |
| **Event-aware / hybrid** | Event detection and localization across slaves; clocked schemes | Often yes | Handles discontinuities and discrete events | Complex; tool support varies |
| **Decoupling by physical delay** | Transmission Line Modeling (TLM), wave-variable coupling | No | Numerically robust parallel coupling for suitable physics | Requires physical compliance or delay in the coupling |
| **Co-simulation by ML surrogates** | Learned surrogates replacing slow slaves | No | Speed | Needs training data and validation |

### Explicit Non-Iterative Schemes

#### Jacobi (Parallel) Scheme

All slaves use the outputs from the **previous** communication point and step simultaneously:

$$u_i^{k+1,\text{input}}=\sum_j L_{ij}\,y_j(t_k),\qquad \text{each slave } i \text{ steps } t_k\to t_{k+1} \text{ with held input}$$

- Fully parallelizable.
- Each subsystem sees data that is one macro step old, so there is an inherent **delay** of one macro step in every coupling path.
- Lowest accuracy and smallest stability region of the explicit schemes.

#### Gauss-Seidel (Serial) Scheme

Slaves step **sequentially** in a chosen order, and later slaves use the **new** outputs $y(t_{k+1})$ of earlier slaves in the same macro step:

$$\text{Slave 1: steps with } \tilde u_1\ \text{from}\ y_2(t_k);\quad \text{Slave 2: steps with } \tilde u_2\ \text{from}\ y_1(t_{k+1})$$

- Reduces the coupling delay to **one-sided** (only for the back-coupling path).
- Stability and accuracy depend on the **ordering**. The best order generally steps the slave whose output is less sensitive to its input first, or follows the dominant signal-flow direction.
- Not parallel by default (although pipelined variants exist).

#### Local Error Order and Global Convergence

For a ZOH Jacobi or Gauss-Seidel scheme, the coupling error is typically **first order** in $H$: halving $H$ halves the global error, assuming smooth signals and a stable coupling. Using linear extrapolation increases the order of the interface approximation. [Inference] In practice, the observed order can be lower than theoretical when subsystems contain discontinuities, noise, or stiff coupling, and higher-order extrapolation can destabilize stiff couplings.

### Stability of Explicit Coupling: A Worked Analysis

Consider the classical **two-mass spring-coupling** example. Subsystem 1 is a mass $m_1$ driven by a coupling force $F_c$, and subsystem 2 is a mass $m_2$ with a coupling spring-damper. Let subsystem 1 output position $x_1$ and velocity $v_1$, and subsystem 2 output the coupling force $F_c=-k(x_1-x_2)-c(v_1-v_2)$ acting on mass 1 (and the opposite force on mass 2). Subsystem 1 receives force and returns motion, while subsystem 2 receives motion and returns force. This is the **force-displacement coupling** pattern.

For a simplified scalar test problem used in the literature, with two coupled first-order subsystems:

$$\dot x_1=a_1x_1+b_1u_1,\quad y_1=c_1x_1$$



$$\dot x_2=a_2x_2+b_2u_2,\quad y_2=c_2x_2,\qquad u_1=y_2,\ u_2=y_1$$

The **stability of a ZOH Jacobi** scheme depends on the macro step $H$, the subsystem time constants, and the **loop gain** $\kappa=\dfrac{b_1c_2b_2c_1}{a_1a_2}$. For strongly coupled systems ($|\kappa|$ near or above 1 with delays), explicit coupling can become unstable even though the monolithic system is stable. [Inference] As a rule of thumb, stiffer coupling (a high-stiffness spring or a stiff hydraulic volume connected to a light mass) tightens the macro step required for stability.

**Numerical experiment (Python): Jacobi versus Gauss-Seidel versus monolithic reference.**

```python
import numpy as np

# Mass-spring-damper chain: m1 --(k, c)-- m2, m2 attached to ground by (k2)
m1, m2 = 1.0, 0.5
k, c, k2 = 200.0, 2.0, 50.0

def sub1(x, F, h):
    """Subsystem 1: mass m1 driven by coupling force F. State x=[pos, vel]. Semi-implicit Euler."""
    p, v = x
    v = v + h * F / m1
    p = p + h * v
    return np.array([p, v])

def sub2(x, p1, v1, h):
    """Subsystem 2: mass m2 + ground spring; coupling force computed from motion of body 1 (held)."""
    p, v = x
    F_c = k * (p1 - p) + c * (v1 - v)          # force from coupling spring-damper on m2
    v = v + h * (F_c - k2 * p) / m2
    p = p + h * v
    return np.array([p, v]), F_c

def coupling_force_on_1(x1, x2):
    return -(k * (x1[0] - x2[0]) + c * (x1[1] - x2[1]))

def monolithic(T, h):
    x1, x2 = np.array([1.0, 0.0]), np.array([0.0, 0.0])
    for _ in range(int(T / h)):
        F1 = coupling_force_on_1(x1, x2)
        F2 = -F1 - k2 * x2[0]
        v1 = x1[1] + h * F1 / m1
        v2 = x2[1] + h * F2 / m2
        x1 = np.array([x1[0] + h * v1, v1])
        x2 = np.array([x2[0] + h * v2, v2])
    return x1, x2

def cosim(T, H, scheme, n_micro=10):
    x1, x2 = np.array([1.0, 0.0]), np.array([0.0, 0.0])
    h = H / n_micro
    F_hold = coupling_force_on_1(x1, x2)        # sub 1 input (force)
    for _ in range(int(T / H)):
        p1_old, v1_old = x1
        if scheme == "jacobi":
            # Both use data from time t_k
            F_in = coupling_force_on_1(x1, x2)
            for _ in range(n_micro):
                x1 = sub1(x1, F_in, h)
            for _ in range(n_micro):
                x2, _ = sub2(x2, p1_old, v1_old, h)
        else:   # gauss-seidel: slave 1 first, slave 2 uses new motion of slave 1 (held at t_{k+1})
            F_in = coupling_force_on_1(x1, x2)
            for _ in range(n_micro):
                x1 = sub1(x1, F_in, h)
            for _ in range(n_micro):
                x2, _ = sub2(x2, x1[0], x1[1], h)
    return x1, x2

T = 2.0
ref1, ref2 = monolithic(T, 1e-5)
for H in (0.02, 0.01, 0.005, 0.0025):
    for scheme in ("jacobi", "gauss-seidel"):
        a1, a2 = cosim(T, H, scheme)
        err = abs(a1[0] - ref1[0]) + abs(a2[0] - ref2[0])
        print(f"H={H:.4f} {scheme:12s} position error = {err:.3e}")
```

**Output**

The script prints the position error of each scheme against a fine-step monolithic reference for decreasing macro steps. The expected pattern is that the error decreases roughly linearly with $H$ for both schemes (first-order behavior), Gauss-Seidel is usually somewhat more accurate than Jacobi, and large $H$ can produce visibly wrong or growing results because of coupling instability. The semi-implicit Euler micro-integrators add their own discretization error, so absolute numbers depend on the chosen parameters. [Inference] Exact error values and the precise stability threshold depend on the parameters, the micro step, and the integrator.

### Algebraic Loops and Direct Feedthrough

An **algebraic loop** across the interface arises when subsystem A's output depends **instantaneously** on its input, subsystem B's output does as well, and the two are connected in a cycle:

$$y_1=g_1(u_1),\quad y_2=g_2(u_2),\quad u_1=y_2,\ u_2=y_1\;\Rightarrow\; y_1=g_1(g_2(y_1))$$

Explicit schemes cannot resolve this without introducing a **delay** (which changes the model and can create artificial dynamics). Options:

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Insert a delay / unit step lag** | Break the loop by using the previous macro-step value | Simple; adds error and may destabilize |
| **Fixed-point iteration** | Iterate $y_1^{(m+1)}=g_1\big(g_2(y_1^{(m)})\big)$ until convergence | Converges only if the iteration map is a contraction ($\|\partial g_1/\partial u\cdot\partial g_2/\partial u\|<1$) |
| **Newton-type solve on the interface** | Solve $r(y)=0$ with Jacobian from sensitivities or finite differences | Faster convergence; needs derivatives or extra evaluations |
| **Re-partitioning** | Move the loop inside one subsystem (merge models) | Eliminates the loop; reduces modularity |
| **Compliant decoupling** | Add physical compliance/damping at the interface | Changes the physical model slightly |

FMU capability flags and structure information declared in the model description (for example, which outputs depend directly on which inputs) let a master detect algebraic loops automatically.

### Iterative (Implicit) Coupling

For strongly coupled systems, the master repeats each macro step until the interface variables converge. Let the interface unknown be $z$ (stacked coupling variables at $t_{k+1}$) and define the interface map $z\mapsto\Psi(z)$ obtained by running all slaves over $[t_k,t_{k+1}]$ with input $z$:

$$\text{find } z^*: \quad r(z^*)=\Psi(z^*)-z^*=0$$

Each evaluation of $\Psi$ requires **rolling back** the slaves to $t_k$ and re-running the step. This is why **state get/set** capability is required.

#### Fixed-Point (Picard) Iteration with Relaxation

$$z^{(m+1)}=z^{(m)}+\omega\,r\big(z^{(m)}\big)$$

with relaxation factor $\omega\in(0,1]$. $\omega=1$ is plain fixed-point iteration, which can diverge for strong coupling. Smaller $\omega$ stabilizes but slows convergence.

#### Aitken Dynamic Relaxation

Aitken's method chooses $\omega$ adaptively from consecutive residuals:

$$\omega^{(m+1)}=-\,\omega^{(m)}\,\frac{r^{(m)\top}\big(r^{(m+1)}-r^{(m)}\big)}{\big\|r^{(m+1)}-r^{(m)}\big\|^2}$$

It is cheap (a few vector operations) and often accelerates convergence markedly for scalar-like couplings.

#### Quasi-Newton Methods

Quasi-Newton schemes (for example, the interface quasi-Newton method with inverse Jacobian from a least-squares model, **IQN-ILS**, and the multi-vector variant **IQN-IMVJ**) approximate the interface Jacobian from past iterates and residuals:

$$\Delta z=-\big(\hat J\big)^{-1}r(z)$$

They converge much faster than relaxation for strongly coupled problems such as fluid-structure interaction and are implemented in libraries such as **preCICE**. They need no explicit derivatives, only the iteration history.

#### Newton and Jacobian-Based Methods

When subsystems expose directional derivatives (FMI provides optional interfaces for this), the interface Jacobian can be assembled and a Newton step used:

$$\left(I-\frac{\partial\Psi}{\partial z}\right)\Delta z=-r(z)$$

Convergence is quadratic near the solution but requires derivative information or finite-difference approximations.

#### Convergence Criterion

A typical test on the interface residual with absolute and relative tolerances:

$$\|r^{(m)}\|\le \varepsilon_{abs}+\varepsilon_{rel}\,\|z^{(m)}\|$$

A maximum iteration count is set, and if it is exceeded, the master can reduce $H$ and retry.

```mermaid
flowchart TD
    A["Start macro step at t_k: save all slave states"] --> B["Initial guess z0 (extrapolation)"]
    B --> C["Set inputs z, do step of all slaves over H"]
    C --> D["Read outputs, compute residual r = Psi(z) - z"]
    D --> E{"Converged?"}
    E -->|Yes| F["Accept step, advance to t_k+1"]
    E -->|No| G{"Max iterations?"}
    G -->|Yes| H["Reduce H, restore states, retry"]
    G -->|No| I["Update z: relaxation or quasi-Newton"]
    I --> J["Restore saved states"]
    J --> C
    H --> B
```

**Python example: fixed-point versus Aitken relaxation on an interface problem.**

```python
import numpy as np

# Interface map Psi(z) obtained from two coupled scalar subsystems over one macro step.
# Strong coupling: |Psi'(z)| > 1 -> plain fixed-point diverges, relaxation is needed.
def psi(z):
    return -1.6 * z + 2.0         # fixed point z* solves z = -1.6 z + 2 -> z* = 2/2.6

z_star = 2.0 / 2.6

def fixed_point(z0, omega, tol=1e-10, kmax=200):
    z = z0
    for k in range(kmax):
        r = psi(z) - z
        if abs(r) < tol:
            return z, k
        z = z + omega * r
    return z, kmax

def aitken(z0, omega0=0.5, tol=1e-10, kmax=200):
    z, omega = z0, omega0
    r = psi(z) - z
    for k in range(kmax):
        if abs(r) < tol:
            return z, k
        z_new = z + omega * r
        r_new = psi(z_new) - z_new
        dr = r_new - r
        if abs(dr) > 0:
            omega = -omega * (r * dr) / (dr * dr)       # scalar Aitken update
        z, r = z_new, r_new
    return z, kmax

for name, (z, it) in {
    "plain fixed-point (omega=1.0)": fixed_point(0.0, 1.0),
    "constant relaxation (omega=0.3)": fixed_point(0.0, 0.3),
    "Aitken relaxation": aitken(0.0),
}.items():
    print(f"{name:34s}: z = {z:.6f}, iterations = {it}, error = {abs(z - z_star):.2e}")
```

**Output**

With $|\Psi'|=1.6>1$, plain fixed-point iteration ($\omega=1$) diverges and hits the iteration cap. Constant relaxation with a suitable $\omega$ converges (the iteration matrix is $1-\omega(1+1.6)$ and has magnitude below 1 for $0<\omega<2/2.6\approx0.77$). Aitken's update is expected to converge in a handful of iterations. For this linear scalar problem, Aitken's method is expected to find the optimal factor almost immediately. The exact iteration counts depend on the starting values.

### Extrapolation and Higher-Order Schemes

Polynomial extrapolation of coupling signals improves accuracy when slaves can provide **input derivatives** or when several past communication points are stored.

| Order | Extrapolation (equal macro steps, $\tilde u$ over $[t_k,t_{k+1}]$) |
| --- | --- |
| 0 (ZOH) | $\tilde u=u_k$ |
| 1 | $\tilde u=u_k+\dfrac{u_k-u_{k-1}}{H}(t-t_k)$ |
| 2 | Quadratic polynomial through $u_{k-2},u_{k-1},u_k$ |

Considerations:

- Extrapolation of **noisy** or **discontinuous** signals can amplify the noise or produce overshoot.
- Higher order can **reduce** the stability region for stiff couplings. Stability-aware schemes use **predictor-corrector** coupling or limited-order extrapolation.
- **Smoothness** at events (switching, impacts, contact) is not guaranteed, so extrapolation across an event is usually reset.
- **Energy-conserving** approaches (such as those based on power-bond or wave-variable coupling) correct the exchanged data to reduce non-physical energy gain at the interface.

### Adaptive Macro Step-Size Control

Choosing $H$ a priori is difficult. Adaptive schemes estimate the coupling error and adjust $H$:

| Estimator | Idea | Needs |
| --- | --- | --- |
| **Richardson / step doubling** | Compare one step of size $H$ with two steps of size $H/2$ | Rollback and 3x computation per step |
| **Predictor-corrector difference** | Compare extrapolated input with the actual value obtained | Only the history of coupling signals; no rollback for the estimate |
| **Embedded / local extrapolation error** | Difference between two extrapolation orders | Input derivatives or history |
| **Energy / power residual** | Integrate mismatch of power across the interface | Physically conjugate coupling variables |
| **Interface jump / defect** | Norm of the discontinuity between slave output and the coupled input | Output access |

Typical controller (as in ODE solvers):

$$H_{new}=H\cdot\min\!\Big(f_{max},\ \max\!\big(f_{min},\ \eta\,(\text{tol}/\text{err})^{1/(p+1)}\big)\Big)$$

where $p$ is the order of the coupling scheme, $\eta<1$ is a safety factor, and $f_{min}$, $f_{max}$ bound the change. Steps with error above the tolerance are **rejected**, which requires rollback-capable slaves. Without rollback, the master can only adjust the next step and cannot undo a bad one.

**Energy residual for mechanical coupling.** At an interface with force $F$ and velocity $v$, the instantaneous power is $P=F\,v$. If side A transmits $F_A$ with velocity $v_A$ and side B receives $F_B$ with velocity $v_B$ (as seen at their respective ports, with consistent sign convention), the energy residual over $[t_k,t_{k+1}]$ is approximately:

$$E_{res}=\int_{t_k}^{t_{k+1}}\big(F_A v_A - F_B v_B\big)\,dt$$

A nonzero $E_{res}$ means energy was created or destroyed by the coupling, not by physics. It is an inexpensive, physically meaningful error indicator for step-size control and a diagnostic for coupling quality.

### Multi-Rate and Subcycling

Subsystems often need different step sizes (for example, a 1 kHz controller with a 10 kHz power electronics model and a slow thermal model).

| Strategy | Description | Remarks |
| --- | --- | --- |
| **Fixed multiple (subcycling)** | Slow slave steps once per macro step $H$, fast slave takes $m$ micro steps $H/m$ | Simple; needs interpolation or extrapolation of the slow slave's output for the fast slave |
| **Hierarchical co-simulation** | Fast sub-clusters co-simulated internally, then exposed as a single slave to the outer master | Reduces data exchange across slow interfaces |
| **Per-slave macro steps** | Each coupling path has its own communication period | Scheduler must enforce data consistency |
| **Clocked / periodic activation** | Controllers are activated by clocks (for example, a 1 ms sample time) | Natural fit for discrete-time controllers, supported in newer FMI versions through clock concepts |

A typical CPS pattern is a **sampled-data loop**: the controller samples sensor outputs at times $kT_s$ and applies a held output over the next period. The master schedules the controller at its sample instants and the plant in between, so the plant sees a piecewise-constant input without introducing extra coupling error beyond the actual zero-order hold of the real controller.

### Event Handling and Hybrid Co-Simulation

Discrete events (a PLC output switches, a contact closes, a factory machine finishes a part) create discontinuities that break the smoothness assumption of ODE-based coupling.

Challenges and measures:

| Challenge | Measure |
| --- | --- |
| **Event between communication points** | Event detection by the slave and **step truncation** to the event time (needs rollback or variable-step support), or event iteration |
| **Simultaneous events across slaves** | Deterministic ordering and an **event iteration** loop until no new events trigger |
| **Zero-lookahead event exchange** | Define causal ordering; avoid zero-delay cycles or resolve them with a fixed-point at the event instant |
| **Discontinuous signals through extrapolation** | Reset extrapolation history at events; use ZOH after discontinuities |
| **Discrete-event slaves** | Wrap with DEVS or event-driven adapters; use clocks or scheduled-event mechanisms where supported |

Newer FMI versions define **event mode** and **clocks** so that a master can coordinate discrete-time and event-driven behavior in a standardized way. [Inference] Practical support for these features differs across tools and FMU generators, so verify against the specific toolchain.

For **discrete-event + continuous** coupling, common approaches are:

- **Time-stepped coupling**: the DES advances to the next communication time, exchanging state at fixed intervals (simple, introduces timing error up to $H$).
- **Event-triggered coupling**: the DES notifies the master at each event time, and the continuous simulator is interrupted at that time (accurate, needs variable macro steps).
- **Conservative synchronization** (lookahead-based) or **optimistic synchronization** (Time Warp with rollback), as used in parallel/distributed DES and in HLA-based federations.

### Decoupling by Physical Delay: Transmission Line Modeling

**Transmission Line Modeling (TLM)** couples subsystems through an element that represents a physical wave propagation delay. A TLM element with delay $\Delta T$, characteristic impedance $Z_c$, and wave variables $c_1,c_2$ relates the port quantities (effort $e$, flow $f$ in bond-graph terms, e.g. force and velocity) as:

$$e_1(t)=c_1(t)+Z_c f_1(t),\qquad c_1(t)=e_2(t-\Delta T)+Z_c f_2(t-\Delta T)$$

(and symmetrically for port 2). Because each port only needs **delayed** information from the other side, the subsystems are **decoupled in time** with a physically motivated delay, which eliminates the numerical delay error source when the real system has a comparable physical compliance or line length. Application examples: long hydraulic lines, mechanical compliance between large components, and electrical transmission lines. When the physical delay is much shorter than the needed macro step, the TLM element still has to be tuned (artificial delay), which adds a modeling approximation. The **Hopsan** tool is an example environment built on this principle.

### Real-Time, Hardware-in-the-Loop, and Distributed Co-Simulation

| Aspect | Consideration |
| --- | --- |
| **Fixed macro step** | Real-time execution needs deterministic step execution times, so adaptive and iterative schemes with unbounded iteration are avoided or capped |
| **Latency and jitter** | Communication delays add to the coupling delay and can destabilize the loop; model them explicitly |
| **Network coupling** | Protocols such as **DCP**, DDS, and OPC UA connect simulators and devices; time stamps and synchronization (for example PTP) are required |
| **HIL / SIL** | Real hardware or compiled controller code replaces a slave; the hardware side cannot roll back, so only **non-iterative** schemes are possible on that interface |
| **Delay compensation** | Predictors or model-based compensation reduce the effect of known latency |
| **Parallel execution** | Jacobi-style schemes map to multiple cores or nodes; Gauss-Seidel pipelines or hierarchical grouping reduce serialization |
| **Cloud / edge deployment** | FMUs or containerized simulators run as services; the master handles scheduling, scaling, and data transport |

### Selection Guide for Master Algorithms

| Situation | Suggested approach |
| --- | --- |
| Weak coupling, smooth signals, slaves without rollback | Explicit Gauss-Seidel or Jacobi with small $H$; optional low-order extrapolation |
| Strong coupling (stiff spring, fluid-structure with light structure) | Iterative coupling with Aitken or quasi-Newton acceleration; requires rollback |
| Algebraic loop across interface | Iteration on the interface, Newton solve with derivatives, or re-partitioning |
| Different time scales | Multi-rate subcycling or hierarchical master |
| Real-time or HIL | Fixed-step explicit scheme with delay-aware design; bounded iteration only if the slaves support rollback |
| Discontinuities and events | Event-aware master with step truncation and event iteration; reset extrapolation |
| Efficiency across smooth and rapid phases | Adaptive step control based on predictor-corrector or energy residual |
| Physically delayed or compliant interface | TLM or wave-variable decoupling |
| Many heterogeneous distributed simulators | HLA, DCP, or middleware-based federation with explicit time management |

### Co-Simulation Workflow

```mermaid
flowchart TD
    A["Partition the system: choose subsystem boundaries and coupling variables"] --> B["Analyze coupling: causality, direct feedthrough, algebraic loops, stiffness"]
    B --> C["Package subsystems as FMUs or wrappers; record capabilities"]
    C --> D["Describe topology and parameters (SSP)"]
    D --> E["Select master algorithm and initial macro step"]
    E --> F["Initialization: consistent initial values, solve initial algebraic loops"]
    F --> G["Run co-simulation"]
    G --> H["Verification: convergence study, energy residual, monolithic reference"]
    H --> I{"Accuracy and stability acceptable?"}
    I -->|No| J["Reduce H, change scheme, change partitioning or ordering"]
    J --> E
    I -->|Yes| K["Validate against measurements; deploy for virtual commissioning, HIL, or digital twin"]
```

### Initialization

Consistent initial conditions are critical:

- Each FMU has an **initialization mode** in which initial values are set and interface variables evaluated.
- If algebraic loops exist among initial outputs and inputs, the master must solve a **coupled initialization problem** by iteration before time stepping begins.
- Inconsistent initialization causes transients (initial "jump" in coupling signals) that can be mistaken for dynamics or trigger solver failures.

### Worked Example: Sampled-Data Control Loop as Co-Simulation

A continuous plant (a DC motor with inertia) is simulated as one slave, and a discrete-time PI speed controller (period $T_s$) as another. The master schedules the controller at its sample instants and the plant between them.

```python
import numpy as np

# Plant slave: J*dw/dt = k*i - b*w with first-order current dynamics L*di/dt = V - R*i - k*w
class MotorSlave:
    def __init__(self):
        self.i, self.w = 0.0, 0.0
        self.R, self.L, self.k, self.J, self.b = 1.0, 5e-3, 0.1, 0.01, 1e-3
        self.V = 0.0                       # input held by the master
    def set_input(self, V): self.V = V
    def get_output(self): return self.w
    def do_step(self, h_macro, h_micro=1e-5):
        n = max(1, int(round(h_macro / h_micro)))
        h = h_macro / n
        for _ in range(n):                 # slave-internal integration (explicit Euler micro-steps)
            di = (self.V - self.R * self.i - self.k * self.w) / self.L
            dw = (self.k * self.i - self.b * self.w) / self.J
            self.i += h * di
            self.w += h * dw

# Controller slave: discrete PI, executed once per sample period
class PIController:
    def __init__(self, Kp, Ki, Ts, umax=24.0):
        self.Kp, self.Ki, self.Ts, self.umax = Kp, Ki, Ts, umax
        self.integ, self.u = 0.0, 0.0
    def step(self, ref, meas):
        e = ref - meas
        u_unsat = self.Kp * e + self.integ
        self.u = float(np.clip(u_unsat, -self.umax, self.umax))
        if abs(u_unsat) <= self.umax:                 # simple anti-windup (conditional integration)
            self.integ += self.Ki * self.Ts * e
        return self.u

def run(Ts, T_end=2.0, ref=50.0):
    plant, ctrl = MotorSlave(), PIController(Kp=0.5, Ki=20.0, Ts=Ts)
    t, log = 0.0, []
    while t < T_end - 1e-12:
        u = ctrl.step(ref, plant.get_output())        # controller at t_k uses output at t_k
        plant.set_input(u)                            # zero-order hold over [t_k, t_k+Ts]
        plant.do_step(Ts)                             # plant integrates one macro step
        t += Ts
        log.append((t, plant.get_output()))
    return np.array(log)

for Ts in (1e-3, 1e-2, 5e-2):
    log = run(Ts)
    w_final = log[-1, 1]
    overshoot = (log[:, 1].max() - 50.0) / 50.0 * 100.0
    print(f"Ts={Ts*1e3:5.1f} ms: final speed = {w_final:6.2f} rad/s, overshoot = {overshoot:5.1f} %")
```

**Output**

The script prints final speed and overshoot for three controller sample times. Because the controller and the real hardware sample at $T_s$, the macro step here is **physically meaningful**: the zero-order hold is part of the modeled system, not just a numerical artifact. The speed is expected to approach the 50 rad/s reference in all cases, with larger sample periods generally producing more overshoot and eventually oscillation or instability as the effective loop delay grows. [Inference] Exact overshoot values depend on the controller gains and plant parameters. This illustrates why sample times of controllers define natural macro steps in CPS co-simulation.

### FMI Master Skeleton (Conceptual Python with FMPy-Style Calls)

```python
# Conceptual Gauss-Seidel master for two FMUs (API names approximate; check the library version)
from fmpy import read_model_description, extract
from fmpy.fmi2 import FMU2Slave

def load(path, instance_name):
    md = read_model_description(path)
    unzipdir = extract(path)
    fmu = FMU2Slave(guid=md.guid, unzipDirectory=unzipdir,
                    modelIdentifier=md.coSimulation.modelIdentifier,
                    instanceName=instance_name)
    fmu.instantiate()
    vr = {v.name: v.valueReference for v in md.modelVariables}
    return fmu, vr

plant, vr_p = load("plant.fmu", "plant")
ctrl,  vr_c = load("controller.fmu", "controller")

t0, t_end, H = 0.0, 5.0, 0.001
for f in (plant, ctrl):
    f.setupExperiment(startTime=t0)
    f.enterInitializationMode()
    f.exitInitializationMode()

t = t0
while t < t_end - 1e-12:
    y_plant = plant.getReal([vr_p["speed"]])[0]            # outputs at t_k
    ctrl.setReal([vr_c["measurement"]], [y_plant])         # controller input
    ctrl.doStep(currentCommunicationPoint=t, communicationStepSize=H)
    u_ctrl = ctrl.getReal([vr_c["command"]])[0]            # Gauss-Seidel: use new output at once
    plant.setReal([vr_p["voltage"]], [u_ctrl])             # plant input held over [t, t+H]
    plant.doStep(currentCommunicationPoint=t, communicationStepSize=H)
    t += H

for f in (plant, ctrl):
    f.terminate()
    f.freeInstance()
```

**Note:** this is a structural skeleton. Variable names, API signatures, and the sequence of calls depend on the FMU, the FMI version, and the library version. Production masters add input extrapolation, step-size control, event handling, error checking of return status codes, and logging.

### Verification, Validation, and Quality Metrics

| Activity | Method |
| --- | --- |
| **Convergence study** | Repeat with decreasing $H$; verify the observed order of convergence of the coupled solution |
| **Monolithic reference** | Compare with a single-solver simulation of the same system when feasible |
| **Energy / power conservation check** | Monitor energy residual across interfaces for conservative physics |
| **Interface jump monitoring** | Track the discontinuity of coupling variables across macro steps |
| **Stability sweep** | Scan $H$ and coupling stiffness to find the stable operating region |
| **Determinism and reproducibility** | Same inputs, seeds, and step sequence must give the same result; record tool and FMU versions |
| **Conformance testing** | Check FMUs with FMI compliance checkers; verify declared capabilities |
| **Validation against measurement** | Compare closed-loop responses with plant data; update parameters |
| **Sensitivity to partitioning** | Test alternative subsystem boundaries and causalities |

The **observed convergence order** from three runs with a constant refinement ratio $r$ is:

$$p=\frac{\ln\!\big(\|e_{H}\|/\|e_{H/r}\|\big)}{\ln r}$$

where $e_H$ is the error at macro step $H$ relative to a reference.

### Tools and Frameworks

| Tool / Library | Notes |
| --- | --- |
| **FMPy** | Python library for inspecting, validating, and simulating FMUs; includes a basic master |
| **OMSimulator** | OpenModelica-based tool and library for composing and simulating FMU networks; supports SSP |
| **Maestro (INTO-CPS)** | Co-simulation orchestration engine from the INTO-CPS project; supports FMI co-simulation with scripted or configured algorithms |
| **Coral, Open Simulation Platform libcosim** | Open-source co-simulation libraries and tools used in maritime and other applications; FMI-based |
| **preCICE** | Coupling library for partitioned multiphysics (for example FSI), with strong iterative acceleration methods (Aitken, IQN-ILS, IQN-IMVJ) |
| **DCP-based tools** | Implementations of the Distributed Co-Simulation Protocol for real-time and embedded slaves |
| **HLA RTIs** (for example open-source and commercial RTI implementations) | Distributed simulation runtime infrastructure for federations |
| **Commercial platforms** | Simulation and integration platforms from vendors such as Dassault Systèmes, Siemens, Ansys, MathWorks, dSPACE, and others, which often include their own co-simulation masters and FMI import/export |
| **ROS, OPC UA, MQTT bridges** | Connect simulators to robot software and plant communication |

Features differ significantly between tools and versions (supported FMI versions, rollback handling, adaptive control, parallel execution), so consult each tool's documentation.

### Common Pitfalls

- **Treating macro step size as a cosmetic setting** instead of a numerical and stability parameter.
- **Ignoring algebraic loops**, then adding hidden delays that change the model dynamics.
- **Wrong coupling causality** for the physics: for example, coupling a stiff spring by passing positions in a direction that creates a very high-gain explicit loop. Sometimes swapping which side outputs force and which outputs motion greatly improves stability.
- **Using extrapolation on noisy or discontinuous signals**, which amplifies errors.
- **Iterating with slaves that cannot roll back**, so the iteration silently advances the states multiple times.
- **Inconsistent initialization** producing initial transients.
- **Mixing time units or step conventions** (for example, controller sample time versus macro step) without explicit documentation.
- **Not accounting for communication latency** in real-time or distributed setups.
- **Cascading Gauss-Seidel ordering by chance**, without checking whether another order is more accurate or stable.
- **Assuming FMI features are available** (variable step, state get/set, input derivatives) without checking each FMU's declared capabilities.
- **No monolithic or fine-step reference**, so coupling error is never quantified.
- **Non-conservative coupling** across physical domains, leading to artificial energy generation.
- **Treating the co-simulation result as a single deterministic truth** when stochastic components (for example agent-based or discrete-event slaves) require seeds and replications.

**Conclusion**

Co-simulation enables modular, multi-tool, multi-domain simulation of CPS and Industry 4.0 systems, but the coupling is not numerically neutral. The master algorithm determines accuracy, stability, cost, and applicability. Key decisions are:

- **Partitioning and causality**: where to cut the system and which side outputs which variable.
- **Algorithm class**: explicit Jacobi or Gauss-Seidel for weak coupling, iterative implicit schemes with relaxation or quasi-Newton acceleration for strong coupling, and event-aware or TLM-based schemes where discontinuities or physical delays dominate.
- **Step-size strategy**: fixed, adaptive (error or energy-residual based), or multi-rate, bounded by the capabilities of the slaves and by real-time constraints.
- **Interface standards**: FMI and SSP for model packaging and structure, DCP or HLA for distributed and real-time cases.
- **Verification**: convergence studies, energy residuals, and monolithic references to quantify coupling error before trusting results for design, virtual commissioning, HIL, or digital twin decisions.

**Related Topics**

- FMI 3.0 features: clocks, event mode, scheduled execution, and array variables
- SSP (System Structure and Parameterization) and tool-neutral system description
- Stability theory of explicit and implicit co-simulation schemes
- Interface quasi-Newton methods (IQN-ILS, IQN-IMVJ) and preCICE
- Energy-conserving and passivity-based coupling methods
- Transmission Line Modeling and wave-variable decoupling
- Hierarchical and multi-rate co-simulation
- Event handling and hybrid (discrete-continuous) co-simulation
- HLA and DCP for distributed and real-time co-simulation
- Hardware-in-the-loop and software-in-the-loop integration
- Delay compensation and communication latency modeling in CPS
- Machine-learning surrogates as co-simulation slaves
- Digital twin orchestration and live-data synchronization
- Parallel and GPU-accelerated co-simulation