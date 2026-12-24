## Statistical Process Control for Tool-Dependent Processes


### Introduction and Scope

Statistical Process Control (SPC) is the use of statistical methods, chiefly control charts and process capability analysis, to monitor a process, separate routine (common-cause) variation from assignable (special-cause) variation, and trigger action before nonconforming output is produced.

A **tool-dependent process** is one in which the quality of the output is a direct function of the physical state of an end-effector or tool. Examples include a vacuum gripper holding a part, a spot-welding tip delivering current, a dispensing nozzle laying a bead, a screwdriving bit seating a fastener, or an abrasive deburring head removing material. The tool is a *consumable and degrading* element, so the process mean, variance, or both change over the tool's life. Classical SPC assumes a stable process, which makes it necessary to adapt the methods for wear, tool changes, multi-tool stations, and high-mix production.

This reference covers:

- Why tool state is the dominant variation driver in end-effector processes
- Choosing characteristics, subgroups, and charts
- Handling deterministic wear trends versus true special causes
- Capability analysis and reaction plans
- A reference Python implementation
- Integration with robot controllers, PLCs, and MES platforms

**Key Points**

- Tool state (wear, contamination, calibration drift, clamping repeatability) is a first-class source of variation and must be stratified, tracked by tool ID, and charted.
- A stable-but-incapable process is common. A control chart tells you whether the process is predictable, not whether it meets specification.
- Systematic wear is *expected* variation and is better managed with trend-aware charts, compensation, and tool-life limits than with naive Shewhart charts.
- Always validate the measurement system before trusting chart signals.

---

### Why Tool State Drives Process Variation

In an automated cell, many sources of variation are tightly controlled (fixtures, programmed paths, part feeding). The end-effector sits at the process interface, so its condition passes directly into product quality.

| Variation Source | Mechanism | Typical Signature on a Chart |
| --- | --- | --- |
| Progressive wear | Abrasion, mushrooming, lip erosion, pad glazing | Monotonic drift in mean; later increased spread |
| Contamination/build-up | Adhesive, oil, dust, weld spatter on tool surface | Intermittent shifts, increased range |
| Clogging | Partial blockage of nozzle or vacuum port | Sudden or stepped mean shift (e.g., bead volume drops) |
| Calibration drift | Tool Center Point (TCP) offset changes, thermal growth | Slow offset in position-type characteristics |
| Tool-to-tool differences | Manufacturing tolerance between nominally identical tools | Between-subgroup variation when tools are mixed |
| Tool changer repeatability | Wear in locking balls, taper, or pin | Increased position scatter after each change |
| Actuation variation | Air pressure, servo gain, supply voltage | Cyclic or step changes correlated with utilities |
| Damage events | Crash, dropped part, overload | Abrupt special-cause shift or outliers |

The *common cause* versus *special cause* distinction is central. **Common-cause variation** is the inherent, stable noise of the process. **Special-cause variation** arises from identifiable events such as a worn tip, a crash, or a bad lot. For tool-dependent processes, gradual wear sits in a gray area: it is assignable to a known mechanism, yet it is predictable and expected. How wear is classified determines the control strategy (see *Handling Tool Wear Trends*).

---

### Process Taxonomy for End-Effectors

| End-Effector / Tool | Process Output (Product Characteristic) | Tool/Process Characteristic (Leading Indicator) | Common Failure Mode |
| --- | --- | --- | --- |
| Vacuum gripper | Pick success, part placement offset | Vacuum level, vacuum decay time, pick-time-to-threshold | Lip wear, crack, filter clog |
| Parallel/angular gripper | Part position in hand, grasp integrity | Closed-jaw position, grip force/current, stroke time | Finger-pad wear, jaw play, air leak |
| Spot-welding tip | Nugget diameter, weld strength | Weld current, electrode force, dynamic resistance | Tip mushrooming, misalignment |
| Dispensing nozzle | Bead width/volume, position | Dispense pressure, flow, bead vision measurement | Clogging, orifice wear, air entrainment |
| Screwdriving bit/spindle | Final torque, clamp load | Torque-angle curve, cam-out count, seating angle | Bit wear, magnet weakness |
| Deburring/grinding/sanding head | Edge radius, surface roughness | Contact force, spindle current, removal rate | Abrasive wear, loading |
| Tool changer | Positional repeatability, signal integrity | Lock air pressure, coupling play, cycle time | Locking element wear, contamination |
| Vision-guided gripper | Pick pose error | TCP and camera-to-tool calibration residuals | Offset drift, thermal growth |

---

### Selecting Characteristics to Monitor

Three tiers of characteristic should be considered:

1. **Product characteristics.** Measured on the output (bead width, nugget size, placement offset). They are the voice of the customer but are lagging indicators.
2. **Process/tool parameters.** Measured during the cycle (vacuum level, torque, current, force). They are leading indicators and are often available at no extra cost from the controller.
3. **Equipment health signals.** Cycle time, motor current, air consumption, error counts. They are useful for condition-based monitoring and for predicting tool end-of-life.

Prioritize characteristics using risk-based methods such as Failure Mode and Effects Analysis (FMEA) and Control Plan development. Designate **key characteristics** (safety, regulatory, or function-critical) for tighter capability targets and mandatory charting.

---

### SPC Program Architecture

The SPC program for a tool-dependent process runs in two phases. **Phase I** is retrospective: collect baseline data, find and remove special causes, and establish trial control limits. **Phase II** is prospective: monitor new data against the established limits and act on signals.

```mermaid
flowchart TD
    A["Define key characteristics via FMEA and Control Plan"] --> B["Validate measurement system - Gage R&R"]
    B --> C["Stratify data by tool ID, station, recipe"]
    C --> D["Phase I: collect baseline data per tool state"]
    D --> E["Construct trial control charts"]
    E --> F{"Special causes present?"}
    F -->|Yes| G["Investigate, correct, remove points, recompute"]
    G --> E
    F -->|No| H["Compute capability Cp, Cpk, Pp, Ppk"]
    H --> I{"Capability adequate?"}
    I -->|No| J["Improve tool, process, or fixture"]
    J --> D
    I -->|Yes| K["Phase II: live monitoring with fixed limits"]
    K --> L{"Signal or tool-life limit reached?"}
    L -->|No| K
    L -->|Yes| M["Execute reaction plan: contain, change or adjust tool, re-qualify"]
    M --> N["Log event, update tool-life records"]
    N --> K
```

---

### Measurement System Analysis First

A control chart reflects measurement variation as well as process variation. Before charting, run a **Measurement System Analysis (MSA)**:

- **Gage Repeatability and Reproducibility (Gage R&R)** quantifies equipment and appraiser variation.
- A commonly cited guideline (AIAG MSA manual) classifies %GRR under 10% as acceptable, 10–30% as conditionally acceptable depending on application and cost, and over 30% as unacceptable.
- The **number of distinct categories (ndc)** should generally be at least 5.
- Check resolution: the gage increment should be a small fraction of the process spread (a common rule of thumb is 1/10 or better). Coarse resolution produces "stacked" data and falsely tight ranges.

For in-process signals (e.g., vacuum sensor, torque transducer), include sensor calibration and zero-drift checks in the MSA plan, since tool-state monitoring relies directly on these signals.

The total observed variance decomposes as:

$$\sigma^2_{\text{observed}} = \sigma^2_{\text{process}} + \sigma^2_{\text{measurement}}$$



---

### Rational Subgrouping and Stratification

Rational subgrouping places data into subgroups so that variation *within* a subgroup reflects only common-cause variation, while special causes show up *between* subgroups.

Guidelines for tool-dependent processes:

- **Never mix tools in a subgroup.** Each tool (or each cavity, nozzle, cup, or finger) is a separate stream unless the goal is to measure tool-to-tool variation.
- **Use consecutive cycles from one tool for a subgroup**, typically $n = 3$ to $5$, so within-subgroup variation captures short-term noise.
- **Stratify by tool ID, serial number, or RFID tag**, and also by station, shift, recipe, and part lot where relevant.
- **Reset the wear counter at tool change** and tag every datum with cycles-since-change.
- **Choose sampling frequency from the dynamics of the tool.** Sample often enough to observe several points over a typical drift period. [Inference: this is a practical heuristic, not a standardized rule.]

Subgroup size also influences sensitivity. Larger $n$ detects smaller mean shifts but may blur fast transients and increases measurement cost.

---

### Control Charts for Tool-Dependent Processes

#### Variables Charts: $\bar{X}$-R, $\bar{X}$-S, and I-MR

**$\bar{X}$-R chart** (subgroup size $n \le 10$). Control limits:

$$\text{UCL}_{\bar{x}} = \bar{\bar{x}} + A_2 \bar{R}, \quad \text{LCL}_{\bar{x}} = \bar{\bar{x}} - A_2 \bar{R}$$



$$\text{UCL}_R = D_4 \bar{R}, \quad \text{LCL}_R = D_3 \bar{R}$$

Within-subgroup (short-term) standard deviation estimate:

$$\hat{\sigma} = \frac{\bar{R}}{d_2}$$

| $n$ | $A_2$ | $D_3$ | $D_4$ | $d_2$ |
| --- | --- | --- | --- | --- |
| 2 | 1.880 | 0 | 3.267 | 1.128 |
| 3 | 1.023 | 0 | 2.574 | 1.693 |
| 4 | 0.729 | 0 | 2.282 | 2.059 |
| 5 | 0.577 | 0 | 2.114 | 2.326 |
| 6 | 0.483 | 0 | 2.004 | 2.534 |

**$\bar{X}$-S chart** (preferred for $n > 8$ or when higher efficiency is desired). Uses $\hat{\sigma} = \bar{s}/c_4$ with factors $A_3$, $B_3$, $B_4$.

**Individuals and Moving Range (I-MR) chart.** This is the workhorse when only one measurement per cycle or per interval is available, which is common for slow or destructive tests, or for per-cycle controller signals such as final torque.

$$\text{UCL}_X = \bar{x} + 2.660\,\overline{MR}, \quad \text{LCL}_X = \bar{x} - 2.660\,\overline{MR}$$



$$\text{UCL}_{MR} = 3.267\,\overline{MR}, \quad \hat{\sigma} = \frac{\overline{MR}}{1.128}$$

where $MR_i = |x_i - x_{i-1}|$.

#### Small-Shift Charts: EWMA and CUSUM

Shewhart charts are insensitive to small, persistent shifts, which are exactly what early-stage tool wear produces. Memory-type charts are better suited.

**Exponentially Weighted Moving Average (EWMA).**

$$z_t = \lambda x_t + (1-\lambda) z_{t-1}, \quad z_0 = \mu_0$$



$$\text{Limits}_t = \mu_0 \pm L\sigma\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2t}\right]}$$

Typical choices are $\lambda \in [0.05, 0.25]$ and $L \approx 2.7$ to $3.0$. Smaller $\lambda$ gives more sensitivity to small shifts but slower response to large ones.

**Cumulative Sum (CUSUM).** Tabular form:

$$C_t^{+} = \max\left[0,\; x_t - (\mu_0 + K) + C_{t-1}^{+}\right]$$



$$C_t^{-} = \max\left[0,\; (\mu_0 - K) - x_t + C_{t-1}^{-}\right]$$

with $K = k\sigma$ (commonly $k = 0.5$ to detect a $1\sigma$ shift) and decision interval $H = h\sigma$ (commonly $h = 4$ or $5$). A signal occurs when $C_t^{+} > H$ or $C_t^{-} > H$.

#### Attribute Charts

Used for go/no-go outcomes common in end-effector processes (pick success, vacuum seal OK, vision pass/fail).

| Chart | Statistic | Center Line / Limits |
| --- | --- | --- |
| $p$ | Fraction nonconforming (variable $n$) | $\bar{p} \pm 3\sqrt{\bar{p}(1-\bar{p})/n}$ |
| $np$ | Count nonconforming (constant $n$) | $n\bar{p} \pm 3\sqrt{n\bar{p}(1-\bar{p})}$ |
| $c$ | Defects per constant-size unit | $\bar{c} \pm 3\sqrt{\bar{c}}$ |
| $u$ | Defects per unit (variable size) | $\bar{u} \pm 3\sqrt{\bar{u}/n}$ |

For high-reliability processes where failures are rare (e.g., a mis-pick every 10,000 cycles), conventional $p$ charts perform poorly. Use **time-between-events** charts (e.g., cycles-between-failures with a geometric or exponential model) or the $g$ chart. [Inference: the exact choice depends on the event distribution and should be verified on the plant's data.]

#### Multi-Stream and Group Control Charts

Multi-head tools (multi-nozzle dispensers, multi-cup vacuum arrays, multi-spindle screwdrivers) generate parallel streams. Options:

- **Separate chart per stream.** This is simple, but the number of charts grows quickly.
- **Group control chart (GCC).** Plots the max and min of the streams per time period against shared limits, which reduces chart count.
- **Three-way chart (between/within).** Separates within-subgroup, between-subgroup, and between-head variation, which is useful for diagnosing whether a problem is a single worn head or a global shift.

#### Short-Run and High-Mix SPC

When a tool processes many part numbers in small batches, there are too few points per part for individual charts. **Short-run charts** normalize each measurement to a common scale:

- **Deviation-from-nominal:** $x_i - T$ (when variances are similar across parts)
- **Standardized ($Z$):** $Z_i = \dfrac{x_i - T}{\sigma_{\text{part}}}$ (when variances differ)

The normalized values are then plotted on a Z-MR chart. Standardization requires reliable estimates of part-specific target and sigma, which should come from historical or qualification data.

#### Multivariate and Profile Monitoring

Many tool signals are inherently multivariate or functional: a torque-angle curve for each screw, a force-versus-time curve for each grip, a weld current/voltage trace.

- **Hotelling's $T^2$** monitors several correlated scalar features at once:

$$T^2 = n(\bar{\mathbf{x}} - \boldsymbol{\mu})^{\top} \boldsymbol{\Sigma}^{-1} (\bar{\mathbf{x}} - \boldsymbol{\mu})$$

- **Principal Component Analysis (PCA)** monitoring uses $T^2$ and squared prediction error (SPE/$Q$) statistics on the reduced space.
- **Profile monitoring** compares each curve to a reference curve or envelope, or extracts features (peak, slope, area, time-to-threshold) and charts those features.

Multivariate charts report that something changed but not directly which variable moved, so contribution plots or follow-up univariate charts are usually needed for diagnosis.

#### Chart Selection Guide

```mermaid
flowchart TD
    A["What type of data?"] --> B{"Continuous measurement?"}
    B -->|No: pass/fail or counts| C{"Counting defectives or defects?"}
    C -->|Defectives| D["p or np chart"]
    C -->|Defects| E["c or u chart"]
    C -->|Rare events| F["g chart or time-between-events chart"]
    B -->|Yes| G{"Rational subgroups available?"}
    G -->|No: one value per sample| H["I-MR chart"]
    G -->|Yes| I{"Subgroup size?"}
    I -->|2 to 8| J["Xbar-R chart"]
    I -->|Above 8| K["Xbar-S chart"]
    H --> L{"Need small-shift sensitivity?"}
    J --> L
    K --> L
    L -->|Yes| M["EWMA or CUSUM"]
    L -->|No| N["Shewhart chart is sufficient"]
    A --> O{"Multiple correlated signals or curves?"}
    O -->|Yes| P["Hotelling T2, PCA, or profile monitoring"]
```

---

### Handling Tool Wear Trends

#### Why Standard Charts Struggle with Wear

A Shewhart chart assumes a constant mean. Under steady wear, the mean drifts continuously, so the chart eventually signals even though nothing unexpected occurred. Routine alarms from expected wear cause alarm fatigue, and the signals do not tell the operator whether the drift is normal or abnormal. A purely deterministic trend, however, is also not a reason to ignore the chart: *deviation from the expected wear trajectory* is the informative signal.

The figure below shows tool-wear drift on a control chart with tool changes resetting the process.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" role="img" aria-labelledby="t1">
<title id="t1">Tool-Wear Drift and Tool Change on a Control Chart (svg_diagram)</title>
<rect x="0" y="0" width="680" height="360" fill="#ffffff" />
<text x="340" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222222">Tool-Wear Drift and Tool Change on a Control Chart (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="300" x2="640" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="100" x2="640" y2="100" stroke="#cc3333" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="60" y1="160" x2="640" y2="160" stroke="#2e7d32" stroke-width="1.5" />
<line x1="60" y1="220" x2="640" y2="220" stroke="#cc3333" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="646" y="104" font-family="Arial, sans-serif" font-size="12" fill="#cc3333">UCL</text>
<text x="646" y="164" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">CL</text>
<text x="646" y="224" font-family="Arial, sans-serif" font-size="12" fill="#cc3333">LCL</text>
<polyline fill="none" stroke="#1565c0" stroke-width="2" points="70,165 95,158 120,162 145,152 170,148 195,140 220,130 245,118 270,104 290,92" />
<polyline fill="none" stroke="#1565c0" stroke-width="2" points="320,160 345,166 370,156 395,150 420,158 445,146 470,142 495,134 520,128 545,120 570,112" />
<g fill="#1565c0">
<circle cx="70" cy="165" r="3" /><circle cx="95" cy="158" r="3" /><circle cx="120" cy="162" r="3" />
<circle cx="145" cy="152" r="3" /><circle cx="170" cy="148" r="3" /><circle cx="195" cy="140" r="3" />
<circle cx="220" cy="130" r="3" /><circle cx="245" cy="118" r="3" /><circle cx="270" cy="104" r="3" />
<circle cx="320" cy="160" r="3" /><circle cx="345" cy="166" r="3" /><circle cx="370" cy="156" r="3" />
<circle cx="395" cy="150" r="3" /><circle cx="420" cy="158" r="3" /><circle cx="445" cy="146" r="3" />
<circle cx="470" cy="142" r="3" /><circle cx="495" cy="134" r="3" /><circle cx="520" cy="128" r="3" />
<circle cx="545" cy="120" r="3" /><circle cx="570" cy="112" r="3" />
</g>
<circle cx="290" cy="92" r="5" fill="#cc3333" />
<line x1="305" y1="50" x2="305" y2="300" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="311" y="62" font-family="Arial, sans-serif" font-size="12" fill="#6a1b9a">Tool change</text>
<text x="150" y="82" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tool A: wear drift</text>
<text x="405" y="82" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tool B: wear drift</text>
<text x="296" y="86" font-family="Arial, sans-serif" font-size="11" fill="#cc3333" text-anchor="end">out-of-limit</text>
<text x="350" y="326" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Subgroup / cycle count</text>
<text x="18" y="175" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333" transform="rotate(-90 18 175)">Characteristic (e.g., bead width)</text>
</svg>

#### Strategy 1: Regression (Trend-Adjusted) Control Chart

Fit the expected wear model to Phase I data from tools run through a normal life, then chart the residuals:

$$\hat{y}_t = a + b\,t, \qquad e_t = y_t - \hat{y}_t$$

Place limits on the residuals at $\pm 3\hat{\sigma}_e$, where $\hat{\sigma}_e$ is the residual standard deviation with 2 degrees of freedom removed for the fitted parameters. Equivalently, use sloped control limits $\hat{y}_t \pm 3\hat{\sigma}_e$. Nonlinear wear (e.g., rapid initial wear-in followed by a slow steady state) may need a polynomial, exponential, or piecewise model. Always check the model against hold-out tools.

The fitted wear rate also enables **predictive tool-change scheduling**: the cycle count at which the upper control band reaches a specification limit $U$ is

$$t^{*} = \frac{U - 3\hat{\sigma}_e - a}{b}$$

Treat $t^{*}$ as an estimate whose uncertainty depends on tool-to-tool variation in wear rate and on the validity of the linear model.

#### Strategy 2: Engineering Process Control (Compensation) plus SPC

When wear is systematic and the process output can be adjusted (e.g., updating a tool length offset or a TCP correction, or increasing dispense pressure as the nozzle wears), apply feedback compensation and then chart the *post-compensation residuals* with SPC. This pairing is often called **Automatic Process Control (APC) with SPC monitoring**.

A caution known as the **Deming funnel experiment** applies: adjusting a stable process in response to each individual deviation (adjusting by the negative of the last error) increases the output variance (to roughly double the original variance under the simple rule). Compensation should be based on filtered estimates (e.g., EWMA of recent measurements), applied only when the filtered estimate exceeds a deadband, and in bounded steps.

#### Strategy 3: Tool-Life Management

Use limits on usage to bound wear before it becomes a quality risk:

- **Count-based:** cycles, welds, screws driven, picks
- **Time-based:** hours in service
- **Condition-based:** triggered by a monitored signal (rising vacuum decay time, falling grip force, increasing dynamic resistance in welding)

For machining-like end-effector processes (robotic deburring, grinding), the classical **Taylor tool-life equation** relates cutting speed $V$ and tool life $T$:

$$V T^{n} = C$$

where $n$ and $C$ are empirical constants of the tool-workpiece pair. Parameters must be obtained experimentally for the specific tool and material.

For failure-driven tools, a **Weibull** reliability model, $R(t) = \exp\!\left[-(t/\eta)^{\beta}\right]$, describes time-to-failure, where $\beta > 1$ indicates wear-out behavior suitable for preventive replacement.

#### Strategy 4: Reset and Re-Baseline Rules

- Reset EWMA and CUSUM statistics at each verified tool change, or the stale accumulated statistic will produce false alarms on the new tool.
- Hold a **post-change qualification window**: run $k$ subgroups on the new tool and verify mean and spread against expectations before releasing to production.
- Recompute control limits only for justified reasons (a new process baseline, a confirmed improvement, a new tool model). Recalculating limits after every tool change defeats the purpose of SPC.

---

### Run Rules and Average Run Length

#### Detection Rules

Beyond a single point outside $\pm 3\sigma$, supplementary rules increase sensitivity. The Western Electric rules are widely used:

| Rule | Condition |
| --- | --- |
| 1 | One point beyond $3\sigma$ |
| 2 | Two of three consecutive points beyond $2\sigma$ on the same side |
| 3 | Four of five consecutive points beyond $1\sigma$ on the same side |
| 4 | Eight consecutive points on the same side of the center line |

Each additional rule increases the false-alarm rate. Choose the rule set deliberately and document it in the control plan.

#### Average Run Length (ARL)

ARL is the expected number of samples before a signal. For an in-control process, $\text{ARL}_0 = 1/\alpha$. A Shewhart chart with $\pm 3\sigma$ limits and normal data has $\alpha \approx 0.0027$, so $\text{ARL}_0 \approx 370$. For an individuals chart with a mean shift, approximate out-of-control ARLs are:

| Mean shift | ARL (Shewhart, $n=1$) |
| --- | --- |
| $1.0\sigma$ | about 44 |
| $1.5\sigma$ | about 15 |
| $2.0\sigma$ | about 6.3 |
| $3.0\sigma$ | about 2 |

A CUSUM with $k = 0.5$ and $h = 5$ detects a $1\sigma$ shift with an ARL of roughly 10, which illustrates why memory charts suit early wear detection. ARL values depend on distributional assumptions and are sensitive to autocorrelation, so they should be treated as guidance and verified by simulation for the actual process.

#### Non-Normality and Autocorrelation

- **Autocorrelation.** Sequential cycles from a single tool often correlate (thermal state, slow drift). Positive autocorrelation narrows moving-range estimates and inflates false alarms. Remedies include sampling less frequently, using time-series residual charts (e.g., on residuals of an AR model), or modifying limits.
- **Non-normality.** Many tool signals are skewed (vacuum decay time, tip resistance). Use transformations (e.g., Box-Cox), distribution-specific limits, or percentile-based limits. The $\bar{X}$ chart is comparatively robust to non-normality at larger subgroup sizes through the central limit theorem.

---

### Process Capability

Control and capability are distinct. **Control** answers "is the process predictable?" **Capability** answers "does the predictable process fit within specification?"

Short-term (within-subgroup) capability indices:

$$C_p = \frac{USL - LSL}{6\hat{\sigma}_{\text{within}}}$$



$$C_{pk} = \min\left(\frac{USL - \mu}{3\hat{\sigma}_{\text{within}}},\; \frac{\mu - LSL}{3\hat{\sigma}_{\text{within}}}\right)$$

Long-term performance indices use the overall standard deviation $s_{\text{overall}}$ and are written $P_p$ and $P_{pk}$. When the target $T$ is not centered, the Taguchi-style index penalizes off-target operation:

$$C_{pm} = \frac{C_p}{\sqrt{1 + \left(\frac{\mu - T}{\sigma}\right)^2}}$$

Typical customer expectations (verify against the specific customer or standard requirement):

| Situation | Typical Minimum $C_{pk}$ |
| --- | --- |
| New/established process, standard characteristic | 1.33 |
| Safety/critical characteristic | 1.67 or higher |
| Initial process study (e.g., preliminary $P_{pk}$) | Often 1.67 |

Capability indices assume a stable, approximately normal process. Computing them on an out-of-control or heavily drifting process gives misleading values. For tool-dependent processes, the **capability should be evaluated over the full tool life**, since a process that is capable on a fresh tool may fail near end-of-life. Report both the best-state (new tool) and worst-state (end-of-life) capability, and set the tool-life limit so end-of-life capability still meets the requirement.

---

### Worked Examples

**Example 1: Vacuum Gripper Level, $\bar{X}$-R Chart**

A vacuum gripper's steady-state vacuum level (kPa below ambient) is sampled with subgroups of $n = 5$ consecutive cycles from one cup set. Phase I yields $\bar{\bar{x}} = 62.4$ kPa and $\bar{R} = 2.8$ kPa. Specification: $LSL = 55$ kPa, $USL = 75$ kPa.

Control limits for the $\bar{X}$ chart:

$$UCL_{\bar{x}} = 62.4 + 0.577 \times 2.8 = 64.02, \quad LCL_{\bar{x}} = 62.4 - 0.577 \times 2.8 = 60.78$$

Range chart:

$$UCL_R = 2.114 \times 2.8 = 5.92, \quad LCL_R = 0$$

Within-subgroup sigma and capability:

$$\hat{\sigma} = \frac{2.8}{2.326} = 1.204$$



$$C_p = \frac{75 - 55}{6 \times 1.204} \approx 2.77$$



$$C_{pk} = \min\left(\frac{75 - 62.4}{3.612},\; \frac{62.4 - 55}{3.612}\right) = \min(3.49,\; 2.05) = 2.05$$

**Conclusion:** The process is capable with margin, but the process is shifted toward the lower specification limit. A downward drift in vacuum (from cup lip wear or leakage) would erode $C_{pk}$ first, so a CUSUM or EWMA on the mean is warranted for early detection.

**Example 2: Screwdriving Final Torque, I-MR Chart**

Final torque is recorded each cycle. Phase I gives $\bar{x} = 2.50$ N·m and $\overline{MR} = 0.18$ N·m. Specification: $2.0$ to $3.0$ N·m.

$$UCL = 2.50 + 2.660 \times 0.18 = 2.98, \quad LCL = 2.50 - 2.660 \times 0.18 = 2.02$$



$$\hat{\sigma} = \frac{0.18}{1.128} = 0.160$$



$$C_p = C_{pk} = \frac{1.0}{6 \times 0.160} \approx 1.04$$

**Conclusion:** The chart shows a stable process, but $C_{pk} \approx 1.04$ is below typical requirements. The correct action is *not* to adjust the process in response to chart noise, but to reduce common-cause variation (e.g., bit condition and seating, clutch calibration, joint stiffness variation, fastener lot) so that capability improves. This illustrates a stable-but-incapable process.

---

### Reference Implementation in Python

The following implementation (NumPy and pandas) provides the core calculations. Validate against known cases before using in production.

**Example**

```python
import numpy as np
import pandas as pd

# Control chart constants by subgroup size: (A2, D3, D4, d2)
CONST = {
    2: (1.880, 0.0, 3.267, 1.128),
    3: (1.023, 0.0, 2.574, 1.693),
    4: (0.729, 0.0, 2.282, 2.059),
    5: (0.577, 0.0, 2.114, 2.326),
    6: (0.483, 0.0, 2.004, 2.534),
}


def xbar_r_limits(data):
    """data: 2D array-like of shape (k subgroups, n samples)."""
    data = np.asarray(data, dtype=float)
    k, n = data.shape
    A2, D3, D4, d2 = CONST[n]
    xbar = data.mean(axis=1)
    r = data.max(axis=1) - data.min(axis=1)
    xbb, rbar = xbar.mean(), r.mean()
    return {
        "xbar": xbar, "r": r,
        "x_cl": xbb, "x_ucl": xbb + A2 * rbar, "x_lcl": xbb - A2 * rbar,
        "r_cl": rbar, "r_ucl": D4 * rbar, "r_lcl": D3 * rbar,
        "sigma_within": rbar / d2,
    }


def imr_limits(x):
    x = np.asarray(x, dtype=float)
    mr = np.abs(np.diff(x))
    mrbar, cl = mr.mean(), x.mean()
    return {
        "cl": cl, "ucl": cl + 2.660 * mrbar, "lcl": cl - 2.660 * mrbar,
        "mr_cl": mrbar, "mr_ucl": 3.267 * mrbar,
        "sigma": mrbar / 1.128,
    }


def ewma(x, mu0, sigma, lam=0.2, L=2.962):
    x = np.asarray(x, dtype=float)
    z = np.empty_like(x)
    ucl = np.empty_like(x)
    lcl = np.empty_like(x)
    prev = mu0
    for t, xt in enumerate(x, start=1):
        prev = lam * xt + (1 - lam) * prev
        w = L * sigma * np.sqrt(lam / (2 - lam) * (1 - (1 - lam) ** (2 * t)))
        z[t - 1], ucl[t - 1], lcl[t - 1] = prev, mu0 + w, mu0 - w
    return z, lcl, ucl, (z > ucl) | (z < lcl)


def cusum(x, mu0, sigma, k=0.5, h=5.0):
    x = np.asarray(x, dtype=float)
    cp = np.zeros_like(x)
    cm = np.zeros_like(x)
    p = m = 0.0
    for i, xt in enumerate(x):
        p = max(0.0, xt - (mu0 + k * sigma) + p)
        m = max(0.0, (mu0 - k * sigma) - xt + m)
        cp[i], cm[i] = p, m
    return cp, cm, (cp > h * sigma) | (cm > h * sigma)


def capability(x, lsl, usl, sigma_within, target=None):
    x = np.asarray(x, dtype=float)
    mu, s_all = x.mean(), x.std(ddof=1)
    out = {
        "Cp": (usl - lsl) / (6 * sigma_within),
        "Cpk": min(usl - mu, mu - lsl) / (3 * sigma_within),
        "Pp": (usl - lsl) / (6 * s_all),
        "Ppk": min(usl - mu, mu - lsl) / (3 * s_all),
    }
    if target is not None:
        out["Cpm"] = out["Cp"] / np.sqrt(1 + ((mu - target) / sigma_within) ** 2)
    return out


def wear_residual_chart(cycles, y, k=3.0):
    """Fit y = a + b*cycles; return fit params, residual sigma, residuals, flags."""
    cycles = np.asarray(cycles, dtype=float)
    y = np.asarray(y, dtype=float)
    b, a = np.polyfit(cycles, y, 1)
    resid = y - (a + b * cycles)
    s = resid.std(ddof=2)
    return a, b, s, resid, np.abs(resid) > k * s


def cycles_to_limit(a, b, s, limit, k=3.0, upper=True):
    """Cycle count at which the fitted trend +/- k*s band reaches a spec limit."""
    if b == 0:
        return np.inf
    return (limit - k * s - a) / b if upper else (limit + k * s - a) / b


def western_electric(x, cl, sigma):
    z = (np.asarray(x, dtype=float) - cl) / sigma
    hits = {1: [], 2: [], 3: [], 4: []}
    for i in range(len(z)):
        if abs(z[i]) > 3:
            hits[1].append(i)
        if i >= 2:
            w = z[i - 2:i + 1]
            if (w > 2).sum() >= 2 or (w < -2).sum() >= 2:
                hits[2].append(i)
        if i >= 4:
            w = z[i - 4:i + 1]
            if (w > 1).sum() >= 4 or (w < -1).sum() >= 4:
                hits[3].append(i)
        if i >= 7:
            w = z[i - 7:i + 1]
            if (w > 0).all() or (w < 0).all():
                hits[4].append(i)
    return hits


# ---- Usage: per-tool stratified analysis ----
rng = np.random.default_rng(42)
rows = []
for tool_id in ["T01", "T02"]:
    cycles = np.arange(1, 301)
    # simulated bead width with linear wear + noise
    y = 3.00 + 0.0008 * cycles + rng.normal(0, 0.03, cycles.size)
    rows += [(tool_id, c, v) for c, v in zip(cycles, y)]
df = pd.DataFrame(rows, columns=["tool_id", "cycles", "bead_width_mm"])

for tool_id, g in df.groupby("tool_id"):
    a, b, s, resid, flags = wear_residual_chart(g["cycles"], g["bead_width_mm"])
    t_star = cycles_to_limit(a, b, s, limit=3.35, upper=True)
    print(tool_id, f"slope={b:.5f} mm/cycle", f"resid_sigma={s:.4f}",
          f"est. cycles to band-limit={t_star:.0f}", f"flags={flags.sum()}")
```

**Output**

The script prints one summary line per tool with the fitted wear rate, residual sigma, a projected cycle count at which the upper control band would reach the 3.35 mm limit, and the number of residual-chart flags. Exact values depend on the random seed and the simulated parameters; with the simulated linear wear, the slope should be near $0.0008$ mm per cycle and flag counts should be low because the trend is modeled out.

---

### Reaction Plans and Tool-Life Governance

Every chart needs a documented **Out-of-Control Action Plan (OCAP)**, which specifies who does what when a signal occurs.

| Signal | Likely Meaning | Typical Immediate Action |
| --- | --- | --- |
| Point beyond limit, range chart | Sudden loss of consistency (loose tool, contamination, damage) | Contain suspect product, inspect tool seat and surfaces |
| Mean shift persists (run rule/CUSUM) | Wear, clogging, offset drift | Verify with check part, change or clean tool, recalibrate TCP |
| Steady trend toward limit | Normal wear approaching end-of-life | Schedule planned tool change before limit |
| Increased between-head variation | One head or cup degraded | Identify offending stream, replace that component |
| Chart stable, capability inadequate | Excess common-cause variation | Launch improvement project (DOE, redesign, tooling upgrade) |
| Spike after tool change | Installation or seating error | Re-seat or re-qualify, verify torque and alignment |

Governance practices:

- Record every tool change with timestamp, tool ID, cycles at removal, and reason (planned, signal-driven, damage).
- Maintain **tool-life history** per tool type to refine the wear model and the replacement interval.
- Define **containment rules**: how many parts since the last good check must be segregated or re-inspected.
- Require **post-change qualification** (first-piece and short-run verification) before releasing production.
- Review chart performance periodically: false-alarm rate, detection delay, and tool-life utilization (avoid replacing tools far earlier than necessary).

---

### Integration with Controllers, PLCs, and MES

**Data flow:** Robot controller or smart end-effector sensors → PLC → edge gateway → time-series historian / SPC engine → MES and quality systems.

Practical considerations:

- **Industrial protocols:** common transports include OPC UA, EtherNet/IP, PROFINET, and MQTT. Availability varies by vendor and device.
- **Context tagging:** every record should carry tool ID (RFID or barcode), cycle count since change, part serial, recipe/program, station, and timestamp. Without context, stratification is impossible.
- **Time alignment:** synchronize clocks and align high-rate signals (e.g., torque-angle) with the cycle events that define them.
- **Edge pre-processing:** compute features (peak, area, time-to-threshold) at the edge to reduce bandwidth, while retaining raw data for diagnostic sampling.
- **Closed-loop actions:** SPC rules can trigger tool-life alerts, interlocks (stop after $N$ consecutive failures), or automatic compensation. Closed-loop actions need safety review and bounded authority.
- **Data quality:** handle missing values, sensor dropouts, and duplicate cycles explicitly; do not silently interpolate data that feeds control limits.

---

### Common Pitfalls

- **Mixing tools in one chart.** Tool-to-tool differences inflate apparent sigma or hide shifts. Stratify by tool.
- **Control limits confused with specification limits.** Control limits describe the process voice; specification limits describe the customer voice. Never plot spec limits as control limits.
- **Recalculating limits too often.** This chases the process instead of monitoring it.
- **Ignoring autocorrelation.** This produces excessive false alarms on sequential cycle data.
- **Over-adjusting.** Reacting to every point increases variance (Deming funnel effect).
- **Skipping MSA.** Unreliable gauges generate misleading signals and capability numbers.
- **Computing capability on unstable data.** The indices lose their statistical meaning.
- **Stale EWMA/CUSUM after tool change.** Reset memory statistics on tool replacement.
- **Poor resolution or rounding.** Discretized data causes artificial zero ranges and run-rule hits.
- **Charting everything.** Too many charts create alarm fatigue. Focus on key characteristics identified by risk analysis.

---

### Standards and References

The following documents are commonly used to structure SPC and related activities. Confirm the current edition and applicability for your industry and customer.

- AIAG *Statistical Process Control (SPC) Reference Manual* and AIAG *Measurement Systems Analysis (MSA) Reference Manual*
- ISO 7870 series (control charts) and ISO 22514 series (statistical methods in process management: capability and performance)
- IATF 16949 (automotive quality management system, which expects SPC for key characteristics)
- ISO 9283 (performance criteria and test methods for manipulating industrial robots), relevant for repeatability and TCP-related verification
- ISO 5393 (rotary tools for threaded fasteners: performance test method), relevant to screwdriving tool evaluation
- Montgomery, D.C., *Introduction to Statistical Quality Control*, a standard textbook reference for chart design, ARL analysis, and capability

---

**Key Points**

- Treat tool state as a primary stratification and monitoring variable; tag all data with tool ID and cycles since change.
- Use rational subgrouping from single tools, consecutive cycles, and validated measurement systems.
- Pair Shewhart charts with EWMA or CUSUM to detect the small persistent shifts that characterize early wear.
- Manage deterministic wear with trend-adjusted charts, bounded compensation, and tool-life limits, and chart the residuals.
- Evaluate capability across the full tool life, not only on a fresh tool.
- Document OCAPs, containment rules, and post-change qualification, and review them periodically.

**Conclusion**

SPC for tool-dependent processes extends classical control charting with tool-aware stratification, wear-trend modeling, memory-type detection, and tool-life governance. Done well, it converts end-effector degradation from a source of surprise defects into a measured, predictable, and schedulable quantity, while preserving the statistical discipline of separating normal variation from true process change. Chart parameters, rule sets, constants, and thresholds should be validated against the specific process, customer requirements, and data behavior.

**Related Topics**

- Measurement System Analysis and Gage R&R for in-process sensors
- Design of Experiments (DOE) for tool and process parameter optimization
- Condition-based and predictive maintenance for end-effectors
- Reliability engineering: Weibull analysis and tool-life modeling
- Engineering Process Control and automatic tool-offset compensation
- Multivariate and functional-data monitoring (PCA, profile monitoring)
- Tool Center Point (TCP) calibration and verification
- Failure Mode and Effects Analysis (FMEA) and Control Plan development
- Digital twin and edge analytics for end-effector health