## Parallel and GPU-Accelerated Computing Basics


### Conceptual Foundations

Parallel computing executes multiple computations simultaneously by decomposing a problem into independent (or partially dependent) units of work distributed across multiple processing elements. This contrasts with sequential computing, where instructions execute one after another on a single processing unit.

Three foundational concepts govern parallel system design:

**Concurrency vs. Parallelism**: Concurrency is a program structuring technique where multiple tasks make progress within overlapping time periods, potentially on a single core via time-slicing. Parallelism is the simultaneous physical execution of multiple tasks on distinct hardware units. Concurrency is a software design property; parallelism is a hardware execution property. A system can be concurrent without being parallel (single-core multitasking).

**Granularity**: The ratio of computation to communication in a parallel task. Fine-grained parallelism splits work into small units with frequent communication (suited to GPUs with thousands of lightweight threads). Coarse-grained parallelism splits work into large, mostly independent units with infrequent communication (suited to multi-core CPUs or distributed clusters).

**Data Parallelism vs. Task Parallelism**: Data parallelism applies the same operation across many data elements simultaneously (e.g., adding two large vectors element-wise). Task parallelism assigns different operations to different processing units that may operate on different data (e.g., one thread parsing input while another renders output).

### Amdahl's Law and Theoretical Speedup

Amdahl's Law quantifies the maximum theoretical speedup obtainable from parallelizing a program, given that some fraction of the program must remain sequential.

$$S(N) = \frac{1}{(1 - P) + \frac{P}{N}}$$

Where $P$ is the proportion of the program that can be parallelized, and $N$ is the number of processing units.

**Key Points**

- As $N \to \infty$, speedup converges to $\frac{1}{1-P}$, bounded strictly by the serial fraction.
- A program that is 95% parallelizable ($P = 0.95$) has a maximum speedup ceiling of 20x, regardless of how many processors are added.
- This law motivates minimizing serial bottlenecks (I/O, synchronization, data transfer) before scaling parallel hardware.

Gustafson's Law offers a complementary view: as problem size scales with available processors, the parallelizable fraction tends to dominate in practice, making sustained speedups more achievable than Amdahl's Law alone suggests for fixed-size problems. [Inference: the relative applicability of Amdahl's vs. Gustafson's framing depends on whether workload size is fixed or scales with hardware, a modeling choice specific to the problem domain]

### CPU Parallelism: Threads, Cores, and SIMD

Modern CPUs exploit parallelism at several levels:

- **Multi-core parallelism**: Independent cores execute separate instruction streams, each with private (or partially shared) cache. Operating systems schedule threads onto cores.
- **Simultaneous Multithreading (SMT/Hyper-Threading)**: A single core executes instructions from two or more threads by interleaving execution units, improving utilization when one thread stalls (e.g., on a cache miss).
- **SIMD (Single Instruction, Multiple Data)**: A single instruction operates on multiple data elements packed into a wide register (e.g., AVX-512 processes 16 single-precision floats per instruction). SIMD is essential for vectorized numerical code and is the CPU-side analog of GPU-style data parallelism, though at far lower thread counts.

CPU parallelism favors workloads with complex control flow, branching, and low arithmetic intensity relative to memory access, since CPU cores are optimized for low-latency execution of diverse instruction sequences.

### GPU Architecture Fundamentals

GPUs are throughput-oriented processors built around thousands of simple cores organized hierarchically, trading single-thread latency for massive parallel throughput.

**Hardware hierarchy (NVIDIA terminology, used as the general model)**:

- **Streaming Multiprocessor (SM)**: A cluster of CUDA cores, register files, shared memory, and schedulers. A GPU contains dozens to over a hundred SMs.
- **CUDA Core**: An individual arithmetic unit executing a single thread's instruction.
- **Warp**: A group of 32 threads that execute in lockstep on an SM, sharing a single instruction stream (SIMT — Single Instruction, Multiple Threads).
- **Thread Block / Cooperative Thread Array (CTA)**: A group of threads (up to 1024, hardware-dependent) that can synchronize and share fast on-chip shared memory, scheduled onto one SM.
- **Grid**: The full collection of thread blocks launched for a single kernel invocation.

**Execution model**: A kernel is a function launched across a grid of thread blocks. Each thread executes the same kernel code but operates on different data, indexed via built-in coordinates (`threadIdx`, `blockIdx`, `blockDim` in CUDA terminology).

```mermaid
graph TD
    Grid["Grid (kernel launch)"] --> Block0["Thread Block 0"]
    Grid --> Block1["Thread Block 1"]
    Grid --> BlockN["Thread Block N"]
    Block0 --> Warp0["Warp 0 (32 threads)"]
    Block0 --> Warp1["Warp 1 (32 threads)"]
    Warp0 --> T0["Thread 0"]
    Warp0 --> T1["Thread 1"]
    Warp0 --> T31["Thread 31"]
```

### Memory Hierarchy on GPUs

GPU performance is frequently memory-bound rather than compute-bound, making the memory hierarchy central to optimization:

| Memory Type | Scope | Latency | Typical Use |
| --- | --- | --- | --- |
| Registers | Per-thread | Fastest | Local variables, loop counters |
| Shared Memory | Per-block | Very low | Inter-thread communication within a block, tiling |
| L1/L2 Cache | Per-SM / device-wide | Low–moderate | Automatic caching of global memory accesses |
| Global Memory (VRAM) | Device-wide | High | Bulk data storage, kernel input/output |
| Host Memory (System RAM) | CPU-side | Highest (requires PCIe/NVLink transfer) | Data must be explicitly copied to device |

**Memory coalescing**: When threads within a warp access contiguous global memory addresses, the hardware combines these into a single wide memory transaction. Non-coalesced (strided or scattered) access patterns can reduce effective bandwidth by an order of magnitude, since each thread's access may trigger a separate memory transaction. [Inference: exact performance degradation is architecture- and access-pattern-dependent and varies across GPU generations]

**Host-device transfer**: Data must be explicitly copied across the PCIe bus (or NVLink on high-end systems) between host (CPU) and device (GPU) memory. This transfer is frequently the dominant bottleneck in poorly optimized GPU pipelines, motivating strategies like batching transfers, overlapping computation with transfer (double buffering), and using pinned (page-locked) host memory to increase transfer bandwidth.

### Programming Models and Frameworks

**CUDA (Compute Unified Device Architecture)**: NVIDIA's proprietary parallel computing platform and API, providing C/C++ extensions for kernel definition, explicit memory management, and stream-based asynchronous execution. It is the dominant framework for NVIDIA-GPU-targeted development and underlies most deep learning and robotics simulation frameworks.

```cuda
__global__ void vectorAdd(const float* A, const float* B, float* C, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        C[i] = A[i] + B[i];
    }
}

// Host-side launch
int threadsPerBlock = 256;
int blocksPerGrid = (n + threadsPerBlock - 1) / threadsPerBlock;
vectorAdd\<\<<blocksPerGrid, threadsPerBlock\>\>>(d_A, d_B, d_C, n);
```

**Key Points**

- The bounds check (`if (i < n)`) is required because the grid size is typically rounded up to a multiple of the block size, producing threads with indices beyond the valid data range.
- Kernel launches are asynchronous with respect to the host by default; explicit synchronization (`cudaDeviceSynchronize()`) or stream management is required before consuming results on the host.

**OpenCL**: An open, vendor-neutral standard for heterogeneous parallel computing across CPUs, GPUs, FPGAs, and other accelerators. It offers portability across hardware vendors at the cost of some performance tuning convenience compared to CUDA on NVIDIA hardware.

**OpenACC / OpenMP (target offload)**: Directive-based (pragma-based) approaches that allow existing C/C++/Fortran code to be offloaded to accelerators with minimal restructuring, trading fine-grained control for developer productivity.

**Higher-level frameworks**: Libraries such as Thrust (CUDA's STL-like abstraction), cuDNN/cuBLAS (optimized deep learning and linear algebra primitives), and framework-level abstractions in PyTorch/TensorFlow abstract raw kernel programming for common numerical workloads, which is directly relevant to physics simulation and neural network inference used in digital twin pipelines.

### Relevance to Simulation and Digital Twins

Digital twin and robotics simulation workloads are frequently dominated by operations naturally suited to GPU-style data parallelism:

- **Physics simulation**: Rigid-body dynamics, particle systems, and soft-body simulation involve applying the same integration and collision-response equations across thousands to millions of independent entities per timestep — a canonical data-parallel workload. Frameworks such as NVIDIA PhysX, Isaac Sim, and Omniverse leverage GPU parallelism for large-scale multi-robot or multi-agent simulation.
- **Sensor simulation**: Ray-traced or rasterized LiDAR and camera simulation for synthetic sensor data generation maps naturally onto GPU rendering pipelines.
- **Neural network inference/training**: Perception and control policies (e.g., reinforcement learning policies trained in simulation) rely on GPU-accelerated tensor operations for both training throughput and, increasingly, real-time inference during hardware-in-the-loop testing.
- **Parallel environment instancing**: Reinforcement learning for robotics frequently runs thousands of simulation environment instances concurrently on a single GPU (e.g., NVIDIA Isaac Gym's approach) to accelerate sample collection, since environment stepping is itself embarrassingly parallel across independent instances.

### Common Pitfalls and Performance Considerations

**Example**

A naive matrix transpose kernel that reads rows contiguously but writes columns non-contiguously can suffer severe performance degradation from uncoalesced writes, despite having correct logic and full thread utilization. The standard optimization tiles the transpose through shared memory: threads cooperatively load a contiguous tile into shared memory, synchronize, then write out with coalesced access patterns from the transposed tile.

- **Thread divergence**: When threads within the same warp take different branches of a conditional, the hardware serializes execution of each branch path, masking inactive threads. Divergent branching within a warp can significantly reduce effective throughput. [Inference: the magnitude of the penalty depends on branch distribution and workload]
- **Occupancy**: The ratio of active warps per SM to the maximum warps the SM supports. Low occupancy (often caused by excessive per-thread register or shared memory usage) can limit the GPU's ability to hide memory latency by switching between warps.
- **Kernel launch overhead**: Launching many small kernels incurs fixed per-launch overhead; batching work into fewer, larger kernel launches (or using CUDA Graphs to capture and replay launch sequences) amortizes this cost.
- **Premature optimization risk**: Profiling tools (NVIDIA Nsight Systems/Compute) should guide optimization; assumptions about bottlenecks without profiling frequently misdirect effort, since memory-bound and compute-bound characterizations vary per kernel.

### Choosing Between CPU and GPU Parallelism

| Factor | Favors CPU | Favors GPU |
| --- | --- | --- |
| Control flow | Complex branching, recursion | Uniform, data-parallel operations |
| Data volume | Small to moderate | Large (thousands+ independent elements) |
| Latency sensitivity | Low-latency single-task response | Throughput-oriented batch processing |
| Memory access pattern | Irregular, pointer-chasing | Regular, coalesced |
| Development iteration | Faster to prototype and debug | Requires memory management and profiling discipline |

**Related Topics**

- CUDA memory management and unified memory
- Compute shaders and GPGPU via graphics APIs (Vulkan, DirectX Compute)
- Distributed and multi-GPU training (data/model parallelism)
- Reinforcement learning environment vectorization for robotics
- Real-time physics engines (PhysX, Bullet, MuJoCo) and their parallel solvers
- Profiling and performance analysis tools for heterogeneous systems