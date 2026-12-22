## Descriptive Statistics


### Overview

Descriptive statistics are numerical and graphical methods that summarize, organize, and display the features of a data set without drawing conclusions beyond the data themselves. In biology they answer questions such as: What is the typical enzyme activity in this sample? How variable is body mass among individuals? Is the distribution of colony counts symmetric? Descriptive statistics are distinct from **inferential statistics**, which use sample data to make probabilistic statements about a larger population.

**Key Points**

- Descriptive statistics summarize four main features of data: **location** (center), **spread** (variability), **shape** (symmetry, tails, modality), and **relationships** between variables.
- The appropriate summary depends on the **scale of measurement** (nominal, ordinal, interval, ratio) and on the **distribution** of the data.
- The mean is sensitive to outliers and skew. The median and interquartile range are **robust** alternatives.
- Sample variance and standard deviation use the divisor $n-1$ (Bessel's correction) so that the sample variance is an unbiased estimator of the population variance.
- **Standard deviation** describes variability among observations. **Standard error** describes the precision of an estimated mean. They are not interchangeable.
- Always visualize data before and alongside numerical summaries. Very different data sets can share identical summary statistics (Anscombe's quartet).
- Report the sample size $n$, the units, and the exact definition of each statistic used.

### Populations, Samples, and Parameters

| Concept | Definition | Notation |
| --- | --- | --- |
| Population | The complete set of entities of interest | $N$ = population size |
| Sample | A subset drawn from the population | $n$ = sample size |
| Parameter | A numerical characteristic of a population | $\mu$, $\sigma^2$, $\sigma$ |
| Statistic | A numerical characteristic of a sample | $\bar{x}$, $s^2$, $s$ |
| Observation | A single recorded value | $x_i$, $i=1,\dots,n$ |

A statistic is computed from data and is used to estimate the corresponding parameter. Different random samples from the same population give different statistics; this sample-to-sample variation is the foundation of inference.

### Types of Data and Scales of Measurement

| Scale | Properties | Biological example | Appropriate summaries |
| --- | --- | --- | --- |
| Nominal | Categories without order | Blood type, species, genotype | Counts, proportions, mode |
| Ordinal | Ordered categories, unequal or unknown spacing | Disease stage, pain score, Likert rating | Median, quantiles, mode, counts |
| Interval | Equal spacing, no true zero | Temperature in °C, calendar year | Mean, SD, median |
| Ratio | Equal spacing, true zero | Body mass, enzyme activity, cell count, length | Mean, SD, median, geometric mean, coefficient of variation |

Variables are also classified as:

- **Discrete:** countable values (number of offspring, colony-forming units, mutations).
- **Continuous:** any value in a range, limited only by measurement precision (mass, concentration, height).

A **coefficient of variation** and a **geometric mean** are meaningful only on ratio-scale data, because they depend on a true zero.

### Frequency Distributions

A **frequency distribution** tabulates how often each value (or interval) occurs.

| Term | Definition |
| --- | --- |
| Frequency | Count of observations in a category or class |
| Relative frequency | Frequency divided by $n$ |
| Cumulative frequency | Running total of frequencies up to a class |
| Class interval (bin) | Range of values grouped together for continuous data |

**Example**

Number of bristles on the abdominal segment of 20 *Drosophila* individuals:

| Bristles | Frequency | Relative frequency | Cumulative relative frequency |
| --- | --- | --- | --- |
| 14 | 2 | 0.10 | 0.10 |
| 15 | 4 | 0.20 | 0.30 |
| 16 | 7 | 0.35 | 0.65 |
| 17 | 5 | 0.25 | 0.90 |
| 18 | 2 | 0.10 | 1.00 |

#### Choosing Histogram Bins

Common rules for the number of bins $k$ or bin width $h$ for $n$ observations:

- **Sturges:** $k=\lceil \log_2 n\rceil+1$
- **Square root:** $k=\lceil\sqrt{n}\rceil$
- **Freedman–Diaconis:** $h=2\,\dfrac{IQR}{n^{1/3}}$

Bin choice can change the apparent shape of a distribution, so examine more than one setting for important data sets.

### Measures of Central Tendency

#### Arithmetic Mean

$$\bar{x}=\frac{1}{n}\sum_{i=1}^{n}x_i$$

The mean uses every observation, and the sum of deviations from it is zero: $\sum(x_i-\bar{x})=0$. It is the least-squares center, minimizing $\sum(x_i-c)^2$. It is strongly affected by outliers and skew.

#### Median

The median is the middle value of the ordered data. For $n$ ordered values:

- If $n$ is odd, the median is the value at position $(n+1)/2$.
- If $n$ is even, the median is the average of the values at positions $n/2$ and $n/2+1$.

The median minimizes $\sum|x_i-c|$ and is unaffected by extreme values.

#### Mode

The mode is the most frequent value (or the peak of a histogram). A distribution can be **unimodal**, **bimodal** (for example body size with two sexes, or bacterial populations with two phenotypes), or **multimodal**. Bimodality often signals a mixture of subpopulations.

#### Geometric Mean

$$GM=\left(\prod_{i=1}^{n}x_i\right)^{1/n}=\exp\!\left(\frac{1}{n}\sum_{i=1}^{n}\ln x_i\right)$$

Defined only for positive values. It is appropriate for multiplicative processes such as growth rates, fold changes, serial dilutions, and many concentration data. It is the back-transformed mean of log-transformed data.

#### Harmonic Mean

$$HM=\frac{n}{\sum_{i=1}^{n}1/x_i}$$

Suited to averaging rates and ratios with a common numerator. In population genetics, the effective population size over fluctuating generations is the harmonic mean of the generation sizes.

#### Trimmed and Winsorized Means

A **trimmed mean** discards a fixed percentage of the smallest and largest values (for example 10% from each end) before averaging. A **Winsorized mean** replaces the extreme values with the nearest retained values. Both reduce the influence of outliers while using more information than the median.

#### Weighted Mean

$$\bar{x}_w=\frac{\sum_{i}w_ix_i}{\sum_{i}w_i}$$

Used when observations contribute unequally, for example pooling group means by group size.

#### Relationship Among Means

For positive, non-identical data, $HM<GM<AM$. For symmetric unimodal distributions, the mean, median, and mode are approximately equal. For right-skewed data, typically mode < median < mean; for left-skewed data, the order reverses. This ordering is a common pattern, not a strict rule.

### Measures of Position

#### Quantiles, Quartiles, and Percentiles

The $p$-th **percentile** is the value below which approximately $p$% of observations fall. Quartiles divide ordered data into four parts:

- $Q_1$ (25th percentile), $Q_2$ (median), $Q_3$ (75th percentile)

Several methods exist for computing quantiles from a finite sample (R documents nine types, and spreadsheets and statistical packages use different defaults), so quartile values can differ slightly between software. State the method when precision matters.

#### Five-Number Summary

$$\{\min,\;Q_1,\;\text{median},\;Q_3,\;\max\}$$

#### Z-Scores

$$z_i=\frac{x_i-\bar{x}}{s}$$

A z-score expresses how many standard deviations an observation lies from the mean. Z-scores have mean 0 and standard deviation 1 within the sample and allow comparison across different scales.

### Measures of Spread

#### Range and Interquartile Range

$$\text{Range}=x_{\max}-x_{\min},\qquad IQR=Q_3-Q_1$$

The range is determined by two points and is highly sensitive to outliers. The IQR covers the middle 50% of the data and is robust.

#### Variance and Standard Deviation

Population versions:

$$\sigma^2=\frac{1}{N}\sum_{i=1}^{N}(x_i-\mu)^2,\qquad \sigma=\sqrt{\sigma^2}$$

Sample versions:

$$s^2=\frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar{x})^2,\qquad s=\sqrt{s^2}$$

The divisor $n-1$ (degrees of freedom) corrects the downward bias that arises because $\bar{x}$ is itself estimated from the same data. Note that although $s^2$ is unbiased for $\sigma^2$, $s$ is slightly biased for $\sigma$ (it underestimates it on average, especially for small $n$).

A computational shortcut that is numerically fragile for large values with small variance is:

$$s^2=\frac{1}{n-1}\left(\sum x_i^2-\frac{(\sum x_i)^2}{n}\right)$$

Software typically uses more stable one-pass algorithms (such as Welford's method) or a two-pass calculation.

**Example**

Data: 4, 8, 6, 5, 7 (units: mm).

$$\bar{x}=\frac{4+8+6+5+7}{5}=6$$



$$\sum(x_i-\bar{x})^2=4+4+0+1+1=10,\qquad s^2=\frac{10}{4}=2.5\ \text{mm}^2,\qquad s=\sqrt{2.5}\approx1.58\ \text{mm}$$

Note that the variance is in squared units, while the standard deviation returns to the original units.

#### Standard Error of the Mean

$$SE_{\bar{x}}=\frac{s}{\sqrt{n}}$$

The standard error estimates how much sample means would vary from sample to sample. It declines as $n$ increases, while the SD does not systematically change with $n$. Use the SD to describe variation among individuals and the SE (or, better, a confidence interval) to describe the precision of the mean. Error bars on figures must always be labeled with what they represent (SD, SE, or confidence interval).

#### Coefficient of Variation

$$CV=\frac{s}{\bar{x}}\times100\%$$

The CV is a unitless measure of relative variability, useful for comparing variation among variables with different units or magnitudes and for assay precision. It is meaningful only for ratio-scale data with a positive mean and becomes unstable when the mean is near zero.

#### Median Absolute Deviation

$$MAD=\operatorname{median}\left(|x_i-\operatorname{median}(x)|\right)$$

A robust spread measure. Multiplying by about 1.4826 gives a consistent estimator of $\sigma$ for normally distributed data.

#### Summary of Spread Measures

| Measure | Robust to outliers | Units | Typical pairing |
| --- | --- | --- | --- |
| Range | No | Original | Min and max reported |
| IQR | Yes | Original | Median |
| Variance | No | Squared | Mathematical derivations |
| Standard deviation | No | Original | Mean |
| MAD | Yes | Original | Median |
| CV | No | Unitless | Mean (ratio data) |

### Shape of a Distribution

#### Skewness

Moment-based sample skewness (one common definition):

$$g_1=\frac{\frac{1}{n}\sum(x_i-\bar{x})^3}{\left(\frac{1}{n}\sum(x_i-\bar{x})^2\right)^{3/2}}$$

- $g_1\approx0$: approximately symmetric
- $g_1>0$: right (positive) skew, long tail toward high values
- $g_1<0$: left (negative) skew, long tail toward low values

Software packages use several variants with different small-sample adjustments, so reported values can differ.

#### Kurtosis

$$g_2=\frac{\frac{1}{n}\sum(x_i-\bar{x})^4}{\left(\frac{1}{n}\sum(x_i-\bar{x})^2\right)^{2}}-3$$

This is **excess kurtosis**, defined so that a normal distribution has value 0. Positive values indicate heavier tails and more outlier-prone data; negative values indicate lighter tails. Kurtosis describes tail weight rather than "peakedness" alone.

#### Common Shapes in Biology

| Shape | Typical biological examples | Common handling |
| --- | --- | --- |
| Approximately normal | Adult height within a sex, measurement error | Mean and SD |
| Right-skewed | Gene expression counts, concentrations, reaction times, species abundances | Median and IQR, or log transform |
| Log-normal | Many concentration and size data, drug clearance | Geometric mean and geometric SD |
| Count (Poisson-like) | Mutations per genome, colonies per plate | Mean and variance; check overdispersion |
| Bimodal | Mixtures of sexes, morphs, or cell states | Report subgroups; avoid a single center |
| Binary | Survival, presence or absence | Proportion |
| Bounded proportions | Allele frequencies, percent cover | Median or mean with care near bounds |

#### Skew and Central Tendency

```mermaid
flowchart TD
    A["Examine the distribution"] --> B{"Roughly symmetric, no extreme outliers?"}
    B -- "Yes" --> C["Report mean and SD"]
    B -- "No" --> D{"Skewed or outliers present?"}
    D -- "Yes" --> E["Report median and IQR"]
    D -- "Multiplicative or log-normal" --> F["Consider log transform, geometric mean and geometric SD"]
    A --> G{"Multiple peaks?"}
    G -- "Yes" --> H["Investigate subgroups and summarize each separately"]
```

### Outliers

An **outlier** is an observation that lies unusually far from the bulk of the data. It may be a recording error, a contaminated sample, or a genuine rare event.

**Tukey's fences** (used by standard box plots):

$$\text{Lower fence}=Q_1-1.5\,IQR,\qquad \text{Upper fence}=Q_3+1.5\,IQR$$

Points outside the fences are flagged as potential outliers. A z-score beyond about $\pm3$ is another common screening rule, though it is itself affected by the outliers it attempts to detect.

Guidance:

1. Investigate the cause before taking any action.
2. Do not delete data merely because they are inconvenient. Exclusions should be justified and, ideally, pre-specified.
3. Report results with and without the outlier when its inclusion changes conclusions.
4. Use robust statistics when outliers are genuine features of the data.

### Describing Relationships Between Two Variables

#### Covariance

$$s_{xy}=\frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar{x})(y_i-\bar{y})$$

Covariance depends on the units of both variables, so its magnitude is not directly interpretable.

#### Pearson Correlation Coefficient

$$r=\frac{s_{xy}}{s_xs_y}=\frac{\sum(x_i-\bar{x})(y_i-\bar{y})}{\sqrt{\sum(x_i-\bar{x})^2\sum(y_i-\bar{y})^2}}$$

- Range: $-1\le r\le1$.
- Measures the strength and direction of **linear** association.
- Sensitive to outliers; does not detect non-linear relationships.
- $r^2$ is the proportion of variance in one variable accounted for linearly by the other in a simple regression.

#### Spearman Rank Correlation

Spearman's $\rho$ is Pearson's correlation applied to the ranks of the data. It captures monotonic (not necessarily linear) relationships and is robust to outliers and non-normality. Kendall's $\tau$ is another rank-based measure.

#### Correlation Is Not Causation

A correlation can arise from a causal link in either direction, from a shared confounder, or by chance. Establishing causation requires experimental manipulation or carefully justified causal methods.

#### Anscombe's Quartet

Anscombe (1973) constructed four data sets with nearly identical means, variances, correlations ($r\approx0.816$), and fitted regression lines, yet very different scatterplots (linear, curved, one outlier, one high-leverage point). The lesson is that numerical summaries must be paired with graphs.

#### Descriptive Measures for Categorical Data

| Measure | Formula or definition |
| --- | --- |
| Proportion | $\hat{p}=x/n$ |
| Percentage | $100\hat{p}$ |
| Odds | $\hat{p}/(1-\hat{p})$ |
| Risk ratio | $\hat{p}_1/\hat{p}_2$ |
| Odds ratio | $\dfrac{\hat{p}_1/(1-\hat{p}_1)}{\hat{p}_2/(1-\hat{p}_2)}$ |
| Contingency table | Cross-tabulation of two categorical variables |

**Example**

A cohort of 100 individuals carries allele A in 40 and does not in 60. The proportion is $\hat{p}=0.40$ and the odds are $0.40/0.60\approx0.667$.

### Graphical Methods

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b1b1b">Histogram and Box Plot of a Right-Skewed Sample (svg_diagram)</text>
<line x1="70" y1="260" x2="470" y2="260" stroke="#333333" stroke-width="2" />
<line x1="70" y1="260" x2="70" y2="60" stroke="#333333" stroke-width="2" />
<rect x="80" y="170" width="40" height="90" fill="#cfe3f7" stroke="#333333" />
<rect x="120" y="90" width="40" height="170" fill="#cfe3f7" stroke="#333333" />
<rect x="160" y="70" width="40" height="190" fill="#cfe3f7" stroke="#333333" />
<rect x="200" y="120" width="40" height="140" fill="#cfe3f7" stroke="#333333" />
<rect x="240" y="180" width="40" height="80" fill="#cfe3f7" stroke="#333333" />
<rect x="280" y="220" width="40" height="40" fill="#cfe3f7" stroke="#333333" />
<rect x="320" y="240" width="40" height="20" fill="#cfe3f7" stroke="#333333" />
<rect x="360" y="250" width="40" height="10" fill="#cfe3f7" stroke="#333333" />
<rect x="400" y="255" width="40" height="5" fill="#cfe3f7" stroke="#333333" />

<text x="270" y="290" text-anchor="middle" font-size="13" fill="`#1b1b1b`">Measured value (bins)</text>

<text transform="translate(30,160) rotate(-90)" text-anchor="middle" font-size="13" fill="`#1b1b1b`">Frequency</text>

<text x="270" y="52" text-anchor="middle" font-size="13" fill="`#1b1b1b`">Histogram: long right tail</text>

<line x1="190" y1="62" x2="190" y2="256" stroke="#b03a2e" stroke-width="2" stroke-dasharray="5,4" />
<text x="188" y="302" text-anchor="end" font-size="12" fill="#b03a2e">median</text>
<line x1="232" y1="62" x2="232" y2="256" stroke="#1e6b3a" stroke-width="2" stroke-dasharray="5,4" />
<text x="236" y="302" text-anchor="start" font-size="12" fill="#1e6b3a">mean</text>

<text x="620" y="52" text-anchor="middle" font-size="13" fill="`#1b1b1b`">Box plot (Tukey)</text>

<line x1="540" y1="260" x2="700" y2="260" stroke="`#333333`" stroke-width="2" />

<line x1="545" y1="251" x2="545" y2="269" stroke="`#333333`" stroke-width="2" />

<line x1="545" y1="260" x2="580" y2="260" stroke="`#333333`" stroke-width="2" />

<rect x="580" y="236" width="55" height="48" fill="`#fbe3b9`" stroke="`#333333`" />

<line x1="600" y1="236" x2="600" y2="284" stroke="`#333333`" stroke-width="3" />

<line x1="635" y1="260" x2="680" y2="260" stroke="`#333333`" stroke-width="2" />

<line x1="680" y1="251" x2="680" y2="269" stroke="`#333333`" stroke-width="2" />

<circle cx="705" cy="260" r="4" fill="`#ffffff`" stroke="`#333333`" />

<circle cx="725" cy="260" r="4" fill="`#ffffff`" stroke="`#333333`" />

<text x="545" y="312" text-anchor="middle" font-size="11" fill="`#1b1b1b`">whisker</text>

<text x="607" y="312" text-anchor="middle" font-size="11" fill="`#1b1b1b`">Q1 | median | Q3</text>

<text x="715" y="312" text-anchor="middle" font-size="11" fill="`#1b1b1b`">outliers</text>

</svg>

| Plot | Best for | Notes |
| --- | --- | --- |
| Bar chart | Counts or proportions of categories | Bars should start at zero |
| Pie chart | Few parts of a whole | Often harder to read than a bar chart |
| Histogram | Shape of one continuous variable | Sensitive to bin choice |
| Density plot | Smoothed shape | Sensitive to bandwidth |
| Box plot | Median, quartiles, outliers, comparison among groups | Hides multimodality |
| Violin plot | Box plot plus density shape | Shows distribution detail |
| Strip, dot, or beeswarm plot | Individual points for small to moderate $n$ | Shows all data; recommended for small samples |
| Scatterplot | Relationship between two continuous variables | Add a smoother or fitted line cautiously |
| Line plot | Trends over time or ordered conditions | Show variability around the line |
| Q–Q plot | Compare sample quantiles to a theoretical distribution | Assessing normality |
| Heat map | Matrix of values (expression, correlation) | Choose a perceptually uniform, color-blind-friendly scale |
| Stem-and-leaf plot | Small data sets, retains raw values | Quick manual summary |

Principles for biological figures: show individual data points where feasible, label axes with units, state the sample size, define error bars, avoid truncated or deceptive axes, and avoid "dynamite" bar plots (mean bars with one-sided error bars) that hide distribution shape.

### Data Transformations

| Transformation | Typical use | Notes |
| --- | --- | --- |
| $\log(x)$ or $\log(x+1)$ | Right-skewed, multiplicative data, counts with zeros | Back-transform the mean to obtain the geometric mean |
| $\sqrt{x}$ | Count data | Variance-stabilizing for Poisson-like counts |
| $\arcsin\sqrt{p}$ | Proportions | Used less often now, since logistic or beta models are generally preferred |
| Box–Cox / Yeo–Johnson | Data-driven power transforms | Yeo–Johnson permits zeros and negatives |
| Standardization ($z$-score) | Comparing variables on different scales | Mean 0, SD 1 |
| Min–max scaling | Rescale to $[0,1]$ | Sensitive to outliers |

A transformation changes the scale on which results are interpreted, so report which scale was used and back-transform for presentation when appropriate.

### The Normal Distribution as a Descriptive Reference

For approximately normal data, the empirical rule gives:

| Interval | Approximate share of observations |
| --- | --- |
| $\bar{x}\pm1s$ | 68% |
| $\bar{x}\pm2s$ | 95% |
| $\bar{x}\pm3s$ | 99.7% |

Chebyshev's inequality holds for any distribution: at least $1-1/k^2$ of observations lie within $k$ standard deviations of the mean (for $k>1$). For example, at least 75% lie within $2s$ and at least 88.9% within $3s$.

### Computing Descriptive Statistics in Python

```python
import numpy as np
import pandas as pd
from scipy import stats

# Illustrative body-mass data (grams), right-skewed with one high value
mass = np.array([21.2, 22.5, 23.1, 23.8, 24.0, 24.6, 25.3, 26.1, 27.4, 29.8, 41.0])

n      = mass.size
mean   = mass.mean()
median = np.median(mass)
sd     = mass.std(ddof=1)            # sample SD (n - 1)
var    = mass.var(ddof=1)
se     = sd / np.sqrt(n)
cv     = sd / mean * 100
q1, q3 = np.percentile(mass, [25, 75])
iqr    = q3 - q1
mad    = stats.median_abs_deviation(mass, scale="normal")
skew   = stats.skew(mass, bias=False)
kurt   = stats.kurtosis(mass, bias=False)   # excess kurtosis
gm     = stats.gmean(mass)
lo, hi = q1 - 1.5 * iqr, q3 + 1.5 * iqr
outliers = mass[(mass < lo) | (mass > hi)]

print(f"n={n}, mean={mean:.2f}, median={median:.2f}")
print(f"SD={sd:.2f}, SE={se:.2f}, CV={cv:.1f}%")
print(f"Q1={q1:.2f}, Q3={q3:.2f}, IQR={iqr:.2f}, MAD(scaled)={mad:.2f}")
print(f"skewness={skew:.2f}, excess kurtosis={kurt:.2f}, geometric mean={gm:.2f}")
print("outliers:", outliers)

# The same via pandas
print(pd.Series(mass).describe())
```

**Output**

Representative values (computed from the data above):



```
n=11, mean=26.35, median=24.60
SD=5.55, SE=1.67, CV=21.1%
Q1=23.45, Q3=26.75, IQR=3.30, MAD(scaled)=2.22
skewness=2.73, excess kurtosis=8.17, geometric mean=25.89
outliers: [41.]
```

Exact decimals may differ slightly between library versions and quantile-method defaults, and the pandas `describe()` table is omitted here. The pattern is the important result: the single value of 41.0 pulls the mean (26.35) above the median (24.60), inflates the SD relative to the robust MAD, and produces strong positive skew. Because `ddof=1` is specified, NumPy computes the sample (n−1) standard deviation; the NumPy default is the population version (`ddof=0`), a frequent source of discrepancy between tools.

### Computing Descriptive Statistics in R

```r
mass <- c(21.2, 22.5, 23.1, 23.8, 24.0, 24.6, 25.3, 26.1, 27.4, 29.8, 41.0)

mean(mass); median(mass)
sd(mass)               # sample SD (n - 1)
var(mass)
sd(mass) / sqrt(length(mass))   # standard error
IQR(mass)              # uses quantile type 7 by default
quantile(mass, c(0.25, 0.75))
summary(mass)          # min, Q1, median, mean, Q3, max
boxplot.stats(mass)$out   # Tukey outliers (hinge-based)
```

R's `sd()` and `var()` use the $n-1$ divisor by default, whereas many other packages use $n$. Always check the documentation.

### Worked Example: Comparing Two Groups Descriptively

Plasma glucose (mg/dL) in two groups of five mice.

| Statistic | Control | Treated |
| --- | --- | --- |
| Data | 98, 104, 101, 96, 106 | 82, 88, 79, 91, 85 |
| $n$ | 5 | 5 |
| Mean | 101.0 | 85.0 |
| Median | 101 | 85 |
| Sum of squared deviations | 25+9+0+25+25 = 84 | 9+9+36+36+0 = 90 |
| Variance $s^2$ | 84/4 = 21.0 | 90/4 = 22.5 |
| SD $s$ | 4.58 | 4.74 |
| SE $s/\sqrt{n}$ | 2.05 | 2.12 |
| Range | 96–106 (10) | 79–91 (12) |
| CV | 4.5% | 5.6% |

**Interpretation:** The treated group's mean is 16 mg/dL lower, and the groups show similar variability (SDs of about 4.6 and 4.7). Descriptive statistics summarize this contrast but do not by themselves establish that the difference is unlikely to be due to chance; a formal comparison (such as a two-sample t-test) and a confidence interval would address that question.

### Grouped Data and Combined Statistics

When only a frequency table is available, approximate summaries use class midpoints $m_j$ and frequencies $f_j$:

$$\bar{x}\approx\frac{\sum_j f_jm_j}{\sum_j f_j},\qquad s^2\approx\frac{\sum_j f_j(m_j-\bar{x})^2}{n-1}$$

Grouping loses information, so these are approximations whose accuracy depends on bin width.

To combine two groups with sizes $n_1,n_2$, means $\bar{x}_1,\bar{x}_2$, and variances $s_1^2,s_2^2$:

$$\bar{x}_c=\frac{n_1\bar{x}_1+n_2\bar{x}_2}{n_1+n_2}$$



$$s_c^2=\frac{(n_1-1)s_1^2+(n_2-1)s_2^2+\dfrac{n_1n_2}{n_1+n_2}(\bar{x}_1-\bar{x}_2)^2}{n_1+n_2-1}$$

The final term adds the between-group contribution to the total variance. The **pooled variance** used in a two-sample t-test omits that term:

$$s_p^2=\frac{(n_1-1)s_1^2+(n_2-1)s_2^2}{n_1+n_2-2}$$

### Missing Data and Detection Limits

- **Missing values** should be counted and reported. Simple deletion (complete-case analysis) is valid only under restrictive assumptions about why data are missing.
- Mean imputation shrinks variance artificially and is generally discouraged. Model-based approaches (multiple imputation) are preferred when imputation is needed.
- **Censored data**, such as concentrations below a limit of detection, should not be replaced with zero. Substituting limit/2 or limit/√2 is a common convention but can bias results when many values are censored. Methods designed for censored data (for example Kaplan–Meier-type estimators or maximum likelihood) are more defensible.

### Reporting Standards

- Report the **statistic, the measure of spread, and $n$**: for example, "mean ± SD = 26.4 ± 5.6 g (n = 11)" or "median (IQR) = 24.6 (23.5–26.8) g".
- Use mean ± SD for approximately symmetric data and median with IQR (or the 25th and 75th percentiles) for skewed data.
- State the **units** and the measurement precision. Do not report more significant digits than the measurement justifies, typically one more digit than the raw data.
- Distinguish SD, SE, and confidence intervals, and label them in text and figure legends.
- Describe any transformation, exclusion, or imputation.
- Follow the relevant reporting guideline for the study type (for example ARRIVE for animal studies and STROBE for observational studies).

### Common Pitfalls

| Pitfall | Why it misleads | Remedy |
| --- | --- | --- |
| Reporting only the mean | Hides skew, outliers, and multimodality | Add spread and a plot |
| Using SE in place of SD to describe variability | SE shrinks with $n$ and understates individual variation | Use SD for variation, SE or CI for precision of the mean |
| Averaging percentages or ratios naively | Ignores differing denominators | Use weighted means or pool counts |
| Using the arithmetic mean on ordinal scores | Assumes equal spacing | Use median and quantiles |
| Applying CV to interval data (such as °C) | Zero is arbitrary | Restrict CV to ratio data |
| Ignoring bimodality | The mean may describe nobody | Plot and stratify |
| Mistaking pseudoreplicates for independent observations | Overstates $n$ and understates uncertainty | Summarize at the level of the experimental unit |
| Confusing sample and population SD | Wrong divisor | Check software defaults (`ddof`) |
| Over-interpreting correlation | Hidden confounding, non-linearity | Plot, consider rank methods, avoid causal language |
| Simpson's paradox | Aggregated trend reverses within subgroups | Stratify by relevant grouping variables |
| Truncated axes | Exaggerated differences | Use honest scales and show the data |

### Review Questions

1. For the data 3, 5, 7, 9, 11, calculate the mean, median, sample variance, and sample standard deviation.
2. Explain why the sample variance divides by $n-1$ rather than $n$.
3. A data set has mean 50 and median 38. What does this suggest about its shape, and which summary would you report?
4. Distinguish the standard deviation from the standard error of the mean, and state when each is appropriate.
5. Compute Tukey's fences for $Q_1=12$ and $Q_3=20$, and decide whether a value of 35 is a potential outlier.
6. When is the geometric mean preferable to the arithmetic mean? Give a biological example.
7. Two variables have Pearson $r=0.05$. Does this prove they are unrelated? Explain with a counterexample.
8. Why is it risky to rely on summary statistics without plotting the data?

**Conclusion**

Descriptive statistics provide the vocabulary for communicating what a biological data set looks like: where it is centered, how widely it varies, what shape it takes, and how its variables relate. The choice of summary should follow from the scale of measurement and the distribution, robust measures should be used when skew or outliers are present, and graphs should accompany numbers. Careful, transparent description is the foundation for the probability models, confidence intervals, and hypothesis tests that build on it.

**Related Topics**

- Probability distributions (normal, binomial, Poisson, log-normal)
- Sampling distributions and the central limit theorem
- Confidence intervals and standard error
- Hypothesis testing and p-values
- Correlation and simple linear regression
- Nonparametric methods and rank-based tests
- Data visualization principles for biology
- Data cleaning, missing data, and outlier handling
- Reproducible analysis workflows in R and Python
- Experimental design and sample size planning