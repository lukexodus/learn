## Memory Hierarchy and Bandwidth

### Overview

Every robotic system is ultimately a set of processes that move data between sensors, memory, compute units, and actuators under timing constraints. A camera frame, a LiDAR sweep, a neural-network weight tensor, or a control-loop state vector must sit somewhere in memory before an arithmetic unit can operate on it. The **memory hierarchy** is the layered arrangement of storage technologies (registers, caches, DRAM, and non-volatile storage) that trades capacity against speed, cost, and energy. **Bandwidth** is the sustained rate (bytes per second) at which data can be moved across a given level or link.

Modern processors can perform arithmetic far faster than DRAM can deliver operands, so many robotics workloads (dense perception, point-cloud processing, SLAM back-ends, neural inference) are limited by memory rather than by compute. Understanding the hierarchy is therefore a prerequisite for choosing a compute platform, sizing a perception pipeline, and guaranteeing real-time behavior.

**Key Points**

- Performance is governed by *where* data lives when it is needed, not only by how many operations are executed.
- Latency (time to first byte) and bandwidth (bytes per second) are different limits; a design can be bound by either.
- On robot SoCs, CPU cores, GPU, DLA/NPU, ISP, and DMA engines usually share one DRAM pool, so bandwidth is a *shared budget*.
- Real-time determinism depends on controlling cache and DRAM interference, not just CPU scheduling.
- Numbers below are typical, order-of-magnitude values. Actual figures vary by silicon, board design, firmware, kernel, and compiler, and should be measured on the target.

### Principle of Locality

Hierarchies work because programs exhibit locality:

- **Temporal locality**: a recently used item is likely to be used again soon (a loop counter, a Kalman filter state matrix, a PID gain).
- **Spatial locality**: items near a recently used address are likely to be used soon (scanning an image row, iterating over an array of points).

Caches exploit both: they keep recently used lines (temporal) and fetch whole cache lines, typically 64 bytes on x86 and Arm Cortex-A class cores (spatial). Cortex-M7 uses 32-byte lines; some cores (for example Apple M-series) use 128-byte lines.

### Levels of the Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="sans-serif">
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Memory Hierarchy Pyramid (svg_diagram)</text>
<text x="500" y="46" font-size="12" font-weight="bold" fill="#111">Typical capacity</text>
<text x="630" y="46" font-size="12" font-weight="bold" fill="#111">Typical latency</text>
<rect x="190" y="56" width="120" height="52" fill="#ffe0e0" stroke="#444" />
<text x="250" y="87" font-size="14" text-anchor="middle" fill="#111">Registers</text>
<text x="500" y="87" font-size="12" fill="#111">~1 KB (register file)</text>
<text x="630" y="87" font-size="12" fill="#111">&lt; 1 ns</text>
<rect x="155" y="114" width="190" height="52" fill="#ffedd5" stroke="#444" />
<text x="250" y="145" font-size="14" text-anchor="middle" fill="#111">L1 cache / TCM</text>
<text x="500" y="145" font-size="12" fill="#111">16-64 KB per core</text>
<text x="630" y="145" font-size="12" fill="#111">~1 ns</text>
<rect x="120" y="172" width="260" height="52" fill="#fef9c3" stroke="#444" />
<text x="250" y="203" font-size="14" text-anchor="middle" fill="#111">L2 cache</text>
<text x="500" y="203" font-size="12" fill="#111">256 KB - 2 MB</text>
<text x="630" y="203" font-size="12" fill="#111">~3-5 ns</text>
<rect x="85" y="230" width="330" height="52" fill="#dcfce7" stroke="#444" />
<text x="250" y="261" font-size="14" text-anchor="middle" fill="#111">L3 / system-level cache</text>
<text x="500" y="261" font-size="12" fill="#111">2 - 64 MB shared</text>
<text x="630" y="261" font-size="12" fill="#111">~10-20 ns</text>
<rect x="50" y="288" width="400" height="52" fill="#dbeafe" stroke="#444" />
<text x="250" y="319" font-size="14" text-anchor="middle" fill="#111">Main memory (DRAM)</text>
<text x="500" y="319" font-size="12" fill="#111">1 - 128 GB</text>
<text x="630" y="319" font-size="12" fill="#111">~60-120 ns</text>
<rect x="15" y="346" width="470" height="52" fill="#ede9fe" stroke="#444" />
<text x="250" y="377" font-size="14" text-anchor="middle" fill="#111">Storage (NVMe / eMMC / SD)</text>
<text x="500" y="377" font-size="12" fill="#111">32 GB - several TB</text>
<text x="630" y="377" font-size="12" fill="#111">~10 us - ms</text>

<text x="15" y="422" font-size="12" fill="#111">Up: faster, smaller, higher cost and energy per byte moved. Down: slower, larger, cheaper.</text>

</svg>

The table below summarizes each level. All values are approximate, platform-dependent ranges.

| Level | Typical capacity | Latency (order of magnitude) | Bandwidth (per core or link) | Managed by |
| --- | --- | --- | --- | --- |
| Registers | ~1 KB | 0-1 cycle | Several operands per cycle | Compiler |
| L1 cache | 16-64 KB | 3-5 cycles (~1 ns) | Hundreds of GB/s per core | Hardware |
| L2 cache | 256 KB-2 MB | 10-14 cycles | Tens to ~100+ GB/s | Hardware |
| L3 / SLC | 2-64 MB | 30-60 cycles | Tens of GB/s aggregate | Hardware |
| DRAM | 1-128 GB | 60-120 ns | 10-300 GB/s (platform-dependent) | OS + memory controller |
| NVMe SSD | 128 GB-TB | 10-100 us | 3-7 GB/s sequential (PCIe Gen3/Gen4 x4) | OS + driver |
| eMMC 5.1 | 16-256 GB | 100s of us | ~250-400 MB/s | OS + driver |
| SD card (UHS-I) | 16 GB-1 TB | ms | up to ~100 MB/s | OS + driver |

**Energy matters as well as time.** Published 45 nm estimates (Horowitz, ISSCC 2014) put a 32-bit DRAM read at roughly 640 pJ, an 8 KB SRAM read at about 5 pJ, and a 32-bit floating-point add at under 1 pJ. The ratios (not the absolute values, which shrink with newer process nodes) explain why minimizing DRAM traffic is the most effective way to cut power on battery-powered robots.

### Cache Organization

**Structure.** A cache is divided into *sets*, each containing *ways*. An address is split into tag, set index, and line offset:

$$\text{sets} = \frac{\text{cache size}}{\text{line size} \times \text{associativity}}$$

For a 32 KB, 8-way L1 with 64-byte lines: $32768 / (64 \times 8) = 64$ sets.

**Key mechanisms**

- **Associativity**: direct-mapped (1-way), set-associative (typical 4-16 ways), or fully associative (typical for small TLBs). Higher associativity reduces conflict misses.
- **Replacement policy**: LRU or pseudo-LRU approximations, random, or re-reference-interval variants. Real-time cores often prefer simpler, more predictable policies (some safety-oriented cores offer round-robin/random replacement or cache locking).
- **Write policy**: *write-back* (dirty lines written on eviction) is common on application cores; *write-through* is sometimes used on microcontrollers for simpler coherence with DMA. Most write-back caches also use *write-allocate*, so a store miss first reads the line, which adds hidden read traffic.
- **Inclusion**: inclusive, exclusive, or non-inclusive last-level caches affect effective capacity and back-invalidation behavior.
- **The three Cs of misses**: compulsory (first touch), capacity (working set exceeds cache), conflict (too many lines map to one set). Multicore adds a fourth, *coherence* misses.
- **Hardware prefetchers**: detect sequential or strided streams and fetch lines ahead of use. They help regular access (image rows, dense arrays) and do nothing for pointer chasing.
- **TLB (Translation Lookaside Buffer)**: caches virtual-to-physical page translations. A TLB miss triggers a page-table walk, which itself accesses memory. Large working sets with 4 KB pages can suffer TLB misses even when cache hits would otherwise occur; huge pages (2 MB / 1 GB) mitigate this.
- **Cache coherence**: on multicore CPUs, protocols such as MESI/MOESI keep per-core caches consistent. Coherence traffic and *false sharing* (two cores modifying different variables in the same cache line) can silently destroy performance.

**Average Memory Access Time (AMAT)** for a multi-level hierarchy, where $m_i$ is the local miss rate of level $i$:

$$\text{AMAT} = t_{L1} + m_{L1}\left(t_{L2} + m_{L2}\left(t_{L3} + m_{L3}\,t_{DRAM}\right)\right)$$

**Example**

Assume $t_{L1}=1$ ns, $m_{L1}=5\%$, $t_{L2}=4$ ns, $m_{L2}=30\%$, $t_{L3}=15$ ns, $m_{L3}=40\%$, $t_{DRAM}=90$ ns:

$$\text{AMAT} = 1 + 0.05\,(4 + 0.3\,(15 + 0.4 \times 90)) = 1 + 0.05\,(4 + 15.3) \approx 1.97\ \text{ns}$$

Doubling the L1 miss rate to 10% raises AMAT to about 2.93 ns, a roughly 49% increase, from a change that looks small in a miss-rate counter.

### Main Memory Technologies

**Theoretical peak bandwidth** of a DRAM interface:

$$BW_{peak} = f_{transfer} \times \frac{W_{bus}}{8}$$

where $f_{transfer}$ is the data rate in mega-transfers per second (MT/s) and $W_{bus}$ is the total bus width in bits. The result is in MB/s.

| Technology | Typical use in robotics | Example configuration | Peak bandwidth |
| --- | --- | --- | --- |
| DDR4 | Industrial PCs, x86 controllers | DDR4-3200, 64-bit channel | 25.6 GB/s per channel |
| DDR5 | Newer industrial PCs, edge servers | DDR5-4800, 64-bit channel | 38.4 GB/s per channel |
| LPDDR4X | Low-power Arm SBCs and SoMs | LPDDR4X-4266, 32-bit | ~17 GB/s |
| LPDDR5 | Embedded AI modules | LPDDR5-6400, 128-bit | 102.4 GB/s |
| LPDDR5 (wide) | High-end embedded AI modules | LPDDR5-6400, 256-bit | 204.8 GB/s |
| GDDR6 | Discrete GPUs | 14 Gbps/pin, 256-bit | 448 GB/s |
| HBM2e | Data-center GPUs, large FPGAs | ~3.2 Gbps/pin, 1024-bit per stack | ~410 GB/s per stack |
| HBM3 | Data-center accelerators | 6.4 Gbps/pin, 1024-bit per stack | ~819 GB/s per stack |

**Worked example.** An LPDDR5-6400 interface with a 128-bit bus: $6400 \times 128/8 = 102{,}400$ MB/s $= 102.4$ GB/s. Vendor-published figures for embedded AI modules follow this arithmetic (for example, 128-bit LPDDR5 modules around 102 GB/s and 256-bit modules around 205 GB/s). Newer modules with LPDDR5X exist with higher published figures; treat any specific number as [Unverified] until checked against the current vendor datasheet.

**Sustained vs. peak.** Achievable bandwidth is lower than the theoretical peak because of refresh cycles, bank conflicts, row-buffer misses, read/write bus turnaround, and controller arbitration. Well-tuned streaming kernels commonly reach a majority of peak, roughly 60-90% depending on platform and access pattern [Inference; measure on the target]. Random small accesses achieve a small fraction of that.

**DRAM access behavior worth knowing**

- DRAM is organized in channels, ranks, banks, and rows. Accessing an already-open row (*row-buffer hit*) is much faster than opening a new one.
- Sequential access streams through open rows and interleaves across banks, approaching peak bandwidth.
- Random access repeatedly opens and closes rows, so effective bandwidth can drop by an order of magnitude.
- Populating all available memory channels matters: a single DIMM on a dual-channel industrial PC can halve peak bandwidth.

### Bandwidth versus Latency

Latency and bandwidth are linked by **Little's Law**: the amount of data that must be in flight to sustain a given bandwidth is

$$N_{bytes\ in\ flight} = BW \times t_{latency}$$

**Example.** To sustain 100 GB/s at 100 ns latency, about $100 \times 10^{9} \times 100 \times 10^{-9} = 10{,}000$ bytes must be outstanding, roughly 156 cache lines of 64 bytes. A single CPU core has only a limited number of outstanding misses (its line-fill buffers, often around 10-20 [Inference; core-dependent]), so *one core cannot saturate DRAM*. Saturating bandwidth requires many cores, wide SIMD with prefetching, or engines such as GPUs and DMA controllers that keep many requests in flight.

This distinction determines the optimization strategy:

- **Latency-bound** code (pointer chasing, linked lists, tree traversal, hash lookups on large tables) is helped by better locality, smaller data structures, prefetching, and more memory-level parallelism.
- **Bandwidth-bound** code (streaming filters, image processing, elementwise tensor ops, large matrix-vector products) is helped only by moving fewer bytes: compression, lower precision, fusion, tiling, and avoiding copies.

### Memory Architectures of Robotic Compute Platforms

**1. Microcontrollers (real-time control, motor drives, safety MCUs)**

- Memory: on-chip flash (code), SRAM (data), and often *tightly coupled memory* (TCM) with deterministic single-cycle or zero-wait-state access. Cortex-M7 parts such as the STM32H7 family provide instruction TCM (ITCM), data TCM (DTCM), and larger AXI SRAM, with small L1 caches (commonly 16 KB each for instructions and data).
- Flash execution incurs wait states at high clock rates; hot control loops are often placed in ITCM/RAM.
- No virtual memory (an MPU provides region protection), so timing is far more predictable.
- DMA peripherals (ADC, SPI, UART, Ethernet) write to SRAM independently of the CPU. If the D-cache is enabled, software must maintain coherence.

**Example: DMA buffer coherence on Cortex-M7**

```c
#include "core_cm7.h"   /* CMSIS */

/* 32-byte alignment = cache-line size; also pad length to a multiple of 32 */
__attribute__((aligned(32))) static uint8_t adc_buf[512];

void start_adc_dma(void) {
    /* Make sure no stale dirty lines overlap the buffer before DMA writes it */
    SCB_CleanInvalidateDCache_by_Addr((uint32_t *)adc_buf, sizeof adc_buf);
    /* ... start DMA ... */
}

void adc_dma_complete_cb(void) {
    /* DMA wrote to RAM behind the cache: discard stale cached copy before reading */
    SCB_InvalidateDCache_by_Addr((uint32_t *)adc_buf, sizeof adc_buf);
    process(adc_buf);
}

/* CPU -> peripheral direction: flush CPU writes to RAM before DMA reads them */
void send_via_dma(void) {
    fill_tx_buffer(tx_buf);
    SCB_CleanDCache_by_Addr((uint32_t *)tx_buf, sizeof tx_buf);
    /* ... start DMA ... */
}
```

An alternative is to place DMA buffers in a non-cacheable MPU region, trading CPU access speed for simplicity.

**2. Application SoCs with unified memory (Arm-based edge AI modules, SBCs)**

- CPU cluster, integrated GPU, AI accelerators (NPU/DLA), ISP, video encoders/decoders, and display engines all access one LPDDR pool through a shared memory controller.
- Advantages: zero-copy sharing between CPU and accelerators is possible (no PCIe transfer), and no duplicate buffers.
- Constraint: the bandwidth in the DRAM table above is the budget for *all* agents combined. A GPU running inference can starve a CPU control thread of bandwidth.
- Cache coherence between CPU and GPU/accelerator differs by SoC generation and by allocation type (pinned, managed, mapped). Consult the vendor's memory-management documentation for the exact behavior; it changes between generations.

```mermaid
flowchart LR
    CAM["Camera sensors (MIPI CSI)"] -->|"DMA write"| ISP["ISP / capture engine"]
    ISP -->|"frames"| DRAM[("Shared LPDDR DRAM")]
    LIDAR["LiDAR (Ethernet UDP)"] -->|"NIC DMA"| DRAM
    DRAM <-->|"cache-coherent access"| CPU["CPU cluster + L2/L3"]
    DRAM <-->|"tensors, weights"| GPU["Integrated GPU"]
    DRAM <-->|"tensors, weights"| DLA["DLA / NPU"]
    DRAM -->|"frames"| ENC["Video encoder"]
    MC["Memory controller: arbitration and QoS"] --- DRAM
```

**3. Discrete GPU + host CPU (x86 industrial PC, workstation-class robots)**

- Two memory domains: host DDR (tens of GB/s) and device GDDR/HBM (hundreds of GB/s to multiple TB/s).
- The link between them is PCIe. Approximate one-direction bandwidth: PCIe 3.0 x16 is about 15.75 GB/s and PCIe 4.0 x16 about 31.5 GB/s (theoretical, after 128b/130b encoding). This is far below device memory bandwidth, so frequent host-device copies dominate latency.
- Mitigations: pinned (page-locked) host memory, asynchronous copies overlapped with kernels, keeping intermediate tensors on-device, and GPU-side preprocessing.

**4. SoC-FPGA (Zynq-class, Versal-class)**

- Programmable-logic memory: BRAM/URAM blocks give deterministic, high-bandwidth on-chip storage. Larger devices may include HBM.
- The processing system and programmable logic share external DDR through AXI ports. On Zynq UltraScale+ MPSoC, high-performance ports are non-coherent, while coherent ports (HPC/ACP) trade throughput for automatic coherence with CPU caches. Choose per data flow.
- Typical pattern: stream sensor data through logic with line buffers in BRAM (image filters, stereo matching), and only write results to DRAM, minimizing external traffic.

**5. Industrial x86 controllers**

- Multi-level caches with a large shared L3, multi-channel DDR4/DDR5, optional ECC.
- NUMA appears on multi-socket systems: memory attached to a remote socket has higher latency. Pin threads and allocate memory locally (`numactl`, `set_mempolicy`).

### The Roofline Model

The **Roofline model** relates achievable performance to *arithmetic intensity* $I$, defined as floating-point (or integer) operations executed per byte moved to or from DRAM. With peak compute $P_{peak}$ (ops/s) and sustained memory bandwidth $BW$ (bytes/s):

$$P_{attainable} = \min\left(P_{peak},\; I \times BW\right)$$

The **ridge point** $I_{ridge} = P_{peak}/BW$ separates memory-bound kernels ($I < I_{ridge}$) from compute-bound kernels ($I > I_{ridge}$).

**Example.** A platform with 5 TFLOP/s of FP16 peak and 100 GB/s sustained bandwidth has $I_{ridge} = 5\times10^{12} / 10^{11} = 50$ FLOP/byte.

- A ReLU on FP16 tensors performs about 1 operation per 4 bytes moved (2 read + 2 written), so $I = 0.25$. Attainable performance is $0.25 \times 100$ GB/s $= 25$ GFLOP/s, or 0.5% of peak.
- A large convolution layer with high channel counts can have intensity in the hundreds of FLOP/byte and can approach compute-bound.

**Consequences for perception pipelines**

- *Layer fusion* (combining convolution + bias + activation into one kernel) removes intermediate round trips to DRAM and raises intensity. Inference compilers such as TensorRT and TVM perform this.
- *Quantization* (FP32 to FP16 to INT8) reduces bytes per element and doubles or quadruples effective bandwidth.
- *Batching* raises intensity for weight-dominated layers: weights are read once per batch instead of once per frame.

### Bandwidth Budgeting for a Robot Perception Stack

Before selecting hardware, estimate the DRAM traffic the software will generate. Payload rates are easy to compute; the *multiplier* (how many times each byte is read or written as it passes through stages) is what surprises teams.

**Source payload rates**

- One 1920x1080 RGB (8-bit) camera at 30 fps: $1920 \times 1080 \times 3 \times 30 = 186.6$ MB/s.
- Six such cameras: about 1.12 GB/s of ingest alone.
- A 128-beam spinning LiDAR producing roughly 2.6 million points per second at 16 bytes per point (x, y, z, intensity as float32): about 41.6 MB/s.

**Example: budget calculator**

```python
GB = 1e9

def budget(cameras=6, fps=30, src=(1920, 1080, 3), net_in=(640, 640, 3),
           weight_bytes=50e6, batch=6, act_bytes_per_frame=60e6,
           lidar_points_per_s=2.6e6, lidar_point_bytes=16, lidar_passes=6,
           other_gbps=3.0, peak_gbps=102.4, efficiency=0.70):
    frames_per_s = cameras * fps
    src_frame = src[0] * src[1] * src[2]          # uint8 camera frame
    net_u8    = net_in[0] * net_in[1] * net_in[2]  # resized uint8 tensor
    net_fp16  = net_u8 * 2                         # normalized FP16 tensor

    stages = {
        "camera ingest (DMA write)":  frames_per_s * src_frame,
        "resize/convert (read+write)": frames_per_s * (src_frame + net_u8),
        "normalize to FP16 (r+w)":    frames_per_s * (net_u8 + net_fp16),
        # weights are fetched once per batch; activations are an assumption
        "DNN inference":              frames_per_s * (net_fp16 + act_bytes_per_frame)
                                      + weight_bytes * (frames_per_s / batch),
        "LiDAR pipeline":             lidar_points_per_s * lidar_point_bytes * lidar_passes,
        "planning/SLAM/other":        other_gbps * GB,
    }

    total = sum(stages.values())
    sustained = peak_gbps * efficiency * GB
    for name, b in stages.items():
        print(f"{name:32s} {b / GB:7.2f} GB/s")
    print(f"{'TOTAL':32s} {total / GB:7.2f} GB/s")
    print(f"vs peak {peak_gbps} GB/s: {100 * total / (peak_gbps * GB):.1f}%")
    print(f"vs sustained {peak_gbps * efficiency:.1f} GB/s: {100 * total / sustained:.1f}%")

if __name__ == "__main__":
    budget()
```

**Output** (computed from the assumptions in the code; the activation traffic of 60 MB per frame, the 50 MB weight size, and the 3 GB/s for other tasks are placeholders that should be replaced with profiler measurements)

| Stage | Traffic |
| --- | --- |
| Camera ingest | 1.12 GB/s |
| Resize/convert | 1.34 GB/s |
| Normalize to FP16 | 0.66 GB/s |
| DNN inference (batch of 6) | 12.74 GB/s |
| LiDAR pipeline | 0.25 GB/s |
| Planning/SLAM/other | 3.00 GB/s |
| **Total** | **19.11 GB/s** |

Against a 102.4 GB/s peak this is about 18.7%, and against a 70% sustained figure (71.7 GB/s) about 26.7%. If the network were run per camera without batching, weights would be fetched 180 times per second instead of 30, adding $50\text{ MB} \times 150 = 7.5$ GB/s and raising the total to about 26.6 GB/s. Batching alone recovers that.

**Rules of thumb for budgets**

- Plan for total sustained traffic at or below roughly 50-60% of theoretical peak to leave headroom for burst overlap and worst-case contention [Inference; a design margin, not a standard].
- Add the traffic of *unrelated* tenants (logging, visualization, display, video encoding, network stack).
- Re-run the budget whenever camera count, resolution, model size, or frame rate changes.

### Software Techniques for Cache- and Bandwidth-Efficient Code

**1. Data layout: Array of Structures vs. Structure of Arrays**

When an algorithm touches only some fields, AoS wastes cache capacity and bandwidth on unused fields. PCL's `PointXYZ` and `PointXYZI` types are AoS and padded to 16 bytes for SIMD alignment, so a filter that only reads `z` uses 25% of each fetched 16-byte point.

```cpp
#include <cstddef>
#include <vector>

struct PointAoS { float x, y, z, intensity; };        // 16 bytes per point

struct CloudSoA {                                      // fields stored contiguously
    std::vector<float> x, y, z, intensity;
};

// Reads 16 B of memory traffic per point to use 4 B
std::size_t count_above_aos(const std::vector<PointAoS>& pts, float zmin) {
    std::size_t c = 0;
    for (const auto& p : pts) c += (p.z > zmin);
    return c;
}

// Reads only the 4 B of z per point, and vectorizes cleanly
std::size_t count_above_soa(const CloudSoA& cloud, float zmin) {
    std::size_t c = 0;
    for (float z : cloud.z) c += (z > zmin);
    return c;
}
```

If most algorithms use all fields together (for example, a transform of x, y, z), AoS is fine. A hybrid **AoSoA** (blocks of 8 or 16 points stored SoA inside each block) balances SIMD friendliness and locality.

**2. Loop tiling (blocking)**

Restructure loops so the working set of each inner block fits in L1/L2. This applies to matrix operations in state estimation, image convolutions, and grid-map updates.

**3. Avoid false sharing and align hot data**

```cpp
#include <atomic>
struct alignas(64) PerThreadCounter {   // one cache line per counter
    std::atomic<unsigned long> value{0};
    char pad[64 - sizeof(std::atomic<unsigned long>)];
};
```

**4. Eliminate unnecessary copies**

Each copy of a frame costs one read and one write of its full size. Common sources: serialization between processes, conversion between image types, host-device transfers, and `std::vector` reallocation.

- **In-process**: use ROS 2 *intra-process communication* with composable nodes, publishing `std::unique_ptr` messages so ownership moves instead of copying.
- **Cross-process, zero-copy**: use shared-memory transports (Eclipse iceoryx via Cyclone DDS, Fast DDS Data-Sharing) with *loaned messages*. This requires fixed-size (plain) message types; support depends on the RMW implementation and version, so verify for the chosen middleware.
- **Type adaptation** (ROS 2 REP 2007) lets a publisher and subscriber exchange a custom type (for example, a GPU buffer) without converting to the standard message type.

```cpp
// Loaned-message publish (rclcpp): the middleware provides the buffer.
// Works with zero-copy only if the message type is fixed-size and the RMW supports it;
// otherwise rclcpp falls back to a normal copy.
auto loaned = pub_->borrow_loaned_message();
loaned.get().stamp = now();
fill_payload(loaned.get());              // write directly into transport memory
pub_->publish(std::move(loaned));
```

**5. Reduce bytes**

- Use the narrowest adequate type (uint8 images, FP16/INT8 tensors, 16-bit depth maps, quantized point coordinates).
- Compress data that must be stored or moved off-chip (hardware JPEG or H.264/H.265 for camera logs).
- Process data at the smallest useful resolution or region of interest.

**6. Pre-allocate and pool memory**

Dynamic allocation in a control loop causes unpredictable latency (allocator locks, page faults, fragmentation). Allocate fixed pools at startup and reuse buffers.

**7. Prefetching**

Compilers and hardware prefetchers handle regular access. For irregular but predictable patterns (walking a known sequence of indices), explicit hints can help:

```cpp
for (std::size_t i = 0; i < n; ++i) {
    __builtin_prefetch(&table[idx[i + 16]], /*rw=*/0, /*locality=*/1);  // GCC/Clang
    acc += table[idx[i]];
}
```

The optimal prefetch distance depends on latency and loop body cost; measure before keeping it.

### Real-Time Determinism and Memory Interference

Average performance is not enough for control loops; the *worst-case* execution time (WCET) matters. Memory adds several sources of jitter:

- **Page faults**: first touch of an allocated page, or a page swapped out or reclaimed, incurs a major delay.
- **Cache pollution**: a non-real-time task streaming through memory evicts a control task's lines from shared caches.
- **DRAM contention**: a GPU or DMA engine saturating the controller increases latency for CPU accesses, sometimes severely on shared-memory SoCs.
- **TLB misses and page-table walks** after context switches.
- **Refresh and row-buffer conflicts** in DRAM add small but nonzero variance.
- **ECC scrubbing and correction events** (where ECC is present).

**Mitigations**

```cpp
#include <sys/mman.h>
#include <malloc.h>
#include <cstring>
#include <cstdio>

// Typical Linux real-time process setup (PREEMPT_RT kernels or well-tuned mainline)
bool prepare_realtime_memory() {
    // 1. Lock all current and future pages in RAM: prevents swap-out and reclaim
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { perror("mlockall"); return false; }

    // 2. Stop glibc from returning memory to the OS or using mmap for large blocks
    mallopt(M_TRIM_THRESHOLD, -1);
    mallopt(M_MMAP_MAX, 0);

    // 3. Pre-fault the stack so it is resident before the control loop starts
    constexpr std::size_t kStackPrefault = 512 * 1024;
    volatile unsigned char dummy[kStackPrefault];
    std::memset(const_cast<unsigned char*>(dummy), 0, kStackPrefault);
    return true;
}
// 4. Also pre-allocate and touch (memset) all buffers/pools before the loop begins.
```

Further measures:

- **CPU isolation**: reserve cores for real-time tasks (`isolcpus`, `nohz_full`, `rcu_nocbs`, cgroup cpusets) and pin threads to them.
- **Huge pages**: reduce TLB pressure for large buffers.
- **Cache partitioning**: Intel RDT (Cache Allocation Technology for L3 ways, Memory Bandwidth Allocation for bandwidth throttling) is exposed on Linux through `resctrl`; Arm systems expose similar capabilities (MPAM) on supporting hardware, with kernel support varying by version. **Cache coloring** (page-placement so tasks map to disjoint cache sets) is a software alternative.
- **Bandwidth regulation**: hardware QoS in the memory controller, or software throttling (for example, MemGuard-style regulators) to cap non-critical bandwidth consumers [Inference; availability varies by platform].
- **Isolation of accelerators**: schedule GPU/DLA workloads with awareness of the bandwidth they consume; measure CPU loop jitter with and without accelerator load.
- **ECC memory** for safety-related or long-duty-cycle robots to detect and correct bit flips.
- **Measure worst case**, not the mean: run stress workloads (memory-streaming co-runners) concurrently and record latency percentiles (p99, p99.9, max).

**Example: Intel RDT via resctrl (on supporting x86 hardware)**

```bash
sudo mount -t resctrl resctrl /sys/fs/resctrl
sudo mkdir /sys/fs/resctrl/rt_group
# Give the group 4 of the L3 ways on cache domain 0 and cap memory bandwidth to 50%
echo "L3:0=00f;1=00f
MB:0=50;1=50" | sudo tee /sys/fs/resctrl/rt_group/schemata
# Assign the real-time process (PID 1234) to the group
echo 1234 | sudo tee /sys/fs/resctrl/rt_group/tasks
```

Way masks, domain IDs, and supported MBA granularity depend on the CPU; check `/sys/fs/resctrl/info/` first. Behavior may vary by CPU generation and kernel.

### Storage Tier and Data Logging

Persistent storage is the lowest tier, but it constrains what can be recorded for debugging, simulation replay, and fleet learning.

- Raw six-camera ingest at 1.12 GB/s (computed above) exceeds eMMC, SD, and even a single SATA SSD; it needs NVMe with sustained write capability, compression, or selective recording.
- Consumer SSDs may sustain lower speeds after their fast write cache fills [Inference; drive-dependent], so benchmark sustained writes.
- Use a log format and writer suited to the load (for example, ROS 2 bag files with the MCAP storage plugin, with compression chunking), and write from a separate low-priority thread or process so storage stalls do not block real-time paths.
- Page cache and `fsync` behavior affect both throughput and latency; unbounded dirty-page buildup can produce sudden flush stalls.
- Flash wear (endurance) matters for continuous logging on eMMC and SD; industrial-grade parts with wear-leveling and power-loss protection are preferred.

### Measurement and Profiling

**Inspect the topology**

```bash
lscpu --caches            # cache sizes, ways, line size
lscpu | grep -i -E "model name|numa|L1|L2|L3"
numactl --hardware        # NUMA nodes and per-node memory
cat /proc/meminfo         # RAM, hugepages, dirty pages
getconf LEVEL1_DCACHE_LINESIZE
```

**Measure bandwidth and misses**

```bash
perf stat -e cache-references,cache-misses,LLC-load-misses,dTLB-load-misses ./app
perf stat -e major-faults,minor-faults,context-switches ./app
perf mem record ./app && perf mem report   # sampling of memory accesses (hardware-dependent)
perf c2c record ./app && perf c2c report   # find false sharing
tegrastats                                 # Jetson: EMC (memory controller) utilization
```

Other tools: `mbw`, `lmbench` (`lat_mem_rd`, `bw_mem`), the STREAM benchmark, `valgrind --tool=cachegrind` (simulated cache behavior; slow), Intel VTune, `likwid-perfctr`, and Nsight Systems for GPU-side memory throughput.

**Example: latency sweep (pointer chase) to reveal cache boundaries**

```cpp
// g++ -O2 chase.cpp -o chase
#include <algorithm>
#include <chrono>
#include <cstdio>
#include <numeric>
#include <random>
#include <vector>

static volatile std::size_t sink;

double chase_ns(std::size_t bytes, std::size_t hops) {
    const std::size_t n = bytes / sizeof(std::size_t);
    std::vector<std::size_t> order(n), next(n);
    std::iota(order.begin(), order.end(), 0);
    std::shuffle(order.begin(), order.end(), std::mt19937_64(42));
    for (std::size_t i = 0; i < n; ++i)              // build one random cycle
        next[order[i]] = order[(i + 1) % n];

    std::size_t p = order[0];
    auto t0 = std::chrono::steady_clock::now();
    for (std::size_t i = 0; i < hops; ++i) p = next[p];   // dependent loads: no overlap
    auto t1 = std::chrono::steady_clock::now();
    sink = p;
    return std::chrono::duration<double, std::nano>(t1 - t0).count() / hops;
}

int main() {
    for (std::size_t kb = 16; kb <= 256 * 1024; kb *= 2)
        std::printf("%8zu KB : %6.2f ns/hop\n", kb, chase_ns(kb * 1024, 20'000'000));
}
```

Plotting ns/hop against working-set size shows steps at each cache capacity (L1, L2, L3) and a final plateau at DRAM latency. Elements are 8 bytes, so several fall in one line; the random order still defeats prefetching, and results approximate rather than exactly equal the raw latencies. Pin the process to one core (`taskset -c 2 ./chase`) and fix CPU frequency for repeatable results.

**Example: streaming bandwidth (STREAM triad style)**

```cpp
// g++ -O3 -march=native -fopenmp triad.cpp -o triad
#include <omp.h>
#include <cstdio>
#include <cstddef>

int main() {
    const std::size_t N = 1ull << 24;               // 16M doubles = 128 MiB per array
    double *a = new double[N], *b = new double[N], *c = new double[N];

    #pragma omp parallel for                        // first-touch: pages placed near each thread
    for (std::size_t i = 0; i < N; ++i) { a[i] = 0.0; b[i] = 1.0; c[i] = 2.0; }

    double best = 0.0;
    for (int rep = 0; rep < 10; ++rep) {
        double t0 = omp_get_wtime();
        #pragma omp parallel for
        for (std::size_t i = 0; i < N; ++i) a[i] = b[i] + 3.0 * c[i];
        double dt = omp_get_wtime() - t0;
        double gbps = 3.0 * N * sizeof(double) / dt / 1e9;   // 2 reads + 1 write
        if (gbps > best) best = gbps;
    }
    std::printf("Triad best: %.1f GB/s (counts 3 arrays; write-allocate adds a hidden read)\n", best);
    delete[] a; delete[] b; delete[] c;
}
```

Compare the result with the theoretical $BW_{peak}$ from the formula above to estimate the platform's sustained efficiency. Reported figures depend on thread count, frequency governor, and memory configuration; run with varying `OMP_NUM_THREADS` to see where bandwidth saturates. Copy-back caches make the true DRAM traffic higher than the counted 24 bytes per element, so treat the number as a lower bound.

**Diagnostic workflow**

```mermaid
flowchart TD
    A["Latency or throughput problem"] --> B{"CPU busy with low IPC?"}
    B -- "Yes" --> C["Measure cache miss rate and DRAM bandwidth"]
    B -- "No" --> D["Check I/O, locks, scheduling, page faults"]
    C --> E{"Bandwidth near sustained peak?"}
    E -- "Yes" --> F["Bandwidth-bound: reduce bytes, fuse, quantize, batch, remove copies"]
    E -- "No" --> G["Latency-bound: improve layout and locality, prefetch, add parallelism"]
    D --> H{"Major page faults or swap?"}
    H -- "Yes" --> I["mlockall, pre-fault, disable swap, use preallocated pools"]
    H -- "No" --> J["Check interference from other cores, GPU, DMA masters"]
```

### Common Pitfalls

- **Comparing datasheet peak to needs**: theoretical peak is never fully attainable; budget against sustained figures.
- **Single-channel or under-populated memory** on industrial PCs, halving bandwidth.
- **Ignoring shared bandwidth on SoCs**: a GPU/DLA workload silently slows CPU control threads.
- **Hidden copies** in image-type conversions, middleware serialization, and host-device transfers.
- **Per-frame weight reloads**: running a large network per camera stream instead of batching.
- **Dynamic allocation in loops** causing page faults and allocator jitter.
- **False sharing** between threads updating adjacent counters or flags.
- **DMA/cache incoherence** on microcontrollers with data caches (stale reads, lost writes).
- **Benchmarking without control of frequency scaling, thermal throttling, or background load**, producing irreproducible numbers.
- **Trusting average latency** for hard real-time guarantees instead of measuring tail latency under adversarial co-runners.

### Design Checklist

1. Enumerate every data stream (rate, size, format) and every stage that reads or writes it.
2. Compute DRAM traffic per stage and in total; compare to sustained (not peak) bandwidth with margin.
3. Compute the arithmetic intensity of the heaviest kernels and place them on the roofline.
4. Choose the memory technology and bus width to meet the budget; confirm all channels are populated.
5. Minimize copies; adopt zero-copy transports and shared buffers where the platform supports them.
6. Select data layouts (AoS, SoA, AoSoA) according to access patterns.
7. Reduce bytes moved: lower precision, fusion, batching, compression, region-of-interest processing.
8. For real-time tasks: lock and pre-fault memory, pre-allocate pools, isolate cores, and partition caches/bandwidth where hardware allows.
9. Validate with stress tests measuring p99/max latency while all accelerators and co-runners are active.
10. Re-verify the budget on every change of sensors, model, resolution, or software version.

**Conclusion**

The memory hierarchy is the connective tissue of a robot's compute platform. Caches hide DRAM latency only when data is laid out and accessed with locality; DRAM bandwidth is a finite, shared budget that perception, planning, and control compete for; and real-time guarantees depend on controlling interference in shared caches and memory controllers. A robust design starts with a quantitative bandwidth budget, uses the roofline model to identify memory-bound kernels, reduces data movement through layout, precision, fusion, and zero-copy transports, and validates worst-case behavior by measurement on the actual target hardware.

**Related Topics**

- CPU microarchitecture: pipelines, SIMD/vector units, out-of-order execution, and memory-level parallelism
- GPU and NPU architectures for embedded AI: shared memory, tensor cores, and DLA scheduling
- Unified memory, pinned memory, and zero-copy CUDA programming on integrated GPUs
- Real-time Linux (PREEMPT_RT), scheduling, and latency analysis
- Memory protection: MMU, MPU, IOMMU, and hypervisor-based partitioning
- Mixed-criticality systems, WCET analysis, and multicore interference
- ROS 2 middleware internals: DDS transports, shared memory, and QoS
- FPGA dataflow design and on-chip memory (BRAM/URAM) buffering
- High-bandwidth interconnects: PCIe, CXL, NVLink, and AXI fabrics
- Non-volatile memory and storage for robotics: NVMe, eMMC, flash endurance, and logging formats
- Power and thermal management: DVFS, memory-controller throttling, and energy per byte moved
- Model optimization for edge inference: quantization, pruning, and operator fusion