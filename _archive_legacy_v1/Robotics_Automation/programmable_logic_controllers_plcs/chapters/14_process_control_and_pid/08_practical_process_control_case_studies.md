## Practical Process Control Case Studies


### Overview

Process control theory becomes useful only when applied to real equipment with real constraints: noisy sensors, sticky valves, transport delays, and operators who switch modes at inconvenient moments. This material walks through six representative case studies that combine the techniques used in PLC-based process control. Each case follows the same pattern: process description, control objective, dynamics, control strategy, PLC implementation, commissioning notes, and lessons learned.

A **Proportional-Integral-Derivative (PID) controller** computes its output from the error $e(t) = SP - PV$, where $SP$ is the setpoint and $PV$ is the process variable. The ISA (ideal) form used throughout is:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

Many processes are approximated by a **First-Order Plus Dead Time (FOPDT)** model, which describes a self-regulating process by a steady-state gain $K$, a time constant $\tau$, and a dead time $\theta$:

$$G_p(s) = \frac{K e^{-\theta s}}{\tau s + 1}$$

**Key Points**

- All numeric values in these cases are illustrative teaching values, not measurements from a specific plant. Real tuning must come from tests on the actual process.
- Tuning constants are only valid for the algorithm form and time units of the target PLC block. Confirm these before entering any values.
- Behavior varies by PLC platform, firmware version, actuator characteristics, and process nonlinearity; validate every strategy on the real system with operations approval.

### Case Study Selection Map

| Case | Primary Techniques | Dominant Difficulty |
| --- | --- | --- |
| 1. Tank level control | PI, integrating process, Lambda tuning | Integrating dynamics, surge absorption |
| 2. Heat exchanger temperature | PID, feedforward, cascade | Dead time, flow disturbances |
| 3. Furnace or oven temperature | PID, anti-windup, setpoint ramping | Large setpoint steps, saturation |
| 4. Flow and blending | Flow PI, ratio control | Fast noisy loop, proportional streams |
| 5. Pressure control with sticky valve | Deadband, slow PI, positioner | Stiction-induced limit cycling |
| 6. Boiler drum level | Three-element control | Shrink and swell, inverse response |

```mermaid
flowchart TD
    A[Loop problem observed] --> B{Fast, noisy, self-regulating?}
    B -- Yes --> C[Flow-type loop: PI, filter PV, low Kp]
    B -- No --> D{Integrating process?}
    D -- Yes --> E[Level-type loop: PI, Lambda or SIMC]
    D -- No --> F{Large dead time or measurable disturbance?}
    F -- Yes --> G[Add feedforward or cascade]
    F -- No --> H[Standard PID with anti-windup]
    C --> I[Check valve: stiction, deadband, positioner]
    E --> I
    G --> I
    H --> I
    I --> J[Validate with setpoint and load changes]
```

### Case 1: Surge Tank Level Control

#### Process and Objective

A feed tank receives an uncontrolled inflow from an upstream unit and discharges through a pump whose speed is set by a VFD. The objective is to keep level between limits while passing flow changes to the downstream process **smoothly**, rather than tightly holding level.

#### Dynamics

A tank with a pump-controlled outflow is an **integrating process**:

$$A\frac{dh}{dt} = Q_{in} - Q_{out} \quad\Rightarrow\quad G_p(s) = \frac{K_v e^{-\theta s}}{s}, \quad K_v = -\frac{1}{A}\cdot\frac{dQ_{out}}{du}$$

where $A$ is the tank cross-sectional area, $h$ is the level, and $K_v$ is the velocity gain (rate of level change per unit output change).

#### Strategy: Averaging Level Control

Tight level control transmits every inflow disturbance to the outflow. Averaging level control uses **low proportional gain and long integral time** so the tank buffers upset flows.

For a PI controller on an integrating process, Lambda tuning gives:

$$K_p = \frac{2\lambda + \theta}{K_v(\lambda + \theta)^2}, \qquad T_i = 2\lambda + \theta$$

where $\lambda$ is the desired closed-loop time constant. A large $\lambda$ yields gentle outflow changes.

#### Worked Example

| Parameter | Value |
| --- | --- |
| Tank area | 2.0 m² |
| Usable level span | 0–2.0 m (mapped to 0–100%) |
| Pump gain | 1.0 m³/min per 100% output (illustrative) |
| Velocity gain (in %/min per %) | see below |
| Dead time $\theta$ | 5 s |

Converting to controller units: 1% of output changes outflow by 0.01 m³/min, which changes the level rate by $0.01/2.0 = 0.005$ m/min, equal to $0.005/2.0 \times 100 = 0.25\ \%\text{/min}$ of level span. So $|K_v| = 0.25\ \%/\text{min per }\%$, or about $0.00417\ \%/\text{s per }\%$.

Choose $\lambda = 300\ \text{s}$ for a slow, smoothing response:

$$K_p = \frac{2(300) + 5}{0.00417\,(305)^2} = \frac{605}{0.00417 \times 93025} \approx \frac{605}{387.9} \approx 1.56$$



$$T_i = 2(300) + 5 = 605\ \text{s}$$

**Output**

The level moves gradually toward the setpoint after an inflow upset, and the pump speed changes slowly, protecting downstream equipment.

#### PLC Implementation Notes



```
// Averaging level control with high/low level overrides
LevelPID(SP := LevelSP, PV := LevelPV,
         Kp := 1.5, Ti := 600.0, Td := 0.0,
         OutMin := 20.0, OutMax := 100.0);   // minimum pump speed protects pump

PumpSpeed := LevelPID.Out;

// Independent protection (not part of the PID)
IF LevelPV < LowLowLevel THEN PumpRun := FALSE; END_IF;
```

**Key Points**

- Derivative action is normally omitted on level loops because of measurement noise from surface turbulence.
- If the loop is tuned too aggressively for an integrating process, it oscillates; if too weakly, level drifts to limits.
- Level alarms and pump protection should be independent of the PID.

**Lessons Learned**

Define whether the goal is tight regulation or smoothing before tuning. The same tank needs very different tuning for each goal.

### Case 2: Heat Exchanger Outlet Temperature with Feedforward

#### Process and Objective

A steam-heated shell-and-tube exchanger heats a product stream. The outlet temperature must stay within ±1 °C of setpoint despite product feed flow changes.

#### Dynamics

| Element | Approximate Behavior |
| --- | --- |
| Steam valve to outlet temperature | FOPDT, $K = 0.8\ °C/\%$, $\tau = 90\ \text{s}$, $\theta = 20\ \text{s}$ |
| Feed flow to outlet temperature | Disturbance path with similar lag |

The controllability ratio is $\theta/\tau = 0.22$, moderately easy but slow enough that feedback alone allows noticeable excursions after a flow step.

#### Strategy

Combine a feedback PID with a **feedforward** term driven by the measured feed flow. The feedforward compensator for FOPDT paths is:

$$G_{ff}(s) = -\frac{K_d}{K_p}\cdot\frac{\tau_p s + 1}{\tau_d s + 1}\cdot e^{-(\theta_d - \theta_p)s}$$

The output is the sum of feedback and feedforward:

$$u = u_{FB} + K_{ff}\,(d - d_0)$$

#### Worked Example

Tuning the feedback loop with the SIMC rules and $\tau_c = \theta$:

$$K_p = \frac{1}{K}\cdot\frac{\tau}{\tau_c + \theta} = \frac{1}{0.8}\cdot\frac{90}{20 + 20} = 2.81$$



$$T_i = \min\{\tau,\ 4(\tau_c + \theta)\} = \min\{90,\ 160\} = 90\ \text{s}$$

For feedforward, a feed flow increase of 10 L/min was observed to require about 4% additional steam valve opening at steady state:

$$K_{ff} = 0.4\ \%\ \text{per L/min}$$

If flow rises from 100 to 120 L/min:

$$u_{FF} = 0.4 \times (120 - 100) = 8\%$$

**Output**

The steam valve opens 8% immediately on the flow change, and the feedback loop removes the residual error. Outlet temperature excursions shrink relative to feedback-only control.

#### Commissioning Sequence

1. Tune the feedback loop first, with feedforward disabled.
2. Estimate the static feedforward gain from a small manual disturbance test.
3. Enable feedforward at a **reduced gain** (for example, 50%), observe, and increase in steps.
4. Add lead-lag only if the response shows timing mismatch (early or late compensation).
5. Verify behavior in manual, auto, and on sensor fault.

**Key Points**

- Filter the flow signal so noise does not pass directly to the steam valve.
- Freeze or disable feedforward if the flow transmitter fails.
- Under-compensation leaves offset that feedback must remove; over-compensation reverses the deviation.

**Lessons Learned**

A static gain alone usually captures most of the feedforward benefit. Dynamic terms add value only after the gain is right.

### Case 3: Furnace Temperature with Large Setpoint Steps

#### Process and Objective

An electric furnace heated through a SCR (thyristor) power controller must move between recipe temperatures with limited overshoot. Overshoot can damage product or exceed process limits.

#### Problem

For a large setpoint step, the proportional term alone saturates the output. Without anti-windup, the integrator accumulates while the output is pinned at 100%, and the temperature overshoots badly when it reaches setpoint.

#### Strategy

- **Anti-windup** by conditional integration or back-calculation.
- **Setpoint ramping** so that the setpoint approaches its target at a controlled rate.
- **Derivative on measurement** to avoid a derivative spike on setpoint changes.
- **Output limits** matched to the power controller's usable range.

Conditional integration freezes the integrator while the output is saturated and the error would drive it further into saturation:

$$I_k = \begin{cases} I_{k-1}, & \text{if } (v_k > u_{max} \text{ and } e_k > 0) \text{ or } (v_k < u_{min} \text{ and } e_k < 0) \\ I_{k-1} + \dfrac{K_p T_s}{T_i}e_k, & \text{otherwise} \end{cases}$$

Back-calculation adds a tracking term with time constant $T_t$:

$$I_k = I_{k-1} + \frac{K_p T_s}{T_i}e_k + \frac{T_s}{T_t}\big(u_k - v_k\big)$$

#### Setpoint Ramp

The ramp limits the change of the working setpoint per scan:

$$SP_{work,k} = SP_{work,k-1} + \text{clamp}\big(SP_{target} - SP_{work,k-1},\ -R\,T_s,\ +R\,T_s\big)$$

where $R$ is the ramp rate in engineering units per second.

#### Structured Text Example



```
// Setpoint ramp (R in deg C per second, Ts in seconds)
Step := LIMIT(-Rate * Ts, TargetSP - WorkSP, Rate * Ts);
WorkSP := WorkSP + Step;

// PI with derivative on measurement and back-calculation
Error  := WorkSP - PV;
P_term := Kp * Error;
D_term := -Kp * Td * (PV - PrevPV) / Ts;
PrevPV := PV;

Raw := P_term + Integral + D_term;
Out := LIMIT(0.0, Raw, 100.0);

Integral := Integral + (Kp * Ts / Ti) * Error + (Ts / Tt) * (Out - Raw);

// Independent over-temperature protection (separate from control logic)
IF PV > OverTempLimit THEN PowerEnable := FALSE; END_IF;
```

**Output**

The furnace follows the ramped setpoint, the output leaves saturation before the PV reaches the target, and overshoot is small.

**Key Points**

- Anti-windup changes recovery from saturation, not steady-state behavior.
- A ramp rate slightly below the furnace's natural heating rate keeps the loop out of saturation for most of the transition.
- Over-temperature protection must be an independent device or safety-rated function, not the PID.

**Lessons Learned**

Combining a modest ramp with anti-windup is more reliable than relying on either alone.

### Case 4: Ratio Control for Blending

#### Process and Objective

An additive is injected into a main feed stream at a fixed proportion (for example, 2% by volume). The feed flow varies with production rate and is not controlled by the blending system.

#### Dynamics

Flow loops are fast (time constants of seconds), noisy, and nearly self-regulating with a gain that depends on valve characteristic and pressure drop.

#### Strategy

Use a **measure-and-multiply ratio station**: the wild flow measurement times the ratio setting becomes the setpoint of the additive flow controller.

$$SP_{additive} = R \cdot Q_{wild}$$

A slow quality trim (for example, from an analyzer) may adjust the ratio:

$$R = R_{base} + R_{trim}$$

#### Worked Example

| Variable | Value |
| --- | --- |
| Feed flow $Q_{wild}$ | 500 L/min |
| Ratio $R$ | 0.02 |
| Additive setpoint | 10 L/min |

If feed rises to 600 L/min, the additive setpoint becomes 12 L/min automatically.

Typical flow loop tuning is a **PI controller with low gain and short integral time** relative to slower loops, because the loop is fast and the measurement is noisy. Starting values often lie near $K_p \approx 0.3$ to $0.8$ and $T_i \approx 2$ to $10\ \text{s}$ [Inference: rule-of-thumb starting range that depends strongly on the valve and transmitter].

```mermaid
flowchart LR
    QW[Feed Flow Measurement] --> F1[Signal Filter]
    F1 --> MUL[Multiply by Ratio R]
    RS[Ratio Setting] --> LIM[Ratio Limits]
    TRIM[Analyzer Trim PID] --> ADD((Add))
    LIM --> ADD
    ADD --> MUL
    MUL -->|Additive SP| FC[Additive Flow PI]
    QA[Additive Flow Measurement] --> FC
    FC --> V[Additive Valve or Pump]
```

#### Structured Text Example



```
RatioSP  := LIMIT(RatioMin, RatioBase + TrimPID.Out, RatioMax);
AddSP    := LIMIT(AddMin, RatioSP * FilteredFeedFlow, AddMax);

AddFlowPID(SP := AddSP, PV := AddFlow);
AddValve := AddFlowPID.Out;
```

**Key Points**

- Clamp the trim output to a narrow range so the ratio structure remains the main action.
- If the ratio is computed by division instead, protect against zero or very small wild flow.
- Differential-pressure flow transmitters may require square-root extraction before use.
- Ensure both flows are in consistent units.

**Lessons Learned**

Multiplying the wild flow keeps loop gain constant; dividing measurements makes the effective gain vary inversely with the wild flow.

### Case 5: Pressure Control with a Sticky Valve

#### Process and Objective

A gas header pressure is regulated by a control valve. After a period of service, the pressure begins to oscillate slowly with constant amplitude even though the controller settings are unchanged.

#### Diagnosis

Sustained oscillation can come from aggressive tuning, but a common industrial cause is **valve stiction** (static friction) combined with integral action. The stem sticks, the controller integrates until enough force builds to break it free, the valve jumps past the needed position, and the cycle repeats. The result is a limit cycle.

| Symptom | Suggests |
| --- | --- |
| PV looks like a square or sawtooth wave, output looks like a triangle wave | Stiction with integral action |
| PV sinusoidal, decays when gain is reduced | Aggressive tuning |
| Oscillation persists in manual with the output steady | External disturbance |
| Oscillation disappears when the controller is in manual | Loop-generated (tuning or valve) |

#### Test Procedure

1. Place the loop in manual and step the output in small increments (for example, 0.5% steps, up then down).
2. Record the PV or valve position after each step.
3. If the valve does not move until several percent of output change is applied, deadband or stiction is present.

#### Remedies

| Remedy | Notes |
| --- | --- |
| Repair or replace the valve packing or positioner | Addresses the root cause |
| Install or recalibrate a valve positioner | Reduces stiction effect |
| Reduce integral action (longer $T_i$) | Slows the limit cycle, does not remove it |
| Add a controller deadband or output gap | Trades tolerance for less cycling |
| Use a lower-gain, slower loop | Reduces sensitivity to small errors |
| Avoid excessive derivative action | Noise adds small reversals that worsen wear |

**Key Points**

- Retuning cannot fully fix a mechanical fault; it can only reduce its effect.
- Log PV, output, and valve position over time; the shapes of the trends carry the diagnosis.
- Behavior depends on the valve type, actuator, and positioner; maintenance input is essential.

**Lessons Learned**

When a previously stable loop starts to cycle without any tuning change, check the final control element before retuning.

### Case 6: Boiler Drum Level with Three-Element Control

#### Process and Objective

A steam boiler drum level must stay within a narrow band despite steam demand changes. Level is the key safety-related variable, because both high and low level are hazardous.

#### Dynamics: Shrink and Swell

When steam demand increases suddenly, drum pressure drops, steam bubbles in the water expand, and the **measured level initially rises** even though the true water inventory is falling. A simple level feedback loop reads this as excess water and cuts feedwater at exactly the wrong moment. This is an inverse response (a non-minimum-phase behavior).

#### Strategy: Three-Element Control

| Element | Role |
| --- | --- |
| Drum level | Primary PID (trim) |
| Steam flow | Feedforward (measured load disturbance) |
| Feedwater flow | Secondary PID (inner cascade loop) |

$$FW_{SP} = u_{Level} + K_{ff}\cdot Q_{steam}$$

The steam flow signal raises the feedwater setpoint immediately as load rises, offsetting the incorrect level reading. The inner feedwater flow loop rejects supply pressure and valve disturbances, and the level PID trims for any long-term imbalance.

```mermaid
flowchart LR
    LSP[Level SP] --> LC[Level PID]
    LPV[Drum Level] --> LC
    LC --> SUM((Sum))
    QS[Steam Flow] --> KFF[Feedforward Gain]
    KFF --> SUM
    SUM -->|Feedwater SP| FWC[Feedwater Flow PID]
    FWPV[Feedwater Flow] --> FWC
    FWC --> FWV[Feedwater Valve]
```

#### Tuning Order

1. Tune the feedwater flow loop (inner) as a fast PI loop.
2. Set the steam flow feedforward gain so that, at steady state, feedwater flow equals steam flow (mass balance) at the design operating point.
3. Tune the level loop as a slow, low-gain PI controller.
4. Test with a controlled steam load change and observe the level excursion.

**Key Points**

- Use limits and anti-windup on both PID blocks, and include the feedforward term in saturation logic.
- Define behavior for loss of the steam flow or feedwater flow signal (typically fall back to a simpler, more conservative mode).
- Drum level protection (trip logic) must be independent of the control loops and follow applicable boiler standards.
- Detailed boiler behavior depends on the specific design; this case is a simplified illustration.

**Lessons Learned**

When a process has an inverse response, adding a measured load signal is often more effective than trying to tune the feedback loop harder.

### Cross-Case Comparison

| Aspect | Tank Level | Heat Exchanger | Furnace | Blending | Pressure | Boiler Drum |
| --- | --- | --- | --- | --- | --- | --- |
| Process type | Integrating | FOPDT with dead time | FOPDT, saturating | Fast flow | Self-regulating | Integrating with inverse response |
| Derivative used | No | Optional | Yes (on PV) | No | Rarely | No |
| Key technique | Averaging PI | Feedforward | Anti-windup, ramp | Ratio | Valve diagnosis | Three-element |
| Main risk | Drifting to limits | Slow disturbance rejection | Overshoot | Wrong proportion | Limit cycling | Wrong-way response |
| Independent protection needed | Level trips | Over-temperature | Over-temperature | Flow deviation alarm | Relief valve | Level trips |

### Generalized Commissioning Workflow

```mermaid
flowchart TD
    A[Define objective and constraints] --> B[Verify instrumentation: range, scaling, filtering]
    B --> C[Check final control element: stroke, deadband, stiction]
    C --> D[Set output limits, fail-safe states, alarms]
    D --> E[Open-loop step test in manual]
    E --> F[Fit FOPDT or integrating model]
    F --> G[Select tuning rule: Lambda, SIMC, or other]
    G --> H[Enter parameters, confirm algorithm form and units]
    H --> I[Closed-loop test: setpoint and load changes]
    I --> J{Performance acceptable?}
    J -- No --> K[Adjust tuning or add feedforward, cascade, ratio]
    K --> I
    J -- Yes --> L[Document parameters and behavior]
```

### Troubleshooting Guide

| Observation | Probable Cause | First Action |
| --- | --- | --- |
| Sustained oscillation, sinusoidal | Gain too high or integral too fast | Reduce $K_p$, lengthen $T_i$ |
| Square-wave PV with triangular output | Valve stiction | Run a manual step test on the valve |
| Long overshoot after a large step | Windup | Enable anti-windup, add a setpoint ramp |
| Output jump on Manual to Auto | No tracking | Enable output tracking or bumpless transfer |
| Noisy output | Derivative on noisy PV | Filter PV, reduce $T_d$ |
| Slow return to setpoint | Gain low or integral slow | Increase $K_p$, shorten $T_i$ |
| Loop worse after a season change | Process gain or dynamics changed | Retest and consider gain scheduling |
| Output wanders with no error | Drift in a measurement or trim | Check transmitter calibration |

### Safety and Reliability Notes

- Any test that disturbs a running process requires operational approval, with alarms and interlocks active.
- Safety-critical trips (over-temperature, high pressure, low drum level) must be independent of the regulatory control logic.
- Define safe output states for sensor failure, actuator failure, and communication loss.
- Retest and retune after equipment changes, firmware upgrades, or significant process changes.
- The numeric values in these examples are teaching illustrations; do not copy them to a live plant.

**Conclusion**

Practical process control combines a small set of tools (PI and PID loops, anti-windup, ramping, ratio, feedforward, cascade) with careful attention to the process type and the physical equipment. Integrating processes such as tanks call for gentle, smoothing tuning; loops with measurable disturbances benefit from feedforward; saturating loops need anti-windup and ramping; fast flow loops need filtered signals and low gain; oscillations without a tuning cause often point to valve stiction; and processes with inverse response need measured load signals in a cascade structure. Across all cases, robust results depend on validated instrumentation, defined fail-safe behavior, independent protective devices, and disciplined testing.

**Related Topics**

- PID tuning methods
- First-Order Plus Dead Time (FOPDT) model identification
- Anti-windup and bumpless transfer
- Cascade, ratio, and feedforward control
- Control valve characteristics, stiction, and positioners
- Loop performance monitoring and control loop auditing
- Split-range and heating/cooling control
- Override (selective) control and constraint handling
- Smith predictor and dead-time compensation
- Model Predictive Control (MPC) as an extension beyond regulatory control