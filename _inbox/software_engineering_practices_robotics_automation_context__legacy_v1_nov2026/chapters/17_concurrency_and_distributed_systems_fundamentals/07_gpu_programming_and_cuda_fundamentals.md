## GPU Programming and CUDA Fundamentals


Robotic and automation software increasingly depends on massively parallel computation: neural-network inference for perception, point-cloud registration, dense stereo depth, occupancy-grid fusion, particle filters with tens of thousands of particles, and sampling-based trajectory optimization that evaluates thousands of rollouts per control cycle. A **graphics processing unit (GPU)** is a throughput-oriented processor built to run thousands of lightweight threads at once, and **CUDA** (Compute Unified Device Architecture) is NVIDIA's programming model and toolchain for writing general-purpose programs that run on those GPUs.

This reference covers the GPU execution model, the CUDA programming model (kernels, thread hierarchy, memory spaces), memory optimization (coalescing, shared memory, bank conflicts), synchronization and atomics, streams and asynchronous execution, core parallel algorithms on GPUs (reduction, scan, tiled matrix multiply), performance analysis (occupancy, the roofline model), libraries and higher-level alternatives, error handling and debugging, embedded and real-time robotics considerations, and testing.

**Key Points**

- A GPU trades single-thread speed for **throughput**. It hides memory latency by keeping thousands of threads resident and switching among them at no cost, instead of relying on large caches and speculation as CPUs do.
- CUDA organizes threads in a **hierarchy**: threads are grouped into blocks, and blocks form a grid. Threads in a block can cooperate through shared memory and barriers. Blocks are independent of each other.
- Most GPU programs are **memory-bound**, so performance depends more on access patterns (coalescing, reuse through shared memory, minimizing host-device transfers) than on arithmetic.
- Threads within a warp (32 threads on current NVIDIA GPUs) execute in lockstep. **Branch divergence** inside a warp serializes the divergent paths.
- Host-device transfers over PCIe are slow relative to on-device memory bandwidth, so data should stay resident on the device across kernels.
- Launching a kernel is asynchronous with respect to the host. Errors are often reported later, so check them deliberately.
- Specific numbers (warp size, shared memory capacity, registers per thread, bandwidth, supported features) vary by GPU architecture and CUDA version. Query the device and consult the CUDA documentation for your target hardware.

---

### Foundations

#### CPU vs. GPU Design

| Aspect | CPU | GPU |
| --- | --- | --- |
| Design goal | Low latency for a few threads | High throughput for many threads |
| Cores | Few, complex | Many, simple, grouped into multiprocessors |
| Latency hiding | Large caches, branch prediction, out-of-order execution | Massive multithreading with fast context switching |
| Thread count | Tens | Tens of thousands to millions in flight |
| Control flow | Handles irregular branching well | Best with uniform control flow across a warp |
| Memory | Large, cached, relatively low bandwidth | Smaller, very high bandwidth, explicit hierarchy |
| Best for | Serial logic, irregular work, OS tasks | Data-parallel numeric work on large inputs |

#### Terminology

| Term | Meaning |
| --- | --- |
| Host | The CPU and its memory |
| Device | The GPU and its memory |
| Kernel | A function executed on the device by many threads in parallel |
| Thread | One instance of a kernel execution |
| Warp | A group of 32 threads scheduled together on NVIDIA hardware |
| Block (thread block) | A group of threads that can synchronize and share on-chip memory |
| Grid | The collection of all blocks launched by one kernel call |
| Streaming multiprocessor (SM) | The hardware unit that executes blocks, containing cores, registers, shared memory, and schedulers |
| SIMT | Single Instruction, Multiple Threads, the GPU execution model |
| Occupancy | The ratio of resident warps on an SM to the maximum supported |
| Coalescing | Combining the memory accesses of a warp into few wide transactions |
| Global memory | Large off-chip device memory visible to all threads |
| Shared memory | Fast on-chip memory shared by the threads of one block |

#### SIMT Execution

A warp executes one instruction at a time for all of its threads. When threads of a warp take different branches, the hardware executes each path in turn with inactive threads masked off, so the warp's time is the sum of the paths.

$$T_{\text{warp}} \approx \sum_{\text{paths taken}} T_{\text{path}}$$

Independent thread scheduling, introduced in the Volta architecture, lets threads within a warp have separate program counters and interleave, but divergent paths still do not execute at full parallel efficiency, and warp-level code must use explicit synchronization (`__syncwarp()`) instead of assuming implicit lockstep.

#### Hardware Organization

```mermaid
flowchart TD
    GPU[GPU Device] --> SM1[SM 0]
    GPU --> SM2[SM 1]
    GPU --> SMN[SM N-1]
    SM1 --> W1[Warp schedulers]
    SM1 --> RF[Register file]
    SM1 --> SH[Shared memory / L1 cache]
    SM1 --> CORES[CUDA cores, tensor cores, special function units]
    GPU --> L2[L2 cache]
    L2 --> GM[Global memory - DRAM]
    HOST[Host CPU and system memory] -->|PCIe or NVLink| GM
```

Blocks are assigned to SMs by the hardware. Each SM runs several resident blocks concurrently, limited by registers, shared memory, and thread-count budgets.

---

### The CUDA Programming Model

#### Thread Hierarchy

Kernel launches specify a grid of blocks and a block of threads, each up to three dimensions. Each thread computes its position from built-in variables:

| Variable | Meaning |
| --- | --- |
| `threadIdx` | Thread index within its block |
| `blockIdx` | Block index within the grid |
| `blockDim` | Number of threads per block in each dimension |
| `gridDim` | Number of blocks in the grid in each dimension |

For a one-dimensional launch, the global thread index is:

$$i = \text{blockIdx.x} \times \text{blockDim.x} + \text{threadIdx.x}$$

```mermaid
flowchart TD
    G[Grid] --> B0[Block 0]
    G --> B1[Block 1]
    G --> B2[Block 2]
    B1 --> T0[Thread 0]
    B1 --> T1[Thread 1]
    B1 --> T2[Thread 2]
    B1 --> T3[Thread ... 255]
    B1 -. cooperate via shared memory and __syncthreads .-> B1
    B0 -. independent of .- B2
```

Blocks must be able to run in any order and in parallel, because the hardware scheduler decides when each block runs. Design kernels so that blocks never wait on each other.

#### Function Qualifiers

| Qualifier | Runs on | Callable from |
| --- | --- | --- |
| `__global__` | Device | Host (and device with dynamic parallelism) |
| `__device__` | Device | Device |
| `__host__` | Host | Host |
| `__host__ __device__` | Both | Both (compiled for each) |

#### First Kernel: Vector Addition

**Example**

```cuda
#include <cstdio>
#include <cuda_runtime.h>

#define CUDA_CHECK(call)                                                        \
    do {                                                                        \
        cudaError_t err = (call);                                               \
        if (err != cudaSuccess) {                                               \
            std::fprintf(stderr, "CUDA error %s at %s:%d\n",                    \
                         cudaGetErrorString(err), __FILE__, __LINE__);          \
            std::exit(EXIT_FAILURE);                                            \
        }                                                                       \
    } while (0)

__global__ void vecAdd(const float* a, const float* b, float* c, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {                       // guard: the last block may have surplus threads
        c[i] = a[i] + b[i];
    }
}

int main() {
    const int n = 1 \<\< 20;
    const size_t bytes = n * sizeof(float);

    float *h_a = (float*)std::malloc(bytes);
    float *h_b = (float*)std::malloc(bytes);
    float *h_c = (float*)std::malloc(bytes);
    for (int i = 0; i < n; ++i) { h_a[i] = 1.0f; h_b[i] = 2.0f; }

    float *d_a, *d_b, *d_c;
    CUDA_CHECK(cudaMalloc(&d_a, bytes));
    CUDA_CHECK(cudaMalloc(&d_b, bytes));
    CUDA_CHECK(cudaMalloc(&d_c, bytes));

    CUDA_CHECK(cudaMemcpy(d_a, h_a, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_b, h_b, bytes, cudaMemcpyHostToDevice));

    const int threads = 256;
    const int blocks  = (n + threads - 1) / threads;       // ceiling division
    vecAdd<<<blocks, threads\>\>>(d_a, d_b, d_c, n);
    CUDA_CHECK(cudaGetLastError());                         // catches launch-configuration errors
    CUDA_CHECK(cudaDeviceSynchronize());                    // catches errors during execution

    CUDA_CHECK(cudaMemcpy(h_c, d_c, bytes, cudaMemcpyDeviceToHost));
    std::printf("c[0] = %f, c[n-1] = %f\n", h_c[0], h_c[n - 1]);

    cudaFree(d_a); cudaFree(d_b); cudaFree(d_c);
    std::free(h_a); std::free(h_b); std::free(h_c);
}
```

**Output**



```
c[0] = 3.000000, c[n-1] = 3.000000
```

Compile with `nvcc vec_add.cu -o vec_add`. The kernel launch is asynchronous, so `cudaGetLastError()` checks that the launch itself was valid, and `cudaDeviceSynchronize()` waits for completion and surfaces execution errors.

#### Grid-Stride Loops

A grid-stride loop decouples the launch configuration from the data size. Each thread processes multiple elements, which makes kernels correct for any `n` and any grid size.

```cuda
__global__ void scale(float* x, float k, int n) {
    int stride = blockDim.x * gridDim.x;
    for (int i = blockIdx.x * blockDim.x + threadIdx.x; i < n; i += stride) {
        x[i] *= k;
    }
}
```

This pattern also keeps memory accesses coalesced, because adjacent threads still touch adjacent elements on each iteration.

#### Two-Dimensional Launches

Image and grid data map naturally onto 2D blocks.

```cuda
__global__ void threshold(const unsigned char* in, unsigned char* out,
                          int width, int height, unsigned char t) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;   // column
    int y = blockIdx.y * blockDim.y + threadIdx.y;   // row
    if (x < width && y < height) {
        int idx = y * width + x;                     // row-major: adjacent x are adjacent in memory
        out[idx] = in[idx] > t ? 255 : 0;
    }
}

// Launch
dim3 block(16, 16);                                   // 256 threads per block
dim3 grid((width + block.x - 1) / block.x,
          (height + block.y - 1) / block.y);
threshold\<\<<grid, block\>\>>(d_in, d_out, width, height, 128);
```

Mapping `threadIdx.x` to the fastest-varying memory dimension (the column in row-major storage) is what gives coalesced access.

#### Choosing Block Size

- Use a multiple of the warp size (32). A block of 100 threads wastes the unused lanes of its last warp.
- Common starting points are 128 or 256 threads per block. The best value depends on register and shared-memory usage.
- The maximum is 1024 threads per block on current architectures.
- Use `cudaOccupancyMaxPotentialBlockSize` to get a suggested configuration, then confirm by measurement.

---

### Memory Hierarchy

#### Memory Spaces

| Memory | Location | Scope | Lifetime | Relative speed | Notes |
| --- | --- | --- | --- | --- | --- |
| Registers | On-chip | Thread | Thread | Fastest | Spill to local memory when exhausted |
| Local memory | Off-chip (cached) | Thread | Thread | Slow | Register spills and large per-thread arrays |
| Shared memory | On-chip | Block | Block | Very fast | Programmer-managed, banked |
| Global memory | Off-chip DRAM | All threads and host | Application | Slow (high bandwidth, high latency) | Accessed through L2 (and L1) caches |
| Constant memory | Off-chip (cached) | All threads, read-only | Application | Fast when all threads read the same address | Limited size (64 KB) |
| Texture / read-only cache | Off-chip (cached) | All threads, read-only | Application | Good for spatial locality | Also provides hardware interpolation |
| Unified (managed) memory | Migrates between host and device | Host and device | Application | Varies | Simplifies code, may cost performance without tuning |

#### Host-Device Transfers

Transfers over PCIe are far slower than device memory bandwidth. Guidelines:

- Minimize the number of transfers, and batch small ones into larger ones.
- Keep data on the device across successive kernels.
- Use **pinned (page-locked) host memory** (`cudaMallocHost`) for faster transfers and to enable asynchronous copies that overlap with computation.
- Overlap transfer and compute using streams (covered below).

**Example (pinned memory)**

```cuda
float* h_pinned;
CUDA_CHECK(cudaMallocHost(&h_pinned, bytes));        // page-locked allocation
// ... fill h_pinned ...
CUDA_CHECK(cudaMemcpyAsync(d_buf, h_pinned, bytes, cudaMemcpyHostToDevice, stream));
// ...
CUDA_CHECK(cudaFreeHost(h_pinned));
```

Excessive pinned memory can degrade overall system performance because it cannot be paged out.

**Example (unified memory)**

```cuda
float* data;
CUDA_CHECK(cudaMallocManaged(&data, bytes));         // accessible from host and device
for (int i = 0; i < n; ++i) data[i] = 1.0f;          // host writes
scale\<\<<blocks, threads\>\>>(data, 2.0f, n);           // device reads and writes
CUDA_CHECK(cudaDeviceSynchronize());                 // required before the host touches data again
std::printf("%f\n", data[0]);
CUDA_CHECK(cudaFree(data));
```

Unified memory greatly simplifies programming. Page migration behavior, prefetch hints (`cudaMemPrefetchAsync`), and performance vary by GPU generation and operating system, so profile before relying on it in latency-sensitive code.

#### Global Memory Coalescing

When the threads of a warp access consecutive, aligned addresses, the hardware combines them into a small number of memory transactions. Scattered or strided access requires more transactions and wastes bandwidth.

| Access pattern | Example | Result |
| --- | --- | --- |
| Coalesced | `a[threadIdx.x]` | Few transactions, near-peak bandwidth |
| Strided | `a[threadIdx.x * 32]` | Many transactions, most of each fetched line unused |
| Random (gather) | `a[idx[threadIdx.x]]` | Potentially one transaction per thread |

**Array of structures vs. structure of arrays**

```cuda
// Array of Structures (AoS): thread i reads p[i].x, stride = sizeof(Point), poor coalescing
struct Point { float x, y, z, intensity; };
__global__ void readAoS(const Point* p, float* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) out[i] = p[i].x;
}

// Structure of Arrays (SoA): thread i reads x[i], adjacent threads read adjacent floats
__global__ void readSoA(const float* x, float* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) out[i] = x[i];
}
```

For point clouds, SoA layouts generally coalesce better. The difference is hardware-dependent, so measure. Sometimes a vectorized load (for example `float4`) over an AoS layout performs well when all four fields are used.

#### Shared Memory and Tiling

Shared memory is on-chip, programmer-managed scratchpad storage. A block loads a tile of data from global memory once, then threads reuse it many times from shared memory. This is the main technique for converting memory-bound kernels into compute-bound ones.

**Example (tiled matrix multiplication)**

For $C = A B$ with $A$ of size $M \times K$ and $B$ of size $K \times N$:

$$C_{ij} = \sum_{k=0}^{K-1} A_{ik} B_{kj}$$

A naive kernel reads each element of $A$ and $B$ from global memory once per output element that uses it. Tiling reduces global memory traffic by a factor equal to the tile width $T$.

```cuda
#define TILE 16

__global__ void matmulTiled(const float* A, const float* B, float* C,
                            int M, int N, int K) {
    __shared__ float As[TILE][TILE];
    __shared__ float Bs[TILE][TILE];

    int row = blockIdx.y * TILE + threadIdx.y;
    int col = blockIdx.x * TILE + threadIdx.x;
    float acc = 0.0f;

    for (int t = 0; t < (K + TILE - 1) / TILE; ++t) {
        int aCol = t * TILE + threadIdx.x;
        int bRow = t * TILE + threadIdx.y;
        As[threadIdx.y][threadIdx.x] = (row < M && aCol < K) ? A[row * K + aCol] : 0.0f;
        Bs[threadIdx.y][threadIdx.x] = (bRow < K && col < N) ? B[bRow * N + col] : 0.0f;
        __syncthreads();                        // tile fully loaded before anyone reads it

        for (int k = 0; k < TILE; ++k)
            acc += As[threadIdx.y][k] * Bs[k][threadIdx.x];
        __syncthreads();                        // everyone done reading before the tile is overwritten
    }
    if (row < M && col < N) C[row * N + col] = acc;
}

// Launch
dim3 block(TILE, TILE);
dim3 grid((N + TILE - 1) / TILE, (M + TILE - 1) / TILE);
matmulTiled\<\<<grid, block\>\>>(dA, dB, dC, M, N, K);
```

Both `__syncthreads()` calls are needed. The first prevents reading a partially loaded tile. The second prevents the next iteration from overwriting the tile while slower threads are still reading it. Production code should use cuBLAS, which is heavily tuned for each architecture and uses tensor cores where applicable.

#### Bank Conflicts

Shared memory is divided into 32 banks (on current architectures). Consecutive 32-bit words map to consecutive banks. If several threads of a warp access different addresses in the same bank, the accesses serialize. A multiway conflict of degree $d$ takes roughly $d$ times as long.

| Pattern | Conflict? |
| --- | --- |
| `s[threadIdx.x]` | No: each thread hits a different bank |
| `s[threadIdx.x * 2]` | Yes, 2-way |
| `s[threadIdx.x * 32]` | Yes, 32-way (all in the same bank) |
| All threads read the same address | No: broadcast |

A common fix is padding: declaring a tile as `__shared__ float tile[32][33]` makes column accesses fall into different banks. This is typically used in matrix transpose kernels.

```cuda
__global__ void transpose(const float* in, float* out, int n) {
    __shared__ float tile[32][33];               // +1 column avoids bank conflicts on column reads
    int x = blockIdx.x * 32 + threadIdx.x;
    int y = blockIdx.y * 32 + threadIdx.y;
    if (x < n && y < n) tile[threadIdx.y][threadIdx.x] = in[y * n + x];
    __syncthreads();
    x = blockIdx.y * 32 + threadIdx.x;           // swap block coordinates
    y = blockIdx.x * 32 + threadIdx.y;
    if (x < n && y < n) out[y * n + x] = tile[threadIdx.x][threadIdx.y];
}
// Launch with dim3 block(32, 32) and grid(ceil(n/32), ceil(n/32))
```

Both the global read and the global write are coalesced, and the padded tile avoids shared-memory bank conflicts.

---

### Synchronization and Atomics

#### Block-Level Synchronization

`__syncthreads()` is a barrier for all threads in a block. Every thread of the block must reach the same barrier call. Placing it inside a conditional that some threads skip is undefined behavior and can hang the kernel.

```cuda
// Wrong: threads with threadIdx.x >= 16 never reach the barrier
if (threadIdx.x < 16) {
    __syncthreads();       // undefined behavior if the condition is not uniform across the block
}
```

There is no barrier across blocks within a single kernel launch. Global synchronization is achieved by launching separate kernels (kernel boundaries on the same stream are ordering points), or with cooperative groups' grid-wide sync on supported devices with cooperative launch.

#### Warp-Level Primitives

Threads within a warp can exchange values through registers without shared memory:

```cuda
__inline__ __device__ float warpReduceSum(float v) {
    for (int offset = 16; offset > 0; offset >>= 1)
        v += __shfl_down_sync(0xffffffff, v, offset);   // mask names participating lanes
    return v;                                            // lane 0 holds the warp total
}
```

The mask argument names the threads that participate, and all named threads must execute the call.

#### Atomic Operations

Atomics such as `atomicAdd`, `atomicMax`, `atomicCAS`, and `atomicExch` perform indivisible read-modify-write operations on global or shared memory. They are correct but serialize conflicting accesses.

```cuda
__global__ void histogram(const unsigned char* data, unsigned int* bins, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) atomicAdd(&bins[data[i]], 1u);            // heavy contention on popular bins
}
```

**Privatization** reduces contention: each block accumulates into a shared-memory histogram, then merges it into global memory once.

```cuda
__global__ void histogramPrivate(const unsigned char* data, unsigned int* bins, int n) {
    __shared__ unsigned int local[256];
    for (int b = threadIdx.x; b < 256; b += blockDim.x) local[b] = 0;
    __syncthreads();

    int stride = blockDim.x * gridDim.x;
    for (int i = blockIdx.x * blockDim.x + threadIdx.x; i < n; i += stride)
        atomicAdd(&local[data[i]], 1u);                   // contention limited to one block
    __syncthreads();

    for (int b = threadIdx.x; b < 256; b += blockDim.x)
        atomicAdd(&bins[b], local[b]);                    // one global atomic per bin per block
}
```

Floating-point atomic additions are not associative, so the order in which threads add can change rounding and produce run-to-run differences in the result. If reproducibility matters, use a fixed-order reduction.

#### Memory Fences and Visibility

`__threadfence()` orders a thread's writes so that other threads observe them in the expected order, and `volatile` or atomic accesses are needed when threads poll a value written by another thread. Inter-block communication inside one kernel is an advanced topic with deadlock risks, because blocks that are not resident cannot make progress while resident blocks wait for them.

---

### Core GPU Algorithms

#### Parallel Reduction

A reduction combines $n$ values with an associative operator. The standard GPU approach is a tree: each block reduces its portion in shared memory (or warp shuffles), then the per-block results are combined by a second kernel launch or atomics.

**Example (block reduction with warp shuffles)**

```cuda
__inline__ __device__ float warpReduceSum(float v) {
    for (int offset = 16; offset > 0; offset >>= 1)
        v += __shfl_down_sync(0xffffffff, v, offset);
    return v;
}

__global__ void reduceSum(const float* in, float* blockSums, int n) {
    __shared__ float warpTotals[32];                      // one slot per warp (up to 32 warps = 1024 threads)
    float v = 0.0f;
    int stride = blockDim.x * gridDim.x;
    for (int i = blockIdx.x * blockDim.x + threadIdx.x; i < n; i += stride)
        v += in[i];                                        // grid-stride accumulation

    v = warpReduceSum(v);
    int lane = threadIdx.x % 32, warp = threadIdx.x / 32;
    if (lane == 0) warpTotals[warp] = v;
    __syncthreads();

    int numWarps = (blockDim.x + 31) / 32;
    v = (threadIdx.x < numWarps) ? warpTotals[lane] : 0.0f;
    if (warp == 0) v = warpReduceSum(v);
    if (threadIdx.x == 0) blockSums[blockIdx.x] = v;       // one partial result per block
}
```

The block partial sums are then reduced by another launch with a single block, or copied to the host. With a fixed block count and fixed launch configuration, the summation order is deterministic, which gives reproducible floating-point results across runs on the same hardware and software.

For production code prefer library routines such as `cub::DeviceReduce::Sum` or Thrust's `thrust::reduce`.

#### Parallel Scan (Prefix Sum)

The inclusive scan of $x$ with operator $\oplus$ is:

$$y_i = x_0 \oplus x_1 \oplus \cdots \oplus x_i$$

GPU scans are built from per-block scans plus a pass that adds each block's offset. A work-efficient algorithm has $O(n)$ work and $O(\log n)$ span. Scans underlie stream compaction (for example, removing invalid lidar returns), radix sort, and dynamic allocation of output positions. Use `cub::DeviceScan` or `thrust::inclusive_scan` instead of writing one from scratch.

#### Stencil and Convolution

Each output depends on a neighborhood of inputs. Load the tile plus a **halo** (border) into shared memory so the neighbor reads are served on-chip. For small fixed filters, constant memory can hold the filter weights, since all threads read the same address.

```cuda
__constant__ float kernel3x3[9];

__global__ void conv3x3(const float* in, float* out, int W, int H) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;
    if (x <= 0 || y <= 0 || x >= W - 1 || y >= H - 1) return;   // skip borders for brevity
    float acc = 0.0f;
    for (int dy = -1; dy <= 1; ++dy)
        for (int dx = -1; dx <= 1; ++dx)
            acc += kernel3x3[(dy + 1) * 3 + (dx + 1)] * in[(y + dy) * W + (x + dx)];
    out[y * W + x] = acc;
}
// Host: cudaMemcpyToSymbol(kernel3x3, h_kernel, 9 * sizeof(float));
```

This simple version relies on the caches to serve neighboring reads. A shared-memory tiled version with a halo reduces global traffic further for larger filters.

#### Sorting, Compaction, and Histograms

Thrust and CUB provide tuned sort (`thrust::sort`, `cub::DeviceRadixSort`), compaction (`thrust::copy_if`, `cub::DeviceSelect`), and histogram (`cub::DeviceHistogram`) routines. Hand-written versions rarely beat them and are easy to get wrong.

---

### Streams and Asynchronous Execution

A **stream** is an ordered queue of operations (copies and kernels) on the device. Operations in the same stream execute in order. Operations in different streams may execute concurrently and overlap, subject to hardware resources. The default stream has special synchronization semantics that may serialize work with other streams, depending on compile flags (for example, the per-thread default stream option), so create explicit streams for concurrency.

```mermaid
sequenceDiagram
    participant H as Host
    participant S1 as Stream 1
    participant S2 as Stream 2
    H->>S1: Async copy chunk A to device
    H->>S2: Async copy chunk B to device
    S1->>S1: Kernel on chunk A
    S2->>S2: Kernel on chunk B
    S1->>H: Async copy result A to host
    S2->>H: Async copy result B to host
    Note over S1,S2: Copy of B overlaps with the kernel of A
```

**Example (chunked pipeline overlapping transfer and compute)**

```cuda
const int nStreams = 4;
cudaStream_t streams[nStreams];
for (int s = 0; s < nStreams; ++s) CUDA_CHECK(cudaStreamCreate(&streams[s]));

int chunk = n / nStreams;                                  // assume n divisible for brevity
size_t chunkBytes = chunk * sizeof(float);

for (int s = 0; s < nStreams; ++s) {
    int off = s * chunk;
    CUDA_CHECK(cudaMemcpyAsync(d_x + off, h_pinned_x + off, chunkBytes,
                               cudaMemcpyHostToDevice, streams[s]));
    scale\<\<<(chunk + 255) / 256, 256, 0, streams[s]\>\>>(d_x + off, 2.0f, chunk);
    CUDA_CHECK(cudaMemcpyAsync(h_pinned_out + off, d_x + off, chunkBytes,
                               cudaMemcpyDeviceToHost, streams[s]));
}
for (int s = 0; s < nStreams; ++s) {
    CUDA_CHECK(cudaStreamSynchronize(streams[s]));
    CUDA_CHECK(cudaStreamDestroy(streams[s]));
}
```

Asynchronous copies overlap with kernels only when the host memory is pinned. Whether copy engines and kernels actually overlap depends on the GPU (number of copy engines) and on resource usage.

#### Events and Timing

```cuda
cudaEvent_t start, stop;
cudaEventCreate(&start);
cudaEventCreate(&stop);

cudaEventRecord(start, stream);
scale\<\<<blocks, threads, 0, stream\>\>>(d_x, 2.0f, n);
cudaEventRecord(stop, stream);
cudaEventSynchronize(stop);

float ms = 0.0f;
cudaEventElapsedTime(&ms, start, stop);                    // GPU-side elapsed time in milliseconds
std::printf("kernel time: %.3f ms\n", ms);
```

Timing kernels with a host clock without synchronizing measures only the launch, not the execution. Run a warm-up launch first, because the first call includes context and module initialization overhead.

#### CUDA Graphs

For workloads that repeat the same sequence of many small kernels (common in inference loops and control cycles), **CUDA Graphs** capture the sequence once and replay it with much lower launch overhead. Stream capture is the usual way to build a graph from existing code. The exact API surface evolves between CUDA releases, so consult the documentation for your version.

---

### Performance Analysis

#### Occupancy

Occupancy is the number of active warps per SM divided by the maximum supported. It is limited by the most constrained of: registers per thread, shared memory per block, threads per block, and blocks per SM. Higher occupancy helps hide memory latency, but maximum occupancy is not always optimal, because a kernel using more registers per thread for instruction-level parallelism can be faster at lower occupancy.

```cuda
int minGrid, blockSize;
cudaOccupancyMaxPotentialBlockSize(&minGrid, &blockSize, scale, 0, 0);
std::printf("suggested block size: %d\n", blockSize);
```

Use `--ptxas-options=-v` with `nvcc` to print per-kernel register and shared-memory usage, and `__launch_bounds__` or `-maxrregcount` to influence register allocation.

#### The Roofline Model

The attainable performance of a kernel is limited by either peak compute or memory bandwidth, depending on its **arithmetic intensity** (floating-point operations per byte moved):

$$I = \frac{\text{FLOPs}}{\text{bytes transferred}}$$



$$P_{\text{attainable}} = \min\left(P_{\text{peak}},\ I \times B_{\text{peak}}\right)$$

where $P_{\text{peak}}$ is peak compute throughput and $B_{\text{peak}}$ is peak memory bandwidth.

**Example (worked calculation)**

Vector addition `c[i] = a[i] + b[i]` with 4-byte floats performs 1 FLOP per element and moves 12 bytes (two reads, one write), so $I = 1/12 \approx 0.083$ FLOP/byte. For an illustrative GPU with $B_{\text{peak}} = 500$ GB/s, the bound is:

$$P_{\text{attainable}} \approx 0.083 \times 500 \times 10^9 \approx 42 \text{ GFLOP/s}$$

This is a tiny fraction of the multi-TFLOP peak of modern GPUs. Vector addition is memory-bound regardless of how it is coded, so the useful optimization goal is to reach peak *bandwidth*, not peak FLOPs. The bandwidth figure is illustrative, so use your device's specification or measured value.

For tiled matrix multiplication with tile width $T$, each element loaded from global memory is reused about $T$ times, so arithmetic intensity grows roughly in proportion to $T$, which is why tiling moves the kernel toward the compute-bound region.

#### Effective Bandwidth

$$B_{\text{eff}} = \frac{\text{bytes read} + \text{bytes written}}{t}$$

Compare $B_{\text{eff}}$ to the device's theoretical bandwidth to judge how much headroom remains for a memory-bound kernel.

#### Speedup Sanity Check

A GPU kernel that is fast does not guarantee a fast application. If the end-to-end time includes transfers and serial host work, Amdahl's law applies:

$$S = \frac{1}{(1 - p) + \frac{p}{s}}$$

where $p$ is the fraction of time in the accelerated kernel and $s$ is that kernel's speedup. A 50x kernel speedup on 60 percent of the runtime gives $S = 1/(0.4 + 0.012) \approx 2.4$ overall.

#### Profiling Tools

| Tool | Purpose |
| --- | --- |
| Nsight Systems | System-wide timeline: CPU threads, API calls, kernels, transfers, stream overlap |
| Nsight Compute | Per-kernel metrics: memory throughput, occupancy, stall reasons, roofline |
| `nvidia-smi` | Device utilization, memory use, clocks, temperature |
| `compute-sanitizer` | Memory errors, race conditions, synchronization errors |
| `cuda-gdb` | Interactive debugging of device code |
| `nvprof` | Legacy profiler, replaced by Nsight tools on recent architectures |

A sound workflow is: start with Nsight Systems to find whether the time goes to kernels, transfers, or host gaps, then use Nsight Compute on the dominant kernel.

#### Common Optimization Checklist

1. Minimize host-device transfers and keep data resident on the device.
2. Coalesce global memory accesses, preferably with SoA layouts.
3. Reuse data through shared memory and registers.
4. Avoid warp divergence by making branch conditions uniform within a warp where possible.
5. Fuse small kernels to avoid redundant memory round trips and launch overhead.
6. Use sufficiently large grids to occupy the device, and small launches with CUDA Graphs or streams.
7. Use lower precision (FP16, BF16, TF32, INT8) where accuracy allows, together with tensor cores through libraries.
8. Prefer library routines (cuBLAS, cuDNN, CUB, Thrust, cuFFT) over hand-written equivalents.

---

### Libraries and Higher-Level Approaches

| Library / tool | Purpose |
| --- | --- |
| cuBLAS | Dense linear algebra (matrix multiply, BLAS routines) |
| cuSOLVER / cuSPARSE | Dense and sparse solvers, sparse matrix operations |
| cuFFT | Fast Fourier transforms |
| cuDNN | Deep-learning primitives (convolution, normalization, attention) |
| TensorRT | Optimized neural-network inference engine |
| Thrust / CUB | Parallel algorithms (reduce, scan, sort, select) for device code |
| cuRAND | Random number generation on the device |
| NPP / OpenCV CUDA modules | Image and signal processing primitives |
| CuPy | NumPy-compatible GPU arrays in Python |
| Numba CUDA | Write kernels in Python |
| PyTorch / JAX | Tensor frameworks with GPU backends and autodiff |
| OpenACC / OpenMP offload | Directive-based offloading |
| SYCL / HIP / OpenCL / Vulkan compute | Alternatives for non-NVIDIA or portable code |
| NVIDIA Isaac ROS, Nav2-related GPU packages | GPU-accelerated robotics pipelines (availability and supported hardware vary) |

**Example (Thrust)**

```cuda
#include <thrust/device_vector.h>
#include <thrust/reduce.h>
#include <thrust/sort.h>
#include <thrust/transform.h>
#include <thrust/functional.h>

int main() {
    thrust::device_vector<float> d(1'000'000, 1.5f);
    float sum = thrust::reduce(d.begin(), d.end(), 0.0f, thrust::plus<float>());
    thrust::sort(d.begin(), d.end());                        // device-side sort
    thrust::transform(d.begin(), d.end(), d.begin(),
                      [] __device__ (float x) { return x * 2.0f; });   // needs --extended-lambda
}
```

Device lambdas in Thrust require the `--extended-lambda` flag with `nvcc`. The C++ standard library parallel algorithms can also target GPUs through `nvc++ -stdpar=gpu` on supported toolchains.

**Example (CuPy and Numba in Python)**

```python
import cupy as cp
from numba import cuda

# CuPy: NumPy-like API on the GPU
a = cp.random.rand(1_000_000, dtype=cp.float32)
b = cp.random.rand(1_000_000, dtype=cp.float32)
c = a + b                                   # runs as a GPU kernel
print(float(c.sum()))                       # reduce on the device, scalar copied to the host

# Numba: custom kernel in Python
@cuda.jit
def saxpy(a_scalar, x, y, out):
    i = cuda.grid(1)
    if i < x.size:
        out[i] = a_scalar * x[i] + y[i]

x = cp.ones(1_000_000, dtype=cp.float32)
y = cp.ones(1_000_000, dtype=cp.float32)
out = cp.empty_like(x)
threads = 256
blocks = (x.size + threads - 1) // threads
saxpy[blocks, threads](2.0, x, y, out)
cuda.synchronize()
```

---

### Error Handling and Debugging

#### Error Model

- Runtime API functions return a `cudaError_t`. Always check it.
- Kernel launches return no value. Use `cudaGetLastError()` right after the launch for configuration errors (for example, too many threads per block), and synchronize (`cudaDeviceSynchronize()` or a stream/event sync) to surface errors that occur during execution.
- Errors are **sticky** in some cases: a fatal error such as an illegal memory access can leave the context unusable, and subsequent calls fail. Do not assume that an error in a later call was caused by that call.
- Asynchronous errors may be reported by an unrelated later API call, so debug with `CUDA_LAUNCH_BLOCKING=1` to make launches synchronous and attribute errors to the right kernel.

#### Common Bugs

| Bug | Symptom | Fix |
| --- | --- | --- |
| Missing bounds check (`if (i < n)`) | Illegal memory access, corrupted output | Guard every access, use grid-stride loops |
| Race on global or shared memory | Nondeterministic results | Atomics, barriers, privatization |
| `__syncthreads()` in divergent code | Hang or undefined behavior | Keep barriers in uniform control flow |
| Missing `__syncthreads()` between shared-memory write and read | Stale or partially written data | Add a barrier |
| Reading results before synchronizing | Zeros or old data on the host | Synchronize before copying or reading managed memory |
| Uninitialized device memory | Random values | `cudaMemset` or explicit initialization |
| Host pointer used in a kernel (or vice versa) | Crash or illegal access | Track pointer spaces, use naming conventions (`h_`, `d_`) |
| Excess registers, local memory spills | Unexpectedly slow kernel | Reduce live variables, `__launch_bounds__`, check `-Xptxas -v` |
| Integer overflow in index computation | Wrong indexing for large arrays | Use `size_t` or `long long` for large sizes |
| Launch too large for resources | `invalid configuration argument` | Reduce block size or shared memory |

#### Debugging Tools in Practice

```bash
nvcc -g -G -lineinfo -o app app.cu        # -G: device debug info (disables optimizations), -lineinfo: source lines in profiles
compute-sanitizer --tool memcheck ./app   # out-of-bounds and misaligned accesses
compute-sanitizer --tool racecheck ./app  # shared-memory data races
compute-sanitizer --tool synccheck ./app  # invalid synchronization
CUDA_LAUNCH_BLOCKING=1 ./app              # serialize launches to localize errors
```

Debug builds with `-G` can run much slower than optimized builds and may change behavior, so use `-lineinfo` for profiling optimized code.

---

### Robotics Applications

| Application | GPU pattern | Notes |
| --- | --- | --- |
| Neural-network perception (detection, segmentation) | cuDNN / TensorRT inference | Batch size 1 is common, so latency and launch overhead matter more than peak throughput |
| Stereo matching and depth estimation | Map and stencil over pixels | Cost volumes are memory-bound |
| Point-cloud processing (voxel filter, normals, registration) | Map, reduce, scan, sort | Sort points by voxel key, then reduce runs. Nearest-neighbor search uses GPU k-d trees or spatial hashing |
| Occupancy grid and signed-distance-field fusion | Stencil, scatter with atomics | Per-voxel updates from depth frames parallelize well |
| Particle filter | Map (propagate and weight), reduce (normalize), scan (resample) | Resampling needs a prefix sum and binary search |
| Sampling-based MPC (MPPI) | Map over thousands of rollouts, reduce to weighted control | One thread or block per rollout |
| Batch collision checking and motion planning | Map | Independent checks per configuration. Libraries such as cuRobo implement GPU-accelerated planning (verify the current version and hardware support) |
| Physics simulation and synthetic data | Massively parallel environments | GPU simulators run thousands of robot instances for reinforcement learning |
| SLAM back end | Sparse linear algebra | Bundle adjustment and pose-graph solvers |

**Example (parallel rollout cost evaluation, MPPI-style)**

Each thread simulates one rollout of a simple 2D point-mass model and returns its cost.

```cuda
#include <curand_kernel.h>

__global__ void rolloutCosts(float* costs, float2 x0, float2 goal,
                             int nRollouts, int horizon, unsigned long long seed) {
    int r = blockIdx.x * blockDim.x + threadIdx.x;
    if (r >= nRollouts) return;

    curandState state;
    curand_init(seed, r, 0, &state);             // independent stream per rollout: reproducible and uncorrelated

    float2 x = x0;
    float cost = 0.0f;
    for (int t = 0; t < horizon; ++t) {
        float ux = 0.3f * curand_normal(&state);
        float uy = 0.3f * curand_normal(&state);
        x.x += 0.1f * ux;
        x.y += 0.1f * uy;
        float dx = x.x - goal.x, dy = x.y - goal.y;
        cost += sqrtf(dx * dx + dy * dy);
    }
    costs[r] = cost;                              // disjoint writes: no synchronization needed
}
```

A subsequent reduction (or `thrust::min_element`, or softmax weighting for MPPI) combines the costs. Seeding `curand_init` with the rollout index gives each thread an independent stream, so results do not depend on scheduling order.

#### Real-Time and Embedded Considerations

- **Latency vs. throughput.** GPUs are optimized for throughput. A control loop with a hard deadline must budget for kernel launch latency (microseconds), transfers, and possible queuing behind other GPU work. Measure the **tail** latency (p99 and worst case), not only the mean.
- **No hard real-time guarantees by default.** Kernel execution time can vary with clock scaling, thermal throttling, contention from other processes or containers, and driver behavior. Do not place a GPU call on a hard real-time critical path without measured bounds and a fallback. [Inference] A common architecture is to run the hard real-time control loop on the CPU and use GPU results asynchronously as setpoints or estimates, falling back to the last valid result on a miss.
- **Jetson and integrated GPUs.** On NVIDIA Jetson devices, the CPU and GPU share physical memory, so zero-copy access can avoid transfers. Memory semantics (caching and coherence) differ from discrete GPUs, so follow the platform documentation.
- **Power and thermals.** Embedded GPUs operate under power modes and thermal limits that change clock speeds. Benchmark in the deployed power mode.
- **GPU sharing.** When several processes share one GPU, time-slicing can inflate latency for a critical workload. Stream priorities (`cudaStreamCreateWithPriority`), Multi-Process Service (MPS), or Multi-Instance GPU (MIG) on supported data-center GPUs can help. Support depends on the hardware.
- **Determinism.** Atomics, parallel reductions with dynamic ordering, and some library algorithms (for example, certain cuDNN convolution algorithms) can be nondeterministic. Seed random generators per thread and use deterministic modes where reproducibility is required.
- **Safety.** A GPU fault or driver hang must not leave an actuator uncontrolled. Use a watchdog on the GPU-dependent pipeline and an independent safety monitor that commands a safe state when results stop arriving.

**Example (CPU fallback with a deadline around an asynchronous GPU result)**

```cuda
cudaEvent_t done;
cudaEventCreateWithFlags(&done, cudaEventDisableTiming);
scale\<\<<blocks, threads, 0, stream\>\>>(d_x, 2.0f, n);
cudaEventRecord(done, stream);

auto deadline = std::chrono::steady_clock::now() + std::chrono::milliseconds(5);
while (cudaEventQuery(done) == cudaErrorNotReady) {
    if (std::chrono::steady_clock::now() > deadline) {
        use_last_valid_result();              // fallback: the GPU result missed its deadline
        return;
    }
}
use_fresh_result();
```

Polling with `cudaEventQuery` avoids blocking the host indefinitely. A spin loop burns a CPU core, so in practice use short sleeps or yield between polls, balanced against latency needs.

---

### Testing and Validation

1. **Compare against a CPU reference.** Run the CPU and GPU versions on identical inputs, and compare with a tolerance appropriate for the precision (for example, relative tolerance of $10^{-5}$ for single-precision reductions, adjusting for accumulation length).
2. **Test edge sizes.** Include $n = 0$, $n = 1$, sizes not divisible by the block size, sizes smaller than one warp, and very large sizes.
3. **Run the sanitizers.** `compute-sanitizer` with `memcheck`, `racecheck`, `synccheck`, and `initcheck` catches classes of bugs that produce intermittent wrong results.
4. **Check every API return code** and use `CUDA_LAUNCH_BLOCKING=1` when chasing failures.
5. **Repeat runs** to detect nondeterminism, and compare outputs across runs, across block sizes, and across devices if the code must be portable.
6. **Test on the target hardware.** Behavior differs across architectures (warp scheduling, shared memory size, atomics performance, available instructions).
7. **Benchmark properly:** warm up, use CUDA events or Nsight, run multiple iterations, and report median and tail values.
8. **Stress test under contention** with other GPU workloads and thermal load to expose latency spikes.

**Example (CPU-versus-GPU equivalence test with CuPy)**

```python
import numpy as np
import cupy as cp

def test_gpu_reduction_matches_cpu():
    rng = np.random.default_rng(0)
    for n in (0, 1, 31, 32, 1000, 1_000_003):              # includes non-multiples of the warp and block size
        x = rng.standard_normal(n).astype(np.float32)
        expected = np.sum(x, dtype=np.float64)              # higher-precision reference
        got = float(cp.asarray(x).sum())
        assert np.isclose(got, expected, rtol=1e-4, atol=1e-4), (n, got, expected)
```

**Example (GPU timing harness with warm-up)**

```python
import cupy as cp

def time_gpu(fn, iters=50, warmup=5):
    for _ in range(warmup):
        fn()
    cp.cuda.Device().synchronize()
    start, stop = cp.cuda.Event(), cp.cuda.Event()
    start.record()
    for _ in range(iters):
        fn()
    stop.record()
    stop.synchronize()
    return cp.cuda.get_elapsed_time(start, stop) / iters     # milliseconds per call

a = cp.random.rand(4096, 4096, dtype=cp.float32)
print(f"matmul: {time_gpu(lambda: a @ a):.2f} ms")
```

---

### Pitfalls and Mitigations

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Transfer-dominated runtime | PCIe copies outweigh kernel time | Keep data on device, batch transfers, overlap with streams, use pinned memory |
| Small workloads | Launch and transfer overhead exceeds compute time | Run on the CPU, batch work, use CUDA Graphs |
| Uncoalesced access | Bandwidth wasted by strided or random reads | SoA layouts, reorder data, stage through shared memory |
| Warp divergence | Threads in a warp take different branches | Restructure conditions, sort work by type, use predication-friendly code |
| Bank conflicts | Shared-memory accesses serialize | Padding, index transformation |
| Atomic contention | Many threads update the same address | Privatize per block or warp, then merge |
| Low occupancy from register pressure | Too few resident warps to hide latency | Reduce registers, `__launch_bounds__`, check occupancy (though higher occupancy is not always faster) |
| Floating-point nondeterminism | Reduction or atomic order changes rounding | Fixed-order reductions, deterministic library modes, tolerance-based tests |
| Precision loss | FP16 or TF32 accuracy insufficient | Mixed precision with FP32 accumulation, validate numerics |
| Silent asynchronous errors | Failure reported by a later call | Check return codes, use `cudaGetLastError`, `CUDA_LAUNCH_BLOCKING=1` |
| Implicit synchronization | Default stream, `cudaMalloc`, `cudaFree`, or pageable copies stall the pipeline | Pre-allocate, use memory pools (`cudaMallocAsync`), explicit streams, pinned memory |
| Resource leaks | Forgotten `cudaFree`, streams, events | RAII wrappers in C++, context managers in Python |
| Unified memory page thrashing | Host and device alternately touch pages | Prefetch hints, avoid concurrent host access, use explicit copies in hot paths |
| Assuming portability | Code tuned for one architecture regresses on another | Query device properties, test across targets, avoid hard-coded warp or bank assumptions beyond documented ones |
| Vendor lock-in | CUDA runs only on NVIDIA GPUs | Use portable layers (SYCL, HIP, Kokkos) if multi-vendor support matters |

**Example (RAII wrapper for device memory)**

```cuda
template <typename T>
class DeviceBuffer {
public:
    explicit DeviceBuffer(size_t n) : n_(n) { CUDA_CHECK(cudaMalloc(&ptr_, n * sizeof(T))); }
    ~DeviceBuffer() { cudaFree(ptr_); }                          // destructors must not throw
    DeviceBuffer(const DeviceBuffer&) = delete;
    DeviceBuffer& operator=(const DeviceBuffer&) = delete;
    DeviceBuffer(DeviceBuffer&& o) noexcept : ptr_(o.ptr_), n_(o.n_) { o.ptr_ = nullptr; o.n_ = 0; }
    T* get() const { return ptr_; }
    size_t size() const { return n_; }
private:
    T* ptr_ = nullptr;
    size_t n_ = 0;
};
```

---

### Choosing an Approach

| Situation | Suggested approach |
| --- | --- |
| Standard operation with a library equivalent (GEMM, FFT, sort, convolution) | Use the vendor library |
| Elementwise or simple array math in Python | CuPy or a tensor framework |
| Custom kernel in a Python codebase | Numba CUDA, or CuPy `RawKernel` and `ElementwiseKernel` |
| Custom high-performance kernel | CUDA C++ with profiling-driven optimization |
| Neural-network inference on an NVIDIA target | TensorRT or a framework's GPU backend |
| Multi-vendor or portability requirement | SYCL, HIP, Kokkos, or OpenCL |
| Tiny or highly branchy workload | CPU (possibly SIMD and multithreading) |
| Hard real-time control | CPU for the loop, GPU for asynchronous support computation with fallback |

---

### Design Checklist

- Profile the application first, and confirm the target region has enough parallelism and arithmetic work to justify a GPU (use Amdahl's law with transfer cost included).
- Keep data resident on the device, and minimize and batch host-device transfers.
- Choose data layouts (SoA, contiguous arrays) that coalesce accesses.
- Use block sizes that are multiples of 32, and validate with occupancy and profiling data.
- Guard every global access with bounds checks, and use grid-stride loops for generality.
- Keep `__syncthreads()` in uniform control flow, and pair shared-memory writes and reads with barriers.
- Privatize atomics, and use fixed-order reductions where reproducibility matters.
- Check the return code of every CUDA call, and check for launch errors explicitly.
- Prefer tuned libraries (cuBLAS, cuDNN, CUB, Thrust) over hand-written kernels.
- Use streams, pinned memory, and CUDA Graphs to overlap transfers and cut launch overhead.
- Measure tail latency on the deployed hardware, power mode, and GPU sharing configuration.
- Provide a fallback and a watchdog for GPU-dependent results in safety-relevant robotic pipelines.
- Validate against a CPU reference and run `compute-sanitizer` before trusting results.

**Conclusion**

GPU programming with CUDA exposes thousands of lightweight threads organized as grids of blocks, backed by an explicit memory hierarchy of registers, shared memory, and global memory. Performance comes from matching the algorithm to that hardware: coalesced memory access, data reuse through shared memory, uniform control flow within warps, minimal transfers, and overlapped execution through streams. Most kernels are memory-bound, so the roofline model and effective-bandwidth measurements are more informative than raw FLOP counts, and mature libraries should be preferred to hand-written kernels for standard operations. In robotics and automation, GPUs accelerate perception, mapping, estimation, and planning, but they introduce variable latency, nondeterminism, and new failure modes, so time-critical control should be isolated from them, with bounded waits, fallbacks, watchdogs, and verification against a CPU baseline on the real target hardware.

**Next Steps**

- Write the vector-add and tiled matrix-multiply kernels, verify them against a CPU reference, and profile both with Nsight Systems and Nsight Compute to see the memory-bound versus compute-bound difference.
- Convert a CPU point-cloud or rollout-evaluation routine to a GPU kernel using SoA layout and per-thread random streams, then measure end-to-end speedup including transfers.
- Add stream-based overlap and CUDA Graphs to a repeated inference or control-cycle pipeline, and record p99 latency under GPU contention.

**Related Topics**

- Parallel programming patterns (map, reduce, scan, stencil, pipeline)
- Memory models, atomics, and lock-free data structures
- SIMD vectorization and cache-aware data layouts on CPUs
- Tensor cores, mixed precision, and quantization for inference
- TensorRT and ONNX Runtime deployment
- NVIDIA Jetson and embedded GPU development
- SYCL, HIP, OpenCL, and Vulkan compute
- Multi-GPU programming with NCCL and peer-to-peer access
- GPU-accelerated motion planning, SLAM, and simulation
- Real-time scheduling, CPU isolation, and latency analysis
- Performance profiling and roofline analysis
- Deterministic and reproducible numerical computation on parallel hardware