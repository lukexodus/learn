## Attention Mechanism Fundamentals


### Overview

Attention mechanisms allow a model to dynamically weight different parts of an input when producing an output, rather than compressing the entire input into a single fixed-length representation. Originally introduced to address the information bottleneck in recurrent encoder-decoder architectures, attention has since become the foundational building block of Transformer architectures. In predictive maintenance, attention is particularly valuable because degradation-relevant events (a bearing spall onset, a sudden load spike) can occur at variable, unpredictable positions within a sensor history, and a model benefits from learning to directly locate and weight those positions rather than relying on a fixed-order recurrent summary.

### Key Points

- **Core idea**: Compute a weighted sum of "value" vectors, where weights are derived from a compatibility score between a "query" and a set of "keys."
- **Query, Key, Value (QKV) framework**: The query represents what the model is currently looking for; keys represent what each input position offers; values represent the actual content retrieved.
- **Alignment scores**: Compatibility between query and key is computed via a scoring function (dot product, additive/Bahdanau, or scaled dot product), then normalized via softmax into attention weights.
- **Soft vs. hard attention**: Soft attention produces a differentiable weighted average over all positions (the standard approach); hard attention samples a discrete subset of positions and requires non-differentiable training methods (e.g., REINFORCE), and is rarely used in practice due to training instability.
- **Self-attention vs. cross-attention**: In self-attention, queries, keys, and values all derive from the same sequence (used within Transformer encoders to relate timesteps to each other); in cross-attention, queries come from one sequence (e.g., a decoder) while keys/values come from another (e.g., an encoder).
- **Multi-head attention**: Running several attention operations in parallel with separately learned projections, allowing the model to attend to different types of relationships simultaneously (e.g., short-term vibration transients vs. long-term thermal drift).

### Mathematical Formulation

**General attention** computes a context vector $c$ as a weighted sum over value vectors $v_i$:

$$c = \sum_{i=1}^{n} \alpha_i v_i$$

where the weights $\alpha_i$ come from a softmax over alignment scores $e_i$ between a query $q$ and each key $k_i$:

$$\alpha_i = \frac{\exp(e_i)}{\sum_{j=1}^{n} \exp(e_j)}, \qquad e_i = \text{score}(q, k_i)$$

**Additive (Bahdanau) attention** scoring function:

$$e_i = v_a^\top \tanh(W_q q + W_k k_i)$$

where $W_q$, $W_k$, and $v_a$ are learned parameters. This formulation is more expressive but computationally heavier than dot-product variants.

**Multiplicative (Luong/dot-product) attention** scoring function:

$$e_i = q^\top k_i$$

**Scaled dot-product attention** (used in Transformers) divides by $\sqrt{d_k}$ to prevent large-magnitude dot products from pushing softmax into saturated, low-gradient regions as key dimensionality $d_k$ grows:

$$\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^\top}{\sqrt{d_k}}\right)V$$

Here $Q \in \mathbb{R}^{n \times d_k}$, $K \in \mathbb{R}^{m \times d_k}$, and $V \in \mathbb{R}^{m \times d_v}$ are matrices of stacked query, key, and value vectors, so the operation is computed for an entire sequence in a single matrix multiplication rather than position-by-position.

**Multi-head attention** projects $Q$, $K$, $V$ into $h$ separate lower-dimensional subspaces, applies scaled dot-product attention independently in each, then concatenates and projects the results:

$$\text{MultiHead}(Q,K,V) = \text{Concat}(\text{head}_1, \dots, \text{head}_h) W^O$$



$$\text{head}_i = \text{Attention}(QW_i^Q, KW_i^K, VW_i^V)$$

with each $W_i^Q \in \mathbb{R}^{d_{model} \times d_k}$, $W_i^K \in \mathbb{R}^{d_{model} \times d_k}$, $W_i^V \in \mathbb{R}^{d_{model} \times d_v}$, and $W^O \in \mathbb{R}^{hd_v \times d_{model}}$ learned.

### Attention Computation Flow

**Query-Key-Value Attention Pipeline (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Scaled Dot-Product Attention (svg_diagram)</text>

<rect x="60" y="60" width="100" height="45" fill="#dbeafe" stroke="#1e40af" />
<text x="110" y="87" font-family="sans-serif" font-size="13" text-anchor="middle">Q (queries)</text>
<rect x="60" y="140" width="100" height="45" fill="#fde68a" stroke="#b45309" />
<text x="110" y="167" font-family="sans-serif" font-size="13" text-anchor="middle">K (keys)</text>
<rect x="60" y="220" width="100" height="45" fill="#bbf7d0" stroke="#065f46" />
<text x="110" y="247" font-family="sans-serif" font-size="13" text-anchor="middle">V (values)</text>

<rect x="260" y="100" width="120" height="50" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="320" y="130" font-family="sans-serif" font-size="12" text-anchor="middle">MatMul (QKᵀ)</text>
<line x1="160" y1="82" x2="260" y2="115" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="160" y1="162" x2="260" y2="135" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />

<rect x="420" y="100" width="100" height="50" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="470" y="130" font-family="sans-serif" font-size="12" text-anchor="middle">Scale (÷√dk)</text>
<line x1="380" y1="125" x2="420" y2="125" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />

<rect x="560" y="100" width="100" height="50" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="610" y="130" font-family="sans-serif" font-size="12" text-anchor="middle">Softmax</text>
<line x1="520" y1="125" x2="560" y2="125" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />

<rect x="700" y="180" width="120" height="50" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="760" y="210" font-family="sans-serif" font-size="12" text-anchor="middle">MatMul (·V)</text>
<line x1="610" y1="150" x2="760" y2="180" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="160" y1="242" x2="700" y2="205" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />

<rect x="700" y="270" width="120" height="45" fill="#fecaca" stroke="#991b1b" />
<text x="760" y="297" font-family="sans-serif" font-size="12" text-anchor="middle">Context output</text>
<line x1="760" y1="230" x2="760" y2="270" stroke="#374151" stroke-width="1.5" marker-end="url(#a1)" />
</svg>

### Why Scaling Matters

For query and key vectors with independent components of mean 0 and variance 1, the dot product $q^\top k = \sum_{i=1}^{d_k} q_i k_i$ has variance proportional to $d_k$. As $d_k$ grows, unscaled dot products can take on large magnitudes, pushing the softmax function into regions where its gradient is extremely small (saturation), which slows or stalls learning. Dividing by $\sqrt{d_k}$ keeps the variance of the scores approximately constant regardless of dimensionality, preserving a well-conditioned gradient signal.

### Self-Attention in a Sensor Sequence Context

For a windowed multivariate sensor sequence $X \in \mathbb{R}^{T \times d}$ (T timesteps, d sensor channels after embedding), self-attention computes $Q = XW^Q$, $K = XW^K$, $V = XW^V$, meaning each timestep's representation is updated as a weighted combination of all other timesteps' representations, with weights determined by learned compatibility. This allows, for example, a spike in vibration RMS at cycle 340 to directly influence the representation at cycle 500 (the current inference point) without needing to be propagated step-by-step through 160 intermediate recurrent updates, as would be required in an LSTM.

### Example: Minimal Scaled Dot-Product Attention Implementation

```python
import torch
import torch.nn.functional as F

def scaled_dot_product_attention(Q, K, V, mask=None):
    """
    Q: (batch, n_queries, d_k)
    K: (batch, n_keys, d_k)
    V: (batch, n_keys, d_v)
    mask: (batch, n_queries, n_keys) boolean, True = keep, False = mask out
    """
    d_k = Q.size(-1)
    scores = torch.matmul(Q, K.transpose(-2, -1)) / (d_k ** 0.5)

    if mask is not None:
        scores = scores.masked_fill(~mask, float('-inf'))

    attn_weights = F.softmax(scores, dim=-1)
    output = torch.matmul(attn_weights, V)
    return output, attn_weights


class MultiHeadAttention(torch.nn.Module):
    def __init__(self, d_model, num_heads):
        super().__init__()
        assert d_model % num_heads == 0
        self.d_k = d_model // num_heads
        self.num_heads = num_heads

        self.W_q = torch.nn.Linear(d_model, d_model)
        self.W_k = torch.nn.Linear(d_model, d_model)
        self.W_v = torch.nn.Linear(d_model, d_model)
        self.W_o = torch.nn.Linear(d_model, d_model)

    def split_heads(self, x, batch_size):
        x = x.view(batch_size, -1, self.num_heads, self.d_k)
        return x.transpose(1, 2)  # (batch, heads, seq_len, d_k)

    def forward(self, query, key, value, mask=None):
        batch_size = query.size(0)

        Q = self.split_heads(self.W_q(query), batch_size)
        K = self.split_heads(self.W_k(key), batch_size)
        V = self.split_heads(self.W_v(value), batch_size)

        if mask is not None:
            mask = mask.unsqueeze(1)  # broadcast over heads

        attn_output, attn_weights = scaled_dot_product_attention(Q, K, V, mask)

        attn_output = attn_output.transpose(1, 2).contiguous()
        attn_output = attn_output.view(batch_size, -1, self.num_heads * self.d_k)

        return self.W_o(attn_output), attn_weights
```

### Output

Applying self-attention to a 100-cycle sensor window produces an $100 \times 100$ attention weight matrix per head, where row $i$ gives the distribution of weight the model places on all timesteps when forming the updated representation at timestep $i$. Visualizing this matrix for a degrading unit typically reveals a diagonal band (local/recency emphasis) combined with off-diagonal "hotspots" corresponding to detected transient degradation events that the model has learned to reference from later timesteps.

### Interpretability via Attention Weights

Because attention weights are explicitly computed (unlike a recurrent hidden state, which is a dense opaque vector), they offer a degree of interpretability: inspecting $\alpha_i$ for a given prediction reveals which historical cycles the model weighted most heavily. [Inference] This interpretability should be treated cautiously — high attention weight indicates the model used that position when forming its representation, but does not by itself constitute a rigorous causal explanation for the prediction, since attention weights can be diffuse or misleading depending on architecture and training dynamics; this remains a debated point in the interpretability literature rather than a settled claim.

### Common Pitfalls

- Omitting the $\sqrt{d_k}$ scaling factor, which causes softmax saturation and vanishing gradients as model dimensionality increases, particularly noticeable when scaling up hidden size for larger sensor-channel counts.
- Confusing self-attention (Q, K, V from the same sequence) with cross-attention (Q from one sequence, K/V from another) when implementing encoder-decoder attention for forecasting tasks — using the wrong source for K/V silently produces an architecture that does not do what was intended.
- Forgetting to apply a causal mask when attention is used autoregressively (e.g., in a decoder generating future degradation forecasts step by step), which allows the model to "see" future positions during training and produces artificially optimistic training loss that does not hold at inference.
- Treating raw attention weights as a substitute for rigorous feature attribution methods (e.g., SHAP, integrated gradients) in safety-critical maintenance decisions, given the debated reliability of attention as explanation noted above.

### Comparison of Scoring Functions

| Scoring function | Formula | Parameters | Typical use |
| --- | --- | --- | --- |
| Dot product | $q^\top k$ | None | Fast, requires $q, k$ same dimension |
| Scaled dot product | $q^\top k / \sqrt{d_k}$ | None | Standard in Transformers |
| Additive (Bahdanau) | $v_a^\top \tanh(W_q q + W_k k)$ | $W_q, W_k, v_a$ | Original Seq2Seq attention, more expressive, slower |
| General (Luong) | $q^\top W k$ | $W$ | Bilinear form, intermediate cost/expressiveness |

**Related Topics**

- Transformer Encoder Architecture for Time-Series and Degradation Data
- Positional Encoding Schemes for Non-Recurrent Sequence Models
- Multi-Head Attention Design Choices and Head Pruning
- Sparse and Linear Attention Variants for Long Sensor Sequences
- Attention-Based Interpretability and Its Limitations in Predictive Maintenance
- Cross-Attention in Encoder-Decoder Forecasting Architectures