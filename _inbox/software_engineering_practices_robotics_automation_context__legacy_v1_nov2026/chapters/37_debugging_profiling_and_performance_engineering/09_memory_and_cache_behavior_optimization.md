## Memory and Cache Behavior Optimization


### Overview

Modern CPUs can execute several instructions per nanosecond, but a main-memory (DRAM) access costs on the order of 60–120 ns. Between those extremes sits a hierarchy of caches that hides most of this gap **if** software accesses memory in patterns the hardware can exploit. Memory and cache behavior optimization is the discipline of shaping data layout, access order, allocation policy, and thread placement so that:

1. The working set stays in the fastest possible level of the hierarchy.
2. Memory accesses are predictable, so hardware prefetchers can hide latency.
3. Latency is **deterministic**, which matters more than average speed in real-time systems.
4. Multiple cores and accelerators do not destroy each other's cache state.

This reference covers the theory, measurement tools, and concrete optimization techniques, with a focus on robotics and automation software: control loops, perception pipelines, state estimation, planning, and middleware.

### Why It Matters

Robotic software has performance characteristics that differ from typical server workloads:

| Characteristic | Consequence for memory behavior |
| --- | --- |
| Hard or firm deadlines (for example a 1 kHz joint control loop with a 1 ms period) | Worst-case and tail latency matter more than mean throughput. A single page fault or cache-cold cycle can cause a missed deadline. |
| Streaming sensor data (LiDAR point clouds, camera frames, depth images) | Workloads are often bandwidth-bound and benefit from data layout and tiling. |
| Mixed-criticality workloads on one SoC (perception plus control) | Shared last-level cache (LLC) and DRAM bandwidth cause interference between tasks. |
| Long-running processes (days to months) | Heap fragmentation and slow leaks eventually trigger the OOM killer or allocator stalls. |
| Resource-constrained hardware (Cortex-M MCUs, Raspberry Pi, Jetson-class SoCs) | Small caches, shared DRAM between CPU and GPU, and DMA coherency hazards. |
| Middleware message passing (for example ROS 2 / DDS) | Serialization and copies dominate memory traffic unless zero-copy paths are used. |

### Memory Hierarchy Fundamentals

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 400" width="1000" height="400" role="img" aria-labelledby="hier-title">

<title id="hier-title">Memory Hierarchy (svg_diagram)</title>

<rect x="0" y="0" width="1000" height="400" fill="`#ffffff`" />

<text x="500" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="`#111827`">Memory Hierarchy (svg_diagram)</text>

<text x="290" y="46" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Level</text>

<text x="540" y="46" text-anchor="start" font-family="sans-serif" font-size="12" fill="`#374151`">Typical capacity · typical latency</text>

<rect x="210" y="54" width="160" height="44" fill="`#e0f2fe`" stroke="`#0369a1`" />

<text x="290" y="81" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111827`">Registers</text>

<text x="540" y="81" font-family="sans-serif" font-size="12" fill="`#111827`">under 1 KB · about 0–1 cycle</text>

<rect x="180" y="106" width="220" height="44" fill="`#bae6fd`" stroke="`#0369a1`" />

<text x="290" y="133" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111827`">L1 cache</text>

<text x="540" y="133" font-family="sans-serif" font-size="12" fill="`#111827`">32–64 KB per core · about 4–5 cycles (~1 ns)</text>

<rect x="150" y="158" width="280" height="44" fill="`#7dd3fc`" stroke="`#0369a1`" />

<text x="290" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111827`">L2 cache</text>

<text x="540" y="185" font-family="sans-serif" font-size="12" fill="`#111827`">256 KB–2 MB per core or cluster · about 12–15 cycles (~3–5 ns)</text>

<rect x="120" y="210" width="340" height="44" fill="`#fde68a`" stroke="`#b45309`" />

<text x="290" y="237" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111827`">L3 / last-level cache (shared)</text>

<text x="540" y="237" font-family="sans-serif" font-size="12" fill="`#111827`">several to tens of MB · about 40–70 cycles (~10–25 ns)</text>

<rect x="90" y="262" width="400" height="44" fill="`#fdba74`" stroke="`#b45309`" />

<text x="290" y="289" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111827`">Main memory (DRAM)</text>

<text x="540" y="289" font-family="sans-serif" font-size="12" fill="`#111827`">GBs · about 60–120 ns (plus TLB and page-walk costs)</text>

<rect x="60" y="314" width="460" height="44" fill="`#fca5a5`" stroke="`#b91c1c`" />

<text x="290" y="341" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111827`">Flash / SSD / eMMC (swap or page-in)</text>

<text x="540" y="341" font-family="sans-serif" font-size="12" fill="`#111827`">100s of GB · tens of microseconds to milliseconds</text>

<text x="500" y="383" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#374151`">Faster and smaller toward the top; slower and larger toward the bottom. Figures are orders of magnitude and vary by CPU.</text>

</svg>

#### Key Quantities

- **Cache line**: the unit of transfer between cache levels and memory. It is 64 bytes on most x86-64 and most ARM Cortex-A cores, and 32 bytes on Cortex-M7. Some designs use 128 bytes. Query your system with `getconf LEVEL1_DCACHE_LINESIZE` or `lscpu`.
- **Hit time** $t_{hit}$, **miss rate** $m$, and **miss penalty** $t_{penalty}$ combine into the Average Memory Access Time:

$$AMAT = t_{hit} + m \cdot t_{penalty}$$

For a multi-level hierarchy:

$$AMAT = t_{L1} + m_{L1}\left(t_{L2} + m_{L2}\left(t_{L3} + m_{L3}\, t_{DRAM}\right)\right)$$

Because $t_{DRAM}$ is two orders of magnitude larger than $t_{L1}$, even a small last-level miss rate dominates AMAT.

- **Bandwidth vs. latency**: streaming access is limited by memory bandwidth (GB/s), while dependent accesses such as pointer chasing are limited by latency. The two need different optimizations.

#### Platform Reference

| Platform class | Typical cache line | Notable memory features |
| --- | --- | --- |
| x86-64 desktop/server | 64 B | Large shared L3, hardware prefetchers, NUMA on multi-socket, Intel RDT / AMD QoS cache partitioning (CPU-dependent) |
| ARM Cortex-A (Raspberry Pi, Jetson-class SoCs) | 64 B | Smaller shared L2/L3, DRAM shared with GPU, frequently weaker prefetchers than desktop x86 |
| Cortex-M7 MCU | 32 B | Optional I/D caches, tightly coupled memories (ITCM/DTCM), explicit cache maintenance required for DMA |
| Cortex-M0/M3/M4 MCU | No data cache (typical) | SRAM with fixed latency, which simplifies timing analysis |

### Cache Organization and Miss Taxonomy

A cache of capacity $C$ bytes with line size $L$ bytes and associativity $A$ ways has:

$$\text{sets} = \frac{C}{L \cdot A}$$

An address is split into **tag | set index | line offset**, with $\log_2 L$ offset bits and $\log_2(\text{sets})$ index bits.

**Example:** a 32 KB, 8-way L1 data cache with 64-byte lines has $32768 / (64 \cdot 8) = 64$ sets, so 6 offset bits and 6 index bits. Two addresses 4096 bytes apart ($64 \text{ sets} \times 64 \text{ B}$) map to the same set. Accessing more than 8 such addresses evicts lines even though the cache is mostly empty. This is a **conflict miss**.

#### The Four Cs of Cache Misses

| Miss type | Cause | Typical remedy |
| --- | --- | --- |
| Compulsory (cold) | First touch of a line | Prefetching, prefault, warm-up before the real-time phase |
| Capacity | Working set exceeds cache size | Tiling/blocking, smaller data types, better layout |
| Conflict | Too many hot addresses map to one set | Pad strides, avoid power-of-two pitches |
| Coherence | Another core wrote to the line (invalidation) | Avoid false sharing, per-thread data, SPSC queues |

#### Policies Worth Knowing

- **Write-back, write-allocate** is the common policy for data caches. A store to an uncached line first reads the line (a Read-For-Ownership), so writes also consume read bandwidth.
- **Replacement** is typically an LRU approximation (pseudo-LRU or adaptive variants). Exact behavior is implementation-specific.
- **Hardware prefetchers** detect sequential and constant-stride streams and fetch ahead. They generally do not follow arbitrary pointers.
- **Coherence protocols** (MESI and variants) keep per-core caches consistent. A line written by one core must be invalidated in the others.

### Locality, Bandwidth, and the Roofline Model

**Temporal locality** means reusing data soon after it is first accessed. **Spatial locality** means accessing nearby addresses, so the rest of a fetched line is used.

The **Roofline model** bounds attainable performance $P$ (FLOP/s) by peak compute $P_{peak}$ and memory bandwidth $B$ (bytes/s) at a given arithmetic intensity $I$ (FLOP per byte moved from DRAM):

$$P \le \min\left(P_{peak},\; I \cdot B\right)$$

**Example:** rigidly transforming a point $p' = Rp + t$ costs 9 multiplies and 9 adds (18 FLOP). With a struct-of-arrays layout, each point reads 12 bytes and writes 12 bytes (24 B), so:

$$I_{SoA} = \frac{18}{24} = 0.75 \ \text{FLOP/B}$$

With a 32-byte array-of-structs point where only x, y, z are used, whole lines are still streamed in and written back, so the traffic is about 64 B per point:

$$I_{AoS} = \frac{18}{64} \approx 0.28 \ \text{FLOP/B}$$

Both values are far below the compute roofline on typical CPUs, so the kernel is memory-bound. If DRAM-bound, the layout change reduces traffic by about $64/24 \approx 2.7\times$, which is a theoretical upper bound on the speedup. Real results depend on cache sizes, prefetchers, and the point count.

### Measuring Memory and Cache Behavior

Optimization without measurement is guesswork. Always capture a baseline, change one thing at a time, and re-measure with the same workload.

#### Hardware Counters with perf (Linux)

```bash
# Check geometry first
lscpu | grep -i cache
getconf -a | grep -i CACHE

# Aggregate counters for a pinned run
perf stat -e cycles,instructions,L1-dcache-loads,L1-dcache-load-misses,\
LLC-loads,LLC-load-misses,dTLB-load-misses,page-faults \
-- taskset -c 2 ./my_node

# Sample where misses occur
perf record -e cache-misses -g -- ./my_node
perf report --stdio
perf annotate --stdio -s my_hot_function

# Sample page faults with call stacks
perf record -e page-faults -c 1 -g -- ./my_node

# Memory-access profiling (load latency, data addresses, where supported)
perf mem record -- ./my_node
perf mem report --stdio

# Top-down analysis (Intel; newer kernels / pmu-tools toplev)
perf stat --topdown -- ./my_node
```

Event names are CPU-specific. Use `perf list` to see what your CPU supports. Generic events such as `LLC-load-misses` may be unavailable in virtual machines, and ARM cores expose different names (for example `l1d_cache_refill`).

**Derived metrics:**

$$IPC = \frac{\text{instructions}}{\text{cycles}}, \qquad MPKI = \frac{\text{misses}}{\text{instructions}} \times 1000$$

A low IPC combined with a high MPKI at the last level suggests a memory-bound workload. The top-down method's "Memory Bound" category gives a more direct classification on supporting Intel CPUs.

#### Cache Simulation with Valgrind

```bash
valgrind --tool=cachegrind --cache-sim=yes ./my_node
cg_annotate cachegrind.out.<pid>

valgrind --tool=callgrind --simulate-cache=yes ./my_node
kcachegrind callgrind.out.<pid>
```

Cachegrind simulates a simplified cache model. It does not model hardware prefetchers or all microarchitectural effects, and it runs many times slower than native, so use it for relative comparisons and per-line attribution rather than absolute timing.

#### Heap and Allocation Profiling

```bash
heaptrack ./my_node
heaptrack_print heaptrack.my_node.<pid>.zst

valgrind --tool=massif ./my_node
ms_print massif.out.<pid>

# Sanitizers for memory correctness (not performance)
# Build with: -fsanitize=address  (or memory/undefined as appropriate)
```

jemalloc can also produce allocation profiles when built with profiling support (for example via `MALLOC_CONF=prof:true`). Check your build's documentation.

#### Page Faults and Resident Memory

```bash
grep -E 'VmRSS|VmHWM|VmLck' /proc/<pid>/status
cat /proc/<pid>/smaps_rollup
numastat -p <pid>
```

For in-process verification that a critical loop is fault-free, compare fault counters around the loop:

```cpp
#include <sys/resource.h>
#include <cstdio>

long minor_faults_thread() {
    struct rusage ru{};
    getrusage(RUSAGE_THREAD, &ru);   // Linux-specific
    return ru.ru_minflt;
}

void control_loop_iteration_checked() {
    const long before = minor_faults_thread();
    // ... run one control cycle ...
    const long after = minor_faults_thread();
    if (after != before) {
        std::fprintf(stderr, "page faults in RT path: %ld\n", after - before);
    }
}
```

#### Benchmarking Methodology

- Pin the benchmark to a core (`taskset -c N`) and set the CPU frequency governor to `performance` to reduce noise.
- Run many repetitions and report percentiles, not only means. For real-time code, track p99, p99.9, and max.
- Benchmark across working-set sizes that straddle L1, L2, L3, and DRAM. A single size hides cache-capacity cliffs.
- Test both **warm** and **cold** caches. A control loop that runs once per millisecond may find its data evicted by other tasks between cycles, which a tight microbenchmark loop never sees.
- Prevent the compiler from eliminating work (`benchmark::DoNotOptimize`, `benchmark::ClobberMemory`).
- Use STREAM-style benchmarks to learn the sustainable DRAM bandwidth of the target board, so you know the actual roofline.

### Optimization Workflow

```mermaid
flowchart TD
    A["Observe symptom: deadline misses, jitter, low throughput"] --> B["Measure baseline: perf stat, IPC, MPKI, page faults"]
    B --> C{"Memory bound?"}
    C -- No --> D["Investigate compute, branching, locking"]
    C -- Yes --> E{"Dominant cause"}
    E -- "Capacity or streaming misses" --> F["Shrink data, SoA layout, tiling, prefetch"]
    E -- "Pointer chasing" --> G["Flatten structures, contiguous containers, arenas"]
    E -- "Page faults or TLB misses" --> H["mlockall, prefault, huge pages"]
    E -- "Coherence or false sharing" --> I["Pad and align, per-thread data, SPSC queues"]
    E -- "Shared cache interference" --> J["Cache partitioning, core isolation, bandwidth limits"]
    F --> K["Re-measure with the same workload"]
    G --> K
    H --> K
    I --> K
    J --> K
    K --> L{"Target met and tail latency stable?"}
    L -- No --> B
    L -- Yes --> M["Lock in with regression benchmarks and CI performance gates"]
```

### Data Layout Optimization

#### Array of Structs, Struct of Arrays, and AoSoA

**Array of Structs (AoS)** stores each object's fields together. It is convenient but wastes cache bandwidth when a loop touches only a few fields. **Struct of Arrays (SoA)** stores each field in its own contiguous array, so field-wise loops stream only useful bytes and vectorize easily. **Array of Structs of Arrays (AoSoA)** groups objects into small blocks (for example 8 or 16 elements) holding SoA data, balancing SIMD friendliness with locality when all fields are used together.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="layout-title">

<title id="layout-title">Cache Line Utilization AoS vs SoA (svg_diagram)</title>

<rect x="0" y="0" width="720" height="300" fill="`#ffffff`" />

<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="`#111827`">Cache Line Utilization AoS vs SoA (svg_diagram)</text>

<text x="40" y="58" font-family="sans-serif" font-size="13" fill="`#111827`">AoS: one 64-byte line holds 2 points (32 B each); a transform loop needs only x, y, z</text>

<rect x="40" y="70" width="120" height="40" fill="`#86efac`" stroke="`#166534`" />

<text x="100" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">x y z (used)</text>

<rect x="160" y="70" width="200" height="40" fill="`#e5e7eb`" stroke="`#6b7280`" />

<text x="260" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">intensity, time, ring, pad</text>

<rect x="360" y="70" width="120" height="40" fill="`#86efac`" stroke="`#166534`" />

<text x="420" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">x y z (used)</text>

<rect x="480" y="70" width="200" height="40" fill="`#e5e7eb`" stroke="`#6b7280`" />

<text x="580" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">intensity, time, ring, pad</text>

<text x="40" y="132" font-family="sans-serif" font-size="12" fill="`#111827`">Useful: 24 of 64 bytes (37.5%). The rest is fetched but unused.</text>

<text x="40" y="168" font-family="sans-serif" font-size="13" fill="`#111827`">SoA: one 64-byte line of the x[] array holds 16 consecutive x values, all used</text>

<rect x="40" y="180" width="640" height="40" fill="url(#cells)" />

<text x="360" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">x[0] x[1] x[2] ... x[15]</text>

<text x="40" y="242" font-family="sans-serif" font-size="12" fill="`#111827`">Useful: 64 of 64 bytes (100%). Contiguous, stride-1, SIMD-friendly.</text>

<text x="40" y="272" font-family="sans-serif" font-size="11" fill="`#374151`">Legend: green = bytes the loop consumes; gray = bytes fetched but not consumed.</text>

</svg>

| Layout | Best when | Drawbacks |
| --- | --- | --- |
| AoS | Most fields of an object are used together; random access to whole objects | Wasted bandwidth for field-wise loops; poor SIMD |
| SoA | Loops process one or few fields over many objects; SIMD kernels | Accessing one whole object touches several cache lines; insertion/removal is more complex |
| AoSoA | SIMD plus whole-object access (particles, batched filters) | More complex indexing and code |

#### Hot/Cold Splitting and Padding

Separate fields accessed every cycle (hot) from rarely used metadata (cold):

```cpp
#include <string>
#include <vector>

struct JointHot {          // touched every 1 kHz control cycle
    double position;
    double velocity;
    double effort;
};

struct JointCold {         // configuration and diagnostics
    std::string name;
    double lower_limit;
    double upper_limit;
    double temperature_history[64];
};

struct RobotState {
    std::vector<JointHot>  hot;   // 24 B per joint, contiguous
    std::vector<JointCold> cold;  // touched rarely
};
```

Control struct size and alignment explicitly, and verify at compile time:

```cpp
struct alignas(32) Pose {
    float x, y, z;
    float qx, qy, qz, qw;
    float stamp_offset;   // 8 floats = 32 bytes
};
static_assert(sizeof(Pose) == 32, "Pose layout changed");
static_assert(alignof(Pose) == 32, "Pose alignment changed");
```

Reorder fields from largest to smallest alignment to minimize padding. Tools such as `pahole` (from the dwarves package) show struct holes in compiled binaries.

Other layout practices:

- Use the smallest sufficient numeric type. Depth images as `uint16_t` millimeters, occupancy as `int8_t` log-odds, and `float` instead of `double` for perception data all reduce bandwidth. Validate numerical accuracy before narrowing types.
- Avoid `std::vector<bool>` in hot paths because of proxy-reference overhead. Use `std::vector<uint8_t>` or a bitset.
- Eigen note: with column-major storage, `Eigen::Matrix<float, 3, Eigen::Dynamic>` stores xyz triples contiguously (AoS-like). `Eigen::Matrix<float, Eigen::Dynamic, 3>` stores each coordinate contiguously (SoA-like). Choose according to the access pattern. Fixed-size vectorizable Eigen types have alignment requirements. C++17 aligned `new` handles them for ordinary heap allocation, while older standards need `EIGEN_MAKE_ALIGNED_OPERATOR_NEW` or `Eigen::aligned_allocator`.

#### Eliminating Pointer Chasing

Each dependent pointer dereference can be a full cache miss, and the hardware cannot overlap them because the next address is unknown until the previous load completes.

| Pointer-heavy pattern | Cache-friendly alternative |
| --- | --- |
| `std::list`, `std::map`, `std::set` | `std::vector` (sorted, with binary search), flat maps (`boost::container::flat_map`, similar libraries) |
| `std::unordered_map` (node-based buckets) | Open-addressing hash tables (flat/robin-hood style) |
| Tree with `new`-allocated nodes (scene graph, TF tree, kd-tree) | Nodes in a contiguous array with 32-bit indices instead of pointers; breadth-first or van Emde Boas ordering |
| `std::vector<std::unique_ptr<Base>>` of polymorphic objects | Group objects by concrete type in separate vectors, or use `std::variant` in a vector |
| `std::shared_ptr` in hot loops | Raw/index references with clear ownership; avoid atomic reference-count traffic |
| String-keyed lookups (frame names, joint names) every cycle | Resolve names to integer IDs once at startup |

Index-based trees also halve pointer size (4 B vs. 8 B), which makes nodes smaller and relocatable.

### Access Pattern Optimization

#### Loop Order and Tiling

Row-major arrays (C/C++) must be traversed with the **last index innermost**. For large matrix and image kernels, **tiling (blocking)** restructures the loops so a tile stays in cache while it is reused.

```cpp
#include <algorithm>
#include <cstddef>

// C += A * B for N x N row-major float matrices (illustrative; use BLAS/Eigen in production)
void matmul_tiled(const float* A, const float* B, float* C, std::size_t N) {
    constexpr std::size_t T = 64;   // tile edge, tune per cache size
    for (std::size_t ii = 0; ii < N; ii += T)
      for (std::size_t kk = 0; kk < N; kk += T)
        for (std::size_t jj = 0; jj < N; jj += T)
          for (std::size_t i = ii; i < std::min(ii + T, N); ++i)
            for (std::size_t k = kk; k < std::min(kk + T, N); ++k) {
              const float a = A[i * N + k];
              for (std::size_t j = jj; j < std::min(jj + T, N); ++j)
                C[i * N + j] += a * B[k * N + j];   // unit-stride inner loop
            }
}
```

To choose the tile edge, require three $T \times T$ tiles of element size $s$ to fit in a cache of capacity $C$:

$$3 T^2 s \le C \;\Rightarrow\; T \le \sqrt{\frac{C}{3s}}$$

For $C = 32\ \text{KB}$ and $s = 4\ \text{B}$, $T \lesssim 52$, and in practice a smaller value such as 32 leaves room for other data. Optimized libraries (Eigen, BLAS implementations) already implement multi-level blocking and SIMD kernels, so prefer them for dense linear algebra such as dynamics and Jacobian computations. For small fixed-size matrices (3×3, 4×4, 6×6), fixed-size types let the compiler keep data in registers.

#### Conflict Misses and Row Pitch

If an image row length in bytes is a multiple of the cache's set-mapping period (for example 4096 B for the 32 KB 8-way cache above), column-wise access maps every row to the same set and thrashes it. Pad the **row pitch** (stride) to avoid exact power-of-two multiples, for instance by adding one cache line per row. Many image libraries expose a `step`/`stride`/`pitch` field for this purpose. Always index with the stride, not the width.

#### Spatial Layouts for 2D/3D Grids

Occupancy grids and costmaps are accessed with 2D neighborhoods (collision checks, ray casting, inflation). A plain row-major layout puts vertical neighbors one row-width apart, so each neighbor is a different cache line. **Tiled** layouts and **Z-order (Morton) curves** keep 2D neighbors close in memory.

A tile of $8 \times 8$ one-byte cells is exactly 64 bytes, one cache line:

```cpp
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <memory>

class TiledGrid {
public:
    TiledGrid(int width, int height)
        : tiles_x_((width + 7) / 8), tiles_y_((height + 7) / 8) {
        const std::size_t bytes = static_cast<std::size_t>(tiles_x_) * tiles_y_ * 64;
        data_.reset(static_cast<std::uint8_t*>(std::aligned_alloc(64, bytes)));  // bytes is a multiple of 64
        std::memset(data_.get(), 0, bytes);
    }
    std::uint8_t& at(int x, int y) { return data_[index(x, y)]; }
    const std::uint8_t& at(int x, int y) const { return data_[index(x, y)]; }

private:
    struct FreeDeleter { void operator()(void* p) const { std::free(p); } };

    std::size_t index(int x, int y) const {
        const std::size_t tile = static_cast<std::size_t>(y >> 3) * tiles_x_ + (x >> 3);
        return tile * 64 + ((y & 7) << 3) + (x & 7);
    }

    int tiles_x_, tiles_y_;
    std::unique_ptr<std::uint8_t[], FreeDeleter> data_;
};
```

A Morton index interleaves the bits of x and y:

```cpp
inline std::uint32_t part1by1(std::uint32_t v) {
    v &= 0x0000ffffu;
    v = (v | (v << 8)) & 0x00ff00ffu;
    v = (v | (v << 4)) & 0x0f0f0f0fu;
    v = (v | (v << 2)) & 0x33333333u;
    v = (v | (v << 1)) & 0x55555555u;
    return v;
}
inline std::uint32_t morton2d(std::uint16_t x, std::uint16_t y) {
    return part1by1(x) | (part1by1(y) << 1);
}
```

Morton order improves locality for neighborhood access but adds index-computation cost and makes row scans non-contiguous. Benchmark against the tiled layout for your access pattern. For sparse 3D maps (voxel hashing), prefer open-addressing hash tables with small, cache-line-sized buckets.

### Prefetching and Streaming Stores

Hardware prefetchers handle sequential and constant-stride streams. They cannot predict **indirect** accesses such as `table[idx[i]]`. When the future addresses are known early, software prefetching can overlap the miss latency with useful work.

```cpp
#include <cstddef>
#include <cstdint>

void gather(const float* __restrict table,
            const std::uint32_t* __restrict idx,
            float* __restrict out, std::size_t n) {
    constexpr std::size_t kDist = 16;   // prefetch distance in iterations
    for (std::size_t i = 0; i < n; ++i) {
        if (i + kDist < n)
            __builtin_prefetch(&table[idx[i + kDist]], /*rw=*/0, /*locality=*/1);
        out[i] = table[idx[i]];
    }
}
```

The prefetch distance $d$ (in loop iterations) should cover the memory latency:

$$d \approx \left\lceil \frac{t_{mem}}{t_{iter}} \right\rceil$$

For example, $t_{mem} = 80\ \text{ns}$ and $t_{iter} = 5\ \text{ns}$ gives $d = 16$. Guidelines:

- Prefetch too early and the line may be evicted before use. Prefetch too late and the miss is only partially hidden.
- Prefetching useless addresses wastes bandwidth and pollutes the cache. Measure before and after, since the benefit is hardware-dependent.
- The locality hint (0–3) indicates expected reuse. Use low values for data touched once.

**Streaming (non-temporal) stores** write data without allocating it in the cache, which is useful for large outputs that will not be re-read soon (for example writing a processed image buffer consumed by another device). On x86 with SSE:

```cpp
#include <immintrin.h>

// dst must be 16-byte aligned; n is a multiple of 4
void fill_stream(float* dst, float value, std::size_t n) {
    const __m128 v = _mm_set1_ps(value);
    for (std::size_t i = 0; i < n; i += 4)
        _mm_stream_ps(dst + i, v);
    _mm_sfence();   // make the stores globally visible
}
```

Non-temporal stores are slower if the data is read again soon, since it must come back from DRAM. Equivalent mechanisms on ARM are architecture-specific.

### Allocation Strategies for Deterministic Latency

#### Why Dynamic Allocation Is a Hazard

General-purpose `malloc`/`new` can, depending on the implementation and state:

- Take internal locks, causing priority inversion between real-time and non-real-time threads.
- Request memory from the kernel (`brk`/`mmap`), triggering page faults on first touch.
- Walk free lists whose length depends on fragmentation, so latency is unbounded or highly variable.
- Return memory to the OS (trimming) and later re-request it.

The result is rare but large latency spikes, exactly what breaks hard-deadline loops. Exact behavior varies by allocator and version.

#### Process Setup for a Real-Time Memory Footprint

```cpp
#include <malloc.h>
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <cstdio>
#include <cstring>
#include <cstdlib>

static void prefault_stack() {
    constexpr std::size_t kStack = 512 * 1024;
    unsigned char dummy[kStack];
    std::memset(dummy, 0, sizeof dummy);
    asm volatile("" : : "r"(dummy) : "memory");   // keep the compiler from removing the memset
}

static void prefault_heap(std::size_t bytes) {
    void* p = std::malloc(bytes);
    if (p) { std::memset(p, 0, bytes); std::free(p); }  // memory stays resident if trimming is disabled
}

bool configure_rt_memory_and_sched(int cpu, int priority) {
    // 1. Lock current and future pages into RAM (needs CAP_IPC_LOCK or a sufficient RLIMIT_MEMLOCK)
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { std::perror("mlockall"); return false; }

    // 2. Stop glibc from trimming the heap or serving large requests via mmap
    mallopt(M_TRIM_THRESHOLD, -1);
    mallopt(M_MMAP_MAX, 0);

    // 3. Touch stack and heap so later accesses do not fault
    prefault_stack();
    prefault_heap(64 * 1024 * 1024);

    // 4. Pin to a core and set a real-time policy
    cpu_set_t set; CPU_ZERO(&set); CPU_SET(cpu, &set);
    if (pthread_setaffinity_np(pthread_self(), sizeof set, &set) != 0) return false;
    sched_param sp{}; sp.sched_priority = priority;
    if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp) != 0) return false;
    return true;
}
```

Caveats: with `MCL_FUTURE`, every thread stack is locked as it is created, so many threads with large stacks consume locked RAM. Set thread stack sizes deliberately. Run this setup **before** entering the real-time phase, and allocate all long-lived objects during initialization.

#### Arena and Polymorphic Memory Resources

C++17 `std::pmr` lets standard containers draw from a preallocated buffer:

```cpp
#include <array>
#include <cstddef>
#include <memory_resource>
#include <vector>

struct Waypoint { float x, y, theta; };

alignas(64) static std::array<std::byte, 1 << 20> g_arena;   // 1 MiB, reserved at startup

void plan_cycle() {
    // Bump allocator over g_arena; the null upstream means exhaustion is an error, never a silent malloc
    std::pmr::monotonic_buffer_resource mr{g_arena.data(), g_arena.size(),
                                           std::pmr::null_memory_resource()};
    std::pmr::vector<Waypoint> path{&mr};
    path.reserve(512);
    // ... plan using `path`; every allocation is a pointer bump ...
}   // the whole arena is reclaimed at once when `mr` goes out of scope
```

Per-cycle arenas give O(1) allocation, no fragmentation, and contiguous (cache-friendly) memory. Note that `null_memory_resource` throws `std::bad_alloc` on exhaustion, so size the arena for the worst case and decide how your build handles exceptions. Other options include a **free-list pool** for fixed-size objects, **TLSF** (a constant-time real-time allocator commonly used in ROS 2 real-time examples), and drop-in allocators such as jemalloc, tcmalloc, or mimalloc for non-real-time throughput.

Additional allocation hygiene for hot paths:

- Call `reserve()` on vectors during initialization, and avoid `push_back` growth in the loop.
- Avoid `std::string` construction, `std::function` captures that exceed small-buffer size, and `std::make_shared` in the real-time path.
- Use small-buffer-optimized containers (for example `boost::container::small_vector` or `llvm::SmallVector`) for short, bounded sequences.
- Prefer fixed-capacity containers or ring buffers for sensor queues.

#### Detecting Allocation in Real-Time Code

A test-only guard that aborts if the real-time thread allocates:

```cpp
#include <cstdlib>
#include <new>

thread_local bool g_in_rt_section = false;

void* operator new(std::size_t n) {
    if (g_in_rt_section) std::abort();
    if (void* p = std::malloc(n)) return p;
    throw std::bad_alloc{};
}
void operator delete(void* p) noexcept { if (g_in_rt_section) std::abort(); std::free(p); }
void operator delete(void* p, std::size_t) noexcept { ::operator delete(p); }
// Also overload array and aligned variants if your code uses them.
```

Recent Clang releases (LLVM 20 and later) include RealtimeSanitizer (`-fsanitize=realtime`), which reports allocations, locks, and other blocking calls inside functions annotated as real-time (for example `[[clang::nonblocking]]`). Verify availability in your toolchain version. Valgrind- and LD_PRELOAD-based interposers are alternatives.

#### Zero-Copy Messaging (ROS 2 Example)

Copying large messages (images, point clouds) between nodes multiplies memory traffic and cache pollution. Common mitigations:

- **Intra-process communication**: publish `std::unique_ptr<Msg>` so ownership transfers without copying when publisher and subscriber share a process.
- **Loaned messages**: request a message buffer from the middleware so it can be placed directly in shared memory.
- **Fixed-size message types** (bounded arrays and strings in `.msg` definitions) are generally required for true zero-copy transports, because variable-length types need serialization.

```cpp
// Sketch: loaned message publish (rclcpp). Availability depends on ROS 2 distribution,
// middleware, and message type; otherwise the call falls back to a copy.
if (pub_->can_loan_messages()) {
    auto loaned = pub_->borrow_loaned_message();
    fill(loaned.get());                    // write directly into the transport buffer
    pub_->publish(std::move(loaned));
} else {
    auto msg = std::make_unique<Msg>();
    fill(*msg);
    pub_->publish(std::move(msg));
}
```

Shared-memory transports (for example iceoryx integration, or the shared-memory features of Fast DDS and Cyclone DDS) are configuration-dependent. Consult the documentation of your specific middleware version.

### Virtual Memory, TLB, and NUMA

#### Page Faults

- A **minor fault** maps a page already in RAM (typically the first touch of freshly allocated memory). A **major fault** reads from disk and can cost milliseconds.
- Fix: `mlockall`, prefault at startup (touch every page), and avoid memory-mapped files in the real-time path unless prefaulted and locked.
- On embedded Linux, disable or minimize swap (`vm.swappiness`) for real-time systems, since swapping can add disastrous latency.

#### TLB Reach and Huge Pages

The Translation Lookaside Buffer (TLB) caches virtual-to-physical translations. Its reach is:

$$\text{TLB reach} = N_{entries} \times \text{page size}$$

With 4 KiB pages and, say, 64 L1 DTLB entries, the reach is only 256 KiB, so large working sets cause frequent TLB misses and page-table walks. **Huge pages** (2 MiB on x86-64) multiply reach by 512.

```cpp
#include <sys/mman.h>

void* alloc_huge(std::size_t bytes) {
    void* p = mmap(nullptr, bytes, PROT_READ | PROT_WRITE,
                   MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);   // explicit huge pages
    return p == MAP_FAILED ? nullptr : p;
}
// Alternative: madvise(ptr, bytes, MADV_HUGEPAGE) for transparent huge pages (THP)
```

Explicit huge pages (`MAP_HUGETLB`, requiring reserved pages via `vm.nr_hugepages`) are predictable. **Transparent Huge Pages** can introduce latency spikes from background compaction and promotion, depending on kernel version and configuration, so many real-time deployments set `/sys/kernel/mm/transparent_hugepage/enabled` to `madvise` or `never` and use explicit huge pages where needed. Measure on your target.

#### NUMA

On multi-socket or multi-cluster systems, memory attached to another node is slower to access. Linux uses a **first-touch** policy: a page is placed on the node of the thread that first writes it. Initialize data in the same threads (or on the same node) that will process it:

```cpp
// Allocate uninitialized, then first-touch in parallel with the same schedule used for processing
std::unique_ptr<float[]> a(new float[n]);          // not value-initialized
#pragma omp parallel for schedule(static)
for (long i = 0; i < static_cast<long>(n); ++i) a[i] = 0.0f;
```

Tools: `numactl --cpunodebind=0 --membind=0 ./app`, `numastat`, `lstopo` (hwloc).

### Multi-Core Behavior: Coherence and False Sharing

Cores keep private L1/L2 caches coherent through a protocol (MESI and variants). **False sharing** occurs when independent variables written by different cores share one cache line. Each write invalidates the line in the other core's cache, so the line ping-pongs even though no data is logically shared.

```cpp
#include <atomic>
#include <cstdint>
#include <new>

// BAD: counters for different threads packed into the same line(s)
struct PackedCounters { std::atomic<std::uint64_t> c[8]; };

// GOOD: one cache line per counter
struct alignas(64) PaddedCounter { std::atomic<std::uint64_t> v{0}; };
PaddedCounter counters[8];
```

`std::hardware_destructive_interference_size` (from `<new>`, C++17) provides the recommended padding size, but some compilers warn about using it in headers because the value is ABI-sensitive. A fixed constant such as 64 (or 128 on some platforms) is a common practical choice.

**Diagnosing:** `perf c2c` identifies cache lines with cross-core contention:

```bash
perf c2c record -g -- ./my_node
perf c2c report --stdio
```

#### Example: Cache-Line-Aware SPSC Ring Buffer

A single-producer single-consumer (SPSC) queue is a standard pattern for passing sensor samples from an acquisition thread to a control thread without locks. Separating producer-owned and consumer-owned state onto different cache lines, and caching the opposite index locally, minimizes coherence traffic:

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <type_traits>

template <typename T, std::size_t N>
class SpscRing {
    static_assert((N & (N - 1)) == 0, "N must be a power of two");
    static_assert(std::is_trivially_copyable_v<T>, "T must be trivially copyable");
    static constexpr std::size_t kLine = 64;

public:
    bool push(const T& v) noexcept {                       // producer thread only
        const std::size_t head = prod_.head.load(std::memory_order_relaxed);
        if (head + 1 - prod_.tail_cache > N) {             // looks full: refresh cached tail
            prod_.tail_cache = cons_.tail.load(std::memory_order_acquire);
            if (head + 1 - prod_.tail_cache > N) return false;
        }
        buf_[head & (N - 1)] = v;
        prod_.head.store(head + 1, std::memory_order_release);
        return true;
    }

    bool pop(T& out) noexcept {                            // consumer thread only
        const std::size_t tail = cons_.tail.load(std::memory_order_relaxed);
        if (tail == cons_.head_cache) {                    // looks empty: refresh cached head
            cons_.head_cache = prod_.head.load(std::memory_order_acquire);
            if (tail == cons_.head_cache) return false;
        }
        out = buf_[tail & (N - 1)];
        cons_.tail.store(tail + 1, std::memory_order_release);
        return true;
    }

private:
    struct alignas(kLine) Producer { std::atomic<std::size_t> head{0}; std::size_t tail_cache{0}; };
    struct alignas(kLine) Consumer { std::atomic<std::size_t> tail{0}; std::size_t head_cache{0}; };

    Producer prod_;
    Consumer cons_;
    alignas(kLine) std::array<T, N> buf_;
};
```

The indices increase monotonically (unsigned wraparound is well defined) and are masked on access. Each side touches the other side's line only when its cached view suggests the queue is full or empty, which keeps the common path free of cross-core cache traffic.

#### Thread and Core Placement

- Pin latency-critical threads to dedicated cores (`pthread_setaffinity_np`, `taskset`, cpusets), and keep non-real-time work off them.
- Kernel boot options such as `isolcpus`, `nohz_full`, and `rcu_nocbs`, together with IRQ affinity tuning and a PREEMPT_RT kernel, further reduce interference. Exact effects vary by kernel version and configuration.
- Hyper-threading siblings share L1/L2 and execution resources. Leave the sibling of a critical core idle or disable SMT when determinism is more important than throughput.
- Keep communicating threads on cores that share a cache level (same cluster or CCX) when throughput matters, and on separate cores when isolation matters.

### Shared-Cache Interference and Partitioning

On a SoC running perception (large, bandwidth-hungry) alongside control (small, latency-critical), the heavy task can evict the control task's data from the shared LLC and saturate DRAM bandwidth. Mitigations:

- **Hardware cache partitioning**: Intel Resource Director Technology (Cache Allocation Technology) and AMD QoS expose LLC way partitioning, and Arm MPAM serves a similar role on supporting hardware. On Linux this is typically exposed through the `resctrl` filesystem. Support depends on the CPU, kernel, and firmware.
- **Memory bandwidth throttling** (for example Intel MBA) caps the noisy neighbor.
- **Page coloring** is a software technique that assigns physical pages so tasks map to disjoint cache sets. It requires OS or hypervisor support.
- **Reducing the aggressor's footprint**: tile the perception kernels, use non-temporal stores for outputs, and lower its frame rate or resolution when allowed.

```bash
# Check support, then partition L3 between a control group and everything else
grep -o 'cat_l3' /proc/cpuinfo | head -1
mount -t resctrl resctrl /sys/fs/resctrl
cat /sys/fs/resctrl/schemata                       # shows cache ids and mask width

mkdir /sys/fs/resctrl/control
echo "L3:0=00f" > /sys/fs/resctrl/control/schemata    # reserve 4 ways on cache id 0 (hex mask, contiguous bits)
echo <control_pid> > /sys/fs/resctrl/control/tasks    # tasks file accepts thread IDs
```

Mask width, cache ids, and the syntax for multi-socket systems depend on the hardware. Read `schemata` first and adapt.

**Worst-case execution time (WCET):** caches make WCET analysis difficult because execution time depends on cache state. In practice, teams combine (a) measurement-based testing under cold-cache and high-interference conditions, (b) partitioning or isolation, and (c) conservative margins on the loop period. Where analyzability is paramount, microcontrollers without data caches or with locked/tightly coupled memory are often used.

### Embedded Targets: DMA Coherency on Cortex-M7

On Cortex-M7 parts with the data cache enabled, DMA engines access SRAM directly and are not automatically coherent with the CPU cache. Without cache maintenance, the CPU may read stale data after a DMA receive, or DMA may send stale data after a CPU write. Typical rules:

- Align DMA buffers to the 32-byte cache line and size them in multiples of 32 bytes, so maintenance operations do not affect neighboring variables.
- **Clean** (write back) the buffer before a DMA transmit. **Invalidate** it after a DMA receive completes.
- Alternatively, place DMA buffers in a region configured as non-cacheable by the MPU, or use TCM memory, trading CPU access speed for simplicity.

```c
#include "core_cm7.h"   /* CMSIS */

#define CACHE_LINE 32U
__attribute__((aligned(CACHE_LINE))) static uint8_t imu_rx[256];
__attribute__((aligned(CACHE_LINE))) static uint8_t cmd_tx[64];

void send_command(void) {
    build_command(cmd_tx);
    SCB_CleanDCache_by_Addr((uint32_t *)cmd_tx, sizeof cmd_tx);     /* CPU -> memory before DMA reads */
    start_dma_tx(cmd_tx, sizeof cmd_tx);
}

void on_imu_dma_complete(void) {
    SCB_InvalidateDCache_by_Addr((uint32_t *)imu_rx, sizeof imu_rx); /* discard stale lines before CPU reads */
    parse_imu(imu_rx);
}
```

Memory-mapped peripheral registers must be mapped as device or non-cacheable memory, and the MPU configuration should be reviewed whenever the data cache is enabled. On Linux-based embedded systems, drivers and DMA-BUF frameworks handle coherency, but zero-copy camera pipelines still require the correct buffer-sharing APIs.

### CPU–GPU Shared Memory on SoCs

On integrated platforms such as Jetson-class SoCs, CPU and GPU share the same physical DRAM, so unnecessary host-to-device copies can often be avoided with pinned/mapped or managed memory (for example `cudaHostAlloc` with mapped flags, or `cudaMallocManaged`). Caching behavior of such regions on the CPU and GPU side differs by device generation and allocation type, and some mappings are uncached or write-combined on the CPU side, making CPU-side read-modify-write access slow [Unverified; version- and hardware-dependent]. Check the platform's CUDA and memory documentation, then benchmark both a copy-based and a zero-copy implementation for your actual access pattern. Use GPU profilers (Nsight Systems, Nsight Compute) to look at memory throughput on the device side.

### Vectorization and Cache Interaction

SIMD units process 16–64 bytes per instruction, so they consume bandwidth quickly and amplify layout problems.

- Prefer SoA or AoSoA so vector loads are contiguous. Gathers are slower than contiguous loads.
- Align hot buffers to the vector width (or the cache line), and communicate this to the compiler (`alignas`, `std::assume_aligned`).
- Use `__restrict` where pointers genuinely do not alias, so the compiler can vectorize and avoid reloads.
- Verify auto-vectorization with compiler reports (for example `-fopt-info-vec` on GCC, `-Rpass=loop-vectorize` on Clang).

### Worked Example: Point Cloud Transform

This benchmark compares AoS and SoA layouts for applying a rigid-body transform to a LiDAR point cloud.

**Example**

```cpp
// bench.cpp
// Build: g++ -O3 -march=native -std=c++20 bench.cpp -lbenchmark -lpthread -o bench
#include <benchmark/benchmark.h>
#include <cstdint>
#include <random>
#include <vector>

struct PointAoS {
    float x, y, z;
    float intensity;
    double timestamp;
    std::uint16_t ring;
};
static_assert(sizeof(PointAoS) == 32, "unexpected padding");

struct CloudSoA {
    std::vector<float> x, y, z, intensity;
    std::vector<double> timestamp;
    std::vector<std::uint16_t> ring;
    explicit CloudSoA(std::size_t n)
        : x(n), y(n), z(n), intensity(n), timestamp(n), ring(n) {}
};

// Rotation about z by 0.01 rad plus a small translation (avoids denormals during repeated application)
constexpr float c = 0.99995f, s = 0.0099998f;
constexpr float R[9] = { c, -s, 0.f,  s, c, 0.f,  0.f, 0.f, 1.f };
constexpr float t[3] = { 0.001f, 0.f, 0.f };

static void BM_AoS(benchmark::State& state) {
    const auto n = static_cast<std::size_t>(state.range(0));
    std::vector<PointAoS> pts(n);
    std::mt19937 rng(42);
    std::uniform_real_distribution<float> d(-50.f, 50.f);
    for (auto& p : pts) { p.x = d(rng); p.y = d(rng); p.z = d(rng); }

    for (auto _ : state) {
        for (auto& p : pts) {
            const float x = p.x, y = p.y, z = p.z;
            p.x = R[0]*x + R[1]*y + R[2]*z + t[0];
            p.y = R[3]*x + R[4]*y + R[5]*z + t[1];
            p.z = R[6]*x + R[7]*y + R[8]*z + t[2];
        }
        benchmark::ClobberMemory();
    }
    state.SetBytesProcessed(state.iterations() * static_cast<std::int64_t>(n) * 24);  // useful bytes
}

static void BM_SoA(benchmark::State& state) {
    const auto n = static_cast<std::size_t>(state.range(0));
    CloudSoA c_(n);
    std::mt19937 rng(42);
    std::uniform_real_distribution<float> d(-50.f, 50.f);
    for (std::size_t i = 0; i < n; ++i) { c_.x[i] = d(rng); c_.y[i] = d(rng); c_.z[i] = d(rng); }

    float* __restrict xs = c_.x.data();
    float* __restrict ys = c_.y.data();
    float* __restrict zs = c_.z.data();
    for (auto _ : state) {
        for (std::size_t i = 0; i < n; ++i) {
            const float x = xs[i], y = ys[i], z = zs[i];
            xs[i] = R[0]*x + R[1]*y + R[2]*z + t[0];
            ys[i] = R[3]*x + R[4]*y + R[5]*z + t[1];
            zs[i] = R[6]*x + R[7]*y + R[8]*z + t[2];
        }
        benchmark::ClobberMemory();
    }
    state.SetBytesProcessed(state.iterations() * static_cast<std::int64_t>(n) * 24);
}

BENCHMARK(BM_AoS)->RangeMultiplier(8)->Range(1 << 10, 1 << 24);
BENCHMARK(BM_SoA)->RangeMultiplier(8)->Range(1 << 10, 1 << 24);
BENCHMARK_MAIN();
```

**Running and profiling**

```bash
sudo cpupower frequency-set -g performance
taskset -c 2 ./bench --benchmark_repetitions=10 --benchmark_report_aggregates_only=true

perf stat -e cycles,instructions,L1-dcache-load-misses,LLC-load-misses \
    -- taskset -c 2 ./bench --benchmark_filter='BM_AoS/16777216'
perf stat -e cycles,instructions,L1-dcache-load-misses,LLC-load-misses \
    -- taskset -c 2 ./bench --benchmark_filter='BM_SoA/16777216'
```

**Output**

The following table shows the *expected shape* of the results, not measured numbers. Actual figures depend on the CPU, memory configuration, compiler, and flags.

| Point count | Working set (AoS / SoA, xyz only) | Expected behavior |
| --- | --- | --- |
| 1 Ki – 8 Ki | Fits in L1/L2 | Little difference between layouts, since both are compute- or L1-bound. SoA may still gain from cleaner vectorization. |
| 512 Ki – 4 Mi | Exceeds L2 and approaches or exceeds L3 | Layout differences emerge as bandwidth becomes the bottleneck. |
| 16 Mi | Far exceeds LLC (about 512 MiB AoS vs. about 192 MiB of xyz arrays) | DRAM-bound. Per the roofline calculation, SoA moves about 2.7× less data per point, so an upper bound of that order on the speedup applies [Inference: realized gains are typically lower]. LLC-miss counts per point should drop accordingly. |

**Conclusion of the example:** the layout alone changes the bytes moved per useful byte. Confirm the hypothesis with counters (miss counts and effective GB/s), not just wall time.

### Common Pitfalls

- **Optimizing without a baseline.** Microbenchmarks that fit in L1 do not predict behavior with realistic working sets and concurrent tasks.
- **Measuring only averages.** Real-time failures live in the tail. Record p99.9 and max, and test with cold caches and competing load.
- **Premature SoA conversion.** If code accesses whole objects randomly, SoA can increase the number of cache lines touched per object.
- **Ignoring write traffic.** Write-allocate caches read a line before writing it, and dirty lines must be written back, so stores cost bandwidth too.
- **Padding everything to 64 bytes.** Over-padding wastes cache capacity. Pad only contended, independently written data.
- **Assuming `reserve` or preallocation survives container reuse patterns.** Verify with allocation tracking that no hidden reallocation occurs in steady state.
- **Relying on THP or `malloc` defaults for real-time determinism.** Defaults vary across distributions and kernel versions, so test on the deployment image.
- **Hidden allocations** from `std::string`, `std::function`, exceptions, logging frameworks, and middleware serialization in the real-time path.
- **Forgetting DMA coherency** on MCUs with data caches (stale reads are intermittent and hard to debug).
- **Locking too much memory** with `mlockall` plus many large thread stacks, leading to OOM conditions.
- **Treating tool output as universal truth.** Counter semantics, simulator models, and sanitizer overheads differ across CPUs and versions.

### Optimization Checklist

| Symptom | Likely cause | Diagnostic | Typical remedy |
| --- | --- | --- | --- |
| Low IPC, high LLC MPKI on large arrays | Bandwidth/capacity-bound streaming | `perf stat`, roofline estimate, STREAM comparison | SoA, smaller types, tiling, fuse passes over data |
| Slow tree/graph/list traversal | Pointer chasing | `perf record` on cache-misses, `perf mem` | Contiguous arrays with index links, flat hash maps |
| Occasional multi-millisecond spikes | Page faults, allocator locks, THP compaction | Fault counters, `perf record -e page-faults`, tracing | `mlockall`, prefault, arenas, huge-page policy |
| Throughput drops when adding threads | False sharing or atomic contention | `perf c2c` | Pad and align, per-thread accumulators, SPSC queues |
| Control loop jitter only when perception runs | Shared LLC and DRAM interference | Run with and without the aggressor; resctrl and bandwidth counters | Cache partitioning, bandwidth limits, core isolation |
| Performance cliffs at power-of-two image widths | Cache-set conflict misses | Vary the width and compare miss counters | Pad row pitch |
| Memory grows over days | Leak or fragmentation | `VmRSS` trend, heaptrack/massif | Pools and arenas, fix ownership bugs, allocator choice |
| Corrupt or stale sensor data on MCU | DMA/cache incoherence | Disable the D-cache as an experiment | Clean/invalidate, non-cacheable MPU region, aligned buffers |
| High message-passing CPU cost | Copies and serialization of large messages | Profile middleware, `ros2 topic bw` | Intra-process transport, loaned messages, shared-memory transport |

**Key Points**

- Memory access cost is dominated by cache hits versus misses. DRAM is about two orders of magnitude slower than L1.
- Measure first (`perf stat`, `perf c2c`, Cachegrind, heap profilers) and classify the problem as capacity, conflict, latency (pointer chasing), coherence, TLB/page-fault, or interference.
- Data layout is the highest-leverage optimization: SoA or AoSoA for field-wise loops, hot/cold splitting, small types, and index-based structures instead of pointer-linked ones.
- Access order matters: unit-stride inner loops, tiling, padded pitches, and tiled or Morton layouts for spatial grids.
- Real-time robotics requires deterministic latency: preallocate, lock and prefault memory, avoid allocation and blocking calls in control loops, and verify with fault counters and allocation guards.
- Multi-core designs must avoid false sharing and consider core pinning, SMT siblings, and shared-cache partitioning.
- Embedded targets add DMA coherency, tightly coupled memory, and sometimes no caches at all, which changes the optimization strategy.
- Behavior varies by CPU, kernel, compiler, allocator, and middleware version, so always validate on the target hardware with realistic workloads.

**Conclusion**

Effective memory and cache optimization is an iterative, measurement-driven process: establish a baseline with hardware counters, identify the specific class of memory problem, apply the matching layout, access-pattern, allocation, or placement technique, and re-measure with realistic working sets and tail-latency metrics. In robotics and automation systems, the goal extends beyond raw speed to predictable timing, so the best designs combine cache-aware data structures with deterministic allocation, isolated cores, and regression benchmarks that guard against performance drift.

**Related Topics**

- CPU hardware performance counters and top-down microarchitecture analysis
- Real-time Linux (PREEMPT_RT), scheduling policies, and latency measurement tools
- Lock-free data structures and memory ordering (C++ atomics)
- SIMD programming (SSE/AVX/NEON) and compiler auto-vectorization reports
- Custom allocators, memory pools, and `std::pmr` design patterns
- Zero-copy transports and shared memory in ROS 2 and DDS middleware
- Data-oriented design and entity-component-system architectures for robotics software
- GPU memory hierarchy, unified memory, and CUDA profiling on embedded SoCs
- Worst-case execution time analysis for cached and uncached processors
- Memory-safe and static-allocation embedded coding practices (MISRA, AUTOSAR guidelines)
- Continuous performance regression testing in CI pipelines