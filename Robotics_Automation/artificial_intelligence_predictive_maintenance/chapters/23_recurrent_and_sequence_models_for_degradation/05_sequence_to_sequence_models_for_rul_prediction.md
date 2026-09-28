## Sequence to Sequence Models for RUL Prediction

### Overview

Sequence-to-sequence (Seq2Seq) architectures map an input sequence of sensor observations to an output sequence, rather than a single scalar. In Remaining Useful Life (RUL) estimation, this framing is used in two distinct ways: (1) many-to-one degenerate Seq2Seq, where the decoder collapses to a single RUL value at the current timestep, and (2) true many-to-many Seq2Seq, where the decoder outputs a trajectory of future RUL values or forecasts future sensor readings which are then converted into RUL via a degradation threshold. The encoder-decoder structure, originally developed for machine translation, is well-suited to RUL problems because degradation is a temporally extended process with variable-length run-to-failure histories, and the encoder can compress an arbitrary-length history into a fixed-length context vector that the decoder conditions on.

### Key Points

- **Encoder**: A recurrent network (LSTM/GRU) or attention-based encoder ingests the multivariate sensor sequence $x_{1:T}$ and produces a context representation, either a final hidden state $h_T$ or a full sequence of hidden states $h_{1:T}$ for attention.
- **Decoder**: Consumes the context and autoregressively (or in one shot) produces the target sequence — either future degradation-relevant readings $\hat{x}_{T+1:T+H}$, or RUL values $\hat{y}_{T+1:T+H}$, or a single point estimate $\hat{y}_T$.
- **Two dominant task formulations**:
  1. **Direct RUL regression via Seq2Seq**: encoder compresses history, decoder outputs RUL (single value or short horizon of values).
  2. **Sensor forecasting + threshold crossing**: decoder forecasts sensor trajectories forward in time; RUL is inferred as the time index at which forecasted readings cross a failure threshold.
- **Teacher forcing**: During training, the true previous target is fed to the decoder rather than its own prediction, accelerating convergence but introducing train/inference mismatch (exposure bias).
- **Attention mechanisms**: Bahdanau/Luong-style attention lets the decoder weight different encoder timesteps when producing each output, which is important in degradation data because failure precursors can occur at variable lead times before the current cycle.

### Architecture

**Encoder-Decoder Data Flow (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420">
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="25" font-size="16" font-weight="bold" text-anchor="middle" font-family="sans-serif">Seq2Seq for RUL Prediction (svg_diagram)</text>

<g font-family="sans-serif" font-size="12">
<rect x="30" y="80" width="60" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="60" y="105" text-anchor="middle">x_t-3</text>
<rect x="110" y="80" width="60" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="140" y="105" text-anchor="middle">x_t-2</text>
<rect x="190" y="80" width="60" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="220" y="105" text-anchor="middle">x_t-1</text>
<rect x="270" y="80" width="60" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="300" y="105" text-anchor="middle">x_t</text>
</g>

<g font-family="sans-serif" font-size="11">
<rect x="30" y="150" width="60" height="40" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="60" y="174" text-anchor="middle">LSTM</text>
<rect x="110" y="150" width="60" height="40" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="140" y="174" text-anchor="middle">LSTM</text>
<rect x="190" y="150" width="60" height="40" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="220" y="174" text-anchor="middle">LSTM</text>
<rect x="270" y="150" width="60" height="40" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="300" y="174" text-anchor="middle">LSTM</text>
</g>

<g stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)">
<line x1="60" y1="120" x2="60" y2="150" />
<line x1="140" y1="120" x2="140" y2="150" />
<line x1="220" y1="120" x2="220" y2="150" />
<line x1="300" y1="120" x2="300" y2="150" />
<line x1="90" y1="170" x2="110" y2="170" />
<line x1="170" y1="170" x2="190" y2="170" />
<line x1="250" y1="170" x2="270" y2="170" />
</g>

<rect x="380" y="150" width="90" height="40" rx="6" fill="#fde68a" stroke="#b45309" />
<text x="425" y="174" font-family="sans-serif" font-size="12" text-anchor="middle">Context c</text>
<line x1="330" y1="170" x2="380" y2="170" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />


<text x="425" y="140" font-family="sans-serif" font-size="10" fill="`#6b7280`" text-anchor="middle">(+ attention over h_1..h_T)</text>


<g font-family="sans-serif" font-size="11">
<rect x="530" y="150" width="60" height="40" rx="6" fill="#bbf7d0" stroke="#065f46" />
<text x="560" y="174" text-anchor="middle">LSTM</text>
<rect x="610" y="150" width="60" height="40" rx="6" fill="#bbf7d0" stroke="#065f46" />
<text x="640" y="174" text-anchor="middle">LSTM</text>
<rect x="690" y="150" width="60" height="40" rx="6" fill="#bbf7d0" stroke="#065f46" />
<text x="720" y="174" text-anchor="middle">LSTM</text>
</g>
<line x1="470" y1="170" x2="530" y2="170" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="590" y1="170" x2="610" y2="170" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="670" y1="170" x2="690" y2="170" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />

<g font-family="sans-serif" font-size="12">
<rect x="530" y="230" width="60" height="40" fill="#fecaca" stroke="#991b1b" />
<text x="560" y="255" text-anchor="middle">RUL_t+1</text>
<rect x="610" y="230" width="60" height="40" fill="#fecaca" stroke="#991b1b" />
<text x="640" y="255" text-anchor="middle">RUL_t+2</text>
<rect x="690" y="230" width="60" height="40" fill="#fecaca" stroke="#991b1b" />
<text x="720" y="255" text-anchor="middle">RUL_t+H</text>
</g>
<line x1="560" y1="190" x2="560" y2="230" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="640" y1="190" x2="640" y2="230" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="720" y1="190" x2="720" y2="230" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />

<text x="220" y="300" font-family="sans-serif" font-size="12" fill="`#1e40af`" text-anchor="middle">Encoder: compress history</text>

<text x="670" y="300" font-family="sans-serif" font-size="12" fill="`#065f46`" text-anchor="middle">Decoder: autoregressive rollout</text>

</svg>

### Mathematical Formulation

**Encoder recurrence** (LSTM cell, per timestep $t$):

$$h_t, c_t = \text{LSTM}(x_t, h_{t-1}, c_{t-1})$$

The final encoder state $(h_T, c_T)$ initializes the decoder.

**Decoder recurrence** (autoregressive, generating $H$-step output):

$$\hat{y}_{T+k} = g\big(s_k\big), \quad s_k, c_k = \text{LSTM}\big(\hat{y}_{T+k-1}, s_{k-1}, c_{k-1}\big)$$

where $g(\cdot)$ is a linear (or MLP) output layer, and $s_0 = h_T$.

**Attention-weighted context** (Luong-style, for step $k$ of decoding):

$$e_{k,i} = s_k^\top W_a h_i, \qquad \alpha_{k,i} = \frac{\exp(e_{k,i})}{\sum_{j=1}^{T} \exp(e_{k,j})}, \qquad c_k = \sum_{i=1}^{T} \alpha_{k,i} h_i$$

The context $c_k$ is concatenated with $s_k$ before the output layer, letting the decoder re-weight which historical cycles matter most for predicting degradation at horizon $k$.

**Loss function** for multi-step RUL output (mean squared error over horizon $H$):

$$\mathcal{L} = \frac{1}{H}\sum_{k=1}^{H} \big(\hat{y}_{T+k} - y_{T+k}\big)^2$$

In many RUL benchmarks (e.g., NASA C-MAPSS), a piecewise-linear RUL target is used — RUL is capped at a maximum value (commonly 125 cycles) during early life, since degradation is not observable from raw sensor drift alone before onset; the Seq2Seq decoder is trained against this capped target rather than raw linear countdown.

### Sensor-Forecasting Variant

Rather than emitting RUL directly, the decoder can forecast the sensor channels most correlated with degradation (e.g., a temperature or vibration RMS trend), and RUL is derived post-hoc as the smallest $k$ such that the forecast crosses a failure threshold $\tau$:

$$\text{RUL} = \min\{k : \hat{x}_{T+k} \geq \tau\}$$

This decouples the forecasting objective (which is well-posed given historical dynamics) from the RUL-derivation step (which encodes domain knowledge about failure criteria). [Inference] This variant tends to generalize better across operating conditions than direct RUL regression, since sensor forecasting is a stationary supervised problem, whereas RUL targets are non-stationary and dataset-specific — but this is an architecture choice that should be validated empirically per asset class rather than assumed universally superior.

### Handling Exposure Bias

Because RUL trajectories are monotonically decreasing and smooth, pure teacher forcing during training can cause compounding errors during free-running inference (the decoder never sees its own erroneous outputs during training). Mitigations commonly applied:

- **Scheduled sampling**: probabilistically feed the decoder's own previous prediction instead of the ground truth, with the substitution probability annealed upward over training epochs.
- **Curriculum learning on horizon length**: train first on short output horizons ($H=1$–$5$), then progressively increase $H$.
- **Non-autoregressive decoding**: emit the entire $H$-length RUL vector in a single forward pass (e.g., via a dense output layer sized $H$), avoiding sequential dependency entirely — trades some accuracy on long horizons for training stability and inference speed.

### Example

Illustrative PyTorch-style encoder-decoder for multi-step RUL forecasting on a windowed multivariate sensor input.

```python
import torch
import torch.nn as nn

class Encoder(nn.Module):
    def __init__(self, n_features, hidden_size, num_layers=2):
        super().__init__()
        self.lstm = nn.LSTM(n_features, hidden_size, num_layers,
                             batch_first=True)

    def forward(self, x):
        # x: (batch, T, n_features)
        outputs, (h, c) = self.lstm(x)
        return outputs, (h, c)  # outputs used for attention

class Attention(nn.Module):
    def __init__(self, hidden_size):
        super().__init__()
        self.W = nn.Linear(hidden_size, hidden_size, bias=False)

    def forward(self, decoder_state, encoder_outputs):
        # decoder_state: (batch, hidden)  encoder_outputs: (batch, T, hidden)
        scores = torch.bmm(self.W(encoder_outputs),
                            decoder_state.unsqueeze(2)).squeeze(2)
        weights = torch.softmax(scores, dim=1)          # (batch, T)
        context = torch.bmm(weights.unsqueeze(1), encoder_outputs).squeeze(1)
        return context, weights

class Decoder(nn.Module):
    def __init__(self, hidden_size, output_size=1, num_layers=2):
        super().__init__()
        self.lstm = nn.LSTM(output_size, hidden_size, num_layers,
                             batch_first=True)
        self.attn = Attention(hidden_size)
        self.out = nn.Linear(hidden_size * 2, output_size)

    def forward_step(self, y_prev, state, encoder_outputs):
        # y_prev: (batch, 1, 1)
        out, state = self.lstm(y_prev, state)
        context, _ = self.attn(out.squeeze(1), encoder_outputs)
        pred = self.out(torch.cat([out.squeeze(1), context], dim=1))
        return pred, state

class Seq2SeqRUL(nn.Module):
    def __init__(self, n_features, hidden_size, horizon):
        super().__init__()
        self.encoder = Encoder(n_features, hidden_size)
        self.decoder = Decoder(hidden_size)
        self.horizon = horizon

    def forward(self, x, y_target=None, teacher_forcing_ratio=0.5):
        enc_outputs, state = self.encoder(x)
        batch_size = x.size(0)
        y_prev = torch.zeros(batch_size, 1, 1, device=x.device)
        preds = []
        for k in range(self.horizon):
            pred, state = self.decoder.forward_step(y_prev, state, enc_outputs)
            preds.append(pred)
            if y_target is not None and torch.rand(1).item() < teacher_forcing_ratio:
                y_prev = y_target[:, k].view(batch_size, 1, 1)
            else:
                y_prev = pred.unsqueeze(1).detach()
        return torch.cat(preds, dim=1)  # (batch, horizon)
```

Training loop skeleton with scheduled sampling ratio decay:

```python
model = Seq2SeqRUL(n_features=14, hidden_size=64, horizon=10)
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
criterion = nn.MSELoss()

for epoch in range(num_epochs):
    tf_ratio = max(0.0, 1.0 - epoch / num_epochs)  # anneal teacher forcing
    for x_batch, y_batch in train_loader:
        optimizer.zero_grad()
        preds = model(x_batch, y_target=y_batch, teacher_forcing_ratio=tf_ratio)
        loss = criterion(preds, y_batch)
        loss.backward()
        torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=5.0)
        optimizer.step()
```

### Output

For a single test unit with a 30-cycle input window, the model produces an RUL trajectory rather than one number:

| Horizon step $k$ | Predicted RUL | Ground Truth RUL |
| --- | --- | --- |
| $t+1$ | 87.3 | 89 |
| $t+2$ | 85.9 | 88 |
| $t+3$ | 84.1 | 87 |
| ... | ... | ... |
| $t+10$ | 76.4 | 80 |

The multi-step output enables **confidence-band construction** (via ensembling or MC-dropout across the decoder) and supports maintenance scheduling algorithms that need a forecast horizon, not just a point-in-time estimate.

### Evaluation Considerations

- **Scoring asymmetry**: The C-MAPSS-style asymmetric scoring function penalizes late predictions (predicted RUL > actual RUL, i.e., failure predicted too optimistically) more heavily than early predictions, since late predictions risk in-service failure:

$$s = \sum_{i=1}^{N} \begin{cases} e^{-d_i/13} - 1 & d_i < 0 \\ e^{d_i/10} - 1 & d_i \geq 0 \end{cases}, \quad d_i = \hat{y}_i - y_i$$

- Seq2Seq models should be evaluated on both **RMSE** (symmetric) and this **asymmetric score**, since a model can have competitive RMSE while systematically skewing late (a failure-prone bias not visible in RMSE alone).
- **Horizon-wise degradation of accuracy**: Report metrics separately for each step $k=1,\dots,H$ of the decoder output, since accuracy typically degrades with $k$ — a single aggregate metric masks this.

### Comparison to Alternative Architectures

| Approach | Output type | Handles variable input length | Multi-step native | Typical weakness |
| --- | --- | --- | --- | --- |
| Vanilla LSTM regressor | Single RUL scalar | Yes (via padding/masking) | No | No forecast horizon |
| Seq2Seq (LSTM enc-dec) | RUL/sensor trajectory | Yes | Yes | Exposure bias, training complexity |
| Seq2Seq + Attention | RUL/sensor trajectory | Yes | Yes | Higher compute, more parameters |
| Transformer encoder-decoder | RUL/sensor trajectory | Yes (positional encoding) | Yes | Data-hungry, needs larger run-to-failure datasets |
| Temporal Convolutional Network | Single or multi-step | Fixed receptive field | Partial | Fixed max lookback |

[Inference] Transformer-based encoder-decoders have shown competitive or superior performance to LSTM Seq2Seq on several published C-MAPSS benchmarks, but LSTM-based Seq2Seq remains common in practice for smaller run-to-failure datasets where transformer data requirements are harder to satisfy.

### Common Pitfalls

- Training the decoder purely with teacher forcing and evaluating only in free-running mode, causing a train/inference performance gap that is not visible during training loss monitoring.
- Failing to cap the RUL target during early degradation-free life, which produces a non-stationary regression target and biases the decoder toward underestimating RUL at long horizons.
- Applying a fixed decoding horizon $H$ that exceeds the typical remaining life at the last training window, producing degenerate/negative RUL targets that the decoder cannot learn meaningfully.
- Not masking or excluding padded timesteps in variable-length encoder input, which corrupts the final hidden state fed to the decoder.

**Related Topics**

- Attention Mechanisms and Transformer Encoders for Time-Series Forecasting
- Scheduled Sampling and Curriculum Learning Strategies for Autoregressive Forecasting
- Piecewise-Linear RUL Target Construction and the NASA C-MAPSS Benchmark
- Uncertainty Quantification in Multi-Step RUL Forecasts (MC-Dropout, Deep Ensembles)
- Temporal Convolutional Networks vs Recurrent Architectures for Degradation Modeling
- Asymmetric Loss Functions and Scoring Metrics for Predictive Maintenance