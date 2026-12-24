## Transformer Architecture for Time Series


### Overview

The Transformer architecture, originally developed for sequence-to-sequence natural language tasks, replaces recurrence entirely with self-attention and feed-forward sublayers, enabling fully parallel processing of a sequence and direct, distance-independent interactions between any two timesteps. Applying Transformers to time series — and specifically to degradation/RUL data — requires adapting several components designed for discrete token sequences to continuous, often irregularly sampled, multivariate sensor data: input embedding of continuous values, positional encoding suited to physical time, and output heads suited to regression rather than token classification. This item covers the full encoder (and optionally encoder-decoder) architecture, its adaptation for time-series/predictive-maintenance use, and the specific variants that have emerged to address time-series-specific challenges (long sequences, non-stationarity, multivariate channel interactions).

### Key Points

- **Encoder-only vs. encoder-decoder**: Encoder-only Transformers (e.g., BERT-style) suit representation learning and single/multi-step regression heads; encoder-decoder Transformers suit explicit multi-horizon forecasting where the decoder autoregressively or in one shot generates future values.
- **Continuous-value embedding**: Unlike NLP token embeddings (a lookup table), time-series inputs require a learned linear (or convolutional) projection from raw sensor readings into the model dimension $d_{model}$.
- **Positional encoding for continuous time**: Standard sinusoidal encodings assume uniform discrete steps; irregular sampling intervals in real sensor data may require time-aware encodings that incorporate actual elapsed time rather than index position.
- **Channel/variate handling**: Multivariate sensor data requires a design decision — treat each timestep as a single token with all channels concatenated (channel-mixing at the input), or treat each channel as its own sequence with cross-channel attention (channel-independent or channel-attention designs, as in more recent time-series-specific Transformers).
- **Quadratic attention cost**: Full self-attention costs $O(T^2)$ in sequence length, motivating sparse, log-sparse, or windowed attention variants for long degradation histories.
- **Layer normalization placement**: Pre-LN (normalization before the sublayer) vs. Post-LN (normalization after, as in the original Transformer) affects training stability, with Pre-LN generally easier to train at depth.

### Full Architecture

**Transformer Encoder Stack for Time Series (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 620">
<rect x="0" y="0" width="700" height="620" fill="#ffffff" />
<text x="350" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Transformer Encoder for Time Series (svg_diagram)</text>

<rect x="250" y="550" width="200" height="40" fill="#e5e7eb" stroke="#374151" />
<text x="350" y="575" font-family="sans-serif" font-size="12" text-anchor="middle">Raw sensor input (T, d_features)</text>

<rect x="250" y="490" width="200" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="350" y="515" font-family="sans-serif" font-size="12" text-anchor="middle">Linear embedding → d_model</text>
<line x1="350" y1="550" x2="350" y2="530" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />

<rect x="250" y="430" width="200" height="40" fill="#fde68a" stroke="#b45309" />
<text x="350" y="455" font-family="sans-serif" font-size="12" text-anchor="middle">+ Positional encoding</text>
<line x1="350" y1="490" x2="350" y2="470" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />

<rect x="180" y="180" width="340" height="220" fill="none" stroke="#6b7280" stroke-dasharray="5,3" />
<text x="350" y="200" font-family="sans-serif" font-size="11" fill="#6b7280" text-anchor="middle">Encoder layer × N</text>

<rect x="220" y="330" width="260" height="40" rx="6" fill="#bbf7d0" stroke="#065f46" />
<text x="350" y="355" font-family="sans-serif" font-size="12" text-anchor="middle">Multi-Head Self-Attention</text>
<line x1="350" y1="430" x2="350" y2="370" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />

<rect x="220" y="285" width="260" height="30" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="350" y="305" font-family="sans-serif" font-size="11" text-anchor="middle">Add &amp; LayerNorm</text>
<line x1="350" y1="330" x2="350" y2="315" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />

<rect x="220" y="230" width="260" height="40" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="350" y="255" font-family="sans-serif" font-size="12" text-anchor="middle">Position-wise Feed-Forward</text>
<line x1="350" y1="285" x2="350" y2="270" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />

<rect x="220" y="190" width="260" height="30" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="350" y="210" font-family="sans-serif" font-size="11" text-anchor="middle">Add &amp; LayerNorm</text>
<line x1="350" y1="230" x2="350" y2="220" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />

<rect x="250" y="110" width="200" height="40" fill="#c7d2fe" stroke="#3730a3" />
<text x="350" y="135" font-family="sans-serif" font-size="12" text-anchor="middle">Output head (RUL / forecast)</text>
<line x1="350" y1="180" x2="350" y2="150" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />
<rect x="270" y="50" width="160" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="350" y="75" font-family="sans-serif" font-size="12" text-anchor="middle">Prediction</text>
<line x1="350" y1="110" x2="350" y2="90" stroke="#374151" stroke-width="1.5" marker-end="url(#tm)" />
</svg>

### Encoder Layer Formalization

Each encoder layer applies, in Pre-LN form:

$$z = x + \text{MultiHeadSelfAttn}(\text{LayerNorm}(x))$$



$$\text{out} = z + \text{FFN}(\text{LayerNorm}(z))$$

where the position-wise feed-forward network applies the same two-layer MLP independently to every timestep:

$$\text{FFN}(x) = W_2 \, \sigma(W_1 x + b_1) + b_2$$

with $\sigma$ typically ReLU or GELU, and an inner dimension $d_{ff}$ commonly set to $4 \times d_{model}$.

### Input Embedding for Continuous Sensor Data

Unlike token-based NLP inputs, each timestep of a sensor sequence is already a continuous-valued vector $x_t \in \mathbb{R}^{d_{features}}$. The embedding step is a learned linear (or 1D-convolutional) projection:

$$e_t = W_{emb} x_t + b_{emb}, \qquad W_{emb} \in \mathbb{R}^{d_{model} \times d_{features}}$$

A convolutional embedding (kernel size $k > 1$) is sometimes preferred over a pointwise linear projection because it injects local context directly into the embedding, which some published time-series Transformer variants report improves performance on noisy sensor signals — this is an architecture choice that should be validated per dataset rather than assumed universal.

### Positional Encoding Choices for Time Series

| Scheme | Formula / mechanism | Best suited for |
| --- | --- | --- |
| Sinusoidal (fixed) | $PE_{(pos,2i)} = \sin(pos/10000^{2i/d})$ | Regularly sampled sequences, no need to learn encoding |
| Learned positional embedding | Trainable lookup table indexed by position | Fixed max sequence length, data-driven position semantics |
| Time2Vec / continuous-time encoding | Learned periodic + linear functions of actual elapsed time | Irregularly sampled sensor data |
| Relative positional encoding | Encodes pairwise offset $(i-j)$ directly in attention score | Tasks where relative timing matters more than absolute position |

For degradation data with irregular sampling (missing readings, variable inspection intervals), encoding actual elapsed time rather than sequence index preserves physically meaningful temporal spacing that index-based encoding would discard.

### Time-Series-Specific Transformer Variants

Several architectures modify the vanilla Transformer specifically to address long-sequence and non-stationarity challenges relevant to degradation modeling:

- **Informer**: Introduces ProbSparse self-attention, which approximates full attention by selecting only the most informative queries based on a sparsity measurement, reducing complexity from $O(T^2)$ toward $O(T \log T)$ — directly relevant for long run-to-failure histories.
- **Autoformer**: Replaces standard self-attention with an auto-correlation mechanism that discovers period-based dependencies (useful for degradation processes with cyclic operating patterns), combined with a trend-seasonal decomposition block.
- **PatchTST**: Segments the input sequence into non-overlapping or overlapping patches (analogous to Vision Transformer patches) before applying self-attention, reducing effective sequence length and improving long-horizon forecasting efficiency, and treats each channel independently (channel-independent design) rather than mixing all sensor channels at the input embedding.
- **Temporal Fusion Transformer (TFT)**: Combines LSTM-based local processing, gating mechanisms for variable selection, and interpretable multi-head attention, designed explicitly for multi-horizon forecasting with static and time-varying covariates — a natural fit for degradation problems with unit-specific static metadata (e.g., manufacturing batch) alongside time-varying sensor channels.

[Unverified] Reported relative performance rankings among these variants vary across published benchmarks and dataset characteristics (sequence length, noise level, stationarity); no single variant should be assumed dominant without empirical comparison on the target degradation dataset.

### Example: Time-Series Transformer for RUL Regression

```python
import torch
import torch.nn as nn
import math

class TimeSeriesPositionalEncoding(nn.Module):
    def __init__(self, d_model, max_len=5000):
        super().__init__()
        pe = torch.zeros(max_len, d_model)
        position = torch.arange(0, max_len).unsqueeze(1).float()
        div_term = torch.exp(
            torch.arange(0, d_model, 2).float() * (-math.log(10000.0) / d_model)
        )
        pe[:, 0::2] = torch.sin(position * div_term)
        pe[:, 1::2] = torch.cos(position * div_term)
        self.register_buffer('pe', pe.unsqueeze(0))

    def forward(self, x):
        return x + self.pe[:, :x.size(1), :]


class TimeSeriesTransformer(nn.Module):
    def __init__(self, n_features, d_model=64, num_heads=4,
                 d_ff=256, num_layers=3, dropout=0.1, max_len=500):
        super().__init__()
        self.embedding = nn.Linear(n_features, d_model)
        self.pos_encoding = TimeSeriesPositionalEncoding(d_model, max_len)

        encoder_layer = nn.TransformerEncoderLayer(
            d_model=d_model, nhead=num_heads, dim_feedforward=d_ff,
            dropout=dropout, batch_first=True, norm_first=True  # Pre-LN
        )
        self.encoder = nn.TransformerEncoder(encoder_layer, num_layers=num_layers)

        self.rul_head = nn.Sequential(
            nn.Linear(d_model, d_model // 2),
            nn.ReLU(),
            nn.Linear(d_model // 2, 1),
        )

    def forward(self, x, src_key_padding_mask=None):
        # x: (batch, T, n_features)
        x = self.embedding(x)
        x = self.pos_encoding(x)
        x = self.encoder(x, src_key_padding_mask=src_key_padding_mask)

        # Global average pooling over time, masking out padded positions if present
        if src_key_padding_mask is not None:
            valid = (~src_key_padding_mask).unsqueeze(-1).float()
            pooled = (x * valid).sum(dim=1) / valid.sum(dim=1).clamp(min=1e-6)
        else:
            pooled = x.mean(dim=1)

        return self.rul_head(pooled)
```

Training call:

```python
model = TimeSeriesTransformer(n_features=14, d_model=64, num_heads=4,
                               d_ff=256, num_layers=3)
optimizer = torch.optim.AdamW(model.parameters(), lr=1e-4, weight_decay=1e-2)
criterion = nn.MSELoss()

for x_batch, y_batch, mask_batch in train_loader:
    optimizer.zero_grad()
    preds = model(x_batch, src_key_padding_mask=mask_batch).squeeze(-1)
    loss = criterion(preds, y_batch)
    loss.backward()
    torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=1.0)
    optimizer.step()
```

### Output

For a batch of windowed multivariate sensor sequences (e.g., 14 channels, 50-cycle window), the model produces a single scalar RUL estimate per sequence via the pooled encoder representation. When configured with a forecasting output head (linear layer sized to horizon $H$ instead of 1) rather than a pooling+regression head, the same encoder backbone produces a multi-step RUL or sensor-forecast trajectory directly, without requiring a separate autoregressive decoder — an approach sometimes preferred for its training simplicity relative to true encoder-decoder Seq2Seq models.

### Training Considerations Specific to Time-Series Transformers

- **Data volume requirements**: Transformers generally have more parameters and less inductive bias toward sequential structure than RNNs, and [Inference] tend to require larger training datasets to reach comparable performance; on run-to-failure datasets with a limited number of units, LSTM or hybrid CNN-LSTM baselines can outperform a full Transformer, and this should be checked empirically before committing to a Transformer for small datasets.
- **Warmup learning rate schedules**: The original Transformer training recipe uses a learning rate warmup followed by decay, which is commonly retained for time-series Transformers to stabilize early training when the self-attention and layer-norm parameters are poorly initialized.
- **Regularization**: Dropout applied within attention weights and feed-forward sublayers, plus weight decay, is important given the parameter count relative to typical degradation dataset sizes.
- **Masking strategy**: Padding masks for variable-length run-to-failure sequences must be applied consistently in both the self-attention mechanism and any subsequent pooling operation, or padded positions will silently corrupt the final representation.

### Common Pitfalls

- Applying vanilla full self-attention directly to very long raw sensor streams without patching, windowing, or sparse attention, causing prohibitive memory usage at training time.
- Reusing NLP-default hyperparameters (e.g., $d_{model}=512$, 8+ heads, 6+ layers) without adjustment; degradation datasets are typically far smaller than NLP corpora and benefit from substantially smaller models to avoid overfitting.
- Neglecting to inject positional information appropriate to the actual sampling characteristics of the sensor data (irregular timestamps vs. uniform index), which can degrade the model's sensitivity to elapsed operating time.
- Using global average pooling over the encoder output without excluding padded positions, which biases the pooled representation toward zero for sequences shorter than the batch's maximum length.

### Comparison: Transformer vs. LSTM/Seq2Seq for RUL

| Property | Transformer encoder | LSTM / LSTM Seq2Seq |
| --- | --- | --- |
| Long-range dependency handling | Direct, $O(1)$ path length | Indirect, prone to vanishing gradients |
| Training parallelism | Fully parallel across timesteps | Sequential, slower to train |
| Data efficiency | Typically needs more data | Generally more data-efficient |
| Positional/order awareness | Requires explicit encoding | Inherent via recurrence |
| Compute cost (long sequences) | $O(T^2)$ unless sparsified | $O(T)$ |
| Multivariate channel handling | Flexible (channel-mixing or channel-independent designs) | Typically channel-mixing via input concatenation |

**Related Topics**

- Informer, Autoformer, and PatchTST Architectures for Long-Sequence Forecasting
- Temporal Fusion Transformer for Multi-Horizon RUL Prediction with Static Covariates
- Sparse and Log-Sparse Attention for Long Degradation Histories
- Time2Vec and Continuous-Time Positional Encoding for Irregular Sampling
- Pre-LN vs Post-LN Transformer Training Stability
- Channel-Independent vs Channel-Mixing Designs for Multivariate Sensor Transformers