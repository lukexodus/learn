## Data Augmentation for Vibration Signals

### Overview

Data augmentation for vibration signals generates additional synthetic or transformed training examples from existing labeled vibration data, addressing the labeled data scarcity that characterizes most predictive maintenance fault diagnosis datasets — fault events, particularly specific rare fault subtypes, are inherently limited in quantity relative to what deep learning architectures typically require to train robustly without overfitting. Effective augmentation strategies for vibration signals must respect the underlying physical and signal-processing characteristics of the data, since naively applying augmentation techniques designed for other domains (e.g., natural images) can produce physically implausible signals that do not improve, or actively harm, model generalization.

### Why Augmentation Is Especially Important for Vibration Fault Diagnosis

**Key Points**

- **Severe class imbalance compounds data scarcity**: Not only is total labeled fault data limited, but specific fault subtypes are typically represented even more sparsely, making augmentation particularly valuable for underrepresented fault classes rather than uniformly across all classes.
- **Run-to-failure data collection is expensive and slow**: Generating genuinely new labeled fault examples typically requires either waiting for natural failures to occur or deliberately inducing controlled failures in test rigs, both of which are costly and time-consuming relative to the data volumes deep learning architectures benefit from.
- **Overlapping windowing as implicit augmentation**: As noted under One Dimensional CNNs for Vibration Signal Classification, segmenting long raw recordings into overlapping windows is itself a foundational augmentation strategy, though it must be paired with leakage-aware splitting (no window from the same original recording appearing in both train and validation sets) to avoid inflating validation performance artificially.

### Time-Domain Augmentation Techniques

#### Additive Noise Injection

Adds synthetic noise (commonly Gaussian) to the raw signal, simulating realistic sensor noise variation and encouraging the model to learn noise-robust features rather than overfitting to exact training-signal noise characteristics.

$$x_{\text{aug}} = x + \epsilon, \quad \epsilon \sim \mathcal{N}(0, \sigma^2)$$

- Noise magnitude $\sigma$ should be calibrated to realistic sensor noise levels (informed by sensor specifications where available) — excessive noise can degrade genuine fault-signature information, while insufficient noise provides limited augmentation benefit, directly paralleling the noise-level calibration concern discussed under Model Robustness Testing.

#### Time Shifting / Random Cropping

Shifts the signal window's start position (or, equivalently, randomly crops a fixed-length window from a longer recording at varying offsets), exploiting the fact that fault signatures are not tied to a specific phase or absolute time position within a measurement — directly related to the translation-invariance property that motivates convolutional architectures in the first place.

#### Amplitude Scaling

Multiplies the signal by a random scale factor, simulating variation in sensor sensitivity, mounting conditions, or operating load that can affect overall signal amplitude without altering the underlying fault-characteristic frequency content:

$$x_{\text{aug}} = \alpha \cdot x, \quad \alpha \sim \mathcal{U}(a_{\min}, a_{\max})$$

#### Time Stretching / Warping

Slightly stretches or compresses the signal along the time axis, simulating minor variation in rotational speed — must be applied cautiously, since fault-characteristic frequencies are directly tied to rotational speed, and excessive time warping can shift genuine fault frequencies outside the range the model has learned to associate with that fault type, potentially degrading rather than improving training signal quality.

#### Signal Mixing (Mixup-Style Augmentation)

Adapts the Mixup technique (originally developed for image classification) to vibration signals: creates synthetic training examples as a weighted linear combination of two signals and their corresponding labels.

$$x_{\text{mix}} = \lambda x_i + (1-\lambda) x_j, \qquad y_{\text{mix}} = \lambda y_i + (1-\lambda) y_j$$

- Physical interpretability of a mixed vibration signal is less straightforward than for mixed images, since combining two distinct fault signatures does not necessarily correspond to any physically realizable machine state — this technique's benefit for vibration data should be validated empirically rather than assumed to transfer directly from its demonstrated effectiveness in image classification [Inference — Mixup's effectiveness for vibration/time-series data is an active area of research rather than an established, universally validated result].

### Frequency-Domain Augmentation Techniques

#### Frequency Masking

Applied to a spectrogram or other time-frequency representation (relevant to the 2D-CNN approaches covered under Two Dimensional CNNs on Time Frequency Representations), randomly masks contiguous frequency bands, encouraging the model to not over-rely on any single narrow frequency band and instead learn more distributed, robust fault-indicative representations — adapted from the SpecAugment technique originally developed for speech recognition spectrograms.

#### Time Masking

Analogous to frequency masking but applied along the time axis of a spectrogram, randomly masking contiguous time frames — encourages robustness to transient occlusion or missing temporal segments.

#### Frequency Shifting

Applies a small random shift to the frequency axis of a spectrogram/scalogram representation — must be used cautiously for the same reason as time stretching in the time domain, since it risks shifting fault-characteristic frequencies away from physically meaningful values if applied excessively.

### Generative and Synthetic Augmentation Approaches

#### Generative Adversarial Networks (GANs) for Synthetic Vibration Data

Trains a generative model to produce synthetic vibration signals resembling the statistical characteristics of real fault-class examples, used to supplement especially scarce fault subtype data — an active area of PdM research, though synthetic data quality and its genuine contribution to downstream classifier generalization (versus simply overfitting to GAN-specific artifacts) require careful empirical validation rather than assumption [Inference — GAN-based augmentation benefit for vibration fault diagnosis is dataset- and implementation-specific, and should be validated against held-out real fault data rather than assumed from GAN training loss convergence alone].

#### Physics-Based Synthetic Signal Generation

Rather than purely data-driven generative approaches, some augmentation strategies generate synthetic fault signals using physics-based models of known fault mechanisms (e.g., simulating characteristic bearing defect impulse trains at known fault frequencies, combined with realistic noise), providing a physically grounded alternative to purely statistical generative methods — particularly valuable when real fault examples of a specific rare subtype are essentially unavailable, though the fidelity of the physics-based simulation to real-world signal complexity is itself a validation consideration.

### Comparison Table

| Technique | Domain | Physical Plausibility Risk | Primary Benefit |
| --- | --- | --- | --- |
| Additive noise injection | Time | Low (if noise level calibrated) | Noise robustness |
| Time shifting / cropping | Time | Very low | Translation invariance reinforcement |
| Amplitude scaling | Time | Low | Robustness to sensitivity/mounting variation |
| Time stretching / warping | Time | Moderate–High (fault frequency shift risk) | Simulated rotational speed variation |
| Signal mixing (Mixup) | Time | Moderate (physical interpretability unclear) | Regularization, decision boundary smoothing |
| Frequency masking | Time-frequency | Low | Robustness to single-band over-reliance |
| Time masking | Time-frequency | Low | Robustness to transient occlusion |
| Frequency shifting | Time-frequency | Moderate–High (fault frequency shift risk) | Simulated frequency variation |
| GAN-based synthesis | Either | Variable (requires validation) | Addresses severe data scarcity for rare classes |
| Physics-based synthesis | Time | Low (if physics model accurate) | Physically grounded rare-class augmentation |

### Mermaid: Augmentation Strategy Selection

```mermaid
flowchart TD
    A[Limited labeled vibration fault data] --> B{Input representation}
    B -->|Raw time-domain signal| C[Time-domain augmentation: noise, shift, scale]
    B -->|Spectrogram/scalogram| D[Frequency-domain augmentation: freq/time masking]
    C --> E{Rotational speed variation physically plausible?}
    D --> E
    E -->|Yes, cautiously| F[Consider time stretching / frequency shifting]
    E -->|No, avoid frequency distortion| G[Skip stretching/shifting augmentations]
    F --> H{Specific fault subtype severely underrepresented?}
    G --> H
    H -->|Yes| I{Physics model of fault available?}
    H -->|No| J[Standard augmentation pipeline sufficient]
    I -->|Yes| K[Physics-based synthetic signal generation]
    I -->|No| L[Consider GAN-based synthesis, validate carefully]
```

### Example

```python
import numpy as np

def augment_vibration_signal(x, sample_rate, augmentation_type, **kwargs):
    """Apply a single augmentation to a 1D vibration signal."""
    if augmentation_type == "noise":
        sigma = kwargs.get("sigma", 0.02 * np.std(x))
        return x + np.random.normal(0, sigma, size=x.shape)

    elif augmentation_type == "amplitude_scale":
        alpha = np.random.uniform(kwargs.get("min_scale", 0.9), kwargs.get("max_scale", 1.1))
        return alpha * x

    elif augmentation_type == "time_shift":
        max_shift = kwargs.get("max_shift", len(x) // 10)
        shift = np.random.randint(-max_shift, max_shift)
        return np.roll(x, shift)

    elif augmentation_type == "random_crop":
        crop_len = kwargs.get("crop_len", len(x) // 2)
        start = np.random.randint(0, len(x) - crop_len)
        return x[start:start + crop_len]

    else:
        raise ValueError(f"Unknown augmentation type: {augmentation_type}")


def mixup_signals(x1, y1, x2, y2, alpha=0.2):
    """Mixup augmentation for vibration signals (use cautiously; validate benefit empirically)."""
    lam = np.random.beta(alpha, alpha)
    x_mixed = lam * x1 + (1 - lam) * x2
    y_mixed = lam * y1 + (1 - lam) * y2
    return x_mixed, y_mixed


# Example augmentation pipeline for a single training batch
def augment_batch(signals, labels, sample_rate, augmentation_prob=0.5):
    augmented_signals = []
    for x in signals:
        if np.random.random() < augmentation_prob:
            aug_type = np.random.choice(["noise", "amplitude_scale", "time_shift"])
            x = augment_vibration_signal(x, sample_rate, aug_type)
        augmented_signals.append(x)
    return np.array(augmented_signals), labels
```

### Common Pitfalls

- Applying time stretching or frequency shifting aggressively enough to shift known fault-characteristic frequencies (bearing defect frequencies, gear mesh frequencies) outside their physically meaningful range, generating training examples with mislabeled or physically implausible fault signatures.
- Augmenting overlapping windows from the same original recording and then splitting the resulting augmented examples across train/validation sets, compounding the group leakage risk already present in overlapping-window segmentation with an additional layer of near-duplicate augmented examples crossing the split boundary.
- Applying Mixup or signal-mixing augmentation to vibration data without validating that the resulting synthetic signals and interpolated labels provide genuine training benefit — physical plausibility concerns specific to vibration signals (unlike natural images) warrant this empirical check rather than direct technique transfer.
- Over-augmenting a class that is already well-represented while under-augmenting genuinely scarce fault subtypes, failing to address the class imbalance that augmentation is often specifically intended to help mitigate — augmentation intensity should typically be class-aware rather than applied uniformly.
- Trusting GAN-generated synthetic vibration signals without rigorous validation against real held-out fault data, since a classifier can appear to perform well on GAN-augmented training data while the GAN itself has learned artifacts that do not reflect genuine fault physics, producing a false sense of improved generalization.

**Related Topics**

- One Dimensional CNNs for Vibration Signal Classification
- Two Dimensional CNNs on Time Frequency Representations
- Evaluation Metrics for Imbalanced Fault Data
- Avoiding Data Leakage in Model Evaluation
- Model Robustness Testing