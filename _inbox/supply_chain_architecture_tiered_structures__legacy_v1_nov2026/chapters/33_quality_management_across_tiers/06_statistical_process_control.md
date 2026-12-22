## Statistical Process Control


Statistical Process Control (SPC) is a set of statistical methods for monitoring a process over time, separating routine variation from signals that something has changed, and triggering action before nonconforming product is made. Its central instrument is the control chart, introduced by Walter Shewhart at Bell Laboratories in the 1920s and later promoted by W. Edwards Deming and others. SPC is a core technique in automotive (AIAG SPC reference manual, IATF 16949), aerospace (variation management of key characteristics under SAE AS9103), medical devices, electronics, chemicals, and food manufacturing.

In a tiered supply structure, SPC is the quantitative language that lets each tier show the tier above it that its process is stable and capable. The output of one tier becomes the input of the next, so process variation accumulates along the chain. SPC data from Tier 3 (raw materials), Tier 2 (components and special processes), and Tier 1 (sub-assemblies and modules) therefore feeds directly into the OEM's assembly performance.

### Purpose and Scope

SPC answers three operational questions:

1. **Is the process stable?** Is the variation consistent over time, or are there signals of special causes?
2. **Is the process capable?** When stable, does the natural spread of the process fit inside the specification limits?
3. **When should we act?** Which signals justify adjustment, containment, or investigation, and which should be left alone?

Specific objectives:

- Detect shifts, trends, and instability earlier than end-of-line inspection can.
- Reduce reliance on sorting and 100% inspection by preventing defects instead of detecting them.
- Prevent over-adjustment (tampering) of a stable process.
- Provide objective evidence of process control to customers and auditors.
- Quantify capability for special characteristics and supplier approval decisions.

**Key Points**

- A control chart is a *process-behavior* tool. Its limits are computed from process data, not from the drawing tolerance.
- Stability must be established before capability indices are meaningful.
- SPC detects *change*. It does not itself fix the cause, so every chart needs a documented reaction plan.
- Thresholds, sample sizes, and rule sets cited here are commonly published conventions. A customer's supplier quality requirements take precedence.

### Statistical Foundations

#### Common-Cause and Special-Cause Variation

| Type | Also Called | Nature | Typical Response |
| --- | --- | --- | --- |
| Common cause | Chance, inherent, random variation | Always present, many small contributors, predictable in aggregate | Change the system (design, equipment, method, material) through improvement projects |
| Special cause | Assignable cause | Intermittent or new, tied to specific events such as a tool break, a new material lot, or a setup error | Investigate and eliminate or incorporate the cause, contain affected product |

A process exhibiting only common-cause variation is called **in statistical control** (stable and predictable). Being in control does not mean the output meets specifications. A process can be stable and still produce defects if its natural spread exceeds the tolerance.

#### Three-Sigma Limits

Shewhart control limits are placed at three standard deviations of the plotted statistic from its center line:

$$UCL = \mu_w + 3\sigma_w \qquad CL = \mu_w \qquad LCL = \mu_w - 3\sigma_w$$

Where $\mu_w$ and $\sigma_w$ are the mean and standard deviation of the plotted statistic (for example, a subgroup mean). For a stable, approximately normal process, the probability that a point falls outside three-sigma limits purely by chance is about $0.0027$. The **average run length** to a false alarm is:

$$ARL_0 = \frac{1}{\alpha} \approx \frac{1}{0.0027} \approx 370$$

This means a false signal is expected roughly once every 370 plotted points when the process has not changed. Three-sigma limits are an economic compromise between reacting to false alarms and missing real shifts, not a mathematical law of nature.

#### Control Limits Versus Specification Limits

Confusing these two is the most common SPC error.

| Aspect | Control Limits | Specification Limits |
| --- | --- | --- |
| Source | Calculated from process data | Set by design or the customer |
| Describes | What the process *is doing* (voice of the process) | What the process *should do* (voice of the customer) |
| Applies to | Plotted statistics (means, ranges, proportions) | Individual units |
| Used for | Detecting special causes | Judging conformance of parts |
| Changes when | The process is deliberately changed | The design or contract changes |

Never draw specification limits on an X-bar chart as if they were comparable to subgroup-mean control limits, because means have less variation than individual units.

#### Tampering and Over-Adjustment

Adjusting a stable process in response to common-cause fluctuation increases variation. A well-known illustration is Deming's funnel experiment, in which compensating for every deviation from the target roughly doubles the process variance compared with leaving the process alone. [Inference] In practice, many operators adjust after one out-of-target part, which is the manual equivalent of this effect.

### Anatomy of a Control Chart

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-label="Annotated individuals control chart">
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Anatomy of a Control Chart (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="320" stroke="#334155" stroke-width="2" />
<line x1="70" y1="320" x2="740" y2="320" stroke="#334155" stroke-width="2" />
<text x="405" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#334155">Time or subgroup sequence</text>
<text x="22" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#334155" transform="rotate(-90 22 190)">Plotted statistic</text>
<line x1="70" y1="90" x2="740" y2="90" stroke="#b91c1c" stroke-width="2" stroke-dasharray="8 5" />
<line x1="70" y1="190" x2="740" y2="190" stroke="#166534" stroke-width="2" />
<line x1="70" y1="290" x2="740" y2="290" stroke="#b91c1c" stroke-width="2" stroke-dasharray="8 5" />
<line x1="70" y1="140" x2="740" y2="140" stroke="#94a3b8" stroke-width="1" stroke-dasharray="3 4" />
<line x1="70" y1="240" x2="740" y2="240" stroke="#94a3b8" stroke-width="1" stroke-dasharray="3 4" />

<text x="745" y="94" font-family="Arial, sans-serif" font-size="12" fill="`#b91c1c`">UCL</text>

<text x="745" y="194" font-family="Arial, sans-serif" font-size="12" fill="`#166534`">CL</text>

<text x="745" y="294" font-family="Arial, sans-serif" font-size="12" fill="`#b91c1c`">LCL</text>

<text x="745" y="144" font-family="Arial, sans-serif" font-size="11" fill="`#64748b`">+2σ</text>

<text x="745" y="244" font-family="Arial, sans-serif" font-size="11" fill="`#64748b`">-2σ</text>

<polyline points="100,195 150,175 200,200 250,165 300,185 350,210 400,170 450,195 500,215 550,180 600,60 650,200 700,185" fill="none" stroke="#1e40af" stroke-width="2" />
<circle cx="100" cy="195" r="4" fill="#1e40af" />
<circle cx="150" cy="175" r="4" fill="#1e40af" />
<circle cx="200" cy="200" r="4" fill="#1e40af" />
<circle cx="250" cy="165" r="4" fill="#1e40af" />
<circle cx="300" cy="185" r="4" fill="#1e40af" />
<circle cx="350" cy="210" r="4" fill="#1e40af" />
<circle cx="400" cy="170" r="4" fill="#1e40af" />
<circle cx="450" cy="195" r="4" fill="#1e40af" />
<circle cx="500" cy="215" r="4" fill="#1e40af" />
<circle cx="550" cy="180" r="4" fill="#1e40af" />
<circle cx="600" cy="60" r="6" fill="#dc2626" stroke="#7f1d1d" stroke-width="2" />
<circle cx="650" cy="200" r="4" fill="#1e40af" />
<circle cx="700" cy="185" r="4" fill="#1e40af" />

<text x="600" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#7f1d1d`">Special-cause signal</text>

<text x="300" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#334155`">Common-cause variation inside limits</text>

</svg>

A control chart has four essential parts:

- **Center line (CL):** the process average of the plotted statistic.
- **Upper and lower control limits (UCL, LCL):** boundaries of expected variation, normally at three sigma.
- **Plotted points:** the statistic computed from each sample or subgroup, in time order.
- **Rules for signals:** the criteria that distinguish chance variation from a special cause (covered under signal interpretation).

### Selecting a Chart

The right chart depends on the data type and the sampling structure.

```mermaid
flowchart TD
    A["Characteristic to monitor"] --> B{"Data type"}
    B -->|"Variables (measured)"| C{"Subgroup size"}
    B -->|"Attributes (counted)"| D{"Defectives or defects?"}
    C -->|"n = 1"| E["Individuals and moving range chart"]
    C -->|"2 to 9"| F["X-bar and R chart"]
    C -->|"10 or more"| G["X-bar and S chart"]
    D -->|"Defective units"| H{"Constant sample size?"}
    D -->|"Defects per unit"| I{"Constant area of opportunity?"}
    H -->|"Yes"| J["np chart or p chart"]
    H -->|"No"| K["p chart"]
    I -->|"Yes"| L["c chart"]
    I -->|"No"| M["u chart"]
```

| Chart | Data | Statistic Plotted | Typical Use |
| --- | --- | --- | --- |
| X-bar and R | Variables | Subgroup mean and range | Machined dimensions sampled in small groups |
| X-bar and S | Variables | Subgroup mean and standard deviation | Larger subgroups or high-volume automated gauging |
| I-MR (individuals) | Variables | Individual value and moving range | Batch processes, slow processes, destructive tests, chemical assays |
| p | Attributes | Proportion defective | Inspection with variable lot size |
| np | Attributes | Number defective | Inspection with constant lot size |
| c | Attributes | Defects per constant unit | Surface blemishes per panel |
| u | Attributes | Defects per unit | Defects with varying inspected area |
| EWMA, CUSUM | Variables or attributes | Weighted or cumulative statistic | Detecting small, persistent shifts |

### Variables Control Charts

#### X-bar and R Chart

For $k$ subgroups of size $n$, compute each subgroup mean $\bar{x}_i$ and range $R_i$, then:

$$\bar{\bar{x}} = \frac{1}{k}\sum_{i=1}^{k}\bar{x}_i \qquad \bar{R} = \frac{1}{k}\sum_{i=1}^{k}R_i$$

The X-bar chart limits are:

$$UCL_{\bar{x}} = \bar{\bar{x}} + A_2\bar{R} \qquad LCL_{\bar{x}} = \bar{\bar{x}} - A_2\bar{R}$$

The R chart limits are:

$$UCL_R = D_4\bar{R} \qquad LCL_R = D_3\bar{R}$$

The short-term (within-subgroup) standard deviation estimate is:

$$\hat{\sigma}_{within} = \frac{\bar{R}}{d_2}$$

| Subgroup Size $n$ | $A_2$ | $D_3$ | $D_4$ | $d_2$ |
| --- | --- | --- | --- | --- |
| 2 | 1.880 | 0 | 3.267 | 1.128 |
| 3 | 1.023 | 0 | 2.574 | 1.693 |
| 4 | 0.729 | 0 | 2.282 | 2.059 |
| 5 | 0.577 | 0 | 2.114 | 2.326 |
| 6 | 0.483 | 0 | 2.004 | 2.534 |
| 7 | 0.419 | 0.076 | 1.924 | 2.704 |
| 8 | 0.373 | 0.136 | 1.864 | 2.847 |
| 9 | 0.337 | 0.184 | 1.816 | 2.970 |
| 10 | 0.308 | 0.223 | 1.777 | 3.078 |

The R chart is examined first. If the range chart is unstable, the X-bar limits are not trustworthy, because they are derived from $\bar{R}$.

#### X-bar and S Chart

When subgroups are larger (commonly $n \geq 10$), the range loses statistical efficiency and the subgroup standard deviation $s$ is preferred. Limits use $A_3$, $B_3$, and $B_4$, and the within-subgroup sigma estimate is $\bar{s}/c_4$, where $c_4$ is a bias-correction constant that depends on $n$. The constants are published in standard SPC references.

#### Individuals and Moving Range Chart (I-MR)

When only one measurement is available per time point, the moving range of consecutive values estimates short-term variation:

$$MR_i = |x_i - x_{i-1}| \qquad \overline{MR} = \frac{1}{k-1}\sum_{i=2}^{k}MR_i$$



$$UCL_X = \bar{x} + 2.660\,\overline{MR} \qquad LCL_X = \bar{x} - 2.660\,\overline{MR}$$



$$UCL_{MR} = 3.267\,\overline{MR} \qquad LCL_{MR} = 0$$

The constant $2.660$ equals $3/d_2$ with $d_2 = 1.128$ for moving ranges of span 2. Individuals charts are more sensitive to non-normality than X-bar charts. [Inference] Heavily skewed data may produce frequent false signals, in which case a transformation or a distribution-appropriate method is worth evaluating.

### Attribute Control Charts

| Chart | Center Line | Control Limits |
| --- | --- | --- |
| p chart | $\bar{p} = \dfrac{\sum d_i}{\sum n_i}$ | $\bar{p} \pm 3\sqrt{\dfrac{\bar{p}(1-\bar{p})}{n_i}}$ |
| np chart | $n\bar{p}$ | $n\bar{p} \pm 3\sqrt{n\bar{p}(1-\bar{p})}$ |
| c chart | $\bar{c}$ | $\bar{c} \pm 3\sqrt{\bar{c}}$ |
| u chart | $\bar{u} = \dfrac{\sum c_i}{\sum n_i}$ | $\bar{u} \pm 3\sqrt{\dfrac{\bar{u}}{n_i}}$ |

Where $d_i$ is the count of defective units in sample $i$, $n_i$ is the sample size, and $c_i$ is the count of defects. Any computed lower limit below zero is set to zero. When $n_i$ varies, the limits are recomputed for each sample, which produces a stepped limit line.

**Example (p chart)**

Five inspection lots of 200 units each had 6, 8, 5, 9, and 12 defective units.

$$\bar{p} = \frac{6+8+5+9+12}{1000} = 0.040$$



$$\sigma_p = \sqrt{\frac{0.040 \times 0.960}{200}} \approx 0.01386$$



$$UCL = 0.040 + 3(0.01386) \approx 0.0816 \qquad LCL = 0.040 - 0.0416 < 0 \Rightarrow 0$$

| Lot | Defectives | Proportion | Within Limits? |
| --- | --- | --- | --- |
| 1 | 6 | 0.030 | Yes |
| 2 | 8 | 0.040 | Yes |
| 3 | 5 | 0.025 | Yes |
| 4 | 9 | 0.045 | Yes |
| 5 | 12 | 0.060 | Yes |

Lot 5 is the highest but remains inside the limit of 0.0816, so there is no signal. [Inference] A rising pattern in later lots would be worth watching, since attribute charts are less sensitive than variables charts and need larger samples to detect modest changes.

**Key Points**

- Attribute charts need much larger samples than variables charts. A common guideline is a sample size large enough that the expected number of defectives, $n\bar{p}$, is at least about 5 [Inference].
- Variables data carry more information per unit, so a measured characteristic should be charted as variables data when possible, rather than converted to pass/fail.

### Rational Subgrouping

Rational subgrouping means arranging samples so that variation **within** a subgroup reflects only common causes, while special causes show up **between** subgroups.

| Decision | Guidance |
| --- | --- |
| Subgroup composition | Consecutive units from the same machine, cavity, shift, and material lot, so within-subgroup variation is short-term |
| Sampling frequency | Frequent enough to detect expected shifts before significant output is made, balanced against measurement cost |
| Subgroup size | Commonly 3 to 5 for X-bar and R, constant within a chart |
| Multiple streams | Chart each cavity, spindle, or line separately, or use a stream-aware method. Mixing streams on one chart inflates the range and hides shifts |
| Baseline volume | Commonly cited guidance is at least 25 subgroups (about 100 or more readings) before computing trial limits |

A frequent failure is drawing a subgroup across different material lots or shifts. This inflates $\bar{R}$, widens the limits, and makes the chart insensitive.

### Implementing SPC

SPC implementation is conventionally divided into two phases.

| Phase | Name | Activity |
| --- | --- | --- |
| Phase I | Retrospective analysis | Collect baseline data, compute trial limits, find and remove special-cause points with known causes, recompute until the baseline is stable |
| Phase II | Prospective monitoring | Apply the established limits to new data, react to signals, and revise limits only after a verified, intentional process change |

Recommended steps:

1. **Select characteristics.** Prioritize special, key, and critical characteristics identified by risk analysis. In the automotive approach, these come from the Process Failure Mode and Effects Analysis (PFMEA, a structured risk analysis of process steps) and are recorded in the Control Plan (the document specifying how each characteristic is controlled, measured, and reacted to).
2. **Qualify the measurement system.** Perform Measurement System Analysis (MSA), the statistical evaluation of variation introduced by gauges and operators, before collecting chart data.
3. **Define the sampling plan.** Choose the chart type, subgroup size, frequency, and subgroup logic.
4. **Collect baseline data** during representative production, covering normal changes in operators, tools, and materials.
5. **Compute trial limits and examine stability,** investigating any out-of-control points.
6. **Assess capability** only once stability is demonstrated.
7. **Deploy charts with a reaction plan** that states who responds, what they do, and how product is contained.
8. **Review periodically** and revise limits only after process changes are verified.

### Interpreting Signals

A point outside the control limits is the primary signal. Supplementary pattern rules increase sensitivity to smaller shifts at the cost of more false alarms. Rule sets vary between publications. The Western Electric rules and the Nelson rules are the most common.

| Pattern | Typical Rule | Suggested Meaning |
| --- | --- | --- |
| One point beyond three sigma | Western Electric 1, Nelson 1 | Abrupt change or outlier |
| Two of three consecutive points beyond two sigma, same side | Western Electric 2 | Emerging shift |
| Four of five consecutive points beyond one sigma, same side | Western Electric 3 | Small shift |
| Eight consecutive points on one side of the center line (Western Electric), nine in Nelson's version | Western Electric 4, Nelson 2 | Sustained shift in the mean |
| Six consecutive points steadily increasing or decreasing | Nelson 3 | Drift, such as tool wear |
| Fourteen consecutive points alternating up and down | Nelson 4 | Systematic alternation, such as two alternating streams |
| Fifteen consecutive points within one sigma of center | Nelson 7 | Stratification or inflated limits, possibly mixed streams |
| Eight consecutive points beyond one sigma on either side | Nelson 8 | Mixture of populations |

Each additional rule raises the false-alarm rate. Organizations normally select a limited rule set and document it in the Control Plan.

**Example (rule detection on an individuals series)**

The following script flags a point beyond three sigma and a run of nine points on one side of the center line. It requires Python 3.6 or later.

```python
CENTER, SIGMA = 50.0, 2.0
UCL = CENTER + 3 * SIGMA
LCL = CENTER - 3 * SIGMA

data = [49, 51, 50, 51, 52, 51, 53, 52, 51, 52, 53, 51, 57, 50]

run_len, run_sign = 0, 0
for i, x in enumerate(data, start=1):
    sign = (x > CENTER) - (x < CENTER)
    if sign != 0 and sign == run_sign:
        run_len += 1
    else:
        run_len = 1 if sign != 0 else 0
        run_sign = sign

    if x > UCL or x < LCL:
        print(f"Point {i}: Rule 1 (beyond 3-sigma limit)")
    if run_len >= 9:
        print(f"Point {i}: Rule 2 (9 consecutive on one side of center)")
```

**Output**

```text
Point 12: Rule 2 (9 consecutive on one side of center)
Point 13: Rule 1 (beyond 3-sigma limit)
Point 13: Rule 2 (9 consecutive on one side of center)
```

The run signal at point 12 appears before the single-point excursion at point 13. It would have warned of the sustained upward shift earlier, which is the practical value of supplementary rules.

### Process Capability and Performance

Capability compares the process spread to the specification width. It is valid only for a stable process, and the standard formulas assume approximately normal data.

$$C_p = \frac{USL - LSL}{6\hat{\sigma}_{within}} \qquad C_{pk} = \frac{\min(USL - \bar{x},\ \bar{x} - LSL)}{3\hat{\sigma}_{within}}$$



$$P_p = \frac{USL - LSL}{6s} \qquad P_{pk} = \frac{\min(USL - \bar{x},\ \bar{x} - LSL)}{3s}$$

Where $s$ is the overall sample standard deviation, which includes between-subgroup variation, and $\hat{\sigma}_{within}$ is the short-term estimate such as $\bar{R}/d_2$.

| Index | Variation Basis | Interpretation |
| --- | --- | --- |
| $C_p$ | Short-term (within) | Potential capability if perfectly centered |
| $C_{pk}$ | Short-term (within) | Capability accounting for centering |
| $P_p$ | Long-term (overall) | Overall spread versus tolerance |
| $P_{pk}$ | Long-term (overall) | Actual performance accounting for centering |

A large gap between $C_{pk}$ and $P_{pk}$ indicates substantial between-subgroup variation, such as drift or lot-to-lot shifts.

#### Relationship to Defect Rate

For a centered, stable, normal process where $C_p = C_{pk}$, the approximate two-sided nonconforming fraction is:

| $C_{pk}$ | Approximate Nonconforming (ppm) |
| --- | --- |
| 1.00 | 2,700 |
| 1.33 | 63 |
| 1.67 | 0.57 |
| 2.00 | 0.002 |

These values assume exact normality, no drift, and an accurate measurement system. Real defect rates usually differ.

#### Commonly Cited Acceptance Guidance

| Index Value | Common Interpretation |
| --- | --- |
| Greater than 1.67 | Capable, process meets the requirement |
| 1.33 to 1.67 | Acceptable, with attention and possible improvement |
| Less than 1.33 | Not capable, with containment and improvement action |

These thresholds are common in automotive practice. Aerospace, medical, and other customers may set different targets, so the contractual figure governs. For safety or key characteristics, higher targets are sometimes specified.

#### Non-Normal Data

When data are clearly non-normal, normal-based indices can be misleading. Common approaches include:

- Transformations (for example, Box-Cox or Johnson).
- Fitting an appropriate distribution (for example, Weibull or lognormal).
- The percentile method, which replaces $\pm 3\sigma$ with the 0.135th and 99.865th percentiles:

$$C_{pk} = \min\left(\frac{USL - X_{50}}{X_{99.865} - X_{50}},\ \frac{X_{50} - LSL}{X_{50} - X_{0.135}}\right)$$

Where $X_{50}$ is the median and $X_{0.135}$, $X_{99.865}$ are the lower and upper percentiles. Characteristics bounded naturally at zero, such as flatness, runout, or position, are inherently one-sided and skewed, and are frequently treated this way.

**Example (X-bar and R chart with capability)**

Eight subgroups of five measurements of a shaft diameter (specification $10.00 \pm 0.10$ mm) are analyzed. Eight subgroups are used only for compactness. Real baseline studies use at least 25.

```python
subgroups = [
    [10.02, 10.00, 9.98, 10.01, 10.04],
    [10.03, 10.01, 10.00, 9.99, 10.02],
    [9.98, 10.00, 10.02, 10.01, 9.99],
    [10.01, 10.03, 10.02, 10.00, 10.04],
    [9.99, 10.01, 10.00, 10.02, 9.98],
    [10.00, 10.02, 10.01, 9.97, 10.03],
    [10.02, 10.00, 10.03, 10.01, 10.01],
    [9.99, 10.00, 10.01, 10.00, 9.98],
]
A2, D3, D4, d2 = 0.577, 0.0, 2.114, 2.326   # constants for n = 5
LSL, USL = 9.90, 10.10

means = [sum(s) / len(s) for s in subgroups]
ranges = [max(s) - min(s) for s in subgroups]
xbb = sum(means) / len(means)
rbar = sum(ranges) / len(ranges)

ucl_x, lcl_x = xbb + A2 * rbar, xbb - A2 * rbar
ucl_r, lcl_r = D4 * rbar, D3 * rbar

bad_x = [i for i, m in enumerate(means, 1) if m > ucl_x or m < lcl_x]
bad_r = [i for i, r in enumerate(ranges, 1) if r > ucl_r or r < lcl_r]

sigma = rbar / d2
cp = (USL - LSL) / (6 * sigma)
cpk = min(USL - xbb, xbb - LSL) / (3 * sigma)

print(f"Grand mean: {xbb:.4f}")
print(f"Average range: {rbar:.4f}")
print(f"X-bar chart: LCL={lcl_x:.4f} CL={xbb:.4f} UCL={ucl_x:.4f}")
print(f"R chart: LCL={lcl_r:.4f} CL={rbar:.4f} UCL={ucl_r:.4f}")
print(f"Out-of-control means: {bad_x if bad_x else 'none'}")
print(f"Out-of-control ranges: {bad_r if bad_r else 'none'}")
print(f"sigma_within: {sigma:.4f}")
print(f"Cp={cp:.2f} Cpk={cpk:.2f}")
```

**Output**

```text
Grand mean: 10.0070
Average range: 0.0425
X-bar chart: LCL=9.9825 CL=10.0070 UCL=10.0315
R chart: LCL=0.0000 CL=0.0425 UCL=0.0898
Out-of-control means: none
Out-of-control ranges: none
sigma_within: 0.0183
Cp=1.82 Cpk=1.70
```

The process is stable on both charts, and a $C_{pk}$ of 1.70 meets the commonly cited 1.67 guidance. The mean sits slightly above the nominal, which is why $C_{pk}$ is lower than $C_p$. Exact last-digit output may vary by platform due to floating-point arithmetic.

### Measurement System Prerequisite

Chart data combine true process variation and measurement variation:

$$\sigma_{observed}^2 = \sigma_{process}^2 + \sigma_{measurement}^2$$

If measurement variation is large, control limits widen, capability appears worse, and real shifts are masked. Gage Repeatability and Reproducibility (Gage R&R) studies quantify the measurement share:

$$\%GRR = \frac{\sigma_{GRR}}{\sigma_{TV}} \times 100$$

Where $\sigma_{GRR}$ is the combined repeatability and reproducibility standard deviation and $\sigma_{TV}$ is the total observed standard deviation. A commonly used interpretation treats results below 10% as acceptable, 10% to 30% as conditionally acceptable depending on the application, and above 30% as generally unacceptable. Resolution, bias, linearity, and stability are also evaluated. In multi-tier chains, a supplier and its customer measuring the same characteristic with different gauges is a frequent source of dispute, so correlation studies between laboratories are standard practice.

### Advanced and Specialized Charts

#### EWMA Chart

The Exponentially Weighted Moving Average chart gives recent observations more weight, making it sensitive to small, persistent shifts:

$$z_t = \lambda x_t + (1-\lambda)z_{t-1}, \qquad z_0 = \mu_0, \qquad 0 < \lambda \leq 1$$



$$UCL_t,\ LCL_t = \mu_0 \pm L\sigma\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2t}\right]}$$

Typical choices are $\lambda$ between 0.05 and 0.25 and $L$ near 3. Smaller $\lambda$ detects smaller shifts but responds more slowly to large ones.

#### CUSUM Chart

The Cumulative Sum chart accumulates deviations from a target $\mu_0$. With reference value $K$ (often $0.5\sigma$):

$$C_t^{+} = \max\left(0,\ x_t - (\mu_0 + K) + C_{t-1}^{+}\right)$$



$$C_t^{-} = \max\left(0,\ (\mu_0 - K) - x_t + C_{t-1}^{-}\right)$$

A signal occurs when either statistic exceeds a decision interval $H$ (commonly about $4\sigma$ to $5\sigma$).

#### Other Specialized Methods

| Method | Situation |
| --- | --- |
| Short-run and target charts | Low-volume, high-mix production where each part number has too few points for its own chart. Data are normalized to deviation from target and scaled |
| Between-within (I-MR-R or I-MR-S) charts | Data where lot-to-lot variation is a recognized component, common with batch and raw-material inputs |
| Multivariate charts (Hotelling's $T^2$) | Several correlated characteristics monitored simultaneously |
| Residual charts for autocorrelated data | Processes such as continuous chemical or thermal operations where successive values are not independent |
| g and t charts | Rare events, such as counts or time between failures |
| Zone and pre-control charts | Simplified operator-level tools [Inference]. Statistically less rigorous, and their use should be justified |

### SPC Across Tiered Supply Structures

SPC in a tiered supply chain differs from SPC inside a single plant because process variation crosses organizational boundaries. The Tier 1 supplier's assembly process consumes parts whose variation was created in Tier 2 and Tier 3.

#### Role of SPC at Each Tier

| Tier | Typical Processes | SPC Focus | Evidence Provided Upward |
| --- | --- | --- | --- |
| Tier 3 | Raw material, resin, bar stock, castings, chemicals | Lot chemistry, hardness, melt index, dimensional or purity attributes, lot-to-lot stability | Certificates with lot data, capability or process-stability summaries |
| Tier 2 | Machining, stamping, molding, special processes (heat treat, plating) | Key dimensions, process parameters (temperature, time, pressure, bath chemistry) | Control charts, capability studies, parameter records |
| Tier 1 | Sub-assembly, integration, module testing | Assembly torque, fit, leak and functional test results, defects per unit | Control charts, defect trends, test distributions |
| OEM | Final assembly, vehicle or system integration | End-of-line performance, incoming quality trends | Feedback to the tiers, requirements flow-down |

#### Requirements Flow-Down

A higher tier normally communicates SPC expectations through the purchase order, quality agreement, or supplier quality manual. A practical flow-down specifies:

- The characteristics requiring SPC (special, key, and critical characteristics and their symbols).
- Required chart types, subgroup size, and sampling frequency, or the requirement that the supplier define them in the Control Plan.
- Capability or performance index targets, and the index (for example, $P_{pk}$ for initial studies, $C_{pk}$ for ongoing) and baseline sample size expected.
- Reaction and escalation rules, including containment duration and notification time.
- Data sharing and retention expectations (summary indices, raw data access, audit rights).
- Change-notification obligations that can invalidate existing control limits, such as new tooling or material source.

Related frameworks include the automotive requirement to identify statistical tools during quality planning and to include them in the Control Plan (IATF 16949 monitoring and statistical tool clauses), and the aerospace practice of managing variation of key characteristics (SAE AS9103). Clause numbering and wording vary by edition, so consult the current standard and customer-specific requirements.

#### Variation Propagation Through Tiers

Independent variation sources accumulate. For an assembly characteristic that is a linear combination of component characteristics, the combined standard deviation is the root-sum-square (RSS):

$$\sigma_{assembly} = \sqrt{\sum_{i=1}^{m} c_i^2\sigma_i^2}$$

Where $c_i$ is the sensitivity coefficient of the assembly characteristic to component $i$ (equal to $\pm 1$ for a simple linear stack) and $\sigma_i$ is the standard deviation of component $i$.

**Example (stack of three components from three tiers)**

| Component | Source | $\sigma_i$ (mm) |
| --- | --- | --- |
| A | Tier 2 machined housing | 0.020 |
| B | Tier 2 stamped bracket | 0.030 |
| C | Tier 3 supplied cast insert | 0.040 |

$$\sigma_{assembly} = \sqrt{0.020^2 + 0.030^2 + 0.040^2} = \sqrt{0.0029} \approx 0.0539 \text{ mm}$$

The statistical $\pm 3\sigma$ stack is about $\pm 0.162$ mm. A worst-case arithmetic stack of the individual $\pm 3\sigma$ ranges gives $\pm 0.27$ mm. RSS is only valid when the components are independent, centered, and stable, which is precisely what SPC at each tier is meant to demonstrate. A single off-center or drifting source invalidates the RSS assumption and moves the assembly mean, an outcome the RSS formula does not capture.

#### Lot-to-Lot Variation and the Limits of Within-Lot Data

In supply chains, material and component lots frequently differ from one another more than units within a lot do. The total variance decomposes as:

$$\sigma_{total}^2 = \sigma_{within}^2 + \sigma_{between}^2$$

**Example**

If a supplier reports $\sigma_{within} = 0.018$ mm from short-term subgroups and the lot-to-lot component is $\sigma_{between} = 0.012$ mm, the total is:

$$\sigma_{total} = \sqrt{0.018^2 + 0.012^2} \approx 0.0216 \text{ mm}$$

For a tolerance width of 0.20 mm, the capability based on within-lot variation alone is $C_p = \dfrac{0.20}{6(0.018)} \approx 1.85$, while the capability using total variation is $\dfrac{0.20}{6(0.0216)} \approx 1.54$. A supplier reporting only within-lot capability can therefore overstate the capability that the next tier actually experiences. This is why customers often request long-term performance indices ($P_{pk}$) and between-within charts alongside short-term $C_{pk}$.

#### Escalation Across Tiers

When a signal occurs, the question is not only what happened in the process but who downstream has already received affected product.

```mermaid
flowchart TD
    A["SPC signal at a tier"] --> B["Verify measurement system and data entry"]
    B --> C{"Signal confirmed?"}
    C -->|"No"| D["Log and continue monitoring"]
    C -->|"Yes"| E["Contain: segregate and sort suspect output"]
    E --> F{"Suspect product already shipped?"}
    F -->|"Yes"| G["Notify next tier with lot and date range"]
    F -->|"No"| H["Root cause analysis"]
    G --> H
    H --> I["Implement corrective action"]
    I --> J["Verify effectiveness on chart and capability"]
    J --> K{"Process changed intentionally?"}
    K -->|"Yes"| L["Recompute limits and update Control Plan"]
    K -->|"No"| M["Resume monitoring with existing limits"]
```

#### Incoming Inspection and Supplier Trust

SPC evidence can reduce the need for incoming inspection at the receiving tier, but the reduction should be earned and evidence-based. A commonly used progression is:

| Supplier Status | Typical Receiving Approach |
| --- | --- |
| New or unproven | Full sampling inspection, for example per an acceptance sampling standard such as ANSI/ASQ Z1.4 (attribute lot sampling), with SPC data reviewed |
| Developing | Reduced sampling with periodic verification of supplier SPC data |
| Proven (stable, capable, low ppm history) | Certificate or data-based acceptance with audit and periodic verification [Inference] |

[Inference] Skip-lot or reduced inspection programs depend on the receiving organization's risk policy, the characteristic's criticality, and the contractual terms, and should be defined in a documented supplier quality procedure.

#### Data Integrity and Trust Verification

Because the receiving tier often cannot observe the sending tier's process, it should periodically verify the quality of SPC data itself:

- **Audit** the data collection (gauge calibration, subgroup logic, treatment of out-of-control points).
- **Cross-check** supplier data against the customer's incoming measurements using the same method and gauge type.
- **Look for warning signs** of manipulated or unrealistic data, such as perfectly flat charts, repeated rounding patterns, suspiciously uniform capability across lots, or limits that never change after process changes.
- **Review raw data** and chart history rather than relying solely on a single reported $C_{pk}$ number.

#### Special Processes and Process-Parameter SPC

For processes where the result cannot be fully verified by inspecting the output (heat treating, plating, coating, welding, molding), SPC is often applied to **process parameters** (furnace temperature, bath concentration, weld current) in addition to or instead of product characteristics. Aerospace and automotive customers commonly assess these processes through dedicated audit programs (for example, Nadcap in aerospace and the AIAG CQI assessments in automotive), with SPC on controlling parameters a frequent expectation.

### Digital SPC and Data Architecture

Modern SPC increasingly relies on automated data capture and integration:

- **Direct gauge integration:** digital gauges, coordinate measuring machines, and inline sensors push readings into the SPC system, reducing transcription error.
- **Manufacturing execution and historian systems:** real-time process data from controllers feed charts and alarms.
- **Supplier portals:** suppliers upload summary indices or raw data for the customer's review, with traceability by lot and part revision.
- **Automated rule evaluation and alarms:** the system evaluates signal rules and notifies responsible personnel according to the reaction plan.
- **Traceability links:** each chart point links to a lot, machine, tool, operator, and material heat or batch number.

[Inference] Digital SPC improves timeliness and completeness, but it also makes it easy to generate thousands of charts that nobody acts on. The effectiveness of the program depends on documented reaction plans, trained responders, and prioritization by risk.

### Performance Indicators

| Indicator | Definition |
| --- | --- |
| Percentage of special characteristics under SPC | Characteristics with an active, reviewed chart divided by the total designated |
| Capability attainment rate | Share of monitored characteristics meeting the target index |
| Signal response time | Time from out-of-control signal to documented containment |
| Out-of-control action plan completion | Share of signals with documented cause and action |
| Supplier ppm | $\dfrac{N_{nonconforming}}{N_{received}} \times 10^{6}$ |
| Chart review compliance | Charts reviewed on schedule divided by charts scheduled |

### Common Pitfalls

1. Computing control limits from specification limits or from a target rather than from process data.
2. Plotting specification limits on an X-bar chart and judging subgroup means against them.
3. Using a subgroup that spans multiple streams, lots, or shifts, which inflates the range and hides signals.
4. Calculating capability on an unstable process, producing an index that predicts nothing.
5. Recalculating limits whenever a point goes out of control, thereby "absorbing" the special cause into the limits.
6. Adjusting the process after every point inside the limits (tampering).
7. Starting charts without an MSA, so measurement noise dominates.
8. Reporting only short-term $C_{pk}$ for characteristics with significant lot-to-lot variation.
9. Having no reaction plan, or one that stops at "inform supervisor."
10. Collecting data that are never reviewed, so the charts become a compliance exercise.
11. Applying normal-based capability to strongly non-normal or bounded characteristics without checking.
12. Failing to reset or revalidate limits after a deliberate process change, such as new tooling or a new material source.

### Best Practices

- Chart the characteristics that carry the most risk, and avoid charting everything.
- Qualify the gauge before the chart, and keep calibration and gauge identification linked to the data.
- Define subgroup logic deliberately and write it into the Control Plan.
- Chart separately for each cavity, spindle, or line unless a stream-aware method is used.
- Establish Phase I baseline limits with enough data and with documented treatment of removed points.
- Write reaction plans in operational language (who, what, how fast, containment scope) and rehearse them.
- Report both short-term and long-term indices to customers, with a clear statement of the data window and subgroup method.
- Flow down SPC requirements and reaction obligations to sub-tier suppliers, and verify them through audits and data cross-checks.
- Link change management to limit revalidation, so process or material changes automatically trigger a review of the charts.
- Review chart effectiveness periodically, retiring charts that no longer add value and adding charts where escapes occurred.

**Conclusion**

Statistical Process Control gives every tier an objective, data-driven way to demonstrate that its process is stable and capable, and to detect change before nonconforming product moves downstream. Across a tiered supply structure, its value multiplies: variation created at one tier is inherited by the next, so consistent chart design, honest subgrouping, verified measurement systems, and disciplined reaction plans at each tier determine how well the whole chain performs. SPC works best when treated as a continuing management practice supported by timely action, not as a reporting deliverable.

**Related Topics**

- Process capability analysis and long-term performance studies
- Measurement System Analysis (Gage R&R, bias, linearity, stability)
- Production Part Approval Process and initial process studies
- Control Plan and Process FMEA alignment for special characteristics
- Acceptance sampling plans and supplier incoming inspection strategy
- Variation management of key characteristics (SAE AS9103)
- Tolerance stack-up analysis and statistical tolerancing
- EWMA, CUSUM, and multivariate control charts
- Short-run SPC for high-mix, low-volume production
- Supplier scorecards, ppm tracking, and supplier development
- Real-time process monitoring with industrial data historians and IIoT