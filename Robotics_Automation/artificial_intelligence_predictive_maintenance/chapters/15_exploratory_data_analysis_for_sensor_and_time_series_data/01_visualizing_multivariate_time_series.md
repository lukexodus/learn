## Visualizing Multivariate Time Series


### Overview

Visualizing multivariate time series is the exploratory step of inspecting multiple simultaneously recorded sensor channels to identify trends, correlations, anomalies, and regime changes before formal feature engineering or modeling begins. In predictive maintenance, this typically means visually inspecting raw or lightly processed vibration, temperature, pressure, current, and process-variable streams across an asset's operational history — spanning healthy operation, degradation onset, and (in run-to-failure datasets) eventual failure — to form hypotheses that guide subsequent Feature Engineering for Multivariate Sensor Data and Health Indicator Construction.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Raw Multi-Sensor Time Series] --> B[Visualizing Multivariate Time Series]
    B --> C[Hypothesis Formation: trends, correlations, regimes]
    C --> D[Feature Engineering for Multivariate Sensor Data]
    C --> E[Health Indicator Construction]
    C --> F[Anomaly / Change-Point Detection]
```

### Taxonomy of Visualization Techniques

```mermaid
flowchart TD
    V[Multivariate Time Series Visualization] --> V1["Stacked / Small-Multiple Line Plots"]
    V --> V2["Overlaid Normalized Line Plots"]
    V --> V3["Correlation Heatmaps"]
    V --> V4["Pairwise Scatter Matrices"]
    V --> V5["Dimensionality-Reduced Trajectory Plots"]
    V --> V6["Spectrograms / Time-Frequency Heatmaps"]
    V --> V7["Parallel Coordinates"]
    V --> V8["Recurrence Plots"]
```

### Stacked and Small-Multiple Line Plots

The most fundamental technique: each sensor channel is plotted on its own axis, stacked vertically and sharing a common time axis, so that temporal alignment between events across channels is directly visible (e.g., a temperature rise coinciding with a vibration RMS increase).

```mermaid
flowchart TD
    subgraph Stacked Plot Layout
    A["Channel 1: Vibration (accel, mm/s²)"]
    B["Channel 2: Temperature (°C)"]
    C["Channel 3: RPM (tachometer)"]
    D["Channel 4: Current (A)"]
    end
    A --- B --- C --- D
```

**Key Points**

- Shared, linked x-axes across subplots are essential — panning or zooming one channel should correspondingly update all others to preserve temporal correspondence.
- Best suited for a small number of channels (roughly up to 6-8) before vertical space and visual scanning cost become impractical.
- Annotating known events (maintenance actions, load changes, fault injection points in test-rig data) as vertical reference lines across all subplots aids in correlating sensor response to known causes.

### Overlaid Normalized Line Plots

When channels share comparable physical meaning or the analyst wants to directly compare *relative* trends rather than absolute magnitudes (e.g., comparing vibration RMS trends across multiple bearings of different baseline magnitudes), each channel is normalized — commonly via z-score standardization or min-max scaling to $[0,1]$ using healthy-baseline statistics — and plotted on a single shared axis:

$$z_i = \frac{x_i - \mu_{\text{healthy}}}{\sigma_{\text{healthy}}}$$

This directly supports visual inspection of relative divergence: multiple channels drifting in the same normalized direction late in an asset's life is a visual precursor to formal Health Indicator Construction via feature fusion.

### Correlation Heatmaps

A correlation heatmap displays the pairwise Pearson correlation matrix among all channels (or extracted per-channel features) as a color-coded grid:

$$R_{jk} = \text{corr}(x_j, x_k), \quad R \in \mathbb{R}^{n \times n}$$

Computing this heatmap separately for different lifecycle segments (e.g., first 20% of operating life vs. last 20% before failure) and comparing them visually reveals whether inter-sensor correlation structure itself changes with degradation — directly motivating the cross-sensor correlation-based features introduced under Feature Engineering for Multivariate Sensor Data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 380">
\<style\>.lbl{font-family:sans-serif;font-size:11px;fill:#333;}.title{font-family:sans-serif;font-size:13px;fill:#111;font-weight:bold;}\</style\>
<text x="10" y="18" class="title">Correlation Heatmap: Healthy vs. Near-Failure (svg_diagram)</text>

<text x="30" y="45" class="lbl">Healthy-State</text>

<g transform="translate(20,55)">

<rect x="0" y="0" width="40" height="40" fill="`#2f6fab`" /><rect x="40" y="0" width="40" height="40" fill="`#a9c6de`" /><rect x="80" y="0" width="40" height="40" fill="`#dbe8f2`" /><rect x="120" y="0" width="40" height="40" fill="`#e8f0f7`" />

<rect x="0" y="40" width="40" height="40" fill="`#a9c6de`" /><rect x="40" y="40" width="40" height="40" fill="`#2f6fab`" /><rect x="80" y="40" width="40" height="40" fill="`#c3d9ea`" /><rect x="120" y="40" width="40" height="40" fill="`#dbe8f2`" />

<rect x="0" y="80" width="40" height="40" fill="`#dbe8f2`" /><rect x="40" y="80" width="40" height="40" fill="`#c3d9ea`" /><rect x="80" y="80" width="40" height="40" fill="`#2f6fab`" /><rect x="120" y="80" width="40" height="40" fill="`#a9c6de`" />

<rect x="0" y="120" width="40" height="40" fill="`#e8f0f7`" /><rect x="40" y="120" width="40" height="40" fill="`#dbe8f2`" /><rect x="80" y="120" width="40" height="40" fill="`#a9c6de`" /><rect x="120" y="120" width="40" height="40" fill="`#2f6fab`" />

</g>

<text x="230" y="45" class="lbl">Near-Failure</text>

<g transform="translate(220,55)">

<rect x="0" y="0" width="40" height="40" fill="`#2f6fab`" /><rect x="40" y="0" width="40" height="40" fill="`#e07b39`" /><rect x="80" y="0" width="40" height="40" fill="`#c0522f`" /><rect x="120" y="0" width="40" height="40" fill="`#dbe8f2`" />

<rect x="0" y="40" width="40" height="40" fill="`#e07b39`" /><rect x="40" y="40" width="40" height="40" fill="`#2f6fab`" /><rect x="80" y="40" width="40" height="40" fill="`#e8a06b`" /><rect x="120" y="40" width="40" height="40" fill="`#c3d9ea`" />

<rect x="0" y="80" width="40" height="40" fill="`#c0522f`" /><rect x="40" y="80" width="40" height="40" fill="`#e8a06b`" /><rect x="80" y="80" width="40" height="40" fill="`#2f6fab`" /><rect x="120" y="80" width="40" height="40" fill="`#a9c6de`" />

<rect x="0" y="120" width="40" height="40" fill="`#dbe8f2`" /><rect x="40" y="120" width="40" height="40" fill="`#c3d9ea`" /><rect x="80" y="120" width="40" height="40" fill="`#a9c6de`" /><rect x="120" y="120" width="40" height="40" fill="`#2f6fab`" />

</g>

<text x="20" y="220" class="lbl" fill="#333">Darker orange = correlation increased near failure</text>

<text x="20" y="238" class="lbl" fill="#333">(e.g. two vibration axes becoming coupled due to looseness)</text>

</svg>

### Pairwise Scatter Matrices

A scatter plot matrix (pair plot) places every pairwise channel combination as a small scatter subplot in a grid, with univariate distributions (histograms or KDEs) along the diagonal. Coloring points by lifecycle stage (e.g., a color gradient from healthy to failure, or discrete healthy/degraded/faulty labels when available) reveals nonlinear or condition-dependent relationships between sensors that a single correlation coefficient would obscure — directly complementing the correlation heatmap by exposing nonlinearity that a linear correlation metric misses.

### Dimensionality-Reduced Trajectory Plots

Projecting the multivariate feature vector at each time window onto 2 or 3 axes via PCA, and plotting the resulting trajectory with time-based coloring, visualizes the asset's degradation path through feature space directly — connecting the exploratory visualization stage to the formal Dimensionality Reduction Techniques covered as a modeling step. A trajectory that moves smoothly and consistently away from a tight healthy-state cluster toward a diffuse failure-state region visually validates that the underlying features are trendable before formal monotonicity/trendability scoring is computed.

```mermaid
flowchart LR
    A[High-Dim Feature Vector per Window] --> B[PCA Projection to 2D/3D]
    B --> C[Trajectory Plot, colored by time/cycle]
    C --> D[Visual check: does trajectory move away from healthy cluster?]
    D -->|Yes| E[Proceed to formal HI construction]
    D -->|No/ambiguous| F[Revisit feature extraction / selection]
```

### Spectrograms and Time-Frequency Heatmaps

For each channel individually (most commonly vibration or acoustic emission), a spectrogram displays a time-frequency heatmap — time on the x-axis, frequency on the y-axis, and color intensity representing spectral energy, computed via Short-Time Fourier Transform (STFT):

$$\text{STFT}(t, f) = \left| \sum_{n} x[n]\, w[n-t]\, e^{-j2\pi fn} \right|^2$$

Stacking spectrograms from multiple channels side-by-side (rather than as single time-domain traces) allows visual identification of frequency bands where new spectral content emerges concurrently across sensors as degradation progresses (e.g., a new sideband appearing simultaneously in two accelerometer spectrograms at a shaft's rotational frequency).

### Parallel Coordinates

Each channel (or extracted feature) is represented as a vertical axis, and each observation (time window) is drawn as a connected line across all axes. Coloring lines by lifecycle stage reveals whether healthy and degraded/faulty observations separate into visually distinct line "bands" across specific axes, offering a quick multivariate view of which channels best discriminate health state — informally previewing the outcome that Automated Feature Selection Methods would later formalize with quantitative criteria.

### Recurrence Plots

A recurrence plot visualizes the times at which a system's state (or a single channel's trajectory in reconstructed phase space) returns to a similar state, computed as a binary or continuous matrix:

$$R_{ij} = \Theta(\epsilon - \|\vec{x}_i - \vec{x}_j\|)$$

where $\Theta$ is the Heaviside step function and $\epsilon$ is a similarity threshold. Changes in recurrence plot texture (e.g., loss of diagonal-line structure indicating loss of periodicity) can visually flag the onset of nonlinear or chaotic dynamics associated with certain fault types (e.g., rubbing or looseness in rotating machinery), though this technique is more common in nonlinear dynamics research contexts than routine industrial condition-monitoring dashboards. [Inference: the practical adoption of recurrence plots in production condition-monitoring visualization tooling is comparatively limited relative to line plots and spectrograms, and their value should be assessed against the specific fault types of interest.]

### Comparative Guidance

| Technique | Best For | Channel Count | Reveals |
| --- | --- | --- | --- |
| Stacked line plots | Temporal event correlation across channels | Low (≤6-8) | Direct time-aligned trend inspection |
| Overlaid normalized plots | Relative trend comparison | Low-Medium | Joint drift direction across channels |
| Correlation heatmap | Structural relationship shifts | Medium-High | Whether inter-sensor coupling changes with degradation |
| Scatter matrix | Nonlinear pairwise relationships | Low-Medium | Relationships a correlation coefficient misses |
| PCA trajectory plot | Overall degradation path | Any (post-reduction) | Visual monotonicity/trendability before formal scoring |
| Spectrogram | Frequency-domain evolution | Per-channel | Emerging fault frequencies/sidebands over time |
| Parallel coordinates | Multivariate class separation | Medium | Which channels discriminate health state |
| Recurrence plot | Nonlinear dynamic regime changes | Single channel (phase-space) | Loss of periodicity / chaotic onset |

### Worked Example: Exploratory Workflow for a New Run-to-Failure Dataset

**Example**

Given a newly acquired multivariate run-to-failure dataset (vibration ×3 axes, temperature, RPM) with no prior domain documentation:

1. Plot all 5 channels as stacked, linked-axis line plots across the full operational history to visually identify the approximate onset of anomalous behavior and any abrupt regime changes (e.g., load steps).
2. Compute and visualize a correlation heatmap for an early-life window and a late-life window; note any channel pairs whose correlation shifts substantially.
3. Extract a basic per-window feature set (RMS, kurtosis per vibration axis; mean temperature; mean RPM) and generate a PCA trajectory plot colored by cycle number to visually assess whether a trendable degradation path is present.
4. If the trajectory shows a clear divergence from the healthy-state cluster, proceed to formal Health Indicator Construction; if the trajectory is ambiguous or non-monotonic, revisit feature extraction (e.g., add frequency-domain or time-frequency features) before proceeding.

**Output**

A documented set of exploratory visualizations and qualitative observations (which channels correlate with degradation, approximate onset timing, candidate discriminative channels) that directly scope the subsequent feature engineering and modeling effort, reducing wasted iteration on features unlikely to be informative.

### Common Pitfalls

- **Unlinked axes across stacked subplots**: interactively zooming one channel without corresponding synchronization across all others breaks the core value of the technique — temporal event correlation.
- **Plotting raw, unnormalized channels on a shared overlay axis**: channels with vastly different magnitudes (e.g., temperature in °C alongside vibration in mm/s²) will visually flatten the smaller-magnitude channel to an indistinguishable line; normalization is required before overlay.
- **Over-interpreting correlation heatmap shifts without accounting for operating-condition changes**: a correlation shift driven by a load or speed change unrelated to degradation can be visually indistinguishable from a fault-driven shift without cross-referencing operating condition logs — the same confounding risk noted under Feature Engineering for Multivariate Sensor Data.
- **Relying solely on visualization for go/no-go modeling decisions**: exploratory plots inform hypotheses and feature engineering direction, but should not replace the quantitative monotonicity/trendability/prognosability evaluation used to formally validate a Health Indicator before deployment.

**Related Topics**

- Feature Engineering for Multivariate Sensor Data
- Health Indicator Construction
- Dimensionality Reduction Techniques
- Anomaly and Change-Point Detection in Time Series
- Spectrogram and Time-Frequency Analysis Methods
- Run-to-Failure Dataset Construction and Censoring Handling