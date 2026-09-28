## What is a Dynamical System


### Definition

A dynamical system is any physical, biological, or abstract process whose state evolves over time according to a fixed rule. In control theory and robotics, this evolution is governed by differential equations (continuous time) or difference equations (discrete time), driven by internal dynamics and external inputs.

Formally, a dynamical system consists of:

- A **state space** $X$: the set of all possible states the system can occupy
- A **time domain** $T$: continuous ($t \in \mathbb{R}$) or discrete ($k \in \mathbb{Z}$)
- An **evolution rule** $\phi$: a function mapping a current state (and possibly inputs) to a future state

$$\dot{x}(t) = f(x(t), u(t), t)$$

for continuous-time systems, or

$$x[k+1] = f(x[k], u[k], k)$$

for discrete-time systems, where $x$ is the state vector, $u$ is the input vector, and $f$ is the state transition function.

### Why This Matters for Control

Every physical plant a control engineer works with — a drone's attitude, a robot arm's joint angles, a motor's angular velocity, a chemical reactor's temperature — is a dynamical system. Control theory exists specifically to shape the behavior of these systems by injecting an input $u(t)$ that drives the state $x(t)$ toward a desired trajectory or setpoint.

### State, Input, and Output

**Key Points**

- **State ($x$)**: The minimal set of variables that fully captures the system's condition at time $t$. Knowing the state at $t_0$ plus future inputs is sufficient to predict all future behavior.
- **Input ($u$)**: External signals that can be manipulated (e.g., motor voltage, throttle command, control torque).
- **Output ($y$)**: The measurable quantities, often a function of the state: $y(t) = h(x(t), u(t))$.
- **Disturbance**: Unmeasured or uncontrolled inputs that also affect the state (wind gusts, friction variation, sensor noise).

This is commonly visualized as a block diagram:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220" font-family="sans-serif">
<text x="300" y="20" font-size="14" font-weight="bold" text-anchor="middle">Dynamical System Block Diagram (svg_diagram)</text>
<rect x="60" y="80" width="80" height="50" fill="none" stroke="black" />
<text x="100" y="110" font-size="12" text-anchor="middle">Input u(t)</text>
<line x1="140" y1="105" x2="220" y2="105" stroke="black" marker-end="url(#arrow)" />
<rect x="220" y="60" width="180" height="90" fill="none" stroke="black" stroke-width="2" />
<text x="310" y="95" font-size="13" text-anchor="middle">System</text>
<text x="310" y="115" font-size="12" text-anchor="middle">ẋ = f(x, u, t)</text>
<text x="310" y="132" font-size="12" text-anchor="middle">y = h(x, u)</text>
<line x1="400" y1="105" x2="480" y2="105" stroke="black" marker-end="url(#arrow)" />
<rect x="480" y="80" width="100" height="50" fill="none" stroke="black" />
<text x="530" y="110" font-size="12" text-anchor="middle">Output y(t)</text>
<line x1="310" y1="150" x2="310" y2="180" stroke="black" stroke-dasharray="4" />
<text x="310" y="198" font-size="11" text-anchor="middle">State x(t) evolves internally</text>
</svg>

### Classification of Dynamical Systems

**Key Points**

| Criterion | Categories |
| --- | --- |
| Time domain | Continuous-time vs. discrete-time |
| Linearity | Linear vs. nonlinear |
| Time dependence | Time-invariant vs. time-varying |
| Determinism | Deterministic vs. stochastic |
| Order | First-order, second-order, higher-order (based on number of state variables / highest derivative) |
| Dimensionality | SISO (single-input single-output) vs. MIMO (multi-input multi-output) |

**Linear Time-Invariant (LTI) systems** are the most tractable and heavily studied class, since they permit closed-form solutions, superposition, and frequency-domain analysis (Laplace/Z-transform). A general LTI continuous-time system in state-space form:

$$\dot{x}(t) = Ax(t) + Bu(t)$$



$$y(t) = Cx(t) + Du(t)$$

where $A$ is the state matrix, $B$ the input matrix, $C$ the output matrix, and $D$ the feedthrough matrix.

### Example: DC Motor as a Dynamical System

**Example**

A DC motor's angular velocity $\omega(t)$ under an applied voltage $v(t)$ can be modeled as a first-order dynamical system:

$$J\dot{\omega}(t) + b\,\omega(t) = K\,i(t)$$



$$L\dot{i}(t) + R\,i(t) = v(t) - K\,\omega(t)$$

Here:

- $J$ = rotor inertia
- $b$ = viscous friction coefficient
- $K$ = motor torque/back-EMF constant
- $L$ = armature inductance
- $R$ = armature resistance
- $i(t)$ = armature current (state)
- $\omega(t)$ = angular velocity (state)
- $v(t)$ = applied voltage (input)

The state vector is $x = [\omega, i]^T$, giving a two-dimensional LTI system. This exact model is the canonical example used to design PID speed/position controllers in robotics.

### State-Space vs. Transfer Function Representations

Two equivalent representations dominate classical and modern control:

- **State-space representation**: time-domain, matrix form ($\dot{x} = Ax + Bu$), naturally extends to MIMO and nonlinear systems, foundation for modern/optimal control (LQR, Kalman filtering, MPC).
- **Transfer function representation**: frequency-domain, $G(s) = \frac{Y(s)}{U(s)}$ derived via Laplace transform, foundation for classical control (Bode, root locus, PID tuning).

Conversion between the two is standard: $G(s) = C(sI - A)^{-1}B + D$.

### Equilibrium Points and Trajectories

An **equilibrium point** $x_e$ satisfies $f(x_e, u_e) = 0$ — the system remains at rest if undisturbed. Control design frequently revolves around driving a system to an equilibrium (e.g., a quadrotor hovering) or tracking a moving reference trajectory (e.g., a robot arm following a path).

A **state trajectory** is the curve traced by $x(t)$ in state space as time progresses, often visualized in a phase portrait for second-order systems.

```mermaid
flowchart LR
    A[Initial State x0] --> B[Dynamics f(x,u,t)]
    B --> C[State Trajectory x(t)]
    C --> D{Reaches Equilibrium?}
    D -->|Yes| E[Steady State]
    D -->|No| F[Sustained Motion / Instability]
```

### Why "Dynamical" and Not Just "Dynamic"

**Key Points**

- "Dynamic" loosely means "changing."
- "Dynamical system" is the formal mathematical term referring to a system whose evolution is governed by a well-defined, deterministic or stochastic rule over a state space — this precision matters because control theory relies on the existence and properties (continuity, differentiability, Lipschitz conditions) of that evolution rule to guarantee solutions exist and are unique.

### Relevance to PID and Beyond

PID control is fundamentally a strategy for regulating the output of a dynamical system without needing an explicit model of $f$ — it reacts to the error signal $e(t) = r(t) - y(t)$. More advanced techniques (state feedback, LQR, MPC, sliding mode control) explicitly leverage the state-space model $\dot{x} = Ax + Bu$ to achieve superior performance, disturbance rejection, and stability guarantees. Understanding a plant as a dynamical system is therefore the prerequisite for every subsequent control design method in this curriculum.

**Related Topics**

- State-space representation and canonical forms (controllable, observable)
- Linearization of nonlinear systems around an operating point (Jacobian linearization)
- Stability theory: Lyapunov stability, BIBO stability, eigenvalue analysis
- Transfer functions and the Laplace transform
- Discrete-time systems and the Z-transform
- Phase portraits and equilibrium analysis for second-order systems
- System order and the relationship between state dimension and differential equation order