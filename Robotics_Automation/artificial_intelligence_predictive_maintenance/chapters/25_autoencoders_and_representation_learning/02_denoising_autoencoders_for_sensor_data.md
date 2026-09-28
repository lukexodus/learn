## Denoising Autoencoders for Sensor Data

### Overview

A denoising autoencoder (DAE) is trained to reconstruct a clean input from a deliberately corrupted version of that input, rather than reconstructing the input from itself directly. This modification to the standard autoencoder objective forces the network to learn representations that capture the underlying signal structure rather than superficial input details, since the network cannot rely on trivially copying the input through the bottleneck — the corrupted input and the reconstruction target differ. For industrial sensor data, which is routinely affected by measurement noise, electromagnetic interference, quantization artifacts, and transient outliers, this robustness property makes denoising autoencoders particularly well-suited both as a noise-reduction preprocessing step and as a health-indicator/anomaly-detection mechanism that is less sensitive to nuisance noise than a vanilla autoencoder.

### Key Points

- **Corruption process**: The input $x$ is stochastically corrupted into $\tilde{x}$ before being passed to the encoder; the decoder is trained to reconstruct the original clean $x$, not $\tilde{x}$.
- **Common corruption schemes for sensor data**: Additive Gaussian noise, random masking (zeroing out a random subset of input dimensions or timesteps), and dropout-style corruption are the most widely used; the choice should reflect the actual noise characteristics of the sensing hardware.
- **Robust feature learning**: Because the network must recover clean structure from noisy input, it is pushed toward learning representations of the underlying signal manifold rather than memorizing exact input values, which naturally regularizes against overfitting to sensor noise.
- **Sequence-aware denoising**: For time-series sensor data, denoising can operate on entire windows/sequences (e.g., via an LSTM or 1D-CNN based autoencoder) rather than independent per-timestep vectors, allowing the model to exploit temporal correlation to help identify and correct noise.
- **Dual use in predictive maintenance**: DAEs serve both as a genuine denoising preprocessing step (producing a cleaned signal for downstream analysis) and as an anomaly-detection mechanism, where elevated reconstruction error on new data indicates a deviation from the learned healthy-state manifold that is not attributable to the type of noise the model was trained to tolerate.

### Training Objective

Given clean input $x$, a corruption process $q(\tilde{x}|x)$ generates a noisy version $\tilde{x}$. The autoencoder is trained to minimize the reconstruction loss between the *clean* input and the reconstruction produced *from the corrupted input*:

$$\mathcal{L}(\theta, \phi) = \mathbb{E}_{\tilde{x} \sim q(\tilde{x}|x)} \left[ \lVert x - g_\phi(f_\theta(\tilde{x})) \rVert_2^2 \right]$$

This differs from the vanilla autoencoder objective $\lVert x - g_\phi(f_\theta(x)) \rVert_2^2$ specifically in that the encoder never sees the clean input during training — it only ever observes corrupted versions, and must learn to map corrupted observations back toward the underlying clean manifold.

### Common Corruption Schemes for Sensor Data

$$\text{Gaussian noise: } \tilde{x} = x + \epsilon, \quad \epsilon \sim \mathcal{N}(0, \sigma^2 I)$$



$$\text{Masking noise: } \tilde{x}_i = \begin{cases} 0 & \text{with probability } p \\ x_i & \text{with probability } 1-p \end{cases}$$



$$\text{Salt-and-pepper noise: } \tilde{x}_i = \begin{cases} x_{max} & \text{with probability } p/2 \\ x_{min} & \text{with probability } p/2 \\ x_i & \text{with probability } 1-p \end{cases}$$

The choice of corruption scheme should be informed by the actual failure/noise modes of the sensing hardware: Gaussian noise is appropriate for modeling generic measurement/electrical noise; masking noise is appropriate for modeling dropped samples or sensor communication gaps; salt-and-pepper noise is appropriate for modeling occasional spurious extreme readings from analog-to-digital conversion glitches or transient interference spikes.

### Architecture Diagram

**Denoising Autoencoder Training Flow (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340">
<rect x="0" y="0" width="900" height="340" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Denoising Autoencoder Training (svg_diagram)</text>

<rect x="40" y="150" width="130" height="45" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="177" font-family="sans-serif" font-size="12" text-anchor="middle">Clean input x</text>

<rect x="220" y="150" width="130" height="45" fill="#fecaca" stroke="#991b1b" />
<text x="285" y="172" font-family="sans-serif" font-size="12" text-anchor="middle">Corruption</text>
<text x="285" y="186" font-family="sans-serif" font-size="10" text-anchor="middle">q(x̃|x)</text>
<line x1="170" y1="172" x2="220" y2="172" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />

<rect x="400" y="150" width="130" height="45" fill="#fde68a" stroke="#b45309" />
<text x="465" y="177" font-family="sans-serif" font-size="12" text-anchor="middle">Corrupted x̃</text>
<line x1="350" y1="172" x2="400" y2="172" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />

<rect x="580" y="150" width="130" height="45" fill="#bfdbfe" stroke="#1e40af" />
<text x="645" y="177" font-family="sans-serif" font-size="12" text-anchor="middle">Encoder f_θ</text>
<line x1="530" y1="172" x2="580" y2="172" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />

<rect x="580" y="230" width="130" height="40" fill="#e5e7eb" stroke="#374151" />
<text x="645" y="255" font-family="sans-serif" font-size="12" text-anchor="middle">Latent z</text>
<line x1="645" y1="195" x2="645" y2="230" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />

<rect x="580" y="70" width="130" height="45" fill="#bbf7d0" stroke="#065f46" />
<text x="645" y="97" font-family="sans-serif" font-size="12" text-anchor="middle">Decoder g_φ</text>
<line x1="645" y1="150" x2="645" y2="115" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />

<rect x="400" y="50" width="130" height="45" fill="#c7d2fe" stroke="#3730a3" />
<text x="465" y="77" font-family="sans-serif" font-size="12" text-anchor="middle">Reconstruction x̂</text>
<line x1="580" y1="92" x2="530" y2="72" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />

<rect x="180" y="50" width="130" height="45" fill="#fef3c7" stroke="#92400e" />
<text x="245" y="72" font-family="sans-serif" font-size="12" text-anchor="middle">Loss ‖x − x̂‖²</text>
<text x="245" y="86" font-family="sans-serif" font-size="9" text-anchor="middle">compares to CLEAN x, not x̃</text>
<line x1="400" y1="72" x2="310" y2="72" stroke="#374151" stroke-width="1.5" marker-end="url(#dn)" />
<line x1="105" y1="150" x2="220" y2="80" stroke="#374151" stroke-width="1.5" stroke-dasharray="4,2" marker-end="url(#dn)" />
<text x="140" y="115" font-family="sans-serif" font-size="9" fill="#6b7280">target (clean, bypasses corruption)</text>
</svg>

### Why Denoising Improves Robustness Over Vanilla Autoencoders

A vanilla autoencoder optimizes $\lVert x - g_\phi(f_\theta(x)) \rVert_2^2$, and if given sufficient capacity, the easiest way to minimize this loss is to learn a near-identity mapping, which provides no pressure to discard noise or superficial variation — the network can simply pass noise through the bottleneck along with signal. The denoising objective removes this trivial solution: since the reconstruction target ($x$) differs from what the encoder observes ($\tilde{x}$), the network cannot achieve low loss by copying its input; it must instead learn the statistical structure that lets it infer the clean signal from a corrupted observation, which requires implicitly learning the data manifold's geometry (a corrupted point must be "pulled back" toward the manifold of plausible clean sensor readings).

### Sequence-Aware Denoising for Time-Series Sensor Data

Rather than corrupting and reconstructing independent feature vectors, a sequence-level denoising autoencoder operates on entire input windows, allowing the model to exploit temporal correlation between adjacent readings to help distinguish signal from noise:

$$\tilde{X}_{1:T} = \text{corrupt}(X_{1:T}), \qquad \hat{X}_{1:T} = \text{Decoder}(\text{Encoder}(\tilde{X}_{1:T}))$$



$$\mathcal{L} = \frac{1}{T}\sum_{t=1}^{T} \lVert X_t - \hat{X}_t \rVert_2^2$$

An LSTM-based or 1D-convolutional encoder-decoder is typically used here rather than a simple feedforward autoencoder, since exploiting temporal continuity (a corrupted reading at timestep $t$ can often be inferred from its neighbors at $t-1$ and $t+1$) is one of the key mechanisms by which sequence-aware denoising achieves better noise robustness than pointwise denoising.

### Example: Feedforward and Sequence Denoising Autoencoders

```python
import torch
import torch.nn as nn

class DenoisingAutoencoder(nn.Module):
    def __init__(self, input_dim, latent_dim, hidden_dims=(64, 32),
                 noise_type='gaussian', noise_level=0.1):
        super().__init__()
        self.noise_type = noise_type
        self.noise_level = noise_level

        encoder_layers = []
        prev_dim = input_dim
        for h in hidden_dims:
            encoder_layers += [nn.Linear(prev_dim, h), nn.ReLU()]
            prev_dim = h
        encoder_layers.append(nn.Linear(prev_dim, latent_dim))
        self.encoder = nn.Sequential(*encoder_layers)

        decoder_layers = []
        prev_dim = latent_dim
        for h in reversed(hidden_dims):
            decoder_layers += [nn.Linear(prev_dim, h), nn.ReLU()]
            prev_dim = h
        decoder_layers.append(nn.Linear(prev_dim, input_dim))
        self.decoder = nn.Sequential(*decoder_layers)

    def corrupt(self, x):
        if self.noise_type == 'gaussian':
            return x + torch.randn_like(x) * self.noise_level
        elif self.noise_type == 'masking':
            mask = (torch.rand_like(x) > self.noise_level).float()
            return x * mask
        else:
            raise ValueError(f"Unknown noise_type: {self.noise_type}")

    def forward(self, x):
        x_corrupted = self.corrupt(x) if self.training else x
        z = self.encoder(x_corrupted)
        x_hat = self.decoder(z)
        return x_hat, z


class SequenceDenoisingAutoencoder(nn.Module):
    def __init__(self, n_features, hidden_size, latent_size,
                 noise_level=0.1, num_layers=1):
        super().__init__()
        self.noise_level = noise_level
        self.encoder_lstm = nn.LSTM(n_features, hidden_size, num_layers,
                                     batch_first=True)
        self.to_latent = nn.Linear(hidden_size, latent_size)
        self.from_latent = nn.Linear(latent_size, hidden_size)
        self.decoder_lstm = nn.LSTM(hidden_size, n_features, num_layers,
                                     batch_first=True)

    def corrupt(self, x):
        return x + torch.randn_like(x) * self.noise_level

    def forward(self, x):
        # x: (batch, T, n_features)
        T = x.size(1)
        x_in = self.corrupt(x) if self.training else x

        _, (h_n, c_n) = self.encoder_lstm(x_in)
        z = self.to_latent(h_n[-1])                       # (batch, latent_size)

        h_dec = self.from_latent(z).unsqueeze(0)           # (1, batch, hidden_size)
        h_dec = h_dec.repeat(self.decoder_lstm.num_layers, 1, 1)
        c_dec = torch.zeros_like(h_dec)

        decoder_input = h_dec[-1].unsqueeze(1).repeat(1, T, 1)  # naive repeat-based decoding
        x_hat, _ = self.decoder_lstm(decoder_input, (h_dec, c_dec))
        return x_hat, z
```

Training against the clean target explicitly:

```python
model = DenoisingAutoencoder(input_dim=14, latent_dim=4, noise_type='gaussian', noise_level=0.15)
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
criterion = nn.MSELoss()

for x_clean in healthy_state_loader:
    optimizer.zero_grad()
    x_hat, z = model(x_clean)         # noise applied internally to input only
    loss = criterion(x_hat, x_clean)  # target is always the CLEAN signal
    loss.backward()
    optimizer.step()
```

### Output

After training, feeding a genuinely noisy real-world sensor reading through the model produces a smoothed reconstruction with much of the high-frequency measurement noise removed while the underlying trend is preserved — this cleaned output can be used directly as a denoised feature for downstream RUL modeling. Separately, plotting reconstruction error over a full run-to-failure trajectory typically shows a flatter, less noisy baseline during healthy operation compared to a vanilla autoencoder (since the DAE has learned to tolerate typical sensor noise without penalty), which generally produces a cleaner separation between the healthy-state error distribution and the elevated error associated with genuine degradation onset.

### Selecting Noise Type and Level

| Noise scenario | Recommended corruption scheme | Rationale |
| --- | --- | --- |
| Generic electrical/measurement noise | Gaussian, $\sigma$ calibrated to observed sensor noise floor | Matches the additive noise physically present in most analog sensor channels |
| Intermittent sensor dropout / communication gaps | Masking (zeroing) | Directly mimics missing-reading failure mode |
| Occasional spurious extreme values (ADC glitches, EMI spikes) | Salt-and-pepper | Matches sparse, large-magnitude outlier behavior |
| Multi-rate or partially missing multivariate channels | Structured masking (entire channels dropped for a corruption instance) | Encourages the model to learn cross-channel redundancy for imputation |

Noise level ($\sigma$ or masking probability $p$) should be calibrated empirically — too little corruption provides insufficient regularization pressure and the model behaves similarly to a vanilla autoencoder; too much corruption can prevent the model from learning a useful representation at all, since the corrupted input may no longer contain sufficient information to recover the clean signal.

### Common Pitfalls

- Computing the loss against the corrupted input $\tilde{x}$ instead of the clean input $x$, which collapses the denoising objective back into a standard (and less robust) autoencoder objective — a common implementation bug.
- Applying a noise level calibrated arbitrarily rather than to the actual measured noise characteristics of the sensor hardware, producing either insufficient regularization or a corruption process that does not resemble real-world degradation of the sensor signal.
- Applying the same corruption process uniformly across sensor channels with very different physical noise characteristics (e.g., identical Gaussian $\sigma$ for a low-noise pressure sensor and a high-noise vibration sensor), which under- or over-corrupts different channels relative to their actual noise floor.
- Using reconstruction error from a denoising autoencoder as an anomaly score without confirming that the corruption scheme used during training resembles the noise present during inference; a mismatch can cause elevated reconstruction error on inputs that are simply noisy in an untrained-for way, rather than genuinely degraded.
- Applying corruption at inference time (rather than only during training), which is a implementation error — inference should be run on the actual (uncorrupted) observed input.

### Comparison: Denoising vs. Vanilla Autoencoder for PdM

| Property | Vanilla Autoencoder | Denoising Autoencoder |
| --- | --- | --- |
| Training objective | Reconstruct $x$ from $x$ | Reconstruct $x$ from corrupted $\tilde{x}$ |
| Robustness to sensor noise | Lower — can pass noise through bottleneck | Higher — explicitly trained to filter noise |
| Risk of trivial identity mapping | Higher, especially near-complete latent dim | Lower — corruption removes the trivial solution |
| Suitability as noise-reduction preprocessor | Limited | Well-suited by design |
| Health-indicator stability during normal operation | Can be noisier | Typically smoother baseline |

**Related Topics**

- Sequence Autoencoders (LSTM/1D-CNN) for Temporal Reconstruction
- Contractive and Sparse Autoencoder Regularization Techniques
- Health Indicator Construction from Reconstruction Error Trajectories
- Sensor Noise Characterization and Calibration for Corruption Scheme Design
- Autoencoder-Based Imputation for Missing or Dropped Sensor Readings
- Anomaly Detection Threshold Calibration on Healthy-State Baselines