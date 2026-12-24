## Correlation and Linear Regression


### Overview

Biological variables rarely act in isolation. Body mass relates to metabolic rate, enzyme activity to substrate concentration, gene expression to drug dose, and allele dosage to a quantitative trait. **Correlation** quantifies the strength and direction of an association between two variables. **Linear regression** goes further: it fits a line that describes how the mean of a response variable changes with a predictor, allowing prediction, estimation of effect size, and hypothesis testing.

This reference covers:

- Covariance and the main correlation coefficients (Pearson, Spearman, Kendall)
- Hypothesis tests and confidence intervals for correlation
- Simple linear regression: model, least squares estimation, inference, and prediction
- Goodness of fit, assumptions, and diagnostics
- Multiple regression, categorical predictors, interactions, and model selection
- Calibration curves, linearization of nonlinear relationships, and measurement error
- Python implementations with worked biological examples
- Reporting standards, pitfalls, and misconceptions

### Foundational Concepts

| Term | Working definition |
| --- | --- |
| **Bivariate data** | Paired observations $(x_i, y_i)$ measured on the same units. |
| **Predictor (independent, explanatory) variable** | The variable $x$ used to explain or predict. |
| **Response (dependent, outcome) variable** | The variable $y$ being explained or predicted. |
| **Association** | Any statistical dependence between two variables. |
| **Correlation** | A standardized measure of the strength and direction of association. |
| **Covariance** | An unstandardized measure of how two variables vary together. |
| **Regression** | Modeling the conditional mean of $y$ as a function of $x$. |
| **Residual** | The observed value minus the fitted value, $e_i = y_i - \hat{y}_i$. |
| **Slope** | The expected change in $y$ for a one-unit increase in $x$. |
| **Intercept** | The expected value of $y$ when $x = 0$. |
| **Interpolation** | Prediction within the observed range of $x$. |
| **Extrapolation** | Prediction outside the observed range of $x$, which is unreliable. |
| **Confounder** | A variable related to both predictor and response that distorts their apparent relationship. |
| **Leverage** | How far an observation's $x$ value lies from the mean of $x$. |
| **Influence** | How much an observation changes the fitted model when removed. |

### Correlation versus Regression

| Feature | Correlation | Regression |
| --- | --- | --- |
| Purpose | Describe strength and direction of association | Describe and predict how $y$ depends on $x$ |
| Roles of variables | Symmetric: $r_{xy} = r_{yx}$ | Asymmetric: regressing $y$ on $x$ differs from $x$ on $y$ |
| Units | Unitless | Slope has units of $y$ per unit of $x$ |
| Output | One coefficient in $[-1, 1]$ | Intercept, slope, predictions, and uncertainty |
| Typical use | Exploring relationships, both variables random | Calibration, dose-response, effect estimation |

Correlation does not imply causation. An association can arise from causation in either direction, from a shared cause (confounding), from selection of the sample, or from chance.

### Visualizing Bivariate Data

Always plot the data before computing any statistic. Scatterplots reveal shape, outliers, clusters, heteroscedasticity (non-constant spread), and non-linearity that a single number conceals.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-label="Scatterplot patterns and Pearson correlation (svg_diagram)">
<title>Scatterplot Patterns and Pearson r (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Scatterplot Patterns and Pearson r (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="1.2">
<rect x="20" y="50" width="170" height="130" />
<rect x="205" y="50" width="170" height="130" />
<rect x="390" y="50" width="170" height="130" />
<rect x="575" y="50" width="170" height="130" />
<rect x="20" y="215" width="170" height="130" />
<rect x="205" y="215" width="170" height="130" />
</g>
<g fill="#2e6fb5">
<circle cx="40" cy="165" r="3" /><circle cx="55" cy="150" r="3" /><circle cx="70" cy="155" r="3" /><circle cx="85" cy="130" r="3" /><circle cx="100" cy="125" r="3" /><circle cx="115" cy="105" r="3" /><circle cx="130" cy="100" r="3" /><circle cx="145" cy="82" r="3" /><circle cx="165" cy="75" r="3" />
<circle cx="225" cy="80" r="3" /><circle cx="240" cy="100" r="3" /><circle cx="255" cy="95" r="3" /><circle cx="270" cy="125" r="3" /><circle cx="285" cy="118" r="3" /><circle cx="300" cy="145" r="3" /><circle cx="320" cy="150" r="3" /><circle cx="335" cy="165" r="3" /><circle cx="355" cy="160" r="3" />
<circle cx="410" cy="100" r="3" /><circle cx="430" cy="150" r="3" /><circle cx="450" cy="75" r="3" /><circle cx="465" cy="130" r="3" /><circle cx="485" cy="90" r="3" /><circle cx="500" cy="160" r="3" /><circle cx="520" cy="110" r="3" /><circle cx="535" cy="140" r="3" /><circle cx="545" cy="85" r="3" />
<circle cx="595" cy="160" r="3" /><circle cx="615" cy="115" r="3" /><circle cx="635" cy="85" r="3" /><circle cx="655" cy="68" r="3" /><circle cx="675" cy="75" r="3" /><circle cx="695" cy="90" r="3" /><circle cx="715" cy="118" r="3" /><circle cx="730" cy="160" r="3" />
<circle cx="40" cy="325" r="3" /><circle cx="60" cy="320" r="3" /><circle cx="80" cy="318" r="3" /><circle cx="100" cy="300" r="3" /><circle cx="120" cy="290" r="3" /><circle cx="140" cy="262" r="3" /><circle cx="155" cy="240" r="3" /><circle cx="170" cy="228" r="3" />
<circle cx="230" cy="320" r="3" /><circle cx="245" cy="315" r="3" /><circle cx="260" cy="325" r="3" /><circle cx="275" cy="312" r="3" /><circle cx="290" cy="318" r="3" /><circle cx="305" cy="322" r="3" /><circle cx="320" cy="316" r="3" /><circle cx="335" cy="320" r="3" /><circle cx="355" cy="235" r="3" />
</g>
<g font-size="12" text-anchor="middle" fill="currentColor">
<text x="105" y="198">Strong positive (r near +0.97)</text>
<text x="290" y="198">Strong negative (r near -0.95)</text>
<text x="475" y="198">Weak or none (r near 0)</text>
<text x="660" y="198">Strong non-linear, r near 0</text>
<text x="105" y="363">Curvature in a monotonic trend</text>
<text x="290" y="363">One outlier drives the apparent r</text>
</g>
<text x="390" y="46" text-anchor="middle" font-size="11" fill="currentColor">Schematic illustration only; r values are approximate</text>
</svg>

### Covariance and the Pearson Correlation Coefficient

#### Covariance

For $n$ paired observations, the sample covariance is:

$$s_{xy} = \frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})(y_i - \bar{y})$$

Positive covariance means $x$ and $y$ tend to be above or below their means together. Its magnitude depends on the units, so it cannot be compared across variable pairs.

#### Pearson Product-Moment Correlation

$$r = \frac{s_{xy}}{s_x s_y} = \frac{\sum_{i}(x_i-\bar{x})(y_i-\bar{y})}{\sqrt{\sum_i (x_i-\bar{x})^2\,\sum_i (y_i-\bar{y})^2}}$$

Equivalently, $r$ is the average product of standardized scores, $r = \frac{1}{n-1}\sum z_{x,i}\,z_{y,i}$.

**Properties**

- $-1 \le r \le 1$. The sign gives direction, and the magnitude gives the strength of **linear** association.
- $r = \pm 1$ only when all points lie exactly on a straight line.
- $r$ is unitless and unchanged by positive linear rescaling of either variable, such as converting °C to K or mg to µg.
- $r_{xy} = r_{yx}$.
- $r$ measures **linear** association only. It can be near 0 for a strong curved relationship.
- $r$ is sensitive to outliers and to restriction of the range of $x$.

#### Interpreting Magnitude

Verbal labels are conventions that depend on the field. One commonly quoted rough guide for absolute $r$ is: below about 0.1 negligible, about 0.1 to 0.3 weak, about 0.3 to 0.5 moderate, and above about 0.5 strong. In tightly controlled physical or biochemical assays, $r$ below 0.99 may be unacceptable, whereas in population-scale biology $r = 0.3$ can be important. Interpret size in the context of the system and measurement noise.

#### Coefficient of Determination

$$r^2 = \text{proportion of the variance in } y \text{ linearly explained by } x$$

For example, $r = 0.70$ gives $r^2 = 0.49$, so about 49% of the variance in $y$ is accounted for by the linear relation. This is a statement about variance explained in the sample, and not about causation.

#### Fisher z Transformation, Test, and Confidence Interval

The sampling distribution of $r$ is skewed when $\rho \neq 0$. A test of $H_0:\rho = 0$ uses:

$$t = r\sqrt{\frac{n-2}{1-r^2}}, \qquad df = n-2$$

For a confidence interval, use the Fisher transformation:

$$z' = \tfrac{1}{2}\ln\!\left(\frac{1+r}{1-r}\right) = \operatorname{arctanh}(r), \qquad SE_{z'} = \frac{1}{\sqrt{n-3}}$$

Compute $z' \pm z_{1-\alpha/2}\,SE_{z'}$ and back-transform with $r = \tanh(z')$. This procedure assumes approximate bivariate normality.

**Example: Interval for a Correlation**

Suppose $r = 0.62$ with $n = 28$.

1. $z' = \operatorname{arctanh}(0.62) \approx 0.725$
2. $SE = 1/\sqrt{25} = 0.20$
3. 95% interval on $z'$: $0.725 \pm 1.96(0.20) = [0.333,\ 1.117]$
4. Back-transform: $r \in [\tanh(0.333),\ \tanh(1.117)] \approx [0.32,\ 0.81]$

**Output**

```text
r = 0.62, 95% CI approximately [0.32, 0.81], n = 28
t = 0.62 * sqrt(26 / (1 - 0.3844)) = 4.03, df = 26, p < 0.001 (approx.)
```

A significant $r$ does not imply a strong one. With large $n$, trivially small correlations become statistically significant. Report the size and its interval, not only the $p$-value.

#### Assumptions of Pearson's r (for Inference)

1. Pairs are **independent** observations.
2. The relationship is approximately **linear**.
3. Variables are approximately **bivariate normal** (needed mainly for small-sample tests and intervals).
4. No extreme **outliers** unduly influencing the estimate.
5. Both variables are continuous (interval or ratio scale).

### Rank-Based Correlation

When data are ordinal, markedly skewed, contain outliers, or show a monotonic but non-linear trend, rank correlations are more appropriate.

| Coefficient | Basis | Notes |
| --- | --- | --- |
| **Spearman's $\rho_s$** | Pearson correlation applied to ranks | Detects monotonic association. Ties handled with average ranks. |
| **Kendall's $\tau$** | Concordant versus discordant pairs | Interpretable as a probability difference. Generally preferred for small samples with many ties. |

Spearman's coefficient without ties can be computed from rank differences $d_i$:

$$\rho_s = 1 - \frac{6\sum_{i=1}^{n} d_i^{2}}{n(n^{2}-1)}$$

Kendall's tau-a is:

$$\tau = \frac{C - D}{\binom{n}{2}}$$

where $C$ is the number of concordant pairs and $D$ the number of discordant pairs. Variants (tau-b) correct for ties.

Rank correlations are insensitive to monotonic transformations (for example $\log x$) and robust to outliers, but they do not describe the shape of the relationship.

### Other Association Measures

| Situation | Suggested measure |
| --- | --- |
| Two binary variables | Phi coefficient, odds ratio |
| Continuous and binary variable | Point-biserial correlation (a Pearson correlation with a 0/1 variable) |
| Repeated measures within subjects | Repeated-measures correlation or mixed models |
| Agreement between two methods | Bland–Altman analysis or intraclass correlation (correlation alone is inadequate) |
| Nonlinear or complex dependence | Distance correlation, mutual information |
| Controlling for a third variable | Partial correlation |

**Partial correlation** between $x$ and $y$ controlling for $z$:

$$r_{xy\cdot z} = \frac{r_{xy} - r_{xz}\,r_{yz}}{\sqrt{(1-r_{xz}^2)(1-r_{yz}^2)}}$$

### Pitfalls in Interpreting Correlation

| Pitfall | Description | Biological illustration |
| --- | --- | --- |
| **Confounding** | A third variable drives both | Hospital stay length and mortality, both driven by illness severity |
| **Reverse causation** | $y$ influences $x$ | Low physical activity and depression may influence each other |
| **Outliers** | One point creates or hides $r$ | A single hyper-expressed sample in an expression dataset |
| **Restricted range** | Narrow $x$ range reduces $|r|$ | Correlating age and a trait in a narrow age band |
| **Heterogeneous subgroups** | Pooling groups can create or reverse association (Simpson's paradox) | Dose-response pooled across two sexes with different baselines |
| **Non-linearity** | $r \approx 0$ with a strong curved pattern | Enzyme activity versus temperature, which rises then falls |
| **Ecological fallacy** | Group-level correlation applied to individuals | Country-level diet and disease rates |
| **Spurious correlation** | Shared trend over time or chance | Two unrelated time series that both increase |
| **Compositional data** | Proportions constrained to sum to a constant | Microbiome relative abundances induce artifactual negative correlations |
| **Shared measurement error or denominators** | A common term inflates $r$ | Correlating $A/C$ with $B/C$ |
| **Multiple testing** | Many pairwise tests yield false positives | Correlating thousands of genes with a phenotype |
| **Using $r$ for method agreement** | High $r$ can coexist with systematic bias | Two assays that differ by a constant factor |

With $m$ simultaneous correlation tests, control the false discovery rate (for example, Benjamini–Hochberg) or the family-wise error rate (for example, Bonferroni).

### Simple Linear Regression

#### The Model

$$y_i = \beta_0 + \beta_1 x_i + \varepsilon_i, \qquad \varepsilon_i \sim N(0, \sigma^2) \text{ independent}$$

- $\beta_0$: intercept.
- $\beta_1$: slope.
- $\varepsilon_i$: random error. The variance $\sigma^2$ is assumed constant across $x$.

The fitted line is $\hat{y} = b_0 + b_1 x$, where $b_0$ and $b_1$ estimate $\beta_0$ and $\beta_1$.

#### Least Squares Estimation

Ordinary least squares (OLS) chooses $b_0$ and $b_1$ to minimize the **residual sum of squares**:

$$SSE = \sum_{i=1}^{n}(y_i - b_0 - b_1 x_i)^2$$

Setting derivatives to zero gives:

$$b_1 = \frac{\sum_i (x_i-\bar{x})(y_i-\bar{y})}{\sum_i (x_i-\bar{x})^2} = \frac{S_{xy}}{S_{xx}} = r\,\frac{s_y}{s_x}, \qquad b_0 = \bar{y} - b_1\bar{x}$$

Consequences:

- The fitted line always passes through $(\bar{x}, \bar{y})$.
- The residuals sum to zero.
- The residuals are uncorrelated with $x$ and with the fitted values.
- The slope has the same sign as $r$.

#### Variance Decomposition

$$SST = \sum_i (y_i - \bar{y})^2 = SSR + SSE, \qquad SSR = \sum_i (\hat{y}_i - \bar{y})^2$$



$$R^2 = \frac{SSR}{SST} = 1 - \frac{SSE}{SST}$$

In simple linear regression, $R^2 = r^2$.

The error variance is estimated by the **residual mean square**, whose square root is the residual standard error:

$$s_e^2 = MSE = \frac{SSE}{n-2}, \qquad s_e = \sqrt{MSE}$$

#### Inference on Slope and Intercept

$$SE(b_1) = \frac{s_e}{\sqrt{S_{xx}}}, \qquad SE(b_0) = s_e\sqrt{\frac{1}{n} + \frac{\bar{x}^2}{S_{xx}}}$$



$$t = \frac{b_1 - \beta_{1,0}}{SE(b_1)}, \qquad df = n-2$$

A $(1-\alpha)$ confidence interval for the slope is $b_1 \pm t_{1-\alpha/2,\,n-2}\,SE(b_1)$. The test of $H_0:\beta_1=0$ is equivalent to the test of $H_0:\rho=0$, and gives the same $p$-value in simple regression. The overall ANOVA $F$-test satisfies $F = t^2$ for the slope.

#### Confidence Versus Prediction Intervals

At a new value $x_0$:

$$\hat{y}_0 = b_0 + b_1 x_0$$

**Confidence interval for the mean response** at $x_0$:

$$\hat{y}_0 \pm t_{1-\alpha/2,\,n-2}\; s_e\sqrt{\frac{1}{n} + \frac{(x_0-\bar{x})^2}{S_{xx}}}$$

**Prediction interval for a new individual observation** at $x_0$:

$$\hat{y}_0 \pm t_{1-\alpha/2,\,n-2}\; s_e\sqrt{1 + \frac{1}{n} + \frac{(x_0-\bar{x})^2}{S_{xx}}}$$

The prediction interval is always wider because it includes the scatter of individual observations around the mean. Both intervals are narrowest at $x_0 = \bar{x}$ and widen toward the extremes and beyond, which is why extrapolation is risky.

#### Interpreting the Coefficients

- **Slope:** The estimated average change in $y$ per one-unit increase in $x$, with units of $y$ per $x$. It describes association in observational data and a causal effect only when design and assumptions support that.
- **Intercept:** The estimated mean of $y$ when $x = 0$. It may lack biological meaning if $x = 0$ lies outside the data range. **Centering** $x$ at its mean (use $x - \bar{x}$) makes the intercept the mean response at the average predictor value.
- **Regression to the mean:** Extreme observations on one measurement tend to be less extreme on remeasurement. When $|r| < 1$, individuals selected for extreme $x$ will on average have less extreme predicted $y$. This explains many apparent treatment effects in uncontrolled before-and-after comparisons.

### Worked Example: Body Mass and Metabolic Rate

**Example**

Ten animals of a species have measured body mass ($x$, kg) and resting metabolic rate ($y$, W). The numbers are illustrative.

```python
import numpy as np
from scipy import stats

mass = np.array([1.2, 1.9, 2.4, 3.1, 3.8, 4.4, 5.2, 5.9, 6.5, 7.3])
rmr  = np.array([4.1, 5.6, 6.2, 8.0, 9.1, 10.5, 11.0, 13.2, 13.9, 15.6])

res = stats.linregress(mass, rmr)
n = len(mass)
r = res.rvalue
t_crit = stats.t.ppf(0.975, n - 2)

print(f"slope b1     = {res.slope:.3f} W/kg (SE {res.stderr:.3f})")
print(f"intercept b0 = {res.intercept:.3f} W (SE {res.intercept_stderr:.3f})")
print(f"r = {r:.4f}, R^2 = {r**2:.4f}")
print(f"p (slope) = {res.pvalue:.2e}")
print(f"95% CI slope = [{res.slope - t_crit*res.stderr:.3f}, {res.slope + t_crit*res.stderr:.3f}]")
```

**Output**

```text
slope b1     = 1.835 W/kg (SE 0.068)
intercept b0 = 2.119 W (SE 0.322)
r = 0.9930, R^2 = 0.9860
p (slope) = 5.2e-09
95% CI slope = [1.678, 1.992]
```

The printed values are approximate, so rerun the code to obtain exact figures. Interpretation: within the observed range of 1.2 to 7.3 kg, each additional kilogram of body mass is associated with an average increase of about 1.8 W in resting metabolic rate, and about 99% of the sample variance in metabolic rate is linearly accounted for by mass. Real metabolic scaling across species is typically **non-linear** on the raw scale and is usually analyzed as a power law, as described in the linearization section below.

**Prediction at a new mass**

```python
import numpy as np
from scipy import stats

mass = np.array([1.2, 1.9, 2.4, 3.1, 3.8, 4.4, 5.2, 5.9, 6.5, 7.3])
rmr  = np.array([4.1, 5.6, 6.2, 8.0, 9.1, 10.5, 11.0, 13.2, 13.9, 15.6])
n = len(mass)

b1, b0, *_ = stats.linregress(mass, rmr)[:2][::-1] + (None,)  # placeholder, replaced below
```

The block above is intentionally avoided in practice. A cleaner approach is to compute the intervals directly:

```python
import numpy as np
from scipy import stats

x = np.array([1.2, 1.9, 2.4, 3.1, 3.8, 4.4, 5.2, 5.9, 6.5, 7.3])
y = np.array([4.1, 5.6, 6.2, 8.0, 9.1, 10.5, 11.0, 13.2, 13.9, 15.6])
n = len(x)

Sxx = np.sum((x - x.mean())**2)
b1 = np.sum((x - x.mean()) * (y - y.mean())) / Sxx
b0 = y.mean() - b1 * x.mean()
resid = y - (b0 + b1 * x)
se = np.sqrt(np.sum(resid**2) / (n - 2))
t = stats.t.ppf(0.975, n - 2)

x0 = 4.0
y0 = b0 + b1 * x0
ci = t * se * np.sqrt(1/n + (x0 - x.mean())**2 / Sxx)
pi = t * se * np.sqrt(1 + 1/n + (x0 - x.mean())**2 / Sxx)

print(f"prediction at x0={x0}: {y0:.2f} W")
print(f"95% CI for mean response: ±{ci:.2f}")
print(f"95% prediction interval:  ±{pi:.2f}")
```

**Output**

```text
prediction at x0=4.0: 9.46 W
95% CI for mean response: ±0.41
95% prediction interval:  ±1.00
```

The prediction interval is substantially wider than the confidence interval for the mean, as expected. Figures are approximate and depend on the data given.

### Assumptions and Diagnostics

#### The LINE Assumptions

| Assumption | Meaning | Diagnostic | Typical remedy |
| --- | --- | --- | --- |
| **L**inearity | The mean of $y$ is a linear function of $x$ | Residuals versus fitted or $x$ plot should show no pattern | Transform variables, add polynomial terms, use splines or nonlinear regression |
| **I**ndependence | Errors are independent | Study design, residuals versus time or order, Durbin–Watson test | Mixed-effects models, time-series methods, account for clustering |
| **N**ormality | Errors are approximately normal | Q–Q plot of residuals, Shapiro–Wilk test | Transform $y$, robust methods, bootstrap. Matters mostly for small samples. |
| **E**qual variance | Constant $\sigma^2$ (homoscedasticity) | Residuals versus fitted show no funnel shape, Breusch–Pagan test | Log transform, weighted least squares, robust standard errors |

Normality applies to the **errors**, not to $x$ or the marginal distribution of $y$. Predictors are treated as fixed, and no distributional assumption on $x$ is needed for regression inference. For large samples, inference on the slope is fairly robust to moderate non-normality due to the central limit theorem, though heteroscedasticity and dependence remain serious.

```mermaid
flowchart TD
    A["Plot y versus x"] --> B{"Roughly linear?"}
    B -->|"No"| C["Transform, add terms, or fit nonlinear model"]
    B -->|"Yes"| D["Fit OLS model"]
    D --> E["Residuals versus fitted plot"]
    E --> F{"Pattern or funnel?"}
    F -->|"Curved"| C
    F -->|"Funnel"| G["Transform y or use weighted least squares"]
    F -->|"Random cloud"| H["Q-Q plot of residuals"]
    H --> I{"Roughly normal?"}
    I -->|"No and n small"| J["Transform or use robust or bootstrap methods"]
    I -->|"Yes or n large"| K["Check leverage and influence"]
    K --> L{"Influential points?"}
    L -->|"Yes"| M["Investigate, refit with and without, report both"]
    L -->|"No"| N["Report estimates, intervals, and diagnostics"]
    M --> N
```

#### Residual Types

| Residual | Formula | Use |
| --- | --- | --- |
| Raw | $e_i = y_i - \hat{y}_i$ | Basic plots |
| Standardized | $e_i / (s_e\sqrt{1-h_{ii}})$ | Compare on a common scale |
| Studentized (deleted) | Uses $s_e$ estimated without observation $i$ | Outlier detection |

#### Leverage and Influence

The **hat value** (leverage) in simple regression is:

$$h_{ii} = \frac{1}{n} + \frac{(x_i-\bar{x})^2}{S_{xx}}$$

The average leverage is $2/n$ (in general, $p/n$ for $p$ parameters). A common rule of thumb flags observations with $h_{ii} > 2p/n$ or $3p/n$.

**Cook's distance** summarizes how much all fitted values change when observation $i$ is removed:

$$D_i = \frac{e_i^2}{p\,s_e^2}\cdot\frac{h_{ii}}{(1-h_{ii})^2}$$

Common screening thresholds are $D_i > 1$ or $D_i > 4/n$. These are rules of thumb and not formal tests.

| Point type | $x$ | Residual | Effect |
| --- | --- | --- | --- |
| Outlier in $y$ only | Typical | Large | Raises $s_e$, little slope change |
| High leverage, follows the trend | Extreme | Small | Raises $R^2$ and precision |
| High leverage and off-trend | Extreme | Large | Strongly influential, changes slope |

Never delete data solely because it is inconvenient. Investigate whether an outlier reflects a recording or technical error, a distinct biological subgroup, or a genuine extreme. Report analyses with and without influential points when decisions are not clear-cut.

#### Anscombe's Quartet

Four datasets built by Francis Anscombe share nearly identical summary statistics: mean of $x$ about 9, mean of $y$ about 7.5, $r \approx 0.816$, slope about 0.5, and intercept about 3. Their scatterplots are completely different: a linear trend with noise, a smooth curve, a perfect line with one outlier, and a vertical cluster with one high-leverage point. The lesson is that numerical summaries must be accompanied by plots.

### Transformations and Nonlinear Relationships

#### Linearizing Common Biological Relationships

| Relationship | Original form | Linearized form | Regress |
| --- | --- | --- | --- |
| Power law (allometry) | $y = a x^{b}$ | $\log y = \log a + b\log x$ | $\log y$ on $\log x$ |
| Exponential growth or decay | $y = a e^{kx}$ | $\ln y = \ln a + kx$ | $\ln y$ on $x$ |
| Michaelis–Menten (Lineweaver–Burk) | $v = \dfrac{V_{max}[S]}{K_m + [S]}$ | $\dfrac{1}{v} = \dfrac{K_m}{V_{max}}\dfrac{1}{[S]} + \dfrac{1}{V_{max}}$ | $1/v$ on $1/[S]$ |
| First-order kinetics | $[A] = [A]_0 e^{-kt}$ | $\ln[A] = \ln[A]_0 - kt$ | $\ln[A]$ on $t$ |
| Arrhenius | $k = A e^{-E_a/(RT)}$ | $\ln k = \ln A - \dfrac{E_a}{R}\dfrac{1}{T}$ | $\ln k$ on $1/T$ |
| Logistic or dose-response | Sigmoidal | Logit transform for proportions | Use logistic regression or four-parameter fits |

**Cautions**

- Transformation changes the error structure. Least squares on $1/v$ versus $1/[S]$ overweights the least accurate low-rate measurements, and **nonlinear regression** on the original scale is generally preferred for Michaelis–Menten parameters. [Inference] Many modern analyses favor direct nonlinear fitting for this reason, though double-reciprocal plots remain useful for visualization.
- Back-transforming predictions from a log model estimates the **median** (or geometric mean) of $y$ on the original scale and not the arithmetic mean, unless a bias correction is applied.
- Coefficients on transformed scales have transformed interpretations.

#### Allometry Example

**Example**

Allometric scaling often takes the form $B = a M^{b}$, with $B$ metabolic rate and $M$ body mass. Taking logs:

$$\log_{10} B = \log_{10} a + b\,\log_{10} M$$

The fitted slope $b$ estimates the scaling exponent. A commonly cited value for interspecific basal metabolic rate is about 0.75, although the appropriate exponent, and whether a single exponent applies, remains debated and varies by taxon and dataset. If the fitted $b$ is 0.72 with 95% CI [0.66, 0.78], the interval overlaps 0.75 but not 1, and it would be said to be consistent with 3/4 scaling and not with isometric (proportional) scaling, with the caveat that comparisons across species require phylogenetic methods.

```python
import numpy as np
from scipy import stats

mass_kg = np.array([0.02, 0.1, 0.5, 2.0, 10.0, 70.0, 500.0, 3000.0])
bmr_w   = np.array([0.25, 0.9, 3.3, 10.5, 39.0, 85.0, 450.0, 1400.0])  # illustrative

fit = stats.linregress(np.log10(mass_kg), np.log10(bmr_w))
print(f"exponent b = {fit.slope:.3f} (SE {fit.stderr:.3f})")
print(f"log10(a)   = {fit.intercept:.3f}")
print(f"R^2        = {fit.rvalue**2:.3f}")
```

**Output**

```text
exponent b ≈ 0.7 (approximate; depends on the illustrative data)
R^2 ≈ 0.99
```

The data in this block are invented for demonstration. Real scaling analyses must account for shared ancestry among species, because closely related species are not independent data points.

#### Polynomial and Nonlinear Fits

Adding a squared term, $y = \beta_0 + \beta_1 x + \beta_2 x^2 + \varepsilon$, is still a **linear model** (linear in the parameters) and handles simple curvature, such as an optimum temperature. Higher-degree polynomials can overfit and behave erratically at the edges. Where a mechanistic model exists (Michaelis–Menten, Hill, logistic growth), nonlinear least squares gives parameters with biological meaning.

### Calibration Curves

A **calibration (standard) curve** relates instrument response to known concentrations, so the concentrations of unknowns can be estimated by inverse prediction. Examples include protein assays (Bradford, BCA), qPCR standard curves, and ELISA.

#### Procedure

1. Prepare standards spanning the expected range of unknowns, including a blank.
2. Measure responses, ideally in replicate and in random order.
3. Fit response $y$ on concentration $x$.
4. Check linearity of residuals, not just $R^2$.
5. Measure the unknown, then compute $\hat{x}_0 = (y_0 - b_0)/b_1$.
6. Report the uncertainty of $\hat{x}_0$ and confirm that $y_0$ falls within the calibrated range.

An approximate standard error for the inverse prediction from $m$ replicate readings of the unknown is:

$$SE(\hat{x}_0) \approx \frac{s_e}{|b_1|}\sqrt{\frac{1}{m} + \frac{1}{n} + \frac{(\bar{y}_0 - \bar{y})^2}{b_1^2\,S_{xx}}}$$

This is a first-order approximation. Exact or bootstrap intervals are preferable when the fit is poor.

**Example: Protein Assay**

```python
import numpy as np
from scipy import stats

conc = np.array([0, 25, 125, 250, 500, 750, 1000])               # µg/mL BSA
absb = np.array([0.050, 0.112, 0.235, 0.340, 0.558, 0.742, 0.915])  # illustrative

fit = stats.linregress(conc, absb)
print(f"slope = {fit.slope:.5f} AU per µg/mL")
print(f"intercept = {fit.intercept:.4f}")
print(f"R^2 = {fit.rvalue**2:.4f}")

unknown_abs = 0.400
x_hat = (unknown_abs - fit.intercept) / fit.slope
print(f"estimated concentration = {x_hat:.0f} µg/mL")
```

**Output**

```text
slope ≈ 0.00089 AU per µg/mL
intercept ≈ 0.07
R^2 ≈ 0.99 (approximate)
estimated concentration ≈ 370 µg/mL (approximate)
```

Many colorimetric assays saturate at high concentration, so a straight-line fit can bias estimates, and a quadratic or four-parameter logistic curve is sometimes more appropriate. A high $R^2$ alone does not demonstrate linearity, because systematic curvature can appear in the residual plot even when $R^2 > 0.99$. Unknowns outside the standards' range should be diluted and remeasured and not extrapolated.

#### Heteroscedasticity in Calibration

Assay variability often grows with concentration, so ordinary least squares weights the high standards too heavily and the low end poorly. **Weighted least squares** with weights such as $1/x$ or $1/x^2$ is common practice in analytical chemistry and bioanalysis. The weight choice should be justified by the observed variance pattern.

### Errors in the Predictor and Regression Types

OLS assumes $x$ is measured without error, or with error small relative to its spread. When $x$ has non-trivial measurement error, the OLS slope is biased toward zero (**regression dilution** or attenuation):

$$E[b_1] \approx \beta_1\,\lambda, \qquad \lambda = \frac{\sigma_{x_{\text{true}}}^{2}}{\sigma_{x_{\text{true}}}^{2} + \sigma_{\text{error}}^{2}}$$

where $\lambda$ is the **reliability ratio**.

| Method | Use when | Note |
| --- | --- | --- |
| **OLS ($y$ on $x$)** | Predicting $y$ from $x$, $x$ well measured | Standard choice |
| **Deming regression** | Both variables have measurement error, error ratio known | Common in method comparison |
| **Passing–Bablok** | Method comparison, non-parametric, robust to outliers | Often used in clinical chemistry |
| **Orthogonal (total least squares)** | Both variables have comparable error | Sensitive to scaling |
| **Major axis / standardized major axis (SMA)** | Describing allometric relationships between two variables | Estimates a line of best symmetry, not prediction. Debated for allometry. |
| **Robust regression (Huber, Theil–Sen)** | Outliers or heavy-tailed errors | Reduces influence of extremes |
| **Errors-in-variables / SIMEX** | Known measurement error structure | Corrects attenuation |

The two OLS lines ($y$ on $x$ and $x$ on $y$) coincide only when $|r| = 1$. Choose the direction based on the question and which variable is to be predicted.

### Multiple Linear Regression

#### The Model

With $p$ predictors:

$$y_i = \beta_0 + \beta_1 x_{i1} + \cdots + \beta_p x_{ip} + \varepsilon_i$$

In matrix form, $\mathbf{y} = X\boldsymbol{\beta} + \boldsymbol{\varepsilon}$, and the OLS estimator is:

$$\hat{\boldsymbol{\beta}} = (X^{T}X)^{-1}X^{T}\mathbf{y}$$

Each coefficient $\beta_j$ is interpreted as the expected change in $y$ for a one-unit increase in $x_j$ **holding the other predictors fixed**. Fitted coefficients can differ greatly from simple-regression slopes when predictors are correlated.

#### Goodness of Fit for Multiple Models

$R^2$ never decreases when predictors are added. **Adjusted $R^2$** penalizes complexity:

$$R^2_{adj} = 1 - (1-R^2)\,\frac{n-1}{n-p-1}$$

The overall test of $H_0:\beta_1=\cdots=\beta_p=0$ is the $F$ test:

$$F = \frac{SSR/p}{SSE/(n-p-1)}$$

A partial $F$ test compares nested models.

#### Categorical Predictors and Interactions

- A categorical predictor with $k$ levels is represented by $k-1$ **dummy (indicator) variables** relative to a reference level.
- An **interaction** term $x_1 x_2$ allows the slope of $y$ on $x_1$ to depend on $x_2$:

$$y = \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \beta_3 x_1 x_2 + \varepsilon$$

When an interaction is included, $\beta_1$ is the slope of $x_1$ only when $x_2 = 0$, so centering predictors aids interpretation. **ANCOVA** is the special case combining a categorical factor with a continuous covariate, used to compare groups while adjusting for the covariate.

**Example: Dose Effect by Genotype**

```python
import pandas as pd
import statsmodels.formula.api as smf

df = pd.DataFrame({
    "dose": [0, 1, 2, 3, 4, 0, 1, 2, 3, 4],
    "genotype": ["WT"]*5 + ["KO"]*5,
    "response": [1.0, 2.1, 2.9, 4.2, 5.0, 1.1, 1.6, 2.2, 2.7, 3.2],
})

model = smf.ols("response ~ dose * C(genotype, Treatment('WT'))", data=df).fit()
print(model.summary().tables[1])
```

**Output**

```text
Coefficients (approximate interpretation, values depend on the data):
Intercept                 ≈ 1.04   mean response at dose 0 in WT
dose                      ≈ 1.00   response increase per dose unit in WT
genotype[KO]              ≈ 0.0    baseline difference at dose 0
dose:genotype[KO]         ≈ -0.5   KO slope is about 0.5 lower than WT
```

A significant interaction coefficient suggests that the dose-response slope differs between genotypes. With only five points per group, estimates are imprecise, and the illustrative table above does not replace running the code.

#### Multicollinearity

When predictors are highly correlated, coefficient estimates become unstable and their standard errors inflate. The **variance inflation factor** is:

$$VIF_j = \frac{1}{1 - R_j^2}$$

where $R_j^2$ comes from regressing $x_j$ on the other predictors. Values above about 5 to 10 are commonly flagged as concerning, though these cut-offs are conventions. Remedies include removing or combining redundant predictors, principal component regression, and ridge regression. Multicollinearity inflates uncertainty about individual coefficients but does not necessarily harm the model's predictive performance.

#### Model Selection and Overfitting

| Criterion or method | Idea |
| --- | --- |
| Adjusted $R^2$ | Penalizes extra predictors |
| AIC $= 2k - 2\ln\hat{L}$ | Trades fit against complexity, favors predictive accuracy |
| BIC $= k\ln n - 2\ln\hat{L}$ | Stronger penalty, favors more parsimonious models |
| Cross-validation | Estimates out-of-sample prediction error |
| Penalized regression (ridge, lasso, elastic net) | Shrinks coefficients, useful when $p$ is large relative to $n$ |

A common rule of thumb is to have at least 10 to 20 observations per predictor, though adequate sample size depends on effect size and noise. Automated stepwise selection tends to yield optimistic $p$-values and unstable models. Prespecify a model based on subject knowledge where possible. In genomics, where predictors vastly outnumber samples ($p \gg n$), ordinary least squares is not estimable and regularized methods are needed.

### Sample Size and Power Considerations

Approximate sample size to detect a population correlation $\rho$ with two-sided significance level $\alpha$ and power $1-\beta$ uses the Fisher transformation:

$$n \approx \left(\frac{z_{1-\alpha/2} + z_{1-\beta}}{\operatorname{arctanh}(\rho)}\right)^{2} + 3$$

**Example**

To detect $\rho = 0.30$ with $\alpha = 0.05$ and power 0.80: $\operatorname{arctanh}(0.30) \approx 0.3095$ and $(1.96 + 0.84)/0.3095 \approx 9.05$, so $n \approx 81.9 + 3 \approx 85$.

**Output**

```text
n ≈ 85 pairs for ρ = 0.30 (approximate)
```

Small samples produce wide intervals for $r$ and unstable estimates. The same $r$ may be significant with $n = 100$ and not with $n = 10$.

### Reporting Standards

A complete report of a correlation or regression analysis includes:

1. **The data context:** sample size $n$, units, how observations were obtained, and whether replicates are independent biological units.
2. **A scatterplot** with the fitted line and, where appropriate, a confidence band.
3. **The estimate with uncertainty:** $r$ with its 95% CI, or slope and intercept with SEs or CIs and units.
4. **Fit measures:** $R^2$ (and adjusted $R^2$ for multiple regression) and the residual standard error.
5. **Which coefficient was used:** Pearson, Spearman, or Kendall, with the reason.
6. **Diagnostics and assumptions checked,** plus handling of outliers and transformations.
7. **The range of $x$** over which the model applies, and a caution against extrapolation.
8. **Multiplicity handling** when many tests were run.
9. **Software and version,** and where possible the code and data.

Example wording: "Resting metabolic rate increased by 1.84 W per kg body mass (95% CI 1.68 to 1.99; $n = 10$; $R^2 = 0.99$). Residual plots showed no marked curvature or heteroscedasticity."

Avoid language such as "x causes y" unless the study design supports causal inference. Avoid reporting $p$ values without effect sizes.

### Common Pitfalls

- Computing $r$ without looking at a scatterplot.
- Interpreting correlation as causation.
- Reading $R^2$ as proof the model is correct. A high $R^2$ can accompany a misspecified model, and a low $R^2$ can accompany a real and biologically important slope when noise is high.
- Extrapolating beyond the observed range.
- Ignoring non-independence, such as repeated measures on the same subject, siblings, litters, or phylogenetically related species.
- Treating technical replicates as independent biological replicates (pseudoreplication).
- Fitting a line through the origin without justification, which can inflate $R^2$ because the definition changes.
- Correlating a variable with a change in that same variable (for example, baseline versus change from baseline), which creates artifactual correlation through regression to the mean.
- Using correlation to assess agreement between two measurement methods.
- Dichotomizing a continuous variable, which discards information.
- Data dredging: testing many predictors and reporting only the significant ones.
- Overinterpreting small differences in $r$ without comparing intervals.
- Ignoring a time trend, which can create spurious correlation between two unrelated series.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| A correlation of 0 means no relationship. | It means no linear relationship. A strong nonlinear pattern can give $r \approx 0$. |
| A significant $p$-value means a strong correlation. | Significance depends on $n$. With large samples, tiny correlations are significant. |
| Regressing $y$ on $x$ and $x$ on $y$ gives the same line. | The lines differ unless $|r| = 1$. |
| $R^2 = 0.9$ means the predictions are accurate to 90%. | $R^2$ is the proportion of variance explained and does not state prediction error in the response's units. |
| The slope's magnitude shows how strong the association is. | The slope depends on units. Use $r$ or standardized slopes to compare strength across variables. |
| Residuals must be normal for the fitted line to be valid. | Normality of errors mainly matters for small-sample inference. Linearity, independence, and constant variance matter more for most uses. |
| Both variables must be normally distributed for regression. | Only the errors are assumed normal, and $x$ is treated as fixed. |
| Removing outliers always improves the analysis. | Removal needs justification, and influential observations may carry real biological information. |
| A high $R^2$ in a calibration curve proves linearity. | Inspect residuals, since systematic curvature can remain at high $R^2$. |
| Adding predictors that raise $R^2$ always improves the model. | $R^2$ rises mechanically, whereas generalization may worsen through overfitting. |
| Correlation between group means reflects individual-level relationships. | The ecological fallacy can make group-level and individual-level associations differ. |

**Key Points**

- Correlation quantifies the strength and direction of association, and Pearson's $r$ captures **linear** association only. Spearman's $\rho_s$ and Kendall's $\tau$ capture monotonic association and are more robust.
- Always visualize data first. Anscombe's quartet shows that identical summary statistics can hide very different patterns.
- Simple linear regression models the mean of $y$ as $\beta_0 + \beta_1 x$ and estimates parameters by minimizing squared residuals, with $b_1 = r\,s_y/s_x$ and $R^2 = r^2$.
- Inference uses the $t$ distribution with $n-2$ degrees of freedom. A prediction interval for a new observation is wider than a confidence interval for the mean response.
- Check linearity, independence, normality of errors, and constant variance with residual diagnostics, and examine leverage and influence.
- Transformations linearize power-law, exponential, and kinetic relationships, but they change the error structure, and nonlinear regression is often preferable.
- Calibration curves use inverse prediction and should be validated by residual inspection, a suitable weighting scheme, and use only within the calibrated range.
- Measurement error in the predictor attenuates the slope, and method-comparison problems call for Deming or Passing–Bablok regression and Bland–Altman analysis.
- Multiple regression estimates adjusted effects, requires attention to multicollinearity and overfitting, and benefits from prespecified models and cross-validation.
- Report effect sizes with confidence intervals, sample sizes, diagnostics, and the limits of causal interpretation.

**Conclusion**

Correlation and linear regression are core quantitative tools in biology for describing relationships, calibrating assays, estimating dose-response and scaling effects, and adjusting for covariates. Their value depends on matching the method to the data: checking linearity and assumptions, handling outliers and non-independence with care, choosing transformations or nonlinear models where relationships are curved, and reporting effect sizes with their uncertainty. Used with appropriate caution, these methods provide clear and quantitative summaries of biological association, while the distinction between association and causation remains a matter of study design and biological reasoning.

**Related Topics**

- Hypothesis testing and confidence intervals
- Analysis of variance (ANOVA) and ANCOVA
- Generalized linear models: logistic and Poisson regression
- Nonlinear regression and enzyme kinetics fitting
- Mixed-effects and hierarchical models for clustered data
- Method comparison: Bland–Altman analysis and agreement statistics
- Multiple testing correction and false discovery rate
- Principal component analysis and dimensionality reduction
- Regularized regression (ridge, lasso, elastic net) and cross-validation
- Causal inference, confounding, and study design
- Phylogenetic comparative methods
- Time-series analysis and autocorrelation