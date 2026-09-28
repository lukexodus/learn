## Milling and Tool Wear Datasets

### Overview

Milling and tool wear datasets provide sensor data from machining operations (drilling, turning, and most commonly end-milling) paired with a measured or estimated tool wear label, targeting the manufacturing-specific prognostics problem of predicting when a cutting tool has degraded past a usable threshold. Unlike NASA CMAPSS Turbofan Degradation Dataset or Case Western Reserve Bearing Dataset, where degradation unfolds over a continuous physical process (aerodynamic component wear, bearing surface fatigue), tool wear datasets are structured around **discrete, repeated cutting cycles**, with wear typically measured or interpolated at fixed intervals between cuts rather than continuously monitored moment-to-moment — a structural distinction that materially affects which techniques from earlier in this domain apply directly and which require adaptation.

### Role in the Pipeline

```mermaid
flowchart LR
    A[CNC Milling / Machining Operation] --> B[Multi-Sensor Acquisition per Cut: Force, Vibration, Acoustic Emission]
    B --> C[Milling and Tool Wear Datasets]
    C --> D[Per-Cut Feature Extraction: Time/Frequency-Domain]
    D --> E[Tool Wear Estimation / RUL Regression Model]
    E --> F[Tool Replacement Decision Threshold]
```

### The NASA Ames Milling Dataset

The NASA Ames Milling dataset (also distributed via the NASA Prognostics Center of Excellence data repository, provided by the UC Berkeley Emergent Space Tensegrities Lab) is the earliest and most established public benchmark in this domain, recording experiments on a milling machine across different cutting speeds, feeds, and depths of cut, with the wear of the milling insert (denoted VB, the standard flank-wear measurement in machining literature) recorded as the target label.

```mermaid
flowchart TD
    A[NASA Ames Milling Dataset] --> B["Multiple runs: varying speed, feed, depth of cut"]
    A --> C["Multi-sensor acquisition per cut"]
    A --> D["VB flank wear measured/recorded per cut"]
    C --> C1[Force sensors]
    C --> C2[Vibration/accelerometer signals]
    C --> C3[Acoustic emission sensors]
```

The dataset's wear measurements are genuinely per-cut-measured (via microscope inspection), which distinguishes it from certain other tool-wear datasets discussed below where wear labels are interpolated rather than directly observed at each recorded cut.

### The 2010 PHM Society Data Challenge (PHM2010) Milling Dataset

The 2010 PHM Data Challenge dataset is the second major standard benchmark, involving high-speed CNC milling machine experiments using a three-flute carbide end mill machining stainless steel workpieces, with each tool used across a fixed number of repeated cutting cycles (315 cycles is a commonly cited figure in the literature) simulating tool wear progression under industrially representative repetitive cutting paths.

```mermaid
flowchart TD
    A[PHM2010 Dataset] --> B["Three-flute carbide end mill, stainless steel workpiece"]
    A --> C["Multiple cutters, each run through repeated cutting cycles"]
    C --> D["Per-cut signals: cutting force (X/Y/Z), vibration (X/Y/Z), acoustic emission (RMS)"]
    A --> E["Flank wear (VB) label per flute, interpolated between measured cut indices"]
```

**Sensor channels**: A standard configuration records seven synchronized signal channels per cut — three-axis cutting force, three-axis vibration, and acoustic emission RMS — providing a genuinely multivariate sensor fusion problem directly connecting to the techniques introduced under Feature Engineering for Multivariate Sensor Data.

**Wear labeling caveat**: A documented and important data-quality caveat, raised in recent critical re-examination of this dataset, is that PHM2010's published flank-wear labels are not measured at every individual cut but are **piecewise-linearly interpolated** between a smaller number of directly-measured cut indices — in contrast to the NASA Ames dataset's genuinely per-cut microscope measurement. Evidence supporting this includes wear values that never decrease, a substantial fraction of consecutive cuts repeating the previous cut's value exactly, and interpolated segments reproducible to implausibly high sub-micrometer precision — a level of precision inconsistent with the stated microscope measurement methodology. This is a direct, dataset-specific illustration of the label-construction leakage/quality concern introduced under Identifying Data Leakage Risks in PdM Datasets: a label's apparent smoothness or monotonicity can itself be an artifact of the labeling process rather than a genuine reflection of the underlying physical measurement resolution.

```mermaid
flowchart TD
    A["Raw flank-wear label sequence"] --> B{"Genuinely measured every cut, or interpolated?"}
    B -->|"Measured every cut (NASA Ames)"| C["Label reflects true per-cut microscope reading"]
    B -->|"Interpolated between sparse cut indices (PHM2010, per this caveat)"| D["Label smoothness is a labeling artifact, not physical resolution"]
    D --> E["A model 'predicting' interpolated segments may just be learning the interpolation function, not tool physics"]
```

**Cut-index leakage risk**: A related caveat specific to this dataset's benchmarking history is that, because wear progresses monotonically with cut index within a given cutter, a model given the cut index (or any feature that trivially encodes it) as an input can achieve strong-looking performance without learning any genuine sensor-to-wear relationship — directly the same indirect target-leakage mechanism described under Identifying Data Leakage Risks in PdM Datasets. A documented diagnostic for this: under a naive random per-cut train/test split (rather than a proper by-cutter split, holding entire cutters out), even a nearest-neighbor model using no sensor information at all can match the reported performance of considerably more sophisticated deep learning models, because the split leaks the cutter's own wear trajectory across train and test.

### Standard Benchmarking Practice: Split by Cutter, Not by Cut

```mermaid
flowchart TD
    A["Full multi-cutter milling dataset"] --> B{"Split strategy?"}
    B -->|"Random split by individual cut record (WRONG)"| C["Same cutter's early and late cuts split across train/test"]
    C --> D["Model exploits within-cutter wear-trajectory leakage"]
    B -->|"Split by cutter, entire trajectories held out (CORRECT)"| E["Held-out cutters never seen during training"]
    E --> F["Validation reflects genuine generalization to a new, unseen tool"]
```

This is the milling-domain instance of the unit-level (group) leakage principle introduced under Identifying Data Leakage Risks in PdM Datasets and echoed in the Case Western Reserve Bearing Dataset's cross-load generalization discussion: entire cutters (analogous to "units" or "engines" in the earlier fleet-based datasets) must be assigned wholly to either the training or test partition.

### Other Tool Wear Datasets in the Literature

Beyond NASA Ames and PHM2010, several other tool-wear datasets appear in the published literature as secondary or supplementary benchmarks, including the NUAA Ideahouse tool-wear dataset and various in-house or laboratory-specific milling datasets (for example, end-milling of titanium alloy Ti6Al4V), typically used to test whether a modeling approach validated on the two primary benchmarks generalizes across materials, tool geometries, and cutting parameter ranges. [Inference: the relative standardization and public accessibility of these secondary datasets varies considerably, and the specific structure of any given one should be verified directly rather than assumed to match NASA Ames or PHM2010's conventions.]

### Feature Extraction Approaches

Feature engineering for tool wear estimation draws directly on the time-domain, frequency-domain, and multi-sensor fusion techniques established earlier in this domain, applied per discrete cutting cycle rather than per fixed time window:

- **Time-domain per-cut statistics**: RMS, peak amplitude, and kurtosis computed over each cut's force, vibration, and acoustic emission signal — directly the same feature families introduced under Health Indicator Construction and Data Distribution Analysis for Sensor Streams, applied at the cut level.
- **Frequency-domain features**: spectral energy in bands associated with tooth-passing frequency and its harmonics (analogous in structure to bearing characteristic fault frequencies discussed under Case Western Reserve Bearing Dataset), since flute-to-workpiece engagement periodicity shifts subtly as cutting-edge geometry degrades.
- **Multi-sensor fusion**: combining force, vibration, and acoustic emission features (single, paired, or full triple combinations, as explored in published comparative studies) generally improves regression accuracy over any single sensor modality alone, directly illustrating the sensor-fusion principle from Feature Engineering for Multivariate Sensor Data.
- **Time-series imaging representations**: some more recent published approaches transform the per-revolution force signal (for example, axial cutting force plotted against rotation angle across a full 360-degree spindle revolution, visually exposing each flute's individual cutting hump) into image-like representations for convolutional model input, exploiting the periodic per-revolution structure characteristic of milling specifically.

### Worked Example: Standard PHM2010-Based Tool Wear Regression Workflow

**Example**

1. Load force, vibration, and acoustic-emission signals for all available cutters; identify the subset of cut indices with genuinely measured (non-interpolated) flank-wear values, per the labeling caveat above, if working with the original PHM2010 wear labels directly.
2. Extract time-domain (RMS, kurtosis) and frequency-domain (tooth-passing-frequency band energy) features per cut, per sensor channel.
3. Split the dataset **by cutter** (e.g., train on cutters 1–4, hold out cutter 5 or 6 entirely) rather than by individual cut record.
4. Train a regression model (commonly LSTM, CNN, or a hybrid architecture combining both) to predict flank wear from the per-cut multi-sensor feature vector.
5. Evaluate on the held-out cutter's full cutting trajectory, reporting RMSE or mean absolute percentage error against the measured (not interpolated, where distinguishable) wear values.

**Output**

A tool-wear regression model with a held-out-cutter validation score directly comparable to the substantial published literature on both NASA Ames and PHM2010 benchmarks, with an explicit acknowledgment of which subset of wear labels used for evaluation were genuinely measured versus interpolated, given the labeling-quality caveat specific to PHM2010.

### Comparative Guidance

| Property | NASA Ames Milling | PHM2010 (2010 PHM Data Challenge) |
| --- | --- | --- |
| Wear label source | Genuinely measured per cut (microscope) | Interpolated between sparser measured cut indices (per documented caveat) |
| Sensor channels | Force, vibration, acoustic emission | Force (3-axis), vibration (3-axis), acoustic emission RMS |
| Cutting operation | Milling, varying speed/feed/depth | High-speed CNC end-milling, stainless steel |
| Cycles per tool | Varies by run | Commonly cited as 315 cycles per tool |
| Primary leakage risk | Standard unit(cutter)-level leakage | Unit-level leakage plus cut-index/label-interpolation artifacts |

### Common Pitfalls

- **Treating interpolated wear labels as high-precision ground truth**: as documented above for PHM2010, apparent sub-micrometer label precision in interpolated segments does not reflect genuine measurement resolution; a model achieving very low error specifically on interpolated segments may be learning the interpolation function rather than a physically meaningful sensor-to-wear relationship.
- **Splitting by individual cut record rather than by cutter**: this is the single most consequential leakage risk in this domain, given the strong within-cutter monotonic wear trend, and can make even a trivial, sensor-free model appear competitive with genuinely sophisticated ones under a naive split.
- **Ignoring cutting-parameter variation (speed, feed, depth) as a confounding factor**: analogous to the operating-condition confounding raised under Correlation Analysis Across Sensors and Data Distribution Analysis for Sensor Streams, differing cutting parameters across runs or cutters can shift sensor feature baselines independent of tool wear itself, requiring parameter-conditional normalization when comparing across runs with differing settings.
- **Assuming a single tool-wear dataset generalizes across materials and geometries**: findings and model architectures validated on one dataset (e.g., stainless steel milling in PHM2010) do not automatically transfer to a different workpiece material, tool geometry, or cutting operation (e.g., titanium alloy end-milling) without re-validation, given the material- and geometry-specific nature of tool wear mechanics. [Inference: the degree of cross-material/cross-geometry transferability for a given feature set or model architecture is an empirical question that should be tested directly rather than assumed from single-dataset results.]

**Related Topics**

- Identifying Data Leakage Risks in PdM Datasets
- Feature Engineering for Multivariate Sensor Data
- NASA CMAPSS Turbofan Degradation Dataset
- Case Western Reserve Bearing Dataset
- Health Indicator Construction
- Remaining Useful Life (RUL) Estimation Models