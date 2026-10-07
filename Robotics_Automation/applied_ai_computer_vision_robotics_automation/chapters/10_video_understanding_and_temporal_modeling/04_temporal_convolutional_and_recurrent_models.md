## Temporal Convolutional and Recurrent Models


### Overview

Temporal convolutional and recurrent models are general-purpose architectures for processing sequential data — including, but not limited to, per-frame video feature sequences — by explicitly modeling dependencies across the time axis. While 3D CNNs and video transformers (covered under action recognition) learn spatio-temporal features jointly from raw video, the architectures in this section are more commonly applied **after** an initial per-frame feature extraction step, operating on a resulting sequence of feature vectors, or are used more generally for any sequential/time-series signal in a broader vision-adjacent pipeline (sensor time-series, trajectory data, per-frame detection sequences).

**Key Points**

- **Recurrent models** (RNN, LSTM, GRU) process a sequence step-by-step, maintaining an evolving hidden state that summarizes all previously seen inputs — inherently sequential in computation.
- **Temporal Convolutional Networks (TCNs)** apply 1D convolutions along the time axis, processing the sequence with a fixed receptive field per layer (extended via dilation) — inherently parallelizable across time during training, in contrast to RNNs' sequential dependency.
- Both families are largely predecessors to, or complements of, attention-based/transformer sequence models in current practice, but remain relevant for their computational efficiency characteristics, established theoretical grounding, and continued use in resource-constrained or streaming/online deployment settings.

### Recurrent Neural Networks (RNNs)

#### Basic RNN Formulation

A vanilla RNN maintains a hidden state $h_t$ updated at each timestep as a function of the current input $x_t$ and the previous hidden state $h_{t-1}$:

$$h_t = \tanh(W_{xh} x_t + W_{hh} h_{t-1} + b_h)$$



$$y_t = W_{hy} h_t + b_y$$

The same weight matrices $W_{xh}, W_{hh}, W_{hy}$ are shared across all timesteps (parameter sharing across time, analogous in spirit to how a convolutional kernel's weights are shared across spatial locations), allowing the network to process sequences of arbitrary length with a fixed parameter count.

#### The Vanishing/Exploding Gradient Problem

Training an RNN via **backpropagation through time (BPTT)** requires computing gradients that flow backward through every timestep. Because the same recurrent weight matrix $W_{hh}$ is applied repeatedly, the gradient with respect to an early timestep's hidden state involves a product of many Jacobian terms:

$$\frac{\partial h_t}{\partial h_k} = \prod_{i=k+1}^{t} \frac{\partial h_i}{\partial h_{i-1}}$$

If the dominant eigenvalues of these Jacobians are consistently less than 1, this product shrinks exponentially with sequence length (**vanishing gradients**), preventing the network from learning long-range dependencies; if consistently greater than 1, the product grows exponentially (**exploding gradients**), causing unstable training. This is a well-established, fundamental limitation of vanilla RNNs on long sequences, and directly motivated the gated architectures below.

**Key Points**

- Exploding gradients are commonly mitigated via **gradient clipping** (rescaling the gradient vector if its norm exceeds a threshold) — a simple, effective practical fix.
- Vanishing gradients are more fundamentally architectural and are primarily addressed through gating mechanisms (LSTM, GRU) rather than optimization-level fixes alone.

### Long Short-Term Memory (LSTM)

LSTM introduces a separate **cell state** $c_t$ (distinct from the hidden state $h_t$) that acts as a more stable long-term memory channel, along with three learned **gates** controlling information flow into, out of, and the persistence of this cell state:

$$f_t = \sigma(W_f [h_{t-1}, x_t] + b_f) \quad \text{(forget gate)}$$



$$i_t = \sigma(W_i [h_{t-1}, x_t] + b_i) \quad \text{(input gate)}$$



$$\tilde{c}_t = \tanh(W_c [h_{t-1}, x_t] + b_c) \quad \text{(candidate cell update)}$$



$$c_t = f_t \odot c_{t-1} + i_t \odot \tilde{c}_t \quad \text{(cell state update)}$$



$$o_t = \sigma(W_o [h_{t-1}, x_t] + b_o) \quad \text{(output gate)}$$



$$h_t = o_t \odot \tanh(c_t)$$

**Key Points**

- The forget gate $f_t$ controls how much of the previous cell state is retained; critically, the cell-state update is largely **additive** ($c_t = f_t \odot c_{t-1} + \dots$) rather than the repeated matrix-multiplication-and-nonlinearity composition of a vanilla RNN's hidden state — this additive pathway provides a more direct route for gradients to flow backward across many timesteps largely unattenuated (when $f_t \approx 1$), substantially mitigating the vanishing gradient problem relative to vanilla RNNs.
- The input and output gates respectively control how much new information is written into the cell state and how much of the cell state is exposed as the current hidden state/output — together, the gating mechanism allows the network to learn, per-timestep and per-feature-dimension, what to remember, what to forget, and what to output, rather than being forced to compress all history through a single fixed nonlinear transformation at every step as in a vanilla RNN.

### Gated Recurrent Unit (GRU)

GRU simplifies LSTM's gating mechanism, combining the forget and input gates into a single **update gate** and merging the cell state and hidden state into one:

$$z_t = \sigma(W_z [h_{t-1}, x_t]) \quad \text{(update gate)}$$



$$r_t = \sigma(W_r [h_{t-1}, x_t]) \quad \text{(reset gate)}$$



$$\tilde{h}_t = \tanh(W [r_t \odot h_{t-1}, x_t])$$



$$h_t = (1 - z_t) \odot h_{t-1} + z_t \odot \tilde{h}_t$$

**Key Points**

- GRU has fewer parameters than LSTM (no separate cell state, fewer gates), generally making it computationally cheaper to train and evaluate.
- [Inference] Empirical comparisons between LSTM and GRU across various tasks have not established a universally superior architecture — performance differences are often small and task-dependent, so the choice between them in practice is frequently guided by computational budget (favoring GRU) or established precedent/library support for a given task, rather than a settled accuracy advantage for either.

### Bidirectional and Multi-Layer RNNs

- **Bidirectional RNNs**: Process the sequence in both forward and backward temporal order using two separate recurrent layers, concatenating (or otherwise combining) their hidden states at each timestep — allowing each position's representation to incorporate context from both past and future within the sequence. This requires the full sequence to be available in advance (non-causal), making bidirectional RNNs suitable for offline sequence labeling tasks but not for real-time/streaming/online inference, where future context is by definition unavailable.
- **Stacked (multi-layer) RNNs**: Feed the hidden-state output sequence of one recurrent layer as the input sequence to a subsequent recurrent layer, analogous to stacking convolutional layers in a CNN, allowing the network to learn increasingly abstract temporal representations at deeper layers.

### Temporal Convolutional Networks (TCNs)

TCNs apply 1D convolution along the time axis as an alternative to recurrence, with two defining architectural constraints that distinguish a "TCN" from a generic 1D CNN:

#### Causal Convolutions

For tasks requiring causality (the prediction at time $t$ must not depend on inputs at times $> t$, essential for real-time/streaming/online prediction settings), TCN layers use **causal convolutions**: the convolution at timestep $t$ only uses inputs from timestep $t$ and earlier, implemented via appropriate left-side-only padding rather than the symmetric padding typical of standard (non-causal) 1D convolution.

#### Dilated Convolutions for Long Receptive Fields

A single convolutional layer's receptive field is limited by its kernel size; stacking many layers to achieve a receptive field long enough to capture long-range temporal dependencies would require an impractically deep network under standard (dilation-1) convolution. TCNs instead use **dilated convolutions**, where the convolution kernel is applied to inputs spaced $d$ timesteps apart (skipping $d-1$ intermediate positions), with dilation typically increased exponentially across successive layers ($d = 1, 2, 4, 8, \dots$):

$$y_t = \sum_{i=0}^{k-1} w_i \cdot x_{t - d \cdot i}$$

This produces a receptive field that grows exponentially with network depth (rather than linearly, as with fixed dilation-1 convolution), allowing a TCN to cover very long effective context windows with a comparatively shallow, computationally efficient network.

#### Residual Connections

TCN architectures (following the design introduced for this purpose, generalizing the residual-connection principle from image-domain ResNets into the temporal-convolution setting) typically wrap each dilated causal convolution block in a residual connection, addressing the vanishing-gradient and optimization-difficulty concerns that can arise in deep stacked-convolution architectures, analogous to residual connections' role in enabling very deep 2D CNN training.

```mermaid
flowchart TD
    A[Input Sequence x_1...x_T] --> B{Architecture Family}

    B -- Recurrent --> C[RNN / LSTM / GRU Cell]
    C --> D[Sequential Step-by-Step Processing]
    D --> E[Hidden State h_t carries history forward]

    B -- Temporal Convolutional --> F[Stacked Dilated Causal Conv1D Layers]
    F --> G[Dilation doubles per layer: 1,2,4,8...]
    G --> H[Exponentially Growing Receptive Field]
    H --> I[Residual Connections per Block]

    E --> J[Sequence Output / Final Prediction]
    I --> J
```

### Comparison: RNN/LSTM/GRU vs. TCN

| Aspect | RNN / LSTM / GRU | Temporal Convolutional Network (TCN) |
| --- | --- | --- |
| Computation pattern | Strictly sequential (each step depends on the previous) | Parallelizable across time during training (convolution) |
| Training speed | Slower — cannot parallelize across the time dimension | Generally faster — full sequence processed via parallel convolution |
| Receptive field | Theoretically unbounded (recurrent state can persist indefinitely) | Fixed but exponentially large via dilation; bounded by network depth/dilation schedule |
| Long-range dependency handling | Can degrade in practice due to vanishing gradients (mitigated but not eliminated by gating) | Explicit, tunable receptive field via dilation; empirically often more stable for very long sequences |
| Memory usage during training | Can be lower per-step, but BPTT requires storing all intermediate states | Higher due to storing full convolutional activations, but benefits from parallel hardware utilization |
| Streaming/online inference | Naturally suited (maintains a compact running hidden state) | Requires causal convolution design; inference can require buffering appropriate history for the receptive field |

[Inference] Empirical comparisons in various sequence-modeling domains have found TCNs to be competitive with or superior to LSTM/GRU on several benchmark tasks, particularly for very long sequences and where training-time parallelism is valuable, but neither family is universally superior across all sequence-modeling settings — architecture choice in practice depends on the specific task's sequence length, causality requirements, and computational constraints, and current transformer-based sequence models have further shifted the state-of-the-art landscape for many applications where sufficient data and compute are available.

### Position Relative to Attention/Transformer Sequence Models

**Key Points**

- Both RNN-family and TCN architectures predate the widespread adoption of self-attention/transformer architectures for sequence modeling, and in many current applications (particularly where large-scale data and compute are available) have been substantially superseded by transformer-based sequence models, which model dependencies between any two sequence positions directly via attention rather than through either recurrence or a convolutional receptive field.
- Despite this shift, RNN and TCN architectures remain relevant in several practical contexts: **streaming/online inference** with strict low-latency, constant-memory requirements (an RNN's fixed-size hidden state is naturally suited to this, whereas attention's quadratic cost with sequence length can be less favorable in some streaming configurations); **resource-constrained embedded deployment** (lower parameter count and computational cost relative to comparable-capacity transformer models in many settings); and as **efficient sub-components** within larger hybrid architectures (e.g., a lightweight temporal convolutional/recurrent module aggregating short-term local temporal context before or alongside a broader global-attention mechanism).

### Practical Example: LSTM-Based Video Feature Sequence Classifier

```python
import torch
import torch.nn as nn

class VideoLSTMClassifier(nn.Module):
    def __init__(self, feature_dim=2048, hidden_dim=512, num_classes=400, num_layers=2):
        super().__init__()
        self.lstm = nn.LSTM(
            input_size=feature_dim,
            hidden_size=hidden_dim,
            num_layers=num_layers,
            batch_first=True,
            bidirectional=True,
        )
        self.classifier = nn.Linear(hidden_dim * 2, num_classes)  # *2 for bidirectional

    def forward(self, frame_features):
        # frame_features: (batch, seq_len, feature_dim) — precomputed per-frame CNN features
        lstm_out, (h_n, c_n) = self.lstm(frame_features)
        final_forward = h_n[-2]   # last layer, forward direction
        final_backward = h_n[-1]  # last layer, backward direction
        combined = torch.cat([final_forward, final_backward], dim=1)
        return self.classifier(combined)
```

**Output**

- `lstm_out`: the full per-timestep hidden-state sequence, `(batch, seq_len, hidden_dim*2)`, usable for tasks requiring a per-frame output (e.g., temporal action localization framed as per-timestep classification).
- The classifier's returned logits: a single per-clip classification score over `num_classes`, derived here from the final forward and backward hidden states — a common pooling strategy when a single clip-level prediction (rather than a per-timestep sequence output) is the target.

### Failure Modes and Practical Considerations

**Key Points**

- **Long-sequence degradation in vanilla RNNs**: As discussed, untreated vanilla RNNs degrade substantially on long sequences due to vanishing gradients; LSTM/GRU gating mitigates but does not entirely eliminate this limitation for extremely long sequences, where transformer-based or TCN alternatives are often preferred in current practice.
- **Fixed TCN receptive field**: A TCN's receptive field, while large, is ultimately fixed by its architecture (kernel size, dilation schedule, depth) at design time; a sequence exhibiting dependencies longer than this fixed receptive field will not be captured, unlike a (theoretically) unbounded RNN hidden state — a key architectural trade-off to consider when the required dependency range is uncertain or highly variable.
- **Training instability**: Vanilla RNNs in particular are prone to training instability from exploding gradients without careful gradient clipping and learning-rate tuning; LSTM/GRU are generally more robust but not entirely immune to optimization difficulties on especially challenging sequence-modeling tasks.
- **Sequential bottleneck in deployment**: Even with gating, RNN-family models' inherently sequential computation can become a throughput bottleneck in high-throughput batch-processing deployment scenarios (as opposed to genuinely latency-sensitive single-stream online inference, where the sequential nature is not itself the limiting factor) relative to the parallelizable computation pattern of TCNs or transformers.

### Applied Robotics & Automation Context

- **Sensor time-series processing**: Beyond pure video, recurrent and temporal convolutional models are widely applied to robotic sensor time-series data (joint encoder readings, force/torque sensor streams, IMU data) for tasks such as anomaly detection, failure prediction, or gesture/intent recognition from non-visual sensor streams — a direct extension of the same sequence-modeling principles beyond the video-specific action recognition context.
- **Real-time streaming inference on embedded platforms**: Given the computational and memory constraints typical of embedded robotic controllers, the fixed-size hidden-state efficiency of RNN/LSTM/GRU architectures (or the tunable computational profile of TCNs) is often specifically favored over larger transformer-based sequence models for on-device, low-latency temporal processing tasks.
- **Trajectory and motion sequence modeling**: Recurrent and temporal convolutional architectures are used to model and predict robot or human motion trajectories over time (e.g., for motion forecasting in human-robot collaborative settings), building on the same sequence-modeling foundations described here, typically operating on lower-dimensional trajectory/pose sequences rather than raw high-dimensional video/image features.
- **Process/workflow temporal modeling**: In industrial process monitoring, temporal models applied to sequences of extracted per-frame features (from an upstream vision pipeline) support tasks such as detecting whether a multi-step process was completed correctly and in the expected temporal order, complementing the action recognition and temporal localization techniques covered elsewhere in this chapter.

**Next Steps**

- Action and activity recognition (a primary application domain for these sequence models over video features)
- Optical flow estimation (an alternative motion representation to explicit temporal sequence modeling)
- Attention mechanisms and Transformer architectures in depth
- Temporal action localization architectures
- Time-series anomaly detection for sensor and process monitoring
- Sequence-to-sequence models for trajectory prediction