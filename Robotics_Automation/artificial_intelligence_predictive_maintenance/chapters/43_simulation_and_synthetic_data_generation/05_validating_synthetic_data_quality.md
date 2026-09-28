## Validating Synthetic Data Quality


### Overview

Validating synthetic data quality is the systematic process of confirming that generated sensor signals — whether produced through physics-based simulation, signal injection, GANs, VAEs, or diffusion models — are sufficiently realistic and physically plausible to be useful for training and evaluating predictive maintenance models. Because synthetic data is only valuable insofar as it improves real-world model performance, validation is not an optional final step but a core requirement that determines whether any synthetic data generation effort has actually succeeded.

### Why Validation Is Critical

**Key Points**

- Synthetic data that looks plausible on visual inspection can still fail to capture the statistical or spectral characteristics that a downstream model needs to learn a genuine fault signature
- Models trained on inadequately validated synthetic data risk learning to recognize artifacts of the generation process itself rather than the underlying physical fault, producing poor generalization to real sensor data
- Without rigorous validation, synthetic data augmentation can create a false sense of confidence in model performance that does not hold in production deployment
- The appropriate validation approach depends on the generation method used, though several core validation categories apply broadly across physics-based, injection-based, and generative approaches

### Validation Framework Overview

```mermaid
flowchart TD
    A[Synthetic Sensor Data] --> B{Validation Categories}
    B --> C[Statistical Distribution Comparison]
    B --> D[Spectral/Frequency Plausibility]
    B --> E[Discriminative Testing]
    B --> F[Downstream Task Validation]
    B --> G[Domain Expert Review]
    C --> H[Validation Verdict]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I{Pass?}
    I -->|Yes| J[Use for Training Augmentation]
    I -->|No| K[Revise Generation Method]
```

### Category 1: Statistical Distribution Comparison

Comparing time-domain statistical features between real and synthetic signals provides a first-line quantitative check of general statistical similarity.

```python
import numpy as np
from scipy.stats import wasserstein_distance, ks_2samp, kurtosis, skew

def compare_statistical_features(real_signals, synthetic_signals):
    def extract_features(signals):
        return {
            "rms": [np.sqrt(np.mean(s**2)) for s in signals],
            "kurtosis": [kurtosis(s) for s in signals],
            "skewness": [skew(s) for s in signals],
            "peak": [np.max(np.abs(s)) for s in signals]
        }

    real_features = extract_features(real_signals)
    synth_features = extract_features(synthetic_signals)

    results = {}
    for feature_name in real_features:
        wd = wasserstein_distance(real_features[feature_name], synth_features[feature_name])
        ks_stat, ks_pvalue = ks_2samp(real_features[feature_name], synth_features[feature_name])
        results[feature_name] = {"wasserstein_distance": wd, "ks_statistic": ks_stat, "ks_pvalue": ks_pvalue}

    return results
```

**Key Points**

- **Wasserstein distance** (earth mover's distance) quantifies how much "work" is required to transform the synthetic feature distribution into the real feature distribution; lower values indicate closer alignment
- **Kolmogorov-Smirnov (KS) test** provides a statistical hypothesis test for whether two samples are drawn from the same distribution; a low p-value suggests a statistically significant difference between real and synthetic feature distributions
- These metrics should be computed across multiple relevant features (RMS, kurtosis, crest factor, skewness) rather than relying on a single statistic, since synthetic data can match one distributional property while diverging substantially on another

### Category 2: Spectral and Frequency-Domain Plausibility

For vibration and rotating-machinery sensor data, verifying that synthetic fault signals produce energy concentrations at physically expected fault frequencies is a critical domain-specific validation step that generic statistical tests do not capture.

```python
from scipy import signal as sp_signal

def compare_spectral_characteristics(real_signals, synthetic_signals, fs):
    def average_psd(signals):
        psds = [sp_signal.welch(s, fs=fs, nperseg=1024)[1] for s in signals]
        return np.mean(psds, axis=0)

    freqs, _ = sp_signal.welch(real_signals[0], fs=fs, nperseg=1024)
    real_psd_avg = average_psd(real_signals)
    synth_psd_avg = average_psd(synthetic_signals)

    correlation = np.corrcoef(real_psd_avg, synth_psd_avg)[0, 1]
    return freqs, real_psd_avg, synth_psd_avg, correlation

def check_fault_frequency_energy(signal, fs, expected_fault_freq, tolerance_hz=2):
    freqs, psd = sp_signal.welch(signal, fs=fs, nperseg=1024)
    target_idx = np.where(np.abs(freqs - expected_fault_freq) < tolerance_hz)[0]
    background_idx = np.where(np.abs(freqs - expected_fault_freq) > tolerance_hz * 5)[0]

    target_energy = np.mean(psd[target_idx])
    background_energy = np.mean(psd[background_idx])
    return target_energy / background_energy  # ratio > 1 suggests elevated energy at fault frequency
```

**Key Points**

- **Power spectral density (PSD) correlation** between averaged real and synthetic spectra provides a quick quantitative similarity check across the full frequency range
- **Fault-frequency energy ratio** specifically verifies whether synthetic signals show elevated energy at physically-derived fault frequencies (e.g., BPFO, BPFI for bearing faults) relative to background noise, confirming the synthetic data encodes the correct physical fault signature rather than generic noise with the right statistical moments
- Envelope spectrum analysis (via Hilbert transform demodulation) can additionally verify that amplitude-modulation characteristics typical of bearing faults are present in synthetic signals, not just raw spectral energy

### Category 3: Discriminative Testing

A discriminative test trains a separate classifier to distinguish real from synthetic samples; the resulting accuracy is itself a validation metric.

```python
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import cross_val_score
import numpy as np

def discriminative_score(real_features, synthetic_features):
    X = np.vstack([real_features, synthetic_features])
    y = np.concatenate([np.zeros(len(real_features)), np.ones(len(synthetic_features))])

    classifier = RandomForestClassifier(n_estimators=100, random_state=42)
    scores = cross_val_score(classifier, X, y, cv=5, scoring="accuracy")
    return np.mean(scores)

# Interpretation: accuracy near 0.5 (chance level) suggests real and synthetic
# are difficult to distinguish; accuracy near 1.0 suggests synthetic data
# has detectable artifacts distinguishing it from real data
```

A discriminative score close to random chance (50% for a balanced two-class problem) suggests the synthetic data is difficult to distinguish from real data using standard classifier-learnable features, which is a positive indicator of realism. A high discriminative score indicates the synthetic data contains systematic artifacts that a classifier can exploit, warranting further investigation into the generation method.

### Category 4: Downstream Task Validation (TSTR/TRTS)

The most practically meaningful validation approach directly measures whether synthetic data improves the actual predictive maintenance task, rather than relying solely on distributional similarity metrics.

```mermaid
flowchart LR
    A[Real Data Only] --> B[Baseline Model - Train on Real]
    C[Synthetic Data Only] --> D[TSTR Model - Train on Synthetic]
    E[Real + Synthetic] --> F[Augmented Model - Train on Combined]
    B --> G[Test on Held-Out Real Data]
    D --> G
    F --> G
    G --> H[Compare Performance Across Approaches]
```

**Key Points**

- **TSTR (Train on Synthetic, Test on Real)** — train a model exclusively on synthetic data and evaluate on real held-out data; strong TSTR performance is a rigorous indicator that the synthetic data captures generalizable, transferable patterns
- **TRTS (Train on Real, Test on Synthetic)** — the inverse comparison, useful for checking whether a model trained on real data performs consistently on synthetic data, though less commonly emphasized than TSTR for practical deployment validation
- **Augmentation lift** — the most directly actionable metric for practitioners: compare a model trained on real data alone versus real-plus-synthetic data, both evaluated on the same held-out real test set; a positive lift in F1, recall, or AUC-PR justifies the synthetic data generation effort

```python
def evaluate_augmentation_lift(real_train, synthetic_train, real_test, model_factory):
    # Baseline: real data only
    baseline_model = model_factory()
    baseline_model.fit(*real_train)
    baseline_score = baseline_model.score(*real_test)

    # Augmented: real + synthetic
    combined_X = np.vstack([real_train[0], synthetic_train[0]])
    combined_y = np.concatenate([real_train[1], synthetic_train[1]])
    augmented_model = model_factory()
    augmented_model.fit(combined_X, combined_y)
    augmented_score = augmented_model.score(*real_test)

    return {"baseline": baseline_score, "augmented": augmented_score, 
            "lift": augmented_score - baseline_score}
```

### Category 5: Domain Expert Review

**Key Points**

- Subject matter experts familiar with the specific failure mechanisms should visually and qualitatively review generated signals, since purely statistical or automated validation may miss domain-specific inconsistencies that are obvious to an experienced reliability engineer
- Expert review is particularly valuable for catching physically implausible combinations (e.g., a fault signature that would only occur at operating speeds inconsistent with the simulated condition) that quantitative metrics might not flag
- Structured expert review protocols (blind comparison of real versus synthetic signal plots, confidence ratings on physical plausibility) can make this qualitative step more systematic and repeatable across a validation effort

### Validation Approach by Generation Method

| Generation Method | Primary Validation Focus |
| --- | --- |
| Physics-based simulation | Model tuning validation against measured healthy-state data; fault-frequency energy ratio check |
| Signal injection | Statistical distribution comparison; spectral plausibility at injection frequency |
| GAN-based generation | Discriminative score; mode collapse/diversity check; TSTR evaluation |
| VAE-based generation | Statistical distribution comparison; latent space interpolation smoothness |
| SMOTE/feature-level resampling | Downstream task validation (since feature-space interpolation lacks a direct spectral interpretation) |

### A Consistent Validation Principle: Reserve Real Data for Testing

Across all synthetic data generation approaches, a consistently recommended practice is reserving any available real fault examples exclusively for validation and testing, using synthetic or augmented data only for training, so that reported model performance reflects genuine generalization to real-world conditions. Validating exclusively with train-on-synthetic, test-on-synthetic splits measures how well a generative model fits its own training distribution, not whether the synthetic data usefully improves real-world model performance.

### Common Pitfalls

- **Relying on a single validation metric**: strong performance on one dimension (e.g., low Wasserstein distance on RMS) does not guarantee validity on another (e.g., spectral plausibility at fault frequencies); a comprehensive validation should span multiple categories
- **Treating visual plausibility as sufficient**: a time-domain plot that "looks reasonable" to a non-expert may still lack correct spectral characteristics or the correlated multi-sensor relationships present in real data
- **Skipping downstream task validation**: distributional similarity metrics are useful diagnostics but do not directly confirm that synthetic data improves the actual predictive maintenance model; TSTR or augmentation-lift testing against real held-out data is the more decisive test
- **Validating only against the same distribution used for generation**: evaluating a GAN's output only against its own training set, without a separate real fault holdout, cannot detect whether the generator has simply memorized or overfit to the limited real examples it was trained on
- **Ignoring mode collapse in generative models during validation**: a discriminative score alone may not reveal that a generator is producing a narrow range of near-identical outputs; diversity-focused checks (e.g., pairwise similarity across many generated samples) should be included
- **Neglecting multi-sensor correlation structure**: for multivariate sensor data, validating each channel independently can miss whether synthetic data preserves realistic cross-sensor correlations (e.g., temperature and vibration rising together during a specific fault progression)

### Example: Consolidated Validation Report Function

```python
def generate_validation_report(real_signals, synthetic_signals, fs, expected_fault_freq):
    report = {}

    report["statistical_comparison"] = compare_statistical_features(real_signals, synthetic_signals)

    freqs, real_psd, synth_psd, psd_corr = compare_spectral_characteristics(
        real_signals, synthetic_signals, fs
    )
    report["psd_correlation"] = psd_corr

    fault_freq_ratios = [
        check_fault_frequency_energy(s, fs, expected_fault_freq) for s in synthetic_signals
    ]
    report["mean_fault_frequency_energy_ratio"] = np.mean(fault_freq_ratios)

    return report
```

**Related Topics**

- Simulating sensor data for rare fault events using physics-based and injection methods
- Generative Adversarial Networks for synthetic sensor data
- Data augmentation strategies for limited fault data
- Physics based simulation tools for fault injection
- Evaluation metrics for imbalanced classification (precision, recall, F1, AUC-PR)
- Cross-validation strategies for time-series and asset-grouped data
- Model monitoring and drift detection in production predictive maintenance systems