## State Variables and State-Space Thinking


### The Concept of State

The **state** of a dynamical system at time $t_0$ is the minimal set of variables such that, together with knowledge of the input $u(t)$ for all $t \geq t_0$, uniquely determines the system's future behavior for all $t \geq t_0$. This is the foundational concept referenced when dynamical systems were first defined; this topic develops it into the full state-space analysis framework.

Formally, the **state vector** $x(t) \in \mathbb{R}^n$ collects $n$ **state variables** $x_1(t), \ldots, x_n(t)$, where $n$ is the **order** (or dimension) of the system.

$$x(t) = \begin{bmatrix} x_1(t) \\ x_2(t) \\ \vdots \\ x_n(t) \end{bmatrix}$$

### Why "Minimal"

**Key Points**

The word "minimal" is essential to the definition. A description of a system is a valid state only if:

1. **Sufficiency**: Knowing $x(t_0)$ and $u(t)$ for $t \geq t_0$ is enough to compute $x(t)$ and $y(t)$ for all future $t$ — no additional past information is needed.
2. **Non-redundancy**: No smaller set of variables would also satisfy sufficiency. If a variable can be expressed as a function of the others already in the state vector, it does not need to be an independent state variable.

Choosing the state variables is not unique — multiple valid state-space representations can describe the same physical system (related by a similarity transformation $\bar{x} = Tx$), but the *minimum number* of state variables required (the system order) is an invariant property of the physical system itself.

### Identifying State Variables: The Energy-Storage Heuristic

**Key Points**

A practical and widely used heuristic for identifying state variables in physical systems: each independent **energy-storage element** typically contributes one state variable, because energy storage is what gives a system "memory" of its past.

| Physical Domain | Energy-Storage Element | Associated State Variable |
| --- | --- | --- |
| Mechanical (translational) | Mass (kinetic energy), Spring (potential energy) | Velocity, Position |
| Mechanical (rotational) | Rotational inertia, Torsional spring | Angular velocity, Angular position |
| Electrical | Inductor (magnetic energy), Capacitor (electric energy) | Current through inductor, Voltage across capacitor |
| Thermal | Thermal mass | Temperature |
| Fluid | Fluid volume/compressibility | Pressure, Flow rate |

**Example**

For the DC motor introduced when covering dynamical systems, the two energy-storage elements are the armature inductance $L$ (storing magnetic energy $\frac{1}{2}Li^2$) and the rotor inertia $J$ (storing kinetic energy $\frac{1}{2}J\omega^2$). This directly explains why that system's state vector was $x = [\omega, i]^T$ — exactly one state variable per energy-storage element, giving a second-order system overall.

### System Order and the State-Space Dimension

**Key Points**

The system order equals both:

- The number of independent state variables ($n$, the dimension of $x$)
- The order of the highest derivative in the equivalent single differential equation describing the system's input-output relationship

A mechanical system governed by $m\ddot{y} + b\dot{y} + ky = u$ is second-order and requires exactly two state variables (commonly position $y$ and velocity $\dot y$) to fully capture its state, since the equation involves a second derivative.

### Constructing a State-Space Model from a Differential Equation

**Example**

Consider the mass-spring-damper system: $m\ddot{y}(t) + b\dot{y}(t) + ky(t) = u(t)$.

Define state variables $x_1 = y$ (position) and $x_2 = \dot{y}$ (velocity). Then:

$$\dot{x}_1 = x_2$$



$$\dot{x}_2 = \ddot{y} = \frac{1}{m}\left(u - b\dot{y} - ky\right) = \frac{1}{m}\left(u - bx_2 - kx_1\right)$$

In matrix form, this becomes the standard LTI state-space representation first introduced when defining dynamical systems:

$$\begin{bmatrix}\dot{x}_1 \\ \dot{x}_2\end{bmatrix} = \underbrace{\begin{bmatrix} 0 & 1 \\ -k/m & -b/m \end{bmatrix}}_{A}\begin{bmatrix}x_1\\x_2\end{bmatrix} + \underbrace{\begin{bmatrix}0\\1/m\end{bmatrix}}_{B}u(t)$$



$$y(t) = \underbrace{\begin{bmatrix}1 & 0\end{bmatrix}}_{C}\begin{bmatrix}x_1\\x_2\end{bmatrix}$$

This transformation from a single high-order differential equation into a set of coupled first-order equations is the essence of state-space thinking, and this particular structure (states = output and its successive derivatives) is called the **controllable canonical form** (or, when built this way, the **phase-variable form**).

### Visualizing State-Space Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">State-Space Signal Flow (svg_diagram)</text>
<line x1="20" y1="130" x2="70" y2="130" stroke="black" marker-end="url(#sv)" />
<text x="15" y="122" font-size="10">u(t)</text>
<rect x="70" y="110" width="50" height="40" fill="none" stroke="black" />
<text x="95" y="134" font-size="11" text-anchor="middle">B</text>
<line x1="120" y1="130" x2="170" y2="130" stroke="black" marker-end="url(#sv)" />
<circle cx="185" cy="130" r="14" fill="none" stroke="black" />
<text x="185" y="135" font-size="12" text-anchor="middle">Σ</text>
<line x1="199" y1="130" x2="250" y2="130" stroke="black" marker-end="url(#sv)" />
<rect x="250" y="110" width="60" height="40" fill="none" stroke="black" />
<text x="280" y="128" font-size="10" text-anchor="middle">∫</text>
<text x="280" y="142" font-size="9" text-anchor="middle">(state x)</text>
<line x1="310" y1="130" x2="380" y2="130" stroke="black" marker-end="url(#sv)" />
<text x="345" y="122" font-size="10">x(t)</text>
<line x1="380" y1="130" x2="440" y2="130" stroke="black" />
<circle cx="380" cy="130" r="2.5" fill="black" />
<rect x="440" y="110" width="50" height="40" fill="none" stroke="black" />
<text x="465" y="134" font-size="11" text-anchor="middle">C</text>
<line x1="490" y1="130" x2="560" y2="130" stroke="black" marker-end="url(#sv)" />
<text x="575" y="134" font-size="10">y(t)</text>
<line x1="380" y1="130" x2="380" y2="200" stroke="black" />
<line x1="380" y1="200" x2="240" y2="200" stroke="black" />
<rect x="190" y="180" width="50" height="40" fill="none" stroke="black" />
<text x="215" y="204" font-size="11" text-anchor="middle">A</text>
<line x1="190" y1="200" x2="185" y2="200" stroke="black" />
<line x1="185" y1="200" x2="185" y2="146" stroke="black" marker-end="url(#sv)" />
<text x="240" y="235" font-size="9" text-anchor="middle">state feedback: ẋ = Ax + Bu</text>

</svg>

The integrator block is the heart of the diagram: the state $x(t)$ is literally the accumulated (integrated) history of $\dot{x} = Ax + Bu$, which is precisely why the state captures "memory" of the system's past.

### State-Space Thinking: The Conceptual Shift

**Key Points**

State-space thinking represents a shift from classical, input-output-only (transfer function) analysis toward an internal, time-domain description:

| Classical (Transfer Function) View | State-Space View |
| --- | --- |
| Relates $Y(s)$ directly to $U(s)$ | Explicitly models internal variables $x(t)$ |
| Naturally suited to SISO systems | Naturally extends to MIMO systems (multiple inputs/outputs) via vector $u$, $y$ |
| Hides internal system behavior | Exposes internal dynamics, enabling internal stability and structural analysis |
| Primarily frequency-domain tools (Bode, root locus) | Primarily time-domain tools (eigenvalues, Lyapunov functions, matrix analysis) |
| Foundation for classical PID/loop-shaping design | Foundation for modern/optimal control: LQR, Kalman filtering, pole placement, MPC |

This state-space perspective is what enables direct **state feedback control**, $u(t) = -Kx(t)$, where the full internal state (not just the output) is used to compute the control action — a fundamentally different architecture from output-only feedback used in standard PID.

### State Observability: A Practical Consequence

**Key Points**

Not every state variable is necessarily directly measurable by a physical sensor. A system's **observability** — whether the full state $x(t)$ can be reconstructed from the available output measurements $y(t)$ over time — is a structural property determined by the pair $(A, C)$, and is what motivates **state estimators** (such as the Kalman filter or Luenberger observer) that reconstruct unmeasured states from available sensor data, typically covered as an extension once basic state-space modeling is established.

### Relevance to PID and Beyond

PID control operates purely on the measured output error $e(t) = r(t) - y(t)$ and does not require an explicit state-space model — this is both PID's chief simplicity advantage and its fundamental limitation. State-space thinking is the prerequisite framework for every control technique that goes "beyond PID": state feedback (pole placement), Linear Quadratic Regulator (LQR) optimal control, Kalman filtering for state estimation, and Model Predictive Control (MPC) all operate directly on the state vector $x(t)$ rather than solely on the output error, making the ability to identify, construct, and reason about state variables the essential bridge between classical and modern control methods.

**Related Topics**

- State-space canonical forms (controllable, observable, modal)
- Controllability and observability
- State feedback and pole placement
- Luenberger observers and Kalman filtering
- Linear Quadratic Regulator (LQR)
- Similarity transformations between state-space representations