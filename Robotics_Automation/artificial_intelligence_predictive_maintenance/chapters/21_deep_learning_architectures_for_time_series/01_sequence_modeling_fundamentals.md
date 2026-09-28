## Sequence Modeling Fundamentals


### Overview

Sequence modeling addresses the task of learning from data where order matters — each observation's meaning depends not only on its own value but on its position relative to preceding (and sometimes following) observations. In predictive maintenance, sensor readings collected over time form exactly this kind of structure: a single vibration amplitude reading is far less informative than the trajectory of that amplitude across the preceding operating cycles. Sequence modeling provides the foundational concepts and architectural building blocks — recurrence, convolution over time, attention, and windowing strategies — that underlie the deep learning approaches used for RUL estimation and fault detection from raw or lightly processed sensor streams.

### What Makes Sequential Data Different

**Key Points**

- **Order dependency**: Unlike tabular data where feature columns are exchangeable, reordering time steps in a sensor sequence destroys the information the sequence encodes — degradation is a process unfolding through time, not a static snapshot.
- **Variable length**: Different assets fail after different numbers of operating cycles; a general sequence model must handle inputs of varying length rather than assuming a fixed input dimensionality, unlike standard feedforward networks on tabular features.
- **Long-range dependencies**: Early-life sensor behavior (e.g., initial calibration drift, break-in wear) can be informative for later degradation trajectories, requiring architectures capable of retaining and using information across long temporal spans, not just recent history.
- **Multivariate structure**: PdM sequences are typically multivariate (multiple sensor channels observed simultaneously), requiring models to capture both temporal dependencies within each channel and cross-channel relationships between sensors.

### Windowing and Input Representation

Before any sequence architecture is applied, raw sensor streams must be converted into model-consumable inputs via windowing:

- **Sliding window**: A fixed-length window of the $L$ most recent time steps is used as input at each prediction point, sliding forward by a stride as new data arrives. Window length $L$ is a critical hyperparameter — too short misses relevant long-range degradation signal, too long increases computational cost and can dilute recent, more diagnostic signal with distant, less relevant history.
- **Fixed vs. variable-length windows**: Fixed windows simplify batch processing (uniform tensor shapes) but require padding or truncation for sequences shorter than $L$; variable-length handling (via padding + masking, or architectures natively supporting variable length) avoids this but adds implementation complexity.
- **Overlapping windows**: Adjacent windows in a sliding-window scheme share most of their time steps, which increases effective training set size but also increases within-dataset autocorrelation — a factor that must be respected during train/validation splitting to avoid the temporal leakage discussed under Cross Validation Strategies for Time Series.

$$X_t = [x_{t-L+1}, x_{t-L+2}, \ldots, x_t] \in \mathbb{R}^{L \times C}$$

where $C$ is the number of sensor channels and $L$ is the window length.

### Recurrent Approaches

#### Basic Recurrent Neural Networks (RNNs)

Process sequences one time step at a time, maintaining a hidden state $h_t$ that is updated at each step as a function of the current input and the previous hidden state:

$$h_t = \tanh(W_{xh} x_t + W_{hh} h_{t-1} + b_h)$$

This recurrence allows, in principle, information from arbitrarily far back in the sequence to influence the current hidden state. In practice, vanilla RNNs suffer from the **vanishing/exploding gradient problem**: gradients backpropagated through many time steps shrink toward zero (or grow unboundedly) due to repeated multiplication by the same recurrent weight matrix, making it difficult to learn dependencies spanning more than a modest number of time steps.

#### Gated Architectures: LSTM and GRU

**Long Short-Term Memory (LSTM)** introduces a separate cell state $c_t$ alongside the hidden state, regulated by three gates (forget, input, output) that control what information is retained, added, or output at each step — specifically designed to mitigate the vanishing gradient problem and enable learning of longer-range dependencies than vanilla RNNs.

$$\begin{aligned}
f_t &= \sigma(W_f [h_{t-1}, x_t] + b_f) &&\text{(forget gate)} \\
i_t &= \sigma(W_i [h_{t-1}, x_t] + b_i) &&\text{(input gate)} \\
\tilde{c}_t &= \tanh(W_c [h_{t-1}, x_t] + b_c) &&\text{(candidate cell state)} \\
c_t &= f_t \odot c_{t-1} + i_t \odot \tilde{c}_t &&\text{(cell state update)} \\
o_t &= \sigma(W_o [h_{t-1}, x_t] + b_o) &&\text{(output gate)} \\
h_t &= o_t \odot \tanh(c_t)
\end{aligned}$$

**Gated Recurrent Unit (GRU)** simplifies LSTM by merging the forget and input gates into a single update gate and eliminating the separate cell state, reducing parameter count while retaining most of the gradient-flow benefits — often achieving comparable performance to LSTM with lower computational cost, though the relative advantage is dataset-dependent [Inference — no universal ranking between LSTM and GRU holds across all PdM tasks].

**Key Points**

- LSTM/GRU became the standard deep learning baseline for RUL estimation on benchmark datasets (e.g., C-MAPSS) for many years due to their natural fit for variable-length, temporally-ordered sensor sequences.
- **Bidirectional variants** (Bi-LSTM, Bi-GRU) process the sequence in both forward and backward directions, useful when the full historical sequence up to the current point is available offline (e.g., for retrospective analysis) but not applicable to real-time deployment, where future time steps are by definition unavailable.
- Sequential processing (one time step at a time) limits training parallelization compared to convolutional or attention-based alternatives, since each time step's computation depends on the previous step's output.

### Convolutional Approaches

#### 1D Convolutional Neural Networks (1D-CNN)

Apply convolutional filters along the temporal axis, treating time as the dimension analogous to spatial dimensions in image CNNs. Each filter learns to detect local temporal patterns (e.g., a specific vibration signature shape) regardless of its absolute position in the window.

$$y_t = \sum_{k=0}^{K-1} w_k \cdot x_{t-k}$$

**Key Points**

- Fully parallelizable across time steps during training (unlike RNNs), since convolution does not require sequential state propagation, generally yielding faster training.
- Receptive field (the span of input time steps influencing a given output) grows with network depth or filter size; **dilated convolutions** (Temporal Convolutional Networks, TCNs) exponentially expand the receptive field with depth while keeping parameter count manageable, enabling long-range dependency capture without the sequential bottleneck of RNNs.
- Effective for detecting local, translation-invariant patterns (transient spikes, characteristic fault signatures) but less naturally suited than RNNs to capturing arbitrarily long-range dependencies without deliberate architectural choices (dilation, deep stacking).

### Attention-Based Approaches

#### Self-Attention and the Transformer

Self-attention computes a weighted combination of all time steps in the sequence for each output position, with weights determined by learned similarity between query and key representations — allowing the model to directly attend to any time step regardless of distance, without the sequential information bottleneck inherent to RNNs.

$$\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^\top}{\sqrt{d_k}}\right)V$$

**Key Points**

- Enables direct modeling of long-range dependencies without the vanishing-gradient degradation that limits vanilla RNNs, since attention weights are computed directly between any pair of time steps rather than propagated through a chain of recurrent updates.
- Fully parallelizable across the sequence during training (unlike RNNs), since attention computation for all positions can proceed simultaneously.
- Lacks inherent notion of sequence order (attention is permutation-invariant by construction), requiring explicit **positional encoding** to inject temporal position information.
- Computational cost scales quadratically with sequence length ($O(L^2)$ for full self-attention), which can be a practical constraint for very long sensor sequences, motivating sparse or windowed attention variants in some implementations.

### Comparison Table

| Architecture | Parallelizable Training | Long-Range Dependency Handling | Relative Computational Cost | Common PdM Use |
| --- | --- | --- | --- | --- |
| Vanilla RNN | No | Poor (vanishing gradients) | Low | Rarely used directly; largely superseded |
| LSTM / GRU | No | Good | Medium | RUL regression, fault sequence classification |
| 1D-CNN / TCN | Yes | Good (with dilation) | Low–Medium | Fault pattern detection, fast inference |
| Transformer / Self-Attention | Yes | Excellent | High ($O(L^2)$) | Long-sequence RUL estimation, multi-sensor fusion |

### Mermaid: Sequence Model Selection Flow

```mermaid
flowchart TD
    A[Sensor sequence data] --> B{Sequence length}
    B -->|Short to moderate| C{Training speed priority?}
    B -->|Very long sequences| D{Compute budget allows quadratic attention cost?}
    C -->|Yes| E[1D-CNN / TCN]
    C -->|No, accuracy priority| F[LSTM / GRU or Transformer]
    D -->|Yes| G[Transformer with positional encoding]
    D -->|No| H[Dilated TCN or windowed/sparse attention]
    F --> I{Real-time deployment?}
    I -->|Yes| J[Unidirectional LSTM/GRU]
    I -->|No, offline analysis| K[Bidirectional LSTM/GRU acceptable]
```

### Example

```python
import torch
import torch.nn as nn

class LSTMRulPredictor(nn.Module):
    def __init__(self, n_sensors, hidden_size=64, num_layers=2):
        super().__init__()
        self.lstm = nn.LSTM(
            input_size=n_sensors,
            hidden_size=hidden_size,
            num_layers=num_layers,
            batch_first=True,
            dropout=0.2,
        )
        self.fc = nn.Linear(hidden_size, 1)

    def forward(self, x):
        # x shape: (batch, sequence_length, n_sensors)
        lstm_out, (h_n, c_n) = self.lstm(x)
        # Use final hidden state for RUL prediction
        rul_pred = self.fc(h_n[-1])
        return rul_pred.squeeze(-1)

class TCNBlock(nn.Module):
    def __init__(self, in_channels, out_channels, kernel_size, dilation):
        super().__init__()
        padding = (kernel_size - 1) * dilation
        self.conv = nn.Conv1d(
            in_channels, out_channels, kernel_size,
            padding=padding, dilation=dilation
        )
        self.relu = nn.ReLU()

    def forward(self, x):
        out = self.conv(x)
        # Causal: trim right-side padding so output only depends on past/current steps
        out = out[:, :, :x.size(2)]
        return self.relu(out)

model = LSTMRulPredictor(n_sensors=21, hidden_size=64, num_layers=2)
sample_input = torch.randn(32, 50, 21)  # batch=32, window=50 cycles, 21 sensors
rul_output = model(sample_input)
print(f"Output shape: {rul_output.shape}")  # (32,)
```

### Common Pitfalls

- Using a bidirectional RNN in a deployment context requiring real-time (online) prediction, where future time steps are not actually available — a mismatch between offline validation setup and true production constraints that silently inflates offline performance.
- Choosing an excessively long input window without verifying it is actually needed, increasing computational cost and potentially diluting recent, more diagnostic signal without a corresponding accuracy benefit.
- Applying self-attention without positional encoding, causing the model to lose the sequential ordering that is often essential to correctly interpreting degradation trajectories.
- Assuming a more complex architecture (Transformer) automatically outperforms a simpler one (LSTM/TCN) on a given PdM dataset — relative performance is strongly dataset- and sequence-length-dependent, and simpler architectures frequently remain competitive or superior on smaller PdM datasets where Transformer's larger parameter count is prone to overfitting [Inference — architecture ranking is empirical and dataset-specific, not a fixed hierarchy].

**Related Topics**

- Transformer Architectures for Predictive Maintenance
- Temporal Convolutional Networks in Depth
- Attention Mechanisms for Multi-Sensor Fusion
- Evaluation Metrics for RUL Prediction
- Cross Validation Strategies for Time Series
- Feature Engineering with Rolling/Lag Windows