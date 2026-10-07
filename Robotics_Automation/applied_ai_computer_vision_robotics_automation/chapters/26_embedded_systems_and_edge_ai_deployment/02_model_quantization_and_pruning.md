## Model Quantization and Pruning


### Conceptual Overview

Model quantization and pruning are the two primary model compression techniques used to make trained neural networks — including the large VLA and perception models increasingly deployed on robots — fit within the memory, compute, and power budgets of embedded compute platforms. Both techniques trade some measure of model fidelity for reduced size and faster inference, but they operate on different aspects of the model: quantization reduces the numerical precision used to represent weights and activations, while pruning removes parameters or structural components entirely. In practice, the two are frequently combined, along with knowledge distillation, as complementary stages in a single deployment optimization pipeline.

### Quantization: Reducing Numerical Precision

Quantization converts a model's weights (and often its activations) from a higher-precision numerical format — typically 32-bit floating point (FP32) — to a lower-precision format, reducing both memory footprint and the computational cost of arithmetic operations.

| Precision Format | Bits | Typical Use |
| --- | --- | --- |
| FP32 (single precision float) | 32 | Standard training precision; baseline for comparison |
| FP16 / BF16 (half precision float) | 16 | Common inference precision; minimal accuracy loss, roughly 2x memory reduction |
| INT8 | 8 | Common edge-deployment target; roughly 4x memory reduction vs. FP32, larger hardware throughput gains on INT8-optimized accelerators |
| INT4 / lower | 4 or fewer | Aggressive compression, most relevant for very large models where memory bandwidth is the dominant bottleneck; larger accuracy risk |

### Post-Training Quantization vs. Quantization-Aware Training

Two structurally different workflows exist for producing a quantized model, distinguished by whether quantization effects are considered during training or applied only afterward:

- **Post-Training Quantization (PTQ)**: A model is trained normally in full precision, then converted to lower precision after the fact, typically using a small calibration dataset to determine appropriate scaling factors for each layer's weight/activation distribution. PTQ is fast and requires no retraining, but can incur larger accuracy degradation, particularly at aggressive bit-widths (INT8 and below) or for models with wide dynamic ranges in their activations.
- **Quantization-Aware Training (QAT)**: Quantization effects (simulated low-precision rounding) are introduced during training itself, typically via "fake quantization" operations inserted into the forward pass that allow gradients to still flow through in a continuous approximation. This allows the model's weights to adapt to the precision loss during optimization, generally yielding better final accuracy than PTQ at the same target bit-width, at the cost of requiring a full (or partial) retraining/fine-tuning pass rather than a quick post-hoc conversion.

### Quantization Workflow Diagram

```mermaid
flowchart TB
    A[Trained FP32 model] --> B{Quantization Strategy}

    B -->|Post-Training Quantization| C[Calibration pass: small representative dataset]
    C --> D[Determine per-layer scale/zero-point parameters]
    D --> E[Convert weights/activations to target precision - e.g. INT8]
    E --> F[Quantized model - ready for deployment]

    B -->|Quantization-Aware Training| G[Insert fake-quantization ops into training graph]
    G --> H[Fine-tune or retrain with simulated low-precision rounding]
    H --> I[Convert to true low-precision representation post-training]
    I --> F

    F --> J[Deploy to embedded compute platform]
    J --> K[Validate accuracy vs. FP32 baseline on target task]
    K -->|Unacceptable degradation| L[Consider mixed precision or revert critical layers to higher precision]
    K -->|Acceptable| M[Proceed to production deployment]
```

### Mixed-Precision Strategies

Rather than uniformly quantizing an entire model to a single target precision, mixed-precision approaches selectively keep certain layers (commonly the first and last layers, or layers identified as particularly sensitive to quantization error) at higher precision while aggressively quantizing the remainder. This is a common practical compromise when uniform aggressive quantization produces unacceptable accuracy loss on a subset of the model's behavior, allowing most of the size/speed benefit of low precision while protecting the specific components most responsible for output quality.

### Pruning: Removing Parameters

Pruning reduces model size by removing weights, neurons, channels, or entire structural blocks identified as contributing little to model output, based on some importance criterion (commonly magnitude-based: smaller-magnitude weights are assumed less important).

| Pruning Type | Granularity | Hardware Efficiency |
| --- | --- | --- |
| **Unstructured pruning** | Individual weights removed anywhere in a weight matrix | Produces sparse matrices; requires specialized sparse-matrix hardware/kernels to realize actual speedup, otherwise no inference-time benefit despite reduced parameter count |
| **Structured pruning** | Entire channels, filters, attention heads, or layers removed | Produces a genuinely smaller dense model; speedup is realized on standard hardware without requiring sparse-matrix support |

This distinction matters significantly for embedded deployment: unstructured pruning can reduce a model's stored parameter count substantially without providing any inference speedup on hardware lacking sparse-matrix acceleration, whereas structured pruning produces an actually smaller dense computation graph that runs faster on essentially any hardware, at the cost of typically being a coarser, less flexible form of compression (removing an entire channel or head rather than selectively removing individual less-important weights).

### Pruning Workflow

```mermaid
flowchart TB
    A[Trained model] --> B[Compute importance scores per weight/channel/head]
    B --> C{Pruning Granularity}

    C -->|Unstructured| D[Remove individual low-magnitude weights]
    C -->|Structured| E[Remove entire channels/filters/heads/layers]

    D --> F[Sparse weight matrices]
    E --> G[Smaller dense model]

    F --> H{Hardware supports sparse acceleration?}
    H -->|Yes| I[Realized speedup + memory reduction]
    H -->|No| J[Memory reduction only - no inference speedup]

    G --> K[Speedup + memory reduction on standard hardware]

    I --> L[Fine-tune to recover accuracy]
    J --> L
    K --> L
    L --> M[Deploy pruned model]
```

### Iterative Pruning and Fine-Tuning

Pruning is rarely applied as a single one-shot operation on a fully trained model without follow-up. The common practical pattern is iterative: prune a modest fraction of the model, fine-tune to recover accuracy lost from the removed parameters, then repeat pruning at a slightly more aggressive threshold, continuing until either a target sparsity/size is reached or accuracy degradation becomes unacceptable. This iterative approach generally preserves more accuracy at a given final compression ratio than pruning the full target amount in a single pass and fine-tuning only once afterward.

### Combining Quantization and Pruning

Because quantization and pruning act on different axes of model compression (numerical precision vs. parameter count/structure), they are frequently combined for maximum compression, typically applied sequentially: prune first to reduce parameter count and structural complexity, then quantize the resulting smaller model to reduce per-parameter storage and computation cost, often followed by a final fine-tuning pass to recover any accuracy lost across both compression stages combined.

### Combined Compression Pipeline

```mermaid
flowchart LR
    A[Trained FP32 model] --> B[Iterative structured/unstructured pruning + fine-tuning]
    B --> C[Pruned model: reduced parameter count]
    C --> D[Quantization: PTQ or QAT]
    D --> E[Pruned + quantized model]
    E --> F[Final fine-tuning pass: recover combined accuracy loss]
    F --> G[Deploy to embedded compute platform]
```

### Practical Trade-offs Specific to Robotics Deployment

For robotics specifically — where inference often sits directly in a real-time control or perception loop feeding actuator commands — compression decisions carry considerations beyond generic model-serving contexts:

- **Latency consistency, not just average speed**: A control loop typically has a hard or soft real-time deadline; a compressed model's worst-case latency (not just average or median) matters for maintaining stable control, making variance in inference time a relevant metric alongside raw throughput.
- **Accuracy degradation location matters, not just magnitude**: A small average accuracy drop concentrated in rare but safety-relevant cases (e.g., missed detection of an obstacle in unusual lighting) can be more consequential for a robot than a similarly-sized average drop spread evenly across common cases, making task-specific validation on a representative and safety-relevant test distribution more important than a single aggregate accuracy metric.
- **Hardware-software co-design**: The actual speedup realized from a given compression strategy depends heavily on whether the target embedded compute platform's software stack and accelerator hardware actually support the resulting model structure (e.g., sparse-matrix acceleration for unstructured pruning, INT8 tensor cores for quantized inference) — validating this compatibility is a necessary step rather than an assumption.

**[Inference]** Given that embedded robotics compute platforms vary substantially in their support for sparse computation and specific low-precision formats (as covered under embedded compute platforms for robotics), the choice between structured and unstructured pruning, and between specific quantization bit-widths, should generally be made with the target deployment hardware's actual accelerator capabilities in mind, rather than choosing a compression strategy in the abstract and only later checking hardware compatibility.

### Practical Design Guidance

1. Start with quantization before pruning when time/resources are limited, since quantization (particularly PTQ to FP16 or INT8) is typically faster to apply and validate, and often provides substantial size/speed benefit with comparatively low accuracy risk relative to aggressive pruning.
2. Prefer structured pruning over unstructured pruning when the target hardware lacks sparse-matrix acceleration support, since unstructured pruning's parameter-count reduction will not translate into actual inference speedup on such hardware.
3. Use quantization-aware training rather than post-training quantization when accuracy at the target bit-width (particularly INT8 or lower) is critical and a retraining/fine-tuning budget is available.
4. Apply pruning iteratively with fine-tuning between rounds rather than pruning to the full target compression ratio in a single pass.
5. Validate compressed models against task-specific, safety-relevant test distributions rather than relying solely on aggregate accuracy metrics, particularly for perception components feeding safety-critical robot behavior.
6. Confirm the target embedded platform's actual hardware/software support for the resulting compressed model structure (sparse computation, specific low-precision formats) before committing to a compression strategy, rather than assuming theoretical compression gains will translate directly into deployment-time benefit.

**Related Topics / Next Steps:**

- Embedded compute platforms for robotics (hardware accelerator support constraining compression strategy choice)
- Knowledge distillation as a complementary model compression technique
- Real-time inference latency profiling and worst-case timing analysis
- ONNX and TensorRT deployment pipelines for optimized inference
- VLA model deployment constraints on resource-limited robot hardware
- Mixed-precision inference and layer-sensitivity analysis for quantization
- Task-specific validation methodology for compressed perception models