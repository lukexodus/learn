## Positional Encoding for Sensor Sequences

### Overview

Self-attention is permutation-equivariant: without additional information, a Transformer processing a reordered sensor sequence produces the identically reordered output, with no signal indicating which reading came first, which came last, or how much physical time elapsed between them. Positional encoding injects this missing temporal information into the model's input representations. In predictive maintenance applications, this is more consequential than in typical NLP settings because degradation is fundamentally a time-ordered, often irregularly sampled physical process — sensor readings may be collected at variable intervals (missed readings, condition-based inspection schedules, varying duty cycles), so positional schemes designed for uniformly spaced discrete tokens require adaptation to remain physically meaningful.

### Key Points

- **Absolute positional encoding**: Encodes each timestep's position (index or elapsed time) independently and adds or concatenates it to the input embedding.
- **Sinusoidal encoding**: The original fixed, non-learned scheme using sine/cosine functions at geometrically spaced frequencies; assumes uniform, discrete step spacing.
- **Learned positional embeddings**: A trainable lookup table indexed by position, fit to the specific dataset's positional semantics, but bounded by a fixed maximum sequence length seen during training.
- **Relative positional encoding**: Encodes the pairwise offset $(i-j)$ between query and key positions directly within the attention score computation, rather than encoding absolute position in the input.
- **Continuous-time encoding (Time2Vec and variants)**: Learns periodic and linear functions of actual elapsed time rather than integer index, suited to irregular sampling.
- **Cycle-aware / domain-specific encoding**: Injects operational context directly (e.g., normalized life fraction, operating cycle count, duty-cycle phase) as explicit positional or auxiliary features, which can carry more direct degradation-relevant meaning than a generic index-based scheme.

### Why Sensor Sequences Break the Uniform-Spacing Assumption

Standard sinusoidal and learned positional encodings implicitly assume that position $i$ and position $i+1$ are separated by a constant, meaningful unit of time. This assumption commonly fails for degradation data because:

1. **Irregular sampling**: Condition-based monitoring systems may sample more frequently as a unit approaches failure, or less frequently during stable early life, so "index distance" and "elapsed time distance" diverge.
2. **Missing readings**: Sensor dropouts or maintenance-induced gaps create sequences where consecutive indices do not correspond to consecutive real-world timesteps.
3. **Multi-rate sensing**: Different sensor channels may be sampled at different native rates and later resampled/aligned, introducing interpolation artifacts that a naive index-based encoding does not account for.
4. **Cross-unit comparability**: A given index (e.g., timestep 50) may correspond to very different points in the degradation lifecycle across different physical units with different total lifespans, so absolute index carries inconsistent semantic meaning across the training population unless normalized.

### Sinusoidal Positional Encoding

The original formulation encodes position $pos$ at embedding dimension $2i$ and $2i+1$ as:

$$PE_{(pos, 2i)} = \sin\left(\frac{pos}{10000^{2i/d_{model}}}\right), \qquad PE_{(pos, 2i+1)} = \cos\left(\frac{pos}{10000^{2i/d_{model}}}\right)$$

This produces a unique encoding vector per position, with the geometric progression of frequencies across dimensions allowing the model to represent relative offsets as a linear transformation of the encoding (since $\sin$ and $\cos$ of a sum can be expressed as a linear combination of $\sin$ and $\cos$ of the individual terms). The encoding is added elementwise to the input embedding: $e_t' = e_t + PE_t$.

### Learned Positional Embeddings

A trainable embedding matrix $P \in \mathbb{R}^{L_{max} \times d_{model}}$ is indexed by position and added to the input embedding: $e_t' = e_t + P_t$. This allows the position representation to be optimized jointly with the task loss, but the model cannot generalize beyond $L_{max}$ positions seen during training without additional interpolation or extrapolation handling.

### Continuous-Time Encoding for Irregular Sampling

Rather than encoding integer index $pos$, continuous-time schemes encode the actual elapsed time $t$ (a real-valued timestamp or duration since the start of monitoring). **Time2Vec**, a representative approach, defines the encoding as a vector with one linear term and several periodic terms:

$$\tau_2 v(t)[i] = \begin{cases} \omega_i t + \varphi_i & i = 0 \\ \sin(\omega_i t + \varphi_i) & 1 \leq i \leq k \end{cases}$$

where $\omega_i$ and $\varphi_i$ are learned parameters. The linear term captures non-periodic trend/progression, while the sinusoidal terms capture periodicity (e.g., duty-cycle repetition) at learned, rather than fixed, frequencies. Because $t$ is a continuous real value, irregular sampling intervals are naturally accommodated — the encoding for a reading taken 3.7 hours after the previous one differs continuously from one taken 1.2 hours later, unlike an index-based scheme where both would simply increment by 1.

### Relative Positional Encoding

Rather than encoding absolute position and adding it to the input, relative encoding injects the offset $(i - j)$ directly into the attention score computation between query position $i$ and key position $j$:

$$e_{ij} = \frac{q_i^\top k_j + q_i^\top r_{i-j}}{\sqrt{d_k}}$$

where $r_{i-j}$ is a learned (or fixed) embedding representing the relative offset. This is often preferred in tasks where the meaningful signal is the *interval* between two events (e.g., "how many cycles since the last detected anomaly") rather than their absolute positions in an arbitrarily-windowed input.

### Domain-Specific Encoding for Degradation Data

Beyond generic time encodings, degradation-specific auxiliary positional features are commonly concatenated or added to the input embedding:

- **Cycle index**: Raw operating cycle count since unit commissioning.
- **Normalized life fraction**: $t / \hat{T}$, where $\hat{T}$ is an estimated or population-average total lifespan, giving the model a cross-unit-comparable notion of "how far into life" a reading occurs.
- **Elapsed time since last maintenance/inspection event**: Directly encodes a domain-relevant reset signal that pure temporal position does not capture.
- **Operating regime indicator**: A categorical or continuous encoding of the operating condition (e.g., load setting, ambient temperature regime) at each timestep, since degradation dynamics are often regime-dependent (as in multi-condition datasets such as C-MAPSS FD002/FD004).

### Encoding Pipeline Comparison

**Positional Encoding Injection Point (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360">
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Positional Encoding Injection (svg_diagram)</text>

<rect x="60" y="280" width="160" height="40" fill="#e5e7eb" stroke="#374151" />
<text x="140" y="305" font-family="sans-serif" font-size="12" text-anchor="middle">Raw sensor reading x_t</text>

<rect x="260" y="280" width="160" height="40" fill="#fde68a" stroke="#b45309" />
<text x="340" y="305" font-family="sans-serif" font-size="12" text-anchor="middle">Timestamp / cycle idx t</text>

<rect x="60" y="200" width="160" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="140" y="225" font-family="sans-serif" font-size="12" text-anchor="middle">Linear embedding e_t</text>
<line x1="140" y1="280" x2="140" y2="240" stroke="#374151" stroke-width="1.5" marker-end="url(#pe1)" />

<rect x="260" y="200" width="160" height="40" fill="#bbf7d0" stroke="#065f46" />
<text x="340" y="225" font-family="sans-serif" font-size="12" text-anchor="middle">PE(t) [sin/cos, Time2Vec]</text>
<line x1="340" y1="280" x2="340" y2="240" stroke="#374151" stroke-width="1.5" marker-end="url(#pe1)" />

<circle cx="240" cy="140" r="20" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="240" y="145" font-family="sans-serif" font-size="14" text-anchor="middle">+</text>
<line x1="140" y1="200" x2="225" y2="150" stroke="#374151" stroke-width="1.5" marker-end="url(#pe1)" />
<line x1="340" y1="200" x2="255" y2="150" stroke="#374151" stroke-width="1.5" marker-end="url(#pe1)" />

<rect x="150" y="60" width="180" height="40" fill="#c7d2fe" stroke="#3730a3" />
<text x="240" y="85" font-family="sans-serif" font-size="12" text-anchor="middle">Position-aware input e_t'</text>
<line x1="240" y1="120" x2="240" y2="100" stroke="#374151" stroke-width="1.5" marker-end="url(#pe1)" />

<text x="620" y="180" font-family="sans-serif" font-size="12" fill="`#6b7280`" text-anchor="middle">Alternative: relative encoding</text>

<text x="620" y="200" font-family="sans-serif" font-size="12" fill="`#6b7280`" text-anchor="middle">injects offset (i-j) directly into</text>

<text x="620" y="220" font-family="sans-serif" font-size="12" fill="`#6b7280`" text-anchor="middle">the attention score, not the input</text>

</svg>

### Example: Implementations

**Sinusoidal encoding (fixed):**

```python
import torch
import math

def sinusoidal_positional_encoding(seq_len, d_model):
    pe = torch.zeros(seq_len, d_model)
    position = torch.arange(0, seq_len).unsqueeze(1).float()
    div_term = torch.exp(
        torch.arange(0, d_model, 2).float() * (-math.log(10000.0) / d_model)
    )
    pe[:, 0::2] = torch.sin(position * div_term)
    pe[:, 1::2] = torch.cos(position * div_term)
    return pe  # (seq_len, d_model)
```

**Time2Vec encoding (continuous elapsed time):**

```python
import torch
import torch.nn as nn

class Time2Vec(nn.Module):
    def __init__(self, out_dim):
        super().__init__()
        # out_dim - 1 periodic terms + 1 linear term
        self.linear_weight = nn.Parameter(torch.randn(1))
        self.linear_bias = nn.Parameter(torch.randn(1))
        self.periodic_weight = nn.Parameter(torch.randn(out_dim - 1))
        self.periodic_bias = nn.Parameter(torch.randn(out_dim - 1))

    def forward(self, t):
        # t: (batch, seq_len, 1)  -- continuous elapsed time or cycle index
        linear_term = self.linear_weight * t + self.linear_bias
        periodic_term = torch.sin(
            t * self.periodic_weight + self.periodic_bias
        )
        return torch.cat([linear_term, periodic_term], dim=-1)  # (batch, seq_len, out_dim)
```

**Domain-specific auxiliary encoding (life fraction + cycle index):**

```python
import torch
import torch.nn as nn

class DegradationPositionalFeatures(nn.Module):
    def __init__(self, d_model, use_time2vec=True):
        super().__init__()
        self.use_time2vec = use_time2vec
        if use_time2vec:
            self.time2vec = Time2Vec(out_dim=d_model // 2)
        self.life_fraction_proj = nn.Linear(1, d_model // 2)

    def forward(self, cycle_idx, estimated_total_life):
        # cycle_idx: (batch, seq_len, 1); estimated_total_life: (batch, 1, 1)
        life_fraction = cycle_idx / estimated_total_life.clamp(min=1.0)
        life_feat = self.life_fraction_proj(life_fraction)

        if self.use_time2vec:
            time_feat = self.time2vec(cycle_idx.float())
            return torch.cat([life_feat, time_feat], dim=-1)
        return life_feat
```

### Output

For a sequence of 100 sensor readings sampled irregularly (elapsed hours: 0, 1.2, 2.1, 2.2, 5.8, ...), a Time2Vec-based encoding produces distinct position vectors that reflect the true elapsed spacing, whereas an index-based sinusoidal encoding would treat all five readings above as equally spaced (positions 0 through 4). When visualized as a similarity heatmap ($PE_i \cdot PE_j$ across all pairs), the continuous-time encoding shows similarity that decays with actual elapsed time gap, while the index-based encoding shows similarity decaying with position-count gap only, regardless of the true underlying time interval.

### Common Pitfalls

- Applying standard index-based sinusoidal or learned positional encoding to irregularly sampled sensor data without adjustment, silently treating unequal real-world time gaps as equal, which can corrupt the model's sense of degradation pace.
- Using raw absolute cycle index as a positional signal across a population of units with widely varying total lifespans, without life-fraction normalization, causing the same index to carry inconsistent degradation-stage meaning across training examples.
- Exceeding the maximum sequence length used to fit a learned positional embedding table at inference time, which either errors or silently truncates/wraps depending on implementation.
- Concatenating a positional/domain feature directly into raw sensor channels without appropriate scaling, allowing a large-magnitude cycle-index feature to dominate gradient updates relative to normalized sensor readings.
- Neglecting to align multi-rate sensor channels to a common time base before applying a single shared positional encoding, producing an internally inconsistent notion of "position" across channels.

### Comparison of Encoding Schemes

| Scheme | Handles irregular sampling | Learnable | Generalizes beyond training max length | Best suited for |
| --- | --- | --- | --- | --- |
| Sinusoidal (fixed) | No | No | Yes (extrapolates reasonably) | Regularly sampled, moderate-length sequences |
| Learned absolute embedding | No | Yes | No (bounded by $L_{max}$) | Fixed-length windowed inputs |
| Time2Vec / continuous-time | Yes | Yes | Yes (continuous input domain) | Irregularly sampled sensor streams |
| Relative positional encoding | Partially (relative offsets can use real time deltas) | Yes/No (both variants exist) | Yes | Tasks where interval matters more than absolute position |
| Domain-specific (life fraction, cycle idx) | Depends on formulation | Depends | Yes, if normalized | Cross-unit comparability across variable lifespans |

**Related Topics**

- Time2Vec and Learnable Periodic Time Representations
- Relative Positional Encoding in Transformer Attention Scores
- Handling Irregularly Sampled and Missing Sensor Data
- Multi-Condition Normalization for Cross-Regime Degradation Datasets (e.g., C-MAPSS FD002/FD004)
- Multi-Rate Sensor Alignment and Resampling Strategies
- Health Indicator Construction as an Alternative to Raw Positional Signals