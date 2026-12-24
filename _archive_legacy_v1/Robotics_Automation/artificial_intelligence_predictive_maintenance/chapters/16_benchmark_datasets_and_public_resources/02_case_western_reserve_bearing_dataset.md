## Case Western Reserve Bearing Dataset

### Overview

The Case Western Reserve University (CWRU) Bearing Dataset is the most widely cited benchmark dataset in rolling-element bearing fault diagnosis, published by the CWRU Bearing Data Center. Unlike the NASA CMAPSS Turbofan Degradation Dataset, which provides continuous run-to-failure degradation trajectories suited to RUL regression, CWRU provides discrete, artificially-seeded fault conditions of fixed severity suited to **fault classification and diagnosis** tasks — a distinction that shapes which downstream techniques from earlier chapters apply. It has been widely cited in research papers and is considered a standard benchmark in the field of rotating-machinery fault detection.

### Role in the Pipeline

```mermaid
flowchart LR
    A[CWRU Bearing Test Rig] --> B[Vibration Signals: DE / FE Accelerometers]
    B --> C[Signal Preprocessing / Windowing]
    C --> D[Feature Extraction: Time/Frequency/Time-Frequency]
    D --> E[Fault Classification Model Training]
    E --> F[Cross-Load / Cross-Condition Generalization Testing]
```

### Experimental Setup

The dataset originates from a bearing test rig consisting of a motor, a torque transducer/encoder, a dynamometer, and control electronics, with test bearings supporting the motor shaft. Faults were introduced into a single pair of healthy bearings and several artificially created faulty bearings using electro-discharge machining (EDM), which introduces point faults of controlled diameter into the inner race, outer race, and rolling element (ball) separately.

```mermaid
flowchart TD
    A[Bearing Test Rig] --> B["Drive End (DE) Accelerometer"]
    A --> C["Fan End (FE) Accelerometer"]
    A --> D["Base Accelerometer (some experiments)"]
    B --> E["Vibration signal recorded per configuration"]
    C --> E
    D --> E
```

**Sensor placement**: Accelerometers were mounted at the Drive End (DE) and Fan End (FE) of the motor housing, with healthy and faulty bearings installed at both locations, and data collected synchronously — one accelerometer signal per location per experiment.

**Fault types and severities**: Point faults were seeded at nominal diameters of 0.007, 0.014, 0.021, and (in some configurations) 0.028 inches, independently in the inner race, outer race, and rolling element. For outer-race faults specifically, experiments considered faults located at multiple distinct positions relative to the load zone (commonly referenced as centered/3 o'clock, orthogonal/6 o'clock, and opposite/12 o'clock positions).

**Operating conditions**: For each fault configuration, experiments were conducted under four motor load conditions, ranging from 0 horsepower (no load) to 3 horsepower, with corresponding approximate shaft speeds near 1797, 1772, 1750, and 1730 RPM respectively — directly paralleling the operating-condition variation handled via conditional distribution analysis under Data Distribution Analysis for Sensor Streams and the six-regime structure of CMAPSS's FD002/FD004.

**Sampling rates**: Most experiments used a 12 kHz sampling rate at both DE and FE; a subset of drive-end experiments were additionally sampled at 48 kHz. Recordings are approximately 10 seconds in duration per configuration. The drive-end 12 kHz data is generally regarded as the most complete and least affected by measurement artifacts, making it the most commonly used subset in published benchmarks.

### Standard Fault Classification Scheme

A commonly used ten-class labeling scheme, built from the drive-end 12 kHz data at approximately 1797 RPM (0 HP load, closest to nominal 1800 RPM), is used across much of the published literature:

| Class | Label | Fault Diameter | Fault Location |
| --- | --- | --- | --- |
| 1 | Normal | — | None (healthy baseline) |
| 2 | 07-Ball | 0.007 in | Rolling element |
| 3 | 07-InnerRace | 0.007 in | Inner race |
| 4 | 07-OuterRace | 0.007 in | Outer race (6 o'clock) |
| 5 | 14-Ball | 0.014 in | Rolling element |
| 6 | 14-InnerRace | 0.014 in | Inner race |
| 7 | 14-OuterRace | 0.014 in | Outer race (6 o'clock) |
| 8 | 21-Ball | 0.021 in | Rolling element |
| 9 | 21-InnerRace | 0.021 in | Inner race |
| 10 | 21-OuterRace | 0.021 in | Outer race (6 o'clock) |

Simplified variants collapse this into four coarse classes (Normal, Inner Race Fault, Outer Race Fault, Ball Fault) when fault-type localization rather than severity grading is the modeling objective.

### Data Format and Preprocessing Conventions

Raw signals are provided as long, single-channel vibration time series per configuration (varying in length — full recordings can range from roughly 120,000 to over 240,000 samples depending on fault type and duration). Because each raw file is a single continuous trajectory rather than pre-segmented examples, a **windowing/slicing step** is a mandatory preprocessing stage before feature extraction or classification, distinct from the row-per-cycle structure already present in CMAPSS:

```mermaid
flowchart TD
    A["Raw continuous vibration signal (single long time series)"] --> B["Slice into fixed-length, non-overlapping (or overlapping) windows, e.g. 300-2048 samples"]
    B --> C["Optionally extract time/frequency-domain features per window"]
    C --> D["Assign class label per window (Normal / Ball / Inner / Outer, by severity)"]
    D --> E["Combine windows across fault classes into a labeled training set"]
```

A window length of 2048 samples is a commonly used standard, since at the 12 kHz sampling rate this comfortably captures multiple shaft revolutions and associated fault-characteristic frequency content, connecting to the frequency-domain feature extraction and spectral-kurtosis techniques central to Feature Engineering for Multivariate Sensor Data and Health Indicator Construction. Because classes are naturally imbalanced (a single long "Normal" recording versus shorter individual fault recordings), a standard practice is to slice the normal signal into disproportionately more windows and use random sampling without replacement when combining fault-class windows into a balanced or intentionally imbalanced final dataset.

### Cross-Condition Generalization: The Standard CWRU Challenge

Because the dataset was collected across four distinct load/speed conditions, a core benchmarking use of CWRU is evaluating **domain adaptation and cross-condition generalization** — training a fault classifier on data from one load condition and testing on another (e.g., "Task 0→1" denoting training on 0 HP data and testing on 1 HP data). This directly extends the unit-level generalization concern introduced under Identifying Data Leakage Risks in PdM Datasets to the condition level: a classifier that performs well only within the load condition it was trained on, but degrades sharply on a different load, has not learned a load-invariant fault signature — a realistic deployment concern since an in-service bearing's load is rarely fixed.

```mermaid
flowchart LR
    A["Train on Load Condition 0 (0 HP)"] --> B[Fault Classifier]
    B --> C["Test on Load Condition 1 (1 HP) — held out entirely"]
    C --> D{"Accuracy comparable to within-condition test?"}
    D -->|Yes| E[Load-invariant fault representation learned]
    D -->|No, large drop| F[Overfit to load-specific vibration signature]
```

### Worked Example: Standard 10-Class Fault Diagnosis Pipeline

**Example**

1. Download the drive-end 12 kHz data at the 1797 RPM (0 HP) condition for all ten classes (Normal plus nine fault-severity combinations).
2. Slice each class's continuous signal into non-overlapping 2048-sample windows.
3. For each window, extract time-domain statistical features (RMS, kurtosis, crest factor) and frequency-domain features (FFT-based spectral peaks at known bearing fault characteristic frequencies — Ball Pass Frequency Outer/Inner race, Ball Spin Frequency — computed from the bearing's known geometry and shaft speed).
4. Train a classifier (commonly a CNN operating directly on raw or lightly-transformed windows, or a traditional ML classifier on the extracted feature set) to predict the ten-class fault label.
5. Evaluate first with a standard within-condition train/test split, then repeat training using only 0 HP data and testing exclusively on 1, 2, and 3 HP data to assess cross-load generalization.

**Output**

A fault classification model with reported within-condition accuracy (commonly exceeding 99% on this benchmark for well-tuned models, given the dataset's controlled, artificially-seeded fault conditions) alongside a separately reported cross-load accuracy, giving a realistic picture of the model's robustness to operating-condition shift beyond the comparatively easy within-condition classification task.

### Comparative Guidance: CWRU vs. Other Bearing/Rotating-Machinery Benchmarks

| Dataset | Fault Origin | Task Type | Degradation Style |
| --- | --- | --- | --- |
| CWRU | Artificial (EDM-seeded) | Fault classification | Fixed-severity, discrete conditions |
| NASA CMAPSS | Simulated | RUL regression | Continuous run-to-failure |
| PRONOSTIA/FEMTO | Natural (accelerated life test) | RUL regression | Continuous run-to-failure |
| Paderborn (PU) | Artificial and natural | Fault classification / domain generalization | Discrete conditions, real damage variant available |
| IMS Bearing | Natural | RUL regression | Continuous run-to-failure |

CWRU's artificially-seeded, fixed-severity fault structure makes it well suited for validating fault **classification and localization** methods and cross-condition domain adaptation techniques, but — unlike CMAPSS or FEMTO — it is not natively suited to RUL regression or Health Indicator Construction validation, since it does not provide a continuous degradation trajectory from healthy to failure for any single physical bearing.

### Common Pitfalls

- **Treating CWRU as a run-to-failure dataset**: because CWRU provides fixed-severity, discrete fault snapshots rather than continuous degradation trajectories, it cannot be used to validate a Health Indicator's monotonicity or trendability in the sense defined for CMAPSS/FEMTO-style datasets; using it for RUL benchmarking requires an artificial mapping (e.g., treating severity level as a coarse proxy for elapsed degradation) that should be explicitly flagged as an approximation rather than genuine RUL ground truth.
- **Mixing sampling rates without resampling**: combining 12 kHz and 48 kHz recordings directly (rather than downsampling the 48 kHz data to match) introduces an inconsistent effective time resolution across windows, which can bias frequency-domain features computed via FFT if window lengths are matched in sample count rather than physical duration.
- **Ignoring load/speed condition when reporting benchmark accuracy**: a very high accuracy figure reported without specifying whether train and test data came from the same or different load conditions is not directly comparable across publications; the cross-load generalization task is a substantially harder and more realistic benchmark than the within-condition task, and conflating the two overstates a method's real-world robustness.
- **Overlapping windows across a train/test split**: when slicing a continuous raw signal into overlapping windows for data augmentation, windows from immediately adjacent, overlapping segments must not be split across train and test partitions, since overlapping windows share the majority of their raw samples — a direct instance of the temporal leakage risk (specifically, feature/window boundary leakage) introduced under Identifying Data Leakage Risks in PdM Datasets.

**Related Topics**

- NASA CMAPSS Turbofan Degradation Dataset
- Identifying Data Leakage Risks in PdM Datasets
- Feature Engineering for Multivariate Sensor Data
- Time-Frequency Domain Feature Extraction (Spectral Kurtosis, Envelope Analysis)
- Domain Adaptation and Transfer Learning for Fault Diagnosis
- Other Bearing Benchmark Datasets (PRONOSTIA/FEMTO, Paderborn PU, IMS)