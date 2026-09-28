## Contrastive Learning for Condition Monitoring

### Overview

Contrastive learning trains a representation by explicitly teaching a model which pairs of inputs should be considered "similar" and which should be considered "dissimilar," pulling similar pairs' embeddings together and pushing dissimilar pairs' embeddings apart in the learned latent space — without requiring explicit failure or fault-type labels. For condition monitoring, this self-supervised paradigm is particularly attractive because labeled fault data is typically scarce (most operational data reflects healthy or slowly-drifting states, and labeled examples of specific fault types or precise failure onset times are expensive or impossible to obtain in bulk), while the pretext task of defining plausible positive and negative pairs from unlabeled sensor streams can be constructed from domain knowledge about operating conditions, temporal proximity, or sensor augmentation invariances.

### Key Points

- **Core mechanism**: An encoder maps augmented or naturally occurring pairs of inputs into an embedding space; a contrastive loss pulls positive pairs' embeddings close together and pushes negative pairs' embeddings apart, typically measured via cosine similarity in the embedding space.
- **Pair construction is the central design decision**: Unlike supervised learning, where labels define positives/negatives directly, contrastive learning for condition monitoring requires domain-informed heuristics — temporal proximity, augmentation invariance, or operating-condition matching — to define what counts as a "positive" pair.
- **InfoNCE loss**: The standard contrastive objective, framing the task as an implicit classification problem — identify the true positive among a batch of negatives — via a softmax over similarity scores.
- **Data augmentation for time series**: Unlike images (where crop, flip, and color jitter are standard), effective augmentations for sensor signals require domain knowledge — jittering, scaling, time-warping, and window-cropping are common, but must be chosen to preserve the class/condition identity being contrasted.
- **Downstream transfer**: The value of contrastive pretraining is typically evaluated by how well the learned representation transfers to a downstream supervised task (fault classification, RUL regression, anomaly detection) with limited labeled data — the representation itself is not usually the end goal.
- **Negative pair quality matters**: Poorly chosen negatives (e.g., two segments that are actually similar in condition but treated as negatives) can actively harm representation quality, a phenomenon sometimes called false negative contamination.

### The InfoNCE Contrastive Objective

Given an anchor embedding $z_i$, a positive embedding $z_i^+$, and a set of negative embeddings $\{z_j\}_{j \neq i}$ (commonly other samples in the same training batch), the InfoNCE loss is:

$$\mathcal{L}_{InfoNCE} = -\log \frac{\exp\big(\text{sim}(z_i, z_i^+) / \tau\big)}{\exp\big(\text{sim}(z_i, z_i^+)/\tau\big) + \sum_{j} \exp\big(\text{sim}(z_i, z_j)/\tau\big)}$$

where $\text{sim}(u,v) = \frac{u^\top v}{\lVert u \rVert \lVert v \rVert}$ is cosine similarity and $\tau$ is a temperature hyperparameter controlling how sharply the loss penalizes near-miss negatives (lower $\tau$ sharpens the distribution, more strongly penalizing negatives that are almost as similar as the positive). This objective can be interpreted as a $(N+1)$-way classification task: given the anchor, correctly identify its positive among $N$ negatives.

### Pair Construction Strategies for Condition Monitoring

**Contrastive Pair Construction Strategies (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Positive Pair Construction Strategies (svg_diagram)</text>


<text x="150" y="60" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Augmentation</text>

<rect x="60" y="80" width="90" height="50" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="105" y="108" font-family="sans-serif" font-size="10" text-anchor="middle">Segment x</text>

<rect x="60" y="160" width="90" height="50" fill="`#bfdbfe`" stroke="`#1e40af`" />

<text x="105" y="182" font-family="sans-serif" font-size="9" text-anchor="middle">Jitter/warp</text>

<text x="105" y="196" font-family="sans-serif" font-size="9" text-anchor="middle">→ x' (positive)</text>

<line x1="105" y1="130" x2="105" y2="160" stroke="`#374151`" stroke-width="1.5" marker-end="url(#cl)" />



<text x="380" y="60" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Temporal Proximity</text>

<rect x="300" y="90" width="50" height="40" fill="`#fde68a`" stroke="`#b45309`" />

<text x="325" y="115" font-family="sans-serif" font-size="9" text-anchor="middle">t</text>

<rect x="370" y="90" width="50" height="40" fill="`#fde68a`" stroke="`#b45309`" />

<text x="395" y="115" font-family="sans-serif" font-size="9" text-anchor="middle">t+δ</text>

<text x="360" y="150" font-family="sans-serif" font-size="9" text-anchor="middle">nearby in time → positive</text>

<rect x="440" y="90" width="50" height="40" fill="`#fecaca`" stroke="`#991b1b`" />

<text x="465" y="115" font-family="sans-serif" font-size="9" text-anchor="middle">t+1000</text>

<text x="465" y="150" font-family="sans-serif" font-size="9" text-anchor="middle">distant → negative</text>



<text x="650" y="60" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Condition Matching</text>

<rect x="580" y="90" width="60" height="40" fill="`#bbf7d0`" stroke="`#065f46`" />

<text x="610" y="115" font-family="sans-serif" font-size="9" text-anchor="middle">Unit A, cond X</text>

<rect x="660" y="90" width="60" height="40" fill="`#bbf7d0`" stroke="`#065f46`" />

<text x="690" y="115" font-family="sans-serif" font-size="9" text-anchor="middle">Unit B, cond X</text>

<text x="650" y="150" font-family="sans-serif" font-size="9" text-anchor="middle">same condition → positive</text>

<rect x="740" y="90" width="60" height="40" fill="`#fecaca`" stroke="`#991b1b`" />

<text x="770" y="115" font-family="sans-serif" font-size="9" text-anchor="middle">Unit A, cond Y</text>

<text x="770" y="150" font-family="sans-serif" font-size="9" text-anchor="middle">diff condition → negative</text>

<text x="450" y="280" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">Each strategy encodes a different domain assumption about what should be invariant</text>

<text x="450" y="298" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">in the learned embedding — noise, timing, or operating condition</text>

</svg>

**1. Augmentation-invariance pairs**: An anchor segment $x$ and an augmented version $x' = \text{aug}(x)$ (jittering, scaling, time-warping, window cropping) form a positive pair; other segments in the batch serve as negatives. This teaches the encoder to be invariant to nuisance transformations that should not change the perceived condition/health state.

**2. Temporal-proximity pairs**: Segments close together in time within the same unit's operating history are treated as positives (since degradation typically changes slowly, nearby-in-time segments should have similar health states); segments far apart in time (or from different life stages) serve as negatives. This directly encodes an inductive bias toward smooth, trendable representations relevant to health indicator construction.

**3. Operating-condition matching pairs**: Segments recorded under matching operating conditions (load, speed, ambient temperature) — potentially from different physical units — are treated as positives, while segments under differing conditions are treated as negatives. This encourages a representation that separates condition-driven variance from degradation-driven variance, which is valuable for multi-regime datasets where naive representations conflate the two sources of variation.

**4. Multi-view / multi-sensor pairs**: When multiple sensors observe the same underlying physical event (e.g., vibration and acoustic emission sensors on the same bearing), representations of the same time window from different sensor modalities can be treated as positive pairs, encouraging a representation that captures the shared underlying physical state rather than modality-specific noise.

### Time-Series-Appropriate Data Augmentations

| Augmentation | Mechanism | Preserves | Caution |
| --- | --- | --- | --- |
| Jittering | Add small Gaussian noise | Overall trend/shape | Should not exceed realistic sensor noise floor |
| Scaling | Multiply signal by a random factor near 1 | Waveform shape | May not be appropriate if amplitude itself is degradation-relevant |
| Time-warping | Locally stretch/compress the time axis | Overall waveform pattern | Excessive warping can distort fault-frequency-specific signatures |
| Window cropping | Extract a random sub-window from a longer segment | Local pattern of interest | Crop length must retain enough context for the target task |
| Permutation of sub-segments | Shuffle order of small sub-segments | Overall statistical content | Can destroy genuinely sequential/temporal dependencies — use cautiously |

Selection should be validated against domain knowledge: an augmentation that alters the physical quantity the model is meant to detect (e.g., amplitude scaling when amplitude itself indicates fault severity) can actively teach the model an incorrect invariance.

### Example: Contrastive Pretraining for Vibration Segments

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

class Encoder(nn.Module):
    def __init__(self, n_channels, embed_dim=128):
        super().__init__()
        self.conv = nn.Sequential(
            nn.Conv1d(n_channels, 32, kernel_size=7, stride=2, padding=3),
            nn.BatchNorm1d(32), nn.ReLU(),
            nn.Conv1d(32, 64, kernel_size=5, stride=2, padding=2),
            nn.BatchNorm1d(64), nn.ReLU(),
            nn.AdaptiveAvgPool1d(1),
        )
        self.proj = nn.Linear(64, embed_dim)

    def forward(self, x):
        h = self.conv(x).squeeze(-1)
        return F.normalize(self.proj(h), dim=-1)  # L2-normalized embedding


def augment(x, noise_std=0.05, scale_range=(0.9, 1.1)):
    x_aug = x + torch.randn_like(x) * noise_std
    scale = torch.empty(x.size(0), 1, 1, device=x.device).uniform_(*scale_range)
    return x_aug * scale


def info_nce_loss(z1, z2, temperature=0.1):
    """
    z1, z2: (batch, embed_dim), L2-normalized, positive pairs at matching indices.
    """
    batch_size = z1.size(0)
    representations = torch.cat([z1, z2], dim=0)          # (2N, embed_dim)
    sim_matrix = representations @ representations.T        # (2N, 2N) cosine sim (already normalized)

    # mask out self-similarity
    mask = torch.eye(2 * batch_size, device=z1.device, dtype=torch.bool)
    sim_matrix.masked_fill_(mask, float('-inf'))

    # positive index for each row: i <-> i+N (and vice versa)
    positive_idx = torch.arange(2 * batch_size, device=z1.device)
    positive_idx = (positive_idx + batch_size) % (2 * batch_size)

    logits = sim_matrix / temperature
    loss = F.cross_entropy(logits, positive_idx)
    return loss


# Training loop
encoder = Encoder(n_channels=3, embed_dim=128)
optimizer = torch.optim.Adam(encoder.parameters(), lr=1e-3)

for x_batch in unlabeled_vibration_loader:
    # x_batch: (batch, n_channels, T)
    x1 = augment(x_batch)
    x2 = augment(x_batch)
    z1 = encoder(x1)
    z2 = encoder(x2)
    loss = info_nce_loss(z1, z2, temperature=0.1)

    optimizer.zero_grad()
    loss.backward()
    optimizer.step()
```

Downstream transfer: freezing or fine-tuning the pretrained encoder for a supervised task with limited labels:

```python
class DownstreamClassifier(nn.Module):
    def __init__(self, pretrained_encoder, n_classes, freeze_encoder=True):
        super().__init__()
        self.encoder = pretrained_encoder
        if freeze_encoder:
            for p in self.encoder.parameters():
                p.requires_grad = False
        self.head = nn.Linear(128, n_classes)

    def forward(self, x):
        with torch.set_grad_enabled(not self._encoder_frozen()):
            z = self.encoder(x)
        return self.head(z)

    def _encoder_frozen(self):
        return not next(self.encoder.parameters()).requires_grad
```

### Output

After contrastive pretraining on a large corpus of unlabeled vibration segments, the resulting encoder can be evaluated via a linear-probe protocol: freeze the encoder, train only a linear classifier on top using a small labeled subset (e.g., a handful of labeled fault-type examples), and measure classification accuracy. A well-pretrained contrastive encoder typically achieves substantially better linear-probe accuracy with limited labels than a randomly initialized or purely reconstruction-pretrained encoder, since the contrastive pretext task has already organized the embedding space around meaningful condition-relevant structure. Visualizing the learned embedding space (via t-SNE or UMAP) commonly shows distinct clusters corresponding to different operating conditions or health states, even though no labels were used during pretraining.

### Downstream Transfer Evaluation Protocol

```mermaid
flowchart TD
    A[Large unlabeled sensor corpus] --> B[Contrastive pretraining]
    B --> C[Pretrained encoder]
    C --> D[Freeze encoder weights]
    D --> E[Linear probe: train small classifier/regressor on limited labels]
    E --> F{Downstream task}
    F --> G[Fault classification]
    F --> H[RUL regression]
    F --> I[Anomaly detection]
    C --> J[Fine-tune entire network end-to-end on labeled data]
    J --> F
```

### Common Pitfalls

- Choosing augmentations that alter the physical property being contrasted (e.g., amplitude scaling for a task where fault severity is amplitude-dependent), teaching the model an invariance that actively discards diagnostically relevant information.
- False negative contamination: treating two segments as negatives (from different batch positions) when they actually share the same underlying health/condition state, which pushes their embeddings apart despite genuine similarity — this is a known failure mode of batch-based negative sampling and is more likely when the underlying condition classes are imbalanced or the batch is small relative to the number of distinct conditions present.
- Using a temperature $\tau$ that is poorly tuned — too high flattens the similarity distribution and weakens the learning signal; too low can cause training instability or over-sensitivity to a small number of hard negatives.
- Evaluating the pretrained representation only via the contrastive loss value itself rather than downstream transfer performance (linear probe accuracy, fine-tuned task metrics) — the contrastive loss is a training objective, not a direct measure of representation usefulness for the actual condition-monitoring task.
- Applying contrastive pretraining when abundant labeled data is already available for the target task; the benefit of self-supervised pretraining is largest precisely when labels are scarce, and in a label-rich regime, a directly supervised approach may be simpler and equally or more effective.

### Comparison: Contrastive vs. Autoencoder-Based Representation Learning

| Property | Autoencoder-based | Contrastive |
| --- | --- | --- |
| Requires labels | No | No |
| Pretext task | Reconstruct input | Discriminate positive from negative pairs |
| Requires domain-informed augmentation/pair design | Minimal (corruption scheme for denoising variant) | Central design decision |
| Typical evaluation | Reconstruction error / anomaly score directly | Downstream task transfer (linear probe, fine-tuning) |
| Sensitivity to design choices | Moderate (corruption/architecture choices) | High (pair construction and augmentation choices strongly affect representation quality) |
| Best suited for | Direct anomaly scoring, health indicator construction | Pretraining for downstream classification/regression with limited labels |

**Related Topics**

- SimCLR, MoCo, and BYOL-Style Contrastive Frameworks Adapted for Time Series
- Time-Series Data Augmentation Design and Validation
- Linear Probing and Fine-Tuning Evaluation Protocols for Pretrained Encoders
- Multi-Sensor / Multi-Modal Contrastive Learning for Sensor Fusion
- False Negative Mitigation Strategies in Contrastive Learning (Debiased/Supervised Contrastive Loss)
- Combining Contrastive Pretraining with Health Indicator Monotonicity Objectives