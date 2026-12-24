## Voting Architectures (1oo2, 2oo3)


### Overview

A **voting architecture** defines how redundant channels in a **Safety Instrumented Function (SIF)** are combined to decide whether the safety function acts. A SIF is a safety function made of sensors, a logic solver (often a safety PLC), and final elements. A **channel** is one independent path through a subsystem, for example one transmitter or one solenoid valve.

Voting is a trade-off between two failure modes:

- **Dangerous failure**: the SIF does not act when a real demand occurs. This is measured by the average probability of failure on demand, $PFD_{avg}$, for low-demand functions.
- **Spurious (safe) failure**: the SIF acts when there is no demand. This costs production, stresses equipment, and encourages bypassing.

Adding redundancy can improve safety, availability, or both, depending on the vote. The **1oo2** and **2oo3** arrangements are the two most widely used redundant votes in process safety.

**Key Points**

- **MooN** means $M$ of $N$ channels must function for the safety function to be performed. In trip-voting terms, $M$ channels must vote to trip.
- **Hardware fault tolerance (HFT)** equals $N-M$. It is the number of dangerous faults that can occur while the safety function is still performed.
- 1oo2 favors safety, and 2oo2 favors availability. 2oo3 gives a good balance of both.
- Common cause failures often dominate the $PFD_{avg}$ of redundant arrangements, so separation and diversity matter as much as the vote.
- The vote must be combined with sound diagnostics, a defined degradation strategy, and controlled proof testing.

### Notation and Definitions

| Term | Meaning |
| --- | --- |
| MooN | $M$ out of $N$ channels are required to perform the safety function |
| HFT | Hardware fault tolerance, $HFT = N - M$ |
| Vote to trip | A channel gives a trip vote when its process variable passes the setpoint or when it is faulted in a trip-biased design |
| $\lambda_S$ | Safe failure rate (per hour) |
| $\lambda_{DD}$ | Dangerous detected failure rate (per hour) |
| $\lambda_{DU}$ | Dangerous undetected failure rate (per hour) |
| $DC$ | Diagnostic coverage, $\lambda_{DD}/(\lambda_{DD}+\lambda_{DU})$ |
| $T_I$ | Proof test interval (hours) |
| $MTTR$ | Mean time to restore a detected failure (hours) |
| $\beta$ | Common cause factor, the fraction of dangerous undetected failures that affect all channels at once |

For a de-energize-to-trip design, the safe state is reached when channels de-energize their outputs, and each channel needs to vote only when it detects the hazardous condition or has a detected fault.

### Common Architectures Compared

| Architecture | HFT | Trips when | Safety ($PFD$) | Spurious trips | Typical use |
| --- | --- | --- | --- | --- | --- |
| 1oo1 | 0 | The one channel trips | Reference | Any safe failure trips | Lower SIL, simple functions |
| 1oo2 | 1 | Either channel trips | Low $PFD$ | About twice the 1oo1 rate | SIL 2 or 3 where a false trip is tolerable |
| 2oo2 | 0 | Both channels trip | Worse than 1oo1 (about double) | Very low | Availability-driven functions with a low required SIL |
| 2oo3 | 1 | Any two of three trip | Low $PFD$ | Very low | SIL 3 and critical continuous processes |
| 1oo2D | 1 | Either channel trips, with diagnostics | Low $PFD$ | Reduced by diagnostics | Logic solvers and diagnostic-rich devices |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img">
<title>1oo2 and 2oo3 Voting (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">1oo2 and 2oo3 Voting (svg_diagram)</text>
<rect x="10" y="45" width="360" height="300" rx="8" fill="#ffffff" stroke="#999999" />
<text x="190" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">1oo2 vote</text>
<rect x="30" y="100" width="100" height="40" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="80" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Channel A</text>
<rect x="30" y="220" width="100" height="40" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="80" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Channel B</text>
<rect x="200" y="150" width="110" height="80" rx="8" fill="#1f4e79" stroke="#0b2742" />
<text x="255" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">1oo2</text>
<text x="255" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">either trips</text>
<line x1="130" y1="120" x2="200" y2="175" stroke="#222222" stroke-width="2" />
<line x1="130" y1="240" x2="200" y2="205" stroke="#222222" stroke-width="2" />
<line x1="310" y1="190" x2="350" y2="190" stroke="#222222" stroke-width="2" />
<polygon points="356,190 344,184 344,196" fill="#222222" />
<text x="190" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Tolerates one dangerous fault</text>
<text x="190" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">A safe fault in either channel trips</text>
<rect x="390" y="45" width="360" height="300" rx="8" fill="#ffffff" stroke="#999999" />
<text x="570" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">2oo3 vote</text>
<rect x="410" y="90" width="90" height="36" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="455" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Channel A</text>
<rect x="410" y="170" width="90" height="36" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="455" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Channel B</text>
<rect x="410" y="250" width="90" height="36" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="455" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Channel C</text>
<rect x="570" y="150" width="110" height="80" rx="8" fill="#1f4e79" stroke="#0b2742" />
<text x="625" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">2oo3</text>
<text x="625" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">any two trip</text>
<line x1="500" y1="108" x2="570" y2="170" stroke="#222222" stroke-width="2" />
<line x1="500" y1="188" x2="570" y2="190" stroke="#222222" stroke-width="2" />
<line x1="500" y1="268" x2="570" y2="210" stroke="#222222" stroke-width="2" />
<line x1="680" y1="190" x2="720" y2="190" stroke="#222222" stroke-width="2" />
<polygon points="726,190 714,184 714,196" fill="#222222" />
<text x="570" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Tolerates one dangerous and one safe fault</text>
<text x="570" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">A single safe fault does not trip</text>
<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1oo2: high safety, higher spurious trip rate</text>
<text x="380" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">2oo3: high safety and high availability, with three channels to maintain</text>
</svg>

### 1oo2 Voting

#### Behavior

In a 1oo2 vote, the SIF acts if either of the two channels demands a trip. It has an HFT of 1, so one channel can fail dangerously and the other still performs the function.

| Channel A | Channel B | Output |
| --- | --- | --- |
| No trip | No trip | Normal |
| Trip | No trip | **Trip** |
| No trip | Trip | **Trip** |
| Trip | Trip | **Trip** |

Because either channel can trip, a safe failure or a false reading in either channel stops the process. The spurious trip rate is therefore roughly the sum of the two channel rates.

#### Reliability Expressions

Simplified average probability of failure on demand, ignoring diagnostics and repair time:

$$PFD_{avg,1oo2} \approx \frac{\big((1-\beta)\,\lambda_{DU}\,T_I\big)^2}{3} + \beta\,\frac{\lambda_{DU}\,T_I}{2}$$

When $\beta$ is small, the first term can be neglected for a quick estimate only if the second term is shown to dominate. When $\beta$ is zero, the expression reduces to $(\lambda_{DU}T_I)^2/3$.

For comparison, a single channel has:

$$PFD_{avg,1oo1} \approx \frac{\lambda_{DU}\,T_I}{2}$$

Simplified spurious trip rate for a 1oo2 group, where each safe failure of either channel trips the function:

$$STR_{1oo2} \approx 2\,\lambda_S$$

#### Diagnostics and Degradation

A detected fault in one channel needs a defined reaction. Common strategies are:

| Strategy | Reaction to a detected channel fault | Effect |
| --- | --- | --- |
| Trip-biased | Treat the faulted channel as a trip vote | Immediate shutdown. Safe, but low availability |
| Degrade to 1oo1 | Exclude the faulted channel and continue on the remaining one | Keeps running, with the safety of a single channel until repair |
| Degrade with a time limit | Continue as 1oo1 for a limited time, then trip if not repaired | Balances availability and safety, and supports the assumed $MTTR$ |

The degraded state has a higher $PFD_{avg}$ than the healthy 1oo2 state, and the period of operation in it should be limited and justified.

#### 1oo2D

A **1oo2D** arrangement adds diagnostics so that a channel known to be faulty is removed from the vote and the other channel continues alone, while a channel failing dangerously without detection still allows the other to trip. It improves availability over plain 1oo2 and is often implemented inside safety PLCs rather than at the field instrument level.

### 2oo3 Voting

#### Behavior

In a 2oo3 vote, the SIF acts when at least two of the three channels demand a trip. It has an HFT of 1.

| Channel A | Channel B | Channel C | Output |
| --- | --- | --- | --- |
| No trip | No trip | No trip | Normal |
| Trip | No trip | No trip | Normal (single vote ignored) |
| No trip | Trip | No trip | Normal (single vote ignored) |
| No trip | No trip | Trip | Normal (single vote ignored) |
| Trip | Trip | No trip | **Trip** |
| Trip | No trip | Trip | **Trip** |
| No trip | Trip | Trip | **Trip** |
| Trip | Trip | Trip | **Trip** |

A single spurious trip vote is outvoted, and a single dangerous failure is outvoted by the other two channels, so both safety and availability are good. The cost is three channels, extra wiring, and more testing.

#### Reliability Expressions

Simplified average probability of failure on demand:

$$PFD_{avg,2oo3} \approx \big((1-\beta)\,\lambda_{DU}\,T_I\big)^2 + \beta\,\frac{\lambda_{DU}\,T_I}{2}$$

Simplified spurious trip rate for independent safe failures with a mean time to restore $MTTR$, plus a common cause term with the safe common cause fraction $\beta_S$:

$$STR_{2oo3} \approx 6\,\big((1-\beta_S)\lambda_S\big)^2\,MTTR + \beta_S\,\lambda_S$$

For a 2oo2 group the corresponding terms are $2\big((1-\beta_S)\lambda_S\big)^2 MTTR + \beta_S\lambda_S$, and its dangerous behavior is:

$$PFD_{avg,2oo2} \approx \lambda_{DU}\,T_I$$

#### IEC 61508-6 Style Expressions with Diagnostics

IEC 61508-6 gives expressions that include detected failures, repair time, and two common cause factors: $\beta$ for undetected and $\beta_D$ for detected dangerous failures. The forms are shown here for orientation. Verify them against the edition in use before relying on them.

$$t_{CE} = \frac{\lambda_{DU}}{\lambda_D}\left(\frac{T_I}{2}+MTTR\right) + \frac{\lambda_{DD}}{\lambda_D}\,MTTR, \qquad t_{GE} = \frac{\lambda_{DU}}{\lambda_D}\left(\frac{T_I}{3}+MTTR\right) + \frac{\lambda_{DD}}{\lambda_D}\,MTTR$$



$$PFD_{1oo2} \approx 2\big[(1-\beta_D)\lambda_{DD} + (1-\beta)\lambda_{DU}\big]^2 t_{CE}\,t_{GE} + \beta_D\lambda_{DD}\,MTTR + \beta\lambda_{DU}\left(\frac{T_I}{2}+MTTR\right)$$



$$PFD_{2oo3} \approx 6\big[(1-\beta_D)\lambda_{DD} + (1-\beta)\lambda_{DU}\big]^2 t_{CE}\,t_{GE} + \beta_D\lambda_{DD}\,MTTR + \beta\lambda_{DU}\left(\frac{T_I}{2}+MTTR\right)$$

where $\lambda_D = \lambda_{DD}+\lambda_{DU}$. If $\lambda_{DD}=0$ and $MTTR$ is small compared with $T_I$, these reduce to the simplified expressions given earlier.

#### Degradation of a 2oo3 Group

When one channel is found faulty, the group is degraded. The usual choices are:

| Degradation | Behavior | Safety | Availability |
| --- | --- | --- | --- |
| 2oo3 to 1oo2 (trip-biased) | The faulted channel counts as a trip vote, so one further vote from the two healthy channels trips | Maintains low $PFD$ | Spurious trip rate rises towards that of 1oo2 |
| 2oo3 to 2oo2 (availability-biased) | The faulted channel is excluded and both healthy channels must trip | $PFD$ rises to about $\lambda_{DU}T_I$ | Spurious trip rate stays very low |
| 2oo3 to trip | The detected fault causes a shutdown | Safe | Worst availability |

Which is acceptable depends on the SIL, the process, the repair time, and the plant's policy. The choice must be written into the SRS and implemented consistently in the logic. [Inference] Vendors differ in the degradation sequence of internal triple modular redundant logic solvers, so follow the safety manual for the device.

### Numerical Comparison

**Example**

Three transmitter arrangements for the same measurement, with illustrative data: $\lambda_{DU} = 4\times10^{-7}$ per hour, $\lambda_S = 5\times10^{-7}$ per hour, $T_I = 8760$ h, $MTTR = 8$ h, and $\beta = \beta_S = 0.05$.

First, $\lambda_{DU}T_I = 4\times10^{-7}\times8760 = 3.504\times10^{-3}$.

| Architecture | $PFD_{avg}$ calculation | $PFD_{avg}$ | Spurious trips per year |
| --- | --- | --- | --- |
| 1oo1 | $3.504\times10^{-3}/2$ | $1.75\times10^{-3}$ | $5\times10^{-7}\times8760 \approx 4.4\times10^{-3}$ |
| 1oo2 | $\dfrac{(0.95\times3.504\times10^{-3})^2}{3} + 0.05\times1.752\times10^{-3}$ | $9.1\times10^{-5}$ | $\approx 8.8\times10^{-3}$ |
| 2oo2 | $3.504\times10^{-3}$ | $3.5\times10^{-3}$ | $\approx 2.2\times10^{-4}$ |
| 2oo3 | $(0.95\times3.504\times10^{-3})^2 + 0.05\times1.752\times10^{-3}$ | $9.9\times10^{-5}$ | $\approx 2.2\times10^{-4}$ |

The spurious trip figures for 2oo2 and 2oo3 are dominated by the common cause term $\beta_S\lambda_S\times8760 = 2.19\times10^{-4}$ per year. The independent-failure terms are far smaller (about $3.5\times10^{-8}$ and $1.1\times10^{-7}$ per year).

**Output**

- Both redundant votes cut $PFD_{avg}$ by about a factor of 20 compared with 1oo1, and the result is dominated by the $\beta$ term. Raising $\beta$ from 5 % to 10 % would nearly double both values.
- 1oo2 has the slightly lower $PFD_{avg}$ in this simplified calculation, but its spurious trip rate is about twice that of 1oo1 and about 40 times that of 2oo3.
- 2oo2 reduces spurious trips but is worse than 1oo1 for safety, so it is rarely suitable for a high SIL requirement.
- 2oo3 provides most of the safety of 1oo2 together with the low spurious trip rate of 2oo2.

#### Effect on the Complete SIF

Redundancy should be applied where it pays most. Consider a SIF with 2oo3 sensors, a certified logic solver, and a valve with $\lambda_{DU} = 1.2\times10^{-6}$ per hour. With the sensor group from above ($9.9\times10^{-5}$), a logic solver contribution of $5\times10^{-5}$ (from its certificate), and $T_I = 8760$ h:

| Final element option | $PFD_{avg}$ of final element | SIF total | Result |
| --- | --- | --- | --- |
| Single valve (1oo1) | $5.26\times10^{-3}$ | $5.4\times10^{-3}$ | Within the SIL 2 band |
| Two valves (1oo2), $\beta = 0.10$ | $\dfrac{(0.9\times1.05\times10^{-2})^2}{3}+0.1\times5.26\times10^{-3} \approx 5.5\times10^{-4}$ | $7.0\times10^{-4}$ | Within the SIL 3 band on random failures alone |

The valve dominates the single-valve loop, so adding sensors would have changed little, while a second valve changes the result by nearly an order of magnitude. A SIL 3 claim also needs the architectural constraints and systematic capability to be satisfied for each subsystem.

### Architectural Constraints and HFT

Under IEC 61508 Route 1H, the highest SIL that a subsystem can claim is limited by its safe failure fraction and its hardware fault tolerance. Both 1oo2 and 2oo3 have an HFT of 1, which raises the limit compared with a single channel.

**Type B subsystem** (complex, for example a microprocessor-based transmitter): maximum SIL

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60 % | not allowed | SIL 1 | SIL 2 |
| 60 % to < 90 % | SIL 1 | SIL 2 | SIL 3 |
| 90 % to < 99 % | SIL 2 | SIL 3 | SIL 4 |
| ≥ 99 % | SIL 3 | SIL 4 | SIL 4 |

For instance, a Type B transmitter with an SFF of 75 % reaches SIL 2 in a 1oo2 or 2oo3 arrangement but only SIL 1 as a single channel. IEC 61511 also accepts devices qualified by prior use, with minimum HFT rules that depend on SIL and demand mode, so check the edition used. The $PFD_{avg}$ calculation, the architectural constraints, and the systematic capability are three separate checks, and all must pass.

### Common Cause Failures

A **common cause failure (CCF)** is a failure of several channels from a single cause, such as a plugged shared impulse line, a common power supply fault, a design error, or a maintenance error repeated on every channel. As the numerical comparison shows, the common cause term often dominates the $PFD_{avg}$ of a redundant group, which makes the $\beta$ estimate important. IEC 61508-6 gives a scoring method for $\beta$, and it scales the factor by the architecture so that 2oo3 gets a different multiplier than 1oo2.

| Measure | Effect |
| --- | --- |
| Separate process connections and impulse lines | Prevents one plugged tap from blinding all channels |
| Separate cable routes, junction boxes, and input modules | Limits wiring and module common faults |
| Independent power supply feeds and fusing per channel | Limits a power common cause |
| Diversity of measuring principle or manufacturer | Reduces systematic design faults shared by identical devices |
| Staggered maintenance and testing | Avoids the same error being made on all channels at once |
| Environmental protection | Reduces common stress such as temperature, vibration, and corrosion |
| Training and procedures | Reduces repeated human error |
| Different calibration technicians or tools between channels | Reduces common calibration error |

[Inference] Typical $\beta$ values for field instruments often range from about 1 % to 10 %, but a value must be justified for the actual design and not simply chosen.

### Implementing Votes in the Logic Solver

#### Discrete Trip Voting and Analog Median Selection

Two approaches exist for the three transmitters of a 2oo3 group:

- **Discrete voting**: each channel is compared with its own trip setpoint, producing a trip vote, and the votes are counted.
- **Analog selection**: the three analog values are reduced to one (the median, or "mid-value select") and compared with the setpoint. The median ignores one high or low failure and also gives a clean value for control display.

Discrete voting keeps each channel independent up to the vote and is easy to test, while median selection can mask a drifting channel unless a deviation alarm is raised. Both should include channel validity checks and a **discrepancy alarm** that signals when healthy channels differ by more than a limit.

```mermaid
flowchart TD
    A["Read three channels"] --> B["Validity check per channel: range, stuck, line monitoring"]
    B --> C{"All channels valid?"}
    C -- "Yes" --> D["Compare each with trip setpoint"]
    C -- "No" --> E["Mark faulted channel, raise diagnostic alarm, start repair timer"]
    E --> F{"Degradation rule"}
    F -- "Trip-biased" --> G["Faulted channel counts as trip vote: 1oo2 on healthy channels"]
    F -- "Availability-biased" --> H["Faulted channel excluded: 2oo2 on healthy channels"]
    F -- "Fail-safe" --> I["Trip immediately"]
    G --> J["Count trip votes against required number"]
    H --> J
    D --> J
    J --> K{"Required votes reached?"}
    K -- "Yes" --> L["Latch trip, de-energize outputs"]
    K -- "No" --> M["Outputs remain energized"]
    E --> N{"Repair time exceeded?"}
    N -- "Yes" --> I
    N -- "No" --> J
```

**Example**

A vendor-neutral IEC 61131-3 Structured Text function block that applies a configurable vote to three channels, with a degradation mode and a repair time limit, followed by a median select function for display and deviation checking. It is illustrative. In a certified safety PLC, the equivalent should be built from the vendor's certified function blocks and verified against the SRS.

```iecst
FUNCTION_BLOCK FB_Vote3
VAR_INPUT
    TripVote    : ARRAY[1..3] OF BOOL;  (* TRUE = channel demands trip *)
    Good        : ARRAY[1..3] OF BOOL;  (* TRUE = channel valid, no diagnostic fault *)
    Required    : INT := 2;             (* 1 for 1oo3, 2 for 2oo3, 3 for 3oo3 *)
    TripBiased  : BOOL := TRUE;         (* TRUE: faulted channel = trip vote, FALSE: excluded *)
    MaxDegraded : TIME := T#8h;         (* limit for operation with a faulted channel *)
    ResetCmd    : BOOL;
END_VAR
VAR_OUTPUT
    OutputEnable : BOOL;                (* TRUE = energized; FALSE = trip *)
    Degraded     : BOOL;
    DegradedTimeout : BOOL;
END_VAR
VAR
    i         : INT;
    Votes     : INT;
    Healthy   : INT;
    Needed    : INT;
    DegTmr    : TON;
    TripLatch : BOOL := TRUE;           (* power-up in tripped state, reset required *)
    ResetPrev : BOOL;
END_VAR

Votes := 0;
Healthy := 0;

FOR i := 1 TO 3 DO
    IF Good[i] THEN
        Healthy := Healthy + 1;
        IF TripVote[i] THEN Votes := Votes + 1; END_IF;
    ELSIF TripBiased THEN
        Votes := Votes + 1;               (* faulted channel counts as a trip vote *)
    END_IF;
END_FOR;

Degraded := (Healthy < 3);

(* When faulted channels are excluded, the vote cannot require more than the healthy channels *)
IF TripBiased THEN
    Needed := Required;
ELSE
    Needed := MIN(Required, Healthy);
END_IF;

(* Fewer healthy channels than needed means the function cannot be performed: trip *)
DegTmr(IN := Degraded, PT := MaxDegraded);
DegradedTimeout := DegTmr.Q;

IF (Votes >= Needed) OR (Healthy = 0) OR DegradedTimeout THEN
    TripLatch := TRUE;
END_IF;

IF TripLatch AND ResetCmd AND NOT ResetPrev
   AND (Votes < Needed) AND (Healthy > 0) AND NOT DegradedTimeout THEN
    TripLatch := FALSE;
END_IF;
ResetPrev := ResetCmd;

OutputEnable := NOT TripLatch;
END_FUNCTION_BLOCK


FUNCTION Median3 : REAL
VAR_INPUT
    A, B, C : REAL;
END_VAR
IF ((A >= B) AND (A <= C)) OR ((A <= B) AND (A >= C)) THEN
    Median3 := A;
ELSIF ((B >= A) AND (B <= C)) OR ((B <= A) AND (B >= C)) THEN
    Median3 := B;
ELSE
    Median3 := C;
END_IF;
END_FUNCTION
```

**Output**

With `Required := 2` (2oo3):

| Condition | Votes | Needed | OutputEnable |
| --- | --- | --- | --- |
| All good, no trip votes | 0 | 2 | TRUE |
| All good, one trip vote | 1 | 2 | TRUE |
| All good, two trip votes | 2 | 2 | FALSE (latched trip) |
| One channel faulted, trip-biased, no other votes | 1 | 2 | TRUE (acts as 1oo2 on the healthy channels) |
| One channel faulted, trip-biased, one healthy trip vote | 2 | 2 | FALSE (latched trip) |
| One channel faulted, availability-biased, one healthy trip vote | 1 | 2 | TRUE (needs both healthy channels, 2oo2) |
| One channel faulted for more than 8 h | any | any | FALSE (latched trip) |

Restart and retention behavior of the latch and timer depend on the platform, so check them against the safety manual.

### Voting at Each Subsystem

| Subsystem | Typical voting | Notes |
| --- | --- | --- |
| Sensors | 1oo2 or 2oo3 for SIL 2 and 3, sometimes 1oo1 for lower SIL | Use separate taps, and prefer transmitters with diagnostics |
| Logic solver | Internal 1oo2D or 2oo3 (triple modular redundant) | The redundancy is inside the certified product, and the safety manual defines its behavior |
| Final elements, valves | 1oo1 or 1oo2 (two valves in series in the line) | Valves dominate $PFD_{avg}$, and a second valve also improves tight shutoff |
| Solenoid valves on one actuator | 1oo2 or 2oo2 vent arrangement, and 1oo2 of 2oo2 (quad) for availability | A 1oo2 vent gives higher safety, and a 2oo2 vent gives fewer spurious trips |
| Motor trips | 1oo2 contactors or breakers in series | Provides redundancy in the interruption path |

Different subsystems may use different votes within one SIF. For example, 2oo3 sensors, a certified logic solver, and 1oo2 valves is common for SIL 3.

### Proof Testing and Maintenance of Redundant Channels

- **Test each channel**, because a latent failure in one channel silently removes the redundancy, and the $PFD_{avg}$ calculation assumes that the tests find those failures.
- **Stagger** the testing of channels where possible, which reduces the chance of repeating a common error and shortens the time with a channel out of service.
- During a channel test, the group is **degraded**. Use an approved bypass or an explicit test mode, restrict the duration, apply compensating measures, and restore the vote afterward.
- Record the **as-found** results, since repeated failures indicate a design or service problem.
- Check that **voting logic and degradation actions** behave as specified, including the response to a fault injected in one channel and the discrepancy alarm.
- Include the **channel comparison** (deviation checks) in the test, since a drifted channel may not be flagged by the trip logic.

With imperfect proof test coverage $PTC$ and a mission time $T_{LT}$ for the channel, the single-channel contribution can be adjusted:

$$\lambda_{DU,eff}\,T_I \rightarrow \lambda_{DU}\left[PTC\,T_I + (1-PTC)\,T_{LT}\right]$$

and the redundant expressions then use this effective value. Low test coverage therefore affects the redundant vote even more than the single channel, because of the squared term.

### Selecting an Architecture

```mermaid
flowchart TD
    A["Required SIL and demand mode from the SRS"] --> B{"Single channel meets target and architectural constraints?"}
    B -- "Yes" --> C{"Spurious trip rate acceptable?"}
    C -- "Yes" --> D["1oo1 with good diagnostics"]
    C -- "No" --> E["Consider 2oo3 or 1oo2D to reduce spurious trips"]
    B -- "No" --> F{"Is spurious trip cost high or continuous operation required?"}
    F -- "No" --> G["1oo2"]
    F -- "Yes" --> H["2oo3"]
    G --> I["Estimate beta and check common cause measures"]
    H --> I
    I --> J["Calculate PFD or PFH and spurious trip rate"]
    J --> K{"Targets and HFT constraints met?"}
    K -- "No" --> L["Improve weakest subsystem: valve, test interval, beta, diversity"]
    L --> I
    K -- "Yes" --> M["Specify degradation strategy, repair time, testing, and bypass rules in the SRS"]
```

Practical guidance:

- Start from the required $PFD_{avg}$ or $PFH$, the architectural constraints, and the spurious trip target. Do not choose a vote only from the SIL number.
- Prefer improving the **dominant** subsystem. Often this is the final element, so redundancy on sensors alone may not help.
- Consider the **cost of a spurious trip**, including start-up hazards, when choosing between 1oo2 and 2oo3.
- Consider the **maintenance burden** of a third channel, including three taps, three calibrations, and more test effort.
- Do not add redundancy that creates more common cause or more complexity than it removes.

### Common Pitfalls

- Treating redundancy as a substitute for independence, so that redundant sensors share one tap, one cable, one input module, or one power supply
- Using a $\beta$ value without justification, or ignoring it
- Calculating $PFD_{avg}$ for the healthy state only and leaving out the degraded state and repair time
- Applying 2oo2 or 2oo3 votes with a degradation rule that was never specified, so that the logic behaves differently from what the calculation assumed
- Allowing a detected fault to stay unrepaired beyond the assumed repair time
- Using median selection without a deviation alarm, which hides a drifting channel
- Testing only the vote logic and not each field channel
- Counting HFT from the vote while the devices in the vote are not independent
- Using identical devices and installation for all channels in a high-risk application where diversity would reduce systematic common cause
- Forgetting that 2oo2 lowers safety compared with 1oo1 for dangerous failures
- Voting in the BPCS and the SIS with shared inputs, which couples the layers

**Key Points**

- 1oo2 favors safety, 2oo2 favors availability, and 2oo3 gives both, with an HFT of 1 for 1oo2 and 2oo3.
- In redundant votes, the common cause term often dominates the $PFD_{avg}$, so separation, diversity, and a justified $\beta$ are central.
- The vote, diagnostics, degradation strategy, repair time, and proof test coverage must be designed and verified together.
- The final element usually dominates the SIF, so redundancy is best placed where it reduces the largest contribution.

**Conclusion**

Voting architectures give a structured way to balance safety against spurious trips. A 1oo2 or 2oo3 arrangement reduces the probability of dangerous failure, but only if the channels are truly independent, faults are detected and repaired in time, and the proof tests exercise each channel. The numbers from a calculation are only as sound as the $\beta$, the test coverage, and the degradation behavior that the plant actually follows.

**Next Steps**

**Related Topics**

- SIL verification: architectural constraints, common cause, and proof test coverage
- IEC 61508-6 reliability models and Markov analysis
- Estimating the common cause factor $\beta$
- Safety Requirements Specification content for voting and degradation
- Spurious trip analysis and availability modeling
- Safety PLC internal architectures: 1oo2D and triple modular redundant
- Final element design: dual valves, solenoid arrangements, and partial stroke testing
- Proof test planning, staggering, and bypass management for redundant channels
- Sensor diversity and installation separation practices
- Diagnostics and discrepancy monitoring for redundant sensors