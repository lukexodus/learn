## Correlation Analysis Across Sensors

### Overview

Correlation analysis across sensors quantifies the statistical relationship between pairs (or groups) of sensor channels to identify redundancy, coupling, and degradation-driven structural shifts in how sensors relate to one another. It formalizes what Visualizing Multivariate Time Series exposes qualitatively via correlation heatmaps, providing the numerical methods, significance testing, and interpretation framework needed to turn visual observations into quantitative, reproducible analysis that can feed directly into Feature Engineering for Multivariate Sensor Data.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Multivariate Sensor Data] --> B[Correlation Analysis Across Sensors]
    B --> C[Redundancy Identification]
    B --> D[Coupling / Structural Relationship Insights]
    B --> E[Degradation-Driven Correlation Shift Detection]
    C --> F[Automated Feature Selection Methods]
    D --> G[Cross-Sensor Feature Extraction]
    E --> H[Health Indicator Construction]
```

### Taxonomy of Correlation Methods

```mermaid
flowchart TD
    C[Correlation Analysis Methods] --> L[Linear Correlation]
    C --> NL[Nonlinear / Rank-Based]
    C --> F[Frequency-Domain Correlation]
    C --> T[Time-Lagged / Dynamic Correlation]
    C --> P[Partial / Conditional Correlation]
    L --> L1["Pearson Correlation Coefficient"]
    NL --> N1["Spearman Rank Correlation"]
    NL --> N2["Kendall's Tau"]
    NL --> N3["Mutual Information"]
    NL --> N4["Distance Correlation"]
    F --> F1["Magnitude-Squared Coherence"]
    F --> F2["Cross Power Spectral Density"]
    T --> T1["Cross-Correlation Function (lag)"]
    T --> T2["Rolling-Window Correlation"]
    P --> P1["Partial Correlation"]
```

### Pearson Correlation Coefficient

The standard linear correlation measure between two channels $x$ and $y$ sampled over $N$ points in a window:

$$r_{xy} = \frac{\sum_{i=1}^{N}(x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum_{i=1}^{N}(x_i-\bar{x})^2}\sqrt{\sum_{i=1}^{N}(y_i-\bar{y})^2}}$$

$r_{xy} \in [-1, 1]$, with magnitude indicating linear association strength and sign indicating direction. Statistical significance is typically assessed via a t-test on the correlation coefficient:

$$t = r_{xy}\sqrt{\frac{N-2}{1-r_{xy}^2}}$$

compared against a t-distribution with $N-2$ degrees of freedom. Pearson correlation assumes approximately linear relationships and is sensitive to outliers, which is a practical concern for vibration data containing occasional impulsive transients unrelated to gradual degradation.

### Rank-Based (Nonlinear-Robust) Correlation

#### Spearman Rank Correlation

Computes Pearson correlation on the *rank-transformed* values rather than raw values, making it robust to monotonic nonlinear relationships and less sensitive to outliers:

$$\rho_s = 1 - \frac{6\sum_i d_i^2}{N(N^2-1)}$$

where $d_i$ is the difference between the ranks of corresponding $x_i$ and $y_i$. Spearman is preferred over Pearson when a sensor pair's relationship is expected to be monotonic but not linear (e.g., a temperature-vibration relationship that saturates at high values).

#### Kendall's Tau

Measures the proportion of concordant vs. discordant pairs among all $\binom{N}{2}$ pairwise comparisons:

$$\tau = \frac{(\text{concordant pairs}) - (\text{discordant pairs})}{\binom{N}{2}}$$

Generally more robust to small sample sizes and ties than Spearman, though computationally more expensive ($O(N^2)$ naively, $O(N \log N)$ with efficient implementations) — a practical consideration when correlation must be recomputed per window across a long run-to-failure dataset.

#### Mutual Information and Distance Correlation

Mutual information $I(X;Y)$ (introduced under Automated Feature Selection Methods) and distance correlation both capture arbitrary (not necessarily monotonic) statistical dependence, including relationships where correlation coefficients would report near-zero despite genuine dependence (e.g., a U-shaped relationship). Distance correlation has the additional property that it equals zero if and only if the two variables are statistically independent, which Pearson correlation does not guarantee even for zero linear correlation:

$$\text{dCor}(X,Y) = \frac{\text{dCov}(X,Y)}{\sqrt{\text{dVar}(X)\,\text{dVar}(Y)}}$$

### Frequency-Domain Correlation: Coherence

Time-domain correlation coefficients collapse a signal's full frequency content into a single number, which can mask frequency-band-specific coupling. Magnitude-squared coherence (introduced under Feature Engineering for Multivariate Sensor Data) resolves correlation as a function of frequency:

$$C_{xy}(f) = \frac{|P_{xy}(f)|^2}{P_{xx}(f)\,P_{yy}(f)} \in [0,1]$$

A pair of channels might show weak overall time-domain correlation while exhibiting strong coherence specifically at a shaft's rotational frequency and harmonics — information a single Pearson coefficient discards entirely.

### Time-Lagged and Rolling Correlation

#### Cross-Correlation Function

Extends Pearson correlation across a range of time lags $\tau$ to detect delayed relationships:

$$R_{xy}(\tau) = \sum_i x_i \, y_{i+\tau}$$

The lag $\tau^*$ maximizing $|R_{xy}(\tau)|$ identifies propagation delay between two measurement points (e.g., vibration transmission time between two accelerometer locations on a shaft), previously introduced as a cross-sensor feature category.

#### Rolling-Window Correlation

Rather than a single correlation value over the entire dataset, correlation is recomputed over a sliding window across the asset's operational history, producing a *correlation trend over time* rather than a static value:

$$r_{xy}(t) = \text{Pearson}\big(x_{[t-w,t]}, y_{[t-w,t]}\big)$$

Plotting $r_{xy}(t)$ across the full lifecycle is the quantitative counterpart to comparing correlation heatmaps at different lifecycle stages, and a statistically significant trend in $r_{xy}(t)$ itself qualifies as a candidate feature for Health Indicator Construction, subject to the same monotonicity/trendability evaluation applied to any other feature.

### Partial Correlation

When two sensors both correlate with a third confounding variable (commonly an operating condition such as load, speed, or ambient temperature), their raw pairwise correlation may reflect this shared dependency rather than a direct relationship. Partial correlation controls for the confounding variable $z$:

$$r_{xy \cdot z} = \frac{r_{xy} - r_{xz}\,r_{yz}}{\sqrt{(1-r_{xz}^2)(1-r_{yz}^2)}}$$

This directly addresses the operating-condition confounding risk flagged under both Feature Engineering for Multivariate Sensor Data and Health Indicator Construction: a raw correlation shift between two vibration channels might be entirely explained by a load change rather than degradation, and partial correlation (controlling for a measured load signal) isolates the degradation-attributable component.

```mermaid
flowchart TD
    A["Observed correlation r_xy"] --> B{Confounding variable z available?}
    B -->|No| C["Report raw r_xy with caveat"]
    B -->|Yes| D["Compute partial correlation r_xy.z"]
    D --> E{"r_xy.z substantially smaller than r_xy?"}
    E -->|Yes| F["Correlation largely explained by z (e.g. operating condition)"]
    E -->|No| G["Correlation likely reflects direct sensor coupling"]
```

### Worked Example: Detecting a Degradation-Driven Correlation Shift

**Example**

Two vibration accelerometers are mounted on opposite ends of a rotating shaft in a run-to-failure dataset, alongside a load sensor.

1. Compute rolling-window Pearson correlation $r_{xy}(t)$ between the two accelerometers across the full operational history using a fixed window width (e.g., 500 cycles).
2. Independently, compute rolling correlation between each accelerometer and the load signal, $r_{xz}(t)$ and $r_{yz}(t)$.
3. Compute rolling partial correlation $r_{xy \cdot z}(t)$, controlling for load at each window.
4. Compare trends: if $r_{xy}(t)$ shows a clear late-life decline but $r_{xy \cdot z}(t)$ remains flat, the apparent decorrelation is attributable to load variation rather than mechanical degradation; if $r_{xy \cdot z}(t)$ also declines, the decorrelation reflects a genuine change in mechanical coupling between the two measurement points (e.g., developing shaft misalignment or bearing looseness).

**Output**

A quantitatively validated correlation-shift feature (either raw or load-adjusted), with an explicit determination of whether it is degradation-attributable, ready for inclusion as a candidate feature in Automated Feature Selection Methods or direct use as a Health Indicator component.

### Multi-Sensor Correlation Matrices and Redundancy Screening

For fleets or systems with many channels, the full pairwise correlation matrix $R \in \mathbb{R}^{n \times n}$ is computed once per representative lifecycle segment (e.g., healthy baseline) and used specifically for **redundancy screening**: channel pairs with $|r_{jk}|$ above a high threshold (commonly 0.9–0.95) are flagged as redundant, and one of each pair can be dropped prior to feature extraction to reduce the combinatorial growth in cross-sensor features noted under Feature Engineering for Multivariate Sensor Data — this is the same mRMR-style redundancy filtering introduced under Automated Feature Selection Methods, applied here at the raw-sensor level rather than the extracted-feature level.

### Comparative Guidance

| Method | Captures | Robust to Outliers | Robust to Nonlinearity | Frequency-Resolved | Typical CM Use |
| --- | --- | --- | --- | --- | --- |
| Pearson | Linear association | No | No | No | Fast baseline redundancy/coupling check |
| Spearman | Monotonic association | Yes | Partial (monotonic only) | No | Saturating sensor relationships |
| Kendall's Tau | Monotonic association | Yes | Partial | No | Small samples, robust ranking |
| Mutual Information / Distance Correlation | Arbitrary dependence | Varies | Yes | No | Detecting non-monotonic coupling |
| Coherence | Frequency-band linear association | No | No | Yes | Rotational-frequency-specific coupling |
| Rolling correlation | Trend over lifecycle | Depends on base metric | Depends on base metric | No | Degradation-driven correlation shift detection |
| Partial correlation | Direct relationship, confounder-controlled | No | No | No | Isolating degradation from operating-condition effects |

### Common Pitfalls

- **Interpreting a strong Pearson correlation as causal coupling**: correlation between two sensors may arise purely from a shared external driver (load, ambient temperature) rather than direct mechanical or physical interaction between the measurement points; partial correlation or explicit operating-condition stratification is required to distinguish these.
- **Using a single global correlation value across a full run-to-failure dataset**: this averages over healthy and degraded regimes, potentially masking a correlation shift that only emerges late in life; rolling-window correlation is necessary to detect such time-localized structural changes.
- **Applying Pearson correlation to relationships that are nonlinear or non-monotonic**: reporting a near-zero Pearson coefficient can incorrectly suggest independence when a genuine (non-monotonic or nonlinear) dependency exists; mutual information or distance correlation should be used as a complementary check when this is suspected.
- **Ignoring multiple-comparison effects when screening many sensor pairs**: computing pairwise correlation across a large number of channels increases the chance of spurious significant correlations by chance alone; a multiple-comparison correction (e.g., Bonferroni or false discovery rate control) should be applied when statistically testing many pairs simultaneously. [Inference: the appropriate correction method and significance threshold depend on the specific number of comparisons and the acceptable false-positive tolerance for the given application.]

**Related Topics**

- Feature Engineering for Multivariate Sensor Data
- Visualizing Multivariate Time Series
- Health Indicator Construction
- Automated Feature Selection Methods
- Anomaly and Change-Point Detection in Time Series
- Operating-Condition Normalization for Multi-Regime Assets