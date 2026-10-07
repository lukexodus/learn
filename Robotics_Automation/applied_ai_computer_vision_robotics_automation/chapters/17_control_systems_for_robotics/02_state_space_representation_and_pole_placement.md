## State Space Representation and Pole Placement


### Overview

State-space representation provides a unified mathematical framework for describing dynamic systems in terms of internal state variables, generalizing beyond the single-input/single-output transfer function formulations common in classical control (such as the PID loops discussed previously). This representation naturally extends to multi-input/multi-output (MIMO) systems — directly applicable to multi-joint robotic manipulators — and enables systematic controller design techniques such as pole placement, which directly specifies desired closed-loop dynamic behavior via eigenvalue assignment.

### State-Space Model Structure

A linear time-invariant (LTI) system is represented as:

$$\dot{x} = Ax + Bu$$



$$y = Cx + Du$$

**Key Points**

- $x \in \mathbb{R}^n$: the **state vector**, a minimal set of variables fully capturing the system's internal condition at a given instant (for a robot joint, typically position and velocity: $x = [\theta, \dot{\theta}]^T$)
- $u \in \mathbb{R}^m$: the **input vector** (commanded torques/forces)
- $y \in \mathbb{R}^p$: the **output vector** (measured quantities, often a subset of or function of the state)
- $A$ (state matrix), $B$ (input matrix), $C$ (output matrix), $D$ (feedthrough matrix, often zero for physical systems without direct input-to-output coupling) are constant matrices for an LTI system
- Nonlinear systems (which most robot dynamics fundamentally are, per the $M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q)$ structure) are commonly **linearized** about an operating point (e.g., a specific configuration or trajectory) to obtain a locally-valid LTI state-space approximation suitable for the linear design techniques below

### Example: Single Joint as State-Space Model

For a simplified single robot joint with inertia $J$, viscous friction $B$, and torque input $\tau$ (linearized, ignoring gravity/nonlinear coupling):

$$J\ddot{\theta} + B\dot{\theta} = \tau$$

Choosing state $x = [\theta, \dot{\theta}]^T$:

$$\dot{x} = \begin{bmatrix} 0 & 1 \\ 0 & -B/J \end{bmatrix}x + \begin{bmatrix} 0 \\ 1/J \end{bmatrix}\tau$$



$$y = \begin{bmatrix} 1 & 0 \end{bmatrix}x$$

(assuming only position is measured/output)

### Controllability and Observability

**Key Points**

- **Controllability**: a system is controllable if, from any initial state, some input sequence exists driving it to any desired final state in finite time. Formally tested via the rank of the controllability matrix $\mathcal{C} = [B \; AB \; A^2B \; \cdots \; A^{n-1}B]$; full rank ($n$) implies controllability
- **Observability**: dual concept — a system is observable if the internal state can be uniquely determined from a finite record of outputs and inputs. Tested via the rank of the observability matrix $\mathcal{O} = [C; CA; CA^2; \cdots; CA^{n-1}]$
- **Practical significance**: pole placement (state feedback design, below) is only achievable if the system is controllable; state estimation via an observer (e.g., a Kalman filter) is only achievable if the system is observable. A robotic system might, for instance, become uncontrollable at specific singular configurations or unobservable if a sensor fails to provide sufficient information about certain state components — checking these properties at the intended operating region is a necessary design step, not merely a theoretical formality

### Pole Placement via State Feedback

Given full state feedback $u = -Kx$ (assuming all states are measurable or estimated), the closed-loop dynamics become:

$$\dot{x} = (A - BK)x$$

**Key Points**

- The closed-loop system's dynamic behavior (stability, speed of response, oscillation/damping characteristics) is entirely determined by the eigenvalues of $(A-BK)$ — commonly called the closed-loop **poles**
- **Pole placement** is the design technique of directly choosing gain matrix $K$ to place these eigenvalues at desired locations, translating time-domain performance specifications (settling time, overshoot/damping ratio) into a specific target pole location in the complex plane, then solving for the $K$ that achieves it
- For a controllable system, **Ackermann's formula** (for single-input systems) or more general pole-placement algorithms (for MIMO systems) provide a direct, systematic method to compute $K$ given desired pole locations — a marked contrast to PID's largely trial-and-error or heuristic tuning approach

#### Relating Pole Locations to Time-Domain Performance

**Key Points**

- For a second-order system with poles at $s = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$: $\zeta$ (damping ratio) determines overshoot behavior, and $\omega_n$ (natural frequency) determines response speed
- Poles further to the left in the complex plane (more negative real part) correspond to faster decay of transient response; poles closer to the imaginary axis correspond to slower, more oscillatory (if complex) or sluggish (if real) response
- This direct mapping from desired time-domain behavior to specific pole locations is the core conceptual advantage of pole placement over PID tuning: rather than iteratively adjusting three coupled gains and observing the resulting response, the designer specifies the desired response characteristics directly as target pole locations

### Pole Placement in the Complex Plane (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.region { fill: #f8d7da; fill-opacity: 0.5; }
.pole { fill: #c62828; }
.target { fill: #2e7d32; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.small { font-family: sans-serif; font-size: 10px; fill: #444; }
\</style\>
<rect class="region" x="350" y="20" width="350" height="340" />
<text class="small" x="500" y="35">Unstable region (Re(s) &gt; 0)</text>
<line class="axis" x1="350" y1="20" x2="350" y2="360" />
<line class="axis" x1="50" y1="190" x2="700" y2="190" />
<text class="label" x="340" y="15">jω</text>
<text class="label" x="690" y="205">Re(s)</text>
<circle class="pole" cx="180" cy="120" r="5" />
<text class="small" x="150" y="105">Open-loop pole (slow)</text>
<circle class="pole" cx="180" cy="260" r="5" />
<circle class="target" cx="100" cy="90" r="5" />
<text class="small" x="70" y="75">Target closed-loop pole (fast, damped)</text>
<circle class="target" cx="100" cy="290" r="5" />
<line x1="180" y1="120" x2="100" y2="90" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<line x1="180" y1="260" x2="100" y2="290" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<text class="small" x="200" y="180">Pole placement moves poles via feedback gain K</text>
</svg>

### Pole Placement Design Procedure

```mermaid
flowchart TD
    A[Obtain or linearize state-space model A, B, C, D] --> B[Check controllability: rank of controllability matrix]
    B --> C{Controllable?}
    C -->|No| D[Reformulate model or accept limited pole placement]
    C -->|Yes| E[Translate desired performance to target pole locations]
    E --> F[Compute feedback gain K via Ackermann formula or MIMO pole-placement algorithm]
    F --> G[Verify closed-loop eigenvalues of A-BK match targets]
    G --> H{States all directly measurable?}
    H -->|Yes| I[Implement u = -Kx directly]
    H -->|No| J[Design observer/estimator for unmeasured states]
    J --> K[Implement u = -K*x_hat using estimated state]
    I --> L[Validate closed-loop performance on system]
    K --> L
```

### State Estimation: The Need for Observers

**Key Points**

- Pole placement via $u=-Kx$ assumes full state $x$ is directly measurable; in practice, not all states are typically available from sensors (e.g., joint velocity may not be directly measured if only position encoders are present, requiring differentiation or estimation)
- A **state observer** (e.g., a Luenberger observer, or a Kalman filter under stochastic noise assumptions) estimates the full state $\hat{x}$ from available measurements $y$ and known inputs $u$, and the resulting estimate is used in place of the true state: $u = -K\hat{x}$
- **Separation principle**: for LTI systems, the observer and controller (feedback gain) can be designed independently, with the combined closed-loop system's poles being the union of the controller's placed poles and the observer's own error-dynamics poles — a convenient theoretical property simplifying combined observer-controller design

### Practical Considerations

- **Linearization validity**: since most robot dynamics are nonlinear, a pole-placement design based on a linearized model is only formally valid near the specific operating point used for linearization; [Inference] the practical range of validity (how far the system can deviate from the linearization point before performance degrades unacceptably) depends on the specific system's nonlinearity severity and is often only characterized through simulation or empirical testing rather than derived analytically
- **State feedback vs. PID relationship**: for a simple second-order system, full state feedback (position + velocity) is mathematically closely related to PD control (proportional + derivative on error) — pole placement in this context essentially provides a systematic method for choosing what would otherwise be heuristically-tuned P and D gains, directly from desired pole locations
- **MIMO coupling**: for coupled multi-joint systems, state-space/pole-placement design can directly account for cross-joint coupling (unlike decentralized per-joint PID, which treats coupling as disturbance), at the cost of requiring an accurate coupled dynamic model and generally more complex controller implementation

### Example

For the single-joint state-space model above with $J=0.1$ kg·m², $B=0.05$ N·m·s/rad, desiring closed-loop poles at $s = -10 \pm 10j$ (corresponding to a damping ratio $\zeta \approx 0.707$ and natural frequency $\omega_n \approx 14.1$ rad/s):

1. Confirm controllability: for this simple system, the controllability matrix is full rank (generically true for this structure unless $B$ or other parameters vanish), confirming pole placement is achievable
2. Apply Ackermann's formula (or direct characteristic polynomial matching) to solve for the $2\times1$ gain matrix $K = [k_1, k_2]$ such that the characteristic polynomial of $(A-BK)$ matches $(s-(-10+10j))(s-(-10-10j)) = s^2+20s+200$
3. The resulting $K$ directly determines the required position and velocity feedback gains, analogous to tuned $K_p$ and $K_d$ values in a PD controller, but derived systematically from the specified pole locations rather than iterative tuning

### Conclusion

State-space representation and pole placement provide a systematic, model-based alternative to classical PID tuning, directly translating desired closed-loop dynamic behavior into target pole locations and computing the corresponding feedback gains via established linear algebra techniques. This approach naturally extends to coupled multi-input/multi-output robotic systems and integrates cleanly with state estimation (observers) when full state measurement is unavailable, though its validity is inherently tied to the accuracy and operating range of the underlying linear(ized) system model.

### Related Topics

- Classical feedback control and PID tuning
- Linearization of nonlinear robot dynamics about an operating point
- Luenberger observers and Kalman filtering for state estimation
- Linear Quadratic Regulator (LQR) as an optimal alternative to direct pole placement
- Controllability and observability analysis
- Computed-torque control (nonlinear feedback linearization approach)
- Gain scheduling for extending linear design across operating ranges