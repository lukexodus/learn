## Data Augmentation Strategies for Limited Fault Data


### Overview

Data augmentation strategies expand a limited pool of labeled fault examples into a larger, more diverse training set by applying transformations that preserve the underlying fault characteristics while introducing controlled variation. Unlike full synthesis (physics-based simulation or generative models covered separately), augmentation typically operates directly on existing real fault signals, making it a lower-effort, complementary technique for addressing the class imbalance and data scarcity that define most predictive maintenance datasets.

### Role in the Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A[Limited Real Fault Examples] --> B{Augmentation Strategy}
    B --> C[Time-Domain Transformations]
    B --> D[Frequency-Domain Transformations]
    B --> E[Statistical Resampling Methods]
    B --> F[Mixing-Based Augmentation]
    C --> G[Expanded Training Dataset]
    D --> G
    E --> G
    F --> G
    G --> H[Model Training]
    H --> I[Validation on Untouched Real Fault Holdout]
```

### Time-Domain Augmentation Techniques

**Key Points**

- **Jittering (noise injection)** — adding small amounts of Gaussian noise to a real signal simulates natural sensor measurement variation without altering the underlying fault characteristic
- **Time warping** — locally stretching or compressing segments of the time series simulates variation in operating speed or sampling timing
- **Window slicing** — extracting multiple overlapping sub-windows from a longer real fault recording multiplies the number of training examples derived from a single event
- **Magnitude scaling** — multiplying the signal by a random scale factor simulates variation in fault severity or sensor sensitivity
- **Time shifting** — circularly shifting the signal in time helps the model generalize to fault onset occurring at different points within a fixed-length observation window

```python
import numpy as np

def jitter(signal, noise_std=0.02):
    return signal + np.random.normal(0, noise_std, size=signal.shape)

def magnitude_scale(signal, scale_range=(0.8, 1.2)):
    scale = np.random.uniform(*scale_range)
    return signal * scale

def time_shift(signal, max_shift_fraction=0.1):
    max_shift = int(len(signal) * max_shift_fraction)
    shift = np.random.randint(-max_shift, max_shift)
    return np.roll(signal, shift)

def window_slice(signal, window_size, num_slices):
    max_start = len(signal) - window_size
    starts = np.random.randint(0, max_start, size=num_slices)
    return [signal[s:s + window_size] for s in starts]
```

**Time warping implementation:**

```python
from scipy.interpolate import interp1d

def time_warp(signal, warp_factor_range=(0.9, 1.1)):
    warp_factor = np.random.uniform(*warp_factor_range)
    original_indices = np.arange(len(signal))
    warped_length = int(len(signal) * warp_factor)
    warped_indices = np.linspace(0, len(signal) - 1, warped_length)

    interpolator = interp1d(original_indices, signal, kind="linear")
    warped_signal = interpolator(warped_indices)

    # Resample back to original length
    resample_indices = np.linspace(0, warped_length - 1, len(signal))
    resample_interpolator = interp1d(np.arange(warped_length), warped_signal, kind="linear")
    return resample_interpolator(resample_indices)
```

### Frequency-Domain Augmentation Techniques

Because many predictive maintenance features rely on spectral characteristics, augmentation methods that operate directly in the frequency domain can better preserve the fault signatures that classical time-domain methods might inadvertently distort.

```python
def frequency_masking(signal, fs, mask_width_hz=50, num_masks=2):
    fft_vals = np.fft.rfft(signal)
    freqs = np.fft.rfftfreq(len(signal), d=1/fs)

    for _ in range(num_masks):
        center_freq = np.random.uniform(freqs.min(), freqs.max())
        mask_indices = np.where(np.abs(freqs - center_freq) < mask_width_hz / 2)[0]
        fft_vals[mask_indices] = 0

    return np.fft.irfft(fft_vals, n=len(signal))

def spectral_noise_injection(signal, fs, noise_level=0.05):
    fft_vals = np.fft.rfft(signal)
    magnitude = np.abs(fft_vals)
    phase = np.angle(fft_vals)

    noisy_magnitude = magnitude * (1 + np.random.normal(0, noise_level, size=magnitude.shape))
    noisy_fft = noisy_magnitude * np.exp(1j * phase)
    return np.fft.irfft(noisy_fft, n=len(signal))
```

**Key Points**

- **Frequency masking** — zeroing out narrow frequency bands (inspired by SpecAugment, originally developed for speech spectrograms) encourages the model to rely on multiple spectral features rather than overfitting to a single narrow band
- **Spectral noise injection** — perturbing FFT magnitude while preserving phase introduces realistic-looking spectral variation without disrupting the overall harmonic structure of rotating-machinery signals
- Care should be taken when masking frequencies that overlap with known physically meaningful fault frequencies (e.g., bearing defect frequencies), since excessive masking near these bands could remove the very signal the model needs to learn

### Statistical Resampling for Class Imbalance

Beyond direct signal transformation, statistical resampling techniques address class imbalance at the dataset level, often applied to extracted feature vectors rather than raw signals.

**SMOTE (Synthetic Minority Over-sampling Technique)** generates synthetic minority-class examples by interpolating between existing minority-class samples in feature space:

```python
from imblearn.over_sampling import SMOTE

X_train, y_train = extracted_features, fault_labels  # feature vectors, not raw signals

smote = SMOTE(sampling_strategy="auto", k_neighbors=5, random_state=42)
X_resampled, y_resampled = smote.fit_resample(X_train, y_train)
```

$$x_{new} = x_i + \lambda (x_{zi} - x_i), \quad \lambda \in [0, 1]$$

Where $x_i$ is a minority-class sample and $x_{zi}$ is one of its $k$ nearest minority-class neighbors; SMOTE interpolates linearly between them in feature space.

**Key Points**

- SMOTE and its variants (Borderline-SMOTE, ADASYN) operate on extracted feature representations rather than raw time-series signals, making them most directly applicable to classical ML pipelines (Random Forest, XGBoost, SVM) trained on engineered features
- Applying SMOTE directly to raw high-dimensional time-series data is less common and generally less effective, since linear interpolation between raw waveforms may not produce physically plausible synthetic signals
- **Class weighting** as an alternative to resampling avoids generating synthetic samples altogether, instead adjusting the loss function to penalize misclassification of minority-class examples more heavily; this is often simpler to implement correctly for deep learning models trained directly on raw or windowed signals

```python
from sklearn.utils.class_weight import compute_class_weight
import numpy as np

class_weights = compute_class_weight(
    class_weight="balanced", classes=np.unique(y_train), y=y_train
)
class_weight_dict = dict(enumerate(class_weights))

# Used directly in model.fit(class_weight=class_weight_dict) for Keras,
# or passed as a weight tensor to nn.CrossEntropyLoss in PyTorch
```

### Mixing-Based Augmentation

**Mixup** and its time-series adaptations create synthetic training examples by linearly combining pairs of existing signals and their labels:

```python
def mixup(signal_a, signal_b, label_a, label_b, alpha=0.2):
    lam = np.random.beta(alpha, alpha)
    mixed_signal = lam * signal_a + (1 - lam) * signal_b
    mixed_label = lam * label_a + (1 - lam) * label_b
    return mixed_signal, mixed_label
```

[Inference] Mixup-style augmentation is well-established for image classification and increasingly explored for time-series tasks, but its effectiveness for vibration/sensor fault classification specifically depends on whether linear combinations of two physically distinct fault signals produce a meaningfully interpretable intermediate class; this should be validated empirically for a given dataset and fault taxonomy rather than assumed to transfer directly from image-domain results.

### Combining Real-Signal Augmentation with Synthetic Generation

```mermaid
flowchart LR
    A[Limited Real Fault Signals] --> B[Direct Augmentation - Jitter, Warp, Mask]
    A --> C[Feature-Level Resampling - SMOTE]
    A --> D[Physics-Based Simulation]
    A --> E[Generative Models - GAN/VAE]
    B --> F[Augmented Training Pool]
    C --> F
    D --> F
    E --> F
    F --> G[Model Training]
    G --> H[Validation Against Untouched Real Holdout]
```

Data augmentation strategies covered here are generally lower-effort and faster to implement than physics-based simulation or generative modeling approaches, and are commonly used as a first-line technique before investing in the greater engineering effort required for full synthetic data generation. In practice, these approaches are often combined: real signal augmentation expands variation within known examples, while physics-based or generative synthesis fills in entirely unseen fault severities or combinations.

### Augmentation Strategy Selection by Model Type

| Model Type | Recommended Augmentation Approach |
| --- | --- |
| Classical ML on engineered features (Random Forest, XGBoost, SVM) | SMOTE/ADASYN on feature vectors, class weighting |
| Deep learning on raw/windowed signals (CNN, LSTM) | Jittering, time warping, window slicing, frequency masking |
| Spectrogram-based CNN (treating time-frequency as image) | Frequency masking, time masking (SpecAugment-style), mixup |
| RUL regression models | Time warping and magnitude scaling to simulate varied degradation rates, applied consistently with corresponding label adjustment |

### Validating Augmentation Effectiveness

**Key Points**

- **Ablation testing** — train models with and without each augmentation technique and compare validation performance on a fixed, untouched real-data holdout set, to confirm that a given augmentation actually improves generalization rather than adding noise
- **Physical plausibility review** — for domain-specific augmentations (frequency masking near bearing fault frequencies, time warping magnitude), confirm that the transformation does not remove or distort the physical signal characteristics the model needs to learn
- **Avoid data leakage during augmentation**: augmented versions of a signal must remain entirely within either the training or validation split, never split across both, since near-duplicate augmented copies leaking into validation would produce artificially inflated performance estimates

### Common Pitfalls

- **Over-augmenting to the point of label corruption**: aggressive time warping, magnitude scaling, or mixing can transform a fault signal beyond physical plausibility, or blend two distinct fault types into an ambiguous synthetic example that confuses rather than helps the model
- **Applying augmentation inconsistently between train and test**: augmentation should be applied only to the training set; test/validation data should remain unaltered real signals to provide an unbiased estimate of real-world performance
- **Ignoring domain-specific frequency content when frequency masking**: masking bands that overlap with known fault-characteristic frequencies (bearing defect frequencies, gear mesh frequency) can inadvertently remove the exact signal the model needs to detect the fault
- **Treating SMOTE as a universal solution**: SMOTE operates on the assumption that linear interpolation between minority-class feature vectors produces valid intermediate examples, which may not hold for highly non-linear or discontinuous fault feature spaces
- **Neglecting to check for near-duplicate leakage**: window slicing or jittering can produce augmented examples nearly identical to each other; ensuring augmented variants of the same source signal stay within a single data split is essential to avoid inflated validation metrics

### Common Pitfalls: Class Imbalance Handling in General

- **Optimizing for accuracy on imbalanced data**: a model predicting "healthy" for every sample can achieve high accuracy on a dataset where failures are rare, while providing no operational value; precision, recall, F1, and AUC-PR are more appropriate metrics to track alongside augmentation experiments
- **Resampling before train/test split**: applying SMOTE or other resampling to the full dataset before splitting into train and test sets leaks synthetic information derived from test-set examples into training, inflating apparent performance

### Related Topics

- Simulating sensor data for rare fault events using physics-based and injection methods
- Generative Adversarial Networks for synthetic sensor data
- Class imbalance evaluation metrics (precision, recall, F1, AUC-PR)
- Feature engineering and extraction from vibration and sensor signals
- Cross-validation strategies for time-series and asset-grouped data
- Transfer learning for leveraging data from similar equipment across a fleet
- Physics-based simulation tools for fault injection