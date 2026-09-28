## Nonlinear Control Methods


### Definition and Scope

Nonlinear control methods design controllers directly for systems whose dynamics $\dot{x} = f(x, u)$ cannot be adequately approximated by a single linearization, either because the operating range is too wide, the nonlinearities are structurally essential to the desired behavior (e.g., large-angle rotational dynamics, contact/friction), or global (not just local) stability guarantees are required. These methods trade the mature, well-established analytical machinery of linear control (transfer functions, eigenvalue placement) for techniques—Lyapunov theory, feedback linearization, sliding surfaces—that handle nonlinearity directly rather than through repeated local approximation.

**Key Points**

- Nonlinear control is necessary when linearization is invalid across the required operating envelope, when nonlinear effects are central to the task (e.g., underactuation, large-angle attitude control), or when global (not just local) stability must be guaranteed
- Lyapunov stability theory is the foundational analytical tool underlying almost all nonlinear control design and stability proof techniques
- Different nonlinear methods make different structural assumptions about the system (matched uncertainty, feedback-linearizability, passivity), so method selection is driven by which assumptions the specific plant satisfies

---

### 1. Lyapunov Stability Theory

#### 1.1 Core Concept

Lyapunov's direct (second) method proves stability without solving the system's differential equations explicitly, by constructing a scalar "energy-like" function $V(x)$ that is positive definite ($V(x) > 0$ for $x \neq 0$, $V(0) = 0$) and showing its time derivative along system trajectories is negative (semi-)definite:

$$\dot{V}(x) = \frac{\partial V}{\partial x}f(x, u) \leq 0$$

If $\dot{V}(x) < 0$ for all $x \neq 0$ (strict negative definiteness), the equilibrium is asymptotically stable; if only $\dot{V}(x) \leq 0$, the equilibrium is stable (but not necessarily asymptotically), requiring further analysis (e.g., LaSalle's invariance principle) to establish asymptotic convergence.

#### 1.2 Control Lyapunov Functions (CLFs)

Extends Lyapunov analysis from stability *verification* to controller *design*: given a candidate $V(x)$, a Control Lyapunov Function is one for which there exists a control input $u$ at every state making $\dot{V}(x) < 0$. If a valid CLF can be found for a system, a stabilizing control law can often be derived directly from it (e.g., via Sontag's formula or CLF-based quadratic programs), making CLF construction itself the central design challenge — unlike linear control, where stabilizability is checked via straightforward algebraic controllability tests.

#### 1.3 Role in Nonlinear Control Design

Lyapunov theory does not by itself prescribe a specific controller; it provides the certifying framework used to prove stability for controllers designed via other methods below (feedback linearization, sliding mode, backstepping), and it directly motivates certain design techniques (Lyapunov redesign, CLF-QP methods) where the controller is constructed explicitly to satisfy a chosen Lyapunov decrease condition.

---

### 2. Feedback Linearization

#### 2.1 Core Concept

Feedback linearization algebraically cancels a system's nonlinearities through a nonlinear coordinate and/or input transformation, converting the nonlinear dynamics into an exactly linear system in new coordinates, to which standard linear control design (pole placement, LQR) can then be applied directly — in contrast to Jacobian linearization, which produces only a local approximation valid near a single operating point.

#### 2.2 Input-Output (Feedback) Linearization

For a system affine in control input, $\dot{x} = f(x) + g(x)u$, with output $y = h(x)$, differentiating the output repeatedly until the input $u$ appears explicitly yields a control law of the form:

$$u = \frac{1}{L_g L_f^{r-1} h(x)}\left(-L_f^r h(x) + v\right)$$

where $L_f h$ denotes the Lie derivative of $h$ along $f$, $r$ is the system's relative degree (the number of differentiations required before $u$ appears), and $v$ is a new, auxiliary linear control input designed via standard linear methods (e.g., $v = -Kz$ for pole placement in the transformed linear coordinates $z$).

#### 2.3 Zero Dynamics and Internal Stability

When the system's relative degree $r$ is less than its full state dimension $n$, feedback linearization only linearizes and controls the "external" (input-output) dynamics; the remaining $n - r$ "internal" states evolve according to the system's zero dynamics, which are not directly controlled by the feedback-linearizing input and must be separately verified as stable (a system whose zero dynamics are asymptotically stable is termed "minimum phase," directly analogous to the classical linear control concept). Unstable zero dynamics ("non-minimum phase" behavior) is a fundamental obstruction to naive feedback linearization and requires alternative approaches.

**Key Points**

- Feedback linearization achieves exact (not approximate) linearization over the full operating range where the transformation is valid, unlike Jacobian linearization's local validity
- It requires an accurate dynamic model — the cancellation is only exact if $f(x)$ and $g(x)$ are known precisely, making feedback linearization comparatively sensitive to model uncertainty relative to robust methods like sliding mode control
- Unstable internal (zero) dynamics is a structural limitation that feedback linearization alone cannot resolve

**Example**

A robotic manipulator's joint-space dynamics, $M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = \tau$, are fully feedback-linearizable via the "computed torque" control law $\tau = M(q)v + C(q,\dot{q})\dot{q} + G(q)$, where $v$ is a new auxiliary input. Substituting this control law into the dynamics yields exactly $\ddot{q} = v$ — a fully linear, decoupled double-integrator system in joint space — to which simple linear (e.g., PD) control on $v$ can be applied for each joint independently, despite the original dynamics being highly nonlinear (configuration-dependent inertia, Coriolis/centrifugal coupling, gravity). This computed-torque approach is the standard feedback-linearization technique in robotic manipulator control, contingent on sufficiently accurate knowledge of $M(q)$, $C(q,\dot{q})$, and $G(q)$.

---

### 3. Sliding Mode Control (SMC)

#### 3.1 Core Concept

Sliding mode control defines a "sliding surface" $s(x) = 0$ in state space — typically a linear combination of tracking error and its derivatives — chosen such that the system's dynamics restricted to this surface exhibit desired stable behavior (e.g., exponential error decay). The control law is designed with a discontinuous (switching) component that drives the state toward the sliding surface from any initial condition and, once on it, keeps the state confined to it ("sliding") despite bounded model uncertainty or disturbances.

$$u = u_{eq} + u_{sw}, \qquad u_{sw} = -\eta \, \text{sign}(s(x))$$

where $u_{eq}$ is the "equivalent control" that would maintain exact sliding under nominal (disturbance-free) dynamics, and $u_{sw}$ is a discontinuous switching term with gain $\eta$ sized to dominate the worst-case bounded uncertainty/disturbance, guaranteeing convergence to the sliding surface (the "reaching phase") and robust invariance once on it.

#### 3.2 Robustness Property

SMC's defining advantage is robustness to matched uncertainty (disturbances or model errors entering through the same channel as the control input): as long as the switching gain $\eta$ exceeds the bound on this matched uncertainty, the closed-loop system's behavior on the sliding surface is theoretically *independent* of that uncertainty — a substantially stronger robustness guarantee than typical linear robust control margins, since it holds for the full nonlinear system rather than only near a linearization point.

#### 3.3 Chattering

The discontinuous switching term, when implemented on real (non-ideal, finite-bandwidth) actuators, produces high-frequency oscillation ("chattering") around the sliding surface due to unavoidable implementation delays and imperfect switching — potentially exciting unmodeled high-frequency dynamics or causing excessive actuator wear. Standard mitigations include:

- **Boundary Layer Method:** Replaces the discontinuous $\text{sign}(s)$ function with a continuous approximation (e.g., saturation function) within a thin boundary layer around the sliding surface, trading exact robustness within the layer for chattering reduction.
- **Higher-Order Sliding Mode Control:** Designs the discontinuity to act on a higher time-derivative of $s$ rather than $s$ directly, achieving similar robustness with a smoother effective control signal at the actual actuator.

---

### 4. Backstepping

#### 4.1 Core Concept

A recursive Lyapunov-based design technique for systems in strict-feedback (cascaded) form, where the design proceeds "backward" through a chain of subsystems: starting from the innermost subsystem, a stabilizing "virtual control" is designed for it treating the next state as if it were the actual control input; this virtual control then becomes the target for the next subsystem out, and the process recurses outward until reaching the true control input, with a composite Lyapunov function constructed incrementally at each step to certify overall closed-loop stability.

#### 4.2 Applicability

Particularly well suited to underactuated and cascaded robotic systems (e.g., certain underactuated manipulators, some vehicle/aerial platform configurations) where the system naturally decomposes into a chain of coupled subsystems, providing a systematic constructive design procedure (with an explicit accompanying Lyapunov stability proof) rather than requiring an independently-verified stability analysis after the fact, as is sometimes needed with other design methods.

---

### 5. Comparative Analysis

| Method | Core Mechanism | Key Strength | Key Limitation |
| --- | --- | --- | --- |
| Lyapunov-based design (general) | Energy-function decrease condition | Foundational stability certification framework | Finding a suitable $V(x)$ can be difficult for complex systems |
| Feedback linearization | Algebraic cancellation of nonlinearity | Exact (not approximate) global linearization | Requires accurate model; unstable zero dynamics is a hard limitation |
| Sliding mode control | Discontinuous control to a designed sliding surface | Strong robustness to matched uncertainty | Chattering from discontinuous switching in real actuators |
| Backstepping | Recursive virtual-control design through cascaded subsystems | Systematic, constructive, built-in stability proof | Best suited to naturally cascaded/strict-feedback system structures |

---

### 6. Nonlinear Control Design Approaches Diagram

```mermaid
flowchart TD
    A[Nonlinear System: x_dot = f(x,u)] --> B{Design Approach}
    B -->|Cancel Nonlinearity| C[Feedback Linearization]
    B -->|Robust Switching Surface| D[Sliding Mode Control]
    B -->|Cascaded Structure| E[Backstepping]
    C --> F[Linear Auxiliary System]
    F --> G[Apply Linear Control: Pole Placement/LQR]
    D --> H[Design Sliding Surface s(x)=0]
    H --> I[Discontinuous Control Drives State to Surface]
    E --> J[Design Virtual Control for Innermost Subsystem]
    J --> K[Recurse Outward, Build Composite Lyapunov Function]
    G --> L[Stability Certified via Lyapunov Analysis]
    I --> L
    K --> L
```

---

### 7. Sliding Mode Reaching and Chattering Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>Sliding Mode Control: Reaching Phase and Chattering (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Sliding Mode: Reaching Phase and Chattering (svg_diagram)</text>
<line x1="350" y1="60" x2="350" y2="260" stroke="#1f6f9f" stroke-width="2" />
<text x="400" y="70" font-size="12" font-family="sans-serif" fill="#1f6f9f">sliding surface s(x)=0</text>
<path d="M100,90 Q200,120 280,160 Q320,180 340,190" fill="none" stroke="#d9534f" stroke-width="2" />
<circle cx="100" cy="90" r="4" fill="#d9534f" />
<text x="100" y="75" font-size="11" font-family="sans-serif">initial state</text>
<text x="180" y="140" font-size="11" font-family="sans-serif" fill="#d9534f">reaching phase</text>
<path d="M350,190 L360,195 L350,200 L360,205 L350,210 L360,215 L350,220 L358,224" fill="none" stroke="#f0ad4e" stroke-width="2" />
<text x="420" y="215" font-size="11" font-family="sans-serif" fill="#f0ad4e">chattering along surface</text>
<rect x="345" y="185" width="10" height="45" fill="#dceefb" opacity="0.5" />
<text x="450" y="245" font-size="11" font-family="sans-serif">boundary layer (chattering reduction)</text>
</svg>

---

### 8. Selection Guidance

- **Feedback linearization** is preferred when an accurate dynamic model is available and the system is (or can be rendered) minimum-phase — the computed-torque method for robotic manipulators is the paradigmatic successful application.
- **Sliding mode control** is preferred when model uncertainty or external disturbances are significant and bounded, and some chattering (or the engineering cost of mitigating it) is acceptable — common in robust robotic joint control and underwater/aerial vehicle control under significant environmental disturbance.
- **Backstepping** is preferred for systems with a natural cascaded/strict-feedback structure, particularly underactuated systems, where its recursive construction directly exploits that structure and yields an explicit accompanying stability proof.
- **Combined approaches** are common in practice (e.g., backstepping combined with sliding-mode robustness at the final design step, or feedback linearization combined with a robust outer-loop controller to handle residual model uncertainty after the nominal cancellation).

**Conclusion**

Nonlinear control methods address the fundamental limitation of linear control techniques — local validity near a single operating point — through approaches that handle nonlinearity directly: Lyapunov theory provides the foundational stability-certification framework underlying the field, feedback linearization achieves exact (model-dependent) linearization through algebraic cancellation, sliding mode control trades a chattering implementation cost for strong robustness to matched uncertainty, and backstepping provides a systematic recursive design procedure with a built-in stability proof for cascaded system structures. Method selection is fundamentally governed by which structural assumption a given nonlinear plant satisfies and which trade-off (model accuracy dependence, implementation smoothness, applicable system structure) is most acceptable for the specific robotic application.

**Related Topics**

- Computed-torque control for robotic manipulator dynamics
- Higher-order sliding mode control and chattering-free implementations
- Adaptive control for systems with unknown or time-varying parameters
- Passivity-based control and energy-shaping methods for robotic systems
- Underactuated system control and partial feedback linearization
- LaSalle's invariance principle for stability analysis with non-strict Lyapunov functions
- Barrier functions and safety-critical nonlinear control (CLF-CBF-QP methods)
- Model uncertainty and robust nonlinear control design trade-offs