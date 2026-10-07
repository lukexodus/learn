## Efficient Architectures for Edge Devices


### Overview

Edge deployment — running vision models directly on robots, drones, embedded controllers, or mobile devices rather than in the cloud — imposes constraints absent from server-side deployment: limited compute (no dedicated high-power GPU), tight memory budgets, power/thermal limits (battery-powered platforms), and hard real-time latency requirements for control loops. Efficient architecture design addresses these constraints through structural choices that reduce parameter count and computational cost (FLOPs) while attempting to preserve accuracy, rather than through post-hoc compression alone (covered separately under quantization/pruning).

### The Core Efficiency Trade-off

Nearly all efficient architecture design navigates a three-way trade-off between accuracy, model size (parameters/memory), and computational cost (FLOPs, which correlates with but is not identical to latency, since latency also depends on memory bandwidth, hardware parallelism, and operator support). **[Inference]** FLOPs and actual on-device latency do not always correlate tightly across different hardware targets, since a model with fewer FLOPs but more memory-bandwidth-intensive operations (e.g., depthwise convolutions, which have low arithmetic intensity) can be slower in practice on hardware where memory access, not compute, is the bottleneck — this is a well-documented gap between theoretical efficiency metrics and measured on-device performance, motivating hardware-aware design approaches discussed below.

### Depthwise Separable Convolution: The Foundational Technique

As established in convolution/receptive field fundamentals, depthwise separable convolution factorizes a standard convolution into a depthwise step (one spatial filter per input channel) and a pointwise ($1\times1$) step mixing channels:

$$\text{Standard: } k^2 \cdot C_{in} \cdot C_{out} \cdot H \cdot W \qquad \text{Separable: } k^2 \cdot C_{in} \cdot H \cdot W + C_{in}\cdot C_{out} \cdot H \cdot W$$

**[Confirmed]** This factorization, the basis of MobileNet, typically reduces computation by a factor of roughly $C_{out}$ (modulated by kernel size) relative to standard convolution, making it the foundational building block for essentially all subsequent mobile/edge-oriented CNN architectures.

### MobileNet Family

#### MobileNetV1

**[Confirmed]** MobileNetV1 (2017) introduced depthwise separable convolutions as its core building block throughout the network, along with two global hyperparameters for tuning the efficiency/accuracy trade-off without architectural redesign: a **width multiplier** $\alpha$ (uniformly scaling channel counts) and a **resolution multiplier** $\rho$ (uniformly scaling input resolution) — allowing a single architecture family to target a range of compute budgets by adjusting these scalars.

#### MobileNetV2: Inverted Residuals and Linear Bottlenecks

**[Confirmed]** MobileNetV2 introduced the **inverted residual block**: unlike standard ResNet bottlenecks that compress channels before the expensive operation, MobileNetV2's block *expands* channels (via a $1\times1$ conv) before the depthwise convolution, then projects back down (via another $1\times1$ conv) — the inverse channel pattern of a standard ResNet bottleneck, motivating the "inverted" name.

```mermaid
flowchart TD
    A[Input, low-dim channels] --> B[1x1 conv: expand channels, ReLU6]
    B --> C[3x3 depthwise conv, ReLU6]
    C --> D[1x1 conv: project back to low-dim, LINEAR no activation]
    D --> E{Stride 1 and same input/output channels?}
    E -->|Yes| F[Add skip connection from input]
    E -->|No| G[No skip connection]
```

**[Confirmed]** The final projection layer uses a **linear** (no nonlinearity) activation rather than ReLU — this "linear bottleneck" design choice was specifically justified by the authors' analysis that ReLU applied to low-dimensional feature spaces (the compressed bottleneck channels) can destroy significant information, since ReLU's zeroing of negative values is more destructive when there are few channels to begin with, whereas the same nonlinearity in the wider expanded representation loses comparatively less information.

#### MobileNetV3

**[Confirmed]** MobileNetV3 combined the inverted residual/linear bottleneck design with **Neural Architecture Search (NAS)** to automatically tune per-layer configuration, introduced the **h-swish** activation (a hardware-efficient piecewise-linear approximation of the swish function, cheaper to compute on quantized/fixed-point mobile hardware than the smooth sigmoid-based swish), and incorporated lightweight **Squeeze-and-Excitation (SE) blocks** for channel-wise attention at select layers, in a design explicitly optimized jointly for accuracy and measured on-device latency rather than FLOPs alone.

### ShuffleNet: Channel Shuffle for Grouped Convolutions

**[Confirmed]** ShuffleNet's core contribution is the **channel shuffle** operation, addressing a specific limitation of grouped convolutions (splitting channels into independent groups, each convolved separately, reducing computation): naive stacking of grouped convolutions restricts information flow strictly within each channel group across layers, since no cross-group mixing occurs. Channel shuffle interleaves channels across groups between successive grouped convolution layers, restoring cross-group information flow at negligible computational cost (a pure reindexing/permutation operation with no learned parameters).

#### Diagram: Channel Shuffle Operation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 550 220">
<text x="275" y="24" font-size="16" text-anchor="middle" font-weight="bold">Channel Shuffle (svg_diagram)</text>
<g transform="translate(40,60)">
<text x="60" y="-10" font-size="11" text-anchor="middle">Before shuffle (grouped)</text>
<rect x="0" y="0" width="40" height="30" fill="#4A90D9" />
<rect x="40" y="0" width="40" height="30" fill="#4A90D9" />
<rect x="80" y="0" width="40" height="30" fill="#E27D60" />
<rect x="120" y="0" width="40" height="30" fill="#E27D60" />
<text x="20" y="50" font-size="9" text-anchor="middle">Group A</text>
<text x="100" y="50" font-size="9" text-anchor="middle">Group B</text>
</g>
<line x1="230" y1="90" x2="290" y2="90" stroke="black" stroke-width="2" marker-end="url(#arS)" />
<g transform="translate(320,60)">
<text x="60" y="-10" font-size="11" text-anchor="middle">After shuffle (interleaved)</text>
<rect x="0" y="0" width="40" height="30" fill="#4A90D9" />
<rect x="40" y="0" width="40" height="30" fill="#E27D60" />
<rect x="80" y="0" width="40" height="30" fill="#4A90D9" />
<rect x="120" y="0" width="40" height="30" fill="#E27D60" />
<text x="80" y="50" font-size="9" text-anchor="middle">mixed groups feed next grouped conv</text>
</g>
</svg>

### EfficientNet: Compound Scaling

Prior efficient architectures were typically scaled by adjusting a single dimension (depth, width, or input resolution) independently. **[Confirmed]** EfficientNet's core contribution was **compound scaling**: a principled joint scaling of network depth $d$, width $w$, and input resolution $r$ using a single compound coefficient $\phi$ and fixed scaling constants $\alpha, \beta, \gamma$ derived from a small grid search on the base architecture:

$$d = \alpha^\phi, \qquad w = \beta^\phi, \qquad r = \gamma^\phi, \qquad \text{subject to } \alpha \cdot \beta^2 \cdot \gamma^2 \approx 2$$

**[Confirmed]** The authors' motivating observation was that scaling only one dimension (e.g., only adding more layers, or only widening channels) yields diminishing accuracy returns past a certain point, while jointly and proportionally scaling all three dimensions together — since a higher-resolution input benefits from a correspondingly deeper network (larger receptive field needed to cover a bigger image) and wider network (finer-grained features to capture with more detail available) — achieves better accuracy for the same total computational budget than any single-dimension scaling strategy. The base architecture (EfficientNet-B0) was itself found via neural architecture search using the MobileNetV2 inverted-residual block with added Squeeze-and-Excitation attention as its core search space component.

### Hardware-Aware Neural Architecture Search

**[Confirmed]** Later efficient architectures (MobileNetV3, and hardware-specific variants from subsequent research) increasingly incorporate **measured on-device latency**, rather than proxy metrics like FLOPs or parameter count, directly into the NAS search objective — reflecting the documented gap between FLOP count and actual latency across different hardware backends (mobile CPU vs. GPU vs. dedicated neural accelerator/NPU, each with different relative costs for depthwise vs. pointwise vs. standard convolutions). This is why an architecture optimal for one edge hardware target (e.g., a mobile phone SoC) is not guaranteed optimal for a different target (e.g., a microcontroller-class NPU or an FPGA-based robotics vision accelerator).

### Efficient Architecture Selection Guide

```mermaid
flowchart TD
    A[Edge Deployment Target] --> B{Hard real-time / very constrained compute e.g. MCU, low-power drone}
    B -->|Yes| C[MobileNetV3-Small or smaller EfficientNet variant]
    B -->|No, moderate compute e.g. embedded GPU/NPU| D{Accuracy is top priority within budget?}
    D -->|Yes| E[EfficientNet with compound scaling tuned to budget]
    D -->|No, simplicity/established tooling priority| F[MobileNetV2 or ShuffleNetV2]
    A --> G{Target hardware has known latency profile for specific ops?}
    G -->|Yes| H[Use hardware-aware NAS results or benchmark candidates directly on target device]
    G -->|No, unknown/general deployment| I[Default to FLOPs/parameter-based selection, validate empirically]
```

### Practical Deployment Considerations for Robotics

- **Benchmark on target hardware, not FLOPs alone**: given the documented gap between FLOPs and measured latency, **[Inference]** a robotics team selecting an edge vision architecture should validate candidate models' actual inference latency and power draw on the specific target hardware (e.g., a specific embedded GPU, NPU, or microcontroller) rather than relying solely on published FLOP/parameter comparisons from architecture papers, since relative rankings can shift meaningfully across hardware platforms.
- **Complementary compression techniques**: efficient architecture choice is typically combined with, not a substitute for, post-training quantization (INT8 or lower precision inference) and pruning, since these techniques operate at a different level (numerical precision and redundant-weight removal) than architectural efficiency (structural computation reduction) and their benefits are largely additive.
- **Operator support constraints**: depthwise convolutions, while computationally cheap in FLOPs, are not uniformly well-optimized across all inference runtimes and hardware accelerators; **[Unverified]** some embedded NPU toolchains have historically had less mature depthwise convolution kernels than standard convolution kernels, which can erode the theoretical efficiency advantage in practice — this varies by specific hardware/toolchain generation and should be verified for the target deployment platform rather than assumed.

**Related Topics**

- Quantization and post-training INT8 inference for edge deployment
- Neural network pruning and structured sparsity
- Knowledge distillation for compressing large models into efficient students
- Neural Architecture Search (NAS) methodologies
- Squeeze-and-Excitation and other lightweight attention mechanisms
- TensorRT, TFLite, and ONNX Runtime deployment pipelines for embedded inference