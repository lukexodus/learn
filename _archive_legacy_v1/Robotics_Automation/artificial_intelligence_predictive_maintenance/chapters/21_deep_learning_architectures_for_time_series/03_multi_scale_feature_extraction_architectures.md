## Multi Scale Feature Extraction Architectures

### Overview

Degradation signatures in predictive maintenance sensor data manifest across multiple temporal scales simultaneously: short, transient events (impulsive bearing defect spikes lasting milliseconds), medium-scale periodic patterns (rotational or cyclic operating signatures), and long-term slow trends (gradual wear accumulation over thousands of cycles). A single fixed receptive field or single-resolution feature extractor is structurally limited to capturing patterns at roughly one characteristic scale well. Multi-scale feature extraction architectures address this by deliberately processing the input at several temporal (or spectral) resolutions in parallel or hierarchically, then combining the resulting multi-resolution representations for downstream prediction.

### Motivation: Why Single-Scale Extraction Is Insufficient

**Key Points**

- **Scale mismatch**: A convolutional filter sized to detect a short impulsive fault transient (e.g., kernel spanning a few time steps) is poorly matched to detecting a slow drift trend spanning thousands of time steps, and vice versa — a fixed kernel size implicitly commits to one characteristic scale.
- **Compound degradation signatures**: Real equipment failures frequently exhibit signal changes at multiple scales concurrently (e.g., a bearing developing a localized defect superimposed on a broader, slowly worsening imbalance), which a single-scale extractor may capture only partially.
- **Frequency-domain scale correspondence**: In vibration analysis, different failure modes are characteristically associated with different frequency bands (bearing defect frequencies, gear mesh frequencies, shaft rotational harmonics), which directly correspond to different temporal scales in the raw signal — motivating architectures that explicitly separate and process these bands.

### Multi-Scale Convolutional Architectures

#### Parallel Multi-Kernel Convolution (Inception-style)

Applies convolutional filters of several different kernel sizes in parallel to the same input, concatenating their outputs to form a combined multi-scale feature representation at each layer — adapted from the Inception architecture originally developed for multi-scale spatial feature extraction in images, applied here along the temporal axis.

$$h = \text{Concat}\big(\text{Conv}_{k_1}(x),\ \text{Conv}_{k_2}(x),\ \text{Conv}_{k_3}(x)\big)$$

where $k_1 < k_2 < k_3$ represent progressively larger kernel sizes (e.g., 3, 7, 15), each capturing patterns at a correspondingly different temporal span within the same layer.

**Key Points**

- Unlike sequentially stacking layers to grow receptive field (as in standard CNNs or TCNs), parallel multi-kernel convolution captures multiple scales **simultaneously within a single layer**, allowing the network to combine short- and long-scale evidence at every stage rather than only at increasing depth.
- Increases parameter count and computational cost relative to a single-kernel-size layer, requiring a tradeoff between the breadth of scales captured and model complexity/inference latency.

#### Multi-Resolution Pyramid Architectures

Processes the input sequence at several explicitly downsampled resolutions (e.g., original resolution, 2x downsampled, 4x downsampled), applying feature extraction at each resolution level and then fusing the multi-resolution feature maps — analogous to image pyramid approaches in computer vision, applied along the temporal axis.

- **Downsampling via strided convolution or pooling**: Each pyramid level reduces temporal resolution while (typically) increasing channel depth, following the general design pattern common to multi-scale vision architectures.
- **Feature fusion**: Multi-resolution features are combined via concatenation, summation (after upsampling lower-resolution features back to a common length), or attention-weighted combination, with the fusion mechanism itself often learned rather than fixed.
- Coarser resolution levels naturally emphasize longer-timescale trends (since each element implicitly aggregates information over a wider original-resolution span), while finer resolution levels preserve short-timescale transient detail.

#### Dilated Convolution Stacks with Multi-Scale Skip Connections

Extending the dilated convolution approach used in TCNs, some multi-scale architectures add explicit skip connections from intermediate dilation levels (not just the final layer) to the output, allowing the model to directly access feature representations at each intermediate receptive-field scale rather than relying solely on the final layer's fully-aggregated (longest-scale) representation.

### Multi-Scale Approaches via Signal Decomposition

#### Wavelet-Based Multi-Resolution Decomposition

Rather than learning multi-scale features purely through network architecture, wavelet transforms explicitly decompose the input signal into multiple frequency/scale bands as a preprocessing step, with each band then fed into the network (or a scale-specific sub-network) separately.

$$W(a, b) = \frac{1}{\sqrt{a}} \int x(t) \, \psi^*\left(\frac{t-b}{a}\right) dt$$

where $a$ is the scale parameter and $b$ is the translation parameter, and $\psi$ is the mother wavelet.

- **Discrete Wavelet Transform (DWT)**: Recursively decomposes a signal into approximation (low-frequency, long-scale trend) and detail (high-frequency, short-scale transient) coefficients at successive levels — a standard preprocessing technique in vibration-based fault diagnosis, providing explicit, interpretable multi-scale decomposition prior to any learned feature extraction.
- **Wavelet Packet Decomposition (WPD)**: Extends DWT by also decomposing the detail coefficients at each level, providing finer control over the frequency resolution across the full spectrum rather than only the low-frequency branch.

Wavelet decomposition is a long-standing technique in the vibration-analysis and signal-processing literature predating modern deep learning, and remains widely used either as a standalone feature-extraction step feeding into classical ML classifiers (Random Forest, SVM) or as a preprocessing stage feeding scale-specific channels into a deep network.

#### Short-Time Fourier Transform (STFT) and Spectrogram-Based Multi-Scale Input

Converts a 1D time-domain sensor sequence into a 2D time-frequency representation (spectrogram), which can then be processed by 2D CNN architectures analogous to those used for image classification — implicitly providing multi-scale information by representing both temporal evolution and frequency content jointly, at the cost of a fixed time-frequency resolution tradeoff (governed by the STFT window size) rather than the adaptive resolution offered by wavelet transforms.

### Comparison Table

| Approach | Mechanism | Scale Representation | Typical PdM Use |
| --- | --- | --- | --- |
| Parallel multi-kernel conv | Multiple kernel sizes per layer | Learned, implicit | General-purpose multi-scale feature learning |
| Multi-resolution pyramid | Explicit downsampling + fusion | Learned, explicit hierarchy | Long sequences with both fast transients and slow trends |
| Dilated stack + skip connections | Skip connections across dilation levels | Learned, explicit intermediate access | Long-range dependency + local detail retention |
| Wavelet decomposition | Fixed mathematical transform (preprocessing) | Explicit, interpretable, non-learned | Vibration/acoustic fault diagnosis (classical + deep) |
| STFT/Spectrogram + 2D CNN | Fixed time-frequency transform + image-style CNN | Explicit, fixed resolution tradeoff | Bearing/gearbox fault classification from vibration |

### Architecture Diagram: Multi-Resolution Fusion (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 320" font-family="Arial, sans-serif">
<text x="430" y="22" font-size="15" font-weight="bold" text-anchor="middle">Multi-Resolution Pyramid Fusion (svg_diagram)</text>
<rect x="30" y="50" width="140" height="40" rx="5" fill="#dbeafe" stroke="#1e3a8a" />
<text x="100" y="75" font-size="11" text-anchor="middle">Raw Sequence (1x)</text>
<line x1="170" y1="70" x2="230" y2="70" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow4)" />
<rect x="230" y="50" width="150" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="305" y="75" font-size="11" text-anchor="middle">Fine-Scale Features</text>
<line x1="100" y1="90" x2="100" y2="130" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow4)" />
<rect x="30" y="130" width="140" height="40" rx="5" fill="#dbeafe" stroke="#1e3a8a" />
<text x="100" y="155" font-size="11" text-anchor="middle">Downsampled (2x)</text>
<line x1="170" y1="150" x2="230" y2="150" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow4)" />
<rect x="230" y="130" width="150" height="40" rx="5" fill="#fef3c7" stroke="#92400e" />
<text x="305" y="155" font-size="11" text-anchor="middle">Mid-Scale Features</text>
<line x1="100" y1="170" x2="100" y2="210" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow4)" />
<rect x="30" y="210" width="140" height="40" rx="5" fill="#dbeafe" stroke="#1e3a8a" />
<text x="100" y="235" font-size="11" text-anchor="middle">Downsampled (4x)</text>
<line x1="170" y1="230" x2="230" y2="230" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow4)" />
<rect x="230" y="210" width="150" height="40" rx="5" fill="#fee2e2" stroke="#991b1b" />
<text x="305" y="235" font-size="11" text-anchor="middle">Coarse-Scale Features</text>
<line x1="380" y1="70" x2="460" y2="150" stroke="#166534" stroke-width="1.2" />
<line x1="380" y1="150" x2="460" y2="150" stroke="#92400e" stroke-width="1.2" />
<line x1="380" y1="230" x2="460" y2="150" stroke="#991b1b" stroke-width="1.2" />
<rect x="460" y="120" width="170" height="60" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="545" y="145" font-size="11" text-anchor="middle">Fusion Layer</text>
<text x="545" y="162" font-size="10" text-anchor="middle">(Concat / Attention)</text>
<line x1="630" y1="150" x2="690" y2="150" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow4)" />
<rect x="690" y="130" width="140" height="40" rx="5" fill="#f3e8ff" stroke="#6b21a8" />
<text x="760" y="155" font-size="11" text-anchor="middle">RUL / Fault Output</text>
</svg>

### Example

```python
import torch
import torch.nn as nn

class InceptionStyleBlock(nn.Module):
    """Parallel multi-kernel-size 1D convolutions, concatenated."""
    def __init__(self, in_channels, out_channels_per_branch, kernel_sizes=(3, 7, 15)):
        super().__init__()
        self.branches = nn.ModuleList([
            nn.Conv1d(in_channels, out_channels_per_branch, k, padding=k // 2)
            for k in kernel_sizes
        ])
        self.bn = nn.BatchNorm1d(out_channels_per_branch * len(kernel_sizes))
        self.relu = nn.ReLU()

    def forward(self, x):
        branch_outputs = [branch(x) for branch in self.branches]
        out = torch.cat(branch_outputs, dim=1)  # concatenate along channel dim
        return self.relu(self.bn(out))


class MultiResolutionPyramid(nn.Module):
    """Explicit downsampling pyramid with feature fusion."""
    def __init__(self, n_sensors, base_channels=32):
        super().__init__()
        self.fine = nn.Conv1d(n_sensors, base_channels, kernel_size=5, padding=2)
        self.downsample1 = nn.AvgPool1d(kernel_size=2)
        self.mid = nn.Conv1d(n_sensors, base_channels, kernel_size=5, padding=2)
        self.downsample2 = nn.AvgPool1d(kernel_size=4)
        self.coarse = nn.Conv1d(n_sensors, base_channels, kernel_size=5, padding=2)

        self.fusion = nn.Conv1d(base_channels * 3, base_channels, kernel_size=1)
        self.pool = nn.AdaptiveAvgPool1d(1)
        self.fc = nn.Linear(base_channels, 1)

    def forward(self, x):
        # x shape: (batch, n_sensors, sequence_length)
        fine_feat = self.fine(x)
        mid_feat = self.mid(self.downsample1(x))
        coarse_feat = self.coarse(self.downsample2(x))

        target_len = fine_feat.size(2)
        mid_feat = nn.functional.interpolate(mid_feat, size=target_len)
        coarse_feat = nn.functional.interpolate(coarse_feat, size=target_len)

        fused = torch.cat([fine_feat, mid_feat, coarse_feat], dim=1)
        fused = self.fusion(fused)
        pooled = self.pool(fused).squeeze(-1)
        return self.fc(pooled).squeeze(-1)

model = MultiResolutionPyramid(n_sensors=21, base_channels=32)
sample_input = torch.randn(16, 21, 200)
rul_output = model(sample_input)
print(f"Output shape: {rul_output.shape}")
```

### Mermaid: Multi-Scale Architecture Selection

```mermaid
flowchart TD
    A[Degradation signal has multi-scale characteristics] --> B{Learned or fixed-transform decomposition preferred?}
    B -->|Learned, end-to-end| C{Single-layer or hierarchical multi-scale?}
    B -->|Fixed, interpretable transform| D[Wavelet decomposition or STFT preprocessing]
    C -->|Single-layer combination| E[Parallel multi-kernel Inception-style block]
    C -->|Hierarchical, explicit resolution levels| F[Multi-resolution pyramid architecture]
    D --> G{Need adaptive time-frequency resolution?}
    G -->|Yes| H[Discrete Wavelet Transform / Wavelet Packet Decomposition]
    G -->|No, fixed resolution acceptable| I[STFT spectrogram + 2D CNN]
```

### Common Pitfalls

- Choosing a single kernel size or fixed receptive field based on only one characteristic degradation scale, missing compound failure signatures that manifest across multiple scales simultaneously.
- Applying wavelet or STFT decomposition without domain justification for the chosen wavelet family or window size — these are meaningful hyperparameters that affect what scale information is preserved or discarded, not default choices to apply without consideration of the specific sensor signal characteristics.
- Naively upsampling coarse-resolution features back to fine resolution via simple interpolation without considering whether the fusion mechanism appropriately weights information from each scale — equal-weight concatenation may not reflect which scale is actually most diagnostic for a given task.
- Substantially increasing model complexity and inference latency by adding multi-scale branches without validating that the added complexity yields a meaningful performance improvement over simpler single-scale or moderately dilated architectures, particularly on smaller PdM datasets where the additional parameters risk overfitting [Inference — the benefit of multi-scale architectures is empirically dataset-dependent, not guaranteed by architectural sophistication alone].

**Related Topics**

- Temporal Convolutional Networks
- Sequence Modeling Fundamentals
- Attention Mechanisms for Multi-Sensor Fusion
- Wavelet Transform Feature Extraction for Vibration Analysis
- Spectrogram-Based Fault Diagnosis