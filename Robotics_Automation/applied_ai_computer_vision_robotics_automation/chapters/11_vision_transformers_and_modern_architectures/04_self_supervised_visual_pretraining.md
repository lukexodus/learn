## Self-Supervised Visual Pretraining


### Overview

Self-supervised visual pretraining trains a vision encoder on unlabeled images by constructing a pretext task whose supervisory signal is derived from the data itself rather than from human annotations. The resulting encoder produces representations that transfer to downstream tasks (classification, detection, segmentation) via linear probing or fine-tuning. This paradigm removes the bottleneck of large labeled datasets and has become the dominant pretraining strategy for Vision Transformers (ViTs).

### Core Paradigms

**1. Contrastive Learning**

Contrastive methods learn representations by pulling together embeddings of augmented views of the same image (positive pairs) while pushing apart embeddings of different images (negative pairs).

- **SimCLR**: Uses a large batch of negatives drawn from the same batch, two random augmentations per image, an encoder $f(\cdot)$, and a projection head $g(\cdot)$. The loss is the normalized temperature-scaled cross-entropy (NT-Xent):

$$\mathcal{L}_{i,j} = -\log \frac{\exp(\text{sim}(z_i, z_j)/\tau)}{\sum_{k=1}^{2N} \mathbb{1}_{[k \neq i]} \exp(\text{sim}(z_i, z_k)/\tau)}$$

where $\text{sim}(u,v) = u^\top v / (\|u\|\|v\|)$ and $\tau$ is a temperature hyperparameter.

- **MoCo (Momentum Contrast)**: Maintains a queue of negative keys and a momentum-updated key encoder $\theta_k \leftarrow m\theta_k + (1-m)\theta_q$ to decouple batch size from the number of negatives, making large-scale contrastive learning tractable on smaller batches.

**2. Self-Distillation Without Negatives**

- **BYOL (Bootstrap Your Own Latent)**: Uses an online network and a target network (exponential moving average of the online weights). The online network predicts the target's projection of a differently augmented view. No negative pairs are used; collapse is empirically avoided through the asymmetric predictor head and stop-gradient on the target branch.
- **DINO (self-**DI**stillation with **NO** labels)**: A student-teacher setup where both are ViTs. The teacher is an EMA of the student. Centering and sharpening of the teacher's output distribution prevent collapse. DINO is notable for producing attention maps that emerge as unsupervised object segmentation masks. [Unverified: the strength of this segmentation-like behavior varies across object categories and training configurations.]

**3. Masked Image Modeling (MIM)**

Inspired by masked language modeling (BERT), MIM masks patches of an image and trains the model to reconstruct them.

- **MAE (Masked Autoencoders)**: Masks a high proportion (typically ~75%) of image patches. An asymmetric encoder-decoder architecture processes only the visible patches in the (large) encoder, while a lightweight decoder reconstructs pixel values for masked patches. The high masking ratio is possible because natural images have high spatial redundancy.
- **BEiT**: Instead of reconstructing raw pixels, BEiT predicts discrete visual tokens produced by a pretrained tokenizer (e.g., a discrete VAE), analogous to predicting a vocabulary of visual "words."
- **SimMIM**: Simplifies MIM by using a linear prediction head directly on raw pixel values with an $\ell_1$ reconstruction loss, showing that heavy decoder design is not strictly necessary.

### Comparison of Pretext Objectives

| Method | Signal Source | Negative Pairs? | Typical Backbone | Reconstruction Target |
| --- | --- | --- | --- | --- |
| SimCLR | Augmented views | Yes | ResNet / ViT | N/A (contrastive) |
| MoCo v3 | Augmented views | Yes (queue) | ResNet / ViT | N/A (contrastive) |
| BYOL | Augmented views | No | ResNet / ViT | N/A (predictive) |
| DINO | Augmented views | No | ViT | N/A (distillation) |
| MAE | Masked patches | No | ViT | Raw pixels |
| BEiT | Masked patches | No | ViT | Discrete visual tokens |

### Architecture Diagram: MAE Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">MAE Pretraining Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="140" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="90" y="95" text-anchor="middle" font-size="12">Input Image</text>
<text x="90" y="112" text-anchor="middle" font-size="11">(patchified)</text>
<line x1="160" y1="100" x2="220" y2="100" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<rect x="220" y="60" width="140" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="290" y="95" text-anchor="middle" font-size="12">Random Masking</text>
<text x="290" y="112" text-anchor="middle" font-size="11">(~75% removed)</text>
<line x1="360" y1="100" x2="420" y2="100" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<rect x="420" y="60" width="140" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="490" y="95" text-anchor="middle" font-size="12">ViT Encoder</text>
<text x="490" y="112" text-anchor="middle" font-size="11">(visible patches only)</text>
<line x1="560" y1="100" x2="620" y2="100" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<rect x="620" y="60" width="140" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="690" y="95" text-anchor="middle" font-size="12">Lightweight</text>
<text x="690" y="112" text-anchor="middle" font-size="11">Decoder</text>
<line x1="690" y1="140" x2="690" y2="200" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<rect x="590" y="200" width="200" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="690" y="225" text-anchor="middle" font-size="12">Reconstructed</text>
<text x="690" y="242" text-anchor="middle" font-size="11">Pixel Patches</text>
<line x1="590" y1="230" x2="90" y2="230" stroke="black" stroke-width="1" stroke-dasharray="4" />
<line x1="90" y1="230" x2="90" y2="140" stroke="black" stroke-width="1" stroke-dasharray="4" marker-end="url(#arrow)" />
<text x="340" y="245" text-anchor="middle" font-size="11">L2 / L1 loss vs. original masked patches</text>
</svg>

### Training Flow (Mermaid)

```mermaid
flowchart TD
    A[Unlabeled Image Dataset] --> B{Pretext Task Type}
    B -->|Contrastive| C[Generate 2+ Augmented Views]
    B -->|Masked Modeling| D[Mask Random Patches]
    C --> E[Encoder + Projection Head]
    E --> F[Contrastive Loss NT-Xent]
    D --> G[Encoder on Visible Patches]
    G --> H[Decoder Reconstructs Masked Patches]
    H --> I[Reconstruction Loss L1/L2]
    F --> J[Update Encoder Weights]
    I --> J
    J --> K[Frozen/Fine-tuned Encoder for Downstream Task]
```

### Key Points

- **Augmentation strategy is critical** for contrastive methods: random resized crop, color jitter, Gaussian blur, and grayscale conversion collectively define what invariances the encoder learns. Aggressive cropping in particular drives most of the performance in SimCLR-style methods.
- **Collapse avoidance** differs by family: contrastive methods use explicit negatives; BYOL/DINO rely on architectural asymmetry (predictor head, stop-gradient, EMA teacher) and, for DINO, output centering/sharpening.
- **MIM methods scale well with ViT** because the transformer's patch-based tokenization naturally aligns with a masking-and-reconstruction objective, unlike CNNs where masked regions get "smeared" by convolution and pooling.
- **Evaluation protocol** typically follows two axes: linear probing (freeze backbone, train linear classifier) tests linear separability; end-to-end fine-tuning tests full transfer quality. MIM methods (e.g., MAE) tend to underperform contrastive methods under linear probing but match or exceed them after fine-tuning. [Inference: this gap is generally attributed to MIM representations being less linearly separable but more fine-tuning-friendly; exact magnitude is architecture- and dataset-dependent.]

### Example: MAE-Style Masking and Loss (PyTorch-like pseudocode)

```python
import torch
import torch.nn.functional as F

def random_masking(patches, mask_ratio=0.75):
    # patches: (B, N, D)
    B, N, D = patches.shape
    len_keep = int(N * (1 - mask_ratio))
    noise = torch.rand(B, N, device=patches.device)
    ids_shuffle = torch.argsort(noise, dim=1)
    ids_keep = ids_shuffle[:, :len_keep]
    visible = torch.gather(patches, 1, ids_keep.unsqueeze(-1).repeat(1, 1, D))
    return visible, ids_shuffle, len_keep

def mae_loss(pred_patches, target_patches, mask):
    # pred_patches, target_patches: (B, N, patch_dim)
    # mask: (B, N) with 1 for masked positions
    loss = (pred_patches - target_patches) ** 2
    loss = loss.mean(dim=-1)  # per-patch MSE
    loss = (loss * mask).sum() / mask.sum()  # average over masked patches only
    return loss
```

### Practical Considerations for Deployment

- **Compute budget**: Contrastive methods (SimCLR) require large batch sizes (often 4096+) or memory banks to supply enough negatives, which is compute-intensive. MoCo and MAE reduce this dependency — MAE in particular is efficient because the encoder only processes ~25% of patches during pretraining.
- **Downstream task alignment**: For dense prediction tasks (segmentation, detection), MIM-pretrained backbones (MAE, BEiT) are generally reported to transfer competitively because reconstruction forces the model to retain spatial/local detail, whereas contrastive objectives can bias toward global, instance-level invariance. [Inference: relative ranking depends on the specific downstream benchmark and fine-tuning protocol used.]
- **Robotics/CV pipeline integration**: In applied robotics contexts, self-supervised pretraining on domain-specific unlabeled footage (e.g., warehouse or field camera streams) before fine-tuning on a small labeled set is a common strategy to reduce annotation cost for perception modules.

### Next Steps

- Masked Autoencoders (MAE) — architecture deep dive
- DINOv2 and scaling self-supervised ViTs to large curated datasets
- Contrastive Language-Image Pretraining (CLIP) as a multimodal extension
- Linear probing vs. fine-tuning evaluation protocols
- Knowledge distillation from self-supervised teachers to compact student models for edge deployment