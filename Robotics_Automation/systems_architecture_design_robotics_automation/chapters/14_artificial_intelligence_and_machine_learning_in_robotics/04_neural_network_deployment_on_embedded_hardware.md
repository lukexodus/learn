## Neural network deployment on embedded hardware


### Overview

Deploying neural networks on embedded hardware involves adapting models trained on high-performance servers/GPUs to run efficiently within the constrained compute, memory, power, and latency budgets of edge devices used in robotics—single-board computers, embedded GPUs, microcontrollers, and dedicated AI accelerators. This deployment step is distinct from model training and requires its own set of optimization techniques and hardware-specific considerations.

### Embedded Hardware Categories for Neural Network Inference

| Category | Examples | Characteristics |
| --- | --- | --- |
| Embedded GPU / SoC | NVIDIA Jetson series, Qualcomm Robotics platforms | GPU-accelerated inference, moderate power budget (5-30W), general-purpose OS support |
| FPGA | Xilinx/AMD Zynq, Intel Agilex | Reconfigurable hardware, low latency, high non-recurring engineering effort |
| Dedicated AI accelerator (NPU/TPU) | Google Coral (Edge TPU), Intel Movidius/Myriad | Fixed-function inference acceleration, very low power, limited to supported operations |
| Microcontroller (MCU) | ARM Cortex-M series | Extremely constrained memory (KB-scale), used for TinyML-scale models |
| CPU-only embedded systems | ARM Cortex-A based SBCs without dedicated accelerator | Most flexible in supported operations, generally lowest inference throughput per watt |

[Confirmed] The choice of embedded hardware platform is generally driven by the trade-off between required model complexity/throughput, available power budget, cost, and development effort, since more capable accelerators (GPU-based SoCs) generally offer higher throughput and easier software support at higher power and cost, while dedicated NPUs and microcontrollers offer lower power consumption at the cost of more restrictive supported model operations and often more involved deployment toolchains.

### Model Optimization Techniques for Embedded Deployment

#### Quantization

**Key Points**

- Quantization reduces the numerical precision used to represent model weights and/or activations, typically from 32-bit floating point (FP32) to lower-precision formats such as 16-bit floating point (FP16), 8-bit integer (INT8), or in some cases even lower bit-widths.
- [Confirmed] INT8 quantization commonly reduces model memory footprint by approximately 4x compared to FP32, and can substantially increase inference throughput on hardware with dedicated integer arithmetic acceleration, at the cost of some accuracy degradation that varies by model architecture and task sensitivity.

| Quantization Type | Description | Typical Accuracy Impact |
| --- | --- | --- |
| Post-training quantization (PTQ) | Applied after training, using a calibration dataset to determine quantization ranges | Generally small accuracy loss for most architectures, larger for sensitive layers |
| Quantization-aware training (QAT) | Simulates quantization effects during training itself | [Inference] Generally yields better accuracy retention than PTQ for aggressive quantization (e.g., INT8 or lower), since the model learns to compensate for quantization noise during training rather than having it introduced only after training completion, though the specific accuracy improvement over PTQ varies by model and task |

#### Model Pruning

- Pruning removes weights, channels, or entire layers deemed to contribute minimally to model output, reducing model size and computation.
- **Unstructured pruning**: Removes individual weights based on magnitude or other importance criteria, producing sparse weight matrices; [Confirmed] unstructured pruning generally requires specialized sparse-matrix hardware or software support to realize actual inference speedup, since standard dense matrix multiplication hardware does not automatically benefit from scattered zero weights.
- **Structured pruning**: Removes entire channels, filters, or layers, producing a smaller but still dense model; [Confirmed] structured pruning generally translates more directly into inference speedup on standard hardware compared to unstructured pruning, since the resulting model has genuinely reduced dimensions rather than sparse patterns within unchanged dimensions.

#### Knowledge Distillation

- A smaller "student" network is trained to mimic the output (or intermediate representations) of a larger, more accurate "teacher" network, aiming to transfer much of the teacher's performance into a more compact model suitable for embedded deployment.

#### Model Optimization Pipeline

```mermaid
flowchart TD
    A[Trained full-precision model] --> B{Apply optimization techniques}
    B --> C[Quantization<br/>FP32 to INT8/FP16]
    B --> D[Pruning<br/>remove redundant weights/channels]
    B --> E[Knowledge distillation<br/>train smaller student model]
    C --> F[Optimized model]
    D --> F
    E --> F
    F --> G[Convert to hardware-specific format]
    G --> H[Deploy and benchmark on target device]
    H --> I{Meets latency/accuracy targets?}
    I -->|No| B
    I -->|Yes| J[Finalize deployment]
```

[Inference] These optimization techniques are commonly combined rather than applied in isolation (e.g., a pruned model may also be quantized), since their benefits are largely complementary—pruning reduces the number of computations while quantization reduces the cost per computation—though combining aggressive levels of multiple techniques simultaneously increases the risk of compounding accuracy degradation, requiring careful validation against the specific task's accuracy requirements.

### Inference Runtime and Deployment Frameworks

| Framework/Runtime | Target Hardware | Characteristics |
| --- | --- | --- |
| TensorRT | NVIDIA GPUs (including Jetson) | Optimizes and compiles models for NVIDIA hardware, supports layer fusion and precision calibration |
| ONNX Runtime | Cross-platform (CPU, GPU, various accelerators) | Uses the ONNX (Open Neural Network Exchange) format as a hardware-agnostic intermediate representation |
| TensorFlow Lite | Mobile/embedded (ARM CPUs, Edge TPU, various NPUs) | Designed specifically for resource-constrained deployment, supports quantization tooling |
| OpenVINO | Intel CPUs/GPUs/VPUs | Optimizes models specifically for Intel hardware including Movidius/Myriad accelerators |

[Confirmed] Model conversion between the training framework's native format (e.g., PyTorch, TensorFlow) and a deployment-optimized format (e.g., ONNX, TensorRT engine, TFLite) is a standard step in the embedded deployment workflow, since training frameworks are generally optimized for flexibility and gradient computation during training rather than for minimal-latency inference on specific target hardware.

#### Typical Deployment Workflow

```mermaid
flowchart LR
    A[Train model<br/>PyTorch/TensorFlow] --> B[Export to ONNX<br/>or framework-native format]
    B --> C[Optimize for target hardware<br/>TensorRT/TFLite/OpenVINO conversion]
    C --> D[Quantize if applicable]
    D --> E[Benchmark latency/accuracy<br/>on physical target device]
    E --> F[Integrate into robot control<br/>software stack]
```

### Latency, Throughput, and Power Trade-offs

**Key Points**

- **Latency**: Time to process a single inference request, critical for real-time robotic control loops where perception must complete within a fixed control cycle time.
- **Throughput**: Number of inferences processed per unit time, relevant when batching multiple inputs or running multiple concurrent perception tasks.
- **Power consumption**: Directly constrains battery-powered mobile robots and affects thermal design requirements for embedded compute.

[Inference] Real-time robotic control applications generally prioritize consistent low latency (and low latency variance/jitter) over raw throughput, since a control loop typically requires a new perception result within a fixed time budget (e.g., a 30ms control cycle) rather than benefiting from processing many inputs in a batch after some accumulated delay—this differs from many non-robotic ML deployment scenarios (e.g., server-side batch image processing) where throughput optimization is often the primary objective, though the relative priority depends on the specific robotic application's control loop requirements.

### Hardware-Software Co-Design Considerations

| Consideration | Description |
| --- | --- |
| Memory bandwidth | Often the limiting factor for inference speed on embedded hardware, not just raw compute (FLOPs) capacity |
| Operator support | Not all neural network layer types are supported by every embedded inference runtime/accelerator; unsupported operations may require fallback to slower CPU execution or model architecture changes |
| Thermal design | Sustained inference workloads can cause thermal throttling on passively-cooled embedded platforms, reducing effective performance below benchmark peak specifications |
| Power budget | Battery-powered mobile robots must balance inference frequency/complexity against overall system power budget and required operating duration |

[Confirmed] Operator support gaps between a model's training-time architecture and a specific embedded inference runtime are a commonly encountered practical deployment challenge, since custom or less common neural network layers may lack optimized implementations on a given accelerator, sometimes requiring model architecture modification or operator substitution to achieve full hardware acceleration.

### Real-Time Operating System (RTOS) Considerations

- [Inference] Robotic systems with hard real-time control requirements sometimes run neural network inference within or alongside an RTOS (Real-Time Operating System) rather than a general-purpose OS, to provide more deterministic timing guarantees for the overall control loop, though this introduces additional complexity in integrating inference frameworks (often designed for general-purpose Linux environments) with RTOS-based control software—the specific integration approach and necessity of an RTOS depends on how strict the application's real-time determinism requirements are.

### Example Embedded Deployment Scenario

**Example**

A mobile robot performing vision-based obstacle detection might use a YOLO-family object detector trained in PyTorch, exported to ONNX, then compiled to a TensorRT engine with INT8 quantization for deployment on an NVIDIA Jetson module; INT8 quantization is calibrated using a representative dataset of the robot's actual operating environment to preserve detection accuracy for the specific object classes and lighting conditions relevant to the deployment, and the resulting engine is benchmarked on the physical Jetson hardware to confirm it meets the robot's required perception update rate before integration into the robot's control software.

### Common Pitfalls in Embedded Deployment

- **Benchmarking on the wrong hardware**: Measuring model performance on a development workstation GPU rather than the actual embedded target can produce misleading latency/throughput expectations, since embedded accelerators generally have substantially different performance characteristics than server-class GPUs.
- **Ignoring calibration data representativeness**: Post-training quantization calibration using a dataset that does not represent the actual deployment distribution (lighting, object types, sensor characteristics) can result in accuracy degradation beyond what would occur with representative calibration data.
- **Underestimating integration overhead**: [Inference] The full pipeline latency (sensor capture, pre-processing, inference, post-processing, and downstream control logic) is often the more relevant metric for robotic applications than raw model inference time alone, since pre/post-processing steps and data transfer between components can constitute a significant fraction of total pipeline latency that pure model benchmarking figures do not capture—this integration overhead is commonly underestimated during initial performance planning.

**Related Topics**

- Computer vision for object detection and pose estimation (models commonly deployed via this pipeline)
- Reinforcement learning for control (deploying learned control policies on embedded hardware)
- Industrial network protocols (Profinet, Modbus, EtherNet/IP) for embedded system integration into broader control architecture
- Digital manufacturing and Industry 4.0 (edge computing architecture context)
- Real-time operating systems and deterministic control loop design