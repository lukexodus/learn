## Alarm Limits, Deadbands, and Delays

### Overview

Alarm limits, deadbands, and delays are the three parameters that define **when an alarm becomes active and when it clears**. Together they determine whether an alarm system is useful or noisy.

- A **limit** (alarm setpoint, trip point, or threshold) is the value of a process variable, or the state of a condition, at which an alarm is raised.
- A **deadband** (hysteresis) is the margin by which the process variable must recover past the limit before the alarm clears. It prevents repeated alarm and clear cycles when a signal hovers near the limit.
- A **delay** (on-delay or off-delay timer) is the time a condition must persist before the alarm activates, or the time it must remain cleared before the alarm is allowed to reset. It filters out short transients and noise.

In a PLC-based system, these three parameters are configuration data attached to each alarm point and are evaluated every scan. Correct selection is a major factor in controlling alarm counts, particularly **chattering alarms** and **repeating alarms**. This reference covers theory, selection methods, calculations, PLC implementation, tuning, and verification.

### Foundational Concepts

- **Process variable (PV)**: the measured value being monitored, in engineering units.
- **Alarm limit**: the PV value that triggers the alarm.
- **Limit levels**: common naming is Low-Low (LL), Low (L), High (H), and High-High (HH). Levels describe position in the process range. They are not the same as alarm priority.
- **Chattering alarm**: an alarm that repeatedly changes state in a short period, typically because the PV oscillates around the limit or because of signal noise. ISA-18.2 guidance commonly characterizes chattering as an alarm that repeats three or more times in a minute.
- **Repeating (fleeting) alarm**: an alarm that activates and clears many times without operator benefit, often over a longer time frame than chattering.
- **Stale alarm**: an alarm that remains active for an extended period, commonly more than 24 hours.
- **Nuisance alarm**: an alarm that annunciates excessively, unnecessarily, or does not return to normal after the correct response is taken.
- **Alarm rationalization**: the review process in which each alarm's limit, priority, class, consequence, and corrective action are justified. Limits, deadbands, and delays are normally finalized here.
- **Scan time**: the PLC cycle time. It sets the finest resolution at which a delay or a rate calculation can be evaluated.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ANSI/ISA-18.2 (2009, revised 2016) | Alarm management lifecycle. Requires that alarm setpoints and nuisance-reduction parameters be defined and controlled during design and rationalization |
| IEC 62682 | International counterpart to ISA-18.2 |
| ISA-TR18.2.4 | Technical report covering enhanced and advanced alarm methods, including filtering and state-based techniques |
| ISA-TR18.2.2 | Technical report on alarm identification and rationalization |
| EEMUA 191 | Guidance on alarm system design, including filtering, deadbands, and delays, and alarm rate benchmarks |
| IEC 61511 / IEC 61508 | Functional safety. Trip setpoints of safety instrumented functions are separate from operator alarm setpoints |

**Note:** Recommended numeric values (delay times, deadband percentages) are rules of thumb. Defaults differ between documents, vendors, and sites. Confirm against your site alarm philosophy.

### Alarm Limits

#### Types of Alarm Triggers

| Type | Condition | Example |
| --- | --- | --- |
| Absolute high / low | PV crosses a fixed value | Tank level above 85% |
| Deviation | $|PV - SP|$ exceeds a threshold | Temperature deviates more than 5 °C from setpoint |
| Rate of change | $\frac{dPV}{dt}$ exceeds a threshold | Pressure rising faster than 2 bar/min |
| Discrete / state | A binary signal enters an abnormal state | Motor trip, valve failed to open |
| Discrepancy / command mismatch | Commanded state differs from feedback after a time | Valve commanded open but feedback closed after 10 s |
| Bad quality / instrument fault | Signal outside valid range or failed | 4–20 mA loop below 3.6 mA |
| Calculated / composite | Derived from several signals | Mass-balance discrepancy |

#### Principles for Setting Limits

1. **Alarm only when operator action is required.** If no response exists, the condition should not be an alarm.
2. **Place the limit early enough to allow a response.** The time between alarm activation and the consequence must exceed the time needed to diagnose and act.
3. **Place the limit late enough to avoid normal operation.** The limit should sit outside the normal operating envelope, including expected excursions during routine disturbances.
4. **Keep alarm limits inside the safe operating limits and outside normal operating range.** A common arrangement of ordered limits for a high-side variable is:

$$PV_{normal,max} < L_{H} < L_{HH} < L_{trip} < L_{consequence}$$

where $L_{trip}$ is any independent automatic protection trip and $L_{consequence}$ is the value at which the consequence occurs.

5. **Alarm limits should be distinct from interlock and SIS trip points.** Alarm limits are normally set so the operator is warned before automatic protection acts.
6. **Base limits on process knowledge**, such as equipment design limits, operating procedures, historical data, and hazard study results, not on default vendor values.

#### Limit Placement Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-label="Limit placement on a process variable trend (svg_diagram)">
<title>Limit Placement on a Process Variable (svg_diagram)</title>
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Limit Placement on a Process Variable (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="320" stroke="#333333" stroke-width="2" />
<line x1="60" y1="320" x2="670" y2="320" stroke="#333333" stroke-width="2" />
<text x="20" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222" transform="rotate(-90 20 180)">Process variable</text>
<text x="365" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Time</text>
<rect x="61" y="170" width="609" height="60" fill="#d9ead3" opacity="0.8" />
<text x="610" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#274e13">Normal operating range</text>
<line x1="60" y1="140" x2="670" y2="140" stroke="#f0ad4e" stroke-width="2" stroke-dasharray="8 4" />
<text x="670" y="134" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">High alarm limit (H)</text>
<line x1="60" y1="100" x2="670" y2="100" stroke="#d9534f" stroke-width="2" stroke-dasharray="8 4" />
<text x="670" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">High-High alarm limit (HH)</text>
<line x1="60" y1="68" x2="670" y2="68" stroke="#7f0000" stroke-width="2" />
<text x="670" y="62" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Independent trip (not an alarm)</text>
<line x1="60" y1="46" x2="670" y2="46" stroke="#555555" stroke-width="2" stroke-dasharray="2 4" />
<text x="670" y="42" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Consequence point</text>
<polyline points="70,210 140,200 210,215 280,195 350,150 420,125 490,115 560,160 630,200" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="140" y="270" font-family="Arial, sans-serif" font-size="12" fill="#222222">Alarm limits sit outside normal range</text>
<text x="140" y="288" font-family="Arial, sans-serif" font-size="12" fill="#222222">and ahead of the trip and consequence</text>
</svg>

#### Limit Selection Methods

| Method | Description | Typical use |
| --- | --- | --- |
| Rationalization by consequence and time | Place the limit so that time available to respond exceeds time needed | Safety, environmental, and critical process alarms |
| Statistical (historian-based) | Set limits using the distribution of historical normal operation, for example mean $\pm k\sigma$ | Variables with stable, well-characterized behavior |
| Design-based | Derive from equipment ratings, vessel design pressure, and relief setpoints | Pressure, temperature, and level on vessels |
| Operating-procedure-based | Use limits from validated operating procedures | Batch and regulated operations |
| Deviation from setpoint | Use a tolerance band about a controller setpoint instead of absolute values | Controlled loops where the setpoint changes |

A statistical starting point for a high limit, assuming approximately normal data, is:

$$L_{H} = \mu + k\sigma$$

where $\mu$ is the mean of the PV under normal operation, $\sigma$ is the standard deviation, and $k$ is chosen by the engineer (values from 3 to 4 are commonly used as a starting point). This is an initial estimate, not a final value. It must be checked against the required response time and process knowledge, and process data is often non-normal, so the result should be validated.

#### Time-Available Check

The alarm limit must leave enough time for the operator to respond. A sufficiency condition is:

$$t_{avail} \geq t_{diag} + t_{act} + t_{lag}$$

where $t_{diag}$ is the time to diagnose, $t_{act}$ is the time to perform the action, and $t_{lag}$ is the process lag before the action takes effect.

For a linearly changing variable, the time available is:

$$t_{avail} = \frac{L_{consequence} - L_{alarm}}{\left|\dot{PV}\right|}$$

**Example:** A reactor temperature has a high alarm at 150 °C. The consequence (runaway onset) occurs at 180 °C. During the fault scenario, temperature rises at 2 °C/min.

$$t_{avail} = \frac{180 - 150}{2} = 15\ \text{min}$$

If diagnosis takes 5 minutes, the action takes 4 minutes, and the cooling-water lag is 3 minutes, then 12 minutes are required and 15 are available. The limit is adequate. If the required time had been 20 minutes, the limit would need to move earlier (lower), or an automatic action would be needed.

#### Limits for Variables Without Linear Behavior

Many variables do not move linearly. For example, pressure in a gas system may rise exponentially after a blockage. For such cases, use process dynamic simulation or historical upset data to estimate the time available. The linear formula above is a simplification and should be labeled as such in rationalization records.

#### Multi-Level Alarming

- Using both H and HH on the same variable is justified only when each level triggers a **distinct** operator response.
- A single level is often sufficient. Extra levels double the alarm count with little benefit if the operator response is identical.
- When two levels are used, ensure the higher level is meaningfully later in the process trend and has its own consequence and corrective action.

#### Deviation and Rate-of-Change Alarms

**Deviation alarm:**

$$e = PV - SP,\qquad \text{alarm if } |e| > L_{dev}$$

This is useful for controlled variables, because an absolute limit would require retuning every time the setpoint moves. Deviation alarms need a delay because the error is naturally large after a setpoint change.

**Rate-of-change alarm:**

$$\dot{PV}_k \approx \frac{PV_k - PV_{k-n}}{n \cdot T_{scan}}$$

where $PV_k$ is the current sample, $n$ is the number of scans in the averaging window, and $T_{scan}$ is the scan time. Rate-of-change calculations amplify noise, so the PV is normally filtered first and the window is chosen long enough that noise does not dominate.

#### Discrete and Discrepancy Alarms

For equipment status, the alarm condition is typically a mismatch between command and feedback after an allowed travel or start-up time:

$$\text{Fault} = (\text{Command} \neq \text{Feedback}) \text{ for longer than } T_{allow}$$

$T_{allow}$ should be taken from the device's actual stroke or start time with margin, and is a form of on-delay.

#### Bad Quality and Out-of-Range Handling

- A failed signal should raise a **separate** instrument-fault alarm, rather than being interpreted as a process limit violation.
- When the signal is bad, process-limit alarms driven by that signal should normally be suppressed or held, otherwise a broken transmitter generates false process alarms.
- Typical detection for a 4–20 mA input is a value below approximately 3.6 mA or above approximately 21 mA. Actual thresholds follow the transmitter's NAMUR NE43 configuration or the I/O module specification.

### Deadbands

#### Purpose and Operation

A deadband adds hysteresis to the alarm condition so that the alarm activates at the limit but clears only after the PV has moved back by a defined amount. It prevents the alarm from toggling when the signal fluctuates around the limit.

For a **high** alarm with limit $L$ and deadband $D$:

$$\text{Alarm activates when } PV \geq L$$



$$\text{Alarm clears when } PV < L - D$$

For a **low** alarm:

$$\text{Alarm activates when } PV \leq L$$



$$\text{Alarm clears when } PV > L + D$$

Between $L - D$ and $L$ (for a high alarm), the alarm **holds its previous state**.

#### Deadband Behavior Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-label="Deadband hysteresis on a high alarm (svg_diagram)">
<title>Deadband Hysteresis on a High Alarm (svg_diagram)</title>
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Deadband Hysteresis on a High Alarm (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="230" stroke="#333333" stroke-width="2" />
<line x1="60" y1="230" x2="670" y2="230" stroke="#333333" stroke-width="2" />
<line x1="60" y1="100" x2="670" y2="100" stroke="#d9534f" stroke-width="2" stroke-dasharray="8 4" />
<text x="668" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Alarm limit L</text>
<line x1="60" y1="140" x2="670" y2="140" stroke="#f0ad4e" stroke-width="2" stroke-dasharray="8 4" />
<text x="668" y="156" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Clear threshold L - D</text>
<rect x="61" y="101" width="609" height="38" fill="#fff2cc" opacity="0.7" />
<text x="150" y="124" font-family="Arial, sans-serif" font-size="12" fill="#7f6000">Deadband D (alarm holds state)</text>
<polyline points="70,180 120,150 170,108 200,92 230,104 260,112 300,96 330,108 370,118 410,98 450,92 490,126 530,150 570,175 620,190" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="25" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222" transform="rotate(-90 25 135)">PV</text>
<text x="365" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Time</text>
<line x1="60" y1="320" x2="670" y2="320" stroke="#999999" stroke-width="1" />
<polyline points="60,320 200,320 200,285 535,285 535,320 670,320" fill="none" stroke="#d9534f" stroke-width="3" />
<text x="60" y="345" font-family="Arial, sans-serif" font-size="12" fill="#222222">Alarm output</text>
<text x="205" y="278" font-family="Arial, sans-serif" font-size="11" fill="#222222">Activates once</text>
<text x="540" y="338" font-family="Arial, sans-serif" font-size="11" fill="#222222">Clears after PV &lt; L - D</text>
</svg>

Without the deadband, the same PV trace would cross the limit several times and generate multiple alarm and clear events.

#### Deadband Selection

Deadband is normally specified in one of two ways:

- **Engineering units** (for example, 0.5 bar), which are intuitive and unambiguous.
- **Percent of instrument span**, which scales automatically across instruments but must be tied to a defined span:

$$D = \frac{p}{100} \times (URV - LRV)$$

where $p$ is the percentage, $URV$ is the upper range value, and $LRV$ is the lower range value.

**Example:** A pressure transmitter spans 0 to 10 bar. A 1% deadband gives:

$$D = \frac{1}{100} \times (10 - 0) = 0.1\ \text{bar}$$

Common starting points are in the range of **1% to 5% of span** for process signals. Smaller values apply to quiet, precise measurements, larger to noisy ones. These numbers are rules of thumb [Inference] and must be validated against the actual noise and process behavior.

A noise-based estimate uses the measured noise standard deviation $\sigma_n$:

$$D \geq k_n \sigma_n$$

where $k_n$ is typically at least 2 to 3 so that noise excursions rarely bridge the whole band. The deadband should also be larger than the instrument's repeatability and resolution.

#### Constraints on Deadband

- The deadband must be **smaller than the distance between the alarm limit and normal operation**, otherwise the alarm will not clear when the process returns to normal:

$$L - D > PV_{normal,max}$$

- It must also be small enough that it does not hide a real but slightly lower condition. If the deadband is too large, the operator sees an alarm remaining active when the process has effectively recovered.
- For a two-level alarm (H and HH), the deadband of HH should not overlap or invert the H limit:

$$L_{HH} - D_{HH} > L_{H}$$

If this condition is not met, the HH clear point falls at or below the H limit and the two levels can interact in confusing ways.

#### Deadband on Discrete Signals

A discrete signal has no analog hysteresis, so the equivalent is an **off-delay** (see below). An example is a pressure switch that rattles near its setpoint. The fix is a delay or a replacement of the switch with a transmitter and an analog alarm with deadband.

#### Deadband and Alarm Types

| Alarm type | Deadband approach |
| --- | --- |
| Absolute high / low | Deadband in engineering units or percent of span |
| Deviation | Deadband on the deviation value |
| Rate of change | Often controlled by filtering and delay rather than deadband |
| Discrete | Off-delay |
| Bad quality | Off-delay to avoid reporting rapid toggling of a marginal signal |

### Delays

#### On-Delay

An **on-delay** requires the alarm condition to remain continuously true for a set time before the alarm activates. A condition that clears before the time expires never alarms.

$$\text{Alarm active} = \text{Cond true for} \geq T_{on}$$

On-delays reduce alarms from short-duration events such as noise spikes, momentary pressure surges, and valve-stroking transients.

#### Off-Delay

An **off-delay** requires the condition to be false continuously for a set time before the alarm is allowed to clear.

$$\text{Alarm cleared} = \text{Cond false for} \geq T_{off}$$

Off-delays prevent an alarm from clearing and immediately re-triggering because of a brief dip in the signal. They also stretch very short alarm pulses so the operator can notice them.

#### Delay Behavior Illustration

```mermaid
sequenceDiagram
    participant PV as Raw condition
    participant ON as On-delay timer
    participant OFF as Off-delay timer
    participant AL as Alarm output
    PV->>ON: Condition true
    Note over ON: Timing starts
    PV->>ON: Condition false after 2 s (T_on = 5 s)
    Note over ON: Timer resets, no alarm
    PV->>ON: Condition true again
    Note over ON: Timing starts, runs 5 s
    ON->>AL: Alarm activates
    PV->>OFF: Condition false
    Note over OFF: Off-delay timing starts (T_off = 10 s)
    PV->>OFF: Condition true again after 4 s
    Note over OFF: Timer resets, alarm stays active
    PV->>OFF: Condition false for full 10 s
    OFF->>AL: Alarm clears
```

#### Timing Diagram of Combined Delays

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" aria-label="On-delay and off-delay timing (svg_diagram)">
<title>On-Delay and Off-Delay Timing (svg_diagram)</title>
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">On-Delay and Off-Delay Timing (svg_diagram)</text>
<text x="20" y="85" font-family="Arial, sans-serif" font-size="12" fill="#222222">Raw condition</text>
<polyline points="130,100 130,100 170,100 170,60 210,60 210,100 280,100 280,60 460,60 460,100 500,100 500,60 540,60 540,100 680,100" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="20" y="215" font-family="Arial, sans-serif" font-size="12" fill="#222222">Alarm output</text>
<polyline points="130,230 340,230 340,190 620,190 620,230 680,230" fill="none" stroke="#d9534f" stroke-width="2.5" />
<line x1="170" y1="130" x2="170" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<line x1="210" y1="130" x2="210" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<line x1="280" y1="130" x2="280" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<line x1="340" y1="130" x2="340" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<line x1="460" y1="130" x2="460" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<line x1="540" y1="130" x2="540" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<line x1="620" y1="130" x2="620" y2="250" stroke="#999999" stroke-dasharray="3 3" />
<text x="190" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Short pulse</text>
<text x="190" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ignored</text>
<text x="310" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">T_on elapses</text>
<text x="310" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">alarm on</text>
<text x="500" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Brief dip bridged</text>
<text x="500" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">by off-delay</text>
<text x="620" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">T_off elapses</text>
<text x="620" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">alarm clears</text>
</svg>

#### Selecting Delay Times

The on-delay must be **short compared to the time available to respond**, otherwise it consumes the operator's response window:

$$T_{on} \ll t_{avail}$$

A useful design check is that the delay plus the time needed for response must still fit within the time available:

$$T_{on} + t_{diag} + t_{act} + t_{lag} \leq t_{avail}$$

Typical starting points, which are rules of thumb [Inference] and must be validated for the site, are shown below.

| Signal type | Typical on-delay | Notes |
| --- | --- | --- |
| Flow | Seconds to tens of seconds | Flow signals are often noisy |
| Pressure | 1 to 10 s | Short surges are common |
| Level | 5 to 30 s | Slosh and surface turbulence |
| Temperature | 10 to 60 s or more | Slow dynamics allow longer delays |
| Analytical (pH, conductivity) | Seconds to minutes | Depends on sensor response |
| Discrete status | 1 to 5 s | Matches debounce needs |
| Command/feedback discrepancy | Device stroke or start time plus margin | Based on equipment data |

For safety-critical or very fast processes, long delays are not acceptable. Delays on those alarms must come from the rationalization record, not from a global default.

#### Delay Timing Versus PLC Scan Time

A delay can only be resolved to the scan cycle. For a scan time $T_{scan}$, the actual activation time lags the true condition by up to one scan, plus the delay:

$$t_{activation} \approx T_{on} + (0 \text{ to } T_{scan})$$

For very short delays (comparable to the scan time), the delay is effectively quantized. Alarm logic that runs in a slow periodic task (for example, 500 ms) cannot meaningfully implement sub-second delays.

#### Delay Alternatives: Counting Filters

An alternative to a pure timer is an **M-out-of-N filter**, which requires $M$ of the last $N$ samples to be in alarm. This tolerates intermittent noise but still detects persistent excursions, and it avoids the "all or nothing" behavior of a pure on-delay timer when the signal is noisy but sustained.

#### Pitfalls of Delays

- Using delays to hide a bad setpoint rather than fixing the limit.
- Long on-delays on alarms with short time available.
- Different delays on related alarms that create confusing alarm order.
- Off-delays so long that the alarm remains after the process has returned to normal, which confuses the operator.
- Delays implemented in several places (transmitter damping, PLC, and HMI) so that the effective delay is unknown.

### Additional Nuisance-Reduction Techniques

Limits, deadbands, and delays are the basic tools. Related techniques are used when they are not sufficient.

| Technique | Description |
| --- | --- |
| Signal filtering | A first-order filter on the PV reduces noise before comparison to the limit |
| Repeat-alarm suppression or counting | Further occurrences of an already active alarm are counted but not re-annunciated |
| State-based (conditional) alarming | Limits or enablement change with operating mode, such as start-up, normal running, shutdown, or recipe phase |
| Suppression by design | Automatic inhibition of an alarm by logic when the condition is expected, for example a low-flow alarm while a pump is deliberately stopped |
| Alarm grouping / first-out | Annunciates the initiating alarm and suppresses or labels consequential alarms |
| Alarm shelving | Temporary, operator-initiated suppression with authorization and timeout, governed by class rules |

A first-order digital filter for a PV sampled every $T_{scan}$ is:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}),\qquad \alpha = \frac{T_{scan}}{\tau + T_{scan}}$$

where $x_k$ is the raw sample, $y_k$ is the filtered value, and $\tau$ is the filter time constant. The filter adds lag, so $\tau$ must be small compared to the time available to respond.

### PLC Implementation

#### Data Structure

The following IEC 61131-3 Structured Text declarations are a vendor-neutral pattern. Syntax details vary between platforms, so adapt to your environment.

```st
TYPE ST_AlarmLimitCfg :
STRUCT
    Tag          : STRING[40];
    Description  : STRING[80];
    HighSide     : BOOL;      // TRUE: alarm when PV >= Limit. FALSE: alarm when PV <= Limit
    Limit        : REAL;      // engineering units
    Deadband     : REAL;      // engineering units, must be >= 0
    OnDelay      : TIME;      // persistence before activation
    OffDelay     : TIME;      // persistence before clearing
    SpanLo       : REAL;      // LRV of the instrument
    SpanHi       : REAL;      // URV of the instrument
    FilterTau    : TIME;      // optional PV filter time constant, T#0s for none
END_STRUCT
END_TYPE
```

#### Alarm with Deadband and Delays

This function block applies optional filtering, bad-quality gating, deadband hysteresis, on-delay, and off-delay. It also includes a configuration sanity check.

```st
FUNCTION_BLOCK FB_LimitAlarm
VAR_INPUT
    PV          : REAL;
    PVGood      : BOOL := TRUE;     // signal quality
    ScanTime    : TIME := T#100ms;  // execution period of the calling task
    Suppress    : BOOL;             // suppression by design from state logic
END_VAR
VAR_IN_OUT
    Cfg         : ST_AlarmLimitCfg;
END_VAR
VAR_OUTPUT
    FilteredPV  : REAL;
    RawCond     : BOOL;             // condition after deadband, before delays
    Active      : BOOL;             // alarm output after delays
    CfgError    : BOOL;             // TRUE if configuration is invalid
END_VAR
VAR
    initDone    : BOOL;
    alpha       : REAL;
    tauR        : REAL;
    scanR       : REAL;
    tonOn       : TON;
    tofOff      : TOF;
END_VAR

// 0. Configuration sanity check
CfgError := (Cfg.Deadband < 0.0)
         OR (Cfg.Deadband > ABS(Cfg.SpanHi - Cfg.SpanLo));

// 1. Optional first-order filter (alpha = Ts / (tau + Ts))
IF NOT initDone THEN
    FilteredPV := PV;
    initDone   := TRUE;
END_IF;

IF PVGood THEN
    tauR  := TIME_TO_REAL(Cfg.FilterTau) / 1000.0;   // seconds (conversion function name varies by platform)
    scanR := TIME_TO_REAL(ScanTime) / 1000.0;
    IF tauR > 0.0 THEN
        alpha      := scanR / (tauR + scanR);
        FilteredPV := FilteredPV + alpha * (PV - FilteredPV);
    ELSE
        FilteredPV := PV;
    END_IF;
END_IF;

// 2. Deadband hysteresis (holds previous state inside the band)
IF PVGood AND NOT CfgError THEN
    IF Cfg.HighSide THEN
        IF FilteredPV >= Cfg.Limit THEN
            RawCond := TRUE;
        ELSIF FilteredPV < (Cfg.Limit - Cfg.Deadband) THEN
            RawCond := FALSE;
        END_IF;
    ELSE
        IF FilteredPV <= Cfg.Limit THEN
            RawCond := TRUE;
        ELSIF FilteredPV > (Cfg.Limit + Cfg.Deadband) THEN
            RawCond := FALSE;
        END_IF;
    END_IF;
ELSE
    RawCond := FALSE;     // bad quality is alarmed separately
END_IF;

// 3. On-delay then off-delay
tonOn(IN := RawCond AND NOT Suppress, PT := Cfg.OnDelay);
tofOff(IN := tonOn.Q, PT := Cfg.OffDelay);
Active := tofOff.Q;
```

Implementation notes:

- `TIME_TO_REAL` is shown for clarity. The conversion function names and units differ between platforms (some use `TIME_TO_DINT` or return milliseconds as an integer). Verify on the target controller.
- The filter is only updated while the quality is good, so a failed signal does not corrupt the filter state.
- The block must be called at a **consistent** task period, because the filter coefficient and timers depend on it.
- Timers with a zero preset (`T#0s`) can behave slightly differently between runtimes. Test on the target.
- The order of evaluation matters. Evaluating the hysteresis before the delay (as above) means the delay measures persistence of the hysteresis-qualified condition.

#### Deviation Alarm Variant

```st
FUNCTION_BLOCK FB_DeviationAlarm
VAR_INPUT
    PV        : REAL;
    SP        : REAL;
    PVGood    : BOOL := TRUE;
    DevLimit  : REAL;          // positive threshold
    DevDband  : REAL;          // positive deadband
    OnDelay   : TIME;
    OffDelay  : TIME;
    Suppress  : BOOL;          // e.g. during setpoint ramp or start-up
END_VAR
VAR_OUTPUT
    Error     : REAL;
    Active    : BOOL;
END_VAR
VAR
    rawCond   : BOOL;
    tonOn     : TON;
    tofOff    : TOF;
END_VAR

Error := PV - SP;

IF PVGood THEN
    IF ABS(Error) >= DevLimit THEN
        rawCond := TRUE;
    ELSIF ABS(Error) < (DevLimit - DevDband) THEN
        rawCond := FALSE;
    END_IF;
ELSE
    rawCond := FALSE;
END_IF;

tonOn(IN := rawCond AND NOT Suppress, PT := OnDelay);
tofOff(IN := tonOn.Q, PT := OffDelay);
Active := tofOff.Q;
```

#### Command/Feedback Discrepancy Alarm

```st
FUNCTION_BLOCK FB_DiscrepancyAlarm
VAR_INPUT
    CmdOpen    : BOOL;
    FbOpen     : BOOL;
    FbClosed   : BOOL;
    TravelTime : TIME;       // allowed stroke time plus margin
END_VAR
VAR_OUTPUT
    FailToOpen  : BOOL;
    FailToClose : BOOL;
END_VAR
VAR
    tonOpen  : TON;
    tonClose : TON;
END_VAR

tonOpen(IN  := CmdOpen AND NOT FbOpen,       PT := TravelTime);
tonClose(IN := (NOT CmdOpen) AND NOT FbClosed, PT := TravelTime);

FailToOpen  := tonOpen.Q;
FailToClose := tonClose.Q;
```

In this example the on-delay is a **functional** requirement, because the feedback is legitimately inconsistent while the valve is in transit.

#### Configuration Validation

Parameters should be validated at download time or at start-up, because a wrong deadband or delay silently degrades alarm performance.

```st
FUNCTION F_ValidateHighPair : BOOL
VAR_INPUT
    LimH     : REAL;
    LimHH    : REAL;
    DbHH     : REAL;
    PVNormMax: REAL;
    DbH      : REAL;
END_VAR

F_ValidateHighPair :=
        (LimHH > LimH)                    // levels are ordered
    AND ((LimHH - DbHH) > LimH)           // HH clear point stays above H limit
    AND ((LimH - DbH) > PVNormMax);       // H clears when process is back to normal
```

#### Worked Example

A level transmitter on a 50 m³ tank is ranged 0 to 100%. Normal operating level reaches at most 70%. A high alarm is required at 85%, and overflow occurs at 100%. The net inflow during the fault is 0.5 m³/min. The level signal has noise with $\sigma_n = 0.4\%$.

**Step 1: Time available**

$$V_{margin} = \frac{100 - 85}{100} \times 50 = 7.5\ \text{m}^3$$



$$t_{avail} = \frac{7.5}{0.5} = 15\ \text{min}$$

**Step 2: Deadband from noise and span**

Using $k_n = 3$:

$$D \geq 3 \times 0.4\% = 1.2\%$$

A 2% deadband (2 percentage points of the 0–100% span) is chosen. Check the clear-point constraint:

$$L - D = 85 - 2 = 83\% > 70\%$$

The alarm will clear once the level has returned well within normal operation.

**Step 3: On-delay**

Level slosh from the inlet causes brief excursions of a few seconds. Choose $T_{on} = 10\ \text{s}$ and $T_{off} = 15\ \text{s}$. Check against time available:

$$T_{on} = 10\ \text{s} = 0.17\ \text{min} \ll 15\ \text{min}$$

**Step 4: Configuration record**

| Parameter | Value |
| --- | --- |
| Limit | 85% |
| Deadband | 2% |
| On-delay | 10 s |
| Off-delay | 15 s |
| Filter time constant | 2 s |

**Output**

With the PV oscillating between 84% and 86% (noise and slosh) for two minutes, the following is observed:

| Configuration | Alarm activations | Behavior |
| --- | --- | --- |
| No deadband, no delay | Many (on every upward crossing) | Chattering alarm |
| Deadband 2%, no delay | 1 | Activates on first crossing, holds through the oscillation |
| Deadband 2%, on-delay 10 s | 1 (after about 10 s) | Short excursions ignored, activates on persistent condition |

The exact count in the first row depends on the noise realization. The final configuration produces a single, meaningful alarm.

### Tuning and Verification Workflow

```mermaid
flowchart TD
    A["Select candidate alarm"] --> B["Identify normal operating range and consequence point"]
    B --> C["Set initial limit using time-available check"]
    C --> D["Estimate noise and transients from historian data"]
    D --> E["Choose deadband from noise and span"]
    E --> F["Choose on-delay and off-delay"]
    F --> G["Check constraints: clear point above normal, delay much less than time available"]
    G --> H{"Constraints satisfied?"}
    H -- No --> C
    H -- Yes --> I["Document in master alarm database"]
    I --> J["Approve through management of change"]
    J --> K["Implement and functionally test"]
    K --> L["Monitor alarm KPIs after commissioning"]
    L --> M{"Chattering, stale, or repeating?"}
    M -- Yes --> D
    M -- No --> N["Periodic review"]
```

#### Using Historian Data

- Replay historical PV data against a proposed limit, deadband, and delay to count how many alarms would have occurred. This is sometimes called **offline simulation** or "what-if" analysis.
- Look for the **number of alarm activations per day**, the **duration of each alarm**, and the **fraction of activations shorter than the proposed on-delay** (those that would be eliminated).
- Verify that real abnormal events in the history would still have alarmed with acceptable lead time.

#### Estimating the Effect of an On-Delay

If events have a duration distribution, the proportion of activations removed by an on-delay $T_{on}$ is:

$$f_{removed} = \frac{N(d < T_{on})}{N_{total}}$$

where $N(d < T_{on})$ is the number of activations of duration $d$ shorter than $T_{on}$, and $N_{total}$ is the total number of activations.

**Example:** Over a month, a flow alarm has 120 activations. Of these, 84 last less than 10 s. For $T_{on} = 10$ s:

$$f_{removed} = \frac{84}{120} = 0.70 = 70\%$$

The alarm count drops from 120 to 36 per month.

#### Functional Testing

- Force the PV across the limit using simulation or a calibrated source, and verify that the alarm activates after the on-delay and not before.
- Reduce the PV to inside the deadband and verify that the alarm holds.
- Reduce the PV below the clear threshold and verify that the alarm clears only after the off-delay.
- Apply a short pulse shorter than the on-delay and verify that no alarm occurs.
- Simulate bad-quality input and verify the instrument-fault alarm is raised and process alarms are gated.
- Record results in the commissioning or validation documentation.

### Performance Monitoring

Limits, deadbands, and delays are validated by their effect on alarm statistics.

| Indicator | Meaning | Typical action |
| --- | --- | --- |
| Alarm count per tag per day | Frequent alarms are candidates for tuning | Review limit, deadband, delay |
| Chattering count | Alarms repeating rapidly | Add or widen deadband, add delay |
| Repeating alarm count | Alarms occurring many times over a period | Review limit relative to normal operating range |
| Stale alarm duration | Alarms active for long periods | Verify the limit and the operator response, consider reclassification |
| Average alarm rate | Overall load on the operator | Compare to site benchmarks |
| Alarm floods | Periods with rate above threshold | Review grouping and suppression |

Average alarm rate over a period of $T_{min}$ minutes, expressed per 10-minute interval:

$$R_{10} = \frac{N_{alarms}}{T_{min}/10}$$

Commonly used benchmarks (such as in EEMUA 191) regard roughly one alarm per 10 minutes as very likely acceptable and roughly two per 10 minutes as manageable. These are guidelines rather than compliance thresholds.

A simple frequency analysis ranks alarms by count and checks how many tags account for most activations. A common observation is that a small percentage of alarms, often cited as the top 10 to 20 tags, generate the majority of the load [Inference, site-dependent]. Tuning these first gives the largest improvement.

### Common Pitfalls

- **Using default limits from the vendor or from the initial project design** without rationalization.
- **Setting the limit inside the normal operating range**, which guarantees frequent alarms.
- **Deadband larger than the distance to normal operation**, so the alarm never clears.
- **No deadband on noisy signals**, leading to chattering.
- **Delay used as a substitute for fixing the limit.**
- **Long on-delays on fast processes**, which consume the time available to respond.
- **Same delay value applied globally** without regard for the process dynamics of each signal.
- **Alarm limits identical to trip setpoints**, so the operator gets no warning before automatic action.
- **Process alarms active on bad-quality signals**, producing false process alarms when a transmitter fails.
- **Operator-editable limits** that are not under change control.
- **Delays implemented in multiple layers** (field transmitter damping, PLC filter, PLC timer, HMI) with no record of the cumulative effect.
- **Deviation alarms without suppression during setpoint changes**, causing alarms every time the setpoint is moved.
- **Inconsistent values between controller and HMI**, where limits maintained in two places diverge.
- **Inconsistent task scan time** for alarm logic, which makes time-based parameters unpredictable.

### Management of Change

- Limits, deadbands, and delays are alarm configuration data and are subject to the site's management of change process.
- Changes should be recorded in the master alarm database with the reason, the approver, and the date.
- Changes to alarms with safety, environmental, or quality class normally require additional review and approval.
- Runtime changes by operators should be prevented. If engineers can modify values online, an audit trail of who changed what and when is expected.
- After a change, functional verification should be repeated for the modified behavior.

### Platform Notes

Behavior and ranges differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (ALMD / ALMA)**: analog alarm instructions provide limits for HiHi, Hi, Lo, LoLo, deadband, and an on-delay for the alarm condition. Exact member names and the behavior of deadband and delay are version-dependent [Unverified], so consult the instruction reference.
- **Siemens (TIA Portal / WinCC)**: limit monitoring is available on HMI tags, with hysteresis options on analog alarms, and delays are often implemented in controller logic. Capabilities differ between WinCC variants.
- **CODESYS-based controllers**: the Alarm Manager supports analog alarm configuration, and logic-based implementations using standard timers are common. Features depend on the runtime and licensing.
- **Field instrument settings**: many smart transmitters provide damping and their own alarm points. Using transmitter damping in addition to PLC filtering compounds the lag, so only one filtering location should normally be chosen and documented.
- **General rule**: where the platform's native analog alarm object supports limits, deadband, and delay, prefer it over custom logic, and maintain a single authoritative source for these parameters.

**Key Points**

- A **limit** defines when an alarm activates. It must sit outside normal operation and leave enough time for the operator to respond.
- A **deadband** adds hysteresis so the alarm clears only after the PV recovers past the limit by a set margin. It prevents chattering.
- An **on-delay** filters short transients before activation. An **off-delay** prevents premature clearing and rapid re-triggering.
- Constraints to check: the clear point must be above normal operation, the HH clear point must stay above the H limit, and the on-delay must be much shorter than the time available.
- Starting values for deadband (about 1% to 5% of span) and delays (seconds to tens of seconds, depending on signal type) are rules of thumb, not requirements.
- Use filtering, suppression by design, and bad-quality gating alongside the basic parameters, and never use a delay to hide a poorly chosen limit.
- Keep a single authoritative record of limits, deadbands, and delays in a controlled master alarm database.
- Validate with historian replay, functional tests, and post-commissioning alarm statistics.

**Conclusion**

Alarm limits, deadbands, and delays are the practical levers that convert a raw process signal into a meaningful alarm. Limits must reflect consequence and response time, deadbands must reflect signal noise and process behavior, and delays must filter transients without consuming the operator's response window. When these parameters are chosen through rationalization, implemented consistently in PLC logic, verified through testing, and monitored through alarm statistics, the alarm system produces fewer nuisance alarms and presents the operator with events that genuinely need action.

**Related Topics**

- Alarm philosophy and rationalization methodology
- Alarm priority and classification
- Chattering, repeating, and stale alarm remediation
- Signal filtering and noise analysis for alarm inputs
- State-based and conditional alarming
- Suppression by design and alarm shelving
- Alarm flood detection and mitigation
- Rate-of-change and deviation alarm design
- Instrument fault and bad-quality alarm handling
- Alarm performance metrics and KPI reporting
- Historian-based alarm analysis and what-if simulation
- Management of change for alarm configuration