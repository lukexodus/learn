## Representation Learning for Health Indicators


### Overview

A health indicator (HI) is a scalar or low-dimensional signal, derived from raw multivariate sensor data, that is intended to monotonically (or near-monotonically) track an asset's degradation state from healthy operation through to failure. Constructing a good HI is often the single most consequential step in a predictive maintenance pipeline, since downstream RUL models — whether simple threshold-crossing extrapolation or sophisticated sequence models — perform much better when given a clean, degradation-correlated signal than when given raw, noisy, high-dimensional sensor data directly. Representation learning approaches construct HIs by learning a compressed encoding of sensor data (via autoencoders, contrastive learning, or supervised representation objectives) rather than relying purely on hand-engineered statistical features, aiming to automatically discover the combination of sensor patterns most predictive of degradation.

### Key Points

- **HI desiderata**: A useful health indicator should be monotonic (or near-monotonic) with respect to degradation progression, robust to sensor noise and operating-condition variation, and trendable (exhibiting a clear, learnable trajectory from healthy to failed states) across different units of the same asset population.
- **Hand-engineered vs. learned HIs**: Traditional HIs (RMS, kurtosis, crest factor, spectral energy in specific bands) are interpretable and require no training data, but are manually selected and may not capture the full degradation-relevant signal structure; learned HIs derived from representation learning can automatically discover more subtle or asset-specific degradation signatures at the cost of interpretability and the need for training data.
- **Unsupervised representation learning**: Autoencoder reconstruction error or latent-space distance from a healthy-state centroid (as covered under autoencoder anomaly detection) is one of the most common unsupervised approaches to deriving an HI without failure labels.
- **Self-supervised / contrastive representation learning**: Learns representations by defining pretext tasks (e.g., contrasting temporally close vs. distant segments, or predicting future from past) that do not require explicit failure labels but encourage representations useful for downstream degradation tracking.
- **Supervised representation learning**: When RUL or failure labels are available (e.g., from run-to-failure experiments), a representation can be learned end-to-end alongside a degradation-prediction objective, directly optimizing the latent representation for HI quality rather than generic reconstruction fidelity.
- **Monotonicity regularization**: Explicit loss terms can be added during representation learning to directly encourage the learned scalar HI to increase (or decrease) monotonically over a unit's operating life, rather than relying on this property to emerge incidentally from a reconstruction or contrastive objective.

### HI Construction Pipeline

**Representation Learning for Health Indicators (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Health Indicator Construction Pipeline (svg_diagram)</text>
<rect x="40" y="160" width="150" height="45" fill="#e5e7eb" stroke="#374151" />
<text x="115" y="187" font-family="sans-serif" font-size="12" text-anchor="middle">Raw multivariate sensors</text>
<rect x="240" y="160" width="150" height="45" fill="#dbeafe" stroke="#1e40af" />
<text x="315" y="182" font-family="sans-serif" font-size="12" text-anchor="middle">Representation</text>
<text x="315" y="196" font-family="sans-serif" font-size="12" text-anchor="middle">learning module</text>
<line x1="190" y1="182" x2="240" y2="182" stroke="#374151" stroke-width="1.5" marker-end="url(#hi)" />
<rect x="440" y="160" width="150" height="45" fill="#fde68a" stroke="#b45309" />
<text x="515" y="187" font-family="sans-serif" font-size="12" text-anchor="middle">Latent representation z</text>
<line x1="390" y1="182" x2="440" y2="182" stroke="#374151" stroke-width="1.5" marker-end="url(#hi)" />
<rect x="640" y="160" width="150" height="45" fill="#bbf7d0" stroke="#065f46" />
<text x="715" y="182" font-family="sans-serif" font-size="12" text-anchor="middle">Scalar health</text>
<text x="715" y="196" font-family="sans-serif" font-size="12" text-anchor="middle">indicator HI(t)</text>
<line x1="590" y1="182" x2="640" y2="182" stroke="#374151" stroke-width="1.5" marker-end="url(#hi)" />

<text x="315" y="260" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">Autoencoder / contrastive / supervised objective</text>

<text x="715" y="260" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">reconstruction error, latent distance, or learned scalar head</text>

<line x1="115" y1="205" x2="115" y2="300" stroke="#9ca3af" stroke-width="1" />
<line x1="115" y1="300" x2="715" y2="300" stroke="#9ca3af" stroke-width="1" />
<line x1="715" y1="300" x2="715" y2="205" stroke="#9ca3af" stroke-width="1" marker-end="url(#hi)" />
<text x="415" y="320" font-family="sans-serif" font-size="10" fill="#9ca3af" text-anchor="middle">Downstream RUL model consumes HI(t) as a compressed degradation-tracking input</text>
</svg>

### Formal HI Quality Metrics

Because HI quality directly affects downstream RUL model performance, several quantitative metrics are used to evaluate candidate health indicators before committing to one:

**Monotonicity**: Measures the degree to which an HI trajectory consistently increases (or decreases) over time, typically via the fraction of consecutive positive minus negative differences:

$$\text{Mon}(HI) = \frac{1}{M}\left| \sum_{i} \text{sign}\big(HI_{i+1} - HI_i\big) \right|$$

averaged across $M$ available units, where a value of 1 indicates perfectly monotonic behavior and 0 indicates no net directional trend.

**Trendability**: Measures the strength of correlation between the HI and elapsed operating time, typically via the absolute Pearson or Spearman correlation coefficient between $HI(t)$ and $t$ (or normalized life fraction) computed per unit and averaged:

$$\text{Trend}(HI) = \frac{1}{M}\sum_{m=1}^{M} \left| \text{corr}\big(HI_m(t), t\big) \right|$$

**Prognosability**: Measures the consistency of the HI's failure-point value across different units — a good HI should reach a similar terminal value at failure regardless of which specific unit is being monitored, since this consistency is what allows a threshold-crossing or extrapolation-based RUL estimate to generalize across a population:

$$\text{Prog}(HI) = \exp\left(-\frac{\text{std}\big(HI_{fail,1}, \dots, HI_{fail,M}\big)}{\text{mean}\big(|HI_{fail,1} - HI_{start,1}|, \dots\big)}\right)$$

These three metrics are commonly combined into a composite score to rank candidate HIs (hand-engineered or learned) objectively rather than relying solely on visual inspection.

### Unsupervised Representation Learning for HI Construction

The most common unsupervised approach trains an autoencoder exclusively on healthy-state data and derives the HI from either reconstruction error or latent-space distance from the healthy-state centroid:

$$HI(t) = \lVert x_t - g_\phi(f_\theta(x_t)) \rVert_2^2 \quad \text{or} \quad HI(t) = \lVert f_\theta(x_t) - \bar{z}_{healthy} \rVert_2$$

These approaches require no failure labels — only a healthy-state training set — making them widely applicable in practice, since labeled run-to-failure data is far scarcer than routine healthy-operation data. Their limitation is that the learned representation is optimized for reconstruction fidelity or healthy-state density estimation, not directly for HI quality (monotonicity, trendability, prognosability) — a representation can reconstruct healthy data well without necessarily producing a smoothly monotonic degradation signal.

### Self-Supervised / Contrastive Representation Learning for HI Construction

Contrastive approaches learn representations by defining a pretext task that does not require failure labels but structures the latent space in a way useful for degradation tracking. A representative pattern for degradation data: segments that are temporally close within the same unit's operating history are treated as "positive pairs" (should have similar representations), while segments from temporally distant points or from different units are treated as "negative pairs" (should have dissimilar representations), trained via a contrastive loss such as:

$$\mathcal{L}_{contrastive} = -\log \frac{\exp(\text{sim}(z_i, z_i^+)/\tau)}{\sum_{j} \exp(\text{sim}(z_i, z_j)/\tau)}$$

where $z_i^+$ is a positive-pair representation, the sum in the denominator ranges over one positive and multiple negative examples, $\text{sim}(\cdot,\cdot)$ is a similarity function (e.g., cosine similarity), and $\tau$ is a temperature parameter. [Inference] Applied to degradation data, this pretext task encourages representations that vary smoothly and gradually along the temporal/degradation axis (since nearby-in-time segments are pulled together), which is a property well-aligned with HI trendability — though the specific pretext task design significantly affects what structure emerges, and this should be validated against the formal HI quality metrics above rather than assumed automatically beneficial.

### Supervised Representation Learning with RUL-Aware Objectives

When labeled run-to-failure data is available, a representation can be learned end-to-end jointly with an HI-quality-aware objective rather than a generic reconstruction loss. One approach directly regresses a monotonic degradation index alongside the primary RUL objective, with an explicit monotonicity-encouraging regularization term added to the training loss:

$$\mathcal{L}_{mono} = \frac{1}{T-1}\sum_{t=1}^{T-1} \max\big(0, -(HI_{t+1} - HI_t)\big)$$

(for an HI intended to be monotonically increasing with degradation), which penalizes any decrease between consecutive timesteps, directly pushing the learned scalar output toward the monotonicity property that a generic reconstruction-based approach only encourages incidentally.

### Example: Autoencoder-Based HI with Explicit Monotonicity Regularization

```python
import torch
import torch.nn as nn

class HealthIndicatorNet(nn.Module):
    def __init__(self, input_dim, hidden_dims=(64, 32)):
        super().__init__()
        layers = []
        prev_dim = input_dim
        for h in hidden_dims:
            layers += [nn.Linear(prev_dim, h), nn.ReLU()]
            prev_dim = h
        layers.append(nn.Linear(prev_dim, 1))  # scalar HI output
        layers.append(nn.Sigmoid())            # bound HI to [0, 1] for interpretability
        self.net = nn.Sequential(*layers)

    def forward(self, x):
        # x: (batch, T, input_dim)
        return self.net(x).squeeze(-1)  # (batch, T)


def monotonicity_loss(hi_sequence):
    # hi_sequence: (batch, T), intended to be monotonically increasing
    diffs = hi_sequence[:, 1:] - hi_sequence[:, :-1]
    violation = torch.clamp(-diffs, min=0)
    return violation.mean()


def compute_hi_metrics(hi_sequence, time_index):
    # hi_sequence, time_index: (T,) numpy arrays for a single unit
    import numpy as np
    diffs = np.diff(hi_sequence)
    monotonicity = abs(np.sum(np.sign(diffs))) / len(diffs)
    trendability = abs(np.corrcoef(hi_sequence, time_index)[0, 1])
    return {'monotonicity': monotonicity, 'trendability': trendability}
```

Training loop combining a supervised RUL loss with a monotonicity regularizer on the intermediate learned HI:

```python
class RULWithHI(nn.Module):
    def __init__(self, input_dim, hidden_dims=(64, 32)):
        super().__init__()
        self.hi_net = HealthIndicatorNet(input_dim, hidden_dims)
        self.rul_head = nn.Linear(1, 1)  # simple mapping from HI to RUL, illustrative

    def forward(self, x):
        hi = self.hi_net(x)                  # (batch, T)
        rul_pred = self.rul_head(hi.unsqueeze(-1)).squeeze(-1)  # (batch, T)
        return rul_pred, hi

model = RULWithHI(input_dim=14)
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
mse = nn.MSELoss()
lambda_mono = 0.1

for x_batch, y_batch in train_loader:
    optimizer.zero_grad()
    rul_pred, hi = model(x_batch)
    rul_loss = mse(rul_pred, y_batch)
    mono_loss = monotonicity_loss(hi)
    loss = rul_loss + lambda_mono * mono_loss
    loss.backward()
    optimizer.step()
```

### Output

Applying the trained HI network to a full run-to-failure trajectory produces a scalar sequence that, when plotted against cycle index, ideally shows a flat or slowly varying signal during early healthy life followed by a clear, increasingly steep upward trend approaching failure. Computing the formal monotonicity, trendability, and prognosability metrics on this learned HI (against a hand-engineered baseline such as raw vibration RMS) provides a quantitative basis for deciding whether the learned representation genuinely improves HI quality or merely reproduces what a simpler statistical feature already captured.

### Comparing HI Construction Approaches

```mermaid
flowchart TD
    A[Available data?] --> B{Failure labels available?}
    B -->|No, healthy-state only| C[Unsupervised: autoencoder reconstruction error or latent distance]
    B -->|No, but multiple units' full histories| D[Self-supervised contrastive representation learning]
    B -->|Yes, run-to-failure with RUL labels| E[Supervised representation learning with monotonicity regularization]
    C --> F[Evaluate via Monotonicity, Trendability, Prognosability metrics]
    D --> F
    E --> F
    F --> G{Outperforms hand-engineered baseline HI?}
    G -->|Yes| H[Adopt learned HI for downstream RUL model]
    G -->|No| I[Retain or combine with hand-engineered HI]
```

### Common Pitfalls

- Adopting a learned HI purely because it comes from a sophisticated representation-learning method, without benchmarking it against simple hand-engineered features (RMS, kurtosis) using the formal monotonicity/trendability/prognosability metrics — a learned representation is not automatically superior.
- Training the representation-learning objective (reconstruction, contrastive, or otherwise) without any explicit connection to HI quality, then being surprised when the resulting learned signal is non-monotonic or noisy despite achieving low training loss on its primary objective.
- Evaluating HI quality metrics on only a single unit's trajectory rather than averaging across the available population, which can produce a misleadingly favorable or unfavorable assessment driven by that unit's particular noise characteristics.
- Failing to account for operating-condition variation when constructing or evaluating an HI across a multi-regime dataset, mistaking condition-driven variance for degradation-driven variance (or vice versa).
- Using an unbounded learned HI output without normalization, which can complicate downstream threshold-based RUL extrapolation and cross-unit comparison; bounding the output (e.g., via a sigmoid) or normalizing post hoc against the healthy-state baseline is common practice.

### Comparison of HI Construction Paradigms

| Approach | Requires failure labels | Directly optimizes HI quality metrics | Interpretability | Typical data requirement |
| --- | --- | --- | --- | --- |
| Hand-engineered (RMS, kurtosis, etc.) | No | No (post hoc evaluation only) | High | Minimal (formula-based) |
| Unsupervised autoencoder (reconstruction/latent distance) | No | No (incidental) | Low–moderate | Healthy-state operational data |
| Self-supervised contrastive | No | Partially (via pretext task design) | Low | Multiple units' full operating histories |
| Supervised with monotonicity regularization | Yes | Yes (explicit loss term) | Low–moderate | Labeled run-to-failure data |

**Related Topics**

- Monotonicity, Trendability, and Prognosability Metrics for HI Evaluation
- Hand-Engineered Statistical Features for Condition Monitoring (RMS, Kurtosis, Crest Factor)
- Contrastive and Self-Supervised Learning for Time-Series Representation
- Autoencoder-Based Anomaly Detection and Latent-Space Distance Scoring
- Multi-Condition Normalization Prior to Health Indicator Construction
- Threshold-Crossing and Extrapolation-Based RUL Estimation from Health Indicators