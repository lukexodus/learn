## Two Dimensional CNNs on Time Frequency Representations

### Overview

Two-dimensional CNNs applied to time-frequency representations transform a 1D vibration or acoustic signal into a 2D image-like representation — most commonly a spectrogram, scalogram, or related time-frequency transform — and then apply standard 2D convolutional architectures originally developed for image classification. This approach leverages both the joint time-frequency information that many mechanical fault signatures naturally exhibit (energy concentrated in specific frequency bands that evolve over time) and the substantial architectural and transfer-learning maturity of 2D-CNN research from computer vision.

### Motivation: Why Time-Frequency Representations

**Key Points**

- **Fault signatures are often frequency-localized and time-varying**: Bearing defect frequencies, gear mesh frequencies, and their harmonics occupy characteristic frequency bands, and the energy in these bands can vary over time as a fault progresses — a joint time-frequency view captures both aspects simultaneously, which a purely time-domain (1D) or purely frequency-domain (FFT-only) representation cannot represent together.
- **Access to mature 2D-CNN architectures**: Converting the problem into an image-classification-like task allows direct application (or transfer learning) of well-established, extensively validated 2D-CNN architectures (ResNet, VGG, EfficientNet, etc.) originally developed and refined on large-scale image datasets.
- **Visual interpretability**: A spectrogram/scalogram is directly human-interpretable — a domain expert can visually inspect the time-frequency representation to sanity-check whether the transform is capturing expected fault-related frequency content, providing a diagnostic aid beyond what raw 1D CNN feature maps typically offer.

### Time-Frequency Transform Options

#### Short-Time Fourier Transform (STFT) / Spectrogram

Computes the Fourier transform over successive short, overlapping windows of the signal, producing a 2D representation with time on one axis and frequency on the other, with magnitude (or power) as pixel intensity.

$$\text{STFT}(t, f) = \left| \sum_{n} x[n] \cdot w[n - t] \cdot e^{-j 2\pi f n} \right|$$

where $w$ is a windowing function (e.g., Hann window).

**Key Points**

- **Fixed time-frequency resolution tradeoff**: The STFT window length imposes a fixed tradeoff between time resolution and frequency resolution (Heisenberg-Gabor uncertainty principle) — a shorter window gives better time localization but coarser frequency resolution, and vice versa; this tradeoff is fixed uniformly across the entire time-frequency plane, unlike wavelet-based alternatives.
- **Window size and overlap are key hyperparameters**: Selected based on the characteristic frequencies of interest (informed by known fault frequency formulas for bearings/gears) and the desired temporal resolution to track how fault energy evolves.

#### Continuous Wavelet Transform (CWT) / Scalogram

Decomposes the signal using wavelets at multiple scales, producing a time-scale (often converted to time-frequency) representation with adaptive resolution — finer time resolution at higher frequencies, finer frequency resolution at lower frequencies — in contrast to STFT's fixed resolution.

$$\text{CWT}(a, b) = \frac{1}{\sqrt{a}} \int x(t) \, \psi^*\left(\frac{t-b}{a}\right) dt$$

- The adaptive resolution property is often considered advantageous for vibration signals containing both transient, high-frequency impulsive events (well-localized in time, benefiting from CWT's fine time resolution at high frequency) and slower, lower-frequency trend components (benefiting from CWT's fine frequency resolution at low frequency).
- Wavelet family (Morlet, Mexican hat, Daubechies, etc.) is a meaningful design choice affecting what signal characteristics are emphasized in the resulting scalogram, generally selected based on similarity between the wavelet's shape and the expected fault-signature waveform shape.

#### Mel-Spectrogram (Acoustic Emission / Sound-Based Monitoring)

Applies a perceptually motivated frequency scale (Mel scale, originally developed for human auditory perception) to the standard spectrogram — most relevant when the sensing modality is acoustic (microphone-based monitoring) rather than accelerometer-based vibration, and there is some prior reason to expect perceptually-relevant frequency emphasis to align with diagnostically relevant frequency emphasis [Inference — this alignment should not be assumed without validation, since perceptual relevance and mechanical fault relevance are not guaranteed to coincide].

### 2D-CNN Architecture Adaptation

Once the input signal has been converted to a 2D time-frequency image, standard 2D-CNN building blocks apply directly:

- **Convolutional layers with 2D kernels**: Slide across both the time and frequency axes simultaneously, learning to detect local time-frequency patterns (e.g., a specific frequency band's energy pattern evolving over a specific time span).
- **Pooling layers**: Max or average pooling across time and/or frequency dimensions, sometimes applied asymmetrically (e.g., more aggressive pooling along frequency than time, or vice versa) depending on which axis contains less diagnostically important fine-grained detail for the specific task.
- **Transfer learning from pretrained vision models**: A time-frequency representation resembles a single-channel (or pseudo-RGB via colormap) image, permitting the use of architectures pretrained on large image datasets (e.g., ImageNet-pretrained ResNet or VGG) as a starting point, fine-tuned on the target vibration/fault dataset — a practical strategy for data-scarce PdM scenarios where training a deep 2D-CNN from scratch would be prone to overfitting.

### Comparison: STFT-Spectrogram vs. CWT-Scalogram vs. 1D-CNN

| Aspect | STFT Spectrogram + 2D-CNN | CWT Scalogram + 2D-CNN | 1D-CNN on Raw Signal |
| --- | --- | --- | --- |
| Time-frequency resolution | Fixed tradeoff (window-size dependent) | Adaptive (fine time res. at high freq, fine freq res. at low freq) | N/A (time-domain only) |
| Computational cost of transform | Lower (FFT-based) | Higher (continuous wavelet computation) | None (no transform step) |
| Transfer learning availability | High (standard image-like 2D input) | High (same image-like format) | Lower (1D architectures less pretrained-model-rich) |
| Interpretability of intermediate representation | High (visually inspectable spectrogram) | High (visually inspectable scalogram) | Lower (raw signal, less immediately interpretable) |
| Preprocessing complexity | Moderate | Higher (wavelet family/scale selection) | Lower (minimal preprocessing) |

### Architecture Diagram: STFT + 2D-CNN Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 260" font-family="Arial, sans-serif">
<text x="430" y="22" font-size="15" font-weight="bold" text-anchor="middle">Time-Frequency 2D-CNN Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="140" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="90" y="90" font-size="11" text-anchor="middle">Raw 1D Vibration</text>
<line x1="160" y1="85" x2="210" y2="85" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow6)" />
<rect x="210" y="55" width="140" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="280" y="80" font-size="11" text-anchor="middle">STFT / CWT</text>
<text x="280" y="95" font-size="10" text-anchor="middle">Transform</text>
<line x1="350" y1="85" x2="400" y2="85" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow6)" />
<rect x="400" y="45" width="150" height="80" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="475" y="70" font-size="11" text-anchor="middle">2D Time-Frequency</text>
<text x="475" y="85" font-size="11" text-anchor="middle">Representation</text>
<text x="475" y="102" font-size="9" text-anchor="middle">(spectrogram / scalogram)</text>
<line x1="550" y1="85" x2="600" y2="85" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow6)" />
<rect x="600" y="55" width="150" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="675" y="80" font-size="11" text-anchor="middle">2D-CNN</text>
<text x="675" y="95" font-size="10" text-anchor="middle">(optionally pretrained)</text>
<line x1="675" y1="115" x2="675" y2="155" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow6)" />
<rect x="575" y="155" width="200" height="45" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="675" y="182" font-size="11" text-anchor="middle">Fault Class Probabilities</text>
</svg>

### Example

```python
import torch
import torch.nn as nn
import torchaudio.transforms as T

class SpectrogramCNN(nn.Module):
    def __init__(self, n_classes=4, sample_rate=12000, n_fft=256, hop_length=64):
        super().__init__()
        # STFT-based spectrogram transform (differentiable, GPU-compatible)
        self.spectrogram = T.Spectrogram(n_fft=n_fft, hop_length=hop_length, power=2.0)
        self.to_db = T.AmplitudeToDB()

        self.conv_stack = nn.Sequential(
            nn.Conv2d(1, 16, kernel_size=3, padding=1),
            nn.BatchNorm2d(16),
            nn.ReLU(),
            nn.MaxPool2d(2),

            nn.Conv2d(16, 32, kernel_size=3, padding=1),
            nn.BatchNorm2d(32),
            nn.ReLU(),
            nn.MaxPool2d(2),

            nn.Conv2d(32, 64, kernel_size=3, padding=1),
            nn.BatchNorm2d(64),
            nn.ReLU(),
            nn.AdaptiveAvgPool2d((1, 1)),
        )
        self.classifier = nn.Sequential(
            nn.Dropout(0.5),
            nn.Linear(64, n_classes),
        )

    def forward(self, x):
        # x shape: (batch, signal_length) — raw 1D vibration signal
        spec = self.spectrogram(x)           # (batch, freq_bins, time_frames)
        spec_db = self.to_db(spec)
        spec_db = spec_db.unsqueeze(1)        # add channel dim: (batch, 1, freq, time)

        feat = self.conv_stack(spec_db)
        feat = feat.view(feat.size(0), -1)
        return self.classifier(feat)

model = SpectrogramCNN(n_classes=4, sample_rate=12000, n_fft=256, hop_length=64)
sample_input = torch.randn(16, 2048)  # batch=16, raw 2048-sample vibration segments
logits = model(sample_input)
print(f"Output logits shape: {logits.shape}")  # (16, 4)
```

### Mermaid: Transform Selection Flow

```mermaid
flowchart TD
    A[Raw vibration/acoustic signal] --> B{Fixed or adaptive time-frequency resolution needed?}
    B -->|Fixed acceptable, lower compute cost| C[STFT Spectrogram]
    B -->|Adaptive resolution preferred| D[Continuous Wavelet Transform / Scalogram]
    C --> E{Pretrained vision model transfer desired?}
    D --> E
    E -->|Yes, limited labeled data| F[Fine-tune pretrained 2D-CNN, e.g., ResNet]
    E -->|No, ample labeled data| G[Train 2D-CNN from scratch]
    F --> H[Evaluate with imbalance-aware metrics]
    G --> H
```

### Common Pitfalls

- Selecting STFT window size and overlap without reference to the known characteristic fault frequencies (informed by bearing/gear fault frequency formulas), resulting in a spectrogram with insufficient frequency resolution to distinguish the relevant fault-indicative frequency bands.
- Assuming a wavelet family or scale range is universally appropriate without validating that it captures the expected fault signature shape — an inappropriately chosen wavelet can produce a scalogram that obscures rather than highlights the diagnostically relevant time-frequency content.
- Applying ImageNet-pretrained model transfer learning without accounting for the substantial domain gap between natural images and time-frequency vibration representations — transfer learning can still be beneficial as a starting point for low-level feature initialization, but performance gains should be validated rather than assumed, and full fine-tuning (not just the final classification layer) is often necessary given the domain shift [Inference — the degree of benefit from vision-pretrained transfer learning is task- and dataset-dependent].
- Using a colormap conversion (e.g., mapping spectrogram magnitude to RGB via a perceptual colormap) without considering that this introduces a nonlinear, potentially information-lossy transformation before the 2D-CNN — a single-channel grayscale representation directly reflecting magnitude is often a more faithful and equally effective input choice for the network to learn from.
- Neglecting to verify that spectrogram/scalogram computation is applied consistently and correctly separated across train/validation/test splits, since global normalization statistics computed for the transform (if any) are subject to the same preprocessing leakage concerns as any other feature engineering step.

**Related Topics**

- One Dimensional CNNs for Vibration Signal Classification
- Wavelet Transform Feature Extraction for Vibration Analysis
- Multi Scale Feature Extraction Architectures
- Transfer Learning for Predictive Maintenance
- Evaluation Metrics for Imbalanced Fault Data