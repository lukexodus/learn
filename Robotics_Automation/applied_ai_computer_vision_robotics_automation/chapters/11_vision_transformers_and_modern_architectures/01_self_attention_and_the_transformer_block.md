## Self Attention and the Transformer Block


### Overview

Self-attention is the core computational mechanism underlying the Transformer architecture, enabling a model to compute, for every element in a sequence, a representation that directly incorporates information from every other element — weighted by a learned relevance/similarity score — rather than relying on the fixed local receptive fields of convolution or the strictly sequential state propagation of recurrence. The transformer block packages self-attention together with a position-wise feed-forward network, residual connections, and normalization into the repeatable unit stacked to form full Transformer architectures, including the Vision Transformer (ViT) and its many descendants covered throughout this chapter.

**Key Points**

- Self-attention computes pairwise interactions between **all** positions in a sequence in a single operation, giving every position, in principle, an unbounded effective receptive field within a single layer — a sharp contrast to a single convolutional layer's fixed, local kernel-defined receptive field.
- The transformer block is a **residual, normalization-wrapped composition** of two sub-layers: multi-head self-attention and a position-wise feed-forward network, each with its own residual connection and normalization — a specific architectural template that has proven remarkably stable and effective across language, vision, and multimodal domains.
- Because self-attention itself contains no inherent notion of sequence order (it treats the input as an unordered set of vectors, computing purely permutation-equivariant pairwise interactions), positional information must be explicitly injected via a separate positional encoding mechanism.

### The Scaled Dot-Product Attention Mechanism

#### Query, Key, Value Formulation

Self-attention operates on three learned linear projections of the input sequence $X \in \mathbb{R}^{n \times d}$ (n tokens, each a $d$-dimensional embedding):

$$Q = XW^Q, \quad K = XW^K, \quad V = XW^V$$

where $W^Q, W^K, W^V \in \mathbb{R}^{d \times d_k}$ are learned weight matrices. Conceptually:

- The **Query** ($Q$) represents "what this position is looking for."
- The **Key** ($K$) represents "what this position offers/advertises," used to compute how relevant it is to a given query.
- The **Value** ($V$) represents "what this position actually contributes" once it has been selected as relevant.

#### The Attention Formula

Attention output is computed as a weighted sum of value vectors, where the weights are derived from query-key similarity:

$$\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^T}{\sqrt{d_k}}\right) V$$

Breaking this down:

1. $QK^T$ computes a raw similarity score (dot product) between every query and every key, producing an $n \times n$ score matrix.
2. Dividing by $\sqrt{d_k}$ (the **scaling factor**) counteracts the tendency of dot products to grow large in magnitude as the dimensionality $d_k$ increases, which would otherwise push the subsequent softmax into regions with extremely small gradients — this scaling is specifically what distinguishes "scaled" dot-product attention from an unscaled variant, and is important for stable training, particularly at larger embedding dimensions.
3. `softmax` (applied row-wise) converts each row of similarity scores into a valid probability distribution — the **attention weights** — summing to 1 across all key positions for each query position.
4. Multiplying by $V$ produces the final output: each output position is a weighted average of all value vectors, weighted according to how relevant each corresponding key was to that position's query.

**Key Points**

- Every output position is a function of the *entire* input sequence (all keys and values), not merely a local neighborhood — this global aggregation in a single operation is the central representational property distinguishing self-attention from convolution.
- The specific pattern of attention weights (which positions attend strongly to which others) is entirely learned and data-dependent, computed fresh for every input, in contrast to a convolutional kernel's fixed spatial weighting pattern that is identical for every input.

### Multi-Head Attention

Rather than computing a single attention operation with the full embedding dimension, Transformers split the computation into multiple parallel **attention heads**, each operating on a smaller projected subspace:

$$\text{head}_i = \text{Attention}(XW_i^Q, XW_i^K, XW_i^V)$$



$$\text{MultiHead}(X) = \text{Concat}(\text{head}_1, \dots, \text{head}_h) W^O$$

where $h$ is the number of heads, each head's projection dimension is typically $d_k = d/h$ (so the total computational cost of multi-head attention is comparable to a single full-dimension attention operation), and $W^O$ is a final learned output projection combining the concatenated head outputs.

**Key Points**

- Multiple heads allow the model to jointly attend to information from different representation subspaces at different positions simultaneously — empirically, different heads often learn to specialize in capturing different types of relationships (e.g., some heads attending primarily to nearby positions, others capturing longer-range or more semantically/syntactically specific relationships), though the specific interpretability and consistency of this specialization across heads and layers is an active area of ongoing analysis rather than a strictly guaranteed or fully characterized property.
- Multi-head attention's total parameter count and computational cost is comparable to single-head attention operating on the full embedding dimension, since each head operates on a proportionally smaller subspace — the benefit of multiple heads is representational diversity rather than a straightforward increase in raw computational capacity.

### Computational Complexity

Self-attention's central practical limitation is its **quadratic computational and memory complexity** with respect to sequence length $n$: computing the full $QK^T$ similarity matrix requires $O(n^2 d)$ operations and $O(n^2)$ memory to store the resulting attention weight matrix. This quadratic scaling is the direct motivation for numerous efficient-attention variants (sparse attention patterns, linear attention approximations, windowed/local attention as seen in Swin Transformer, and the various attention factorization schemes discussed under video transformer architectures) whenever sequence/token length becomes large — a recurring theme wherever self-attention is applied to long sequences, whether long text, high-resolution images tokenized into many patches, or extended video clips.

### Positional Encoding

Because the attention operation itself is permutation-equivariant (reordering the input tokens produces the correspondingly reordered output, with no inherent sensitivity to position), positional information must be injected separately, typically by adding a positional encoding vector to each token's embedding before the first transformer block:

- **Sinusoidal positional encoding** (original Transformer formulation): A fixed, non-learned encoding using sine and cosine functions of different frequencies:



  $$PE_{(pos, 2i)} = \sin\left(\frac{pos}{10000^{2i/d}}\right), \quad PE_{(pos, 2i+1)} = \cos\left(\frac{pos}{10000^{2i/d}}\right)$$

  This construction gives each position a unique encoding while also providing a useful property: the encoding for position $pos+k$ can be expressed as a linear function of the encoding at position $pos$, which may help the model learn to attend by relative position.
- **Learned positional embeddings**: A simple lookup table of learned embedding vectors, one per position, trained jointly with the rest of the network — the approach used in the original ViT formulation, straightforward to implement but limited to the fixed maximum sequence length seen during training.
- **Relative positional encoding**: Rather than encoding each token's absolute position, encodes the *relative* offset between a query and key position directly within the attention computation itself — often improving generalization to sequence lengths not seen during training, and used in several modern architectures.
- **Rotary Positional Embedding (RoPE)**: Encodes position by applying a rotation to the query and key vectors as a function of their position, such that the resulting dot product between a query at position $m$ and a key at position $n$ depends naturally on their relative offset $m-n$ — a design that has become widely adopted in more recent large-scale transformer architectures across both language and vision domains for its favorable extrapolation and relative-position-encoding properties.

### The Full Transformer Block

A standard transformer encoder block composes the following sub-layers, each wrapped in a residual connection and normalization:

$$x' = x + \text{MultiHeadAttention}(\text{Norm}(x))$$



$$x'' = x' + \text{FFN}(\text{Norm}(x'))$$

where $\text{FFN}$ is a position-wise feed-forward network — typically two linear layers with a nonlinearity between them, applied identically and independently to each position:

$$\text{FFN}(x) = W_2 \cdot \text{activation}(W_1 x + b_1) + b_2$$

commonly with an inner dimension several times larger than the model's embedding dimension (e.g., 4× in the original Transformer formulation), and with the activation function commonly ReLU in earlier formulations or GELU in many more recent architectures.

#### Residual Connections

Each sub-layer's output is added back to its input (a skip/residual connection, following the same general principle established in image-domain ResNets), which provides a direct gradient pathway through the network largely unimpeded by the potentially vanishing-gradient-prone transformations within each sub-layer — this is a critical enabler for successfully training the very deep transformer stacks (tens to over a hundred layers in large models) common in practice.

#### Layer Normalization and Pre-Norm vs. Post-Norm

**Layer normalization** normalizes activations across the feature dimension (as opposed to batch normalization's normalization across the batch dimension), a choice generally preferred for sequence models since it does not depend on batch statistics and behaves consistently regardless of sequence length or batch composition.

- **Post-norm** (original Transformer formulation): Normalization is applied *after* the residual addition: $x' = \text{Norm}(x + \text{Sublayer}(x))$.
- **Pre-norm** (widely adopted in most modern Transformer variants, including ViT): Normalization is applied *before* the sub-layer, as shown in the equations above: $x' = x + \text{Sublayer}(\text{Norm}(x))$.

**Key Points**

- Pre-norm placement generally produces more stable training dynamics for very deep transformer stacks (larger and more stable gradient flow through the residual pathway, since the residual branch itself remains unnormalized end-to-end), and has become the more commonly adopted default in most modern large-scale transformer architectures, though post-norm variants remain in use in some architectures and can, in some reported configurations, achieve marginally better final performance at the cost of requiring more careful training (e.g., learning rate warmup) to avoid early-training instability.

```mermaid
flowchart TD
    A[Input Embeddings + Positional Encoding] --> B[Layer Norm]
    B --> C[Multi-Head Self-Attention]
    C --> D[Residual Add]
    A --> D
    D --> E[Layer Norm]
    E --> F[Position-wise Feed-Forward Network]
    F --> G[Residual Add]
    D --> G
    G --> H[Output to Next Transformer Block]

    C --> I[Q = XW_Q, K = XW_K, V = XW_V]
    I --> J[Scaled Dot-Product: softmax QK_T over sqrt d_k]
    J --> K[Weighted Sum of Values V]
    K --> C
```

### Encoder, Decoder, and Encoder-Decoder Variants

**Key Points**

- **Encoder-only architectures** (e.g., BERT in NLP, ViT in vision): Use only the bidirectional self-attention formulation described above, where every position attends to every other position without restriction — well suited to representation-learning and classification-style tasks where the full input is available at once.
- **Decoder-only / causal architectures**: Apply a **causal mask** to the attention score matrix, preventing each position from attending to future positions (setting the corresponding attention scores to $-\infty$ before the softmax, so their weight becomes exactly zero) — necessary for autoregressive generation tasks where each output token must be predictable using only preceding context, directly paralleling the causality constraint discussed for temporal convolutional networks in the video-modeling context.
- **Encoder-decoder architectures** (the original Transformer formulation, designed for sequence-to-sequence tasks like machine translation): Combine an encoder (bidirectional self-attention over the source sequence) with a decoder that uses both causal self-attention over its own generated output *and* a separate **cross-attention** sub-layer, where decoder queries attend over encoder-produced keys/values — allowing the decoder to selectively draw information from the full source sequence at each generation step.
- Vision applications (ViT and most vision transformer descendants covered throughout this chapter) predominantly use the encoder-only, bidirectional-attention formulation, since standard image/video understanding tasks generally have the full input available at once with no inherent autoregressive generation requirement, though cross-attention appears in vision architectures wherever two distinct inputs must be related (e.g., a text query attending over image tokens in vision-language architectures, or Grounding DINO's text-to-image cross-modality fusion covered under open-vocabulary detection).

### Practical Example: Scaled Dot-Product Attention Implementation

```python
import torch
import torch.nn as nn
import torch.nn.functional as F
import math

class MultiHeadSelfAttention(nn.Module):
    def __init__(self, embed_dim, num_heads):
        super().__init__()
        assert embed_dim % num_heads == 0
        self.num_heads = num_heads
        self.head_dim = embed_dim // num_heads

        self.qkv_proj = nn.Linear(embed_dim, embed_dim * 3)
        self.out_proj = nn.Linear(embed_dim, embed_dim)

    def forward(self, x, causal_mask=False):
        B, N, D = x.shape
        qkv = self.qkv_proj(x).reshape(B, N, 3, self.num_heads, self.head_dim)
        q, k, v = qkv.permute(2, 0, 3, 1, 4)  # each: (B, num_heads, N, head_dim)

        scores = (q @ k.transpose(-2, -1)) / math.sqrt(self.head_dim)  # (B, heads, N, N)

        if causal_mask:
            mask = torch.triu(torch.ones(N, N, device=x.device), diagonal=1).bool()
            scores = scores.masked_fill(mask, float('-inf'))

        attn_weights = F.softmax(scores, dim=-1)
        attn_output = attn_weights @ v                    # (B, heads, N, head_dim)
        attn_output = attn_output.transpose(1, 2).reshape(B, N, D)
        return self.out_proj(attn_output)
```

**Output**

- The module returns a tensor of the same shape `(B, N, D)` as the input, where each of the `N` output tokens is a learned, attention-weighted combination of all (or, under `causal_mask=True`, all preceding) input tokens' value projections.
- `attn_weights` (retrievable by returning it explicitly, omitted here for brevity) provides the raw per-head, per-position attention distribution, commonly used for attention-map visualization and interpretability analysis in vision transformer applications.

### Failure Modes and Practical Considerations

**Key Points**

- **Quadratic scaling as a hard practical ceiling**: As discussed, full self-attention's $O(n^2)$ cost places a hard practical limit on sequence/token length for a given compute budget, directly motivating the windowed attention (Swin Transformer), factorized attention (video transformers), and various efficient/sparse/linear attention research directions referenced throughout this and the preceding chapter — a consideration relevant whenever applying a vanilla self-attention formulation to high-resolution images, long videos, or other high-token-count inputs.
- **Training instability without proper scaling/normalization**: Omitting the $\sqrt{d_k}$ scaling factor, or using an inappropriate normalization placement (post-norm without adequate learning-rate warmup, for instance), can produce unstable or slow training, particularly as model depth and embedding dimension increase — a well-documented practical sensitivity motivating the specific architectural choices (pre-norm, careful initialization, warmup schedules) common in successfully trained large transformer models.
- **Positional encoding choice affects length generalization**: A model trained with fixed learned positional embeddings up to a maximum sequence length generally cannot process longer sequences at inference without additional adaptation, whereas relative or rotary positional encoding schemes generally exhibit better (though not perfect or guaranteed) extrapolation behavior to sequence lengths beyond those seen during training — an important consideration when a deployment's expected input length may vary or exceed typical training configurations.
- **Data requirements relative to convolutional architectures**: Because self-attention itself encodes comparatively few built-in inductive biases about spatial/sequential structure (unlike convolution's built-in locality and translation-equivariance assumptions), pure transformer architectures — including ViT, as covered in this chapter's dedicated ViT-focused content — generally benefit from, and in some data-limited regimes require, larger-scale pretraining data to match or exceed the performance of comparably-sized convolutional architectures trained on the same, more modest data volume.

### Applied Robotics & Automation Context

- **Foundational mechanism for vision-language grounding**: The cross-attention mechanism described above underlies vision-language grounding architectures (e.g., Grounding DINO, covered under open-vocabulary detection) that enable robots to localize objects described by free-form natural-language instructions, connecting the general self-attention/transformer-block mechanism covered here to concrete robotic perception applications.
- **Backbone for modern detection, segmentation, and video architectures**: The transformer block described in this section is the shared architectural foundation underlying the DETR-style detection architectures, video transformer action-recognition models, and transformer-based tracking systems referenced throughout this curriculum — understanding this core mechanism supports transferable understanding across these otherwise architecturally-diverse application areas.
- **Attention-map interpretability for deployment diagnostics**: Because attention weights are explicitly computed and available for inspection, visualizing which input regions/tokens a trained vision transformer attends to for a given prediction can support debugging and validation of a deployed perception model's behavior — for example, verifying that a defect-classification model genuinely attends to the physically relevant region of a part rather than an unrelated background cue, a practical diagnostic capability less directly available in equivalent convolutional architectures.

**Next Steps**

- Vision Transformer (ViT) architecture and image tokenization
- Video transformer architectures (attention factorization for spatio-temporal data)
- Efficient and sparse attention mechanisms for long sequences
- DETR and transformer-based object detection
- Cross-attention in vision-language models
- Open-vocabulary and zero-shot detection (Grounding DINO's use of cross-modal attention)