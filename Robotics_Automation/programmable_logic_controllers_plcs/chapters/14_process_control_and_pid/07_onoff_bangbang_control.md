## On/Off Bang-Bang Control


### Overview

**On/off control** (also called **bang-bang control** or two-position control) is the simplest feedback strategy. The controller output has only two states, fully on or fully off, selected by comparing the process variable ($PV$) to the setpoint ($SP$). Household thermostats, refrigerators, pressure switches on air compressors, and float-switch pump controls are common examples.

With error $e(t) = SP - PV$, the ideal on/off law for a *direct heating-type* action is:

$$u(t) = \begin{cases} u_{max}, & e(t) > 0 \\ u_{min}, & e(t) < 0 \end{cases}$$

where $u_{max}$ is typically 100% (or ON) and $u_{min}$ is typically 0% (or OFF). For a *cooling* or *reverse* application, the comparison is inverted.

**Key Points**

- The output never settles at an intermediate value, so the PV continuously oscillates (cycles) around the setpoint.
- On/off control is acceptable when the process is slow, the tolerance is loose, and the actuator is a discrete device (contactor, relay, solenoid valve).
- A PLC implements it with a comparison instruction plus hysteresis logic, not with a PID block.
- Behavior depends on process dynamics, sensor placement, and actuator characteristics; validate on the actual system.

### Why Pure On/Off Fails: Chattering

With no hysteresis, the output switches every time the PV crosses the setpoint. Measurement noise near the setpoint causes rapid toggling ("chatter"), which wears contactors, relays, compressors, and solenoid valves.

```mermaid
flowchart LR
    A[PV near SP with noise] --> B{PV < SP?}
    B -- Yes --> C[Output ON]
    B -- No --> D[Output OFF]
    C --> E[PV rises past SP]
    D --> F[PV falls below SP]
    E --> B
    F --> B
```

The remedy is **hysteresis**, described next.

### On/Off Control with Hysteresis (Deadband)

Hysteresis creates two switching thresholds around the setpoint, separated by a **differential gap** $\Delta$ (also called the deadband or switching differential).

For heating (output turns on when PV is low):

$$u(t) =
\begin{cases}
\text{ON}, & PV \le SP - \dfrac{\Delta}{2} \\[6pt]
\text{OFF}, & PV \ge SP + \dfrac{\Delta}{2} \\[6pt]
u(t^-), & SP - \dfrac{\Delta}{2} < PV < SP + \dfrac{\Delta}{2}
\end{cases}$$

Inside the gap, the output **holds its previous state**. This memory is what prevents chatter.

**Threshold conventions**

| Convention | ON threshold | OFF threshold |
| --- | --- | --- |
| Centered on SP | $SP - \Delta/2$ | $SP + \Delta/2$ |
| Below SP (common for heating) | $SP - \Delta$ | $SP$ |
| Above SP (common for cooling) | $SP$ | $SP + \Delta$ |

Vendors and thermostat designs differ in where the gap sits relative to the setpoint. Confirm the convention before commissioning.

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> ON: PV <= ON threshold
    ON --> OFF: PV >= OFF threshold
    OFF: Output = 0
    ON: Output = 1
```

### Behavior and Performance

#### Process Response Under On/Off Control

Because the process cannot respond instantly, the PV overshoots the switching thresholds. The actual oscillation is wider than the programmed gap.

Contributing factors:

| Factor | Effect on cycling |
| --- | --- |
| Dead time $\theta$ | PV keeps moving after the switch, increasing overshoot |
| Thermal or process lag $\tau$ | Slower reversal after switching |
| Actuator power relative to load | Higher power gives faster swings and shorter cycles |
| Sensor lag | Delayed detection increases amplitude |

**Approximate cycle amplitude and period (FOPDT process, first-order estimate)**

For a first-order-plus-dead-time process with gain $K$ (PV change per unit output), time constant $\tau$, and dead time $\theta$, the oscillation is roughly bounded by:

$$\text{Peak-to-peak amplitude} \approx \Delta + (\text{PV drift during } \theta)$$



$$\text{PV drift during } \theta \approx \frac{K\,\Delta u\,\theta}{\tau}$$

where $\Delta u$ is the output magnitude while ON (or the heat loss rate while OFF). This is a small-dead-time approximation and is [Inference: a rule-of-thumb estimate rather than an exact result].

#### Cycle Time and Duty Cycle

Over long time, the average output equals the load demand. The **duty cycle** is:

$$D = \frac{t_{on}}{t_{on} + t_{off}}$$

At steady state, the duty cycle matches the fraction of maximum output needed to hold the load:

$$D \approx \frac{Q_{load}}{Q_{max}}$$

where $Q_{load}$ is the heat (or flow) demand and $Q_{max}$ is the actuator's maximum capacity.

**Example**

A heater delivers 6 kW when ON. The process loses 2 kW at the current ambient condition. The average duty cycle is:

$$D = \frac{2}{6} \approx 0.33$$

If the measured cycle shows 40 s ON, the OFF time is approximately:

$$t_{off} = t_{on}\left(\frac{1 - D}{D}\right) = 40 \times \frac{0.67}{0.33} \approx 80\ \text{s}$$

so the total cycle time is about 120 s.

**Key Points**

- A wider gap $\Delta$ gives longer cycles and less switching wear, but larger PV swings.
- A narrower gap gives tighter control but more switching operations.
- Maximum switching frequency occurs when the load is about 50% of actuator capacity (duty cycle near 0.5) [Inference: standard result for symmetric two-position systems].

### Selecting the Differential Gap

Balance control accuracy against equipment life.

| Objective | Design direction |
| --- | --- |
| Tight temperature or level tolerance | Small $\Delta$, accept more switching |
| Protect compressor or motor | Larger $\Delta$ plus minimum on/off timers |
| Noisy PV | Larger $\Delta$ and/or input filtering |
| Slow process with large lag | Moderate $\Delta$; overshoot dominates anyway |

A practical starting point is to set $\Delta$ slightly above the peak-to-peak noise of the filtered measurement, then widen it if cycling is too frequent.

### Protective Timers and Interlocks

Hysteresis alone does not fully protect equipment. Typical additional PLC safeguards:

| Protection | Purpose |
| --- | --- |
| **Minimum ON time** | Prevents very short pulses that damage contactors or heating elements |
| **Minimum OFF time** (anti-short-cycle) | Lets compressor pressures equalize before restart |
| **Maximum ON time / watchdog** | Detects a failed sensor or actuator with no PV response |
| **PV range check** | Forces output OFF on sensor fault (open or short circuit) |
| **High/low limit cutout** | Independent overtemperature or overlevel protection |

**Key Points**

- Timers can override the hysteresis logic; the output should change only when both the threshold condition and the timer permission are satisfied.
- Safety limits (overtemperature, high level) should use independent hardware or safety-rated logic, not the same control logic.

### PLC Implementation

#### Ladder Logic (Set/Reset Latch Approach)

A latch coil naturally provides the hysteresis memory.



```
Rung 1 (Turn ON):
|--[ PV <= ON_Threshold ]--[ Enable ]--( SET Output )--|

Rung 2 (Turn OFF):
|--[ PV >= OFF_Threshold ]--( RESET Output )--|

Rung 3 (Fault forces OFF):
|--[ Sensor_Fault ]--( RESET Output )--|
```

Place the RESET rungs after the SET rung so that OFF conditions win when both conditions are true in the same scan.

#### Structured Text Example



```
// Inputs:  PV, SP, Gap, Enable, SensorFault
// Static:  Output (BOOL), OnTimer, OffTimer (TON blocks)

OnThreshold  := SP - Gap / 2.0;
OffThreshold := SP + Gap / 2.0;

IF SensorFault OR NOT Enable THEN
    Output := FALSE;

ELSIF (PV <= OnThreshold) AND (NOT Output) AND MinOffTimeElapsed THEN
    Output := TRUE;

ELSIF (PV >= OffThreshold) AND Output AND MinOnTimeElapsed THEN
    Output := FALSE;
END_IF;

// Minimum time timers (conceptual)
OffTimer(IN := NOT Output, PT := T#60s);
MinOffTimeElapsed := OffTimer.Q;

OnTimer(IN := Output, PT := T#10s);
MinOnTimeElapsed := OnTimer.Q;
```

The timer instance names and `T#` time literals follow IEC 61131-3 conventions. Platform-specific syntax varies.

#### Input Filtering

Apply a first-order filter to a noisy PV before the comparison:

$$PV_{f,k} = PV_{f,k-1} + \alpha\left(PV_k - PV_{f,k-1}\right), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the scan or sample time and $T_f$ is the filter time constant. Excessive filtering adds lag and increases overshoot.

### Multi-Stage and Variants

#### Multi-Stage On/Off

Several on/off stages with staggered thresholds approximate proportional behavior (for example, multiple heating elements or compressors).

| Stage | ON threshold | OFF threshold |
| --- | --- | --- |
| 1 | $SP - 1.0\Delta$ | $SP$ |
| 2 | $SP - 2.0\Delta$ | $SP - 1.0\Delta$ |
| 3 | $SP - 3.0\Delta$ | $SP - 2.0\Delta$ |

Rotate the lead stage periodically to equalize wear.

#### Time-Proportioning (Pulse-Width Modulation)

A PID output (0–100%) is converted to an on/off signal by switching within a fixed **time window** $T_w$:

$$t_{on} = \frac{u}{100}\,T_w, \qquad t_{off} = T_w - t_{on}$$

This gives near-proportional average power with a discrete actuator such as a solid-state relay or contactor. It is common in PLC temperature control. The window $T_w$ should be short relative to the process time constant and long relative to the actuator's switching limits (for example, a few seconds for solid-state relays, longer for mechanical contactors).

#### Heat/Cool On/Off with Dead Zone

Two outputs (heating and cooling) use separate thresholds with a neutral zone between them, so both are never on simultaneously.

$$\text{Heat ON if } PV \le SP - \delta_h, \qquad \text{Cool ON if } PV \ge SP + \delta_c$$

The zone between $SP - \delta_h$ and $SP + \delta_c$ has neither output active, which saves energy.

#### Three-Point (Floating) Control

For motor-driven valves or dampers, two outputs drive OPEN and CLOSE with a dead zone in between. The actuator position integrates the pulse time, giving an integrating control action without a positional feedback signal.

### Comparison with PID

| Aspect | On/Off (with hysteresis) | PID |
| --- | --- | --- |
| Output | Two states | Continuous (or PWM-derived) |
| PV behavior | Sustained oscillation about SP | Settles at SP |
| Tuning | One parameter (gap) plus timers | Three or more parameters |
| Model needed | No | Helpful for tuning |
| Actuator wear | Depends on cycle rate | Low (continuous) |
| Best suited to | Slow, high-inertia, loose-tolerance processes | Processes needing tight control |
| Cost and complexity | Lowest | Moderate |

On/off control often works well on processes with large thermal mass and tolerant limits, such as water tanks, room air temperature, and refrigeration. It performs poorly on fast processes, processes with high dead time relative to $\tau$, and loops requiring tight regulation.

### Applications

| Application | Typical implementation |
| --- | --- |
| Room or oven thermostat | Relay output with 1–3 degree differential |
| Water tank level | Float switch or level sensor starting/stopping a pump |
| Compressor pressure | Pressure switch with cut-in and cut-out setpoints |
| Refrigeration | Compressor on/off with anti-short-cycle timer |
| Sump pump | High-level start, low-level stop |
| Water heater | Thermostat and contactor with an independent high-limit cutout |

### Implementation Checklist

1. **Decide suitability**: confirm the process tolerates cycling and the actuator is discrete.
2. **Select action direction**: heating (on when PV low) or cooling (on when PV high).
3. **Set thresholds** with a differential gap larger than the filtered noise.
4. **Add minimum on/off timers** to protect the actuator.
5. **Filter the PV** if noisy, without adding excessive lag.
6. **Handle faults**: force output to a safe state on sensor failure or out-of-range PV.
7. **Add independent limit protection** (high/low cutouts) outside the control logic.
8. **Test**: observe the actual cycle amplitude, period, and switching frequency, then adjust the gap.
9. **Document** thresholds, timers, and the chosen switching convention.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| No hysteresis | Chatter and rapid actuator wear | Add a differential gap and latch logic |
| Gap smaller than noise | Continued chatter | Filter the PV and widen the gap |
| No minimum off time on compressors | Motor overload, short cycling damage | Add anti-short-cycle timer |
| Threshold direction inverted | Output runs opposite to intent | Verify heating vs. cooling logic |
| Ignoring overshoot from dead time | Swings exceed the gap by a wide margin | Estimate overshoot; widen the gap or move the sensor |
| Output not forced off on sensor fault | Runaway heating or overfilling | Fail-safe to OFF and use independent limit devices |
| SET/RESET rung order wrong | Output stuck ON during a fault | Place RESET and fault rungs last |
| Using on/off where tight control is required | Unacceptable PV variation | Use PID, possibly with time-proportioning |

### Safety and Reliability Notes

- On/off control loops that can create hazardous conditions (overtemperature, overpressure, overfill) require independent protective devices such as high-limit thermostats, pressure relief, or safety-rated logic.
- Define the safe output state (normally OFF for heaters) for loss of signal, sensor fault, or CPU stop.
- Tuning the gap and timers on a live process should be coordinated with operations with alarms active.
- Actual cycling behavior depends on load variation, ambient conditions, sensor placement, and actuator characteristics; retest after equipment or process changes.

**Conclusion**

On/off (bang-bang) control switches an actuator between two states based on whether the PV is above or below a threshold, and it is the simplest and cheapest control strategy. Adding a hysteresis gap and minimum on/off timers prevents chatter and protects equipment, at the cost of a sustained oscillation of the PV around the setpoint whose size depends on the gap, dead time, and process lag. It is well suited to slow, high-inertia processes with loose tolerances, and it can be extended with multi-stage arrangements or time-proportioning outputs. Where tighter regulation is required, PID control replaces it, while retaining safety cutouts that operate independently of the control logic.

**Related Topics**

- PID tuning methods
- Time-proportioning and PWM output for solid-state relays
- Split-range and heating/cooling control
- Sensor filtering and signal conditioning
- Contactor, relay, and solid-state relay selection
- Independent safety limits and interlocks
- Auto-tuning and relay feedback identification
- Fault handling and fail-safe design in PLC programs