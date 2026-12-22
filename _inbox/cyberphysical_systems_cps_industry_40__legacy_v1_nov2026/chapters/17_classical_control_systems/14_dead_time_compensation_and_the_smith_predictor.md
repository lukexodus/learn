## Dead Time Compensation and the Smith Predictor


### Overview

Dead time (also called transport delay, time delay, or pure delay) is the interval $\theta$ between a change at a plant input and the first observable response at the output. A plant with dead time has the transfer function factor $e^{-\theta s}$, which has unit gain at every frequency and phase $-\omega\theta$ that decreases without bound as frequency increases. This phase lag cannot be removed by a causal controller, so dead time fundamentally limits achievable closed-loop bandwidth.

In Cyber-Physical Systems (CPS) and Industry 4.0, dead time arises from:

- **Material transport:** conveyor belts, pipelines, extruders, and web-handling lines, where $\theta = L/v$ (distance over velocity).
- **Measurement and analysis:** gas chromatographs, moisture analyzers, and laboratory sampling loops with analysis delay.
- **Thermal and mixing processes:** heat exchangers, furnaces, and blending tanks with apparent delay from high-order lags.
- **Computation and sampling:** zero-order hold, scan time, and processing latency in PLCs and edge controllers.
- **Networked control:** communication latency and jitter in fieldbus, industrial Ethernet, TSN, wireless, and cloud-based loops.

Dead-time compensation techniques restructure the feedback loop so that the controller does not have to act against the delay inside the characteristic equation. The best-known is the Smith predictor, introduced by O. J. M. Smith in 1957.

**Key Points**

- Dead time adds phase lag $-\omega\theta$ with no gain reduction, so it erodes phase margin directly.
- For a plain PI/PID loop, achievable bandwidth is roughly bounded by $\omega_{gc} \lesssim 1/\theta$ (rule of thumb).
- The Smith predictor moves the delay outside the feedback loop for the nominal model, so the characteristic equation contains no $e^{-\theta s}$ term when the model is perfect.
- The structure is sensitive to model mismatch, and it cannot be applied directly to open-loop unstable plants without modification.

---

### Effect of Dead Time on Feedback Loops

#### Frequency-Domain View

For $L(s) = C(s)G_0(s)e^{-\theta s}$ with delay-free plant $G_0$, the gain crossover frequency $\omega_{gc}$ is unchanged by the delay, but the phase margin becomes:

$$PM = PM_0 - \omega_{gc}\theta\cdot\frac{180^\circ}{\pi}$$

where $PM_0$ is the phase margin without delay. The delay margin is $T_{d,max} = PM_0[\text{rad}]/\omega_{gc}$.

#### Characteristic Equation

The closed-loop characteristic equation $1 + C(s)G_0(s)e^{-\theta s} = 0$ is transcendental and has infinitely many roots. Aggressive gains place some of these roots in the right half-plane.

#### Controllability Ratio

The ratio $\theta/\tau$ (apparent delay over dominant time constant) indicates how severe the delay is.

| $\theta/\tau$ | Classification | Typical Approach |
| --- | --- | --- |
| $< 0.1$ | Lag-dominant | PI/PID, derivative useful |
| $0.1$ to $1$ | Balanced | PI/PID with moderate gain |
| $> 1$ | Delay-dominant | Dead-time compensator or low-gain PI |

#### Padé Approximation

For analysis and design in rational-transfer-function tools, $e^{-\theta s}$ is approximated:

$$e^{-\theta s}\approx\frac{1-\theta s/2}{1+\theta s/2}\ \text{(first-order)},\qquad e^{-\theta s}\approx\frac{1-\theta s/2+\theta^2s^2/12}{1+\theta s/2+\theta^2s^2/12}\ \text{(second-order)}$$

The Padé approximant has the correct unit gain and an RHP zero at $2/\theta$. It is accurate at low frequency and degrades near and above $\omega\approx 2/\theta$ for the first-order version.

---

### The Smith Predictor

#### Structure

Let the plant be $G(s) = G_0(s)e^{-\theta s}$. The controller designer has a model $\hat{G}_0(s)$ of the delay-free dynamics and an estimate $\hat\theta$ of the dead time. The primary controller $C(s)$ (typically PI or PID) acts on the error, and a parallel model path supplies a corrective signal.

The control signal $u$ feeds three paths: the real plant, the delay-free model $\hat G_0$, and the full model $\hat G_0e^{-\hat\theta s}$. The difference $\hat y_0 - \hat y$ is added to the real measurement $y$ before comparison with the reference.

(svg_diagram) The block diagram below shows the structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<title>Smith Predictor Block Diagram (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">Smith Predictor Structure (svg_diagram)</text>

<text x="20" y="130" font-size="12">r</text>

<line x1="32" y1="126" x2="78" y2="126" stroke="#333" marker-end="url(#arr)" />

<circle cx="90" cy="126" r="12" fill="#fff" stroke="#333" />

<text x="86" y="130">+</text>

<text x="96" y="146" font-size="10">-</text>

<line x1="102" y1="126" x2="160" y2="126" stroke="#333" marker-end="url(#arr)" />

<text x="124" y="118">e</text>

<rect x="162" y="106" width="70" height="40" fill="#eaf2ff" stroke="#1f6feb" />
<text x="197" y="131" text-anchor="middle">C(s)</text>
<line x1="232" y1="126" x2="330" y2="126" stroke="#333" marker-end="url(#arr)" />
<text x="280" y="118">u</text>
<circle cx="300" cy="126" r="3" fill="#333" />
<line x1="300" y1="126" x2="300" y2="40" stroke="#333" />
<line x1="300" y1="40" x2="330" y2="40" stroke="#333" marker-end="url(#arr)" />
<line x1="300" y1="126" x2="300" y2="230" stroke="#333" />
<line x1="300" y1="230" x2="330" y2="230" stroke="#333" marker-end="url(#arr)" />
<rect x="332" y="106" width="120" height="40" fill="#fdf3e1" stroke="#d97706" />
<text x="392" y="131" text-anchor="middle">G0(s) e^(-θs)</text>
<text x="392" y="100" text-anchor="middle" font-size="10" fill="#d97706">real plant</text>
<line x1="452" y1="126" x2="640" y2="126" stroke="#333" />
<text x="700" y="130">y</text>
<line x1="640" y1="126" x2="690" y2="126" stroke="#333" marker-end="url(#arr)" />
<circle cx="560" cy="126" r="3" fill="#333" />
<rect x="332" y="20" width="120" height="40" fill="#e8f7ee" stroke="#15803d" />
<text x="392" y="45" text-anchor="middle">Ĝ0(s) (no delay)</text>
<line x1="452" y1="40" x2="500" y2="40" stroke="#333" />
<text x="470" y="32" font-size="10">ŷ0</text>
<rect x="332" y="210" width="120" height="40" fill="#e8f7ee" stroke="#15803d" />
<text x="392" y="235" text-anchor="middle">Ĝ0(s) e^(-θ̂s)</text>
<line x1="452" y1="230" x2="500" y2="230" stroke="#333" />
<text x="470" y="222" font-size="10">ŷ</text>
<circle cx="520" cy="126" r="12" fill="#fff" stroke="#333" />
<text x="516" y="130">+</text>
<line x1="500" y1="40" x2="520" y2="40" stroke="#333" />
<line x1="520" y1="40" x2="520" y2="114" stroke="#333" marker-end="url(#arr)" />
<line x1="500" y1="230" x2="520" y2="230" stroke="#333" />
<line x1="520" y1="230" x2="520" y2="138" stroke="#333" marker-end="url(#arr)" />
<text x="528" y="190" font-size="10">-</text>
<text x="528" y="80" font-size="10">+</text>
<line x1="560" y1="126" x2="560" y2="290" stroke="#333" />
<line x1="560" y1="290" x2="90" y2="290" stroke="#333" />
<line x1="90" y1="290" x2="90" y2="140" stroke="#333" marker-end="url(#arr)" />
<text x="300" y="306" text-anchor="middle" font-size="11">feedback: y + (ŷ0 - ŷ)</text>
<text x="380" y="322" text-anchor="middle" font-size="10" fill="#555">Schematic; the summing node at the output combines y with the model difference.</text>
</svg>

Mermaid equivalent of the signal flow:

```mermaid
flowchart LR
    R[r] --> S1((Σ))
    S1 -- e --> C[C(s)]
    C -- u --> P[Real plant G0 e^-θs]
    C -- u --> M0[Model Ĝ0]
    C -- u --> M1[Model Ĝ0 e^-θ̂s]
    P --> Y[y]
    Y --> S2((Σ))
    M0 -- ŷ0 --> S2
    M1 -- "ŷ (subtract)" --> S2
    S2 -- "y + ŷ0 - ŷ" --> S1
```

#### Derivation

The feedback signal is $y_f = y + \hat y_0 - \hat y$. Writing the transforms:

$$y_f = \left[G_0e^{-\theta s} + \hat G_0 - \hat G_0e^{-\hat\theta s}\right]u$$

**Nominal (perfect model) case:** $\hat G_0 = G_0$ and $\hat\theta = \theta$. Then

$$y_f = G_0\,u,$$

so the controller sees the delay-free plant. The closed-loop transfer functions are

$$\frac{Y}{R} = \frac{C\,G_0}{1+C\,G_0}\,e^{-\theta s},\qquad \text{characteristic equation: } 1 + C(s)G_0(s) = 0.$$

The delay appears only as a pure output shift on the reference response, and the stability and dynamics of the loop are set by the delay-free design.

#### Equivalent Form: Dead-Time Compensator (DTC)

The Smith predictor is equivalent to a modified controller $C_{DTC}$ in a standard unity-feedback loop:

$$C_{DTC}(s) = \frac{C(s)}{1 + C(s)\hat G_0(s)\left(1 - e^{-\hat\theta s}\right)}$$

This implementation requires only the controller output and the measurement, which suits PLC function blocks.

#### Interpretation as an Internal-Model Structure

The Smith predictor is a special case of internal model control (IMC) with $Q(s) = \dfrac{C(s)}{1 + C(s)\hat G_0(s)}$. In IMC form the model $\hat G$ runs in parallel with the plant, the difference $y-\hat y$ represents unmodeled dynamics and disturbance, and $Q$ is a stable approximate inverse of the delay-free model.

---

### Closed-Loop Behavior

#### Setpoint Response

With nominal model and perfect $\hat\theta$, the output is the delay-free closed-loop response shifted by $\theta$. For a delay-free first-order plant $\hat G_0 = K/(\tau s+1)$ and a PI controller with $T_i=\tau$ (pole cancellation), $C = K_p(1+1/(\tau s))$:

$$C G_0 = \frac{K_p K}{\tau s}\ \Rightarrow\ \frac{CG_0}{1+CG_0} = \frac{1}{(\tau/(K_pK))\,s+1}$$

The closed loop becomes first-order with time constant $\tau_{cl} = \tau/(K_pK)$, and the full response is $y(t) = (1-e^{-(t-\theta)/\tau_{cl}})$ for $t\ge\theta$. Choosing $K_pK$ large shortens $\tau_{cl}$, with the practical limit set by robustness to model error.

#### Disturbance Response

A load disturbance $d$ entering at the plant output, $y = G_0e^{-\theta s}u + d$, gives under nominal conditions:

$$\frac{Y}{D} = \frac{1}{1+CG_0}\left[1 + CG_0\left(1 - e^{-\theta s}\right)\right]$$

For input disturbances, the effect of $d$ reaches the plant before the model, so the predictor corrects only after a full delay. The characteristic equation remains $1+CG_0=0$, but the disturbance response contains a delayed term and a classical Smith predictor shows slow recovery for load disturbances on lag-dominant or integrating plants. For stable plants with a slow dominant pole, the disturbance response can be sluggish because the disturbance term involves the open-loop plant pole.

#### Why the Delay Does Not Limit the Nominal Loop

The characteristic equation $1+CG_0=0$ is rational. The Smith predictor therefore removes the delay's phase penalty from the nominal loop, and the delay only limits when the model is wrong. This does not eliminate the physical fact that disturbances cannot be rejected before the delay elapses; the best achievable rejection of an output disturbance is bounded by $\theta$ regardless of controller.

---

### Robustness to Model Mismatch

#### Perturbed Characteristic Equation

With actual plant $G_0e^{-\theta s}$ and model $\hat G_0e^{-\hat\theta s}$:

$$1 + C\hat G_0 + C\left(G_0e^{-\theta s} - \hat G_0e^{-\hat\theta s}\right) = 0$$

The delay reappears through the mismatch term, so the loop recovers a transcendental characteristic equation. Stability depends on both gain error and delay error.

#### Sensitivity to Delay Error

When the actual delay differs from the model, the effective extra delay $\Delta\theta=\theta-\hat\theta$ adds phase $-\omega\Delta\theta$ near the crossover. A conservative design guideline is to keep the crossover frequency of the delay-free design below approximately $1/\lvert\Delta\theta\rvert$ [Inference: guideline varies with plant and controller; verify with a robustness analysis].

#### Small-Gain Condition

Let $\Delta(s) = (G(s) - \hat G(s))/\hat G(s)$ be the multiplicative uncertainty with $\hat G=\hat G_0e^{-\hat\theta s}$. A sufficient robust stability condition is:

$$\left\lvert T_{nom}(j\omega)\right\rvert\,\lvert\Delta(j\omega)\rvert < 1\quad\forall\omega,\qquad T_{nom} = \frac{C\hat G_0}{1+C\hat G_0}$$

Delay mismatch makes $\lvert\Delta\rvert$ approach 2 at high frequency (since $e^{-j\omega\Delta\theta}-1$ oscillates with magnitude up to 2), so $T_{nom}$ must be below $0.5$ above a certain frequency. This reinforces the need for adequate roll-off in $C\hat G_0$.

#### Practical Robustness Guidelines

| Condition | Guideline | Notes |
| --- | --- | --- |
| Delay estimate | Overestimate or match; avoid underestimating | Behavior is plant-dependent |
| Delay-free closed-loop bandwidth | Limit $\omega_{gc}\theta\lesssim 1$ to $2$ unless $\theta$ is well known | Rule of thumb |
| High-frequency roll-off | Use a filter on $C$ | Reduces mismatch sensitivity |
| Sensitivity peak $M_s$ | Evaluate with perturbed model | Target 1.4 to 2.0 |

---

### Limitations of the Classical Smith Predictor

- **Open-loop unstable plants:** the predictor structure contains the open-loop plant poles in the disturbance path, so unstable poles cannot be stabilized; modifications are required.
- **Integrating plants:** a constant input disturbance causes a persistent error because the model-plant discrepancy does not decay; modified predictors are needed.
- **Sluggish disturbance response:** the response for lag-dominant, stable plants is limited by the open-loop plant poles.
- **Model sensitivity:** error in $\hat\theta$ or $\hat G_0$ can degrade performance or destabilize the loop.
- **Time-varying delay:** changing transport delay (for example, variable line speed or jittering network) violates the fixed-$\hat\theta$ assumption.
- **Nonlinearity:** saturation and nonlinear plants invalidate the linear-model equivalence.

---

### Modified Structures

#### Filtered Smith Predictor (FSP)

A filter $F(s)$ is inserted in the prediction-error path to improve robustness and decouple the setpoint and disturbance responses (Normey-Rico and Camacho). It lowers the gain of the prediction error at high frequency, where model uncertainty is large.

#### Modified Smith Predictor for Integrating Plants

For $G(s) = \dfrac{K_v}{s}e^{-\theta s}$, a typical modification (Watanabe-Ito) adds a separate disturbance-rejection loop with a gain $K_d$ acting on the difference between the measured output and the model output. This removes the persistent offset to input disturbances and allows setpoint and disturbance tuning to be separate.

#### Unstable Plants

Plants with RHP poles require predictors that include a stabilizing inner loop around the unstable pole. A common idea is to stabilize the delay-free unstable model with an internal feedback gain and then apply the predictor around the stabilized system. The designs are more intricate and the achievable performance is limited by $\theta$ and the pole location.

#### Two-Degree-of-Freedom and Observer-Based Predictors

An observer-based predictor (also called the finite spectrum assignment or FSA design for state-space systems) computes a state prediction $\hat x(t+\theta)$:

$$\hat x(t+\theta) = e^{A\theta}x(t) + \int_{t-\theta}^{t}e^{A(t-\sigma)}B\,u(\sigma)\,d\sigma$$

State feedback $u(t) = -K\hat x(t+\theta)$ then yields a closed loop with a finite set of poles identical to those of the delay-free system. This extends the Smith idea to state-space and handles unstable plants, but the integral term has implementation pitfalls: a naive discretization of the distributed delay term can cause instability even when the continuous-time design is stable, so careful numerical implementation is needed.

#### Other Dead-Time Compensation Approaches

| Approach | Idea | Typical Use |
| --- | --- | --- |
| Smith predictor | Subtract delay from feedback using a model | Stable, well-modeled delay |
| Filtered Smith predictor | Add filter for robustness and disturbance tuning | Stable and integrating plants with uncertain delay |
| Analytical (Åström) predictor | Controller from IMC with delay approximation | Process control |
| Finite spectrum assignment | State prediction ahead by $\theta$ | Unstable plants, MIMO |
| Disturbance-observer-based DTC | Estimate and cancel disturbance via model | Motion and servo systems |
| Model predictive control | Receding-horizon optimization with delay in the model | Constrained multivariable processes |
| Event-triggered or delay-aware networked control | Handle varying network delay | Networked CPS |
| PI with low gain | No compensation, accept slow response | Delay-dominant loops with tight robustness needs |

---

### Design Procedure

#### Tuning the Primary Controller

1. **Model the plant** as FOPDT or SOPDT with delay: $G_0(s)e^{-\theta s}$. Identify $K$, $\tau$, $\theta$ from a step test (open-loop reaction curve), relay test, or measured frequency response.
2. **Design the delay-free controller** $C(s)$ for $\hat G_0$ with the specifications you want (settling time, overshoot, margins).
3. **Select closed-loop speed** with an upper bound set by uncertainty: slower is safer. A starting point for FOPDT is a PI controller with pole cancellation:

$$T_i = \tau,\qquad K_p = \frac{\tau}{K\,\tau_{cl}},\qquad \tau_{cl}\ \ge\ \text{a few times the delay uncertainty}$$

4. **Check robustness** against $\pm$ delay and gain errors using the perturbed characteristic equation, Nyquist plot, or sensitivity peak.
5. **Add filtering** to $C$ and, if needed, use a filtered Smith predictor.
6. **Simulate** with noise, saturation, and sampling.
7. **Implement** with anti-windup and bumpless transfer.

#### Worked Example: Pole-Cancelling PI with Predictor

Plant: $G(s)=\dfrac{2}{5s+1}e^{-4s}$ ($K=2$, $\tau=5$ s, $\theta=4$ s, so $\theta/\tau=0.8$).

- Delay-free design: PI with $T_i=\tau=5$ s, target $\tau_{cl}=2.5$ s. Then $K_p=\dfrac{\tau}{K\tau_{cl}}=\dfrac{5}{2\cdot2.5}=1.0$.
- Nominal closed-loop: $\dfrac{Y}{R}=\dfrac{1}{2.5s+1}e^{-4s}$.
- Without the predictor, a standard PI with $K_p=1$, $T_i=5$ on the same plant has loop gain $\dfrac{2}{5s}e^{-4s}$ (using the cancelled form), with $\omega_{gc}=0.4$ rad/s and phase $-90^\circ-0.4\cdot4\cdot57.3^\circ=-181.7^\circ$, which is unstable (negative phase margin). This shows that the predictor allows a gain that the uncompensated loop cannot tolerate.

For a robust design, a conservative $\tau_{cl}$ of 5 s ($K_p=0.5$) gives $\omega_{gc}=0.2$ rad/s, and the uncompensated phase margin would be $90^\circ-0.2\cdot4\cdot57.3^\circ=44.2^\circ$, which is already acceptable without a predictor; so the predictor is most valuable when a faster response than $\tau_{cl}\approx\theta$ is needed and the model is accurate [Inference: approximate hand calculations assuming exact pole-zero cancellation].

#### Software Implementation

```python
import numpy as np
import control as ct
import matplotlib.pyplot as plt

K, tau, theta = 2.0, 5.0, 4.0
s = ct.tf("s")

# Nominal delay-free model and delay Pade approximation
G0 = ct.tf([K], [tau, 1])
num, den = ct.pade(theta, 5)
Dly = ct.tf(num, den)

# Controller: pole-cancelling PI
tau_cl = 2.5
Kp = tau / (K * tau_cl)
Ti = tau
C = Kp * (1 + 1 / (Ti * s))

def smith_closed_loop(G0_true, delay_true, G0_model, delay_model, C):
    """Closed loop from r to y using the equivalent DTC form in unity feedback."""
    P_true = G0_true * delay_true
    C_dtc = C / (1 + C * G0_model * (1 - delay_model))
    return ct.feedback(C_dtc * P_true, 1)

# Nominal
T_nom = smith_closed_loop(G0, Dly, G0, Dly, C)

# Delay mismatch: true delay 30% longer than model
num2, den2 = ct.pade(1.3 * theta, 5)
Dly_true = ct.tf(num2, den2)
T_mis = smith_closed_loop(G0, Dly_true, G0, Dly, C)

# Uncompensated PI for comparison
T_pi = ct.feedback(C * G0 * Dly, 1)

t = np.linspace(0, 60, 1200)
for T, lab in [(T_nom, "Smith nominal"), (T_mis, "Smith +30% delay error"),
               (T_pi, "PI only")]:
    tt, y = ct.step_response(T, t)
    plt.plot(tt, y, label=lab)
plt.xlabel("t (s)"); plt.ylabel("y"); plt.grid(True); plt.legend()
plt.ylim(-1, 2.5)
plt.show()
```

**Output**

The plot shows the nominal Smith response following a first-order rise delayed by about 4 s, the mismatched case showing increased overshoot or oscillation, and the uncompensated PI oscillating and growing, consistent with the negative phase margin computed above. [Inference: qualitative description; exact curves depend on Padé order and solver, and the 30% mismatch case may be stable or unstable depending on parameters, so run the script to confirm.]

#### Direct Time-Domain Implementation in a Controller

For a sampled implementation with sample period $T_s$ and integer delay $d = \hat\theta/T_s$, the model and the delay buffer are implemented in difference-equation form. A discrete first-order model with $a=e^{-T_s/\tau}$, $b=K(1-a)$:

$$\hat y_0[k+1] = a\,\hat y_0[k] + b\,u[k]$$



$$\hat y[k] = \hat y_0[k-d]$$

```python
from collections import deque

class SmithPI:
    def __init__(self, K, tau, theta, kp, ti, ts, u_min=-1e9, u_max=1e9):
        self.a = np.exp(-ts / tau)
        self.b = K * (1 - self.a)
        self.d = int(round(theta / ts))
        self.buf = deque([0.0] * (self.d + 1), maxlen=self.d + 1)  # delayed model output
        self.y0 = 0.0                      # delay-free model state
        self.kp, self.ti, self.ts = kp, ti, ts
        self.i = 0.0
        self.u_min, self.u_max = u_min, u_max

    def update(self, r, y_meas):
        y_delayed = self.buf[0]            # model output delayed by d samples
        y_fb = y_meas + (self.y0 - y_delayed)
        e = r - y_fb
        u_unsat = self.kp * e + self.i
        u = min(max(u_unsat, self.u_min), self.u_max)
        # conditional integration (clamping) for anti-windup
        if u == u_unsat:
            self.i += self.kp * self.ts / self.ti * e
        # advance model with the applied (saturated) input
        self.y0 = self.a * self.y0 + self.b * u
        self.buf.append(self.y0)
        return u
```

The model is driven with the saturated output so that the predictor stays consistent with the actual plant input. A non-integer delay requires fractional-delay interpolation. Verify against a simulation before deployment.

---

### Frequency-Domain Analysis

#### Nominal Loop

The loop transfer function seen by the controller is $L_{nom}=C\hat G_0$ and, at the plant input, the sensitivity to input-side uncertainty is determined by $T_{nom}$. The Nyquist curve of $L_{nom}$ contains no delay-induced spiral.

#### Perturbed Loop Nyquist

Define the effective open-loop for the mismatched system as

$$L_{eff}(s) = \frac{C\,G_0 e^{-\theta s}}{1+C\left[\hat G_0 - \hat G_0e^{-\hat\theta s}\right]}$$

Evaluate $L_{eff}(j\omega)$ numerically; the delay reappears as spiraling behavior in the Nyquist plot near the crossover. Encirclements of $-1$ then determine stability. Delay margin for the predictor loop can be computed as the largest extra delay $\Delta\theta$ for which $L_{eff}$ keeps the same encirclement count.

#### Robustness Metrics

| Metric | Smith Predictor Implication |
| --- | --- |
| Delay margin | Allowed extra delay beyond $\hat\theta$; shrinks as delay-free bandwidth increases |
| Gain margin | Computed on $L_{eff}$, may differ markedly from the delay-free design |
| $M_s$ | Peaks near frequencies where $\lvert e^{-j\omega\Delta\theta}-1\rvert$ is large |

---

### Dead Time in Networked and Digital CPS

#### Sources and Magnitudes

| Source | Behavior |
| --- | --- |
| Sampling and ZOH | About $T_s/2$ effective delay |
| Computation | Up to one sample |
| Network (fieldbus, Ethernet, TSN, 5G) | Fixed latency plus jitter; packet loss in wireless links |
| Actuator and sensor dynamics | Appear as additional apparent dead time |

#### Techniques

- **Smith predictor with measured or estimated delay:** timestamp measurements, estimate round-trip delay, and update $\hat\theta$ online; time-varying delay requires a bound on the rate of change and a robust margin.
- **Packet-based or buffered control:** the controller sends a sequence of predicted future inputs and the actuator-side buffer applies the appropriate one, compensating for latency and short dropouts.
- **Fixed-delay buffers (delay equalization):** deliberately buffer to a constant worst-case latency so the effective delay is deterministic and the predictor model is accurate. This trades extra delay for predictability.
- **Time-synchronization:** protocols such as IEEE 1588 PTP provide shared timestamps for estimating one-way delay.
- **Event-triggered control** reduces communication load but must be analyzed with delay.

[Inference: the benefit of each technique depends on the network and plant; stability must be verified with the actual delay distribution.]

---

### Common Pitfalls

- **Assuming the delay is known exactly:** variable transport delay (for example, line-speed changes) requires $\hat\theta$ to track the actual delay, or the predictor degrades.
- **Applying the classical predictor to integrating or unstable plants** without the required modification.
- **Aggressive delay-free tuning:** making the delay-free loop very fast removes robustness to small delay errors.
- **Ignoring the limit on disturbance rejection:** no controller can reject a disturbance before it propagates through the delay.
- **Driving the model with the unsaturated command:** the predictor then diverges from the real plant during saturation; use the applied (limited) input and anti-windup.
- **Using a poor FOPDT fit:** high-order plants approximated by apparent delay can be unmodeled-dynamics-sensitive; check against frequency response data.
- **Neglecting sample-time effects:** delays that are not integer multiples of $T_s$ need fractional-delay handling.
- **Skipping robustness analysis:** a nominal simulation looks excellent while the real loop is fragile.

---

### Industrial Application Notes

| Application | Delay Source | Typical Solution |
| --- | --- | --- |
| Paper machine basis-weight | Transport and sensor scan delay | Smith predictor or IMC with delay |
| Extruder and film line | Die-to-gauge distance | Filtered Smith predictor |
| Chemical reactor composition | Analyzer sampling delay | Predictor with infrequent updates, inferential estimator |
| Steel rolling thickness | Gauge placed downstream of the roll | Predictor with speed-dependent delay ($\theta=L/v$) |
| Conveyor and batching | Belt transport | Delay model tied to line speed |
| Remote or teleoperated systems | Network latency | Predictor, wave variables, or passivity-based control |
| HVAC and thermal | Duct and thermal lag | PI with IMC tuning, predictor if delay-dominant |

For loops with time-varying delay such as $\theta=L/v$, update $\hat\theta$ from the measured speed and use a variable-length delay buffer (or interpolation) in the predictor.

---

### Related Design Choices

| Situation | Recommended Approach |
| --- | --- |
| $\theta/\tau<0.3$, noisy | Standard PID with derivative filter |
| $\theta/\tau$ between $0.3$ and $1$, accurate model | PI/PID with IMC tuning, or predictor if speed matters |
| $\theta/\tau>1$, stable plant, good model | Smith predictor or filtered Smith predictor |
| Integrating plant with delay | Modified Smith predictor |
| Unstable plant with delay | Finite spectrum assignment or specialized predictor |
| Large uncertainty in $\theta$ | Low-gain PI, filtered predictor, or robust design |
| Constraints and multivariable coupling | Model predictive control with delay in the model |

---

### Conclusion

Dead time limits feedback performance because it injects unavoidable phase lag into the loop. The Smith predictor and its descendants use a process model to separate the delay from the feedback path, so that, under an accurate model, the controller is designed on the delay-free plant and the closed loop simply inherits a delay in its output. The price is dependence on the model: errors in the delay estimate or process dynamics reintroduce the delay into the characteristic equation and can reduce robustness sharply. Practical designs therefore use conservative delay-free bandwidth, filtered predictor structures, modifications for integrating and unstable plants, and careful implementation with anti-windup and sampled-delay handling. In CPS and Industry 4.0 settings, where delays come from transport, analysis, computation, and networks, these methods are combined with delay estimation, time synchronization, and robust analysis to maintain performance.

**Related Topics**

- Internal Model Control (IMC) and lambda tuning
- Filtered Smith predictor and disturbance-decoupled designs
- Finite spectrum assignment for state-space delay systems
- Padé and rational approximations of delays
- Networked control systems with time-varying delay and packet loss
- Delay margin and robust stability of time-delay systems
- Model predictive control with delay compensation
- Wave variables and passivity-based teleoperation