## Time Frequency Feature Extraction


### Overview

Time-frequency feature extraction refers to the process of computing quantitative, informative descriptors from time-frequency representations of a vibration signal — such as the spectrogram (from the Short-Time Fourier Transform), the scalogram (from the Wavelet Transform), or the Hilbert spectrum (from the Hilbert-Huang Transform) — for use as inputs to machine learning or deep learning models in predictive maintenance pipelines. Rather than feeding raw time-frequency matrices directly into a model (which is possible with certain deep learning architectures but often impractical or data-inefficient), feature extraction distills these representations into a compact, interpretable, and computationally efficient set of numerical descriptors that summarize how the signal's frequency content evolves over time.

### Motivation: From Time-Frequency Representations to Model Inputs

The techniques covered under time-frequency analysis — STFT, Wavelet Transform, and HHT — each produce a two-dimensional or multi-scale representation of a signal rather than a single scalar diagnosis. To make this information usable by classical machine learning models (which typically expect a fixed-length feature vector), or to reduce the dimensionality burden even for deep learning models, specific numerical features must be extracted that capture the diagnostically relevant structure within these representations: where energy is concentrated, how it moves over time, and how "impulsive" or "complex" the time-frequency pattern is.

### Feature Extraction Pipeline

```mermaid
flowchart TD
    A[Raw Vibration Signal] --> B[Time-Frequency Transform: STFT / CWT / HHT]
    B --> C[Time-Frequency Representation: Spectrogram / Scalogram / Hilbert Spectrum]
    C --> D[Statistical Feature Extraction]
    C --> E[Energy-Based Feature Extraction]
    C --> F[Entropy-Based Feature Extraction]
    C --> G[Image-Based Feature Extraction]
    D --> H[Feature Vector]
    E --> H
    F --> H
    G --> H
    H --> I[Feature Selection / Dimensionality Reduction]
    I --> J[Machine Learning Classifier or RUL Model]
```

### Categories of Time-Frequency Features

#### 1. Statistical (Moment-Based) Features

Computed either globally over the full time-frequency matrix, or per time-frame/frequency-band, these describe the distribution shape of energy:

- **Mean and variance** of coefficient magnitudes within a band or frame.
- **Skewness**: Asymmetry of the energy distribution; often elevated in the presence of impulsive fault transients.
- **Kurtosis**: Peakedness of the distribution; a classical impulsiveness indicator, since a signal with sharp, rare, high-amplitude transients (like a bearing impact) yields high kurtosis, while a smooth, Gaussian-like signal yields a kurtosis near 3.
- **Crest factor** (of the time-domain envelope derived from a band): Ratio of peak amplitude to RMS amplitude.

#### 2. Energy-Based Features

- **Sub-band energy**: The Wavelet Packet Decomposition-style tree of frequency bands allows energy to be computed per band; the relative distribution of energy across bands (an "energy fingerprint") is a common and effective feature set for fault classification.
- **Marginal spectrum energy** (from HHT): Integrating the Hilbert spectrum over time yields a marginal spectrum whose energy distribution across frequency bins serves as a feature analogous to a power spectral density, but derived from instantaneous frequency rather than a fixed-window FFT.
- **Instantaneous energy**: Tracking how total signal energy (rather than its frequency distribution) changes moment-to-moment, useful for detecting transient bursts.

#### 3. Entropy-Based Features

Entropy features quantify the complexity, disorder, or concentration of energy in a time-frequency representation, and are widely used because they are often more robust to noise than raw peak-amplitude features:

$$H = -\sum_{i} p_i \log(p_i)$$

where $p_i$ is the normalized energy in the $i$-th time-frequency bin (such that $\sum_i p_i = 1$).

- **Shannon entropy**: The general form above, applied to a spectrogram, scalogram, or wavelet packet energy distribution.
- **Wavelet energy entropy**: Shannon entropy computed specifically over the energy distribution across wavelet decomposition sub-bands, commonly used to quantify how concentrated vs. spread-out a fault's energy is across frequency scales.
- **Permutation entropy**: A complexity measure based on the relative ordering of values in a time series, robust to noise and sometimes applied directly to IMFs from EMD as a complementary nonlinear feature.

[Inference] Entropy-based features are often favored in early-fault-detection contexts precisely because a developing fault tends to concentrate energy into fewer time-frequency bins (reducing entropy) relative to a healthy baseline's more broadly distributed vibration energy, making entropy trend a sensitive early indicator even before a fault frequency peak becomes clearly visible by eye.

#### 4. Instantaneous Frequency and Amplitude Features (from HHT)

- **Mean instantaneous frequency** per IMF, and its variance over time (tracking frequency drift).
- **Instantaneous amplitude statistics** per IMF (mean, peak, variance), used to detect amplitude-modulation patterns characteristic of certain fault types.
- **IMF energy ratio**: The proportion of total signal energy contained in each IMF, used as a feature vector describing how energy is distributed across the adaptively derived oscillatory modes.

#### 5. Image-Based (Texture) Features

Since a spectrogram or scalogram can be treated as a 2D image, image-processing-derived texture features are sometimes extracted directly:

- **Gray-Level Co-occurrence Matrix (GLCM) features**: Contrast, homogeneity, energy, and correlation, quantifying the texture pattern of the time-frequency image.
- **Local Binary Patterns (LBP)**: Encoding local intensity relationships, used to characterize fine-grained texture differences between healthy and faulty condition spectrograms.
- **Ridge/edge features**: Detecting and quantifying prominent trajectories (such as an order tracking ridge or a transient impact edge) within the time-frequency image.

### Practical Implementation (Python)

```python
import numpy as np
from scipy.signal import stft
from scipy.stats import kurtosis, skew

def extract_spectrogram_features(signal, fs, nperseg=1024):
    """
    Extract statistical, energy, and entropy features from
    the STFT spectrogram of a vibration signal.
    """
    freqs, times, Zxx = stft(signal, fs=fs, nperseg=nperseg)
    magnitude = np.abs(Zxx)
    power = magnitude ** 2

    features = {}

    # Statistical features (over entire time-frequency matrix)
    features['mean_magnitude'] = np.mean(magnitude)
    features['std_magnitude'] = np.std(magnitude)
    features['kurtosis'] = kurtosis(magnitude.flatten())
    features['skewness'] = skew(magnitude.flatten())

    # Energy-based features: per-frequency-band energy
    n_bands = 8
    band_edges = np.linspace(0, power.shape[0], n_bands + 1, dtype=int)
    band_energies = [
        np.sum(power[band_edges[i]:band_edges[i + 1], :])
        for i in range(n_bands)
    ]
    total_energy = np.sum(band_energies) + 1e-12
    for i, e in enumerate(band_energies):
        features[f'band_{i}_energy_ratio'] = e / total_energy

    # Shannon entropy over normalized energy distribution
    p = power.flatten() / (np.sum(power) + 1e-12)
    p = p[p > 0]
    features['shannon_entropy'] = -np.sum(p * np.log(p))

    return features

# Example usage
# features = extract_spectrogram_features(vib_signal, fs=25600)
```

[Unverified] The 8-band split used above is an arbitrary, generic default for illustration; in practice, sub-band boundaries are typically chosen to align with known kinematic frequencies (bearing fault frequencies, gear mesh frequency and its sidebands) or determined via Wavelet Packet Decomposition's natural dyadic bands, rather than an evenly spaced generic split.

### Feature Selection and Dimensionality Reduction

Time-frequency feature extraction commonly produces high-dimensional feature vectors (particularly when combining statistical, energy, and entropy features across multiple sub-bands and multiple decomposition methods). Standard dimensionality reduction and feature selection techniques are typically applied before model training:

| Technique | Purpose |
| --- | --- |
| Principal Component Analysis (PCA) | Linear dimensionality reduction, capturing maximum variance directions |
| Correlation-based / Mutual Information filtering | Removing redundant or uninformative features prior to model training |
| Recursive Feature Elimination | Iteratively removing least-important features based on a trained model's importance ranking |
| Autoencoders | Nonlinear dimensionality reduction, learning a compressed latent representation |

### Applications in Predictive Maintenance

- **Classical machine learning fault classifiers**: Extracted feature vectors (e.g., kurtosis, band energies, entropy) are used as inputs to models such as Support Vector Machines, Random Forests, or Gradient Boosted Trees for fault-type classification.
- **Remaining Useful Life (RUL) estimation**: Trending selected features (e.g., sub-band energy ratio, entropy) over the operational life of a component provides degradation trajectories used to fit or train RUL prediction models.
- **Condition indicator dashboards**: A small, interpretable feature set (e.g., kurtosis, crest factor, entropy) is often preferred in industrial condition monitoring systems over raw spectrogram data, since it is easier for maintenance personnel to interpret and set alarm thresholds against.
- **Input reduction for deep learning**: Even when a deep learning model ultimately processes the full spectrogram or scalogram image, extracted scalar features are sometimes concatenated with learned convolutional features to inject domain-specific prior knowledge into the model.

### Classical Time-Frequency Features vs. End-to-End Deep Learning

| Aspect | Extracted Feature Vectors | End-to-End Deep Learning on Raw Time-Frequency Images |
| --- | --- | --- |
| Interpretability | High — each feature has a clear physical meaning | Low — learned representations are often opaque |
| Data requirements | Lower — works reasonably with smaller labeled datasets | Higher — typically requires larger labeled datasets for good generalization |
| Domain knowledge dependency | High — feature selection benefits from knowing relevant kinematic frequencies | Lower — network can in principle learn relevant patterns automatically |
| Computational cost at inference | Low | Higher, especially for large CNN/Transformer architectures |

[Inference] In practice, many industrial predictive maintenance pipelines combine both approaches: using engineered time-frequency features for real-time condition indicators and alarm thresholds, while reserving deep learning on raw representations for more complex multi-class fault diagnosis tasks where sufficient labeled data is available.

### Limitations

- Feature engineering requires domain expertise to select statistically and physically meaningful features; a poorly chosen feature set can fail to capture the actual fault-discriminative information present in the time-frequency representation.
- Many time-frequency features (e.g., kurtosis, entropy) are sensitive to signal length, windowing parameters, and preprocessing choices, so consistent extraction settings are needed for valid comparison across time or across machines.
- High-dimensional feature sets risk overfitting when training data (labeled fault examples) is limited, making feature selection or dimensionality reduction an important accompanying step rather than an optional one.
- [Inference] Features validated on one machine type or fault mode do not necessarily transfer well to a different machine geometry or operating regime without re-validation, since the physical relationship between a given feature and fault severity can be machine-specific.

### Next Steps

- Feature Selection Techniques for High-Dimensional Vibration Feature Sets
- Convolutional Neural Networks for End-to-End Spectrogram/Scalogram Classification
- Remaining Useful Life (RUL) Estimation Using Trended Condition Indicators
- Transfer Learning Across Machine Types and Operating Conditions
- Wavelet Packet Decomposition for Sub-Band Energy Feature Extraction