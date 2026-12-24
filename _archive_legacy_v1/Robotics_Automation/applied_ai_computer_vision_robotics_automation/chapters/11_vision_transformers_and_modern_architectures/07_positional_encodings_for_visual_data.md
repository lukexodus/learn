## Positional Encodings for Visual Data


### Overview

Self-attention is inherently permutation-invariant: without additional information, a transformer treats a sequence of image patches as an unordered set, discarding spatial structure that is critical for visual understanding. Positional encodings (PE) inject spatial location information into the token representations so the model can reason about relative and absolute positions of patches within an image. Unlike 1D sequences (text), visual data is fundamentally 2D (or 3D for video/volumetric data), which raises design questions absent in the original Transformer positional encoding formulation.

### Why Vision Requires Special Treatment

- **2D spatial structure**: text tokens have a single, natural linear order; image patches are arranged in a 2D grid, so positional information must encode both row and column location (or be designed to implicitly capture 2D adjacency).
- **Variable input resolution**: images at inference time may have different resolutions than during training, requiring positional encodings that can interpolate or generalize to unseen grid sizes.
- **Translation and scale considerations**: depending on the downstream task, it may be desirable for positional information to be translation-equivariant (detection) or largely irrelevant (classification of a centered object).

### Categories of Positional Encoding

**1. Absolute Positional Encoding (APE)**

Each position in the sequence is assigned a fixed or learned vector added to the patch embedding.

- **Learned absolute PE** (used in the original ViT): a separate trainable embedding vector is learned for each patch position and added to the corresponding patch token. Simple and effective at a fixed resolution, but does not natively generalize to different grid sizes without interpolation.
- **Sinusoidal PE** (adapted from the original Transformer): fixed (non-learned) functions of position, extended to 2D by concatenating or summing separate sinusoidal encodings for row and column indices:

$$PE(x, y, 2i) = \sin\left(\frac{x}{10000^{2i/d}}\right), \quad PE(x, y, 2i+1) = \cos\left(\frac{y}{10000^{2i/d}}\right)$$

This form is deterministic and can, in principle, extrapolate to unseen sequence lengths, though quality of extrapolation varies. [Unverified: extrapolation quality is architecture- and task-dependent and is not guaranteed to preserve downstream accuracy at resolutions far from training.]

**2. Relative Positional Encoding (RPE)**

Encodes the relative offset between pairs of tokens rather than their absolute position, injected directly into the attention computation rather than added to the input embedding.

- Commonly implemented as a learned bias term added to the attention logits based on the relative $(\Delta x, \Delta y)$ offset between query and key patches:

$$\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^\top}{\sqrt{d}} + B_{rel}\right)V$$

where $B_{rel}$ is indexed by relative position.

- **Swin Transformer** uses a relative position bias table indexed by 2D relative coordinates within each attention window, which is more naturally suited to windowed attention than a single global absolute encoding.

**3. Convolution-Based / Implicit Positional Encoding**

- **Conditional Positional Encoding (CPE)**, as used in **CPVT**, generates position information dynamically using a depthwise convolution applied to the token sequence reshaped into a 2D grid, rather than a fixed lookup table. This makes the encoding input-dependent and naturally adaptive to variable resolutions.
- Some hybrid architectures (e.g., those with a convolutional stem) rely on the convolution's inherent locality/translation-equivariance to implicitly encode position, reducing or eliminating the need for an explicit PE module.

**4. Rotary Positional Embeddings (RoPE) Adapted for Vision**

Originally developed for language models, RoPE encodes position by rotating query/key vectors in a manner dependent on their position, so that the dot product between rotated vectors depends only on their relative offset. 2D extensions apply independent rotations along the row and column axes, and have been adopted in some recent ViT variants for their favorable extrapolation properties to longer sequences/higher resolutions. [Unverified: adoption of 2D RoPE in vision transformers is more recent and less universally standardized than in language models; behavior for arbitrary aspect ratios should be verified against the specific implementation used.]

### Comparison Table

| Method | Position Info Location | Learned or Fixed | Resolution Generalization | Notable Use |
| --- | --- | --- | --- | --- |
| Learned Absolute PE | Added to input embedding | Learned | Poor (requires interpolation) | Original ViT |
| Sinusoidal PE (2D) | Added to input embedding | Fixed | Moderate | Various ViT variants |
| Relative PE (bias table) | Added to attention logits | Learned | Good within windows | Swin Transformer |
| Conditional PE (CPE) | Generated via depthwise conv | Learned (dynamic) | Good | CPVT and related hybrids |
| 2D RoPE | Rotation applied to Q/K | Fixed formulation, no added params | Good (by design) | Recent ViT variants |

### Interpolating Learned Positional Embeddings for New Resolutions

When a ViT pretrained at one resolution (and hence one patch grid size) is fine-tuned or evaluated at a different resolution, the learned absolute positional embedding grid must be resized. The standard approach:

1. Reshape the 1D sequence of learned position embeddings back into its original 2D grid (e.g., 14×14 for a 224px image with 16px patches).
2. Apply bicubic interpolation to resize this 2D grid to the new target grid size (e.g., 24×24 for a 384px image).
3. Flatten the interpolated grid back into a 1D sequence to align with the new number of patch tokens.

```python
import torch
import torch.nn.functional as F

def interpolate_pos_embedding(pos_embed, old_grid_size, new_grid_size, embed_dim):
    """
    pos_embed: (1, old_grid_size*old_grid_size, embed_dim) learned position embeddings
    Returns: (1, new_grid_size*new_grid_size, embed_dim)
    """
    pos_embed_2d = pos_embed.reshape(1, old_grid_size, old_grid_size, embed_dim)
    pos_embed_2d = pos_embed_2d.permute(0, 3, 1, 2)  # (1, embed_dim, H, W)

    pos_embed_resized = F.interpolate(
        pos_embed_2d,
        size=(new_grid_size, new_grid_size),
        mode='bicubic',
        align_corners=False
    )

    pos_embed_resized = pos_embed_resized.permute(0, 2, 3, 1)  # (1, H, W, embed_dim)
    pos_embed_resized = pos_embed_resized.reshape(1, new_grid_size * new_grid_size, embed_dim)
    return pos_embed_resized

# Example: ViT-Base pretrained at 224px (14x14 patches) fine-tuned at 384px (24x24 patches)
old_pos_embed = torch.randn(1, 14 * 14, 768)
new_pos_embed = interpolate_pos_embedding(old_pos_embed, old_grid_size=14, new_grid_size=24, embed_dim=768)
print(new_pos_embed.shape)  # torch.Size([1, 576, 768])
```

**Output**:



```
torch.Size([1, 576, 768])
```

### 2D Positional Encoding Grid (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">2D Patch Grid with Positional Indices (svg_diagram)</text>
<g font-size="11" text-anchor="middle">

<g stroke="black" stroke-width="1" fill="none">
<rect x="150" y="60" width="80" height="80" />
<rect x="230" y="60" width="80" height="80" />
<rect x="310" y="60" width="80" height="80" />
<rect x="390" y="60" width="80" height="80" />



```
  <rect x="150" y="140" width="80" height="80" />
  <rect x="230" y="140" width="80" height="80" />
  <rect x="310" y="140" width="80" height="80" />
  <rect x="390" y="140" width="80" height="80" />

  <rect x="150" y="220" width="80" height="80" />
  <rect x="230" y="220" width="80" height="80" />
  <rect x="310" y="220" width="80" height="80" />
  <rect x="390" y="220" width="80" height="80" />
</g>
<text x="190" y="105">(0,0)</text>
<text x="270" y="105">(0,1)</text>
<text x="350" y="105">(0,2)</text>
<text x="430" y="105">(0,3)</text>

<text x="190" y="185">(1,0)</text>
<text x="270" y="185">(1,1)</text>
<text x="350" y="185">(1,2)</text>
<text x="430" y="185">(1,3)</text>

<text x="190" y="265">(2,0)</text>
<text x="270" y="265">(2,1)</text>
<text x="350" y="265">(2,2)</text>
<text x="430" y="265">(2,3)</text>
```

</g>
<line x1="230" y1="100" x2="310" y2="180" stroke="red" stroke-width="1.5" marker-end="url(#arrow2)" />
<text x="330" y="150" font-size="11" fill="red">relative offset (Δrow=1, Δcol=1)</text>
<text x="350" y="360" text-anchor="middle" font-size="12">Relative PE encodes (Δrow, Δcol) between any query/key pair</text>
</svg>

### Positional Encoding Selection Flow (Mermaid)

```mermaid
flowchart TD
    A[Choose Positional Encoding Strategy] --> B{Fixed input resolution across train/inference?}
    B -->|Yes| C[Learned Absolute PE is sufficient]
    B -->|No| D{Need strong extrapolation to new resolutions?}
    D -->|Yes| E[Consider 2D RoPE or Conditional PE]
    D -->|Moderate| F[Learned Absolute PE + Bicubic Interpolation]
    A --> G{Using windowed/local attention?}
    G -->|Yes| H[Relative Position Bias, e.g. Swin-style]
    G -->|No| I[Global absolute or rotary encoding]
```

### Key Points

- **Absolute vs. relative is not purely a performance choice but an architectural fit**: relative position bias integrates naturally with windowed attention (Swin) because relative offsets within a fixed-size window are a small, bounded set of values, whereas a global absolute PE does not localize as cleanly to windows.
- **Resolution mismatch between pretraining and fine-tuning/inference is a common practical failure point**: forgetting to interpolate a learned absolute positional embedding when changing input resolution silently corrupts spatial alignment rather than raising an explicit error (in implementations that reshape without dimension validation) — always verify the positional embedding grid size matches the actual patch grid size after resizing.
- **Conditional/convolution-based positional encoding (CPVT-style)** removes the need for explicit interpolation logic entirely, since the position signal is generated on-the-fly from the input's actual spatial layout, at the cost of adding a (typically small) convolutional operation into the transformer block.
- **Choice of positional encoding interacts with downstream task type**: dense prediction tasks (segmentation, detection) generally benefit from encodings that preserve precise relative spatial relationships (relative PE, RoPE), while global classification tasks are comparatively more tolerant of coarser or interpolated absolute encodings. [Inference: this is a general design heuristic reflected in common architecture choices per task family, not a strict rule with a single definitive benchmark backing it across all model/dataset combinations.]

### Practical Considerations for Applied Vision/Robotics Systems

- **Multi-resolution deployment**: robotics perception systems often need to run the same backbone across multiple camera resolutions or crop sizes (e.g., full-frame vs. region-of-interest crops); choosing a positional encoding scheme with strong resolution generalization (CPE, RoPE) avoids maintaining separate interpolation logic per resolution.
- **Non-square inputs**: many robotics camera feeds are non-square (e.g., wide-angle or letterboxed), so positional encoding schemes assuming a square grid (common in the simplest 2D sinusoidal formulations) should be verified to correctly handle rectangular patch grids, or adapted accordingly.
- **Latency cost**: convolution-based conditional positional encodings add a small compute overhead per forward pass compared to a simple embedding lookup/addition; this is typically negligible but should be included in latency profiling for edge deployment.

### Next Steps

- Relative position bias implementation details in Swin Transformer's windowed attention
- Rotary Positional Embeddings (RoPE): 1D formulation and its 2D/3D extensions for vision
- Positional encoding for video transformers (adding a temporal axis)
- Effects of positional encoding choice on out-of-distribution resolution robustness
- Conditional Position Encodings in CPVT: depthwise convolution design details