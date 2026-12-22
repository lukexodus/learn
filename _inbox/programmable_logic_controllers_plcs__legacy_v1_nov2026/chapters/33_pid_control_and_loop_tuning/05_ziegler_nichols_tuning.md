## Ziegler Nichols Tuning

### Prerequisites

Ziegler–Nichols tuning depends on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller, and the tuning procedure is otherwise identical.
- **PID controller:** a controller whose output combines a proportional term (reacts to present error), an integral term (accumulates past error to remove offset), and a derivative term (reacts to the rate of change).
- **Proportional gain ($K_c$), integral time ($T_i$), derivative time ($T_d$):** the three tuning parameters in the standard (ideal, non-interacting) form:

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

- **Dead time ($\theta$):** the delay between a change in OUT and the first visible response in PV.
- **Time constant ($\tau$):** how quickly the PV approaches its final value after dead time has elapsed. After one time constant, a first-order response has covered about 63.2 % of its total change.
- **Process gain ($K_p$):** the steady-state change in PV per unit change in OUT.
- **First-order-plus-dead-time (FOPDT) model:** a simple process description using $K_p$, $\tau$, and $\theta$:

$$G_p(s) = \frac{K_p\,e^{-\theta s}}{\tau s + 1}$$

- **Sustained oscillation:** a closed-loop response in which the PV cycles with constant amplitude. This marks the edge of stability.
- **Controller action:** direct or reverse acting. It must be set correctly before any tuning, or the loop will saturate regardless of the gains.

**Key Points**

- Ziegler–Nichols (ZN) tuning provides **starting values** for $K_c$, $T_i$, and $T_d$ from two measured quantities of the process.
- ZN is a family of two methods: the **closed-loop (ultimate gain) method** and the **open-loop (reaction curve) method**.
- The settings target a roughly **quarter-amplitude decay** response, which is a fast but lively response.

---

### Concrete Example First

A tank temperature loop runs under P-only control. Raising $K_c$ step by step with a small setpoint change each time gives the following pattern.

| $K_c$ (%/°C) | Observed behavior |
| --- | --- |
| 2 | Slow approach, steady offset |
| 5 | Faster approach, one overshoot, quick damping |
| 8 | Several decaying oscillations |
| 10 | Oscillation with constant amplitude, period of 60 s |

[Inference] These numbers illustrate the typical pattern and are not recorded data. At $K_c = 10$ the loop sits on the edge of stability. ZN takes exactly two numbers from this observation, the gain at sustained oscillation (10) and the oscillation period (60 s), and converts them into PID settings by fixed formulas.

---

### Background and Purpose

John G. Ziegler and Nathaniel B. Ichols published these tuning rules in 1942. They were developed empirically, from experiments on typical industrial processes. The aim was a **practical recipe** that a technician could apply with a stopwatch and a trend recorder, without needing a mathematical model of the process.

The design target is **quarter-amplitude damping (QAD)**: each successive PV peak after a disturbance is about one quarter of the previous peak.

$$\frac{A_2}{A_1} \approx \frac{1}{4}$$

QAD gives fast disturbance recovery. It was chosen for disturbance rejection and not for smooth setpoint tracking, so ZN tuning typically shows more overshoot than many applications accept.

---

### Method 1: Closed-Loop (Ultimate Gain) Method

This is also called the **ultimate sensitivity method** or the **continuous cycling method**.

#### Key Definitions

- **Ultimate gain ($K_u$):** the proportional gain at which the closed loop with P-only control oscillates with constant amplitude.
- **Ultimate period ($P_u$):** the time for one full cycle of that oscillation, measured peak to peak.

A useful link to frequency response: $K_u$ is the reciprocal of the process magnitude at the frequency where the phase lag reaches $-180°$, and $P_u = 2\pi / \omega_u$ where $\omega_u$ is that frequency. This is the **critical (phase crossover) point** of the loop.

#### Procedure

1. Put the process at a steady operating point, with the controller in Manual.
2. Disable integral and derivative action. Set $T_i$ to its maximum (or integral gain to zero) and $T_d = 0$.
3. Set a small $K_c$ and switch to Auto.
4. Apply a small setpoint step or disturbance and watch the PV trend.
5. Increase $K_c$ in steps, repeating the disturbance each time, and wait for the response to settle between steps.
6. When the PV oscillates with **constant amplitude**, record $K_u$.
7. Measure $P_u$ from the trend by timing several peaks and averaging.
8. Reduce $K_c$ well below $K_u$ immediately to stop the oscillation.
9. Compute the controller settings from the table.

```mermaid
flowchart TD
    A[Steady process, controller in Manual] --> B[Set Ti to max and Td to 0]
    B --> C[Set small Kc and switch to Auto]
    C --> D[Apply small SP step]
    D --> E{Constant-amplitude oscillation?}
    E -- No, decaying --> F[Increase Kc]
    F --> D
    E -- No, growing --> G[Reduce Kc slightly]
    G --> D
    E -- Yes --> H[Record Ku and measure Pu]
    H --> I[Reduce Kc to a safe value]
    I --> J[Compute Kc, Ti, Td from table]
    J --> K[Apply, test, and detune if needed]
```

#### Classic ZN Closed-Loop Settings

| Controller | $K_c$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5\,K_u$ | — | — |
| PI | $0.45\,K_u$ | $P_u / 1.2 \approx 0.83\,P_u$ | — |
| PID | $0.6\,K_u$ | $P_u / 2 = 0.5\,P_u$ | $P_u / 8 = 0.125\,P_u$ |

In terms of gains for the **parallel** form, with $K_i = K_c / T_i$ and $K_d = K_c T_d$:

| Controller | $K_p$ | $K_i$ | $K_d$ |
| --- | --- | --- | --- |
| PID | $0.6\,K_u$ | $1.2\,K_u / P_u$ | $0.075\,K_u P_u$ |

#### Worked Example

A pressure loop reaches sustained oscillation at $K_u = 6\ \%/\text{kPa}$ with $P_u = 40\ \text{s}$.

**PID settings:**

$$K_c = 0.6 \times 6 = 3.6\ \%/\text{kPa}$$



$$T_i = \frac{40}{2} = 20\ \text{s}$$



$$T_d = \frac{40}{8} = 5\ \text{s}$$

**PI settings:**

$$K_c = 0.45 \times 6 = 2.7\ \%/\text{kPa}$$



$$T_i = \frac{40}{1.2} \approx 33.3\ \text{s}$$

**P settings:**

$$K_c = 0.5 \times 6 = 3.0\ \%/\text{kPa}$$

#### Reading the Result

For the PID case, the integral action term contributes $K_c / T_i = 0.18\ \%/(\text{kPa}\cdot\text{s})$ and the derivative term contributes $K_c T_d = 18\ \%\cdot\text{s}/\text{kPa}$ in parallel form. These conversions matter when entering the values into a block that uses parallel gains.

---

### Method 2: Open-Loop (Reaction Curve) Method

This method uses a single open-loop step test and avoids driving the loop to its stability limit.

#### Procedure

1. Wait until the process is steady, with the controller in **Manual**.
2. Apply a step change $\Delta OUT$ (typically 5–10 % of the output range).
3. Record the PV trend until it settles or its shape is clear.
4. Draw the **tangent at the steepest point** (the inflection point) of the S-shaped response.
5. Read two values from the tangent line:
   - **$L$ (apparent dead time):** the time from the step to where the tangent crosses the initial PV level.
   - **$T$ (the time to rise):** the time from the tangent's crossing of the initial level to its crossing of the final PV level.
6. Compute the **process gain** $K_p = \Delta PV / \Delta OUT$.
7. Define the **reaction rate** $R = \dfrac{K_p}{T}$, or equivalently $a = \dfrac{K_p\,L}{T}$ in the dimensionless form.
8. Compute the settings from the table.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 360" width="660" height="360" font-family="Arial, sans-serif" font-size="13">
<text x="330" y="24" text-anchor="middle" font-weight="bold" font-size="15">ZN Reaction Curve and Tangent Construction (svg_diagram)</text>
<line x1="70" y1="300" x2="620" y2="300" stroke="#333333" stroke-width="2" />
<line x1="70" y1="300" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="345" y="338" text-anchor="middle" fill="#000000">Time</text>
<text x="24" y="175" fill="#000000" transform="rotate(-90 24,175)">PV</text>
<line x1="70" y1="280" x2="620" y2="280" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="612" y="296" text-anchor="end" fill="#000000">initial PV</text>
<line x1="70" y1="90" x2="620" y2="90" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="612" y="82" text-anchor="end" fill="#000000">final PV</text>
<line x1="130" y1="300" x2="130" y2="280" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="130" y="316" text-anchor="middle" fill="#000000">step</text>
<path d="M70,280 L130,280 C170,280 200,268 235,235 C275,195 310,150 350,125 C400,98 460,92 620,90" fill="none" stroke="#1a73e8" stroke-width="3" />
<line x1="190" y1="300" x2="400" y2="60" stroke="#d93025" stroke-width="2" stroke-dasharray="7,4" />
<text x="405" y="62" fill="#d93025">tangent at inflection</text>
<line x1="130" y1="262" x2="213" y2="262" stroke="#188038" stroke-width="3" />
<text x="170" y="254" text-anchor="middle" fill="#188038">L</text>
<line x1="213" y1="244" x2="355" y2="244" stroke="#8430ce" stroke-width="3" />
<text x="285" y="236" text-anchor="middle" fill="#8430ce">T</text>
</svg>

The illustration is schematic. It shows the construction and is not data from a real loop. Hand-drawn tangents introduce reading error, and the estimate of $L$ and $T$ depends strongly on where the inflection point is placed.

#### Classic ZN Open-Loop Settings

Using the dimensionless quantity $a = \dfrac{K_p\,L}{T}$ (process gain times dead time over rise time):

| Controller | $K_c$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\dfrac{1}{a}$ | — | — |
| PI | $\dfrac{0.9}{a}$ | $3.33\,L$ | — |
| PID | $\dfrac{1.2}{a}$ | $2\,L$ | $0.5\,L$ |

Written directly in terms of the FOPDT parameters, where $\tau \approx T$ and $\theta \approx L$:

$$K_c^{\text{PID}} = \frac{1.2\,\tau}{K_p\,\theta}$$



$$T_i = 2\,\theta, \qquad T_d = 0.5\,\theta$$

[Inference] The tangent method values $L$ and $T$ are not identical to the FOPDT parameters $\theta$ and $\tau$ obtained by the 63.2 % method, though they are used interchangeably in many references. Different identification choices yield noticeably different tunings, so state which method was used.

```mermaid
flowchart LR
    A[Controller in Manual, steady process] --> B[Step OUT by 5 to 10 percent]
    B --> C[Record PV until shape is clear]
    C --> D[Draw tangent at inflection point]
    D --> E[Read L and T, compute Kp]
    E --> F[Compute a = Kp times L over T]
    F --> G[Apply ZN open-loop table]
    G --> H[Switch to Auto and verify]
```

#### Worked Example

A heater step test with $\Delta OUT = 10\ \%$ yields $\Delta PV = 20\ °C$, with $L = 8\ \text{s}$ and $T = 64\ \text{s}$.

$$K_p = \frac{20}{10} = 2.0\ \frac{°C}{\%}$$



$$a = \frac{K_p\,L}{T} = \frac{2.0 \times 8}{64} = 0.25$$

**PID settings:**

$$K_c = \frac{1.2}{0.25} = 4.8\ \%/°C$$



$$T_i = 2 \times 8 = 16\ \text{s}$$



$$T_d = 0.5 \times 8 = 4\ \text{s}$$

**PI settings:**

$$K_c = \frac{0.9}{0.25} = 3.6\ \%/°C$$



$$T_i = 3.33 \times 8 \approx 26.6\ \text{s}$$

A cross-check with the FOPDT form: $\dfrac{1.2 \times 64}{2.0 \times 8} = 4.8$, which matches because the example uses $\tau = T$ and $\theta = L$.

---

### Comparison of the Two Methods

| Aspect | Closed-loop (ultimate gain) | Open-loop (reaction curve) |
| --- | --- | --- |
| Controller mode during test | Auto, P-only | Manual |
| Risk to process | Higher (driven to the edge of stability) | Lower |
| Test duration | Can be long (many gain steps) | One step, but must run to settle |
| Measured quantities | $K_u$, $P_u$ | $K_p$, $L$, $T$ |
| Sensitivity to measurement noise | Moderate | High (tangent drawing) |
| Applicability to integrating processes | Works if oscillation can be reached | Needs a modified approach |
| Disturbance sensitivity during test | Moderate | High (any drift corrupts the curve) |

---

### Extended Rule Variants

Because classic ZN gives lively responses, several variants soften the result. [Unverified] The multipliers below are commonly cited in tuning references. Check them against a trusted source before use, because different books list slightly different values.

| Variant | $K_c$ | $T_i$ | $T_d$ | Intended behavior |
| --- | --- | --- | --- | --- |
| Classic PID | $0.6\,K_u$ | $0.5\,P_u$ | $0.125\,P_u$ | Quarter-amplitude decay |
| Some overshoot | $0.33\,K_u$ | $0.5\,P_u$ | $0.33\,P_u$ | Reduced overshoot |
| No overshoot | $0.2\,K_u$ | $0.5\,P_u$ | $0.33\,P_u$ | Minimal overshoot, slower |
| Tyreus–Luyben PI | $0.31\,K_u$ | $2.2\,P_u$ | — | Increased robustness |
| Tyreus–Luyben PID | $0.45\,K_u$ | $2.2\,P_u$ | $P_u / 6.3$ | Increased robustness |

**Key Points**

- The "some overshoot" and "no overshoot" rows are often called the **Pessen** or **Åström–Hägglund** style modifications, but naming differs between sources.
- The Tyreus–Luyben values suit processes with significant dead time, where the classic ZN gives poor damping.

---

### Algorithm Form and Unit Conversion

ZN settings apply to the **standard (ideal, non-interacting)** form. Many controllers use a different form, so the values often need conversion.

| Form | Equation | Parameters |
| --- | --- | --- |
| Standard / ideal | $u = K_c\left[e + \dfrac{1}{T_i}\int e\,dt + T_d\dfrac{de}{dt}\right]$ | $K_c$, $T_i$, $T_d$ |
| Parallel | $u = K_p e + K_i\int e\,dt + K_d\dfrac{de}{dt}$ | $K_p = K_c$, $K_i = K_c/T_i$, $K_d = K_c T_d$ |
| Series (interacting) | $u = K_c'\left(1 + \dfrac{1}{T_i' s}\right)(1 + T_d' s)\,e$ | $K_c'$, $T_i'$, $T_d'$ |

Conversion from the ideal form to the series form, valid when $T_i \ge 4\,T_d$:

$$T_i' = \frac{T_i}{2}\left(1 + \sqrt{1 - \frac{4T_d}{T_i}}\right)$$



$$T_d' = \frac{T_i}{2}\left(1 - \sqrt{1 - \frac{4T_d}{T_i}}\right)$$



$$K_c' = \frac{K_c}{2}\left(1 + \sqrt{1 - \frac{4T_d}{T_i}}\right)$$

The classic ZN PID ratio is $T_d / T_i = 0.125 / 0.5 = 0.25$, so $4T_d/T_i = 1$ and the square root equals zero. The series conversion then gives $T_i' = T_d' \cdot 1 = 0.25\,P_u$ with $K_c' = 0.5 \times K_c$, an exact boundary case. [Inference] Because it sits at the limit of validity, small numerical differences can push the conversion into an invalid region, so confirm the conversion with the block documentation.

Other conversions that frequently cause errors:

- **Proportional band to gain:** $K_c = 100 / PB\ (\%)$ when error and output are expressed in percent of span.
- **Integral time to reset rate:** repeats per minute $= 60 / T_i$ when $T_i$ is in seconds.
- **Engineering units to percent of span:** if the controller works on percent-of-span error, then $K_c$ must be scaled by $\dfrac{\text{OUT span}}{\text{PV span}}$ in the appropriate units.

---

### Why Classic Settings Are Aggressive

The PID gain $0.6\,K_u$ leaves a **gain margin** of only about $1/0.6 \approx 1.67$ (roughly 4.4 dB), because the controller is operating at 60 % of the gain that causes instability. Classic guidance for robust loops is a gain margin of at least about 2 and a phase margin of about 30–60°. [Inference] The reduced margins explain the oscillatory behavior commonly observed with ZN settings, and they make the loop sensitive to changes in process gain or dead time. The controller's own phase contribution also adds lag at $\omega_u$, which can reduce the effective margin further.

A practical consequence: if the process gain later increases by about 65 %, the loop would be at the edge of instability. Valve wear, heat-exchanger fouling, and operating-point changes can alter the gain by comparable amounts.

```mermaid
flowchart TD
    A[ZN settings computed] --> B[Test with SP step and load disturbance]
    B --> C{Overshoot and oscillation acceptable?}
    C -- Yes --> D[Document and finish]
    C -- No --> E[Reduce Kc by 20 to 50 percent]
    E --> F{Still oscillatory?}
    F -- Yes --> G[Lengthen Ti or reduce Td]
    F -- No --> H{Response too slow?}
    G --> B
    H -- Yes --> I[Increase Kc slightly]
    H -- No --> D
    I --> B
```

---

### Detuning After ZN

A common practice is to apply ZN values and then detune them in small steps:

1. Multiply $K_c$ by a factor between 0.5 and 0.8.
2. Lengthen $T_i$ by 20–50 % if oscillation persists.
3. Reduce or remove $T_d$ if the output is noisy.
4. Add **setpoint weighting** or a **setpoint ramp** so setpoint changes do not produce overshoot from the proportional and derivative terms.
5. Retest with both a setpoint step and a load disturbance.

[Unverified] The ranges in the list are rules of thumb from practice. Suitable values depend on the process and the performance requirement.

---

### Structured Text Implementation

The following IEC 61131-3 function block computes ZN settings from measured $K_u$ and $P_u$ (closed-loop) or from $K_p$, $L$, and $T$ (open-loop). It is a teaching example. A production version needs range checks, operator confirmation before writing to a live PID block, and a record of the values applied.

```pascal
FUNCTION_BLOCK FB_ZN_Calc
VAR_INPUT
    Method     : INT;     // 1 = closed-loop (Ku, Pu), 2 = open-loop (Kp, L, T)
    ControlType: INT;     // 1 = P, 2 = PI, 3 = PID
    Ku         : REAL;    // ultimate gain (method 1)
    Pu         : REAL;    // ultimate period, seconds (method 1)
    Kp         : REAL;    // process gain (method 2)
    L          : REAL;    // apparent dead time, seconds (method 2)
    T          : REAL;    // time to rise, seconds (method 2)
END_VAR
VAR_OUTPUT
    Kc         : REAL;    // controller gain
    Ti         : REAL;    // integral time, seconds (0 = not used)
    Td         : REAL;    // derivative time, seconds (0 = not used)
    Valid      : BOOL;
END_VAR
VAR
    a          : REAL;
END_VAR

Valid := FALSE;
Kc := 0.0;
Ti := 0.0;
Td := 0.0;

IF Method = 1 THEN
    // Closed-loop ultimate gain method
    IF (Ku <= 0.0) OR (Pu <= 0.0) THEN
        RETURN;
    END_IF;
    CASE ControlType OF
        1: Kc := 0.5 * Ku;
        2: Kc := 0.45 * Ku;
           Ti := Pu / 1.2;
        3: Kc := 0.6 * Ku;
           Ti := Pu / 2.0;
           Td := Pu / 8.0;
    ELSE
        RETURN;
    END_CASE;
    Valid := TRUE;

ELSIF Method = 2 THEN
    // Open-loop reaction curve method
    IF (Kp = 0.0) OR (L <= 0.0) OR (T <= 0.0) THEN
        RETURN;
    END_IF;
    a := ABS(Kp) * L / T;
    CASE ControlType OF
        1: Kc := 1.0 / a;
        2: Kc := 0.9 / a;
           Ti := 3.33 * L;
        3: Kc := 1.2 / a;
           Ti := 2.0 * L;
           Td := 0.5 * L;
    ELSE
        RETURN;
    END_CASE;
    Valid := TRUE;
END_IF;

END_FUNCTION_BLOCK
```

**Usage Notes**

- The block uses `ABS(Kp)` so that the gain magnitude is positive. The controller action (direct or reverse) is set separately in the PID block, according to the sign of the process gain.
- Check the algorithm form of the target PID block and convert the result if needed.
- Apply the computed values only with the loop in **Manual**, then transfer to Auto with a bumpless transfer feature enabled.

---

### Complete Worked Case: From Test to Final Settings

A reverse acting temperature loop is tuned using the closed-loop method. All values are illustrative.

**Step 1. Prepare.** Action verified by a manual step test. Output limits 0–100 %. Anti-windup enabled. $T_i$ at maximum, $T_d = 0$.

**Step 2. Find the ultimate point.**

| $K_c$ | Observation after a 2 °C SP step |
| --- | --- |
| 1.0 | Slow, steady offset |
| 2.0 | One small overshoot, rapid damping |
| 4.0 | Three decaying cycles |
| 6.0 | Slowly decaying cycles |
| 7.0 | Nearly constant amplitude |
| 7.5 | Constant amplitude, period measured over 5 cycles = 90 s |

Result: $K_u = 7.5\ \%/°C$, $P_u = 90\ \text{s}$.

**Step 3. Compute classic PID.**

$$K_c = 0.6 \times 7.5 = 4.5\ \%/°C$$



$$T_i = \frac{90}{2} = 45\ \text{s}$$



$$T_d = \frac{90}{8} = 11.25\ \text{s}$$

**Step 4. Test.** The setpoint step shows about 35 % overshoot and two noticeable oscillations. OUT is noisy.

**Step 5. Detune.**

| Change | Result |
| --- | --- |
| $K_c$ from 4.5 to 3.0 | Overshoot falls to about 15 % |
| $T_d$ from 11.25 s to 5 s, PV filter added | OUT noise reduced |
| Setpoint weighting on the proportional term (b = 0.6) | Overshoot on SP steps under 5 %, disturbance response unchanged |

**Step 6. Validate.** A load disturbance recovers in a time similar to the classic tuning with far less ringing. The final settings and the trend are documented.

---

### Practical Limitations and Cautions

- **Safety of the closed-loop test.** Driving a loop to sustained oscillation may be unacceptable for hazardous materials, product quality, or fragile equipment. Use the open-loop method, or a relay-based test with limited amplitude, when this is a concern.
- **Impractical on slow processes.** Each gain increment can take a long time to settle, so finding $K_u$ may take hours or days.
- **Loops that cannot reach sustained oscillation.** Some loops, for example a first-order process without dead time, have no finite $K_u$. The method then fails.
- **Integrating and unstable processes.** The open-loop reaction curve method assumes a self-regulating response. Integrating processes such as a tank level with a pump outlet do not settle, so the classic formulas do not apply directly.
- **Large dead time.** When $\theta / \tau$ is large, ZN settings can be poorly damped. Methods designed for dead-time-dominant processes (for example, lambda tuning or dead-time compensation) are often preferred.
- **Nonlinearities.** Valve stiction, backlash, and nonlinear valve characteristics produce limit cycles that resemble sustained oscillation but are not at all linked to the true $K_u$. Check for mechanical causes before accepting a measured $K_u$.
- **Noise and quantization.** A noisy PV makes the oscillation amplitude and period hard to read.
- **Single operating point.** The measured $K_u$ and $P_u$ describe the process only near the tested operating point. Nonlinear processes can need retuning at other conditions.
- **Not optimal.** ZN is a starting method. [Inference] Most professionals use it as a first estimate and refine from there.

---

### Relay (Åström–Hägglund) Feedback as a Safer Alternative

An improvement that finds $K_u$ and $P_u$ without driving the loop to instability uses a **relay**. The controller output is switched between two levels, $+d$ and $-d$ around a bias, according to the sign of the error. Most loops then settle into a limit cycle with a measurable period and amplitude.

- The limit cycle period is a good estimate of $P_u$.
- The ultimate gain is estimated from the output switching amplitude $d$ and the PV oscillation amplitude $a_{PV}$:

$$K_u \approx \frac{4d}{\pi\,a_{PV}}$$

This relationship comes from a describing-function approximation, so [Inference] the estimate is approximate, and its accuracy depends on how closely the PV oscillation resembles a sine wave. Many commercial auto-tuners use a relay test followed by ZN-style rules.

```mermaid
flowchart LR
    A[Relay replaces PID output] --> B[OUT switches between plus d and minus d]
    B --> C[Process enters limit cycle]
    C --> D[Measure period Pu and PV amplitude a_PV]
    D --> E[Estimate Ku = 4d over pi times a_PV]
    E --> F[Apply ZN rules]
```

---

### Common Pitfalls

- **Wrong controller action.** The loop will not oscillate in a controlled way, and no $K_u$ exists. Verify action first.
- **Accepting the first apparent oscillation.** Decaying or growing oscillation is not sustained. Confirm that the amplitude is constant over several cycles.
- **Measuring $P_u$ from one cycle.** Average several cycles for accuracy.
- **Leaving integral action active during the test.** Integral action alters both $K_u$ and $P_u$, so the test must be P-only.
- **Applying ZN values to the wrong algorithm form.** Convert between ideal, parallel, and series forms.
- **Mixing time units.** Seconds versus minutes, or repeats per minute versus minutes per repeat, can alter integral action by a factor of 60.
- **Ignoring saturation.** If OUT clips at 0 % or 100 % during the test, the apparent oscillation is distorted, and the measured values are not valid.
- **Treating ZN as final.** The values usually need detuning.
- **Misreading stiction as oscillation.** A sticking valve can produce cycling that is unrelated to loop tuning.
- **Disturbances during an open-loop test.** Any unrelated PV drift invalidates the reaction curve.

---

### Checkpoints

**Checkpoint 1.** A loop reaches sustained oscillation at $K_u = 12$ with $P_u = 30\ \text{s}$. What are the classic ZN PID settings?

*Answer:* $K_c = 0.6 \times 12 = 7.2$, $T_i = 30/2 = 15\ \text{s}$, $T_d = 30/8 = 3.75\ \text{s}$.

**Checkpoint 2.** Why must integral and derivative action be disabled during the closed-loop test?

*Answer:* Both terms change the phase and gain of the loop. The measured $K_u$ and $P_u$ would then describe the combined controller and process, not the process alone, and the ZN table would not apply.

**Checkpoint 3.** A reaction curve test gives $K_p = 1.0$, $L = 4\ \text{s}$, and $T = 40\ \text{s}$. What are the ZN open-loop PI settings?

*Answer:* $a = 1.0 \times 4 / 40 = 0.1$. $K_c = 0.9 / 0.1 = 9.0$ and $T_i = 3.33 \times 4 \approx 13.3\ \text{s}$.

**Checkpoint 4.** A technician finds that a flow loop oscillates at constant amplitude even at low gain, with a flat-topped, saw-tooth look in the PV. What should be suspected before using this as $K_u$?

*Answer:* Valve stiction or backlash. These produce limit cycles that are unrelated to the true stability limit and would give misleading ZN settings.

**Checkpoint 5.** Why do classic ZN settings often show noticeable overshoot?

*Answer:* They are designed for quarter-amplitude decay, which is a fast but lightly damped response, and they leave a gain margin of only about 1.67.

**Checkpoint 6.** What is the main safety advantage of the open-loop method over the closed-loop method?

*Answer:* The controller stays in Manual, so the process is never pushed to the edge of stability.

---

**Conclusion**

Ziegler–Nichols tuning turns two or three measured numbers into PID starting values through fixed formulas. The closed-loop method uses the ultimate gain and period found at sustained oscillation. The open-loop method uses the process gain, dead time, and rise time from a manual step test. Both aim for quarter-amplitude damping, which produces a fast but lively response, so detuning, setpoint weighting, and validation against realistic disturbances normally follow. ZN is best treated as a quick, well-understood first estimate, to be refined for the process at hand.

**Next Steps**

- Cohen–Coon tuning for processes with large dead time
- Lambda (IMC) tuning and Internal Model Control
- Tyreus–Luyben and other robust variants
- Relay auto-tuning and commercial auto-tune routines
- FOPDT model identification from step-test data
- Integrating process tuning rules
- Gain margin, phase margin, and loop robustness
- Setpoint weighting and two-degree-of-freedom PID
- Dead-time compensation (Smith predictor)
- Loop performance assessment and valve diagnostics