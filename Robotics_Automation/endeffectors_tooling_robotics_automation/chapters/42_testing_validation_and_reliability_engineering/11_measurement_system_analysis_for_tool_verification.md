## Measurement System Analysis for Tool Verification


### Introduction and Scope

**Measurement System Analysis (MSA)** is the structured evaluation of a measurement process: the instrument, reference standards, fixtures, software, environment, and people. Its purpose is to establish how much of the observed variation comes from the measurement system rather than from the thing being measured.

**Tool verification** is the act of confirming that an end-effector or tool performs within its specified limits. It is done at commissioning, after maintenance or a tool change, at periodic intervals, or continuously in-line. Typical checks include:

- Gripper holding force and finger stroke
- Vacuum level and decay rate
- Tool Center Point (TCP) position and orientation
- Screwdriver torque
- Dispensing volume and bead geometry
- Welding electrode force and current
- Tool-changer coupling repeatability

Every verification decision is a comparison of a *measured* value against a limit. If the measurement system is biased, noisy, unstable, or has coarse resolution, the decision is unreliable. Good tools get rejected, worn tools get passed, and any capability or trend analysis built on the data is distorted.

This reference covers:

- The statistical properties of a measurement system (bias, linearity, stability, repeatability, reproducibility, resolution)
- How to plan and execute studies for each property
- Gage Repeatability and Reproducibility (Gage R&R) using ANOVA
- Destructive and attribute studies
- Calibration traceability and uncertainty budgets
- Guard-banding and decision rules
- Tool-specific verification examples
- A reference Python implementation

**Key Points**

- A verification result is only as trustworthy as the measurement system that produced it. Qualify the measurement system *before* using it to judge a tool.
- Measurement variation adds to process variation in variance, not in standard deviation: $\sigma^2_{\text{obs}} = \sigma^2_{\text{true}} + \sigma^2_{\text{ms}}$.
- MSA addresses two families of error: *location* errors (bias, linearity, stability) and *width* errors (repeatability, reproducibility).
- The reference instrument used to verify a tool must be substantially more capable than the tool tolerance it is judging.

---

### Why Measurement Quality Matters for End-Effectors

End-effector verification has several features that make measurement harder than typical dimensional inspection.

- **Small, fast, or transient quantities.** Grip force builds in milliseconds, vacuum decays over seconds, and weld current lasts a few cycles of the supply frequency. Sensor bandwidth, sampling rate, and filtering shape the measured value.
- **Interaction with the tool.** A force sensor placed between the jaws has its own stiffness and can alter the thing it measures.
- **Embedded sensors.** The measurement system often includes in-tool sensors (strain gauges, pressure transducers, encoders, motor-current estimates) plus a data acquisition chain and an algorithm that turns raw samples into a pass/fail feature.
- **Destructive or semi-destructive checks.** Weld nugget diameter by peel test and adhesive bond strength cannot be repeated on the same unit.
- **Few operators, many setups.** Automated verification has no human appraiser, but reproducibility effects still exist across stations, fixtures, re-mountings, shifts, and sensor units.
- **Environmental effects.** Temperature changes zero offsets and tool geometry, and air supply pressure fluctuates.

A measurement system that is "good enough" for a loose tolerance can be inadequate for a tight one, so the study must be tied to the tolerance and to the decision being made.

---

### Impact of Measurement Error on Verification Decisions

Measurement error causes two kinds of wrong decisions.

| Decision Error | Description | Consequence for Tooling |
| --- | --- | --- |
| False accept (consumer risk) | A tool that is out of tolerance is measured as in tolerance | Worn or damaged tool stays in service; nonconforming product reaches the customer |
| False reject (producer risk) | A tool that is in tolerance is measured as out of tolerance | Unnecessary tool changes, downtime, wasted consumables |

Measurement variance also distorts apparent capability. If a measurement system has capability $C_{p,ms} = \dfrac{T}{6\sigma_{ms}}$ with $T = USL - LSL$, then the observed capability relates to the true capability by:

$$\frac{1}{C_{p,\text{obs}}^2} = \frac{1}{C_{p,\text{true}}^2} + \frac{1}{C_{p,ms}^2}$$

**Example.** A process has true $C_p = 1.67$, and the measurement system consumes 30% of the tolerance ($6\sigma_{ms}/T = 0.30$, so $C_{p,ms} = 3.33$):

$$\frac{1}{C_{p,\text{obs}}^2} = \frac{1}{1.67^2} + \frac{1}{3.33^2} = 0.3586 + 0.0900 = 0.4486 \;\Rightarrow\; C_{p,\text{obs}} \approx 1.49$$

The process appears noticeably worse than it is, which can trigger needless tool replacement and improvement effort.

---

### Vocabulary of Measurement Quality

| Term | Definition | Typical Tool-Verification Example |
| --- | --- | --- |
| Measurand | The quantity intended to be measured | Peak grip force at the fingertip |
| Reference value | An accepted value for an artifact or condition, traceable to a standard | Deadweight-applied 50.00 N |
| Accuracy | Closeness of a measurement to the reference value (the combination of trueness and precision per ISO 5725) | Torque transducer reading versus a calibrated reference |
| Bias | Difference between the average of repeated measurements and the reference value | Sensor reads 0.4% high |
| Linearity | Change in bias across the measurement range | Gain error grows with force |
| Stability (drift) | Change in bias over time for the same artifact | Zero shift over a shift as electronics warm up |
| Repeatability | Variation when the same operator/setup measures the same item repeatedly in short succession (equipment variation, EV) | Repeated vacuum readings of one cup |
| Reproducibility | Variation in the average of measurements made under different conditions (appraiser, station, fixture, day), often called appraiser variation (AV) | Different stations measuring the same gripper |
| Resolution (discrimination) | Smallest change the system can detect | 0.01 N display increment |
| Sensitivity | Smallest input producing a detectable output change | Minimum detectable force step |
| Calibration | Comparison to a traceable reference to determine and correct errors | Annual force-sensor calibration |
| Traceability | Unbroken chain of comparisons to national or international standards | Reference transducer calibrated by an accredited lab |

---

### Variance Structure of a Measurement System

The observed variation decomposes hierarchically:

$$\sigma^2_{\text{obs}} = \sigma^2_{\text{part}} + \sigma^2_{\text{ms}}, \qquad \sigma^2_{\text{ms}} = \sigma^2_{\text{repeat}} + \sigma^2_{\text{reprod}}$$



$$\sigma^2_{\text{reprod}} = \sigma^2_{\text{operator}} + \sigma^2_{\text{operator}\times\text{part}}$$

Here "part" means whichever item is being measured. For tool verification this may be a reference artifact, a tool, a produced part, or a test condition. "Operator" generalizes to any reproducibility factor: person, station, fixture, sensor unit, or day.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 350" width="680" height="350" role="img" aria-labelledby="mt1">
<title id="mt1">Measurement System Variance Decomposition (svg_diagram)</title>
<rect x="0" y="0" width="680" height="350" fill="#ffffff" />
<text x="340" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222222">Measurement System Variance Decomposition (svg_diagram)</text>
<g stroke="#555555" stroke-width="1.5" fill="none">
<line x1="340" y1="84" x2="340" y2="104" />
<line x1="190" y1="104" x2="490" y2="104" />
<line x1="190" y1="104" x2="190" y2="124" />
<line x1="490" y1="104" x2="490" y2="124" />
<line x1="490" y1="164" x2="490" y2="184" />
<line x1="375" y1="184" x2="572" y2="184" />
<line x1="375" y1="184" x2="375" y2="204" />
<line x1="572" y1="184" x2="572" y2="204" />
<line x1="572" y1="248" x2="572" y2="266" />
<line x1="465" y1="266" x2="607" y2="266" />
<line x1="465" y1="266" x2="465" y2="284" />
<line x1="607" y1="266" x2="607" y2="284" />
</g>
<line x1="190" y1="164" x2="190" y2="204" stroke="#999999" stroke-width="1.5" stroke-dasharray="5,4" />
<rect x="240" y="44" width="200" height="40" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="340" y="69" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#0d47a1">Observed variation (σ²obs)</text>
<rect x="90" y="124" width="200" height="40" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="190" y="149" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#1b5e20">Part-to-part (σ²part)</text>
<rect x="390" y="124" width="200" height="40" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="490" y="149" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#e65100">Measurement system (σ²ms)</text>
<rect x="290" y="204" width="170" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="375" y="223" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Repeatability (EV)</text>
<text x="375" y="239" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">same setup, repeated</text>
<rect x="475" y="204" width="195" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="572" y="223" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Reproducibility (AV)</text>
<text x="572" y="239" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">between operators/setups</text>
<rect x="400" y="284" width="130" height="44" rx="6" fill="#fffde7" stroke="#fbc02d" stroke-width="1.5" />
<text x="465" y="303" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Operator / setup</text>
<text x="465" y="319" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">σ²O</text>
<rect x="545" y="284" width="125" height="44" rx="6" fill="#fffde7" stroke="#fbc02d" stroke-width="1.5" />
<text x="607" y="303" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Interaction</text>
<text x="607" y="319" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">σ²PO</text>
<rect x="20" y="204" width="240" height="70" rx="6" fill="#fafafa" stroke="#999999" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="140" y="226" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Location errors (assessed separately)</text>
<text x="140" y="244" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">Bias, linearity, stability</text>
<text x="140" y="260" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">(systematic, correctable)</text>
</svg>

---

### MSA Program Workflow

The sequence matters. Location errors and resolution should be understood before a width study is interpreted, and calibration comes first.

```mermaid
flowchart TD
    A["Define measurand, tolerance, and decision to be made"] --> B["Select measurement system and reference artifacts"]
    B --> C["Confirm calibration and traceability"]
    C --> D["Check resolution and range suitability"]
    D --> E{"Resolution adequate?"}
    E -->|No| F["Upgrade sensor, ADC, or display"]
    F --> D
    E -->|Yes| G["Location studies: bias, linearity, stability"]
    G --> H{"Location errors acceptable or correctable?"}
    H -->|No| I["Recalibrate, compensate, or replace system"]
    I --> G
    H -->|Yes| J["Width studies: Gage R&R, Type 1, or attribute agreement"]
    J --> K{"Meets acceptance criteria?"}
    K -->|No| L["Reduce sources: fixture, filtering, method, environment"]
    L --> J
    K -->|Yes| M["Estimate uncertainty and set decision rule or guard band"]
    M --> N["Release for tool verification"]
    N --> O["Ongoing stability monitoring and periodic recalibration"]
    O --> P{"Drift, damage, or change event?"}
    P -->|Yes| C
    P -->|No| O
```

---

### Measurement Systems Used in Tool Verification

| Verified Characteristic | Common Reference/Measurement Method | Key Measurement Concerns |
| --- | --- | --- |
| Gripper holding/closing force | Calibrated load cell or force-sensing fixture between jaws | Fixture stiffness changes the grip dynamics; bandwidth; off-axis loading; contact geometry |
| Collaborative gripper contact force/pressure | Force and pressure measurement device with defined spring rate and sensing area, per the applicable collaborative-robot safety guidance (e.g., ISO/TS 15066) | Device stiffness must match the intended body-region model; sampling rate must capture the peak |
| Finger stroke/position | LVDT, linear encoder, gauge pins, dial/non-contact displacement sensor | Jaw play, contact repeatability, thermal growth |
| Vacuum level and decay | Calibrated vacuum gauge or transducer, calibrated leak/orifice | Tubing volume, response time, port location, atmospheric pressure compensation |
| TCP position and repeatability | Laser tracker, touch-probe/calibration sphere, ball bar, vision, CMM | Instrument uncertainty versus robot repeatability; warm-up; thermal drift |
| Screwdriver/torque tool | Torque transducer with rundown fixture (joint simulator) | Joint stiffness and rate affect results; transducer range and resolution; sampling and filtering |
| Dispensed volume | Gravimetric (precision balance) | Evaporation, buoyancy, balance resolution, vibration |
| Bead geometry/position | Vision or laser profilometer | Calibration, lighting, edge-detection algorithm, thresholds |
| Weld electrode force | Electrode force gauge | Alignment, response time, dynamic versus static force |
| Weld current | Current meter with Rogowski coil | Waveform shape, bandwidth, calibration for the weld waveform type |
| Weld nugget size | Peel/chisel test, sectioning, ultrasonic inspection | Destructive; operator judgment; nested study required |
| Tool-changer repeatability | Non-contact displacement probes or dial indicators over repeated change cycles | Probe mounting, tool seating, contamination |
| In-line pass/fail (seal OK, pick OK) | Controller threshold on sensor signal; vision | Threshold placement, attribute agreement with a reference decision |

A measurement system for tool verification is the whole chain, including sensor, mounting, signal conditioning, ADC, filter, algorithm (peak detection, averaging window, threshold), and reporting. Study all of it as used, not just the sensor in isolation.

---

### Resolution and Discrimination

Resolution limits what any other study can show. A common guideline is that the measurement increment should be no coarser than about one tenth of the tolerance or of the process variation, whichever is smaller. A related check is the range chart from a repeatability study: it should contain at least about five distinct possible values within its control limits. If the ranges are almost always zero or take only two or three values, the data are "stacked" and resolution is inadequate.

For digital systems, quantization contributes an uncertainty component. For a display or ADC with increment $\delta$, treating the rounding error as uniformly distributed gives:

$$u_{\text{res}} = \frac{\delta}{2\sqrt{3}}$$

Be aware of *effective* resolution, which can differ from displayed resolution. A 16-bit ADC with a noisy front end may have fewer usable bits, and a display that shows four decimals may be driven by a sensor accurate to only two.

---

### Calibration, Traceability, and Test Uncertainty Ratio

Calibration establishes the relationship between the instrument indication and a traceable reference. Traceability requires documented, unbroken comparison to national or international standards, each step with a stated uncertainty. Relevant standards include ISO/IEC 17025 (competence of calibration laboratories) and ISO 10012 (measurement management systems). Force-measuring instrument calibration is addressed by ISO 376, and hand torque tool testing by ISO 6789.

The **Test Uncertainty Ratio (TUR)** compares the tolerance being verified to the expanded uncertainty $U$ of the verification process:

$$\text{TUR} = \frac{USL - LSL}{2U}$$

A commonly cited target is 4:1 or higher (older practice used 10:1). The appropriate ratio depends on the risk tolerance of the application and the applicable standard. A low TUR means a significant probability of a wrong conformance decision, which a guard band can partly offset (see *Decision Rules and Guard-Banding*).

**Calibration interval.** Intervals should be set from observed drift history, usage intensity, severity of environment, and consequences of error, not only a fixed calendar. Stability data from ongoing monitoring (see below) should feed interval decisions.

---

### Location Studies: Bias, Linearity, and Stability

#### Bias Study

Measure a reference artifact of known value $x_{\text{ref}}$ (a deadweight, a certified torque artifact, a calibrated reference leak, a gauge block, a calibration sphere) $n$ times, ideally $n \ge 10$ to $30$.

$$\text{Bias} = \bar{x} - x_{\text{ref}}, \qquad t = \frac{\bar{x} - x_{\text{ref}}}{s/\sqrt{n}}$$

Compare $t$ to the $t$ distribution with $n-1$ degrees of freedom, or check whether a confidence interval for the mean contains zero. Statistically significant bias can be corrected by calibration or compensation. A statistically significant but practically tiny bias may be ignored if it is small relative to the tolerance. Document that judgment.

#### Linearity Study

Measure several reference artifacts spanning the operating range, with multiple readings each, and compute average bias at each reference level. Fit a line:

$$\text{bias}_i = a + b\,x_{\text{ref},i}$$

A slope $b$ significantly different from zero means bias changes across the range (gain error). A common summary is $\text{Linearity} = |b| \times \text{(process variation)}$, with percent linearity expressed relative to process variation.

**Example: torque transducer linearity.** Average bias (N·m) measured against five reference torques:

| Reference (N·m) | 0.5 | 1.0 | 2.0 | 3.0 | 4.0 |
| --- | --- | --- | --- | --- | --- |
| Average bias (N·m) | +0.004 | +0.006 | +0.010 | +0.016 | +0.019 |

With $\bar{x}_{\text{ref}} = 2.1$ and $\bar{y} = 0.011$, the least-squares fit gives $b = 0.0365/8.2 \approx 0.00445$ and $a \approx 0.0017$. The slope indicates a gain error of about 0.45% of reading. If such an error is outside what the application can tolerate, apply a gain correction in the calibration, or restrict the range of use.

#### Stability Study

Measure the same master or check artifact periodically (each shift, each day, after each tool change) and plot the results on a control chart (individuals or $\bar{X}$-R). A stable measurement system shows only random variation about a constant mean. Trends, shifts, or increased scatter indicate drift, contamination, damage, or environmental effects. For tool verification, a master tool or check standard that is kept in controlled storage and used solely for this purpose is a practical reference.

---

### Width Studies: Repeatability and Reproducibility

#### Type 1 Study (Single Reference, Capability of the Gage)

A Type 1 study repeatedly measures one reference artifact with a single operator or setup, typically 25 to 50 repetitions. It checks resolution, repeatability, and bias together. Capability indices (conventions per VDA 5 and Bosch practice; multipliers and thresholds vary by organization):

$$C_g = \frac{0.2\,T}{6\,s_g}, \qquad C_{gk} = \frac{0.1\,T - |\bar{x}_g - x_{\text{ref}}|}{3\,s_g}$$

where $T$ is the tolerance, $s_g$ the standard deviation of the repeated readings, and $\bar{x}_g$ their mean. A common minimum is $1.33$ for both. $C_g$ addresses repeatability only; $C_{gk}$ also penalizes bias.

**Example: torque transducer.** Reference torque $2.500$ N·m; tolerance $T = 1.0$ N·m (2.0 to 3.0); 50 readings give $\bar{x} = 2.504$ N·m and $s = 0.012$ N·m.

$$C_g = \frac{0.2 \times 1.0}{6 \times 0.012} = 2.78, \qquad C_{gk} = \frac{0.1 \times 1.0 - 0.004}{3 \times 0.012} = 2.67$$

Both exceed 1.33, so the transducer is adequate for this tolerance in terms of repeatability and bias.

#### Crossed Gage R&R (Non-Destructive)

A crossed study has every "part" measured by every "operator" for several replicates, in randomized order.

Recommended design (a common baseline, adjustable to cost and risk):

- $p = 10$ parts or artifacts chosen to span the realistic process range (not merely near nominal)
- $o = 2$ to $3$ operators or setups
- $r = 2$ to $3$ replicates
- Randomized run order, with operators unaware of earlier readings where feasible

For automated verification, replace "operators" with the real reproducibility factor: stations, fixtures, sensor serial numbers, re-mountings of the tool, or days.

**Two-way ANOVA with interaction.** With grand mean $\bar{\bar{x}}$, part means $\bar{x}_{i\cdot\cdot}$, operator means $\bar{x}_{\cdot j\cdot}$, and cell means $\bar{x}_{ij\cdot}$:

$$SS_P = o\,r\sum_i(\bar{x}_{i\cdot\cdot}-\bar{\bar{x}})^2, \qquad SS_O = p\,r\sum_j(\bar{x}_{\cdot j\cdot}-\bar{\bar{x}})^2$$



$$SS_{PO} = r\sum_{i,j}(\bar{x}_{ij\cdot}-\bar{x}_{i\cdot\cdot}-\bar{x}_{\cdot j\cdot}+\bar{\bar{x}})^2, \qquad SS_E = \sum_{i,j,k}(x_{ijk}-\bar{x}_{ij\cdot})^2$$

with degrees of freedom $p-1$, $o-1$, $(p-1)(o-1)$, and $po(r-1)$, and mean squares $MS = SS/df$.

Variance components (negative estimates are set to zero):

$$\hat{\sigma}^2_E = MS_E, \qquad \hat{\sigma}^2_{PO} = \frac{MS_{PO}-MS_E}{r}$$



$$\hat{\sigma}^2_O = \frac{MS_O-MS_{PO}}{p\,r}, \qquad \hat{\sigma}^2_P = \frac{MS_P-MS_{PO}}{o\,r}$$

Then:

$$\hat{\sigma}^2_{\text{GRR}} = \hat{\sigma}^2_E + \hat{\sigma}^2_O + \hat{\sigma}^2_{PO}, \qquad \hat{\sigma}^2_{TV} = \hat{\sigma}^2_{\text{GRR}} + \hat{\sigma}^2_P$$

The interaction term is tested with $F = MS_{PO}/MS_E$. The AIAG convention uses a liberal significance level (0.25) when deciding whether to keep the interaction term, so that a real interaction is not dropped too easily. If the interaction is not significant, pool it with the error term.

**Summary metrics:**

$$\%\text{GRR} = 100\,\frac{\hat{\sigma}_{\text{GRR}}}{\hat{\sigma}_{TV}}, \qquad \%\text{Contribution} = 100\,\frac{\hat{\sigma}^2_{\text{GRR}}}{\hat{\sigma}^2_{TV}}$$



$$\text{ndc} = \left\lfloor 1.41\,\frac{\hat{\sigma}_P}{\hat{\sigma}_{\text{GRR}}} \right\rfloor, \qquad \%P/T = 100\,\frac{k\,\hat{\sigma}_{\text{GRR}}}{T}$$

The multiplier $k$ is $6$ in many software packages and $5.15$ (99% of a normal distribution) in some AIAG formulations. The ratio $\%\text{GRR}$ is unaffected by the choice because numerator and denominator scale together, but $\%P/T$ depends on it, so state the convention used.

**Acceptance guidelines (commonly cited; confirm against customer or program requirements):**

| Metric | Acceptable | Conditional/Marginal | Unacceptable |
| --- | --- | --- | --- |
| %GRR (study variation) | < 10% | 10% to 30% | > 30% |
| %P/T | < 10% | 10% to 30% | > 30% |
| ndc | ≥ 5 | — | < 5 |
| Cg, Cgk | ≥ 1.33 | — | < 1.33 |

"Conditional" acceptance depends on application criticality, cost of improvement, and risk. It should be agreed and documented, not defaulted to.

**Worked Example: Vision-Based Bead Width Gauge**

A vision gauge verifies dispensing-nozzle bead width. Design: $p = 10$ beads, $o = 3$ operators, $r = 3$ replicates (90 readings). Tolerance: $3.00 \pm 0.30$ mm, so $T = 0.60$ mm.

ANOVA mean squares (mm²) and degrees of freedom:

| Source | df | MS |
| --- | --- | --- |
| Part | 9 | 0.04200 |
| Operator | 2 | 0.00030 |
| Part × Operator | 18 | 0.00006 |
| Repeatability (error) | 60 | 0.00004 |

Interaction test: $F = 0.00006/0.00004 = 1.5$ with $(18, 60)$ degrees of freedom. This is above the approximate 0.25-level critical value (about 1.3, from F-table approximation), so the interaction term is retained. Operator test: $F_O = MS_O/MS_{PO} = 0.00030/0.00006 = 5.0$ with $(2, 18)$ degrees of freedom, which is statistically significant at the 0.05 level (critical value about 3.55).

Variance components:

$$\hat{\sigma}^2_E = 0.00004, \qquad \hat{\sigma}^2_{PO} = \frac{0.00006-0.00004}{3} = 0.0000067$$



$$\hat{\sigma}^2_O = \frac{0.00030-0.00006}{30} = 0.000008, \qquad \hat{\sigma}^2_P = \frac{0.04200-0.00006}{9} = 0.00466$$

Combine:

$$\hat{\sigma}^2_{\text{GRR}} = 0.00004 + 0.000008 + 0.0000067 = 0.0000547 \;\Rightarrow\; \hat{\sigma}_{\text{GRR}} = 0.00739\text{ mm}$$



$$\hat{\sigma}^2_{TV} = 0.0000547 + 0.00466 = 0.004715 \;\Rightarrow\; \hat{\sigma}_{TV} = 0.0687\text{ mm}$$

Results:

| Metric | Value |
| --- | --- |
| %GRR (study variation) | $0.00739/0.0687 \approx 10.8\%$ |
| %Contribution | $0.0000547/0.004715 \approx 1.2\%$ |
| ndc | $\lfloor 1.41 \times 0.0683/0.00739 \rfloor = 13$ |
| %P/T ($k=6$) | $6 \times 0.00739/0.60 \approx 7.4\%$ |

**Interpretation.** The gauge discriminates well (ndc = 13), and it consumes about 7% of the tolerance. %GRR of 10.8% is marginally above the 10% line, but the study parts span a wide range, so the %GRR denominator is large. The operator effect is statistically significant yet practically small: operator variance is about 15% of total gauge variance. For a tolerance-based verification decision, %P/T is the more relevant metric, and the system is acceptable. Retraining or a standardized fixture could trim the operator component further.

#### Choosing the Denominator

| Denominator | Use When |
| --- | --- |
| Total study variation ($\sigma_{TV}$) | The study parts represent the real process range; the goal is process control or improvement |
| Historical process variation | A reliable long-term estimate exists and the study parts are not representative |
| Tolerance ($T$), giving %P/T | The measurement is used to accept or reject against specification, as in most tool verification |

A frequent error is selecting reference artifacts spread far wider than real tool-to-tool variation, which inflates $\sigma_P$ and flatters %GRR. For tool verification, always report %P/T alongside %GRR.

#### Average-and-Range Method

When ANOVA software is unavailable, the average-and-range method estimates equipment variation from $\bar{\bar{R}}$ and appraiser variation from the range of operator averages, using constants $K_1$ and $K_2$ that depend on replicates and operators. It is simpler but does not separate the interaction term. ANOVA is generally preferred because it estimates interaction and handles imbalance more rigorously.

#### Nested (Destructive) Gage R&R

When measuring destroys or alters the item (peel tests for welds, adhesive pull tests, crimp pull-out force), replicate measurement of the same item is impossible. The design assumes batches of nominally identical items and nests items within operators.

The operator factor $O$ has $o$ levels; each operator tests $p$ items from homogeneous batches, with $r$ readings per item where possible. Variance components:

$$\hat{\sigma}^2_E = MS_E, \qquad \hat{\sigma}^2_{P(O)} = \frac{MS_{P(O)}-MS_E}{r}, \qquad \hat{\sigma}^2_O = \frac{MS_O-MS_{P(O)}}{p\,r}$$

The crucial assumption is homogeneity within a batch. If item-to-item variation within a batch is real, it is confounded with repeatability and the study overstates measurement error. Validity should be argued (for example, consecutive welds from a tip with stable parameters). [Inference: how much confounding remains depends on the process and the batch design, and should be assessed case by case.]

#### Attribute Agreement Analysis

Many tool verifications are go/no-go: vacuum seal OK, pick detected, vision pass/fail, gauge pin goes or not. For attribute systems, assess agreement among appraisers (or systems) and against a known reference decision. Cohen's kappa measures agreement beyond chance for two raters:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is the observed proportion of agreement and $p_e$ the agreement expected by chance.

**Example.** Two appraisers rate 50 vacuum-seal images: both pass 40, A pass/B fail 3, A fail/B pass 2, both fail 5.

$$p_o = \frac{45}{50} = 0.90, \qquad p_e = (0.86)(0.84) + (0.14)(0.16) = 0.7448$$



$$\kappa = \frac{0.90-0.7448}{1-0.7448} \approx 0.61$$

Commonly cited guidance treats $\kappa > 0.75$ as good and $\kappa < 0.40$ as poor, so $0.61$ is marginal and warrants clarifying the pass/fail criteria or improving imaging. Also compute effectiveness against the reference decision, the miss rate (false accept), and the false-alarm rate (false reject), since the costs of the two errors usually differ. For high-reliability decisions, include borderline reference items near the decision threshold, because agreement on obviously good or bad items says little about the threshold's quality.

---

### Study Selection Guide

```mermaid
flowchart TD
    A["What is being verified?"] --> B{"Continuous or attribute result?"}
    B -->|Attribute: go/no-go| C["Attribute agreement analysis with kappa and reference decisions"]
    B -->|Continuous| D{"Can the same item be re-measured?"}
    D -->|No: destructive| E["Nested Gage R&R with homogeneous batches"]
    D -->|Yes| F{"Reproducibility factors present?"}
    F -->|No: single setup| G["Type 1 study: Cg, Cgk on a reference"]
    F -->|Yes: operators, stations, fixtures| H["Crossed Gage R&R via ANOVA"]
    G --> I["Add bias, linearity, stability studies"]
    H --> I
    E --> I
    C --> I
    I --> J["Compute uncertainty budget and TUR"]
    J --> K["Set decision rule and guard band"]
```

---

### Measurement Uncertainty

While MSA characterizes variation and bias, **measurement uncertainty** (per the Guide to the Expression of Uncertainty in Measurement, JCGM 100) gives a quantified interval around a result. The workflow:

1. Define the measurand and measurement model.
2. Identify uncertainty contributions (reference calibration, resolution, repeatability, reproducibility, temperature, drift, mounting, algorithm).
3. Convert each to a standard uncertainty $u_i$ (Type A from statistics, Type B from specifications or judgment).
4. Combine, assuming independence:

$$u_c = \sqrt{\sum_i u_i^2}$$

5. Expand: $U = k\,u_c$, with $k = 2$ for approximately 95% coverage when a normal distribution is reasonable.

**Example: uncertainty budget for a torque verification (N·m).**

| Source | Standard Uncertainty $u_i$ |
| --- | --- |
| Reference transducer calibration | 0.0020 |
| Readout resolution ($\delta = 0.001$; $\delta/(2\sqrt{3})$) | 0.00029 |
| Repeatability (from Type 1 data) | 0.0017 |
| Temperature effect (Type B) | 0.0010 |
| Drift between calibrations (Type B) | 0.0008 |

$$u_c = \sqrt{0.0020^2 + 0.00029^2 + 0.0017^2 + 0.0010^2 + 0.0008^2} \approx 0.0029\text{ N·m}$$



$$U = 2 \times 0.0029 \approx 0.0059\text{ N·m}$$

If the tool tolerance is $\pm 0.05$ N·m (about $\pm 2\%$ of $2.5$ N·m), then $\text{TUR} = 0.05/0.0059 \approx 8.5$, comfortably above 4:1.

Correlated or dominant contributors should be examined with sensitivity analysis. Contributions that are comparable in size all deserve attention, while a single dominant term shows where improvement pays off.

---

### Decision Rules and Guard-Banding

When a measured value is near a limit, the true value may lie on the other side. A **decision rule** specifies how uncertainty is considered when declaring conformity. ISO 14253-1 describes a framework in which uncertainty reduces the acceptance zone for conformance and expands the rejection zone for nonconformance.

A simple guard-banded acceptance rule for a verified characteristic with limits $LSL$ and $USL$ and guard band $w$:

$$LSL + w \;\le\; x_{\text{meas}} \;\le\; USL - w$$

A common choice is $w = U$. Larger guard bands reduce the chance of passing a nonconforming tool but increase false rejects. A rule appropriate to a safety-critical gripper-force limit (strict guard band) may differ from one for a cosmetic characteristic (no guard band). Document the rule in the verification procedure so decisions are consistent. Quantitative risk (probability of false accept) depends on the true distribution of the tool characteristic, so the effect of any guard band is [Inference] unless checked against actual process data.

---

### Tool-Specific Verification Considerations

#### Force and Torque Sensors

- **Static versus dynamic.** Static calibration (deadweight, lever arm) does not guarantee dynamic accuracy. If the verified quantity is a peak or an impulse, validate with a dynamic method or document the limitation.
- **Bandwidth and filtering.** A low-pass filter reduces noise but can underestimate peaks and delay response. Fix the filter settings as part of the measurement method.
- **Thermal zero shift and creep.** Allow warm-up, re-zero under defined conditions, and monitor zero drift.
- **Hysteresis and off-axis loading.** Verify with loading and unloading sequences and realistic fixturing.
- **Joint simulator (torque).** Rundown results depend on joint rate (hard versus soft joints); use a fixture whose rate matches the application, and report which was used.

#### Vacuum Systems

- Instrument response time must be fast compared with the quantity being observed (e.g., vacuum build-up time).
- Tubing volume and sensor location alter measured dynamics.
- Decay-rate measurements need a defined start condition and temperature stabilization, since compressive heating changes pressure during the test.
- Atmospheric pressure varies with weather and altitude; confirm whether the sensor is gauge or absolute and compensate if needed.

#### TCP and Pose Repeatability

Pose repeatability under ISO 9283 uses repeated approaches to the same pose (30 cycles) and defines position repeatability $RP_l$ from distances to the barycenter of the measured points:

$$l_j = \sqrt{(x_j-\bar{x})^2+(y_j-\bar{y})^2+(z_j-\bar{z})^2}, \qquad RP_l = \bar{l} + 3S_l$$

where $\bar{l}$ is the mean of $l_j$ and $S_l$ is their sample standard deviation. The measuring instrument's own uncertainty should be much smaller than the repeatability being assessed. Tool-changer repeatability can be evaluated with the same approach by cycling the changer between measurements. ISO/TR 13309 provides guidance on test equipment and metrology methods for robot performance evaluation. Allow thermal warm-up of the robot before testing, since drift during warm-up can mimic poor repeatability.

#### Gravimetric and Vision-Based Dispense Verification

- A balance should have resolution at least ten times finer than the volume tolerance (in mass terms), protection from air currents, and a defined settling time.
- Dispensed fluids may evaporate or absorb moisture. Time-to-weigh must be controlled.
- Vision-based bead measurement should treat the camera calibration, lighting, edge threshold, and image-processing algorithm as part of the measurement system, and validate against a reference such as a profilometer or cross-section.

#### Welding Tooling

- Electrode force gauges and current meters need calibration appropriate to the waveform (AC, medium-frequency DC).
- Nugget-size verification is destructive. Use nested study design and consider non-destructive correlates (dynamic resistance, ultrasonic), but validate those correlates against destructive reference results first.

#### In-Line Embedded Sensors

Embedded sensors enable continuous verification but add risks: sensor drift with no independent check, algorithm changes (firmware or threshold updates) silently changing results, and loss of traceability. Periodically cross-check in-line readings against an independent calibrated reference, place the measurement system under change control, and include sensor unit and software version in the data record.

---

### Reference Implementation in Python

The code below implements the core MSA computations: crossed ANOVA Gage R&R, Type 1 indices, bias and linearity, Cohen's kappa, ISO 9283 position repeatability, an uncertainty budget, and a guard-banded decision. Verify it against trusted software or hand calculations before relying on it for formal studies.

**Example**

```python
import numpy as np
from scipy import stats


def gage_rr_anova(data, tol=None, k=6.0, alpha_int=0.25):
    """Crossed Gage R&R via two-way ANOVA.
    data: array of shape (parts, operators, replicates); balanced design."""
    d = np.asarray(data, dtype=float)
    p, o, r = d.shape
    g = d.mean()
    mp = d.mean(axis=(1, 2))
    mo = d.mean(axis=(0, 2))
    mpo = d.mean(axis=2)

    ss_p = o * r * np.sum((mp - g) ** 2)
    ss_o = p * r * np.sum((mo - g) ** 2)
    ss_po = r * np.sum((mpo - mp[:, None] - mo[None, :] + g) ** 2)
    ss_e = np.sum((d - mpo[:, :, None]) ** 2)

    df_p, df_o = p - 1, o - 1
    df_po, df_e = (p - 1) * (o - 1), p * o * (r - 1)
    ms_p, ms_o = ss_p / df_p, ss_o / df_o
    ms_po, ms_e = ss_po / df_po, ss_e / df_e

    p_int = stats.f.sf(ms_po / ms_e, df_po, df_e)
    if p_int < alpha_int:                      # keep interaction term
        v_e = ms_e
        v_po = max(0.0, (ms_po - ms_e) / r)
        v_o = max(0.0, (ms_o - ms_po) / (p * r))
        v_p = max(0.0, (ms_p - ms_po) / (o * r))
    else:                                      # pool interaction with error
        ms_pool = (ss_po + ss_e) / (df_po + df_e)
        v_e, v_po = ms_pool, 0.0
        v_o = max(0.0, (ms_o - ms_pool) / (p * r))
        v_p = max(0.0, (ms_p - ms_pool) / (o * r))

    v_repro = v_o + v_po
    v_grr = v_e + v_repro
    v_tv = v_grr + v_p
    out = {
        "p_interaction": p_int,
        "var": {"repeat": v_e, "operator": v_o, "interaction": v_po,
                "grr": v_grr, "part": v_p, "total": v_tv},
        "pct_grr_sv": 100 * np.sqrt(v_grr / v_tv),
        "pct_contribution": 100 * v_grr / v_tv,
        "ndc": int(1.41 * np.sqrt(v_p / v_grr)) if v_grr > 0 else None,
    }
    if tol is not None:
        out["pct_pt"] = 100 * k * np.sqrt(v_grr) / tol
    return out


def type1_cg_cgk(x, x_ref, tol):
    x = np.asarray(x, dtype=float)
    s = x.std(ddof=1)
    cg = 0.2 * tol / (6 * s)
    cgk = (0.1 * tol - abs(x.mean() - x_ref)) / (3 * s)
    t, p = stats.ttest_1samp(x, x_ref)         # bias significance
    return {"Cg": cg, "Cgk": cgk, "bias": x.mean() - x_ref, "bias_p": p}


def linearity_study(ref, avg_bias):
    b, a = np.polyfit(np.asarray(ref, float), np.asarray(avg_bias, float), 1)
    return {"slope": b, "intercept": a}


def cohen_kappa(a, b):
    a, b = np.asarray(a), np.asarray(b)
    cats = np.unique(np.concatenate([a, b]))
    po = np.mean(a == b)
    pe = sum(np.mean(a == c) * np.mean(b == c) for c in cats)
    return (po - pe) / (1 - pe)


def rp_l(points):
    """ISO 9283-style position repeatability from n x 3 measured points."""
    P = np.asarray(points, dtype=float)
    l = np.linalg.norm(P - P.mean(axis=0), axis=1)
    return l.mean() + 3 * l.std(ddof=1)


def expanded_uncertainty(components, k=2.0):
    uc = np.sqrt(sum(u ** 2 for u in components.values()))
    return uc, k * uc


def guard_banded_decision(x, lsl, usl, U):
    if lsl + U <= x <= usl - U:
        return "ACCEPT"
    if x < lsl - U or x > usl + U:
        return "REJECT"
    return "INCONCLUSIVE"                      # route to re-measure or review


# ---- Usage ----
rng = np.random.default_rng(7)
p, o, r = 10, 3, 3
true_parts = rng.normal(3.00, 0.068, p)
op_bias = np.array([-0.004, 0.0, 0.004])
data = (true_parts[:, None, None] + op_bias[None, :, None]
        + rng.normal(0, 0.0063, (p, o, r)))

res = gage_rr_anova(data, tol=0.60)
print(f"%GRR={res['pct_grr_sv']:.1f}  %P/T={res['pct_pt']:.1f}  ndc={res['ndc']}")

t1 = type1_cg_cgk(rng.normal(2.504, 0.012, 50), x_ref=2.500, tol=1.0)
print({k: round(v, 3) for k, v in t1.items()})

U = expanded_uncertainty({"ref": 0.0020, "res": 0.00029, "rep": 0.0017,
                          "temp": 0.0010, "drift": 0.0008})[1]
print("U =", round(U, 4), guard_banded_decision(2.97, 2.0, 3.0, U))
```

**Output**

The script prints the Gage R&R summary (%GRR, %P/T, and ndc), the Type 1 indices with a bias significance p-value, and an expanded uncertainty with a guard-banded decision for a reading of 2.97 N·m. Because the data are simulated, exact values depend on the random seed. With the specified parameters, expect %GRR around 10%, %P/T below 10%, a large ndc, and $C_g$ and $C_{gk}$ well above 1.33.

---

### Ongoing Monitoring and Re-Qualification

MSA is not a one-time event. Triggers for repeating all or part of the study include:

- Sensor replacement, repair, or damage (including overload or impact)
- Change in fixture, mounting, cabling, or grounding
- Firmware, software, filter, or threshold changes
- Environmental change (relocation, new temperature regime)
- Tolerance tightening or a new, more demanding characteristic
- Drift or shift signaled by the stability chart
- Scheduled review at the defined interval

Run a stability chart on a master artifact, review calibration history for drift, and define clear responsibilities for measurement-system ownership.

---

### Improving a Weak Measurement System

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Large repeatability (EV) | Noise, poor fixturing, coarse resolution, contact variation | Better sensor, shielding, averaging, rigid fixture, improved resolution |
| Large reproducibility (AV) | Different methods, setup differences, training | Standardize method, poka-yoke fixture, clear work instructions, automate |
| Significant interaction | Operators or setups react differently to certain items | Examine the specific combination; improve fixture or procedure |
| Bias | Calibration error, zero shift | Recalibrate, apply correction, check for mounting effects |
| Poor linearity | Gain error, saturation, nonlinear sensor | Multipoint calibration, restrict range, replace sensor |
| Drift | Thermal effects, aging, contamination | Warm-up rules, environmental control, shorter calibration intervals |
| Few distinct categories | Inadequate resolution or too narrow a sample range | Improve resolution; ensure study items span realistic variation |
| Poor attribute agreement | Ambiguous criteria, threshold near distribution | Define clearer standards, use reference samples, adjust threshold |

---

### Common Pitfalls

- **Skipping MSA before capability or tool-life studies.** Measurement error then contaminates every downstream conclusion.
- **Study artifacts not representative.** Parts clustered near nominal understate part variation's role, and parts spanning an unrealistic range flatter %GRR.
- **Treating calibration as a substitute for MSA.** Calibration addresses bias against a reference. It says nothing about repeatability and reproducibility under actual use.
- **Studying the sensor alone.** The fixture, algorithm, filtering, and software are part of the measurement system.
- **Ignoring the interaction term or pooling by default.** Test it, and do not discard it casually.
- **Using %GRR alone for acceptance decisions.** For specification-based decisions, %P/T and uncertainty relative to the tolerance matter more.
- **Non-randomized run order.** This confounds drift and learning effects with operator or part effects.
- **Quoting resolution as accuracy.** A display with many digits is not necessarily accurate.
- **Neglecting dynamics.** Static calibration does not validate peak or transient measurements.
- **No change control on in-line sensors.** Silent firmware or parameter changes can alter results without notice.
- **Destructive tests analyzed as crossed studies.** The repeatability estimate will be biased if item variation is not accounted for.

---

### Standards and References

Confirm current editions and applicability for the industry and customer.

- AIAG *Measurement Systems Analysis (MSA) Reference Manual*
- VDA Volume 5 (capability of measurement processes) and Bosch Booklet 10 (capability of measurement and test processes)
- ISO 5725 series (accuracy: trueness and precision of measurement methods and results)
- ISO 22514-7 (capability of measurement processes)
- JCGM 100 (GUM: Guide to the Expression of Uncertainty in Measurement)
- ISO 14253-1 (decision rules for verifying conformity or nonconformity with specifications)
- ISO/IEC 17025 (general requirements for competence of testing and calibration laboratories)
- ISO 10012 (measurement management systems)
- ISO 9283 and ISO/TR 13309 (manipulating industrial robot performance criteria and metrology)
- ISO 376 (calibration of force-proving instruments) and ISO 6789 (hand torque tools)
- ISO 5393 (rotary tools for threaded fasteners: performance test method)
- ISO/TS 15066 (collaborative robot safety, including force and pressure measurement guidance)
- IATF 16949 (automotive quality management, which requires MSA for control-plan gauges)
- Wheeler, D.J. and Lyday, R.W., *Evaluating the Measurement Process*, and Burdick, R.K., Borror, C.M., and Montgomery, D.C., *Design and Analysis of Gauge R&R Studies*

---

**Key Points**

- Qualify the measurement system for the specific verification decision, tolerance, and operating range, including the fixture, algorithm, and software in the system boundary.
- Assess location (bias, linearity, stability) and width (repeatability, reproducibility, resolution) separately, then combine into an uncertainty budget.
- Use crossed ANOVA Gage R&R for repeatable measurements, nested designs for destructive tests, and kappa-based agreement for attribute checks.
- Report %P/T alongside %GRR for tolerance-based tool verification, and confirm ndc is at least 5.
- Ensure the reference used for verification has adequate TUR, and apply a documented decision rule or guard band near limits.
- Monitor stability continuously and repeat the study after any change to the sensor, fixture, software, or environment.

**Conclusion**

Measurement System Analysis turns tool verification from a reading-and-hoping exercise into a defensible, quantified decision process. By characterizing bias, linearity, stability, repeatability, reproducibility, and resolution, and by expressing the result as uncertainty relative to the tolerance, engineers can tell whether a failing result reflects a worn end-effector or a poor measurement. Because sensor behavior, fixturing effects, and acceptance thresholds vary by application and organization, study designs, criteria, and decision rules should be validated against the specific tool, customer requirements, and data behavior.

**Related Topics**

- Gage R&R for in-line and automated vision systems
- Calibration management, interval analysis, and traceability programs
- Measurement uncertainty budgets and Monte Carlo propagation (GUM Supplement 1)
- Statistical process control for tool-dependent processes
- TCP calibration and robot pose accuracy verification
- Torque and force sensor dynamic calibration methods
- Condition-based monitoring and predictive maintenance for end-effectors
- Design of experiments for measurement system improvement
- Conformity assessment, guard-banding, and risk-based acceptance
- Failure mode and effects analysis for measurement processes