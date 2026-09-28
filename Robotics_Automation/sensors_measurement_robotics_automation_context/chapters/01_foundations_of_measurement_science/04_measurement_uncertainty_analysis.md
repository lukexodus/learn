## Measurement Uncertainty Analysis


### Overview

Measurement uncertainty analysis is the formal discipline of quantifying the range within which the true value of a measured quantity is believed to lie, with a specified level of confidence. Unlike error (which describes a specific deviation from a true value that is, by definition, unknowable exactly), **uncertainty** is a quantifiable statistical parameter characterizing the dispersion of values that could reasonably be attributed to the measurand. The internationally recognized framework for this analysis is the **Guide to the Expression of Uncertainty in Measurement (GUM)**, published by the Joint Committee for Guides in Metrology (JCGM).

### Uncertainty vs. Error: A Critical Distinction

| Concept | Definition | Knowable? |
| --- | --- | --- |
| Error | $x_{measured} - x_{true}$ | Never exactly known (true value is generally unknowable) |
| Uncertainty | A parameter (e.g., standard deviation) characterizing the dispersion of values attributable to the measurand | Estimated from data or knowledge of the measurement process |

**Key Points**

- Because the true value is generally inaccessible, error cannot be computed directly in practice; uncertainty is the practical, estimable substitute used to bound confidence in a result.
- A reported measurement is only complete when accompanied by its uncertainty — a value without an uncertainty statement carries no defensible claim about its closeness to truth.

### Type A and Type B Uncertainty Evaluation

The GUM framework classifies uncertainty contributions by evaluation method, not by their underlying physical nature (i.e., not strictly "random" vs. "systematic").

**Type A Evaluation** — uncertainty estimated by statistical analysis of a series of repeated observations.

$$u_A = \frac{s}{\sqrt{N}}, \quad s = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(x_i - \bar{x})^2}$$

where $s$ is the sample standard deviation of $N$ repeated readings and $u_A$ is the standard uncertainty of the mean.

**Type B Evaluation** — uncertainty estimated by means other than repeated observation: manufacturer specifications, calibration certificates, published reference data, or professional judgment based on experience.

**Common Type B Sources**

- Datasheet accuracy specification, typically assumed to define the half-width of a **rectangular (uniform) distribution**: $u_B = a/\sqrt{3}$, where $a$ is the specified half-width.
- Calibration certificate stated uncertainty, typically already expressed as a standard uncertainty or with a stated coverage factor.
- Resolution of a digital display or ADC, typically modeled as a rectangular distribution: $u_B = \delta/(2\sqrt{3})$, where $\delta$ is the resolution step size.

**Key Points**

- Type A and Type B are not synonymous with random and systematic error — a Type B evaluation can characterize what is physically a systematic effect (e.g., a calibration bias with a known uncertainty bound), while Type A evaluation is generally associated with random variation captured through repetition.
- Both types are combined using the same mathematical formalism (they are both expressed as standard uncertainties, i.e., equivalent to one standard deviation) once evaluated.

### Combined Standard Uncertainty

When a measurement result depends on multiple input quantities, each contributing its own standard uncertainty, the **combined standard uncertainty** $u_c$ is computed via the law of propagation of uncertainty — structurally identical to the error propagation formula, applied to standard uncertainties:

$$u_c(y) = \sqrt{\sum_{i=1}^{n}\left(\frac{\partial f}{\partial x_i}\right)^2 u^2(x_i) + 2\sum_{i=1}^{n-1}\sum_{j=i+1}^{n}\frac{\partial f}{\partial x_i}\frac{\partial f}{\partial x_j}u(x_i, x_j)}$$

where $y = f(x_1, \ldots, x_n)$, $u(x_i)$ is the standard uncertainty of input $x_i$, and $u(x_i, x_j)$ is the covariance between correlated inputs $x_i$ and $x_j$ (this term vanishes for independent, uncorrelated inputs).

### Expanded Uncertainty and Coverage Factor

The combined standard uncertainty corresponds to approximately a 68% confidence interval (for a normally distributed quantity). For reporting at higher confidence, the **expanded uncertainty** $U$ is obtained by multiplying by a coverage factor $k$:

$$U = k \cdot u_c(y)$$

| Coverage Factor $k$ | Approximate Confidence Level (normal distribution) |
| --- | --- |
| $k = 1$ | ~68.3% |
| $k = 2$ | ~95.5% |
| $k = 3$ | ~99.7% |

A measurement result is conventionally reported as $y \pm U$, with the value of $k$ used explicitly stated.

**Example**

A distance sensor reading is reported as:

$$d = 1.245\ m \pm 0.006\ m \quad (k = 2)$$

This states the combined standard uncertainty is $u_c = 0.003\ m$, expanded by $k=2$ to give roughly 95.5% confidence that the true distance lies within $1.239$–$1.251\ m$.

### Uncertainty Budget

A structured **uncertainty budget** itemizes every contributing source, its evaluation type, its standard uncertainty, its sensitivity coefficient, and its contribution to the combined uncertainty — providing traceability and identifying dominant error sources for potential system improvement.

| Source | Type | Value | Distribution | Standard Uncertainty $u_i$ | Sensitivity Coeff. $c_i$ | Contribution $c_i u_i$ |
| --- | --- | --- | --- | --- | --- | --- |
| Repeatability (10 readings) | A | $s = 0.004\ m$ | Normal | $s/\sqrt{10} = 0.00126\ m$ | 1 | $0.00126\ m$ |
| Sensor accuracy spec ($\pm 0.005\ m$) | B | $a = 0.005\ m$ | Rectangular | $0.005/\sqrt{3} = 0.00289\ m$ | 1 | $0.00289\ m$ |
| ADC resolution ($0.001\ m$ step) | B | $\delta = 0.001\ m$ | Rectangular | $0.001/(2\sqrt{3}) = 0.00029\ m$ | 1 | $0.00029\ m$ |
| Temperature effect on calibration | B | $\pm 0.002\ m$ over range | Rectangular | $0.002/\sqrt{3} = 0.00115\ m$ | 1 | $0.00115\ m$ |

Combined standard uncertainty (root-sum-square, assuming independence):

$$u_c = \sqrt{0.00126^2 + 0.00289^2 + 0.00029^2 + 0.00115^2} \approx 0.00330\ m$$

Expanded uncertainty at $k=2$: $U \approx 0.0066\ m$.

**Key Points**

- The dominant contributor in an uncertainty budget (here, sensor accuracy spec) identifies the highest-value target for system improvement — reducing a small contributor yields negligible benefit to $u_c$ because uncertainties combine in quadrature.
- Building an uncertainty budget is standard practice for calibration laboratories and is frequently required for ISO/IEC 17025 accreditation and traceable calibration certificates.

```mermaid
flowchart TD
    A["Identify all input quantities<br/>affecting the measurement result"] --> B["Evaluate uncertainty of each input"]
    B --> C["Type A:<br/>Statistical analysis of<br/>repeated observations"]
    B --> D["Type B:<br/>Datasheets, calibration certs,<br/>resolution, prior knowledge"]
    C --> E["Express each as a<br/>standard uncertainty u(x_i)"]
    D --> E
    E --> F["Determine sensitivity coefficients<br/>(partial derivatives of f)"]
    F --> G["Combine via law of<br/>propagation of uncertainty"]
    G --> H["Combined standard<br/>uncertainty u_c(y)"]
    H --> I["Apply coverage factor k"]
    I --> J["Report expanded uncertainty<br/>y +/- U, stated k"]
```

### Degrees of Freedom and the Welch-Satterthwaite Equation

When an uncertainty budget combines contributions with differing reliability (particularly relevant when Type A evaluations are based on small sample sizes), the **effective degrees of freedom** $\nu_{eff}$ of the combined uncertainty is estimated using the Welch-Satterthwaite equation:

$$\nu_{eff} = \frac{u_c^4(y)}{\sum_{i=1}^{n}\dfrac{c_i^4 u^4(x_i)}{\nu_i}}$$

This effective degrees of freedom value is used to select the appropriate Student's t-distribution coverage factor (rather than the normal-distribution $k$ values above) when the sample size underlying a Type A component is small, which is common in bench-level sensor characterization with limited repeated trials.

### Relevance to Sensor Fusion and Robotics Systems

In multi-sensor robotic systems, uncertainty analysis extends naturally into the **covariance matrices** used by state estimators (e.g., the Kalman filter and its variants). Each sensor's uncertainty budget informs the diagonal (and, where correlated, off-diagonal) entries of the measurement noise covariance matrix $R$, directly determining how heavily the filter weights that sensor's contribution relative to others during fusion.

**Key Points**

- An underestimated sensor uncertainty in $R$ causes a fusion filter to overweight that sensor, potentially amplifying the effect of an unmodeled bias into the fused state estimate.
- An overestimated uncertainty causes the filter to underweight a genuinely informative sensor, degrading overall estimation performance.
- [Inference] correctly populating a fusion filter's noise covariance matrices from a rigorous, per-sensor uncertainty budget rather than from ad hoc tuning is widely regarded as good practice for achieving well-calibrated (as opposed to merely plausible-looking) state estimates, though the practical significance of this rigor scales with the criticality of the application.

### Common Pitfalls

- Reporting a bare numeric result without a stated uncertainty and coverage factor, making the result unusable for downstream decision-making or standards compliance.
- Treating manufacturer-stated accuracy specifications as normally distributed when unstated — many are more defensibly modeled as rectangular (uniform) distributions per GUM convention, which changes the standard uncertainty conversion factor.
- Neglecting correlation between inputs (e.g., two measurements sharing the same reference voltage or calibration standard), understating the true combined uncertainty.
- Confusing the combined standard uncertainty ($k=1$) with the expanded uncertainty, leading to under-reported confidence intervals.

### Related Topics

- Systematic Error, Random Error, and Error Propagation
- Sensor Calibration and Traceability to SI Standards
- Allan Variance Analysis for Gyroscope/IMU Noise Characterization
- Covariance Matrices in Kalman Filtering and Sensor Fusion
- ISO/IEC 17025 and Calibration Laboratory Accreditation
- Statistical Distributions in Metrology (Normal, Rectangular, Triangular)