## Recurrent Networks, LSTM, and GRU


### Overview

A **Recurrent Neural Network (RNN)** is a neural network that processes sequences by maintaining a hidden state carried from one time step to the next, so that each output depends on the current input and a learned summary of the past. **Long Short-Term Memory (LSTM)** and **Gated Recurrent Unit (GRU)** are gated RNN variants that control what is remembered, forgotten, and exposed, which makes them far better than plain RNNs at learning long-range temporal dependencies.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0** (sensor-rich, networked manufacturing where physical processes are monitored and controlled by computation), recurrent models are used for:

- **Predictive maintenance**: remaining useful life (RUL) estimation from multivariate run-to-failure sensor streams.
- **Anomaly and fault detection**: sequence autoencoders and forecasting-residual detectors on vibration, current, temperature, and pressure signals.
- **Soft sensing**: inferring hard-to-measure quality variables (for example, concentration or viscosity) from easily measured process variables.
- **Forecasting**: energy load, machine throughput, and demand prediction.
- **Process state recognition**: classifying machine states, operator activities, or batch phases from time-series windows.
- **Dynamic system modeling**: learning surrogate models of plant dynamics for digital twins and model-predictive control.

**Key Points**

- Recurrence gives a model **memory** and **variable-length input handling**, with parameters shared across all time steps.
- Plain RNNs suffer from **vanishing and exploding gradients**. LSTM and GRU mitigate the vanishing problem through additive, gated state updates.
- Temporal Convolutional Networks (TCNs) and Transformers are strong alternatives. Recurrent models remain attractive for streaming inference with constant per-step cost and small memory footprint on edge hardware.

### Model Family Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="100%" role="img">
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Unrolled Recurrent Network (svg_diagram)</text>
<rect x="60" y="110" width="120" height="60" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="120" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cell (t-1)</text>
<rect x="270" y="110" width="120" height="60" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="330" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cell (t)</text>
<rect x="480" y="110" width="120" height="60" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="540" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cell (t+1)</text>
<line x1="180" y1="140" x2="268" y2="140" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<line x1="390" y1="140" x2="478" y2="140" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<line x1="600" y1="140" x2="688" y2="140" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<text x="224" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">h, c</text>
<text x="434" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">h, c</text>
<text x="644" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">h, c</text>
<rect x="60" y="210" width="120" height="30" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="120" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">x(t-1)</text>
<rect x="270" y="210" width="120" height="30" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="330" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">x(t)</text>
<rect x="480" y="210" width="120" height="30" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="540" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">x(t+1)</text>
<line x1="120" y1="210" x2="120" y2="172" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<line x1="330" y1="210" x2="330" y2="172" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<line x1="540" y1="210" x2="540" y2="172" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<rect x="60" y="45" width="120" height="30" rx="6" fill="#e6f4ea" stroke="#3b8a55" />
<text x="120" y="65" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">y(t-1)</text>
<rect x="270" y="45" width="120" height="30" rx="6" fill="#e6f4ea" stroke="#3b8a55" />
<text x="330" y="65" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">y(t)</text>
<rect x="480" y="45" width="120" height="30" rx="6" fill="#e6f4ea" stroke="#3b8a55" />
<text x="540" y="65" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">y(t+1)</text>
<line x1="120" y1="108" x2="120" y2="77" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<line x1="330" y1="108" x2="330" y2="77" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<line x1="540" y1="108" x2="540" y2="77" stroke="#555555" stroke-width="2" marker-end="url(#rarr)" />
<text x="780" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#333333">same weights at every step</text>
</svg>

### Vanilla Recurrent Neural Networks

#### Recurrence Equations

For input $x_t \in \mathbb{R}^{d}$ and hidden state $h_t \in \mathbb{R}^{n}$ (an Elman RNN):

$$h_t = \phi\left(W_{xh}\, x_t + W_{hh}\, h_{t-1} + b_h\right), \qquad y_t = W_{hy}\, h_t + b_y$$

where $\phi$ is typically $\tanh$. The same parameters $W_{xh}, W_{hh}, W_{hy}$ are reused at every step. The initial state $h_0$ is usually zero or learned.

#### Sequence Task Patterns

| Pattern | Input → Output | Industrial example |
| --- | --- | --- |
| Many-to-one | Sequence → single label/value | Window of sensors → fault class or RUL |
| Many-to-many (aligned) | Sequence → sequence of equal length | Per-timestep machine state labeling |
| One-to-many | Vector → sequence | Generating a forecast trajectory from a context vector |
| Encoder-decoder (seq2seq) | Sequence → different-length sequence | Multi-step-ahead forecasting |

#### Backpropagation Through Time

**Backpropagation Through Time (BPTT)** unrolls the network over $T$ steps and applies the chain rule across the unrolled graph. The gradient of the loss at step $T$ with respect to an earlier state $h_k$ contains a product of Jacobians:

$$\frac{\partial h_T}{\partial h_k} = \prod_{t=k+1}^{T} \frac{\partial h_t}{\partial h_{t-1}} = \prod_{t=k+1}^{T} \operatorname{diag}\!\left(\phi'(a_t)\right) W_{hh}$$

Let $\gamma$ bound $\lVert \operatorname{diag}(\phi'(a_t)) \rVert$. If the largest singular value $\sigma_{max}$ of $W_{hh}$ satisfies $\gamma\,\sigma_{max} < 1$, the product shrinks exponentially with $T-k$ (**vanishing gradients**), so long-range dependencies are not learned. If the relevant growth factor exceeds 1, it can grow exponentially (**exploding gradients**). Exploding gradients are commonly handled by **gradient clipping**:

$$g \leftarrow g \cdot \min\!\left(1, \frac{\tau}{\lVert g \rVert}\right)$$

**Truncated BPTT** limits backpropagation to a window of $k$ steps. The hidden state is still carried forward across windows, but gradients are not propagated beyond the truncation boundary. This bounds memory use and enables training on very long streams.

**Key Points**

- Vanishing gradients are a structural property of repeated multiplication, not a bug in a particular library.
- Clipping addresses explosion but not vanishing. Gated architectures address vanishing.

### Long Short-Term Memory

#### Cell Structure

The LSTM adds a **cell state** $c_t$ that acts as a conveyor belt of information, modified only through gated, mostly additive interactions. Three gates, each a sigmoid layer producing values in $(0,1)$, regulate flow:

$$\begin{aligned}
f_t &= \sigma\left(W_f x_t + U_f h_{t-1} + b_f\right) && \text{(forget gate)}\\
i_t &= \sigma\left(W_i x_t + U_i h_{t-1} + b_i\right) && \text{(input gate)}\\
\tilde{c}_t &= \tanh\left(W_c x_t + U_c h_{t-1} + b_c\right) && \text{(candidate state)}\\
c_t &= f_t \odot c_{t-1} + i_t \odot \tilde{c}_t && \text{(cell update)}\\
o_t &= \sigma\left(W_o x_t + U_o h_{t-1} + b_o\right) && \text{(output gate)}\\
h_t &= o_t \odot \tanh(c_t) && \text{(hidden state)}
\end{aligned}$$

where $\odot$ is element-wise multiplication and $\sigma$ is the logistic sigmoid.

```mermaid
flowchart LR
    X["x(t)"] --> CAT["Concat [h(t-1), x(t)]"]
    HP["h(t-1)"] --> CAT
    CAT --> F["Forget gate f(t)"]
    CAT --> I["Input gate i(t)"]
    CAT --> G["Candidate c~(t)"]
    CAT --> O["Output gate o(t)"]
    CP["c(t-1)"] --> MUL1(("x"))
    F --> MUL1
    I --> MUL2(("x"))
    G --> MUL2
    MUL1 --> ADD(("+"))
    MUL2 --> ADD
    ADD --> C["c(t)"]
    C --> TH["tanh"]
    TH --> MUL3(("x"))
    O --> MUL3
    MUL3 --> H["h(t)"]
```

#### Why LSTMs Mitigate Vanishing Gradients

Along the cell-state path, the direct Jacobian is

$$\frac{\partial c_t}{\partial c_{t-1}} = \operatorname{diag}(f_t) + \text{(terms through gates)}$$

When the forget gate is near 1, the gradient along this path passes through with little attenuation, giving a near-identity route over many time steps (often called the constant error carousel). The network learns when to keep or discard memory rather than being forced to overwrite it at every step. This mitigates, but does not eliminate, vanishing gradients, and very long dependencies (hundreds to thousands of steps) can remain difficult.

#### Parameter Count

For input size $d$ and hidden size $n$, one LSTM layer has four weight blocks:

$$\text{Params} = 4\,\big(n(d + n) + n\big)$$

In PyTorch, `nn.LSTM` keeps two bias vectors per gate block, so the actual count is $4\,\big(n(d + n) + 2n\big)$.

#### Variants

| Variant | Modification | Note |
| --- | --- | --- |
| Peephole LSTM | Gates also see $c_{t-1}$ (or $c_t$) | Can help precise timing tasks; not in standard PyTorch `nn.LSTM` |
| Projected LSTM (LSTMP) | Projects $h_t$ to a smaller dimension | Reduces recurrent parameters; `proj_size` in PyTorch |
| Bidirectional LSTM | Two passes, forward and backward | Offline analysis only (needs future context) |
| Stacked / deep LSTM | Multiple layers, each feeding the next | Dropout between layers is common |
| ConvLSTM | Convolutions replace matrix products | Spatiotemporal data such as thermal-image sequences |

#### Forget-Gate Bias Initialization

Initializing the forget-gate bias to a positive value (commonly 1) makes $f_t \approx \sigma(1) \approx 0.73$ at the start, encouraging memory retention early in training. This is a widely used practice, and its benefit varies by task.

### Gated Recurrent Unit

#### Cell Structure

The GRU merges the cell and hidden states and uses two gates (update and reset), giving fewer parameters than an LSTM:

$$\begin{aligned}
z_t &= \sigma\left(W_z x_t + U_z h_{t-1} + b_z\right) && \text{(update gate)}\\
r_t &= \sigma\left(W_r x_t + U_r h_{t-1} + b_r\right) && \text{(reset gate)}\\
\tilde{h}_t &= \tanh\left(W_h x_t + U_h \left(r_t \odot h_{t-1}\right) + b_h\right) && \text{(candidate)}\\
h_t &= (1 - z_t) \odot h_{t-1} + z_t \odot \tilde{h}_t && \text{(interpolated update)}
\end{aligned}$$

The role of $z_t$ is reversed in some references (for example, $h_t = z_t \odot h_{t-1} + (1-z_t)\odot\tilde{h}_t$). The two conventions are equivalent up to relabeling the gate, and the form above matches PyTorch's implementation.

```mermaid
flowchart LR
    X["x(t)"] --> RG["Reset gate r(t)"]
    HP["h(t-1)"] --> RG
    X --> ZG["Update gate z(t)"]
    HP --> ZG
    RG --> RM(("x"))
    HP --> RM
    RM --> CAND["Candidate h~(t) = tanh(...)"]
    X --> CAND
    ZG --> MIX(("interpolate"))
    HP --> MIX
    CAND --> MIX
    MIX --> H["h(t)"]
```

#### Parameter Count

$$\text{Params} = 3\,\big(n(d + n) + n\big)$$

(PyTorch's `nn.GRU` also uses two bias vectors per block: $3\,\big(n(d + n) + 2n\big)$.) For equal hidden size, a GRU has roughly 75% of an LSTM's parameters.

#### LSTM vs. GRU

| Aspect | LSTM | GRU |
| --- | --- | --- |
| Gates | 3 (forget, input, output) | 2 (update, reset) |
| State | $h_t$ and $c_t$ | $h_t$ only |
| Parameters (same $n$) | $\approx 4n(d+n)$ | $\approx 3n(d+n)$ |
| Per-step compute | Higher | Lower |
| Accuracy | Task-dependent; no consistent winner across benchmarks | Task-dependent |
| Edge deployment | Larger state to store (two vectors) | Smaller state, slightly cheaper |

**Key Points**

- Empirical comparisons on many tasks show small or inconsistent differences between LSTM and GRU. Treat the choice as a hyperparameter and validate both on your data.
- GRU is a reasonable first choice when parameters, latency, or training data are limited. LSTM is a reasonable first choice when very precise control of long memory matters [Inference].

### Architectural Extensions

#### Stacked and Bidirectional Networks

A stacked recurrent network feeds the hidden-state sequence of layer $\ell$ as input to layer $\ell+1$. A **bidirectional** network concatenates forward and backward hidden states:

$$h_t = \left[\overrightarrow{h}_t ;\; \overleftarrow{h}_t\right]$$

Bidirectional models require access to the full sequence (or window), so they suit offline diagnosis and batch analytics, not strictly causal real-time prediction. For streaming inference, use unidirectional models, or apply a bidirectional model over a fixed lookback window at the cost of window-length latency.

#### Sequence-to-Sequence with Attention

An encoder RNN compresses the input sequence into a context, and a decoder RNN generates the output sequence. **Attention** lets the decoder weight encoder states at each output step:

$$\alpha_{t,s} = \frac{\exp\left(\operatorname{score}(q_t, h_s)\right)}{\sum_{s'} \exp\left(\operatorname{score}(q_t, h_{s'})\right)}, \qquad \text{context}_t = \sum_s \alpha_{t,s}\, h_s$$

This removes the fixed-size bottleneck and gives a degree of interpretability, since attention weights indicate which time steps influenced the prediction. Attention weights should be treated as a hint, not definitive causal evidence.

#### Recurrent Autoencoders

An encoder LSTM compresses a window into a latent vector. A decoder LSTM reconstructs the window. High reconstruction error on new data indicates a deviation from the training (normal) behavior. This is a common unsupervised approach for machine anomaly detection when failure examples are scarce.

#### Related Recurrent Designs

- **Echo State Networks / Reservoir Computing**: fixed random recurrent weights with a trained linear readout; very cheap training, useful for some nonlinear system identification tasks.
- **Quasi-recurrent and linear-recurrent models**: modern designs (including state-space models) that restructure recurrence for parallel training while keeping a recurrent form for inference. Their relative performance versus LSTM/GRU on industrial data is task-dependent [Unverified].

### Data Preparation for Industrial Sequences

#### Windowing

Convert continuous multivariate signals into supervised samples using a sliding window of length $L$ and stride $s$:

$$X^{(k)} = \left[x_{ks},\, x_{ks+1},\, \dots,\, x_{ks+L-1}\right], \qquad y^{(k)} = \text{target at } ks + L - 1 + H$$

where $H$ is the forecast horizon (0 for classification of the current window).

#### Practical Rules

- **Normalize per sensor** using statistics from the training set only (z-score or min-max). Save the scaler with the model.
- **Resample to a common rate** when sensors sample at different frequencies, and handle missing values explicitly (forward fill with a missingness mask is common; imputation choices affect results).
- **Operating-condition features**: include load, speed, or setpoints as inputs, since the same sensor value can mean different things under different regimes.
- **Variable-length sequences**: pad to the batch maximum and use packing or masking so that padding does not contribute to the state or loss.
- **Split chronologically and by asset**: for forecasting, train on earlier periods and test on later ones. For fault or RUL models, split by machine or run, never by randomly shuffling overlapping windows.

**Key Points**

- Random splitting of overlapping windows places near-duplicate samples in both train and test sets, which inflates accuracy. This is a leading cause of overly optimistic reported results in condition-monitoring work.
- Fit scalers and feature selection only on training data to avoid leakage of test-set statistics.

### Example: LSTM for Remaining Useful Life Regression

**Example**

This pipeline builds sliding windows over run-to-failure engine sensor data, splits by engine unit, and trains an LSTM regressor with a capped RUL target (a common practice that reflects the idea that early-life degradation is not observable).

```python
import numpy as np
import torch
import torch.nn as nn
from torch.utils.data import Dataset, DataLoader


class RULWindows(Dataset):
    """df_by_unit: dict {unit_id: np.ndarray of shape (T_unit, n_sensors)} (already scaled)."""

    def __init__(self, df_by_unit, units, window=30, rul_cap=125):
        self.X, self.y = [], []
        for u in units:
            data = df_by_unit[u]
            T = len(data)
            for end in range(window, T + 1):
                self.X.append(data[end - window:end])
                rul = T - end                           # cycles remaining at the window end
                self.y.append(min(rul, rul_cap))
        self.X = torch.tensor(np.stack(self.X), dtype=torch.float32)   # (N, window, n_sensors)
        self.y = torch.tensor(self.y, dtype=torch.float32)

    def __len__(self):
        return len(self.y)

    def __getitem__(self, i):
        return self.X[i], self.y[i]


class LSTMRegressor(nn.Module):
    def __init__(self, n_features, hidden=64, layers=2, dropout=0.2):
        super().__init__()
        self.lstm = nn.LSTM(
            n_features, hidden, num_layers=layers,
            batch_first=True, dropout=dropout if layers > 1 else 0.0,
        )
        self.head = nn.Sequential(nn.Linear(hidden, 32), nn.ReLU(), nn.Linear(32, 1))

    def forward(self, x):                  # x: (B, T, F)
        out, (h_n, c_n) = self.lstm(x)
        return self.head(out[:, -1]).squeeze(-1)     # use the last time step


def train_rul(df_by_unit, train_units, val_units, n_features, epochs=30, lr=1e-3, device=None):
    device = device or torch.device("cuda" if torch.cuda.is_available() else "cpu")
    tr = DataLoader(RULWindows(df_by_unit, train_units), batch_size=256, shuffle=True)
    va = DataLoader(RULWindows(df_by_unit, val_units), batch_size=512)
    model = LSTMRegressor(n_features).to(device)
    opt = torch.optim.AdamW(model.parameters(), lr=lr, weight_decay=1e-4)
    loss_fn = nn.HuberLoss(delta=10.0)

    for epoch in range(epochs):
        model.train()
        for x, y in tr:
            x, y = x.to(device), y.to(device)
            opt.zero_grad(set_to_none=True)
            loss = loss_fn(model(x), y)
            loss.backward()
            nn.utils.clip_grad_norm_(model.parameters(), max_norm=1.0)
            opt.step()

        model.eval()
        se, n = 0.0, 0
        with torch.no_grad():
            for x, y in va:
                x, y = x.to(device), y.to(device)
                se += ((model(x) - y) ** 2).sum().item()
                n += y.numel()
        print(f"epoch={epoch + 1} val_rmse={(se / n) ** 0.5:.3f}")
    return model
```

**Output**

Illustrative shape trace for a batch of $B=256$ windows, $T=30$ steps, $F=14$ sensors, hidden size 64:

```plaintext
input                       (256, 30, 14)
LSTM output sequence        (256, 30, 64)
last time step              (256, 64)
Linear -> ReLU -> Linear    (256, 1)  -> squeeze -> (256,)
```

**Key Points**

- Capping the RUL target (for example, at 125 cycles on turbofan benchmarks) is a modeling choice that changes what is being predicted. Report the cap alongside results.
- RUL scoring functions often penalize late predictions more than early ones, since over-estimating remaining life is the more costly error in maintenance. Align the loss or threshold with that asymmetry when it matches your plant's costs.

### Example: GRU Sequence Autoencoder for Anomaly Detection

**Example**

Train only on windows of normal operation. At inference, flag windows whose reconstruction error exceeds a threshold calibrated on held-out normal data.

```python
import torch
import torch.nn as nn


class GRUAutoencoder(nn.Module):
    def __init__(self, n_features, hidden=32, latent=16):
        super().__init__()
        self.encoder = nn.GRU(n_features, hidden, batch_first=True)
        self.to_latent = nn.Linear(hidden, latent)
        self.from_latent = nn.Linear(latent, hidden)
        self.decoder = nn.GRU(hidden, hidden, batch_first=True)
        self.out = nn.Linear(hidden, n_features)

    def forward(self, x):                                  # x: (B, T, F)
        _, h = self.encoder(x)                             # h: (1, B, hidden)
        z = self.to_latent(h[-1])                          # (B, latent)
        dec_in = self.from_latent(z).unsqueeze(1).repeat(1, x.size(1), 1)   # (B, T, hidden)
        dec_out, _ = self.decoder(dec_in)
        return self.out(dec_out)                           # (B, T, F)


@torch.no_grad()
def window_scores(model, loader, device):
    model.eval()
    scores = []
    for (x,) in loader:
        x = x.to(device)
        err = ((model(x) - x) ** 2).mean(dim=(1, 2))      # one score per window
        scores.append(err.cpu())
    return torch.cat(scores)

# Threshold from held-out NORMAL windows, for example a high percentile:
# thr = torch.quantile(window_scores(model, normal_val_loader, device), 0.99)
# alarm = window_scores(model, new_loader, device) > thr
```

**Key Points**

- Threshold choice trades false alarms against missed detections. Calibrate it on data that represents normal variability across operating conditions, shifts, and ambient temperatures.
- To reduce nuisance alarms, require several consecutive windows above the threshold (debouncing) before raising an alert.

### Example: Streaming Inference with Stateful Recurrence

**Example**

Recurrent models can process one sample at a time by carrying the hidden state, giving constant per-step cost, which is useful for real-time CPS loops.

```python
import torch
import torch.nn as nn


class StreamingGRU(nn.Module):
    def __init__(self, n_features, hidden=32, out_dim=1):
        super().__init__()
        self.gru = nn.GRU(n_features, hidden, batch_first=True)
        self.head = nn.Linear(hidden, out_dim)

    def forward(self, x, h=None):          # x: (B, T, F); h: (1, B, hidden) or None
        y, h = self.gru(x, h)
        return self.head(y), h


model = StreamingGRU(n_features=8).eval()
h = None                                   # reset when a machine restarts or a new batch begins
with torch.inference_mode():
    for sample in sensor_stream():         # yields tensors of shape (8,)
        x = sample.view(1, 1, -1)          # (B=1, T=1, F)
        pred, h = model(x, h)              # hidden state carried across calls
        publish(pred.item())
```

Define explicit policies for **state resets** (machine restart, sensor dropout, product changeover) and **state staleness** (a state carried for days can drift away from the training distribution of initial conditions). Training on long, contiguous sequences with carried state (truncated BPTT) better matches this deployment mode than training only on short independent windows [Inference].

### Training Practice

#### Optimization Defaults

| Hyperparameter | Typical starting point | Notes (behavior varies by task and dataset) |
| --- | --- | --- |
| Optimizer | Adam / AdamW | Robust default for recurrent models |
| Learning rate | $10^{-3}$ to $10^{-4}$ | Use plateau or cosine schedules |
| Gradient clipping | Norm 0.5 to 5 | Strongly recommended for all RNNs |
| Hidden size | 32 to 256 | Larger is not always better on small datasets |
| Layers | 1 to 3 | Deeper stacks gain little on many sensor tasks [Inference] |
| Dropout | 0.1 to 0.5 between layers | Apply to non-recurrent connections; variational (shared-mask) dropout for recurrent connections |
| Window length | Match the physical timescale | Must cover the degradation or fault dynamics |
| Batch size | 32 to 512 | Smaller batches add gradient noise |

#### Stabilization Techniques

- **Orthogonal initialization** of recurrent weight matrices keeps singular values near 1 at the start.
- **Layer normalization** inside the recurrent cell stabilizes training. Batch normalization is awkward for variable-length sequences.
- **Teacher forcing** (feeding ground truth to the decoder during training) speeds convergence but creates a train/inference mismatch (exposure bias). **Scheduled sampling** gradually mixes in the model's own predictions.
- **Weight tying and weight decay** help regularize on small datasets.

#### Multi-Step Forecasting Strategies

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Recursive | Predict one step, feed back | Errors compound over the horizon |
| Direct | Separate output per horizon step | No error feedback; larger output head |
| Seq2seq decoder | Decoder generates the full horizon | Flexible; needs more data |
| Multi-output | One network emits the horizon vector | Simple; ignores step-wise structure |

### Evaluation

- **Regression (forecasting, RUL, soft sensing)**: report RMSE, MAE, and MAPE (with care near zero). For RUL, also report the asymmetric scoring function used by the benchmark or your own cost-based score.
- **Classification (fault/state)**: per-class precision, recall, F1, and the confusion matrix. Prefer macro-F1 or PR-AUC under class imbalance.
- **Anomaly detection**: AUROC and PR-AUC on labeled test periods, plus event-level metrics (detection delay, false alarms per day) that match operational reality.
- **Baselines**: compare against a persistence forecast ($\hat{y}_{t+1} = y_t$), a seasonal-naive forecast, a simple statistical model, and a gradient-boosted model on hand-crafted window features. Recurrent models do not always win on industrial data [Inference].
- **Out-of-distribution testing**: evaluate on held-out machines, operating regimes, and sensor replacements.
- **Uncertainty**: quantile regression, deep ensembles, or Monte Carlo dropout provide prediction intervals, which maintenance planners can use to schedule interventions.

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(y_i - \hat{y}_i\right)^2}, \qquad \text{MAE} = \frac{1}{N}\sum_{i=1}^{N}\left|y_i - \hat{y}_i\right|$$

### Deployment in Cyber-Physical Systems

#### Edge Architecture

```mermaid
flowchart LR
    subgraph Field["Field Level"]
        S["Sensors / PLC tags"]
        ACT["Alarm / Setpoint Advisory"]
    end
    subgraph Edge["Edge Node"]
        BUF["Ring Buffer + Resampler"]
        SCL["Scaler + Feature Prep"]
        RNN["LSTM/GRU Inference with carried state"]
        DEC["Threshold + Debounce"]
    end
    subgraph Plant["Plant / Cloud Level"]
        BRK["MQTT / OPC UA Broker"]
        LAKE["Time-Series Store"]
        RET["Retraining Pipeline"]
        REG["Model Registry"]
    end
    S --> BUF --> SCL --> RNN --> DEC
    DEC --> ACT
    DEC --> BRK --> LAKE --> RET --> REG
    REG -->|"signed model update"| RNN
```

#### Export and Runtime Considerations

```python
import torch

model.eval()
dummy = torch.randn(1, 30, 14)
torch.onnx.export(
    model, dummy, "rul_lstm.onnx",
    input_names=["window"], output_names=["rul"],
    dynamic_axes={"window": {0: "batch"}, "rul": {0: "batch"}},
    opset_version=17,
)
```

| Concern | Guidance |
| --- | --- |
| Latency | Per-step cost is $O(n(d+n))$, independent of history length when the state is carried. Benchmark on the target device. |
| State handling | Expose $h_t$ (and $c_t$) as explicit model inputs and outputs when exporting stateful streaming models. |
| Quantization | INT8 quantization of recurrent layers is often less forgiving than for CNNs because quantization error accumulates through the recurrence. Validate accuracy on long sequences [Inference]. |
| Operator support | Some accelerators handle LSTM/GRU less efficiently than convolutions or matrix multiplications. Verify support in the target runtime version. |
| Sampling rate | Train and deploy at the same sampling rate. A change in rate changes the temporal meaning of every window. |
| Time alignment | Timestamp and align multi-sensor data before windowing. Clock skew between sensors degrades models. |

Measured latency and speedups depend on hardware, runtime version, and sequence length. Always benchmark on the actual device.

#### Operational Practice

- **Shadow mode**: log predictions without acting on them before enabling any automated response.
- **Drift monitoring**: track input statistics, prediction distributions, and reconstruction-error baselines over time. Sensor aging, recalibration, and process changes shift them.
- **Retraining triggers**: define criteria (drift score, new failure labels, maintenance events) for retraining and a validation gate before promoting a model.
- **Model governance**: version the model, scaler, window parameters, and thresholds as one unit.
- **Security**: authenticate model updates and data channels, and validate sensor inputs for plausibility ranges before inference.

### Alternatives and Hybrids

| Model | Strength | Limitation |
| --- | --- | --- |
| 1D CNN / TCN | Parallel training, fixed receptive field, stable gradients | Fixed context; streaming needs buffered history (or causal design with a cache) |
| Transformer | Long-range dependencies, parallel training | Quadratic attention cost in sequence length; heavier for edge |
| State-space models (for example, S4/Mamba-style) | Linear-time sequence modeling with recurrent inference | Newer, less mature industrial tooling [Unverified] |
| Gradient boosting on window features | Strong tabular baseline, small data friendly | Manual feature engineering; no learned temporal state |
| CNN-LSTM hybrids | Convolutional front end extracts local patterns, LSTM models longer dynamics | More hyperparameters |
| Physics-informed / grey-box models | Embeds known dynamics; better extrapolation | Requires domain model |

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Overlapping-window leakage | Excellent validation, poor field performance | Split by asset or run; use chronological splits |
| Scaler fit on all data | Optimistic test metrics | Fit on training data only; ship the scaler |
| Forgetting `batch_first` convention | Silent shape errors; training on the wrong axis | Assert tensor shapes; set `batch_first=True` explicitly |
| Ignoring padding | State polluted by padded steps | Use `pack_padded_sequence` or masking |
| No gradient clipping | Loss spikes or NaNs | Clip norm at 1.0 as a default |
| Carrying state across unrelated sequences | Leakage of one sample's state into the next | Reset state at sequence boundaries |
| Window shorter than the dynamics | Model cannot see degradation trend | Choose the window from the physical timescale |
| Unbounded state in production | Drift after long uptime | Define reset and re-sync policy |
| Using a bidirectional model for real-time prediction | Impossible at deployment (needs the future) | Use unidirectional or a causal design |
| Threshold set once and forgotten | Alarm rate drifts with process changes | Recalibrate on a schedule and monitor false-alarm rate |

### Conclusion

Recurrent networks learn temporal structure by carrying a hidden state through time, and LSTM and GRU make that practical by gating what the state retains or discards, which mitigates vanishing gradients through additive state updates. In Industry 4.0 settings they remain useful for streaming condition monitoring, RUL estimation, soft sensing, and forecasting, particularly where per-step constant-cost inference matters. Reliable results depend on windowing aligned to the physics, leakage-free splits by asset and time, gradient clipping and normalization, honest baselines, explicit handling of state resets in deployment, and continuous drift monitoring.

**Next Steps**

- Reproduce the RUL example on a public run-to-failure dataset and compare it against a persistence baseline and a gradient-boosted model on windowed features.
- Compare LSTM, GRU, and a TCN of similar parameter budget under group-wise (per-asset) splits, and report latency on the target edge device.
- Add stateful streaming inference with explicit reset policies and a drift-monitoring dashboard, and run it in shadow mode against live data.

**Related Topics**

- Temporal Convolutional Networks and Dilated Causal Convolutions
- Transformers for Time Series
- State-Space Models for Sequence Modeling
- Sequence-to-Sequence Models and Attention Mechanisms
- Predictive Maintenance and Remaining Useful Life Estimation
- Anomaly Detection in Multivariate Time Series
- Soft Sensors and Virtual Sensing
- Uncertainty Quantification for Time-Series Forecasting
- Echo State Networks and Reservoir Computing
- Edge AI Runtimes for Sequence Models (ONNX Runtime, TensorRT, TFLite)
- Digital Twins and Learned Surrogate Dynamics
- MLOps for CPS: Drift Monitoring, Shadow Deployment, Model Registries