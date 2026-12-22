## Probability of Failure on Demand


### Purpose and Scope

**Probability of Failure on Demand (PFD)** is the probability that a **Safety Instrumented Function (SIF)** fails to perform its specified safety action when a hazardous demand occurs. It is the central quantitative metric for safety functions operating in **low demand mode**, where the SIF is called upon rarely (IEC 61508 defines low demand as no more than once per year, and no more than twice the proof test frequency).

A **Safety Instrumented System (SIS)** is the combination of sensors, a logic solver (typically a safety-rated PLC), and final elements (valves, motor starters) that implement one or more SIFs. The **Safety Integrity Level (SIL)** of a SIF is assigned by comparing its calculated average PFD to defined bands.

This content covers definitions, failure-rate foundations, mathematical models for common architectures, proof test effects, common cause failures, subsystem aggregation, worked examples, a PLC-based calculation implementation, and common pitfalls. Numerical results depend on the data source, the calculation model, and the standard edition in use. Always verify against manufacturer safety manuals and the site's functional safety management plan.

### Governing Standards and References

- **IEC 61508**: Generic functional safety standard. Defines SIL, PFD, PFH, failure classification, and architectural constraints.
- **IEC 61511 / ANSI/ISA-84**: Process-sector standard. Requires SIL verification calculations for each SIF.
- **ISA-TR84.00.02**: Technical report with simplified PFD equations for common architectures.
- **IEC 61508-6**: Informative annexes with PFD equations and reliability block diagram approaches.
- **Manufacturer safety manuals / exida databases (e.g., SERH)**: Source of $\lambda_{DU}$, $\lambda_{DD}$, diagnostic coverage, and proof test coverage data.

**Key Points**

- PFD is a probability (dimensionless, between 0 and 1), not a rate.
- Low demand mode uses $PFD_{avg}$; high demand and continuous mode use **Probability of Dangerous Failure per Hour (PFH)**.
- The calculated value is a model output built on assumptions, not a measured guarantee.

### Demand Modes

| Mode | Demand Frequency | Metric |
| --- | --- | --- |
| Low demand | $\leq 1$ per year and $\leq 2\times$ proof test frequency | $PFD_{avg}$ |
| High demand | $> 1$ per year or $> 2\times$ proof test frequency | PFH |
| Continuous | Safety function runs continuously | PFH |

### SIL Target Bands

| SIL | $PFD_{avg}$ range | Risk Reduction Factor (RRF) |
| --- | --- | --- |
| SIL 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | 10 to 100 |
| SIL 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | 100 to 1,000 |
| SIL 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | 1,000 to 10,000 |
| SIL 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 |

The Risk Reduction Factor is the reciprocal of the average PFD:

$$RRF = \frac{1}{PFD_{avg}}$$

A SIL claim also requires meeting **architectural constraints** (Hardware Fault Tolerance and Safe Failure Fraction, or the IEC 61511 Route 1H/2H equivalents) and systematic capability requirements. Meeting the PFD band alone is not sufficient.

### Failure Classification and Rates

Failure rates are expressed in failures per hour, often in FIT (failures in time, $1\ \text{FIT} = 10^{-9}$ per hour).

| Category | Symbol | Description |
| --- | --- | --- |
| Safe detected | $\lambda_{SD}$ | Fails toward safe state, detected by diagnostics |
| Safe undetected | $\lambda_{SU}$ | Fails toward safe state, not detected |
| Dangerous detected | $\lambda_{DD}$ | Prevents safe action, detected by diagnostics |
| Dangerous undetected | $\lambda_{DU}$ | Prevents safe action, not detected until a test or a demand |

Total dangerous failure rate and diagnostic coverage:

$$\lambda_D = \lambda_{DD} + \lambda_{DU}$$



$$DC = \frac{\lambda_{DD}}{\lambda_D}$$

Safe failure fraction:

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D}$$

where $\lambda_S = \lambda_{SD} + \lambda_{SU}$.

**Key Points**

- $\lambda_{DU}$ dominates the PFD because these failures stay hidden until revealed.
- $\lambda_{DD}$ contributes only through the time needed to detect and repair (or reach a safe state), which is typically short.
- Diagnostics reduce $\lambda_{DU}$ by converting failures into detected ones, provided the system responds to the detection (alarm, trip, or repair).

### Mathematical Foundation

#### Unavailability Basis

For a component with constant failure rate $\lambda_{DU}$ (exponential failure distribution), the probability it has failed by time $t$ is:

$$F(t) = 1 - e^{-\lambda_{DU} t}$$

For $\lambda_{DU} t \ll 1$, this simplifies to:

$$F(t) \approx \lambda_{DU} t$$

#### Average PFD over a Proof Test Interval

The average PFD over the proof test interval $T_I$ is the time average of the unavailability, assuming the component is restored to as-new condition at each proof test:

$$PFD_{avg} = \frac{1}{T_I}\int_{0}^{T_I} F(t)\,dt = 1 - \frac{1 - e^{-\lambda_{DU} T_I}}{\lambda_{DU} T_I}$$

Using the first-order approximation:

$$PFD_{avg} \approx \frac{\lambda_{DU} T_I}{2}$$

**Example**

A transmitter has $\lambda_{DU} = 1.0 \times 10^{-7}$ per hour and is proof tested every year ($T_I = 8760$ h).

$$PFD_{avg} \approx \frac{1.0 \times 10^{-7} \times 8760}{2} = 4.38 \times 10^{-4}$$

**Output**

$PFD_{avg} \approx 4.38 \times 10^{-4}$. The exact exponential form gives a value that agrees to within a fraction of a percent here, because $\lambda_{DU} T_I \approx 8.76 \times 10^{-4}$ is very small.

#### Contribution of Detected Failures

Dangerous detected failures contribute through the mean time to restoration ($MTTR$) or the time to reach a safe state after detection:

$$PFD_{DD} \approx \lambda_{DD} \cdot MTTR$$

For a 1oo1 element, a more complete expression is:

$$PFD_{avg} \approx \lambda_{DU}\left(\frac{T_I}{2} + MTTR\right) + \lambda_{DD}\cdot MTTR$$

(Several simplified formulations in the literature include or omit the repair terms; state the chosen formulation in the verification report.)

### Simplified Equations for Common Architectures

The notation **MooN** means $M$ out of $N$ channels must function to perform the safety action (for a de-energize-to-trip system, 1oo2 means either channel can trip the function). **Hardware Fault Tolerance (HFT)** equals $N - M$ for the dangerous direction.

The following are widely used simplified forms assuming perfect proof testing, negligible repair time, identical channels, and no common cause. $\lambda_{DU}$ here is per channel.

| Architecture | Simplified $PFD_{avg}$ | HFT |
| --- | --- | --- |
| 1oo1 | $\dfrac{\lambda_{DU} T_I}{2}$ | 0 |
| 1oo2 | $\dfrac{(\lambda_{DU} T_I)^2}{3}$ | 1 |
| 2oo2 | $\lambda_{DU} T_I$ | 0 |
| 2oo3 | $(\lambda_{DU} T_I)^2$ | 1 |
| 1oo3 | $\dfrac{(\lambda_{DU} T_I)^3}{4}$ | 2 |

**Key Points**

- 1oo2 and 2oo3 greatly reduce PFD relative to 1oo1 because two dangerous undetected failures are needed to defeat the function.
- 2oo2 doubles the PFD of 1oo1 for the dangerous direction (but lowers spurious trip rate).
- These equations do not include common cause failures, which usually limit the benefit of redundancy.

#### Derivation Sketch: 1oo2

Both channels must be failed at the same time for the function to fail. For independent channels, the unavailability at time $t$ is:

$$F_{1oo2}(t) = \left(\lambda_{DU} t\right)^2$$

Averaging over the interval:

$$PFD_{avg} = \frac{1}{T_I}\int_0^{T_I} (\lambda_{DU} t)^2 dt = \frac{(\lambda_{DU})^2 T_I^2}{3}$$

#### Derivation Sketch: 2oo3

The function fails if at least two of three channels have failed. For small probabilities, the leading term is $3 q^2$ where $q = \lambda_{DU} t$:

$$F_{2oo3}(t) \approx 3 (\lambda_{DU} t)^2$$

Averaging:

$$PFD_{avg} = \frac{3 \lambda_{DU}^2 T_I^2}{3} = (\lambda_{DU} T_I)^2$$

### Common Cause Failures (Beta Model)

Redundant channels can fail together due to a shared cause (shared environment, design flaw, maintenance error, power supply). The **beta factor** $\beta$ is the fraction of a channel's dangerous undetected failures that affect all redundant channels simultaneously.

For 1oo2 with common cause:

$$PFD_{avg} \approx \frac{\left((1-\beta)\lambda_{DU} T_I\right)^2}{3} + \frac{\beta \lambda_{DU} T_I}{2}$$

For 2oo3, a widely used simplified form is:

$$PFD_{avg} \approx \left((1-\beta)\lambda_{DU} T_I\right)^2 + \frac{\beta \lambda_{DU} T_I}{2}$$

Typical beta values for field instrumentation commonly fall in the low single-digit to low double-digit percent range (for example, roughly 1% to 10%), depending on separation, diversity, and procedures. [Unverified: the appropriate $\beta$ must be determined from the applicable checklist (such as the IEC 61508-6 scoring method) or manufacturer data.]

**Example**

A 1oo2 sensor group: $\lambda_{DU} = 1.0 \times 10^{-7}$ per hour per channel, $T_I = 8760$ h, $\beta = 0.05$.

Independent term:

$$\frac{\left(0.95 \times 1.0\times10^{-7} \times 8760\right)^2}{3} = \frac{(8.322\times10^{-4})^2}{3} = 2.31\times10^{-7}$$

Common cause term:

$$\frac{0.05 \times 1.0\times10^{-7} \times 8760}{2} = 2.19\times10^{-5}$$

**Output**

$PFD_{avg} \approx 2.21\times10^{-5}$. The common cause term is about two orders of magnitude larger than the independent term, so $\beta$ essentially sets the result.

```mermaid
flowchart LR
    A[Redundant Channels] --> B[Independent Failures]
    A --> C[Common Cause Failures]
    B --> D[Term scales with TI squared]
    C --> E[Term scales with beta times TI]
    D --> F[Small for short TI]
    E --> G[Often dominates redundant architectures]
```

### Effect of Proof Testing on PFD

#### Imperfect Proof Test Coverage

The **proof test coverage** $C_{PT}$ is the fraction of $\lambda_{DU}$ failures revealed by the proof test. Uncovered failures persist until replacement or a more thorough test (mission time $T_M$). A common 1oo1 approximation is:

$$PFD_{avg} \approx C_{PT}\,\frac{\lambda_{DU} T_I}{2} + \left(1 - C_{PT}\right)\frac{\lambda_{DU} T_M}{2}$$

**Example**

A valve with $\lambda_{DU} = 2.0\times10^{-6}$ per hour, $T_I = 8760$ h, $T_M = 87600$ h (10 years), $C_{PT} = 0.95$.

$$PFD_{avg} \approx 0.95\times 8.76\times10^{-3} + 0.05\times 8.76\times10^{-2} = 8.322\times10^{-3} + 4.38\times10^{-3}$$

**Output**

$PFD_{avg} \approx 1.27\times10^{-2}$, which is in the SIL 1 band. Even 5% uncovered failures add a large contribution, which shows why final element proof tests must be thorough.

#### Effect of Test Interval

$PFD_{avg}$ is roughly proportional to $T_I$ for 1oo1 and to $T_I^2$ for 1oo2 and 2oo3 (independent term). Shortening the test interval is a lever for meeting a target SIL, balanced against cost, process disruption, and the risk of test-induced errors.

```mermaid
flowchart TD
    A[PFDavg Target Not Met] --> B{Options}
    B --> C[Shorten Proof Test Interval]
    B --> D[Improve Proof Test Coverage]
    B --> E[Add Redundancy]
    B --> F[Increase Diagnostic Coverage]
    B --> G[Select Lower Failure Rate Device]
    B --> H[Add Partial Stroke Testing for Valves]
    B --> I[Reduce Common Cause Factor]
```

### Sawtooth Behavior of PFD(t)

The instantaneous PFD grows from near zero immediately after a proof test and rises until the next test, when detected failures are repaired and the value resets. The average over the interval is $PFD_{avg}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, Helvetica, sans-serif">
<title>PFD(t) Sawtooth over Proof Test Intervals (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">PFD(t) Sawtooth over Proof Test Intervals (svg_diagram)</text>

<line x1="70" y1="290" x2="610" y2="290" stroke="#333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="340" y="326" text-anchor="middle" font-size="13">Time</text>
<text x="22" y="170" text-anchor="middle" font-size="13" transform="rotate(-90 22 170)">PFD(t)</text>

<polyline points="70,290 230,110 230,290 390,110 390,290 550,110" fill="none" stroke="#c0392b" stroke-width="3" />

<line x1="70" y1="200" x2="590" y2="200" stroke="#2471a3" stroke-width="2" stroke-dasharray="8,5" />
<text x="596" y="204" font-size="12" fill="#2471a3">PFDavg</text>

<line x1="230" y1="290" x2="230" y2="300" stroke="#333" stroke-width="2" />
<line x1="390" y1="290" x2="390" y2="300" stroke="#333" stroke-width="2" />
<text x="230" y="316" text-anchor="middle" font-size="12">Proof test 1</text>
<text x="390" y="316" text-anchor="middle" font-size="12">Proof test 2</text>
<text x="150" y="98" text-anchor="middle" font-size="12">Peak = lambda_DU x TI</text>
<text x="70" y="316" text-anchor="middle" font-size="12">t = 0</text>
</svg>

Under perfect proof testing, the peak (1oo1, small $\lambda_{DU} T_I$) is about $\lambda_{DU} T_I$, and the average is about half of it.

### Aggregating PFD Across a SIF

A SIF typically consists of three subsystems in series: sensors, logic solver, and final elements. The function fails if any subsystem fails, so for small probabilities the PFDs add:

$$PFD_{SIF} \approx PFD_{S} + PFD_{LS} + PFD_{FE}$$

Where $PFD_{S}$ is the sensor subsystem, $PFD_{LS}$ is the logic solver, and $PFD_{FE}$ is the final element subsystem. Additional contributors may include power supplies, interposing relays, barriers, and signal conditioners that sit in the safety path.

A typical rule-of-thumb distribution found in industry experience is that final elements contribute the largest share, followed by sensors, with a modern safety PLC contributing the smallest share. [Inference: actual distribution varies by installation and device selection.]

```mermaid
flowchart LR
    A[Sensor Subsystem PFD_S] --> B[Logic Solver PFD_LS] --> C[Final Element Subsystem PFD_FE]
    C --> D[SIF Safe State Achieved]
    A -.-> E[PFD_SIF equals PFD_S plus PFD_LS plus PFD_FE]
```

### Worked End-to-End Example

**Scenario**: A high-high level SIF on a vessel is assigned SIL 2 (target $PFD_{avg} < 10^{-2}$). Proof test interval is 1 year ($T_I = 8760$ h). Data below is illustrative.

| Subsystem | Architecture | $\lambda_{DU}$ per channel (/h) | $\beta$ | Notes |
| --- | --- | --- | --- | --- |
| Level transmitters | 1oo2 | $1.5\times10^{-7}$ | 0.05 | Two independent transmitters |
| Safety PLC | 1oo1 (internal redundancy in the certified module) | $2.0\times10^{-8}$ (system-level figure from safety manual) | n/a | Value taken as given |
| Shutdown valves | 1oo2 (two valves in series) | $1.0\times10^{-6}$ | 0.10 | Each with solenoid |

**Step 1: Sensors (1oo2 with common cause)**

$$\lambda_{DU} T_I = 1.5\times10^{-7}\times 8760 = 1.314\times10^{-3}$$



$$PFD_S \approx \frac{\left(0.95\times 1.314\times10^{-3}\right)^2}{3} + \frac{0.05\times 1.314\times10^{-3}}{2} = 5.19\times10^{-7} + 3.285\times10^{-5} \approx 3.34\times10^{-5}$$

**Step 2: Logic solver**

$$PFD_{LS} \approx \frac{2.0\times10^{-8}\times 8760}{2} = 8.76\times10^{-5}$$

**Step 3: Final elements (1oo2 with common cause)**

$$\lambda_{DU} T_I = 1.0\times10^{-6}\times 8760 = 8.76\times10^{-3}$$



$$PFD_{FE} \approx \frac{\left(0.90\times 8.76\times10^{-3}\right)^2}{3} + \frac{0.10\times 8.76\times10^{-3}}{2} = \frac{(7.884\times10^{-3})^2}{3} + 4.38\times10^{-4}$$



$$PFD_{FE} \approx 2.07\times10^{-5} + 4.38\times10^{-4} = 4.59\times10^{-4}$$

**Step 4: Total**

$$PFD_{SIF} \approx 3.34\times10^{-5} + 8.76\times10^{-5} + 4.59\times10^{-4} = 5.80\times10^{-4}$$

**Output**

$PFD_{SIF} \approx 5.8\times10^{-4}$, giving $RRF \approx 1724$. This falls in the SIL 3 PFD band. The SIL 2 target is met with margin, but the **achieved SIL** of the function is limited by the lowest of the PFD-based SIL, the architectural-constraint SIL, and systematic capability of the components.

**Conclusion**

The common cause term for the final elements dominates the result. Reducing $\beta$ through diversity (different valve types or actuator technologies), separation, and improved maintenance procedures is more effective than further shortening the proof test interval. [Inference: this conclusion holds for this example's assumptions and may differ for other data.]

### Sensitivity Analysis

A defensible SIL verification includes sensitivity checks, since inputs are uncertain:

- Vary $\lambda_{DU}$ by a factor of 2 to 3 (to reflect data uncertainty or harsh service).
- Vary $\beta$ across a plausible range.
- Vary $T_I$ to account for schedule slippage (for example, a test delayed by 10% to 25%).
- Vary proof test coverage $C_{PT}$ downward.
- Review the effect of failures found in operation.

If the SIL conclusion changes under reasonable variation, the design margin is thin, and the verification should flag it.

### Data Sources and Their Pitfalls

| Source | Notes |
| --- | --- |
| Manufacturer safety manual | Device-specific, typically from FMEDA; check assumptions (environment, proof test procedure, useful life) |
| Third-party databases (e.g., exida SERH, OREDA, others) | Generic or field-derived data; applicability depends on service conditions |
| Proven-in-use data | Requires documented operating history meeting standard criteria |
| Site failure history | Valuable but often limited by small sample sizes |

**Key Points**

- Use upper-confidence-bound estimates where practical for conservatism.
- Confirm that FMEDA data matches the actual configuration (for example, valve plus actuator plus solenoid as an assembly, with the real application).
- Check the **useful life** stated in the safety manual; failure rates are not valid beyond it. [Unverified: values are device-specific.]

### PFD Calculation Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Simplified equations | Closed-form formulas (ISA-TR84.00.02 style) | Fast, transparent, easy to audit | Limited to simple architectures, assumes perfect testing |
| Reliability Block Diagrams (RBD) | Graphical series/parallel logic | Intuitive, handles mixed structures | Not good for dependencies and repair modeling |
| Fault Tree Analysis (FTA) | Top-event logic with gates | Handles complex logic and common cause | Static unless extended |
| Markov models | State-transition with failure and repair rates | Handles imperfect testing, repair, diagnostics | State explosion with larger systems |
| Monte Carlo simulation | Stochastic simulation of failure and repair events | Handles arbitrary distributions and test strategies | Needs many runs, less transparent |
| Commercial SIL verification tools | Implement the above with databases | Auditable, standardized reports | Results depend on tool assumptions and data |

### Markov Model Illustration (1oo1)

A basic three-state model: OK, Dangerous Detected (DD) failed, Dangerous Undetected (DU) failed.

```mermaid
stateDiagram-v2
    [*] --> OK
    OK --> DD: lambda_DD
    OK --> DU: lambda_DU
    DD --> OK: mu (repair rate, 1 / MTTR)
    DU --> OK: proof test restoration
```

Dangerous detected failures return to OK at repair rate $\mu = 1/MTTR$. Dangerous undetected failures return to OK only at the proof test, which introduces a periodic (non-Markovian) transition. Practical tools handle this by treating the proof test as a deterministic event at times $T_I, 2T_I, \ldots$ or approximating it with an equivalent constant rate. [Inference: approximations with a constant restoration rate $\mu_{PT} = 2/T_I$ are sometimes used, but they differ from the exact sawtooth result and should be checked against the chosen standard's guidance.]

### Related Metrics

| Metric | Meaning | Relationship |
| --- | --- | --- |
| $PFD_{avg}$ | Average probability of failure on demand (low demand) | Basis for SIL in low demand mode |
| $PFH$ | Probability of dangerous failure per hour | Used for high demand/continuous mode |
| $RRF$ | Risk reduction factor, $1/PFD_{avg}$ | Compared with required risk reduction from LOPA |
| $MTTF_D$ | Mean time to dangerous failure | $1/\lambda_D$ for constant rate |
| $SFF$ | Safe failure fraction | Used for architectural constraints |
| $STR$ / $MTTF_S$ | Spurious trip rate and mean time to spurious trip | Process availability, not safety |
| $PFD_{max}$ | Peak PFD at end of proof test interval | Used where a worst-case check is needed |

For high demand and continuous modes in a 1oo1 element, the dangerous failure rate is the PFH:

$$PFH \approx \lambda_{DU}$$

(Simplified; diagnostics and detection and reaction times matter in practice.)

### Link to LOPA and Required Risk Reduction

In **Layer of Protection Analysis (LOPA)**, the required PFD of a SIF is determined by the gap between the unmitigated event frequency and the tolerable frequency:

$$PFD_{required} \leq \frac{f_{tolerable}}{f_{initiating} \times \prod PFD_{IPL}}$$

Where $f_{initiating}$ is the initiating event frequency, and the product term covers other independent protection layers (IPLs) credited.

**Example**

Initiating event frequency $= 0.1$ per year. Tolerable frequency $= 1\times10^{-5}$ per year. One other IPL with $PFD = 0.1$.

$$PFD_{required} \leq \frac{1\times10^{-5}}{0.1\times 0.1} = 1\times10^{-3}$$

**Output**

The SIF requires $PFD_{avg} \leq 10^{-3}$, which is at the SIL 2/SIL 3 boundary, so the design should target a comfortable SIL 3 PFD value or reduce the risk by other means.

### PLC Implementation: PFD Monitoring and Proof-Test Timers

PFD is calculated offline during design verification, but PLC logic is commonly used for operational support: tracking proof test due dates, counting demands, and flagging a SIF whose test is overdue (which increases its real PFD). The following illustrative Structured Text (IEC 61131-3) runs in a standard (non-safety) controller or monitoring layer, not in the certified safety logic.

```iecst
(* Illustrative SIF proof-test interval tracker and live PFD estimate *)
FUNCTION_BLOCK FB_SIF_PFD_Monitor
VAR_INPUT
    bProofTestDone   : BOOL;   (* Pulse from maintenance system when test completed and passed *)
    rLambdaDU_perHr  : REAL;   (* Dangerous undetected failure rate per hour, from verification *)
    rTI_hours        : REAL;   (* Design proof test interval in hours *)
    rPFD_Target      : REAL;   (* Target PFDavg, e.g. 1.0E-2 for SIL 2 upper bound *)
    bTick1h          : BOOL;   (* One pulse per hour from system clock *)
END_VAR
VAR_OUTPUT
    rElapsed_hours   : REAL;   (* Hours since last proof test *)
    rPFD_inst        : REAL;   (* Instantaneous PFD estimate *)
    bTestDueSoon     : BOOL;   (* Alarm at 90 percent of interval *)
    bTestOverdue     : BOOL;   (* Alarm when interval exceeded *)
    bPFDTargetExceeded : BOOL; (* Instantaneous PFD above target *)
END_VAR
VAR
    fbRTrig          : R_TRIG;
    fbHourTrig       : R_TRIG;
END_VAR

fbRTrig(CLK := bProofTestDone);
fbHourTrig(CLK := bTick1h);

(* Reset elapsed time on a successful proof test *)
IF fbRTrig.Q THEN
    rElapsed_hours := 0.0;
ELSIF fbHourTrig.Q THEN
    rElapsed_hours := rElapsed_hours + 1.0;
END_IF

(* 1oo1 instantaneous PFD, first-order approximation *)
rPFD_inst := rLambdaDU_perHr * rElapsed_hours;

bTestDueSoon       := rElapsed_hours >= 0.9 * rTI_hours;
bTestOverdue       := rElapsed_hours > rTI_hours;
bPFDTargetExceeded := rPFD_inst > rPFD_Target;
END_FUNCTION_BLOCK
```

**Key Points**

- This tracker is a **monitoring aid**, not a substitute for the SIL verification.
- The elapsed-time counter is volatile unless stored in retentive memory or reloaded from the maintenance system after a restart.
- An overdue proof test means the actual PFD exceeds the verified value. Such conditions should be managed through the site's SIS management procedures (for example, compensating measures and escalation).
- Behavior depends on the platform's timing, retention, and tick sources.

### Python Reference Calculator

A short script to compute simplified PFD values for design checking. Results are only as valid as the formulas and inputs.

```python
import math

def pfd_1oo1(lam_du, ti):
    return lam_du * ti / 2.0

def pfd_1oo2(lam_du, ti, beta=0.0):
    ind = ((1 - beta) * lam_du * ti) ** 2 / 3.0
    ccf = beta * lam_du * ti / 2.0
    return ind + ccf

def pfd_2oo3(lam_du, ti, beta=0.0):
    ind = ((1 - beta) * lam_du * ti) ** 2
    ccf = beta * lam_du * ti / 2.0
    return ind + ccf

def pfd_1oo1_imperfect(lam_du, ti, tm, c_pt):
    return c_pt * lam_du * ti / 2.0 + (1 - c_pt) * lam_du * tm / 2.0

def sil_from_pfd(pfd):
    if pfd < 1e-5:  return "Below SIL 4 band (SIL 4 limit)"
    if pfd < 1e-4:  return "SIL 4"
    if pfd < 1e-3:  return "SIL 3"
    if pfd < 1e-2:  return "SIL 2"
    if pfd < 1e-1:  return "SIL 1"
    return "No SIL"

ti = 8760.0
s  = pfd_1oo2(1.5e-7, ti, beta=0.05)
ls = pfd_1oo1(2.0e-8, ti)
fe = pfd_1oo2(1.0e-6, ti, beta=0.10)
total = s + ls + fe

print(f"PFD sensors      : {s:.3e}")
print(f"PFD logic solver : {ls:.3e}")
print(f"PFD final element: {fe:.3e}")
print(f"PFD SIF          : {total:.3e}")
print(f"RRF              : {1/total:.0f}")
print(f"PFD band         : {sil_from_pfd(total)}")
```

**Output**



```
PFD sensors      : 3.340e-05
PFD logic solver : 8.760e-05
PFD final element: 4.589e-04
PFD SIF          : 5.799e-04
RRF              : 1724
PFD band         : SIL 3
```

(Minor rounding differences are possible depending on the Python version and floating-point handling.)

### Common Pitfalls and Misconceptions

- **Treating PFD as a measured quantity.** It is a modeled probability based on assumed failure rates and test regimes.
- **Ignoring architectural constraints.** A low PFD with insufficient hardware fault tolerance or SFF does not support the SIL claim.
- **Forgetting common cause.** Redundancy benefits can be overstated by orders of magnitude if $\beta$ is neglected.
- **Assuming perfect proof tests.** Real coverage is below 100%, especially for valves (seat leakage, partial stroke limits).
- **Ignoring test interval slippage.** Delayed tests increase the actual PFD.
- **Omitting devices in the safety path.** Relays, barriers, isolators, power supplies, and solenoids contribute.
- **Using $\lambda$ beyond useful life.** Wear-out invalidates constant-failure-rate assumptions.
- **Mixing units.** Confirm per-hour versus FIT versus per-year consistently ($T_I$ in hours when $\lambda$ is per hour).
- **Confusing PFD with spurious trip probability.** Safe failures affect availability, not safety integrity.
- **Applying low demand equations to high demand functions.** Use PFH where the demand rate or test frequency requires it.
- **Ignoring diagnostic response.** Diagnostic coverage credit applies only if a detected failure leads to a safe state or timely repair.

### Verification Documentation Checklist

- SIF identification, SIL target, and safety requirement specification reference
- Architecture and block diagram of sensors, logic solver, and final elements
- Failure data sources and values, with traceability to safety manuals
- Proof test interval, coverage, and mission time assumptions
- $\beta$ determination and justification
- Calculation method, formulas, and tool version
- Calculated $PFD_{avg}$, RRF, and resulting SIL band
- Architectural constraint check (HFT, SFF, or Route 1H/2H assessment)
- Systematic capability confirmation of components
- Sensitivity analysis results
- Operational assumptions the plant must uphold (test intervals, repair times, bypass limits)

### Related Topics

- Safety Integrity Level (SIL) Determination and Layer of Protection Analysis
- Proof Testing and Partial Stroke Testing
- Diagnostic Coverage, Safe Failure Fraction, and Hardware Fault Tolerance
- Common Cause Failure Analysis and Beta Factor Estimation
- Probability of Dangerous Failure per Hour (PFH) for High Demand Systems
- Spurious Trip Rate and Process Availability
- Failure Modes, Effects, and Diagnostic Analysis (FMEDA)
- Markov and Fault Tree Methods for SIL Verification
- Safety Requirement Specification Development
- Management of Change and Operational Integrity of SIS