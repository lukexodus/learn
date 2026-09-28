## Multi Sensor Fusion with CNNs

### Overview

Multi-sensor fusion with CNNs combines information from multiple sensor sources — different sensor types (vibration, temperature, acoustic emission, current), different sensor locations (multiple accelerometers at different points on a machine), or different sensor axes (tri-axial vibration) — within a convolutional architecture, rather than relying on a single sensor channel in isolation. Fault signatures are frequently more reliably and completely characterized through the combination of multiple sensing modalities than through any single sensor alone, since different fault mechanisms can manifest more prominently in different sensor types or locations, and fusion architectures are designed to exploit this complementary information.

### Motivation for Multi-Sensor Fusion

**Key Points**

- **Complementary fault sensitivity**: Different sensor modalities are differently sensitive to different fault mechanisms — vibration sensors are typically strong for detecting mechanical defects (bearing wear, imbalance, misalignment), temperature sensors capture thermal effects (friction-induced heating, insulation degradation), and current/electrical signature sensors can reveal electrically-manifesting faults (winding faults, some bearing faults via motor current signature analysis) — no single modality reliably captures the full range of fault mechanisms.
- **Redundancy improves robustness**: When multiple sensors provide partially redundant information about the same underlying fault, fusion can improve robustness to individual sensor noise, degradation, or failure, compared to reliance on a single sensor channel.
- **Spatial fault localization**: Multiple accelerometers positioned at different locations on a machine (e.g., drive-end and non-drive-end bearing housings) can help localize which component is faulty based on relative signal characteristics across sensor positions, information unavailable from a single sensor location.

### Fusion Strategies

#### 1. Early (Data-Level) Fusion

Combines raw or lightly preprocessed multi-sensor signals into a single multi-channel input before any learned feature extraction, treating different sensors as different input channels to a single CNN — directly analogous to how an image CNN treats RGB channels.

$$X_{\text{fused}} \in \mathbb{R}^{L \times C_{\text{total}}}$$

where $C_{\text{total}}$ is the sum of channels across all sensor sources, and a single CNN processes this combined multi-channel input jointly from the first layer onward.

**Key Points**

- Allows the network to learn cross-sensor correlations from the earliest layers, potentially capturing joint patterns across sensors that would be missed if sensors were processed independently.
- Requires sensor signals to share a common temporal sampling rate/alignment (or be resampled/aligned to one) before concatenation, since standard convolution assumes a consistent temporal index across all input channels.
- Most straightforward to implement, but conflates potentially very different signal characteristics (e.g., high-frequency vibration alongside slowly-varying temperature) into a single input representation that a single set of convolutional filters must jointly process.

#### 2. Intermediate (Feature-Level) Fusion

Each sensor modality is processed by its own separate CNN branch (potentially with modality-specific architecture, since different sensors may benefit from different kernel sizes, sampling rates, or preprocessing), and the resulting per-branch feature representations are combined (concatenated, summed, or otherwise merged) at an intermediate stage before final classification/regression layers.

**Key Points**

- Allows each modality's branch to learn representations suited to that specific sensor's characteristic signal properties (e.g., a branch processing high-frequency vibration data can use different kernel sizes than a branch processing lower-frequency temperature trends) before fusion.
- More flexible than early fusion regarding sensor-specific sampling rates and signal characteristics, since each branch can operate on its native representation before the fusion step reconciles them into a common feature space.
- Fusion mechanism itself is a design choice: simple concatenation is common and straightforward, but learned fusion (e.g., an attention mechanism weighting each modality's contribution, or a small fusion sub-network) can allow the model to adaptively weight modalities differently depending on input conditions, rather than fixed equal treatment.

#### 3. Late (Decision-Level) Fusion

Each sensor modality is processed by an entirely independent model (potentially with its own full classification/regression head), producing separate per-modality predictions, which are then combined via a final fusion step (averaging, voting, weighted combination, or a meta-learner) — structurally analogous to the stacking/ensembling approach covered under Stacking and Model Blending, but applied specifically across sensor modalities rather than across model types.

**Key Points**

- Most modular and independently deployable approach — each modality's model can be trained, validated, and even deployed separately, with fusion occurring only at the final decision stage.
- Loses the opportunity to learn cross-modality feature interactions at earlier processing stages, since each modality's representation is fully formed (down to a per-modality prediction) before any combination occurs.
- Most robust to a single sensor's complete failure or unavailability, since a late-fusion system can, in principle, fall back to the remaining modalities' predictions if one sensor stream is missing — a practical advantage in deployment contexts where full sensor availability cannot always be guaranteed.

### Comparison Table

| Fusion Level | Where Combination Occurs | Cross-Modal Interaction Learning | Modularity / Independent Deployment | Robustness to Missing Sensor |
| --- | --- | --- | --- | --- |
| Early (data-level) | Input layer (channel concatenation) | Earliest, most flexible | Lowest (single joint model) | Lowest (requires retraining/masking strategy if a sensor is missing) |
| Intermediate (feature-level) | Mid-network, after modality-specific branches | Moderate (after per-modality feature extraction) | Moderate | Moderate (branch can potentially be dropped with architectural provision) |
| Late (decision-level) | Final prediction stage | Weakest (only final predictions combined) | Highest (fully independent per-modality models) | Highest (natural fallback to remaining modalities) |

### Architecture Diagram: Intermediate Fusion (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 300" font-family="Arial, sans-serif">
<text x="430" y="22" font-size="15" font-weight="bold" text-anchor="middle">Intermediate (Feature-Level) Sensor Fusion (svg_diagram)</text>
<rect x="20" y="50" width="150" height="40" rx="5" fill="#dbeafe" stroke="#1e3a8a" />
<text x="95" y="75" font-size="11" text-anchor="middle">Vibration Sensor</text>
<rect x="20" y="120" width="150" height="40" rx="5" fill="#dbeafe" stroke="#1e3a8a" />
<text x="95" y="145" font-size="11" text-anchor="middle">Temperature Sensor</text>
<rect x="20" y="190" width="150" height="40" rx="5" fill="#dbeafe" stroke="#1e3a8a" />
<text x="95" y="215" font-size="11" text-anchor="middle">Acoustic Emission</text>
<line x1="170" y1="70" x2="220" y2="70" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow7)" />
<line x1="170" y1="140" x2="220" y2="140" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow7)" />
<line x1="170" y1="210" x2="220" y2="210" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow7)" />
<rect x="220" y="50" width="150" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="295" y="75" font-size="10" text-anchor="middle">CNN Branch A</text>
<rect x="220" y="120" width="150" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="295" y="145" font-size="10" text-anchor="middle">CNN Branch B</text>
<rect x="220" y="190" width="150" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="295" y="215" font-size="10" text-anchor="middle">CNN Branch C</text>
<line x1="370" y1="70" x2="450" y2="140" stroke="#166534" stroke-width="1.2" />
<line x1="370" y1="140" x2="450" y2="140" stroke="#166534" stroke-width="1.2" />
<line x1="370" y1="210" x2="450" y2="140" stroke="#166534" stroke-width="1.2" />
<rect x="450" y="110" width="160" height="60" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="530" y="135" font-size="11" text-anchor="middle">Fusion Layer</text>
<text x="530" y="152" font-size="10" text-anchor="middle">(Concat / Attention)</text>
<line x1="610" y1="140" x2="660" y2="140" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow7)" />
<rect x="660" y="115" width="170" height="50" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="745" y="145" font-size="11" text-anchor="middle">Fault Class / RUL Output</text>
</svg>

### Handling Sensors with Different Sampling Rates

A practical complication specific to multi-sensor fusion: different sensor types commonly operate at very different native sampling rates (e.g., vibration sampled at kHz rates, temperature sampled at Hz or sub-Hz rates), requiring explicit resolution before fusion:

- **Resampling/interpolation**: Upsample slower sensors (e.g., temperature) or downsample faster sensors (e.g., vibration) to a common rate before early fusion — introduces potential artifacts and does not add genuine information where upsampled.
- **Modality-specific branch processing at native rate**: Under intermediate or late fusion, each branch can process its sensor at its own native sampling rate, with fusion occurring only after each branch has produced a fixed-length feature representation (e.g., via global pooling) — avoiding the need to artificially align sampling rates before any processing occurs, and generally the more natural approach when sampling rates differ substantially.

### Application in Predictive Maintenance

- **Bearing/gearbox diagnostics with multi-axis and multi-location vibration**: Combining tri-axial accelerometer data or accelerometers at multiple housing locations via early or intermediate fusion can improve fault-type discrimination and localization relative to single-sensor approaches.
- **Combined mechanical-thermal-electrical fault detection**: Intermediate or late fusion of vibration, temperature, and motor current signature data can provide more comprehensive fault coverage than any single modality, particularly for fault types (e.g., certain electrical faults) poorly captured by vibration alone.
- **Redundant sensor fusion for reliability**: Late fusion across multiple sensors of the same type (e.g., several accelerometers in a sensor network) can improve robustness to individual sensor noise or partial failure, with the fusion stage effectively averaging out sensor-specific noise.

### Example

```python
import torch
import torch.nn as nn

class IntermediateFusionCNN(nn.Module):
    def __init__(self, n_classes=4):
        super().__init__()
        # Modality-specific branches, each tailored to its sensor's characteristics
        self.vibration_branch = nn.Sequential(
            nn.Conv1d(3, 16, kernel_size=32, stride=4, padding=14),  # tri-axial vibration
            nn.BatchNorm1d(16), nn.ReLU(), nn.AdaptiveAvgPool1d(1),
        )
        self.temperature_branch = nn.Sequential(
            nn.Conv1d(1, 8, kernel_size=5, padding=2),  # slower-varying signal
            nn.BatchNorm1d(8), nn.ReLU(), nn.AdaptiveAvgPool1d(1),
        )
        self.acoustic_branch = nn.Sequential(
            nn.Conv1d(1, 16, kernel_size=64, stride=8, padding=28),
            nn.BatchNorm1d(16), nn.ReLU(), nn.AdaptiveAvgPool1d(1),
        )

        fused_dim = 16 + 8 + 16  # concatenated feature dimension
        self.classifier = nn.Sequential(
            nn.Linear(fused_dim, 32),
            nn.ReLU(),
            nn.Dropout(0.4),
            nn.Linear(32, n_classes),
        )

    def forward(self, vib, temp, acoustic):
        # Each input at its own native length/sampling rate, resolved via per-branch pooling
        v_feat = self.vibration_branch(vib).squeeze(-1)
        t_feat = self.temperature_branch(temp).squeeze(-1)
        a_feat = self.acoustic_branch(acoustic).squeeze(-1)

        fused = torch.cat([v_feat, t_feat, a_feat], dim=1)
        return self.classifier(fused)

model = IntermediateFusionCNN(n_classes=4)
vib_input = torch.randn(8, 3, 2048)    # tri-axial vibration, 2048 samples
temp_input = torch.randn(8, 1, 60)     # temperature, 60 samples (lower rate)
acoustic_input = torch.randn(8, 1, 4096)  # acoustic emission, higher rate

logits = model(vib_input, temp_input, acoustic_input)
print(f"Output logits shape: {logits.shape}")  # (8, 4)
```

### Mermaid: Fusion Strategy Selection

```mermaid
flowchart TD
    A[Multiple sensor modalities available] --> B{Sensors share common sampling rate/alignment?}
    B -->|Yes| C{Cross-modal interaction learning priority?}
    B -->|No, differing rates| D[Prefer intermediate or late fusion with per-branch native processing]
    C -->|High, earliest possible| E[Early fusion: channel-concatenated input]
    C -->|Moderate, after modality-specific extraction| F[Intermediate fusion]
    D --> F
    D --> G{Independent per-modality deployment / robustness to missing sensor critical?}
    G -->|Yes| H[Late fusion: independent models + decision combination]
    G -->|No| F
```

### Common Pitfalls

- Applying early fusion across sensors with substantially different native characteristics (sampling rate, signal magnitude range, noise properties) without adequate preprocessing/normalization, causing the network's shared early filters to poorly serve at least one modality.
- Assuming multi-sensor fusion automatically improves performance over the best single-sensor model — if one modality is dominant and others are largely redundant or noisy for the specific fault types of interest, fusion can add complexity without proportional benefit, and this should be validated through ablation (single-modality vs. fused performance comparison) rather than assumed.
- Using late fusion with simple fixed-weight averaging when different modalities have meaningfully different reliability across operating conditions — a learned or adaptively-weighted fusion mechanism is often preferable when modality reliability is not uniform.
- Failing to design for graceful degradation when a sensor becomes unavailable in deployment (a realistic operational scenario), particularly under early or intermediate fusion architectures that may not have been explicitly designed or validated to handle a missing input channel.
- Neglecting that the multi-sensor leakage and validation concerns from Cross Validation Strategies for Time Series and Avoiding Data Leakage in Model Evaluation still apply in full — group-based (unit-level) and temporal leakage prevention must be maintained across every sensor modality simultaneously, not just one representative channel.

**Related Topics**

- Two Dimensional CNNs on Time Frequency Representations
- Hybrid CNN RNN Architectures
- Stacking and Model Blending
- Multi Scale Feature Extraction Architectures
- Avoiding Data Leakage in Model Evaluation