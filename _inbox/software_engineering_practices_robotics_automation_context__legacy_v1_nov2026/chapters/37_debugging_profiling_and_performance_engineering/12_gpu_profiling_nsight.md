## GPU Profiling (Nsight)


### Overview

GPU profiling is the practice of measuring how an application uses a GPU (when kernels run, what they wait on, how much of the hardware they use, and where the CPU and GPU stall each other) so that optimization effort goes to the real bottleneck. **NVIDIA Nsight** is the family of tools for this on NVIDIA hardware. For compute workloads, two tools matter most:

- **Nsight Systems** (CLI `nsys`, GUI `nsys-ui`) is a *system-level* tracer. It shows a timeline of CPU threads, CUDA API calls, kernels, memory copies, NVTX annotations, and OS activity. It answers "where does the time go across the whole pipeline?"
- **Nsight Compute** (CLI `ncu`, GUI `ncu-ui`) is a *kernel-level* profiler. It replays individual kernels while collecting hardware counters, then reports throughput, occupancy, memory efficiency, warp stall reasons, and source-level hotspots. It answers "why is this kernel slow?"

The standard method is top-down: use Nsight Systems to find the dominant latency contributor (an idle gap, a synchronous copy, a single hot kernel), then use Nsight Compute on that kernel only.

This reference covers GPU execution fundamentals needed to read profiles, tool setup and permissions, instrumentation with NVTX, both tools in depth, mapping findings to fixes, deep learning inference profiling, Jetson and embedded specifics, scripted analysis, and two worked examples, all with a robotics and automation focus.

### Why GPU Profiling Matters in Robotics

| Robotics situation | Profiling consequence |
| --- | --- |
| Perception pipelines (camera, LiDAR, depth, segmentation, detection) with a per-frame deadline (for example 33.3 ms at 30 Hz) | The end-to-end latency tail matters, not the mean. Copies, synchronization, and launch gaps often cost more than the kernels. |
| Embedded SoCs (Jetson-class) with CPU and GPU sharing one DRAM and a power or thermal envelope | Memory bandwidth is shared, clocks depend on the power mode, and throttling changes results between runs. |
| Mixed workloads (neural networks, custom CUDA kernels, point-cloud processing, SLAM, planning) on one GPU | Kernels from different processes time-slice. A heavy perception node can delay a control-critical node. |
| Many small kernels (point-cloud filters, costmap updates, per-joint math) | Launch overhead and CPU-side enqueue cost dominate, so fusion and CUDA Graphs often beat micro-optimizing kernel bodies. |
| Middleware (ROS 2 / DDS) feeding the GPU | Message copies, pageable-memory transfers, and callback scheduling show up as GPU idle time. |
| Long-running deployment | Allocation stalls, first-call module loading, and clock drift cause rare latency spikes that average metrics hide. |
| Power-limited platforms | Efficient kernels (less memory traffic, fewer instructions) lower energy per frame, not only latency. |

### GPU Execution and Memory Fundamentals for Profiling

Reading a profile requires a working mental model of the hardware.

#### Execution Model

- A **kernel** is a function launched over a **grid** of **thread blocks**. Each block runs on one **Streaming Multiprocessor (SM)**.
- Threads execute in groups of 32 called **warps**. A warp executes one instruction at a time across its 32 lanes (SIMT). When lanes of a warp take different branches, the paths execute one after another (**warp divergence**), and inactive lanes waste issue slots.
- An SM is divided into sub-partitions, each with a warp scheduler that can issue roughly one instruction per cycle. The SM hides latency by switching among many resident warps, which is why GPUs need large amounts of parallelism.
- **Occupancy** is the ratio of resident warps to the maximum an SM supports:

$$\text{Occupancy} = \frac{W_{active}}{W_{max}}$$

Occupancy is limited by registers per thread, shared memory per block, block size, and the per-SM block and warp limits. **Example:** an SM with 65,536 registers, a kernel using 128 registers per thread, and 256 threads per block needs 32,768 registers per block, so 2 blocks fit and 512 threads (16 warps) are resident. If the architecture allows 64 warps per SM, theoretical occupancy is $16/64 = 25\%$. Register and warp limits vary by compute capability and allocation granularity, so confirm with Nsight Compute's occupancy section. Higher occupancy is not automatically better. A kernel with enough instruction-level parallelism can run well at low occupancy.

#### Memory Hierarchy

| Level | Scope | Notes |
| --- | --- | --- |
| Registers | Per thread | Fastest. Excess use spills to local memory (which resides in cached global memory). |
| Shared memory / L1 | Per SM | Shared memory is programmer-managed and organized into 32 banks of 4 bytes. L1 caches global and local accesses. |
| L2 cache | Whole GPU | Shared by all SMs. Size varies widely between embedded and data-center GPUs. |
| Device memory (DRAM) | Whole GPU | GDDR or HBM on discrete GPUs. LPDDR shared with the CPU on Jetson-class SoCs. |
| Host memory over PCIe or on-chip fabric | System | Pageable host memory requires staging. Pinned (page-locked) memory enables direct asynchronous DMA. |

Global memory is accessed in **sectors** of 32 bytes (organized in 128-byte cache lines on current architectures). A warp's loads are **coalesced** when its 32 lanes touch few sectors. A warp reading 32 consecutive floats touches 4 sectors (128 B, ideal). A warp reading with a large stride can touch up to 32 sectors, moving far more data than it uses.

**Shared-memory bank conflicts:** if several lanes of one warp access different addresses in the same bank, the accesses are serialized. A column access to a 32×32 float tile hits one bank 32 times (a 32-way conflict). Padding the tile to 32×33 spreads the column across banks.

#### The Roofline Model

Attainable performance $P$ is bounded by peak compute $P_{peak}$ and memory bandwidth $B$ at a given **arithmetic intensity** $I$ (operations per byte moved to or from DRAM):

$$P \le \min\left(P_{peak},\; I \cdot B\right), \qquad I^{*} = \frac{P_{peak}}{B}$$

$I^{*}$ is the *ridge point*. **Example (illustrative numbers):** a GPU with 10 TFLOP/s of FP32 peak and 200 GB/s of DRAM bandwidth has $I^{*} = 10^{13} / 2\times10^{11} = 50$ FLOP/B. A kernel doing 2 FLOP per 8 bytes ($I = 0.25$) can reach at most $0.25 \times 200\ \text{GB/s} = 50$ GFLOP/s, which is 0.5% of peak. It is memory-bound, and instruction-level tuning will not help. Reducing bytes moved will.

**Minimum time for a bandwidth-bound kernel** moving $D$ bytes:

$$t_{min} = \frac{D}{B_{peak}}$$

Comparing measured time with $t_{min}$ shows how much headroom exists.

**Latency hiding (Little's law):** to saturate memory bandwidth, enough bytes must be in flight:

$$N_{inflight} \approx B \cdot t_{latency}$$

For $B = 200$ GB/s and an effective latency of about 500 ns (an order-of-magnitude figure), roughly 100 KB must be outstanding across the GPU. Small grids, low occupancy, and long dependent chains fail to supply that parallelism.

#### Pipeline-Level Arithmetic

Offloading work to a GPU does not speed up the unaccelerated part of the pipeline. If a fraction $p$ of the pipeline time is accelerated by a factor $s$, the overall speedup is bounded by:

$$S = \frac{1}{(1-p) + p/s}$$

When stages use different hardware resources (CPU, copy engine, SMs) and are software-pipelined across frames, the steady-state frame period approaches the slowest stage rather than the sum:

$$T_{serial} = T_{cpu} + T_{H2D} + T_{kernel} + T_{D2H}, \qquad T_{pipelined} \approx \max\left(T_{cpu},\, T_{H2D},\, T_{kernel},\, T_{D2H}\right)$$

**Launch overhead:** if a kernel runs for $t_k$ and each launch adds a gap $g$ of CPU-side enqueue and scheduling cost, GPU utilization from a stream of such kernels is about $t_k / (t_k + g)$. Per-launch costs are typically a few microseconds on desktop CPUs and can be larger on embedded CPUs, so kernels shorter than tens of microseconds are often launch-bound.

### The Nsight Tool Family

| Tool | Level | Use |
| --- | --- | --- |
| **Nsight Systems** | System timeline | Find idle gaps, synchronization, copy and kernel overlap, CPU-side bottlenecks, multi-process interference. Output file: `.nsys-rep`. |
| **Nsight Compute** | Single kernel | Hardware-counter analysis, roofline, memory and occupancy diagnosis, source and SASS correlation, guided analysis rules. Output file: `.ncu-rep`. |
| **NVTX** | Instrumentation library | Named ranges and markers that appear in Nsight Systems and Nsight Compute. |
| **CUPTI** | Profiling API | The library underneath many tools. Use it to build custom profilers. |
| **Nsight Graphics** | Graphics frames | Graphics and ray-tracing debugging. Not covered here. |
| **Nsight Deep Learning Designer** | Model design | Model development and TensorRT-oriented tooling. |
| **Compute Sanitizer** (`compute-sanitizer`) | Correctness | Memory errors, race conditions, and synchronization hazards. It is not a profiler, but run it before profiling, because a kernel with a race has no meaningful performance. |
| **`nvidia-smi`, `tegrastats`** | Quick telemetry | Utilization, clocks, power, temperature (`nvidia-smi` on discrete GPUs, `tegrastats` on Jetson). |

Notes on availability:

- Nsight Systems and Nsight Compute ship inside the CUDA Toolkit, and newer standalone releases (versioned by year, such as 2025.x) are available separately. Use matching versions on the target and on the host that opens the reports. A newer host GUI normally opens older reports, but not the reverse.
- The legacy `nvprof` and Visual Profiler do not support newer GPU architectures and are superseded by Nsight Systems and Nsight Compute.
- Nsight Systems and Nsight Compute are available for Jetson (Linux for Tegra) targets. Which GPU architectures a given Nsight Compute release supports changes over time as toolkits drop older architectures, so check the support matrix of your release.
- Command-line option names and report names differ across versions. Run `nsys profile --help`, `nsys stats --help`, and `ncu --help` on your installed build.

### Profiling Strategy

```mermaid
flowchart TD
    A["Symptom: missed deadline, low FPS, latency spikes"] --> B["Quick telemetry: utilization, clocks, power mode, throttling"]
    B --> C["Nsight Systems: timeline with NVTX ranges on a steady-state window"]
    C --> D{"GPU idle between work items?"}
    D -- Yes --> E["CPU or sync bound: launch gaps, cudaDeviceSynchronize, pageable copies, allocations"]
    D -- No --> F{"One kernel dominates GPU time?"}
    F -- Yes --> G["Nsight Compute on that kernel: Speed Of Light, memory, occupancy, stalls"]
    F -- No --> H["Many small kernels: fuse, batch, use CUDA Graphs"]
    E --> I["Fix one issue, re-profile the same window"]
    G --> I
    H --> I
    I --> J{"Deadline met with margin at p99 and max?"}
    J -- No --> C
    J -- Yes --> K["Archive reports and add a regression check"]
```

Principles:

1. **Profile a steady-state window**, not startup. Warm up first, and use the profiler API or NVTX capture ranges to record only the interesting frames.
2. **Always start with Nsight Systems.** Profiling a kernel in isolation is wasted effort if the GPU is idle 60% of the time.
3. **Change one thing, re-measure.** Keep the input and the clocks identical.
4. **Look at distributions.** Capture enough frames to see the slow outliers, and compute percentiles.
5. **Profile on the target hardware** at its deployment power mode. Results from a desktop GPU do not transfer to a Jetson.

### Environment Setup

#### Installation and Version Checks

```bash
nvcc --version                 # CUDA compiler version
nsys --version                 # Nsight Systems CLI
ncu --version                  # Nsight Compute CLI
nvidia-smi                     # driver version and visible GPUs (discrete GPUs)
nsys status -e                 # checks whether the system is ready to collect CPU and OS data
```

On Jetson, `nsys` and `ncu` are normally installed with JetPack's CUDA components. Use the versions shipped with your JetPack release unless the documentation says a newer host tool can connect.

#### Permissions for Hardware Counters

Nsight Systems tracing of CUDA works for ordinary users. **Nsight Compute counter collection** and **GPU metrics sampling** require permission to access GPU performance counters. If you see an error such as `ERR_NVGPUCTRPERM`, the options are:

```bash
# Option 1: run the profiler with elevated privileges
sudo ncu --set full -o report ./my_app

# Option 2: allow non-admin profiling by setting a kernel module option, then reload the driver or reboot
echo 'options nvidia NVreg_RestrictProfilingToAdminUsers=0' | sudo tee /etc/modprobe.d/nvidia-profiling.conf
sudo update-initramfs -u && sudo reboot
```

Containers, virtual machines, WSL, and virtualized GPUs may have restrictions on counter access. Inside Docker, `--cap-add=SYS_ADMIN` has historically been required for Nsight Compute, but newer drivers with the module option above may not need it. Check the documentation for your driver and toolkit version.

CPU sampling in Nsight Systems depends on the Linux `perf` subsystem:

```bash
cat /proc/sys/kernel/perf_event_paranoid        # lower values allow more CPU sampling
sudo sysctl -w kernel.perf_event_paranoid=2     # a common setting for process-level sampling
```

#### Stabilizing Clocks and Power

Variable clocks add noise. Before measuring:

```bash
# Discrete GPU (root): show clocks and optionally lock them
nvidia-smi -q -d CLOCK
sudo nvidia-smi -lgc <min_MHz>,<max_MHz>     # lock graphics clocks (supported GPUs only)
sudo nvidia-smi -rgc                         # restore defaults afterwards

# Jetson: choose and verify the power mode, then pin clocks to maximum for the profile
sudo nvpmodel -q
sudo nvpmodel -m <mode_id>
sudo jetson_clocks --show
sudo jetson_clocks
tegrastats --interval 500                    # live GPU load (GR3D_FREQ), RAM, temperatures, power
```

Profile at the clock and power configuration the robot will actually run with, and record that configuration next to the profile.

### Preparing the Application

#### Build Flags

| Flag | Purpose |
| --- | --- |
| `-O3` (host) and default device optimization | Profile optimized code. |
| `-lineinfo` (`--generate-line-info`) | Maps SASS (GPU machine code) back to source lines without disabling optimization. Required for source-level views in Nsight Compute. |
| **Avoid `-G`** | Device debug mode disables most optimizations and changes performance characteristics completely. |
| `-arch=sm_XX` or `-arch=native` | Compile for the exact target architecture. Otherwise PTX may be JIT-compiled at startup, adding first-run latency. Orin-class Jetson devices use `sm_87`. |
| `-Xptxas -v` | Prints registers per thread, shared memory, and spills at compile time. |

```cmake
cmake_minimum_required(VERSION 3.24)
project(gpu_profile_demo LANGUAGES CXX CUDA)
find_package(CUDAToolkit REQUIRED)

add_executable(pipeline pipeline.cu)
set_target_properties(pipeline PROPERTIES CUDA_ARCHITECTURES native)   # or a list such as "87"
target_compile_options(pipeline PRIVATE $<$<COMPILE_LANGUAGE:CUDA>:-lineinfo>)
# For plain .cpp files that use NVTX, link the header-only target (CMake 3.25+):
# target_link_libraries(my_node PRIVATE CUDA::nvtx3)
```

#### Error Checking

Check every CUDA call. Unchecked errors produce profiles of programs that silently failed:

```cpp
#define CUDA_CHECK(call)                                                      \
    do {                                                                      \
        const cudaError_t err_ = (call);                                      \
        if (err_ != cudaSuccess) {                                            \
            std::fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__,           \
                         cudaGetErrorString(err_));                           \
            std::exit(EXIT_FAILURE);                                          \
        }                                                                     \
    } while (0)
```

After kernel launches use `CUDA_CHECK(cudaGetLastError())`. Do not add `cudaDeviceSynchronize()` after every launch in production paths, since that destroys concurrency. Reserve it for debug builds.

### NVTX Instrumentation

NVTX (NVIDIA Tools Extension) adds named ranges and markers to the profile with negligible cost when no profiler is attached. It is the most effective way to connect timeline events to application concepts such as "frame 4182", "preprocess", or "planner callback".

```cpp
#include <nvtx3/nvtx3.hpp>

struct robot_domain { static constexpr char const* name{"robot_app"}; };   // optional named domain

void process_frame() {
    nvtx3::scoped_range frame{"frame"};               // range ends at scope exit (RAII)
    {
        nvtx3::scoped_range r{"preprocess"};
        // enqueue preprocessing
    }
    {
        nvtx3::scoped_range_in<robot_domain> r{"inference"};   // range inside a domain
        // enqueue inference
    }
    nvtx3::mark("frame_enqueued");                    // instantaneous marker
}
```

```python
# Python: pip install nvtx
import nvtx

@nvtx.annotate("plan_step", color="green")
def plan_step():
    ...

with nvtx.annotate("perception"):
    ...
```

**Important semantics.** An NVTX range on a CPU thread marks *CPU time*. Because CUDA calls are asynchronous, a range around `kernel\<\<<...\>\>>(...)` covers only the enqueue, not GPU execution. To see GPU execution time per range, use Nsight Systems features that project NVTX ranges onto GPU activity (available as GPU-projection reports and timeline options in recent versions), or synchronize inside the range for debugging.

**Capture ranges.** Use the CUDA profiler API to record only a steady-state window:

```cpp
#include <cuda_profiler_api.h>
cudaProfilerStart();    // begin collection
// ... the frames to analyze ...
cudaProfilerStop();     // end collection
```

```bash
nsys profile --capture-range=cudaProfilerApi --capture-range-end=stop -o run ./my_app
```

NVTX can also drive capture (`--capture-range=nvtx --nvtx-capture=<range>@<domain>`), which is useful when the application cannot be modified to call the profiler API.

**ROS 2 callbacks.** Wrap subscription and timer callbacks in an `nvtx3::scoped_range` so each callback appears as a labeled block aligned with the GPU work it launches.

### Nsight Systems

#### Collecting a Trace

```bash
# Typical trace: CUDA, NVTX, OS runtime, with CPU sampling
nsys profile \
    --trace=cuda,nvtx,osrt \
    --sample=cpu \
    --capture-range=cudaProfilerApi --capture-range-end=stop \
    --force-overwrite=true \
    -o perception_run \
    ./perception_node

# Print summary tables after collection
nsys profile --trace=cuda,nvtx,osrt --stats=true -o quick ./perception_node

# Add GPU hardware metrics sampling (supported GPUs only; option spelling varies by version)
nsys profile --trace=cuda,nvtx --gpu-metrics-devices=all -o gpu_metrics ./perception_node
```

| Option | Purpose |
| --- | --- |
| `-t, --trace=<list>` | APIs to trace: `cuda`, `nvtx`, `osrt`, `cublas`, `cudnn`, `vulkan`, `mpi`, and others depending on version |
| `--sample=cpu|none` | CPU instruction-pointer sampling for CPU hotspots |
| `--cpuctxsw=process-tree|none` | Records thread scheduling (when a thread was descheduled) |
| `--delay=<s>`, `--duration=<s>` | Skip startup and limit the collection window |
| `--capture-range=...`, `--capture-range-end=...` | Collect only between profiler API calls, NVTX ranges, or a hotkey |
| `--cuda-graph-trace=graph|node` | Trace CUDA Graphs as one unit or per node (node-level adds overhead) |
| `--cuda-memory-usage=true` | Track CUDA memory allocation and usage (adds overhead) |
| `--gpu-metrics-devices=all` | Periodic GPU hardware metric sampling (SM activity, memory throughput, and more) on supported GPUs |
| `--trace-fork-before-exec=true` | Follow child processes created by `fork()` without `exec` |
| `--stats=true` | Print summary reports at exit |
| `-o`, `-f/--force-overwrite` | Output name and overwrite behavior |

Tracing adds overhead. Keep the trace window short (seconds, not minutes), prefer capture ranges, and enable only the traces you need. For multi-process launches (for example `ros2 launch`), `nsys launch` followed by `nsys start` and `nsys stop` gives interactive control over collection. Run `nsys profile --help` for the process-following behavior of your version.

#### Reading the Timeline

| Timeline row | Content |
| --- | --- |
| CPU threads | Sampling states, OS runtime calls (`pthread_cond_wait`, `read`, `poll`), and NVTX ranges per thread |
| CUDA API (per thread) | `cudaLaunchKernel`, `cudaMemcpy*`, `cudaMalloc`, `cudaStreamSynchronize`, and similar calls with durations. Long bars on sync calls show the CPU waiting on the GPU. |
| CUDA HW → Kernels | Actual GPU execution intervals per stream, with launch dimensions in the details pane |
| CUDA HW → Memory | Host-to-device, device-to-host, and device-to-device transfers, with sizes and memory kinds |
| GPU metrics (if enabled) | SM activity, issue-slot utilization, DRAM bandwidth, PCIe traffic over time |
| Correlation arrows | Link a CUDA API call on the CPU to the kernel or copy it caused, so launch latency (enqueue to start) is visible |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 340" width="960" height="340" role="img" aria-labelledby="tl-title">

<title id="tl-title">Timeline Anatomy Serialized vs Overlapped Pipeline (svg_diagram)</title>

<rect x="0" y="0" width="960" height="340" fill="`#ffffff`" />

<text x="480" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="`#111827`">Timeline Anatomy Serialized vs Overlapped Pipeline (svg_diagram)</text>

<text x="20" y="48" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">A. Baseline: pageable memory, one stream, synchronous copies</text>

<text x="20" y="75" font-family="sans-serif" font-size="12" fill="`#111827`">CPU thread</text>

<text x="20" y="101" font-family="sans-serif" font-size="12" fill="`#111827`">Copy engine</text>

<text x="20" y="127" font-family="sans-serif" font-size="12" fill="`#111827`">SMs (kernels)</text>

<rect x="150" y="62" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="210" y="62" width="180" height="18" fill="`#fef3c7`" stroke="`#b45309`" />

<rect x="210" y="88" width="90" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="300" y="114" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="370" y="88" width="20" height="18" fill="`#fbcfe8`" stroke="`#9d174d`" />

<rect x="390" y="62" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="450" y="62" width="180" height="18" fill="`#fef3c7`" stroke="`#b45309`" />

<rect x="450" y="88" width="90" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="540" y="114" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="610" y="88" width="20" height="18" fill="`#fbcfe8`" stroke="`#9d174d`" />

<rect x="630" y="62" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="690" y="62" width="180" height="18" fill="`#fef3c7`" stroke="`#b45309`" />

<rect x="690" y="88" width="90" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="780" y="114" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="850" y="88" width="20" height="18" fill="`#fbcfe8`" stroke="`#9d174d`" />

<text x="20" y="165" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">B. Optimized: pinned memory, two streams, asynchronous copies (small D2H copies omitted)</text>

<text x="20" y="192" font-family="sans-serif" font-size="12" fill="`#111827`">CPU thread</text>

<text x="20" y="218" font-family="sans-serif" font-size="12" fill="`#111827`">Copy engine</text>

<text x="20" y="244" font-family="sans-serif" font-size="12" fill="`#111827`">SMs (kernels)</text>

<rect x="150" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="250" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="350" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="450" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="550" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="650" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="750" y="179" width="60" height="18" fill="`#e5e7eb`" stroke="`#6b7280`" />

<rect x="210" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="310" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="410" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="510" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="610" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="710" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="810" y="205" width="50" height="18" fill="`#fdba74`" stroke="`#b45309`" />

<rect x="260" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="360" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="460" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="560" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="660" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="760" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<rect x="860" y="231" width="70" height="18" fill="`#7dd3fc`" stroke="`#0369a1`" />

<text x="20" y="285" font-family="sans-serif" font-size="12" fill="`#111827`">Legend: gray = CPU work (for example frame capture); yellow = CPU blocked in a synchronous call; orange = host-to-device copy; blue = kernels; pink = device-to-host copy.</text>

<text x="20" y="305" font-family="sans-serif" font-size="12" fill="`#111827`">In A, each stage waits for the previous one, so the GPU idles during capture and copies. In B, copies and kernels from different frames overlap and the frame period shrinks.</text>

<text x="20" y="325" font-family="sans-serif" font-size="11" fill="`#374151`">Schematic only: bar lengths are illustrative, not measurements.</text>

</svg>

#### Summary Reports

```bash
nsys stats --report cuda_gpu_kern_sum  report.nsys-rep    # time per kernel (total, average, instances)
nsys stats --report cuda_gpu_mem_time_sum report.nsys-rep # time spent in copies by kind
nsys stats --report cuda_gpu_mem_size_sum report.nsys-rep # bytes copied by kind
nsys stats --report cuda_api_sum report.nsys-rep          # CPU time per CUDA API call
nsys stats --report nvtx_sum report.nsys-rep              # time per NVTX range (CPU side)
nsys stats --report osrt_sum report.nsys-rep              # OS runtime calls (blocking, I/O)
nsys stats --format csv --output - --report cuda_gpu_kern_sum report.nsys-rep   # CSV to stdout
nsys export --type sqlite --output report.sqlite report.nsys-rep                # full data for scripts
```

Report names can differ by version, so `nsys stats --help` lists the ones your installation supports. Kernel-summary reports also exist for launch-to-execution latency and for NVTX ranges projected onto the GPU in recent releases.

#### Common Timeline Patterns

| Pattern on the timeline | Likely cause | Remedy |
| --- | --- | --- |
| Wide gaps between kernels on the GPU row; CPU row busy | CPU-bound enqueue, expensive host code between launches | Reduce host work, batch launches, use CUDA Graphs, move CPU work to another thread |
| GPU idle while a CPU thread sits in `cudaStreamSynchronize` or `cudaDeviceSynchronize` | Unnecessary synchronization | Replace with events and stream dependencies, restructure to avoid blocking |
| Copies and kernels never overlap | Pageable host memory, a single stream, or the legacy default stream serializing work | Pinned memory, separate streams, non-blocking streams, asynchronous copies |
| Large copy of pageable memory shown as slow and synchronous | The driver stages pageable memory through a pinned buffer | Allocate with `cudaMallocHost` or `cudaHostAlloc`, reuse buffers |
| Long `cudaMalloc` or `cudaFree` calls inside the frame loop | Allocation in the hot path (these can synchronize the device) | Preallocate, use a pool or `cudaMallocAsync`, reuse buffers |
| Thousands of tiny kernels, each a few microseconds | Launch-bound workload | Fuse kernels, batch inputs, CUDA Graphs |
| First iterations much slower than later ones | Context creation, lazy module loading, JIT compilation, cache warm-up | Warm up before real-time operation, build for the exact architecture, consider eager module loading (`CUDA_MODULE_LOADING=EAGER`) |
| Kernels from several processes interleaved with gaps | GPU time-slicing between processes | Consolidate into one process, assign priorities, or use CUDA MPS where appropriate |
| Periodic GPU stalls aligned with CPU activity from another process | CPU contention, memory-bandwidth contention (on shared-DRAM SoCs), thermal throttling | Core pinning, QoS settings, power-mode review |
| GPU busy but metrics show low SM or memory throughput | Inefficient kernel | Profile the kernel with Nsight Compute |

**CUDA streams and priorities.** Kernels in the same stream execute in order, and different streams may overlap. The legacy default stream (stream 0) synchronizes with other blocking streams, so creating streams with `cudaStreamNonBlocking` avoids accidental serialization. For mixed-criticality work, `cudaStreamCreateWithPriority` gives latency-critical kernels preferential scheduling for *new thread blocks*. It does not preempt blocks already running.

**CUDA Graphs.** A CUDA Graph records a sequence of operations once and replays it with a single launch call, cutting per-kernel CPU overhead. In a trace, a graph launch appears as one API call followed by its kernel nodes. Use graph-level tracing for low overhead and node-level tracing when you need per-node timing.

### Nsight Compute

#### Collecting a Kernel Profile

```bash
# Full metric set for the first launch of kernels whose name matches a regex
ncu --set full -k regex:transpose -c 1 -f -o transpose_report ./transpose

# Skip warm-up launches, profile a specific range of launches
ncu --set full -k regex:my_kernel -s 10 -c 3 -o my_kernel_report ./my_app

# Restrict to an NVTX range
ncu --set full --nvtx --nvtx-include "inference/" -o infer_report ./my_app

# Specific sections or metrics only (much faster than the full set)
ncu --section SpeedOfLight --section MemoryWorkloadAnalysis -k regex:preprocess ./my_app
ncu --metrics gpu__time_duration.sum,dram__throughput.avg.pct_of_peak_sustained_elapsed ./my_app

# Inspect what your version offers
ncu --list-sets
ncu --list-sections
ncu --query-metrics

# Print a saved report as text or CSV
ncu -i transpose_report.ncu-rep --page details
ncu -i transpose_report.ncu-rep --page raw --csv
```

| Option | Purpose |
| --- | --- |
| `--set <name>` | Predefined metric sets (commonly `basic`, `detailed`, `full`, `roofline`; verify with `--list-sets`) |
| `-k [regex:]<name>` | Select kernels by name |
| `-s <n>`, `-c <n>` | Skip the first n matching launches, profile at most c |
| `--section`, `--metrics` | Choose sections or individual counters |
| `--nvtx`, `--nvtx-include` | Filter by NVTX range |
| `--target-processes all` | Profile child processes too |
| `--replay-mode kernel|application|range` | How multiple measurement passes are obtained |
| `--cache-control all|none` | Flush caches between passes (default flushes for reproducibility) |
| `--clock-control base|none` | Lock clocks for stable measurement (default locks to base clocks), or leave them free |
| `--import-source yes` | Embed source files in the report |
| `--graph-profiling node|graph` | Profile CUDA Graph nodes individually or as a whole |

**How collection works.** A GPU can expose only a limited number of counters at once, so Nsight Compute **replays** each profiled kernel several times, collecting different counters per pass, and saves and restores memory between passes. Consequences:

- A profiled kernel runs much slower than normal, and kernels are serialized. Timing relationships between kernels in the report are not realistic, so never use Nsight Compute to judge concurrency. That is Nsight Systems' role.
- Kernels with side effects on memory beyond what the tool can restore (for example inter-process communication) need special handling. The kernel replay mode may not fit them.
- Because the default clock control locks clocks to base frequencies and flushes caches, absolute durations are typically **longer** than in production. Use the report for *relative* analysis and bottleneck diagnosis. Use CUDA events or Nsight Systems for real latency numbers. Clock control behavior depends on the platform, so verify it on your target.

#### Report Sections

| Section | What it tells you |
| --- | --- |
| **GPU Speed Of Light Throughput** | Compute (SM) throughput and memory throughput as a percentage of peak. This is the first thing to read. |
| **Roofline chart** | Achieved performance against compute and memory ceilings for the kernel's arithmetic intensity |
| **Launch Statistics** | Grid and block size, registers per thread, shared memory, waves per SM |
| **Occupancy** | Theoretical versus achieved occupancy, and which resource (registers, shared memory, block size) limits it |
| **Memory Workload Analysis** | L1, L2, DRAM traffic and hit rates, sectors per request, bank conflicts |
| **Compute Workload Analysis** | Utilization of execution pipelines (FMA, ALU, tensor, and others), issue-slot utilization |
| **Scheduler Statistics** | How often a scheduler had an eligible warp to issue |
| **Warp State Statistics** | Why warps were not issuing (stall reasons) |
| **Instruction Statistics** | Instruction mix and counts |
| **Source Counters / Source page** | Per-line metrics linked to CUDA source, PTX, and SASS (needs `-lineinfo`) |
| **Rules (guided analysis)** | Plain-language findings and suggested next steps generated from the metrics |

#### Triage by Speed Of Light

```mermaid
flowchart TD
    A["Open the Speed Of Light section"] --> B{"Compute and memory throughput versus peak"}
    B -- "Both under about 60 percent" --> C["Latency-bound: low occupancy, stalls, small grid, tail effect, dependent loads"]
    B -- "Memory throughput high" --> D["Memory-bound: coalescing, bytes moved, cache reuse, data types, atomics"]
    B -- "Compute throughput high" --> E["Compute-bound: pipe utilization, precision, tensor cores, instruction mix"]
    C --> F["Check Occupancy, Warp State Statistics, Launch Statistics"]
    D --> G["Check Memory Workload Analysis and sectors per request"]
    E --> H["Check Compute Workload Analysis and Instruction Statistics"]
    F --> I["Apply one fix, re-profile, compare against a baseline"]
    G --> I
    H --> I
```

The 60% threshold is a rule of thumb used in Nsight Compute's own guidance, not a hard boundary. A kernel running at 85% of memory bandwidth is near its limit. The only large win left is moving fewer bytes.

#### Warp Stall Reasons

Warp State Statistics reports the average number of cycles a warp spends in each stall state between instruction issues. Frequently seen reasons (names are paraphrased and vary slightly by version):

| Stall reason | Meaning | Typical response |
| --- | --- | --- |
| Long scoreboard | Waiting for data from global, local, or texture memory (L1TEX path) | Improve coalescing, increase memory-level parallelism, prefetch to shared memory, reduce bytes |
| Short scoreboard | Waiting for shared memory or special-function results | Reduce bank conflicts, restructure shared-memory use |
| Barrier | Waiting at `__syncthreads()` | Balance work between warps in a block, reduce divergent paths before barriers |
| Math pipe throttle | The needed execution pipe is saturated | Reduce instruction count, use a cheaper instruction mix, switch precision |
| MIO throttle / LG throttle | Memory instruction queues are full | Fewer, wider memory instructions (for example vector loads) |
| Wait | Fixed-latency dependency between instructions | Increase instruction-level parallelism, unroll |
| No instruction | Instruction cache misses or branch targets not yet fetched | Reduce code size, avoid excessive unrolling and inlining |
| Branch resolving | Waiting for branch target resolution | Reduce divergent or data-dependent branching |
| Not selected | Warp was eligible but another warp issued | Usually healthy: the scheduler has enough work |

#### Useful Raw Metrics

Metric names follow a `unit__quantity.aggregation.rollup` scheme. Confirm availability on your GPU with `ncu --query-metrics`.

| Metric | Meaning |
| --- | --- |
| `gpu__time_duration.sum` | Kernel duration |
| `sm__throughput.avg.pct_of_peak_sustained_elapsed` | SM throughput as a percentage of peak |
| `dram__throughput.avg.pct_of_peak_sustained_elapsed` | DRAM throughput as a percentage of peak |
| `sm__warps_active.avg.pct_of_peak_sustained_active` | Achieved occupancy |
| `launch__registers_per_thread` | Register use per thread |
| `launch__occupancy_limit_registers`, `launch__occupancy_limit_shared_mem` | Blocks per SM allowed by each resource |
| `l1tex__t_sectors_pipe_lsu_mem_global_op_ld.sum`, `..._op_st.sum` | Sectors touched by global loads and stores |
| `l1tex__t_requests_pipe_lsu_mem_global_op_ld.sum`, `..._op_st.sum` | Number of global load and store requests |
| `smsp__sass_average_data_bytes_per_sector_mem_global_op_ld.pct` | Fraction of each loaded sector actually used (coalescing efficiency) |
| `l1tex__data_bank_conflicts_pipe_lsu_mem_shared_op_ld.sum` | Shared-memory load bank conflicts |
| `smsp__thread_inst_executed_per_inst_executed.ratio` | Average active threads per executed warp instruction (a divergence indicator; 32 is ideal) |

The ratio of sectors to requests is a quick coalescing check. For 4-byte elements, a fully coalesced warp access gives 4 sectors per request. Values near 32 indicate strided or scattered access.

#### Source-Level Analysis

With `-lineinfo`, the Source page shows per-line instruction counts, stall samples, and memory metrics next to CUDA C++, PTX, and SASS. Use it to find the specific load or branch responsible for the dominant stall. Inspect SASS to see whether the compiler vectorized loads (for example wide 128-bit loads), unrolled loops, or inserted local-memory spills.

#### Comparing Before and After

Save one report per variant (`-o variant_a`, `-o variant_b`) and use the GUI's baseline feature to compare sections side by side, or export CSV and diff the metrics. Compare *counts* (instructions executed, sectors, registers) as well as duration. Counts are far less noisy than time and are good regression indicators.

### Mapping Findings to Optimizations

| Finding | Typical optimization |
| --- | --- |
| High DRAM throughput, low arithmetic intensity | Reduce bytes: smaller data types (FP16 or INT8 where accuracy allows), fuse kernels so intermediates stay in registers, avoid redundant passes |
| High sectors-per-request on loads or stores | Restructure data to struct-of-arrays, stage through shared memory (for example tiled transpose), use vectorized loads (`float4`) with alignment |
| Shared-memory bank conflicts | Pad tiles (for example `[32][33]`), swizzle indices |
| Low achieved occupancy limited by registers | `__launch_bounds__`, `-maxrregcount`, reduce live variables. Check that this does not cause spills. |
| Low occupancy limited by shared memory | Smaller tiles, or accept low occupancy with more work per thread |
| Warp divergence (low active threads per warp) | Reorganize data so neighboring threads take the same path, replace branches with predication, bucket work by condition |
| Atomic contention | Warp-level reductions with shuffle instructions, then one atomic per warp or block |
| Small grid (fewer blocks than SMs times residency) | More work per launch, batch inputs, avoid launching a tiny kernel per element |
| Tail effect (last wave of blocks only partially fills the GPU) | Adjust block counts or use grid-stride loops with persistent sizing |
| Many short kernels, GPU idle between them | Kernel fusion, CUDA Graphs |
| Low tensor-core utilization in inference | Use FP16, BF16, or INT8 through TensorRT, align tensor dimensions to hardware-preferred multiples, avoid layout conversions |
| Local-memory spills | Reduce register pressure, split the kernel, restructure per-thread arrays |
| Large L2 miss traffic with reuse available | Blocking and tiling. On supported GPUs, consider an L2 access policy window for persistent data. |
| Pageable host transfers, no copy and compute overlap | Pinned memory, `cudaMemcpyAsync`, multiple streams, double buffering |
| Redundant host-device copies on shared-DRAM SoCs | Mapped or managed memory so the GPU reads sensor buffers in place. Verify gains by measurement. |

Treat the table as hypotheses. Each change must be validated by re-profiling.

### Profiling Deep Learning Inference

**PyTorch.**

```python
import torch

torch.cuda.profiler.start()                      # pair with nsys --capture-range=cudaProfilerApi
for i in range(100):
    torch.cuda.nvtx.range_push(f"frame_{i}")
    with torch.no_grad():
        out = model(batch)
    torch.cuda.nvtx.range_pop()
torch.cuda.synchronize()                         # ensure queued work is in the capture
torch.cuda.profiler.stop()
```

```bash
nsys profile --trace=cuda,nvtx,osrt --capture-range=cudaProfilerApi --capture-range-end=stop -o torch_run python infer.py
```

`torch.profiler` (with CPU and CUDA activities and a schedule that skips warm-up) gives operator-level breakdowns that complement the GPU timeline. When timing from Python, remember that GPU work is asynchronous. Use `torch.cuda.synchronize()` or CUDA events around measured regions, or the measurement reports only enqueue time.

**TensorRT.**

```bash
# Latency and per-layer profile for an ONNX model
trtexec --onnx=model.onnx --fp16 \
        --warmUp=500 --duration=10 --iterations=100 \
        --dumpProfile --separateProfileRun --profilingVerbosity=detailed

# Exclude host-device transfers to isolate GPU execution, enable CUDA Graph launch
trtexec --loadEngine=model.engine --noDataTransfers --useCudaGraph --useSpinWait

# Timeline of the same run
nsys profile --trace=cuda,nvtx,osrt -o trt_run trtexec --loadEngine=model.engine --iterations=100
```

Flags and defaults vary by TensorRT version. Check `trtexec --help`. In an Nsight Systems trace of TensorRT, layer-level NVTX ranges (when enabled by the profiling verbosity) let you map kernels to network layers. Look for reformat or layout-conversion kernels between layers, unexpectedly FP32 layers inside an FP16 engine, and fallback layers running on the CPU or another accelerator.

**Streaming inference with preprocessing.** In perception stacks, preprocessing (resize, color conversion, normalization) on the CPU can cost more than the network. Moving it to the GPU as a fused kernel and keeping the tensor on-device removes a copy as well. Profile the whole frame loop, not just the engine call.

### Embedded and Jetson Specifics

- **Shared memory architecture.** CPU and GPU access the same physical DRAM. A "host-to-device copy" is a copy within DRAM, consuming bandwidth that the CPU, GPU, and other engines (camera ISP, video encoders) also use. Profiling must consider total system memory bandwidth, and GPU metrics sampling plus `tegrastats` help show contention. Mapped or managed allocations can avoid copies, but caching behavior of such regions on the CPU side depends on the hardware generation and allocation type, so measure both approaches. [Unverified for specific devices; hardware-dependent.]
- **Power mode and clocks.** `nvpmodel` modes change CPU core counts and CPU, GPU, and memory frequencies. A profile taken in one mode is not valid for another. Use `jetson_clocks` for repeatable measurements, and separately validate under the thermal and power policy used in deployment.
- **Thermal throttling.** Run long enough to reach thermal steady state when validating deadline behavior, and monitor temperatures with `tegrastats`.
- **Remote workflow.** Collect on the device and analyze on a workstation:

```bash
# On the Jetson (as root if counters are restricted)
nsys profile --trace=cuda,nvtx,osrt --sample=cpu -o /tmp/jetson_run ./perception_node
scp jetson:/tmp/jetson_run.nsys-rep .
# Open in nsys-ui on the workstation (use a GUI version that supports the report)
```

Nsight Compute can be run on the target with `ncu` and the report copied back, or driven remotely from the GUI over SSH. Nsight Systems on Jetson can also trace some on-chip accelerators (for example the deep learning accelerator) via platform-specific options. Consult `nsys profile --help` on the target for what your version offers.

- **Other accelerators.** Work running on DLA, video engines, or PVA does not appear as CUDA kernels. Use the accelerator tracing options and `tegrastats` counters to see it.
- **Build for the exact architecture** (for example `sm_87` on Orin) so no JIT compilation occurs at startup, and cache JIT results (`CUDA_CACHE_PATH`) if PTX compilation is unavoidable.

### Real-Time and Tail-Latency Considerations

Mean kernel time hides the events that miss deadlines. Common sources of GPU-side tail latency and how to expose them:

| Source | How it appears | Mitigation |
| --- | --- | --- |
| First-call costs (lazy module loading, JIT, cuDNN/cuBLAS handle creation, autotuning) | Slow first frames | Warm up all code paths at startup. Consider `CUDA_MODULE_LOADING=EAGER` (the default loading mode differs between CUDA versions). |
| Allocation (`cudaMalloc`, `cudaFree`, framework allocators growing) | Spikes with long API calls, sometimes device-wide synchronization | Preallocate or pool buffers, avoid freeing in the loop |
| Time-slicing between processes | Gaps when another process owns the GPU | Co-locate work, use priorities within one process, evaluate MPS, test with realistic neighbor load |
| Clock and power changes | Slower kernels after throttling | Lock clocks, monitor temperature, test at steady state |
| CPU preemption of the launching thread | Gaps between launches on a busy CPU | Pin and prioritize the launching thread, use CUDA Graphs to reduce launch work |
| Host-side jitter (garbage collection, logging, page faults) | CPU row stalls | Keep these off the real-time path |

Per-frame latency can be measured in-process with CUDA events and reported as percentiles:

```cpp
cudaEvent_t t0, t1;
CUDA_CHECK(cudaEventCreate(&t0));
CUDA_CHECK(cudaEventCreate(&t1));

CUDA_CHECK(cudaEventRecord(t0, stream));
// ... enqueue copy, kernels, copy on `stream` ...
CUDA_CHECK(cudaEventRecord(t1, stream));
CUDA_CHECK(cudaEventSynchronize(t1));          // or defer until the frame result is consumed

float ms = 0.0f;
CUDA_CHECK(cudaEventElapsedTime(&ms, t0, t1)); // GPU-timeline time from t0 to t1 on that stream
```

Events measure on the GPU timeline and avoid CPU timer noise, but they reflect stream-execution time (including queueing behind earlier work), not the CPU time to prepare the frame. Combine both views for end-to-end latency.

### Scripted Analysis of Nsight Systems Data

Export the report to SQLite for automated analysis, such as GPU busy fraction, largest gaps, copy throughput by memory kind (pageable versus pinned), and NVTX range percentiles:

```bash
nsys export --type sqlite --output run.sqlite run.nsys-rep
python3 nsys_summary.py run.sqlite
```

```python
#!/usr/bin/env python3
"""Summarize an Nsight Systems SQLite export.

Usage: nsys_summary.py run.sqlite
Table and column names can differ between Nsight Systems versions; adjust the queries if needed.
"""
import sqlite3
import sys

COPY_KIND = {1: "HtoD", 2: "DtoH", 8: "DtoD", 9: "HtoH"}
MEM_KIND = {0: "unknown", 1: "pageable", 2: "pinned", 3: "device", 5: "managed"}


def pct(sorted_vals, p):
    return sorted_vals[int(p * (len(sorted_vals) - 1))] if sorted_vals else float("nan")


def has_table(con, name):
    cur = con.execute("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?", (name,))
    return cur.fetchone() is not None


def kernel_busy(con):
    if not has_table(con, "CUPTI_ACTIVITY_KIND_KERNEL"):
        print("[kernels] no kernel table in this export")
        return
    rows = con.execute("SELECT start, end FROM CUPTI_ACTIVITY_KIND_KERNEL ORDER BY start").fetchall()
    if not rows:
        print("[kernels] no kernels recorded")
        return
    merged = []                                   # union of kernel intervals across streams
    for s, e in rows:
        if merged and s <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1], e)
        else:
            merged.append([s, e])
    span = merged[-1][1] - merged[0][0]
    busy = sum(e - s for s, e in merged)
    gaps = sorted((merged[i + 1][0] - merged[i][1] for i in range(len(merged) - 1)), reverse=True)
    print(f"[kernels] count={len(rows)}  span={span / 1e6:.2f} ms  GPU kernel-busy={100.0 * busy / span:.1f}%")
    if gaps:
        top = ", ".join(f"{g / 1e3:.0f}" for g in gaps[:5])
        print(f"[kernels] largest idle gaps (us): {top}")
        asc = sorted(gaps)
        print(f"[kernels] gap p50={pct(asc, 0.50) / 1e3:.1f} us  p99={pct(asc, 0.99) / 1e3:.1f} us")


def memcpy_summary(con):
    if not has_table(con, "CUPTI_ACTIVITY_KIND_MEMCPY"):
        return
    q = ("SELECT copyKind, srcKind, dstKind, COUNT(*), SUM(bytes), SUM(end - start) "
         "FROM CUPTI_ACTIVITY_KIND_MEMCPY GROUP BY copyKind, srcKind, dstKind")
    for ck, sk, dk, n, nbytes, dur in con.execute(q):
        gbps = nbytes / dur if dur else float("nan")          # bytes per ns equals GB/s
        pageable = " <-- pageable host memory" if 1 in (sk, dk) else ""
        print(f"[copies] {COPY_KIND.get(ck, ck):5s} {MEM_KIND.get(sk, sk):9s}->{MEM_KIND.get(dk, dk):9s} "
              f"n={n:5d} bytes={nbytes / 1e6:9.1f} MB  {gbps:6.2f} GB/s{pageable}")


def nvtx_summary(con):
    if not has_table(con, "NVTX_EVENTS"):
        return
    q = ("SELECT COALESCE(n.text, s.value), n.end - n.start "
         "FROM NVTX_EVENTS n LEFT JOIN StringIds s ON n.textId = s.id "
         "WHERE n.end IS NOT NULL AND n.eventType IN (59, 60)")   # push/pop and start/end ranges
    try:
        rows = con.execute(q).fetchall()
    except sqlite3.OperationalError as exc:
        print(f"[nvtx] schema differs in this version: {exc}")
        return
    groups = {}
    for name, dur in rows:
        groups.setdefault(name or "<unnamed>", []).append(dur)
    for name, durs in sorted(groups.items()):
        d = sorted(durs)
        print(f"[nvtx] {name:20s} n={len(d):5d} p50={pct(d, 0.5) / 1e6:8.3f} ms "
              f"p99={pct(d, 0.99) / 1e6:8.3f} ms max={d[-1] / 1e6:8.3f} ms")


def main():
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    con = sqlite3.connect(sys.argv[1])
    kernel_busy(con)
    memcpy_summary(con)
    nvtx_summary(con)
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

NVTX ranges in this summary are CPU-side durations. Interpret them together with the kernel and copy data.

### Worked Example 1: Frame Pipeline Latency with Nsight Systems

**Scenario.** A camera node delivers 1920×1080 BGR frames (uint8, interleaved). Each frame is copied to the GPU, converted and normalized into a planar float tensor (the usual input layout for a neural network), reduced by a stand-in "head" kernel, and a small result is copied back. The baseline uses pageable host memory, one stream, and synchronous copies. The optimized version uses pinned memory, two streams, and asynchronous copies so consecutive frames overlap.

**Example**

```cpp
// pipeline.cu
// Build: nvcc -O3 -lineinfo -std=c++17 -arch=native pipeline.cu -o pipeline
// Run:   ./pipeline base   (pageable memory, one stream, synchronous copies)
//        ./pipeline opt    (pinned memory, two streams, asynchronous copies)
#include <cuda_runtime.h>
#include <cuda_profiler_api.h>
#include <nvtx3/nvtx3.hpp>

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

#define CUDA_CHECK(call)                                                      \
    do {                                                                      \
        const cudaError_t err_ = (call);                                      \
        if (err_ != cudaSuccess) {                                            \
            std::fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__,           \
                         cudaGetErrorString(err_));                           \
            std::exit(EXIT_FAILURE);                                          \
        }                                                                     \
    } while (0)

using Clock = std::chrono::steady_clock;
constexpr int    kW = 1920, kH = 1080;
constexpr size_t kPixels   = size_t(kW) * kH;
constexpr size_t kImgBytes = kPixels * 3;      // uint8 HWC (BGR)
constexpr size_t kTensorN  = kPixels * 3;      // float CHW (RGB, normalized)
constexpr int    kFrames   = 300, kWarmup = 20;

__global__ void preprocess(const unsigned char* __restrict__ in, float* __restrict__ out) {
    const int x = blockIdx.x * blockDim.x + threadIdx.x;
    const int y = blockIdx.y * blockDim.y + threadIdx.y;
    if (x >= kW || y >= kH) return;
    const size_t p = size_t(y) * kW + x;
    const uchar3 px = reinterpret_cast<const uchar3*>(in)[p];          // x = B, y = G, z = R
    out[0 * kPixels + p] = (px.z * (1.0f / 255.0f) - 0.485f) * (1.0f / 0.229f);
    out[1 * kPixels + p] = (px.y * (1.0f / 255.0f) - 0.456f) * (1.0f / 0.224f);
    out[2 * kPixels + p] = (px.x * (1.0f / 255.0f) - 0.406f) * (1.0f / 0.225f);
}

// Stand-in for a network head: grid-stride reduction into 1024 "logits".
__global__ void fake_head(const float* __restrict__ t, size_t n, float* __restrict__ logits) {
    const size_t stride = size_t(gridDim.x) * blockDim.x;
    const size_t i = size_t(blockIdx.x) * blockDim.x + threadIdx.x;
    float acc = 0.0f;
    for (size_t k = i; k < n; k += stride) acc += t[k];
    atomicAdd(&logits[i & 1023], acc);
}

struct Slot {
    unsigned char* h_in = nullptr;  float* h_out = nullptr;
    unsigned char* d_in = nullptr;  float* d_tensor = nullptr;  float* d_logits = nullptr;
    cudaStream_t stream = nullptr;  // nullptr = legacy default stream
    cudaEvent_t ev0 = nullptr, ev1 = nullptr;
};

static void enqueue(Slot& s, bool async) {
    const dim3 block(32, 8), grid((kW + 31) / 32, (kH + 7) / 8);
    CUDA_CHECK(cudaEventRecord(s.ev0, s.stream));
    if (async) {
        nvtx3::scoped_range r{"enqueue_async"};
        CUDA_CHECK(cudaMemcpyAsync(s.d_in, s.h_in, kImgBytes, cudaMemcpyHostToDevice, s.stream));
        preprocess\<\<<grid, block, 0, s.stream\>\>>(s.d_in, s.d_tensor);
        CUDA_CHECK(cudaGetLastError());
        CUDA_CHECK(cudaMemsetAsync(s.d_logits, 0, 1024 * sizeof(float), s.stream));
        fake_head\<\<<256, 256, 0, s.stream\>\>>(s.d_tensor, kTensorN, s.d_logits);
        CUDA_CHECK(cudaGetLastError());
        CUDA_CHECK(cudaMemcpyAsync(s.h_out, s.d_logits, 1024 * sizeof(float),
                                   cudaMemcpyDeviceToHost, s.stream));
    } else {
        { nvtx3::scoped_range r{"H2D"};
          CUDA_CHECK(cudaMemcpy(s.d_in, s.h_in, kImgBytes, cudaMemcpyHostToDevice)); }
        { nvtx3::scoped_range r{"preprocess"};
          preprocess\<\<<grid, block\>\>>(s.d_in, s.d_tensor);
          CUDA_CHECK(cudaGetLastError()); }
        { nvtx3::scoped_range r{"head"};
          CUDA_CHECK(cudaMemset(s.d_logits, 0, 1024 * sizeof(float)));
          fake_head\<\<<256, 256\>\>>(s.d_tensor, kTensorN, s.d_logits);
          CUDA_CHECK(cudaGetLastError()); }
        { nvtx3::scoped_range r{"D2H"};
          CUDA_CHECK(cudaMemcpy(s.h_out, s.d_logits, 1024 * sizeof(float), cudaMemcpyDeviceToHost)); }
    }
    CUDA_CHECK(cudaEventRecord(s.ev1, s.stream));
}

static double pct(std::vector<double> v, double p) {
    std::sort(v.begin(), v.end());
    return v[static_cast<size_t>(p * double(v.size() - 1))];
}

int main(int argc, char** argv) {
    const bool opt = argc > 1 && std::strcmp(argv[1], "opt") == 0;
    const int nslots = opt ? 2 : 1;
    CUDA_CHECK(cudaFree(nullptr));                       // create the context before measuring

    Slot slots[2];
    for (int i = 0; i < nslots; ++i) {
        Slot& s = slots[i];
        if (opt) {
            CUDA_CHECK(cudaMallocHost(&s.h_in, kImgBytes));                 // pinned
            CUDA_CHECK(cudaMallocHost(&s.h_out, 1024 * sizeof(float)));
            CUDA_CHECK(cudaStreamCreateWithFlags(&s.stream, cudaStreamNonBlocking));
        } else {
            s.h_in  = static_cast<unsigned char*>(std::malloc(kImgBytes));  // pageable
            s.h_out = static_cast<float*>(std::malloc(1024 * sizeof(float)));
        }
        CUDA_CHECK(cudaMalloc(&s.d_in, kImgBytes));
        CUDA_CHECK(cudaMalloc(&s.d_tensor, kTensorN * sizeof(float)));
        CUDA_CHECK(cudaMalloc(&s.d_logits, 1024 * sizeof(float)));
        CUDA_CHECK(cudaEventCreate(&s.ev0));
        CUDA_CHECK(cudaEventCreate(&s.ev1));
    }

    std::vector<double> lat_ms;
    lat_ms.reserve(kFrames);
    auto finish = [&](Slot& s) {                         // wait for a slot's frame, record GPU-side latency
        CUDA_CHECK(cudaStreamSynchronize(s.stream));
        float ms = 0.0f;
        CUDA_CHECK(cudaEventElapsedTime(&ms, s.ev0, s.ev1));
        lat_ms.push_back(ms);
    };

    Clock::time_point t_begin;
    for (int f = 0; f < kFrames; ++f) {
        if (f == kWarmup) {
            CUDA_CHECK(cudaDeviceSynchronize());
            cudaProfilerStart();                         // Nsight Systems capture window starts here
            t_begin = Clock::now();
        }
        Slot& s = slots[f % nslots];
        if (opt && f >= nslots) finish(s);               // slot reuse: wait for the frame issued nslots ago
        { nvtx3::scoped_range r{"capture"};              // stand-in for a camera driver writing the frame
          std::memset(s.h_in, f & 0xFF, kImgBytes); }
        enqueue(s, opt);
        if (!opt) finish(s);
    }
    if (opt) for (int i = 0; i < nslots; ++i) finish(slots[i]);
    const double wall_s = std::chrono::duration<double>(Clock::now() - t_begin).count();
    cudaProfilerStop();

    lat_ms.erase(lat_ms.begin(), lat_ms.begin() + kWarmup);
    std::printf("%s: %.1f fps | enqueue-to-completion latency ms: p50 %.2f p99 %.2f max %.2f\n",
                opt ? "opt " : "base", (kFrames - kWarmup) / wall_s,
                pct(lat_ms, 0.50), pct(lat_ms, 0.99), pct(lat_ms, 1.0));
    return 0;                                            // resource cleanup omitted for brevity
}
```

**Collecting and analyzing the traces**

```bash
nvcc -O3 -lineinfo -std=c++17 -arch=native pipeline.cu -o pipeline    # use -arch=sm_87 on Orin

for mode in base opt; do
  nsys profile --trace=cuda,nvtx,osrt \
       --capture-range=cudaProfilerApi --capture-range-end=stop \
       --force-overwrite=true -o "$mode'' ./pipeline ''$mode"
done

nsys stats --report cuda_gpu_kern_sum --report cuda_gpu_mem_time_sum --report cuda_api_sum base.nsys-rep
nsys export --type sqlite --output base.sqlite base.nsys-rep
nsys export --type sqlite --output opt.sqlite  opt.nsys-rep
python3 nsys_summary.py base.sqlite
python3 nsys_summary.py opt.sqlite
```

**Output**

The program prints one summary line per mode. The table below describes the *expected shape* of the findings, not measured values. Absolute numbers depend on the GPU, the host-device interconnect, the memory system, and clocks.

| Observation | Baseline (`base`) | Optimized (`opt`) |
| --- | --- | --- |
| Timeline structure | Capture, copy, kernels, and result copy run one after another. The GPU is idle during capture and during the CPU-side portion of each frame. | Copy of frame *n+1* overlaps kernels of frame *n*. CPU capture overlaps GPU work. |
| Copy memory kind (from `nsys_summary.py`) | Flagged as pageable. Effective copy bandwidth is typically lower and more variable. | Pinned. Copies run as direct DMA at higher, steadier bandwidth. |
| CPU blocking | Long bars in `cudaMemcpy` (the CPU waits for the transfer). | Short enqueue calls, with waiting only at the slot-reuse synchronization. |
| GPU kernel-busy fraction | Lower, with large idle gaps. | Higher, with smaller gaps. |
| Throughput (fps) | Roughly the reciprocal of the sum of all stage times. | Expected to approach the reciprocal of the slowest stage, per the pipelined-period relation. |
| Latency percentiles | Single-frame latency includes everything serially. | Per-frame enqueue-to-completion latency can be *higher* than baseline in the optimized mode because frames share the GPU. Throughput improves even if single-frame latency does not drop. [Inference: depends on whether stages are balanced.] |

**Interpretation.** The kernels in this example are the same in both versions, so Nsight Compute would show identical kernel behavior. The entire improvement comes from system-level structure: memory kind, stream concurrency, and where the CPU blocks. This is why Nsight Systems comes first. If, after this restructuring, `preprocess` or `fake_head` dominates the kernel summary, move to Nsight Compute for that kernel. Also note the trade-off between throughput and per-frame latency: double buffering raises throughput but can add queueing delay for an individual frame. Choose the design against the actual deadline requirement.

**Conclusion of the example:** a profile that shows *where the GPU is idle* and *which copies are pageable* identified the improvement directly, with no kernel-level change.

### Worked Example 2: Kernel Diagnosis with Nsight Compute

**Scenario.** A robot transposes a 4096×4096 float image (for example a depth map or a grid layout conversion). The straightforward kernel is slow. Nsight Compute explains why and confirms the fix.

For an $w \times h$ float matrix, the data moved is $D = 2 \cdot w \cdot h \cdot 4$ bytes (one read and one write of every element). For $4096^2$ elements, $D = 134{,}217{,}728$ B. The best-case time is $t_{min} = D / B_{peak}$. For an illustrative 200 GB/s of DRAM bandwidth this is about 0.67 ms, and for 900 GB/s about 0.15 ms.

**Example**

```cpp
// transpose.cu
// Build: nvcc -O3 -lineinfo -std=c++17 -arch=native transpose.cu -o transpose
#include <cuda_runtime.h>
#include <cstdio>
#include <cstdlib>
#include <vector>

#define CUDA_CHECK(call)                                                      \
    do {                                                                      \
        const cudaError_t err_ = (call);                                      \
        if (err_ != cudaSuccess) {                                            \
            std::fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__,           \
                         cudaGetErrorString(err_));                           \
            std::exit(EXIT_FAILURE);                                          \
        }                                                                     \
    } while (0)

constexpr int TILE = 32, ROWS = 8;    // block = 32 x 8 threads, each thread handles 4 rows of the tile

// Input is w columns by h rows (row-major). Output is h columns by w rows.
__global__ void transpose_naive(const float* __restrict__ in, float* __restrict__ out, int w, int h) {
    const int x = blockIdx.x * TILE + threadIdx.x;
    const int y = blockIdx.y * TILE + threadIdx.y;
    for (int j = 0; j < TILE; j += ROWS)
        if (x < w && (y + j) < h)
            out[size_t(x) * h + (y + j)] = in[size_t(y + j) * w + x];   // coalesced read, strided write
}

__global__ void transpose_tiled(const float* __restrict__ in, float* __restrict__ out, int w, int h) {
    __shared__ float tile[TILE][TILE + 1];                              // +1 padding avoids bank conflicts
    int x = blockIdx.x * TILE + threadIdx.x;
    int y = blockIdx.y * TILE + threadIdx.y;
    for (int j = 0; j < TILE; j += ROWS)
        if (x < w && (y + j) < h)
            tile[threadIdx.y + j][threadIdx.x] = in[size_t(y + j) * w + x];   // coalesced read
    __syncthreads();
    x = blockIdx.y * TILE + threadIdx.x;                                // swap block coordinates
    y = blockIdx.x * TILE + threadIdx.y;
    for (int j = 0; j < TILE; j += ROWS)
        if (x < h && (y + j) < w)
            out[size_t(y + j) * h + x] = tile[threadIdx.x][threadIdx.y + j];  // coalesced write
}

using Kernel = void (*)(const float*, float*, int, int);

static float bench(Kernel k, const float* d_in, float* d_out, int w, int h, const char* name) {
    const dim3 block(TILE, ROWS), grid((w + TILE - 1) / TILE, (h + TILE - 1) / TILE);
    for (int i = 0; i < 5; ++i) k\<\<<grid, block\>\>>(d_in, d_out, w, h);   // warm-up
    CUDA_CHECK(cudaGetLastError());
    cudaEvent_t a, b;
    CUDA_CHECK(cudaEventCreate(&a));
    CUDA_CHECK(cudaEventCreate(&b));
    const int iters = 50;
    CUDA_CHECK(cudaEventRecord(a));
    for (int i = 0; i < iters; ++i) k\<\<<grid, block\>\>>(d_in, d_out, w, h);
    CUDA_CHECK(cudaEventRecord(b));
    CUDA_CHECK(cudaEventSynchronize(b));
    float ms = 0.0f;
    CUDA_CHECK(cudaEventElapsedTime(&ms, a, b));
    ms /= iters;
    const double gbps = 2.0 * double(w) * h * sizeof(float) / (ms * 1e-3) / 1e9;
    std::printf("%-16s %8.3f ms   effective %7.1f GB/s\n", name, ms, gbps);
    return ms;
}

int main() {
    const int w = 4096, h = 4096;
    const size_t n = size_t(w) * h;
    std::vector<float> h_in(n), h_out(n);
    for (size_t i = 0; i < n; ++i) h_in[i] = float(i % 1021);

    float *d_in = nullptr, *d_out = nullptr;
    CUDA_CHECK(cudaMalloc(&d_in, n * sizeof(float)));
    CUDA_CHECK(cudaMalloc(&d_out, n * sizeof(float)));
    CUDA_CHECK(cudaMemcpy(d_in, h_in.data(), n * sizeof(float), cudaMemcpyHostToDevice));

    bench(transpose_naive, d_in, d_out, w, h, "naive");
    bench(transpose_tiled, d_in, d_out, w, h, "tiled+padded");

    // Verify the last kernel's result
    CUDA_CHECK(cudaMemcpy(h_out.data(), d_out, n * sizeof(float), cudaMemcpyDeviceToHost));
    size_t bad = 0;
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x)
            if (h_out[size_t(x) * h + y] != h_in[size_t(y) * w + x]) ++bad;
    std::printf("verification: %s\n", bad == 0 ? "PASS" : "FAIL");
    return bad == 0 ? 0 : 1;
}
```

**Profiling commands**

```bash
# First launch of each kernel, full metric set
ncu --set full -k regex:transpose_naive -c 1 -f -o naive ./transpose
ncu --set full -k regex:transpose_tiled -c 1 -f -o tiled ./transpose

# Focused coalescing and conflict check
ncu -k regex:transpose --metrics \
gpu__time_duration.sum,\
dram__throughput.avg.pct_of_peak_sustained_elapsed,\
l1tex__t_sectors_pipe_lsu_mem_global_op_st.sum,\
l1tex__t_requests_pipe_lsu_mem_global_op_st.sum,\
l1tex__data_bank_conflicts_pipe_lsu_mem_shared_op_ld.sum ./transpose
```

**Output**

The table describes the *expected shape* of the evidence. Absolute numbers depend on the GPU and its memory system, and metric availability depends on the Nsight Compute version.

| Evidence | `transpose_naive` | `transpose_tiled` (padded) |
| --- | --- | --- |
| Global store sectors per request | Near 32 (each lane writes to a different sector) | Near 4 (a warp writes 32 consecutive floats) |
| Global load sectors per request | Near 4 | Near 4 |
| Speed Of Light | Low-to-moderate memory throughput. Traffic is inflated by partial-sector writes. | Memory throughput much closer to peak. The kernel is now bandwidth-bound. |
| Shared-memory bank conflicts | Not applicable (no shared memory) | Near zero with padding. Removing the `+1` padding is expected to produce a large conflict count (32-way on column reads). |
| Effective bandwidth vs. $D/t_{min}$ | A small fraction of peak | A large fraction of peak. A remaining gap to peak is normal. |
| Guided analysis rules | Flags uncoalesced global accesses | Typically reports high memory throughput, so further gains require reducing bytes, not restructuring access |

**Interpretation.** Nsight Compute turned "the transpose is slow" into a mechanism. Uncoalesced stores multiply memory transactions, so the kernel moves far more data than the $D$ bytes it logically needs. Staging the tile through shared memory makes both the read and the write coalesced. The padding column eliminates bank conflicts in the shared-memory transposition step. After the fix, the kernel's Speed Of Light is memory-dominated, so the remaining optimization options are about moving fewer bytes (for example avoiding the transpose entirely by changing the consumer's layout, or using FP16 data), not about the access pattern.

**Conclusion of the example:** the diagnosis (sectors per request, bank conflicts, Speed Of Light) was based on counters rather than guesswork, and re-profiling with the same commands verified the effect of each change.

### Regression Checking

- Run a deterministic benchmark workload on dedicated target hardware at a fixed power mode and clock configuration, with the same driver, toolkit, and Nsight versions.
- Collect an Nsight Systems trace of a capture window per commit or nightly. Export to SQLite or CSV and extract stable summary numbers: GPU kernel-busy fraction, p99 per-frame NVTX duration, total copy bytes, number of pageable copies, and kernel launch counts.
- Gate on **structural** metrics that are stable across runs (number of kernels per frame, pageable copy count, bytes copied, registers per thread, local-memory spills from `-Xptxas -v`) and treat raw timing as advisory unless the measurement environment is tightly controlled. Use thresholds that exceed the measured run-to-run noise.
- For kernels under active tuning, store Nsight Compute reports and compare counts (sectors, instructions executed) as well as duration.
- Run `compute-sanitizer` in a separate correctness job, not in the performance job, since it slows execution dramatically.

### Common Pitfalls

- **Profiling debug builds** (`-G`, no optimization). The profile describes code that will never ship.
- **Starting with Nsight Compute.** Tuning a kernel that occupies 5% of frame time while the GPU idles half the frame wastes effort.
- **Treating NVTX CPU ranges as GPU time.** Asynchronous enqueue is not execution.
- **Trusting Nsight Compute durations as production latency.** Replay, cache flushing, and base-clock locking change timing. Use it for relative diagnosis.
- **Concluding concurrency from Nsight Compute.** It serializes kernels. Use Nsight Systems for overlap.
- **Profiling warm-up or startup** and mistaking module loading, JIT, and allocator growth for steady-state cost.
- **Ignoring clocks, power mode, and thermals**, especially on Jetson-class devices.
- **Looking only at mean time.** Real-time failures live in the tail. Capture enough frames to see them.
- **Chasing occupancy as a goal.** Occupancy is a means of hiding latency, not a target. Verify with stall data and throughput.
- **Over-tracing.** Enabling every trace option and long windows creates huge reports and perturbs the run.
- **Mixing tool versions** between target and host, leading to unreadable or misleading reports.
- **Optimizing without a correctness check.** A faster kernel that is wrong is not an optimization. Verify results and run Compute Sanitizer on the final version.
- **Assuming results transfer between GPUs.** Cache sizes, bandwidth, warp-scheduling details, and architecture features differ, so re-profile on the deployment hardware.
- **Treating tool output as universal.** Metric names, section names, and defaults change between versions, so verify on your installation.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `ERR_NVGPUCTRPERM` from `ncu` or GPU metrics unavailable | Counter access restricted to administrators | Run with `sudo`, or set the driver module option to allow non-admin profiling and reload the driver |
| Nsight Compute fails inside a container | Missing capabilities or restricted counters | Add the required capability (for example `SYS_ADMIN`), check driver settings, or profile on the host |
| No CUDA activity in the Nsight Systems report | Wrong process traced, capture range never triggered, or the app forks and `nsys` did not follow | Verify `--capture-range` usage, use `nsys launch` and `nsys start`, check child-process options |
| Report is huge or collection is slow | Too long a window, node-level graph tracing, memory-usage tracking | Shorten the window, use capture ranges, disable unneeded traces |
| Kernel names unreadable | Template-heavy mangled names | Use the demangled-name views or `--kernel-name-base` options, and give kernels short non-templated wrappers for profiling |
| No source view in Nsight Compute | Built without `-lineinfo`, or the source files are not found | Add `-lineinfo`, use `--import-source yes`, or set source folders |
| Durations in Nsight Compute much longer than CUDA-event timing | Replay overhead and clock locking | Compare relatively. Use `--clock-control none` for closer-to-real clocks if appropriate |
| First launches very slow | Lazy module loading, JIT, library initialization | Warm up, build for the exact architecture, consider eager module loading |
| Metric not found | Metric name differs by architecture or version | `ncu --query-metrics`, or use a section instead of individual metrics |
| `nsys stats` report name rejected | Report names changed in your version | `nsys stats --help` to list available reports |

**Key Points**

- Use a top-down workflow: Nsight Systems to find *where time goes across the pipeline*, then Nsight Compute to find *why a specific kernel is slow*.
- Profile optimized builds with `-lineinfo`, on the target hardware, at the deployment power mode, in a steady-state capture window.
- NVTX ranges and the CUDA profiler API make traces readable and focused. NVTX CPU ranges measure enqueue time unless projected onto the GPU timeline.
- Most robotics GPU latency problems are *system-level*: idle gaps, pageable copies, synchronization, allocation in the loop, launch overhead, and process contention. Fix these before tuning kernels.
- In Nsight Compute, read Speed Of Light first and classify the kernel as latency-bound, memory-bound, or compute-bound. Then follow the matching sections: occupancy and stalls, memory workload (sectors per request, bank conflicts), or pipe utilization.
- Roofline reasoning ($P \le \min(P_{peak}, I \cdot B)$) and the minimum-time estimate $t_{min} = D/B_{peak}$ show how much headroom a kernel has and whether to reduce bytes or instructions.
- Nsight Compute replays and serializes kernels and locks clocks by default, so it is valid for *relative* analysis, not for production latency or concurrency conclusions.
- Real-time behavior depends on tails: warm up, preallocate, control clocks, and measure percentiles with CUDA events and Nsight Systems data.
- On shared-DRAM SoCs, memory bandwidth, power mode, and thermal limits are part of the performance picture.
- Automate with SQLite or CSV exports, gate regressions on stable structural metrics, and record tool versions and configuration with every profile.
- Behavior, option names, and metric names vary with GPU architecture, driver, CUDA, and Nsight versions, so validate on your installed toolchain.

**Conclusion**

Effective GPU profiling is a disciplined loop of hypothesis, measurement, and verification. Nsight Systems exposes how the CPU, copy engines, and SMs interact over time, which is where most deadline misses in robotic perception pipelines originate. Nsight Compute then explains the behavior of individual kernels in terms of throughput, memory efficiency, occupancy, and stalls, so that a fix targets the actual bottleneck. Combined with NVTX instrumentation, stable clocks, tail-latency measurement, and scripted regression checks, the tools turn performance work on robots from guesswork into repeatable engineering, and they keep the GPU's contribution to the control and perception timing budget predictable.

**Related Topics**

- CUDA programming model: streams, events, graphs, memory management, and cooperative groups
- CUDA Graphs and kernel fusion for launch-bound pipelines
- TensorRT optimization, quantization (FP16, INT8), and per-layer profiling
- Jetson power modes, thermal management, and DLA, PVA, and video engine usage
- Zero-copy and unified memory design for shared-DRAM SoCs
- Compute Sanitizer: memcheck, racecheck, synccheck, and initcheck
- GPU scheduling, MPS, MIG, and mixed-criticality workload isolation
- Latency tracing across ROS 2 callbacks, DDS, and GPU work (`ros2_tracing`, LTTng) correlated with Nsight timelines
- Roofline analysis and performance modeling for memory-bound kernels
- CPU profiling and memory/cache optimization for the host side of GPU pipelines
- Continuous performance regression testing for GPU code in CI