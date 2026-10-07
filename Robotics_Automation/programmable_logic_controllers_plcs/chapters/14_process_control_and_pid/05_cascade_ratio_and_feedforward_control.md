## Cascade, Ratio, and Feedforward Control


### Overview

Single-loop **Proportional-Integral-Derivative (PID)** control reacts only after a disturbance has already moved the process variable (PV) away from the setpoint (SP). **Advanced regulatory control** structures built from standard PID blocks improve performance without requiring a full multivariable controller. The three most common structures are:

- **Cascade control:** an outer (primary) loop manipulates the setpoint of an inner (secondary) loop, so that disturbances entering the inner loop are corrected before they affect the primary PV.
- **Ratio control:** one flow (the "wild" stream) is measured, and a second flow (the "controlled" stream) is held at a set proportion to it.
- **Feedforward control:** a measured disturbance is used to adjust the controller output immediately, before the disturbance affects the PV.

For reference, the standard ISA (ideal) PID form used throughout this material is:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right], \qquad e(t) = SP - PV$$

**Key Points**

- These structures are built by wiring standard PLC PID blocks together with math, limiting, and mode-handling logic.
- Each structure addresses a different problem: cascade handles disturbances in the actuator or intermediate process, ratio maintains stream proportions, and feedforward handles measurable load changes.
- They are often combined (for example, a ratio station whose setpoint comes from a cascade master, with feedforward trim).
- Behavior depends on the PLC platform, block implementation, and process dynamics; validate any structure on the actual system.

### Cascade Control

#### Concept and Motivation

A cascade structure uses two controllers in series with two measurements and one final control element.

| Element | Role |
| --- | --- |
| **Primary (master, outer) controller** | Controls the ultimate PV of interest (e.g., reactor temperature). Its output is the setpoint of the secondary controller. |
| **Secondary (slave, inner) controller** | Controls an intermediate variable (e.g., jacket temperature or coolant flow) that influences the primary PV. Its output drives the final control element. |

The inner loop rejects disturbances (supply pressure changes, valve stiction, coolant temperature swings) quickly, before they propagate to the primary PV.

#### Block Diagram

```mermaid
flowchart LR
    SP1[Primary SP] --> S1((Sum))
    PV1[Primary PV] --> S1
    S1 --> C1[Primary Controller]
    C1 -->|Secondary SP| S2((Sum))
    PV2[Secondary PV] --> S2
    S2 --> C2[Secondary Controller]
    C2 --> FCE[Final Control Element]
    FCE --> P2[Inner Process]
    P2 --> PV2
    P2 --> P1[Outer Process]
    P1 --> PV1
    D2[Inner Disturbance] --> P2
    D1[Outer Disturbance] --> P1
```

#### Requirements for Effective Cascade

1. The secondary variable must be **measurable** and respond to the manipulated variable.
2. The secondary loop must be **significantly faster** than the primary loop. A common guideline is a time-constant ratio of at least 3:1 to 5:1 [Inference: rule of thumb, not a strict limit].
3. The dominant disturbances should enter the **inner** loop.
4. The secondary variable must actually affect the primary variable.

#### Tuning Procedure

Cascade loops are tuned **from the inside out**:

1. Place the primary controller in manual and the secondary in automatic (local setpoint).
2. Tune the secondary loop using any standard method (e.g., Lambda, SIMC, or relay autotune).
3. Verify the secondary loop responds quickly and without oscillation.
4. Switch the secondary to **cascade (remote setpoint)** mode.
5. Tune the primary loop, treating the closed secondary loop as part of the process.
6. Detune the primary loop if interaction appears.

**Example**

A jacketed reactor holds temperature by manipulating a coolant valve.

| Loop | PV | Approx. Time Constant |
| --- | --- | --- |
| Secondary | Jacket temperature | 20 s |
| Primary | Reactor temperature | 300 s |

The time-constant ratio is $300/20 = 15$, so cascade is well suited. A coolant supply temperature disturbance is corrected by the jacket loop within seconds, rather than waiting for the reactor temperature to drift.

#### Mode Handling

| Mode | Primary | Secondary |
| --- | --- | --- |
| Cascade (normal) | Auto | Remote setpoint (from primary) |
| Secondary only | Manual/Off | Auto, local setpoint |
| Full manual | Manual | Manual |

**Key Points**

- **Bumpless transfer:** when the secondary switches from local to remote setpoint, the primary output should initialize to the secondary's current setpoint (often called *output tracking* or *initialization*).
- **Anti-windup:** if the secondary output saturates or the secondary leaves cascade, the primary integral term must stop accumulating. Many PLC blocks provide a feedback or "tracking" input for this purpose.
- **Setpoint limits:** clamp the primary output to a safe range of secondary setpoints.

#### Structured Text Example (Conceptual)



```
// Secondary loop: jacket temperature
// Primary loop: reactor temperature

// --- Primary controller (runs slower, e.g. every 1 s) ---
PrimaryPID(
    SP      := ReactorSP,
    PV      := ReactorTemp,
    Manual  := PrimaryManual,
    ManOut  := PrimaryManualValue,
    OutMin  := 20.0,     // min jacket SP (deg C)
    OutMax  := 90.0      // max jacket SP (deg C)
);

// --- Secondary controller (runs faster, e.g. every 100 ms) ---
IF CascadeEnable THEN
    JacketSP := PrimaryPID.Out;
ELSE
    JacketSP := LocalJacketSP;
END_IF;

SecondaryPID(
    SP      := JacketSP,
    PV      := JacketTemp,
    Manual  := SecondaryManual,
    ManOut  := SecondaryManualValue,
    OutMin  := 0.0,
    OutMax  := 100.0
);

CoolantValve := SecondaryPID.Out;

// Tracking: when not in cascade, keep primary output aligned
IF NOT CascadeEnable THEN
    PrimaryPID.TrackEnable := TRUE;
    PrimaryPID.TrackValue  := JacketTemp;
END_IF;
```

Function block parameter names are illustrative; each platform uses its own names (for example, remote setpoint and tracking inputs).

#### Execution Timing

The secondary loop should execute at least as fast as its own dynamics require, and often faster than the primary. Both should run in periodic tasks or cyclic interrupts, not the free-running scan.

$$T_{s,secondary} \leq \frac{\tau_{secondary}}{10}, \qquad T_{s,primary} \leq \frac{\tau_{primary}}{10}$$

### Ratio Control

#### Concept

Ratio control maintains a fixed relationship between two variables, most commonly two flows:

$$R = \frac{Q_{controlled}}{Q_{wild}}$$

where $Q_{wild}$ is the uncontrolled (or leader) flow and $Q_{controlled}$ is the manipulated (follower) flow. Typical applications include air-to-fuel in burners, reagent-to-feed in chemical processes, and blending of components.

#### Two Standard Implementations

**Method 1: Ratio station with a flow controller (measure-and-multiply)**

The wild flow measurement is multiplied by the ratio setting to produce the setpoint of the follower's flow controller.

$$SP_{follower} = R \cdot Q_{wild}$$

```mermaid
flowchart LR
    QW[Wild Flow Measurement] --> MUL[Multiply by Ratio R]
    RS[Ratio Setting R] --> MUL
    MUL -->|Follower SP| FC[Follower Flow Controller]
    QC[Follower Flow Measurement] --> FC
    FC --> V[Follower Valve]
```

**Method 2: Ratio computed from two measurements (divide-and-control)**

The actual ratio is computed by dividing the two measurements and a controller drives the computed ratio to its setpoint.

$$R_{actual} = \frac{Q_{controlled}}{Q_{wild}}$$

The ratio controller's output manipulates the follower valve. Note the process gain now varies inversely with $Q_{wild}$, which introduces nonlinearity.

| Aspect | Method 1 (multiply) | Method 2 (divide) |
| --- | --- | --- |
| Process gain | Constant | Varies with $Q_{wild}$ |
| Ratio visibility | Set, not measured | Measured directly |
| Divide-by-zero risk | None | Yes at low $Q_{wild}$ |
| Typical preference | Preferred | Used where ratio must be a controlled PV |

**Key Points**

- Method 1 keeps the loop gain constant and is generally preferred [Inference: based on common practice].
- Method 2 requires protection against division by zero or very small $Q_{wild}$ (for example, clamping the denominator).

#### Cross-Limiting for Combustion Control

In fuel/air control, a plain ratio can cause unsafe conditions during load changes (fuel leading air produces smoke or an unsafe mixture). **Cross-limiting** ensures air leads fuel on load increases and fuel lags air on load decreases:

$$Fuel_{SP} = \min\left(Demand \cdot R_{fuel},\ \frac{Air_{PV}}{R_{air\text{-}fuel}}\right)$$



$$Air_{SP} = \max\left(Demand \cdot R_{air},\ Fuel_{PV} \cdot R_{air\text{-}fuel}\right)$$

This is a simplified representation; real combustion systems follow burner-management and code requirements that are outside a basic PID structure.

**Example: Blending**

A process blends additive into a feed stream at a ratio of 2% by volume.

| Variable | Value |
| --- | --- |
| Wild flow $Q_{wild}$ | 500 L/min |
| Ratio setting $R$ | 0.02 |
| Follower setpoint | $0.02 \times 500 = 10\ \text{L/min}$ |

If feed flow rises to 600 L/min, the additive setpoint automatically becomes 12 L/min.

**Output**

The additive flow tracks the feed flow proportionally, with the follower flow controller correcting for valve non-linearity and supply variations.

#### Ratio Trim (Ratio with Feedback Correction)

A quality analyzer (for example, composition or oxygen content) can adjust the ratio setting to compensate for measurement drift or changing feed properties:

$$R = R_{base} + R_{trim}$$

The trim controller should be slow and its output limited to a narrow range, so the ratio structure remains the primary action.

#### Structured Text Example



```
// Ratio setpoint with limiting and divide-by-zero protection
RatioSP := Clamp(RatioSetting, RatioMin, RatioMax);
FollowerSP := RatioSP * WildFlow;

// Optionally trim with a slow analyzer controller
FollowerSP := (RatioSP + TrimPID.Out) * WildFlow;

// Limit follower setpoint to valid range
FollowerSP := LIMIT(FollowerMin, FollowerSP, FollowerMax);

FollowerFlowPID(
    SP := FollowerSP,
    PV := FollowerFlow
);
FollowerValve := FollowerFlowPID.Out;
```

**Key Points**

- Ensure both flow signals are in the same engineering units (or consistently normalized) before computing ratios.
- Square-root extraction may be required for differential-pressure flow transmitters. Some transmitters or analog modules perform this automatically.
- Apply a filter to the wild flow signal if it is noisy, to avoid disturbing the follower loop.

### Feedforward Control

#### Concept

Feedback control acts on the error after a disturbance has affected the PV. **Feedforward control** measures the disturbance $d(t)$ and computes a corrective action before the PV changes.

For a process with disturbance path transfer function $G_d(s)$ and manipulated-variable path $G_p(s)$, the ideal feedforward compensator is:

$$G_{ff}(s) = -\frac{G_d(s)}{G_p(s)}$$

so that the disturbance contribution cancels at the PV.

```mermaid
flowchart LR
    D[Measured Disturbance] --> FF[Feedforward Compensator]
    D --> GD[Disturbance Path Gd]
    FF --> SUM1((Sum))
    FB[Feedback PID Output] --> SUM1
    SUM1 --> GP[Process Path Gp]
    GP --> SUM2((Sum))
    GD --> SUM2
    SUM2 --> PV[PV]
    PV --> FBC[Feedback PID]
    SP[SP] --> FBC
    FBC --> FB
```

#### Practical Feedforward Compensator

For first-order-plus-dead-time (FOPDT) paths:

$$G_p(s) = \frac{K_p e^{-\theta_p s}}{\tau_p s + 1}, \qquad G_d(s) = \frac{K_d e^{-\theta_d s}}{\tau_d s + 1}$$

The compensator becomes:

$$G_{ff}(s) = -\frac{K_d}{K_p}\cdot\frac{\tau_p s + 1}{\tau_d s + 1}\cdot e^{-(\theta_d - \theta_p)s}$$

This decomposes into three tunable pieces:

| Component | Formula | Purpose |
| --- | --- | --- |
| Static gain | $K_{ff} = -K_d/K_p$ | Steady-state cancellation |
| Lead-lag | $\dfrac{T_{lead}s + 1}{T_{lag}s + 1}$ with $T_{lead}=\tau_p$, $T_{lag}=\tau_d$ | Dynamic matching of the two paths |
| Delay | $e^{-(\theta_d-\theta_p)s}$ | Timing alignment |

**Key Points**

- If $\theta_d < \theta_p$, the ideal compensator would require a negative (non-causal) delay and is not realizable. In that case, use the gain and lead-lag only and accept partial compensation.
- A static-gain-only feedforward often captures most of the benefit and is the safest starting point.
- Feedforward is **not** self-correcting: model errors or unmeasured disturbances are handled only by the feedback loop.

#### Combining Feedforward with Feedback

The usual structure sums the feedforward output with the feedback controller output:

$$u = u_{FB} + u_{FF}$$

Feedforward provides the fast, approximate correction, and the feedback PID trims the residual error.

**Two common summation forms**

| Form | Equation | Note |
| --- | --- | --- |
| Additive | $u = u_{FB} + K_{ff}\,(d - d_0)$ | Simple; gain independent of operating point |
| Multiplicative | $u = u_{FB} \cdot \dfrac{d}{d_0}$ | Used when the process gain varies proportionally with the disturbance (e.g., flow changes) |

Here $d_0$ is the disturbance value at the design operating point.

#### Example: Heat Exchanger Feedforward

A steam heater raises product temperature. Product feed flow is the main measurable disturbance.

| Parameter | Value |
| --- | --- |
| Design feed flow $d_0$ | 100 L/min |
| Feedback output at design | 50% steam valve |
| $K_{ff}$ (steady-state estimate) | 0.4 % valve per L/min |

If feed flow rises to 120 L/min:

$$u_{FF} = 0.4 \times (120 - 100) = 8\%$$

The steam valve opens an additional 8% immediately, before the outlet temperature falls. The feedback controller then removes any remaining offset.

#### Tuning Feedforward

1. **Identify** the static gains. With feedback in manual, step the disturbance (if it can be manipulated) and observe the steady-state PV change to estimate $K_d$; step the manipulated variable to estimate $K_p$.
2. Set $K_{ff} = -K_d/K_p$ (sign and units per the block's convention).
3. Introduce the **lead-lag** parameters from the estimated time constants of the two paths.
4. Add **delay compensation** only if $\theta_d > \theta_p$.
5. Apply a disturbance and observe the PV deviation. Adjust gain in small steps: under-compensation leaves offset, over-compensation reverses the deviation.
6. Keep the feedback loop active to correct residual error.

#### Structured Text Example



```
// Static + lead-lag feedforward, added to feedback output
FF_dev  := Disturbance - DesignDisturbance;
FF_raw  := Kff * FF_dev;

// Lead-lag implemented as a discrete filter (conceptual)
FF_out  := LeadLag(IN := FF_raw,
                   Tlead := 20.0,
                   Tlag  := 10.0,
                   Ts    := 0.1);

Total := FeedbackPID.Out + FF_out;
Output := LIMIT(0.0, Total, 100.0);
```

`LeadLag` is a placeholder for a platform-provided or user-written function block.

#### Feedforward Considerations

- **Measurement quality:** noise on the disturbance signal passes directly into the output. Filter it appropriately.
- **Model accuracy:** feedforward performance degrades as the process changes (fouling, valve wear, nonlinearity). Periodic review is needed.
- **Anti-windup and limits:** the feedforward term should be included when computing saturation logic, so the integral term does not wind up against a limit that feedforward already contributes to.
- **Mode changes:** in manual mode, decide whether feedforward is applied to the manual output (usually it is not). On transfer to auto, initialize the feedback integral so the total output remains continuous.
- **Nonlinear gain:** if $K_d/K_p$ varies with operating point, consider gain scheduling or a multiplicative structure.

### Comparison of Structures

| Aspect | Cascade | Ratio | Feedforward |
| --- | --- | --- | --- |
| Main benefit | Rejects inner-loop disturbances | Maintains stream proportion | Preempts measurable disturbances |
| Extra measurements | Secondary PV | Wild stream flow | Disturbance variable |
| Extra controllers | Yes (secondary PID) | Optional (follower flow PID) | No (compensator only) |
| Corrects unmeasured disturbances | Only via primary loop | No (except with trim) | No (relies on feedback) |
| Model required | No | No (ratio known) | Yes (approximate) |
| Typical tuning burden | Moderate (two loops) | Low | Moderate to high |
| Typical applications | Temperature over flow or jacket, level over flow | Blending, combustion, reagent dosing | Boilers (steam demand), heat exchangers |

### Combined Structure Example: Boiler Drum Level (Three-Element Control)

A widely used industrial example combines cascade and feedforward:

- **Element 1:** drum level (primary PID)
- **Element 2:** steam flow (feedforward, the measured disturbance)
- **Element 3:** feedwater flow (secondary PID, inner loop)

$$FW_{SP} = u_{Level} + K_{ff}\cdot Q_{steam}$$

The level controller output trims the feedwater flow setpoint, the steam flow provides anticipatory feedforward for load changes, and the inner feedwater flow loop rejects supply pressure and valve disturbances. This structure helps counter the "shrink and swell" effect, in which level moves opposite to the long-term direction after a steam load change [Inference: described qualitatively; actual behavior depends on the boiler design].

### Implementation Checklist

1. **Select the structure** from the disturbance analysis: inner-loop disturbances suggest cascade, proportional streams suggest ratio, measurable upsets suggest feedforward.
2. **Verify signal quality**: range, scaling, filtering, and fault handling for every added measurement.
3. **Assign execution timing**: place each PID in a periodic task; run inner loops at least as fast as outer loops.
4. **Configure mode logic**: remote/local setpoint selection, output tracking, and bumpless transfer.
5. **Set limits and anti-windup** on every controller and on computed setpoints.
6. **Tune in sequence**: inner loop first, then outer, then add feedforward or trim.
7. **Define failure behavior**: what happens when the secondary PV, wild flow, or disturbance signal is bad (fall back to a safe mode or fixed value).
8. **Validate** with setpoint changes and real disturbances, and document parameters.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Secondary loop not much faster than primary | Interaction and oscillation | Retune or reconsider cascade |
| Primary integral winds up when secondary saturates | Overshoot on recovery | Use tracking or external-reset feedback |
| No bumpless transfer on cascade enable | Output bump | Initialize primary output to secondary PV or SP |
| Ratio computed by division without protection | Divide-by-zero or extreme values | Clamp the denominator |
| Fuel leads air on load increase | Unsafe or inefficient combustion | Use cross-limiting and burner-management logic |
| Feedforward gain with wrong sign | Disturbance amplified | Test with a small disturbance in a safe state |
| Noisy disturbance signal | Output jitter and valve wear | Filter the disturbance input |
| Feedforward left active with a failed sensor | Large erroneous corrections | Freeze or disable feedforward on sensor fault |

### Safety and Reliability Notes

- Structures that change setpoints automatically (cascade, ratio) can drive a process toward hazardous conditions if a signal fails; clamp setpoints and provide fault handling.
- Combustion and other safety-critical applications require compliance with the relevant standards and dedicated safety systems; PID structures alone are not a substitute.
- Tuning tests on a live process must be coordinated with operations, with alarms and interlocks active.
- Actual performance depends on process nonlinearity, actuator behavior, and platform implementation; retest after equipment or software changes.

**Conclusion**

Cascade, ratio, and feedforward control extend the basic PID loop to handle disturbances and proportional relationships that a single feedback loop handles poorly. Cascade adds a fast inner loop to reject disturbances near their source. Ratio control maintains stream proportions, most robustly by multiplying the wild flow by a ratio setting to generate the follower setpoint. Feedforward uses a measured disturbance and an approximate process model to act before the PV moves, with feedback correcting the residual. Reliable implementation depends on correct timing, scaling, mode handling, anti-windup, and defined behavior for signal failures.

**Related Topics**

- Split-range and heating/cooling control
- Override (selective) control and constraint handling
- Smith predictor and dead-time compensation
- Gain scheduling and adaptive PID
- Anti-windup and bumpless transfer techniques
- Combustion control and burner management systems
- Flow measurement, square-root extraction, and signal conditioning
- Model Predictive Control (MPC) as an extension beyond regulatory control