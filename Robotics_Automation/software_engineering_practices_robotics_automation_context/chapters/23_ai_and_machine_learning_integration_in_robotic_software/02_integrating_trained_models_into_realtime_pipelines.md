## Integrating Trained Models into Real-Time Pipelines


### Overview

Integrating trained models into real-time pipelines addresses the specific engineering challenge of taking a model developed and validated in an offline, batch-oriented training environment and embedding it into a robot's real-time control and perception loop, where strict timing guarantees, deterministic scheduling, and bounded resource usage are required. This is a distinct concern from model architecture or training methodology; it is fundamentally a systems-integration and real-time-engineering problem.

### The Gap Between Training and Real-Time Deployment Environments

**Key Points**

- **Training frameworks prioritize flexibility over determinism**: Frameworks such as PyTorch or TensorFlow, optimized for research iteration speed, typically run on general-purpose operating systems without real-time guarantees and are not designed for bounded worst-case execution time.
- **Real-time pipelines require bounded, predictable latency**: A robotic control loop often operates on a fixed cycle (e.g., 100 Hz for a control loop, lower for perception), meaning every component in that loop, including model inference, must complete within a defined time budget with high reliability, not just on average.
- **Memory allocation behavior differs**: Training frameworks often perform dynamic memory allocation during execution, which can introduce unpredictable latency spikes (e.g., from garbage collection or memory fragmentation) that are unacceptable in a hard real-time context.
- **Dependency footprint mismatch**: A full training framework installation carries a large dependency footprint unsuitable for a resource-constrained embedded target, motivating conversion to a lightweight, purpose-built inference runtime for deployment.

### The Model Conversion and Integration Pipeline

```mermaid
flowchart TD
    A[Trained Model - PyTorch/TensorFlow] --> B[Export to Interchange Format - ONNX]
    B --> C[Hardware-Specific Compilation]
    C --> D[Optimized Inference Runtime Artifact]
    D --> E[Integration into Real-Time Pipeline]
    E --> F[Deadline-Bounded Inference Wrapper]
    F --> G[Real-Time Control/Perception Loop]
    E --> H[Latency and Jitter Profiling]
    H -->|Regression| C
```

### Export and Interchange Formats

The first integration step typically converts a model from its training-framework-native format into a portable interchange format:

- **ONNX (Open Neural Network Exchange)**: The most widely used interchange format, allowing a model trained in PyTorch or TensorFlow to be exported into a framework-agnostic representation that downstream inference runtimes can consume.
- **Framework-specific lightweight formats**: Some deployment targets use framework-specific lightweight export formats directly (e.g., TensorFlow Lite's `.tflite` format) rather than routing through ONNX, particularly when the target runtime is tightly coupled to a specific framework's mobile/embedded tooling.

**Example** — exporting a PyTorch model to ONNX:

```plaintext
import torch

model.eval()
dummy_input = torch.randn(1, 3, 224, 224)

torch.onnx.export(
    model,
    dummy_input,
    "perception_model_v4.2.0.onnx",
    input_names=["image"],
    output_names=["detections"],
    opset_version=17,
    dynamic_axes=None  # fixed input shape for deterministic timing
)
```

Fixing input shape (`dynamic_axes=None`) rather than allowing variable input dimensions is a deliberate real-time engineering choice: variable-shape inference can introduce timing variability that a fixed-shape model avoids, since the compiled kernel can be optimized for one known tensor shape.

### Hardware-Specific Compilation and Optimization

Once in an interchange format, the model is compiled for the specific target accelerator using a hardware-optimized inference runtime:

| Runtime | Target Hardware | Typical Use |
| --- | --- | --- |
| TensorRT | NVIDIA GPUs/Jetson platforms | High-throughput perception models on NVIDIA embedded accelerators |
| TensorFlow Lite | Mobile/embedded CPUs, some NPUs/DSPs | Lightweight models on ARM-based embedded targets |
| ONNX Runtime | Broad hardware support via execution providers | Cross-platform deployment with hardware-specific acceleration plugins |
| OpenVINO | Intel CPUs/VPUs | Perception models on Intel-based embedded compute |

This compilation stage typically applies quantization (as covered in onboard model optimization practice) and generates a hardware-specific execution plan optimized for the target accelerator's memory layout and parallel execution characteristics, producing measurably different latency and accuracy characteristics than the original framework-native model — which is why post-compilation validation against the original model's accuracy is a required step, not an optional check.

### Deadline-Bounded Inference Wrapping

Integrating the compiled model into the real-time loop requires wrapping the inference call with explicit timing guarantees rather than assuming it will simply complete quickly enough:

**Example** — a deadline-bounded inference wrapper pattern:

```plaintext
def run_inference_with_deadline(model, input_tensor,
                                  deadline_ms=20):
    start = monotonic_time_ms()
    future = inference_executor.submit(model.infer, input_tensor)

    try:
        result = future.result(timeout_ms=deadline_ms)
    except TimeoutError:
        inference_executor.cancel(future)
        record_deadline_miss_event(start)
        return None  # triggers downstream fallback behavior

    elapsed = monotonic_time_ms() - start
    record_inference_latency(elapsed)
    return result
```

Returning `None` (or an explicit "no valid result" signal) on a deadline miss, and routing that outcome into the fallback/degradation handling, is the mechanism that connects real-time integration concerns to the confidence and sanity-checking layer used in the broader perception architecture — a missed deadline is treated identically to a low-confidence result from the downstream control logic's perspective.

### Resource Isolation and Scheduling

**Key Points**

- **Dedicated execution context**: Running inference on a dedicated thread, process, or hardware accelerator queue isolated from other real-time tasks prevents inference workload from causing priority inversion or starving higher-priority control loop tasks.
- **Real-time operating system (RTOS) considerations**: On platforms using a real-time OS or real-time Linux extensions (e.g., PREEMPT_RT), inference execution is typically scheduled at a lower priority than hard real-time control tasks, since inference latency variability is more tolerable than control-loop jitter.
- **Memory pre-allocation**: Pre-allocating input/output buffers and avoiding dynamic memory allocation during the real-time inference call path reduces the risk of allocation-induced latency spikes, mirroring general real-time systems engineering practice applied specifically to the ML inference path.
- **Pinned/dedicated accelerator access**: Ensuring the inference workload has predictable access to its target accelerator (GPU/NPU) without contention from other processes sharing the same hardware, since contention is a common source of inference latency variability in practice.

### Latency and Jitter Profiling

Because average-case latency is insufficient for real-time guarantees, integration validation typically profiles the full latency distribution, not just the mean:

- **Worst-case execution time (WCET) estimation**: Measuring or bounding the maximum observed inference latency across a representative range of inputs, since a real-time deadline must be set based on worst-case, not average-case, behavior.
- **Jitter measurement**: Tracking variance in inference latency across repeated runs with similar input complexity, since high jitter can be as problematic for downstream control stability as high average latency.
- **Hardware contention testing**: Profiling inference latency under realistic system load (with other processes competing for CPU/GPU/memory bandwidth) rather than in isolation, since isolated benchmarks often understate real deployment latency.

**Example** — a latency profiling summary used to set the deadline threshold:

```plaintext
model: perception-obstacle-detector v4.2.0
target_hardware: jetson-orin-nx
profiling_conditions: representative_scene_complexity_mix
p50_latency_ms: 14.2
p95_latency_ms: 17.8
p99_latency_ms: 19.6
max_observed_latency_ms: 22.1
configured_deadline_ms: 25.0  # margin above max observed
```

Setting the configured deadline with margin above the maximum observed latency (rather than the average) reflects standard real-time systems practice: the deadline must accommodate worst-case behavior, since a deadline set near the average latency would trigger frequent, avoidable fallback activations.

### Testing Real-Time Integration

Validating that a model integration meets real-time requirements typically involves:

1. **Hardware-in-the-loop timing tests**: Running the compiled model on the actual target hardware under realistic system load to measure true latency distribution, since development-machine benchmarks are not representative of embedded target performance.
2. **Deadline-miss injection testing**: Deliberately triggering timeout conditions (e.g., via artificial load injection) to verify the fallback behavior activates correctly and does not itself introduce instability.
3. **Long-duration soak testing**: Running the integrated pipeline over extended periods to detect latency degradation from resource leaks or thermal throttling that would not appear in short benchmark runs.

[Inference] Thermal throttling is a commonly underappreciated source of real-time inference latency degradation in embedded robotics deployments, since sustained inference workload can raise accelerator temperature enough to trigger hardware-level frequency scaling, meaning latency profiling conducted only over short test runs can significantly understate the latency a model exhibits during extended field operation.

### Common Anti-Patterns

- **Deploying the training-framework-native model directly**: Running inference using the full training framework (e.g., PyTorch) in the real-time loop rather than converting to a hardware-optimized runtime, incurring unnecessary latency and dependency overhead.
- **No deadline enforcement**: Calling inference synchronously without a timeout mechanism, allowing an occasional slow inference cycle to stall the entire real-time loop indefinitely.
- **Average-case-only latency validation**: Setting real-time deadlines based on average observed latency rather than worst-case/tail latency, causing frequent unexpected deadline misses in production.
- **Ignoring post-compilation accuracy validation**: Assuming a hardware-compiled, quantized model behaves identically to the original framework-native model without explicit accuracy regression testing after compilation.

**Related Topics**

- Model versioning and deployment for onboard AI
- Model optimization for edge deployment (quantization, pruning, distillation)
- Software architecture for learning-based perception
- Real-time operating systems and scheduling for robotic control loops
- Hardware-in-the-loop (HIL) testing infrastructure
- MLOps pipelines for perception and learning models