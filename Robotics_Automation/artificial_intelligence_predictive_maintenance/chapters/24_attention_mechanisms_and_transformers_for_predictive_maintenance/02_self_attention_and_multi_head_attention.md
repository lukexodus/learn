## Self Attention and Multi Head Attention

### Overview

Self-attention is the special case of attention in which queries, keys, and values are all derived from the same input sequence, allowing every position in a sequence to directly attend to every other position, including itself. Multi-head attention extends this by running several self-attention operations in parallel, each with independently learned projections, so the model can simultaneously capture different types of relationships within the same sequence (for example, short-lag vibration correlations in one head and long-lag thermal drift correlations in another). Together these two mechanisms form the core computational block of the Transformer encoder, and are central to modern sequence models applied to degradation and RUL data.

### Key Points

- **Self-attention**: $Q$, $K$, $V$ all computed via separate linear projections of the same input sequence $X$, enabling each timestep to be re-represented as a context-aware combination of all timesteps.
- **Permutation equivariance**: Self-attention has no inherent notion of order — it treats the input as a set unless positional information is explicitly injected (via positional encoding), unlike RNNs whose recurrence structure inherently encodes sequence order.
- **Quadratic complexity**: Computing the full $QK^\top$ matrix costs $O(T^2 d)$ time and $O(T^2)$ memory for sequence length $T$ and dimension $d$, which becomes the dominant scaling constraint for long degradation sequences.
- **Multi-head attention**: Splits the model dimension $d_{model}$ into $h$ smaller subspaces of dimension $d_k = d_{model}/h$, applies attention independently in each, then concatenates and linearly projects the results back to $d_{model}$.
- **Representation subspace diversity**: Each head learns its own $W^Q_i, W^K_i, W^V_i$ projections, allowing different heads to specialize in different relational patterns (e.g., local recency vs. periodic operating-cycle structure vs. long-range degradation onset detection).
- **Residual connections and layer normalization**: Self-attention sublayers are wrapped in a residual connection followed by layer normalization, which stabilizes training in deep stacks and preserves gradient flow.

### Self-Attention Mechanics

Given an input sequence $X \in \mathbb{R}^{T \times d_{model}}$, self-attention proceeds as:

$$Q = XW^Q, \quad K = XW^K, \quad V = XW^V$$



$$\text{SelfAttention}(X) = \text{softmax}\left(\frac{QK^\top}{\sqrt{d_k}}\right)V$$

Each output row $i$ is a weighted combination of all value vectors $v_1, \dots, v_T$, with weights determined by how compatible query $q_i$ is with each key $k_j$:

$$\text{output}_i = \sum_{j=1}^{T} \alpha_{ij} v_j, \qquad \alpha_{ij} = \frac{\exp(q_i^\top k_j / \sqrt{d_k})}{\sum_{l=1}^{T} \exp(q_i^\top k_l / \sqrt{d_k})}$$

Because $\alpha_{ij}$ generally differs for every pair $(i,j)$, the position $i$'s output can draw information from a distant position $j$ with no dependence on the temporal distance $|i-j|$, contrasting with the sequential information decay inherent in recurrent architectures.

### Multi-Head Attention Mechanics

Rather than performing one attention operation over the full $d_{model}$-dimensional space, multi-head attention projects into $h$ smaller subspaces and applies attention in each independently:

$$\text{head}_i = \text{Attention}(XW_i^Q, XW_i^K, XW_i^V), \quad i = 1, \dots, h$$



$$\text{MultiHead}(X) = \text{Concat}(\text{head}_1, \dots, \text{head}_h)W^O$$

with $W_i^Q, W_i^K \in \mathbb{R}^{d_{model} \times d_k}$, $W_i^V \in \mathbb{R}^{d_{model} \times d_v}$, and $W^O \in \mathbb{R}^{hd_v \times d_{model}}$. Typically $d_k = d_v = d_{model}/h$, so the total computational cost of multi-head attention is comparable to a single full-dimensional attention operation, while providing $h$ independent representation subspaces.

### Architecture Diagram

**Multi-Head Self-Attention Block (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420">
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Multi-Head Self-Attention (svg_diagram)</text>

<rect x="380" y="360" width="140" height="40" fill="#e5e7eb" stroke="#374151" />
<text x="450" y="385" font-family="sans-serif" font-size="12" text-anchor="middle">Input sequence X</text>

<g font-family="sans-serif" font-size="11">
<rect x="80" y="260" width="130" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="145" y="280" text-anchor="middle">Head 1</text>
<text x="145" y="296" text-anchor="middle" font-size="9">Q1K1V1 → Attn</text>



```
<rect x="240" y="260" width="130" height="50" rx="6" fill="#fde68a" stroke="#b45309" />
<text x="305" y="280" text-anchor="middle">Head 2</text>
<text x="305" y="296" text-anchor="middle" font-size="9">Q2K2V2 → Attn</text>

<rect x="400" y="260" width="130" height="50" rx="6" fill="#bbf7d0" stroke="#065f46" />
<text x="465" y="280" text-anchor="middle">Head 3</text>
<text x="465" y="296" text-anchor="middle" font-size="9">Q3K3V3 → Attn</text>

<rect x="560" y="260" width="130" height="50" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="625" y="280" text-anchor="middle">Head h</text>
<text x="625" y="296" text-anchor="middle" font-size="9">QhKhVh → Attn</text>
```

</g>

<g stroke="#374151" stroke-width="1.5" marker-end="url(#m1)">
<line x1="420" y1="360" x2="145" y2="310" />
<line x1="435" y1="360" x2="305" y2="310" />
<line x1="465" y1="360" x2="465" y2="310" />
<line x1="480" y1="360" x2="625" y2="310" />
</g>

<rect x="300" y="170" width="300" height="45" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="450" y="198" font-family="sans-serif" font-size="13" text-anchor="middle">Concat(head_1 ... head_h)</text>
<g stroke="#374151" stroke-width="1.5" marker-end="url(#m1)">
<line x1="145" y1="260" x2="380" y2="215" />
<line x1="305" y1="260" x2="420" y2="215" />
<line x1="465" y1="260" x2="465" y2="215" />
<line x1="625" y1="260" x2="510" y2="215" />
</g>

<rect x="350" y="90" width="200" height="45" rx="6" fill="#c7d2fe" stroke="#3730a3" />
<text x="450" y="118" font-family="sans-serif" font-size="13" text-anchor="middle">Linear projection Wᵒ</text>
<line x1="450" y1="170" x2="450" y2="135" stroke="#374151" stroke-width="1.5" marker-end="url(#m1)" />

<rect x="380" y="30" width="140" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="450" y="55" font-family="sans-serif" font-size="12" text-anchor="middle">Output</text>
<line x1="450" y1="90" x2="450" y2="70" stroke="#374151" stroke-width="1.5" marker-end="url(#m1)" />
</svg>

### Why Multiple Heads Instead of One Larger Head

A single attention head with the full $d_{model}$ dimensionality computes one softmax-weighted average per position, which forces the model to blend all relational information into a single weighting pattern. Multiple smaller heads instead allow the model to compute several independent weighting patterns simultaneously, each potentially specialized to a different aspect of the sequence structure. [Inference] Empirically, on Transformer models across many domains, different heads have been observed to specialize (e.g., attending to adjacent positions, periodic positions, or semantically related but distant positions); the specific specialization pattern that emerges for a given degradation dataset is not guaranteed and should be verified via attention visualization rather than assumed a priori.

### Positional Encoding Requirement

Because self-attention is permutation-equivariant — reordering the input rows of $X$ produces the identically reordered output, with no path-dependent information about temporal position — order information must be injected explicitly. The standard sinusoidal positional encoding adds a fixed pattern to the input embeddings:

$$PE_{(pos, 2i)} = \sin\left(\frac{pos}{10000^{2i/d_{model}}}\right), \qquad PE_{(pos, 2i+1)} = \cos\left(\frac{pos}{10000^{2i/d_{model}}}\right)$$

For degradation data, cycle index or elapsed operating time is often a more directly meaningful positional signal than an arbitrary sinusoidal basis, and learned positional embeddings or explicit "life fraction" features are commonly used as alternatives or additions.

### Example: Full Self-Attention Encoder Layer

```python
import torch
import torch.nn as nn

class TransformerEncoderLayer(nn.Module):
    def __init__(self, d_model, num_heads, d_ff, dropout=0.1):
        super().__init__()
        self.self_attn = nn.MultiheadAttention(
            d_model, num_heads, dropout=dropout, batch_first=True
        )
        self.norm1 = nn.LayerNorm(d_model)
        self.norm2 = nn.LayerNorm(d_model)
        self.ff = nn.Sequential(
            nn.Linear(d_model, d_ff),
            nn.ReLU(),
            nn.Linear(d_ff, d_model),
        )
        self.dropout = nn.Dropout(dropout)

    def forward(self, x, attn_mask=None, key_padding_mask=None):
        # Self-attention sublayer with residual + layer norm
        attn_out, attn_weights = self.self_attn(
            x, x, x, attn_mask=attn_mask, key_padding_mask=key_padding_mask
        )
        x = self.norm1(x + self.dropout(attn_out))

        # Feed-forward sublayer with residual + layer norm
        ff_out = self.ff(x)
        x = self.norm2(x + self.dropout(ff_out))

        return x, attn_weights


class DegradationTransformerEncoder(nn.Module):
    def __init__(self, n_features, d_model, num_heads, d_ff,
                 num_layers, max_seq_len):
        super().__init__()
        self.input_proj = nn.Linear(n_features, d_model)
        self.pos_embedding = nn.Parameter(
            torch.zeros(1, max_seq_len, d_model)
        )
        self.layers = nn.ModuleList([
            TransformerEncoderLayer(d_model, num_heads, d_ff)
            for _ in range(num_layers)
        ])
        self.rul_head = nn.Linear(d_model, 1)

    def forward(self, x):
        # x: (batch, T, n_features)
        T = x.size(1)
        x = self.input_proj(x) + self.pos_embedding[:, :T, :]

        attn_maps = []
        for layer in self.layers:
            x, attn_w = layer(x)
            attn_maps.append(attn_w)

        # Use last timestep representation for RUL regression
        rul_pred = self.rul_head(x[:, -1, :])
        return rul_pred, attn_maps
```

### Output

For an encoder with `num_heads=4` applied to a 100-timestep input, each layer produces 4 separate $100 \times 100$ attention weight matrices. Aggregating (e.g., averaging) across heads and layers and visualizing the result against the raw sensor trace typically shows that different heads emphasize different temporal patterns — for instance, one head concentrated near-diagonal (local smoothing), another showing a periodic banding pattern aligned with operating cycle repetition, and another showing sparse long-range spikes aligned with detected anomalous events.

### Computational Complexity Considerations

| Operation | Time complexity | Memory complexity | Notes |
| --- | --- | --- | --- |
| Single-head self-attention | $O(T^2 d)$ | $O(T^2 + Td)$ | Dominant cost for long $T$ |
| Multi-head attention ($h$ heads) | $O(T^2 d)$ (same total, split across heads) | $O(hT^2/h + Td) = O(T^2 + Td)$ | No asymptotic cost increase over single head |
| Feed-forward sublayer | $O(Td_{ff}d)$ | $O(Td_{ff})$ | Often comparable cost to attention for moderate $T$ |

For degradation sequences with $T$ in the thousands, the $O(T^2)$ term dominates and motivates sparse or windowed attention variants; for the shorter windowed inputs common in many RUL pipelines ($T$ in the tens to low hundreds), standard full multi-head attention remains computationally practical.

### Common Pitfalls

- Omitting positional encoding entirely, causing the model to treat the sensor sequence as an unordered set — a critical error for degradation data where temporal order is directly meaningful to failure progression.
- Using a number of heads that does not evenly divide $d_{model}$, which is a shape-mismatch error in most standard implementations (`nn.MultiheadAttention` requires `d_model % num_heads == 0`).
- Assuming more heads is always better; beyond a dataset-dependent point, additional heads can become redundant or under-trained, especially with limited run-to-failure training data, and per-head dimensionality ($d_k = d_{model}/h$) shrinking too far can hurt representational capacity per head.
- Applying no attention mask when padding variable-length sequences to a common batch length, allowing the model to attend to padded positions and corrupting learned representations.

### Comparison: Self-Attention vs. Recurrent Encoding

| Property | Self-Attention | RNN/LSTM |
| --- | --- | --- |
| Path length between distant timesteps | $O(1)$ | $O(T)$ |
| Parallelizability across timesteps | Fully parallel | Sequential |
| Order awareness | Requires explicit positional encoding | Inherent via recurrence |
| Memory cost | $O(T^2)$ | $O(T)$ |
| Long-range dependency handling | Direct, no decay with distance | Prone to vanishing gradients |

**Related Topics**

- Positional Encoding Schemes: Sinusoidal, Learned, and Relative
- Transformer Encoder Stack Architecture for RUL Prediction
- Sparse and Windowed Attention for Long Degradation Sequences
- Attention Head Pruning and Redundancy Analysis
- Cross-Attention for Sensor Fusion in Multi-Modal Predictive Maintenance
- Layer Normalization and Residual Connections in Deep Transformer Stacks