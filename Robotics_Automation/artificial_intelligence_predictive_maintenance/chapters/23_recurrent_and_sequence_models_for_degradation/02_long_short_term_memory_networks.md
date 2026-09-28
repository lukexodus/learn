## Long Short Term Memory Networks

### Overview

Long Short-Term Memory (LSTM) networks are a gated recurrent architecture specifically designed to address the vanishing gradient problem that limits vanilla RNNs to learning only short-range temporal dependencies. By introducing a dedicated cell state alongside the hidden state, and regulating information flow through three learned gates, LSTMs enable stable gradient propagation across substantially longer sequences — a capability directly relevant to predictive maintenance, where degradation trajectories can span hundreds or thousands of operating cycles, and diagnostically relevant information may occur far earlier in a sequence than the current prediction point.

### Motivation: Solving the Vanishing Gradient Problem

As established under Recurrent Neural Network Fundamentals, vanilla RNN gradients shrink exponentially with sequence length due to repeated multiplication through the recurrence relation, which is what limits vanilla RNN's practically learnable dependency length to a modest number of time steps. LSTM's core architectural innovation is the **cell state**, a separate pathway that information can flow through with only *additive* (rather than repeated multiplicative) interactions, specifically designed to allow gradients to flow backward across many time steps without vanishing.

### Core Architecture: Gates and Cell State

An LSTM cell maintains two state vectors at each time step: the hidden state $h_t$ (as in vanilla RNN) and a separate cell state $c_t$, which acts as the primary long-term memory pathway. Three gates — forget, input, and output — regulate how information enters, persists in, and exits the cell state.

#### Forget Gate

Determines what proportion of the previous cell state $c_{t-1}$ to retain versus discard, based on the current input and previous hidden state:

$$f_t = \sigma(W_f [h_{t-1}, x_t] + b_f)$$

$f_t \in (0, 1)^n$ (via the sigmoid activation $\sigma$) acts as an element-wise gate — values near 1 retain the corresponding cell state component, values near 0 discard it. In a PdM context, the forget gate can learn to retain degradation-relevant accumulated state while discarding transient noise or irrelevant short-term fluctuations.

#### Input Gate and Candidate Cell State

Determines what new information from the current time step to add to the cell state:

$$i_t = \sigma(W_i [h_{t-1}, x_t] + b_i)$$



$$\tilde{c}_t = \tanh(W_c [h_{t-1}, x_t] + b_c)$$

$\tilde{c}_t$ is a candidate update (bounded via $\tanh$ to $(-1, 1)$), and $i_t$ gates how much of this candidate is actually incorporated into the cell state.

#### Cell State Update

Combines the forget gate's retention of prior state with the input gate's addition of new information:

$$c_t = f_t \odot c_{t-1} + i_t \odot \tilde{c}_t$$

**Key Points**

- This update is **additive** with respect to $c_{t-1}$ (modulated by the forget gate's element-wise multiplication, not the deep chain of matrix multiplications that causes vanilla RNN's vanishing gradient problem) — when $f_t \approx 1$, gradients can flow backward through the cell state across many time steps with minimal attenuation, which is the specific mechanism by which LSTM mitigates vanishing gradients.
- The forget gate provides a *learned*, input-dependent mechanism for retaining or discarding information, in contrast to vanilla RNN's fixed, non-adaptive gradient decay — this adaptivity is central to LSTM's practical advantage.

#### Output Gate and Hidden State

Determines what portion of the (updated) cell state is exposed as the hidden state output at the current time step:

$$o_t = \sigma(W_o [h_{t-1}, x_t] + b_o)$$



$$h_t = o_t \odot \tanh(c_t)$$

The hidden state $h_t$ is what feeds into subsequent layers (e.g., a final prediction head, or the next LSTM layer in a stacked configuration) and into the next time step's gate computations — distinct from the cell state $c_t$, which serves primarily as the internal long-term memory pathway.

### Full LSTM Cell Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" font-family="Arial, sans-serif">

<text x="430" y="22" font-size="15" font-weight="bold" text-anchor="middle">LSTM Cell Internal Structure (svg_diagram)</text>

<rect x="40" y="60" width="780" height="220" rx="10" fill="none" stroke="#334155" stroke-width="1.5" stroke-dasharray="4,3" />

<text x="60" y="80" font-size="10" fill="#334155">LSTM Cell (time step t)</text>

<line x1="20" y1="100" x2="820" y2="100" stroke="#991b1b" stroke-width="2" />

<text x="10" y="95" font-size="10" fill="#991b1b">c(t-1)</text>

<text x="825" y="95" font-size="10" fill="#991b1b">c(t)</text>

<circle cx="200" cy="100" r="14" fill="#fee2e2" stroke="#991b1b" />

<text x="200" y="105" font-size="12" text-anchor="middle">×</text>

<text x="200" y="130" font-size="9" text-anchor="middle">forget gate</text>

<circle cx="450" cy="100" r="14" fill="#dcfce7" stroke="#166534" />

<text x="450" y="105" font-size="12" text-anchor="middle">+</text>

<rect x="150" y="160" width="90" height="35" rx="5" fill="#fef3c7" stroke="#92400e" />

<text x="195" y="182" font-size="10" text-anchor="middle">f_t = σ(...)</text>

<line x1="195" y1="160" x2="200" y2="114" stroke="#92400e" stroke-width="1.2" />

<rect x="330" y="160" width="90" height="35" rx="5" fill="#fef3c7" stroke="#92400e" />

<text x="375" y="182" font-size="10" text-anchor="middle">i_t = σ(...)</text>

<rect x="420" y="200" width="90" height="35" rx="5" fill="#dbeafe" stroke="#1e3a8a" />

<text x="465" y="222" font-size="10" text-anchor="middle">c̃_t = tanh(...)</text>

<circle cx="410" cy="150" r="14" fill="#fee2e2" stroke="#991b1b" />

<text x="410" y="155" font-size="12" text-anchor="middle">×</text>

<line x1="375" y1="160" x2="405" y2="158" stroke="#92400e" stroke-width="1.2" />

<line x1="465" y1="200" x2="415" y2="160" stroke="#1e3a8a" stroke-width="1.2" />

<line x1="410" y1="136" x2="440" y2="108" stroke="#991b1b" stroke-width="1.2" />

<rect x="580" y="160" width="90" height="35" rx="5" fill="#fef3c7" stroke="#92400e" />

<text x="625" y="182" font-size="10" text-anchor="middle">o_t = σ(...)</text>

<circle cx="600" cy="100" r="14" fill="#dbeafe" stroke="#1e3a8a" />

<text x="600" y="105" font-size="10" text-anchor="middle">tanh</text>

<line x1="465" y1="100" x2="586" y2="100" stroke="#991b1b" stroke-width="2" />

<circle cx="680" cy="130" r="14" fill="#fee2e2" stroke="#991b1b" />

<text x="680" y="135" font-size="12" text-anchor="middle">×</text>

<line x1="614" y1="105" x2="670" y2="122" stroke="#1e3a8a" stroke-width="1.2" />

<line x1="625" y1="160" x2="675" y2="142" stroke="#92400e" stroke-width="1.2" />

<line x1="680" y1="144" x2="680" y2="270" stroke="#166534" stroke-width="2" />

<text x="690" y="285" font-size="10" fill="#166534">h(t)</text>

<text x="30" y="300" font-size="10">x_t, h(t-1) feed into all gate computations (omitted for clarity)</text>

</svg>

### LSTM Variants

#### Peephole Connections

Allow the gate computations to directly observe the cell state $c_{t-1}$ (or $c_t$), not just the hidden state $h_{t-1}$, providing gates with more direct access to the current memory content when deciding how to update it — a less commonly used refinement relative to the standard LSTM formulation, with mixed evidence on its practical benefit across different tasks [Inference — peephole connection benefit is task-dependent and not a universal improvement over standard LSTM].

#### Bidirectional LSTM

Processes the sequence in both forward and backward temporal directions using two separate LSTM layers, concatenating their hidden states — provides access to full-sequence context (both past and future relative to any given time step) but is only applicable to offline/retrospective analysis, since real-time deployment cannot access future time steps, a constraint discussed further under Sequence Modeling Fundamentals.

#### Stacked (Multi-Layer) LSTM

Stacks multiple LSTM layers, with each layer's hidden state sequence feeding as input to the next layer — allows the network to learn hierarchical temporal representations (lower layers capturing shorter-timescale patterns, higher layers integrating over longer spans), at the cost of increased parameter count and training complexity relative to a single-layer LSTM.

### LSTM vs. Vanilla RNN: Practical Comparison

| Aspect | Vanilla RNN | LSTM |
| --- | --- | --- |
| Effective learnable dependency length | Short (roughly 10–20 steps) | Substantially longer |
| Gradient flow mechanism | Repeated matrix multiplication (vanishing-prone) | Additive cell state pathway (gated, more stable) |
| Parameters per layer | $O(n_h(n_x + n_h))$ | Approximately 4× vanilla RNN (four sets of gate weights) |
| Training/inference compute per step | Lower | Higher (more gate computations) |
| Standard practical use in PdM | Rare, mainly pedagogical | Common, established baseline architecture |

### Application in Predictive Maintenance

- **RUL regression on multivariate sensor sequences**: LSTM has been a long-standing standard deep learning baseline on benchmark datasets such as C-MAPSS, given its natural fit for variable-length, temporally-ordered, multivariate sensor input.
- **Degradation state tracking**: LSTM's cell state can function as a learned, continuously updated representation of accumulated degradation state, updated incrementally as new sensor readings arrive — conceptually analogous to (but distinct in mechanism from) an explicit hand-engineered health indicator.
- **Fault sequence classification**: For fault types that manifest as evolving patterns over time (progressive degradation rather than instantaneous events), LSTM's capacity to integrate sequential evidence supports classification decisions informed by trajectory shape, not just a single time step's snapshot.

### Example

```python
import torch
import torch.nn as nn

class LSTMRulEstimator(nn.Module):
    def __init__(self, n_sensors, hidden_size=64, num_layers=2, dropout=0.2, bidirectional=False):
        super().__init__()
        self.lstm = nn.LSTM(
            input_size=n_sensors,
            hidden_size=hidden_size,
            num_layers=num_layers,
            batch_first=True,
            dropout=dropout if num_layers > 1 else 0.0,
            bidirectional=bidirectional,
        )
        fc_input_size = hidden_size * (2 if bidirectional else 1)
        self.fc = nn.Sequential(
            nn.Linear(fc_input_size, 32),
            nn.ReLU(),
            nn.Dropout(dropout),
            nn.Linear(32, 1),
        )

    def forward(self, x):
        # x shape: (batch, sequence_length, n_sensors)
        lstm_out, (h_n, c_n) = self.lstm(x)

        if self.lstm.bidirectional:
            # Concatenate final forward and backward hidden states
            final_hidden = torch.cat([h_n[-2], h_n[-1]], dim=1)
        else:
            final_hidden = h_n[-1]

        return self.fc(final_hidden).squeeze(-1)

# Unidirectional for real-time deployment compatibility
model = LSTMRulEstimator(n_sensors=21, hidden_size=64, num_layers=2, bidirectional=False)
sample_input = torch.randn(32, 100, 21)  # batch=32, 100 cycles, 21 sensors
rul_output = model(sample_input)
print(f"Output shape: {rul_output.shape}")
```

### Mermaid: LSTM Training Considerations Flow

```mermaid
flowchart TD
    A[Sequential PdM data requiring long-range dependency modeling] --> B{Real-time deployment required?}
    B -->|Yes| C[Unidirectional LSTM only]
    B -->|No, offline analysis| D[Bidirectional LSTM viable]
    C --> E{Sequence length}
    D --> E
    E -->|Very long, high-frequency raw signal| F[Consider CNN front-end before LSTM, or TCN alternative]
    E -->|Moderate length| G[Standard LSTM stack]
    G --> H{Single-layer sufficient?}
    H -->|Underfitting observed| I[Add stacked layers, apply dropout between layers]
    H -->|Adequate| J[Proceed to hyperparameter tuning]
```

### Common Pitfalls

- Using bidirectional LSTM for a task ultimately intended for real-time deployment, discovering the causality mismatch only after offline validation has already been completed — this constraint should be established before architecture selection, not after.
- Applying dropout directly within a single-layer LSTM's recurrent connections without using framework-appropriate recurrent dropout mechanisms, which can introduce noise into the gate computations in ways that behave differently from standard feedforward dropout and may destabilize training if misapplied.
- Assuming LSTM's gating mechanism fully eliminates vanishing gradients for arbitrarily long sequences — LSTM substantially mitigates but does not entirely eliminate the practical limit on learnable dependency length; extremely long sequences may still benefit from TCN or attention-based alternatives with more favorable long-range gradient properties.
- Confusing the cell state $c_t$ and hidden state $h_t$ roles — only $h_t$ is directly exposed to subsequent layers and used in output computation; the cell state is the internal long-term memory pathway and is not, by default, used directly as the representation fed forward to prediction heads.
- Over-parameterizing with excessive stacked layers or hidden size relative to the available PdM training data volume, risking overfitting given that labeled failure data is typically far more limited than the general sequence-modeling datasets LSTM architectures were originally validated on.

**Related Topics**

- Recurrent Neural Network Fundamentals
- Sequence Modeling Fundamentals
- Gated Recurrent Units
- Hybrid CNN RNN Architectures
- Handling Variable Length Sequences