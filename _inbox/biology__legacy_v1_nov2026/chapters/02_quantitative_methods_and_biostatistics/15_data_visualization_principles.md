## Data Visualization Principles


### Learning Roadmap and Prerequisites

This topic is taught in a fixed order: **prerequisites, then a concrete case, then perception and design foundations, then chart choice by purpose, then axes, color, uncertainty, and annotation, then biology-specific graphics, then integrity, reproducibility, and worked examples.** Each stage depends on the one before it.

**Prerequisite 1: Variable types.** We need this first because the type of a variable determines which visual encodings are valid for it.

| Type | Definition | Biology example | Valid operations |
| --- | --- | --- | --- |
| **Nominal (categorical)** | Unordered categories | Genotype, species, tissue | Count, compare, group |
| **Ordinal** | Ordered categories with unequal or unknown spacing | Disease stage I–IV, Likert score | Rank, order |
| **Discrete (count)** | Whole-number counts | Number of colonies, reads, offspring | Add, average, compare |
| **Continuous (interval or ratio)** | Measured on a numerical scale | Body mass, enzyme activity, expression level | Add, subtract, ratio (ratio scale) |

A **ratio scale** has a true zero (mass, concentration), so "twice as large" is meaningful. An **interval scale** (for example, temperature in °C) has arbitrary zero, so ratios are not meaningful.

**Prerequisite 2: Summary statistics.** We need this because most figures summarize data, and each summary hides something.

- **Mean:** the sum divided by the number of observations. Sensitive to extreme values.
- **Median:** the middle value of the sorted data. Resistant to extreme values.
- **Quartiles ($Q_1,Q_3$):** the 25th and 75th percentiles. **Interquartile range:** $\text{IQR}=Q_3-Q_1$.
- **Standard deviation (SD, $s$):** the typical distance of observations from the mean; it describes the spread of the data and does not shrink as sample size grows.
- **Standard error of the mean (SEM):** $\text{SEM}=s/\sqrt{n}$; it describes the precision of the estimated mean and shrinks as $n$ grows.
- **Confidence interval (CI) for a mean:** $\bar{x}\pm t_{n-1,\,0.975}\,s/\sqrt{n}$ for a 95% interval, where $t_{n-1,\,0.975}$ is the critical value of the $t$ distribution with $n-1$ degrees of freedom.

**Prerequisite 3: Replicates and the experimental unit.** We need this because a figure must show the correct unit of replication.

- **Biological replicate:** an independent biological sample (a different animal, plate culture started separately, or patient).
- **Technical replicate:** a repeated measurement of the same sample.
- **Experimental unit:** the smallest entity that can be independently assigned to a treatment. Plotting 30 cells from 3 mice as though $n=30$ is **pseudoreplication** and misrepresents the evidence.

**Prerequisite 4: Visual channels.** We need this because a chart is a mapping from data values to visual properties.

- **Mark:** the graphical element (point, line, bar, area).
- **Channel (visual variable):** a property of a mark that carries data: horizontal or vertical position, length, angle, area, color hue, color lightness, shape, texture, or size.
- A chart design is the choice of marks and channels for each variable.

**Checkpoint A (answer before continuing):**

1. Classify as nominal, ordinal, discrete, or continuous: (a) tumor grade 1–3, (b) number of bristles on a fly, (c) leaf area in cm².
2. Which statistic describes the spread of individual observations, SD or SEM?
3. A study has 4 mice, each measured in triplicate. What is $n$ for comparing groups?

*Answers: (1) (a) ordinal, (b) discrete, (c) continuous. (2) SD; SEM describes the precision of the mean. (3) $n=4$ per group in the sense of experimental units; the triplicates are technical replicates.*

---

### Concrete Starting Point: Four Datasets, One Summary

Before any principles, here is why plotting the raw data matters.

**Example: Anscombe's quartet (1973)**

Francis Anscombe constructed four small datasets (11 $x$–$y$ pairs each) with nearly identical summary statistics:

| Statistic | Dataset I | Dataset II | Dataset III | Dataset IV |
| --- | --- | --- | --- | --- |
| Mean of $x$ | 9.0 | 9.0 | 9.0 | 9.0 |
| Mean of $y$ | 7.50 | 7.50 | 7.50 | 7.50 |
| Variance of $x$ | 11.0 | 11.0 | 11.0 | 11.0 |
| Variance of $y$ | 4.13 | 4.13 | 4.12 | 4.12 |
| Correlation $r$ | 0.816 | 0.816 | 0.816 | 0.817 |
| Fitted line | $y=3.00+0.500x$ | same | same | same |

Plotted, they look entirely different:

| Dataset | What the scatter plot shows |
| --- | --- |
| I | A roughly linear relationship with ordinary scatter |
| II | A smooth curve (a clear nonlinear relationship); a straight line is the wrong model |
| III | A tight line with one outlier that distorts the fitted slope |
| IV | All points at one $x$ value except one extreme point that alone creates the correlation |

**Key Points**

- Identical numerical summaries can correspond to qualitatively different data, so a table of summaries cannot replace looking at the data.
- Visualization is both a way to *explore* (find outliers, nonlinearity, structure) and a way to *communicate* a result to others.
- Every principle in this reference follows from one question: **does this graphic let a reader see the truth in the data, quickly and without being misled?**

---

### Core Vocabulary

| Term | Working definition |
| --- | --- |
| **Exploratory graphic** | A quick plot made for the analyst to understand the data; may be rough |
| **Explanatory graphic** | A refined plot made to communicate a specific finding to an audience |
| **Encoding** | The mapping from data variables to visual channels |
| **Glyph / mark** | The visual element that stands for a data item |
| **Small multiples** | A grid of similar panels sharing scales, each showing a subset of data |
| **Overplotting** | Many points drawn on top of each other so structure is hidden |
| **Data-ink ratio** | Share of a graphic's ink that represents data (Tufte) |
| **Chartjunk** | Decoration that does not carry information and may distract |
| **Lie factor** | Ratio of the effect size shown in a graphic to the effect size in the data |
| **Perceptually uniform colormap** | A colormap in which equal data steps produce equal perceived changes |
| **Color vision deficiency (CVD)** | Reduced ability to distinguish certain colors; red–green deficiency is the most common |
| **Faceting** | Splitting a plot into panels by a categorical variable |
| **Grammar of graphics** | A framework describing a plot as data + mappings + geometric objects + statistics + scales + coordinates + facets + theme |
| **Vector graphic** | Image stored as geometric shapes; scales without loss of quality |
| **Raster graphic** | Image stored as a pixel grid; quality depends on resolution |

---

### Foundations: How Readers Decode Graphics

#### Perceptual Accuracy of Visual Channels

Cleveland and McGill (1984) asked people to judge quantities encoded in different ways and ranked elementary perceptual tasks by accuracy. A widely cited version of the ranking, from most to least accurate:

1. Position along a common scale
2. Position along non-aligned scales
3. Length, direction, angle
4. Area
5. Volume, curvature
6. Shading, color saturation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 370" width="720" height="370" role="img">
<title>Perceptual Accuracy of Visual Channels (svg_diagram)</title>
<rect x="0" y="0" width="720" height="370" fill="#ffffff" />
<text x="360" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Perceptual Accuracy of Visual Channels (svg_diagram)</text>
<text x="40" y="52" font-family="Arial, sans-serif" font-size="12" fill="#333333">Most accurate for quantities</text>
<rect x="40" y="62" width="560" height="38" rx="6" fill="#bbf7d0" stroke="#15803d" stroke-width="1.5" />
<text x="54" y="86" font-family="Arial, sans-serif" font-size="14" fill="#111111">1. Position along a common scale</text>
<rect x="40" y="108" width="480" height="38" rx="6" fill="#d9f99d" stroke="#4d7c0f" stroke-width="1.5" />
<text x="54" y="132" font-family="Arial, sans-serif" font-size="14" fill="#111111">2. Position along non-aligned scales</text>
<rect x="40" y="154" width="400" height="38" rx="6" fill="#fef08a" stroke="#a16207" stroke-width="1.5" />
<text x="54" y="178" font-family="Arial, sans-serif" font-size="14" fill="#111111">3. Length, direction, angle</text>
<rect x="40" y="200" width="320" height="38" rx="6" fill="#fed7aa" stroke="#c2410c" stroke-width="1.5" />
<text x="54" y="224" font-family="Arial, sans-serif" font-size="14" fill="#111111">4. Area</text>
<rect x="40" y="246" width="240" height="38" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="1.5" />
<text x="54" y="270" font-family="Arial, sans-serif" font-size="14" fill="#111111">5. Volume, curvature</text>
<rect x="40" y="292" width="180" height="38" rx="6" fill="#e9d5ff" stroke="#7e22ce" stroke-width="1.5" />
<text x="54" y="316" font-family="Arial, sans-serif" font-size="14" fill="#111111">6. Shading, saturation</text>

<text x="40" y="354" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Qualitative ordering after Cleveland and McGill (1984); bar widths are illustrative, not measured values.</text>

</svg>

**Practical consequences**

| Principle | Reason |
| --- | --- |
| Encode the variable that matters most with **position** | Position is the most accurately decoded channel |
| Prefer **dot plots and bars from a shared baseline** to pie charts or bubble sizes for precise comparison | Common-scale position and aligned length outperform angle and area |
| Use area or color for **secondary** variables or for coarse patterns | They are less precise for reading exact values |
| Use hue only for **categories**, not for ordered magnitude | Hue has no natural order |

#### Perceived Magnitude and Area

Psychophysics describes perceived magnitude $\psi$ as a power function of physical stimulus magnitude $S$ (Stevens' power law):

$$\psi = k\,S^{\beta}$$

Commonly cited approximate exponents are $\beta\approx1.0$ for length, about 0.7 for area, and about 0.6 for volume; values vary across studies and conditions. For area, doubling the physical area is therefore perceived as roughly $2^{0.7}\approx1.6$ times larger, so readers tend to underestimate differences encoded by area.

**Bubble-size rule:** if bubble area is to be proportional to a value $v$, the radius must be $r\propto\sqrt{v}$. Scaling the radius linearly with $v$ makes the area grow as $v^2$, exaggerating differences (a value twice as large would produce a circle with four times the area).

#### Gestalt Principles Used in Charts

| Principle | Meaning | Chart application |
| --- | --- | --- |
| **Proximity** | Close objects are seen as a group | Place bars or points of the same group adjacent |
| **Similarity** | Similar-looking objects are seen as related | Use the same color or shape for the same group in every panel |
| **Enclosure** | Items inside a boundary are grouped | Shaded backgrounds or panel frames for subgroups |
| **Connection** | Lines linking items imply a relationship | Connect paired measurements from the same subject |
| **Continuity** | The eye follows smooth paths | Use lines for ordered sequences such as time |

#### Honesty, Clarity, and Efficiency Heuristics

**Lie factor (Tufte):**

$$\text{Lie factor}=\frac{\text{size of effect shown in the graphic}}{\text{size of effect in the data}}$$

A faithful graphic has a lie factor near 1.

**Data-ink ratio (Tufte):**

$$\text{Data-ink ratio}=\frac{\text{ink used to show data}}{\text{total ink used in the graphic}}$$

Removing redundant gridlines, heavy borders, and decoration generally helps readers find the data. Treat this as a heuristic, not a law: some studies of embellished charts (for example, Bateman et al., 2010) found better recall of the charts' content, so purely decorative minimalism is not always superior. Maximizing clarity is the goal, not minimizing ink for its own sake.

#### Exploratory versus Explanatory Graphics

| Aspect | Exploratory | Explanatory |
| --- | --- | --- |
| Audience | The analyst | Readers who did not see the analysis |
| Goal | Find structure, errors, outliers | Make one message clear and checkable |
| Volume | Many quick plots | A few carefully refined plots |
| Polish | Low | High: labels, units, legends, consistent styling |
| Raw data | Always inspected | Shown when feasible |

---

### Choosing a Visualization

#### From Purpose to Chart

```mermaid
flowchart TD
    Q["What is the question?"] --> P{"Primary purpose"}
    P -->|"Compare groups"| C1{"Sample size per group"}
    C1 -->|"Small, under about 20"| C2["Show every point plus mean and interval, or paired lines"]
    C1 -->|"Larger"| C3["Box, violin, or density plot with points or ECDF"]
    P -->|"Show a distribution"| D1["Histogram, density, ECDF, or QQ plot"]
    P -->|"Show a relationship"| R1{"Number of points"}
    R1 -->|"Modest"| R2["Scatter plot with fit and interval band"]
    R1 -->|"Very many"| R3["Hexbin, 2D density, or transparency"]
    P -->|"Show change over time"| T1["Line plot, spaghetti plot, or Kaplan-Meier curve"]
    P -->|"Show parts of a whole"| W1["Sorted bars, stacked bars with few parts, or treemap"]
    P -->|"Show many variables or genes"| H1["Heatmap, PCA or ordination, volcano or MA plot"]
    P -->|"Show genome or space"| G1["Manhattan plot, genome tracks, map, or phylogenetic tree"]
    P -->|"Show uncertainty or effect size"| U1["Estimation plot, forest plot, or interval bands"]
```

#### Chart Selection Table

| Goal | Data | Good choices | Weak choices |
| --- | --- | --- | --- |
| Compare a quantity across few categories | 1 categorical + 1 continuous | Dot plot, bar chart (counts or true-zero values), box plot with points | 3D bars; pie charts for precise comparison |
| Compare groups with small $n$ | Continuous per group | Strip/dot plot with mean and CI | Bar of mean with SEM only |
| Show a distribution | 1 continuous | Histogram, density, ECDF, violin with points | Mean ± SD alone |
| Show a relationship | 2 continuous | Scatter plot with smooth or fit | Dual-axis lines |
| Paired measurements | Before/after per subject | Connected lines, slope graph, difference plot | Two unconnected bars |
| Time course | Time + continuous | Line plot, spaghetti plot with mean | Bars at each time point |
| Time to event | Survival | Kaplan–Meier with censoring marks and risk table | A bar chart of "percent surviving" |
| Parts of a whole | Proportions | Sorted bars, stacked bar (few parts), treemap | Pie chart with many slices |
| Many measurements × many samples | Matrix | Heatmap with clustering | Overlaid line plots of thousands of series |
| Effect sizes across studies | Estimates + intervals | Forest plot | Table alone |
| Agreement of two methods | Paired continuous | Bland–Altman plot | Correlation coefficient alone |

---

### Visualizing Distributions

#### Histograms and Binning

A histogram counts observations in bins. The bin width changes the apparent shape, so it should be chosen deliberately.

| Rule | Formula | Notes |
| --- | --- | --- |
| **Sturges** | $k=\lceil\log_2 n\rceil+1$ | Number of bins; tends to be too few for large $n$ or skewed data |
| **Scott** | $h=3.49\,s\,n^{-1/3}$ | Bin width; suited to roughly normal data |
| **Freedman–Diaconis** | $h=2\,\text{IQR}\,n^{-1/3}$ | Bin width; resistant to outliers |

**Example.** For $n=1000$ and $\text{IQR}=10$: Freedman–Diaconis gives $h=2(10)/1000^{1/3}=20/10=2.0$ units per bin, and Sturges gives $k=\lceil9.97\rceil+1=11$ bins.

Always try more than one binning, because a single choice can hide bimodality or create spurious bumps.

#### Density Plots and ECDFs

- A **kernel density estimate (KDE)** smooths the data with a bandwidth parameter. Too small a bandwidth gives noisy bumps; too large hides real structure. KDEs also extend beyond the data range unless truncated, which can produce impossible values (for example, negative concentrations).
- An **empirical cumulative distribution function (ECDF)** plots, for each value $x$, the fraction of observations at or below $x$. It requires no binning or smoothing, shows every observation, and makes comparison of several groups straightforward.
- A **QQ plot** compares sample quantiles with theoretical quantiles (for example, of a normal distribution); points near a straight line indicate agreement with the theoretical distribution.

#### Box Plots (Tukey)

| Element | Definition |
| --- | --- |
| Center line | Median |
| Box | From $Q_1$ to $Q_3$ |
| Whiskers | Extend to the most extreme observations within $1.5\times\text{IQR}$ of the box |
| Points beyond whiskers | Flagged as potential outliers |

**Example**

Data: 3, 4, 5, 5, 6, 7, 8, 9, 10, 25 (sorted, $n=10$).

| Quantity | Value |
| --- | --- |
| Median | 6.5 |
| $Q_1$ (linear interpolation) | 5.0 |
| $Q_3$ (linear interpolation) | 8.75 |
| $\text{IQR}$ | 3.75 |
| Lower fence $Q_1-1.5\,\text{IQR}$ | $-0.625$ |
| Upper fence $Q_3+1.5\,\text{IQR}$ | 14.375 |

**Output.** The value 25 exceeds the upper fence and is drawn as an individual point; all others lie within the whiskers.

Quartile definitions differ between software packages, so small differences are expected. A box plot hides bimodality and the sample size, so for small or complex samples overlay the individual points or use a violin or density with points.

#### Showing Individual Observations

| Sample size per group | Recommended display |
| --- | --- |
| Very small (up to about 10) | Every point (dot or strip plot), with a summary and interval |
| Moderate (about 10 to a few hundred) | Points with jitter or beeswarm, plus a box, violin, or interval |
| Large (thousands or more) | Density, violin, ECDF, or hexbin; points with transparency |

Weissgerber et al. (2015) argued that bar charts of means with error bars are inadequate for small continuous data sets because very different distributions can produce identical bars, and recommended showing the data points (including paired data as connected lines).

---

### Visualizing Comparisons Between Groups

#### The Bar-Chart Problem and Its Remedies

A bar's **length** encodes a value from a zero baseline, which is appropriate for **counts, proportions, and quantities where zero is meaningful**. For a continuous measurement summarized as a mean ± error, a bar chart hides the distribution (sometimes called a "dynamite plot").

| Situation | Better display |
| --- | --- |
| Small samples, continuous outcome | Dot/strip plot of raw points with mean and 95% CI |
| Two groups, interest in the difference | **Estimation plot**: raw data plus a separate panel for the effect size and its CI (Gardner–Altman style) |
| Paired data | Lines connecting each subject's two values (and/or a plot of the differences) |
| Several treatments × several conditions | Faceted dot plots (small multiples) |
| Counts or proportions | Bar chart from zero, with intervals for proportions where appropriate |

#### Showing Replication Structure (Biological versus Technical)

When data come from several independent experiments, each with many measurements (for example, cells per culture), plot the individual measurements **and** the replicate-level summaries distinctly (for example, one color per experiment with a larger marker for each experiment's mean). This "SuperPlot" approach (Lord et al., 2020) lets readers see both the variability within experiments and the independent units used for inference. Statistical tests and error bars should be based on the experimental units, not the pooled measurements.

#### Small Multiples

Repeating the same plot for each subset (genotype, site, time window) with identical axes lets readers compare by position and reduces the need for legends. Keep axis limits shared across panels unless there is a stated reason not to, and order panels meaningfully (for example, by effect size or biological sequence).

---

### Visualizing Relationships

#### Scatter Plots

| Issue | Remedy |
| --- | --- |
| **Overplotting** (many points hidden) | Transparency (alpha), smaller points, hexagonal binning, 2D density contours |
| **Discrete values stacking** | Slight random jitter (state that jitter was used; set a seed for reproducibility) |
| **Trend not obvious** | Add a fit (linear or LOESS) with an interval band |
| **Skewed variables** | Log transform or log axes |
| **Third variable** | Color (continuous or categorical), shape, or facets; use size sparingly |

**Confidence band versus prediction band.** Around a fitted line:

- The **confidence band** shows uncertainty in the *mean* response; it narrows with more data.
- The **prediction band** shows where a *new individual observation* would likely fall; it stays wide because it includes individual variation. For a sample mean, the prediction interval for one new observation is $\bar{x}\pm t_{n-1,0.975}\,s\sqrt{1+1/n}$.

State which band is drawn.

#### Correlation and Regression Caveats

A correlation coefficient summarizes only linear association. As Anscombe's quartet shows, the same $r$ can arise from linear data, a curve, an outlier-driven fit, or a single leverage point. Always plot the data, and check residuals (residual versus fitted values) for curvature or changing spread.

#### Dose–Response and Log Axes

Concentration–response data are normally plotted on a **logarithmic concentration axis**, which turns the sigmoid curve of the Hill equation into a symmetric S-shaped curve:

$$E=E_{\max}\,\frac{C^{n}}{EC_{50}^{\,n}+C^{n}}$$

At $C=EC_{50}$ the response is $E_{\max}/2$. The axis ticks should be labeled with actual concentrations, and the zero-concentration control must be shown separately (for example, as a point at the left with a labeled axis break), because zero cannot be placed on a log axis.

#### Method Comparison: Bland–Altman Plot

To assess agreement between two measurement methods on the same samples, plot the **difference** between methods against the **mean** of the two. Mark the mean difference $\bar{d}$ and the **limits of agreement**:

$$\bar{d}\pm1.96\,s_d$$

where $s_d$ is the standard deviation of the differences. A high correlation between two methods does not demonstrate agreement, because correlation ignores systematic offset and scale differences.

---

### Time Series, Longitudinal, and Survival Data

| Data | Recommended | Notes |
| --- | --- | --- |
| One series | Line plot | Lines imply continuity between points; use points too if sampling is sparse |
| Many subjects over time | **Spaghetti plot** (one thin line per subject) plus a bold mean or median trajectory | Reduce opacity of individual lines |
| Time on a skewed scale | Log y-axis | Constant slope means constant fold-change per unit time |
| Growth curves | Line plot with intervals | Show sample size and whether error bars are SD or CI |
| **Kaplan–Meier survival** | Step curves per group with censoring ticks, confidence bands, and a "number at risk" table below the time axis | The curve is not smooth; do not interpolate |

**Aspect ratio.** The slope of a line is judged most accurately when the average segment slope is near 45° (Cleveland's "banking to 45 degrees"). Very tall or very flat panels exaggerate or flatten trends.

---

### Composition and Proportions

| Chart | Strengths | Limitations |
| --- | --- | --- |
| **Sorted bar chart** | Precise comparison by common-scale length | Does not show "whole" explicitly (add total in text) |
| **Stacked bar** | Shows totals and the composition of each bar | Only the bottom segment shares a common baseline; others are hard to compare |
| **100% stacked bar** | Compares proportions across groups | Absolute counts are lost; limit to a few segments |
| **Pie chart** | Intuitive for 2–3 slices with simple fractions | Angle and area judgments are less accurate than length; many slices and 3D effects make it worse |
| **Treemap** | Compact for hierarchical proportions | Area comparison is imprecise |

**Compositional data caution.** Relative abundances (for example, microbiome profiles) sum to a constant, so an increase in one taxon forces decreases in others. Stacked bars of relative abundance can suggest changes that reflect only the compositional constraint; consider analyses and plots designed for compositional data, and report absolute abundance if measured.

---

### Axes, Scales, and Baselines

#### Baselines

| Chart type | Baseline rule |
| --- | --- |
| **Bar chart** | Must start at **zero**, because the bar's length (and area) encodes the value |
| **Dot plot, line plot, scatter plot** | Need not include zero; choose a range that shows the data clearly and state it |
| **Ratios** (fold change, odds ratio) | Use a log scale with the reference value (1) marked |

**Example: effect of a truncated bar axis**

Two group means are 95 and 100. The true difference is $(100-95)/95\approx5.3\%$.

| Panel | Axis | Bar heights shown | Apparent difference |
| --- | --- | --- | --- |
| Truncated | 90 to 100 | 5 and 10 units | 100% (second bar is twice as tall) |
| Zero-based | 0 to 100 | 95 and 100 units | 5.3% |

$$\text{Lie factor}=\frac{100\%}{5.26\%}\approx19$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img">
<title>Truncated versus Zero-Based Bar Axis (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Truncated versus Zero-Based Bar Axis (svg_diagram)</text>

<text x="170" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#b91c1c`">Truncated axis: 90 to 100</text>

<line x1="70" y1="90" x2="70" y2="300" stroke="`#333333`" stroke-width="2" />

<line x1="70" y1="300" x2="330" y2="300" stroke="`#333333`" stroke-width="2" />

<line x1="64" y1="100" x2="70" y2="100" stroke="`#333333`" stroke-width="1.5" />

<line x1="64" y1="200" x2="70" y2="200" stroke="`#333333`" stroke-width="1.5" />

<line x1="64" y1="300" x2="70" y2="300" stroke="`#333333`" stroke-width="1.5" />

<text x="58" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">100</text>

<text x="58" y="204" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">95</text>

<text x="58" y="304" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">90</text>

<rect x="110" y="200" width="60" height="100" fill="`#56B4E9`" />

<rect x="200" y="100" width="60" height="200" fill="`#D55E00`" />

<text x="140" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">A (95)</text>

<text x="230" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">B (100)</text>

<text x="520" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#15803d`">Zero-based axis: 0 to 100</text>

<line x1="400" y1="90" x2="400" y2="300" stroke="`#333333`" stroke-width="2" />

<line x1="400" y1="300" x2="650" y2="300" stroke="`#333333`" stroke-width="2" />

<line x1="394" y1="100" x2="400" y2="100" stroke="`#333333`" stroke-width="1.5" />

<line x1="394" y1="200" x2="400" y2="200" stroke="`#333333`" stroke-width="1.5" />

<line x1="394" y1="300" x2="400" y2="300" stroke="`#333333`" stroke-width="1.5" />

<text x="388" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">100</text>

<text x="388" y="204" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">50</text>

<text x="388" y="304" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">0</text>

<rect x="440" y="110" width="60" height="190" fill="`#56B4E9`" />

<rect x="530" y="100" width="60" height="200" fill="`#D55E00`" />

<text x="470" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">A (95)</text>

<text x="560" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">B (100)</text>

<text x="360" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Same data, 5.3% difference. Left panel makes bar B look twice as tall as bar A (lie factor about 19).</text>

</svg>

#### Logarithmic Scales

Use a log axis when values span orders of magnitude or when multiplicative (fold-change) differences are the point.

- Equal distances on a log axis represent equal **ratios**: values 2, 8, and 32 are equally spaced because each is 4 times the previous.
- Zero and negative values cannot be shown; handle them explicitly.
- Label ticks with actual values (1, 10, 100), not with exponents only, and state the base.
- Bars on a log axis have no meaningful baseline, so use points.

#### Other Axis Rules

| Rule | Explanation |
| --- | --- |
| **Label axes with quantity and units** | "Body mass (g)", "Concentration (µM)", "Time (h)" |
| **Avoid dual y-axes** | Axis scales are arbitrary, so the apparent correlation between the two series can be manufactured by rescaling; use two aligned panels instead |
| **Avoid broken axes for bars** | They hide magnitude; if unavoidable, mark the break clearly |
| **Use the same scale across comparable panels** | Readers compare by position |
| **Order categories meaningfully** | By value, biological sequence, dose, or time, not alphabetically unless alphabetical order is itself meaningful |
| **Avoid 3D and perspective** | Depth distorts lengths and areas |
| **Use tick marks and gridlines sparingly** | Light gridlines can help reading values; heavy ones compete with the data |

---

### Color

#### Three Kinds of Color Scales

| Scale | Data | Design | Example in biology |
| --- | --- | --- | --- |
| **Qualitative** | Nominal categories | Distinct hues with similar lightness | Genotypes, species, treatment groups |
| **Sequential** | Ordered values from low to high | One hue (or a perceptually ordered ramp) varying in lightness | Expression level, read depth, temperature |
| **Diverging** | Values with a meaningful midpoint | Two hues meeting at a neutral center | $\log_2$ fold change centered on 0, row z-scores centered on 0 |

#### Rules for Effective Color

| Rule | Reason |
| --- | --- |
| **Use perceptually uniform colormaps** (for example, viridis family, Crameri's scientific colour maps) | Equal data steps look like equal color steps and ordering remains clear in grayscale |
| **Avoid rainbow ("jet") colormaps** | Lightness is non-monotonic, producing artificial bands and false boundaries in smooth data |
| **Design for color vision deficiency** | Roughly 8% of men and 0.5% of women of Northern European ancestry have red–green deficiency (prevalence varies by population) |
| **Do not rely on color alone** | Add redundant cues: shape, line style, direct labels |
| **Limit categorical colors** | Beyond about 6–8 categories colors become hard to tell apart; use facets, direct labels, or grouping instead |
| **Keep color meaning consistent** | The same group should have the same color in every figure of a paper |
| **Check contrast** | Graphical objects should have sufficient contrast against the background (the WCAG 2.1 guideline for graphical objects is a 3:1 contrast ratio) |
| **Check grayscale and small-size legibility** | Many figures are printed in black and white or viewed small |
| **Center diverging scales on the true neutral value** | Otherwise the color suggests increase or decrease where there is none |

#### A Color-Vision-Safe Qualitative Palette

The Okabe–Ito palette (designed to be distinguishable under common forms of CVD):

| Name | Hex |
| --- | --- |
| Black | `#000000` |
| Orange | `#E69F00` |
| Sky blue | `#56B4E9` |
| Bluish green | `#009E73` |
| Yellow | `#F0E442` |
| Blue | `#0072B2` |
| Vermillion | `#D55E00` |
| Reddish purple | `#CC79A7` |

Avoid red–green pairs as the only distinction (for example, "up" in red and "down" in green). A blue–orange pair is a common safe alternative for diverging encodings.

---

### Representing Uncertainty

#### What Error Bars Can Mean

| Quantity | Describes | Depends on $n$? | Typical use |
| --- | --- | --- | --- |
| **SD** | Spread of individual observations | No (stabilizes) | Describing variability in the sample |
| **SEM** | Precision of the sample mean, $s/\sqrt{n}$ | Yes (shrinks) | Often used, but narrower than a CI and easily misread |
| **95% CI** | Range of plausible values for the population mean | Yes (shrinks) | Showing the estimate and its uncertainty |
| **Prediction interval** | Range for a new individual observation | Barely | Forecasting an individual value |
| **Range or IQR** | Observed spread | No | Descriptive |

**Always define the error bar in the figure legend**, and state $n$ (and what $n$ counts).

**Example**

Five measurements: 12, 15, 11, 14, 18.

| Quantity | Value |
| --- | --- |
| Mean | 14.0 |
| SD | 2.74 |
| SEM | $2.74/\sqrt5=1.22$ |
| 95% CI | $14.0\pm2.776\times1.22$, i.e. 10.6 to 17.4 |

**Output.** The SEM bar (±1.22) is much shorter than the SD bar (±2.74) and the CI half-width (3.40), so choosing SEM can make data look more precise than the individual observations are.

**Relationship between SEM bars and CIs.** For small $n$ the 95% CI half-width is considerably more than twice the SEM:

| $n$ | SEM bar covers (as a CI) | 95% CI half-width in SEM units ($t_{n-1,0.975}$) |
| --- | --- | --- |
| 3 | about 58% | 4.30 |
| 5 | about 63% | 2.78 |
| 10 | about 66% | 2.26 |
| 100 | about 68% | 1.98 |

#### Reading Overlap of Error Bars

Under a large-sample normal approximation, for **two independent groups with equal SEs** (not for paired data):

- $p\approx0.05$ corresponds to a **gap** between SEM bars of about 0.8 SEM.
- $p\approx0.01$ corresponds to a gap of about 1.6 SEM.
- For 95% CI bars, $p\approx0.05$ corresponds to an **overlap** of about 0.6 of one bar arm; CI bars that just touch correspond to $p\approx0.006$.

These are approximations for exploring figures (after Cumming and colleagues' guidance on error bars), and they do not replace the actual statistical test.

#### Practical Recommendations

- Prefer showing the raw data with the mean and a **CI** (or an estimation plot of the effect with its CI) over SEM-only bars.
- Show uncertainty on fitted curves as a **band** (confidence band for the mean, prediction band for new observations).
- For effect sizes across several comparisons or studies, use a **forest plot** (estimates with intervals on a common axis, a vertical reference line at no effect; log scale for ratios).
- For simulations and Bayesian models, show ensembles, posterior intervals, or posterior samples, and name the interval type (credible interval, highest-density interval).

---

### Annotation, Layout, and Typography

| Element | Guidance |
| --- | --- |
| **Title and caption** | The caption should let the figure stand alone: what is plotted, sample sizes, error-bar definition, statistical test, and key finding |
| **Direct labeling** | Label lines or groups directly instead of using a distant legend where practical |
| **Legends** | Place near data; order entries to match visual order |
| **Panel labels** | Use A, B, C consistently and refer to them in the text |
| **Significance annotation** | Report exact $p$-values or CIs where possible; state the test; avoid stacking many asterisks without definition |
| **Units** | On every axis or colorbar |
| **Scale bars** (microscopy, maps) | Required for images; legends should give the length |
| **Text size** | Readable at final printed size; typical journal guidance is about 6–8 pt minimum, so check the target journal |
| **Fonts** | A single sans-serif family; consistent across panels |
| **Alignment** | Align axes and panel edges so panels can be compared |
| **Figure width** | Design at the final size (commonly about 85 mm for a single column and 170–180 mm for double column, but this varies by journal) |
| **File format** | Vector (PDF, SVG, EPS) for line art; raster (TIFF, PNG) for photographs at the resolution the journal requires (commonly at least 300 dpi, higher for line art); check author instructions |
| **Dense plots** | Rasterize the thousands of points and keep axes and text as vectors, which keeps file sizes manageable |

---

### Visualization of Biological Data Types

#### Genomics and Transcriptomics

| Graphic | Axes and encoding | Key practices |
| --- | --- | --- |
| **Volcano plot** | $x=\log_2$ fold change; $y=-\log_{10}$ (adjusted) $p$-value | Mark thresholds and state them; use adjusted $p$-values when many genes are tested |
| **MA plot** | $x=$ mean expression (log scale); $y=\log_2$ fold change | Reveals intensity-dependent bias; center on 0 |
| **Heatmap** | Rows = genes, columns = samples, color = scaled expression | Scale rows (z-score) when comparing patterns; state clustering method and distance; include a colorbar with units; annotate sample groups |
| **PCA / ordination plot** | Axes = leading components | Label axes with percent variance explained; color by group and by batch to check for batch effects |
| **Manhattan plot** | $x=$ genomic position; $y=-\log_{10}p$ | Mark genome-wide significance (commonly $5\times10^{-8}$ for common variants in genome-wide association studies); alternate chromosome colors |
| **Genome browser tracks** | Position along a sequence with stacked tracks | Align tracks to the same coordinates; label features and strand |
| **Phylogenetic tree** | Branching diagram | State what branch lengths represent; label support values; root explicitly or state it is unrooted |

**Useful transformations**

- Fold change on a log scale: a $\log_2$ fold change of $+2$ means a 4-fold increase and $-1$ means a halving.
- $-\log_{10}$ of a $p$-value: $p=0.05$ gives 1.30, $p=0.001$ gives 3, and $p=5\times10^{-8}$ gives 7.30.
- Row z-score: $z=(x-\bar{x})/s$ computed across samples for each gene, so each row is centered at 0 with unit spread.
- Percent variance explained by component $i$ in PCA: $\lambda_i/\sum_j\lambda_j$.

**Heatmap color-limit caution.** Clip color limits symmetrically (for example, $-2$ to $+2$ for z-scores) so that a few extreme values do not wash out the rest, and say that clipping was applied.

**Dimension-reduction embeddings (t-SNE, UMAP).** Distances between clusters and the sizes of clusters in these embeddings are not directly interpretable as true distances or sample sizes, and results depend on parameters and random initialization. Treat them as exploratory maps, report parameters and seeds, and support conclusions with analyses on the original data.

#### Ecology and Evolution

- **Species–area and abundance plots:** log–log axes for power-law relationships.
- **Rank–abundance (Whittaker) plots:** log abundance against species rank.
- **Maps:** include scale, projection or coordinate system, and a legend; avoid color scales that imply spurious precision.
- **Ordination (PCoA, NMDS):** label axes appropriately, report stress for NMDS.

#### Imaging and Gel Data

| Item | Practice |
| --- | --- |
| **Brightness/contrast** | Apply to the entire image equally; apply the same settings to images being compared; disclose significant adjustments |
| **Cropping and splicing** | Mark splices clearly (for example, a visible dividing line); keep unmodified originals |
| **Scale bars and calibration** | Always include |
| **Representative images** | State how they were selected and show quantification across all samples |
| **Pseudocolor** | Choose perceptually sensible maps; state the mapped quantity and range; for multichannel fluorescence, provide color-vision-safe options (for example, magenta/green) and grayscale single channels |

#### Statistical Graphics for Diagnostic Evidence

- **ROC curve:** sensitivity against $1-$ specificity with the diagonal for chance; report area under the curve with a CI.
- **Forest plot:** pooled effect estimates with study-level intervals on a common axis.
- **Residual plots and QQ plots:** assumption checks to include in supplementary material when assumptions matter.

---

### Integrity, Accessibility, and Reproducibility

#### Ethical Principles for Figures

| Principle | Meaning |
| --- | --- |
| **Do not distort** | Maintain baselines, avoid selective axis ranges that exaggerate effects, avoid inappropriate smoothing |
| **Do not hide** | Show the data (or its distribution), the sample size, and exclusions |
| **Do not cherry-pick** | Representative images and example traces must be genuinely representative |
| **Do not alter images** beyond what is disclosed | Raw files kept; adjustments applied to the whole image |
| **Disclose processing** | Normalization, filtering, imputation, clustering parameters |
| **Respect privacy** | Avoid identifiable individuals in images and small-cell data |

#### Accessibility

- Color-vision-safe palettes, redundant encodings, adequate contrast, and legible font sizes.
- Alternative text for online figures and descriptive captions that convey the finding.
- Avoid conveying meaning only through animation or hover interaction.

#### Reproducible Figure Pipeline

```mermaid
flowchart LR
    A["Define message and audience"] --> B["Identify variable types and units of replication"]
    B --> C["Choose marks and channels"]
    C --> D["Draft from code with raw data visible"]
    D --> E{"Tests: grayscale, color-vision simulation, final size, honest baseline"}
    E -->|"Fail"| C
    E -->|"Pass"| F["Annotate: units, n, error-bar definition, direct labels"]
    F --> G["Export vector or high-resolution file and archive code and data"]
```

| Practice | Reason |
| --- | --- |
| **Generate figures from scripts**, not by manual editing | Allows exact regeneration when data change |
| **Version-control code and record software versions** | Plot defaults can change between versions |
| **Set random seeds** for jitter, subsampling, and embeddings | Reproducible layouts |
| **Separate data processing from plotting** | Easier checking |
| **Keep final cosmetic edits minimal and documented** | Manual editing risks changing data representation |
| **Deposit the plotted data** (source data files) | Lets readers check the figure |

---

### Implementation Examples

Software defaults and function names vary between versions, so check the documentation of the version in use.

#### The Grammar of Graphics

A plot is built from components: **data**, **aesthetic mappings** (variable → channel), **geometric objects** (points, lines, bars), **statistical transformations** (binning, smoothing, summaries), **scales** (how data map to axis positions and colors), **coordinate system**, **facets**, and a **theme**. Libraries such as ggplot2 (R) and plotnine or seaborn objects (Python) expose this structure; matplotlib offers lower-level control.

#### R (ggplot2): Raw Points with Mean and 95% CI

```r
library(ggplot2)   # mean_cl_normal() additionally requires the Hmisc package

dat <- data.frame(
  group = rep(c("Control", "Treated"), each = 8),
  value = c(4.1, 5.0, 4.6, 5.3, 4.4, 4.9, 5.6, 4.2,
            6.0, 7.1, 5.8, 6.5, 7.4, 6.2, 5.5, 6.9)
)

ggplot(dat, aes(x = group, y = value, colour = group)) +
  geom_point(position = position_jitter(width = 0.12, height = 0, seed = 1),
             size = 2, alpha = 0.8) +
  stat_summary(fun.data = mean_cl_normal, geom = "errorbar", width = 0.1,
               colour = "black", position = position_nudge(x = 0.28)) +
  stat_summary(fun = mean, geom = "point", colour = "black",
               position = position_nudge(x = 0.28)) +
  scale_colour_manual(values = c(Control = "#0072B2", Treated = "#D55E00")) +
  labs(x = NULL, y = "Expression (relative units)") +
  theme_classic(base_size = 9) +
  theme(legend.position = "none")

ggsave("figure1.pdf", width = 85, height = 80, units = "mm")
```

#### Python (matplotlib): The Same Figure

```python
import numpy as np
import matplotlib
matplotlib.use("Agg")           # non-interactive backend for scripts
import matplotlib.pyplot as plt
from scipy import stats

groups = {
    "Control": np.array([4.1, 5.0, 4.6, 5.3, 4.4, 4.9, 5.6, 4.2]),
    "Treated": np.array([6.0, 7.1, 5.8, 6.5, 7.4, 6.2, 5.5, 6.9]),
}
colors = {"Control": "#0072B2", "Treated": "#D55E00"}   # Okabe-Ito blue, vermillion

rng = np.random.default_rng(42)  # seed so the jitter is reproducible
fig, ax = plt.subplots(figsize=(3.2, 3.0), dpi=300)

for i, (name, v) in enumerate(groups.items()):
    jitter = rng.uniform(-0.12, 0.12, len(v))
    ax.scatter(np.full(len(v), i) + jitter, v, s=18,
               color=colors[name], alpha=0.8, zorder=2)
    mean = v.mean()
    half = stats.sem(v) * stats.t.ppf(0.975, len(v) - 1)   # 95% CI half-width
    ax.errorbar(i + 0.28, mean, yerr=half, fmt="o",
                color="black", capsize=3, zorder=3)

ax.set_xticks([0, 1])
ax.set_xticklabels(groups.keys())
ax.set_ylabel("Expression (relative units)")
ax.spines[["top", "right"]].set_visible(False)
fig.tight_layout()
fig.savefig("figure1.pdf")
```

**Output (computed from the fixed data above)**

| Group | Mean | SD | 95% CI |
| --- | --- | --- | --- |
| Control | 4.76 | 0.53 | 4.32 to 5.21 |
| Treated | 6.43 | 0.67 | 5.87 to 6.98 |

A Welch two-sample $t$ test on these data gives $t\approx5.51$ with about 13.3 degrees of freedom and $p\approx9\times10^{-5}$. The legend would state: "Points are individual animals ($n=8$ per group); black symbols show the mean with 95% CI."

#### Python: Volcano Plot Skeleton

```python
import numpy as np
import matplotlib.pyplot as plt

# lfc: log2 fold changes; padj: adjusted p-values (1-D numpy arrays of equal length)
y = -np.log10(padj)
sig = (np.abs(lfc) >= 1) & (padj < 0.05)
up, down = sig & (lfc > 0), sig & (lfc < 0)

fig, ax = plt.subplots(figsize=(3.5, 3.2))
ax.scatter(lfc[~sig], y[~sig], s=4, color="#999999", alpha=0.5, rasterized=True)
ax.scatter(lfc[up],   y[up],   s=6, color="#D55E00", rasterized=True)
ax.scatter(lfc[down], y[down], s=6, color="#0072B2", rasterized=True)
ax.axhline(-np.log10(0.05), ls="--", lw=0.6, color="black")
ax.axvline(-1, ls="--", lw=0.6, color="black")
ax.axvline(1,  ls="--", lw=0.6, color="black")
ax.set_xlabel("log2 fold change")
ax.set_ylabel("-log10 adjusted p-value")
fig.tight_layout()
fig.savefig("volcano.pdf")
```

---

### Worked Examples

#### Worked Example 1: Critique and Redesign of a Poor Figure

**Original figure (hypothetical):** a 3D exploded pie chart of "percent of reads by bacterial phylum" for 12 phyla, drawn in a rainbow palette, with a legend at the bottom and no sample size.

| Problem | Principle violated | Redesign |
| --- | --- | --- |
| 3D perspective | Distorts angle and area | Use 2D |
| 12 slices | Angle judgments are inaccurate and tiny slices are unreadable | Horizontal bars sorted by abundance |
| Rainbow colors | No ordering; poor for CVD; too many hues | One neutral color for all bars, with a single accent color for the phylum the text discusses |
| Distant legend | Forces lookup | Direct labels on the bar ends |
| Percent only | Unknown $n$ and variability | Show individual samples as points on each bar (or a dot plot), state number of samples and how percentages were computed |
| No title or caption | Cannot stand alone | Caption states what, how many samples, and the main finding |

**Conclusion.** A sorted dot or bar plot encodes the value by position along a common scale, the most accurate channel, and allows readers to compare phyla precisely.

#### Worked Example 2: Choosing the Encoding for Four Common Biology Questions

| Question | Data | Chosen display | Justification |
| --- | --- | --- | --- |
| Does a drug lower blood glucose in 10 mice versus 10 controls? | 1 categorical + 1 continuous, $n=10$ per group | Dot plot of raw points with mean and 95% CI (optionally an effect-size panel) | Small $n$: show every animal; the interval conveys uncertainty |
| Which of 15,000 genes change after treatment? | Fold change and $p$-value per gene | Volcano plot with thresholds, plus a heatmap of the top hits with clustered samples | Volcano summarizes the whole screen; heatmap shows patterns across samples |
| How does allele frequency vary with latitude across 40 populations? | 2 continuous | Scatter plot with a fit and confidence band, point size optionally for sample size | Position encodes both variables; band shows uncertainty |
| How does survival differ between two genotypes with censored data? | Time to event | Kaplan–Meier curves with censor marks, bands, and number-at-risk table | Standard display for censored time-to-event data |

#### Worked Example 3: Reading an Error-Bar Figure Critically

A figure shows two bars, means 6.4 and 4.8, with error bars of ±0.19 and ±0.24, labeled only "mean ± error".

1. Ask what the error bar is. It might be SEM; with $n=8$, the SD would then be about $0.19\times\sqrt8\approx0.54$ and the 95% CI half-width about $2.365\times0.19\approx0.45$.
2. Check what $n$ counts (animals or measurements).
3. Check whether the groups are independent or paired.
4. With SEM bars, the gap between bars is $(6.4-0.19)-(4.8+0.24)=6.21-5.04=1.17$, which is more than about 1.6 SEM wide in this unequal-SE case and indicates a clear difference by the rule of thumb (the actual test should still be reported).

**Output.** The figure is uninterpretable until the error bar and $n$ are defined. Redesigning with raw points and a labeled 95% CI would resolve this.

---

### Common Pitfalls and Misconceptions

| Misconception or error | Correction |
| --- | --- |
| "Mean ± SEM bars are the standard, so they are fine." | They hide the data and the distribution; show points and use a CI or SD, and always define the bar |
| "Bar charts are fine for any summary." | Bars encode length from zero; use them for counts or true-zero quantities, not for hiding the data of small samples |
| "Truncating a bar axis makes differences easier to see." | It distorts the proportions; use a dot plot if the range needs to be zoomed |
| "Pie charts are good for comparing proportions." | Angles are hard to compare; use sorted bars unless there are 2–3 simple fractions |
| "More colors make a plot more informative." | Too many hues are hard to decode; use facets and direct labels |
| "Rainbow colormaps show more detail." | They introduce artificial bands and are not perceptually ordered |
| "Red and green are intuitive for up and down." | Many readers cannot distinguish them; use blue–orange or add redundant cues |
| "The correlation coefficient describes the relationship." | Different structures give the same $r$; look at the scatter plot |
| "Jitter changes the data." | Jitter changes only the displayed position to reduce overlap; state that it was used |
| "A 3D chart looks more impressive." | Perspective distorts the values being compared |
| "A smooth line fits all data." | Smoothing can create trends; show the data points |
| "A dual-axis plot shows two related trends." | Axis scaling is arbitrary and can manufacture apparent relationships |
| "UMAP/t-SNE cluster distances are real distances." | Inter-cluster distances and cluster sizes are not reliably interpretable |
| "Significance stars alone report the result." | Report effect size, CI, and exact $p$ where possible |
| "A representative image is any good-looking image." | Selection criteria must be stated and quantification shown |
| "Log axis can include zero." | Zero cannot be placed on a log axis; handle it separately |
| "Error bars that overlap prove no difference." | Overlap rules depend on the error type, $n$, and design; use the actual test and report the effect |
| "Stacked bars are good for comparing every segment." | Only the bottom segment shares a baseline |

---

### Quality Checklist

**Before drawing:**

- [ ] The message (one sentence) and audience are defined
- [ ] Variable types and the experimental unit are identified
- [ ] The chart type follows the purpose (compare, distribute, relate, change, compose, many variables)
- [ ] The most important variable is encoded by position

**While drawing:**

- [ ] Raw data are visible where sample sizes allow
- [ ] Bars start at zero; log axes are labeled and exclude zero
- [ ] Axes are labeled with quantity and units; scales are shared across comparable panels
- [ ] Categories are ordered meaningfully
- [ ] Color scale type matches data type (qualitative, sequential, diverging)
- [ ] Palette is CVD-safe, legible in grayscale, and has redundant cues
- [ ] No 3D effects, dual axes, or decoration that carries no information

**Before publishing:**

- [ ] Legend or caption defines error bars, $n$, replicate type, and tests
- [ ] The figure is legible at final size, with consistent fonts and panel labels
- [ ] Image adjustments are uniform, disclosed, and originals are retained
- [ ] The figure is generated from code with seeds, versions, and data archived
- [ ] The figure was tested by someone unfamiliar with the data (can they state the finding?)
- [ ] Exported in an appropriate vector or high-resolution format

---

### Checkpoint B: Verify Understanding

1. Rank these encodings from most to least accurate for reading quantities: area, position on a common scale, angle, color saturation.
2. A bar chart shows means of 95 and 100 on a y-axis that runs from 90 to 100. Calculate the lie factor and say how to fix the figure.
3. Five measurements: 12, 15, 11, 14, 18. Compute the mean, SD, SEM, and 95% CI (use $t_{4,0.975}=2.776$).
4. Why should bubble area, not bubble radius, be proportional to the plotted value?
5. A researcher plots 30 cells from each of 3 treated and 3 control mice as 30 points per group and reports $n=30$. What is wrong, and how could the figure be improved?
6. Which type of color scale is appropriate for $\log_2$ fold change centered on zero, and why?
7. Why can two datasets with the same mean, SD, and correlation need very different interpretations?
8. A Bland–Altman plot has mean difference 0.3 and SD of differences 1.1. Compute the limits of agreement.

**Answers**

1. Position on a common scale, angle, area, color saturation (angle and area are close; the commonly cited ordering places angle above area).
2. True difference $\approx5.26\%$; the plot shows 100% (bars of 5 and 10 units), so lie factor $\approx19$. Start the bars at zero, or switch to a dot plot if zooming in is needed.
3. Mean $=14.0$; SD $=2.74$; SEM $=2.74/\sqrt5=1.22$; 95% CI $=14.0\pm2.776\times1.22=14.0\pm3.40$, i.e. 10.6 to 17.4.
4. Readers perceive size mainly as area, so area should scale linearly with value ($r\propto\sqrt v$). Scaling the radius linearly makes area grow with $v^2$, exaggerating differences.
5. The experimental unit is the mouse ($n=3$ per group); cells from the same mouse are not independent (pseudoreplication). Show the individual cells in a lighter style, show each mouse's mean prominently (for example, one color per mouse), and base error bars and tests on the mice.
6. A **diverging** scale with a neutral midpoint at 0, because positive and negative values are different in kind and 0 is the meaningful reference.
7. Summaries ignore structure (outliers, curvature, leverage points, clusters, bimodality), as shown by Anscombe's quartet, so different underlying patterns can produce the same summaries.
8. $0.3\pm1.96\times1.1=0.3\pm2.16$, giving limits from $-1.86$ to $2.46$.

---

**Key Points**

- Plot the data. Summaries (means, SDs, correlations) can hide outliers, nonlinearity, and distribution shape.
- Encode the most important variable by **position on a common scale**; use area, angle, and color saturation only for secondary or coarse information.
- Bars encode length from a **zero baseline**; use them for counts and true-zero quantities, and use dot plots with raw points and intervals for small continuous samples.
- Define every error bar and report $n$; prefer confidence intervals or raw data to SEM-only summaries, and plot the **experimental unit** correctly.
- Use perceptually uniform, color-vision-safe palettes with redundant cues; avoid rainbow maps, red–green-only distinctions, 3D effects, and dual axes.
- Match scale types to data: log scales for ratios and wide ranges, diverging colors for centered quantities, sequential colors for ordered magnitudes.
- Biology-specific graphics (volcano, MA, heatmap, Manhattan, Kaplan–Meier, Bland–Altman, forest plots) have conventions that should be followed and explained.
- Figures are scientific claims: uniform image adjustment, disclosed processing, and script-based reproducibility are part of good visualization practice.

**Conclusion**

Good data visualization is a sequence of decisions: which variables matter, which visual channels can carry them accurately, which baselines and scales keep proportions honest, which colors are readable by everyone, and which annotations let the figure stand on its own. By showing the underlying data, defining uncertainty, respecting the experimental unit, and generating figures reproducibly from code, a researcher turns a graphic from decoration into evidence that readers can inspect and trust.

**Related Topics**

- Exploratory data analysis and diagnostic plots for statistical models
- Confidence intervals, effect sizes, and estimation statistics
- Experimental design, replication, and pseudoreplication
- Color science, color-vision deficiency, and accessible design
- Grammar of graphics and plotting libraries (ggplot2, matplotlib, seaborn, plotnine)
- Visualization of high-dimensional data: PCA, clustering, t-SNE, and UMAP
- Genomic data visualization: genome browsers, circos plots, and Manhattan plots
- Survival analysis and Kaplan–Meier curves
- Scientific image analysis, microscopy figure preparation, and image integrity
- Reproducible research: scripts, notebooks, and version control
- Interactive and web-based visualization (when interactivity helps and when it hides information)