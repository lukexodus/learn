## Recurrent Neural Network Fundamentals


### Overview

Recurrent Neural Networks (RNNs) are a foundational class of neural network architectures designed to process sequential data by maintaining an internal hidden state that is updated at each time step as a function of the current input and the network's own prior state. This recurrence structure allows RNNs to, in principle, integrate information across an entire sequence rather than treating each time step independently — a property directly relevant to modeling equipment degradation, where the current health state depends on the accumulated history of prior operating conditions and wear, not merely the most recent sensor reading. This reference covers the core mathematical formulation, training procedure, and known limitations of vanilla RNNs, providing the necessary foundation before more advanced gated variants (LSTM, GRU).

### Core Formulation

#### The Recurrence Relation

At each time step $t$, a vanilla RNN computes a new hidden state $h_t$ as a function of the current input $x_t$ and the previous hidden state $h_{t-1}$:

$$h_t = \tanh(W_{xh} x_t + W_{hh} h_{t-1} + b_h)$$



$$y_t = W_{hy} h_t + b_y$$

where $W_{xh}$, $W_{hh}$, and $W_{hy}$ are learned weight matrices (shared across all time steps), $b_h$ and $b_y$ are bias terms, and $y_t$ is the output at time $t$ (which may be produced at every time step, or only at the final time step, depending on the task).

**Key Points**

- **Weight sharing across time**: The same weight matrices $W_{xh}$, $W_{hh}$, $W_{hy}$ are applied at every time step, rather than learning separate parameters for each position in the sequence — this is what allows RNNs to generalize to sequences of varying length and is analogous in spirit to the weight-sharing that gives CNNs their translation invariance, but applied along the temporal dimension.
- **Hidden state as compressed memory**: $h_t$ functions as a fixed-size summary of all information the network has extracted from the sequence up to time $t$ — a compression that is necessarily lossy (a fixed-dimensional vector cannot losslessly encode an arbitrarily long history), which is a fundamental representational constraint underlying several of vanilla RNN's known limitations.
- **Output modes**: RNNs can be configured as sequence-to-sequence (output at every time step, e.g., per-cycle health state estimation), sequence-to-one (single output after processing the full sequence, e.g., final RUL prediction), or one-to-sequence (single input generating a sequence of outputs) depending on the task structure.

### Training via Backpropagation Through Time (BPTT)

RNNs are trained using Backpropagation Through Time, which "unrolls" the recurrent computation across all time steps into an equivalent feedforward computational graph, then applies standard backpropagation across this unrolled graph.

$$\frac{\partial \mathcal{L}}{\partial W_{hh}} = \sum_{t=1}^{T} \frac{\partial \mathcal{L}_t}{\partial h_t} \cdot \frac{\partial h_t}{\partial W_{hh}}$$

Because $h_t$ depends on $h_{t-1}$, which depends on $h_{t-2}$, and so on, the gradient with respect to $W_{hh}$ at any time step involves a product of Jacobians across the entire preceding sequence:

$$\frac{\partial h_t}{\partial h_k} = \prod_{i=k+1}^{t} \frac{\partial h_i}{\partial h_{i-1}}$$

**Key Points**

- **Truncated BPTT**: For very long sequences, full BPTT across the entire sequence is computationally expensive and memory-intensive (requiring storage of every intermediate hidden state for the backward pass); truncated BPTT limits backpropagation to a fixed number of recent time steps, trading exact gradient computation for computational tractability — a practical necessity for long PdM run-to-failure sequences processed with vanilla RNN or LSTM/GRU architectures.
- **Sequential computation bottleneck**: Because each time step's hidden state computation depends on the previous time step's output, BPTT (and RNN forward computation generally) cannot be parallelized across the time dimension in the way convolutional or attention-based architectures can, which is a structural computational disadvantage relative to those alternatives.

### The Vanishing and Exploding Gradient Problem

The repeated multiplication of Jacobians in the BPTT gradient computation is the root cause of vanilla RNN's most significant practical limitation:

$$\frac{\partial h_t}{\partial h_k} = \prod_{i=k+1}^{t} W_{hh}^\top \cdot \text{diag}(\tanh'(\cdot))$$

**Key Points**

- **Vanishing gradients**: If the dominant eigenvalues of $W_{hh}$ (combined with the derivative of the $\tanh$ activation, which is bounded between 0 and 1) are less than 1, repeated multiplication across many time steps causes the gradient to shrink toward zero exponentially with sequence length — in practice, this means the network struggles to learn dependencies spanning more than roughly 10–20 time steps for typical vanilla RNN configurations, far short of the hundreds or thousands of cycles often relevant to degradation trajectories [Inference — the exact practical threshold at which vanishing gradients become prohibitive varies with initialization, sequence characteristics, and specific hyperparameters].
- **Exploding gradients**: Conversely, if the dominant eigenvalues exceed 1, gradients can grow exponentially large across time steps, causing unstable training (very large weight updates, NaN losses) — this failure mode is comparatively easier to address in practice than vanishing gradients (see mitigation below).
- **Practical consequence for PdM**: Since degradation processes often involve dependencies spanning long operating histories (early-life calibration or break-in behavior influencing later degradation trajectory shape), vanilla RNN's practical limit on learnable dependency length is a direct motivation for the gated architectures (LSTM, GRU) and non-recurrent alternatives (TCN, Transformer) covered elsewhere in this material.

### Gradient Clipping

A standard, simple mitigation specifically for exploding gradients: after computing gradients via BPTT, rescale the gradient vector if its norm exceeds a specified threshold, preventing excessively large weight updates without altering gradient direction.

$$g \leftarrow g \cdot \min\left(1, \frac{\text{threshold}}{\|g\|}\right)$$

Gradient clipping addresses exploding gradients effectively and is standard practice in virtually all RNN training pipelines, but does not address the vanishing gradient problem, which requires architectural solutions (gating mechanisms, as covered in Sequence Modeling Fundamentals) rather than a training-procedure-level fix.

### Initialization and Activation Considerations

**Key Points**

- **Weight initialization**: Orthogonal initialization of $W_{hh}$ is a common practice intended to help preserve gradient norm across time steps at the start of training, partially mitigating (though not eliminating) vanishing/exploding gradient tendencies from initialization alone.
- **Activation function choice**: $\tanh$ is the traditional choice for vanilla RNN hidden state updates, bounding hidden state values to $(-1, 1)$ and providing well-behaved (if still ultimately gradient-limiting over long sequences) gradient properties relative to unbounded alternatives like ReLU, which can cause hidden state values to grow unboundedly across time steps in a recurrent setting.

### Vanilla RNN vs. Gated Architectures: Practical Implication

| Aspect | Vanilla RNN | LSTM / GRU |
| --- | --- | --- |
| Effective learnable dependency length | Short (roughly 10–20 steps, approximate) | Substantially longer, though still finite in practice |
| Gradient stability mechanism | None architectural (gradient clipping addresses only exploding case) | Gating mechanisms explicitly designed to preserve gradient flow |
| Parameter count per layer | Lowest | Higher (additional gate parameters) |
| Common current use in PdM | Rarely used directly; primarily foundational/pedagogical | Standard practical choice among recurrent architectures |

### Mermaid: RNN Forward and Backward Pass Structure

```mermaid
flowchart LR
    X1[x_1] --> H1[h_1]
    H0[h_0 initial] --> H1
    X2[x_2] --> H2[h_2]
    H1 --> H2
    X3[x_3] --> H3[h_3]
    H2 --> H3
    H1 --> Y1[y_1]
    H2 --> Y2[y_2]
    H3 --> Y3[y_3]
    Y3 --> L[Loss]
    L -.gradient flows backward through H3, H2, H1.-> H1
```

### Example

```python
import torch
import torch.nn as nn

class VanillaRNNDegradation(nn.Module):
    """Vanilla RNN for degradation state / RUL estimation, illustrating core mechanics."""
    def __init__(self, n_sensors, hidden_size=32):
        super().__init__()
        self.rnn = nn.RNN(
            input_size=n_sensors,
            hidden_size=hidden_size,
            nonlinearity="tanh",
            batch_first=True,
        )
        self.fc = nn.Linear(hidden_size, 1)

    def forward(self, x):
        # x shape: (batch, sequence_length, n_sensors)
        rnn_out, h_n = self.rnn(x)
        rul_pred = self.fc(h_n[-1])
        return rul_pred.squeeze(-1)

model = VanillaRNNDegradation(n_sensors=21, hidden_size=32)
sample_input = torch.randn(16, 100, 21)  # batch=16, 100 cycles, 21 sensors

# Illustrating gradient clipping as standard practice during training
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
output = model(sample_input)
target = torch.randn(16)
loss = nn.functional.mse_loss(output, target)
loss.backward()

torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=1.0)  # mitigate exploding gradients
optimizer.step()

print(f"Output shape: {output.shape}")
```

### Common Pitfalls

- Applying vanilla RNN architectures to long degradation sequences without recognizing their practical limitation on learnable dependency length, expecting the model to capture long-range dependencies that the vanishing gradient problem structurally prevents it from learning effectively.
- Omitting gradient clipping during training, particularly with vanilla RNN or on data with occasional extreme values, risking unstable training (loss spikes, NaN values) from unmitigated exploding gradients.
- Assuming gradient clipping resolves all RNN training instability — it specifically addresses exploding gradients and does nothing to help the vanishing gradient problem, which requires architectural remedies (gating) rather than training-procedure adjustments.
- Using full (non-truncated) BPTT on very long sequences without considering the associated memory cost of storing every intermediate hidden state, which can become a practical bottleneck for long PdM run-to-failure trajectories.
- Defaulting to vanilla RNN for new PdM sequence modeling work without strong justification — given the well-established limitations relative to LSTM/GRU (comparable implementation complexity, generally superior practical performance on longer sequences), vanilla RNN is primarily of foundational/pedagogical relevance rather than a typical production choice in current practice.

**Related Topics**

- Sequence Modeling Fundamentals
- Temporal Convolutional Networks
- Hybrid CNN RNN Architectures
- Handling Variable Length Sequences
- Architecture Selection for Sensor Data