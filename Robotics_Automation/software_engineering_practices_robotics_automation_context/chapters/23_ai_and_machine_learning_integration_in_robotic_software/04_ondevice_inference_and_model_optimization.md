## On-Device Inference and Model Optimization


### Overview

On-device inference and model optimization concerns the techniques used to make trained neural network models executable within the compute, memory, power, and latency budgets of embedded robotic hardware. While model versioning and real-time pipeline integration address how models are deployed and scheduled, this topic addresses the model itself — the transformation techniques applied to a trained network so it can run efficiently on constrained onboard silicon such as embedded GPUs, NPUs, or DSPs.

### Why On-Device Optimization Is Necessary

**Key Points**

- **Compute budget constraints**: Embedded robotic compute platforms (e.g., NVIDIA Jetson family, Qualcomm QCS/QRB series, custom ASICs/FPGAs) offer a small fraction of the compute available on a training-time GPU cluster, making direct deployment of an unoptimized model often infeasible within real-time deadlines.
- **Power and thermal budgets**: Mobile robots typically operate on battery power with limited thermal dissipation capacity, so inference power draw directly trades off against operational runtime and must be minimized alongside latency.
- **Memory footprint limits**: Embedded targets have limited RAM and, often, limited or shared memory bandwidth with other onboard processes, constraining both model size and the size of intermediate activation buffers during inference.
- **Cost and hardware selection constraints**: Lower-cost, lower-power accelerators are often preferred for mass-produced robotic platforms, making model efficiency a direct driver of unit economics rather than a purely technical concern.

### Optimization Technique Overview

```mermaid
flowchart TD
    A[Trained Full-Precision Model] --> B[Quantization]
    A --> C[Pruning]
    A --> D[Knowledge Distillation]
    B --> E[Reduced-Precision Model]
    C --> F[Sparse/Reduced-Structure Model]
    D --> G[Smaller Student Model]
    E --> H[Hardware-Specific Compilation]
    F --> H
    G --> H
    H --> I[Accuracy Regression Validation]
    I --> J{Meets Accuracy and Latency Targets?}
    J -->|No| A
    J -->|Yes| K[Deployment-Ready Optimized Model]
```

### Quantization

Quantization reduces the numeric precision used to represent model weights and activations, most commonly converting from 32-bit floating point (FP32) to 16-bit floating point (FP16) or 8-bit integer (INT8), directly reducing memory footprint and, on hardware with dedicated low-precision compute units, significantly increasing inference throughput.

**Key Points**

- **Post-training quantization (PTQ)**: Applying quantization to an already-trained FP32 model without additional training, using a small calibration dataset to determine optimal quantization scale factors. This is the simpler and faster approach but can incur greater accuracy loss, particularly for INT8.
- **Quantization-aware training (QAT)**: Simulating quantization effects during training itself, allowing the model to adapt its weights to tolerate reduced precision, typically yielding better accuracy than PTQ at the same target precision, at the cost of requiring a retraining pass.
- **Mixed-precision quantization**: Applying different precision levels to different layers of the network (e.g., keeping precision-sensitive layers at FP16 while quantizing more robust layers to INT8), balancing accuracy and performance more finely than uniform quantization.
- **Calibration dataset representativeness**: For PTQ, the calibration dataset used to determine quantization scale factors must be representative of real deployment input distribution, since an unrepresentative calibration set can produce a quantized model that performs poorly on the actual operating distribution.

**Example** — post-training INT8 quantization using a calibration dataset (TensorRT-style workflow):

```plaintext
import tensorrt as trt

builder = trt.Builder(TRT_LOGGER)
config = builder.create_builder_config()
config.set_flag(trt.BuilderFlag.INT8)
config.int8_calibrator = Int8EntropyCalibrator(
    calibration_dataset=representative_field_samples,
    cache_file="calibration.cache"
)

engine = builder.build_engine(network, config)
```

Using `representative_field_samples` — drawn from actual field-collected sensor data rather than a synthetic or training-set subsample — reflects the general principle that calibration data quality directly determines quantized model accuracy on real deployment conditions.

### Pruning

Pruning removes redundant or low-importance weights, channels, or entire structural units (filters, attention heads) from a trained network, reducing model size and, when the pruning pattern matches the target hardware's compute structure, inference latency.

**Key Points**

- **Unstructured pruning**: Removing individual weights based on magnitude or importance criteria, producing high sparsity but requiring hardware or software support for sparse matrix operations to realize a speed benefit; without such support, unstructured pruning reduces model size but not necessarily inference latency.
- **Structured pruning**: Removing entire channels, filters, or layers, producing a smaller dense model that runs efficiently on standard hardware without requiring specialized sparse computation support, generally the more practical choice for embedded deployment where sparse-matrix acceleration is often unavailable.
- **Iterative pruning with fine-tuning**: Pruning in stages, with a fine-tuning pass between each pruning step to allow the remaining network to recover accuracy, generally producing better results than aggressive one-shot pruning.
- **Importance criteria**: Common criteria for selecting what to prune include weight magnitude, gradient-based sensitivity, and the effect of removal on validation accuracy, with more sophisticated criteria generally producing better accuracy-retention outcomes at a given sparsity level.

### Knowledge Distillation

Knowledge distillation trains a smaller "student" model to mimic the behavior of a larger, more accurate "teacher" model, useful when architectural changes (rather than precision or sparsity changes to the same architecture) are needed to fit the target hardware's compute budget.

**Key Points**

- **Soft-label distillation**: The student is trained not only on ground-truth labels but also on the teacher's output probability distribution, which typically carries richer information (relative confidence across classes) than hard labels alone.
- **Feature-level distillation**: The student is additionally trained to match intermediate feature representations of the teacher, not just final output, often improving transfer of learned representations for complex perception tasks.
- **Architecture flexibility**: Distillation allows the student to use a fundamentally different, more hardware-efficient architecture than the teacher (e.g., a teacher using a large transformer-based backbone distilled into a lightweight convolutional student architecture optimized for embedded inference).

### Hardware-Specific Compilation

Once precision, sparsity, and architecture have been optimized, a final compilation step converts the model into a hardware-specific execution plan, exactly as covered in real-time pipeline integration practice:

- **Operator fusion**: Combining sequences of operations (e.g., convolution + batch normalization + activation) into a single fused kernel, reducing memory bandwidth overhead from intermediate result storage.
- **Memory layout optimization**: Arranging tensor data in memory layouts optimized for the target accelerator's memory access patterns, which can differ significantly between hardware families.
- **Kernel auto-tuning**: Some compilation toolchains (e.g., TVM) automatically search over possible kernel implementation strategies for a given hardware target, selecting the fastest measured configuration rather than relying on a single fixed implementation.

### Optimization Trade-off Summary

| Technique | Primary Benefit | Primary Cost | Typical Accuracy Impact |
| --- | --- | --- | --- |
| FP16 quantization | ~2x memory/throughput improvement | Minimal engineering effort | Usually negligible |
| INT8 PTQ | ~4x memory, significant throughput gain | Calibration dataset required | Small to moderate |
| INT8 QAT | Better accuracy than PTQ at same precision | Requires retraining pass | Small |
| Structured pruning | Reduced compute without sparse HW support | Requires fine-tuning, architecture search | Moderate, recoverable via fine-tuning |
| Knowledge distillation | Enables fundamentally smaller architecture | Requires teacher model and distillation training | Depends on architecture gap |

### Validation After Optimization

**Key Points**

- **Accuracy regression against the original model**: Every optimization technique must be followed by evaluation against the same offline test set and scenario-based regression suite used for the original full-precision model, since optimization can introduce accuracy degradation that varies unpredictably by input type.
- **Stratified evaluation by scenario**: As with general model evaluation practice, checking optimized model accuracy specifically on safety-relevant or historically difficult scenario subsets, since aggregate accuracy metrics can mask disproportionate degradation on rare but important cases.
- **On-target latency and power measurement**: Validating actual latency and power consumption on the physical target hardware, not just theoretical FLOP reduction estimates, since real-world performance depends heavily on hardware-specific factors like memory bandwidth and kernel implementation quality that theoretical compute reduction does not fully capture.

[Inference] A common practical finding in embedded model optimization is that theoretical compute reduction (e.g., FLOPs) does not always translate proportionally into measured latency improvement, since memory bandwidth and kernel launch overhead can dominate actual execution time on embedded accelerators, making on-target profiling a necessary validation step rather than a formality.

### Common Anti-Patterns

- **Optimizing without on-target validation**: Relying solely on development-machine benchmarks or theoretical compute estimates rather than measuring actual latency and accuracy on the physical target hardware.
- **Unrepresentative calibration data**: Using a convenient but non-representative dataset for post-training quantization calibration, producing a quantized model that performs poorly on the true field input distribution.
- **Skipping scenario-stratified accuracy checks**: Approving an optimized model based only on aggregate accuracy, missing disproportionate degradation on safety-relevant edge cases.
- **One-shot aggressive pruning**: Applying a large single pruning step without iterative fine-tuning, resulting in avoidable accuracy loss compared to a more gradual, fine-tuned pruning schedule.

**Related Topics**

- Integrating trained models into real-time pipelines
- Model versioning and deployment for onboard AI
- Software architecture for learning-based perception
- MLOps pipelines for perception and learning models
- Hardware-specific inference runtimes (TensorRT, TensorFlow Lite, ONNX Runtime)
- Scenario-based regression testing for perception and control systems