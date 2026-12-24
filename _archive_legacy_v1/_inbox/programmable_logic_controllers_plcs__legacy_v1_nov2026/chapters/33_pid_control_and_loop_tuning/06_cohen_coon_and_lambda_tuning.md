## Cohen Coon and Lambda Tuning


### Prerequisites

Cohen–Coon and lambda tuning both compute PID settings from a process model. Each prerequisite is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller, and the tuning procedure is otherwise identical. Controller action must be verified before any tuning.
- **Standard (ideal) PID form:** the form in which the settings below are expressed:

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

- **Self-regulating process:** a process whose PV settles to a new steady value after a step in OUT (for example, a heated tank losing heat to its surroundings).
- **Integrating process:** a process whose PV keeps ramping after a step in OUT (for example, a tank level with a fixed-speed outlet pump).
- **First-order-plus-dead-time (FOPDT) model:** a three-parameter description of a self-regulating process:

$$G_p(s) = \frac{K_p\,e^{-\theta s}}{\tau s + 1}$$

- $K_p$ is the **process gain**, the steady-state change in PV per unit change in OUT.
- $\tau$ is the **time constant**, the time for the response to cover about 63.2 % of its final change after dead time has elapsed.
- $\theta$ is the **dead time**, the delay before the PV starts to respond.
- **Controllability ratio:** $\theta / \tau$. A small ratio means the loop is easy to control. A ratio above about 1 means the loop is dominated by dead time and needs conservative tuning.
- **Closed-loop time constant:** how quickly the whole loop (controller plus process) responds to a setpoint change. A smaller value means a faster loop.
- **Quarter-amplitude decay (QAD):** a response in which each PV peak after a disturbance is about one quarter of the previous peak. It is fast but lightly damped.

**Key Points**

- Both methods start from the **same FOPDT parameters** $K_p$, $\tau$, and $\theta$, identified from one open-loop step test.
- **Cohen–Coon** is a fixed formula set that targets fast disturbance rejection with quarter-amplitude decay behavior.
- **Lambda tuning** lets the engineer choose the closed-loop speed through a single parameter $\lambda$, and gives a non-oscillatory response when $\lambda$ is chosen conservatively.

---

### Concrete Example First

A heated tank with a reverse acting temperature controller is tested in Manual. The output is stepped from 40 % to 50 %, and the PV rises from 60 °C to 80 °C.

| Quantity | Value | How it is found |
| --- | --- | --- |
| $\Delta OUT$ | 10 % | Size of the step |
| $\Delta PV$ | 20 °C | Final PV minus initial PV |
| $K_p$ | 2.0 °C/% | $\Delta PV / \Delta OUT$ |
| $\theta$ | 10 s | Delay until the PV starts to respond |
| $\tau$ | 100 s | Time from end of dead time to 63.2 % of the change |

The ratio $\theta/\tau = 0.1$ indicates an easy loop. Both methods below use these same three numbers, and they give different answers:

| Method | $K_c$ | $T_i$ | $T_d$ | Expected character |
| --- | --- | --- | --- | --- |
| Cohen–Coon PID | about 6.9 | about 24.8 s | about 3.7 s | Fast, lively, some overshoot |
| Lambda PI ($\lambda = 100$ s) | 0.5 | 100 s | — | Slow, smooth, no overshoot |

The values are computed in the worked examples later in this section. The contrast shows the main idea: Cohen–Coon is tuned for speed, and lambda is tuned for a chosen smoothness.

---

### Step 1: Identify the FOPDT Model

Both methods require a model. A poor model gives poor tuning, so model identification deserves care.

#### Procedure

1. Confirm that the controller action, scaling, and output limits are correct.
2. Wait for a steady process with the controller in **Manual**.
3. Apply a step to OUT, typically 5–10 % of span, large enough to rise above noise and small enough to stay in the normal operating range.
4. Record PV and OUT at a sample rate fast enough to resolve the dead time (a common guideline is at least 10 samples within one time constant).
5. Wait until the PV settles (self-regulating) or until the ramp rate is clear (integrating).
6. Extract the parameters.

#### Parameter Extraction for Self-Regulating Processes

The **two-point (63.2 % method)** uses the times at which the PV reaches 28.3 % and 63.2 % of its final change:

$$\tau = 1.5\,(t_{63.2} - t_{28.3}), \qquad \theta = t_{63.2} - \tau$$

Here $t_{63.2}$ and $t_{28.3}$ are measured from the moment the step was applied. $K_p = \Delta PV / \Delta OUT$ as before.

**Worked example.** A step of $\Delta OUT = 5\ \%$ gives $\Delta PV = 10$ units. The PV reaches 28.3 % of 10 (2.83 units) at $t = 22\ \text{s}$ and 63.2 % of 10 (6.32 units) at $t = 52\ \text{s}$.

$$K_p = \frac{10}{5} = 2.0$$



$$\tau = 1.5\,(52 - 22) = 45\ \text{s}$$



$$\theta = 52 - 45 = 7\ \text{s}$$

#### Parameter Extraction for Integrating Processes

For a pure integrating process $G_p(s) = \dfrac{K_i\,e^{-\theta s}}{s}$, the PV ramps at a constant rate after dead time. After the output step:

$$K_i = \frac{\text{PV ramp rate}}{\Delta OUT}$$

The dead time $\theta$ is the time from the step to the intersection of the ramp's extension with the initial PV level.

```mermaid
flowchart TD
    A[Verify action, scaling, limits] --> B[Controller in Manual, steady process]
    B --> C[Apply step to OUT]
    C --> D[Record PV and OUT trend]
    D --> E{Self-regulating?}
    E -- Yes --> F[Estimate Kp, tau, theta by 28.3 and 63.2 percent method]
    E -- No, ramps --> G[Estimate Ki and theta from ramp slope]
    F --> H[Check model against a second step in opposite direction]
    G --> H
    H --> I[Choose tuning method]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 350" width="660" height="350" font-family="Arial, sans-serif" font-size="13">
<text x="330" y="24" text-anchor="middle" font-weight="bold" font-size="15">FOPDT Parameters from a Step Response (svg_diagram)</text>
<line x1="70" y1="290" x2="620" y2="290" stroke="#333333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="345" y="334" text-anchor="middle" fill="#000000">Time since step</text>
<text x="24" y="170" fill="#000000" transform="rotate(-90 24,170)">PV</text>
<line x1="70" y1="270" x2="620" y2="270" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="612" y="286" text-anchor="end" fill="#000000">initial PV</text>
<line x1="70" y1="80" x2="620" y2="80" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="612" y="72" text-anchor="end" fill="#000000">final PV</text>
<line x1="70" y1="149" x2="620" y2="149" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="3,4" />
<text x="76" y="143" fill="#000000">63.2 %</text>
<line x1="70" y1="217" x2="620" y2="217" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="3,4" />
<text x="76" y="211" fill="#000000">28.3 %</text>
<line x1="130" y1="290" x2="130" y2="270" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="130" y="306" text-anchor="middle" fill="#000000">step</text>
<path d="M70,270 L130,270 L160,270 C200,262 235,238 265,217 C300,190 330,168 370,149 C420,120 480,92 620,80" fill="none" stroke="#1a73e8" stroke-width="3" />
<line x1="130" y1="255" x2="160" y2="255" stroke="#d93025" stroke-width="3" />
<text x="145" y="245" text-anchor="middle" fill="#d93025">theta</text>
<line x1="160" y1="238" x2="370" y2="238" stroke="#188038" stroke-width="3" />
<text x="265" y="258" text-anchor="middle" fill="#188038">tau (to 63.2 %)</text>
<line x1="265" y1="217" x2="265" y2="290" stroke="#888888" stroke-width="1" stroke-dasharray="3,4" />
<line x1="370" y1="149" x2="370" y2="290" stroke="#888888" stroke-width="1" stroke-dasharray="3,4" />
</svg>

The illustration is schematic. It shows the construction and is not data from a real loop.

**Key Points**

- Always check the model by repeating the test with a step in the **opposite direction**. Different parameters in the two directions indicate a nonlinear process or valve stiction.
- [Inference] The 28.3 %/63.2 % method and the tangent method give different $\theta$ and $\tau$ values from the same curve, and the resulting tunings differ noticeably. State which identification method was used.

---

### Cohen–Coon Tuning

#### Background

G. H. Cohen and G. A. Coon published these rules in 1953. They were developed for processes with **significant dead time**, where the classic Ziegler–Nichols open-loop rules tend to be too aggressive or too poorly damped. They are designed to give roughly a **quarter-amplitude decay** response to load disturbances, while also correcting for the lag that dead time adds. The rules cover a wider range of $\theta / \tau$ than Ziegler–Nichols, and the correction terms inside the formulas grow with that ratio.

#### Formulas for Self-Regulating Processes

Let $r = \theta / \tau$.

| Controller | $K_c$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\dfrac{1}{K_p}\dfrac{\tau}{\theta}\left(1 + \dfrac{r}{3}\right)$ | — | — |
| PI | $\dfrac{1}{K_p}\dfrac{\tau}{\theta}\left(0.9 + \dfrac{r}{12}\right)$ | $\theta\,\dfrac{30 + 3r}{9 + 20r}$ | — |
| PD | $\dfrac{1}{K_p}\dfrac{\tau}{\theta}\left(1.25 + \dfrac{r}{6}\right)$ | — | $\theta\,\dfrac{6 - 2r}{22 + 3r}$ |
| PID | $\dfrac{1}{K_p}\dfrac{\tau}{\theta}\left(\dfrac{4}{3} + \dfrac{r}{4}\right)$ | $\theta\,\dfrac{32 + 6r}{13 + 8r}$ | $\dfrac{4\,\theta}{11 + 2r}$ |

[Unverified] The coefficients above are as commonly published in tuning references. Different textbooks occasionally list slightly different forms, so confirm them against a trusted source before use on a live loop.

#### Behavior of the Correction Terms

- As $r \to 0$ (almost no dead time), $T_i$ for PI tends to $\theta\,(30/9) \approx 3.33\,\theta$, the same as Ziegler–Nichols.
- As $r$ increases, the gain correction and the integral time both change so that the settings are less aggressive than Ziegler–Nichols for the same process.
- The derivative time stays small relative to $\tau$, and for PID it never exceeds $\dfrac{4\theta}{11} \approx 0.36\,\theta$.

#### Worked Example: PID for the Heated Tank

Using $K_p = 2.0\ °C/\%$, $\tau = 100\ \text{s}$, $\theta = 10\ \text{s}$, so $r = 0.1$.

$$K_c = \frac{1}{2.0}\cdot\frac{100}{10}\left(\frac{4}{3} + \frac{0.1}{4}\right) = 5.0\times(1.3333 + 0.025) = 5.0 \times 1.3583 \approx 6.79\ \%/°C$$



$$T_i = 10\cdot\frac{32 + 0.6}{13 + 0.8} = 10\cdot\frac{32.6}{13.8} \approx 23.6\ \text{s}$$



$$T_d = \frac{4 \times 10}{11 + 0.2} = \frac{40}{11.2} \approx 3.57\ \text{s}$$

**PI version:**

$$K_c = 5.0\left(0.9 + \frac{0.1}{12}\right) = 5.0 \times 0.9083 \approx 4.54\ \%/°C$$



$$T_i = 10\cdot\frac{30 + 0.3}{9 + 2.0} = 10\cdot\frac{30.3}{11} \approx 27.5\ \text{s}$$

#### Worked Example: Dead-Time-Heavy Loop

A temperature loop has $K_p = 1.5$, $\tau = 60\ \text{s}$, $\theta = 30\ \text{s}$, so $r = 0.5$. PI settings:

$$K_c = \frac{1}{1.5}\cdot\frac{60}{30}\left(0.9 + \frac{0.5}{12}\right) = 1.3333 \times 0.9417 \approx 1.26$$



$$T_i = 30\cdot\frac{30 + 1.5}{9 + 10} = 30\cdot\frac{31.5}{19} \approx 49.7\ \text{s}$$

Notice that the integral time is longer than the dead time, and the proportional gain is only slightly above $1/K_p$.

```mermaid
flowchart LR
    A[Kp, tau, theta from step test] --> B[Compute r = theta over tau]
    B --> C[Select P, PI, or PID formula]
    C --> D[Compute Kc, Ti, Td]
    D --> E[Enter values with loop in Manual]
    E --> F[Switch to Auto and test SP step and load disturbance]
    F --> G{Overshoot and oscillation acceptable?}
    G -- No --> H[Detune: reduce Kc, lengthen Ti]
    H --> F
    G -- Yes --> I[Document]
```

#### Strengths and Weaknesses

| Aspect | Cohen–Coon |
| --- | --- |
| Strength | Handles larger $\theta/\tau$ better than classic Ziegler–Nichols open-loop |
| Strength | Fast load disturbance recovery |
| Strength | One step test, no closed-loop oscillation needed |
| Weakness | Quarter-amplitude decay gives overshoot and ringing |
| Weakness | Sensitive to model error because margins are small |
| Weakness | Poor on processes with very small or very large $\theta/\tau$ |
| Weakness | Not defined for integrating processes in the form above |

[Inference] Many practitioners report that Cohen–Coon is best suited to loops where $\theta/\tau$ lies between about 0.1 and 1, and that outside that range other methods perform better. This range is not a hard limit.

---

### Lambda Tuning

#### Background and Idea

Lambda tuning, also called **IMC-based tuning** (from Internal Model Control), is designed for **robustness and smoothness** and not for speed. It originates from the Internal Model Control framework developed in the 1980s and was popularized in process industries, particularly pulp and paper, where interacting loops and stable operation matter more than the fastest possible response.

The core idea: choose the **closed-loop time constant** $\lambda$ (the Greek letter lambda). The controller is then designed so that the closed loop behaves like a first-order lag with that time constant:

$$\frac{PV(s)}{SP(s)} \approx \frac{e^{-\theta s}}{\lambda s + 1}$$

The dead time cannot be removed by any controller, so it remains in the closed-loop response. The controller **cancels the process lag** and replaces it with a lag of the engineer's choosing.

#### Why It Is Popular in Practice

- **One tuning knob.** A single parameter sets the speed and the robustness.
- **No overshoot (for a well-identified model).** The response to a setpoint step is a smooth exponential approach.
- **Predictable interaction.** In a plant with many loops, each loop's closed-loop speed can be set deliberately, so slower loops do not fight faster ones.
- **Rational use of the model.** Settings link directly to physical process parameters.

#### Lambda Formulas for Self-Regulating Processes

The following results come from an IMC design with an FOPDT model and a PI controller, in the standard form:

| Controller | $K_c$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| PI | $\dfrac{\tau}{K_p\,(\lambda + \theta)}$ | $\tau$ | — |
| PID (with first-order Padé dead-time approximation) | $\dfrac{\tau + \theta/2}{K_p\,(\lambda + \theta/2)}$ | $\tau + \dfrac{\theta}{2}$ | $\dfrac{\tau\,\theta}{2\tau + \theta}$ |

[Inference] Different references express the PID version with different dead-time approximations, and so the coefficients can vary slightly. The PI form is the most widely used and the most consistent across sources.

**Key observations:**

- $T_i = \tau$ cancels the dominant process lag. This is the "pole-zero cancellation" at the heart of the method.
- A larger $\lambda$ gives a smaller $K_c$ and a slower, more robust loop.
- A smaller $\lambda$ gives a larger $K_c$ and a faster, less robust loop.

#### Lambda Formulas for Integrating Processes

For $G_p(s) = \dfrac{K_i\,e^{-\theta s}}{s}$ with a PI controller, a commonly cited set is:

$$K_c = \frac{2\lambda + \theta}{K_i\,(\lambda + \theta)^2}, \qquad T_i = 2\lambda + \theta$$

[Unverified] Several variants exist in the literature, and the exact forms depend on the design assumptions. A simpler form often quoted for loops with small dead time is:

$$K_c = \frac{2\lambda + \theta}{K_i\,(\lambda + \theta)^2}, \qquad T_i = 2\lambda + \theta$$

Both expressions above coincide, which indicates that this is the version in common use. Verify against the documentation of the specific tuning package or text before applying it.

For **level loops**, an important distinction exists:

- **Tight level control:** $\lambda$ small, the level is held near SP, and the outlet flow varies a lot.
- **Averaging level control:** $\lambda$ large, the level is allowed to swing within limits, and the outlet flow changes gently. This protects downstream units.

#### Choosing $\lambda$

$\lambda$ expresses a trade-off. Typical guidance:

| Goal | Typical choice of $\lambda$ |
| --- | --- |
| Aggressive but still safe | $\lambda \approx \theta$ to $2\theta$, but not below $\theta$ |
| General-purpose, smooth | $\lambda \approx \tau$ (the open-loop time constant) |
| Very smooth or averaging control | $\lambda \approx 3\tau$ or larger |
| Interacting loops that must not fight | Set $\lambda$ in the slower loop to about 3 to 5 times that of the faster loop |

[Unverified] These ratios are widely quoted rules of thumb from industrial practice and are not rigorous limits. A robustness rule frequently cited is $\lambda \ge 3\theta$ for good stability margins on uncertain models, and $\lambda \ge \theta$ as an absolute lower limit.

The **closed-loop settling time** is approximately $4\lambda + \theta$ for a first-order closed-loop response, so $\lambda$ can also be chosen from a required settling time:

$$\lambda \approx \frac{t_{settle} - \theta}{4}$$

(using the usual approximation that a first-order response reaches about 98 % of its final value after $4$ time constants).

#### Worked Example: PI for the Heated Tank

Using $K_p = 2.0$, $\tau = 100\ \text{s}$, $\theta = 10\ \text{s}$. Choose $\lambda = \tau = 100\ \text{s}$.

$$K_c = \frac{100}{2.0\,(100 + 10)} = \frac{100}{220} \approx 0.45\ \%/°C$$



$$T_i = 100\ \text{s}$$

Expected settling time about $4 \times 100 + 10 = 410\ \text{s}$.

For a faster loop, choose $\lambda = 3\theta = 30\ \text{s}$:

$$K_c = \frac{100}{2.0\,(30 + 10)} = \frac{100}{80} = 1.25\ \%/°C$$



$$T_i = 100\ \text{s}$$

Expected settling time about $4 \times 30 + 10 = 130\ \text{s}$.

Notice that **only $K_c$ changes** between the two designs. $T_i$ stays at $\tau$ for any $\lambda$.

#### Effect of $\lambda$ on Tuning

| $\lambda$ (s) | $K_c$ (%/°C) | $T_i$ (s) | Approx. settling time (s) | Character |
| --- | --- | --- | --- | --- |
| 10 | 2.50 | 100 | 50 | Very fast, little robustness margin |
| 30 | 1.25 | 100 | 130 | Fast, good margin |
| 100 | 0.45 | 100 | 410 | Smooth, general purpose |
| 300 | 0.16 | 100 | 1210 | Very smooth, slow |

The first row uses $\lambda = \theta$, which sits at the lower limit mentioned above. [Inference] At this setting a model error of a few tens of percent in dead time or gain may be enough to cause oscillation.

```mermaid
flowchart TD
    A[Kp, tau, theta identified] --> B[Decide required closed-loop speed]
    B --> C[Choose lambda]
    C --> D{lambda at least 3 times theta?}
    D -- No --> E[Increase lambda for robustness, or accept reduced margin knowingly]
    E --> C
    D -- Yes --> F[Compute Kc = tau over Kp times lambda plus theta]
    F --> G[Set Ti = tau]
    G --> H[Enter values in Manual, switch to Auto]
    H --> I[Test SP step and load disturbance]
    I --> J{Response too slow or too fast?}
    J -- Too slow --> K[Decrease lambda]
    K --> C
    J -- Too fast or oscillatory --> L[Increase lambda]
    L --> C
    J -- Acceptable --> M[Document]
```

---

### Comparing Cohen–Coon and Lambda

| Aspect | Cohen–Coon | Lambda (IMC) |
| --- | --- | --- |
| Design target | Quarter-amplitude decay | Chosen first-order closed loop |
| Tuning parameters chosen by user | None | $\lambda$ |
| Setpoint response | Overshoot, oscillatory | Smooth, no overshoot (with accurate model) |
| Load disturbance rejection | Fast | Slower, depends on $\lambda$ |
| Robustness to model error | Low | High for large $\lambda$ |
| $T_i$ | Related to $\theta$ | Equal to $\tau$ (PI) |
| Integrating processes | Not covered | Covered by separate formulas |
| Typical use | Fast disturbance recovery where overshoot is tolerable | Multi-loop plants, quality-sensitive processes, level averaging |
| Wear on actuator | Higher | Lower |

The two methods give different answers because they pursue different goals. Cohen–Coon asks "how quickly can this loop recover?", while lambda asks "how quickly do I want this loop to respond?".

**Cross-method comparison on the heated-tank example** ($K_p = 2.0$, $\tau = 100\ \text{s}$, $\theta = 10\ \text{s}$):

| Method | $K_c$ | $T_i$ (s) | $T_d$ (s) |
| --- | --- | --- | --- |
| Ziegler–Nichols open-loop PID | $\dfrac{1.2 \times 100}{2.0 \times 10} = 6.0$ | 20 | 5 |
| Cohen–Coon PID | 6.79 | 23.6 | 3.57 |
| Cohen–Coon PI | 4.54 | 27.5 | — |
| Lambda PI, $\lambda = 30$ s | 1.25 | 100 | — |
| Lambda PI, $\lambda = 100$ s | 0.45 | 100 | — |

The Cohen–Coon and Ziegler–Nichols values are close for this easy loop ($r = 0.1$), and both are much more aggressive than lambda.

---

### Setpoint Weighting and Two-Degree-of-Freedom Considerations

Lambda tuning with $T_i = \tau$ produces a PI controller whose **zero** can create a small overshoot on setpoint steps, particularly when the real process differs from the model. A common correction is **setpoint weighting**: the proportional term acts on $b\,SP - PV$ with $b < 1$ (typically 0.5 to 1), which reduces overshoot without changing the disturbance response.

$$u(t) = K_c\left[b\,SP(t) - PV(t)\right] + \frac{K_c}{T_i}\int_0^t \left[SP(\tau) - PV(\tau)\right]d\tau$$

The same technique is useful for Cohen–Coon settings, because the aggressive gain tends to produce a large proportional kick on a setpoint change.

---

### Structured Text Implementation

The following IEC 61131-3 function block computes FOPDT-based settings for Cohen–Coon (P, PI, PID) and lambda (PI). It is a teaching example. A production version needs range checks, operator confirmation before writing to a live PID block, and a log of the values applied.

```pascal
FUNCTION_BLOCK FB_CC_Lambda_Calc
VAR_INPUT
    Method      : INT;    // 1 = Cohen-Coon, 2 = Lambda (self-regulating)
    ControlType : INT;    // 1 = P, 2 = PI, 3 = PID (Cohen-Coon); lambda uses PI only
    Kp          : REAL;   // process gain, PV units per % OUT
    Tau         : REAL;   // time constant, seconds
    Theta       : REAL;   // dead time, seconds
    Lambda      : REAL;   // desired closed-loop time constant, seconds (method 2)
END_VAR
VAR_OUTPUT
    Kc          : REAL;
    Ti          : REAL;   // 0 = not used
    Td          : REAL;   // 0 = not used
    Valid       : BOOL;
END_VAR
VAR
    r           : REAL;
    kpAbs       : REAL;
END_VAR

Valid := FALSE;
Kc := 0.0;
Ti := 0.0;
Td := 0.0;

// Parameter validation
IF (Kp = 0.0) OR (Tau <= 0.0) OR (Theta <= 0.0) THEN
    RETURN;
END_IF;

kpAbs := ABS(Kp);   // controller action (direct/reverse) is set separately
r := Theta / Tau;

IF Method = 1 THEN
    // Cohen-Coon
    CASE ControlType OF
        1:  Kc := (1.0 / kpAbs) * (Tau / Theta) * (1.0 + r / 3.0);
        2:  Kc := (1.0 / kpAbs) * (Tau / Theta) * (0.9 + r / 12.0);
            Ti := Theta * (30.0 + 3.0 * r) / (9.0 + 20.0 * r);
        3:  Kc := (1.0 / kpAbs) * (Tau / Theta) * (4.0 / 3.0 + r / 4.0);
            Ti := Theta * (32.0 + 6.0 * r) / (13.0 + 8.0 * r);
            Td := 4.0 * Theta / (11.0 + 2.0 * r);
    ELSE
        RETURN;
    END_CASE;
    Valid := TRUE;

ELSIF Method = 2 THEN
    // Lambda tuning, PI form
    IF Lambda <= 0.0 THEN
        RETURN;
    END_IF;
    Kc := Tau / (kpAbs * (Lambda + Theta));
    Ti := Tau;
    Valid := TRUE;
END_IF;

END_FUNCTION_BLOCK
```

**Usage Notes**

- The block uses `ABS(Kp)` so that $K_c$ is positive. Set the direct or reverse action in the PID block according to the sign of the process gain.
- The result assumes the **standard (ideal)** PID form. Convert if the target block uses the parallel or series form, using $K_i = K_c/T_i$ and $K_d = K_c T_d$ for the parallel form.
- Check that the time units of $T_i$ and $T_d$ match what the PID block expects (seconds versus minutes).
- Enter the values only with the loop in **Manual**, and use bumpless transfer when switching to Auto.

---

### Complete Worked Case: Tuning a Temperature Loop with Both Methods

A reverse acting temperature loop on a jacketed vessel. All values are illustrative.

**Step 1. Verify.** Action confirmed by a manual step. Output limits 0–100 %. Anti-windup enabled. Valve stroke tested and found free of stiction.

**Step 2. Step test.** From a steady state, OUT is raised from 35 % to 45 %. The PV rises from 50.0 °C and settles at 62.0 °C.

| Reading | Value |
| --- | --- |
| $\Delta PV$ | 12.0 °C |
| 28.3 % level (3.40 °C rise) reached at | 33 s |
| 63.2 % level (7.58 °C rise) reached at | 63 s |

**Step 3. Identify.**

$$K_p = \frac{12.0}{10} = 1.2\ °C/\%$$



$$\tau = 1.5\,(63 - 33) = 45\ \text{s}$$



$$\theta = 63 - 45 = 18\ \text{s}$$



$$r = \frac{18}{45} = 0.4$$

**Step 4. Cohen–Coon PI.**

$$K_c = \frac{1}{1.2}\cdot\frac{45}{18}\left(0.9 + \frac{0.4}{12}\right) = 2.0833 \times 0.9333 \approx 1.94$$



$$T_i = 18\cdot\frac{30 + 1.2}{9 + 8} = 18\cdot\frac{31.2}{17} \approx 33.0\ \text{s}$$

**Step 5. Lambda PI.** The process cannot afford overshoot (product quality), so $\lambda = 3\theta = 54\ \text{s}$ is chosen.

$$K_c = \frac{45}{1.2\,(54 + 18)} = \frac{45}{86.4} \approx 0.52$$



$$T_i = 45\ \text{s}$$

Expected closed-loop settling time about $4 \times 54 + 18 = 234\ \text{s}$.

**Step 6. Test.**

| Observation (illustrative) | Cohen–Coon PI | Lambda PI |
| --- | --- | --- |
| Setpoint step response | Fast, overshoot of about 20 % | Smooth, no visible overshoot |
| Settling time | About 120 s | About 230 s |
| Load disturbance recovery | Quick | Slower |
| OUT movement | Active | Gentle |

**Step 7. Decide.** The process specification forbids overshoot, so lambda is selected. The team documents $\lambda$, the identified model, the final settings, and the trend screenshots.

---

### Detuning, Validation, and Robustness

- **Validate the model first.** Compare the model's predicted response with the recorded step. A large mismatch means the settings will not behave as predicted.
- **Test both setpoint and load disturbances.** Lambda is often tuned for setpoint response, but disturbance recovery may matter more in the plant.
- **Test at several operating points.** Nonlinear processes change $K_p$, $\tau$, and $\theta$ with load. If the values differ greatly, consider gain scheduling.
- **Use the most conservative case.** For a loop whose dead time varies, use the **largest** $\theta$ in the formulas.
- **Leave margin for later changes.** Valve wear, fouling, and pump changes alter the process gain over time.
- **Re-tune after hardware changes.** Replacing a valve, sensor, or pump changes the process model.

[Inference] A loop tuned with $\lambda = 3\theta$ tolerates substantial model error, while a loop tuned near $\lambda = \theta$ may begin to oscillate with modest errors. Test the margin deliberately by temporarily increasing $K_c$ by 50 % to see whether the loop stays stable, and then restore the original value.

---

### Common Pitfalls

- **Wrong controller action.** The loop saturates regardless of the method. Verify action first.
- **Poor model identification.** Noise, a disturbance during the test, or an unsettled process gives wrong $K_p$, $\tau$, and $\theta$.
- **Too small a step.** The response is buried in noise, and the estimated dead time is unreliable.
- **Too large a step.** The process leaves its linear range, and the parameters describe a different operating condition.
- **Mixing units.** Confusing seconds with minutes yields integral action wrong by a factor of 60.
- **Applying self-regulating formulas to an integrating process.** A level loop with an outlet pump does not settle, so use the integrating-process formulas.
- **Choosing $\lambda$ below $\theta$.** The loop would then try to respond faster than its own dead time allows, which gives a fragile loop.
- **Ignoring algorithm form.** Series, parallel, and ideal forms need different parameters. Convert before entering the values.
- **Expecting lambda to reject disturbances quickly.** Large $\lambda$ is slow to correct disturbances as well as setpoint changes.
- **Expecting Cohen–Coon to be smooth.** The method accepts quarter-amplitude decay by design.
- **Treating the formulas as final.** Both methods give starting values to be verified on the real loop.
- **Stiction misread as dynamics.** A sticking valve produces dead time and limit cycles that no tuning formula removes.

---

### Checkpoints

**Checkpoint 1.** A step test gives $K_p = 0.8$, $\tau = 40\ \text{s}$, and $\theta = 4\ \text{s}$. What are the Cohen–Coon PI settings?

*Answer:* $r = 0.1$. $K_c = \dfrac{1}{0.8}\cdot\dfrac{40}{4}\left(0.9 + \dfrac{0.1}{12}\right) = 12.5 \times 0.9083 \approx 11.35$. $T_i = 4\cdot\dfrac{30.3}{11} \approx 11.0\ \text{s}$.

**Checkpoint 2.** For the same process, what are the lambda PI settings with $\lambda = 12\ \text{s}$ (that is, $3\theta$)?

*Answer:* $K_c = \dfrac{40}{0.8\,(12 + 4)} = \dfrac{40}{12.8} = 3.125$. $T_i = 40\ \text{s}$.

**Checkpoint 3.** In lambda tuning, what happens to $K_c$ and $T_i$ if $\lambda$ is doubled?

*Answer:* $K_c$ decreases because $\lambda$ appears in the denominator, and $T_i$ stays equal to $\tau$ because it does not depend on $\lambda$.

**Checkpoint 4.** Why does lambda tuning set $T_i = \tau$ for a self-regulating process?

*Answer:* The integral time cancels the dominant process lag in the controller design. This leaves a closed loop that behaves like a first-order response with the chosen time constant, plus the unavoidable dead time.

**Checkpoint 5.** A level loop should smooth the outlet flow to a downstream unit. Should $\lambda$ be small or large?

*Answer:* Large. A large $\lambda$ gives a small $K_c$, so the level may swing while the outlet flow changes gently (averaging level control).

**Checkpoint 6.** Which method is better suited to a plant where several interacting loops must not fight each other, and why?

*Answer:* Lambda tuning, because the closed-loop speed of each loop can be set deliberately through $\lambda$, with slower loops given larger $\lambda$.

**Checkpoint 7.** After applying Cohen–Coon settings, the loop overshoots by 30 % on setpoint steps but recovers quickly from load disturbances. Name two adjustments that reduce the overshoot without ruining disturbance rejection.

*Answer:* Apply setpoint weighting (for example $b = 0.5$) or a setpoint ramp, which soften the response to setpoint changes without changing the disturbance response. Reducing $K_c$ is a further option, at the cost of slower disturbance recovery.

---

**Conclusion**

Cohen–Coon and lambda tuning both turn a first-order-plus-dead-time model into PID settings, but they pursue different goals. Cohen–Coon applies fixed formulas that target quick disturbance recovery with quarter-amplitude decay, and it works best on loops with moderate dead time. Lambda tuning gives the engineer one parameter, the closed-loop time constant, that sets the trade-off between speed and robustness, and it yields smooth, predictable, non-oscillatory responses. A reliable step test, a verified model, and validation against realistic disturbances matter more than the choice of formula.

**Next Steps**

- FOPDT and second-order model identification from noisy data
- Internal Model Control (IMC) design in depth
- Tuning rules for integrating and unstable processes
- Dead-time compensation (Smith predictor)
- Setpoint weighting and two-degree-of-freedom PID
- Gain scheduling for nonlinear processes
- Gain margin, phase margin, and sensitivity peak (robustness measures)
- Level loop tuning for averaging control
- Tyreus–Luyben, SIMC, and other modern tuning rules
- Loop performance monitoring and valve diagnostics