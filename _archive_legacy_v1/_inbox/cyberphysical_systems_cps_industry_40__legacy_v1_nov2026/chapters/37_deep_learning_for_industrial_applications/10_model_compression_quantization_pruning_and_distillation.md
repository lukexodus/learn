## Model Compression: Quantization, Pruning, and Distillation


Industrial AI models often run where cloud-scale resources do not exist: microcontrollers on sensor nodes, gateways in control cabinets, embedded SoCs in cameras and robots, and on-premises servers with hard data-sovereignty rules. **Model compression** is the set of techniques that shrinks a trained network (memory, compute, energy, latency) while keeping task quality acceptable. This reference covers the three core families and how to combine, validate, and deploy them. The tooling landscape changes quickly, so version-specific details reflect sources retrieved in October 2026.

---

### 1. Why Compress: A Concrete Starting Point

**Example:** A line-scan camera delivers 60 frames per second to an edge gateway. The frame period is $1000/60\approx16.7$ ms, and pre-processing, post-processing, and I/O consume about 3 ms. The inference budget is therefore roughly 13 ms at the *worst case* (p99), not on average. A second node, a battery-powered vibration sensor with a Cortex-M-class MCU, has a few hundred KB of RAM and must run for months on a battery.

Compression targets these budgets:

| Budget | What it limits | Typical symptom when exceeded |
| --- | --- | --- |
| Flash / storage | Model file size | Model does not fit on the device or in the OTA update |
| RAM / activation memory | Peak working memory | Out-of-memory, or slow swapping |
| Latency (p50 and p99) | Real-time deadline | Missed frames or control cycles |
| Energy per inference | Battery life, thermal limits | Throttling, short sensor lifetime |
| Throughput / cost | Inferences per server or per dollar | Over-provisioned hardware |

**Key point:** Compression is a trade-off against a measurable budget, not a goal in itself. Every technique below should be judged by on-target measurements.

---

### 2. Prerequisites

We need these concepts first because every compression method is a manipulation of them. If one is shaky, the later material will feel arbitrary.

| Prerequisite | Why it comes first | 30-second refresher |
| --- | --- | --- |
| Numeric formats | Quantization changes the format of weights and activations | FP32 uses 32 bits per value; FP16/BF16 use 16; INT8 uses 8 and represents 256 integers. Fewer bits means fewer bytes and cheaper arithmetic, but less resolution. |
| Multiply-accumulate (MAC) operations | Compute cost is counted in MACs | A dense layer computes $y=Wx+b$ as many MACs; a convolution reuses a small kernel across positions. |
| Memory-bound vs. compute-bound | Explains why fewer bytes can speed up inference | At batch size 1, many layers wait on memory reads, not arithmetic, so shrinking weights can cut latency even without faster math. |
| Logits and softmax | Distillation transfers logits | A classifier outputs raw scores (logits); softmax converts them to probabilities. |
| Training vs. inference | QAT and pruning fine-tune weights; PTQ does not | Training updates weights via gradients; inference only runs the forward pass. |
| Calibration data | PTQ estimates value ranges from samples | A small, representative dataset passed through the model to record activation ranges. |
| Hardware support | A compressed model is only faster if the target accelerates its format | Examples: integer dot-product units, sparse tensor cores, NPUs. |

**Worked arithmetic (parameter memory):** A 25M-parameter model needs $25\times10^6\times4$ B $=100$ MB in FP32, 50 MB in FP16, 25 MB in INT8, and about 12.5 MB at 4 bits (plus scale overhead).

**Worked arithmetic (convolution cost):** A 3×3 convolution with 64 input channels, 128 output channels, and a 56×56 output map has $128\cdot64\cdot9=73{,}728$ weights and $73{,}728\times56\times56=231{,}211{,}008$ MACs, about 231M MACs for one layer.

**Worked arithmetic (memory-bound latency, illustrative):** If an embedded SoC streams weights at 25 GB/s (a hypothetical figure), reading 100 MB of FP32 weights costs $100\text{ MB}/25\text{ GB/s}=4$ ms, and 25 MB of INT8 weights costs 1 ms, before any compute.

---

### 3. The Compression Toolbox at a Glance

| Family | What changes | Retraining needed? | Hardware dependence | Main risk |
| --- | --- | --- | --- | --- |
| Quantization | Bits per weight/activation | No (PTQ) or short fine-tune (QAT) | High: needs target kernels for the format | Outliers, sensitive layers, simulation vs. real-kernel mismatch |
| Pruning | Number of weights or structures | Yes, fine-tuning is almost always required | High for unstructured; low for structured | No speedup from unstructured sparsity on dense hardware |
| Distillation | Architecture (student is a new, smaller model) | Yes, trains the student | Low | Capacity gap; inherits teacher errors |

```mermaid
flowchart TD
    MC["Model compression"] --> Q["Quantization: fewer bits per value"]
    MC --> P["Pruning: fewer weights or structures"]
    MC --> D["Distillation: smaller student learns from teacher"]
    MC --> O["Related: low-rank, clustering, efficient architectures"]
    Q --> Q1["PTQ: calibrate, no training"]
    Q --> Q2["QAT: simulate rounding while training"]
    Q --> Q3["Formats: INT8, INT4, FP8, FP4"]
    P --> P1["Unstructured: individual weights"]
    P --> P2["Semi-structured: N:M such as 2:4"]
    P --> P3["Structured: channels, heads, layers"]
    D --> D1["Response-based: match logits"]
    D --> D2["Feature-based: match hidden layers"]
    D --> D3["Relation-based: match similarities"]
```

A typical (not universal) end-to-end ordering:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="100%" role="img" aria-label="Typical compression pipeline (svg_diagram)">
<title>Compression Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="250" rx="10" fill="#ffffff" stroke="#cfd8dc" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#102027">Compression Pipeline (svg_diagram)</text>
<rect x="25" y="45" width="125" height="120" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="87" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">1. Baseline</text>
<text x="87" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">FP32 model</text>
<text x="87" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Set budgets:</text>
<text x="87" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">RAM, ms, mW</text>
<rect x="170" y="45" width="125" height="120" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="232" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">2. Distill</text>
<text x="232" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Teacher to student</text>
<text x="232" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Smaller design</text>
<text x="232" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Soft targets</text>
<rect x="315" y="45" width="125" height="120" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="377" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">3. Prune</text>
<text x="377" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Remove channels,</text>
<text x="377" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">heads, weights</text>
<text x="377" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Fine-tune</text>
<rect x="460" y="45" width="125" height="120" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="522" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">4. Quantize</text>
<text x="522" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">INT8 / INT4 / FP8</text>
<text x="522" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">PTQ or QAT</text>
<text x="522" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Calibrate</text>
<rect x="605" y="45" width="125" height="120" rx="8" fill="#e0f7fa" stroke="#00838f" stroke-width="1.5" />
<text x="667" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">5. Compile</text>
<text x="667" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Runtime + kernels</text>
<text x="667" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Operator fusion</text>
<text x="667" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Memory planning</text>
<rect x="750" y="45" width="125" height="120" rx="8" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="812" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">6. Validate</text>
<text x="812" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">On-device tests</text>
<text x="812" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">p99 latency</text>
<text x="812" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Per-fault metrics</text>
<line x1="151" y1="105" x2="169" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="296" y1="105" x2="314" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="441" y1="105" x2="459" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="586" y1="105" x2="604" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="731" y1="105" x2="749" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<path d="M812 166 L812 196 L87 196 L87 168" fill="none" stroke="#37474f" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="450" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Iterate if a budget is missed. Typical order only: the best order depends on target hardware and task.</text>
</svg>

Vendor documentation describes the same logic: pruning methods are typically followed by knowledge distillation to recover lost accuracy, and NVIDIA describes combining sparsity, quantization, and distillation (sparse-QAT) to obtain a final sparse-INT8 model. [algolia](https://docsearch.algolia.com/mcp/docs/repo/nvidia/model-optimizer)[nvidia](https://developer.nvidia.com/blog/?p=67288)

---

### 4. Quantization

#### 4.1 Core Idea and Affine Mapping

Quantization represents real-valued tensors with low-bit integers plus a small amount of metadata (scale and optionally zero-point). The standard affine mapping is:

$$q=\mathrm{clip}\left(\mathrm{round}\left(\frac{x}{s}\right)+z,\ q_{min},\ q_{max}\right),\qquad \hat{x}=s\,(q-z)$$

with scale and zero-point:

$$s=\frac{x_{max}-x_{min}}{q_{max}-q_{min}},\qquad z=\mathrm{round}\left(q_{min}-\frac{x_{min}}{s}\right)$$

For **symmetric** quantization, $z=0$ and $s=\frac{\max|x|}{2^{b-1}-1}$. For $b=8$ this gives integers in $[-127,127]$.

Within the representable range, the rounding error is bounded by $|x-\hat{x}|\le s/2$, and the error variance is approximately $s^2/12$. Each extra bit halves $s$, which lowers noise power by about 6 dB when the range is well utilized.

**Worked example:** Map the range $[-1.2,\,2.0]$ to unsigned 8-bit $[0,255]$:

- $s=3.2/255\approx0.012549$.
- $z=\mathrm{round}(0+1.2/0.012549)=\mathrm{round}(95.625)=96$.
- The real value $0.5$ maps to $\mathrm{round}(39.84)+96=136$ and dequantizes to $0.012549\times40\approx0.5020$, an error of about 0.002.
- Real zero maps exactly to integer 96. This property matters because zero padding and ReLU outputs stay exact.

**The outlier problem:** One large value stretches the range and coarsens everything else. If weights lie mostly in $[-0.5,0.5]$ but one weight is 10, symmetric INT8 uses $s=10/127\approx0.079$ instead of $0.5/127\approx0.0039$, so resolution is about 20× worse for the bulk of the weights.

#### 4.2 Integer Arithmetic Inside a Layer

On integer hardware, a matrix multiply accumulates integer products in a wider integer, then rescales:

$$y_j\approx s_x\,s_w\sum_{k}(q_{x,k}-z_x)\,q_{w,jk},\qquad q_y=\mathrm{round}\left(\frac{s_xs_w}{s_y}\,\mathrm{acc}\right)+z_y$$

The multiplier $\frac{s_xs_w}{s_y}$ is typically implemented as a fixed-point multiply-and-shift, so no floating-point unit is needed.

**Accumulator headroom:** An INT8×INT8 product is at most $127\times127=16{,}129$ in magnitude. A 32-bit accumulator holds $2^{31}-1$, so it can sum about $2^{31}/16{,}129\approx133{,}000$ worst-case products without overflow, which is far more than typical layer fan-ins. Narrower accumulators (used on some tiny devices) need explicit overflow analysis.

#### 4.3 Granularity, Symmetry, and Static vs. Dynamic

| Choice | Options | Trade-off |
| --- | --- | --- |
| Granularity | Per-tensor, per-channel (per output filter), per-group (e.g., 32/64/128 weights), per-token (activations) | Finer granularity tracks range variation better but stores more scales |
| Symmetry | Symmetric (z=0) or asymmetric | Symmetric is cheaper in kernels; asymmetric fits skewed ranges such as post-ReLU activations |
| Activation scaling | Static (ranges fixed from calibration) or dynamic (computed at runtime) | Static is faster and more deterministic; dynamic adapts to inputs but costs time |
| What is quantized | Weight-only, or weights and activations | Weight-only cuts memory and bandwidth; weights+activations also enables integer math |

**Group-size overhead:** With $b$-bit weights and a $b_s$-bit scale per group of $g$ weights, the effective storage is $b_{eff}=b+b_s/g$ bits per weight. For 4-bit weights, group size 64, and an FP16 scale: $4+16/64=4.25$ bits.

#### 4.4 Post-Training Quantization (PTQ)

PTQ converts a trained model without retraining. The steps are:

1. **Collect calibration data:** a few hundred representative inputs, including rare operating regimes.
2. **Observe ranges** with min-max, percentile clipping, MSE-optimal, or entropy (KL) criteria. Percentile or MSE criteria reduce the influence of outliers.
3. **Compute scales and zero-points**, then convert the weights.
4. **Evaluate**, and fall back to higher precision for layers that fail.

Advanced PTQ methods include weight-rounding optimization (AdaRound), second-order weight reconstruction (GPTQ), activation-aware scaling (AWQ), and migrating activation outliers into weights (SmoothQuant). NVIDIA's Model Optimizer lists SmoothQuant, AWQ, and SVDQuant among its supported algorithms. [nenu](https://nvidiahtbprolgithubhtbprolio-s.evpn.library.nenu.edu.cn/TensorRT-Model-Optimizer/getting_started/1_overview.html)

#### 4.5 Quantization-Aware Training (QAT)

QAT inserts "fake quantization" operations into the forward pass during fine-tuning. Values are rounded and clipped to the quantized grid and then returned to float, so the network learns to tolerate the rounding noise. QAT fine-tunes a model with simulated quantization noise in the forward pass to recover accuracy lost in PTQ. [spheron](https://www.spheron.network/blog/tensorrt-model-optimizer-modelopt-quantization-guide/)

The rounding step has zero gradient almost everywhere, so training uses the **straight-through estimator (STE)**:

$$\frac{\partial\hat{w}}{\partial w}\approx\begin{cases}1,&q_{min}\le w/s\le q_{max}\\0,&\text{otherwise}\end{cases}$$

**Rule of thumb:** Try PTQ first because it is cheap. Use QAT when PTQ loses too much accuracy, typically at 4-bit or in sensitive models. Many production workflows also use the FP32 model as a distillation teacher during QAT (see Knowledge Distillation).

#### 4.6 Low-Bit and Floating-Point Formats

- **INT8** is the most widely supported format across CPUs, GPUs, NPUs, and MCUs.
- **INT4 weight-only** (group-wise, as in AWQ- and GPTQ-style methods) is common for large models, where memory bandwidth dominates.
- **FP8, MXFP4, and NVFP4** are floating-point low-bit formats. One 2026 guide lists FP8, INT4 (AWQ and GPTQ variants), FP4 (MXFP4/NVFP4), and INT8 as supported post-training formats in NVIDIA's tooling. [Unverified] Hardware generation requirements for FP8 and FP4 vary by GPU family, so confirm support on your device before planning around them. [spheron](https://www.spheron.network/blog/tensorrt-model-optimizer-modelopt-quantization-guide/)
- **FP16/BF16** is a simple first step that halves memory with little risk, but offers less compression than integer formats.

#### 4.7 Sensitivity Analysis and Mixed Precision

Not all layers tolerate the same precision. A standard procedure is:

1. Quantize one layer at a time and record the metric drop.
2. Rank layers by sensitivity.
3. Keep the most sensitive layers (often the first convolution, the final classifier, attention softmax paths, normalization, and recurrent state updates) in higher precision.
4. Quantize the rest aggressively.

Mixed precision adds format-conversion boundaries, so check that the runtime supports the mix efficiently.

#### 4.8 Industrial Signal Considerations

- **Calibration must include fault conditions.** [Inference] A min-max range calibrated only on healthy data can clip the large excursions that characterize faults, which may suppress exactly the signal a detector needs. Include fault, start-up, shutdown, and rare-regime data.
- **Raw sensor scaling matters.** Inputs in engineering units (bar, °C, g) have widely different ranges. Normalize before quantization and treat the input scale as part of the model contract.
- **Recurrent and normalization layers** (LSTM/GRU gates, LayerNorm) are often more quantization-sensitive than convolutions. Test them individually.
- **Thresholds shift.** After quantization, anomaly scores and class confidences can change slightly, so re-tune alarm thresholds on a validation set rather than reusing FP32 thresholds.

#### 4.9 Tooling

- **PyTorch:** PyTorch's documentation states that quantization development is being centralized in torchao, tells users of the eager-mode and FX-graph-mode flows to migrate to torchao's `quantize_` and PT2E APIs, and says the plan is to delete torch.ao.quantization in release 2.10 if no blockers remain. [Unverified] Check whether the removal has already happened in your installed PyTorch version. [pytorch](https://docs.pytorch.org/docs/main/quantization)
- **torchao:** `quantize_` modifies a model in place, converting the weights of linear modules according to a config object, with an optional filter function to choose modules. Available configs include int8 weight-only, int8 dynamic-activation with int8 weights (per-token activations and per-channel weights), group-wise int4 weight-only, and several float8 variants. [pytorch](https://docs.pytorch.org/ao/stable/generated/torchao.quantization.quantize_.html)[pytorch](https://docs.pytorch.org/ao/stable/api_reference/api_ref_quantization.html)
- **ExecuTorch (PyTorch edge runtime):** An Arm article dated October 19, 2026 describes ExecuTorch on Cortex-M CPUs using CMSIS-NN kernels, with INT8 graphs produced by PyTorch's PT2E quantization framework. An embedded-ML write-up reports that int8 quantization through PT2E shrank a roughly 98 KB float32 model to 32.6 KB, about a 3× reduction of the whole file. [arm](https://developer.arm.com/community/arm-community-blogs/b/ai-blog/posts/bringing-executorch-to-arm-cortex-m-cpus)[edgeimpulse](https://www.edgeimpulse.com/blog/from-pytorch-to-the-edge-getting-started-with-executorch-and-edge-impulse)
- **LiteRT and TensorFlow tooling:** TensorFlow Lite was renamed LiteRT, with documentation moved to ai.google.dev/edge/litert. A 2025 survey notes that TensorFlow's Model Optimization Toolkit supports post-training quantization, QAT, pruning, and clustering. LiteRT for Microcontrollers (formerly TensorFlow Lite Micro) targets Cortex-M, Tensilica HiFi, ARC, and RISC-V, with vendor backends including Arm Ethos-U, NXP eIQ, and ST X-CUBE-AI, and one practitioner list recommends piloting it for vibration anomaly detection. [TensorFlow Lite is now LiteRT +2](https://developers.googleblog.com/id/tensorflow-lite-is-now-litert)
- **NVIDIA stack:** Model Optimizer packages quantization (NVFP4, FP8, INT8, INT4), distillation, pruning, and sparsity behind Python APIs, and cites 2x to 4x model-size compression from quantization. In TensorRT, PTQ follows an implicit-quantization workflow while QAT uses explicit quantization. [nenu](https://nvidiahtbprolgithubhtbprolio-s.evpn.library.nenu.edu.cn/TensorRT-Model-Optimizer/getting_started/1_overview.html)[nvidia](https://developer.nvidia.com/blog/?p=64658)
- **ONNX Runtime:** provides dynamic and static (including QDQ-format) quantization. [Unverified] API details change between releases, so check the current documentation.

#### 4.10 Worked Examples

**Common Setup.** The helpers below (synthetic bearing-vibration data, a small 1D-CNN, training and evaluation functions) are reused by the quantization, pruning, and distillation examples.

```python
import copy, math, time
import torch
import torch.nn as nn
import torch.nn.functional as F

torch.manual_seed(0)

def make_vibration(n, length=512, fs=2000, impulse_amp=0.8, noise=0.5):
    """Synthetic bearing data: shaft harmonics + noise; faults add decaying 400 Hz bursts."""
    t = torch.arange(length) / fs
    f_shaft = torch.empty(n, 1).uniform_(20, 30)
    x = torch.sin(2 * math.pi * f_shaft * t) + 0.5 * torch.sin(2 * math.pi * 2 * f_shaft * t)
    x = x + noise * torch.randn(n, length)
    y = (torch.rand(n) < 0.5).long()
    burst_t = torch.arange(60) / fs
    burst = impulse_amp * torch.exp(-300 * burst_t) * torch.sin(2 * math.pi * 400 * burst_t)
    for i in torch.nonzero(y).flatten().tolist():
        period = int(fs / (3.2 * f_shaft[i].item()))          # defect rate ~3.2x shaft rate
        for k in range(0, length - 60, period):
            x[i, k:k + 60] += burst
    return x.unsqueeze(1), y                                   # (N, 1, L), (N,)

class TinyCNN(nn.Module):
    def __init__(self, c1=16, c2=32):
        super().__init__()
        self.c1 = nn.Conv1d(1, c1, 9, padding=4)
        self.c2 = nn.Conv1d(c1, c2, 9, padding=4)
        self.fc = nn.Linear(c2, 2)

    def forward(self, x):
        x = F.max_pool1d(F.relu(self.c1(x)), 4)
        x = F.max_pool1d(F.relu(self.c2(x)), 4)
        return self.fc(x.mean(dim=2))

def train(model, X, y, epochs=8, lr=2e-3, bs=64, masks=None):
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    for _ in range(epochs):
        model.train()
        perm = torch.randperm(len(X))
        for i in range(0, len(X), bs):
            idx = perm[i:i + bs]
            loss = F.cross_entropy(model(X[idx]), y[idx])
            opt.zero_grad(); loss.backward(); opt.step()
            if masks:                                          # keep pruned weights at zero
                for p, m in masks:
                    p.data.mul_(m)
    return model

@torch.no_grad()
def accuracy(model, X, y):
    model.eval()
    return (model(X).argmax(1) == y).float().mean().item()

def n_params(model):
    return sum(p.numel() for p in model.parameters())

Xtr, ytr = make_vibration(2000)
Xte, yte = make_vibration(500)
base = train(TinyCNN(), Xtr, ytr)
print(n_params(base), f"FP32 accuracy {accuracy(base, Xte, yte):.3f}")   # 4866 parameters
```

If every accuracy saturates near 1.0, make the task harder (for example `impulse_amp=0.4`) so compression effects become visible.

**Example 1 (affine quantization by hand, NumPy):**

```python
import numpy as np

def affine_params(x_min, x_max, bits=8):
    qmin, qmax = 0, 2 ** bits - 1
    s = (x_max - x_min) / (qmax - qmin)
    z = int(round(qmin - x_min / s))
    return s, z

def quantize(x, s, z, bits=8):
    return np.clip(np.round(x / s) + z, 0, 2 ** bits - 1).astype(np.int32)

def dequantize(q, s, z):
    return s * (q - z)

s, z = affine_params(-1.2, 2.0)
x = np.array([-1.2, 0.0, 0.5, 2.0])
q = quantize(x, s, z)
print(round(s, 6), z, q.tolist(), np.round(dequantize(q, s, z), 4).tolist())
```

**Output:** `0.012549 96 [0, 96, 136, 255] [-1.2047, 0.0, 0.502, 1.9953]`. Real zero is exact, and the other values deviate by at most $s/2\approx0.006$.

**Example 2 (per-tensor vs. per-channel):**

```python
rng = np.random.default_rng(0)
W = rng.standard_normal((64, 128)) * rng.uniform(0.05, 1.0, size=(64, 1))   # channels with different ranges

def quant_sym(w, scale, bits=8):
    qmax = 2 ** (bits - 1) - 1
    return np.clip(np.round(w / scale), -qmax, qmax) * scale

s_tensor = np.abs(W).max() / 127
s_chan = np.abs(W).max(axis=1, keepdims=True) / 127
for name, s_ in [("per-tensor", s_tensor), ("per-channel", s_chan)]:
    err = W - quant_sym(W, s_)
    print(name, "RMSE:", float(np.sqrt((err ** 2).mean())))
```

**Output:** The per-channel RMSE should be lower than the per-tensor RMSE, because narrow-range channels no longer share the coarse scale of the widest channel. Exact values depend on the random draw.

**Example 3 (PTQ and QAT with fake quantization, PyTorch).** This is a from-scratch simulation that is independent of library API changes. It uses per-output-channel symmetric weight quantization, per-tensor activation quantization with a moving-average range, and the straight-through estimator.

```python
def fake_quant(x, scale, bits=8):
    qmax = 2 ** (bits - 1) - 1
    q = torch.clamp(torch.round(x / scale), -qmax, qmax) * scale
    return x + (q - x).detach()          # STE (simplified: passes gradient everywhere, no clip mask)

class _QMixin:
    def _init_q(self, bits):
        self.bits = bits
        self.register_buffer("act_absmax", torch.zeros(()))

    def _q_input(self, x):
        if self.training:                # observe activation range (moving average of abs-max)
            cur = x.detach().abs().max()
            if self.act_absmax.item() == 0:
                self.act_absmax.copy_(cur)
            else:
                self.act_absmax.mul_(0.9).add_(0.1 * cur)
        scale = (self.act_absmax / (2 ** (self.bits - 1) - 1)).clamp_min(1e-8)
        return fake_quant(x, scale, self.bits)

    def _q_weight(self, w, dims):
        scale = (w.detach().abs().amax(dim=dims, keepdim=True) / (2 ** (self.bits - 1) - 1)).clamp_min(1e-8)
        return fake_quant(w, scale, self.bits)

class QConv1d(nn.Conv1d, _QMixin):
    def __init__(self, *args, bits=8, **kwargs):
        super().__init__(*args, **kwargs)
        self._init_q(bits)
    def forward(self, x):
        return F.conv1d(self._q_input(x), self._q_weight(self.weight, (1, 2)),
                        self.bias, self.stride, self.padding, self.dilation, self.groups)

class QLinear(nn.Linear, _QMixin):
    def __init__(self, *args, bits=8, **kwargs):
        super().__init__(*args, **kwargs)
        self._init_q(bits)
    def forward(self, x):
        return F.linear(self._q_input(x), self._q_weight(self.weight, (1,)), self.bias)

def to_qat(model, bits=8):
    m = copy.deepcopy(model)
    for name, mod in list(m.named_children()):
        if isinstance(mod, nn.Conv1d):
            q = QConv1d(mod.in_channels, mod.out_channels, mod.kernel_size, mod.stride, mod.padding, bits=bits)
        elif isinstance(mod, nn.Linear):
            q = QLinear(mod.in_features, mod.out_features, bits=bits)
        else:
            continue
        q.load_state_dict(mod.state_dict(), strict=False)     # copy weights; act_absmax starts empty
        setattr(m, name, q)
    return m

@torch.no_grad()
def calibrate(model, X, batches=8, bs=128):
    model.train()                                             # in train mode the observers update ranges
    for i in range(batches):
        model(X[i * bs:(i + 1) * bs])

print(f"FP32 accuracy {accuracy(base, Xte, yte):.3f}")
for bits in (8, 4):
    ptq = to_qat(base, bits)
    calibrate(ptq, Xtr)                                       # PTQ: calibrate only, no weight updates
    qat = train(to_qat(base, bits), Xtr, ytr, epochs=4, lr=5e-4)   # QAT: short fine-tune with fake quant
    print(f"{bits}-bit  PTQ acc {accuracy(ptq, Xte, yte):.3f}   QAT acc {accuracy(qat, Xte, yte):.3f}")
```

**Output (expected pattern):** [Inference] 8-bit PTQ and QAT should stay close to FP32, while 4-bit PTQ is the most likely to degrade and 4-bit QAT should recover part or all of the loss. Exact numbers vary by seed and task difficulty. This is a simulation: real integer kernels add requantization rounding and accumulator behavior that fake quantization only approximates.

**Exporting int8 weights and counting bytes:**

```python
def export_int8(w):
    scale = (w.detach().abs().amax(dim=tuple(range(1, w.dim())), keepdim=True) / 127).clamp_min(1e-8)
    q = torch.clamp(torch.round(w / scale), -127, 127).to(torch.int8)
    return q, scale.flatten()

fp32_bytes = n_params(base) * 4
int8_bytes = 0
for m in base.modules():
    if isinstance(m, (nn.Conv1d, nn.Linear)):
        q, s_ = export_int8(m.weight)
        int8_bytes += q.numel() + s_.numel() * 4 + m.bias.numel() * 4   # int8 weights + FP32 scales + FP32 biases
print(fp32_bytes, int8_bytes, f"{fp32_bytes / int8_bytes:.2f}x")
```

**Output:** `19464 5216 3.73x`. The ratio is below 4× because per-channel scales and biases stay in FP32, and this overhead matters most for tiny models. It is consistent with the roughly 3× whole-file reduction reported for the small model in the embedded-ML write-up above.

**Example 4 (library-based weight-only quantization with torchao, not executed here):**

```python
# pip install torchao   (names follow the current torchao docs; verify against your installed version)
from torchao.quantization import quantize_, Int8WeightOnlyConfig

mlp = nn.Sequential(nn.Linear(256, 256), nn.ReLU(), nn.Linear(256, 10)).eval()
ref = copy.deepcopy(mlp)
quantize_(mlp, Int8WeightOnlyConfig())               # in place; by default only nn.Linear modules are converted
x = torch.randn(8, 256)
print((mlp(x) - ref(x)).abs().max().item())          # output deviation vs. the float model
```

By default `quantize_` targets linear modules, so convolution layers are left unchanged unless you supply a custom filter and a config that supports them. [Unverified] Speedups from these formats usually depend on `torch.compile` and supported kernels, so measure latency on the target.

**Example 5 (full-integer conversion for LiteRT, a TensorFlow-family path):**

```python
import tensorflow as tf
converter = tf.lite.TFLiteConverter.from_keras_model(keras_model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]
converter.representative_dataset = representative_data_gen          # yields lists of float32 batches
converter.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
converter.inference_input_type = tf.int8
converter.inference_output_type = tf.int8
tflite_bytes = converter.convert()
```

[Unverified] Converter class and package names may move as the TFLite-to-LiteRT transition continues, so check the current LiteRT documentation.

**Pitfalls in quantization:**

- **Operator fallbacks:** An unsupported op forces a dequantize-compute-quantize round trip, which can make a "quantized" model slower than the float one.
- **Batch-norm folding:** Fold BN into the preceding convolution before quantization; otherwise the effective weight range changes and scales are wrong.
- **Simulation vs. device mismatch:** Compare device outputs against the simulated model on golden inputs.
- **Activation outliers:** Use percentile calibration, per-channel scales, SmoothQuant-style rebalancing, or keep the offending layer in higher precision.

**Checkpoint 1 (answer before moving on):**

1. With $s=0.0125$ and $z=96$ (uint8), quantize and dequantize $x=0.33$. What is the error, and how does it compare to $s/2$?
2. A 25M-parameter model is quantized to 4-bit weights with group size 64 and an FP16 scale per group. What is the approximate model size?
3. Why would a detector calibrated only on healthy vibration data be at risk after INT8 quantization?

---

### 5. Pruning

#### 5.1 Concept

Pruning removes weights or structures that contribute little to the output. Trained networks are usually over-parameterized, so many parameters can be removed with fine-tuning and little accuracy loss. Pruning is more fragile than it first appears, though: the right *granularity* determines whether any speedup materializes.

#### 5.2 Granularity

| Type | What is removed | Resulting model | Hardware reality |
| --- | --- | --- | --- |
| Unstructured | Individual weights | Same shape, with zeros | Little or no speedup on dense kernels unless a sparse format or kernel is used |
| Semi-structured (N:M) | N non-zeros in every M weights, e.g., 2:4 | Fixed sparsity pattern | Needs hardware support. Sparse Tensor Cores on NVIDIA Ampere accelerate a 2:4 pattern, which is 50% fine-grained sparsity. |
| Structured | Whole channels, filters, attention heads, layers | Smaller dense network | Runs fast on ordinary hardware. Structured pruning removes entire channels, filters, or attention heads and yields a smaller dense model that standard hardware can run. [nvidia](https://developer.nvidia.com/blog/accelerating-inference-with-sparsity-using-ampere-and-tensorrt/)[introl](https://introl.com/blog/model-serving-optimization-quantization-pruning-distillation-inference) |

For 2:4 sparsity, accelerated inference is supported on Ampere or later NVIDIA architectures, and training after pruning is needed to recover the accuracy lost from direct pruning. [Unverified] End-to-end speedups from 2:4 sparsity are smaller than the idealized 2× on the sparse matrix multiplies, because other operations are unaffected. [algolia](https://docsearch.algolia.com/mcp/docs/repo/nvidia/model-optimizer)[nvidia](https://developer.nvidia.com/blog/?p=67288)

#### 5.3 Pruning Criteria

- **Magnitude:** remove the smallest $|w|$. Simple and often a strong baseline.
- **First-order (Taylor) saliency:** the estimated loss change from removing a weight is $\Delta\mathcal{L}\approx\left|\frac{\partial\mathcal{L}}{\partial w}\,w\right|$. Taylor expansion is used to approximate the accuracy impact of channel removal. [introl](https://introl.com/blog/model-serving-optimization-quantization-pruning-distillation-inference)
- **Second-order (Optimal Brain Damage style):** $\Delta\mathcal{L}\approx\frac{1}{2}h_{ii}w_i^2$ using a diagonal Hessian estimate.
- **Filter norm and activation-based criteria:** rank filters by L1 norm, or by how often their outputs are zero.
- **Batch-norm scale criteria:** apply a sparsity penalty on BN scaling factors, then drop channels with near-zero scale.
- **Global vs. layer-wise thresholds:** a global threshold lets sensitive layers keep more weights, but can over-prune small layers, so many pipelines cap per-layer sparsity.

#### 5.4 Pruning Schedules

- **One-shot:** prune to the target once, then fine-tune. Fast, but harsher.
- **Iterative / gradual:** alternate pruning and fine-tuning, raising sparsity step by step. A widely used cubic schedule is:

$$s_t=s_f+(s_i-s_f)\left(1-\frac{t-t_0}{n\Delta t}\right)^3$$

**Worked example:** With $s_i=0$ and $s_f=0.8$, halfway through the schedule the sparsity is $0.8+(0-0.8)(0.5)^3=0.7$. The schedule prunes aggressively early, when the network has the most redundancy, and slows down near the end.

**Practical rules:** do not prune normalization parameters or biases aggressively; be cautious with first and last layers; always fine-tune; re-apply masks after each optimizer step so pruned weights stay zero.

#### 5.5 Structured Pruning Mechanics

Removing a filter in one layer requires removing the matching input channels in the next layer. Residual connections tie channel counts together, so real tools build a dependency graph and prune coupled channels as a group.

**Worked example:** Prune the middle channel dimension of two chained 3×3 convolutions from 128 to 96 channels:

- Conv A (64→128): $64\cdot128\cdot9=73{,}728$ weights becomes $64\cdot96\cdot9=55{,}296$ (−25%).
- Conv B (128→256): $128\cdot256\cdot9=294{,}912$ weights becomes $96\cdot256\cdot9=221{,}184$ (−25%).
- Total weights fall from 368,640 to 276,480, a reduction of 92,160.

If *both* sides of an interior layer shrink by a width multiplier $\alpha_w$, its parameters and MACs scale roughly as $\alpha_w^2$. A multiplier of 0.5 therefore removes about 75% of the interior layer's weights.

#### 5.6 Pruning Transformers and Large Models

Common targets are attention heads, feed-forward neurons, whole layers (depth pruning), and tokens (dynamic pruning). NVIDIA's documentation describes a homogeneous pruning approach (Minitron) for quick, moderate compression of about 10–20% of parameters, and notes that pruning methods are usually followed by distillation to recover accuracy. One-shot methods such as SparseGPT and Wanda target large language models. [algolia](https://docsearch.algolia.com/mcp/docs/repo/nvidia/model-optimizer)

#### 5.7 Worked Examples

These examples reuse the helpers from the Common Setup block.

**Example 1 (iterative global magnitude pruning with masks):**

```python
def global_magnitude_masks(model, sparsity):
    params = [m.weight for m in model.modules() if isinstance(m, (nn.Conv1d, nn.Linear))]
    mags = torch.cat([p.detach().abs().flatten() for p in params])
    k = max(1, int(sparsity * mags.numel()))
    thresh = mags.kthvalue(k).values
    masks = [(p.detach().abs() > thresh).float() for p in params]
    for p, m in zip(params, masks):
        p.data.mul_(m)
    return list(zip(params, masks))

def sparsity_report(model):
    z = t = 0
    for name, m in model.named_modules():
        if isinstance(m, (nn.Conv1d, nn.Linear)):
            zz, tt = (m.weight == 0).sum().item(), m.weight.numel()
            print(f"{name:3s} sparsity {zz / tt:.1%}")
            z += zz; t += tt
    print(f"overall {z / t:.1%}")

pruned = copy.deepcopy(base)
for target in (0.3, 0.5, 0.7, 0.8):                       # gradual schedule
    masks = global_magnitude_masks(pruned, target)
    train(pruned, Xtr, ytr, epochs=2, lr=1e-3, masks=masks)
sparsity_report(pruned)
print(f"accuracy {accuracy(pruned, Xte, yte):.3f}")
```

**Output:** Per-layer and overall sparsity should be close to 80% overall, with the allocation across layers decided by the global threshold. Accuracy depends on the task and seed. The weights are still stored densely, so file size and latency are unchanged unless you export to a sparse format or use sparse kernels. PyTorch also ships `torch.nn.utils.prune` for mask-based pruning.

**Example 2 (structured filter pruning that actually shrinks the network):**

```python
def shrink_conv_pair(conv_a, conv_b, keep_ratio=0.75):
    n_keep = max(1, int(round(conv_a.out_channels * keep_ratio)))
    importance = conv_a.weight.detach().abs().sum(dim=(1, 2))          # L1 norm per output filter
    keep = importance.topk(n_keep).indices.sort().values
    new_a = nn.Conv1d(conv_a.in_channels, n_keep, conv_a.kernel_size, conv_a.stride,
                      conv_a.padding, bias=conv_a.bias is not None)
    new_b = nn.Conv1d(n_keep, conv_b.out_channels, conv_b.kernel_size, conv_b.stride,
                      conv_b.padding, bias=conv_b.bias is not None)
    new_a.weight.data = conv_a.weight.data[keep].clone()
    if conv_a.bias is not None:
        new_a.bias.data = conv_a.bias.data[keep].clone()
    new_b.weight.data = conv_b.weight.data[:, keep].clone()              # drop matching input channels
    if conv_b.bias is not None:
        new_b.bias.data = conv_b.bias.data.clone()
    return new_a, new_b

slim = copy.deepcopy(base)
slim.c1, slim.c2 = shrink_conv_pair(slim.c1, slim.c2, keep_ratio=0.75)
print(n_params(base), "->", n_params(slim))                              # 4866 -> 3674 (-24.5%)
print(f"before fine-tune {accuracy(slim, Xte, yte):.3f}")
train(slim, Xtr, ytr, epochs=4, lr=1e-3)
print(f"after fine-tune  {accuracy(slim, Xte, yte):.3f}")
```

This version is valid because nothing channel-specific sits between the two convolutions. With batch norm, slice its parameters and running statistics with the same `keep` index.

**Example 3 (2:4 semi-structured mask):**

```python
def mask_2_4(w):
    groups = w.detach().abs().reshape(-1, 4)                  # groups along the contiguous (input) dimension
    keep = groups.topk(2, dim=1).indices
    mask = torch.zeros_like(groups).scatter_(1, keep, 1.0)
    return mask.reshape_as(w)

w = torch.tensor([[0.9, -0.1, 0.05, -0.7, 0.3, 0.2, -0.4, 0.01]])
print(mask_2_4(w))     # tensor([[1., 0., 0., 1., 1., 0., 1., 0.]])
```

Exactly two of every four weights survive, giving 50% sparsity in the pattern the sparse hardware expects. The hardware requires the groups to lie along the reduction (input) dimension, and the layer shape must be divisible by the group size.

---

### 6. Knowledge Distillation

#### 6.1 Concept

A large **teacher** model trains a smaller **student**. Instead of learning only from hard labels (class 0 or 1), the student also learns from the teacher's full output distribution, which encodes how the teacher ranks the wrong answers. This extra information is sometimes called "dark knowledge".

**Temperature softmax:**

$$p_i^{(T)}=\frac{\exp(z_i/T)}{\sum_j\exp(z_j/T)}$$

**Worked example:** For logits $[4,1,0]$:

- At $T=1$: probabilities are $[0.936,\,0.047,\,0.017]$.
- At $T=4$: probabilities are $[0.543,\,0.257,\,0.200]$.

Raising $T$ softens the distribution, exposing that the teacher considers the second class more plausible than the third. Temperature scaling softens probability distributions to reveal this dark knowledge in teacher predictions. [introl](https://introl.com/blog/model-serving-optimization-quantization-pruning-distillation-inference)

#### 6.2 Loss

$$\mathcal{L}=\alpha\,T^2\,\mathrm{KL}\left(p_t^{(T)}\ \Big\|\ p_s^{(T)}\right)+(1-\alpha)\,\mathrm{CE}(y,\,p_s)$$

The $T^2$ factor compensates for gradients shrinking roughly as $1/T^2$ when logits are divided by $T$, keeping the distillation term comparable in magnitude to the cross-entropy term.

#### 6.3 Variants

| Variant | What is matched | Typical use |
| --- | --- | --- |
| Response-based | Output logits or probabilities | Classification, regression outputs |
| Feature-based | Intermediate representations (hints, attention maps). Feature distillation matches intermediate representations rather than only final predictions. | When the student must mimic internal structure |
| Relation-based | Similarity structure between samples or layers | Metric learning, embeddings |
| Offline | Frozen, pre-trained teacher | Standard recipe |
| Online / self-distillation | Online distillation trains student and teacher together, avoiding a separate teacher-training phase. | When no pre-trained teacher exists |
| Regression / quantile distillation | Teacher's numeric or quantile outputs | Forecasting students (match quantiles via pinball loss) [introl](https://introl.com/blog/model-serving-optimization-quantization-pruning-distillation-inference)[introl](https://introl.com/blog/model-serving-optimization-quantization-pruning-distillation-inference) |

**Industrial angles:**

- **Pseudo-labeling unlabeled plant data:** The teacher labels large volumes of unlabeled sensor or image data, and the student learns from those soft targets. This turns the cheap, abundant resource (unlabeled data) into training signal.
- **Distilling large forecasters or foundation models into compact edge students:** [Inference] This is a natural pattern when a large model produces good forecasts but cannot run on the gateway.
- **Student-teacher anomaly detection (a different use of the idea):** Methods in the "Uninformed Students" family train students to mimic a teacher on normal data and flag inputs where the student fails to match. This is used for industrial visual inspection and is detection, not compression.

#### 6.4 Design Guidance

- **Capacity gap:** A student that is far too small cannot absorb the teacher's behavior. An intermediate "teaching assistant" model or a gradual size reduction can help.
- **Student architecture:** Favor hardware-friendly designs such as depthwise-separable convolutions, small temporal convolutional networks, and narrow transformers.
- **Teacher errors propagate:** Verify the student against *ground-truth* labels on a held-out set, not only against the teacher.
- **Compose with other techniques:** Use the FP32 model as the teacher during QAT, and distill after structured pruning to recover accuracy, as NVIDIA's sparse-QAT recipe does.

#### 6.5 Worked Example

The teacher has 18,946 parameters and the student 1,282, about 14.8× fewer. The student sees only 200 labeled windows plus 1,800 unlabeled windows labeled by the teacher's soft outputs.

```python
def kd_loss(zs, zt, y, T=4.0, alpha=0.7):
    kd = F.kl_div(F.log_softmax(zs / T, 1), F.softmax(zt / T, 1), reduction="batchmean") * T * T
    return alpha * kd + (1 - alpha) * F.cross_entropy(zs, y)

def train_student(student, teacher, X_lab, y_lab, X_unlab, epochs=10, T=4.0, alpha=0.7, lr=2e-3, bs=64):
    opt = torch.optim.Adam(student.parameters(), lr=lr)
    teacher.eval()
    X_all = torch.cat([X_lab, X_unlab])
    labeled = torch.cat([torch.ones(len(X_lab), dtype=torch.bool), torch.zeros(len(X_unlab), dtype=torch.bool)])
    y_all = torch.cat([y_lab, torch.zeros(len(X_unlab), dtype=torch.long)])    # dummy labels, masked out below
    for _ in range(epochs):
        student.train()
        perm = torch.randperm(len(X_all))
        for i in range(0, len(perm), bs):
            idx = perm[i:i + bs]
            xb, yb, lb = X_all[idx], y_all[idx], labeled[idx]
            with torch.no_grad():
                zt = teacher(xb)
            zs = student(xb)
            kd = F.kl_div(F.log_softmax(zs / T, 1), F.softmax(zt / T, 1), reduction="none").sum(1) * T * T
            ce = F.cross_entropy(zs, yb, reduction="none")
            loss = torch.where(lb, alpha * kd + (1 - alpha) * ce, kd).mean()   # unlabeled: distillation only
            opt.zero_grad(); loss.backward(); opt.step()
    return student

teacher = train(TinyCNN(32, 64), Xtr, ytr, epochs=8)
X_lab, y_lab, X_unlab = Xtr[:200], ytr[:200], Xtr[200:]                      # labels of X_unlab are never used

student_ce = train(TinyCNN(8, 16), X_lab, y_lab, epochs=30)                  # labels only
student_kd = train_student(TinyCNN(8, 16), teacher, X_lab, y_lab, X_unlab)   # labels + teacher on unlabeled data

print(n_params(teacher), "vs", n_params(student_ce))                         # 18946 vs 1282
print(f"teacher {accuracy(teacher, Xte, yte):.3f}  "
      f"student (labels only) {accuracy(student_ce, Xte, yte):.3f}  "
      f"student (distilled) {accuracy(student_kd, Xte, yte):.3f}")
```

**Output (expected pattern):** [Inference] The distilled student should match or exceed the label-only student, and the gap tends to grow as labeled data becomes scarcer or the task has more classes. On this easy two-class task the difference may be small. Exact numbers vary by seed.

To combine distillation with QAT, reuse `kd_loss` in the QAT training loop with the FP32 model as the teacher and the fake-quantized model as the student.

**Checkpoint 2 (answer before moving on):**

4. Why does 90% unstructured sparsity often give no speedup on a standard CPU, and what two approaches would deliver real speedup?

5. A chain of conv layers has its channels uniformly scaled by 0.5. Roughly how much do the interior layers' parameters shrink?

6. Why is the loss term multiplied by $T^2$ in distillation?

---

### 7. Related Compression Techniques

| Technique | Idea | Worked arithmetic |
| --- | --- | --- |
| Low-rank factorization | $W\approx UV$ with $U\in\mathbb{R}^{m\times r}$, $V\in\mathbb{R}^{r\times n}$ | A 512×512 layer has 262,144 weights; rank 32 uses $32\cdot(512+512)=32{,}768$, an 8× reduction |
| Weight clustering / sharing | Store a small codebook and indices | Supported in some toolkits. TensorFlow's Model Optimization Toolkit includes clustering alongside quantization and pruning. |
| Efficient architectures | Depthwise-separable convolutions, grouped convolutions, small TCNs | Designed for low MACs from the start |
| Neural architecture search | Search for architectures meeting latency and memory budgets | Hardware-in-the-loop latency models improve fit |
| Early exit / dynamic computation | Skip layers for easy inputs | Adds latency variance, which complicates hard real-time budgets [arxiv](https://arxiv.org/pdf/2508.15008) |

---

### 8. Combining Techniques

**Ordering logic:**

1. **Choose or design an efficient architecture** first, since it sets the ceiling.
2. **Distill** into that architecture if a large teacher exists.
3. **Prune** (structured first for dense hardware) and **fine-tune with distillation**.
4. **Quantize**: PTQ if the model tolerates it, otherwise QAT, ideally with the FP32 model as teacher.
5. **Compile** for the target runtime and validate on the device.

**Interactions to watch:**

- Pruning changes weight distributions, so recalibrate after pruning.
- Sparse formats combined with quantization need explicit runtime support. NVIDIA's sparse-QAT recipe combines sparsity, quantization, and layer-wise distillation, with TensorRT and cuSPARSELt providing the sparse inference path. [nvidia](https://developer.nvidia.com/blog/?p=67288)
- Each additional stage compounds error, so evaluate after every stage, not just at the end.

**Example size arithmetic:** Structured width pruning that removes 25% of channels, applied to both sides of interior layers, cuts those layers' weights by about $1-0.75^2=43.75\%$. INT8 then divides the remaining storage by about 4 (less per-channel scale overhead). The combined effect is roughly a 7× reduction in weight storage for interior layers, before accounting for metadata and layers that stay in higher precision.

```mermaid
flowchart LR
    T["Trained FP32 model + metrics"] --> C["Compression job: distill, prune, quantize"]
    C --> R["Registry: artifact, config, calibration-set hash"]
    R --> V["Validation gate: accuracy per slice, flip rate, thresholds"]
    V --> B["Hardware-in-the-loop bench: p99 latency, RAM, energy"]
    B --> S["Signed release package"]
    S --> O["OTA staged rollout: shadow, canary, full"]
    O --> M["Field monitoring: drift, alarm rate, confidence"]
    M --> T
```

---

### 9. Hardware, Runtimes, and Real-Time Constraints

#### 9.1 Target Classes

| Target | Typical constraints | Common route |
| --- | --- | --- |
| MCU (Cortex-M, RISC-V) | Hundreds of KB RAM, no OS or minimal RTOS | INT8 QAT, tiny architectures, LiteRT for Microcontrollers or ExecuTorch with CMSIS-NN, vendor toolchains |
| Industrial gateway (Arm Cortex-A, x86) | Shared CPU, GB-scale RAM | INT8 with ONNX Runtime, LiteRT, or ExecuTorch; structured pruning |
| Edge GPU / NPU | Tensor cores or fixed-function accelerators | INT8/FP8 through TensorRT-style toolchains; 2:4 sparsity where supported |
| On-prem server | Throughput and cost | Weight-only INT8/INT4, FP8, batching |

Supporting facts: LiteRT for Microcontrollers lists Cortex-M, Tensilica HiFi, ARC, and RISC-V as targets with vendor backends such as Arm Ethos-U, NXP eIQ, and ST X-CUBE-AI. ExecuTorch's Cortex-M path uses CMSIS-NN-optimized INT8 operators. A 2025 survey reports that TensorFlow Lite/LiteRT remains dominant for microcontroller deployment because of its mature optimization ecosystem, while ExecuTorch offers closer PyTorch integration. [Beningo Embedded Group +2](https://www.beningo.com/embedded-technology-atlas/2026/pages/095-tensorflow-lite-micro-litert-for-microcontrollers.html)

#### 9.2 Real-Time and Determinism

- Design to the **worst case**: measure p99 (or maximum) latency on the actual device under load, not mean latency on a workstation.
- Prefer static graphs and pre-planned memory arenas on MCUs to avoid dynamic allocation jitter.
- Check frame-budget arithmetic explicitly: for the 60 fps camera, 16.7 ms minus 3 ms of surrounding work leaves about 13 ms. A model with p99 of 12 ms leaves very little margin for scheduling jitter.
- Compressed models can change cache and memory behavior, so re-measure after every compression step.

#### 9.3 Energy and Memory Movement

Off-chip memory accesses typically cost far more energy than arithmetic operations, so reducing the bytes moved often cuts energy more than reducing MACs. Smaller weights also improve cache hit rates and shorten OTA payloads and update windows.

#### 9.4 Safety, Security, and Governance

- **A compressed model is a new model.** Version it, record the compression config, calibration-set hash, and metrics, and re-run validation and any required review.
- [Inference] Do not make a probabilistic learned model the sole basis of a safety function. Keep hard limits, interlocks, and fallbacks outside the model.
- Sign model artifacts and verify integrity at load time, especially for OTA updates.
- [Inference] Robustness to input perturbations and adversarial examples can change under compression, so include perturbation tests in validation rather than assuming equivalence with the float model.

---

### 10. Validation and Benchmarking

**What to measure:**

- **Task metrics:** F1, AUROC, RMSE/MASE, detection delay. Report them **per slice** (each fault type, operating regime, product variant, sensor) as well as overall.
- **Fidelity to the reference model:** prediction flip rate and output deviation versus the FP32 model on a held-out set.
- **Calibration:** quantization can shift confidence, so re-check expected calibration error and decision thresholds.
- **Resource metrics on the target:** p50/p99 latency, peak RAM, flash, energy per inference.
- **Regression tests:** a set of golden inputs (including fault cases and edge cases) with expected outputs and tolerances.

Compression can disproportionately hurt underrepresented examples, so check rare-fault slices explicitly rather than trusting an aggregate accuracy figure. [Inference] This risk is especially relevant in industrial datasets where faults are rare.

```python
@torch.no_grad()
def flip_rate(ref, cand, X):
    ref.eval(); cand.eval()
    return (ref(X).argmax(1) != cand(X).argmax(1)).float().mean().item()

@torch.no_grad()
def latency_ms(model, x, warmup=20, iters=200):
    model.eval()
    for _ in range(warmup):
        model(x)
    ts = []
    for _ in range(iters):
        t0 = time.perf_counter(); model(x); ts.append((time.perf_counter() - t0) * 1e3)
    ts.sort()
    return ts[len(ts) // 2], ts[int(0.99 * len(ts)) - 1]        # p50, ~p99

x1 = Xte[:1]
print("flip rate (slim vs base):", flip_rate(base, slim, Xte))
print("latency p50/p99 ms  base:", latency_ms(base, x1), " slim:", latency_ms(slim, x1))
```

Caution: fake-quantized simulation models are typically *slower* than float models on a workstation because they add rounding operations. Their latency says nothing about integer-kernel latency, so benchmark the exported model on the actual target runtime and hardware.

---

### 11. Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Large accuracy drop after PTQ | Outlier activations, per-tensor scales, unrepresentative calibration | Per-channel weights, percentile/MSE calibration, include rare regimes, keep sensitive layers in higher precision, use QAT |
| QAT does not recover accuracy | Learning rate too high, too few epochs, poor scale initialization | Lower LR, calibrate before fine-tuning, distill from the FP32 model |
| Pruned model collapses | Pruned too fast or too much, pruned first/last layers | Gradual schedule, per-layer caps, longer fine-tuning |
| No speedup after pruning | Unstructured zeros on dense kernels | Structured pruning, or N:M sparsity on supporting hardware |
| Quantized model slower than float | Unsupported ops causing dequantize/requantize round trips; very small batch | Inspect the runtime graph, fuse or replace ops, change formats |
| Device outputs differ from simulation | Rounding/requantization behavior, accumulator width, operator fusion | Compare against golden inputs on the device; align quantization parameters |
| Alarm rate shifts in the field | Changed confidence or score distribution | Re-tune thresholds on validation data; monitor alarm rate |
| Good overall metric but misses rare faults | Slice-level degradation hidden by averages | Per-slice metrics and targeted calibration or fine-tuning data |
| Distilled student underperforms | Capacity gap or teacher errors | Larger student, teaching assistant, add feature-level losses, validate on true labels |

---

### 12. Choosing an Approach

```mermaid
flowchart TD
    A["Model misses a deployment budget"] --> B{"Which budget is violated?"}
    B -- "Flash / model file size" --> C["Quantize weights first: INT8 or INT4 weight-only"]
    B -- "Latency or energy" --> D{"Target has integer or sparse acceleration?"}
    B -- "Both RAM and latency on tiny MCU" --> E["Redesign small architecture, distill, then INT8 QAT"]
    D -- "Integer units, no sparse support" --> F["INT8 PTQ, then QAT if accuracy drops"]
    D -- "2:4 sparse tensor cores" --> G["2:4 sparsity with fine-tuning, plus INT8 or FP8"]
    D -- "Neither" --> H["Structured pruning plus distillation, then INT8"]
    C --> I{"Accuracy within tolerance on all fault slices?"}
    F --> I
    G --> I
    H --> I
    E --> I
    I -- No --> J["Raise precision on sensitive layers, use QAT, or distill from FP32 teacher"]
    I -- Yes --> K["Validate on target hardware and release"]
    J --> I
```

**Application patterns:**

| Use case | Typical target | Common techniques |
| --- | --- | --- |
| Vibration anomaly detection on a sensor node | MCU | Small 1D-CNN or autoencoder, INT8 QAT, structured pruning |
| Machine-vision defect detection at line speed | Edge GPU or NPU | INT8 PTQ/QAT, structured pruning with distillation, runtime compilation |
| Predictive-maintenance forecasting at a gateway | Gateway CPU | Distill a large forecaster into a compact student, then INT8 |
| Operator assistant (language model) on-premises | Server or edge GPU | Weight-only INT4/INT8 or FP8, cache-aware serving |
| Digital-twin surrogate on a controller | Embedded SoC | Distilled surrogate, INT8, bounded-latency kernels |

**Checkpoint 3 (answer before moving on):**

7. A pruned model has 80% sparsity, yet its p99 latency on a gateway is unchanged. List two causes and a fix.

8. Why must calibration data for a bearing-fault detector include fault recordings?

9. Why should validation report metrics per fault type rather than a single accuracy?

---

### Checkpoint Answer Key

1. $0.33/0.0125=26.4\rightarrow26$, so $q=26+96=122$ and $\hat{x}=0.0125\times26=0.325$. The error is $0.005$, which is below $s/2=0.00625$.
2. Effective bits per weight are $4+16/64=4.25$, so $25\times10^6\times4.25/8\approx13.3$ MB.
3. Healthy-only calibration can set activation ranges too small, so fault-induced excursions saturate (clip) and the detector may lose the amplitude information that distinguishes faults.
4. Unstructured zeros are still stored and processed by dense kernels, so the same number of MACs and memory reads occurs. Real speedup needs sparse formats or kernels, N:M sparsity on supporting hardware, or structured pruning that produces a genuinely smaller dense model.
5. With both input and output channels scaled by 0.5, interior-layer weights scale by $0.5^2=0.25$, so about 75% fewer weights.
6. Dividing logits by $T$ shrinks the gradients of the soft-target term by about $1/T^2$. Multiplying by $T^2$ restores its magnitude so it stays comparable to the cross-entropy term.
7. Causes: the weights are stored and computed densely (unstructured zeros), or the runtime lacks sparse kernels; also, latency may be dominated by operations that pruning does not touch (pre-processing, memory movement). Fix: use structured pruning or supported N:M sparsity, then re-measure on the target.
8. Calibration sets the value ranges and scales. If fault conditions are missing, the ranges can be too narrow for fault signals, causing clipping and degraded detection.
9. An aggregate accuracy can hide degradation on rare faults that compression disproportionately harms. Per-slice metrics expose those regressions.

---

**Key Points**

- Compression serves measurable budgets: flash, RAM, p99 latency, energy, and cost. Judge every technique on the target hardware.
- Quantization maps values to low-bit integers through a scale and zero-point. Granularity (per-channel or per-group), calibration quality, and outlier handling decide the outcome. PTQ is cheap, while QAT recovers accuracy at lower bit-widths.
- Pruning only pays off if the sparsity pattern matches the hardware: structured pruning yields a smaller dense model, and N:M patterns need accelerator support. Unstructured sparsity alone rarely speeds up dense kernels.
- Distillation trains a smaller student from a teacher's soft outputs, and is especially useful for turning unlabeled plant data into training signal.
- The techniques compose (distill, prune, quantize, compile), but each stage compounds error, so validate after each stage, per fault slice, on the real device.
- A compressed model is a new model: version it, re-validate it, re-tune thresholds, and keep safety logic outside the learned component.

**Conclusion**

Compression turns a model that works in a notebook into one that fits and meets deadlines on industrial hardware. The most reliable workflow is empirical: set budgets, apply the cheapest technique that closes the gap (usually quantization first, then structured pruning or distillation), and verify per-slice accuracy and p99 latency on the target. Tooling is consolidating quickly: PyTorch quantization work is moving to torchao, TensorFlow Lite is now LiteRT, and ExecuTorch is gaining embedded support. Pin versions and re-check documentation before committing to a toolchain.

**Next Steps**

- Run the Common Setup, QAT, pruning, and distillation examples, then rerun them with a harder task (lower impulse amplitude) so the differences become visible.
- Export a real model through the toolchain of your target (ExecuTorch, LiteRT, ONNX Runtime, or TensorRT) and compare device outputs against the simulated model on golden inputs.
- Build a per-slice validation report and a p99 latency benchmark on the actual hardware.
- Add compression artifacts, calibration-set hashes, and signed releases to your MLOps pipeline.

**Related Topics**

- Edge AI deployment and runtime selection (ExecuTorch, LiteRT, ONNX Runtime, TensorRT)
- Hardware-aware neural architecture search
- Parameter-efficient fine-tuning (LoRA, adapters) combined with quantization
- Weight-only low-bit quantization for large models (AWQ, GPTQ, FP8/FP4)
- Federated and on-device learning for sensor fleets
- MLOps for CPS: model registries, OTA updates, shadow deployment, drift monitoring
- Uncertainty calibration and thresholding for anomaly detection
- Functional safety and assurance of machine-learning components

**Sources and Verification Notes**

- Tooling statements come from documents retrieved in October 2026: PyTorch quantization documentation (last updated May 2026), torchao API pages, a 2025 microcontroller quantization survey, the Google LiteRT rename announcement, an Arm ExecuTorch Cortex-M article (October 19, 2026), an Embedded-ML write-up, and NVIDIA Model Optimizer and TensorRT sparsity documentation. Some items come from secondary or vendor sources, and APIs and version plans may have changed since retrieval.
- [Unverified] Foundational references named from memory and not re-checked this session: knowledge distillation (arXiv:1503.02531), Deep Compression (arXiv:1510.00149), integer-arithmetic-only inference (arXiv:1712.05877), "To prune or not to prune" (arXiv:1710.01878), lottery ticket hypothesis (arXiv:1803.03635), GPTQ (arXiv:2210.17323), AWQ (arXiv:2306.00978), SmoothQuant (arXiv:2211.10438), FitNets (arXiv:1412.6550), Network Slimming (arXiv:1708.06519), a neural-network quantization white paper (arXiv:2106.08295), Uninformed Students (arXiv:1911.02357), SparseGPT (arXiv:2301.00774), Wanda (arXiv:2306.11695). Confirm identifiers before citing.
- Code behavior may vary across library versions and hardware. The synthetic-data examples illustrate workflows and do not demonstrate performance on real machines. Fake-quantization results do not equal integer-kernel results on a device.