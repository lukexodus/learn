## Contrastive Learning Across Modalities

### Overview

Cross-modal contrastive learning trains an encoder for each sensor modality (vibration, thermal, acoustic, current signature, etc.) such that embeddings originating from the same underlying physical event — the same machine, at the same time, under the same condition — are pulled close together in a shared embedding space, while embeddings from unrelated events are pushed apart. Unlike single-modality contrastive learning, where positive pairs are constructed via augmentation of one signal, cross-modal contrastive learning uses the natural co-occurrence of different sensor streams as the source of positive pairs, requiring no manual augmentation design and no labels.

### Core Principle: Co-Occurrence as Supervisory Signal

**Key Points**

- Two modality streams observed on the same asset at the same timestamp are treated as a positive pair (they describe the same underlying mechanical state).
- Streams from different timestamps, or from different assets, are treated as negative pairs.
- This exploits a naturally occurring alignment signal (temporal and spatial co-location) instead of requiring an annotator to say "this is a fault" or "this is normal."
- The learned joint embedding space implicitly captures physical correlations between modalities — e.g., that a specific vibration signature co-occurs with a specific thermal gradient during bearing degradation — without ever being told this explicitly.

### Formal Objective: InfoNCE for Cross-Modal Pairs

Given a batch of $N$ paired samples $\{(x_i^{vib}, x_i^{thermal})\}_{i=1}^N$, encoders $f_{vib}$ and $f_{thermal}$ produce embeddings $z_i^{vib} = f_{vib}(x_i^{vib})$ and $z_i^{thermal} = f_{thermal}(x_i^{thermal})$. The symmetric InfoNCE loss (as used in CLIP-style cross-modal pretraining) is:

$$\mathcal{L}_{v \to t} = -\frac{1}{N}\sum_{i=1}^N \log \frac{\exp(\text{sim}(z_i^{vib}, z_i^{thermal})/\tau)}{\sum_{j=1}^N \exp(\text{sim}(z_i^{vib}, z_j^{thermal})/\tau)}$$



$$\mathcal{L}_{t \to v} = -\frac{1}{N}\sum_{i=1}^N \log \frac{\exp(\text{sim}(z_i^{thermal}, z_i^{vib})/\tau)}{\sum_{j=1}^N \exp(\text{sim}(z_i^{thermal}, z_j^{vib})/\tau)}$$



$$\mathcal{L}_{total} = \frac{1}{2}\left(\mathcal{L}_{v \to t} + \mathcal{L}_{t \to v}\right)$$

where $\text{sim}(\cdot,\cdot)$ is typically cosine similarity, and $\tau$ is a learnable or fixed temperature hyperparameter controlling how sharply the softmax weights nearby versus distant pairs. The symmetric formulation trains both directions (vibration-to-thermal retrieval and thermal-to-vibration retrieval) simultaneously, encouraging a well-aligned bidirectional embedding space.

For more than two modalities, the loss is typically summed over all pairwise combinations, or all modalities are aligned to one designated "anchor" modality.

### Negative Pair Construction

Negative pairs come from two sources:

- **In-batch negatives**: for a given anchor sample $i$, every other sample $j \neq i$ in the same training batch serves as a negative, which is why larger batch sizes generally improve contrastive learning quality — more negatives per anchor produce a harder, more informative training signal.
- **Hard negative mining**: negatives that are superficially similar but semantically distinct (e.g., vibration-thermal pairs from the same asset but *different* operating regimes) are deliberately oversampled, since random negatives are often trivially easy to distinguish, providing limited training signal in later stages of training.

### Architecture

```mermaid
flowchart TD
    A[Vibration Window] --> AE[Vibration Encoder f_vib]
    B[Thermal Frame] --> BE[Thermal Encoder f_thermal]
    C[Acoustic Window] --> CE[Acoustic Encoder f_acoustic]
    AE --> P1[Projection Head]
    BE --> P2[Projection Head]
    CE --> P3[Projection Head]
    P1 --> S[Shared Embedding Space]
    P2 --> S
    P3 --> S
    S --> L[Pairwise InfoNCE Loss]
```

Each modality-specific encoder is typically followed by a small **projection head** (a shallow MLP) that maps the encoder's native representation into the shared embedding dimensionality — a design choice inherited from SimCLR, where the projection head is discarded after pretraining and only the underlying encoder representation is retained for downstream tasks, since the projection head tends to discard information useful for downstream tasks in favor of information useful specifically for the contrastive objective.

### Modality-Specific Encoder Choices

| Modality | Common Encoder | Input Representation |
| --- | --- | --- |
| Vibration | 1D-CNN or Transformer | Raw waveform or STFT spectrogram |
| Thermal | 2D-CNN (ResNet-style) | Thermal image frame |
| Acoustic | 1D-CNN or 2D-CNN | Raw waveform or mel-spectrogram |
| Current signature | 1D-CNN or Transformer | Raw waveform or FFT magnitude spectrum |

Each encoder can be pretrained independently on unimodal self-supervised objectives first (e.g., masked signal modeling) and then jointly fine-tuned with the cross-modal contrastive objective, which often improves stability over training all encoders from random initialization directly against the contrastive loss.

### Downstream Applications of the Joint Embedding Space

**1. Cross-Modal Retrieval**: given a vibration signature, retrieve the most similar thermal or acoustic signatures from a historical database — useful for finding past occurrences of a similar fault pattern across a fleet even when the original event was only labeled in one modality.

**2. Missing-Modality Inference**: because embeddings from different modalities are aligned in the same space, a downstream classifier trained using thermal embeddings can, to some degree, generalize to vibration embeddings at inference time if a thermal sensor is unavailable, since both embeddings occupy a semantically consistent space. [Inference: the degree of this cross-modal transfer depends on how tightly the modalities were aligned during pretraining and is not guaranteed to match full-modality performance.]

**3. Zero-Shot Anomaly Detection**: an anomaly is flagged when the cross-modal similarity between simultaneously observed modalities drops below the level typically seen during normal operation — i.e., when vibration and thermal embeddings stop "agreeing" with each other, which can indicate a fault is causing one modality to diverge from its usual correlated behavior.

$$\text{CrossModalAnomalyScore}(t) = 1 - \text{sim}\left(z_{vib}(t), z_{thermal}(t)\right)$$

**4. Downstream Fine-Tuning**: any of the modality-specific encoders (or the fused embedding) can be used as initialization for a supervised fault-classification or RUL-regression head, benefiting from the representation quality learned during large-scale unlabeled contrastive pretraining.

### Example: Cross-Modal Contrastive Pretraining for a Pump Fleet

**Example**

1. **Data collection**: 200 centrifugal pumps instrumented with accelerometers and IR thermal cameras, streaming continuously for 4 months, entirely unlabeled.
2. **Pair construction**: for each pump, extract paired (vibration window, thermal frame) samples every 10 seconds, yielding several million pairs.
3. **Training**: 1D-CNN vibration encoder + 2D-CNN thermal encoder, both with 128-dim projection heads, trained with symmetric InfoNCE, batch size 512, $\tau = 0.07$.
4. **Validation via retrieval accuracy**: measure top-5 retrieval accuracy — given a vibration embedding, does the correct paired thermal frame appear in the 5 nearest neighbors out of a held-out set of 1,000 candidates.
5. **Downstream deployment**: freeze encoders, compute cross-modal similarity continuously; flag anomalies when similarity drops below the 1st percentile of the historical normal-operation distribution.

**Output**



```
Pump ID: PMP-0117
Timestamp: 2026-05-20 11:15
Vibration-Thermal Cosine Similarity: 0.31 (baseline mean: 0.82, std: 0.06)
Cross-Modal Anomaly Score: 0.69 (threshold: 0.35)
Status: ANOMALY FLAGGED — Modalities diverging from expected correlation
Suggested Interpretation: Possible bearing fault causing localized heating not yet reflected in vibration signature
```

### Common Pitfalls

- **Weak temporal alignment during pair construction**: if the timestamps used to pair vibration and thermal samples are not tightly synchronized, many "positive" pairs will actually be semantically mismatched, degrading the contrastive signal.
- **Batch size too small**: contrastive learning is known to be sensitive to the number of negatives available per batch; too few negatives can produce a collapsed or under-discriminative embedding space.
- **Modality imbalance in pretraining data**: if one modality's sensor has substantially more downtime or lower reliability than others, its embedding space may be undertrained relative to the others, weakening missing-modality inference for that specific sensor.
- **Assuming projection-head embeddings are optimal for downstream tasks**: the projection head is optimized specifically for the contrastive objective; for downstream fine-tuning, using the pre-projection encoder representation is generally preferred.

### Conclusion

Cross-modal contrastive learning provides a label-free mechanism for aligning vibration, thermal, and acoustic representations into a shared embedding space by exploiting the natural co-occurrence of sensor streams observed on the same asset at the same time. The resulting joint embedding space supports cross-modal retrieval, missing-modality robustness, zero-shot anomaly detection via cross-modal divergence, and serves as a strong initialization for downstream supervised fault classification and RUL estimation — making it a central technique for scaling predictive maintenance systems across large, heterogeneously-instrumented equipment fleets.

**Next Steps**

- CLIP-Style Architectures Adapted to Industrial Sensor Data
- Temperature Hyperparameter Tuning and Its Effect on Embedding Geometry
- Hard Negative Mining Strategies for Fault-Adjacent Operating Conditions
- Cross-Modal Retrieval Evaluation Metrics (Recall@K, Mean Reciprocal Rank)
- Extending Pairwise Contrastive Objectives to Three or More Modalities
- Combining Contrastive Pretraining with Masked Modality Reconstruction