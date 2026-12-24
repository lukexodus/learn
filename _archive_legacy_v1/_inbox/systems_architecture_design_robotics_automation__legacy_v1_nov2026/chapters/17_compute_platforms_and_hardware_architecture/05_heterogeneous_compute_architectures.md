## Heterogeneous Compute Architectures


### Definition and Motivation

A **heterogeneous compute architecture** combines processing elements of different microarchitectures, instruction sets, and execution models (CPUs, GPUs, NPUs, DSPs, FPGAs, real-time microcontrollers, fixed-function blocks) into one system. Each workload runs on the element best matched to its compute pattern, latency requirement, and power budget.

Robotics and automation systems are heterogeneous by nature. One machine may have to:

- Run a **1-10 kHz deterministic control loop** for motor commutation and force control, where jitter matters more than throughput.
- Run **dense linear-algebra and convolutional workloads** (deep-learning perception, stereo depth, point-cloud processing) that need thousands of parallel lanes.
- Run **irregular, branch-heavy, pointer-chasing code** (graph SLAM back-ends, motion planning, behavior trees, middleware).
- Ingest **high-bandwidth sensor streams** (multi-camera MIPI CSI-2, LiDAR over Ethernet, encoders over EtherCAT) with tight timestamping.
- Meet **functional-safety obligations** (e.g., ISO 13849, IEC 61508, ISO 10218, ISO 3691-4, ISO 26262 in automotive) with certified, isolated execution paths.
- Stay inside a **power and thermal envelope** set by batteries, sealed enclosures, and passive cooling.

No single processor type is best on all of these axes, so architects partition the system across specialized engines.

**Key Points**

- Heterogeneity trades **programming and integration complexity** for **performance per watt, latency determinism, and safety partitioning**.
- The main design questions are *what runs where*, *how data moves between engines*, and *how timing and safety guarantees are preserved across the boundaries*.
- In practice, **data movement and memory bandwidth**, not raw compute, usually limit heterogeneous robotic systems.

### Taxonomy of Compute Elements

| Element | Execution Model | Strengths | Weaknesses | Typical Robotics Role |
| --- | --- | --- | --- | --- |
| **CPU (application class, e.g., Arm Cortex-A, x86)** | Out-of-order/superscalar, few wide cores, deep caches | Flexible, strong single-thread performance, mature OS/toolchains | Low throughput per watt on dense math | Middleware, planning, state estimation, orchestration |
| **CPU (real-time class, e.g., Cortex-R, Cortex-M)** | In-order, low-latency interrupts, TCM/SRAM, often lockstep | Deterministic latency, low power, safety-certifiable | Low throughput, little memory | Motor control, sensor fusion at the edge, safety monitoring |
| **GPU** | SIMT: thousands of lightweight threads, high memory bandwidth | Massive data-parallel throughput; general-purpose (CUDA, OpenCL, Vulkan compute) | Launch overhead, less deterministic scheduling, higher power | Vision preprocessing, point-cloud ops, DNN inference, stereo depth |
| **NPU / DLA / TPU** | Fixed or semi-programmable tensor pipelines (systolic arrays, MAC arrays), INT8/FP16 | Best perf/W for supported neural-network layers | Limited operator coverage, quantization needed, opaque toolchains | Always-on perception inference |
| **DSP / VPU / PVA** | VLIW/SIMD, scratchpad memories, often programmed via vendor SDKs | Efficient signal and classical-vision kernels | Niche toolchains | Filtering, optical flow, feature extraction, audio/radar processing |
| **FPGA / adaptive SoC fabric** | Spatial dataflow, custom pipelines | Cycle-accurate determinism, custom I/O, ultra-low latency | Long development, HLS/RTL expertise | Sensor interfaces, EtherCAT/TSN offload, custom preprocessing, hard-real-time loops |
| **ISP / video codec** | Fixed-function pipelines | Very high efficiency for camera and video processing | Not programmable | Debayer, denoise, HDR, H.264/H.265 |
| **ASIC** | Purpose-built silicon | Best efficiency | No flexibility, high NRE | High-volume products |
| **Safety island / security enclave** | Independent lockstep core with own memory and clocks | Freedom from interference, fault detection | Small capability | Watchdogs, E-stop logic, secure boot |

### Reference SoC Architecture

A robotics SoC typically integrates many of these engines behind a shared interconnect and memory system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" role="img" aria-labelledby="t1">
<title id="t1">Heterogeneous robotics SoC block diagram (svg_diagram)</title>
<rect x="0" y="0" width="800" height="370" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Heterogeneous Robotics SoC (svg_diagram)</text>
<rect x="32" y="55" width="85" height="90" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="74" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CPU Cluster</text>
<text x="74" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Arm A-class</text>
<text x="74" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(non-RT)</text>
<rect x="125" y="55" width="85" height="90" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="167" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RT Cores</text>
<text x="167" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cortex-R / M</text>
<text x="167" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(control)</text>
<rect x="218" y="55" width="85" height="90" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="260" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety</text>
<text x="260" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Island</text>
<text x="260" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(lockstep)</text>
<rect x="311" y="55" width="85" height="90" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="353" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GPU</text>
<text x="353" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SIMT</text>
<text x="353" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(CUDA/OpenCL)</text>
<rect x="404" y="55" width="85" height="90" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="446" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">NPU / DLA</text>
<text x="446" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">INT8 / FP16</text>
<text x="446" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">tensor ops</text>
<rect x="497" y="55" width="85" height="90" rx="6" fill="#cffafe" stroke="#0e7490" stroke-width="2" />
<text x="539" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">DSP / PVA</text>
<text x="539" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vision and</text>
<text x="539" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">signal kernels</text>
<rect x="590" y="55" width="85" height="90" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="632" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ISP / Video</text>
<text x="632" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">debayer,</text>
<text x="632" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">codec</text>
<rect x="683" y="55" width="85" height="90" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="725" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FPGA</text>
<text x="725" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fabric</text>
<text x="725" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(optional)</text>
<line x1="74" y1="145" x2="74" y2="185" stroke="#374151" stroke-width="2" />
<line x1="167" y1="145" x2="167" y2="185" stroke="#374151" stroke-width="2" />
<line x1="260" y1="145" x2="260" y2="185" stroke="#374151" stroke-width="2" />
<line x1="353" y1="145" x2="353" y2="185" stroke="#374151" stroke-width="2" />
<line x1="446" y1="145" x2="446" y2="185" stroke="#374151" stroke-width="2" />
<line x1="539" y1="145" x2="539" y2="185" stroke="#374151" stroke-width="2" />
<line x1="632" y1="145" x2="632" y2="185" stroke="#374151" stroke-width="2" />
<line x1="725" y1="145" x2="725" y2="185" stroke="#374151" stroke-width="2" />
<rect x="32" y="185" width="736" height="40" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="400" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Coherent interconnect / NoC + SMMU (IOMMU) + QoS arbitration</text>
<line x1="200" y1="225" x2="200" y2="255" stroke="#374151" stroke-width="2" />
<line x1="620" y1="225" x2="620" y2="255" stroke="#374151" stroke-width="2" />
<rect x="32" y="255" width="440" height="50" rx="6" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="252" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Shared DRAM (LPDDR/DDR) + memory controller</text>
<rect x="490" y="255" width="278" height="50" rx="6" fill="#ecfccb" stroke="#4d7c0f" stroke-width="2" />
<text x="629" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O: CSI-2, PCIe, Ethernet/TSN, CAN-FD</text>
<text x="400" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">All engines contend for the same DRAM bandwidth in a shared-memory SoC.</text>
</svg>

**Example SoC families** (specifications vary by SKU, revision, and power mode; verify against vendor datasheets):

- **NVIDIA Jetson AGX Orin:** Arm Cortex-A78AE CPU cluster, Ampere-architecture GPU with Tensor Cores, NVDLA deep-learning accelerators, a Programmable Vision Accelerator (PVA), an ISP, and unified LPDDR5 memory shared by all engines.
- **AMD/Xilinx Zynq UltraScale+ MPSoC:** quad Cortex-A53 application processing unit (APU), dual Cortex-R5F real-time processing unit (RPU), optional Mali GPU, and FPGA programmable logic (PL).
- **AMD Versal adaptive SoC:** Arm scalar engines, programmable logic ("adaptable engines"), and AI Engine arrays ("intelligent engines").
- **TI TDA4-family:** Arm Cortex-A72 cores, Cortex-R5F cores, C7x DSP with a matrix multiply accelerator, and vision preprocessing accelerators.
- **Qualcomm robotics platforms:** Kryo CPU, Adreno GPU, Hexagon DSP/tensor accelerator, and a Spectra ISP.

### Architectural Patterns

#### Pattern 1: Integrated Heterogeneous SoC (Shared Memory)

All engines sit on one die or package and share DRAM.

- **Advantages:** low power, small size, potential for zero-copy buffer sharing, lower cost.
- **Disadvantages:** DRAM bandwidth contention between engines, shared thermal budget, limited peak compute.
- **Typical use:** mobile robots, drones, cobots, embedded vision.

#### Pattern 2: Host + Discrete Accelerator (PCIe)

An x86 or Arm host connects to one or more discrete GPUs, FPGAs, or NPUs over PCIe (or NVLink/CXL in advanced platforms).

- **Advantages:** high peak throughput, independent memory (e.g., GDDR/HBM), modular upgrades.
- **Disadvantages:** explicit host-device transfers, higher power, larger form factor, PCIe latency and bandwidth limits.
- **Typical use:** autonomous vehicles, warehouse-scale robot brains, simulation and training rigs.

#### Pattern 3: Distributed / Multi-Board Heterogeneity

Separate compute nodes each handle a domain, connected by CAN-FD, EtherCAT, Ethernet/TSN, or DDS-based middleware.

- **Advantages:** fault isolation, mechanical flexibility (compute near sensors/actuators), independent update and certification cycles.
- **Disadvantages:** network latency and jitter, time synchronization (IEEE 802.1AS / PTP), integration complexity.
- **Typical use:** industrial manipulators (drive controllers per joint plus a central motion controller), AGVs, humanoids.

#### Pattern 4: Mixed-Criticality Partitioning

Safety-critical and non-safety-critical functions share hardware but are separated by:

- A **safety island** (independent lockstep core with its own clock, memory, and watchdog).
- **Hypervisors or separation kernels** (e.g., Xen, Jailhouse, QNX Hypervisor, PikeOS) enforcing spatial and temporal partitioning.
- **Hardware isolation** such as SMMU/IOMMU mappings, memory protection units (MPU), and firewalls.

The goal is **freedom from interference (FFI)** between high-criticality and low-criticality software.

#### Pattern 5: Chiplet / Advanced Packaging

Compute, I/O, and memory dies are integrated in one package via die-to-die links (e.g., UCIe, proprietary interposers). [Inference] This is likely to matter more for robotics as edge platforms adopt modular silicon, but current embedded robotics platforms are still dominated by monolithic SoCs.

### Reference Robotics Pipeline Mapping

```mermaid
flowchart LR
    CAM["Cameras (MIPI CSI-2 / GMSL)"] --> ISP["ISP: debayer, denoise, HDR"]
    LIDAR["LiDAR (Ethernet UDP)"] --> CPU1["CPU: packet decode, timestamping"]
    ISP --> GPU["GPU: resize, normalize, stereo depth"]
    GPU --> DLA["DLA / NPU: INT8 detection CNN"]
    DLA --> FUSION["CPU: tracking + sensor fusion"]
    CPU1 --> FUSION
    FUSION --> PLAN["CPU / GPU: planning + behavior logic"]
    PLAN --> MCU["Real-time MCU: 1 kHz control loop"]
    MCU --> ACT["Motor drives / actuators"]
    ENC["Encoders / IMU"] --> MCU
    SAFE["Safety island: watchdog, E-stop, limits"] -. monitors .-> MCU
    SAFE -. monitors .-> PLAN
```

The table below shows where each stage typically runs and why.

| Stage | Preferred Engine | Rationale |
| --- | --- | --- |
| Image signal processing | ISP | Fixed-function, near-zero CPU cost |
| Resize / color convert / normalize | GPU or VPI/DSP/PVA | Embarrassingly parallel pixel operations |
| CNN inference | DLA/NPU (fall back to GPU) | High perf/W for supported layers |
| Custom or unsupported DNN layers | GPU | Programmable, full operator coverage |
| Point-cloud filtering / voxelization | GPU | Massive parallelism |
| Tracking, data association, fusion | CPU | Irregular control flow |
| Global planning, behavior trees | CPU | Branch-heavy, latency-tolerant |
| Torque/velocity/position loops | Cortex-R/M or FPGA | Hard real-time determinism |
| Safety monitoring | Safety island | Independence from the application processor |

### Memory Architecture and Data Movement

#### Memory Topologies

- **Unified (shared physical) memory:** CPU, GPU, and accelerators access the same DRAM. Buffers can be shared without copies, but the engines compete for bandwidth.
- **Discrete memory:** each device has private memory (e.g., GDDR, HBM). Transfers cross PCIe or a similar link, so explicit staging is needed.
- **Scratchpad/TCM/on-chip SRAM:** DSPs, NPUs, and real-time cores use software-managed local memory for determinism and low energy per access.

#### Cache Coherency

- **Hardware-coherent** engines (e.g., via Arm ACE/CHI or CXL) see consistent data without explicit cache maintenance.
- **Non-coherent** engines require explicit cache flush/invalidate operations (or non-cacheable mappings) around DMA.
- Coherency support differs by SoC, engine, and driver, so behavior may vary by platform. Verify it in the vendor's technical reference manual before assuming zero-copy semantics.

#### Zero-Copy and Copy Avoidance

Hidden copies are among the most common sources of latency and bandwidth waste. Approaches include:

- **Pinned (page-locked) host memory** and mapped/zero-copy allocations for CPU-GPU sharing.
- **DMA-BUF / dmabuf / NvBufSurface-style buffer sharing** between camera, ISP, GPU, encoder, and NPU drivers on Linux.
- **Shared-memory transports in middleware** (e.g., Eclipse iceoryx with Cyclone DDS, Fast DDS data sharing) to avoid serialization between processes.
- **ROS 2 type adaptation (REP-2007)** and hardware-accelerated transport layers (e.g., NVIDIA Isaac ROS NITROS) to pass GPU-resident data between nodes without round-tripping through host memory.

#### Roofline Model

The attainable performance of a kernel on an engine is limited either by peak compute or by memory bandwidth:

$$P_{attainable} = \min\left(P_{peak},\ B \times I\right)$$

where $P_{peak}$ is peak compute throughput (FLOP/s or OP/s), $B$ is memory bandwidth (bytes/s), and $I = \frac{\text{operations}}{\text{bytes moved}}$ is the arithmetic intensity.

The **ridge point** $I^* = P_{peak}/B$ separates memory-bound kernels ($I < I^*$) from compute-bound kernels ($I > I^*$).

**Example**

An engine has $P_{peak} = 10\ \text{TFLOP/s}$ and $B = 200\ \text{GB/s}$. Then $I^* = \frac{10 \times 10^{12}}{200 \times 10^{9}} = 50$ FLOP/byte. A kernel with $I = 5$ FLOP/byte reaches at most $200 \times 10^9 \times 5 = 1\ \text{TFLOP/s}$, which is 10% of peak. Most preprocessing kernels (resize, color conversion, elementwise ops) are memory-bound, so **fusing kernels** and **keeping data on-chip** improve performance more than adding compute.

### Interconnects and I/O

| Interconnect | Role | Notes |
| --- | --- | --- |
| On-chip NoC / AXI / CHI | Connects engines and memory inside an SoC | QoS and bandwidth regulation matter for real-time isolation |
| PCIe | Host to discrete accelerators, NICs, NVMe | Latency in microseconds; bandwidth grows per generation |
| CXL / NVLink-C2C | Coherent CPU-accelerator links | Present on high-end platforms |
| MIPI CSI-2 / GMSL / FPD-Link | Camera ingest | Deterministic, high bandwidth; serializers allow long cable runs |
| Ethernet / TSN (802.1Qbv, 802.1AS) | Sensor and node networking with bounded latency | Time-aware scheduling and PTP synchronization |
| EtherCAT / PROFINET / CANopen | Industrial fieldbus | Cyclic real-time I/O to drives and I/O modules |
| CAN-FD / SPI / I2C / UART | Low-rate sensors and actuators | Simple, deterministic |

### Software Stack and Programming Models

#### Layers

1. **Firmware and bootloaders:** secure boot, engine bring-up, clock and power management.
2. **OS / hypervisor:** Linux (optionally with PREEMPT_RT, mainlined in Linux 6.12), RTOS (Zephyr, FreeRTOS, VxWorks, QNX), or a hypervisor hosting both.
3. **Drivers and runtimes:** CUDA, OpenCL, Vulkan compute, SYCL/oneAPI, OpenVINO, TensorRT, vendor NPU SDKs, XRT/Vitis for FPGAs.
4. **Framework and compiler layer:** ONNX Runtime, TVM, MLIR/IREE, XLA, TFLite delegates, PyTorch.
5. **Middleware:** ROS 2 with DDS, micro-ROS for MCUs, zero-copy transports.
6. **Application:** perception, localization, planning, control, and supervision.

#### Programming Models

| Model | Targets | Notes |
| --- | --- | --- |
| CUDA | NVIDIA GPUs | Streams, graphs, unified memory, Tensor Cores |
| OpenCL / SYCL | GPUs, CPUs, FPGAs, DSPs | Portable in principle; performance portability varies |
| OpenMP target offload | CPU + GPU | Directive-based |
| Vulkan compute | Cross-vendor GPUs | Low-level, explicit synchronization |
| Vitis HLS / oneAPI FPGA | FPGAs | C++ to RTL; pragma-driven optimization |
| ONNX Runtime Execution Providers | CPU/GPU/NPU/FPGA via plugins | Graph partitioning across EPs with fallback |
| TensorRT | NVIDIA GPU and DLA | Layer fusion, quantization, engine serialization |

#### Graph Partitioning and Fallback

Inference runtimes split a neural-network graph into subgraphs, assigning each to the most capable engine that supports its operators. Unsupported operators **fall back** to a slower engine (often the GPU or CPU). Each engine switch may add a memory transfer, format conversion, and synchronization point, so a model that is "supported" on an NPU can still run slowly if it fragments into many partitions.

### Scheduling, Real-Time, and Determinism

#### Timing Model

End-to-end latency is the sum of execution, transfer, and queueing delays across every stage:

$$L_{e2e} = \sum_{i=1}^{n}\left(t_{queue,i} + t_{xfer,i} + t_{exec,i}\right)$$

For hard real-time loops, the bound that matters is the **worst-case** value (WCET plus worst-case interference), not the mean.

#### Offload Break-Even

Offloading a task from CPU to an accelerator pays off only if:

$$T_{offload} = t_{launch} + t_{H2D} + t_{acc} + t_{D2H} < T_{cpu}$$

**Example**

A CPU implementation takes $T_{cpu} = 40$ ms. On a discrete accelerator, launch overhead is 0.1 ms, each transfer is 2 ms, and kernel execution is 4 ms. Then $T_{offload} = 0.1 + 2 + 4 + 2 = 8.1$ ms, a speedup of $40/8.1 \approx 4.9\times$. If the kernel only took 0.5 ms on the CPU, the same transfers would make offloading a net loss.

#### Amdahl's Law for Partial Acceleration

If a fraction $f$ of the workload is accelerated by a factor $s$:

$$S = \frac{1}{(1-f) + \frac{f}{s}}$$

With $f = 0.8$ and $s = 20$, $S = \frac{1}{0.2 + 0.04} \approx 4.17$. The unaccelerated 20% (often orchestration, serialization, and I/O) dominates.

#### Real-Time CPU Scheduling

For $n$ periodic tasks with worst-case execution times $C_i$ and periods $T_i$ under Rate-Monotonic Scheduling on one core, a sufficient schedulability condition is the Liu-Layland bound:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

For $n = 3$, the bound is about 0.780. The condition is sufficient but not necessary, so exact response-time analysis can admit higher utilization.

#### Practical Determinism Techniques on Linux

- **Isolate cores** for real-time threads and pin IRQs away from them.
- Use **SCHED_FIFO/SCHED_DEADLINE** priorities for control threads.
- Lock memory (`mlockall`) and pre-fault buffers to avoid page-fault latency.
- Use **PREEMPT_RT** (or a co-kernel/RTOS partition) when sub-millisecond bounded latency is required.
- Assign accelerator submission threads dedicated cores and separate them from control threads.
- Note that GPU kernels historically had limited preemption granularity. Preemption behavior varies by GPU generation, driver, and configuration, so measure worst-case latency on the target.

**Example: CPU isolation on an Arm/x86 Linux target**

```bash
# Kernel command line (bootloader config), reserving cores 2-5 for real-time work
isolcpus=2-5 nohz_full=2-5 rcu_nocbs=2-5 irqaffinity=0-1

# Launch a control process pinned to core 3 with FIFO priority 90
sudo taskset -c 3 chrt -f 90 ./motor_control_node

# Verify latency behavior with cyclictest (rt-tests package)
sudo cyclictest -m -p 95 -a 3 -t 1 -i 200 -D 5m
```

Behavior depends on kernel version, configuration, and hardware, so validate on the deployed system.

### Worked Examples

#### Example 1: Overlapping Transfers and Compute with CUDA Streams

Pipelining copies and kernels on separate streams hides transfer latency on discrete GPUs.

```cpp
#include <cuda_runtime.h>
#include <cstdio>

__global__ void normalize(const unsigned char* in, float* out, size_t n) {
    size_t i = blockIdx.x * (size_t)blockDim.x + threadIdx.x;
    if (i < n) out[i] = in[i] * (1.0f / 255.0f);
}

int main() {
    const int    nStreams = 2;
    const size_t chunk    = 1 \<\< 22;      // elements per chunk
    const int    nChunks  = 8;
    const size_t total    = chunk * nChunks;

    unsigned char* h_in;  float* h_out;
    cudaMallocHost(&h_in,  total);                    // pinned host memory
    cudaMallocHost(&h_out, total * sizeof(float));

    unsigned char* d_in[nStreams];  float* d_out[nStreams];
    cudaStream_t   streams[nStreams];
    for (int s = 0; s < nStreams; ++s) {
        cudaMalloc(&d_in[s],  chunk);
        cudaMalloc(&d_out[s], chunk * sizeof(float));
        cudaStreamCreate(&streams[s]);
    }

    dim3 block(256), grid((chunk + block.x - 1) / block.x);
    for (int c = 0; c < nChunks; ++c) {
        int    s   = c % nStreams;
        size_t off = c * chunk;
        cudaMemcpyAsync(d_in[s], h_in + off, chunk,
                        cudaMemcpyHostToDevice, streams[s]);
        normalize<<<grid, block, 0, streams[s]\>\>>(d_in[s], d_out[s], chunk);
        cudaMemcpyAsync(h_out + off, d_out[s], chunk * sizeof(float),
                        cudaMemcpyDeviceToHost, streams[s]);
    }
    cudaDeviceSynchronize();
    printf("done: %s\n", cudaGetErrorString(cudaGetLastError()));

    for (int s = 0; s < nStreams; ++s) {
        cudaFree(d_in[s]); cudaFree(d_out[s]); cudaStreamDestroy(streams[s]);
    }
    cudaFreeHost(h_in); cudaFreeHost(h_out);
    return 0;
}
```

Operations within one stream execute in order, so each per-stream buffer is reused safely. Different streams can overlap copy and compute when the hardware has independent copy engines. On integrated-memory SoCs, mapped or zero-copy allocations may remove the explicit copies entirely (subject to platform coherency behavior).

#### Example 2: Multi-Backend Inference with Fallback

```python
import onnxruntime as ort

providers = [
    ("TensorrtExecutionProvider", {
        "trt_fp16_enable": True,
        "trt_engine_cache_enable": True,
        "trt_engine_cache_path": "./trt_cache",
    }),
    "CUDAExecutionProvider",
    "CPUExecutionProvider",   # last-resort fallback
]

sess = ort.InferenceSession("detector.onnx", providers=providers)
print("Active providers:", sess.get_providers())
```

ONNX Runtime assigns supported subgraphs to the first provider that can run them and cascades the rest down the list. Provider availability depends on the installed build and hardware.

#### Example 3: Targeting a DLA with TensorRT

```bash
# Build an INT8 engine on DLA core 0, letting unsupported layers fall back to the GPU
trtexec --onnx=detector.onnx \
        --useDLACore=0 \
        --int8 --fp16 \
        --allowGPUFallback \
        --saveEngine=detector_dla.engine

# Set the power mode and maximize clocks for benchmarking (Jetson)
sudo nvpmodel -m 0
sudo jetson_clocks

# Monitor per-engine utilization, memory, and power
tegrastats
```

The DLA supports a restricted set of layers and precisions (INT8/FP16). Calibration data is needed for INT8. Flags and behavior vary by TensorRT and JetPack version.

#### Example 4: Cost-Model Task Placement

A simple placement heuristic picks, for each task, the device with the lowest energy per invocation that meets the task's deadline. All numbers are illustrative and ignore contention.

```python
# (compute_ms, transfer_ms, power_w) per device; None = unsupported
tasks = {
    "detector":     {"deadline_ms": 30, "CPU": (180, 0, 6),  "GPU": (12, 1.5, 15), "DLA": (22, 0.5, 4)},
    "slam_frontend":{"deadline_ms": 20, "CPU": (14, 0, 8),   "GPU": (6, 2, 15),    "DLA": None},
    "depth_stereo": {"deadline_ms": 33, "CPU": (250, 0, 8),  "GPU": (5, 1, 15),    "DLA": None},
}

for name, spec in tasks.items():
    best = None
    for dev in ("CPU", "GPU", "DLA"):
        est = spec[dev]
        if est is None:
            continue
        lat = est[0] + est[1]
        if lat > spec["deadline_ms"]:
            continue
        energy_j = est[2] * lat / 1000.0
        if best is None or energy_j < best[2]:
            best = (dev, lat, energy_j)
    print(f"{name}: {best[0]} {best[1]:.1f} ms {best[2]:.3f} J")
```

**Output**



```
detector: DLA 22.5 ms 0.090 J
slam_frontend: CPU 14.0 ms 0.112 J
depth_stereo: GPU 6.0 ms 0.090 J
```

A production scheduler must also model **shared-DRAM contention, thermal throttling, engine occupancy, and queueing**. Real placement is a constrained optimization, not a per-task greedy choice.

#### Example 5: FPGA Kernel in HLS (Streaming FIR Filter)

```cpp
#include <hls_stream.h>
#include <ap_int.h>

typedef ap_int<16> sample_t;

void fir8(hls::stream<sample_t>& in, hls::stream<sample_t>& out,
          const sample_t coeff[8], int n) {
#pragma HLS INTERFACE axis      port=in
#pragma HLS INTERFACE axis      port=out
#pragma HLS INTERFACE s_axilite port=coeff
#pragma HLS INTERFACE s_axilite port=n
#pragma HLS INTERFACE s_axilite port=return
#pragma HLS ARRAY_PARTITION variable=coeff complete

    static sample_t shift[8];
#pragma HLS ARRAY_PARTITION variable=shift complete

    for (int i = 0; i < n; ++i) {
#pragma HLS PIPELINE II=1
        for (int k = 7; k > 0; --k) shift[k] = shift[k - 1];
        shift[0] = in.read();

        ap_int<40> acc = 0;
        for (int k = 0; k < 8; ++k) acc += shift[k] * coeff[k];
        out.write((sample_t)(acc >> 15));
    }
}
```

With initiation interval II=1, the pipeline accepts one sample per clock cycle at a fixed latency. That cycle-accurate determinism is the reason FPGAs suit high-rate sensor preprocessing and hard-real-time filtering. Achieved II and resource usage depend on the HLS tool version and target device.

### Mixed-Criticality and Functional Safety

Safety standards relevant to robotic and automated systems include:

- **IEC 61508:** generic functional safety (SIL levels).
- **ISO 13849-1 / IEC 62061:** safety of machinery control systems (PL / SIL).
- **ISO 10218-1/-2 and ISO/TS 15066:** industrial robots and collaborative operation.
- **ISO 3691-4:** driverless industrial trucks.
- **ISO 26262:** road-vehicle functional safety (ASIL levels).

Design mechanisms commonly used in heterogeneous platforms:

- **Lockstep cores** running the same code with cycle-level comparison.
- **ECC on memory and caches**, plus built-in self-test (BIST) at boot and runtime.
- **Independent watchdogs** with separate clock sources.
- **Freedom from interference** through MPU/MMU/SMMU partitioning, bandwidth regulation, and time partitioning.
- **Safe-state logic** (e.g., Safe Torque Off) implemented on the safety island or in hardware, independent of the AI/perception stack.
- **Diverse redundancy**: a non-ML monitor cross-checking ML outputs against physical plausibility bounds.

**Key architectural rule:** non-deterministic, complex components (GPUs running neural networks, general-purpose OS) should be *monitored* by simple, certifiable components rather than trusted for safety functions. Certification scope and evidence requirements vary by standard, jurisdiction, and assessor.

### Power and Thermal Management

- **Energy per task:** $E = P_{avg} \cdot t$. Racing to idle on a fast engine can use less energy than running slowly on a low-power one, but the answer depends on static power and idle states.
- **Efficiency metric:** $\eta = \frac{\text{TOPS}}{\text{W}}$ (or frames/J). Vendor peak figures often assume sparse INT8 or ideal utilization, so measure on your actual model.
- **DVFS and power modes:** platforms expose power profiles (e.g., `nvpmodel` on Jetson) that cap cores, clocks, and power.
- **Thermal throttling** can cause silent throughput drops. Sustained-load testing at the maximum ambient temperature is essential.
- **Shared power rails:** engine activity can affect other engines' clocks under a shared power cap.

### Common Pitfalls and Failure Modes

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Hidden host-device copies | High latency, low utilization | Profile transfers, use pinned/zero-copy buffers, keep data on-device between stages |
| DRAM bandwidth contention | Latency spikes when several engines run together | Measure with all engines active, apply QoS/bandwidth regulation, reduce intermediate tensors |
| NPU partition fragmentation | Model "runs on NPU" but is slow | Inspect the partition report, rewrite or replace unsupported ops |
| Quantization accuracy loss | Degraded perception | Quantization-aware training, representative calibration data, per-layer precision |
| Thermal throttling | Frame-rate decay over time | Soak tests, heatsink and airflow design, power-mode selection |
| Priority inversion / lock contention | Missed control deadlines | Priority inheritance, lock-free queues, dedicated cores |
| Clock and timestamp drift across engines | Sensor fusion errors | Hardware timestamping, PTP/gPTP, single time base |
| Driver / SDK version lock-in | Fragile upgrades | Pin versions, containerize user space, keep a hardware-in-the-loop regression suite |
| Middleware serialization overhead | CPU saturation on large messages | Shared-memory transport, type adaptation, composable nodes |
| Non-preemptible accelerator work | Control or safety tasks delayed | Separate the safety path from shared accelerators, bound kernel duration |

### Observability and Validation

- **Tracing:** Nsight Systems, `perf`, ftrace/LTTng, and `ros2_tracing` correlate CPU, GPU, and middleware events on a single timeline.
- **Latency measurement:** end-to-end from sensor timestamp to actuator command, reported as percentiles (p50/p99/p99.99) and worst case.
- **Real-time verification:** `cyclictest`, scheduling latency histograms, and stress tests with all engines saturated.
- **Hardware-in-the-loop (HIL) and software-in-the-loop (SIL)** testing with recorded sensor data and simulated plants.
- **Fault injection:** simulate engine hangs, dropped frames, ECC errors, and thermal events to verify degraded-mode behavior.

### Design Methodology

1. **Characterize workloads:** classify each task as compute-bound or memory-bound, latency-critical or throughput-oriented, hard or soft real-time, and safety-relevant or not.
2. **Set budgets:** define end-to-end latency, power, thermal, cost, size, and certification targets.
3. **Partition:** map tasks to engines using roofline analysis, offload break-even, and criticality separation.
4. **Select silicon and interconnect:** choose an SoC or a discrete topology, checking bandwidth, I/O counts, safety features, and long-term supply.
5. **Design the data path:** minimize copies, define buffer ownership and formats, and choose zero-copy transports.
6. **Prototype and profile early** on the target hardware, because desktop results rarely transfer to embedded engines.
7. **Validate under worst-case conditions:** full engine load, maximum temperature, degraded power, and fault injection.
8. **Plan lifecycle:** driver update strategy, OTA updates, and re-validation cost.

### Comparison Summary

| Criterion | CPU | GPU | NPU/DLA | FPGA | MCU/RT core | ASIC |
| --- | --- | --- | --- | --- | --- | --- |
| Peak throughput | Low-moderate | High | High (supported ops) | Moderate-high (custom) | Low | Highest (fixed) |
| Perf/W on DNNs | Low | Moderate | High | Moderate-high | N/A | Highest |
| Latency determinism | Moderate (RT-tuned) | Lower | Good | Excellent | Excellent | Excellent |
| Flexibility | Highest | High | Low | High (reconfigurable) | Moderate | None |
| Development effort | Low | Moderate | Moderate (toolchain limits) | High | Moderate | Very high |
| Safety certifiability | Moderate | Difficult | Difficult | Good (with process) | Good | Good |

### Emerging Directions

- **Software-defined, centralized compute** consolidating many ECUs into a few high-performance domain or zonal controllers. [Inference] This trend is visible in automotive and may extend to mobile robotics.
- **Foundation models and vision-language-action models at the edge**, which raise memory capacity and bandwidth demands and push toward higher-bandwidth unified memory and stronger NPUs.
- **Neuromorphic and event-based processing** (e.g., event cameras paired with spiking processors) for ultra-low-latency, low-power sensing.
- **In-sensor and near-sensor compute**, which reduces data movement by processing at the camera or LiDAR.
- **Open ISAs (RISC-V) with custom accelerators**, enabling domain-specific extensions for control and safety.
- **DPUs/SmartNICs and TSN silicon** offloading networking and time-sensitive scheduling from application cores.

**Conclusion**

Heterogeneous compute architectures let robots reach perception throughput, control determinism, energy efficiency, and safety integrity that no single processor can offer. The engineering challenge shifts from choosing the fastest chip to designing the *system*: partitioning workloads by their compute character, minimizing data movement across engines, bounding worst-case latency under contention, and isolating safety-critical functions from complex, non-deterministic accelerators. Success depends on early profiling on target hardware, quantitative models (roofline, offload break-even, schedulability analysis), disciplined data-path design, and validation under worst-case load and fault conditions.

**Related Topics**

- Roofline and performance modeling for embedded accelerators
- Cache coherency protocols and CXL for accelerator attachment
- Zero-copy middleware design (ROS 2 type adaptation, iceoryx, DMA-BUF)
- Hypervisors and separation kernels for mixed-criticality systems
- Time-Sensitive Networking (TSN) and PTP time synchronization
- Neural network quantization, compilation, and NPU operator coverage (TensorRT, TVM, MLIR)
- FPGA acceleration flows (Vitis HLS, RTL, partial reconfiguration)
- Real-time Linux (PREEMPT_RT), SCHED_DEADLINE, and WCET analysis
- Functional safety architectures (lockstep, safety islands, diverse redundancy)
- Power and thermal design for embedded AI systems
- Chiplets and UCIe for modular edge compute
- Neuromorphic and event-driven computing for robotics