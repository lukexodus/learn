## Open-Loop vs Closed-Loop Control


### Definitions

**Open-loop control** computes the control input $u(t)$ based solely on a reference signal $r(t)$ and a model of the system, without measuring the actual output $y(t)$. There is no feedback path.

$$u(t) = g(r(t))$$

**Closed-loop control** (feedback control) measures the actual output $y(t)$, computes the error $e(t) = r(t) - y(t)$, and uses that error to drive the control input. The output is continuously fed back to correct the system's behavior.

$$u(t) = g(e(t)) = g(r(t) - y(t))$$

### Structural Comparison

```mermaid
flowchart LR
    subgraph Open-Loop
    R1[Reference r] --> C1[Controller] --> U1[Input u] --> P1[Plant] --> Y1[Output y]
    end
```

```mermaid
flowchart LR
    R2[Reference r] --> Sum((Σ))
    Sum --> C2[Controller] --> U2[Input u] --> P2[Plant] --> Y2[Output y]
    Y2 -->|Feedback| Sum
```

In the closed-loop diagram, the summing junction computes $e(t) = r(t) - y(t)$, which is the signal the controller actually acts on. This single feedback path is the defining structural difference and the reason closed-loop systems are also called **feedback control systems**.

### Block Diagram Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Open-Loop vs Closed-Loop Control (svg_diagram)</text>


<text x="60" y="55" font-size="12" font-weight="bold">Open-Loop</text>

<rect x="60" y="65" width="90" height="40" fill="none" stroke="black" />

<text x="105" y="90" font-size="11" text-anchor="middle">Controller</text>

<line x1="150" y1="85" x2="210" y2="85" stroke="black" marker-end="url(#a1)" />

<rect x="210" y="65" width="90" height="40" fill="none" stroke="black" />

<text x="255" y="90" font-size="11" text-anchor="middle">Plant</text>

<line x1="300" y1="85" x2="360" y2="85" stroke="black" marker-end="url(#a1)" />

<text x="380" y="90" font-size="11">Output y(t)</text>

<line x1="0" y1="85" x2="60" y2="85" stroke="black" marker-end="url(#a1)" />

<text x="10" y="78" font-size="10">r(t)</text>



<text x="60" y="150" font-size="12" font-weight="bold">Closed-Loop</text>

<circle cx="80" cy="185" r="12" fill="none" stroke="black" />

<text x="80" y="189" font-size="12" text-anchor="middle">Σ</text>

<line x1="10" y1="185" x2="68" y2="185" stroke="black" marker-end="url(#a1)" />

<text x="10" y="178" font-size="10">r(t)</text>

<line x1="92" y1="185" x2="150" y2="185" stroke="black" marker-end="url(#a1)" />

<rect x="150" y="165" width="90" height="40" fill="none" stroke="black" />

<text x="195" y="190" font-size="11" text-anchor="middle">Controller</text>

<line x1="240" y1="185" x2="300" y2="185" stroke="black" marker-end="url(#a1)" />

<rect x="300" y="165" width="90" height="40" fill="none" stroke="black" />

<text x="345" y="190" font-size="11" text-anchor="middle">Plant</text>

<line x1="390" y1="185" x2="460" y2="185" stroke="black" marker-end="url(#a1)" />

<text x="470" y="190" font-size="11">y(t)</text>

<line x1="430" y1="185" x2="430" y2="230" stroke="black" />

<line x1="430" y1="230" x2="80" y2="230" stroke="black" marker-end="url(#a2)" />

<line x1="80" y1="230" x2="80" y2="197" stroke="black" marker-end="url(#a2)" />

<text x="250" y="245" font-size="10" text-anchor="middle">Feedback path (sensor measurement of y)</text>

</svg>

### Open-Loop Control: Characteristics

**Key Points**

- No sensor measuring the actual output is used by the controller
- Performance depends entirely on the accuracy of the system model
- Cannot compensate for disturbances or model uncertainty
- Simple, cheap, and stable by construction if the plant itself is stable (no risk of feedback-induced oscillation)
- Fails silently: if the plant characteristics drift (e.g., motor wears out, load changes) or an external disturbance occurs, the controller has no way to detect or correct the resulting error

**Example**

A washing machine timer-based cycle is a classic open-loop system: it runs the wash, rinse, and spin cycles for pre-set durations regardless of how clean the clothes actually are. A stepper-motor-driven system commanded purely by pulse count (no encoder feedback) is another common robotics example — it assumes every commanded step is perfectly executed.

### Closed-Loop Control: Characteristics

**Key Points**

- Requires a sensor to measure the output (encoder, IMU, thermocouple, camera, etc.)
- Automatically compensates for disturbances, noise, and model inaccuracies, since the error signal continuously reflects the true state of the system
- Introduces the possibility of instability: improperly tuned feedback gains can cause oscillation or divergence, even if the open-loop plant itself was stable — this is why the bulk of classical control theory (root locus, Bode/Nyquist stability criteria) exists to analyze closed-loop stability margins
- Generally more complex and costly (extra sensors, computation, wiring)
- Achieves higher steady-state accuracy and disturbance rejection than open-loop control for the same plant, [Inference] though the magnitude of improvement is application- and tuning-dependent

**Example**

A cruise control system in a car measures actual vehicle speed via a wheel-speed sensor and continuously adjusts throttle to maintain the set speed despite hills, wind, or passenger load — a textbook closed-loop system, and the canonical motivating example for PID control.

### Mathematical Comparison via Transfer Functions

For an LTI plant with transfer function $G(s)$ and controller $C(s)$:

**Open-loop transfer function:**

$$Y(s) = C(s)G(s)R(s)$$

Output tracking accuracy depends directly on how well $C(s)G(s)$ matches the desired behavior — there is no correction mechanism.

**Closed-loop transfer function (unity feedback):**

$$Y(s) = \frac{C(s)G(s)}{1 + C(s)G(s)}R(s)$$

The term $C(s)G(s)$ is the **loop gain**. As loop gain increases, the closed-loop transfer function approaches $Y(s) \approx R(s)$ — the output tracks the reference regardless of variations in $G(s)$, which is precisely the disturbance-rejection and robustness advantage feedback provides. This sensitivity reduction is formalized via the **sensitivity function**:

$$S(s) = \frac{1}{1 + C(s)G(s)}$$

which quantifies how much the closed-loop output is affected by disturbances or plant uncertainty relative to open-loop.

### Trade-off Summary

| Aspect | Open-Loop | Closed-Loop |
| --- | --- | --- |
| Sensor required | No | Yes |
| Disturbance rejection | None | Yes |
| Model accuracy dependency | High | Lower |
| Cost/complexity | Low | Higher |
| Stability risk | Only if plant unstable | Can be induced by feedback gain |
| Steady-state error | Persistent if disturbances present | Can be driven to zero (e.g., with integral action) |
| Typical use case | Well-characterized, disturbance-free processes | Uncertain, disturbance-prone, or high-precision processes |

### Hybrid Approach: Feedforward + Feedback

**Key Points**

In practice, robotics and automation systems frequently combine both: a **feedforward** term (open-loop, model-based, anticipatory) handles the bulk of the known dynamics, while a **feedback** term (closed-loop, PID or similar) corrects for residual error and unmodeled disturbances. This hybrid structure achieves faster response than feedback alone while retaining the robustness of closed-loop correction.

$$u(t) = u_{ff}(t) + u_{fb}(t) = g(r(t)) + K_p e(t) + K_i \int e(t)\,dt + K_d \dot{e}(t)$$

This is standard practice in industrial motion control (e.g., CNC machines, robot arm trajectory tracking) where feedforward torque/velocity commands are computed from the desired trajectory's dynamics model and summed with a PID feedback correction.

### Relevance to PID and Beyond

PID control is inherently a closed-loop strategy — it exists specifically to compute $u(t)$ from the error $e(t) = r(t) - y(t)$. Understanding the open-loop/closed-loop distinction is the essential prerequisite for grasping why feedback is needed at all, why closed-loop systems can become unstable (motivating stability analysis techniques covered later), and why more advanced strategies like feedforward compensation, state feedback, and model predictive control are built on top of this same feedback principle.

**Related Topics**

- Feedback and error signal formation
- Sensitivity and complementary sensitivity functions
- Stability of feedback systems (Routh-Hurwitz, root locus, Nyquist criterion)
- Feedforward control and disturbance compensation
- Steady-state error and system type (Type 0/1/2 systems)
- PID controller structure and tuning