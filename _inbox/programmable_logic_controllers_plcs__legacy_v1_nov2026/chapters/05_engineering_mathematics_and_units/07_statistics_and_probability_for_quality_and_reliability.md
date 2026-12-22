## Statistics and Probability for Quality and Reliability


### Overview

Statistics and probability turn raw plant data into decisions: is the process in control, is a measurement trustworthy, how often will a component fail, and how many spares or how much redundancy is justified. A PLC sits at the point where data is generated, so it can compute many of these quantities online (running mean, standard deviation, control-chart limits, counters of rejects, failure-event timestamps) and pass summaries to a historian, SCADA, or MES.

| Domain | Typical PLC-Related Use |
| --- | --- |
| Statistical process control (SPC) | Fill weight, torque, dimension, temperature control charts |
| Measurement quality | Sensor noise estimation, repeatability, calibration uncertainty |
| Acceptance sampling | Inspect $n$ parts per lot, accept or reject on defect count |
| Reliability | Failure rates, MTBF, MTTR, availability of machines and I/O |
| Safety systems | Probability of failure on demand (PFD) and diversity/redundancy decisions |
| Predictive maintenance | Trend statistics, anomaly thresholds, remaining-life estimates |
| OEE and yield | Defect rates, first-pass yield, scrap statistics |
| Alarm management | Alarm rates, nuisance-alarm statistics, deadband selection |

**Key Points**

- A statistic is only meaningful for a defined population and a stable process. Control charts exist precisely to test that stability.
- Many quality formulas assume approximately normally distributed, independent samples. Autocorrelated (fast-scan) data violates independence and understates variability.
- Reliability numbers (failure rates, MTBF) are statistical averages over populations or long periods. They do not predict when a single unit will fail.
- Calculations in a PLC need care with numeric precision (`REAL` vs. `LREAL`), sample counts, and initialization.

---

### Probability Fundamentals

#### Basic Rules

For events $A$ and $B$:

$$0 \le P(A) \le 1,\qquad P(\bar A) = 1 - P(A)$$



$$P(A \cup B) = P(A) + P(B) - P(A \cap B)$$

For **independent** events:

$$P(A \cap B) = P(A)\,P(B)$$

Conditional probability and Bayes' theorem:

$$P(A\mid B) = \frac{P(A \cap B)}{P(B)},\qquad P(A\mid B) = \frac{P(B\mid A)\,P(A)}{P(B)}$$

**Example 1: Inspection with imperfect detection.** A vision system flags 98 % of defective parts ($P(F\mid D) = 0.98$) and falsely flags 1 % of good parts ($P(F\mid \bar D) = 0.01$). The defect rate is 2 % ($P(D) = 0.02$).

$$P(F) = 0.98(0.02) + 0.01(0.98) = 0.0196 + 0.0098 = 0.0294$$



$$P(D\mid F) = \frac{0.0196}{0.0294} = 0.667$$

Only about two-thirds of flagged parts are actually defective, because good parts greatly outnumber bad ones.

**Output**

```text
P(flag)            = 0.0294
P(defect | flag)   = 0.667
```

#### Random Variables

- **Discrete** random variable: counts (rejects in a lot, number of stops per shift).
- **Continuous** random variable: measurements (weight, temperature, pressure).

The **expected value** (mean) and **variance** are:

$$\mu = E[X] = \sum_i x_i\,p_i\ \ \text{(discrete)},\qquad \sigma^2 = E\big[(X-\mu)^2\big]$$

For a continuous variable with density $f(x)$, replace the sum by $\int x f(x)\,dx$. Useful properties for independent $X$ and $Y$:

$$E[aX + bY] = aE[X] + bE[Y],\qquad \operatorname{Var}(aX + bY) = a^2\operatorname{Var}(X) + b^2\operatorname{Var}(Y)$$

This is the basis of **tolerance stack-up** by root-sum-square: for independent part tolerances, the standard deviation of an assembly is $\sqrt{\sum \sigma_i^2}$ rather than $\sum \sigma_i$.

**Example 2: Stack of three components.** Standard deviations of 0.02, 0.03, and 0.04 mm give:

$$\sigma_{asm} = \sqrt{0.02^2 + 0.03^2 + 0.04^2} = \sqrt{0.0029} = 0.0539\ \text{mm}$$

compared with 0.09 mm for a worst-case arithmetic sum.

---

### Descriptive Statistics

#### Measures of Location and Spread

For $n$ samples $x_1, \dots, x_n$:

$$\bar x = \frac{1}{n}\sum_{i=1}^{n} x_i$$



$$s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar x)^2,\qquad s = \sqrt{s^2}$$



$$\text{Range } R = x_{max} - x_{min}$$

The divisor $n-1$ (Bessel's correction) makes $s^2$ an unbiased estimator of the population variance when estimating from a sample.

Other useful measures:

| Measure | Definition | Use |
| --- | --- | --- |
| Median | Middle value of sorted data | Robust to outliers |
| Mode | Most frequent value | Discrete or binned data |
| Coefficient of variation | $CV = s/\bar x$ | Relative spread across different scales |
| Quartiles / IQR | $Q_3 - Q_1$ | Robust spread, outlier detection |
| Skewness | Asymmetry of the distribution | Detects one-sided drift or truncation |

**Example 3: Fill-weight sample.** Five bottles weigh 498, 502, 500, 499, 501 g.

- $\bar x = 500.0$ g
- Deviations squared: $4, 4, 0, 1, 1$ → sum $=10$
- $s^2 = 10/4 = 2.5$, $s = 1.581$ g
- $R = 4$ g

**Output**

```text
Mean   = 500.00 g
StdDev = 1.581 g
Range  = 4 g
```

#### Running (Online) Mean and Variance

Storing every sample is impractical in a PLC. **Welford's algorithm** updates the mean and variance incrementally and is numerically more stable than the sum-of-squares method:

$$\delta = x_k - \bar x_{k-1},\qquad \bar x_k = \bar x_{k-1} + \frac{\delta}{k},\qquad M_{2,k} = M_{2,k-1} + \delta\,(x_k - \bar x_k)$$



$$s_k^2 = \frac{M_{2,k}}{k-1}\quad (k \ge 2)$$

```iecst
FUNCTION_BLOCK FB_RunningStats
VAR_INPUT
    Sample   : REAL;
    Execute  : BOOL;      // rising edge adds one sample
    Reset    : BOOL;
END_VAR
VAR_OUTPUT
    N        : UDINT;
    Mean     : LREAL;
    StdDev   : LREAL;
    MinVal   : REAL;
    MaxVal   : REAL;
END_VAR
VAR
    M2       : LREAL;
    Delta    : LREAL;
    X        : LREAL;
    ExecPrev : BOOL;
END_VAR

IF Reset THEN
    N := 0; Mean := 0.0; M2 := 0.0; StdDev := 0.0;
    MinVal := 0.0; MaxVal := 0.0;
ELSIF Execute AND NOT ExecPrev THEN
    X := REAL_TO_LREAL(Sample);
    N := N + 1;
    IF N = 1 THEN
        MinVal := Sample; MaxVal := Sample;
    ELSE
        IF Sample < MinVal THEN MinVal := Sample; END_IF;
        IF Sample > MaxVal THEN MaxVal := Sample; END_IF;
    END_IF;
    Delta := X - Mean;
    Mean  := Mean + Delta / UDINT_TO_LREAL(N);
    M2    := M2 + Delta * (X - Mean);
    IF N >= 2 THEN
        StdDev := SQRT(M2 / UDINT_TO_LREAL(N - 1));
    ELSE
        StdDev := 0.0;
    END_IF;
END_IF;
ExecPrev := Execute;
END_FUNCTION_BLOCK
```

**Key Points**

- Use `LREAL` for accumulators. The naive formula $\sum x^2 - n\bar x^2$ subtracts two nearly equal large numbers and loses precision in `REAL`.
- Trigger sampling by an event (one part, one cycle) or a fixed-period timer, and document which.
- For slowly drifting processes, an **exponentially weighted** mean and variance (forgetting factor $\lambda$) tracks recent behavior better than an all-history average:

$$\bar x_k = \bar x_{k-1} + \lambda(x_k - \bar x_{k-1}),\qquad v_k = (1-\lambda)\big[v_{k-1} + \lambda(x_k - \bar x_{k-1})^2\big]$$



---

### Probability Distributions

#### Normal (Gaussian) Distribution

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\exp\!\left[-\frac{(x-\mu)^2}{2\sigma^2}\right]$$

The standardized variable is $z = (x-\mu)/\sigma$. Coverage rules:

| Interval | Fraction Inside | Fraction Outside |
| --- | --- | --- |
| $\mu \pm 1\sigma$ | 68.27 % | 31.73 % |
| $\mu \pm 2\sigma$ | 95.45 % | 4.55 % |
| $\mu \pm 3\sigma$ | 99.73 % | 0.27 % (about 2700 ppm) |
| $\mu \pm 4\sigma$ | 99.994 % | 63 ppm |
| $\mu \pm 6\sigma$ | 99.9999998 % | 0.002 ppm (two-sided) |

Many measurement errors approximate a normal distribution because they sum many small independent effects (central limit theorem). Counts, times to failure, and bounded quantities often do not.

**Example 4: Fill-weight conformance.** Target $500 \pm 5$ g, process $\mu = 500.0$, $\sigma = 1.8$ g. Limits are at $\pm 5/1.8 = \pm 2.78\sigma$.

- $P(|z| > 2.78) \approx 0.0054$, so about 0.54 % (5400 ppm) of bottles fall out of tolerance.

#### Sampling Distribution of the Mean

The mean of $n$ independent samples has standard deviation (the **standard error**):

$$\sigma_{\bar x} = \frac{\sigma}{\sqrt{n}}$$

Averaging 16 readings reduces random noise by a factor of 4. Systematic (bias) errors are not reduced by averaging.

#### Binomial Distribution

For $n$ independent trials, each with success (here, defect) probability $p$:

$$P(X = k) = \binom{n}{k}p^k(1-p)^{n-k},\qquad E[X] = np,\quad \operatorname{Var}(X) = np(1-p)$$

**Example 5: Sampling inspection.** A sample of $n = 20$ from a process with $p = 0.03$ defective. Probability of zero defects:

$$P(X = 0) = 0.97^{20} = 0.544$$

Probability of at least one defect: $1 - 0.544 = 0.456$.

#### Poisson Distribution

For rare events occurring at a mean rate $\lambda$ per interval (defects per panel, stops per shift):

$$P(X = k) = \frac{\lambda^k e^{-\lambda}}{k!},\qquad E[X] = \operatorname{Var}(X) = \lambda$$

**Example 6: Machine stops.** Average of 2 micro-stops per shift ($\lambda = 2$). Probability of zero stops: $e^{-2} = 0.135$. Probability of more than 4: $1 - \sum_{k=0}^{4}P(k) = 1 - 0.947 = 0.053$.

The Poisson distribution approximates the binomial when $n$ is large and $p$ is small, with $\lambda = np$.

#### Exponential Distribution

Time between random (memoryless) events, such as failures with constant hazard rate $\lambda$:

$$f(t) = \lambda e^{-\lambda t},\qquad R(t) = e^{-\lambda t},\qquad E[T] = \frac{1}{\lambda}$$

#### Weibull Distribution

A flexible life distribution with shape $\beta$ and scale (characteristic life) $\eta$:

$$R(t) = \exp\!\left[-\left(\frac{t}{\eta}\right)^{\beta}\right],\qquad h(t) = \frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$$

| Shape $\beta$ | Hazard Behavior | Typical Meaning |
| --- | --- | --- |
| $< 1$ | Decreasing | Infant mortality (defects, installation errors) |
| $= 1$ | Constant | Random failures (reduces to exponential) |
| $> 1$ | Increasing | Wear-out (bearings, relays, contactors) |

At $t = \eta$, $R = e^{-1} = 0.368$ regardless of $\beta$, so 63.2 % of units have failed by the characteristic life.

#### Distribution Selection Summary

| Situation | Candidate Distribution |
| --- | --- |
| Measurement noise, dimensions | Normal |
| Defective count in a fixed sample | Binomial |
| Event count per unit time or area | Poisson |
| Time between random failures | Exponential |
| Wear-out and mixed life behavior | Weibull |
| Small-sample inference about a mean | Student's $t$ |
| Variance and goodness-of-fit tests | Chi-square |

---

### Statistical Process Control (SPC)

SPC separates **common-cause** variation (inherent noise) from **special-cause** variation (a change that needs investigation), using control limits calculated from the process itself, not from the specification.

#### Variables Charts: $\bar X$–R and $\bar X$–S

Collect subgroups of size $n$ (typically 4–5) at regular intervals. For $k$ subgroups, compute the grand mean $\bar{\bar x}$ and the mean range $\bar R$.

$$\text{UCL}_{\bar X} = \bar{\bar x} + A_2\bar R,\qquad \text{LCL}_{\bar X} = \bar{\bar x} - A_2\bar R$$



$$\text{UCL}_R = D_4\bar R,\qquad \text{LCL}_R = D_3\bar R$$

Standard constants:

| $n$ | $A_2$ | $D_3$ | $D_4$ | $d_2$ |
| --- | --- | --- | --- | --- |
| 2 | 1.880 | 0 | 3.267 | 1.128 |
| 3 | 1.023 | 0 | 2.574 | 1.693 |
| 4 | 0.729 | 0 | 2.282 | 2.059 |
| 5 | 0.577 | 0 | 2.114 | 2.326 |
| 6 | 0.483 | 0 | 2.004 | 2.534 |
| 7 | 0.419 | 0.076 | 1.924 | 2.704 |
| 8 | 0.373 | 0.136 | 1.864 | 2.847 |
| 10 | 0.308 | 0.223 | 1.777 | 3.078 |

The within-subgroup standard deviation is estimated as $\hat\sigma = \bar R / d_2$.

**Example 7: Torque control chart.** Subgroups of $n = 5$, with $\bar{\bar x} = 24.80$ N·m and $\bar R = 1.20$ N·m.

- $\text{UCL}_{\bar X} = 24.80 + 0.577(1.20) = 25.49$ N·m
- $\text{LCL}_{\bar X} = 24.80 - 0.692 = 24.11$ N·m
- $\text{UCL}_R = 2.114 \times 1.20 = 2.54$ N·m; $\text{LCL}_R = 0$
- $\hat\sigma = 1.20/2.326 = 0.516$ N·m

**Output**

```text
Xbar UCL = 25.49   CL = 24.80   LCL = 24.11
R    UCL = 2.54    CL = 1.20    LCL = 0
sigma_hat = 0.516
```

#### Individuals Chart (I–MR)

When only one measurement is available per period, use the moving range $MR_i = |x_i - x_{i-1}|$:

$$\text{UCL} = \bar x + 2.66\,\overline{MR},\qquad \text{LCL} = \bar x - 2.66\,\overline{MR},\qquad \text{UCL}_{MR} = 3.267\,\overline{MR}$$

Here $2.66 = 3/d_2$ with $d_2 = 1.128$.

#### Attribute Charts

| Chart | Monitors | Center Line | Control Limits |
| --- | --- | --- | --- |
| $p$ | Fraction defective (variable $n$) | $\bar p$ | $\bar p \pm 3\sqrt{\bar p(1-\bar p)/n}$ |
| $np$ | Number defective (constant $n$) | $n\bar p$ | $n\bar p \pm 3\sqrt{n\bar p(1-\bar p)}$ |
| $c$ | Defects per unit (constant area) | $\bar c$ | $\bar c \pm 3\sqrt{\bar c}$ |
| $u$ | Defects per unit (variable area) | $\bar u$ | $\bar u \pm 3\sqrt{\bar u/n}$ |

A negative lower limit is set to zero.

**Example 8: $p$ chart.** Average reject fraction $\bar p = 0.04$ with samples of $n = 200$:

$$\sigma_p = \sqrt{\frac{0.04 \times 0.96}{200}} = 0.01386$$



$$\text{UCL} = 0.04 + 3(0.01386) = 0.0816,\qquad \text{LCL} = 0.04 - 0.0416 = -0.0016 \to 0$$

#### Rules for Detecting Out-of-Control Behavior

Widely used run rules (Western Electric / Nelson style):

| Rule | Signal |
| --- | --- |
| 1 | One point beyond $3\sigma$ |
| 2 | Two of three consecutive points beyond $2\sigma$ on the same side |
| 3 | Four of five consecutive points beyond $1\sigma$ on the same side |
| 4 | Eight (or nine) consecutive points on one side of the center line |
| 5 | Six consecutive points steadily increasing or decreasing |

Each added rule increases sensitivity but also increases the false-alarm rate. With only the $3\sigma$ rule on a normal, stable process, the false-alarm probability per point is about 0.27 %, giving an average run length (ARL) of roughly 370 points between false alarms.

#### EWMA and CUSUM Charts for Small Shifts

Shewhart charts are slow to detect small sustained shifts. The **EWMA** statistic

$$z_k = \lambda x_k + (1-\lambda)z_{k-1},\quad z_0 = \mu_0$$



$$\text{Limits: } \mu_0 \pm L\,\sigma\sqrt{\frac{\lambda}{2-\lambda}\Big[1 - (1-\lambda)^{2k}\Big]}$$

(typical $\lambda = 0.05$–$0.25$, $L \approx 2.7$–$3$) responds to small drifts. A one-sided **CUSUM** accumulates deviation from target:

$$C^{+}_k = \max\big[0,\ C^{+}_{k-1} + (x_k - \mu_0 - K)\big]$$

with an alarm when $C^+_k$ exceeds a decision interval $H$. [Inference] Common starting choices are $K = 0.5\sigma$ and $H = 4\sigma$ to $5\sigma$; tune against the actual process and acceptable false-alarm rate.

#### Structured Text: Subgroup Control Chart Evaluation

```iecst
FUNCTION_BLOCK FB_XbarRChart
VAR_INPUT
    Sample    : REAL;
    Strobe    : BOOL;           // rising edge: add one reading to the subgroup
    ResetAll  : BOOL;
    A2        : REAL := 0.577;  // constants for subgroup size n = 5
    D4        : REAL := 2.114;
    D3        : REAL := 0.0;
    D2        : REAL := 2.326;
END_VAR
VAR_OUTPUT
    XbarCL, XbarUCL, XbarLCL : REAL;
    RCL, RUCL, RLCL          : REAL;
    SigmaHat                 : REAL;
    OutOfControl             : BOOL;
    Ready                    : BOOL;   // limits established
END_VAR
VAR CONSTANT
    N         : INT := 5;
    K_MAX     : INT := 25;      // subgroups used to compute limits
END_VAR
VAR
    Buf       : ARRAY[1..5] OF REAL;
    Cnt       : INT;
    I         : INT;
    SubMean   : REAL;
    SubRange  : REAL;
    MinV, MaxV: REAL;
    SumMean   : LREAL;
    SumRange  : LREAL;
    NSub      : INT;
    StrobePrev: BOOL;
END_VAR

IF ResetAll THEN
    Cnt := 0; NSub := 0; SumMean := 0.0; SumRange := 0.0;
    Ready := FALSE; OutOfControl := FALSE;
ELSIF Strobe AND NOT StrobePrev THEN
    Cnt := Cnt + 1;
    Buf[Cnt] := Sample;
    IF Cnt = N THEN
        SubMean := 0.0; MinV := Buf[1]; MaxV := Buf[1];
        FOR I := 1 TO N DO
            SubMean := SubMean + Buf[I];
            IF Buf[I] < MinV THEN MinV := Buf[I]; END_IF;
            IF Buf[I] > MaxV THEN MaxV := Buf[I]; END_IF;
        END_FOR;
        SubMean  := SubMean / INT_TO_REAL(N);
        SubRange := MaxV - MinV;
        Cnt := 0;

        IF NOT Ready THEN                      // Phase I: establish limits
            NSub := NSub + 1;
            SumMean  := SumMean  + REAL_TO_LREAL(SubMean);
            SumRange := SumRange + REAL_TO_LREAL(SubRange);
            IF NSub >= K_MAX THEN
                XbarCL  := LREAL_TO_REAL(SumMean / INT_TO_LREAL(NSub));
                RCL     := LREAL_TO_REAL(SumRange / INT_TO_LREAL(NSub));
                XbarUCL := XbarCL + A2 * RCL;
                XbarLCL := XbarCL - A2 * RCL;
                RUCL    := D4 * RCL;
                RLCL    := D3 * RCL;
                SigmaHat := RCL / D2;
                Ready := TRUE;
            END_IF;
        ELSE                                   // Phase II: monitor
            OutOfControl := (SubMean > XbarUCL) OR (SubMean < XbarLCL)
                            OR (SubRange > RUCL) OR (SubRange < RLCL);
        END_IF;
    END_IF;
END_IF;
StrobePrev := Strobe;
END_FUNCTION_BLOCK
```

**Key Points**

- **Phase I** (establishing limits from at least 20–25 subgroups of a stable process) and **Phase II** (ongoing monitoring) must be kept distinct. Limits recomputed continuously from the data being monitored hide the very shifts the chart is meant to detect.
- Retain the limits in retentive memory and document when they were last recalculated and why.
- Check the range chart first: an unstable range invalidates the $\bar X$ limits.
- Control limits are not specification limits. A process can be in control and still produce nonconforming product.

---

### Process Capability

Capability compares the natural spread of a stable process with the specification limits (USL, LSL).

$$C_p = \frac{USL - LSL}{6\sigma}$$



$$C_{pk} = \min\!\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

$C_p$ measures potential capability (spread only). $C_{pk}$ also penalizes an off-center mean. Using long-term overall standard deviation instead of within-subgroup sigma gives the performance indices $P_p$ and $P_{pk}$.

| $C_{pk}$ | Approximate Meaning (normal, stable, centered) |
| --- | --- |
| 0.67 | About 4.55 % nonconforming (≈ $\pm 2\sigma$ to nearest limit) |
| 1.00 | About 0.27 % (2700 ppm) |
| 1.33 | About 63 ppm |
| 1.67 | About 0.6 ppm |
| 2.00 | About 0.002 ppm (Six Sigma design, before any 1.5σ shift convention) |

Typical customer requirements of $C_{pk} \ge 1.33$ are common, though required values vary by industry and contract. [Inference]

**Example 9: Torque capability.** Specification $24.0$ to $26.0$ N·m... widened for demonstration to $23.0$–$27.0$ N·m; $\mu = 24.8$, $\sigma = 0.516$.

- $C_p = (27.0 - 23.0)/(6 \times 0.516) = 4.0/3.096 = 1.292$
- $C_{pu} = (27.0 - 24.8)/(3 \times 0.516) = 1.421$
- $C_{pl} = (24.8 - 23.0)/(3 \times 0.516) = 1.163$
- $C_{pk} = \min(1.421, 1.163) = 1.163$

The process is slightly off-center toward the lower limit; re-centering to $25.0$ would raise $C_{pk}$ to about $1.29$.

**Output**

```text
Cp  = 1.29
Cpk = 1.16
```

**Key Points**

- The formulas assume normality and statistical stability. Non-normal data (for example, a one-sided process such as flatness) needs a transformation or a percentile-based method.
- Measurement system variation is included in observed sigma; a poor gauge understates capability.

---

### Measurement System Quality and Uncertainty

#### Repeatability, Reproducibility, and Resolution

- **Repeatability**: variation when one operator or sensor repeats the same measurement under identical conditions.
- **Reproducibility**: variation across operators, setups, or instruments.
- **Resolution**: smallest detectable change (for a 16-bit ADC spanning 4–20 mA, $16\ \text{mA}/65536 = 0.244\ \mu\text{A}$ per count).

A common guideline for gauge studies (Gauge R&R) is that measurement variation should be under about 10 % of the tolerance (good) or 30 % (marginal). [Inference] Acceptance criteria are application- and customer-specific.

#### Combining Uncertainty Sources

For independent standard uncertainties $u_i$:

$$u_c = \sqrt{u_1^2 + u_2^2 + \dots + u_m^2}$$

Expanded uncertainty with coverage factor $k$ (commonly $k = 2$ for about 95 % coverage under normality): $U = k\,u_c$.

**Example 10: Analog loop uncertainty.** A transmitter ($\pm 0.10\ \%$ of span, taken as a standard uncertainty of 0.06 %), an analog input card (0.05 %), and a scaling/resolution contribution (0.02 %):

$$u_c = \sqrt{0.06^2 + 0.05^2 + 0.02^2} = \sqrt{0.0065} = 0.0806\ \%$$



$$U = 2 \times 0.0806 = 0.161\ \%\ \text{of span}$$

For a 0–10 bar span, that is $\pm 0.016$ bar.

#### Confidence Intervals

For the mean of $n$ samples with unknown $\sigma$, using Student's $t$:

$$\bar x \pm t_{\alpha/2,\,n-1}\,\frac{s}{\sqrt{n}}$$

Selected $t$ values for a 95 % two-sided interval: $n-1 = 4$: 2.776; $9$: 2.262; $19$: 2.093; $29$: 2.045; $\infty$: 1.960.

**Example 11:** From Example 3 ($n = 5$, $\bar x = 500.0$, $s = 1.581$): half-width $= 2.776 \times 1.581/\sqrt{5} = 1.963$ g, so the 95 % interval for the true mean is $498.04$ to $501.96$ g.

#### Hypothesis Testing Basics

A hypothesis test compares an observed statistic with what random variation alone would produce. The **significance level** $\alpha$ is the accepted false-alarm probability (Type I error); $\beta$ is the probability of missing a real change (Type II error); power is $1-\beta$. Control charts are a continuous application of this idea.

#### Sample Size for a Mean

To estimate a mean within $\pm E$ at about 95 % confidence with a known or estimated $\sigma$:

$$n \approx \left(\frac{1.96\,\sigma}{E}\right)^2$$

**Example 12:** $\sigma = 1.8$ g, desired $E = 0.5$ g: $n = (1.96 \times 1.8/0.5)^2 = 49.8 \to 50$ samples.

#### Noise Filtering by Averaging

Averaging $N$ independent readings reduces random noise standard deviation by $\sqrt{N}$. A noisy input with $\sigma = 0.08$ °C averaged over $N = 16$ readings has $\sigma_{avg} = 0.02$ °C, at the cost of $N \times T_{sample}$ response time. Readings must be independent for this to hold; oversampled readings that are correlated (for example, from a slow sensor sampled every scan) give smaller improvement. [Inference]

---

### Reliability Engineering

#### Core Definitions

| Term | Definition |
| --- | --- |
| Reliability $R(t)$ | Probability of surviving to time $t$ without failure |
| Failure probability $F(t)$ | $1 - R(t)$ |
| Hazard (failure) rate $h(t)$ | Instantaneous failure rate given survival to $t$ |
| MTTF | Mean time to failure (non-repairable items) |
| MTBF | Mean time between failures (repairable items) |
| MTTR | Mean time to repair |
| Availability $A$ | Fraction of time the item is operational |
| FIT | Failures in time: 1 failure per $10^9$ device-hours |

#### Constant Failure Rate Model

$$R(t) = e^{-\lambda t},\qquad MTBF = \frac{1}{\lambda},\qquad \lambda = \frac{\text{number of failures}}{\text{total operating time}}$$

Important consequences:

- At $t = MTBF$, reliability is $e^{-1} = 36.8\ \%$. An MTBF of 100,000 h does **not** mean units last 100,000 h; it means a **population** averages one failure per 100,000 operating hours during the constant-rate period.
- Time to 10 % failure: $t_{10} = -\ln(0.9)/\lambda = 0.105 \times MTBF$.

**Example 13: I/O module reliability.** A digital output module has $\lambda = 200\ \text{FIT} = 2\times 10^{-7}\ \text{h}^{-1}$ (MTBF = 5,000,000 h). For one year (8760 h):

$$R = e^{-2\times10^{-7}\times 8760} = e^{-0.001752} = 0.99825$$

The failure probability for one module in a year is about 0.175 %. For a rack with 40 such modules in series (any failure matters): $R_{rack} = 0.99825^{40} = 0.932$, so roughly 6.8 % chance of at least one module failure per year.

**Output**

```text
R(1 year, 1 module) = 0.99825
R(1 year, 40 modules in series) = 0.932
```

#### The Bathtub Curve

The hazard rate of many populations passes through three regions: decreasing (early/infant failures), approximately constant (useful life), and increasing (wear-out). The constant-rate formulas apply only to the middle region. Burn-in or run-in testing removes infant failures; preventive replacement addresses wear-out.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 280" width="560" height="280" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Bathtub Curve of Failure Rate (svg_diagram)</text>
<line x1="60" y1="230" x2="520" y2="230" stroke-width="1.5" />
<line x1="60" y1="230" x2="60" y2="45" stroke-width="1.5" />
<text x="440" y="254" fill="currentColor" stroke="none">Operating time</text>
<text x="14" y="40" fill="currentColor" stroke="none">h(t)</text>
<path d="M60 70 C 90 150, 130 195, 190 200 L 390 200 C 440 198, 475 150, 505 70" stroke-width="3" />
<line x1="190" y1="230" x2="190" y2="60" stroke-dasharray="5 4" stroke-width="1" />
<line x1="390" y1="230" x2="390" y2="60" stroke-dasharray="5 4" stroke-width="1" />
<text x="72" y="105" fill="currentColor" stroke="none">Infant</text>
<text x="72" y="121" fill="currentColor" stroke="none">mortality</text>
<text x="72" y="137" fill="currentColor" stroke="none">(beta &lt; 1)</text>
<text x="235" y="180" fill="currentColor" stroke="none">Useful life (beta = 1)</text>
<text x="235" y="196" fill="currentColor" stroke="none">constant hazard</text>
<text x="415" y="105" fill="currentColor" stroke="none">Wear-out</text>
<text x="415" y="121" fill="currentColor" stroke="none">(beta &gt; 1)</text>
</svg>

#### Repairable Systems: MTBF, MTTR, and Availability

$$A_{inherent} = \frac{MTBF}{MTBF + MTTR}$$

**Example 14: Packaging line.** MTBF = 120 h, MTTR = 1.5 h:

$$A = \frac{120}{121.5} = 0.9877\ (98.77\ \%)$$

Reducing MTTR to 0.75 h gives $A = 120/120.75 = 99.38\ \%$, which halves the downtime fraction. Spare parts, diagnostics, and clear alarm messages in the PLC/HMI directly reduce MTTR.

OEE availability, performance, and quality factors combine multiplicatively:

$$OEE = A \times P \times Q$$

Example: $A = 0.90$, $P = 0.95$, $Q = 0.99$ → $OEE = 0.846$ (84.6 %).

#### Reliability Block Diagrams

**Series** (all must work):

$$R_{sys} = \prod_{i=1}^{n} R_i$$

**Parallel** (redundant; at least one must work):

$$R_{sys} = 1 - \prod_{i=1}^{n}(1 - R_i)$$

**k-out-of-n** with identical independent units of reliability $r$:

$$R_{sys} = \sum_{j=k}^{n}\binom{n}{j}r^{j}(1-r)^{n-j}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 260" width="600" height="260" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Series and Parallel Reliability Blocks (svg_diagram)</text>
<text x="20" y="60" fill="currentColor" stroke="none">Series: R = R1 x R2 x R3</text>
<line x1="20" y1="90" x2="60" y2="90" />
<rect x="60" y="72" width="70" height="36" />
<text x="84" y="95" fill="currentColor" stroke="none">R1</text>
<line x1="130" y1="90" x2="170" y2="90" />
<rect x="170" y="72" width="70" height="36" />
<text x="194" y="95" fill="currentColor" stroke="none">R2</text>
<line x1="240" y1="90" x2="280" y2="90" />
<rect x="280" y="72" width="70" height="36" />
<text x="304" y="95" fill="currentColor" stroke="none">R3</text>
<line x1="350" y1="90" x2="390" y2="90" />
<text x="20" y="150" fill="currentColor" stroke="none">Parallel: R = 1 - (1-R1)(1-R2)</text>
<line x1="20" y1="205" x2="80" y2="205" />
<line x1="80" y1="172" x2="80" y2="238" />
<line x1="80" y1="172" x2="120" y2="172" />
<line x1="80" y1="238" x2="120" y2="238" />
<rect x="120" y="154" width="70" height="36" />
<text x="144" y="177" fill="currentColor" stroke="none">R1</text>
<rect x="120" y="220" width="70" height="36" />
<text x="144" y="243" fill="currentColor" stroke="none">R2</text>
<line x1="190" y1="172" x2="230" y2="172" />
<line x1="190" y1="238" x2="230" y2="238" />
<line x1="230" y1="172" x2="230" y2="238" />
<line x1="230" y1="205" x2="290" y2="205" />
</svg>

**Example 15: Series versus redundant sensors.** Each transmitter has $R = 0.98$ over the mission period.

- Single sensor: $R = 0.98$
- Two in parallel (either one sufficient): $R = 1 - 0.02^2 = 0.9996$
- 2-out-of-3 voting: $R = 3(0.98)^2(0.02) + (0.98)^3 = 0.057624 + 0.941192 = 0.998816$

2oo3 voting tolerates one failure with a lower spurious-trip rate than 1oo2, but a higher chance of a dangerous undetected failure than 1oo2 in a safety function. The best architecture depends on whether failing safe or failing available matters more. [Inference]

**Output**

```text
R single      = 0.98
R 1oo2 (OR)   = 0.9996
R 2oo3        = 0.998816
```

**Key Points**

- Parallel redundancy formulas assume independent failures. Common-cause failures (shared power supply, same design fault, same environment) limit the benefit; safety standards apply a beta-factor for this.
- A system's real reliability is often limited by the least reliable series elements: field devices, connectors, and power supplies, not the CPU.

#### Weibull Analysis

For $n$ failure times, the Weibull parameters can be estimated by median-rank regression. Rank the failures $i = 1, \dots, n$, estimate $F_i \approx (i - 0.3)/(n + 0.4)$ (Benard's approximation), then fit the straight line

$$\ln\!\big[-\ln(1 - F)\big] = \beta\ln t - \beta\ln\eta$$

The slope is $\beta$; $\eta$ follows from the intercept. Maximum-likelihood fitting is more accurate with censored (still-running) units. [Inference] Small samples (below about 10 failures) give wide uncertainty on $\beta$ and $\eta$.

**Example 16: Contactor life.** Weibull with $\beta = 2.5$, $\eta = 1.2\times10^6$ cycles.

- $R(5\times10^5) = \exp[-(0.4167)^{2.5}] = \exp(-0.1121) = 0.894$
- $B_{10}$ life (10 % failed): $t = \eta(-\ln 0.9)^{1/\beta} = 1.2\times10^6 \times (0.10536)^{0.4} = 1.2\times10^6 \times 0.4034 = 4.84\times10^5$ cycles

PLCs can count switching cycles to drive wear-based maintenance: replace at a fraction of $B_{10}$ rather than waiting for failure.

#### Confidence on Failure Rate (Chi-Square)

For a time-terminated test with $r$ failures in total accumulated time $T$, the one-sided lower confidence bound on MTBF at confidence $1-\alpha$ is

$$MTBF_{lower} = \frac{2T}{\chi^2_{\alpha,\,2r+2}}$$

For zero failures, the 60 % lower bound is $MTBF \ge T/0.916$ and the 90 % lower bound is $MTBF \ge T/2.303$. This is why long failure-free operating time is required to demonstrate a high MTBF with confidence. [Inference] Standards and vendors may use different conventions (for example, 60 % confidence for data-sheet MTBF).

#### Safety-Related Reliability Metrics

For low-demand safety functions, the probability of failure on demand for a simple 1oo1 channel with dangerous undetected failure rate $\lambda_{DU}$ and proof-test interval $T_1$ is approximately

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_1}{2}$$

**Example 17:** $\lambda_{DU} = 2\times10^{-6}\ \text{h}^{-1}$, $T_1 = 8760$ h (annual proof test): $PFD_{avg} \approx 2\times10^{-6}\times 8760/2 = 8.76\times10^{-3}$.

Under IEC 61508, an average PFD in the range $10^{-2}$ to $10^{-1}$ corresponds to SIL 1, $10^{-3}$ to $10^{-2}$ to SIL 2, and so on; the exact classification also depends on architecture constraints, systematic capability, and diagnostic coverage. Safety calculations should follow the applicable standard and be performed by qualified personnel using validated data and tools.

---

### Maintenance and Condition Statistics

| Metric | Formula | Use |
| --- | --- | --- |
| MTBF | $T_{operating}/N_{failures}$ | Repairable-machine reliability |
| MTTR | $\sum t_{repair}/N_{repairs}$ | Maintainability |
| Failure count rate | $N/T$ | Pareto of causes |
| Pareto | Rank causes by frequency or downtime | Focus improvement |
| Z-score anomaly | $z = (x - \bar x)/s$ | Flag outlier vibration or current readings |
| Trend (slope) | Linear regression slope of a condition variable | Predict time to threshold |

**Example 18: Remaining-life projection.** Bearing vibration velocity is $2.0$ mm/s and rising at $0.15$ mm/s per week; the alarm limit is $4.5$ mm/s. Time to limit: $(4.5 - 2.0)/0.15 = 16.7$ weeks. [Inference] This assumes the trend stays linear; degradation often accelerates, so projections should be re-computed regularly and treated as estimates.

#### Linear Regression and Correlation

For paired data, the least-squares line $y = a + bx$ has

$$b = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sum (x_i - \bar x)^2},\qquad a = \bar y - b\bar x$$

The correlation coefficient $r$ (between $-1$ and $+1$) measures linear association. Correlation does not establish causation, and a large $r$ can come from a shared trend or a lurking variable.

```iecst
// Slope of y vs sample index over a window of N points (uniform spacing)
SumX := 0.0; SumY := 0.0; SumXY := 0.0; SumXX := 0.0;
FOR I := 0 TO N - 1 DO
    X := INT_TO_LREAL(I);
    Y := REAL_TO_LREAL(Window[I]);
    SumX  := SumX  + X;
    SumY  := SumY  + Y;
    SumXY := SumXY + X * Y;
    SumXX := SumXX + X * X;
END_FOR;
Den := INT_TO_LREAL(N) * SumXX - SumX * SumX;
IF ABS(Den) > 1.0E-12 THEN
    Slope := (INT_TO_LREAL(N) * SumXY - SumX * SumY) / Den;   // units per sample
END_IF;
```

---

### Acceptance Sampling

A single-sampling plan is defined by sample size $n$ and acceptance number $c$: inspect $n$ items from a lot and accept if the number of defectives is $\le c$.

The **operating characteristic (OC) curve** gives the probability of acceptance as a function of the true defect fraction $p$:

$$P_a(p) = \sum_{k=0}^{c}\binom{n}{k}p^k(1-p)^{n-k}$$

**Example 19:** Plan $n = 50$, $c = 1$.

- At $p = 0.01$: $P_a = 0.99^{50} + 50(0.01)(0.99)^{49} = 0.605 + 0.306 = 0.911$
- At $p = 0.05$: $P_a = 0.95^{50} + 50(0.05)(0.95)^{49} = 0.0769 + 0.2025 = 0.279$
- At $p = 0.10$: $P_a = 0.9^{50} + 50(0.1)(0.9)^{49} = 0.0052 + 0.0286 = 0.034$

The plan accepts good lots (1 % defective) 91 % of the time and bad lots (10 % defective) only 3 %. The producer's risk $\alpha$ and consumer's risk $\beta$ are set by choosing $n$ and $c$. Standard tables (for example, ISO 2859 / ANSI Z1.4 for attributes) provide ready-made plans.

A PLC can automate the sample selection (every $N$th part or random pick), count defects, and issue the lot disposition.

---

### Analysis and Decision Workflow

```mermaid
flowchart TD
    A["Define characteristic, units, spec limits"] --> B["Validate measurement system: resolution, repeatability"]
    B --> C["Collect baseline data in rational subgroups"]
    C --> D{"Process stable?"}
    D -- "No" --> E["Find and remove special causes"]
    E --> C
    D -- "Yes" --> F["Establish control limits (Phase I)"]
    F --> G["Assess capability: Cp, Cpk"]
    G --> H{"Capable?"}
    H -- "No" --> I["Re-center or reduce variation"]
    I --> C
    H -- "Yes" --> J["Monitor with control chart (Phase II)"]
    J --> K{"Signal?"}
    K -- "Yes" --> L["Alarm, containment, root-cause investigation"]
    L --> J
    K -- "No" --> J
    J --> M["Log failures, repairs, counts for reliability analysis"]
    M --> N["Update MTBF, MTTR, Weibull parameters, maintenance plan"]
```

---

### Practical Implementation in a PLC

#### Data Collection Design

| Decision | Recommendation |
| --- | --- |
| Sampling trigger | Per part, per cycle, or fixed time interval; avoid sampling at a rate that aliases with the process cycle |
| Subgroup definition | Items produced close together under the same conditions (same shift, same tool) so within-subgroup variation reflects only common causes |
| Time-stamping | Store timestamps with each subgroup for later correlation with events |
| Data type | `REAL` for readings, `LREAL` for accumulators, `UDINT`/`LINT` for counts |
| Retention | Place limits, counts, and cumulative sums in retentive memory |
| Offloading | Pass subgroup statistics to a historian or database; keep the PLC calculation light |

#### Where to Compute

| Location | Suited For |
| --- | --- |
| PLC | Real-time limits, interlocks, short windows, counters, simple SPC rules |
| SCADA / historian | Long-term trends, capability studies, Pareto analysis |
| MES / analytics server | Weibull fitting, multivariate analysis, large datasets |

[Inference] Heavy numerical work (matrix operations, iterative fitting, large sorts) is generally better run off-controller; confirm execution-time impact on the target CPU before adding it to a fast task.

#### Handling Special Situations

- **Startup and changeover data**: exclude from baseline calculations using a state flag.
- **Missing or invalid readings**: validate quality bits and ranges before adding to statistics; one bad value (for example, an open-circuit analog input) can destroy a mean and variance.
- **Outlier handling**: flag rather than silently discard; investigate the cause.
- **Counter rollover**: use 32- or 64-bit counters for lifetime cycle counts, and keep a separate retentive total.

---

### Verification and Test Vectors

| Test | Input | Expected Result |
| --- | --- | --- |
| Mean | 498, 502, 500, 499, 501 | 500.0 |
| Sample std. dev. | same data | 1.581 |
| Running stats vs. batch | Feed 1000 samples into `FB_RunningStats` and compare with a spreadsheet | Agree to within float tolerance |
| Welford stability | 1,000,000 values near $10^6$ with $\sigma = 1$ | Std. dev. stays near 1 (naive sum-of-squares in `REAL` fails) |
| $X$-bar limits | $\bar{\bar x}=24.80$, $\bar R=1.20$, $n=5$ | UCL 25.49, LCL 24.11 |
| $p$-chart limits | $\bar p = 0.04$, $n=200$ | UCL 0.0816, LCL 0 |
| $C_{pk}$ | $\mu=24.8$, $\sigma=0.516$, 23.0–27.0 | 1.16 |
| Exponential reliability | $\lambda=10^{-5}$ /h, $t=10^5$ h | $R = 0.368$ |
| Series reliability | $R_i = 0.99$, $n = 10$ | $0.904$ |
| 2oo3 voting | $r = 0.98$ | $0.998816$ |
| Availability | MTBF 120 h, MTTR 1.5 h | 98.77 % |
| Out-of-control signal | Inject a point at $\bar{\bar x} + 4\sigma$ | Rule 1 triggers |
| Run rule | Inject 8 consecutive points above the center line | Rule 4 triggers |
| Reset behavior | Assert reset, then new data | Counts and sums restart cleanly |

Recommended additional checks:

- Replay recorded plant data through the PLC logic and compare the outputs against a statistical package.
- Simulate a step shift of $1\sigma$ and $2\sigma$ in the mean and verify detection delays are consistent with theory.
- Check behavior at power cycle: retained limits restored, partial subgroup discarded or restored by design.
- Confirm the block executes with the same period as assumed in any time-based statistic.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using specification limits as control limits | Charts miss real shifts or flag normal variation | Compute control limits from process data |
| Recomputing limits from the data being monitored | Shifts become part of the baseline | Freeze limits after Phase I; revise deliberately |
| Computing $C_{pk}$ on an unstable process | Number is meaningless | Establish stability first |
| Assuming normality for skewed or bounded data | Wrong tail probabilities and ppm | Check the distribution; transform or use appropriate models |
| Treating autocorrelated, fast-sampled data as independent | Control limits too tight, many false alarms | Subsample, use an I–MR or time-series approach |
| Naive variance formula in `REAL` | Negative or inaccurate variance | Use Welford's algorithm with `LREAL` |
| Interpreting MTBF as expected life of a single unit | Unrealistic replacement planning | Use Weibull and wear-out data for life; MTBF applies to the constant-rate period |
| Ignoring common-cause failures in redundant designs | Overstated reliability | Apply beta-factor; use diverse designs and separate supplies |
| Mixing operating hours and calendar hours | Failure rates wrong by a large factor | Define the time basis explicitly |
| Averaging out bias | Systematic error remains | Calibrate; averaging reduces random noise only |
| Small sample sizes | Wide confidence intervals, unstable estimates | Increase $n$ or report intervals |
| Including startup, jams, or changeover data | Inflated variance and false alarms | Gate data collection with machine-state flags |
| No time-stamp or batch identification | Out-of-control events cannot be traced | Record timestamps, shift, and product ID |
| Chasing every point (tampering) | Added variability | Act only on valid signals |
| Using Z-score alarms on non-stationary data | Frequent nuisance alarms | Use adaptive baselines or recalculated windows |

---

**Conclusion**

Statistics and probability give PLC-based systems a disciplined way to judge process stability, product quality, measurement trust, and equipment reliability. The essential practice is to validate the measurement system, establish control limits from a stable baseline, assess capability against specifications, and monitor with appropriate run rules, while using failure data (MTBF, MTTR, Weibull parameters) to plan maintenance and design redundancy. Computation in the controller should be numerically robust (`LREAL` accumulators, incremental algorithms), gated by machine state, and retentive where needed. Distributional assumptions, standards requirements, and numerical results depend on the process and platform, so verify them against the application, the applicable standards, and the controller's documentation.

**Related Topics**

- Control chart design: EWMA, CUSUM, and multivariate charts
- Measurement System Analysis (Gauge R&R) and calibration uncertainty
- Six Sigma, DMAIC, and process improvement methods
- Overall Equipment Effectiveness (OEE) and downtime analysis
- Functional safety: IEC 61508 / IEC 62061 / ISO 13849 (PFD, PFH, SIL, PL)
- Failure Modes and Effects Analysis (FMEA) and fault tree analysis
- Predictive maintenance and condition monitoring
- Weibull and life-data analysis, including censored data
- Design of experiments (DOE) for process optimization
- Data logging, historians, and OPC UA for statistical data pipelines
- Alarm management statistics (EEMUA 191 / ISA-18.2 metrics)
- Spare-parts and inventory probability models