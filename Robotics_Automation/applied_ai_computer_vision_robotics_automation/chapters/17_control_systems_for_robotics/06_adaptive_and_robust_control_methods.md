## Adaptive and Robust Control Methods


### Overview

Adaptive and robust control address the common practical challenge that a robot's dynamic model — used by model-based control schemes such as computed-torque control, LQR, or MPC — is never perfectly known: inertial parameters carry identification error, payloads change unpredictably, and friction/actuator characteristics drift over time or operating conditions. Robust control designs a single fixed controller guaranteed to perform acceptably across a bounded range of model uncertainty; adaptive control instead adjusts controller parameters online, in real time, as uncertainty is progressively resolved through observed system behavior. These represent two distinct philosophies for handling the same underlying problem of model uncertainty.

### The Model Uncertainty Problem

**Key Points**

- Model-based control (computed-torque, LQR, MPC) relies on dynamic model parameters ($M(q)$, $C(q,\dot{q})$, $G(q)$, friction coefficients, actuator characteristics) obtained via system identification, CAD estimates, or manufacturer specifications — all of which carry inherent uncertainty or may not remain valid throughout operation
- **Sources of uncertainty**: unmodeled or imperfectly-identified inertial parameters, unknown or time-varying payload mass, friction parameter drift (temperature, wear), unmodeled joint/transmission compliance, and external disturbances (unexpected contact forces, wind for aerial robots)
- A controller designed assuming perfectly accurate model parameters can experience degraded tracking performance, increased error, or in severe cases instability when the true system deviates sufficiently from the assumed model — motivating both adaptive and robust control as complementary mitigation strategies

### Robust Control

**Key Points**

- Robust control designs a **single, fixed** controller (gains determined entirely at design time, not adjusted online) that is mathematically guaranteed to maintain stability and acceptable performance across an entire specified *set* of possible model uncertainties, known in advance as bounds rather than exact values
- **Key design philosophy**: rather than designing for a single nominal model, the designer explicitly characterizes the range of plausible model variation (e.g., "payload mass between 0 and 5 kg," "friction coefficient known to within ±20%") and solves for a controller performing acceptably across the *entire* specified uncertainty set — a worst-case design philosophy
- **$H_\infty$ control**: a prominent robust control framework, minimizing the worst-case gain (in a specific mathematical norm sense) from disturbance/uncertainty inputs to performance-relevant outputs, providing formally guaranteed robustness margins that (as noted when discussing LQG) are not automatically available from combining separately-optimal estimation and control components
- **Sliding mode control**: a robust nonlinear control technique that drives the system state onto a designed "sliding surface" (a manifold in state space where desired error dynamics hold) and maintains it there despite bounded model uncertainty/disturbances, using a discontinuous (high-frequency switching) control law; provides strong theoretical robustness guarantees but can induce **chattering** (rapid, high-frequency control switching) that stresses actuators and excites unmodeled high-frequency dynamics in practice, generally requiring smoothing/boundary-layer modifications for physical implementation

### Adaptive Control

**Key Points**

- Adaptive control adjusts controller parameters (or estimated model parameters used within a model-based control law) **online, in real time**, based on observed tracking error or system response, progressively improving performance as uncertain parameters are estimated more accurately through operation — rather than committing to a fixed, worst-case-robust design from the outset
- **Key distinction from robust control**: adaptive control does not require the uncertainty bounds to be known precisely in advance in the same worst-case sense; instead, it relies on an online adaptation law (typically derived to guarantee stability via Lyapunov-based analysis) that converges parameter estimates (or directly adjusts control gains) toward values producing good tracking performance as data accumulates during operation

#### Model Reference Adaptive Control (MRAC)

- **Key Points**: defines a **reference model** representing the desired closed-loop behavior, and adapts controller parameters online to drive the actual closed-loop system's response to match the reference model's response, using an adaptation law (commonly derived via Lyapunov stability analysis, e.g., the MIT rule or Lyapunov-based adaptation) that adjusts parameters in the direction reducing the error between actual and reference-model behavior

#### Adaptive Computed-Torque Control

- **Key Points**: extends the computed-torque control architecture (which requires accurate $M(q)$, $C(q,\dot{q})$, $G(q)$ for effective feedforward compensation) by replacing fixed, assumed-accurate dynamic parameters with online-estimated parameters, updated via an adaptation law exploiting the linear-in-parameters structure of manipulator dynamics (the same structural property underlying offline system identification, but here applied online during actual task execution rather than in a dedicated identification experiment)
- This is a natural extension connecting directly to the linear-in-parameters regressor formulation used in offline system identification — adaptive control effectively performs a form of continuous, real-time parameter estimation integrated directly into the control loop, rather than treating identification and control as separate sequential stages

### Robust vs. Adaptive Control Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 280">
\<style\>
.hdr { fill: #4a6fa5; }
.hdrtxt { font-family: sans-serif; font-size: 13px; fill: white; font-weight: bold; }
.cell { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1; }
.celltxt { font-family: sans-serif; font-size: 11px; fill: #222; }
\</style\>
<rect class="hdr" x="20" y="10" width="220" height="35" />
<text class="hdrtxt" x="130" y="32" text-anchor="middle">Property</text>
<rect class="hdr" x="240" y="10" width="260" height="35" />
<text class="hdrtxt" x="370" y="32" text-anchor="middle">Robust Control</text>
<rect class="hdr" x="500" y="10" width="260" height="35" />
<text class="hdrtxt" x="630" y="32" text-anchor="middle">Adaptive Control</text>
<rect class="cell" x="20" y="45" width="220" height="40" />
<text class="celltxt" x="30" y="70">Parameter adjustment</text>
<rect class="cell" x="240" y="45" width="260" height="40" />
<text class="celltxt" x="250" y="70">Fixed at design time</text>
<rect class="cell" x="500" y="45" width="260" height="40" />
<text class="celltxt" x="510" y="70">Online, real-time</text>
<rect class="cell" x="20" y="85" width="220" height="40" />
<text class="celltxt" x="30" y="110">Uncertainty handling</text>
<rect class="cell" x="240" y="85" width="260" height="40" />
<text class="celltxt" x="250" y="110">Worst-case bounded set</text>
<rect class="cell" x="500" y="85" width="260" height="40" />
<text class="celltxt" x="510" y="110">Estimated as encountered</text>
<rect class="cell" x="20" y="125" width="220" height="40" />
<text class="celltxt" x="30" y="150">Performance vs uncertainty</text>
<rect class="cell" x="240" y="125" width="260" height="40" />
<text class="celltxt" x="250" y="150">Conservative but guaranteed</text>
<rect class="cell" x="500" y="125" width="260" height="40" />
<text class="celltxt" x="510" y="150">Improves as adaptation converges</text>
<rect class="cell" x="20" y="165" width="220" height="40" />
<text class="celltxt" x="30" y="190">Transient behavior</text>
<rect class="cell" x="240" y="165" width="260" height="40" />
<text class="celltxt" x="250" y="190">Consistent from start</text>
<rect class="cell" x="500" y="165" width="260" height="40" />
<text class="celltxt" x="510" y="190">May be poor before convergence</text>
<rect class="cell" x="20" y="205" width="220" height="40" />
<text class="celltxt" x="30" y="230">Implementation complexity</text>
<rect class="cell" x="240" y="205" width="260" height="40" />
<text class="celltxt" x="250" y="230">Complex design, simple runtime</text>
<rect class="cell" x="500" y="205" width="260" height="40" />
<text class="celltxt" x="510" y="230">Simpler design, online computation</text>
</svg>

### Adaptive Control Loop Structure

```mermaid
flowchart TD
    A[Measure state/tracking error] --> B[Compute control action using current parameter estimates]
    B --> C[Apply control to system]
    C --> D[Observe resulting tracking error/response]
    D --> E[Adaptation law: update parameter estimates based on error]
    E --> F{Lyapunov stability condition maintained?}
    F -->|Yes| G[Parameter estimates converge toward improving performance]
    F -->|No: adaptation law violated design assumptions| H[Potential instability - requires re-examination of adaptation law design]
    G --> A
```

### Stability Analysis Approach

**Key Points**

- Both sliding mode control and MRAC-style adaptive control are typically designed and verified using **Lyapunov stability theory**: a candidate Lyapunov function (an energy-like scalar function of the system's error/parameter-estimate states) is constructed, and the adaptation law or discontinuous control law is derived specifically to guarantee this function's time-derivative remains negative (or negative semi-definite), formally establishing stability of the closed-loop error dynamics
- This Lyapunov-based design approach is a distinguishing methodological feature separating adaptive/robust nonlinear control from the linear-algebra-based design tools (Riccati equations, pole placement, transfer function loop-shaping) used in LQR/LQG and classical/state-space control

### Practical Considerations

- **Adaptation transients**: [Inference] adaptive control's real-time parameter convergence means transient performance immediately after a significant, unanticipated change (e.g., sudden large payload change) may be temporarily degraded until adaptation converges, a tradeoff against robust control's consistent (if more conservative) performance from the very first instant of encountering uncertainty — the practical significance of this transient depends on the application's tolerance for brief performance degradation
- **Persistent excitation requirement**: adaptive parameter estimates are only guaranteed to converge to their *true* values (as opposed to merely producing acceptable closed-loop tracking performance despite inaccurate estimates) if the reference trajectory provides sufficient "persistent excitation" — a technical condition related to, but distinct from, the exciting trajectory requirement discussed in offline system identification; without it, adaptive control can still achieve good tracking while individual parameter estimates remain inaccurate or drift
- **Combining approaches**: robust and adaptive techniques are not mutually exclusive — **robust adaptive control** formulations combine bounded robustness guarantees against certain classes of disturbance with online adaptation for slowly-varying or structured parametric uncertainty, addressing limitations of either pure approach used alone
- **Chattering mitigation in sliding mode control**: practical sliding mode implementations commonly replace the ideal discontinuous switching term with a smoothed approximation (e.g., a saturation function within a thin "boundary layer" around the sliding surface), trading a small amount of theoretical robustness/tracking accuracy for substantially reduced actuator stress and high-frequency excitation

### Example

For a robotic arm handling variable, initially-unknown payloads across a series of pick-and-place cycles:

1. An adaptive computed-torque controller is implemented, treating the unknown payload's mass and center-of-mass contribution to the gravity term $G(q)$ as online-adapted parameters rather than fixed values
2. Upon first grasping a new, unknown payload, initial tracking performance may show brief transient error as the adaptation law begins updating the payload parameter estimate based on observed tracking error
3. Within a short adaptation period (dependent on the adaptation gain and the motion's persistent excitation), the estimated payload parameters converge sufficiently for the feedforward gravity compensation to closely match the true loaded system, restoring accurate tracking performance for the remainder of that pick-and-place cycle — without requiring the payload mass to be manually specified or separately measured beforehand

### Conclusion

Adaptive and robust control provide complementary strategies for managing model uncertainty in robotic systems beyond what fixed-model-based schemes (computed-torque, LQR, standard MPC) can offer: robust control guarantees consistent, conservative performance across a pre-specified uncertainty bound via a fixed controller, while adaptive control improves performance over time by estimating uncertain parameters online, at the cost of transient performance during initial adaptation. The choice between them — or their combination in robust adaptive formulations — depends on whether uncertainty bounds are well-characterized in advance, whether brief adaptation transients are operationally acceptable, and the practical implementation complexity each approach demands.

### Related Topics

- System identification for robotic systems (offline parameter estimation counterpart)
- Computed-torque control and model-based feedforward compensation
- Optimal control: LQR and LQG (guaranteed margins context)
- Lyapunov stability theory
- Sliding mode control and chattering mitigation
- Model predictive control (constraint-aware alternative under uncertainty)
- Robust adaptive control formulations