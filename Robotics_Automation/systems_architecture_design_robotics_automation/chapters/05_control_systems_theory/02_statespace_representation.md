## State-Space Representation


### Definition and Scope

State-space representation models a dynamic system through a set of first-order differential (or difference) equations describing the evolution of an internal state vector, together with an output equation relating that state to measurable outputs. Unlike classical transfer-function methods, which describe only the input-output relationship of a system, state-space representation captures the complete internal dynamics, making it the foundation for modern (post-1960s) control theory, multi-input-multi-output (MIMO) system analysis, and optimal/robust control design.

**Key Points**

- State-space models expose internal system dynamics explicitly, whereas transfer functions describe only external input-output behavior
- The formulation naturally extends to multi-input-multi-output (MIMO) systems, where classical transfer-function methods become considerably more cumbersome
- State-space representation is the prerequisite formalism for modern control techniques: Kalman filtering, LQR/LQG, pole placement, and most nonlinear/robust control methods

---

### 1. Continuous-Time State-Space Form

#### 1.1 Standard Linear Time-Invariant (LTI) Form

$$\dot{x}(t) = Ax(t) + Bu(t)$$



$$y(t) = Cx(t) + Du(t)$$

where $x(t) \in \mathbb{R}^n$ is the state vector, $u(t) \in \mathbb{R}^m$ is the input vector, $y(t) \in \mathbb{R}^p$ is the output vector, $A$ is the $n \times n$ state matrix (governing internal dynamics), $B$ is the $n \times m$ input matrix, $C$ is the $p \times n$ output matrix, and $D$ is the $p \times m$ feedthrough matrix (direct input-to-output coupling, often zero in physical systems without instantaneous input-output paths).

#### 1.2 The State Vector

The state $x(t)$ is defined as the minimal set of variables such that, given $x(t_0)$ and the input $u(\tau)$ for $\tau \geq t_0$, the system's future behavior for all $t \geq t_0$ is fully determined — i.e., the state captures all information about the system's history relevant to predicting its future. For mechanical systems this is typically (but not necessarily) position and velocity for each degree of freedom; for electrical circuits, typically capacitor voltages and inductor currents.

#### 1.3 Discrete-Time Form

$$x_{k+1} = A_d x_k + B_d u_k$$



$$y_k = C_d x_k + D_d u_k$$

used directly for digitally-implemented control (the dominant case in modern robotics) or obtained from a continuous model via discretization (Section 4).

---

### 2. State-Space Realization from Transfer Functions

#### 2.1 Non-Uniqueness of Realization

A given transfer function $G(s)$ can be represented by infinitely many state-space realizations $(A, B, C, D)$ related to one another by similarity transformations $x' = Tx$ (which preserve the transfer function while changing the specific numerical state matrices). This non-uniqueness is a fundamental property, not an ambiguity to be resolved — different realizations are chosen for different purposes (numerical conditioning, physical interpretability, minimal order).

#### 2.2 Canonical Forms

- **Controllable Canonical Form:** Directly constructed from a transfer function's denominator (characteristic polynomial) coefficients; guarantees the resulting realization is controllable by construction, useful for pole-placement design.
- **Observable Canonical Form:** The dual construction guaranteeing observability by construction, useful for observer (state estimator) design.
- **Modal (Diagonal) Canonical Form:** State matrix $A$ is diagonal (for systems with distinct real eigenvalues) or block-diagonal (for complex-conjugate eigenvalue pairs), directly exposing the system's natural modes as decoupled first-order (or second-order oscillatory) subsystems — often the most physically interpretable form.

---

### 3. Controllability and Observability

#### 3.1 Controllability

A system is controllable if, for any initial state $x_0$ and any desired final state $x_f$, there exists a finite-duration input sequence $u(t)$ driving the system from $x_0$ to $x_f$. Formally tested via the controllability matrix:

$$\mathcal{C} = \begin{bmatrix} B & AB & A^2B & \cdots & A^{n-1}B \end{bmatrix}$$

The system is controllable if and only if $\mathcal{C}$ has full row rank $n$. Controllability is a prerequisite for arbitrary closed-loop pole placement via state feedback.

#### 3.2 Observability

A system is observable if the initial state $x_0$ can be uniquely determined from knowledge of the output $y(t)$ and input $u(t)$ over a finite time interval. Formally tested via the observability matrix:

$$\mathcal{O} = \begin{bmatrix} C \\ CA \\ CA^2 \\ \vdots \\ CA^{n-1} \end{bmatrix}$$

The system is observable if and only if $\mathcal{O}$ has full column rank $n$. Observability is a prerequisite for designing a state observer (e.g., a Luenberger observer or Kalman filter) that reconstructs the full state from limited sensor measurements.

**Key Points**

- Controllability determines whether a desired state can be *achieved* via input; observability determines whether the current state can be *inferred* from output measurements
- Most physical robotic systems are fully controllable and observable by design, but partial controllability/observability can arise from redundant actuation, sensor placement limitations, or symmetry in the physical system
- The duality between controllability and observability (via $A \leftrightarrow A^T$, $B \leftrightarrow C^T$) means every controller-design technique has a directly corresponding observer-design counterpart

**Example**

A two-link robotic arm with a motor and encoder at each joint is fully controllable (each joint can be independently driven to any reachable configuration) and fully observable (each joint's encoder directly measures that joint's state). If instead only the first joint had an encoder, the arm would become only partially observable — the second joint's state could no longer be uniquely reconstructed from available measurements alone without additional model-based inference, and a full-state observer would need to rely on the dynamic coupling between joints (if present) to indirectly infer the unmeasured joint's state.

---

### 4. Discretization

Since digital controllers operate at discrete sample times, a continuous-time state-space model must be converted to discrete-time form for implementation.

#### 4.1 Zero-Order Hold (ZOH) Discretization

Assumes the control input $u(t)$ is held constant between sample instants (the standard assumption for digitally-implemented control via a digital-to-analog converter):

$$A_d = e^{AT_s}, \qquad B_d = \left(\int_0^{T_s} e^{A\tau}d\tau\right)B$$

where $T_s$ is the sample period. This is the standard, exact discretization method for LTI systems under the ZOH input assumption, typically computed numerically (matrix exponential) rather than in closed form for all but the simplest systems.

#### 4.2 Sample Rate Selection

The Nyquist-Shannon sampling theorem sets a strict lower bound (sampling at least twice the highest frequency of interest), but practical robotic control sample rates are typically chosen substantially faster than this theoretical minimum — often 10-30× the closed-loop bandwidth — to ensure the discretized approximation adequately captures continuous dynamics and to leave adequate phase margin, since sampling itself introduces additional phase lag into the effective loop response.

---

### 5. Linearization of Nonlinear Systems

Most robotic systems are governed by genuinely nonlinear dynamics $\dot{x} = f(x, u)$. Linear state-space methods apply directly only to LTI systems, so nonlinear systems are typically linearized about an operating point (equilibrium or nominal trajectory) $(x_0, u_0)$ via first-order Taylor expansion:

$$A = \left.\frac{\partial f}{\partial x}\right|_{(x_0, u_0)}, \qquad B = \left.\frac{\partial f}{\partial u}\right|_{(x_0, u_0)}$$

producing a local LTI approximation valid for small deviations $\delta x = x - x_0$ around the linearization point. This is the same Jacobian-based linearization principle underlying the Extended Kalman Filter's treatment of nonlinear process models, applied here to controller rather than estimator design. Validity degrades as the true state departs from the linearization point, motivating gain-scheduled or genuinely nonlinear control approaches for systems operating across a wide range of conditions.

---

### 6. State-Space Control Architecture

#### 6.1 Full-State Feedback

$$u(t) = -Kx(t) + r(t)$$

where $K$ is a gain matrix chosen (given a controllable system) to place the closed-loop eigenvalues of $A - BK$ at desired locations (pole placement), directly shaping the closed-loop transient response (settling time, damping) through explicit eigenvalue assignment rather than the indirect frequency-domain shaping used in classical PID design.

#### 6.2 State Estimation (Observers)

When the full state $x(t)$ is not directly measurable (the typical case — most robotic systems measure only a subset of states directly via sensors), a state observer reconstructs an estimate $\hat{x}(t)$ from available inputs and outputs:

$$\dot{\hat{x}}(t) = A\hat{x}(t) + Bu(t) + L(y(t) - C\hat{x}(t))$$

where $L$ is the observer gain matrix (designed via the dual of pole placement, or, for stochastic systems, computed optimally as the Kalman filter gain). The combination of a state observer feeding a state-feedback controller is the standard modern-control architecture (often termed an "observer-based compensator" or, in its optimal stochastic form, LQG — Linear-Quadratic-Gaussian control).

#### 6.3 Separation Principle

For linear systems, the state-feedback gain $K$ and observer gain $L$ can be designed independently — the poles of the combined observer-controller system are simply the union of the state-feedback closed-loop poles and the observer error dynamics poles — a property known as the separation principle, which significantly simplifies combined controller-observer design for LTI systems.

---

### 7. State-Space Control Loop Diagram

```mermaid
flowchart LR
    A[Reference r] --> B((Sum))
    B -->|+| C[Gain K]
    C -->|u = -K x_hat + r| D[Plant: x_dot = Ax + Bu]
    D -->|y = Cx + Du| E[Sensor Measurement]
    D --> F[True State x]
    E --> G[State Observer: x_hat_dot = A x_hat + Bu + L y-y_hat]
    G -->|estimated state x_hat| B
    G -->|estimated state x_hat| C
```

---

### 8. State-Space vs Transfer Function Representation (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>State-Space vs Transfer Function Representation (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">State-Space vs Transfer Function (svg_diagram)</text>
<rect x="60" y="80" width="250" height="160" rx="8" fill="#dceefb" stroke="#1f6f9f" stroke-width="2" />
<text x="185" y="105" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Transfer Function G(s)</text>
<text x="80" y="135" font-size="11" font-family="sans-serif">Input u(s) → [ Black Box ] → Output y(s)</text>
<text x="80" y="160" font-size="11" font-family="sans-serif">- Input/output relationship only</text>
<text x="80" y="180" font-size="11" font-family="sans-serif">- SISO-native</text>
<text x="80" y="200" font-size="11" font-family="sans-serif">- No internal state visibility</text>
<text x="80" y="220" font-size="11" font-family="sans-serif">- Frequency-domain design (Bode)</text>
<rect x="390" y="80" width="250" height="160" rx="8" fill="#fde8e8" stroke="#d9534f" stroke-width="2" />
<text x="515" y="105" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">State-Space (A,B,C,D)</text>
<text x="410" y="135" font-size="11" font-family="sans-serif">u → x_dot=Ax+Bu → x → y=Cx+Du</text>
<text x="410" y="160" font-size="11" font-family="sans-serif">- Full internal state exposed</text>
<text x="410" y="180" font-size="11" font-family="sans-serif">- Native MIMO support</text>
<text x="410" y="200" font-size="11" font-family="sans-serif">- Time-domain design (pole placement)</text>
<text x="410" y="220" font-size="11" font-family="sans-serif">- Enables observers, LQR, LQG</text>
<line x1="310" y1="160" x2="390" y2="160" stroke="#333333" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arrowS)" />
<text x="350" y="150" font-size="10" text-anchor="middle" font-family="sans-serif">realization</text>
</svg>

---

### 9. Comparative Summary

| Property | Transfer Function | State-Space |
| --- | --- | --- |
| Internal state visibility | None (input-output only) | Full |
| MIMO support | Cumbersome (matrix of transfer functions) | Native |
| Design tools | Bode, Nyquist, root locus | Pole placement, LQR, Kalman filter |
| Nonlinear extension | Limited | Natural basis for linearization, later nonlinear methods |
| Numerical implementation | Less direct | Direct (matrix operations), standard for digital control |

**Conclusion**

State-space representation reformulates dynamic system modeling around an explicit internal state vector governed by first-order matrix differential equations, exposing internal dynamics that classical transfer-function methods leave hidden and providing native support for multi-input-multi-output systems. This formalism, together with the controllability/observability properties that determine what state-feedback and state-estimation objectives are achievable, underlies essentially all modern control and estimation techniques used in robotics — from pole-placement state feedback and Luenberger/Kalman observers to the LQR/LQG optimal control methods and nonlinear control approaches built on local linearization about this state-space form.

**Related Topics**

- Linear Quadratic Regulator (LQR) optimal state-feedback design
- Kalman filtering as the stochastic-optimal state observer
- Pole placement and Ackermann's formula for state-feedback gain design
- Linear-Quadratic-Gaussian (LQG) combined observer-controller architectures
- Gain scheduling for linearized control across varying operating points
- Minimal realization and model order reduction techniques
- Discrete-time control system design and sample rate selection
- Nonlinear state-space methods: feedback linearization, sliding mode control