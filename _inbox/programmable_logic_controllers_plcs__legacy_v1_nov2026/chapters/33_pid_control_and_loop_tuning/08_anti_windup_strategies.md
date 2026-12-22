## Anti Windup Strategies


### Prerequisites

Anti-windup builds on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller.
- **Standard (ideal) PID form:**

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

where $K_c$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time.

- **Integral action:** the term that accumulates error over time. It removes steady-state offset, but it keeps growing as long as the error has the same sign.
- **Actuator saturation:** the physical limit of the final control element. A valve cannot open beyond 100 % or close below 0 %, a heater cannot deliver more than its rated power, and a drive cannot exceed its maximum speed.
- **Discrete-time PID:** the form executed by a PLC at a fixed scan or sample time $T_s$, where the integral becomes a running sum.
- **Bumpless transfer:** switching controller modes (Manual, Auto, Cascade) without a sudden jump in OUT.

**Key Points**

- **Integral windup** occurs when the integral term keeps accumulating while the actuator is saturated and therefore cannot respond to the controller's demand.
- **Anti-windup** is the set of techniques that limit or correct this accumulation.
- Anti-windup is not optional in practice. Any loop with a bounded actuator can wind up.

---

### Concrete Example First

A reverse acting temperature loop heats a tank. The setpoint is raised from 50 °C to 90 °C. The heater can deliver at most 100 % output, and the tank needs several minutes to warm up.

| Time | PV (°C) | Error (°C) | Controller demand | Actual OUT | Integral term |
| --- | --- | --- | --- | --- | --- |
| 0 s | 50 | 40 | 160 % | 100 % | starts growing |
| 120 s | 70 | 20 | 150 % (integral large) | 100 % | still growing |
| 240 s | 88 | 2 | 140 % | 100 % | very large |
| 300 s | 91 | −1 | 130 % | 100 % | still large |
| 360 s | 93 | −3 | 110 % | 100 % | slowly unwinding |
| 420 s | 95 | −5 | 90 % | 90 % | still large |

[Inference] These numbers illustrate the typical pattern and are not recorded data. The PV passes the setpoint at about 270 s, yet the output stays high for minutes afterward, because the integral term had accumulated a large value while OUT was clamped at 100 %. The integral can only unwind by accumulating **negative** error for a long time. The result is a large overshoot and a slow recovery. This is integral windup.

Without windup, the integral term would have stayed modest, OUT would have started falling as the PV approached the setpoint, and the overshoot would have been far smaller.

---

### What Windup Is and Why It Happens

#### Mechanism

A controller computes a demand $u_{cmd}$. The actuator applies a limited value:

$$u_{act} = \text{sat}(u_{cmd}) = \begin{cases} u_{max} & u_{cmd} > u_{max} \\ u_{cmd} & u_{min} \le u_{cmd} \le u_{max} \\ u_{min} & u_{cmd} < u_{min} \end{cases}$$

When $u_{cmd}$ exceeds the limit, $u_{act}$ stays fixed, and the PV does not respond to further increases in demand. The error persists, and the integral term continues to accumulate:

$$I(t) = \frac{K_c}{T_i}\int_0^t e(\tau)\,d\tau$$

The integral state then holds a value that no longer reflects what the process needs. When the error finally reverses sign, the stored value must be discharged before the controller leaves saturation.

```mermaid
flowchart TD
    A[Large error, for example after SP step or process upset] --> B[Controller demand exceeds actuator limit]
    B --> C[Actuator saturates]
    C --> D[PV cannot respond faster]
    D --> E[Error persists]
    E --> F[Integral term keeps growing]
    F --> G[PV reaches SP, error reverses]
    G --> H[Integral term still large and positive]
    H --> I[OUT stays saturated]
    I --> J[Large overshoot and slow recovery]
```

#### Common Causes of Saturation

| Cause | Example |
| --- | --- |
| Large setpoint change | Batch heat-up from cold |
| Large load disturbance | Sudden loss of steam supply |
| Process startup | Pump started against a closed valve |
| Actuator limits | Valve at 100 %, drive at maximum speed |
| Manual or override states | Loop in Manual while the controller still calculates |
| Failed or disconnected equipment | Valve sticks, heater trips |
| Selector and override control | Another controller takes over the final element |
| Output limits set by the operator | High and low output clamps |
| Cascade secondary at limit | Inner loop saturated, outer loop continues integrating |

#### Consequences

- Large overshoot after a setpoint change or disturbance
- Long recovery times
- Oscillation, especially with repeated saturation
- Process or product damage (for example, over-temperature)
- Possible safety limit trips
- Equipment wear from sustained saturation followed by large reversals

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="Arial, sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" font-size="15">Windup Effect on PV and OUT (svg_diagram)</text>
<line x1="70" y1="170" x2="660" y2="170" stroke="#333333" stroke-width="2" />
<line x1="70" y1="170" x2="70" y2="45" stroke="#333333" stroke-width="2" />
<text x="24" y="110" fill="#000000" transform="rotate(-90 24,110)">PV</text>
<line x1="70" y1="80" x2="660" y2="80" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="652" y="72" text-anchor="end" fill="#000000">setpoint</text>
<path d="M70,160 C150,155 220,120 270,85 C320,50 380,45 430,60 C490,80 540,82 660,80" fill="none" stroke="#d93025" stroke-width="3" />
<text x="440" y="48" fill="#d93025">with windup: large overshoot</text>
<path d="M70,160 C150,155 220,118 270,95 C320,80 380,80 440,80 C520,80 600,80 660,80" fill="none" stroke="#188038" stroke-width="3" />
<text x="520" y="102" fill="#188038">with anti-windup</text>
<line x1="70" y1="340" x2="660" y2="340" stroke="#333333" stroke-width="2" />
<line x1="70" y1="340" x2="70" y2="215" stroke="#333333" stroke-width="2" />
<text x="24" y="285" fill="#000000" transform="rotate(-90 24,285)">OUT</text>
<line x1="70" y1="225" x2="660" y2="225" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="652" y="217" text-anchor="end" fill="#000000">100 % limit</text>
<polyline points="70,225 380,225 430,260 480,300 540,315 660,310" fill="none" stroke="#d93025" stroke-width="3" />
<polyline points="70,225 270,225 320,255 380,290 440,300 660,300" fill="none" stroke="#188038" stroke-width="3" />
<text x="365" y="372" text-anchor="middle" fill="#000000">Time</text>
</svg>

The illustration is schematic. It shows the typical shape and is not data from a real loop.

---

### Strategy 1: Integral Clamping (Conditional Integration)

#### Idea

Stop integrating when the output is saturated **and** the integral would push it further into saturation. The integral resumes as soon as the error changes sign or the output leaves the limit.

#### Rule

$$I_k = \begin{cases} I_{k-1} & \text{if } (u_{cmd} \ge u_{max}\ \text{and}\ e_k > 0)\ \text{or}\ (u_{cmd} \le u_{min}\ \text{and}\ e_k < 0) \\ I_{k-1} + \dfrac{K_c\,T_s}{T_i}\,e_k & \text{otherwise} \end{cases}$$

The error sign convention matches the controller action. For a direct acting controller, the signs of the conditions follow the sign of the error as defined in that controller.

#### Worked Example

Parameters: $K_c = 2$, $T_i = 20\ \text{s}$, $T_s = 1\ \text{s}$, limits 0–100 %. At some scan, $I_{k-1} = 60\ \%$, $e_k = 15$.

$$u_{cmd} = K_c e_k + I = 2 \times 15 + 60 = 90\ \%$$

This lies inside the limits, so integration continues:

$$I_k = 60 + \frac{2 \times 1}{20}\times 15 = 61.5\ \%$$

On a later scan, $I_{k-1} = 85\ \%$ and $e_k = 12$:

$$u_{cmd} = 2 \times 12 + 85 = 109\ \%$$

This exceeds 100 % and $e_k > 0$, so integration is frozen and $I_k = 85\ \%$.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Very simple to implement | Can freeze the integral too early if the proportional term alone causes saturation |
| Requires no extra tuning parameter | Behavior depends on how the saturation test is written |
| Widely used in PLC libraries | Does not use information about the actual actuator position |
| Easy to understand and diagnose | Slow recovery if the integral was already large when saturation began |

---

### Strategy 2: Integral Clamping to Fixed Limits (Integral Term Limiting)

#### Idea

Limit the **integral state itself** to a configured range, independent of the total output.

$$I_k = \text{clamp}\left(I_{k-1} + \frac{K_c\,T_s}{T_i}\,e_k,\ I_{min},\ I_{max}\right)$$

A common choice is $I_{min} = u_{min}$ and $I_{max} = u_{max}$, so the integral can never demand more than the actuator can deliver on its own.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Trivial to implement | The integral can still be large enough to hold the output at a limit |
| Bounded integral state at all times | A fixed range may be too wide or too narrow for the current proportional contribution |
| Easy to configure | Does not respond to the difference between demand and actual output |

[Inference] Because this method does not consider the proportional term, it is a weaker defense than conditional integration or back-calculation, although it is better than no protection.

---

### Strategy 3: Back-Calculation (Tracking Anti-Windup)

#### Idea

Feed the difference between the **actuator output** and the **controller demand** back into the integrator. When the output saturates, this difference drives the integral state down until the demand returns to the limit. The integral then stops growing and sits just at the edge of saturation.

#### Continuous Form

$$\frac{dI}{dt} = \frac{K_c}{T_i}\,e(t) + \frac{1}{T_t}\left(u_{act}(t) - u_{cmd}(t)\right)$$

where $T_t$ is the **tracking time constant**. A smaller $T_t$ unwinds the integral faster.

#### Discrete Form

$$I_k = I_{k-1} + \frac{K_c\,T_s}{T_i}\,e_k + \frac{T_s}{T_t}\left(u_{act,k} - u_{cmd,k}\right)$$

When the actuator is not saturated, $u_{act} = u_{cmd}$, so the correction vanishes and the controller behaves as a normal PID.

#### Choosing the Tracking Time $T_t$

| Guideline | Notes |
| --- | --- |
| $T_t = \sqrt{T_i\,T_d}$ | A frequently cited choice for PID controllers with derivative action |
| $T_t = T_i$ | A common choice for PI controllers |
| $T_t$ smaller than $T_i$ | Faster unwinding, but may interact with noise or the actuator's own dynamics |

[Unverified] These choices come from widely cited rules of thumb. Because the best value depends on the process and the saturation pattern, confirm the choice by testing.

#### Worked Example

Parameters: $K_c = 2$, $T_i = 20\ \text{s}$, $T_s = 1\ \text{s}$, $T_t = 10\ \text{s}$, limits 0–100 %. At one scan, $I_{k-1} = 85\ \%$ and $e_k = 12$.

$$u_{cmd} = 2 \times 12 + 85 + \frac{2 \times 1}{20}\times 12 = 24 + 86.2 = 110.2\ \%$$

(using the updated integral estimate for this illustration). The actuator applies $u_{act} = 100\ \%$.

Without tracking: $I_k = 85 + 1.2 = 86.2\ \%$.

With back-calculation:

$$I_k = 85 + 1.2 + \frac{1}{10}(100 - 110.2) = 86.2 - 1.02 = 85.18\ \%$$

The correction pulls the integral state back. After a few scans in saturation, the integral settles at a value where the demand just equals the limit. When the error reverses, the output leaves saturation almost at once.

```mermaid
flowchart LR
    E[Error e] --> P[Kc times e]
    E --> I[Integrator Kc over Ti]
    P --> S[Sum: u_cmd]
    I --> S
    S --> SAT[Saturation block]
    SAT --> UACT[u_act to actuator]
    S --> D[Difference: u_act minus u_cmd]
    UACT --> D
    D --> G[Gain 1 over Tt]
    G --> I
```

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Responds smoothly, with no on/off logic | Adds a tuning parameter $T_t$ |
| Works for any saturation source, including downstream limits | Needs knowledge of the true actuator output |
| Handles proportional-term saturation correctly | Poorly chosen $T_t$ can slow the recovery or cause chatter |
| Integral state keeps a meaningful value | Slightly more code than clamping |

---

### Strategy 4: Actuator Feedback (Output Tracking, Real Output Feedback)

#### Idea

Use a **measured actuator position or downstream value** (not just the controller's own clamped output) as the tracking reference. This catches limits imposed outside the controller: a rate limiter, a split-range block, a selector, a valve positioner with a smaller stroke, or a drive that hits current limit.

In back-calculation form, $u_{act}$ is replaced by the **measured** actuator signal:

$$I_k = I_{k-1} + \frac{K_c\,T_s}{T_i}\,e_k + \frac{T_s}{T_t}\left(u_{meas,k} - u_{cmd,k}\right)$$

#### When It Matters

- A valve with a positioner that cannot reach the commanded position
- A VFD with torque or current limits that clip the speed reference
- Split-range output blocks that map OUT into two actuator ranges
- Override or selector structures where a different controller drives the final element
- Rate-of-change limiters downstream of the PID

#### Considerations

| Consideration | Explanation |
| --- | --- |
| Signal quality | Noisy position feedback injects noise into the integrator |
| Scaling | Feedback must be scaled to the same range as OUT |
| Lag | A slow actuator introduces lag in the tracking signal |
| Fault handling | A failed feedback signal must not freeze or disturb the integral state |

PLC PID blocks that expose a **tracking input** or **external reset feedback** input provide this behavior, and many process-control libraries use it for selectors and cascades.

---

### Strategy 5: Integrator Reset and Conditional Reset

#### Idea

Reset the integral state to a defined value when a specific condition occurs, such as leaving saturation, a mode change, or a large setpoint change.

| Reset trigger | Typical action |
| --- | --- |
| Mode change from Manual to Auto | Initialize the integral so the output matches the current manual output (bumpless transfer) |
| Output at limit for longer than a set time | Slowly decay the integral or set it to the limit-compatible value |
| Large setpoint change | Optionally preload or limit the integral |
| Fault or interlock | Reset the integral to a safe value |

#### Limitations

- A hard reset can cause an output jump, so use it only when a bump is acceptable or when combined with a ramp.
- [Inference] Reset rules are easy to apply inconsistently across a plant, so they work best when built into a standard block and not written ad hoc.

---

### Strategy 6: Setpoint Ramping and Setpoint Limiting

#### Idea

Reduce the cause of saturation. If the setpoint is applied as a ramp at a rate the process can follow, the error stays small and the actuator is less likely to saturate.

$$SP_{eff}(t) = SP_{eff}(t - T_s) + \text{clamp}\left(SP_{target} - SP_{eff}(t - T_s),\ -R\,T_s,\ +R\,T_s\right)$$

where $R$ is the maximum ramp rate in engineering units per second.

#### Setpoint Weighting

Reducing the proportional weight on setpoint changes ($b < 1$) lowers the initial kick that often drives OUT to a limit:

$$u(t) = K_c\left[b\,SP(t) - PV(t)\right] + \frac{K_c}{T_i}\int_0^t \left[SP(\tau) - PV(\tau)\right]d\tau$$

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Treats the cause and not only the symptom | Does not help with load disturbances that saturate the output |
| Gives gentler process behavior | Slows setpoint tracking |
| Combines well with any other method | Requires a sensible ramp rate for the process |

Setpoint ramping reduces windup risk but does **not replace** a true anti-windup mechanism.

---

### Strategy 7: Velocity (Incremental) Form

#### Idea

The **velocity form** computes the *change* in output at each scan and adds it to the previous output:

$$\Delta u_k = K_c\left[(e_k - e_{k-1}) + \frac{T_s}{T_i}\,e_k + \frac{T_d}{T_s}\,(e_k - 2e_{k-1} + e_{k-2})\right]$$



$$u_k = \text{clamp}\left(u_{k-1} + \Delta u_k,\ u_{min},\ u_{max}\right)$$

Because the stored state is the clamped output itself, no separate integral state exists to wind up. The integral action is built into the accumulation of $\Delta u$, and the clamp limits it automatically.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Inherent protection against integral windup | Still needs care with the derivative term and noise |
| Easy bumpless transfer (the output is the state) | Does not work well with a P-only controller, because the proportional action is also integrated |
| Natural fit for stepper-motor-style (incremental) actuators | Harder to inspect the individual P, I, and D contributions |

[Inference] Velocity form behaves like integral clamping at the output limits, so it offers a neat structural solution but less flexibility than back-calculation.

---

### Strategy 8: Conditional Integration Based on Error Magnitude

#### Idea

Integrate only when the error is **within a defined band** around the setpoint, so the integral is inactive during large transients.

$$I_k = \begin{cases} I_{k-1} + \dfrac{K_c T_s}{T_i}\,e_k & |e_k| \le e_{band} \\ I_{k-1} & |e_k| > e_{band} \end{cases}$$

This is sometimes called **integral separation** or **integral band**.

#### Considerations

| Consideration | Explanation |
| --- | --- |
| Choosing $e_{band}$ | Large enough that normal regulation integrates freely, small enough that saturating errors are excluded |
| Risk | Persistent error outside the band never integrates, so offset can remain |
| Use | Often combined with other methods, particularly for batch heat-up and large setpoint changes |

[Unverified] Integral separation is popular in some industries, but different sources define the band in different ways, so test it on the specific loop.

---

### Strategy 9: Cascade, Override, and Split-Range Considerations

Anti-windup matters in more than single loops. In multi-controller structures, saturation can occur in a different block from the one that is integrating.

#### Cascade Control

The outer (primary) controller's output is the setpoint of the inner (secondary) loop. When the secondary saturates, the primary must stop integrating.

- Provide the **secondary's status** (at high limit, at low limit) to the primary.
- Use the secondary's actual setpoint, after its own limits, as the tracking signal for the primary (back-calculation).
- Many process-control blocks offer "high limited" and "low limited" status outputs for this purpose.

#### Override and Selector Control

When a selector chooses between several controllers, only one is in command at a time. The controllers that are **not selected** must not wind up.

- Each non-selected controller tracks the selected output through its tracking input, or
- Each non-selected controller is held in a tracking mode, so it is ready to take over without a bump.

#### Split-Range Control

When one controller drives two actuators over different segments of its output range (for example heating and cooling), saturation of one actuator at the segment boundary should not freeze the integral. Output tracking from the split-range block gives the right feedback.

```mermaid
flowchart TD
    A[Primary PID] -->|OUT becomes secondary SP| B[Secondary PID]
    B --> C[Actuator]
    B -->|Limited status or tracked SP| A
    D[Selector] --> C
    E[Controller 1] --> D
    F[Controller 2] --> D
    D -->|Selected output as tracking signal| E
    D -->|Selected output as tracking signal| F
```

---

### Strategy 10: Manual Mode, Tracking, and Bumpless Transfer

Windup can also occur while a loop is in Manual if the PID keeps calculating with no tracking. When the operator switches to Auto, the integral state may hold a stale value, causing a large bump.

**Standard practice:**

1. In Manual, force the controller to **track** the manual output. The integral state is set so that $u_{cmd} = u_{manual}$.
2. Also set the effective setpoint equal to the PV (or let the controller track the PV) so that the error is small when Auto begins.
3. On switching to Auto, resume normal integration from that initialized state.

The tracking relation for the integral state in Manual is:

$$I = u_{manual} - K_c\,e$$

(for the ideal form with proportional action on error).

---

### Choosing a Strategy

| Situation | Suggested approach |
| --- | --- |
| Basic single loop, simple PLC block | Conditional integration or integral clamping |
| Loop with proportional-term saturation | Back-calculation |
| Downstream limits, rate limiters, positioners, split-range | Actuator feedback with back-calculation |
| Cascade or override control | Status/tracking signals and back-calculation |
| Frequent large setpoint changes | Setpoint ramping plus conditional integration or back-calculation |
| Incremental or stepper-style actuators | Velocity form |
| Batch heat-up from cold | Integral separation plus back-calculation, and setpoint ramping |
| Safety-critical loops | Back-calculation with actuator feedback, plus alarms and limits |

[Inference] Most production control systems combine several techniques, for example output clamping, back-calculation, and a setpoint ramp. A single method seldom covers every saturation source.

---

### Structured Text Implementation

The following IEC 61131-3 function block implements a PI controller with **selectable anti-windup**: conditional integration (clamping), or back-calculation with optional external feedback. It includes manual tracking for bumpless transfer. It is a teaching example. A production version also needs derivative action, PV filtering, rate limiting, and alarm handling.

```pascal
FUNCTION_BLOCK FB_PI_AntiWindup
VAR_INPUT
    Auto         : BOOL;    // TRUE = automatic, FALSE = manual (tracking)
    SP           : REAL;    // setpoint, engineering units
    PV           : REAL;    // process variable, engineering units
    ManualOut    : REAL;    // manual output, %
    Kc           : REAL;    // controller gain, % per engineering unit (> 0)
    Ti           : REAL;    // integral time, seconds (> 0)
    Ts           : REAL;    // sample period, seconds (> 0)
    Tt           : REAL;    // tracking time constant, seconds (> 0)
    OutMin       : REAL;    // output low limit, %
    OutMax       : REAL;    // output high limit, %
    Method       : INT;     // 1 = conditional integration, 2 = back-calculation
    UseFeedback  : BOOL;    // TRUE = use external actuator feedback in method 2
    ActFeedback  : REAL;    // measured actuator signal, % (same scale as OUT)
    DirectActing : BOOL;    // TRUE = direct acting, FALSE = reverse acting
END_VAR
VAR_OUTPUT
    OUT          : REAL;    // controller output, %
    Saturated    : BOOL;    // TRUE when the output is clamped
    Fault        : BOOL;    // TRUE if parameters invalid
END_VAR
VAR
    iTerm        : REAL := 0.0;   // integral state, %
    e            : REAL;
    uCmd         : REAL;
    uAct         : REAL;
    iStep        : REAL;
    reference    : REAL;
END_VAR

// Parameter validation
IF (Ti <= 0.0) OR (Ts <= 0.0) OR (Tt <= 0.0) OR (OutMax <= OutMin) THEN
    Fault := TRUE;
    OUT := OutMin;
    RETURN;
END_IF;
Fault := FALSE;

// Error with action selection
IF DirectActing THEN
    e := PV - SP;
ELSE
    e := SP - PV;
END_IF;

// Manual mode: output follows manual value, integral tracks for bumpless transfer
IF NOT Auto THEN
    OUT := LIMIT(OutMin, ManualOut, OutMax);
    iTerm := OUT - Kc * e;
    iTerm := LIMIT(OutMin, iTerm, OutMax);
    Saturated := FALSE;
    RETURN;
END_IF;

// Automatic mode
iStep := Kc * Ts / Ti * e;
uCmd  := Kc * e + iTerm + iStep;

IF Method = 2 THEN
    // Back-calculation
    uAct := LIMIT(OutMin, uCmd, OutMax);
    IF UseFeedback THEN
        reference := ActFeedback;
    ELSE
        reference := uAct;
    END_IF;
    iTerm := iTerm + iStep + (Ts / Tt) * (reference - uCmd);
    OUT := uAct;
ELSE
    // Conditional integration (clamping)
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
END_IF;

// Final safety bound on integral state
iTerm := LIMIT(OutMin - OutMax, iTerm, OutMax - OutMin);

Saturated := (OUT >= OutMax) OR (OUT <= OutMin);

END_FUNCTION_BLOCK
```

**Usage Notes**

- Keep $K_c$ positive and use `DirectActing` to select the action. The sign of the error then flips the sign of both the proportional and integral contributions.
- In method 2, the tracking correction acts on the **difference** between the feedback reference and the demand. With `UseFeedback := FALSE`, the reference is the controller's own clamped output.
- Choose $T_t$ in seconds, consistent with `Ti` and `Ts`. For this PI example, a starting value near $T_i$ is common, but test it on the real loop.
- Switching `Auto` from FALSE to TRUE initializes the integral so that the output continues smoothly. Test this behavior before commissioning.
- The final bound on `iTerm` is a coarse safety net. It does not replace the primary anti-windup method.
- Change `Method`, `Tt`, or the action only while the loop is in Manual to avoid output steps.

---

### Simulation Comparison (Illustrative)

A reverse acting temperature loop is modeled as a first-order process with dead time. Setpoint steps from 50 °C to 90 °C. Output limits are 0–100 %. The values below are illustrative of a typical comparison and not recorded results.

| Strategy | Overshoot above 90 °C | Time to settle within 1 °C | OUT behavior |
| --- | --- | --- | --- |
| None | About 12 °C | About 22 min | Stays at 100 % long after PV passes SP |
| Integral limit only (fixed range) | About 7 °C | About 15 min | Leaves saturation late |
| Conditional integration | About 3 °C | About 9 min | Leaves saturation soon after PV crosses SP |
| Back-calculation, $T_t = T_i$ | About 2 °C | About 8 min | Leaves saturation promptly and smoothly |
| Setpoint ramp plus back-calculation | Under 1 °C | About 9 min | Barely saturates |

[Inference] The ranking above is typical, but the actual differences depend on the process dynamics, the tuning, and the size of the disturbance.

---

### Commissioning and Verification

#### Test for Windup

1. Put the loop in Auto at a steady operating point.
2. Make a setpoint change large enough to saturate the output.
3. Observe PV, SP, OUT, and (if accessible) the integral term.
4. Look for **delayed desaturation** (OUT stays at the limit after PV crosses SP) and large overshoot.
5. Repeat with the setpoint ramp disabled and enabled.
6. Test saturation at both the **upper and lower** limits.
7. Test a **load disturbance** that saturates the output, not only a setpoint step.

#### Verify Related Behavior

| Test | What to check |
| --- | --- |
| Manual-to-Auto transfer | No bump in OUT |
| Auto-to-Manual transfer | Integral tracks the manual output |
| Cascade secondary at limit | Primary stops integrating |
| Selector not in control | Non-selected controller tracks, with no windup |
| Actuator held at a limit (for example, valve forced shut) | Controller recovers promptly when the actuator is released |
| Sensor or actuator fault | Controller output and integral state remain bounded and safe |

#### Alarms and Monitoring

- **Output saturation alarm:** OUT at a limit for longer than a set time.
- **Deviation alarm:** $|SP - PV|$ beyond a threshold for a set time.
- **Integral state visibility:** expose the integral term on trends for diagnosis.

A saturation alarm often reveals a process or equipment problem (undersized heater, fouled exchanger, stuck valve), so it helps beyond just windup protection.

---

### Common Pitfalls

- **Assuming the PID block includes anti-windup.** Not every block does by default, and some provide it only when configured. Check the product documentation.
- **Clamping only the output and not the integral.** The output looks limited while the integral state keeps growing.
- **Ignoring downstream limits.** The controller's clamp does not see a valve positioner, a rate limiter, or a drive limit, so use actuator feedback for those.
- **Poorly chosen $T_t$.** Too large gives slow desaturation. Too small can make the loop twitchy or let noise in the feedback pass into the integral.
- **Freezing the integral when only the proportional term saturates.** The loop may then leave an offset after saturation clears.
- **Forgetting the lower limit.** Windup occurs at both ends of the range.
- **No tracking in Manual.** A stale integral state produces a bump on the switch to Auto.
- **Windup in cascades and selectors.** The saturated block is not always the one that is integrating.
- **Treating setpoint ramping as the only fix.** It does not protect against load-disturbance saturation.
- **Changing the action or limits in Auto.** A sudden sign flip or limit change can cause an output jump.
- **Using integral separation with a band that is too narrow.** The integral may never act, leaving offset.
- **Hiding persistent saturation.** A loop that sits at a limit for long periods signals a design or equipment problem that anti-windup alone cannot solve.

---

### Checkpoints

**Checkpoint 1.** A reverse acting PI controller has $u_{cmd} = 120\ \%$, limits of 0–100 %, and a positive error. Under conditional integration, what happens to the integral term on this scan?

*Answer:* The output is above the upper limit and the error is positive, so integration would push further into saturation. The integral is frozen for this scan.

**Checkpoint 2.** In back-calculation, what does the term $\dfrac{1}{T_t}(u_{act} - u_{cmd})$ equal when the actuator is not saturated?

*Answer:* Zero, because $u_{act} = u_{cmd}$. The controller behaves as an ordinary PID.

**Checkpoint 3.** A PI controller has $K_c = 3$, $T_i = 30\ \text{s}$, $T_s = 1\ \text{s}$, $T_t = 15\ \text{s}$. At one scan $e = 10$, $I_{k-1} = 90$, $u_{cmd}$ before tracking is $3 \times 10 + 90 + 1 = 121$, and the actuator is clamped to 100 %. What is the new integral state?

*Answer:* Integral step: $\dfrac{3 \times 1}{30}\times 10 = 1.0$. Tracking term: $\dfrac{1}{15}(100 - 121) = -1.4$. $I_k = 90 + 1.0 - 1.4 = 89.6\ \%$.

**Checkpoint 4.** Why does the velocity form resist windup?

*Answer:* The stored state is the clamped output itself, so there is no separate integral accumulator that can grow beyond the limits.

**Checkpoint 5.** A cascade has a secondary valve loop that sits at 100 % output. What should the primary controller do?

*Answer:* The primary should stop integrating in the direction that demands more from the secondary, using status or tracking information from the secondary (back-calculation or a limited-status input).

**Checkpoint 6.** Why is actuator feedback better than the controller's own clamp when a positioner cannot reach the commanded position?

*Answer:* The controller's clamp only knows its own limits. Actuator feedback shows the true position, so the tracking correction responds to limits that exist outside the controller.

**Checkpoint 7.** A loop overshoots by a large amount on every big setpoint step, but a load disturbance recovers cleanly. What is the most likely issue, and what are two remedies?

*Answer:* Windup during the saturating setpoint step. Remedies include adding conditional integration or back-calculation, and adding setpoint ramping or weighting to reduce the saturation.

**Checkpoint 8.** Name two things to verify about a loop that sits in Manual for a long time while the PID continues to calculate.

*Answer:* That the controller tracks the manual output (so the integral does not accumulate), and that the transfer to Auto is bumpless.

---

**Conclusion**

Integral windup arises whenever an integrating controller drives a bounded actuator into a limit. Anti-windup strategies either stop the integral from accumulating (clamping, conditional integration, integral separation, velocity form), pull it back using the gap between demand and actual output (back-calculation and actuator feedback), or reduce the chance of saturation (setpoint ramping and weighting). Good implementations also handle manual tracking, cascades, selectors, and split-range outputs, because the saturated element is not always the one that integrates. Test both limits and both kinds of disturbance, monitor persistent saturation, and treat that saturation as a possible sign of a deeper process or equipment issue.

**Next Steps**

- Bumpless transfer and output tracking in depth
- Setpoint weighting and two-degree-of-freedom PID
- Cascade control structure and tuning
- Override and selector control design
- Split-range control for heating and cooling
- Rate limiting and its effect on windup
- Valve positioners, stiction, and actuator diagnostics
- Digital PID implementation: sampling, filtering, and numerical issues
- Tuning the tracking time constant $T_t$
- Loop performance monitoring and saturation alarming