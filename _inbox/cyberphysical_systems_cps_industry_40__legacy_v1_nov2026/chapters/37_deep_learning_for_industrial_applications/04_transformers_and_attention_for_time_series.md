## Transformers and Attention for Time Series


### Overview

A **Transformer** is a neural architecture built around **self-attention**, a mechanism in which every element of a sequence computes a weighted combination of all other elements, with weights learned from content similarity. Applied to time series, the sequence elements ("tokens") are timesteps, patches of consecutive timesteps, or entire variables. This gives direct access to any pair of positions in a single layer, instead of step-by-step state propagation (recurrent networks such as LSTM/GRU) or a growing but bounded receptive field (Temporal Convolutional Networks, which stack dilated causal 1D convolutions).

In **Cyber-Physical Systems (CPS)** and **Industry 4.0** (sensor-rich, networked manufacturing in which physical processes are monitored and controlled by computation), attention-based models are used for:

- **Multivariate forecasting**: energy load, machine throughput, process variables, and demand over horizons from minutes to weeks.
- **Predictive maintenance**: remaining useful life (RUL) estimation from run-to-failure sensor windows.
- **Anomaly detection**: reconstruction-based and association-based detectors on vibration, current, temperature, and pressure streams.
- **Soft sensing**: inferring hard-to-measure quality variables from easily measured process variables.
- **Process and state recognition**: classifying machine states or batch phases, and modeling interactions among many sensors.
- **Zero-shot and few-shot forecasting**: pretrained time-series foundation models for assets with little history.

**Key Points**

- Attention is permutation-equivariant, so temporal order must be injected through positional or temporal encodings.
- Full self-attention costs $O(L^2)$ in the number of tokens $L$. Most practical time-series Transformers are defined by how they **tokenize** (patches, variates) or **sparsify** attention to keep $L$ or the cost manageable.
- Early Transformer forecasters were outperformed on common benchmarks by very simple linear models. Later designs (patching, inverted tokenization, instance normalization) largely recovered the advantage [Inference]. Always compare against simple baselines on your own data.
- Industrial datasets are usually small, drifting, and imbalanced. Normalization, leakage-free splitting, and deployment constraints often matter more than the choice of attention variant.

### Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 240" width="100%" role="img">
<text x="430" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Patch-Based Time-Series Transformer (svg_diagram)</text>
<rect x="20" y="60" width="100" height="90" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="70" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Input</text>
<text x="70" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">B x L x C</text>
<rect x="140" y="60" width="100" height="90" rx="8" fill="#e6f4ea" stroke="#3b8a55" />
<text x="190" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">RevIN</text>
<text x="190" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">per-instance norm</text>
<rect x="260" y="60" width="100" height="90" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="310" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Patching</text>
<text x="350" y="120" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">length P, stride S</text>
<rect x="380" y="60" width="100" height="90" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="430" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Embed + Pos</text>
<text x="430" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Linear + PE</text>
<rect x="500" y="60" width="100" height="90" rx="8" fill="#f3e8fd" stroke="#7a4fa5" />
<text x="550" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Encoder xN</text>
<text x="550" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Self-Attention</text>
<text x="550" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">+ FFN</text>
<rect x="620" y="60" width="100" height="90" rx="8" fill="#e6f4ea" stroke="#3b8a55" />
<text x="670" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Flatten Head</text>
<text x="670" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Linear to H</text>
<rect x="740" y="60" width="100" height="90" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="790" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Denorm</text>
<text x="790" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">B x H x C</text>
<line x1="120" y1="105" x2="138" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#tarr)" />
<line x1="240" y1="105" x2="258" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#tarr)" />
<line x1="360" y1="105" x2="378" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#tarr)" />
<line x1="480" y1="105" x2="498" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#tarr)" />
<line x1="600" y1="105" x2="618" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#tarr)" />
<line x1="720" y1="105" x2="738" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#tarr)" />
<line x1="260" y1="180" x2="720" y2="180" stroke="#999999" stroke-width="1.5" />
<text x="490" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Each channel is processed as its own token sequence (channel independence)</text>
<line x1="140" y1="215" x2="240" y2="215" stroke="#999999" stroke-width="1.5" />
<line x1="740" y1="215" x2="840" y2="215" stroke="#999999" stroke-width="1.5" />
<text x="190" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">undone at output</text>
<text x="790" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">restores mean / scale</text>
</svg>

### Attention Fundamentals

#### Scaled Dot-Product Attention

Given a token matrix $X \in \mathbb{R}^{L \times d}$, learned projections produce queries, keys, and values:

$$Q = X W^Q, \qquad K = X W^K, \qquad V = X W^V$$



$$\operatorname{Attention}(Q, K, V) = \operatorname{softmax}\!\left(\frac{Q K^\top}{\sqrt{d_k}} + M\right) V$$

Row $i$ of the softmax is a probability distribution over all tokens $j$ that token $i$ attends to. $M$ is an optional additive mask. The scaling by $\sqrt{d_k}$ keeps dot products from growing with dimension: if query and key entries are independent with zero mean and unit variance, $q \cdot k$ has variance $d_k$, and unscaled scores would push the softmax into saturated regions with tiny gradients.

#### Multi-Head Attention

Multiple attention heads, each with its own projections, run in parallel in lower-dimensional subspaces ($d_k = d / h$) and are concatenated:

$$\operatorname{MHA}(X) = \operatorname{Concat}(\text{head}_1, \dots, \text{head}_h)\, W^O, \qquad \text{head}_i = \operatorname{Attention}(X W_i^Q,\, X W_i^K,\, X W_i^V)$$

Different heads can specialize (for example, short-lag dependence, periodic lags, or cross-variable coupling), although specialization is not guaranteed [Inference].

#### Masks

| Mask | Definition | Use |
| --- | --- | --- |
| Causal | $M_{ij} = -\infty$ for $j > i$, else $0$ | Autoregressive forecasting, streaming-safe models |
| Padding | $-\infty$ on padded positions | Variable-length windows |
| Missing-data | $-\infty$ on unobserved tokens | Sensor dropouts, irregular sampling |
| Learned/random masking | Hide a fraction of patches | Masked-reconstruction pretraining and anomaly detection |

#### Self-Attention vs. Cross-Attention

In **self-attention**, $Q$, $K$, $V$ all come from the same sequence. In **cross-attention**, queries come from one sequence (for example, forecast-horizon placeholders) and keys/values from another (the encoded history or known future covariates).

#### Order Information

Self-attention treats its input as a set: permuting the tokens permutes the outputs identically. Temporal order must therefore be supplied explicitly.

| Scheme | Mechanism | Notes |
| --- | --- | --- |
| Sinusoidal | $\mathrm{PE}(t,2i)=\sin\!\big(t/10000^{2i/d}\big)$, $\mathrm{PE}(t,2i+1)=\cos\!\big(t/10000^{2i/d}\big)$ | Fixed, no parameters |
| Learned absolute | Trainable vector per position | Common in patch models; fixed maximum length |
| Relative / ALiBi | Bias on scores depending on $t-s$ (for example, $-m\,\lvert t-s\rvert$) | Extrapolates to longer windows [Inference] |
| Rotary (RoPE) | Rotates query/key pairs by position-dependent angles so scores depend on relative offset | Used in several decoder-only models |
| Calendar/time features | Hour, weekday, month, holiday flags embedded and added | Captures seasonality known in advance |
| Time2Vec | $\mathrm{t2v}(\tau)_0 = \omega_0 \tau + \varphi_0$, $\mathrm{t2v}(\tau)_i = \sin(\omega_i \tau + \varphi_i)$ | Learnable periodic encodings; handles irregular timestamps |

#### Complexity

For $L$ tokens, model width $d$, FFN width $d_{ff}$, per encoder layer (multiply-accumulate operations, MACs):

$$\text{MACs} \approx \underbrace{4 L d^2}_{\text{Q,K,V,O projections}} + \underbrace{2 L^2 d}_{QK^\top \text{ and } AV} + \underbrace{2 L d\, d_{ff}}_{\text{FFN}}$$

Parameters per layer are approximately $4d^2 + 2 d\, d_{ff}$, independent of $L$. Attention-score memory scales as $O(h L^2)$ unless an IO-aware exact kernel (FlashAttention-style, exposed in PyTorch as `torch.nn.functional.scaled_dot_product_attention`) avoids materializing the full matrix.

**Example**

A 1-second vibration record at 20 kHz has 20,000 samples. Point-wise tokens would need $20000^2 = 4 \times 10^8$ score entries per head per layer. Non-overlapping patches of length 256 yield about 78 tokens, so roughly $78^2 \approx 6{,}000$ entries, a reduction of about four orders of magnitude, at the cost of treating each patch's internal structure through a single linear embedding.

### Transformer Encoder Block

```mermaid
flowchart TD
    IN["Token embeddings + positional encoding"] --> LN1["LayerNorm"]
    LN1 --> MHA["Multi-Head Self-Attention"]
    MHA --> ADD1(("+"))
    IN --> ADD1
    ADD1 --> LN2["LayerNorm"]
    LN2 --> FFN["Feed-Forward: Linear, GELU, Linear"]
    FFN --> ADD2(("+"))
    ADD1 --> ADD2
    ADD2 --> OUT["Block output, repeated N times"]
```

The diagram shows the **pre-LayerNorm** variant, which typically trains more stably than post-LayerNorm at depth and with small datasets [Inference]. Residual connections (the identity paths into the "+" nodes) keep gradients flowing through many layers.

### Adapting Transformers to Time Series

#### Tokenization Strategies

The choice of what a token represents is the most consequential design decision.

| Strategy | Token is | Sequence length | Strength | Limitation | Representative models |
| --- | --- | --- | --- | --- | --- |
| Point-wise | All variates at one timestep | $L$ | Simple | Single timestamps carry little local semantics; mixes variates in one embedding | Vanilla Transformer, Informer, Autoformer |
| Patch, channel-independent | $P$ consecutive steps of one variate | about $L/S$ per variate | Local context per token, far shorter sequences | No explicit cross-variable attention | PatchTST |
| Patch, channel-mixing | Patches with attention across time and variates | $(L/S) \times C$ | Models cross-variable coupling | Costlier; more overfitting risk | Crossformer |
| Variate (inverted) | Entire history of one variate | $C$ | Attention across sensors; temporal pattern learned by embedding and FFN | Embedding is a single linear map of the whole window | iTransformer |
| Value quantization | A scaled, binned value as a vocabulary symbol | $L$ | Reuses language-model architectures; categorical (probabilistic) output | Resolution limited by bins | Chronos |
| Frequency-domain | Fourier or wavelet coefficients | varies | Efficient for periodic signals | Assumes frequency-sparse structure | FEDformer |

**Patching.** With patch length $P$ and stride $S$, a window of $L$ steps (end-padded with $S$ replicated values, as in the PatchTST reference design) produces

$$N = \left\lfloor \frac{L - P}{S} \right\rfloor + 2$$

patches. Attention cost falls from $O(L^2)$ to $O\big((L/S)^2\big)$, which also permits longer lookback windows under the same budget.

#### Instance Normalization (RevIN)

**Reversible Instance Normalization** normalizes each input window per channel using its own statistics, then reverses the transform on the output. It is the standard defense against level and scale shift between training and deployment:

$$\hat{x}_{b,c,t} = \gamma_c \cdot \frac{x_{b,c,t} - \mu_{b,c}}{\sqrt{\sigma_{b,c}^2 + \epsilon}} + \beta_c, \qquad \mu_{b,c} = \frac{1}{L}\sum_{t} x_{b,c,t}$$



$$\hat{y}_{b,c,t} = \sigma_{b,c} \cdot \frac{y'_{b,c,t} - \beta_c}{\gamma_c} + \mu_{b,c}$$

RevIN handles shifts in mean and amplitude. It does not handle changes in underlying dynamics, so drift monitoring is still needed.

#### Channel Independence vs. Channel Mixing

- **Channel-independent** models share weights across variables and process each as a separate sequence. They have fewer parameters, often generalize well on small data, and handle a varying number of channels, but they cannot represent cross-sensor interactions directly.
- **Channel-mixing** models (point-wise embeddings of all sensors, variate tokens, or two-stage attention) can capture coupling such as pump speed versus pressure, at greater risk of overfitting with few assets.
- Which wins is dataset-dependent. Test both on your assets [Inference].

#### Covariates, Missing Values, and Irregular Sampling

- **Known-future covariates** (calendar, planned setpoints, production schedules) enter the decoder or are concatenated to token embeddings. **Static covariates** (machine type, line ID) are embedded once and added as context.
- **Missing values**: supply a binary observed-mask alongside values, and mask attention to unobserved tokens or replace them with a learned mask token. Imputation choices affect results, so evaluate them explicitly.
- **Irregular timestamps**: use continuous-time encodings (Time2Vec-style) of the actual timestamp, or include the elapsed time since the last observation as a feature.
- **Mixed sampling rates**: resample to a common rate, or tokenize each stream with its own patch length and project to a shared width.

#### Decoding Strategies

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Flatten head (encoder-only) | Concatenate encoder outputs, linear map to the horizon | Simple and fast; head size grows as $N \cdot d \cdot H$ |
| Autoregressive decoder | Generate one step or patch at a time, feed back | Flexible; error accumulation; slower inference |
| Generative-style decoder | Feed start tokens plus placeholders, emit the whole horizon in one pass | No feedback loop; fast |
| Cross-attention with future covariates | Decoder queries attend to encoded history and known inputs | Natural for planned operating schedules |
| Patch-wise autoregression | Output patches longer than input patches | Fewer autoregressive steps |

#### Output Heads and Losses

- **Point forecast**: MSE or MAE (MAE is more robust to outliers). Huber loss is a common compromise.
- **Quantile forecast**: the **pinball loss** for quantile level $q$,

$$\mathcal{L}_q(y, \hat{y}) = \max\big(q\,(y - \hat{y}),\; (q - 1)(y - \hat{y})\big)$$

trains a model to output prediction intervals directly.

- **Parametric distribution**: Gaussian, Student-t (heavy tails), or negative binomial (counts), trained by negative log-likelihood.
- **Categorical over bins**: cross-entropy over quantized values, sampled to produce trajectories.

### Model Families

#### Overview Table

| Model (first publication) | Core idea | Claimed attention cost | Typical role |
| --- | --- | --- | --- |
| Vanilla Transformer (2017) | Full self-attention, point-wise tokens | $O(L^2)$ | Reference baseline |
| LogSparse Transformer (2019) | Causal convolutional queries/keys, exponentially spaced attention positions | $O\big(L(\log L)^2\big)$ memory | Long-sequence forecasting |
| Temporal Fusion Transformer (2019 to 2021) | Variable selection, gating, LSTM + interpretable attention, quantile outputs | $O(L^2)$ | Interpretable multi-horizon forecasting with covariates |
| Informer (2021) | ProbSparse attention, distilling, generative decoder | $O(L \log L)$ | Long-horizon forecasting |
| Autoformer (2021) | Series decomposition, auto-correlation mechanism | $O(L \log L)$ | Periodic series |
| FEDformer (2022) | Frequency-enhanced blocks, seasonal-trend decomposition | roughly linear | Periodic series |
| Pyraformer (2022) | Pyramidal multi-resolution attention graph | $O(L)$ | Very long sequences |
| Anomaly Transformer (2022) | Association discrepancy between prior and series attention | $O(L^2)$ | Anomaly detection |
| TranAD (2022) | Transformer with adversarial two-phase training | $O(L^2)$ | Multivariate anomaly detection |
| Crossformer (2023) | Two-stage attention across time and variates | segment-based | Multivariate coupling |
| PatchTST (2023) | Patching, channel independence | $O\big((L/S)^2\big)$ | Strong general forecasting baseline |
| iTransformer (2024) | Attention over variate tokens | $O(C^2)$ | Many correlated sensors |

Complexities are those claimed by the original authors. Constant factors and hardware behavior vary, so benchmark on the target device [Unverified for any specific deployment].

#### Sparse and Efficient Attention

**ProbSparse attention (Informer)** observes that attention scores are often dominated by a few query-key pairs. It scores each query by a sparsity measurement

$$M(q_i, K) = \max_j \frac{q_i k_j^\top}{\sqrt{d}} - \frac{1}{L}\sum_{j=1}^{L} \frac{q_i k_j^\top}{\sqrt{d}}$$

and computes full attention only for the top $u = c \ln L$ queries, using mean values for the rest. A "distilling" step halves the sequence length between layers.

**Generic efficient variants** include low-rank projection of keys and values (Linformer-style), kernelized linear attention, and local-window or dilated attention. Their accuracy-versus-speed trade-offs are task-dependent. Exact attention with an IO-aware kernel is often fast enough at the short token counts produced by patching.

#### Decomposition and Frequency-Domain Models

**Series decomposition (Autoformer)** splits a series into trend and seasonal parts with a moving average:

$$X_{\text{trend}} = \operatorname{AvgPool}\big(\operatorname{Pad}(X)\big), \qquad X_{\text{seasonal}} = X - X_{\text{trend}}$$

and applies the split inside every block. The **auto-correlation mechanism** replaces point-wise dot-product attention by period-based dependency discovery. The autocorrelation function is computed efficiently via the Wiener-Khinchin relation:

$$R_{xx}(\tau) = \mathcal{F}^{-1}\!\big(\mathcal{F}(x)\,\overline{\mathcal{F}(x)}\big)(\tau)$$

Only the top-$k$ lags are retained, and shifted copies of the values at those lags are aggregated, weighted by softmax over correlation scores. **FEDformer** performs attention-like mixing on a selected subset of Fourier or wavelet modes. These designs inject a strong periodicity prior, which helps for cyclic processes (shift patterns, daily load) and may hurt for aperiodic, regime-switching behavior [Inference].

#### PatchTST and iTransformer

**PatchTST** combines patching (local semantic tokens, shorter sequences) with channel independence and instance normalization. A common argument for it is that individual timestamps carry little semantic information on their own, while patches resemble words or sub-words in language. Longer lookback windows usually help patch-based models, in contrast to several earlier Transformer forecasters whose accuracy stagnated or degraded as the lookback grew [Inference].

**iTransformer** "inverts" the roles of the components: each variable's whole history is embedded into one token, attention runs across variable tokens (an attention map of size $C \times C$), and the feed-forward network operates per variable token to learn temporal patterns. It suits settings with many interrelated sensors and flexible lookback length.

#### Temporal Fusion Transformer

The **Temporal Fusion Transformer (TFT)** targets multi-horizon forecasting with heterogeneous inputs (static, observed-past, known-future). Its components:

- **Gated Residual Networks (GRNs)** that can suppress unneeded nonlinear processing:

$$\operatorname{GRN}(a, c) = \operatorname{LayerNorm}\big(a + \operatorname{GLU}(\eta_1)\big), \quad \eta_1 = W_1 \eta_2 + b_1, \quad \eta_2 = \operatorname{ELU}(W_2 a + W_3 c + b_2)$$

- **Variable selection networks** producing learned per-variable weights per timestep.
- An **LSTM encoder-decoder** for local sequence processing, followed by **interpretable multi-head attention** (value projections shared across heads, so averaged weights can be read as temporal importance).
- **Quantile outputs** for prediction intervals.

TFT is a pragmatic choice when covariates matter and stakeholders need a degree of interpretability. It is heavier than PatchTST-style models.

#### Transformers for Anomaly Detection

- **Reconstruction-based**: an encoder reconstructs the window (optionally with masked patches). Large reconstruction error flags anomalies.
- **Forecast-residual**: forecast the next steps, then score deviation between prediction and measurement.
- **Association-based (Anomaly Transformer)**: compares the learned series-association (attention weights) with a Gaussian prior-association. Normal points associate with neighbors, while anomalies tend to associate with little else.
- **Evaluation caveat**: the "point-adjust" protocol (counting an entire anomalous segment as detected if a single point is flagged) inflates F1 scores and has been shown to overstate performance [Unverified for individual published numbers]. Report event-level metrics (detection delay, false alarms per day) and compare against trivial baselines.

#### Time-Series Foundation Models

Large pretrained models aim to forecast new series zero-shot or with light fine-tuning.

| Model family | Design | Notes |
| --- | --- | --- |
| Chronos | Mean-scale and quantize values into a vocabulary, train a T5-style language model, sample trajectories | Probabilistic by sampling; newer variants exist [Unverified] |
| TimesFM | Decoder-only Transformer over patches, output patches longer than input patches | Fewer autoregressive steps |
| Moirai | Masked-encoder with any-variate attention and multiple patch sizes | Handles arbitrary numbers of variates |
| Lag-Llama | Decoder-only with lag features, Student-t output | Probabilistic univariate forecasting |
| MOMENT | Masked-reconstruction pretraining, supports multiple tasks | Forecasting, imputation, classification, anomaly detection |
| TimeGPT | Hosted commercial API | Sends data to a vendor; assess confidentiality |

Model names, sizes, checkpoints, and benchmark results change quickly [Unverified]. Check current documentation before use. Zero-shot performance on high-frequency vibration or domain-specific process signals with unusual statistics may be weaker than a small supervised model [Inference], so always benchmark against a locally trained baseline.

#### Linear Baselines

A key finding in the literature (Zeng et al., "Are Transformers Effective for Time Series Forecasting?") is that single-layer linear models, including **DLinear** (a linear layer applied to trend and remainder components after moving-average decomposition), matched or beat several then-current Transformer forecasters on standard long-horizon benchmarks. The practical lesson is to include a linear baseline, a seasonal-naive baseline, and a gradient-boosted model on lag features in every evaluation.

### Example: PatchTST-Style Forecaster

**Example**

The following model implements RevIN, patching, channel-independent encoding, and a flatten head. It forecasts $H=96$ steps from $L=336$ steps of $C=21$ sensors.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import Dataset, DataLoader


class RevIN(nn.Module):
    """Reversible instance normalization over the time axis. Input: (B, L, C)."""

    def __init__(self, n_channels, eps=1e-5, affine=True):
        super().__init__()
        self.eps, self.affine = eps, affine
        if affine:
            self.gamma = nn.Parameter(torch.ones(n_channels))
            self.beta = nn.Parameter(torch.zeros(n_channels))
        self._mean = None
        self._std = None

    def forward(self, x, mode):
        if mode == "norm":
            self._mean = x.mean(dim=1, keepdim=True).detach()
            self._std = torch.sqrt(x.var(dim=1, keepdim=True, unbiased=False) + self.eps).detach()
            x = (x - self._mean) / self._std
            return x * self.gamma + self.beta if self.affine else x
        if mode == "denorm":
            if self.affine:
                x = (x - self.beta) / (self.gamma + self.eps * self.eps)
            return x * self._std + self._mean
        raise ValueError(mode)


class PatchTSTLite(nn.Module):
    def __init__(self, n_channels, context_len=336, horizon=96, patch_len=16, stride=8,
                 d_model=128, n_heads=8, n_layers=3, d_ff=256, dropout=0.1):
        super().__init__()
        self.patch_len, self.stride = patch_len, stride
        self.n_patches = (context_len - patch_len) // stride + 2
        self.revin = RevIN(n_channels)
        self.pad = nn.ReplicationPad1d((0, stride))
        self.embed = nn.Linear(patch_len, d_model)
        self.pos = nn.Parameter(torch.randn(1, self.n_patches, d_model) * 0.02)
        layer = nn.TransformerEncoderLayer(
            d_model, n_heads, d_ff, dropout, activation="gelu",
            batch_first=True, norm_first=True,
        )
        self.encoder = nn.TransformerEncoder(layer, n_layers, enable_nested_tensor=False)
        self.norm = nn.LayerNorm(d_model)
        self.head = nn.Sequential(
            nn.Flatten(start_dim=-2), nn.Dropout(dropout),
            nn.Linear(self.n_patches * d_model, horizon),
        )

    def forward(self, x):                                   # x: (B, L, C)
        B, L, C = x.shape
        x = self.revin(x, "norm").permute(0, 2, 1)          # (B, C, L)
        x = self.pad(x)                                     # (B, C, L + stride)
        x = x.unfold(-1, self.patch_len, self.stride)       # (B, C, N, P)
        x = x.reshape(B * C, self.n_patches, self.patch_len)
        z = self.norm(self.encoder(self.embed(x) + self.pos))   # (B*C, N, D)
        y = self.head(z).reshape(B, C, -1).permute(0, 2, 1)     # (B, H, C)
        return self.revin(y, "denorm")


class WindowDataset(Dataset):
    """series: float array (T, C) scaled with TRAIN-only statistics."""

    def __init__(self, series, context_len, horizon, stride=1):
        self.x = torch.tensor(series, dtype=torch.float32)
        self.L, self.H = context_len, horizon
        self.idx = list(range(0, len(series) - context_len - horizon + 1, stride))

    def __len__(self):
        return len(self.idx)

    def __getitem__(self, i):
        s = self.idx[i]
        return self.x[s:s + self.L], self.x[s + self.L:s + self.L + self.H]


def chrono_split(series, ratios=(0.7, 0.1, 0.2), context_len=336):
    """Chronological split. Val/test windows may reuse earlier data as CONTEXT only."""
    T = len(series)
    a, b = int(T * ratios[0]), int(T * (ratios[0] + ratios[1]))
    return series[:a], series[a - context_len:b], series[b - context_len:]


def fit(model, train_ds, val_ds, epochs=30, lr=1e-3, device=None):
    device = device or torch.device("cuda" if torch.cuda.is_available() else "cpu")
    model.to(device)
    tr = DataLoader(train_ds, batch_size=64, shuffle=True, drop_last=True)
    va = DataLoader(val_ds, batch_size=256, shuffle=False)       # never drop_last on eval
    opt = torch.optim.AdamW(model.parameters(), lr=lr, weight_decay=1e-2)
    sched = torch.optim.lr_scheduler.OneCycleLR(opt, max_lr=lr, epochs=epochs, steps_per_epoch=len(tr))
    best, best_state = float("inf"), None

    for epoch in range(epochs):
        model.train()
        for x, y in tr:
            x, y = x.to(device), y.to(device)
            opt.zero_grad(set_to_none=True)
            loss = F.mse_loss(model(x), y)
            loss.backward()
            nn.utils.clip_grad_norm_(model.parameters(), 1.0)
            opt.step()
            sched.step()

        model.eval()
        se, ae, n = 0.0, 0.0, 0
        with torch.no_grad():
            for x, y in va:
                x, y = x.to(device), y.to(device)
                err = model(x) - y
                se += err.pow(2).sum().item()
                ae += err.abs().sum().item()
                n += err.numel()
        mse = se / n
        print(f"epoch={epoch + 1} val_mse={mse:.4f} val_mae={ae / n:.4f}")
        if mse < best:
            best = mse
            best_state = {k: v.detach().clone() for k, v in model.state_dict().items()}

    model.load_state_dict(best_state)
    return model
```

**Output**

Illustrative shape trace for $B=64$, $L=336$, $C=21$, $P=16$, $S=8$, $d=128$, $H=96$ (the model has roughly 0.92 million trainable parameters):

```plaintext
input                            (64, 336, 21)
RevIN norm, permute              (64, 21, 336)
replication pad (end, +8)        (64, 21, 344)
unfold(P=16, S=8)                (64, 21, 42, 16)
merge batch and channel          (1344, 42, 16)
linear embed + positional        (1344, 42, 128)
encoder x3 + LayerNorm           (1344, 42, 128)
flatten + linear head            (1344, 96)
unmerge, permute, RevIN denorm   (64, 96, 21)
```

Approximate cost per encoder layer per channel with $N=42$, $d=128$, $d_{ff}=256$: projections $\approx 2.75$M MACs, attention $\approx 0.45$M, FFN $\approx 2.75$M, about 6.0M MACs in total. Channel independence multiplies inference cost by $C$.

**Key Points**

- Fit the scaler on the training segment only. Validation and test windows may borrow earlier data as context, but their targets must never be seen in training.
- Do not drop the last incomplete batch when evaluating. Dropping it silently changes the test set and can bias model comparisons.
- `RevIN` stores window statistics on the module between the `norm` and `denorm` calls, so use one instance per forward pass sequence and do not call the same module concurrently from multiple threads.

### Example: Inverted (Variate-Token) Encoder

**Example**

Each sensor's entire window becomes one token. Attention then operates over sensors, and the attention map is a $C \times C$ matrix.

```python
import torch
import torch.nn as nn


class InvertedEncoder(nn.Module):
    def __init__(self, context_len, horizon, d_model=256, n_heads=8, n_layers=3,
                 d_ff=512, dropout=0.1):
        super().__init__()
        self.embed = nn.Linear(context_len, d_model)       # whole history -> one token
        layer = nn.TransformerEncoderLayer(
            d_model, n_heads, d_ff, dropout, activation="gelu",
            batch_first=True, norm_first=True,
        )
        self.encoder = nn.TransformerEncoder(layer, n_layers, enable_nested_tensor=False)
        self.proj = nn.Linear(d_model, horizon)

    def forward(self, x):                                   # x: (B, L, C)
        mu = x.mean(dim=1, keepdim=True)
        sd = x.std(dim=1, keepdim=True, unbiased=False) + 1e-5
        x = (x - mu) / sd
        tokens = self.embed(x.transpose(1, 2))              # (B, C, D)
        z = self.encoder(tokens)                            # attention across variates
        y = self.proj(z).transpose(1, 2)                    # (B, H, C)
        return y * sd + mu
```

The model accepts any context length fixed at construction, and a different number of sensors at inference only if the architecture is not tied to learned per-sensor embeddings (here it is not). Add a learned sensor-ID embedding to the tokens if sensor identity matters.

**Key Points**

- Attention weights between sensor tokens are a convenient diagnostic of learned coupling, but they are not guaranteed to reflect causal relationships [Inference].
- With a large $C$ (hundreds of sensors), the $C \times C$ attention map becomes the cost driver, and grouping sensors by subsystem is a practical remedy.

### Example: Masked-Patch Anomaly Detector

**Example**

Train on normal data only. The model reconstructs hidden patches from visible context, and anomalous patches reconstruct poorly.

```python
import torch
import torch.nn as nn


class MaskedPatchAE(nn.Module):
    def __init__(self, n_channels, window=128, patch_len=8, d_model=64, n_heads=4,
                 n_layers=2, dropout=0.1):
        super().__init__()
        assert window % patch_len == 0
        self.patch_len, self.n_patches = patch_len, window // patch_len
        self.embed = nn.Linear(patch_len * n_channels, d_model)
        self.mask_token = nn.Parameter(torch.zeros(1, 1, d_model))
        self.pos = nn.Parameter(torch.randn(1, self.n_patches, d_model) * 0.02)
        layer = nn.TransformerEncoderLayer(
            d_model, n_heads, 4 * d_model, dropout, activation="gelu",
            batch_first=True, norm_first=True,
        )
        self.encoder = nn.TransformerEncoder(layer, n_layers, enable_nested_tensor=False)
        self.out = nn.Linear(d_model, patch_len * n_channels)

    def reconstruct(self, x, mask):                         # x: (B, T, C); mask: (B, N) bool, True = hidden
        B, T, C = x.shape
        tokens = self.embed(x.reshape(B, self.n_patches, self.patch_len * C))
        tokens = torch.where(mask.unsqueeze(-1), self.mask_token.expand_as(tokens), tokens)
        z = self.encoder(tokens + self.pos)
        return self.out(z).reshape(B, T, C)


def train_step(model, x, opt, mask_ratio=0.4):
    B, N = x.size(0), model.n_patches
    mask = torch.rand(B, N, device=x.device) < mask_ratio
    rec = model.reconstruct(x, mask)
    err = ((rec - x) ** 2).reshape(B, N, -1).mean(-1)       # per-patch error (B, N)
    loss = (err * mask).sum() / mask.sum().clamp(min=1)     # loss on hidden patches only
    opt.zero_grad(set_to_none=True)
    loss.backward()
    nn.utils.clip_grad_norm_(model.parameters(), 1.0)
    opt.step()
    return loss.item()


@torch.no_grad()
def anomaly_score(model, x):
    """Two complementary masks (even/odd patches) so every patch is scored while hidden."""
    model.eval()
    B, N = x.size(0), model.n_patches
    errs = torch.zeros(B, N, device=x.device)
    for parity in (0, 1):
        m = (torch.arange(N, device=x.device) % 2 == parity).unsqueeze(0).expand(B, N)
        rec = model.reconstruct(x, m)
        e = ((rec - x) ** 2).reshape(B, N, -1).mean(-1)
        errs = torch.where(m, e, errs)
    return errs.max(dim=1).values                           # one score per window

# threshold = torch.quantile(anomaly_score(model, normal_val_windows), 0.995)
# alarm = anomaly_score(model, new_windows) > threshold
```

**Key Points**

- Calibrate the threshold on held-out normal data that spans operating conditions, shifts, and ambient temperatures.
- Require several consecutive windows above the threshold (debouncing) before alarming, and track false alarms per day as a primary operational metric.
- Evaluate on labeled events with event-level metrics rather than the point-adjust protocol.

### Example: Zero-Shot Forecasting with a Pretrained Model

**Example**

```python
import torch
from chronos import ChronosPipeline   # pip install chronos-forecasting (API and model names can change)

pipeline = ChronosPipeline.from_pretrained(
    "amazon/chronos-t5-small", device_map="cpu", torch_dtype=torch.float32,
)
context = torch.tensor(history, dtype=torch.float32)             # 1D tensor of past observations
samples = pipeline.predict(context, prediction_length=24, num_samples=20)   # (1, 20, 24)
q10, q50, q90 = torch.quantile(samples[0], torch.tensor([0.1, 0.5, 0.9]), dim=0)
```

Check the current package documentation for supported checkpoints and call signatures before relying on this snippet [Unverified]. Compare the zero-shot result against a seasonal-naive baseline and a locally trained model on a held-out period before adopting it.

### Training Practice

| Hyperparameter | Typical starting point | Notes (behavior varies by task and dataset) |
| --- | --- | --- |
| Optimizer | AdamW | Robust default; weight decay around $10^{-2}$ |
| Learning rate | $10^{-3}$ to $10^{-4}$ | Warmup plus cosine or OneCycle schedule |
| Model width $d$ | 64 to 256 | Small data favors small models |
| Layers | 2 to 4 | Deeper stacks often add little on sensor data [Inference] |
| Heads | 4 to 8 | Keep $d/h \geq 16$ |
| Dropout | 0.1 to 0.3 | Also regularizes attention weights |
| Patch length / stride | 8 to 64 / half the patch | Match the physical timescale of the pattern of interest |
| Lookback window | 2 to 5 times the dominant period | Longer lookbacks help patch models more than point-wise ones [Inference] |
| Gradient clipping | Norm 1.0 | Cheap insurance against loss spikes |
| Batch size | 32 to 256 | Channel independence multiplies the effective batch by $C$ |
| Early stopping | Patience 5 to 10 epochs | On validation error from a chronological split |

**Regularization and Data Practices**

- **Augmentation**: use physically plausible transforms only: jitter at realistic sensor noise, small amplitude scaling, window cropping, and mixing in real background noise. Avoid time reversal or arbitrary warping unless the physics permits it.
- **Masked pretraining**: pretraining on unlabeled plant data with random patch masking and then fine-tuning on scarce labels is an effective use of the large volumes of unlabeled history typical in industry [Inference].
- **Multi-asset training**: pooling similar machines gives more data. Provide an asset-ID embedding to separate machine-specific offsets.
- **Warm starts and fine-tuning**: when starting from a pretrained checkpoint, use a learning rate roughly 10 times smaller than for training from scratch, and freeze embeddings first if data is very limited.

### Evaluation

**Forecasting metrics**

$$\text{MAE} = \frac{1}{N}\sum_{i=1}^{N}\lvert y_i - \hat{y}_i \rvert, \qquad \text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}(y_i - \hat{y}_i)^2}$$



$$\text{MASE} = \frac{\text{MAE}_{\text{model}}}{\frac{1}{T-m}\sum_{t=m+1}^{T}\lvert y_t - y_{t-m}\rvert}, \qquad \text{sMAPE} = \frac{100}{N}\sum_{i=1}^{N}\frac{2\,\lvert y_i - \hat{y}_i\rvert}{\lvert y_i \rvert + \lvert \hat{y}_i \rvert}$$

**MASE** scales the error by an in-sample (seasonal-)naive forecast with seasonal period $m$ (use $m=1$ for non-seasonal data), so values below 1 beat the naive baseline and series of different scales are comparable. Avoid MAPE and sMAPE near zero.

For probabilistic forecasts, report the average pinball loss across quantile levels (related to CRPS) and **empirical coverage**: the fraction of observations that fall inside a nominal 80% interval should be close to 0.80.

**Evaluation protocol**

- **Chronological splits** with a **rolling-origin** (walk-forward) evaluation: repeatedly forecast from successive origins and average the error. A single split can be dominated by one regime.
- **Split by asset** for RUL and fault models to test generalization to unseen machines. Randomly shuffling overlapping windows leaks near-duplicates between train and test and inflates results.
- **Baselines to always include**: persistence, seasonal-naive, a linear model (DLinear-style), and gradient boosting on lag and calendar features.
- **Horizon-wise reporting**: error versus horizon reveals whether the model is useful at the horizon the maintenance or control process needs.
- **Cost-based thresholds** for detection tasks: pick the operating point from the costs of missed events versus false alarms.
- **Reproducibility**: report seeds, lookback, normalization, and whether the last test batch was kept. Differences between published Transformer forecasters are sometimes within seed-to-seed variance [Inference].

### Interpretability

- **Attention maps**: show where the model attends (lags, periods, or sensors). They are diagnostic aids, and attention weights alone are not reliable causal explanations [Inference].
- **TFT variable-selection weights** give per-variable and per-timestep importance and are easier to defend than raw attention.
- **Gradient-based and occlusion attributions** (integrated gradients, patch masking) test sensitivity to specific sensors or time spans.
- **Sanity checks**: confirm that perturbing a sensor judged unimportant does not change predictions, and that attention does not simply track edge or padding artifacts.

### Deployment in Cyber-Physical Systems

#### Sizing and Latency

Estimate per-inference cost with the complexity formula above. For $C$ channel-independent sequences of $N$ tokens through $n_\ell$ layers:

$$\text{MACs}_{\text{total}} \approx C \cdot n_\ell \left(4 N d^2 + 2 N^2 d + 2 N d\, d_{ff}\right) + \text{embedding and head}$$

Inference must be scheduled so that capture, preprocessing, inference, and decision all fit inside the control or alarm deadline. For streaming use, the forecast refresh interval is typically one hop (a few samples or one patch), not one sample, which amortizes the cost of re-encoding the window.

#### Edge Architecture

```mermaid
flowchart LR
    subgraph Field["Field Level"]
        SEN["Sensors / PLC tags"]
        ADV["Advisory output: alarm, setpoint suggestion"]
    end
    subgraph Edge["Edge Node"]
        BUF["Ring buffer + resampler + gap handling"]
        PRE["Scaler + validity checks + patching"]
        TRF["Transformer inference: ONNX Runtime / TensorRT"]
        DEC["Threshold + debounce + confidence gate"]
    end
    subgraph Plant["Plant / Cloud Level"]
        BRK["MQTT / OPC UA broker"]
        LAKE["Time-series store"]
        RET["Retraining + evaluation gate"]
        REG["Model registry"]
    end
    SEN --> BUF --> PRE --> TRF --> DEC
    DEC --> ADV
    DEC --> BRK --> LAKE --> RET --> REG
    REG -->|"signed model update"| TRF
```

#### Rolling-Window Inference

```python
from collections import deque
import numpy as np
import torch


class RollingForecaster:
    def __init__(self, model, scaler_mean, scaler_std, context_len, hop=8, device="cpu"):
        self.model = model.eval().to(device)
        self.mean, self.std = scaler_mean, scaler_std
        self.buf = deque(maxlen=context_len)
        self.hop, self.device, self._since = hop, device, 0

    def push(self, sample):                                  # sample: (C,) raw sensor vector
        self.buf.append(sample)
        self._since += 1

    @torch.inference_mode()
    def maybe_predict(self):
        if len(self.buf) < self.buf.maxlen or self._since < self.hop:
            return None
        self._since = 0
        window = (np.stack(self.buf) - self.mean) / self.std
        x = torch.tensor(window, dtype=torch.float32, device=self.device).unsqueeze(0)
        y = self.model(x)[0].cpu().numpy()                    # (H, C), scaled units
        return y * self.std + self.mean
```

Encoder-only models re-process the whole window per refresh. Decoder-only models can instead use a **key-value cache**, which makes each new token cost $O(L)$ attention work with cache memory proportional to $L \cdot n_\ell \cdot d$, at the price of fixed-state management.

#### Export and Optimization

```python
import numpy as np
import torch
import onnxruntime as ort

model.eval()
dummy = torch.randn(1, 336, 21)
torch.onnx.export(
    model, dummy, "forecaster.onnx",
    input_names=["window"], output_names=["forecast"],
    dynamic_axes={"window": {0: "batch"}, "forecast": {0: "batch"}},
    opset_version=17,
)

sess = ort.InferenceSession("forecaster.onnx", providers=["CPUExecutionProvider"])
onnx_out = sess.run(["forecast"], {"window": dummy.numpy()})[0]
with torch.no_grad():
    torch_out = model(dummy).numpy()
print("max abs diff:", np.abs(onnx_out - torch_out).max())   # confirm numerical parity before deployment
```

| Concern | Guidance |
| --- | --- |
| Precision | FP16/BF16 usually works. Check softmax and LayerNorm stability. |
| INT8 quantization | Attention and LayerNorm are more sensitive than convolutions. Validate error per horizon and per channel on a calibration set [Inference]. |
| Operator support | Some accelerators handle attention less efficiently than matrix products or convolutions. Verify support and fused-attention availability in the target runtime version. |
| Memory | Attention scores scale as $O(h N^2)$. Patching, shorter windows, and fused kernels keep memory bounded. |
| Distillation | A small student trained to mimic a large teacher can recover most accuracy at far lower cost [Inference]. |
| Sampling-rate changes | A change in rate changes the physical meaning of every patch, so retrain or resample consistently. |
| Time alignment | Align multi-sensor timestamps before windowing, since clock skew degrades cross-variable models. |

Measured latency and speedups depend on hardware, batch size, sequence length, and runtime version. Benchmark on the target device.

#### Operational Practice

- **Shadow mode**: log predictions without acting on them before enabling any automated response.
- **Drift monitoring**: track input statistics, residual error, prediction-interval coverage, and attention or embedding statistics. Sensor aging, recalibration, and process changes shift all of them.
- **Retraining criteria**: define triggers (drift score, new failure labels, maintenance events) and a validation gate before promoting a model.
- **Governance**: version the model, scaler, patching parameters, normalization, and thresholds as a single unit.
- **Confidentiality**: if hosted foundation-model APIs are used, assess what operational data leaves the plant network.

### Robustness and Safety

- **Input validation**: reject physically implausible values, stuck sensors, spikes, and timestamp gaps before inference. A forecaster fed a frozen sensor can produce confident but meaningless output.
- **Distribution shift**: RevIN absorbs level and scale shifts but not changes in dynamics, product mix, or operating regime. Test on held-out machines and regimes.
- **Uncertainty**: prefer models that output intervals (quantile or distributional heads, ensembles). Check coverage on recent data, since miscalibrated intervals give false assurance.
- **Out-of-distribution inputs**: reconstruction error, ensemble disagreement, and embedding-distance scores can flag windows unlike the training data. Their effectiveness varies by dataset [Unverified for any specific plant deployment].
- **Adversarial and security considerations**: networked inference endpoints and model update channels are an attack surface, so authenticate updates and data channels.
- **Functional safety**: a Transformer is hard to verify exhaustively. Keep outputs advisory unless validated, and for safety-relevant functions pair them with independent deterministic safeguards in line with applicable standards (for example, IEC 61508 or ISO 13849).

### Choosing a Model

| Situation | Reasonable starting point |
| --- | --- |
| Small dataset, a few sensors, one horizon | Linear baseline or gradient boosting on lag features first, then a small patch Transformer |
| Many assets with similar behavior, medium data | Channel-independent patch Transformer with RevIN and an asset embedding |
| Dozens to hundreds of coupled sensors | Variate-token (inverted) or channel-mixing model, plus a channel-independent baseline |
| Known-future covariates and need for interpretability | Temporal Fusion Transformer |
| Strongly periodic process (daily or shift cycles) | Decomposition or frequency-domain model, plus a seasonal-naive baseline |
| Very long raw signals (kHz vibration) | Patching or strided convolutional front end before attention |
| Rare failures, mostly unlabeled data | Masked-patch pretraining with a small supervised head, or reconstruction-based anomaly detection |
| Brand-new asset with almost no history | Zero-shot foundation model, followed by local fine-tuning as data accumulates |
| Tight edge latency and memory limits | Small patch model, 1D CNN/TCN, or GRU as alternatives, benchmarked on device |

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Overlapping-window leakage | Excellent validation, poor field accuracy | Split chronologically and by asset |
| Scaler fit on all data | Optimistic test results | Fit on the training segment only, ship the scaler |
| No instance normalization | Large errors after level or amplitude shifts | Use RevIN or per-window normalization |
| Point-wise tokens on long windows | Memory blowups, no gain from longer lookback | Patch, or use a front-end downsampler |
| Missing positional information | Model ignores order | Add positional or temporal encodings |
| Forgetting `model.eval()` | Dropout active at inference, noisy output | Always switch modes and test determinism |
| Dropping the last test batch | Biased benchmark comparison | Evaluate on every window |
| Comparing only against other deep models | Overstated benefit | Include persistence, seasonal-naive, linear, and boosted baselines |
| Point-adjust anomaly scoring | Inflated F1 | Use event-level metrics and delay/false-alarm rates |
| Trusting attention maps as explanations | Spurious conclusions | Corroborate with attribution and perturbation tests |
| Zero-shot model on out-of-domain signals | Poor accuracy on vibration or process data | Benchmark against a local model, fine-tune |
| Overconfident intervals | Under-covered actual outcomes | Check empirical coverage, recalibrate |
| Train/serve preprocessing mismatch | Accuracy collapse after export | Share one preprocessing module, test parity on the exported model |
| Carrying a stale threshold | Alarm rate drifts over months | Recalibrate on a schedule, monitor false-alarm rate |

**Conclusion**

Transformers bring direct pairwise interaction between any two positions to time series, but their $O(L^2)$ cost and indifference to order mean that tokenization, positional information, and normalization define their usefulness. Patching, variate tokens, and instance normalization turned weak early forecasters into competitive models, while sparse, decomposition, and frequency-domain designs target long or strongly periodic series, and pretrained foundation models offer zero-shot starts for data-poor assets. In Industry 4.0 settings, success depends on benchmarking against simple baselines, leakage-free chronological and per-asset evaluation, calibrated uncertainty, and edge-aware deployment with drift monitoring and fail-safe behavior.

**Next Steps**

- Reproduce the patch Transformer on a public multivariate dataset and compare it against persistence, seasonal-naive, a linear model, and gradient boosting under a rolling-origin evaluation.
- Compare channel-independent, patch-mixing, and variate-token variants on a multi-sensor asset set, and measure the effect of lookback length.
- Export the best model to ONNX, benchmark FP32, FP16, and INT8 on the target edge device, and run it in shadow mode with a coverage and drift dashboard.

**Related Topics**

- Positional Encodings for Sequences (Sinusoidal, Relative, ALiBi, Rotary)
- Efficient Attention Mechanisms (Sparse, Linear, FlashAttention-Style Kernels)
- Temporal Convolutional Networks and Dilated Causal Convolutions
- State-Space Models for Sequence Modeling
- Self-Supervised Pretraining for Time Series (Masked Reconstruction, Contrastive Learning)
- Time-Series Foundation Models and Fine-Tuning Strategies
- Probabilistic Forecasting and Conformal Prediction
- Anomaly Detection in Multivariate Time Series
- Predictive Maintenance and Remaining Useful Life Estimation
- Explainability for Sequence Models (Attention Analysis, Integrated Gradients)
- Model Compression for Edge AI (Quantization, Pruning, Distillation)
- MLOps for CPS: Drift Monitoring, Shadow Deployment, Model Registries