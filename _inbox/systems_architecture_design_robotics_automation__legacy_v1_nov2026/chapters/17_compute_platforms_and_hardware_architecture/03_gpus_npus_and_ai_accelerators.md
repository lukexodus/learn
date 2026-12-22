## GPUs, NPUs and AI Accelerators


### Overview and Motivation

Modern robots run workloads that general-purpose CPUs handle inefficiently: dense linear algebra for neural networks, image and point-cloud processing, SLAM back ends, trajectory optimization, and physics simulation. These workloads are dominated by regular, data-parallel arithmetic, so specialized hardware delivers far more operations per second and per watt than a CPU core.

- **GPU (Graphics Processing Unit):** a massively parallel processor with thousands of lightweight execution lanes, organized for throughput. Originally built for graphics, it is now a general-purpose parallel compute engine (GPGPU) programmed with CUDA, OpenCL, SYCL, HIP, Vulkan compute, and similar APIs.
- **NPU (Neural Processing Unit):** a fixed-function or semi-programmable accelerator specialized for neural-network inference, built around matrix/MAC arrays, on-chip SRAM, and low-precision arithmetic (INT8, INT4, FP16, BF16).
- **AI accelerator:** the broader category, including NPUs, TPUs (tensor processing units), deep learning accelerators (DLA), vision processing units (VPU), FPGA-based accelerators, and domain-specific ASICs.

**Key Points**

- Accelerators trade generality for efficiency. The gain comes from matching the hardware's dataflow, precision, and memory hierarchy to the workload.
- Peak figures (TOPS, TFLOPS) are upper bounds. Sustained performance is usually limited by memory bandwidth, data movement, operator coverage, thermal limits, and software maturity.
- For robotics, latency, determinism, power, and integration with the sensor and control stack matter as much as raw throughput.

### Foundational Concepts (Refresher)

**Data parallelism and SIMT.** A workload is data-parallel when the same operation applies independently to many data elements. GPUs execute it with the **SIMT (Single Instruction, Multiple Threads)** model, where groups of threads run the same instruction on different data.

**Arithmetic intensity and the roofline model.** Arithmetic intensity $I$ is operations performed per byte moved from memory. Attainable performance is bounded by:

$$P_{attainable} = \min\big(P_{peak},\ B_{mem} \times I\big)$$

where $P_{peak}$ is peak compute throughput and $B_{mem}$ is memory bandwidth. The **ridge point** $I_{ridge} = P_{peak}/B_{mem}$ separates memory-bound kernels ($I < I_{ridge}$) from compute-bound kernels.

**Amdahl's Law.** If a fraction $p$ of the work is accelerated by a factor $s$:

$$S = \frac{1}{(1-p) + p/s}$$

The unaccelerated fraction (pre-processing, data transfers, post-processing, control logic) bounds the end-to-end speedup.

**Matrix multiplication cost.** Multiplying an $M\times K$ matrix by a $K\times N$ matrix takes $2MKN$ floating-point operations (one multiply and one add per term). Convolutions and fully connected layers are commonly lowered to this form (for example via im2col or implicit GEMM).

**Quantization.** Mapping floating-point values to low-bit integers. Affine quantization represents a real value $r$ with integer $q$:

$$r \approx S\,(q - Z)$$

with scale $S$ and zero point $Z$. Symmetric quantization sets $Z=0$. Lower precision reduces memory traffic and raises arithmetic throughput, at a cost in accuracy that must be validated.

**Energy efficiency.** Moving data costs far more energy than computing on it, so accelerators keep operands in on-chip memory and reuse them. Efficiency is reported as operations per joule (for example TOPS/W).

### Taxonomy of Accelerators

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-label="Accelerator taxonomy (svg_diagram)">
<title>Accelerator Taxonomy (svg_diagram)</title>
<rect x="0" y="0" width="900" height="440" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Accelerator Taxonomy (svg_diagram)</text>
<rect x="320" y="46" width="260" height="44" rx="8" fill="#1f3a5f" stroke="#0d1f36" />
<text x="450" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Compute Accelerators for Robotics</text>
<g stroke="#555555" stroke-width="1.5" fill="none">
<path d="M450 90 V116" />
<path d="M120 116 H780" />
<path d="M120 116 V146" />
<path d="M340 116 V146" />
<path d="M560 116 V146" />
<path d="M780 116 V146" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<rect x="20" y="146" width="200" height="120" rx="8" fill="#dbe9f9" stroke="#3a6ea5" />
<text x="120" y="168" text-anchor="middle" font-weight="bold">GPU</text>
<text x="120" y="188" text-anchor="middle">SIMT, thousands of lanes</text>
<text x="120" y="206" text-anchor="middle">Tensor cores / matrix units</text>
<text x="120" y="224" text-anchor="middle">Programmable, general</text>
<text x="120" y="242" text-anchor="middle">Discrete or integrated</text>



```
<rect x="240" y="146" width="200" height="120" rx="8" fill="#e3f4e1" stroke="#4c9a45" />
<text x="340" y="168" text-anchor="middle" font-weight="bold">NPU / DLA</text>
<text x="340" y="188" text-anchor="middle">MAC arrays, on-chip SRAM</text>
<text x="340" y="206" text-anchor="middle">INT8 / INT4 / FP16</text>
<text x="340" y="224" text-anchor="middle">Fixed operator set</text>
<text x="340" y="242" text-anchor="middle">Embedded in SoCs</text>

<rect x="460" y="146" width="200" height="120" rx="8" fill="#fdf0d5" stroke="#c48a1a" />
<text x="560" y="168" text-anchor="middle" font-weight="bold">TPU / Dataflow ASIC</text>
<text x="560" y="188" text-anchor="middle">Systolic arrays</text>
<text x="560" y="206" text-anchor="middle">High-throughput training</text>
<text x="560" y="224" text-anchor="middle">and inference</text>
<text x="560" y="242" text-anchor="middle">Cloud and edge variants</text>

<rect x="680" y="146" width="200" height="120" rx="8" fill="#f6e0f0" stroke="#a04c8f" />
<text x="780" y="168" text-anchor="middle" font-weight="bold">FPGA / VPU / DSP</text>
<text x="780" y="188" text-anchor="middle">Custom dataflow pipelines</text>
<text x="780" y="206" text-anchor="middle">Deterministic latency</text>
<text x="780" y="224" text-anchor="middle">Vision and signal front ends</text>
<text x="780" y="242" text-anchor="middle">Reconfigurable (FPGA)</text>
```

</g>
<g stroke="#555555" stroke-width="1.5" fill="none">
<path d="M120 266 V300" />
<path d="M340 266 V300" />
<path d="M560 266 V300" />
<path d="M780 266 V300" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<rect x="20" y="300" width="200" height="80" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="120" y="322" text-anchor="middle" font-weight="bold">Robot roles</text>
<text x="120" y="342" text-anchor="middle">Perception, SLAM, planning,</text>
<text x="120" y="360" text-anchor="middle">simulation, training</text>



```
<rect x="240" y="300" width="200" height="80" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="340" y="322" text-anchor="middle" font-weight="bold">Robot roles</text>
<text x="340" y="342" text-anchor="middle">Low-power always-on</text>
<text x="340" y="360" text-anchor="middle">inference on the robot</text>

<rect x="460" y="300" width="200" height="80" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="560" y="322" text-anchor="middle" font-weight="bold">Robot roles</text>
<text x="560" y="342" text-anchor="middle">Fleet training, cloud and</text>
<text x="560" y="360" text-anchor="middle">edge-server inference</text>

<rect x="680" y="300" width="200" height="80" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="780" y="322" text-anchor="middle" font-weight="bold">Robot roles</text>
<text x="780" y="342" text-anchor="middle">Sensor pre-processing,</text>
<text x="780" y="360" text-anchor="middle">custom low-latency pipelines</text>
```

</g>
<text x="450" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Categories overlap: GPUs contain matrix engines, and many SoCs combine a GPU, an NPU, and a DSP.</text>
</svg>

### GPU Architecture

#### Execution Model

A GPU is organized hierarchically. The names differ by vendor, but the structure is similar.

| Concept | NVIDIA term | AMD term | Role |
| --- | --- | --- | --- |
| Independent processing cluster | Streaming Multiprocessor (SM) | Compute Unit (CU) / WGP | Holds schedulers, register file, shared memory, execution units |
| Lockstep thread group | Warp (32 threads) | Wavefront (32 or 64 lanes) | Unit of instruction issue |
| Programmer-defined thread group | Thread block | Workgroup | Threads that share fast on-chip memory and can synchronize |
| Whole launch | Grid | NDRange / grid | All blocks of one kernel invocation |
| Software-managed on-chip memory | Shared memory | Local Data Share (LDS) | Low-latency scratchpad for cooperating threads |

**Latency hiding.** A CPU hides memory latency with large caches and out-of-order execution. A GPU hides it with **massive multithreading**: when one warp stalls on memory, the scheduler switches to another resident warp at no cost. **Occupancy** (resident warps relative to the maximum) indicates how much latency can be hidden, and it is limited by registers and shared memory used per thread and per block.

**Warp divergence.** When threads in a warp take different branches, the hardware executes each path serially with inactive lanes masked, reducing efficiency. Data-dependent branching in inner loops is therefore costly on GPUs.

#### Memory Hierarchy

| Level | Scope | Characteristics |
| --- | --- | --- |
| Registers | Per thread | Fastest, limited count. Overuse causes spilling to slower memory |
| Shared memory / LDS | Per block | Low latency, programmer-managed, organized in banks (bank conflicts serialize access) |
| L1 / L2 cache | Per SM / chip-wide | Hardware-managed |
| Global memory (GDDR, HBM, LPDDR) | Whole device | High bandwidth but high latency. Coalesced access patterns are essential |
| Constant / texture memory | Read-only paths | Cached, specialized access patterns |

**Coalescing.** When consecutive threads in a warp access consecutive addresses, the hardware merges the requests into few memory transactions. Strided or random access wastes bandwidth.

**Discrete vs. integrated GPUs.**

- **Discrete GPUs** have dedicated high-bandwidth memory (GDDR or HBM) and connect through PCIe. Host-device copies cost time and bandwidth.
- **Integrated GPUs** (typical in embedded SoCs such as NVIDIA Jetson, mobile SoCs, and APUs) share system DRAM with the CPU. Unified memory allows **zero-copy** buffers, but the CPU, GPU, NPU, and ISP then compete for the same bandwidth.

#### Tensor Cores and Matrix Engines

Modern GPUs include matrix-multiply-accumulate units (NVIDIA Tensor Cores, AMD Matrix Cores, Intel XMX) that compute small matrix tiles per instruction:

$$D = A \times B + C$$

with low-precision inputs ($A$, $B$ in FP16, BF16, TF32, FP8, or INT8) and higher-precision accumulation ($C$, $D$ in FP32 or INT32). They deliver several times the throughput of the general-purpose lanes for supported precisions. Supported data types differ by GPU generation and vendor, so check the architecture documentation for the exact device.

#### Fixed-Function Blocks Relevant to Robotics

- **Video encode/decode engines** for camera streams.
- **Ray-tracing cores** (on some GPUs) that accelerate ray-triangle and bounding-volume queries, usable for simulation, rendering, and some geometric queries.
- **Optical flow and stereo accelerators** in some embedded platforms.
- **Display and image-signal-processing** pipelines (often separate blocks in the SoC).

### GPU Programming Models

| Model | Vendor / scope | Notes |
| --- | --- | --- |
| **CUDA** | NVIDIA | Dominant ecosystem, with libraries (cuBLAS, cuDNN, cuFFT, Thrust, NPP) and tools (Nsight) |
| **HIP / ROCm** | AMD | CUDA-like API, source-portability tooling |
| **OpenCL** | Khronos, multi-vendor | Portable across CPUs, GPUs, FPGAs. Ecosystem quality varies by vendor |
| **SYCL / oneAPI** | Khronos / Intel | Single-source C++ programming model for heterogeneous devices |
| **Vulkan compute, Metal, DirectX compute** | Graphics-API vendors | Compute via graphics APIs, useful for portability on some platforms |
| **Triton, OpenAI-style kernel DSLs** | Multi-backend | Python-embedded languages for writing GPU kernels [Unverified: backend support varies by version] |
| **Framework-level** | PyTorch, TensorFlow, JAX | Most users program GPUs through tensor frameworks and compiled graphs |

**Example: A CUDA Kernel and Launch**

```cuda
// Elementwise SAXPY: y = a*x + y (illustrative)
__global__ void saxpy(int n, float a, const float* __restrict__ x, float* y) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;   // global thread index
    if (i < n) y[i] = a * x[i] + y[i];
}

int main() {
    int n = 1 \<\< 20;
    float *x, *y;
    cudaMallocManaged(&x, n * sizeof(float));        // unified memory
    cudaMallocManaged(&y, n * sizeof(float));
    for (int i = 0; i < n; ++i) { x[i] = 1.0f; y[i] = 2.0f; }

    int threads = 256;
    int blocks  = (n + threads - 1) / threads;       // ceiling division
    saxpy<<<blocks, threads\>\>>(n, 2.0f, x, y);
    cudaDeviceSynchronize();                          // wait for completion

    cudaFree(x); cudaFree(y);
    return 0;
}
```

**Key Points**

- Each thread computes one element, and consecutive threads access consecutive addresses, so memory accesses coalesce.
- SAXPY performs 2 floating-point operations per 12 bytes moved (two 4-byte reads and one 4-byte write), so $I \approx 0.167$ FLOP/byte. The kernel is memory-bound on essentially every GPU, and its speed is set by memory bandwidth, not by core count.
- Kernel launches are asynchronous. Timing must use device events or explicit synchronization, not host clocks alone.

**Example: Roofline Estimate**

A GPU has $P_{peak} = 10$ TFLOPS (FP32) and $B_{mem} = 100$ GB/s. The ridge point is $I_{ridge} = 10{,}000/100 = 100$ FLOP/byte.

- SAXPY ($I\approx 0.167$): $P_{attainable} = 100 \times 0.167 \approx 16.7$ GFLOPS, which is about 0.17% of peak.
- A large matrix multiply with $I \gg 100$ (achievable through tiling and data reuse): compute-bound, so the bound is near $P_{peak}$.

The same hardware performs very differently depending on arithmetic intensity, which is why optimization focuses on data reuse and on reducing memory traffic.

### NPUs and Dedicated AI Accelerators

#### Microarchitecture

NPUs are built around the observation that neural-network inference is dominated by multiply-accumulate (MAC) operations over tensors with predictable access patterns.

- **MAC arrays:** a grid of multiply-accumulate units that computes many products per cycle. Peak throughput is:

$$P_{peak} = 2 \times N_{MAC} \times f_{clk}$$

(counting one multiply and one add per MAC per cycle). For example, 4096 INT8 MAC units at 1 GHz give $2 \times 4096 \times 10^{9} \approx 8.2$ TOPS.

- **Systolic arrays:** a 2D grid in which operands flow between neighboring processing elements, so each value fetched from memory is reused across many MACs. Google's TPU popularized this dataflow.
- **On-chip SRAM buffers** hold weights, activations, and partial sums. The design goal is to minimize DRAM traffic.
- **Dataflow choices:** *weight-stationary* (weights stay in the array, activations stream), *output-stationary* (partial sums stay in place), and *row-stationary* (balance reuse across all three). The best choice depends on layer shape.
- **Dedicated units** for activation functions, pooling, element-wise operations, and quantization or requantization.
- **DMA engines and command processors** that schedule tensor movements and layer execution, often with a compiler-generated static schedule.

#### Characteristics Compared with GPUs

| Attribute | GPU | NPU / DLA |
| --- | --- | --- |
| Programmability | High (arbitrary kernels) | Limited (supported operator set, compiler-driven) |
| Efficiency (ops/W) | Good | Typically higher on supported layers |
| Precision | FP32, FP16, BF16, TF32, FP8, INT8 | Often INT8 (and INT4, FP16). FP32 may be absent |
| Latency determinism | Moderate (shared scheduling, caches) | Often high (static schedules) [Inference] |
| Model flexibility | Any model, custom operators | Must map to supported operators, else fallback to CPU or GPU |
| Tooling | Mature (CUDA, profilers) | Vendor-specific compilers and quantization toolchains |
| Typical placement | Discrete card or SoC | SoC block, USB/M.2/PCIe module |

**Operator coverage and fallback.** When a model contains an operator the NPU does not support, the runtime partitions the graph. Unsupported subgraphs run on the CPU or GPU, and each partition boundary adds data-transfer and synchronization cost. A model that looks accelerated on paper can run mostly on the CPU if coverage is poor, so verify the actual partitioning for the target model.

#### Representative Platforms (Illustrative)

| Class | Examples |
| --- | --- |
| Embedded GPU + DLA SoC modules | NVIDIA Jetson family (GPU with Tensor Cores, and deep learning accelerators on some modules) |
| Mobile and robotics SoCs with NPU | Qualcomm (Hexagon NPU), Apple Neural Engine, Rockchip NPUs, MediaTek APU |
| Automotive and industrial processors | NXP i.MX with eIQ NPUs, Renesas R-Car with DNN accelerators, TI TDA4 (C7x/MMA) |
| Edge accelerator modules | Google Coral Edge TPU (M.2/USB), Hailo-8 and Hailo-10, Intel Movidius/Myriad-class VPUs and NPUs in Core Ultra processors |
| Datacenter accelerators | NVIDIA data-center GPUs, AMD Instinct, Google TPU, Intel Gaudi |
| FPGA-based | AMD/Xilinx Versal AI Engines and Zynq DPU, Intel/Altera FPGAs with AI tensor blocks |

Product lines, specifications, and lifecycle status change quickly. Confirm current data in vendor documentation before making design decisions. [Unverified: specific TOPS figures and power envelopes differ between module variants and power modes.]

### Precision, Quantization, and Numeric Formats

#### Numeric Formats

| Format | Bits | Sign / exponent / mantissa | Notes |
| --- | --- | --- | --- |
| FP32 | 32 | 1 / 8 / 23 | Standard single precision |
| TF32 | 19 effective (stored in 32) | 1 / 8 / 10 | FP32 range with reduced mantissa, used in some Tensor Core paths |
| FP16 | 16 | 1 / 5 / 10 | Limited range (max about 65504), prone to overflow and underflow in training without scaling |
| BF16 | 16 | 1 / 8 / 7 | FP32 range, reduced precision. Common for training and inference |
| FP8 (E4M3, E5M2) | 8 | 1 / 4 / 3 and 1 / 5 / 2 | Emerging for training and inference on recent hardware |
| INT8 | 8 | Integer with scale | Dominant inference format on embedded accelerators |
| INT4 and lower | 4 or fewer | Integer with scale | Used for compressed models, with greater accuracy risk |

#### Quantization Methods

- **Post-training quantization (PTQ):** quantize a trained model using a small calibration dataset to choose scales and zero points. It is fast and needs no retraining, but accuracy can drop for sensitive models.
- **Quantization-aware training (QAT):** simulate quantization during training (with fake-quantization nodes and a straight-through estimator for gradients) so the model adapts. It usually preserves accuracy better at low bit widths.
- **Per-tensor vs. per-channel scales:** per-channel weight scales reduce error for convolutions whose output channels have different value ranges.
- **Dynamic vs. static activation quantization:** static uses calibrated ranges fixed at deployment, and dynamic computes ranges at runtime (more flexible, slower).

**Example: INT8 Quantization by Hand**

Quantize the weights $w = [-0.8,\ 0.1,\ 1.2]$ symmetrically to INT8 with range $[-127,127]$. The scale is

$$S = \frac{\max|w|}{127} = \frac{1.2}{127} \approx 0.00945$$

The integers are $q = \mathrm{round}(w/S) = [-85,\ 11,\ 127]$. Dequantizing gives $S\,q \approx [-0.803,\ 0.104,\ 1.200]$, so the maximum absolute error is about 0.004 (half a quantization step, $S/2 \approx 0.0047$).

**Key Points**

- Outliers inflate $\max|w|$ and so the scale, which wastes resolution for typical values. Clipping (percentile or entropy-based calibration) trades outlier error for lower overall error.
- Integer matrix multiplication accumulates in INT32, then **requantizes** the result to the output scale. Overflow in accumulators is avoided by using wide accumulators.
- Always validate task-level metrics (detection mAP, localization error, closed-loop behavior), not only layer-wise error, because small numeric error can change a downstream decision.

### Software Stack for Inference and Deployment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-label="Accelerated inference software stack (svg_diagram)">
<title>Accelerated Inference Software Stack (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Accelerated Inference Software Stack (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<rect x="200" y="48" width="500" height="44" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="450" y="75" text-anchor="middle" font-weight="bold">Application: ROS 2 nodes, perception, planning</text>



```
<rect x="200" y="112" width="500" height="44" rx="8" fill="#dbe9f9" stroke="#3a6ea5" />
<text x="450" y="139" text-anchor="middle" font-weight="bold">Framework: PyTorch, TensorFlow, JAX</text>

<rect x="200" y="176" width="500" height="44" rx="8" fill="#fdf0d5" stroke="#c48a1a" />
<text x="450" y="203" text-anchor="middle" font-weight="bold">Interchange: ONNX, TorchScript, SavedModel, TFLite</text>

<rect x="200" y="240" width="500" height="44" rx="8" fill="#e3f4e1" stroke="#4c9a45" />
<text x="450" y="267" text-anchor="middle" font-weight="bold">Compiler / runtime: TensorRT, TVM, OpenVINO, ONNX Runtime, vendor SDK</text>

<rect x="200" y="304" width="500" height="44" rx="8" fill="#f6e0f0" stroke="#a04c8f" />
<text x="450" y="331" text-anchor="middle" font-weight="bold">Driver and kernel libraries: CUDA, cuDNN, ROCm, vendor NPU driver</text>

<rect x="200" y="368" width="500" height="44" rx="8" fill="#fde2e0" stroke="#c0504d" />
<text x="450" y="395" text-anchor="middle" font-weight="bold">Hardware: GPU, NPU, DLA, DSP, CPU fallback</text>
```

</g>
<g stroke="#444444" stroke-width="1.8" fill="none" marker-end="url(#s1)">
<path d="M450 92 V110" />
<path d="M450 156 V174" />
<path d="M450 220 V238" />
<path d="M450 284 V302" />
<path d="M450 348 V366" />
</g>
</svg>

**Typical deployment pipeline:**

1. **Train** in a framework (usually on a workstation or cloud GPU).
2. **Export** to an interchange format (for example ONNX).
3. **Optimize and compile** for the target using a vendor compiler or runtime. This step fuses layers, selects kernels, quantizes, and produces an engine or binary specific to the hardware and often to the software version.
4. **Calibrate and validate** accuracy on representative data, including edge cases from the robot's environment.
5. **Integrate** into the robot software (for example a ROS 2 node) with efficient data paths from the sensor to the accelerator.
6. **Profile and iterate** on latency, throughput, power, and thermal behavior.

**Graph-level optimizations:**

- **Layer fusion:** combine convolution, batch normalization, and activation into one kernel, which cuts memory traffic.
- **Constant folding and operator simplification.**
- **Kernel auto-tuning:** search over tiling and algorithm choices for the specific shapes and hardware.
- **Mixed precision:** keep sensitive layers in higher precision and run the rest in INT8 or FP16.
- **Static shapes vs. dynamic shapes:** static shapes enable more aggressive optimization, and dynamic shapes add flexibility at some cost.
- **Batching and streams:** batching raises throughput but adds latency, which is usually undesirable in closed-loop control. Multiple streams allow overlap of copies and compute.

**Example: Exporting and Running a Model with ONNX Runtime**

```python
# Illustrative deployment flow (PyTorch -> ONNX -> accelerated runtime)
import torch, onnxruntime as ort, numpy as np

model = torch.nn.Sequential(
    torch.nn.Conv2d(3, 8, 3, padding=1), torch.nn.ReLU(),
    torch.nn.AdaptiveAvgPool2d(1), torch.nn.Flatten(), torch.nn.Linear(8, 4),
).eval()

dummy = torch.randn(1, 3, 224, 224)
torch.onnx.export(model, dummy, "tiny.onnx", input_names=["image"],
                  output_names=["logits"], opset_version=17)

# Providers are tried in order. The runtime falls back to CPU for unsupported ops.
providers = ["TensorrtExecutionProvider", "CUDAExecutionProvider", "CPUExecutionProvider"]
sess = ort.InferenceSession("tiny.onnx", providers=providers)

x = np.random.rand(1, 3, 224, 224).astype(np.float32)
out = sess.run(None, {"image": x})[0]
print(sess.get_providers(), out.shape)
```

**Output** (illustrative, depends on the installed execution providers)



```
['CUDAExecutionProvider', 'CPUExecutionProvider'] (1, 4)
```

The list of active providers shows which backends were actually available. Checking it is a quick way to confirm the model is not silently running on the CPU.

### Performance Analysis and Benchmarking

**Metrics**

| Metric | Definition | Relevance |
| --- | --- | --- |
| Latency | Time from input available to output available | Closed-loop control, reaction time |
| Throughput | Inferences per second | Batch or multi-camera pipelines |
| Tail latency (p99, worst case) | High percentile of latency distribution | Deadlines and safety |
| Energy per inference | Joules per inference | Battery-powered robots |
| Sustained vs. burst performance | Performance after thermal equilibrium | Enclosed, fanless robots |
| Accuracy under quantization | Task metric on real data | Correctness of perception |

**Little's Law for pipelines.** For a stable pipeline, the average number of frames in flight equals throughput times latency:

$$L = \lambda \, W$$

A pipeline processing 30 frames/s with 100 ms average latency holds about 3 frames in flight.

**End-to-end latency budget.** Total latency is the sum of stages, not just model inference:

$$T_{total} = T_{capture} + T_{ISP} + T_{preproc} + T_{H2D} + T_{infer} + T_{D2H} + T_{postproc} + T_{transport}$$

**Example: Latency Budget for a Camera Perception Node**

| Stage | Time (ms, illustrative) |
| --- | --- |
| Sensor exposure and readout | 8 |
| ISP and format conversion | 3 |
| Resize and normalize (CPU) | 4 |
| Copy to accelerator memory | 1 |
| Inference | 12 |
| Copy back and NMS post-processing | 3 |
| ROS 2 message publishing | 2 |
| **Total** | **33** |

Inference is only 12 of 33 ms. Moving resizing onto the GPU or ISP, and using zero-copy buffers, removes several milliseconds without changing the model. Profile the whole pipeline before optimizing the network.

**Benchmarking practices:**

- Warm up before timing, because the first iterations include initialization, lazy loading, and clock ramp-up.
- Measure under realistic concurrent load, including other perception nodes, planners, and logging, because shared memory bandwidth and thermal limits change results.
- Fix power mode and clocks (for example a maximum-performance mode) for reproducibility, and also test the power mode used in deployment.
- Use vendor profilers (Nsight Systems and Nsight Compute, `tegrastats`, vendor NPU profilers) to identify the bound: compute, memory, launch overhead, or CPU fallback.
- Report distributions (median, p95, p99, maximum), not only averages.

**Example: Amdahl's Law on an Accelerated Pipeline**

If inference is 60% of the pipeline time and an accelerator makes it 10 times faster:

$$S = \frac{1}{0.4 + 0.6/10} = \frac{1}{0.46} \approx 2.17$$

The overall speedup is only about 2.2 times because the remaining 40% (pre- and post-processing, transfers) is unaccelerated. Optimizing the rest of the pipeline is worth as much as a faster accelerator.

### Memory and Data Movement

- **Bandwidth is the usual limit.** On edge SoCs, LPDDR bandwidth (tens to a couple of hundred GB/s depending on the platform) is shared by all blocks, so heavy perception can starve real-time CPU tasks. Bandwidth regulation and quality-of-service features in the interconnect help, where available [Unverified: availability varies by SoC].
- **Zero-copy and unified memory** avoid host-device copies on integrated platforms. Pinned (page-locked) memory speeds up transfers on discrete GPUs. Use DMA-buf or vendor-specific buffer sharing so camera frames reach the accelerator without CPU copies.
- **Layout matters.** Tensor layouts (NCHW, NHWC, blocked formats) affect performance and are often dictated by the accelerator. Layout conversion between stages adds cost.
- **Model size and weight residency.** Weights that fit in on-chip SRAM avoid repeated DRAM fetches. Large models (for example transformers and large vision-language models) are often memory-bandwidth-bound during autoregressive decoding.

**Example: Memory-Bound Estimate for Transformer Decoding**

Generating one token with a model of $N_p$ parameters stored at $b$ bytes each requires reading roughly all weights once, so the lower bound on time per token is approximately:

$$t_{token} \gtrsim \frac{N_p \cdot b}{B_{mem}}$$

For a 7-billion-parameter model in INT4 ($b = 0.5$ bytes) on a device with $B_{mem} = 100$ GB/s, $t_{token} \gtrsim 3.5\times10^{9}/10^{11} = 35$ ms, or at most about 28 tokens/s, before accounting for the key-value cache and other overheads. The bound depends on bandwidth, not on the TOPS rating, which is why quantization helps language-model speed even when compute is plentiful.

### Power, Thermal, and Deployment Constraints

- **Dynamic power scales roughly with $C V^{2} f$.** Accelerators at peak can draw tens of watts on embedded modules and hundreds of watts on discrete and data-center parts.
- **Power modes** (for example configurable power budgets on embedded modules) trade performance for energy. Always validate behavior at the deployed mode.
- **Thermal throttling.** Sustained workloads in sealed enclosures can trigger frequency reductions. Validate at maximum ambient temperature with the final enclosure, heat sinks, and airflow.
- **Energy per inference** is a better comparison metric for battery-powered robots than peak TOPS/W, because idle power, memory power, and host overhead are included.
- **Power supply integrity.** Sudden load transitions on accelerators cause current spikes. The power delivery design and battery must handle them, and brownouts can reset the compute platform.

**Example: Battery Impact**

A perception accelerator draws an average of 12 W in addition to the robot's 40 W baseline. On a 500 Wh battery with no other loads, runtime falls from $500/40 = 12.5$ h to $500/52 \approx 9.6$ h, a reduction of about 23%. Reducing accelerator duty cycle (lower frame rate when the robot is idle) or choosing a more efficient model recovers part of that.

### Real-Time, Determinism, and Safety Considerations

- **GPU scheduling is not hard real-time by default.** Kernel launches from multiple processes can be time-sliced, and long kernels can delay higher-priority work. Mitigations include stream priorities, limiting kernel length, partitioning resources (for example hardware partitioning such as NVIDIA MIG on supported data-center GPUs), and dedicating the accelerator to a single critical application.
- **Jitter sources:** shared memory contention, thermal throttling, dynamic clocking, driver and runtime overheads, garbage collection or allocations in host code, and CPU fallback.
- **Static schedules on NPUs** often give more repeatable latency than GPUs [Inference], but always measure tail latency on the target.
- **Functional safety.** Neural networks are difficult to verify and certify, because they lack a complete specification and have opaque internal behavior. Common architectural responses include using the network only in non-safety-critical roles, wrapping it with a verified safety monitor or **simplex (runtime assurance)** layer, cross-checking outputs with independent sensing and classical algorithms, and monitoring input distribution and output confidence. Some automotive-grade accelerators provide safety features (ECC, lockstep, diagnostics) and safety manuals, but certification of the overall function remains a system-level effort under standards such as ISO 26262, ISO 21448 (SOTIF), and IEC 61508 [Unverified: verify the scope of any claimed safety certification for a specific product].
- **Soft errors.** Bit flips in weights or activations (from radiation or hardware faults) can corrupt outputs silently. ECC memory, weight checksums, and redundant execution for critical layers mitigate this.
- **Determinism of results.** GPU floating-point reductions using atomics and parallel tree sums can give run-to-run differences because floating-point addition is not associative. Enforce deterministic algorithms where reproducibility is required, at some performance cost.

### Applications in Robotics and Automation

| Workload | Typical accelerator use | Notes |
| --- | --- | --- |
| Object detection and segmentation | GPU or NPU (INT8/FP16) | Latency and accuracy trade-offs, often multi-camera |
| Visual SLAM and visual odometry | GPU for feature extraction and matching, dense mapping | Mixed classical and learned components |
| LiDAR and depth processing | GPU (voxelization, ground removal, registration) | Irregular sparse data needs careful kernel design |
| Stereo and optical flow | Fixed-function blocks, GPU, FPGA | Deterministic pipelines |
| Learned control and policies (reinforcement and imitation learning) | GPU or NPU inference at control rate | Low-latency, predictable execution is key |
| Motion planning and trajectory optimization | GPU-parallel sampling and collision checking | Batched evaluation of many candidate trajectories |
| Physics simulation and synthetic data | GPU (massively parallel simulation) | Training policies with thousands of parallel environments [Inference: common in current simulators, performance varies by tool] |
| Speech, language, and vision-language models for human-robot interaction | GPU or high-bandwidth NPU, sometimes offloaded to edge servers | Memory-bound, quantization is essential |
| Anomaly detection and predictive maintenance | Small NPU or MCU-class accelerators | Always-on, low power |

**Edge, fog, and cloud placement.** Offloading inference to an edge server or cloud reduces on-robot compute but adds network latency and failure modes, so safety-critical loops typically stay on the robot. Partitioning the pipeline (light models on the robot, heavy models remote, with graceful degradation) is a common pattern.

### Selection Criteria

**Decision factors:**

1. **Workload characterization.** Model families, input resolution, frame rate, batch size, precision needs, and operator set. Benchmark your actual models.
2. **Latency and determinism requirements,** including worst-case latency.
3. **Power and thermal envelope,** including sustained performance in the enclosure.
4. **Memory:** capacity and bandwidth for weights, activations, and sensor buffers.
5. **Software ecosystem:** operator coverage, framework support, tooling for quantization and profiling, ROS 2 integration, and driver quality.
6. **Interfaces:** camera lanes (MIPI CSI), PCIe, Ethernet, and integration with the ISP and video engines.
7. **Functional safety and security:** lockstep, ECC, secure boot, model encryption, safety documentation.
8. **Lifecycle and supply:** longevity commitments, second sources, and export-control exposure for high-end accelerators.
9. **Cost and development effort:** module versus custom board, vendor lock-in through proprietary toolchains, and team expertise.

**Example: Sizing an Accelerator for a Multi-Camera Robot**

Requirements (illustrative): 6 cameras at 30 frames/s, each processed by a detector costing 20 GOPs (billions of operations) per frame at INT8.

- Required compute: $6 \times 30 \times 20 = 3600$ GOPS, or 3.6 TOPS of *sustained* work.
- Sustained utilization of accelerators on real models is often well below the peak rating, and a planning assumption of 30 to 50% is common [Inference: actual utilization depends strongly on the model and compiler]. At 40% utilization, the peak requirement is about $3.6/0.4 = 9$ TOPS.
- Add headroom for other models (tracking, segmentation, depth), thermal derating, and future growth. A platform with a peak rating in the tens of TOPS is therefore a reasonable starting candidate, to be confirmed by measurement on the real models.

### Workflow: From Model to Deployed Accelerated Perception

```mermaid
flowchart TD
    A["Define requirements: latency, accuracy, power, frame rate"] --> B["Select candidate models and platforms"]
    B --> C["Profile baseline on candidate hardware"]
    C --> D["Export model to interchange format"]
    D --> E["Compile and optimize for target: fusion, quantization, tuning"]
    E --> F{"Operator coverage complete on accelerator?"}
    F -->|"No, CPU fallback"| G["Replace or rewrite operators, or partition across GPU and NPU"]
    G --> E
    F -->|"Yes"| H["Calibrate and validate accuracy on representative data"]
    H --> I{"Accuracy acceptable after quantization?"}
    I -->|"No"| J["Use QAT, per-channel scales, or mixed precision"]
    J --> E
    I -->|"Yes"| K["Integrate: zero-copy pipeline, ROS 2 node, QoS settings"]
    K --> L["Measure end-to-end latency, tail latency, power, and thermals under load"]
    L --> M{"Meets targets?"}
    M -->|"No"| N["Optimize pipeline stages, reduce model cost, or change platform"]
    N --> C
    M -->|"Yes"| O["Add runtime monitors: confidence, input distribution, deadline, fallback behavior"]
    O --> P["Deploy and collect field data for retraining and regression tests"]
    P --> A
```

### Common Pitfalls

- **Trusting TOPS and TFLOPS.** Peak ratings assume ideal utilization, specific precisions, and sometimes sparsity. Compare on your model, with real latency, power, and accuracy.
- **Ignoring memory bandwidth.** Many kernels and large models are bandwidth-bound, so extra compute does not help.
- **Silent CPU fallback.** Unsupported operators move work to the CPU and add transfer overhead. Inspect the partitioned graph and the provider list.
- **Optimizing inference only.** Pre-processing, transfers, post-processing, and middleware often dominate end-to-end latency.
- **Benchmarking without warm-up or realistic load,** or at a power mode different from deployment.
- **Ignoring thermal throttling.** Performance in open air on a bench differs from performance in a sealed enclosure.
- **Quantization accuracy surprises.** Layer-wise error metrics can look fine while task accuracy or closed-loop behavior degrades. Validate on edge cases and on the actual deployment distribution.
- **Calibration data mismatch.** Calibrating on data that differs from deployment conditions (lighting, weather, sensor noise) yields poor scales.
- **Batching for throughput in control loops,** which adds latency that may violate control deadlines.
- **Version fragility.** Compiled engines are often tied to the specific driver, runtime, and hardware version. Pin versions and keep regression tests when updating.
- **Assuming the GPU is hard real-time.** Contention between processes and long kernels create latency spikes.
- **Non-deterministic results** from parallel floating-point reductions, which complicates debugging and regression testing.
- **Underestimating integration effort** with vendor-specific toolchains, operator limitations, and driver maturity.
- **Treating network outputs as certified.** Learned components need independent monitoring and a safe fallback.
- **Supply-chain and export-control surprises** for high-end accelerators, including long lead times and lifecycle changes.

### Emerging Trends

- **Lower-precision training and inference:** FP8, FP4, and microscaling formats on recent hardware [Unverified: format support and accuracy trade-offs vary by vendor and generation].
- **Structured sparsity and sparse accelerators,** where hardware skips zero weights for speedups at some accuracy cost.
- **Transformer-oriented engines** and attention-optimized kernels, driven by vision transformers and language models on robots.
- **On-device generative and vision-language models** for instruction following and scene understanding, constrained by memory bandwidth and capacity.
- **Chiplet and heterogeneous packaging** combining compute dies, memory stacks, and accelerators, with high-bandwidth memory increasingly used beyond the data center [Inference].
- **In-memory and analog compute** research aimed at reducing data-movement energy. Commercial maturity and accuracy under noise remain open questions [Speculation].
- **Compiler-centric ecosystems** (MLIR-based, TVM, OpenXLA, IREE) aiming to target many accelerators from one model representation.
- **Open hardware efforts,** including RISC-V-based accelerators with custom tensor instructions.
- **Tighter safety and real-time integration:** accelerators with safety islands, partitioning, and deterministic scheduling for automotive and industrial use.

Specific products, benchmarks, and roadmaps change quickly, so confirm details in current vendor documentation and independent benchmarks before making design decisions.

**Conclusion**

GPUs, NPUs, and other AI accelerators supply the parallel compute that modern robot perception, planning, and learning depend on. GPUs offer programmability and high throughput through massive multithreading and matrix engines, NPUs and dataflow ASICs offer higher efficiency on a fixed operator set through MAC arrays and on-chip reuse, and FPGAs and DSPs offer deterministic custom pipelines. Real performance is governed by arithmetic intensity, memory bandwidth, precision and quantization quality, operator coverage, and the whole pipeline around the model, not by peak ratings. Sound architecture work characterizes the real workload, measures end-to-end and tail latency, power, and thermals on the target under load, validates accuracy after quantization on deployment data, keeps hard real-time and safety functions independent of the accelerator where needed, and plans for toolchain, version, and supply-chain risk.

**Related Topics**

- CUDA programming, memory optimization, and profiling (Nsight, occupancy, coalescing)
- TensorRT, ONNX Runtime, OpenVINO, TVM, and MLIR-based compilation flows
- Quantization: post-training quantization, quantization-aware training, and calibration
- Systolic arrays, dataflow architectures, and accelerator design trade-offs
- Memory systems: LPDDR, HBM, unified memory, and bandwidth regulation on SoCs
- Real-time scheduling and partitioning of GPU and NPU resources
- Zero-copy sensor-to-accelerator pipelines and ROS 2 integration
- FPGA-based acceleration and high-level synthesis for vision and control
- Runtime assurance, monitors, and safety architectures for learning-enabled components
- Energy, thermal management, and power modeling for mobile robot compute