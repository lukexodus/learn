## Setpoint Ramping and Weighting


### Prerequisites

Setpoint ramping and weighting build on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller.
- **Standard (ideal) PID form:**

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

where $K_c$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time.

- **Setpoint change vs. load disturbance:** a setpoint change is an intentional move of the target. A load disturbance is an unintended external upset that moves the PV. A loop is judged on both, and the two often need different tuning.
- **Proportional kick:** the immediate jump in OUT equal to $K_c\,\Delta SP$ when the setpoint steps, because the error jumps instantly.
- **Derivative kick:** the large spike in OUT caused by the derivative term differentiating a step in error.
- **Actuator saturation and integral windup:** when OUT hits 0 % or 100 %, the integral term can keep accumulating. Anti-windup techniques limit that accumulation.
- **Bumpless transfer:** switching modes without a step in OUT.
- **One-degree-of-freedom (1-DOF) vs. two-degree-of-freedom (2-DOF) control:** a 1-DOF controller reacts to SP and PV only through the error $e = SP - PV$, so setpoint response and disturbance response are tied to the same tuning. A 2-DOF controller treats SP and PV separately, so the two responses can be shaped independently.

**Key Points**

- **Setpoint ramping** changes the *signal* that is fed to the controller, by moving the effective setpoint gradually toward the target.
- **Setpoint weighting** changes the *structure* of the controller, by scaling how strongly the proportional (and derivative) terms react to the setpoint.
- Both techniques soften the response to setpoint changes. Neither changes how the loop rejects load disturbances, except where noted.

---

### Concrete Example First

A reverse acting temperature loop with $K_c = 4\ \%/°C$, $T_i = 60\ \text{s}$, and $T_d = 0$ is at steady state with $SP = PV = 50\ °C$ and $OUT = 30\ \%$. The operator enters a new setpoint of 70 °C.

| Approach | OUT on the scan after the change | Behavior |
| --- | --- | --- |
| Plain PI (no ramp, no weighting) | $30 + 4 \times 20 = 110\ \%$, clamped to 100 % | Output slams to the limit, the integral may wind up, overshoot is likely |
| Setpoint weighting, $b = 0.5$ | $30 + 4 \times (0.5 \times 70 - 50) = 30 + 4\times(-15) = -30\ \%$, see note below | See the weighting section for the exact form |
| Setpoint ramp, 0.5 °C/s | $30 + 4 \times 0.5 = 32\ \%$ | Output moves gently, the SP reaches 70 °C after 40 s |

[Inference] The values are illustrative of the general behavior. The weighting row needs care because the proportional term acts on $b\,SP - PV$ and not on $b\,e$, so the number above depends on the form used. The corrected form and a full worked example appear in the weighting section.

The key contrast is that the ramp keeps the *error* small throughout the move, while weighting reduces how much of the setpoint step reaches the proportional term. Both avoid the output slam of the plain controller.

---

### Why Setpoint Handling Matters

| Problem | Cause | Consequence |
| --- | --- | --- |
| Proportional kick | Setpoint step multiplied by $K_c$ | Sudden OUT jump, valve slam, process shock |
| Derivative kick | Derivative of an instantaneous step | Brief, very large OUT spike |
| Output saturation | Large step drives demand beyond limits | Integral windup and overshoot |
| Overshoot | Aggressive tuning needed for disturbance rejection is too lively for setpoint changes | Product, safety, or equipment problems |
| Thermal or mechanical stress | Rapid change in heat, flow, or speed | Cracking, water hammer, belt or gearbox wear |
| Downstream upset | One loop's step propagates to others | Interaction between loops |

A central design tension exists in 1-DOF control: tuning chosen for fast load-disturbance rejection (high $K_c$, short $T_i$) often produces too much overshoot on setpoint steps. Ramping and weighting resolve the tension by treating setpoint changes separately.

```mermaid
flowchart TD
    A[Setpoint change requested] --> B{Where to soften it?}
    B --> C[Before the controller: shape the SP signal]
    B --> D[Inside the controller: weight SP in P and D terms]
    C --> C1[Ramp or rate limit]
    C --> C2[Setpoint filter or reference model]
    D --> D1[Proportional weight b]
    D --> D2[Derivative weight c]
    C1 --> E[Smaller error during the move]
    C2 --> E
    D1 --> F[Smaller proportional kick]
    D2 --> G[Reduced derivative kick]
```

---

### Part 1: Setpoint Ramping

#### Idea

Instead of applying the operator's target setpoint at once, the controller works from an **effective setpoint** $SP_{eff}$ that moves toward the target at a limited rate. The PID calculates its error from $SP_{eff}$:

$$e = SP_{eff} - PV$$

The target remains stored, and the effective value follows it.

#### Discrete-Time Rate Limiter

At each scan of period $T_s$, with maximum ramp rate $R$ (engineering units per second):

$$SP_{eff,k} = SP_{eff,k-1} + \text{clamp}\left(SP_{target} - SP_{eff,k-1},\ -R\,T_s,\ +R\,T_s\right)$$

Using separate rates for rising and falling changes is common:

$$SP_{eff,k} = SP_{eff,k-1} + \text{clamp}\left(SP_{target} - SP_{eff,k-1},\ -R_{dn}\,T_s,\ +R_{up}\,T_s\right)$$

#### Ramp Duration

The time for a full move is

$$t_{ramp} = \frac{|SP_{target} - SP_{start}|}{R}$$

#### Worked Example: Ramp Timing

A temperature loop moves from 50 °C to 90 °C with $R = 0.4\ °C/s$ and $T_s = 0.5\ \text{s}$.

$$t_{ramp} = \frac{90 - 50}{0.4} = 100\ \text{s}$$



$$\text{step per scan} = R\,T_s = 0.4 \times 0.5 = 0.2\ °C$$

The effective setpoint moves 0.2 °C per scan for 200 scans.

#### Ramp vs. Time Profile

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" font-size="15">Setpoint Step vs. Ramp (svg_diagram)</text>
<line x1="70" y1="290" x2="660" y2="290" stroke="#333333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="365" y="330" text-anchor="middle" fill="#000000">Time</text>
<text x="24" y="170" fill="#000000" transform="rotate(-90 24,170)">Setpoint</text>
<line x1="70" y1="90" x2="660" y2="90" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="652" y="82" text-anchor="end" fill="#000000">target</text>
<line x1="70" y1="230" x2="660" y2="230" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="652" y="248" text-anchor="end" fill="#000000">start</text>
<polyline points="70,230 200,230 200,90 660,90" fill="none" stroke="#d93025" stroke-width="3" />
<text x="212" y="140" fill="#d93025">step: error jumps instantly</text>
<polyline points="70,230 200,230 420,90 660,90" fill="none" stroke="#188038" stroke-width="3" />
<text x="330" y="190" fill="#188038">ramp: slope = R</text>
<polyline points="70,230 200,230 240,200 300,155 380,120 480,100 660,92" fill="none" stroke="#1a73e8" stroke-width="3" />
<text x="520" y="132" fill="#1a73e8">first-order filter</text>
</svg>

The illustration is schematic. It shows the typical shapes and is not data from a real loop.

#### Ramp Rate Selection

The ramp should be slow enough that the process can follow it without saturating the actuator, but fast enough to meet operational needs.

| Guideline | Notes |
| --- | --- |
| Based on process capability | Use the maximum rate the process can follow, such as the heater's maximum heating rate for a tank |
| Based on equipment limits | Thermal stress limits for vessels, ramp limits for furnaces, acceleration limits for drives |
| Based on loop speed | A ramp that takes several multiples of the closed-loop settling time keeps the loop close to the moving setpoint |
| Based on quality needs | Recipes may specify a rate directly (for example, °C per minute) |

[Unverified] A frequently quoted starting point is to choose a ramp so that the output stays below about 80–90 % of its range during the move, leaving headroom. The right value depends on the process, so verify it by testing.

#### Tracking Error During a Ramp

For a PI controller following a constant-rate ramp, a steady lag between PV and $SP_{eff}$ persists, because a plain PI loop has finite *velocity error*. [Inference] For a self-regulating process with an integrating controller, the PV lags the ramp by a roughly constant amount, which shrinks when the loop is tuned faster or the ramp is slowed. When the ramp ends, the loop settles to the final target.

A useful rule: if tight tracking of the ramp matters (for example a furnace profile), add **feedforward of the ramp rate**, or tune the loop faster.

#### Ramp and Soak Profiles

Many thermal processes use a **profile** of ramps and holds.

| Segment | Target (°C) | Rate (°C/min) | Hold (min) |
| --- | --- | --- | --- |
| 1 | 150 | 5 | 20 |
| 2 | 400 | 3 | 60 |
| 3 | 25 | 2 | 0 |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Ramp1: Start profile
    Ramp1 --> Soak1: SP_eff reaches target 1
    Soak1 --> Ramp2: Hold time elapsed
    Ramp2 --> Soak2: SP_eff reaches target 2
    Soak2 --> Ramp3: Hold time elapsed
    Ramp3 --> Done: SP_eff reaches final target
    Ramp1 --> Hold: Operator hold
    Ramp2 --> Hold: Operator hold
    Ramp3 --> Hold: Operator hold
    Hold --> Ramp1: Resume to segment 1
    Hold --> Ramp2: Resume to segment 2
    Hold --> Ramp3: Resume to segment 3
    Done --> Idle: Reset
```

A profile controller commonly adds a **guaranteed soak** (hold timing begins only when PV is within a band of the target) and a **ramp hold** (the ramp pauses if the PV deviates from $SP_{eff}$ by more than a set amount), so a lagging process does not let the setpoint run away from it.

#### Ramp Hold on Deviation

$$\text{pause ramp if } |SP_{eff} - PV| > e_{hold}$$

This keeps the controller from falling far behind the moving setpoint when the actuator saturates or the process is slow.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Small error throughout the move, so the proportional kick vanishes | Slower setpoint response by design |
| Strong protection against saturation and windup | Affects the setpoint only, so load disturbances are unaffected |
| Directly expresses process or recipe rate limits | Operators see a moving effective setpoint distinct from the target |
| Simple to implement and explain | PV lags the ramp, so tracking error persists during the ramp |
| Works with any controller structure | Requires a sensible ramp rate, or the process is held up |

#### Where to Apply the Ramp

| Placement | Comment |
| --- | --- |
| Inside the PID block (as an SP rate limit parameter) | Convenient and often integrated with mode handling |
| In a separate block before the PID | Flexible, but the PID must receive the effective SP so that alarms, trends, and tracking refer to the right value |
| In the operator HMI | [Inference] Not recommended as the only implementation, because the logic then depends on the display and not on the controller |

---

### Part 2: Setpoint Filtering

A **setpoint filter** passes the target through a low-pass (first-order lag) to smooth the step:

$$T_f\,\frac{dSP_{eff}}{dt} + SP_{eff} = SP_{target}$$

Discrete form:

$$SP_{eff,k} = SP_{eff,k-1} + \alpha\,\left(SP_{target} - SP_{eff,k-1}\right), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

| Comparison | Ramp | First-order filter |
| --- | --- | --- |
| Initial slope | Constant (equal to $R$) | Steepest at the start, then decays |
| Peak rate | Equal to $R$ | Equal to $\Delta SP / T_f$ at the start |
| Duration | Finite and known | Infinite in theory, about $4T_f$ to reach 98 % |
| Large steps | Rate stays limited | Initial rate grows in proportion to the step size |

The filter's peak rate scales with the step size, so a *large* step still produces a *large* initial rate. A ramp limits the rate for any step size, which is why ramping is preferred where actuator or process limits are strict.

[Inference] A common choice sets $T_f$ close to $T_i$ so that the setpoint filter cancels the zero introduced by the PI controller in the setpoint-to-PV transfer function. This reduces the overshoot on setpoint steps with little change to disturbance response. The exact benefit depends on the process model, so test the choice.

---

### Part 3: Setpoint Weighting

#### Idea

A two-degree-of-freedom PID structure lets the proportional and derivative terms use *weighted* setpoints, while the integral term always uses the full error. The integral term must see the true error, or offset would remain.

$$u(t) = K_c\left[\,b\,SP(t) - PV(t)\,\right] + \frac{K_c}{T_i}\int_0^t \left[SP(\tau) - PV(\tau)\right]d\tau + K_c\,T_d\,\frac{d}{dt}\left[c\,SP(t) - PV(t)\right]$$

where

- $b$ is the **proportional weight** (typically between 0 and 1)
- $c$ is the **derivative weight** (commonly 0, meaning derivative on measurement)

(Written for a reverse acting controller. A direct acting controller flips the sign of the whole expression.)

#### Special Cases

| Setting | Resulting structure |
| --- | --- |
| $b = 1,\ c = 1$ | Standard PID on error |
| $b = 0,\ c = 0$ | I-PD: proportional and derivative act on PV only, integral on error |
| $b = 1,\ c = 0$ | PI-D: derivative on measurement, proportional on error |
| $0 < b < 1,\ c = 0$ | Partially weighted proportional action, with derivative on measurement |

#### Effect of $b$

The proportional contribution can be split into a setpoint part and a PV part:

$$K_c\,(b\,SP - PV) = K_c\,b\,(SP - PV) - K_c\,(1 - b)\,PV$$

In terms of error, the weighted structure behaves like a controller with an effective proportional response to the setpoint of $K_c\,b$ and to the PV of $K_c$. Reducing $b$ weakens the setpoint's immediate influence, but the *disturbance response* is unchanged, because a load disturbance moves PV and the PV path keeps the full gain $K_c$.

#### Worked Example: Output on a Setpoint Step

Parameters: $K_c = 4\ \%/°C$, $T_i = 60\ \text{s}$, $T_d = 0$. Steady state before the step: $SP = PV = 50\ °C$, integral contribution $I = 30\ \%$, so $OUT = 4(b \times 50 - 50) + 30$ must also equal 30 %. For $b = 1$ this holds directly. For $b < 1$ the proportional term is nonzero before the step, so the integral state has to be $I = 30 - 4(b\times 50 - 50)$, which is how the integral aligns in steady state. The step then changes only the weighted term.

The setpoint rises to 70 °C. The immediate change in the proportional term is

$$\Delta u_P = K_c\,b\,\Delta SP = 4 \times b \times 20 = 80\,b\ \%$$

| $b$ | Immediate jump in OUT |
| --- | --- |
| 1.0 | 80 % |
| 0.5 | 40 % |
| 0.25 | 20 % |
| 0 | 0 % |

This corrects the earlier illustrative table: the jump scales as $K_c\,b\,\Delta SP$, so $b = 0.5$ halves the 80 % jump to 40 %, and the weighted controller does not give a negative output.

The integral term still accumulates the full error $SP - PV$ afterwards, so the PV still reaches the target, only with a gentler start.

#### Effect on Overshoot and Response

| $b$ | Setpoint response | Notes |
| --- | --- | --- |
| Close to 1 | Fast, more overshoot | Proportional reacts fully to SP |
| 0.5 to 0.8 | Moderate | Common compromise |
| Close to 0 | Slow, little overshoot | Response driven mainly by the integral, which can become sluggish |

[Unverified] Values of $b$ between about 0.5 and 0.8 are often quoted as a starting range. The best value depends on the process and tuning, so verify it with a setpoint test.

#### Weighted Structure Diagram

```mermaid
flowchart LR
    SP[SP] --> WB[Multiply by b]
    SP --> WC[Multiply by c]
    SP --> E[Subtract PV: error e]
    PV[PV] --> E
    WB --> EP[Subtract PV]
    PV --> EP
    WC --> ED[Subtract PV]
    PV --> ED
    EP --> P[Kc times weighted error]
    E --> I[Kc over Ti, integrate]
    ED --> D[Kc Td, differentiate]
    P --> SUM[Sum]
    I --> SUM
    D --> SUM
    SUM --> OUT[OUT]
```

#### Derivative Weight $c$

A step in SP gives the derivative term an impulse when $c = 1$. Setting $c = 0$ makes the derivative term act on the measurement only:

$$u_D(t) = -K_c\,T_d\,\frac{dPV(t)}{dt}$$

(sign for a reverse acting controller). This eliminates derivative kick on setpoint changes while preserving the derivative's damping of PV movements. Most commercial PID blocks do this by default or offer it as an option.

A value of $0 < c < 1$ is rare. [Inference] It is mostly of interest in specialized 2-DOF designs.

#### Interaction With Integral Action

The integral term always uses the full error. This guarantees zero steady-state offset for a constant setpoint, whatever the weights. It also means a very small $b$ shifts the work to the integral term, which can make the setpoint response slow or oscillatory if $T_i$ is short.

#### Interaction With Disturbance Response

| Input | Affected by $b$? |
| --- | --- |
| Setpoint step response | Yes |
| Load disturbance response | No, assuming the disturbance enters through the process and moves PV |
| Measurement noise response | No (PV path keeps full $K_c$) |

This is the main benefit of 2-DOF structures: the designer tunes for the best disturbance rejection first, then uses $b$ (and a setpoint ramp or filter) to shape the setpoint response without retuning.

---

### Ramping vs. Weighting

| Aspect | Setpoint ramping | Setpoint weighting |
| --- | --- | --- |
| What changes | The setpoint signal | The controller structure |
| Small error during move | Yes | No, the error is still the full step |
| Reduces proportional kick | Yes (error stays small) | Yes (scales the kick by $b$) |
| Reduces derivative kick | Yes | Only if $c = 0$ |
| Limits actuator rate for large steps | Yes | Not directly, kick still scales with step size |
| Protects against windup | Strongly | Partly, because a smaller initial demand lowers saturation chance |
| Slows the setpoint response | Yes, by design | Mildly, by amount depending on $b$ |
| Needs a rate parameter | Yes ($R$) | No, uses weight $b$ |
| Works with any block | Yes, if the effective SP is passed on | Needs a 2-DOF capable block |
| Effect on disturbance response | None | None |

The two can be combined. A ramp limits the rate and size of the setpoint movement, and weighting trims the remaining proportional kick.

---

### Which Technique to Choose

| Situation | Suggested approach |
| --- | --- |
| Large setpoint changes that saturate the output | Setpoint ramp, plus anti-windup |
| Process or equipment has a defined rate limit (heating rate, acceleration) | Setpoint ramp at that rate |
| Overshoot on small setpoint steps with aggressive tuning | Setpoint weighting ($b < 1$) or a setpoint filter |
| Derivative spikes on setpoint changes | Derivative on measurement ($c = 0$) |
| Disturbance-focused loop with occasional setpoint changes | Weighting or filtering, keep tuning for disturbances |
| Batch heat-up or recipe profiles | Ramp-and-soak profile with ramp hold |
| Cascade secondary receiving the primary's output | Usually no ramp, since the primary's output is already smooth, but use derivative on measurement |
| Fast flow loops with frequent setpoint changes | Setpoint weighting or light filtering |

```mermaid
flowchart TD
    A[Setpoint response is a problem] --> B{Is a rate limit imposed by process or equipment?}
    B -- Yes --> C[Use setpoint ramp at that rate]
    B -- No --> D{Does the output saturate on setpoint changes?}
    D -- Yes --> C
    D -- No --> E{Is overshoot the issue?}
    E -- Yes --> F[Use setpoint weighting b less than 1 or setpoint filter]
    E -- No --> G{Derivative spikes?}
    G -- Yes --> H[Set derivative on measurement, c = 0]
    G -- No --> I[No setpoint shaping needed]
    C --> J[Add anti-windup and verify]
    F --> J
    H --> J
```

---

### Interaction With Other Features

#### Anti-Windup

A ramp reduces the chance of saturation, but it does not replace anti-windup. A load disturbance or a ramp that outruns the process can still saturate the output. Keep a proper anti-windup mechanism active.

#### Bumpless Transfer

When switching from Manual to Auto, initialize the effective setpoint to the PV (or ramp it from the PV) so the transfer begins with zero error:

$$SP_{eff} \leftarrow PV \quad \text{at the instant of transfer}$$

With setpoint weighting, the integral state must be initialized with the *weighted* proportional term in mind:

$$I_{init} = u_{prev} - K_c\,(b\,SP_{eff} - PV)$$

If the same formula is used with $b = 1$, the result is wrong whenever $b \ne 1$ and $SP_{eff} \ne PV$, so an implementation must use the structure it actually applies.

#### Cascade Control

The primary controller's output is the secondary's setpoint. The secondary usually needs only derivative on measurement. A ramp on the secondary's setpoint would add lag inside the cascade and reduce its speed advantage, so avoid it unless a specific rate limit protects the actuator. [Inference] Rate limiting the primary's output is often a more suitable place to protect the secondary.

#### Remote Setpoints

When the setpoint comes from another system, the remote value may change abruptly on a mode switch. Ramp the effective setpoint from the local value to the remote value when the source changes.

#### Feedforward From Setpoint

A 2-DOF controller can add a **setpoint feedforward** term so that the OUT moves in advance toward its expected final value, reducing the lag during a ramp. [Unverified] Practical use depends on a reasonable estimate of the steady-state process gain, so confirm the gain by testing before relying on it.

---

### Selecting and Tuning $b$: A Worked Approach

1. **Tune for disturbance rejection first.** Choose $K_c$, $T_i$ (and $T_d$) for the best load-disturbance recovery that remains stable with an acceptable margin.
2. **Apply a setpoint step** with $b = 1$ and record the overshoot and OUT peak.
3. **Reduce $b$ in steps** (for example 1.0, 0.8, 0.6, 0.4) and repeat the same step each time.
4. **Compare** overshoot, settling time, and OUT peak.
5. **Choose the lowest overshoot** that still settles within the required time.
6. **Confirm disturbance response** is unchanged.

| Trial (illustrative) | $b$ | Overshoot | Settling time | Peak OUT |
| --- | --- | --- | --- | --- |
| 1 | 1.0 | 28 % | 140 s | 100 % (saturated) |
| 2 | 0.8 | 19 % | 120 s | 92 % |
| 3 | 0.6 | 9 % | 115 s | 74 % |
| 4 | 0.4 | 3 % | 150 s | 55 % |
| 5 | 0.2 | 0 % | 240 s | 38 % |

[Inference] The table follows the typical trend, where the best compromise falls near the middle values. It is not recorded data, so repeat the test on the real loop.

---

### Structured Text Implementation

The following IEC 61131-3 function block implements a PI controller with a **setpoint rate limiter** (separate up and down rates), an optional **first-order setpoint filter**, and **proportional setpoint weighting**. Derivative action is omitted for clarity. It includes manual tracking that accounts for the weight $b$, and conditional-integration anti-windup. It is a teaching example. A production version also needs derivative on measurement, PV filtering, alarm handling, and ramp-hold logic.

```pascal
FUNCTION_BLOCK FB_PI_SPShaping
VAR_INPUT
    Auto          : BOOL;    // TRUE = automatic, FALSE = manual
    SPTarget      : REAL;    // target setpoint, engineering units
    PV            : REAL;    // process variable, engineering units
    ManualOut     : REAL;    // manual output, %
    Kc            : REAL;    // controller gain, % per engineering unit (> 0)
    Ti            : REAL;    // integral time, seconds (> 0)
    Ts            : REAL;    // sample period, seconds (> 0)
    WeightB       : REAL;    // proportional setpoint weight, 0.0 to 1.0
    RateUp        : REAL;    // max SP rise rate, eng. units per second (0 = unlimited)
    RateDown      : REAL;    // max SP fall rate, eng. units per second (0 = unlimited)
    FilterTf      : REAL;    // setpoint filter time constant, seconds (0 = off)
    OutMin        : REAL;    // output low limit, %
    OutMax        : REAL;    // output high limit, %
    DirectActing  : BOOL;    // TRUE = direct acting, FALSE = reverse acting
END_VAR
VAR_OUTPUT
    OUT           : REAL;    // controller output, %
    SPEff         : REAL;    // effective setpoint used by the algorithm
    Saturated     : BOOL;
    Fault         : BOOL;
END_VAR
VAR
    iTerm         : REAL := 0.0;   // integral contribution, % (stored directly)
    spRamped      : REAL;          // setpoint after the rate limiter
    eP            : REAL;          // weighted error for proportional term
    eI            : REAL;          // full error for integral term
    uCmd          : REAL;
    iStep         : REAL;
    alpha         : REAL;
    stepUp        : REAL;
    stepDown      : REAL;
    delta         : REAL;
    firstScan     : BOOL := TRUE;
END_VAR

// Parameter validation
IF (Ti <= 0.0) OR (Ts <= 0.0) OR (OutMax <= OutMin)
   OR (WeightB < 0.0) OR (WeightB > 1.0) OR (FilterTf < 0.0) THEN
    Fault := TRUE;
    OUT := OutMin;
    RETURN;
END_IF;
Fault := FALSE;

// First scan: start from the current PV so that the initial error is zero
IF firstScan THEN
    spRamped := PV;
    SPEff := PV;
    firstScan := FALSE;
END_IF;

// ---------- Manual mode: track PV and output ----------
IF NOT Auto THEN
    OUT := LIMIT(OutMin, ManualOut, OutMax);
    spRamped := PV;            // effective setpoint follows PV in manual
    SPEff := PV;

    // Weighted proportional error with SPEff = PV
    IF DirectActing THEN
        eP := PV - WeightB * SPEff;
    ELSE
        eP := WeightB * SPEff - PV;
    END_IF;

    // Integral state aligns so that Kc*eP + iTerm reproduces OUT
    iTerm := OUT - Kc * eP;
    iTerm := LIMIT(OutMin - OutMax, iTerm, OutMax - OutMin);
    Saturated := FALSE;
    RETURN;
END_IF;

// ---------- Automatic mode ----------
// 1) Rate limiter on the target setpoint
stepUp   := RateUp * Ts;
stepDown := RateDown * Ts;
delta := SPTarget - spRamped;

IF delta > 0.0 THEN
    IF (RateUp > 0.0) AND (delta > stepUp) THEN
        delta := stepUp;
    END_IF;
ELSIF delta < 0.0 THEN
    IF (RateDown > 0.0) AND (-delta > stepDown) THEN
        delta := -stepDown;
    END_IF;
END_IF;
spRamped := spRamped + delta;

// 2) Optional first-order filter on the ramped setpoint
IF FilterTf > 0.0 THEN
    alpha := Ts / (FilterTf + Ts);
    SPEff := SPEff + alpha * (spRamped - SPEff);
ELSE
    SPEff := spRamped;
END_IF;

// 3) Weighted proportional error and full integral error
IF DirectActing THEN
    eP := PV - WeightB * SPEff;
    eI := PV - SPEff;
ELSE
    eP := WeightB * SPEff - PV;
    eI := SPEff - PV;
END_IF;

iStep := Kc * Ts / Ti * eI;
uCmd  := Kc * eP + iTerm + iStep;

// 4) Conditional-integration anti-windup
IF uCmd > OutMax THEN
    OUT := OutMax;
    IF iStep < 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSIF uCmd < OutMin THEN
    OUT := OutMin;
    IF iStep > 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSE
    OUT := uCmd;
    iTerm := iTerm + iStep;
END_IF;

Saturated := (OUT >= OutMax) OR (OUT <= OutMin);

END_FUNCTION_BLOCK
```

**Usage Notes**

- The rate limiter and filter work on the *setpoint*. The weight $b$ works *inside* the controller on the proportional term only. The integral term uses the full error $SP_{eff} - PV$, so no steady-state offset remains.
- `RateUp` or `RateDown` set to zero disables the limit in that direction. `FilterTf` set to zero disables the filter.
- While in Manual, the effective setpoint follows the PV and the integral state is initialized using the weighted proportional term. The first Auto scan then begins with no step in OUT.
- With `WeightB` less than 1 and $SP_{eff} = PV$, the proportional term is $K_c\,(b - 1)\,PV$ and is generally nonzero, so the integral state holds the compensating value. This is intended behavior and not a fault.
- Change `WeightB` only while in Manual. A change in Auto alters the proportional term immediately and steps OUT, unless the integral is adjusted by $-K_c\,\Delta b\,SP_{eff}$ at the same moment.
- Derivative action, if added, should use the measurement only ($c = 0$).
- Time units (seconds versus minutes) must match what the target PID block expects, and rate units must match the engineering units of the PV.

---

### Vendor Implementations

[Unverified] The descriptions below are recalled from vendor documentation and can differ by product, firmware, and software version. Confirm every detail in the current manual before relying on it.

| Platform | Typical setpoint-handling features |
| --- | --- |
| Siemens TIA Portal PID_Compact | Proportional action weighting and derivative action weighting parameters, plus a setpoint ramp option in the configuration |
| Rockwell Logix PID and PIDE | Options for derivative on PV and setpoint ramping, plus 2-DOF style weighting in function-block versions |
| CODESYS and IEC-library PID blocks | Varies by library, with some offering setpoint weights and others offering only derivative on measurement |
| Standalone temperature and process controllers | Setpoint ramp or "soft start" rate parameters, ramp-and-soak program modes |
| Drives (VFD PID functions) | Acceleration and deceleration ramps on the speed or process reference |

---

### Commissioning and Verification

#### Test Procedure

1. **Verify the baseline.** Confirm controller action, scaling, limits, and anti-windup.
2. **Record a setpoint step** with ramping off and $b = 1$. Note overshoot, OUT peak, and settling time.
3. **Enable derivative on measurement** (if derivative is used) and repeat. Confirm the spike is gone.
4. **Adjust $b$** in steps and record the effect.
5. **Enable the ramp** at the process-limited rate and repeat. Observe the tracking error between $SP_{eff}$ and PV.
6. **Test large and small steps**, and both directions (up and down).
7. **Test a load disturbance** and confirm the response is unchanged by $b$ or the ramp.
8. **Test mode transfers.** Switch Manual to Auto and Auto to Manual with $SP_{eff}$ differing from the target.
9. **Test at the output limits.** Confirm that saturation clears promptly and the loop does not wind up.
10. **Record trends** and document the final settings.

| Test | Pass criterion |
| --- | --- |
| Large setpoint step | OUT stays within a planned range, with acceptable overshoot |
| Derivative spike | No spike in OUT at the setpoint change |
| Disturbance recovery | Matches the response without setpoint shaping |
| Ramp tracking | PV follows $SP_{eff}$ within the allowed deviation |
| Manual to Auto | No step in OUT |
| Direction symmetry | Up and down changes both behave acceptably |

#### Operator Interface Considerations

- Display **both** the target setpoint and the effective (ramped) setpoint, so operators know the loop is moving toward the target.
- Show a clear indicator when a ramp is active, and an estimated time to reach the target.
- Provide an option to **hold** or **abort** the ramp, and define what happens to the effective setpoint (freeze at present value or jump to target).
- Log setpoint changes with the operator identity and time.

---

### Common Pitfalls

- **Treating weighting as a substitute for anti-windup.** Weighting reduces the initial demand, but a large disturbance can still saturate the output.
- **Applying the weight to the integral term.** The integral must see the full error, or a permanent offset remains.
- **Forgetting derivative on measurement.** Setpoint steps then cause derivative spikes.
- **Initializing the integral with the wrong formula.** Using $u_{prev} - K_c\,e$ when the proportional term acts on $b\,SP - PV$ produces a bump.
- **Changing $b$ in Auto.** The proportional term jumps immediately.
- **Ramp rate too fast for the process.** The output saturates anyway, and the PV lags far behind $SP_{eff}$.
- **Ramp rate too slow.** The process takes longer than necessary, and operators lose confidence in the loop.
- **Using one rate for both directions.** Cooling is often slower than heating (or the reverse), so use separate rates where the process is asymmetric.
- **Ramping a cascade secondary.** The added lag can reduce the benefit of the inner loop.
- **Hiding the effective setpoint.** Operators may think the loop failed to reach the target.
- **Not accounting for ramp tracking error.** A ramp-following process lags the moving setpoint, which matters for recipes with tight profile requirements.
- **Filter time constant too large.** The setpoint response becomes sluggish.
- **Expecting ramping or weighting to improve disturbance rejection.** They affect the setpoint path only.
- **Mixing units.** Rate in units per minute entered into a block expecting units per second shifts the ramp by a factor of 60.
- **Using weighting with $b = 0$ on a loop with a short $T_i$.** The response becomes integral-driven, and oscillation can appear.

---

### Checkpoints

**Checkpoint 1.** A PI controller has $K_c = 5$. The setpoint steps by 12 units. With $b = 0.6$, what is the immediate jump in OUT?

*Answer:* $\Delta u = K_c\,b\,\Delta SP = 5 \times 0.6 \times 12 = 36\ \%$.

**Checkpoint 2.** A temperature loop must move from 40 °C to 100 °C at no more than 2 °C/min. How long does the ramp take, and how far does $SP_{eff}$ move per scan at $T_s = 1\ \text{s}$?

*Answer:* $t_{ramp} = 60 / 2 = 30\ \text{min}$. The rate is $2/60 = 0.0333\ °C/s$, so each 1 s scan moves $SP_{eff}$ by about 0.0333 °C.

**Checkpoint 3.** Why must the integral term use the full error $SP - PV$ even when $b < 1$?

*Answer:* If the integral used a weighted setpoint, the loop would settle where the weighted error is zero, leaving a steady offset between SP and PV. The full error drives the integral until $PV = SP$.

**Checkpoint 4.** A controller has $b = 0.5$, $K_c = 2$, $SP_{eff} = 80$, $PV = 76$ (reverse acting), and was in Manual at $OUT = 55\ \%$. What integral state gives a bumpless transfer?

*Answer:* The weighted proportional error is $0.5 \times 80 - 76 = -36$, so the proportional term is $2 \times (-36) = -72\ \%$. $I_{init} = 55 - (-72) = 127\ \%$. This lies outside a 0–100 % range, so the integral state needs a range that permits it, or the design should reconsider using a large offset in the PV term. Setting $SP_{eff} = PV$ during Manual lowers the weighted error to $0.5 \times 76 - 76 = -38$, which still leaves a large negative proportional term for small $b$. [Inference] This shows that a small $b$ with a large PV in engineering units gives a large internal offset, so many implementations apply weighting to the *deviation* from a reference instead, or work on scaled percent-of-span values, where the effect is smaller. Check how the target block defines the weighted error.

**Checkpoint 5.** Which of the two, a ramp or a first-order setpoint filter, limits the actuator demand more strictly for very large setpoint steps, and why?

*Answer:* The ramp, because its rate is fixed at $R$ regardless of step size. The filter's initial rate equals $\Delta SP / T_f$, which grows with the step.

**Checkpoint 6.** A loop recovers well from load disturbances but overshoots on setpoint steps. Which two changes reduce the overshoot without altering disturbance response?

*Answer:* Reduce the proportional weight $b$ (or add a setpoint filter), and add a setpoint ramp. Neither touches the PV path, which keeps the full gain.

**Checkpoint 7.** Why is derivative on measurement ($c = 0$) common?

*Answer:* It removes the derivative spike caused by a setpoint step, while the derivative still damps PV movements.

**Checkpoint 8.** A ramp is running and the PV lags $SP_{eff}$ by a growing amount because the heater is at 100 %. What feature protects against this?

*Answer:* Ramp hold on deviation, which pauses the ramp when $|SP_{eff} - PV|$ exceeds a threshold, together with anti-windup to keep the integral from accumulating.

---

**Conclusion**

Setpoint ramping and weighting both soften the controller's reaction to setpoint changes, but they act at different points. Ramping shapes the setpoint signal, limits its rate for any step size, and keeps the error small while the process follows. Weighting changes the controller structure, scaling the proportional (and derivative) response to the setpoint while leaving the integral action and the disturbance response intact. A filter offers a smooth, simple alternative to a ramp for moderate steps. Used together with derivative on measurement, anti-windup, and bumpless transfer logic, these features let a loop be tuned for disturbance rejection while still giving gentle, predictable setpoint behavior. Test both directions and the limits, show operators the effective setpoint, and treat the settings as values to verify on the real process.

**Next Steps**

- Two-degree-of-freedom PID design and the reference model approach
- Anti-windup strategies and their interaction with ramping
- Bumpless transfer in structures with weighted setpoints
- Ramp-and-soak profile controllers and recipe management
- Feedforward from the setpoint to reduce ramp tracking error
- Derivative filtering and measurement noise handling
- Cascade control and setpoint handling for secondary loops
- Process-specific ramp limits: furnaces, reactors, drives, and compressors
- Loop performance assessment for setpoint tracking versus disturbance rejection