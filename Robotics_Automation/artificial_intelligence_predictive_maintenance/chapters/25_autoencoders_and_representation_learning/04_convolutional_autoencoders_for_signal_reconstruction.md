## Convolutional Autoencoders for Signal Reconstruction

### Overview

A convolutional autoencoder replaces the fully connected layers of a standard autoencoder with convolutional layers, exploiting the local, translation-invariant structure present in signal data — a property fully connected layers ignore by treating every input dimension independently. For predictive maintenance, sensor signals (vibration waveforms, acoustic emissions, current/voltage traces) frequently exhibit exactly this kind of local structure: a bearing defect frequency produces a characteristic waveform shape that can occur at any point in time, and a convolutional filter that learns to detect that shape can do so regardless of where in the signal it appears. This makes convolutional autoencoders particularly well suited to 1D time-series signal reconstruction, denoising, and anomaly detection compared to fully connected alternatives, especially for longer or higher-sampling-rate raw signals.

### Key Points

- **1D convolutions for time-series signals**: Unlike 2D convolutional autoencoders common in image processing, sensor signal reconstruction typically uses 1D convolutions that slide along the temporal axis, with the channel dimension corresponding to different sensor variates.
- **Translation invariance**: A convolutional filter learns to detect a specific local pattern (e.g., an impulsive fault signature) regardless of its temporal position within the input window, unlike a fully connected layer where each weight is tied to a fixed input position.
- **Downsampling via strided convolution or pooling**: The encoder progressively reduces temporal resolution (and typically increases channel depth) through strided convolutions or pooling layers, building a hierarchical, increasingly abstract representation.
- **Upsampling via transposed convolution or interpolation**: The decoder mirrors the encoder's downsampling with either transposed (fractionally strided) convolutions or explicit upsampling (e.g., nearest-neighbor or linear interpolation) followed by regular convolutions.
- **Parameter efficiency**: Convolutional weight sharing means far fewer parameters are needed to process a long signal than a fully connected layer would require, which is particularly valuable given the typically limited size of labeled or even unlabeled run-to-failure training data in predictive maintenance.
- **Multichannel handling**: For multivariate sensor data, input channels (individual sensor variates) are handled the same way RGB channels are handled in 2D image convolutions — as parallel input planes convolved jointly by each filter.

### 1D Convolutional Encoder-Decoder Structure

**Convolutional Autoencoder for Signal Data (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">1D Convolutional Autoencoder (svg_diagram)</text>


<text x="90" y="60" font-family="sans-serif" font-size="11" text-anchor="middle">Input (T, C)</text>

<rect x="40" y="70" width="100" height="200" fill="`#dbeafe`" stroke="`#1e40af`" />



<text x="220" y="90" font-family="sans-serif" font-size="11" text-anchor="middle">Conv1D stride 2</text>

<rect x="180" y="100" width="80" height="150" fill="`#bfdbfe`" stroke="`#1e40af`" />

<line x1="140" y1="170" x2="180" y2="170" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cv)" />



<text x="360" y="120" font-family="sans-serif" font-size="11" text-anchor="middle">Conv1D stride 2</text>

<rect x="320" y="130" width="60" height="100" fill="`#93c5fd`" stroke="`#1e40af`" />

<line x1="260" y1="170" x2="320" y2="170" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cv)" />



<text x="465" y="150" font-family="sans-serif" font-size="11" text-anchor="middle">Latent (T/4, k)</text>

<rect x="430" y="160" width="70" height="60" fill="`#fde68a`" stroke="`#b45309`" />

<line x1="380" y1="170" x2="430" y2="180" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cv)" />



<text x="595" y="120" font-family="sans-serif" font-size="11" text-anchor="middle">ConvT1D stride 2</text>

<rect x="560" y="130" width="60" height="100" fill="`#a7f3d0`" stroke="`#065f46`" />

<line x1="500" y1="190" x2="560" y2="170" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cv)" />



<text x="735" y="90" font-family="sans-serif" font-size="11" text-anchor="middle">ConvT1D stride 2</text>

<rect x="680" y="100" width="80" height="150" fill="`#6ee7b7`" stroke="`#065f46`" />

<line x1="620" y1="170" x2="680" y2="170" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cv)" />



<text x="850" y="60" font-family="sans-serif" font-size="11" text-anchor="middle">Recon (T, C)</text>

<rect x="800" y="70" width="80" height="200" fill="`#fecaca`" stroke="`#991b1b`" />

<line x1="760" y1="170" x2="800" y2="170" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cv)" />

<text x="465" y="340" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">Encoder: downsample temporal resolution, increase channel depth</text>

<text x="465" y="358" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">Decoder: mirror upsampling back to original resolution</text>

</svg>

### Mathematical Formulation

A 1D convolutional layer applied to an input signal $x \in \mathbb{R}^{T \times C_{in}}$ produces an output $y \in \mathbb{R}^{T' \times C_{out}}$ via:

$$y[t, c] = \sigma\left(\sum_{c'=1}^{C_{in}} \sum_{\tau=0}^{k-1} w[\tau, c', c] \cdot x[t \cdot s + \tau, c'] + b_c\right)$$

where $k$ is the kernel size, $s$ is the stride, and $T' = \lfloor (T - k)/s \rfloor + 1$ (before padding adjustments). A stride $s > 1$ performs simultaneous convolution and downsampling, halving (for $s=2$) the temporal resolution per layer.

**Transposed convolution** (used in the decoder to upsample) inserts zeros between input elements before applying a standard convolution, effectively reversing the spatial reduction of a strided convolution:

$$y[t] = \sum_{\tau} w[\tau] \cdot x_{\uparrow s}[t - \tau]$$

where $x_{\uparrow s}$ denotes $x$ upsampled by inserting $s-1$ zeros between consecutive elements. Transposed convolutions can introduce characteristic checkerboard artifacts if kernel size and stride are not chosen carefully (specifically, when kernel size is not divisible by stride); an alternative is explicit upsampling (nearest-neighbor or linear interpolation) followed by a regular (stride-1) convolution, which avoids this artifact at some cost in learned flexibility.

**Reconstruction loss** for a windowed multichannel signal (mean squared error across time and channels):

$$\mathcal{L} = \frac{1}{TC}\sum_{t=1}^{T}\sum_{c=1}^{C} \left(x[t,c] - \hat{x}[t,c]\right)^2$$

### Why Convolutional Structure Suits Signal Reconstruction

A fully connected autoencoder applied to a raw signal treats each timestep as an independent input dimension with its own dedicated weights, meaning a pattern (e.g., a specific impulsive waveform shape associated with a bearing defect) must be learned separately for every possible temporal position it could occur at within the input window — an inefficient use of parameters and training data. A convolutional filter, by contrast, is applied identically (weight-shared) across all temporal positions, so a pattern learned at one position in the training data is automatically detected at any other position at inference time. This translation invariance is a strong, physically appropriate inductive bias for signal data, where the timing of a transient fault signature within an arbitrarily-windowed input segment is not itself meaningful — what matters is the pattern's presence and shape, not its exact offset within the window.

### Multichannel and Multi-Resolution Design Considerations

For multivariate sensor data, the input channel dimension $C_{in}$ corresponds to the number of sensor variates (vibration axes, temperature channels, current phases, etc.). Filters convolve jointly across all input channels at each layer, meaning the network can learn cross-channel correlations (e.g., a specific combination of vibration and temperature deviation) in addition to purely temporal patterns. Architecturally, two common design choices affect how this cross-channel mixing occurs:

- **Early channel mixing**: Standard multichannel 1D convolutions mix all channels from the first layer onward, allowing early learning of cross-channel interactions but coupling filter parameter count to the number of input channels.
- **Depthwise-separable convolutions**: Apply a separate (depthwise) convolution per channel first, followed by a pointwise ($1\times1$) convolution to mix channels — reduces parameter count substantially and can improve efficiency for high-channel-count sensor arrays, at some cost in the joint spatial-channel patterns the network can directly learn in a single layer.

### Example: 1D Convolutional Autoencoder for Vibration Signal Reconstruction

```python
import torch
import torch.nn as nn

class ConvAutoencoder1D(nn.Module):
    def __init__(self, n_channels, base_filters=16, latent_channels=8):
        super().__init__()
        # Encoder: progressively downsample via stride-2 convolutions
        self.encoder = nn.Sequential(
            nn.Conv1d(n_channels, base_filters, kernel_size=7, stride=2, padding=3),
            nn.BatchNorm1d(base_filters),
            nn.ReLU(),
            nn.Conv1d(base_filters, base_filters * 2, kernel_size=5, stride=2, padding=2),
            nn.BatchNorm1d(base_filters * 2),
            nn.ReLU(),
            nn.Conv1d(base_filters * 2, latent_channels, kernel_size=3, stride=2, padding=1),
        )

        # Decoder: mirror upsampling via transposed convolutions
        self.decoder = nn.Sequential(
            nn.ConvTranspose1d(latent_channels, base_filters * 2, kernel_size=4,
                                stride=2, padding=1),
            nn.BatchNorm1d(base_filters * 2),
            nn.ReLU(),
            nn.ConvTranspose1d(base_filters * 2, base_filters, kernel_size=4,
                                stride=2, padding=1),
            nn.BatchNorm1d(base_filters),
            nn.ReLU(),
            nn.ConvTranspose1d(base_filters, n_channels, kernel_size=8,
                                stride=2, padding=3),
        )

    def forward(self, x):
        # x: (batch, n_channels, T)
        z = self.encoder(x)
        x_hat = self.decoder(z)
        # Crop or pad to match input length exactly, in case of rounding mismatch
        if x_hat.size(-1) != x.size(-1):
            x_hat = nn.functional.interpolate(x_hat, size=x.size(-1), mode='linear',
                                               align_corners=False)
        return x_hat, z
```

Training and reconstruction-based anomaly scoring:

```python
model = ConvAutoencoder1D(n_channels=3, base_filters=16, latent_channels=8)
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
criterion = nn.MSELoss()

for x_batch in healthy_vibration_loader:
    # x_batch: (batch, n_channels, T) -- e.g. 3-axis vibration, T=2048 samples
    optimizer.zero_grad()
    x_hat, z = model(x_batch)
    loss = criterion(x_hat, x_batch)
    loss.backward()
    optimizer.step()

@torch.no_grad()
def per_sample_reconstruction_error(model, x):
    model.eval()
    x_hat, _ = model(x)
    return torch.mean((x - x_hat) ** 2, dim=(1, 2))  # (batch,)
```

### Output

Applying the trained model to a healthy-state vibration segment produces a reconstruction that closely tracks the original waveform's amplitude and periodicity; applying it to a segment containing an emerging bearing-defect impulsive signature typically shows the reconstruction failing to capture the sharp, high-frequency transient (since the model never learned that pattern), producing a localized spike in the per-timestep squared error precisely at the location of the fault-related transient — this localized error spike is itself diagnostically useful, since it indicates not just that an anomaly is present but approximately when within the window it occurs.

### Convolutional Autoencoder for Frequency-Domain Signals

For rotating-machinery diagnostics, input is sometimes provided as a spectrogram or FFT magnitude spectrum rather than a raw time-domain waveform. In this case a 2D convolutional autoencoder (treating the spectrogram as a 2D image with time and frequency axes) is used instead of 1D convolutions, applying the same encoder-decoder downsampling/upsampling principle across both the temporal and frequency dimensions simultaneously. This is a natural extension for capturing fault signatures that manifest as characteristic frequency-domain patterns (e.g., sideband patterns around a bearing characteristic defect frequency) that may be less immediately apparent in the raw time-domain signal.

### Common Pitfalls

- Using a kernel size not divisible by stride in transposed convolution decoder layers, producing visible checkerboard/periodic artifacts in the reconstructed signal that are an architectural artifact rather than a genuine feature of the data.
- Applying identical convolutional architecture (kernel sizes, number of layers) across sensor channels with very different characteristic frequency content (e.g., a slow thermal channel and a high-frequency vibration channel) without separately tuning receptive field size per channel group, if channels are processed with shared early layers.
- Ignoring input length mismatches after a stack of strided convolutions and transposed convolutions, which can produce reconstructions that are off by a few samples from the input length due to integer rounding in stride/padding arithmetic — requiring explicit cropping or interpolation to align shapes.
- Training exclusively on time-domain reconstruction fidelity when the diagnostically relevant fault signature is primarily a frequency-domain phenomenon (e.g., subtle sideband modulation), which a purely time-domain convolutional autoencoder may under-weight relative to dominant time-domain amplitude variation; a frequency-domain or hybrid time-frequency input representation should be considered if this occurs.
- Using global reconstruction error as the only anomaly indicator when the localized, per-timestep error is more diagnostically informative (as with fault-related transients confined to a small portion of the window) — aggregating away this localization discards useful information about when within the segment an anomaly occurs.

### Comparison: Convolutional vs. Fully Connected Autoencoder for Signal Data

| Property | Fully Connected AE | Convolutional AE |
| --- | --- | --- |
| Parameter count for long signals | High (scales with input length × hidden width) | Low (weight sharing across time) |
| Translation invariance | None | Inherent |
| Suitability for raw high-sampling-rate signals | Poor (parameter-inefficient) | Well-suited |
| Localized anomaly detection (where in the window) | Limited (no positional locality in error) | Natural (error spikes localize to fault position) |
| Typical use case | Low-dimensional engineered feature vectors | Raw or lightly processed time-series/spectrogram signals |

**Related Topics**

- 2D Convolutional Autoencoders for Spectrogram-Based Fault Diagnosis
- Transposed Convolution Artifacts and Upsampling Alternatives
- Depthwise-Separable Convolutions for Multichannel Sensor Efficiency
- Localized Reconstruction Error for Fault Timing Diagnosis Within a Window
- Hybrid Time-Frequency Input Representations for Rotating Machinery Diagnostics
- Convolutional Autoencoder Pretraining for Downstream RUL Feature Extraction