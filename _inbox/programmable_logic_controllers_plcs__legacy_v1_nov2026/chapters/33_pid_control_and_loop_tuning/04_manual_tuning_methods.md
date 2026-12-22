## Manual Tuning Methods

### Prerequisites

Manual tuning builds on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller (the sign flips for a direct acting controller, and the tuning procedure is otherwise identical).
- **Proportional gain ($K_c$):** the controller output change per unit of error. Some products use **proportional band** instead, where $PB\,(\%) = 100 / K_c$ when the error and output are both expressed as a percentage of span.
- **Integral time ($T_i$):** the time the integral term takes to repeat the proportional contribution. A smaller $T_i$ means stronger integral action. Some products use **reset rate** (repeats per minute) or integral gain $K_i = K_c / T_i$ instead.
- **Derivative time ($T_d$):** the time constant of the derivative term, which reacts to the rate of change of the error or PV.
- **Process time constant ($\tau$) and dead time ($\theta$):** $\tau$ is how fast the PV responds after dead time has elapsed. $\theta$ is the delay before the PV begins to respond at all.
- **Controller action (direct or reverse):** must be set correctly before tuning, because wrong action makes the loop unstable regardless of the gains.

**Key Points**

- Tuning adjusts $K_c$, $T_i$, and $T_d$ so that the closed loop reaches the setpoint quickly, with acceptable overshoot, and recovers from disturbances.
- Manual tuning means adjusting those parameters by hand while observing the PV and OUT on a trend, as opposed to running an auto-tune routine or computing gains from a fitted model.

---

### Concrete Example First

Consider a tank heated by an electric element, with a reverse acting PID. The PV is tank temperature, with SP = 70 °C, and the loop is in Auto with only proportional action enabled.

| Trial | $K_c$ (%/°C) | Observed behavior after a 5 °C SP step |
| --- | --- | --- |
| 1 | 0.5 | PV rises slowly and settles about 3 °C short of SP (large offset) |
| 2 | 2.0 | PV rises faster and settles about 1 °C short of SP (smaller offset) |
| 3 | 6.0 | PV overshoots and oscillates with decaying amplitude |
| 4 | 12.0 | PV oscillates with constant amplitude (sustained oscillation) |

[Inference] These numbers are illustrative of the typical pattern, and real values depend entirely on the process. The pattern is what matters: raising proportional gain shrinks the offset but increases oscillation, and too much gain produces instability.

A manual tuner uses this pattern to choose a gain somewhat below the oscillation point, then adds integral action to remove the remaining offset.

---

### What Each Term Does

| Parameter change | Rise time | Overshoot | Settling time | Steady-state offset | Stability |
| --- | --- | --- | --- | --- | --- |
| Increase $K_c$ | Decreases | Increases | Small change or may increase | Decreases | Degrades |
| Decrease $T_i$ (more integral) | Decreases | Increases | May increase | Eliminated | Degrades |
| Increase $T_d$ | Small change | Decreases (up to a point) | Decreases (up to a point) | No effect | Improves at moderate values, degrades if excessive or noise-driven |

**Key Points**

- This table describes general trends. Interactions between terms and the process dynamics can change individual entries, so treat it as a guide and not a guarantee.
- Dead time limits how aggressive any tuning can be. A loop with large dead time relative to its time constant needs low gain and rarely benefits from derivative action.

```mermaid
flowchart LR
    P[Proportional: reacts to present error] --> U[Controller output]
    I[Integral: accumulates past error] --> U
    D[Derivative: anticipates future error trend] --> U
    U --> Plant[Process]
    Plant --> PV[PV]
    PV --> E[Error = SP - PV]
    E --> P
    E --> I
    E --> D
```

---

### Preparation Before Tuning

Complete these checks first. Many tuning problems trace back to skipping them.

1. **Confirm controller action** (direct or reverse) using a manual step test.
2. **Verify instrumentation:** the sensor reads correctly, the valve or actuator moves through its full range, and there is no excessive stiction, backlash, or sensor noise.
3. **Confirm scaling and units** of PV, SP, and OUT.
4. **Set output limits** (for example 0–100 %) and confirm anti-windup is enabled.
5. **Decide the objective:** fast setpoint tracking, good disturbance rejection, or minimal valve movement. These goals conflict, so a choice is needed.
6. **Choose safe test amplitudes** so the test cannot damage equipment or product.
7. **Record a baseline trend** of PV, SP, and OUT at a fast enough sample rate.
8. **Note the operating point.** Tuning at one operating point may not suit another if the process is nonlinear.

---

### Method 1: Trial and Error (Iterative Tuning)

This is the most common manual approach. It adjusts one parameter at a time while watching the response to a setpoint step or a load disturbance.

#### Standard Sequence for a PID Loop

1. **Disable integral and derivative action.** Set $T_i$ to its maximum (or integral gain to zero) and $T_d = 0$.
2. **Set a low $K_c$.** Begin conservatively, for example a value that produces a small output change for a typical error.
3. **Apply a setpoint step** (for example 5–10 % of span) or a small disturbance.
4. **Increase $K_c$ in steps** (commonly doubling or increasing by 50 %) and repeat the step each time.
5. **Stop when the response shows quarter-amplitude damping or noticeable oscillation.** Then reduce $K_c$ to roughly **half of that value** (a conventional safety margin).
6. **Add integral action.** Start with a long $T_i$ and decrease it until the offset is removed in an acceptable time without sustained oscillation. Increase $T_i$ again if the loop becomes oscillatory.
7. **Add derivative action only if needed.** Start with a small $T_d$ (about $T_i / 4$ to $T_i / 8$ is a common starting ratio) and raise it until overshoot is reduced. Back off if the output becomes noisy.
8. **Retest** with both setpoint changes and load disturbances.
9. **Fine-tune** each parameter in small steps, one at a time.

```mermaid
flowchart TD
    A[Verify action, scaling, limits] --> B[Set Ti to max and Td to 0]
    B --> C[Set small Kc]
    C --> D[Apply SP step and observe]
    D --> E{Oscillation visible?}
    E -- No --> F[Increase Kc]
    F --> D
    E -- Yes --> G[Reduce Kc to about half]
    G --> H[Add integral: decrease Ti until offset removed]
    H --> I{Oscillatory or overshoot too large?}
    I -- Yes --> J[Increase Ti or reduce Kc]
    J --> H
    I -- No --> K{Need faster or less overshoot?}
    K -- Yes --> L[Add small Td, increase gradually]
    L --> M[Retest SP step and load disturbance]
    K -- No --> M
    M --> N[Document final values]
```

#### Interpreting the Response

| Observed symptom | Likely cause | Typical adjustment |
| --- | --- | --- |
| Slow approach, large steady offset | $K_c$ too low, no integral | Increase $K_c$, add integral |
| Fast approach, large overshoot, one or two oscillations | $K_c$ too high or $T_i$ too short | Reduce $K_c$ or lengthen $T_i$ |
| Sustained oscillation, constant amplitude | Loop at stability limit | Reduce $K_c$ substantially |
| Slow creep to SP after a long delay | $T_i$ too long | Shorten $T_i$ |
| Slow, large-amplitude oscillation with long period | $T_i$ too short (integral dominating) | Lengthen $T_i$ |
| Fast, small-amplitude jitter on OUT | Derivative or gain amplifying noise | Reduce $T_d$, filter the PV, or reduce $K_c$ |
| OUT hits 0 % or 100 % and stays | Wrong action or windup | Recheck action, check anti-windup |
| PV stalls then jumps (stick-slip) | Valve stiction | Mechanical repair; tuning alone cannot fix it |

---

### Method 2: Ziegler–Nichols Ultimate Gain (Closed-Loop) Method

This method finds the point of sustained oscillation, then computes starting gains from two measured numbers.

#### Procedure

1. Set the controller to **P-only** ($T_i$ at maximum, $T_d = 0$).
2. Apply a small setpoint change or disturbance.
3. Increase $K_c$ in steps until the PV shows **sustained oscillation of constant amplitude**.
4. Record the **ultimate gain** $K_u$ (the gain at sustained oscillation) and the **ultimate period** $P_u$ (the time for one full oscillation cycle).
5. Return the gain to a safe value and set the parameters from the table.

#### Classic Ziegler–Nichols Settings

| Controller | $K_c$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5\,K_u$ | — | — |
| PI | $0.45\,K_u$ | $P_u / 1.2$ | — |
| PID | $0.6\,K_u$ | $P_u / 2$ | $P_u / 8$ |

#### Worked Example

A temperature loop reaches sustained oscillation at $K_u = 8\ \%/°C$ with $P_u = 120\ \text{s}$.

For a PID controller:

$$K_c = 0.6 \times 8 = 4.8\ \%/°C$$



$$T_i = \frac{120}{2} = 60\ \text{s}$$



$$T_d = \frac{120}{8} = 15\ \text{s}$$

For a PI controller:

$$K_c = 0.45 \times 8 = 3.6\ \%/°C$$



$$T_i = \frac{120}{1.2} = 100\ \text{s}$$

#### Limitations and Cautions

- The settings are designed to give roughly quarter-amplitude decay, and [Inference] they often produce **aggressive tuning with noticeable overshoot**, so many practitioners detune them afterward (for example by reducing $K_c$).
- Driving a loop to sustained oscillation can be **unsafe or unacceptable** for loops involving hazardous materials, product quality, or sensitive equipment. In such cases, use a different method.
- The test is impractical for slow processes, because finding $K_u$ can take hours.
- Some loops, for example certain first-order processes without dead time, may not reach sustained oscillation at any gain, so $K_u$ cannot be found.
- The settings above apply to the **ideal/standard** PID form. If the controller uses a different algorithm (parallel or series form), convert the parameters. Check the product documentation.

```mermaid
flowchart TD
    A[P-only control, Ti max, Td zero] --> B[Small SP step]
    B --> C{Sustained constant-amplitude oscillation?}
    C -- No --> D[Increase Kc]
    D --> B
    C -- Yes --> E[Record Ku and measure Pu]
    E --> F[Compute Kc, Ti, Td from table]
    F --> G[Apply values and test]
    G --> H{Too aggressive?}
    H -- Yes --> I[Reduce Kc or lengthen Ti]
    I --> G
    H -- No --> J[Accept tuning]
```

---

### Method 3: Open-Loop Step Test (Reaction Curve)

This method places the controller in Manual, applies a step to OUT, and records the PV response. It avoids oscillating the loop.

#### Procedure

1. Wait until the process is steady, with the controller in **Manual**.
2. Apply a step change $\Delta OUT$ (typically 5–10 %).
3. Record the PV trend until it settles (or until the shape is clear).
4. Estimate three parameters from the curve:
   - **Process gain:** $K_p = \dfrac{\Delta PV}{\Delta OUT}$ in matching units
   - **Dead time:** $\theta$, the time from the step until the PV first responds
   - **Time constant:** $\tau$, the additional time for the PV to reach about 63.2 % of its final change
5. Compute starting controller settings from a formula.

```mermaid
flowchart LR
    A[Controller in Manual, steady process] --> B[Step OUT by 5 to 10 percent]
    B --> C[Record PV trend]
    C --> D[Estimate Kp, dead time, time constant]
    D --> E[Apply tuning formula]
    E --> F[Switch to Auto and verify]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-weight="bold" font-size="15">Open-Loop Step Response Parameters (svg_diagram)</text>
<line x1="70" y1="290" x2="600" y2="290" stroke="#333333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="335" y="325" text-anchor="middle" fill="#000000">Time</text>
<text x="22" y="170" fill="#000000" transform="rotate(-90 22,170)">PV</text>
<polyline points="70,270 150,270 150,270 180,247 220,210 270,160 330,125 400,103 470,90 560,85" fill="none" stroke="#1a73e8" stroke-width="3" />
<line x1="150" y1="290" x2="150" y2="270" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="150" y="306" text-anchor="middle" fill="#000000">step applied here</text>
<line x1="70" y1="85" x2="600" y2="85" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="590" y="78" text-anchor="end" fill="#000000">final value</text>
<line x1="70" y1="270" x2="600" y2="270" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="590" y="262" text-anchor="end" fill="#000000">initial value</text>
<line x1="150" y1="150" x2="180" y2="150" stroke="#d93025" stroke-width="2" />
<text x="165" y="140" text-anchor="middle" fill="#d93025">dead time</text>
<line x1="180" y1="170" x2="400" y2="170" stroke="#188038" stroke-width="2" />
<text x="290" y="190" text-anchor="middle" fill="#188038">time constant (to about 63 percent)</text>
<line x1="590" y1="270" x2="590" y2="85" stroke="#333333" stroke-width="1" />
<text x="525" y="180" fill="#000000">change in PV</text>
</svg>

The illustration is schematic. The curve shape is representative of a first-order-plus-dead-time process and is not data from a real loop.

#### Common Formula Sets

Using the first-order-plus-dead-time (FOPDT) parameters $K_p$, $\tau$, and $\theta$:

| Rule | Controller | $K_c$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- | --- |
| Ziegler–Nichols reaction curve | P | $\dfrac{\tau}{K_p\,\theta}$ | — | — |
| Ziegler–Nichols reaction curve | PI | $\dfrac{0.9\,\tau}{K_p\,\theta}$ | $3.33\,\theta$ | — |
| Ziegler–Nichols reaction curve | PID | $\dfrac{1.2\,\tau}{K_p\,\theta}$ | $2\,\theta$ | $0.5\,\theta$ |
| Cohen–Coon | PI | $\dfrac{1}{K_p}\dfrac{\tau}{\theta}\left(0.9 + \dfrac{\theta}{12\tau}\right)$ | $\theta\,\dfrac{30 + 3\theta/\tau}{9 + 20\theta/\tau}$ | — |
| Cohen–Coon | PID | $\dfrac{1}{K_p}\dfrac{\tau}{\theta}\left(\dfrac{4}{3} + \dfrac{\theta}{4\tau}\right)$ | $\theta\,\dfrac{32 + 6\theta/\tau}{13 + 8\theta/\tau}$ | $\dfrac{4\theta}{11 + 2\theta/\tau}$ |

#### Worked Example

A heater step test with $\Delta OUT = 10\ \%$ produces $\Delta PV = 15\ °C$, with dead time $\theta = 10\ \text{s}$ and time constant $\tau = 80\ \text{s}$.

$$K_p = \frac{15}{10} = 1.5\ \frac{°C}{\%}$$

Ziegler–Nichols reaction curve, PI:

$$K_c = \frac{0.9 \times 80}{1.5 \times 10} = 4.8\ \%/°C$$



$$T_i = 3.33 \times 10 = 33.3\ \text{s}$$

Ziegler–Nichols reaction curve, PID:

$$K_c = \frac{1.2 \times 80}{1.5 \times 10} = 6.4\ \%/°C$$



$$T_i = 2 \times 10 = 20\ \text{s}$$



$$T_d = 0.5 \times 10 = 5\ \text{s}$$

**Key Points**

- The result is a **starting point**. [Inference] The formulas tend to produce lively responses, and detuning is common.
- The step must be large enough to rise clearly above noise but small enough to stay in the normal operating range.
- Disturbances during the test corrupt the result. Repeat the test if the PV drifts for other reasons.
- Integrating processes (such as a tank level with no self-regulation) do not settle to a final value, so the gain and time constant approach above does not apply directly. Use an integrating-process formula or trial and error.

---

### Method 4: Rules of Thumb by Loop Type

Experienced technicians often begin from typical ranges for the loop type. [Unverified] The ranges below are commonly quoted starting points, and actual suitable values vary widely by process, equipment, and instrument range. Treat them as a first guess, not as authoritative settings.

| Loop type | Typical character | Common starting approach |
| --- | --- | --- |
| Flow | Fast, little dead time, noisy | Low to moderate $K_c$, short $T_i$ (seconds), no derivative, filter the PV |
| Pressure (gas) | Fast to moderate | Moderate $K_c$, moderate $T_i$, derivative rarely needed |
| Level (averaging) | Integrating, slow | Low $K_c$ to allow level swings that smooth downstream flow, long $T_i$ |
| Level (tight) | Integrating | Higher $K_c$, long $T_i$ to avoid oscillation |
| Temperature | Slow, often large dead time | Moderate $K_c$, long $T_i$ (minutes), derivative sometimes helpful |
| Composition / analyzer | Very slow, large dead time | Low $K_c$, very long $T_i$, no derivative |

---

### Practical Techniques for Better Manual Tuning

#### Use Quarter-Amplitude Decay as a Target

A common reference is for each successive PV peak to be about one quarter of the previous peak after a disturbance. This gives a reasonably fast recovery while keeping oscillation limited. Some applications need less overshoot (for example temperature loops where overshoot spoils the product), in which case a slower, more damped response is the better target.

#### Change One Parameter at a Time

Changing several parameters at once hides which change caused which effect. Use a consistent test (the same step size from the same starting condition) so that trends can be compared directly.

#### Tune for the Right Disturbance

- **Setpoint tracking:** the controller follows SP changes. Setpoint weighting or a setpoint ramp can soften overshoot without detuning.
- **Load disturbance rejection:** the controller recovers after an outside upset. This is the dominant concern in most continuous processes.

Tuning that is best for one may be less suited to the other.

#### Filter Noise Before Adding Derivative

Derivative action amplifies high-frequency noise. If $T_d$ is needed, add a **derivative filter** (a first-order lag on the derivative term or the PV). Many PID blocks include a filter coefficient parameter. [Unverified] A filter ratio of about 0.1 of $T_d$ is commonly cited, but the right value depends on the block and the noise level.

#### Respect Actuator Limits

Valves that move constantly wear out, and drives that cycle frequently overheat. Check OUT on the trend. Constant small movements suggest that gain or derivative is too high for the noise level.

#### Account for Nonlinearity

Valve characteristics, heat-transfer changes, and level geometry can change the process gain with operating point. Test at the **low, middle, and high** ends of the normal range. If the behavior differs substantially, consider gain scheduling or a linearizing characteristic on the output.

#### Avoid Windup During Tests

Large setpoint steps can saturate OUT and wind up the integral term, which produces overshoot unrelated to the tuning values. Use small steps or confirm that anti-windup is active.

---

### Structured Text Test Helper

The following IEC 61131-3 function block applies a timed setpoint step so that the response can be trended during manual tuning. It is a teaching example. Production code needs additional interlocks, operator confirmation, and safe-state handling.

```pascal
FUNCTION_BLOCK FB_SPStepTest
VAR_INPUT
    Start      : BOOL;    // rising edge starts the test
    BaseSP     : REAL;    // setpoint before and after the test
    StepSize   : REAL;    // size of the step, engineering units
    HoldTime   : TIME;    // duration of the stepped setpoint
    Abort      : BOOL;    // TRUE returns the setpoint to BaseSP immediately
END_VAR
VAR_OUTPUT
    SP_Out     : REAL;    // setpoint to send to the PID block
    Active     : BOOL;
END_VAR
VAR
    rStart     : R_TRIG;
    holdTimer  : TON;
END_VAR

rStart(CLK := Start);

IF Abort THEN
    Active := FALSE;
    holdTimer(IN := FALSE, PT := HoldTime);
    SP_Out := BaseSP;
    RETURN;
END_IF;

IF rStart.Q AND NOT Active THEN
    Active := TRUE;
END_IF;

holdTimer(IN := Active, PT := HoldTime);

IF Active THEN
    SP_Out := BaseSP + StepSize;
    IF holdTimer.Q THEN
        Active := FALSE;
        SP_Out := BaseSP;
    END_IF;
ELSE
    SP_Out := BaseSP;
END_IF;

END_FUNCTION_BLOCK
```

**Usage Notes**

- Trend `SP_Out`, PV, and OUT together with a time base fine enough to show the response clearly.
- Keep `StepSize` small relative to the operating range.
- Confirm that the operator can abort at any time and that process alarms and interlocks remain active during the test.

---

### Worked Tuning Session

A reverse acting temperature loop (SP = 60 °C, PV initially 60 °C, steady) is tuned using trial and error with a +5 °C setpoint step each time. The values below are illustrative of a typical sequence and not recorded data.

| Step | $K_c$ | $T_i$ | $T_d$ | Observation | Action |
| --- | --- | --- | --- | --- | --- |
| 1 | 1.0 | max (off) | 0 | Slow rise, about 2 °C offset remains | Increase $K_c$ |
| 2 | 3.0 | max | 0 | Faster rise, 0.7 °C offset | Increase $K_c$ |
| 3 | 6.0 | max | 0 | Overshoot of about 2 °C, 3 visible oscillations | Close to limit, back off |
| 4 | 3.0 | 120 s | 0 | Offset removed slowly (about 8 minutes) | Shorten $T_i$ |
| 5 | 3.0 | 60 s | 0 | Settles in about 4 minutes, 1 °C overshoot | Good, check disturbance |
| 6 | 3.0 | 60 s | 10 s | Overshoot reduced to under 0.5 °C, OUT slightly noisier | Accept or add PV filter |
| 7 | 3.0 | 60 s | 10 s | Load disturbance (cold water addition) recovered in about 3 minutes | Accept and document |

---

### Documentation and Validation

After tuning, record the following in the loop file:

- Final $K_c$, $T_i$, $T_d$, filter settings, and algorithm form (parallel, ideal, series)
- Output limits and anti-windup configuration
- Operating point, setpoint, and load conditions during tuning
- Trend screenshots of the final setpoint step and a load disturbance
- Date, tuner, and the method used
- Any known limitations (for example, "performance degrades at low flow")

Validate by testing at the **upper and lower ends** of the operating range and during a realistic upset. Re-tune after any change to the valve, sensor, pump, or process conditions.

---

### Common Pitfalls

- **Tuning with the wrong controller action.** The loop will saturate or run away regardless of the gains.
- **Chasing stiction with tuning.** A sticking valve produces limit cycles that no gain setting removes. Fix the mechanical problem.
- **Ignoring algorithm form.** Gains from one PID form do not transfer directly to another. Parallel form uses $K_i$ and $K_d$, standard/ideal form uses $T_i$ and $T_d$ with the proportional gain multiplying the whole expression, and series (interacting) form has its own relationships.
- **Mixing units.** Confusing seconds with minutes, or repeats per minute with minutes per repeat, produces integral action off by a factor of 60 or by the inverse.
- **Proportional band versus gain confusion.** A larger proportional band means a smaller gain.
- **Over-reliance on derivative action.** It adds noise sensitivity and rarely helps on slow or noisy loops.
- **Tuning only for setpoint changes.** The loop may still respond poorly to the disturbances that matter in production.
- **Tuning at one operating point only.** The process may behave differently elsewhere.
- **Skipping documentation.** The next engineer cannot tell whether a loop was tuned deliberately.

---

### Checkpoints

**Checkpoint 1.** A P-only temperature loop settles 3 °C below the setpoint. Which term removes this steady-state offset?

*Answer:* **Integral action**. Increasing $K_c$ reduces the offset but does not remove it in a loop that needs a nonzero output.

**Checkpoint 2.** A loop oscillates with constant amplitude at $K_c = 10$ with a period of 40 s. Using the classic Ziegler–Nichols closed-loop PI rule, what are $K_c$ and $T_i$?

*Answer:* $K_u = 10$ and $P_u = 40\ \text{s}$. $K_c = 0.45 \times 10 = 4.5$ and $T_i = 40 / 1.2 \approx 33.3\ \text{s}$.

**Checkpoint 3.** A step test with $\Delta OUT = 8\ \%$ gives $\Delta PV = 12$ units, $\theta = 5\ \text{s}$, and $\tau = 50\ \text{s}$. What are $K_p$ and the Ziegler–Nichols reaction-curve PI gain?

*Answer:* $K_p = 12 / 8 = 1.5$. $K_c = \dfrac{0.9 \times 50}{1.5 \times 5} = 6.0$.

**Checkpoint 4.** The OUT trace on a flow loop shows rapid small oscillations while the PV is steady. What are two likely contributors?

*Answer:* Excessive derivative action (or gain) amplifying sensor noise, and a missing or insufficient PV filter. Valve stiction or backlash is another possible cause.

**Checkpoint 5.** Why should the controller action be verified before tuning begins?

*Answer:* Wrong action produces positive feedback. The output then saturates at a limit regardless of gain values, and no tuning adjustment can correct it.

---

**Conclusion**

Manual tuning is a structured, observation-driven process. Verify action, scaling, and instrumentation first. Then use trial and error, the Ziegler–Nichols closed-loop method, or an open-loop step test to find starting values. Refine one parameter at a time while watching both PV and OUT. Prefer the most conservative method that satisfies the process requirements, and validate the final tuning across the operating range.

**Next Steps**

- Auto-tuning routines and their limitations
- Model identification: FOPDT fitting and integrating process models
- Lambda (IMC) tuning and Internal Model Control
- Software tuning tools and trend-based analysis
- Setpoint weighting, setpoint ramping, and two-degree-of-freedom PID
- Anti-windup methods (clamping, back-calculation) in depth
- Gain scheduling for nonlinear processes
- Cascade, feedforward, and ratio control tuning
- Dead-time compensation (Smith predictor)
- Loop performance monitoring and valve diagnostics