## Descriptive Statistics and Distributions


### Overview

Descriptive statistics and distributions comprise the foundational quantitative toolkit for summarizing, organizing, and characterizing biological data before any inferential analysis is performed. Descriptive statistics condense raw datasets into interpretable summary measures, while understanding the shape of a data's distribution determines which further statistical methods are appropriate for a given dataset.

### Descriptive vs. Inferential Statistics

| Type | Purpose | Example |
| --- | --- | --- |
| Descriptive statistics | Summarize and describe the characteristics of a dataset | Reporting the mean height of sampled plants |
| Inferential statistics | Use sample data to draw conclusions or make predictions about a broader population | Testing whether mean height differs significantly between two plant treatment groups |

Descriptive statistics form the necessary first step before any inferential analysis (see: Statistical Significance and Hypothesis Testing).

### Measures of Central Tendency

Measures of central tendency describe the "typical" or central value of a dataset.

| Measure | Definition | Formula/Calculation | Sensitivity to Outliers |
| --- | --- | --- | --- |
| Mean | Arithmetic average of all values | $\bar{x} = \frac{\sum x_i}{n}$ | High — heavily influenced by extreme values |
| Median | Middle value when data are ordered | Middle value ($n$ odd) or average of two middle values ($n$ even) | Low — robust to outliers |
| Mode | Most frequently occurring value | Value(s) with highest frequency | Not applicable to extreme values; useful mainly for categorical/discrete data |

**Key Points**

- The mean is the most commonly used and mathematically useful measure of central tendency for further statistical analysis, but it is highly sensitive to outliers and skewed data.
- The median is preferred as a summary measure when data are skewed or contain significant outliers, since it better represents the "typical" value in such cases.
- For strongly skewed distributions, reporting both the mean and median together provides a more complete picture than either alone.

**Example:** For the dataset of plant heights (cm): 12, 14, 15, 15, 16, 60 (one unusually tall plant), the mean is $\frac{12+14+15+15+16+60}{6} = 22.0$ cm, while the median is $\frac{15+15}{2} = 15.0$ cm — the median better reflects the "typical" plant height, since the mean is pulled upward by the single outlier.

### Measures of Dispersion (Variability)

Measures of dispersion describe how spread out or variable the data values are around the central tendency.

| Measure | Definition | Formula |
| --- | --- | --- |
| Range | Difference between maximum and minimum values | $\text{Range} = x_{max} - x_{min}$ |
| Variance | Average of squared deviations from the mean | $s^2 = \frac{\sum (x_i - \bar{x})^2}{n-1}$ (sample variance) |
| Standard deviation | Square root of variance; expressed in the same units as the original data | $s = \sqrt{s^2}$ |
| Standard error of the mean (SEM) | Estimates the precision of the sample mean as an estimate of the population mean | $SEM = \frac{s}{\sqrt{n}}$ |
| Interquartile range (IQR) | Range of the middle 50% of data (Q3 − Q1) | $IQR = Q_3 - Q_1$ |
| Coefficient of variation (CV) | Standard deviation relative to the mean, expressed as a percentage; useful for comparing variability across datasets with different units/scales | $CV = \frac{s}{\bar{x}} \times 100\%$ |

**Key Points**

- The sample variance formula uses $n-1$ in the denominator (rather than $n$) — known as **Bessel's correction** — which corrects for the fact that using the sample mean (rather than the true population mean) in the calculation tends to underestimate the true population variance; dividing by $n-1$ instead of $n$ produces an unbiased estimator of population variance.
- Standard deviation (SD) describes variability *within* the sampled data, whereas standard error of the mean (SEM) describes the precision of the sample mean as an *estimate of the true population mean* — these serve different purposes and are frequently confused.
- The interquartile range, like the median, is robust to outliers and is often reported together with the median for skewed distributions.

### Quartiles and the Five-Number Summary

| Statistic | Description |
| --- | --- |
| Minimum | Smallest value in the dataset |
| First quartile ($Q_1$) | Value below which 25% of the data fall |
| Median ($Q_2$) | Value below which 50% of the data fall |
| Third quartile ($Q_3$) | Value below which 75% of the data fall |
| Maximum | Largest value in the dataset |

This five-number summary is commonly visualized using a **box plot** (box-and-whisker plot), which displays the median, quartiles, range, and potential outliers.

### Frequency Distributions

A frequency distribution describes how often each value (or range of values, for continuous data) occurs within a dataset, commonly visualized using a **histogram**.

**Key Points**

- Histograms group continuous data into intervals (bins), with bin width choice affecting the visual appearance and interpretability of the distribution's shape.

### The Normal Distribution

The normal distribution (Gaussian distribution) is a symmetric, bell-shaped probability distribution that is foundational to many statistical methods, and which many biological measurements (e.g., height, blood pressure) approximate.

**Key Points**

- Characterized by two parameters: the mean ($\mu$) and standard deviation ($\sigma$).
- In a normal distribution, the mean, median, and mode are all equal and located at the center of the distribution.

**The Empirical Rule (68-95-99.7 Rule)**

For a normal distribution:

- Approximately 68% of data fall within $\pm 1$ standard deviation of the mean
- Approximately 95% of data fall within $\pm 2$ standard deviations of the mean
- Approximately 99.7% of data fall within $\pm 3$ standard deviations of the mean

$$P(\mu - \sigma \leq x \leq \mu + \sigma) \approx 0.68$$

### Distribution Shape: Skewness

| Shape | Description | Relationship of Mean/Median |
| --- | --- | --- |
| Symmetric | Data evenly distributed around the center | Mean ≈ Median |
| Right-skewed (positive skew) | Long tail extends toward higher values | Mean > Median |
| Left-skewed (negative skew) | Long tail extends toward lower values | Mean < Median |

**Example:** Income data, reaction time data, and many biological measurements involving a natural lower bound (e.g., time to germination) are frequently right-skewed, since a small number of unusually high values pull the mean above the median.

### Other Common Distribution Shapes in Biology

| Distribution | Common Application |
| --- | --- |
| Normal (Gaussian) | Many continuous biological traits (e.g., height, weight) approximate this shape |
| Binomial | Discrete outcomes with two possibilities across a fixed number of trials (e.g., presence/absence of a trait across offspring) |
| Poisson | Count data representing the number of discrete events in a fixed interval (e.g., number of mutations per genome region) |
| Bimodal | Two distinct peaks, often indicating two underlying subgroups within the sampled population |

### Diagram: Descriptive Statistics Summary (svg_diagram)

```mermaid
flowchart TD
    A["Raw Data (svg_diagram)"] --> B[Central Tendency]
    A --> C[Dispersion]
    A --> D[Distribution Shape]
    B --> B1[Mean]
    B --> B2[Median]
    B --> B3[Mode]
    C --> C1["Standard Deviation (s)"]
    C --> C2["Standard Error (SEM)"]
    C --> C3["Interquartile Range (IQR)"]
    D --> D1[Symmetric/Normal]
    D --> D2[Skewed]
    D --> D3[Bimodal]
```

### Worked Example: Full Descriptive Summary

**Dataset:** Seed germination times (days) for 8 seeds: 3, 4, 4, 5, 5, 5, 6, 20

| Statistic | Value | Interpretation |
| --- | --- | --- |
| Mean | $\frac{3+4+4+5+5+5+6+20}{8} = 6.5$ | Pulled upward by the outlier (20) |
| Median | $\frac{5+5}{2} = 5.0$ | Better represents typical germination time |
| Mode | 5 | Most frequently occurring value |
| Range | $20 - 3 = 17$ | Highly influenced by the single outlier |
| IQR | $Q_3 - Q_1$ (robust measure) | Better reflects typical spread, excluding the outlier |

This example illustrates why, in the presence of a clear outlier, reporting the median and IQR alongside (or instead of) the mean and standard deviation provides a more representative summary.

### Choosing Appropriate Descriptive Statistics

| Data Characteristic | Recommended Summary |
| --- | --- |
| Roughly symmetric, no major outliers | Mean and standard deviation |
| Skewed or contains outliers | Median and interquartile range |
| Categorical/nominal data | Mode and frequency counts (often as percentages) |
| Comparing variability across different scales/units | Coefficient of variation |

[Inference] Whether a given biological dataset is "close enough" to normally distributed to justify use of mean/SD-based summary statistics and parametric methods is often assessed using a combination of visual inspection (histograms, Q-Q plots) and formal normality tests; the appropriate threshold or test can vary by field convention and sample size, and different practitioners may reasonably reach different judgments for borderline cases.

**Next Steps**

- Statistical Significance and Hypothesis Testing
- Data Visualization and Graphing Techniques
- Sampling, Replication, and Sample Size
- Probability and the Normal Distribution
- Correlation vs. Causation
- Scientific Writing and Data Presentation