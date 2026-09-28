## Machine Sound and Acoustic Anomaly Datasets

### Overview

Acoustic-based condition monitoring uses microphone-recorded sound rather than contact-based vibration or process sensors as the primary signal source, exploiting the fact that many mechanical faults produce audible or near-audible acoustic signatures (rattling, hissing leaks, bearing friction, rotational imbalance noise) that can be captured non-invasively without physical sensor installation on the asset. Machine sound and acoustic anomaly datasets are the standard public benchmarks for this modality, complementing the vibration-centric NASA CMAPSS Turbofan Degradation Dataset and Case Western Reserve Bearing Dataset with a signal domain that shares much of the same time-domain and time-frequency feature-extraction machinery (as introduced under Feature Engineering for Multivariate Sensor Data) but introduces acoustics-specific challenges around background noise, reverberation, and domain shift.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Microphone Array Recording] --> B[Machine Sound / Acoustic Anomaly Dataset]
    B --> C[Time-Frequency Feature Extraction: Spectrograms, MFCCs, Log-Mel]
    C --> D[Unsupervised Anomaly Detection Model Training]
    D --> E[Normal / Anomalous Classification]
    E --> F[Domain Generalization Evaluation Across Machine IDs / Conditions]
```

### The MIMII Dataset

The MIMII (Malfunctioning Industrial Machine Investigation and Inspection) dataset, released by Hitachi, Ltd. in 2019, is the foundational and most widely used public benchmark for machine sound anomaly detection, created specifically because no public datasets previously focused on industrial machine sound under normal and anomalous operating conditions in real factory environments.

```mermaid
flowchart TD
    M[MIMII Dataset] --> M1["4 Machine Types: Valve, Pump, Fan, Slide Rail"]
    M --> M2["Multiple Machine IDs per Type (individual product models)"]
    M --> M3["Normal Sounds: 5000-10000 seconds per model"]
    M --> M4["Anomalous Sounds: ~1000 seconds per model"]
    M --> M5["Real Factory Background Noise Mixed In"]
```

**Recording specifications**: Sounds were captured using an eight-channel microphone array at a 16 kHz sampling rate, 16-bit depth, with background noise recorded in multiple real factories deliberately mixed into the machine sounds to resemble realistic deployment conditions rather than a clean laboratory recording.

**Anomaly types**: To resemble real-life scenarios, various anomalous sounds were recorded per machine type, including contamination, leakage, rotating unbalance, and rail damage — directly analogous in spirit to the artificially-seeded fault categories of the Case Western Reserve Bearing Dataset, but captured acoustically rather than via accelerometer.

**Machine ID structure**: Each machine type includes multiple individual product models (machine IDs), with the original "public 1.0" release containing four models per type; the machine-ID structure is central to the standard unsupervised task framing described below, since it defines the specific unit-level generalization boundary a model must cross.

### The DCASE Challenge Task 2 Framing

MIMII (alongside the companion ToyADMOS/ToyADMOS2 datasets of miniature-machine sounds) became the basis for Task 2 of the annual DCASE (Detection and Classification of Acoustic Scenes and Events) Challenge, titled "Unsupervised Detection of Anomalous Sounds for Machine Condition Monitoring," first run in DCASE 2020 and continued in subsequent years (DCASE 2021, 2022, 2023) with evolving dataset variants. The defining characteristic of this task framing is that **only normal sound samples are provided as training data** — the model must learn to detect anomalous sounds it has never seen during training, a strictly unsupervised (or more precisely, one-class/semi-supervised) formulation directly connecting to the autoencoder-reconstruction-error approach to Health Indicator Construction covered earlier in this domain, since the same "train exclusively on healthy-state data, flag deviation at inference" principle applies.

```mermaid
flowchart TD
    A["Training data: NORMAL sounds only, per machine ID"] --> B["Train unsupervised model (e.g. autoencoder) on normal sound features"]
    B --> C["At inference: compute anomaly score for new sound (e.g. reconstruction error)"]
    C --> D{"Anomaly score exceeds threshold?"}
    D -->|Yes| E[Flag as anomalous machine condition]
    D -->|No| F[Flag as normal operation]
```

Formal MIMII datasets used in DCASE Task 2 have varied slightly in structure across editions and secondary descriptions (some citing four machine IDs per type, others seven), and in later editions the audio segment structure was standardized to single-channel 10-second recordings downsampled to 16 kHz — analysts should confirm the exact machine-ID count and channel structure against the specific dataset version and year actually downloaded, since the DCASE challenge dataset has been revised across multiple editions rather than remaining a single static release.

### MIMII DG: Domain Generalization Extension

A newer variant, **MIMII DG**, was introduced specifically to benchmark domain generalization techniques for anomalous sound detection — addressing a limitation of the original MIMII dataset, where the number of distinct domain-shift parameter values (conditions causing the acoustic signature to shift independent of fault state, analogous to the operating-condition confounders raised under Data Distribution Analysis for Sensor Streams and Correlation Analysis Across Sensors) was limited. MIMII DG consists of multiple machine types, each with several domain-shift scenarios and at least two distinct values for the domain-shift parameter in the source domain, including domain shifts deliberately designed to be difficult to notice — directly testing whether an anomaly detector has learned a genuinely fault-specific signature versus one confounded by an easily-missed operating or environmental change.

```mermaid
flowchart LR
    A[MIMII DG: Source Domain] --> B["Train unsupervised anomaly detector"]
    B --> C[Target Domain: shifted acoustic/operating condition]
    C --> D{"Anomaly detection accuracy maintained across domain shift?"}
    D -->|Yes| E[Genuine domain-generalized fault representation]
    D -->|No, degraded| F[Overfit to source-domain acoustic conditions]
```

This directly parallels the cross-load generalization evaluation described for the Case Western Reserve Bearing Dataset, applied here to acoustic domain shift (background noise, microphone placement, or subtle operating parameter changes) rather than mechanical load.

### Standard Feature Extraction for Acoustic Anomaly Detection

Because machine sound is fundamentally an audio signal, feature extraction draws on speech/audio-processing conventions rather than the vibration-specific time-domain statistics (RMS, kurtosis) emphasized earlier in this domain, though the underlying time-frequency principles connect directly back to the spectrogram techniques introduced under Visualizing Multivariate Time Series:

- **Log-mel spectrograms**: the raw waveform is converted to a spectrogram via STFT, then the frequency axis is warped onto the mel scale (approximating human auditory frequency perception) and log-compressed, producing the standard input representation for most published MIMII/DCASE baseline models.
- **Mel-Frequency Cepstral Coefficients (MFCCs)**: a further compressed representation derived from the log-mel spectrogram via a discrete cosine transform, historically standard in speech processing and still used as a lightweight feature set for simpler acoustic anomaly detection baselines.
- **Frame-level windowing**: raw audio is typically analyzed using short overlapping frames (for example, an analysis frame window on the order of tens of milliseconds with roughly 50% overlap) before spectral feature computation, distinct from the much longer window lengths (seconds to minutes) typical of vibration-based Health Indicator Construction, reflecting the much higher information density of audio relative to typical vibration sampling.

### Standard Modeling Approaches

The dominant baseline approach in the MIMII/DCASE literature is an **autoencoder trained exclusively on normal-condition spectrogram features**, with reconstruction error at inference time serving as the anomaly score — the acoustic-domain instance of the same Health Indicator Construction principle (autoencoder reconstruction error as a degradation/anomaly-sensitive scalar) introduced earlier in this domain. Self-supervised approaches that instead train a classifier to predict auxiliary labels (such as machine ID, given only normal-condition data) and use the resulting learned embedding space's anomaly-consistency as the detection signal represent a more recent extension explored in the published literature, particularly for improving robustness to domain shift.

### Worked Example: Baseline Anomaly Detection Pipeline on MIMII

**Example**

1. Select one machine type (e.g., "valve") and one machine ID; load the provided normal-condition sound clips (10-second segments, 16 kHz) exclusively for training.
2. Compute log-mel spectrogram features per clip using a short frame window with overlap, following standard audio-processing convention.
3. Train an autoencoder on the log-mel spectrogram features from normal clips only, with a reconstruction-error loss.
4. At evaluation, compute reconstruction error for held-out clips spanning both normal and anomalous conditions (contamination, leakage, unbalance) for the same machine ID.
5. Threshold the reconstruction error (commonly via a validation-set-derived operating point) and report Area Under the ROC Curve (AUC) as the standard DCASE Task 2 evaluation metric, since it does not require a single fixed threshold choice to compare methods.

**Output**

An anomaly detection model with a reported per-machine-ID AUC score directly comparable to the extensive DCASE Task 2 baseline and challenge-submission literature, providing a standard reference point analogous to the RMSE/PHM08-score comparison framework used for NASA CMAPSS.

### Comparative Guidance: Acoustic vs. Vibration-Based Benchmark Datasets

| Property | MIMII / DCASE Task 2 | CWRU Bearing | NASA CMAPSS |
| --- | --- | --- | --- |
| Sensor modality | Microphone (acoustic) | Accelerometer (vibration) | Multi-sensor (temperature, pressure, speed) |
| Task framing | Unsupervised anomaly detection (train on normal only) | Supervised fault classification | RUL regression |
| Key challenge | Background noise, domain shift, reverberation | Cross-load generalization | Multi-regime operating conditions |
| Standard feature domain | Log-mel spectrogram / MFCC | Time/frequency-domain vibration statistics | Multivariate time-series statistics |
| Standard metric | AUC (per machine ID) | Classification accuracy | RMSE, PHM08 score |

### Common Pitfalls

- **Applying vibration-domain feature extraction conventions directly to acoustic data without adaptation**: the frame lengths, spectral resolution, and feature representations standard for vibration analysis (long windows, raw FFT bins) are not directly optimal for audio, where mel-scale warping and much shorter analysis frames reflect the different frequency range and perceptual relevance of acoustic signals.
- **Ignoring machine-ID-level leakage during evaluation**: analogous to the unit-level leakage concern under Identifying Data Leakage Risks in PdM Datasets, evaluating an anomaly detector's generalization using the same machine ID's normal data for both threshold calibration and final test evaluation, without a genuinely held-out machine ID or domain-shift scenario, overstates real-world generalization.
- **Treating background factory noise as an artifact to be removed rather than a realistic evaluation condition**: because MIMII deliberately mixes in real factory background noise to resemble deployment conditions, aggressively denoising the training data before evaluation can produce a model that performs well on artificially clean test data but fails when the same background noise reappears in a genuine deployment setting.
- **Reporting only accuracy at a single fixed threshold**: because normal and anomalous class sizes are highly imbalanced (anomalous sound duration is roughly an order of magnitude shorter than normal-condition duration per the dataset's construction), a single-threshold accuracy figure can be misleading; AUC or per-class precision/recall is the standard, more robust choice matching the DCASE Task 2 literature's own evaluation convention.

**Related Topics**

- Case Western Reserve Bearing Dataset
- Health Indicator Construction (autoencoder reconstruction-error basis for acoustic anomaly scoring)
- Feature Engineering for Multivariate Sensor Data
- Identifying Data Leakage Risks in PdM Datasets
- Domain Adaptation and Transfer Learning for Fault Diagnosis
- Time-Frequency Domain Feature Extraction (Spectrograms, MFCCs)