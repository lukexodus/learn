## NASA CMAPSS Turbofan Degradation Dataset

### Overview

The NASA Commercial Modular Aero-Propulsion System Simulation (C-MAPSS) dataset is the most widely used public benchmark in Remaining Useful Life (RUL) prediction and predictive maintenance research, providing simulated run-to-failure trajectories of turbofan jet engines. The dataset was produced by NASA's Prognostics Center of Excellence and simulates engine degradation using the C-MAPSS thermodynamic simulation tool, originally documented by Saxena, Goebel, Simon, and Eklund in "Damage Propagation Modeling for Aircraft Engine Run-to-Failure Simulation," presented at the 1st International Conference on Prognostics and Health Management (PHM08), Denver, October 2008. Because every engine trajectory runs to actual simulated failure with ground-truth RUL labels available, the dataset serves as the standard reference point for validating the full pipeline discussed throughout this chapter and the previous one — from Data Distribution Analysis for Sensor Streams and Change Point Detection through Health Indicator Construction and RUL modeling — against a common, reproducible baseline. [ieee-dataport](https://ieee-dataport.org/documents/nasa-turbofan-jet-engine-data-set)

### Role in the Pipeline

```mermaid
flowchart LR
    A[C-MAPSS Simulated Engine Fleet] --> B[Raw Multivariate Sensor Logs per Engine]
    B --> C[EDA: Distribution, Correlation, Trend Analysis]
    C --> D[Feature Engineering / Health Indicator Construction]
    D --> E[RUL Model Training on FD00x Train Split]
    E --> F[Evaluation on FD00x Test Split Against Provided RUL Labels]
    F --> G[Benchmark Comparison Against Published Literature]
```

### Dataset Structure

The dataset simulates aircraft turbofan engine degradation over time, capturing multidimensional sensor readings under various operational states and fault conditions, divided into four subsets — FD001, FD002, FD003, and FD004 — each presenting varying degrees of complexity. Raw data describe 26 features: the engine unit identifier, elapsed time in cycles, three operational settings, and 21 distinct sensor measurements contaminated with realistic sensor noise. [arxiv](https://arxiv.org/pdf/2608.26433)[arxiv](https://arxiv.org/pdf/2608.26433)

```mermaid
flowchart TD
    R["Each row = one operational cycle snapshot"] --> C1["Column 1: Unit/Engine ID"]
    R --> C2["Column 2: Time (cycle number)"]
    R --> C3["Columns 3-5: Operational Settings 1-3"]
    R --> C4["Columns 6-26: Sensor Measurements 1-21"]
```

The 21 sensors include measurements such as total temperature at fan inlet and total temperature at Low Pressure Compressor outlet, while the three operational settings correspond to flight altitude, Mach number, and throttle resolver angle. The sensor and operational-setting trajectories exhibit ascending, descending, or unchanged trends across an engine's operational life, depending on the specific channel. [arxiv](https://arxiv.org/pdf/2301.05031)[arxiv](https://arxiv.org/pdf/2202.10916)

### The Four Subsets (FD001–FD004)

Each engine begins with unknown initial wear and manufacturing variation, which is treated as normal variation rather than a fault condition; during operation the engine begins normally and later develops a fault, growing until failure in the training set, while in the test set the time series is truncated before failure with the true remaining useful life provided separately. [huggingface](https://huggingface.co/datasets/SoyVitou/NASA-C-MAPSS-Turbofan-Engine)

```mermaid
flowchart TD
    FD[C-MAPSS Subsets] --> FD1["FD001: 1 operating condition, 1 fault mode (HPC degradation), 100 train / 100 test engines"]
    FD --> FD2["FD002: 6 operating conditions, 1 fault mode (HPC degradation), 260 train / 259 test engines"]
    FD --> FD3["FD003: 1 operating condition, 2 fault modes (HPC + Fan degradation), 100 train / 100 test engines"]
    FD --> FD4["FD004: 6 operating conditions, 2 fault modes (HPC + Fan degradation), 248-249 train / 249-248 test engines"]
```

| Subset | Operating Conditions | Fault Modes | Train Engines | Test Engines |
| --- | --- | --- | --- | --- |
| FD001 | 1 (sea level) | 1 (HPC degradation) | 100 | 100 |
| FD002 | 6 (altitude/Mach variations) | 1 (HPC degradation) | 260 | 259 |
| FD003 | 1 (sea level) | 2 (HPC + Fan degradation) | 100 | 100 |
| FD004 | 6 (altitude/Mach variations) | 2 (HPC + Fan degradation) | 248–249 | 249–248 |

FD001 represents the simplest case with a single operating condition and a single failure mode — degradation of the High Pressure Compressor (HPC) — while FD004 is the most complex, consisting of six different operating conditions and two failure modes affecting both the HPC and the fan. Minor published-source discrepancies exist in the exact FD002/FD004 train/test counts (259/260 and 248/249 depending on source); analysts should treat the counts from the file actually downloaded as authoritative rather than any single secondary citation. [arxiv](https://arxiv.org/pdf/2601.10269)

**Key Points**

- FD002 and FD004's six operating conditions require explicit operating-regime handling before feature extraction — directly connecting to the GMM-based modality analysis and conditional distribution techniques introduced under Data Distribution Analysis for Sensor Streams, since a sensor's raw distribution differs substantially across the six regimes independent of degradation state.
- FD003 and FD004's dual fault modes (HPC and fan degradation, which can occur independently or concurrently on a given unit) mean a single univariate Health Indicator tuned to one fault signature may fail to generalize, motivating the multivariate fusion approaches covered under Feature Engineering for Multivariate Sensor Data and Dimensionality Reduction Techniques.
- In the training set, sensor data is captured until the system fails, whereas in the test set it is captured only up to a certain point prior to failure, with the true RUL values for the test set provided separately — this test-set truncation is precisely what makes the dataset usable for evaluating genuine RUL forecasting rather than retrospective curve-fitting. [arxiv](https://arxiv.org/pdf/2301.05031)

### Standard File Organization

```mermaid
flowchart TD
    subgraph "Per Subset (e.g. FD001)"
    A["train_FD001.txt — full run-to-failure trajectories"]
    B["test_FD001.txt — truncated trajectories"]
    C["RUL_FD001.txt — ground-truth RUL for each test engine's final cycle"]
    end
```

Each row in the raw files is a snapshot from one operational cycle, and the original files are plain text; several community-maintained versions additionally provide cleaned formats with readable sensor names and a precomputed RUL column for convenience. [huggingface](https://huggingface.co/datasets/SoyVitou/NASA-C-MAPSS-Turbofan-Engine)

### Standard Preprocessing Conventions in the Literature

**Min-max normalization fit on training data only**: Sensor values are commonly normalized to a fixed range, with the normalization of the test dataset explicitly based on the maximum and minimum values computed from the training dataset rather than from the test dataset itself. This is a direct, literature-standard illustration of the preprocessing-leakage principle introduced under Identifying Data Leakage Risks in PdM Datasets: fitting the scaler using combined train+test statistics artificially inflates published benchmark comparisons. [arxiv](https://arxiv.org/pdf/2202.10916)

**Constant/non-informative sensor removal**: In FD001 and FD003, sensor selection is commonly performed to remove sensors and operational settings that show no meaningful trend across the engine's operational life, since several of the 21 channels are effectively constant under the single fixed operating condition in these two subsets. This connects directly to the variance-threshold filter step introduced under Automated Feature Selection Methods. [arxiv](https://arxiv.org/pdf/2202.10916)

**Piecewise-linear RUL labeling**: A widely adopted convention caps the RUL label at a maximum value (commonly 125 or 130 cycles) rather than allowing it to grow unbounded early in an engine's life, reflecting the assumption that a "healthy" engine's degradation is not linearly informative arbitrarily far from failure — directly paralleling the healthy-baseline definition problem addressed under Health Indicator Construction, since a flat, high RUL target across the healthy period discourages the model from being penalized for failing to model degradation that has not yet begun.

### Sensor Selection and Trend Characterization

For FD001 and FD003 (single operating condition), a standard exploratory step, connecting directly to Trend and Seasonality Decomposition and Data Distribution Analysis for Sensor Streams, is to visually classify each of the 21 sensors by lifecycle trend direction:

```mermaid
flowchart TD
    A[21 raw sensor channels] --> B{Visual/statistical trend classification}
    B --> C["Ascending trend sensors (e.g. certain temperature channels)"]
    B --> D["Descending trend sensors (e.g. certain pressure/speed channels)"]
    B --> E["Flat/non-informative sensors (near-constant under fixed condition)"]
    C --> F[Retain as candidate degradation features]
    D --> F
    E --> G[Drop via variance-threshold filtering]
```

The twenty-one sensors and three operational settings in FD001 demonstrate ascending, descending, and unchanged trends throughout the engine's whole life, motivating selection of the relevant subset for downstream modeling. By contrast, sensors and settings in the FD004 dataset exhibit fluctuating trajectories due to the six varying operating conditions, meaning the same simple trend-direction classification cannot be applied without first conditioning on operating regime — reinforcing the need for the GMM-based regime segmentation introduced under Data Distribution Analysis for Sensor Streams before trend or Health Indicator features are computed for FD002/FD004. [arxiv](https://arxiv.org/pdf/2202.10916)[arxiv](https://arxiv.org/pdf/2202.10916)

### RUL Distribution Characteristics Across Subsets

FD001 and FD002 exhibit similar RUL distributions, while FD003 and FD004 show heavier-tailed RUL distributions — a direct, dataset-specific instance of the distributional shape analysis (skewness, tail weight) introduced under Data Distribution Analysis for Sensor Streams, and a practically important consideration when selecting an evaluation metric, since a heavier-tailed RUL distribution increases sensitivity to how a scoring function penalizes large errors on long-RUL cases. [arxiv](https://arxiv.org/pdf/2103.11598)

### Standard Evaluation Metrics

Root Mean Squared Error (RMSE) is the most commonly reported baseline metric:

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} (\hat{y}_i - y_i)^2}$$

The **PHM08 scoring function**, introduced alongside the original dataset, is the domain-standard asymmetric metric, penalizing late predictions (predicting a longer remaining life than actual, which risks an unexpected in-service failure) more heavily than early predictions (predicting a shorter remaining life than actual, which only risks unnecessary early maintenance):

$$s = \sum_{i=1}^{N} \begin{cases} e^{-d_i/13} - 1 & \text{if } d_i < 0 \\ e^{d_i/10} - 1 & \text{if } d_i \geq 0 \end{cases}, \quad d_i = \hat{y}_i - y_i$$

The asymmetric exponential penalty directly reflects the real-world cost asymmetry in predictive maintenance decision-making: an over-optimistic RUL prediction (larger positive $d_i$) is penalized far more steeply than an equally-sized conservative underestimate, which the reported literature benchmarks consistently use alongside RMSE for comparability.

### Worked Example: Standard FD001 Modeling Workflow

**Example**

1. Load `train_FD001.txt` and `test_FD001.txt`; apply variance-threshold filtering to drop near-constant sensor channels under FD001's single fixed operating condition.
2. Compute min-max normalization parameters exclusively from the training set; apply the resulting transform to both train and test sets (never re-fit on test).
3. Construct piecewise-linear RUL labels for the training set, capping the maximum label value (e.g., at 125 cycles) for early-life cycles.
4. Engineer rolling-window statistical features (RMS, trend slope) per retained sensor, or fit an LSTM/CNN directly on the raw multivariate sequence, connecting to the sequence-modeling approaches introduced under Health Indicator Construction and Dimensionality Reduction Techniques.
5. Train the RUL regression model on the labeled training trajectories; evaluate on the test set's final-cycle predictions against the ground-truth values in `RUL_FD001.txt`, reporting both RMSE and PHM08 score.

**Output**

A trained RUL model with RMSE and PHM08 score directly comparable to the extensive body of published C-MAPSS benchmark results, allowing the analyst to contextualize a new architecture or feature-engineering approach against a well-established literature baseline rather than an isolated, non-comparable dataset.

### Comparative Guidance: Subset Selection for Method Validation

| Subset | Best Suited For Validating | Key Challenge Introduced |
| --- | --- | --- |
| FD001 | Baseline feature engineering and simple RUL regression | Minimal — single condition, single fault |
| FD002 | Operating-condition normalization techniques | Six operating regimes confound raw sensor trends |
| FD003 | Multi-fault-mode Health Indicator fusion | Two concurrent fault modes per engine |
| FD004 | Full end-to-end robustness (hardest benchmark) | Six conditions × two fault modes simultaneously |

### Common Pitfalls

- **Applying FD001-style simple trend/threshold sensor selection directly to FD002/FD004**: as established above, several sensors that appear flat or trendless under FD001's single condition instead show large operating-condition-driven fluctuation in FD002/FD004 that must first be removed via regime-conditional normalization, not discarded as uninformative.
- **Fitting normalization or feature-selection statistics on the combined train+test data**: this is the single most common leakage error reported informally across community reimplementations of C-MAPSS baselines, directly corresponding to the preprocessing leakage category under Identifying Data Leakage Risks in PdM Datasets.
- **Reporting only RMSE without the PHM08 asymmetric score**: RMSE treats early and late predictions symmetrically, which does not reflect the actual maintenance-decision cost asymmetry the dataset was designed to evaluate; omitting the PHM08 score makes a result harder to compare fairly against the bulk of published literature that reports both.
- **Treating the test set's truncation point as informative**: the test set's truncation cycle is an artifact of the benchmark's construction, not a signal correlated with the true remaining life; a model that implicitly learns "trajectories in the test set end near failure" rather than genuinely extrapolating degradation risks a leakage-adjacent overfitting to this benchmark-specific artifact rather than learning generalizable degradation modeling.

**Related Topics**

- Health Indicator Construction
- Identifying Data Leakage Risks in PdM Datasets
- Data Distribution Analysis for Sensor Streams
- Remaining Useful Life (RUL) Estimation Models
- Other PdM Benchmark Datasets (PRONOSTIA/FEMTO Bearing, MIMII Sound, CWRU Bearing)
- Run-to-Failure Dataset Construction and Censoring Handling