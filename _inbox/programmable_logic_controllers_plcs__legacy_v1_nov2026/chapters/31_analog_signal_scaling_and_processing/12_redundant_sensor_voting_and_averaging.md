## Redundant Sensor Voting and Averaging

### Overview

**Redundant sensor voting and averaging** means measuring the same process variable with two or more independent sensors and combining their readings into one trusted value. The combination logic is called a **selector** or **voter**. It can average the channels, pick the median, pick the highest or lowest, or vote on whether each channel has crossed a trip limit.

Redundancy serves three different goals, and the right algorithm depends on which one matters most:

| Goal | Question Answered | Typical Technique |
| --- | --- | --- |
| **Availability** | Can the process keep running when one sensor fails? | Median select, voted average, automatic channel exclusion |
| **Safety** | Will the system act when a real hazard occurs, without tripping needlessly? | MooN voting on trip decisions (for example 2oo3) |
| **Accuracy** | Can random measurement noise be reduced? | Averaging, weighted averaging |

A PLC program that merely averages redundant inputs can be less reliable than one using a single sensor. A single failed channel that reads zero or full scale pulls the average away from the true value and the control loop follows it. Selection logic must therefore be designed together with fault detection, quality handling, and defined degradation behavior.

### Redundancy Architectures (MooN Notation)

A **MooN** arrangement (read "M out of N") needs at least $M$ of $N$ channels to agree before the function acts. **Hardware fault tolerance (HFT)** is the number of faults the arrangement can tolerate while still performing its function.

| Architecture | Channels | Acts When | HFT (Dangerous Faults) | Spurious Action Tendency | Typical Use |
| --- | --- | --- | --- | --- | --- |
| 1oo1 | 1 | The channel demands | 0 | Baseline | Non-critical monitoring |
| 1oo2 | 2 | Either channel demands | 1 | Higher than 1oo1 | Safety-biased protection |
| 2oo2 | 2 | Both channels demand | 0 | Lower than 1oo1 | Availability-biased, low hazard |
| 2oo3 | 3 | Any two channels demand | 1 | Low | Balanced safety and availability |
| 1oo2D | 2 plus diagnostics | Either demands; diagnostics downgrade the voting after a detected fault | 1 | Moderate | Common in safety PLC architectures |
| 2oo4 | 4 | Any two of four demand | 2 | Low | High-integrity or very high availability |

For **analog control** signals the same ideas apply, but the voter produces a continuous value instead of a trip decision. The equivalent of 2oo3 is the **median** (also called mid-value select, MVS): with three channels the middle value is chosen, so a single failure at either extreme is ignored.

### Selection Methods

Let $x_1, x_2, \dots, x_n$ be the redundant readings, already scaled to the same engineering units.

#### Arithmetic Mean

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$$

The mean gives the best noise reduction when all channels are healthy. It has no fault tolerance, because one bad channel shifts the output by $e/n$, where $e$ is that channel's error.

#### Median (Mid-Value Select)

For three channels:

$$\text{median}(a,b,c) = \max\big(\min(a,b),\ \min(\max(a,b),\ c)\big)$$

The median ignores a single arbitrarily large error. For $n$ channels, it tolerates up to $\lfloor (n-1)/2 \rfloor$ faulty channels, provided the faulty channels do not collude near the true value (for example, two failing together in the same direction with $n=3$ defeats it).

#### High Select and Low Select

$$x_{out} = \max_i x_i \qquad \text{or} \qquad x_{out} = \min_i x_i$$

These are conservative choices. A high select on a temperature or pressure measurement is biased toward alarming early, and a low select on a level used for a pump-protection permissive is biased toward protecting the pump. They are not fault-tolerant, because a single channel failing in the selected direction becomes the output.

#### Weighted Average

$$\bar{x}_w = \frac{\sum_i w_i x_i}{\sum_i w_i}$$

Weights typically reflect confidence, for example the inverse variance (inverse square of the uncertainty):

$$w_i = \frac{1}{u_i^2}, \qquad u_{\bar{x}_w} = \frac{1}{\sqrt{\sum_i 1/u_i^2}}$$

**Example:** Three transmitters read 100.2, 100.4, and 99.0 with uncertainties $u = 0.5, 0.5, 1.0$. The weights are 4, 4, and 1.

$$\bar{x}_w = \frac{4(100.2) + 4(100.4) + 1(99.0)}{9} = \frac{901.4}{9} \approx 100.16$$



$$u_{\bar{x}_w} = \frac{1}{\sqrt{9}} \approx 0.33$$

#### Voted (Validated) Average

A robust combination that gets both noise reduction and fault tolerance:

1. Compute the median of the usable channels.
2. Reject any channel that deviates from the median by more than a deviation limit $D_{max}$.
3. Average the remaining channels.

This behaves like a mean when all sensors agree and like a median when one disagrees.

#### Trimmed Mean and Nearest-Pair Average

For four or more channels, a **trimmed mean** discards the highest and lowest readings and averages the rest. For $n=4$ this equals the average of the two middle values. A **nearest-pair** method averages the two channels that agree most closely and ignores the rest.

#### Comparison

| Method | Single-Fault Tolerance | Noise Reduction | Bias Direction | Typical Use |
| --- | --- | --- | --- | --- |
| Mean | None | Best | Follows the failed channel | Healthy sensors, monitoring only |
| Median (3 channels) | Yes | Moderate | None | Control signals |
| High / low select | None for faults in the selected direction | None | Intentional conservative bias | Protection biased by hazard direction |
| Weighted average | None | Good | Follows heavily weighted failed channel | Mixed-accuracy sensors |
| Voted average | Yes | Good | None | Control and measurement of high value |
| Trimmed mean (4+) | Yes | Moderate to good | None | Larger sensor arrays |
| 2-channel average | None (detects only) | Good | Half the failed error | Low-criticality duplicates |

**Example:** Three pressure transmitters read $A = 100.2$, $B = 100.4$, and $C = 112.0$ (C has drifted high). The deviation limit is 2.0.

**Output:**

| Method | Result | Comment |
| --- | --- | --- |
| Mean | 104.2 | Pulled up 3.8 by the drifted channel |
| Median | 100.4 | Unaffected |
| High select | 112.0 | Follows the failed channel |
| Low select | 100.2 | Unaffected, but biased low by design |
| Voted average ($D_{max}=2.0$) | 100.3 | C rejected; mean of A and B |

**Example:** A wire break makes channel C read 0 while the true value is 100 on all three. The mean outputs 66.7, whereas the median still outputs 100. This is the reason a plain average is a poor choice for a control signal when channel validity is not otherwise checked.

### Effect on Noise

For $n$ channels with independent noise of standard deviation $\sigma$, the mean has standard deviation:

$$\sigma_{\bar{x}} = \frac{\sigma}{\sqrt{n}}$$

If the channel noises are correlated with coefficient $\rho$ (for example from shared power supply noise or a shared process disturbance), the benefit shrinks:

$$\sigma_{\bar{x}}^2 = \frac{\sigma^2}{n}\big[1 + (n-1)\rho\big]$$

Averaging cannot remove noise common to every channel, and it cannot remove a common systematic error such as a shared calibration offset.

The median is less efficient than the mean for Gaussian noise. For three independent Gaussian channels its variance is approximately $0.45\sigma^2$, compared with $0.33\sigma^2$ for the mean [Inference: figure quoted from standard order-statistics results for normal samples and should be treated as approximate]. In practice the loss is small, and a median output is often followed by a light filter.

**Example:** Three sensors each have $\sigma = 0.5$ units. The mean gives $0.5/\sqrt{3} \approx 0.29$. The median gives roughly $0.5 \cdot \sqrt{0.45} \approx 0.34$.

A median output can also show small steps when the middle channel changes identity, because the sensors have slightly different offsets. Applying the same light first-order filter to the selected output (or to each channel before selection) smooths this.

(svg_diagram) The figure shows three redundant readings in which channel C drifts upward, and the resulting mean and median outputs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" font-family="sans-serif">
<title>Mean vs Median with a Drifting Sensor (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Mean vs Median with a Drifting Sensor (svg_diagram)</text>
<line x1="80" y1="310" x2="640" y2="310" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="310" x2="80" y2="50" stroke="currentColor" stroke-width="2" />
<text x="360" y="345" text-anchor="middle" font-size="12" fill="currentColor">Time</text>
<text x="60" y="55" text-anchor="end" font-size="12" fill="currentColor">Value</text>
<polyline points="80,182 160,178 240,184 320,180 400,183 480,179 560,182 640,180" fill="none" stroke="#5cb85c" stroke-width="2" />
<polyline points="80,172 160,176 240,170 320,174 400,171 480,175 560,172 640,174" fill="none" stroke="#2a6fb5" stroke-width="2" />
<polyline points="80,177 160,175 240,178 320,176 400,150 480,124 560,98 640,80" fill="none" stroke="#d9534f" stroke-width="2" />
<polyline points="80,177 160,176 240,178 320,176 400,171 480,175 560,172 640,174" fill="none" stroke="currentColor" stroke-width="4" />
<polyline points="80,177 160,176.3 240,177.3 320,176.7 400,168 480,159.3 560,150.7 640,144.7" fill="none" stroke="#f0ad4e" stroke-width="3" stroke-dasharray="8 5" />
<line x1="320" y1="60" x2="320" y2="310" stroke="currentColor" stroke-dasharray="3 4" stroke-opacity="0.5" />
<text x="326" y="72" font-size="11" fill="currentColor">Sensor C begins to drift</text>
<text x="645" y="84" font-size="11" fill="#d9534f">C</text>
<text x="645" y="148" font-size="11" fill="#f0ad4e">Mean</text>
<text x="645" y="178" font-size="11" fill="currentColor">Median</text>
<rect x="100" y="262" width="12" height="3" fill="#5cb85c" /><text x="118" y="267" font-size="11" fill="currentColor">Sensor A</text>
<rect x="190" y="262" width="12" height="3" fill="#2a6fb5" /><text x="208" y="267" font-size="11" fill="currentColor">Sensor B</text>
<rect x="280" y="262" width="12" height="3" fill="#d9534f" /><text x="298" y="267" font-size="11" fill="currentColor">Sensor C (drifting)</text>
<rect x="420" y="261" width="12" height="5" fill="currentColor" /><text x="438" y="267" font-size="11" fill="currentColor">Median output</text>
<rect x="520" y="262" width="12" height="3" fill="#f0ad4e" /><text x="538" y="267" font-size="11" fill="currentColor">Mean output</text>
<text x="360" y="295" text-anchor="middle" font-size="11" fill="currentColor">The median stays with the two healthy sensors, while the mean follows the drift.</text>
</svg>

### Signal Preconditioning

Voting is only meaningful when the channels are comparable. Before selection:

| Step | Purpose | Notes |
| --- | --- | --- |
| Common engineering units | Compare like with like | Convert each channel from its raw counts using its own transmitter range. Ranges may differ between channels |
| Per-channel validity | Exclude faulty inputs before they enter the vote | Use wire-break, range, module, and communication diagnostics |
| Identical filtering | Prevent artificial disagreement | Apply the same filter type and time constant to every channel |
| Simultaneous sampling | Avoid skew-induced deviation on fast processes | Read all channels in the same periodic task |
| Offset or bias trim (optional) | Remove known fixed differences between installations | Document it, because it hides drift if abused |
| Process-position compensation | Account for real physical differences | Examples: hydrostatic head between pressure taps at different elevations, thermowell lag |

**Signal quality refresher:** A signal quality flag (commonly Good, Uncertain, or Bad) is metadata that states whether an analog value can be trusted. The voter should treat a channel with Bad quality as absent, not as a numeric reading.

### Deviation Monitoring and Fault Isolation

A **deviation check** compares channels with each other (or with the selected output) and flags those that disagree by more than an allowed amount $D_{max}$.

The limit must exceed the combined measurement uncertainty of the instruments being compared. For two independent instruments with uncertainties $u_A$ and $u_B$ and a coverage factor $k$ chosen by the engineer:

$$D_{max} > k\sqrt{u_A^2 + u_B^2}$$

**Example:** Three 0–100 bar transmitters each specified at ±0.5 bar. With $k=2$ the pairwise limit is $2\sqrt{0.5^2 + 0.5^2} \approx 1.41$ bar. A limit of about 2 bar leaves room for installation effects and ambient drift.

A **hysteresis** on the deviation flag and an **on-delay** on the exclusion decision prevent chatter, so a channel hovering around $D_{max}$ does not repeatedly enter and leave the vote.

#### Fault Isolation with Three Channels

With three channels the pairwise deviations $d_{AB}$, $d_{BC}$, and $d_{AC}$ identify the outlier. Let "large" mean greater than $D_{max}$.

| $d_{AB}$ | $d_{BC}$ | $d_{AC}$ | Conclusion |
| --- | --- | --- | --- |
| small | small | small | All healthy |
| large | small | large | A is the outlier |
| large | large | small | B is the outlier |
| small | large | large | C is the outlier |
| large | large | large | Two or more disagree; identity cannot be established, so degrade conservatively |

Comparing each channel with the median gives the same result with less logic.

#### Fault Isolation with Two Channels

Two channels can detect disagreement but cannot say which one is wrong. Options:

| Approach | Description | Trade-off |
| --- | --- | --- |
| Average and alarm | Output the mean, raise a deviation alarm, set quality Uncertain | Output is wrong by half the error until resolved |
| Conservative select | Output the high or low value depending on the hazard direction | Safe bias, but may cause spurious action |
| Use diagnostics | Prefer the channel with healthy diagnostics (HART status, range, rate checks, frozen-signal check) | Needs reliable per-channel diagnostics |
| Use a model or related signal | Cross-check against a related measurement (for example flow versus valve position) | Needs a good model |
| Hold and request operator decision | Freeze the output, require the operator to select a channel | Introduces an operator dependency; time-limit the hold |

#### Plausibility Checks Per Channel

A channel that agrees with its neighbors is not necessarily healthy. If all channels drift together, share a failure, or read a frozen value, comparisons pass. Per-channel checks (rate of change, frozen signal, range) provide independent evidence and should run in addition to the deviation check.

### Degradation Logic

As channels are lost, the algorithm and the reported quality should change in a defined way.

| Usable Channels | Selector Behavior | Reported Quality | Reaction |
| --- | --- | --- | --- |
| 3 (all agree) | Voted average or median | Good | Normal |
| 3 (one outlier) | Outlier excluded; average of the other two | Good, degraded flag | Deviation alarm; maintenance request |
| 2 (agree) | Average | Good, degraded flag | Instrument-fault alarm |
| 2 (disagree) | Conservative select or average, per design | Uncertain | Alarm; operator attention |
| 1 | Use the single channel | Uncertain | High-priority alarm; consider controller to manual |
| 0 | Hold last good value for a limited time, then fail-safe | Bad | Fail-safe action per design |

The policy for each row should come from the process hazard analysis and the site alarm philosophy, not from a default.

```mermaid
flowchart TD
    A["Read channels A, B, C in the same task"] --> B["Scale to common engineering units"]
    B --> C["Evaluate per-channel validity: quality, range, rate, frozen"]
    C --> D["Remove invalid and latched-out channels"]
    D --> E{"How many usable channels?"}
    E -->|"3"| F["Compute median"]
    F --> G["Flag channels deviating from median by more than Dmax"]
    G --> H["Average the inliers"]
    E -->|"2"| I{"Within Dmax of each other?"}
    I -->|"Yes"| J["Average the two"]
    I -->|"No"| K["Apply two-channel policy: average, high select, or low select"]
    E -->|"1"| L["Use single channel, quality Uncertain"]
    E -->|"0"| M["Hold last good value, quality Bad, fail-safe timer"]
    H --> N["Slew-limit on selection change"]
    J --> N
    K --> N
    L --> N
    M --> N
    N --> O["Output value, quality, degraded flag, deviation flags"]
```

### Channel State Lifecycle

Each channel should follow an explicit lifecycle so exclusions are deliberate, logged, and reversible only under control.

```mermaid
stateDiagram-v2
    [*] --> InService
    InService --> Suspect: Deviation above Dmax or quality not Good
    Suspect --> InService: Condition clears within qualification time
    Suspect --> ExcludedLatched: Condition persists beyond on-delay
    ExcludedLatched --> Recovering: Operator reset and channel valid
    Recovering --> InService: Channel within Dmax of the output
    Recovering --> ExcludedLatched: Channel still deviating
    InService --> Maintenance: Maintenance bypass requested
    Maintenance --> InService: Bypass removed after verification
```

Reasons for latching an exclusion until reset:

- A failing sensor often returns to the normal band intermittently. Automatic re-inclusion causes the output to jump repeatedly.
- The operator or maintenance staff should know that redundancy has been lost, because a second failure leaves no protection.
- Returning a channel to service should be a verified action, with a record of who did it and when.

### Bumpless Output Transitions

When a channel enters or leaves the vote, the selected value can step by the difference between channels. A step on a controller process variable looks like a disturbance, and a step on a derived value can trip an alarm or interlock.

**Bumpless transfer refresher:** Bumpless transfer is a switching technique that prevents a sudden change in a controller input or output when the signal source or operating mode changes.

Common remedies:

| Technique | Description | Caution |
| --- | --- | --- |
| Output slew limiting | When the selection changes, ramp the output toward the new target at a limited rate | The ramp rate should exceed the real process rate, or the output will lag |
| Temporary filter | Apply a longer filter time constant for a short period after the change | Adds lag during the interval |
| Offset tracking | Compute the difference at the switch instant and decay it to zero | More complex, but smooth |
| Controller freeze | Hold the PID output while the transition completes | Brief loss of control action |

Applying a slew limit only during transitions avoids adding lag to normal operation.

### Common-Cause Failures

Redundancy protects against independent random failures. A **common-cause failure (CCF)** disables several channels at once, so voting cannot help.

Typical common causes:

- A shared impulse line that plugs or freezes
- A shared power supply or loop supply fault
- The same sensor model with the same design flaw or the same calibration error
- A shared environmental stress, such as heat, vibration, or EMI
- A single maintenance error, such as miscalibrating all three transmitters in one session
- Common software or configuration (the same wrong scaling applied to every channel)

Mitigation measures include separate process taps and impulse lines, separate power and I/O modules, staggered calibration times, diverse measurement principles or manufacturers, and independent review of configuration.

In reliability calculations the **beta factor** $\beta$ represents the fraction of a channel's dangerous failure rate that is common to the redundant group:

$$\lambda_{CCF} = \beta\,\lambda_{DU}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate.

### Analog Selection Versus Trip Voting

Two distinct approaches appear in practice, and they should not be confused.

| Aspect | Analog Selection (Voted Value) | Trip Voting (Voted Decision) |
| --- | --- | --- |
| Voted quantity | The measured value | The discrete trip decision of each channel |
| Output | A continuous value used by control, display, and alarms | A single trip or no-trip bit |
| Typical algorithm | Median, voted average | MooN counting (for example 2oo3) |
| Typical use | Basic process control, alarming, totalizing | Protection and safety functions |
| Effect of a failed channel | Excluded, with degradation | Treated as a trip vote or a non-trip vote, per design |
| Safety certification | Not normally required | Required when the function is a safety function |

In a trip-voting arrangement each channel is compared with its own trip setpoint, and the discrete results are voted. This avoids the situation where one wildly erroneous reading alters a combined analog value close to the setpoint.

**Example:** HH trip at 230 °C with a 2oo3 vote. Readings are 231, 228, and 232 °C. Channels A and C exceed the setpoint, so two of three vote to trip and the function acts. If channel B had failed low it would not change the result, and if channel A had failed high alone, there would be only one vote and no trip.

**Failed-channel vote policy:**

| Policy | Effect on 2oo3 | Bias |
| --- | --- | --- |
| Failed channel votes "trip" | Degrades to 1oo2 on the remaining healthy channels | Safety-biased; more spurious trips |
| Failed channel votes "no trip" | Degrades to 2oo2 on the remaining healthy channels | Availability-biased; less protection |
| Failed channel excluded; vote reduces to 1oo2 | Trip if either remaining channel demands | Same as the first policy when 2oo3 reduces to 1oo2 |

Which policy applies is determined in the safety requirements specification.

### Safety and Reliability Considerations

Redundant voting arrangements used for **safety instrumented functions** are governed by IEC 61508 and IEC 61511. Key points:

- The voting architecture contributes to the achieved safety integrity level through HFT, diagnostic coverage, and the probability of failure on demand (PFD).
- The voter itself (the logic solver) must be suitable for the target integrity level, typically a certified safety PLC with certified function blocks.
- Bypass, override, and maintenance procedures are controlled, time-limited, and logged.
- The proof-test interval and the repair time assumptions must match actual practice.

Simplified average-PFD approximations for low-demand mode, ignoring diagnostics, repair time, and common cause, are:

$$PFD_{avg,\,1oo1} \approx \frac{\lambda_{DU}\,T_1}{2}$$



$$PFD_{avg,\,1oo2} \approx \frac{(\lambda_{DU}\,T_1)^2}{3}$$



$$PFD_{avg,\,2oo3} \approx (\lambda_{DU}\,T_1)^2$$

where $T_1$ is the proof-test interval. Common cause adds approximately $\beta\lambda_{DU}T_1/2$ to the redundant arrangements.

**Example:** $\lambda_{DU} = 2\times10^{-6}$ per hour and $T_1 = 8760$ h (one year), so $\lambda_{DU}T_1 = 0.01752$. These values are illustrative.

| Architecture | Simplified PFD (no CCF) | With CCF ($\beta = 5\%$) |
| --- | --- | --- |
| 1oo1 | $8.8\times10^{-3}$ | Not applicable |
| 1oo2 | $1.0\times10^{-4}$ | $\approx 5.4\times10^{-4}$ |
| 2oo3 | $3.1\times10^{-4}$ | $\approx 7.5\times10^{-4}$ |

The common-cause term dominates the redundant results. This is the reason that separation, diversity, and a realistic $\beta$ matter as much as the voting arrangement. The formulas above are simplified teaching approximations, and real verification must follow the full equations and data in IEC 61508-6 and the manufacturer's safety manual.

### Implementation in Structured Text

IEC 61131-3 does not specify a standard redundant-sensor block. Some vendors provide selection or median blocks in their libraries, and safety libraries often include certified 2oo3 analog blocks. For example, some Rockwell Logix FBD instruction sets offer an enhanced select instruction with high, low, median, and average modes, and some Siemens safety libraries provide a 2oo3 analog input block. Exact names and behavior vary by platform and version, so verify them in the vendor documentation. The portable implementations below illustrate the logic.

**Example: Median of three**

```iecst
FUNCTION F_Median3 : REAL
VAR_INPUT
    rA : REAL;
    rB : REAL;
    rC : REAL;
END_VAR

F_Median3 := MAX(MIN(rA, rB), MIN(MAX(rA, rB), rC));
END_FUNCTION
```

**Example: Three-channel voted-average selector with quality handling, latching, degradation, and bumpless transitions**

```iecst
FUNCTION_BLOCK FB_Sensor3Select
VAR_INPUT
    rA, rB, rC                : REAL;       // Values in common engineering units
    bValidA, bValidB, bValidC : BOOL;       // Per-channel validity (quality Good)
    rDevMax    : REAL := 2.0;               // Max deviation from median (EU)
    rDevHyst   : REAL := 0.5;               // Hysteresis; must be smaller than rDevMax
    tDevDelay  : TIME := T#10S;             // Persistence before latching exclusion
    iPolicy2   : INT  := 0;                 // Two-channel disagreement: 0=average, 1=high, 2=low
    rSlew      : REAL := 5.0;               // Transition ramp limit (EU per second)
    rDt_s      : REAL := 0.1;               // Execution period in seconds
    bReset     : BOOL;                      // Rising edge re-includes recovered channels
END_VAR
VAR_OUTPUT
    rOut          : REAL;
    iQuality      : INT;                    // 2 = Good, 1 = Uncertain, 0 = Bad
    iChannelsUsed : INT;
    bDegraded     : BOOL;
    bDeviation    : BOOL;
    bLatchedA, bLatchedB, bLatchedC : BOOL;
END_VAR
VAR
    bUseA, bUseB, bUseC : BOOL;             // Usable (valid and not latched out)
    bInA,  bInB,  bInC  : BOOL;             // Contributing to the output
    bOutA, bOutB, bOutC : BOOL;             // Outlier state (retained for hysteresis)
    tonA, tonB, tonC    : TON;
    bDisagree           : BOOL;             // Two-channel disagreement (retained)
    rMed, rTarget, rSum, rLastGood, rStep, r1, r2 : REAL;
    iN, iCnt, iMask, iMaskPrev : INT;
    bInit, bRamp, bResetPrev   : BOOL;
END_VAR

// ---- 1. Controlled re-inclusion on reset edge ----
IF bReset AND NOT bResetPrev THEN
    IF bValidA AND (ABS(rA - rOut) <= rDevMax) THEN bLatchedA := FALSE; END_IF;
    IF bValidB AND (ABS(rB - rOut) <= rDevMax) THEN bLatchedB := FALSE; END_IF;
    IF bValidC AND (ABS(rC - rOut) <= rDevMax) THEN bLatchedC := FALSE; END_IF;
END_IF;
bResetPrev := bReset;

// ---- 2. Usable channels ----
bUseA := bValidA AND NOT bLatchedA;
bUseB := bValidB AND NOT bLatchedB;
bUseC := bValidC AND NOT bLatchedC;
iN := BOOL_TO_INT(bUseA) + BOOL_TO_INT(bUseB) + BOOL_TO_INT(bUseC);

bInA := bUseA;  bInB := bUseB;  bInC := bUseC;
bDeviation := FALSE;
rTarget := rLastGood;
iCnt := 0;

// ---- 3. Selection by number of usable channels ----
CASE iN OF
    3:
        bDisagree := FALSE;
        rMed := F_Median3(rA, rB, rC);

        IF ABS(rA - rMed) > rDevMax THEN bOutA := TRUE;
        ELSIF ABS(rA - rMed) < (rDevMax - rDevHyst) THEN bOutA := FALSE; END_IF;
        IF ABS(rB - rMed) > rDevMax THEN bOutB := TRUE;
        ELSIF ABS(rB - rMed) < (rDevMax - rDevHyst) THEN bOutB := FALSE; END_IF;
        IF ABS(rC - rMed) > rDevMax THEN bOutC := TRUE;
        ELSIF ABS(rC - rMed) < (rDevMax - rDevHyst) THEN bOutC := FALSE; END_IF;

        bInA := NOT bOutA;  bInB := NOT bOutB;  bInC := NOT bOutC;

        rSum := 0.0;
        IF bInA THEN rSum := rSum + rA; iCnt := iCnt + 1; END_IF;
        IF bInB THEN rSum := rSum + rB; iCnt := iCnt + 1; END_IF;
        IF bInC THEN rSum := rSum + rC; iCnt := iCnt + 1; END_IF;

        IF iCnt > 0 THEN
            rTarget := rSum / INT_TO_REAL(iCnt);
        ELSE
            rTarget := rMed;        // Defensive fallback (misconfigured hysteresis)
            iCnt := 1;
        END_IF;
        bDeviation := bOutA OR bOutB OR bOutC;

    2:
        bOutA := FALSE;  bOutB := FALSE;  bOutC := FALSE;
        IF bUseA AND bUseB THEN
            r1 := rA;  r2 := rB;
        ELSIF bUseA AND bUseC THEN
            r1 := rA;  r2 := rC;
        ELSE
            r1 := rB;  r2 := rC;
        END_IF;

        IF ABS(r1 - r2) > rDevMax THEN bDisagree := TRUE;
        ELSIF ABS(r1 - r2) < (rDevMax - rDevHyst) THEN bDisagree := FALSE; END_IF;

        iCnt := 2;
        IF bDisagree THEN
            bDeviation := TRUE;
            CASE iPolicy2 OF
                1: rTarget := MAX(r1, r2);
                2: rTarget := MIN(r1, r2);
            ELSE
                rTarget := (r1 + r2) * 0.5;
            END_CASE;
        ELSE
            rTarget := (r1 + r2) * 0.5;
        END_IF;

    1:
        bOutA := FALSE;  bOutB := FALSE;  bOutC := FALSE;
        bDisagree := FALSE;
        IF bUseA THEN rTarget := rA;
        ELSIF bUseB THEN rTarget := rB;
        ELSE rTarget := rC; END_IF;
        iCnt := 1;

ELSE
    bOutA := FALSE;  bOutB := FALSE;  bOutC := FALSE;
    bDisagree := FALSE;
    iCnt := 0;
END_CASE;

// ---- 4. Persistent outliers become latched exclusions ----
tonA(IN := bOutA, PT := tDevDelay);
tonB(IN := bOutB, PT := tDevDelay);
tonC(IN := bOutC, PT := tDevDelay);
IF tonA.Q THEN bLatchedA := TRUE; END_IF;
IF tonB.Q THEN bLatchedB := TRUE; END_IF;
IF tonC.Q THEN bLatchedC := TRUE; END_IF;

// ---- 5. Quality and status ----
iChannelsUsed := iCnt;
bDegraded := (iN < 3) OR bDeviation;
IF iN = 0 THEN
    iQuality := 0;
ELSIF (iCnt >= 2) AND NOT bDisagree THEN
    iQuality := 2;
ELSE
    iQuality := 1;
END_IF;
IF iQuality > 0 THEN
    rLastGood := rTarget;
END_IF;

// ---- 6. Bumpless output: ramp only when the contributing set changes ----
iMask := BOOL_TO_INT(bInA) + 2 * BOOL_TO_INT(bInB) + 4 * BOOL_TO_INT(bInC)
         + 8 * BOOL_TO_INT(bDisagree);
IF NOT bInit THEN
    rOut := rTarget;
    iMaskPrev := iMask;
    bInit := TRUE;
END_IF;
IF iMask <> iMaskPrev THEN
    bRamp := TRUE;
END_IF;
iMaskPrev := iMask;

IF bRamp THEN
    rStep := rSlew * rDt_s;
    IF (rTarget - rOut) > rStep THEN
        rOut := rOut + rStep;
    ELSIF (rOut - rTarget) > rStep THEN
        rOut := rOut - rStep;
    ELSE
        rOut := rTarget;
        bRamp := FALSE;
    END_IF;
ELSE
    rOut := rTarget;
END_IF;
```

Notes on the implementation:

- It relies on function block variables keeping their values between executions (for the outlier flags, latches, timers, and ramp state). This is standard IEC 61131-3 behavior, but retention across STOP/RUN transitions and downloads depends on the platform.
- `rDevHyst` must be smaller than `rDevMax`, and `rDevMax` must exceed the combined instrument uncertainty. A production version should add a configuration check that raises an error flag otherwise.
- The latched exclusion needs the reset edge and an in-band value before a channel can return. The comparison against `rOut` is simple; some designs compare against the median of the other two channels instead.
- The block ramps only after the contributing set changes. During a ramp, genuine process movement is limited by `rSlew`, so set it above the maximum credible process rate.
- Timer calling conventions and bitwise or conversion functions (such as `BOOL_TO_INT`) differ slightly between runtimes. Verify them for your target.
- This is a general-purpose control block, not a safety function.

**Example: Instantiation in a 100 ms periodic task**

```iecst
fbPT101(
    rA := rPT101A_bar,    bValidA := stPT101A.bValid,
    rB := rPT101B_bar,    bValidB := stPT101B.bValid,
    rC := rPT101C_bar,    bValidC := stPT101C.bValid,
    rDevMax   := 2.0,
    rDevHyst  := 0.5,
    tDevDelay := T#10S,
    iPolicy2  := 1,        // High select if two channels disagree
    rSlew     := 5.0,
    rDt_s     := 0.1,
    bReset    := bOperatorReset
);

rPT101_bar     := fbPT101.rOut;
bPT101_Good    := (fbPT101.iQuality = 2);
bPT101_Degrade := fbPT101.bDegraded;
```

**Output:** Scenario with $A = 100.2$, $B = 100.4$, $C = 112.0$, and $D_{max} = 2.0$:

| Item | Result |
| --- | --- |
| Median | 100.4 |
| Deviation of C from the median | 11.6 (greater than 2.0), so C is flagged as an outlier |
| Output | 100.3 (average of A and B) |
| Quality | Good (two agreeing channels) |
| `bDeviation` and `bDegraded` | TRUE |
| After 10 s of persistence | `bLatchedC` becomes TRUE; the channel stays excluded until reset |

**Example: Per-channel trip vote with hysteresis**

```iecst
FUNCTION_BLOCK FB_TripChannel
VAR_INPUT
    rPV         : REAL;
    bValid      : BOOL;
    rTripSP     : REAL;
    rTripHyst   : REAL;
    bTripOnHigh : BOOL := TRUE;
    bBadAsTrip  : BOOL := TRUE;     // Failed channel counts as a trip vote
END_VAR
VAR_OUTPUT
    bVote : BOOL;
END_VAR

IF NOT bValid THEN
    bVote := bBadAsTrip;
ELSIF bTripOnHigh THEN
    IF rPV >= rTripSP THEN
        bVote := TRUE;
    ELSIF rPV < (rTripSP - rTripHyst) THEN
        bVote := FALSE;
    END_IF;
ELSE
    IF rPV <= rTripSP THEN
        bVote := TRUE;
    ELSIF rPV > (rTripSP + rTripHyst) THEN
        bVote := FALSE;
    END_IF;
END_IF;
```

**Example: Generic MooN vote of three trip channels with latch**

```iecst
FUNCTION_BLOCK FB_TripVote3
VAR_INPUT
    rA, rB, rC                : REAL;
    bValidA, bValidB, bValidC : BOOL;
    rTripSP    : REAL;
    rTripHyst  : REAL;
    iM         : INT := 2;          // Votes required (M of 3)
    bReset     : BOOL;
END_VAR
VAR_OUTPUT
    bTrip      : BOOL;              // Latched trip request
    iVotes     : INT;
END_VAR
VAR
    fbA, fbB, fbC : FB_TripChannel;
    bResetPrev    : BOOL;
END_VAR

fbA(rPV := rA, bValid := bValidA, rTripSP := rTripSP, rTripHyst := rTripHyst);
fbB(rPV := rB, bValid := bValidB, rTripSP := rTripSP, rTripHyst := rTripHyst);
fbC(rPV := rC, bValid := bValidC, rTripSP := rTripSP, rTripHyst := rTripHyst);

iVotes := BOOL_TO_INT(fbA.bVote) + BOOL_TO_INT(fbB.bVote) + BOOL_TO_INT(fbC.bVote);

IF iVotes >= iM THEN
    bTrip := TRUE;
END_IF;

// Reset only on a rising edge and only when no channel is voting trip
IF bReset AND NOT bResetPrev AND (iVotes = 0) THEN
    bTrip := FALSE;
END_IF;
bResetPrev := bReset;
```

This illustrates the logic only. An actual safety function must be implemented in a certified safety controller with certified blocks and follow the safety requirements specification.

**Example: Weighted average of valid channels**

```iecst
rNum := 0.0;  rDen := 0.0;
IF bValidA THEN rNum := rNum + rWA * rA;  rDen := rDen + rWA; END_IF;
IF bValidB THEN rNum := rNum + rWB * rB;  rDen := rDen + rWB; END_IF;
IF bValidC THEN rNum := rNum + rWC * rC;  rDen := rDen + rWC; END_IF;

IF rDen > 0.0 THEN
    rWeighted := rNum / rDen;
    iQualityW := 2;
ELSE
    iQualityW := 0;     // No valid channels; hold or fail-safe elsewhere
END_IF;
```

**Example: Equivalent logic in ladder or function block diagram**

| Function | Typical Instruction-Level Realization |
| --- | --- |
| Median of three | MIN and MAX blocks combined as $\max(\min(a,b),\min(\max(a,b),c))$, or a vendor median block |
| Deviation check | Subtract, absolute value, compare to $D_{max}$ |
| Exclusion latch | Set/reset coil or latch bit, with a rising-edge reset |
| Persistence timer | On-delay timer on the outlier bit |
| Averaging | Sum the inlier values with conditional adds, divide by the inlier count |
| Output ramp | Rate-limit or ramp block active when the selection changes |

### Alarms and Diagnostics

Redundant measurements create new diagnostic information that should be used:

| Condition | Typical Alarm |
| --- | --- |
| One channel excluded | Instrument-fault alarm (medium priority) with channel identity |
| Two-channel disagreement | Deviation alarm, quality Uncertain |
| Only one usable channel | High-priority alarm, since no redundancy remains |
| No usable channels | Highest instrument priority, fail-safe action |
| Channel returned to service | Event record |
| Voting reset or bypass | Event record with user and time |

Process alarms (high, low) should be evaluated on the selected value, not on each channel separately, to prevent three alarms for one condition. Alarm on the selected value only when its quality is acceptable, and raise a separate instrument-fault alarm for lost redundancy.

Useful diagnostic statistics are the cumulative deviation of each channel from the selected value, the number of exclusions per channel, and the time spent degraded. A channel that slowly drifts away from the other two is a candidate for recalibration before it ever exceeds $D_{max}$.

### HMI and Historian Considerations

- Show the selected value, the quality, and a degraded-redundancy indicator.
- Offer a detail view with each channel value, its validity, its deviation from the selected value, and its state (in service, suspect, excluded, bypassed).
- Show the active algorithm in use (for example, "median," "average of two," "single channel").
- Restrict the reset and bypass commands by access level, and log them.
- Archive each channel and the selected value, together with the quality and the channel-state bits, so incidents can be reconstructed.

### Testing and Commissioning

| Test | Method | Expected Result |
| --- | --- | --- |
| Scaling consistency | Inject the same process value into all channels | All channels read the same engineering value within tolerance |
| Normal selection | Inject slightly different values on each channel | Output equals the median or the voted average, as designed |
| Single-channel drift | Ramp one channel away from the others | Deviation flag, outlier excluded, no step in the output (slew-limited), exclusion latched after the delay |
| Wire break on one channel | Disconnect one loop | Channel invalid; selector degrades to two channels; instrument-fault alarm |
| Two-channel disagreement | Offset one of two remaining channels | Two-channel policy applied; quality Uncertain |
| Loss of two channels | Disconnect two loops | Single-channel operation, high-priority alarm |
| Loss of all channels | Disconnect all loops | Hold-last-good for the defined time, then fail-safe action |
| Hysteresis and on-delay | Oscillate a channel around $D_{max}$ | No chatter; exclusion only after the persistence time |
| Reset behavior | Press reset with the channel still out of band, then in band | Refused while out of band; accepted once within $D_{max}$ |
| Trip voting | Inject the trip condition on one, then two channels | No trip on one vote; trip on two votes (for 2oo3) |
| Failed-channel vote policy | Fail one channel during a trip test | Behavior matches the documented policy |
| Power cycle and STOP/RUN | Cycle power and change mode | Latched exclusions and initialization behave as designed |
| Bumpless behavior | Exclude a channel while the loop is in automatic | No bump on the controller process variable beyond the allowed limit |

Test with a loop calibrator or a simulator on every channel, and record the results with date and tester.

### Design Best Practices

1. Decide the purpose (availability, safety, accuracy) first, because it determines the algorithm.
2. Use a median or a voted average for control signals, and avoid a plain average unless channel validity is guaranteed by other means.
3. Convert all channels to the same engineering units, filter them identically, and sample them in the same task.
4. Size $D_{max}$ above the combined instrument uncertainty, and add hysteresis and an on-delay.
5. Check per-channel validity (range, rate, frozen-signal, communication) before the vote.
6. Define behavior for every count of usable channels (3, 2, 1, 0), and document it.
7. Latch exclusions and require a controlled reset, with a verification that the channel has recovered.
8. Prevent output steps when a channel enters or leaves the vote.
9. Reduce common-cause exposure with separate taps, supplies, modules, and staggered calibration, and use diversity where justified.
10. Keep protection functions separate from basic control, and implement them with certified hardware and logic.
11. Alarm on lost redundancy, because a degraded system has no margin for a second failure.
12. Test each failure combination at commissioning, and repeat on a periodic proof-test schedule.

### Common Pitfalls

| Pitfall | Consequence | Correction |
| --- | --- | --- |
| Plain average of channels with no validity check | A failed channel biases the control signal | Use a median or voted average with exclusion |
| Deviation limit tighter than instrument accuracy | False deviation alarms and unwarranted exclusions | Base $D_{max}$ on combined uncertainty |
| No hysteresis or on-delay on exclusion | Channels flicker in and out of the vote | Add hysteresis, a persistence time, and latching |
| Automatic re-inclusion of an intermittent channel | Repeated output jumps | Require a reset and an in-band check |
| Output step when a channel is excluded | Process disturbance or nuisance trip | Slew-limit or offset-track the transition |
| Different filters on different channels | Artificial deviation during transients | Apply identical filtering |
| Channels sampled in different tasks | Skew appears as deviation on fast signals | Read all channels in the same task |
| Treating redundancy as a cure for common cause | Shared failure defeats all channels | Separate taps, supplies, and calibration; use diversity |
| Unverified two-channel disagreement policy | Wrong or unsafe output when the channels differ | Define the policy from the hazard analysis |
| Voting on the analog value for a protection function | A single erroneous reading shifts the combined value near the setpoint | Compare each channel to the setpoint and vote the discrete results |
| Alarm on every channel and on the selected value | Alarm floods | Alarm on the selected value, and use one instrument-fault alarm for the lost redundancy |
| No alarm on degradation | A second failure occurs with no warning | Annunciate degraded redundancy |
| Same calibration done on all channels at once | Shared calibration error | Stagger calibration and use independent standards |
| Hold-last-good with no limit | Silent operation on stale data | Time-limit the hold and escalate to a fail-safe action |
| Bypass left in place | Protection permanently reduced | Time-limit, log, and annunciate bypasses |

Behavior of function blocks, timers, retention, and safety library features varies by platform, firmware version, and configuration. Verify details against the documentation for your controller.

**Key Points**

- Redundant sensors serve availability, safety, or accuracy, and the voting method should be chosen for the purpose.
- A plain average is the most accurate on healthy sensors but is not fault-tolerant. A median (mid-value select) tolerates one failed channel out of three, and a voted average combines the noise reduction of the mean with the robustness of the median.
- High select and low select intentionally bias the result toward the hazardous direction and do not tolerate a failure in the selected direction.
- Averaging $n$ independent channels reduces noise by $\sqrt{n}$, but correlated noise and common systematic errors are not reduced.
- The deviation limit must exceed the combined instrument uncertainty, and exclusion decisions need hysteresis, a persistence time, and latching.
- Two channels can detect disagreement but cannot identify the faulty one without extra diagnostics, a model, or a conservative policy.
- Define behavior for 3, 2, 1, and 0 usable channels, propagate quality, and alarm on the loss of redundancy.
- Make transitions bumpless with slew limiting or offset tracking.
- Common-cause failures can defeat voting, so use separation, diversity, and staggered maintenance.
- Protection functions vote on discrete trip decisions in certified safety hardware and logic under IEC 61508 and IEC 61511.

**Conclusion**

Redundant sensor voting and averaging turn several imperfect measurements into one value that is more accurate, more available, and safer to act on than any single instrument. The algorithm matters less than the surrounding design: a deviation limit based on real instrument uncertainty, validity checks before the vote, explicit behavior for every degradation state, latched and logged exclusions, bumpless transitions, and a clear separation between control selection and safety voting. Combined with attention to common-cause failures and thorough fault-injection testing, these practices give a selector that continues to behave predictably when sensors fail.

**Related Topics**

- Signal quality and validity flags
- Analog alarm and deviation limits
- Analog filtering and noise rejection
- Linear scaling and engineering unit conversion
- Safety instrumented functions, SIL verification, and proof testing
- Common-cause failure analysis and beta-factor estimation
- Bumpless transfer and controller manual/auto fallback
- Sensor diagnostics: HART status, rate-of-change, and frozen-signal detection
- Median, trimmed-mean, and robust statistical estimators
- Sensor calibration management and drift tracking
- Periodic task design and synchronous input sampling
- Alarm management for instrument faults (ISA-18.2, IEC 62682)