## Handling Variable Length Sequences

### Overview

Predictive maintenance sequence data is rarely uniform in length: different units fail after different numbers of operating cycles, sensor streams may have gaps from communication dropouts, and inference-time sequences grow incrementally as new data arrives during an asset's operational life. Deep learning architectures generally require batched tensor operations with matching shapes, so variable-length sequences must be explicitly handled through padding, masking, packing, or architectural design choices — mishandling this is a common and consequential source of both training instability and silent evaluation errors.

### Why Variable Length Is Unavoidable in PdM

**Key Points**

- **Run-to-failure trajectories differ in length**: In datasets like C-MAPSS, individual engine units operate for different numbers of cycles before failure, producing training sequences of inherently different lengths across units — this is not incidental noise but a direct reflection of genuine variability in equipment life.
- **Sliding-window inference produces growing sequences**: In deployment, a unit's available sensor history grows with every new cycle; a model intended for use throughout an asset's life must handle sequences of increasing length, not a single fixed length matching training conditions.
- **Sensor gaps and dropouts create irregular sequences**: Missing readings, intermittent transmission, or maintenance-induced interruptions can produce sequences with irregular effective length or missing intermediate time steps, distinct from simple end-to-end length variation.

### Padding

#### Fixed-Length Padding with Masking

The most common approach: pad shorter sequences with a designated padding value (commonly 0) up to a fixed maximum length $L_{\max}$, so all sequences in a batch share identical tensor shape, while tracking which positions are genuine data versus padding via an explicit binary mask.

$$X_{\text{padded}} \in \mathbb{R}^{B \times L_{\max} \times C}, \qquad M \in \{0, 1\}^{B \times L_{\max}}$$

where $B$ is batch size, $C$ is the number of channels, and $M_{b,t} = 1$ indicates a genuine (non-padded) time step.

**Key Points**

- **Pre-padding vs. post-padding**: Post-padding (padding appended after the genuine sequence) is standard for most sequence models; pre-padding (padding prepended before the genuine sequence) is sometimes preferred for certain RNN configurations so the final hidden state corresponds naturally to the last genuine time step without additional masking logic — the appropriate choice depends on the specific architecture and framework conventions.
- **Masking is essential, not optional**: Without an explicit mask, padded zero-values are treated by the model as genuine data, which can bias loss computation, corrupt attention weights (in Transformer architectures), and distort batch normalization statistics — the mask must be propagated through every relevant computation (loss masking, attention masking, pooling masking).
- **Truncation for excessively long sequences**: Sequences exceeding $L_{\max}$ are typically truncated (commonly keeping the most recent $L_{\max}$ time steps, since recent history is generally most diagnostic for near-term RUL/fault prediction), discarding earlier history — a deliberate information-loss tradeoff distinct from padding.

#### Padding in Loss Computation

Loss must be computed only over genuine (non-padded) positions, requiring explicit masking in the loss function rather than relying on padding values (commonly 0) to contribute negligibly by default:

$$\mathcal{L} = \frac{\sum_{b,t} M_{b,t} \cdot \ell(y_{b,t}, \hat{y}_{b,t})}{\sum_{b,t} M_{b,t}}$$

Omitting this masking causes padded positions to silently contribute to the loss (and its gradient), which can meaningfully skew training, particularly when batches contain sequences of highly variable length relative to $L_{\max}$.

### Masking in Recurrent Architectures

RNN frameworks (e.g., PyTorch's `pack_padded_sequence` / `pad_packed_sequence`, or Keras's `Masking` layer) provide explicit mechanisms to skip computation on padded time steps entirely, rather than merely masking their contribution after the fact:

- **Packing (PyTorch)**: `pack_padded_sequence` reorganizes a padded batch into a compact packed representation that the RNN processes without wasting computation on padded positions, and without padded positions influencing hidden state updates — the recommended approach for RNN-based PdM models with substantial length variation within a batch.
- **Masking layers (Keras/TensorFlow)**: A `Masking` layer automatically propagates a mask through subsequent recurrent layers, causing masked (padded) time steps to be skipped in the recurrence, with the hidden state effectively "frozen" (not updated) at masked positions.

### Masking in Attention-Based Architectures

Self-attention must explicitly exclude padded positions from the attention computation, or padded (meaningless) positions could receive non-zero attention weight and distort the weighted combination of value vectors:

$$\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^\top}{\sqrt{d_k}} + M_{\text{attn}}\right)V$$

where $M_{\text{attn}}$ is an additive mask setting attention scores at padded key positions to $-\infty$ (so their post-softmax weight becomes effectively zero) — implemented as the standard "key padding mask" in Transformer frameworks, distinct from the causal mask used to enforce temporal ordering.

### Handling Growing Sequences at Inference Time

For deployment scenarios where sequence length grows with each new observation (an asset accumulating more operational history over time):

- **Sliding window with fixed length**: Rather than allowing unbounded sequence growth, maintain a fixed-length window of the most recent $L$ time steps at inference, discarding older history beyond that window — the standard approach for RNN, TCN, and most Transformer deployments, trading unbounded context for bounded, predictable inference cost.
- **Stateful RNN inference**: For architectures designed to support it, maintaining and carrying forward the RNN's hidden/cell state across inference calls (rather than reprocessing the full history each time) allows effectively unbounded sequence length without reprocessing cost, at the expense of additional deployment complexity (state management, potential drift if state persistence is interrupted).
- **Fixed maximum context length**: Transformer architectures with a fixed positional encoding range or fixed maximum sequence length inherently cap the usable context window, requiring the same fixed-window truncation strategy as RNN/TCN approaches, unless specifically designed with a context-extension mechanism.

### Comparison Table

| Strategy | Applicable Architectures | Key Mechanism | Tradeoff |
| --- | --- | --- | --- |
| Padding + post-hoc masking | Any | Mask applied after computation, e.g., in loss | Simple to implement; risk of subtle mask propagation bugs |
| Packing (`pack_padded_sequence`) | RNN/LSTM/GRU | Skips computation on padded steps directly | More efficient, PyTorch-specific mechanism |
| Masking layer | RNN in Keras/TensorFlow | Automatically propagates mask through recurrence | Framework-native, convenient |
| Attention key-padding mask | Transformer/self-attention | Sets attention score to $-\infty$ at padded positions | Required to prevent attention leakage onto padding |
| Fixed sliding window | Any (RNN, TCN, Transformer) | Truncates to most recent $L$ steps | Bounded, predictable cost; discards older history |
| Stateful RNN inference | RNN/LSTM/GRU | Carries hidden state across inference calls | Unbounded effective context; added deployment complexity |

### Mermaid: Variable-Length Handling Decision Flow

```mermaid
flowchart TD
    A[Variable-length sequence data] --> B{Training or inference-time handling?}
    B -->|Training, batched| C{Architecture type}
    B -->|Inference, growing sequence| D{Bounded or unbounded context needed?}
    C -->|RNN/LSTM/GRU| E[Pad + pack_padded_sequence, or Masking layer]
    C -->|Transformer/Attention| F[Pad + explicit key-padding attention mask]
    C -->|TCN/CNN| G[Pad + mask loss computation; causal padding for TCN separately]
    D -->|Bounded acceptable| H[Fixed-length sliding window, truncate oldest]
    D -->|Unbounded required| I[Stateful RNN inference with persisted hidden state]
    E --> J[Verify loss masking excludes padded positions]
    F --> J
    G --> J
```

### Example

```python
import torch
import torch.nn as nn
from torch.nn.utils.rnn import pack_padded_sequence, pad_packed_sequence, pad_sequence

# Simulated variable-length sequences (different units, different lifespans)
sequences = [
    torch.randn(45, 21),   # unit 1: 45 cycles, 21 sensors
    torch.randn(120, 21),  # unit 2: 120 cycles
    torch.randn(78, 21),   # unit 3: 78 cycles
]
lengths = torch.tensor([seq.size(0) for seq in sequences])

# Pad to common length (batch_first=True: shape becomes (batch, max_len, channels))
padded_batch = pad_sequence(sequences, batch_first=True)  # (3, 120, 21)

class MaskedLSTM(nn.Module):
    def __init__(self, n_sensors, hidden_size=64):
        super().__init__()
        self.lstm = nn.LSTM(n_sensors, hidden_size, batch_first=True)
        self.fc = nn.Linear(hidden_size, 1)

    def forward(self, x_padded, lengths):
        # Pack to skip computation on padded time steps entirely
        packed = pack_padded_sequence(
            x_padded, lengths.cpu(), batch_first=True, enforce_sorted=False
        )
        packed_out, (h_n, c_n) = self.lstm(packed)
        # h_n[-1] correctly corresponds to each sequence's true final time step,
        # not a padded position, because packing tracks genuine lengths internally
        return self.fc(h_n[-1]).squeeze(-1)

model = MaskedLSTM(n_sensors=21, hidden_size=64)
rul_output = model(padded_batch, lengths)
print(f"Output shape: {rul_output.shape}")  # (3,) — one RUL prediction per unit

# Masked loss example (for architectures where padded positions ARE processed,
# e.g., a per-time-step Transformer output requiring explicit loss masking)
def masked_mse_loss(preds, targets, mask):
    # preds, targets: (batch, seq_len); mask: (batch, seq_len), 1=genuine, 0=padded
    sq_err = (preds - targets) ** 2 * mask
    return sq_err.sum() / mask.sum().clamp(min=1)
```

### Common Pitfalls

- Padding sequences without applying any mask, allowing padded zero-values to be treated as genuine sensor readings — corrupting loss computation, attention weighting, or batch normalization statistics in ways that can be subtle and easy to miss in aggregate validation metrics.
- Using post-padding with a standard (non-packed) RNN and naively taking the final layer output as the sequence representation — for a post-padded sequence, the "final" time step in the padded tensor is often a padding position, not the genuine last observation, silently corrupting the representation used for prediction unless packing or explicit index selection is used.
- Omitting the attention key-padding mask in a Transformer architecture, allowing padded positions to receive non-zero attention weight and distort the model's learned representations, particularly problematic when batches contain highly variable sequence lengths relative to $L_{\max}$.
- Truncating sequences to a fixed window without validating that the discarded historical portion is genuinely less relevant than the retained portion for the specific prediction task — for tasks where early-life information carries diagnostic value (e.g., manufacturing-defect-related early failure modes), naive recency-based truncation can discard meaningful signal.
- Mismatching padding/truncation conventions between training and inference pipelines (e.g., training with post-padding but deploying with pre-padding, or using a different $L_{\max}$), producing a silent train/deployment mismatch that standard offline validation would not catch.

**Related Topics**

- Sequence Modeling Fundamentals
- Temporal Convolutional Networks
- Architecture Selection for Sensor Data
- Cross Validation Strategies for Time Series
- Avoiding Data Leakage in Model Evaluation