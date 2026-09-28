## Model Reference Adaptive Control (MRAC)

### Overview

Model Reference Adaptive Control is an adaptive control strategy in which a **reference model** specifies the ideal closed-loop behavior a plant should exhibit, and an **adaptation mechanism** continuously adjusts controller parameters so that the actual plant output tracks the reference model output despite parametric uncertainty or unknown disturbances. Unlike fixed-gain controllers such as PID, MRAC modifies its own gains online based on the tracking error between the plant and the reference model.

MRAC is classified as a **direct adaptive control** method when controller parameters are updated directly (as opposed to indirect adaptive control, which estimates plant parameters first and then computes controller gains from those estimates).

### Problem Setup

Consider a plant with unknown or uncertain parameters:

$$\dot{x}_p = A_p x_p + B_p u$$

where $A_p$ is unknown or partially known. A reference model is chosen to define the desired dynamics:

$$\dot{x}_m = A_m x_m + B_m r$$

where $A_m$ is Hurwitz (stable) and $r(t)$ is the reference input. The control objective is to find a control law $u(t)$ such that:

$$\lim_{t \to \infty} \|x_p(t) - x_m(t)\| = 0$$

The tracking error is defined as:

$$e(t) = x_p(t) - x_m(t)$$

### Architecture

```mermaid
flowchart LR
    R[Reference Input r] --> RM[Reference Model]
    R --> CTRL[Adaptive Controller]
    RM -->|x_m| ERR[Error Comparator]
    PLANT[Plant] -->|x_p| ERR
    ERR -->|e = x_p - x_m| ADAPT[Adaptation Law]
    ADAPT -->|updates θ| CTRL
    CTRL -->|u| PLANT
    PLANT -->|x_p| RM_LABEL[Output]
```

The core structural insight: the adaptation law forms a feedback loop around the *controller parameters themselves*, not just the plant state. This is a key distinction from standard feedback control, where only the plant state or output is fed back.

### Two Foundational Design Methods

#### 1. MIT Rule

The MIT Rule, developed at the Massachusetts Institute of Technology's Instrumentation Laboratory, is the historically original approach to adaptation law design. It adjusts controller parameters $\theta$ to minimize a cost function:

$$J(\theta) = \frac{1}{2} e^2$$

The parameter update follows gradient descent on this cost:

$$\frac{d\theta}{dt} = -\gamma \frac{\partial J}{\partial \theta} = -\gamma e \frac{\partial e}{\partial \theta}$$

where $\gamma > 0$ is the **adaptation gain**, controlling how aggressively parameters change.

**Key limitation [Inference from control-theoretic consensus]:** The MIT Rule does not guarantee closed-loop stability for arbitrary $\gamma$ or arbitrary plant/reference model pairs, because it was derived heuristically from gradient descent rather than from a Lyapunov stability argument. High adaptation gains can drive the system unstable even though the tracking error temporarily decreases.

#### 2. Lyapunov-Based MRAC (Lyapunov Redesign)

This method derives the adaptation law directly from a Lyapunov function to *guarantee* stability, addressing the MIT Rule's main weakness. For a first-order example plant:

$$\dot{x}_p = -a_p x_p + b_p u, \quad u = \theta_x x_p + \theta_r r$$

with reference model:

$$\dot{x}_m = -a_m x_m + b_m r$$

Define the parameter errors $\tilde{\theta}_x = \theta_x - \theta_x^*$ and $\tilde{\theta}_r = \theta_r - \theta_r^*$, where starred values are the unknown ideal matching parameters. A candidate Lyapunov function is:

$$V(e, \tilde{\theta}_x, \tilde{\theta}_r) = \frac{1}{2}e^2 + \frac{b_p}{2\gamma_x}\tilde{\theta}_x^2 + \frac{b_p}{2\gamma_r}\tilde{\theta}_r^2$$

Differentiating $V$ along trajectories and choosing the adaptation laws:

$$\dot{\theta}_x = -\gamma_x \, e \, x_p \, \text{sgn}(b_p), \qquad \dot{\theta}_r = -\gamma_r \, e \, r \, \text{sgn}(b_p)$$

makes $\dot{V} = -a_m e^2 \leq 0$, which proves that $e$ and the parameter errors are bounded, and (via Barbalat's Lemma) that $e(t) \to 0$ as $t \to \infty$.

**Key Points:**

- Lyapunov-based design guarantees boundedness of tracking error and parameter estimates, given ideal matching conditions.
- Parameter convergence to true values ($\tilde{\theta} \to 0$) is **not guaranteed** unless the reference input $r(t)$ is **persistently exciting** — this is a separate, stronger condition than mere error convergence.
- The sign of $b_p$ (high-frequency gain) must be known a priori for this design to work.

### Persistent Excitation

A signal $r(t)$ is persistently exciting if there exist constants $\alpha_1, \alpha_2, T > 0$ such that:

$$\alpha_1 I \leq \int_t^{t+T} \phi(\tau)\phi(\tau)^T \, d\tau \leq \alpha_2 I \quad \forall t$$

where $\phi(t)$ is the regressor vector. Practically, a constant or single-sinusoid reference is usually insufficient; a signal with enough distinct frequency content (e.g., a sum of sinusoids) is generally required for true parameter convergence, as opposed to mere tracking error convergence.

### Adaptive Control Architectures

#### Direct MRAC

Controller gains are adapted directly, without an intermediate plant parameter estimation step. This is the classical structure described above.

#### Indirect MRAC

An online estimator (e.g., recursive least squares) first estimates the unknown plant parameters $\hat{A}_p, \hat{B}_p$, and the controller gains are then computed from those estimates using a certainty-equivalence principle at each time step.

#### Composite / Hybrid MRAC [Inference — active research area terminology]

Combines direct and indirect error signals in a single adaptation law to improve convergence speed, using both tracking error and a prediction/estimation error simultaneously.

### Robust Modifications

Standard MRAC adaptation laws are vulnerable to **parameter drift** in the presence of unmodeled dynamics, disturbances, or noise, since the integrator-type adaptation law has no mechanism to stop integrating error contributions that are not caused by actual parameter mismatch. Several robustness modifications address this:

**σ-modification:**

$$\dot{\theta} = -\gamma e \phi - \sigma \gamma \theta, \quad \sigma > 0$$

adds a leakage term that continuously pulls $\theta$ toward zero, trading a small steady-state bias for bounded parameters under bounded disturbances.

**e-modification:**

$$\dot{\theta} = -\gamma e \phi - \sigma \gamma |e| \theta$$

scales the leakage term by the tracking error magnitude, so leakage vanishes as tracking improves (unlike σ-modification, which leaks even at zero tracking error).

**Projection algorithm:**

Constrains $\theta$ to remain within a known convex admissible set, halting or redirecting adaptation whenever the parameter estimate would otherwise leave that set. This preserves boundedness without introducing a steady-state bias, at the cost of requiring prior knowledge of parameter bounds.

**Dead-zone modification:**

Freezes adaptation ($\dot{\theta} = 0$) whenever $|e|$ falls below a small threshold, preventing adaptation from chasing noise once tracking is already acceptably close.

### Worked Example: First-Order Plant

Plant: $\dot{x}_p = -2x_p + 3u$ (true parameters $a_p = 2$, $b_p = 3$, assumed unknown)

Reference model: $\dot{x}_m = -4x_m + 4r$

Control law: $u = \theta_x x_p + \theta_r r$

Ideal matching parameters (solved by matching closed-loop plant dynamics to the reference model):

$$-2 + 3\theta_x^* = -4 \implies \theta_x^* = -\frac{2}{3}, \qquad 3\theta_r^* = 4 \implies \theta_r^* = \frac{4}{3}$$

Lyapunov-based adaptation laws (with $b_p > 0$ known in sign):

$$\dot{\theta}_x = -\gamma_x \, e \, x_p, \qquad \dot{\theta}_r = -\gamma_r \, e \, r$$

**Example** (conceptual simulation trace):

```python
import numpy as np

# True (unknown to controller) plant parameters
a_p, b_p = 2.0, 3.0

# Reference model
a_m, b_m = 4.0, 4.0

# Adaptation gains
gamma_x, gamma_r = 5.0, 5.0

dt = 0.001
T = 20.0
steps = int(T / dt)

x_p, x_m = 0.0, 0.0
theta_x, theta_r = 0.0, 0.0  # start with no prior knowledge

for k in range(steps):
    t = k * dt
    r = 1.0 if (t % 4) < 2 else -1.0  # square wave reference

    u = theta_x * x_p + theta_r * r

    x_p += dt * (-a_p * x_p + b_p * u)
    x_m += dt * (-a_m * x_m + b_m * r)

    e = x_p - x_m

    theta_x += dt * (-gamma_x * e * x_p)
    theta_r += dt * (-gamma_r * e * r)

# theta_x should trend toward -0.667, theta_r toward 1.333
```

**Output** [behavior may vary with gain selection, integration step size, and reference signal richness]: With this square-wave reference, tracking error $e(t)$ typically decays toward a small neighborhood of zero, and $\theta_x, \theta_r$ drift toward the vicinity of their ideal values but may not converge exactly to $(-0.667, 1.333)$ unless the reference signal satisfies persistent excitation.

### MRAC vs. Gain-Scheduled and Fixed PID Control

| Property | Fixed PID | Gain-Scheduled | MRAC |
| --- | --- | --- | --- |
| Handles unknown parameters | No | Partially (if scheduling variable known) | Yes |
| Requires plant model | No (tuned empirically) | Yes (family of local models) | Yes (structure, not exact values) |
| Online adaptation | No | No (table lookup) | Yes |
| Stability guarantee | Local, via classical analysis | Per-operating-point | Global/semi-global, via Lyapunov analysis (under matching conditions) |
| Computational cost | Low | Low–Medium | Medium–High |

### Robotic Manipulator Application

For an $n$-link manipulator with dynamics:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = \tau$$

MRAC is applied by exploiting the **linear-in-parameters** property: the dynamics can be rewritten as

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = Y(q,\dot{q},\ddot{q})\,\Theta$$

where $Y$ is a known regressor matrix and $\Theta$ is a vector of unknown physical parameters (masses, inertias, friction coefficients). This structure allows a Lyapunov-based adaptive law of the form $\dot{\hat{\Theta}} = -\Gamma Y^T s$ (where $s$ is a composite tracking error) to be applied directly, since the unknown parameters enter linearly. This linear-in-parameters MRAC approach is widely used for adaptive manipulator control because manipulator dynamics naturally satisfy this structural requirement.

### Block Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380">
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">MRAC Block Diagram (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" rx="6" fill="#eef2ff" stroke="#3730a3" stroke-width="1.5" />
<text x="100" y="90" font-size="13" text-anchor="middle" fill="#1a1a1a">Reference Model</text>
<rect x="30" y="250" width="140" height="50" rx="6" fill="#ecfdf5" stroke="#065f46" stroke-width="1.5" />
<text x="100" y="280" font-size="13" text-anchor="middle" fill="#1a1a1a">Plant (unknown)</text>
<rect x="280" y="155" width="150" height="50" rx="6" fill="#fef2f2" stroke="#991b1b" stroke-width="1.5" />
<text x="355" y="185" font-size="13" text-anchor="middle" fill="#1a1a1a">Error e = x_p − x_m</text>
<rect x="500" y="155" width="170" height="50" rx="6" fill="#fffbeb" stroke="#92400e" stroke-width="1.5" />
<text x="585" y="178" font-size="12" text-anchor="middle" fill="#1a1a1a">Adaptation Law</text>
<text x="585" y="194" font-size="11" text-anchor="middle" fill="#1a1a1a">(Lyapunov / MIT Rule)</text>
<rect x="280" y="60" width="150" height="50" rx="6" fill="#f5f3ff" stroke="#5b21b6" stroke-width="1.5" />
<text x="355" y="90" font-size="13" text-anchor="middle" fill="#1a1a1a">Adaptive Controller</text>
<line x1="10" y1="150" x2="10" y2="300" stroke="#1a1a1a" stroke-width="1.5" />
<line x1="10" y1="150" x2="30" y2="85" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="10" y1="150" x2="30" y2="85" stroke="none" />
<text x="6" y="145" font-size="12" fill="#1a1a1a">r(t)</text>
<line x1="10" y1="150" x2="30" y2="275" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="170" y1="85" x2="280" y2="180" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="190" y="130" font-size="11" fill="#1a1a1a">x_m</text>
<line x1="170" y1="275" x2="280" y2="190" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="190" y="240" font-size="11" fill="#1a1a1a">x_p</text>
<line x1="430" y1="180" x2="500" y2="180" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arrow)" />
<path d="M 585 155 C 585 40, 400 60, 430 80" fill="none" stroke="#1a1a1a" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="470" y="45" font-size="11" fill="#1a1a1a">θ (gain update)</text>
<line x1="355" y1="110" x2="355" y2="60" stroke="none" />
<path d="M 100 300 C 250 340, 250 340, 280 100" fill="none" stroke="#1a1a1a" stroke-width="1.2" stroke-dasharray="4,3" />
<text x="150" y="345" font-size="11" fill="#1a1a1a">x_p feedback into controller</text>
<line x1="10" y1="150" x2="280" y2="85" stroke="none" />
</svg>

### Practical Design Considerations

- **Matching conditions:** MRAC requires that the reference model dynamics be achievable by the plant under some ideal controller parameters. If the reference model is chosen "too fast" relative to plant actuator limits, matching conditions may not be satisfiable and adaptation can fail to converge or saturate actuators.
- **Adaptation gain tuning:** Higher $\gamma$ generally speeds convergence but increases sensitivity to noise and risk of high-frequency oscillation ("adaptation chatter") [behavior may vary by plant and implementation].
- **Relative degree matching:** For MIMO or higher-order systems, the reference model's relative degree should match the plant's relative degree for standard MRAC designs to apply directly.
- **Unmodeled dynamics:** Fast, unmodeled dynamics (e.g., actuator or sensor lag) are a common cause of adaptive instability in practice, motivating the robustness modifications (σ-mod, e-mod, projection) described above.

### Comparison with $\mathcal{L}_1$ Adaptive Control

$\mathcal{L}_1$ adaptive control is a related but architecturally distinct approach that decouples adaptation speed from robustness by inserting a low-pass filter between the adaptation law and the control input, allowing very fast adaptation gains without the high-frequency oscillation typically associated with fast MRAC adaptation. This makes $\mathcal{L}_1$ methods popular in flight control and aggressive robotic maneuvering applications where classical MRAC's gain-vs-robustness tradeoff is limiting. [Inference — L1 adaptive control is an active and specialized research/application area distinct from classical MRAC theory.]

**Related Topics:**

- Self-Tuning Regulators (STR) and indirect adaptive control
- Lyapunov Stability Theory and Barbalat's Lemma
- $\mathcal{L}_1$ Adaptive Control
- Robust Adaptive Control (σ-modification, e-modification, projection algorithms)
- Sliding Mode Control (comparison of robustness mechanisms)
- Adaptive Control of Robotic Manipulators (linear-in-parameters formulation)
- Persistent Excitation and Parameter Convergence
- Gain Scheduling vs. Adaptive Control