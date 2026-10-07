## Anti-Windup and Bumpless Transfer


### Overview

A **Proportional-Integral-Derivative (PID) controller** computes its output from the error $e(t) = SP - PV$, where $SP$ is the setpoint and $PV$ is the process variable. In the ISA (ideal) form:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

Real actuators have physical limits (a valve cannot open beyond 100%, a VFD cannot exceed its maximum frequency), and real controllers are switched between modes (manual, automatic, cascade, remote setpoint). Two problems follow from these facts:

- **Integral windup:** the integral term keeps accumulating while the output is saturated, so the controller "overshoots" its way back out of saturation long after the error has changed sign.
- **Bump on transfer:** when the controller changes mode, setpoint source, or parameter set, the output can jump if the internal states do not match the new conditions.

**Anti-windup** techniques limit integral accumulation during saturation. **Bumpless transfer** techniques initialize or track internal states so the output stays continuous across a mode change.

**Key Points**

- Windup affects any controller with integral action and a limited output range, which is nearly every PLC loop.
- Bumpless transfer and anti-windup rely on the same underlying idea: keep the integrator consistent with the output that is actually being applied.
- Implementation details, parameter names, and default behavior vary by PLC platform and firmware version; verify against the vendor documentation.

### The Windup Phenomenon

#### Mechanism

Let the controller compute an unconstrained output $v(t)$ and the actuator apply a saturated output $u(t)$:

$$u(t) = \text{sat}\big(v(t)\big) = \begin{cases} u_{max}, & v > u_{max} \\ v, & u_{min} \le v \le u_{max} \\ u_{min}, & v < u_{min} \end{cases}$$

When $u = u_{max}$ and the error remains positive, the plain integrator continues to grow:

$$I(t) = \frac{K_p}{T_i}\int_0^t e(\tau)\,d\tau \rightarrow \text{large}$$

When the PV finally crosses the setpoint, $e$ becomes negative but $I$ is still very large, so $v$ stays above $u_{max}$ for a long time. The output remains saturated while the PV overshoots.

#### Common Causes

| Cause | Example |
| --- | --- |
| Large setpoint step | Oven setpoint raised far above current temperature |
| Actuator limit reached | Valve fully open, but flow still below setpoint |
| Process constraint | Pump at maximum speed, tank still filling |
| Manual or override state | Loop in manual while the integrator is still active |
| Selector or override control | Another controller has taken control of the actuator |
| Failed actuator or sensor | Output has no effect on the PV |

#### Symptom Illustration

```mermaid
sequenceDiagram
    participant SP as Setpoint Step
    participant PID as PID (no anti-windup)
    participant ACT as Actuator
    participant PV as Process Variable
    SP->>PID: Large positive error
    PID->>ACT: Output saturates at max
    Note over PID: Integrator keeps growing
    ACT->>PV: PV rises slowly
    PV->>PID: PV reaches setpoint, error = 0
    Note over PID: Integrator still large
    PID->>ACT: Output remains at max
    PV->>PID: PV overshoots setpoint, error negative
    Note over PID: Integrator slowly unwinds
    PID->>ACT: Output finally drops
```

**Output (typical observation)**

The PV response shows a large overshoot and a long recovery, with the controller output flat-lined at its limit well after the PV has passed the setpoint.

### Anti-Windup Techniques

#### 1. Integrator Clamping (Conditional Integration)

The integrator is frozen (not updated) whenever the output is saturated **and** the error would drive it further into saturation.

$$I_k = \begin{cases} I_{k-1}, & \text{if } (v_k > u_{max} \text{ and } e_k > 0) \text{ or } (v_k < u_{min} \text{ and } e_k < 0) \\ I_{k-1} + \dfrac{K_p T_s}{T_i}e_k, & \text{otherwise} \end{cases}$$

**Advantages:** simple, cheap, easy to implement in any language.

**Disadvantages:** unwinding behavior after saturation is not tuned; the integrator may be left at an inappropriate value.

**Structured Text Example**



```
Error := SP - PV;
P_term := Kp * Error;

// Unconstrained output using the previous integral value
Raw := P_term + Integral;

// Conditional integration (clamping)
IF (Raw >= OutMax AND Error > 0.0) OR (Raw <= OutMin AND Error < 0.0) THEN
    // Freeze the integrator
ELSE
    Integral := Integral + (Kp * Ts / Ti) * Error;
END_IF;

Out := LIMIT(OutMin, P_term + Integral, OutMax);
```

#### 2. Integrator Limiting (Static Clamp)

The integral term itself is bounded to a fixed range:

$$I_{min} \le I_k \le I_{max}$$

**Key Points**

- Simple, but the limits are static and may not match the actual headroom left by the proportional and feedforward terms.
- A common choice is to set $I_{min}$ and $I_{max}$ equal to the output limits, though this does not fully prevent windup when other terms contribute to the output.

#### 3. Back-Calculation (Tracking Anti-Windup)

The difference between the saturated and unsaturated outputs is fed back to the integrator through a tracking gain $1/T_t$:

$$\frac{dI}{dt} = \frac{K_p}{T_i}e(t) + \frac{1}{T_t}\big(u(t) - v(t)\big)$$

When the output is not saturated, $u = v$ and the correction term is zero. When saturated, the correction drives the integrator toward a value consistent with the saturation limit.

**Discrete form**

$$I_k = I_{k-1} + \frac{K_p T_s}{T_i}e_k + \frac{T_s}{T_t}\big(u_k - v_k\big)$$

**Choosing the tracking time constant $T_t$**

| Guideline | Value |
| --- | --- |
| Common starting point | $T_t = \sqrt{T_i T_d}$ (for PID) |
| PI controller | $T_t \approx T_i / 2$ to $T_i$ |
| Faster unwinding | Smaller $T_t$ |
| Slower unwinding | Larger $T_t$ |

These are practical starting values from the control literature; tune based on observed recovery behavior.

**Structured Text Example**



```
Error := SP - PV;
P_term := Kp * Error;
D_term := -Kp * Td * (PV - PrevPV) / Ts;   // derivative on measurement
PrevPV := PV;

Raw := P_term + Integral + D_term;
Out := LIMIT(OutMin, Raw, OutMax);

// Back-calculation
Integral := Integral
          + (Kp * Ts / Ti) * Error
          + (Ts / Tt) * (Out - Raw);
```

**Advantages:** smooth, well-behaved recovery; works with any saturation source, including rate limits and downstream limits.

**Disadvantages:** one extra parameter ($T_t$); requires access to the actual applied output.

#### 4. External Reset (Feedback of the Applied Output)

In analog and DCS-style implementations, the integral action is realized as a first-order lag positive-feedback network. The **external reset** input feeds the *actual* actuator position or downstream signal back into that network, so the integrator naturally follows the applied value when the output is limited elsewhere.

**Key Points**

- Well suited to override (selector) control and cascade structures, where the final output may be determined by a different controller.
- Many PLC PID blocks expose this as an "external reset," "tracking," or "feedback" input.

#### 5. Velocity (Incremental) Form

In the velocity form, the controller computes the *change* in output, and the output is accumulated externally with clamping:

$$\Delta u_k = K_p\left[(e_k - e_{k-1}) + \frac{T_s}{T_i}e_k + \frac{T_d}{T_s}(e_k - 2e_{k-1} + e_{k-2})\right]$$



$$u_k = \text{sat}(u_{k-1} + \Delta u_k)$$

Because the integrator is not a separate state, the output cannot wind up beyond its limits; saturation of the accumulated output is itself the anti-windup mechanism.

**Key Points**

- Naturally resistant to windup, and inherently convenient for bumpless transfer.
- Setpoint step and derivative kick behavior should be checked, since the proportional term acts on the change in error.

#### 6. Conditional Integration Based on Error Magnitude

Integral action is disabled while the error is larger than a threshold $\epsilon$, and enabled only when the PV is near the setpoint:

$$I_k = \begin{cases} I_{k-1} + \dfrac{K_p T_s}{T_i}e_k, & |e_k| \le \epsilon \\ I_{k-1}, & |e_k| > \epsilon \end{cases}$$

**Key Points**

- Common in temperature and batch applications with large setpoint changes.
- The threshold must be chosen carefully; too small a value leaves offset uncorrected, and too large a value permits windup.

#### Comparison of Anti-Windup Methods

| Method | Complexity | Recovery Quality | Extra Parameter | Handles External Limits |
| --- | --- | --- | --- | --- |
| Integrator clamping (conditional) | Low | Fair | None | Limited |
| Static integral limit | Very low | Fair to poor | $I_{min}, I_{max}$ | No |
| Back-calculation | Moderate | Good | $T_t$ | Yes |
| External reset | Moderate | Good | Feedback wiring | Yes |
| Velocity form | Low | Good | None | Partial |
| Error-magnitude conditional | Low | Fair | $\epsilon$ | No |

### Special Cases Requiring Attention

#### Derivative Term and Saturation

The derivative term does not wind up, but it can cause large spikes on setpoint changes. Two measures are standard:

- **Derivative on measurement:** replace $de/dt$ with $-dPV/dt$.
- **Derivative filtering:** apply a first-order filter with time constant typically $T_d/10$ to $T_d/5$.

#### Feedforward and Cascade

When the output includes feedforward, the anti-windup logic must consider the **total** output:

$$v = u_{PID} + u_{FF}$$

Clamping or back-calculation should use the total unsaturated value $v$ and the applied value $u$, so the integrator does not wind up against a limit that feedforward has already consumed.

In cascade control, the **primary controller must stop integrating when the secondary controller cannot follow its setpoint**, for example because the secondary output is saturated or the secondary is in manual mode. Blocks typically provide a flag from the secondary (often named along the lines of "limited high/low" or "tracking") to freeze the primary integrator.

#### Rate Limits and Positioner Delays

If an output rate limiter sits between the PID and the actuator, the anti-windup logic should use the **post-rate-limit** value as $u$, otherwise the integrator will wind up against the rate limit.

### Bumpless Transfer

#### The Problem

A bump occurs when the output changes abruptly at the instant of a mode change, even though the process conditions have not. Typical events:

| Event | Source of the Bump |
| --- | --- |
| Manual to Auto | Integrator holds an old value unrelated to the current manual output |
| Local to Remote setpoint | Error jumps because the new setpoint differs |
| Cascade enable | Primary output differs from the secondary's current setpoint |
| Parameter change | Changing $K_p$ or $T_i$ scales the stored integral contribution |
| Controller restart or CPU mode change | Internal states reset to zero |

#### Principle

At the moment of transfer, the controller must satisfy:

$$u_{auto}(t_0^+) = u_{manual}(t_0^-)$$

The integrator is used to enforce this condition, since it is the only state that can be set freely without affecting the proportional and derivative contributions.

#### Manual-to-Auto: Output Tracking

While in manual, the controller continuously computes the integral value that would make the automatic output equal the manual output:

$$I = u_{manual} - K_p\,e - D$$

When the operator switches to automatic, the integrator is already aligned, and the output continues from the manual value.

**Structured Text Example**



```
Error  := SP - PV;
P_term := Kp * Error;
D_term := -Kp * Td * (PV - PrevPV) / Ts;
PrevPV := PV;

IF AutoMode THEN
    Integral := Integral + (Kp * Ts / Ti) * Error;
    Raw := P_term + Integral + D_term;
    Out := LIMIT(OutMin, Raw, OutMax);
    // Anti-windup (clamp the integrator to the achievable value)
    Integral := Integral + (Out - Raw);
ELSE
    // Manual: output follows the operator value, integrator tracks
    Out := LIMIT(OutMin, ManualOut, OutMax);
    Integral := Out - P_term - D_term;
END_IF;
```

**Output**

On the manual-to-auto transition, $Out$ at the first automatic scan equals the last manual value (aside from the small change caused by one sample of integral action), so the actuator does not move abruptly.

#### Setpoint Tracking (PV Tracking)

In manual mode, the setpoint can be set equal to the PV:

$$SP \leftarrow PV \quad \text{(while in manual)}$$

so that error is zero at the transfer instant, and the process is not pushed by a setpoint jump. This is often selectable, and a common choice for operator-friendly behavior. It should not be used where the setpoint must remain at a fixed recipe value.

#### Local-to-Remote Setpoint Transfer

Two strategies:

| Strategy | Behavior |
| --- | --- |
| Setpoint ramp | Move from the local SP to the remote SP at a limited rate |
| Setpoint weighting | Reduce the proportional response to the step so the output changes gradually |

Derivative on measurement prevents derivative kick from the setpoint change.

#### Parameter Change Handling

If the PID stores the **integral term as a contribution to output** (positional form with $K_p$ outside the sum), then changing $K_p$ while running changes the stored proportional and integral contributions together only in some implementations. When the integrator stores $\sum e\,T_s/T_i$ (before multiplying by $K_p$), a change of $K_p$ rescales the output instantly. To avoid a bump:

$$I_{new} = I_{old}\cdot\frac{K_{p,old}}{K_{p,new}}$$

if the implementation stores the integral in output units, or the equivalent scaling for other storage conventions. Verify how the specific block stores its integral state.

#### Cascade Bumpless Transfer

When a secondary controller changes from local to remote (cascade) setpoint, the **primary controller's output is initialized to the secondary's current setpoint** (or its PV), ensuring the secondary sees no setpoint step:

$$Out_{primary}(t_0) = SP_{secondary}(t_0^-)$$

```mermaid
stateDiagram-v2
    [*] --> Manual
    Manual --> Auto: Operator selects Auto
    Auto --> Manual: Operator selects Manual
    Manual: Output = operator value
    Manual: Integrator tracks output
    Manual: SP tracks PV (optional)
    Auto: Local setpoint
    Auto: Integrator active
    Auto --> Cascade: Enable remote SP
    Cascade --> Auto: Disable remote SP
    Cascade: SP from primary controller
    Cascade: Primary output tracks secondary SP when not in cascade
```

### Implementation Guidelines

#### Structure of a Robust PID Block

Recommended execution order within one cycle:

1. Read and validate PV, check for sensor faults.
2. Determine the effective mode and setpoint source.
3. Apply setpoint tracking or ramping if required.
4. Compute error, P, and filtered D terms (derivative on measurement).
5. Compute the unsaturated output including feedforward.
6. Apply output limits and rate limits.
7. Update the integrator using the anti-windup method, with the *applied* output.
8. In manual or tracking modes, back-compute the integrator.
9. Write outputs and status flags (saturation, tracking, mode).

#### Fault Handling

| Fault | Recommended Behavior |
| --- | --- |
| PV out of range or sensor fault | Freeze the integrator, hold the last good output or move to a defined safe output |
| Actuator feedback fault | Switch to manual or hold output |
| Communication loss to remote SP | Revert to local setpoint with bumpless transfer |
| CPU stop/restart | Initialize the integrator from the last output or actuator position to avoid a bump on restart |

Behavior on restart depends on platform retentive settings; verify which variables persist and which are re-initialized.

#### Vendor Function Awareness

Most PLC PID blocks include built-in anti-windup and bumpless transfer, but the mechanism and options differ:

| Aspect | Typical Presentation in PLC Blocks |
| --- | --- |
| Anti-windup | Automatic clamping or back-calculation, sometimes with an enable bit or a tracking-time parameter |
| Output tracking | Tracking input with a "track value" and "track enable" pair |
| Setpoint tracking | Option bit such as "SP tracks PV in manual" |
| Cascade limit flags | Inputs indicating the downstream controller is limited high or low |

Exact names and defaults vary by vendor and version; consult the manual for the specific CPU and software release.

### Worked Example: Furnace Temperature Loop

**Scenario**

A furnace loop uses PI control. Output range is 0–100%. The setpoint is stepped from 200 °C to 800 °C while the furnace can only heat at a limited rate.

| Parameter | Value |
| --- | --- |
| $K_p$ | 2.0 |
| $T_i$ | 120 s |
| $T_s$ | 1 s |
| Initial error | 600 °C |

**Without anti-windup**

Proportional contribution alone is $2.0 \times 600 = 1200\%$, so the output saturates at 100% immediately. The integrator increases each scan by:

$$\Delta I = \frac{K_p T_s}{T_i}e = \frac{2.0 \times 1}{120}\times 600 = 10\%\ \text{per scan (declining as error shrinks)}$$

Over several minutes the integrator accumulates a large positive value. When the PV reaches 800 °C, the output stays at 100% until the integrator unwinds, so the temperature overshoots significantly.

**With conditional integration (clamping)**

The integrator is frozen while $v > 100\%$ and $e > 0$. As the PV approaches the setpoint and the proportional term falls below the limit, integration resumes from a small value, and the response settles with little overshoot.

**Conclusion of the example**

Anti-windup does not change steady-state behavior; it changes only the recovery from saturation.

### Testing and Verification

| Test | Procedure | Expected Result |
| --- | --- | --- |
| Saturation recovery | Apply a large setpoint step, observe PV and output | Output leaves the limit when PV nears SP; limited overshoot |
| Manual to Auto | Set a steady manual output, switch to Auto with SP near PV | No visible change in output at the switch |
| Auto to Manual | Switch to Manual | Output holds its last value |
| Cascade enable/disable | Toggle cascade with the process steady | No step in the secondary setpoint or output |
| Parameter change | Change $K_p$ or $T_i$ online | No output jump beyond the expected proportional effect |
| Sensor fault | Simulate PV fault | Integrator frozen, output goes to defined safe state |
| CPU restart | Cycle power or stop/start the CPU | Output resumes without unintended step |

**Key Points**

- Trend the setpoint, PV, output, and integrator (if accessible) during each test.
- Perform tests only with operational approval and with safety interlocks active.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using the unsaturated output for anti-windup | Windup persists | Use the applied, post-limit output |
| Ignoring rate limiters or downstream limits | Windup against limits the PID cannot see | Feed back the final applied value |
| Clamping only the total output, not the integrator | Integrator keeps growing behind the clamp | Apply clamping or back-calculation to the integrator state |
| No output tracking in manual | Output jumps at Auto switch | Back-compute the integrator in manual |
| Cascade primary not informed of secondary limits | Primary winds up | Use a limit or tracking flag |
| Derivative on error with setpoint steps | Output spike (derivative kick) | Use derivative on measurement |
| Tracking time $T_t$ far too small | Noisy or jumpy integrator behavior | Increase $T_t$ |
| Integrator not initialized on restart | Output step after CPU restart | Initialize from the last output or actuator position |
| Bumpless transfer applied to a safety action | Slow response to a required shutdown | Keep safety actions independent of the PID |

### Safety and Reliability Notes

- Anti-windup and bumpless transfer improve control quality but are not safety functions. Trip and shutdown logic should be independent of the PID.
- Define safe output states for sensor failure, actuator failure, and loss of communication.
- Behavior may differ between firmware releases; retest after CPU or software upgrades.
- Actual performance depends on actuator dynamics, saturation behavior, and process nonlinearity.

**Conclusion**

Anti-windup prevents the integral term from accumulating while the actuator cannot respond, and bumpless transfer keeps the controller output continuous across mode, setpoint, and parameter changes. Both rely on keeping the integrator consistent with the output that is actually applied. Conditional integration is the simplest anti-windup method, back-calculation and external reset give better recovery and handle external limits, and the velocity form avoids the problem structurally. For transfers, output tracking in manual, setpoint tracking or ramping, and initialization of cascade primaries prevent bumps. A reliable implementation also accounts for feedforward, rate limits, fault conditions, and CPU restarts, and is verified with deliberate saturation and mode-change tests.

**Related Topics**

- Cascade, ratio, and feedforward control
- Override (selective) control and constraint handling
- Setpoint weighting and derivative filtering
- Split-range and heating/cooling control
- Actuator characterization: stiction, deadband, and positioners
- Retentive memory and restart behavior in PLCs
- Loop performance monitoring and diagnostics
- Gain scheduling and adaptive PID