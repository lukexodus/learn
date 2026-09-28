## Sliding Mode Control

### Overview

Sliding Mode Control (SMC) is a nonlinear, variable-structure control technique that drives and constrains a system's state trajectory onto a designer-chosen surface in the state space — the **sliding surface** — and maintains it there via high-frequency switching feedback, producing closed-loop dynamics that are, ideally, completely insensitive to a specific class of model uncertainty and matched disturbances. Where feedback linearization achieves robustness only if the model is known accurately (see Feedback Linearization), and $H_\infty$/$\mu$-synthesis achieve robustness through careful norm-bounded design (see H-infinity Control Fundamentals, Mu-Synthesis and Structured Singular Value), SMC achieves a distinct and very strong form of robustness — exact invariance to matched uncertainty, once sliding is established — through deliberately discontinuous, high-gain switching control, at the practical cost of high-frequency **chattering** that must be managed in any real implementation.

### The Sliding Surface

Consider a system in canonical (companion) form (achievable via feedback linearization-style coordinate transformation for many robotic systems, see Feedback Linearization):

$$x^{(n)} = f(x) + b(x) u + d(t)$$

where $f(x)$ and $b(x)$ are (possibly uncertain) known nominal functions, and $d(t)$ represents matched disturbance/uncertainty (uncertainty entering through the same channel as the control input — the significance of this "matching condition" is developed below). Define the tracking error $e = x - x_d$ and a **sliding surface** $s(e) = 0$, typically a linear combination of the error and its derivatives:

$$s(e) = \left(\frac{d}{dt} + \lambda\right)^{n-1} e, \qquad \lambda > 0$$

For example, for a second-order system ($n=2$): $s = \dot e + \lambda e$. On this surface, $s=0$ implies $\dot e = -\lambda e$, a stable first-order error decay with time constant $1/\lambda$ — **the sliding surface is chosen specifically so that once the state is constrained to it, the resulting reduced-order dynamics are exactly the desired stable error behavior**, independent of the plant's original (possibly uncertain) dynamics.

```mermaid
flowchart TD
    A[Define tracking error e = x - x_d] --> B[Choose sliding surface s e = d/dt + lambda ^n-1 e]
    B --> C[On surface s=0: reduced dynamics are stable, e decays with time constant 1/lambda]
    C --> D[Design control u to force and hold trajectory on s = 0]
```

### Two-Phase Behavior: Reaching Phase and Sliding Phase

SMC operation divides into two distinct phases:

1. **Reaching phase**: starting from an arbitrary initial condition (generally $s \ne 0$), the control law drives $s$ toward zero in finite time.
2. **Sliding phase**: once $s=0$ is reached, the control law maintains $s \equiv 0$ despite disturbances and uncertainty, and the state evolves exactly according to the reduced-order dynamics designed into the sliding surface.

```mermaid
flowchart LR
    A[Arbitrary initial state, s not 0] -->|Reaching phase: finite-time convergence| B[State reaches sliding surface s=0]
    B -->|Sliding phase: switching control maintains s=0| C[State slides along surface toward origin, per designed reduced dynamics]
```

### The Reaching Condition and Control Law Design

To guarantee the reaching phase occurs in finite time and sliding is maintained, the control law must satisfy the **reaching condition**, most commonly stated via the $\eta$-reachability condition:

$$s\dot s \le -\eta |s|, \qquad \eta > 0$$

This condition, combined with the candidate Lyapunov function $V = \frac{1}{2}s^2$, gives $\dot V \le -\eta |s| = -\eta\sqrt{2V}$, which integrates to show $s$ reaches exactly zero in **finite time** $t_r \le |s(0)|/\eta$ — a stronger guarantee than the asymptotic (infinite-time) convergence typical of linear and most Lyapunov-based nonlinear designs.

For the canonical-form system above, the standard SMC law achieving this condition is:

$$u = \frac{1}{b(x)}\Big(-\hat f(x) + \ddot x_d - \lambda \dot e - K\,\text{sgn}(s)\Big)$$

where $\hat f(x)$ is the nominal (best available) model of $f(x)$, and the **switching term** $-K\,\text{sgn}(s)$ (with gain $K$ sized to exceed the worst-case bound on the model mismatch and disturbance, $K > |f(x) - \hat f(x)| + |d(t)|_{max} + \eta$) is what actually drives $s$ toward zero and, critically, **rejects any matched uncertainty exactly**, once $K$ is large enough — this is the source of SMC's celebrated robustness property.

### Lyapunov Proof Sketch

Using $V = \frac{1}{2}s^2$ as a Lyapunov function candidate:

$$\dot V = s\dot s = s\Big(f(x) + b(x)u + d(t) - \ddot x_d + \lambda \dot e\Big)$$

Substituting the control law and letting $\Delta f = f(x) - \hat f(x)$ denote the model mismatch:

$$\dot V = s\big(\Delta f + d(t) - K\,\text{sgn}(s)\big) \le |s|\big(|\Delta f| + |d(t)|\big) - K|s| \le -\eta|s|$$

provided $K \ge |\Delta f|_{max} + |d(t)|_{max} + \eta$. This confirms both finite-time reaching and — since the same inequality holds regardless of the *specific* values of $\Delta f$ and $d(t)$, only their bounds — **exact rejection of any matched disturbance/uncertainty within the assumed bound**, once on the sliding surface. This is a stronger robustness statement than typical $H_\infty$ guarantees (which bound worst-case *gain*, not eliminate the disturbance's effect entirely): SMC's sliding-phase dynamics are, in the idealized (infinite switching frequency) analysis, **completely independent** of the matched uncertainty's magnitude, so long as it stays within the bound used to size $K$.

### The Matching Condition

SMC's strong invariance property applies specifically to **matched uncertainty** — disturbances or model mismatch entering through the same input channel as the control ($d(t)$ appearing additively alongside $u$ in the same equation, as in $x^{(n)} = f(x)+b(x)u+d(t)$ above). **Unmatched uncertainty** — disturbances entering through a different channel, affecting states not directly reachable through the control input in one differentiation step — is *not* rejected by the switching term and can still degrade tracking performance, even during ideal sliding. Verifying whether a given robotic system's actual disturbance sources (see Sources of Model Uncertainty) are matched or unmatched is an essential and sometimes overlooked step before claiming SMC provides "complete" robustness for a specific application; unmatched components require complementary techniques (e.g., a Lyapunov redesign accounting explicitly for the unmatched term, or accepting a bounded rather than exact rejection).

### Chattering and Its Mitigation

The discontinuous $\text{sgn}(s)$ switching term, while theoretically producing exact invariance, causes **chattering** in any real implementation: due to finite actuator bandwidth, sampling delay, and unmodeled fast dynamics, the control signal switches at high (but finite) frequency rather than the idealized infinite frequency assumed in the theoretical analysis, producing high-frequency oscillation in the control signal and (to a lesser extent, filtered through the plant dynamics) in the state trajectory itself. Chattering can excite unmodeled high-frequency dynamics (see Common Nonlinearities in Robotic Actuators — actuator bandwidth limits, structural resonances), cause excessive mechanical wear, and increase power consumption — making it the primary practical obstacle to SMC deployment on real hardware.

**Standard chattering mitigation techniques**:

- **Boundary layer method**: replace the discontinuous $\text{sgn}(s)$ with a continuous approximation within a thin boundary layer around the sliding surface, e.g., a saturation function $\text{sat}(s/\phi)$ with boundary layer thickness $\phi > 0$:

$$\text{sat}(s/\phi) = \begin{cases} \text{sgn}(s) & |s| > \phi \\ s/\phi & |s| \le \phi \end{cases}$$

This trades exact invariance for a smoother control signal, achieving a **bounded** (rather than zero) steady-state tracking error proportional to $\phi$ — a direct, tunable trade-off between chattering severity and tracking precision.

- **Higher-order sliding mode control**: rather than switching directly on $s$, higher-order SMC (e.g., the **super-twisting algorithm**) drives $s$ and $\dot s$ both to zero using a continuous control law whose *derivative* (not the control itself) is discontinuous, achieving similar robustness properties with a continuous (chatter-free, or substantially reduced) control signal — this is now the standard approach in modern SMC-based robotic implementations where actuator smoothness is important.
- **Observer-based disturbance estimation**: replacing the high-gain switching term with an estimated disturbance compensation (e.g., via a disturbance observer or extended state observer) that only needs to counteract the *actual* disturbance rather than switch at high gain against its worst-case bound — reducing the switching gain requirement and thus chattering severity, at some cost to the strict robustness guarantee.

```mermaid
flowchart TD
    A[Ideal SMC: sgn s switching] --> B[Chattering from finite switching frequency, delay, unmodeled dynamics]
    B --> C{Mitigation approach}
    C --> D[Boundary layer: sat s/phi, bounded tracking error]
    C --> E[Higher-order SMC: super-twisting, continuous control]
    C --> F[Disturbance observer: estimate and cancel, lower gain needed]
```

### Worked Example: Robot Joint with Uncertain Friction

For the single-joint model $J\ddot\theta + b(\dot\theta) + mgl\sin\theta = \tau$, where $b(\dot\theta)$ (friction, see Common Nonlinearities in Robotic Actuators) is only approximately known, define $e = \theta - \theta_d$, $s = \dot e + \lambda e$. The SMC law:

$$\tau = \hat J\big(\ddot\theta_d - \lambda\dot e\big) + \hat{mgl}\sin\theta - K\,\text{sgn}(s)$$

with $\hat J$, $\hat{mgl}$ the nominal (estimated) inertia and gravity-torque parameters. The friction term $b(\dot\theta)$ is *not* explicitly cancelled — it is treated as a matched disturbance (it enters through the same $\tau$ channel), and provided $K$ is chosen larger than the worst-case friction magnitude (plus any inertia/gravity estimation error), the switching term exactly compensates for it during sliding, without requiring an accurate friction model at all — a direct and practically significant advantage over the exact-cancellation approach of feedback linearization/computed-torque control, which would require an accurate $b(\dot\theta)$ model to cancel the friction term explicitly. This is a central reason SMC is frequently favored specifically for friction-affected robotic joints, where accurate friction modeling (Stribeck curves, stiction) is difficult, but a conservative bound on friction magnitude is comparatively easy to establish.

### Comparison: SMC vs. Feedback Linearization vs. $H_\infty$/$\mu$

| Aspect | Feedback Linearization | $H_\infty$/$\mu$-Synthesis | Sliding Mode Control |
| --- | --- | --- | --- |
| Robustness mechanism | None inherent (exact model cancellation) | Guaranteed worst-case gain bound | Exact rejection of matched uncertainty (ideal case) |
| Requires accurate model | Yes, for exact cancellation | Nominal model + norm-bounded uncertainty | Only a bound on uncertainty magnitude, not its exact value |
| Control signal character | Smooth (continuous) | Smooth (continuous, linear) | Discontinuous (chattering) or near-continuous (higher-order SMC) |
| Design complexity | Moderate (Lie derivatives, relative degree) | High (Riccati/LMI or DK-iteration) | Moderate (sliding surface + reaching law) |
| Sensitive to unmatched uncertainty | Yes (any mismatch degrades performance) | Depends on uncertainty structure and weight accuracy | Yes (unmatched component not rejected) |
| Typical robotic role | Nominal rigid-body cancellation (computed torque) | Certified robustness under known uncertainty bounds | Robust joint/trajectory tracking under friction, unmodeled disturbance |

### Diagram: Sliding Surface and Reaching/Sliding Phases in Phase Plane (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">Sliding Mode Phase Plane Trajectory (svg_diagram)</text>
<line x1="60" y1="330" x2="640" y2="330" stroke="#999" stroke-width="1" />
<line x1="350" y1="60" x2="350" y2="330" stroke="#999" stroke-width="1" />
<text x="645" y="335" font-size="11">e</text>
<text x="358" y="70" font-size="11">edot</text>
<line x1="150" y1="330" x2="550" y2="60" stroke="#2f9e44" stroke-width="2.5" />
<text x="500" y="90" font-size="11" fill="#2f9e44" font-weight="bold">Sliding surface s = edot + lambda e = 0</text>
<path d="M 580 100 Q 500 180 460 210 Q 430 240 420 250" fill="none" stroke="#c92a2a" stroke-width="2.5" marker-end="url(#arrow7)" />
<text x="500" y="150" font-size="10" fill="#c92a2a">Reaching phase</text>
<path d="M 420 250 Q 350 290 300 300 Q 250 310 200 315" fill="none" stroke="#3b5bdb" stroke-width="2.5" marker-end="url(#arrow7)" />
<text x="280" y="280" font-size="10" fill="#3b5bdb">Sliding phase (along surface to origin)</text>
<circle cx="350" cy="330" r="5" fill="#000" />
<text x="360" y="345" font-size="10">origin (e=0, edot=0)</text>
</svg>

### Application to Robotics and Automation

- **Robust manipulator joint control under friction and payload uncertainty**: SMC is a standard technique for robot arm trajectory tracking where friction (Coulomb, Stribeck) and payload mass are significant, imprecisely-known matched disturbances — avoiding the need for the accurate friction/mass models that computed-torque control would otherwise require.
- **Underwater and aerial vehicle control**: SMC is widely applied to underwater robots (ROVs/AUVs, where hydrodynamic drag and added mass are difficult to model precisely) and to quadrotor/UAV attitude control, both domains characterized by significant, bounded-but-imprecisely-known disturbance forces well-suited to the matched-uncertainty robustness SMC provides.
- **Electric motor and power electronics control**: SMC (often in higher-order/super-twisting form to manage switching losses and chattering) is standard in variable-frequency drive and brushless DC motor current control, domains where discontinuous switching is already a natural part of the actuator (power electronic switches) rather than an added complication.
- **Legged robot ground-contact and force control**: SMC's robustness to matched disturbance is attractive for foot-contact force control, where ground stiffness and friction (both matched, entering through the same actuation channel) are highly variable across terrain, though higher-order SMC variants are typically preferred to avoid chattering-induced actuator stress in these mechanically demanding applications.

### Key Points

- SMC drives the state onto a designer-chosen sliding surface and maintains it there via discontinuous switching control, achieving finite-time reaching and, ideally, exact rejection of matched uncertainty during sliding.
- The reaching condition $s\dot s \le -\eta|s|$ with a Lyapunov analysis using $V = \frac12 s^2$ gives both a finite-time convergence guarantee and the switching-gain sizing condition for robustness.
- Robustness applies specifically to matched uncertainty (entering through the same channel as control input); unmatched uncertainty is not rejected and requires complementary handling.
- Chattering — high-frequency control oscillation from the idealized discontinuous switching — is the primary practical limitation, mitigated via boundary-layer smoothing, higher-order (e.g., super-twisting) sliding mode, or disturbance-observer-based gain reduction.
- SMC's key practical advantage over feedback linearization is that it requires only a conservative bound on uncertainty magnitude, not an accurate model of the uncertainty itself — particularly valuable for friction and other hard-to-model robotic disturbances.

**Related Topics**

- Feedback Linearization
- Common Nonlinearities in Robotic Actuators
- Lyapunov Stability Theory and the Direct Method
- Higher-Order Sliding Mode and the Super-Twisting Algorithm
- Adaptive Control for Parametric Uncertainty
- Disturbance Observer-Based Control
- Sources of Model Uncertainty