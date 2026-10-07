## Hardware and Software Co-Design


### Overview

Hardware/software co-design is the practice of jointly designing a system's hardware architecture and software stack, rather than treating them as independent, sequentially developed layers. In embedded and edge AI robotics, this means model architecture, data types, memory access patterns, and even algorithmic choices are selected with specific knowledge of the target silicon's capabilities, and conversely, hardware selection or configuration is influenced by the computational profile of the intended workload. This bidirectional feedback loop is necessary because edge AI accelerators (NPUs, DSPs, FPGAs) expose highly heterogeneous and non-uniform performance characteristics that a hardware-agnostic software design cannot fully exploit.

### Why Co-Design Is Necessary at the Edge

**Key Points**

- Server-class ML development largely assumes a uniform, abstracted compute substrate (a GPU with a mature CUDA/cuDNN stack); embedded targets do not offer this uniformity.
- Different edge accelerators support different operator sets, tensor layouts, and numerical precisions natively — a model designed without this knowledge may compile but run inefficiently, or fail to compile at all.
- The cost of a mismatched hardware/software decision is discovered late (at deployment/profiling time) if co-design is not practiced early, often forcing expensive architecture rework.

```mermaid
flowchart TD
    A[Application Requirements: latency, power, accuracy] --> B[Hardware Candidate Selection]
    A --> C[Model Architecture Candidate Selection]
    B --> D{Compatible Operator/Precision Support?}
    C --> D
    D -->|No| E[Revise Model Architecture or Hardware Choice]
    E --> D
    D -->|Yes| F[Joint Refinement: Quantization Scheme, Memory Layout]
    F --> G[Profiling on Target Silicon]
    G -->|Misses Target| E
    G -->|Meets Target| H[Finalized Co-Designed System]
```

### Hardware-Side Considerations

**Compute Architecture Selection**

The choice between CPU, GPU, NPU, DSP, and FPGA implementations is driven by the workload's arithmetic intensity (ratio of compute operations to memory accesses) and its tolerance for reduced numerical precision.

| Accelerator Type | Strength | Typical Fit |
| --- | --- | --- |
| CPU (ARM Cortex-A) | Flexible control flow, low latency for small ops | Pre/post-processing, control logic, low-throughput inference |
| GPU (embedded, e.g., Jetson) | High parallel throughput for dense matrix ops | CNNs, transformer inference at moderate-to-high resolution |
| NPU/DSP (fixed-function) | Extremely power-efficient for quantized INT8 ops | Always-on perception, battery-constrained platforms |
| FPGA | Reconfigurable dataflow, deterministic latency | Custom operator pipelines, hard real-time sensor fusion |

[Inference] FPGAs are typically selected when an application has hard real-time latency guarantees (e.g., safety-critical obstacle braking) that fixed clock-rate accelerators cannot deterministically guarantee due to shared-resource contention (cache misses, DVFS transitions), though this comes at the cost of significantly longer development cycles compared to GPU/NPU targets.

**Memory Hierarchy and Bandwidth**

Co-design must account for the target's memory subsystem, since inference throughput on edge accelerators is frequently memory-bandwidth-bound rather than compute-bound.

- **Unified memory architectures** (e.g., Jetson's shared CPU/GPU DRAM) eliminate PCIe transfer overhead but create contention between concurrent workloads (camera capture, inference, display rendering) sharing the same memory bus.
- **On-chip SRAM/scratchpad sizing** determines how much of a model's weights or intermediate activations can remain resident without spilling to slower external DRAM, directly affecting achievable throughput per watt.
- **Weight stationary vs. output stationary dataflows** on NPUs determine which tensor (weights, activations, or outputs) is held in local memory across the systolic array's compute cycles, a hardware-level decision that constrains which model layer shapes execute efficiently.

### Software-Side Considerations

**Model Architecture Choices Driven by Hardware**

- **Depthwise separable convolutions** (as in MobileNet-family architectures) reduce FLOPs substantially versus standard convolutions but may not achieve proportional latency reduction on hardware whose memory-access pattern doesn't favor the resulting smaller per-channel compute grouping — a mismatch discoverable only through hardware-aware profiling.
- **Attention mechanisms in vision transformers** have quadratic memory complexity with respect to token count ($O(n^2)$), which strains SRAM-limited NPUs; hardware-aware architecture search often favors hybrid CNN-attention designs for edge deployment over pure transformer backbones.
- **Operator selection during model design:** Preferring operations known to be natively supported and well-optimized on the target compiler (e.g., avoiding custom activation functions without an existing fused kernel on the target NPU) rather than discovering unsupported-operator fallback penalties post-hoc.

**Numerical Precision Co-Design**

Precision choice (FP32, FP16, INT8, INT4) is not purely a software decision — it is constrained by what the target silicon executes natively at full throughput. An accelerator's peak TOPS figure is typically precision-specific:

$$\text{Effective Throughput} = \text{Peak TOPS}_{precision} \times \text{Utilization Factor}$$

where utilization factor captures how much of theoretical peak is achievable given memory bandwidth limits and operator support — [Inference] often well below 50% for real-world workloads even when a model is well-matched to the target, since achieving near-peak utilization typically requires hand-tuned kernels rather than generic compiler output.

### Co-Design Workflow in Practice

1. **Define workload envelope:** Establish target latency, power ceiling, and accuracy floor from system-level requirements (e.g., derived from the robot's control loop frequency and battery budget).
2. **Shortlist candidate hardware:** Select 2–3 candidate SoCs/accelerators based on published TOPS/W figures and operator support matrices.
3. **Prototype on each candidate:** Port a representative model subset (not the full pipeline) to each candidate and measure actual achieved latency/power, since vendor-published figures are typically best-case and rarely representative.
4. **Co-refine model and target:** Adjust model architecture (e.g., channel width, layer count) and/or hardware configuration (clock profile, memory allocation) iteratively based on profiling feedback.
5. **Lock configuration and validate end-to-end:** Freeze the hardware/software configuration and validate the complete perception-to-actuation pipeline under representative operating conditions, including thermal and power stress testing.

**Example: Co-Design Trade-off**

A team designing a visual line-following mobile robot considers two options for its detection backbone:

| Option | Backbone | Target | Measured Latency | Power Draw |
| --- | --- | --- | --- | --- |
| A | ResNet-18, FP16 | Jetson GPU | 18 ms | 9.2 W |
| B | MobileNetV3-Small, INT8 | Dedicated NPU | 6 ms | 2.1 W |

Despite ResNet-18 offering marginally higher validation accuracy in isolation, Option B is selected because the robot's control loop requires sub-10ms perception latency, and the battery budget (established during the power-constraint analysis phase) cannot sustain 9.2 W of continuous compute draw for the required mission duration. This illustrates co-design in practice: the "better" model in accuracy terms is rejected because it is not co-optimized with the deployment hardware's constraints.

### Common Co-Design Pitfalls

- **Designing the model first, then searching for hardware:** Frequently results in a model that technically runs on the chosen target but far below its efficient operating point, since architecture decisions made in isolation rarely align with any specific accelerator's native strengths.
- **Trusting vendor peak-performance specifications without on-target validation:** Published TOPS figures typically assume ideal conditions (specific batch size, specific precision, no memory contention) rarely met in a robot's actual concurrent workload.
- **Treating quantization as a purely post-hoc software step:** Aggressive quantization schemes chosen without hardware awareness can target a precision the accelerator doesn't accelerate natively, negating expected speedups.
- **Ignoring system-level contention:** Profiling a model in isolation without accounting for concurrent processes (SLAM, communication stack, sensor drivers) competing for the same compute/memory resources during actual robot operation.

### Related Topics

- Neural architecture search (NAS) constrained by hardware cost models
- NPU/DSP dataflow architectures (weight-stationary, output-stationary)
- Operator support matrices across edge inference compilers
- Systolic array design fundamentals for accelerator architectures
- Real-time operating system (RTOS) resource contention on shared SoCs
- Power and thermal constraints on robots (energy budget as a co-design input)