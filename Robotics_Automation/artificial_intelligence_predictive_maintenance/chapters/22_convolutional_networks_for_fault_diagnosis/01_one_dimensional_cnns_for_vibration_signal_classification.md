## One Dimensional CNNs for Vibration Signal Classification

### Overview

One-dimensional Convolutional Neural Networks (1D-CNNs) apply convolutional filters directly along the temporal axis of vibration signals, learning to detect discriminative local waveform patterns associated with specific fault types without requiring extensive hand-crafted feature engineering. This end-to-end approach — feeding raw or lightly preprocessed vibration signals directly into the network — has become a standard deep learning baseline for bearing, gearbox, and rotating-machinery fault diagnosis, complementing or replacing classical pipelines based on manually engineered statistical and spectral features.

### Why 1D-CNNs Suit Vibration Signals

**Key Points**

- **Translation invariance**: A convolutional filter learns to detect a characteristic waveform shape (e.g., an impulsive bearing defect signature) regardless of its exact temporal position within the input window — directly matching the physical reality that fault-induced impulses can occur at varying phase offsets across measurement windows.
- **Local receptive field matches local fault signatures**: Many mechanical fault signatures (bearing defect impacts, gear tooth engagement anomalies) manifest as localized waveform events rather than global signal properties, aligning naturally with the local connectivity of convolutional filters.
- **End-to-end feature learning**: 1D-CNNs can learn discriminative features directly from raw vibration data, reducing dependence on manually engineered features (RMS, kurtosis, crest factor, spectral energy in specific bands) that require domain expertise to design and may not capture all discriminative information present in the raw signal.
- **Computational efficiency**: Convolution operations are highly parallelizable and computationally efficient relative to recurrent alternatives, and 1D-CNNs are generally lighter-weight than 2D-CNN approaches operating on spectrogram representations of the same signal.

### Core Architecture Components

#### Convolutional Layers

Apply learnable filters that slide across the temporal dimension of the input signal, each filter producing a feature map highlighting where its learned pattern is detected:

$$y_t^{(l)} = \sigma\left(\sum_{k=0}^{K-1} w_k^{(l)} \cdot x_{t+k}^{(l-1)} + b^{(l)}\right)$$

where $K$ is the kernel size, $l$ indexes the layer, and $\sigma$ is a nonlinear activation function (commonly ReLU).

- **Kernel size selection**: Larger kernels capture broader local patterns (useful for lower-frequency signal components or longer transient events) while smaller kernels capture fine-grained, high-frequency local detail — this is a task-specific hyperparameter typically tuned against validation performance, though larger first-layer kernels are commonly used to capture broad initial signal structure before progressively narrower kernels refine detail in deeper layers.
- **Stride**: Controls how far the filter moves between applications; stride greater than 1 reduces output sequence length (acting as an implicit downsampling operation alongside feature extraction).
- **Number of filters (channels)**: Determines how many distinct local patterns each layer can simultaneously detect; typically increases with network depth, allowing deeper layers to combine simpler shallow-layer patterns into more complex, higher-level fault-indicative representations.

#### Pooling Layers

Reduce temporal resolution while retaining the most salient activation within each pooling window, providing translation invariance to small temporal shifts and reducing computational cost in subsequent layers.

- **Max pooling**: Retains the maximum activation within each window — commonly preferred for fault detection since it preserves the strongest evidence of a detected pattern (e.g., a peak impulse response) rather than averaging it out.
- **Average pooling**: Retains the mean activation within each window — smooths the signal representation, sometimes preferred in later network stages or for global feature aggregation.
- **Global pooling**: Applied at the network's final stage, collapsing the entire remaining temporal dimension into a single value per channel, producing a fixed-length representation suitable for classification regardless of input length variation.

#### Batch Normalization

Normalizes layer activations across the batch dimension during training, stabilizing and accelerating convergence, and is standard practice in most modern 1D-CNN architectures for vibration classification — typically applied after convolution and before activation.

#### Fully Connected Classification Head

Following the convolutional feature extraction stages, one or more fully connected layers map the extracted (typically globally pooled) feature representation to class logits, followed by a softmax activation for multi-class fault type classification.

### Typical 1D-CNN Architecture for Bearing Fault Classification

A representative architecture pattern, consistent with widely used configurations in the vibration-based fault diagnosis literature:



```
Input (raw vibration signal, length L)
  → Conv1D (wide kernel, e.g., 64) + BatchNorm + ReLU + MaxPool
  → Conv1D (moderate kernel, e.g., 16) + BatchNorm + ReLU + MaxPool
  → Conv1D (narrow kernel, e.g., 3) + BatchNorm + ReLU + MaxPool
  → Global Average Pooling
  → Fully Connected (dropout regularized)
  → Softmax (fault class probabilities)
```

The wide-to-narrow kernel progression (sometimes attributed to architectures such as WDCNN in the vibration fault diagnosis literature) is intended to capture broad low-frequency structure in early layers while progressively refining detection of finer, higher-frequency detail in deeper layers — a design choice motivated by, but distinct from, the general multi-scale architectural principles covered under Multi Scale Feature Extraction Architectures.

### Input Preprocessing Considerations

**Key Points**

- **Raw signal vs. preprocessed input**: 1D-CNNs can operate on raw time-domain vibration amplitude directly, but performance is often sensitive to input normalization — per-sample or per-channel standardization (zero mean, unit variance) is standard practice given the typically large dynamic range and unit-dependent scale of raw vibration amplitude.
- **Segment length selection**: The input window length must be sufficient to capture at least one or more full rotational cycles of the monitored shaft/bearing (informed by the shaft rotational speed and sampling rate) to ensure fault-periodic signatures are represented within a single input segment — an insufficient window length can truncate the periodic pattern the network needs to learn to recognize.
- **Overlapping segmentation for data augmentation**: Given the typically limited quantity of labeled fault data (especially for specific rare fault subtypes), segmenting long raw vibration recordings into overlapping windows is a common and effective data augmentation strategy, increasing effective training set size while respecting the constraint that segments from the same original recording should not be split across train/validation sets (a specific instance of the group leakage concern covered under Avoiding Data Leakage in Model Evaluation).

### Comparison: 1D-CNN vs. Alternative Vibration Classification Approaches

| Approach | Input Representation | Key Advantage | Key Limitation |
| --- | --- | --- | --- |
| Classical ML on engineered features (RF, SVM) | Hand-crafted statistical/spectral features | Interpretable, effective on small datasets | Requires domain expertise to design features; may miss undiscovered discriminative patterns |
| 1D-CNN on raw signal | Raw or lightly normalized time-domain signal | End-to-end learned features, no manual feature engineering | Requires more labeled data than feature-based classical ML; less directly interpretable |
| 2D-CNN on spectrogram | Time-frequency representation (STFT/wavelet) | Leverages mature 2D-CNN architectures (transfer learning from vision) | Fixed time-frequency resolution tradeoff; additional preprocessing step |
| CNN-LSTM hybrid | Raw or CNN-extracted feature sequence | Combines local pattern extraction with longer-range temporal integration | Higher complexity; may be unnecessary if fault signatures are purely local |

### Mermaid: 1D-CNN Fault Classification Pipeline

```mermaid
flowchart TD
    A[Raw vibration signal] --> B[Segment into fixed-length windows]
    B --> C[Per-segment normalization]
    C --> D[Conv1D wide kernel + BatchNorm + ReLU + MaxPool]
    D --> E[Conv1D moderate kernel + BatchNorm + ReLU + MaxPool]
    E --> F[Conv1D narrow kernel + BatchNorm + ReLU + MaxPool]
    F --> G[Global Average Pooling]
    G --> H[Fully Connected + Dropout]
    H --> I[Softmax fault class probabilities]
    I --> J{Confidence above threshold?}
    J -->|Yes| K[Output predicted fault class]
    J -->|No| L[Flag for manual review / low-confidence case]
```

### Example

```python
import torch
import torch.nn as nn

class VibrationCNN1D(nn.Module):
    def __init__(self, n_channels=1, n_classes=4, input_length=2048):
        super().__init__()
        self.features = nn.Sequential(
            nn.Conv1d(n_channels, 16, kernel_size=64, stride=8, padding=28),
            nn.BatchNorm1d(16),
            nn.ReLU(),
            nn.MaxPool1d(2),

            nn.Conv1d(16, 32, kernel_size=16, stride=1, padding=7),
            nn.BatchNorm1d(32),
            nn.ReLU(),
            nn.MaxPool1d(2),

            nn.Conv1d(32, 64, kernel_size=3, stride=1, padding=1),
            nn.BatchNorm1d(64),
            nn.ReLU(),
            nn.AdaptiveAvgPool1d(1),  # global average pooling
        )
        self.classifier = nn.Sequential(
            nn.Dropout(0.5),
            nn.Linear(64, 32),
            nn.ReLU(),
            nn.Linear(32, n_classes),
        )

    def forward(self, x):
        # x shape: (batch, n_channels, signal_length)
        x = self.features(x)
        x = x.squeeze(-1)  # (batch, 64) after global pooling
        return self.classifier(x)

model = VibrationCNN1D(n_channels=1, n_classes=4, input_length=2048)
sample_input = torch.randn(32, 1, 2048)  # batch=32, single accelerometer channel, 2048-sample window
logits = model(sample_input)
print(f"Output logits shape: {logits.shape}")  # (32, 4) — 4 fault classes
```

### Common Pitfalls

- Using an input window length too short to capture at least one full characteristic period of the monitored fault frequency, truncating the periodic signal structure the network relies on to distinguish fault types — window length should be selected with reference to shaft rotational speed and sampling rate, not chosen arbitrarily.
- Splitting overlapping segments from the same original recording across training and validation sets, causing near-duplicate segments to appear in both — a specific and easily overlooked form of data leakage that inflates validation performance without reflecting genuine generalization.
- Omitting per-sample or per-channel normalization on raw vibration amplitude, which can slow or destabilize training given the potentially large dynamic range and unit/sensor-dependent scale of raw signals.
- Assuming a 1D-CNN will outperform classical ML on engineered features by default — on smaller labeled fault datasets (a common constraint in PdM), well-designed hand-crafted features combined with classical ML can remain competitive or superior, and this should be established empirically rather than assumed from the general reputation of deep learning approaches [Inference — relative performance is dataset- and fault-type-dependent].
- Applying identical kernel sizes throughout the network without considering the characteristic scale of the fault signatures being targeted, missing the potential benefit of a deliberately wide-to-narrow (or otherwise scale-informed) kernel progression suited to the specific vibration signal characteristics.

**Related Topics**

- Multi Scale Feature Extraction Architectures
- Spectrogram-Based Fault Diagnosis
- Wavelet Transform Feature Extraction for Vibration Analysis
- Evaluation Metrics for Imbalanced Fault Data
- Avoiding Data Leakage in Model Evaluation
- Hybrid CNN RNN Architectures