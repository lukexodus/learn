## On-Device Deployment Pipelines


### Overview

An on-device deployment pipeline is the sequence of transformations that takes a trained model from a development framework (e.g., PyTorch, TensorFlow) to a form that executes efficiently within the compute, memory, power, and latency constraints of an embedded target. Unlike server deployment, where a model can often be served directly through a framework's native runtime, edge deployment typically requires format conversion, graph optimization, quantization, and hardware-specific compilation before the model can run on the target accelerator.

### Pipeline Stages

**Key Points**

- The pipeline is generally linear but iterative: profiling results from later stages (e.g., latency on target hardware) frequently force revisiting earlier stages (e.g., choosing a more aggressive quantization scheme).
- Each stage introduces a trade-off between model fidelity (accuracy) and deployability (size, latency, power).

```mermaid
flowchart LR
    A[Trained Model - PyTorch/TF] --> B[Export to Intermediate Format]
    B --> C[Graph Optimization]
    C --> D[Quantization]
    D --> E[Hardware-Specific Compilation]
    E --> F[On-Device Runtime Integration]
    F --> G[Profiling and Validation]
    G -->|Feedback: latency/accuracy misses| B
    G --> H[Production Deployment]
```

### Stage 1: Model Export and Intermediate Representation

Training frameworks are generally unsuitable for direct on-device execution due to their reliance on dynamic graphs, Python runtime overhead, and unoptimized memory layouts. Models are typically exported to an intermediate representation (IR) that decouples the model definition from the training framework.

- **ONNX (Open Neural Network Exchange):** A framework-agnostic graph format widely supported across export tools (`torch.onnx.export`, `tf2onnx`) and accepted as input by most edge compilers.
- **TorchScript:** PyTorch's native serialization format, produced via tracing (`torch.jit.trace`) or scripting (`torch.jit.script`), useful when target runtimes support LibTorch directly.
- **TFLite FlatBuffer format:** TensorFlow's dedicated mobile/edge serialization format, produced via the TFLite Converter.

[Inference] Tracing-based export (as opposed to scripting) can silently fail to capture data-dependent control flow (e.g., conditional branches based on tensor values), so models with dynamic control flow generally require scripting or manual graph annotation to export correctly.

### Stage 2: Graph Optimization

Prior to quantization, the computation graph is optimized to reduce redundant operations and improve execution efficiency on target hardware.

- **Operator fusion:** Combining sequences of operations (e.g., Conv2D → BatchNorm → ReLU) into a single fused kernel, reducing memory read/write overhead between layers.
- **Constant folding:** Pre-computing subgraphs that depend only on constant inputs at compile time rather than at inference time.
- **Dead code elimination:** Removing training-only nodes (dropout layers, auxiliary output heads used only for loss computation) that have no effect on inference output.
- **Layout transformation:** Converting tensor memory layout (e.g., NCHW to NHWC) to match the layout expected by the target accelerator's kernels for optimal memory access patterns.

### Stage 3: Quantization

Quantization reduces numerical precision of weights and activations, most commonly from 32-bit floating point (FP32) to 8-bit integer (INT8), reducing both memory footprint and compute cost, since integer arithmetic is substantially cheaper on most embedded NPUs/DSPs than floating-point arithmetic.

The core quantization mapping from a floating-point value $x$ to a quantized integer $q$ is:

$$q = \text{round}\left(\frac{x}{s}\right) + z$$

where $s$ is the scale factor and $z$ is the zero-point, and dequantization recovers an approximation of the original value:

$$x \approx s \times (q - z)$$

**Quantization Approaches**

| Method | Description | Accuracy Impact | Calibration Data Needed |
| --- | --- | --- | --- |
| Post-Training Quantization (PTQ), dynamic | Weights quantized offline, activations quantized at runtime | Moderate | No |
| Post-Training Quantization (PTQ), static | Both weights and activations quantized offline using a calibration dataset | Low-Moderate | Yes (representative sample) |
| Quantization-Aware Training (QAT) | Fake-quantization nodes inserted during training so the model learns to compensate for quantization error | Lowest | Yes (full retraining) |

[Inference] QAT generally yields better accuracy retention than static PTQ for aggressive quantization (e.g., INT4) or for models sensitive to quantization noise (e.g., detection heads with fine-grained regression outputs), at the cost of requiring access to the original training pipeline and labeled data, which is not always available at deployment time.

### Stage 4: Hardware-Specific Compilation

The optimized, quantized graph is compiled into a format executable by the target accelerator's runtime. This stage is highly platform-dependent:

- **NVIDIA Jetson platforms:** Models are typically converted to **TensorRT** engines, which perform kernel auto-tuning specific to the target GPU's compute capability, and produce a serialized `.engine` file.
- **Google Coral / Edge TPU:** Models must be fully INT8-quantized and compiled with the Edge TPU Compiler, which maps supported operations to the Edge TPU and falls back to CPU execution for unsupported ops (with a corresponding latency penalty at each fallback boundary).
- **ARM Cortex-M / microcontrollers:** Toolchains such as **TensorFlow Lite Micro** or **CMSIS-NN** compile the model into a C/C++ source array embedded directly into firmware, since these targets typically lack a filesystem or dynamic loader.
- **Qualcomm/MediaTek mobile SoCs:** The **Qualcomm Neural Processing SDK (SNPE)** or vendor-specific NNAPI delegates compile models for the DSP/NPU on the SoC.

**Example: TensorRT Compilation Flow**

```bash
# Export PyTorch model to ONNX
python export.py --weights model.pt --output model.onnx --opset 13

# Build a TensorRT engine with INT8 calibration
trtexec --onnx=model.onnx \
        --int8 \
        --calib=calibration_cache.bin \
        --saveEngine=model_int8.engine \
        --workspace=4096
```

[Unverified] Exact `trtexec` flags and calibration cache formats vary across TensorRT versions; the invocation above reflects a common pattern rather than a guaranteed-compatible command for every TensorRT release.

### Stage 5: On-Device Runtime Integration

The compiled model artifact is loaded by a lightweight runtime embedded in the robot's software stack. Common integration patterns:

- **Inference-as-a-node (ROS 2):** Wrapping the model runtime inside a ROS 2 node that subscribes to sensor topics (e.g., `/camera/image_raw`) and publishes inference results (e.g., `/detections`), decoupling the model from the rest of the robot's control stack via message passing.
- **Zero-copy memory sharing:** On unified-memory SoCs (e.g., Jetson's shared CPU/GPU memory), avoiding redundant host-to-device copies by using DMA-mapped buffers directly between the camera driver and the inference engine.
- **Double-buffering pipelines:** Overlapping frame capture, preprocessing, and inference across pipeline stages so that inference on frame $n$ occurs concurrently with capture of frame $n+1$, improving effective throughput without reducing per-frame latency.

### Stage 6: Profiling and Validation

Before production rollout, deployed models are profiled directly on target hardware, since desktop/server benchmarks are not representative of embedded execution characteristics.

- **Latency profiling:** Measuring per-layer and end-to-end inference time under realistic input rates, typically using vendor profiling tools (e.g., NVIDIA Nsight Systems, TFLite Benchmark Tool).
- **Accuracy validation post-quantization:** Re-running the validation dataset through the quantized model to measure accuracy delta against the FP32 baseline, since quantization error is not uniformly distributed across classes or output ranges.
- **Power/thermal profiling under load:** Validating that sustained inference does not trigger thermal throttling under worst-case ambient conditions, connecting this pipeline directly to power and thermal budget constraints established during system design.

**Example Validation Table**

| Metric | FP32 Baseline | INT8 Quantized | Delta |
| --- | --- | --- | --- |
| mAP@0.5 | 0.912 | 0.897 | -0.015 |
| Inference latency (ms) | 42.3 | 11.7 | -72.3% |
| Model size (MB) | 87.4 | 22.1 | -74.7% |

[Inference] A small accuracy delta combined with a large latency/size reduction, as shown above, is a typical and desirable outcome of successful static PTQ on convolutional architectures; regression tasks and transformer-based models often show larger accuracy degradation under the same quantization scheme.

### Common Pipeline Pitfalls

- **Operator support gaps:** Not all high-level framework operations have a direct equivalent in the target compiler's operator set, causing silent fallback to slower generic kernels or outright export failure.
- **Calibration dataset mismatch:** Using a calibration set that does not represent deployment-time input distribution (e.g., calibrating on daytime images for a robot that also operates at night) produces a quantization scale poorly suited to real operating conditions.
- **Version skew between export and compilation toolchains:** ONNX opset mismatches between the exporting framework and the consuming compiler are a frequent source of deployment failures.
- **Ignoring end-to-end latency:** Optimizing model inference time alone while neglecting preprocessing (image resize, normalization) and postprocessing (NMS, decoding) steps, which can dominate total pipeline latency on constrained CPUs.

### Related Topics

- Post-training quantization vs. quantization-aware training trade-offs
- TensorRT engine building and INT8 calibration workflows
- ROS 2 node design for real-time perception pipelines
- Operator fusion and kernel auto-tuning on edge accelerators
- Model pruning and neural architecture search (NAS) for edge targets
- Continuous integration/continuous deployment (CI/CD) for embedded ML models