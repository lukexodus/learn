## Memory Management and Virtual Memory


### Overview

Memory management is the set of kernel mechanisms that allocate, track, protect, and reclaim physical RAM on behalf of processes. In Linux, every process sees a private **virtual address space**, and the kernel together with the CPU's Memory Management Unit (MMU) translates virtual addresses to physical addresses. For robotics and automation systems, where control loops, sensor drivers, perception pipelines, and planners share one machine, memory behavior directly affects determinism, latency, safety, and stability.

**Key Points**

- Virtual memory provides isolation, a uniform address space, and the ability to overcommit and share memory.
- Page faults are normal events, but a page fault inside a real-time control loop can cause deadline misses.
- The Linux page cache, swap, and the OOM killer determine what happens under memory pressure. Behavior varies by kernel version and configuration.
- Real-time robotics code typically locks memory (`mlockall`), pre-faults its stack and heap, and avoids dynamic allocation in the hot path.

---

### Virtual Address Spaces

Each process has its own virtual address space. On x86-64 Linux with 4-level paging, user space typically spans 47 bits (128 TiB), and the kernel occupies the upper half. On AArch64 (common in Jetson, Raspberry Pi, and embedded robot controllers), the configured virtual address size depends on the kernel (39, 48, or 52 bits).

Typical layout of a user process (low to high addresses):

```mermaid
flowchart TB
    K["Kernel space (high addresses)"]
    S["Stack (grows down)"]
    M["Memory-mapped region: shared libs, mmap, thread stacks"]
    H["Heap (brk / grows up)"]
    B["BSS (zero-initialized globals)"]
    D["Data (initialized globals)"]
    T["Text (code, read-only)"]
    K --> S --> M --> H --> B --> D --> T
```

| Region | Purpose | Typical Permissions |
| --- | --- | --- |
| Text | Executable machine code | r-x |
| Data | Initialized globals/statics | rw- |
| BSS | Zero-initialized globals | rw- |
| Heap | `malloc` via `brk`/`sbrk` | rw- |
| mmap area | Shared libraries, anonymous mappings, file mappings | varies |
| Stack | Call frames, locals | rw- |

Address space layout randomization (ASLR) randomizes base addresses of stack, heap, and mmap regions. It is controlled via `/proc/sys/kernel/randomize_va_space`.

**Example**: Inspecting a process's address space

```bash
# Show the memory map of a running ROS 2 node (replace PID)
cat /proc/<PID>/maps

# Extended view with per-mapping RSS, PSS, swap, and dirty pages
cat /proc/<PID>/smaps

# Summarized view
pmap -x <PID>
```

**Output** (abbreviated, illustrative):

```plaintext
55d0c8a00000-55d0c8a21000 r-xp 00000000 08:01 1310725 /opt/robot/bin/controller
55d0c9a20000-55d0c9a41000 rw-p 00000000 00:00 0      [heap]
7f3a2c000000-7f3a2c021000 rw-p 00000000 00:00 0
7ffd5a3f0000-7ffd5a411000 rw-p 00000000 00:00 0      [stack]
```

---

### Paging and Address Translation

Physical memory is divided into fixed-size **page frames** (4 KiB by default on most architectures). Virtual memory is divided into **pages** of the same size. A **page table** maps virtual page numbers to physical frame numbers.

For a 4-level x86-64 page table, a 48-bit virtual address is split as:

$$VA = [PGD_{9} \mid PUD_{9} \mid PMD_{9} \mid PTE_{9} \mid offset_{12}]$$

Each 9-bit index selects an entry in one table level, and the final 12-bit offset selects the byte within the 4 KiB page.

The number of page-table entries needed to map a region of size $S$ with page size $P$ is:

$$N_{pages} = \left\lceil \frac{S}{P} \right\rceil$$

For example, mapping 1 GiB with 4 KiB pages requires $N = 2^{30} / 2^{12} = 262{,}144$ pages.

#### The Translation Lookaside Buffer (TLB)

The TLB is a small hardware cache of recent virtual-to-physical translations. A **TLB hit** avoids a page-table walk; a **TLB miss** requires walking the page tables (several memory accesses). The effective memory access time is approximately:

$$T_{eff} = h \cdot (T_{TLB} + T_{mem}) + (1 - h) \cdot (T_{TLB} + k \cdot T_{mem} + T_{mem})$$

where $h$ is the TLB hit ratio and $k$ is the number of page-table levels walked. Context switches between processes may flush or partially invalidate the TLB (mitigated on modern CPUs via PCID/ASID tags), which is one reason process context switches cost more than thread switches.

```mermaid
flowchart LR
    CPU["CPU issues virtual address"] --> TLB{"TLB hit?"}
    TLB -- Yes --> PA["Physical address"]
    TLB -- No --> PTW["Page table walk"]
    PTW --> PRES{"Page present?"}
    PRES -- Yes --> FILL["Fill TLB"] --> PA
    PRES -- No --> PF["Page fault handler"]
    PF --> LOAD["Allocate frame / read from disk or swap / zero-fill"]
    LOAD --> FILL
    PA --> RAM["Access RAM"]
```

---

### Page Faults

A page fault is an exception raised by the MMU when a translation is missing or a permission check fails. Linux classifies them as:

| Type | Description | Cost |
| --- | --- | --- |
| **Minor fault** | Page is in memory (e.g., page cache or freshly allocated zero page) but not yet mapped in the process page table | Microseconds |
| **Major fault** | Page must be read from disk (file-backed) or swap | Milliseconds (storage-dependent) |
| **Invalid fault** | Access to an unmapped address or permission violation | Results in `SIGSEGV` |

**Demand paging**: `malloc`/`mmap` typically reserves virtual address space only. Physical frames are allocated on first touch, which triggers a minor fault. This is efficient for general workloads but hazardous for real-time loops that touch new memory for the first time during a deadline-critical cycle.

**Copy-on-write (COW)**: After `fork()`, parent and child share physical pages marked read-only. A write triggers a fault, and the kernel copies the page. This is why forking a large process is cheap initially, but write-heavy children gradually increase memory use.

**Example**: Measuring page faults

```bash
# Per-process fault counters (minflt = minor, majflt = major)
ps -o pid,min_flt,maj_flt,cmd -p <PID>

# System-wide statistics
vmstat 1

# Detailed process-level accounting
/usr/bin/time -v ./perception_node

# Trace page faults with perf
sudo perf stat -e page-faults,minor-faults,major-faults ./perception_node
```

---

### Memory Allocation

#### Kernel Physical Allocators

- **Buddy allocator**: Manages physical pages in power-of-two blocks (orders 0 to 10 by default). Splits and merges "buddies" to reduce external fragmentation. View with `cat /proc/buddyinfo`.
- **Slab/SLUB allocator**: Caches frequently allocated kernel objects (inodes, task structs, network buffers). View with `sudo cat /proc/slabinfo` or `slabtop`.
- **CMA (Contiguous Memory Allocator)**: Reserves regions for devices needing physically contiguous buffers (cameras, DMA engines, GPUs). Common on embedded robotics SoCs.

#### User-Space Allocators

`malloc` in glibc uses:

- `brk`/`sbrk` to grow the main heap for small allocations.
- `mmap` for large allocations (default threshold about 128 KiB, dynamically adjusted).
- Per-thread **arenas** to reduce lock contention.

Alternatives such as `jemalloc`, `tcmalloc`, and `mimalloc` may offer different fragmentation and throughput characteristics [Inference: results are workload-dependent and should be benchmarked].

**Example**: Tuning glibc behavior for a long-running robot process

```bash
# Limit number of arenas and disable dynamic mmap threshold adjustment
export MALLOC_ARENA_MAX=2
export MALLOC_MMAP_THRESHOLD_=131072
export MALLOC_TRIM_THRESHOLD_=131072
./robot_controller
```

```c
#include <malloc.h>

int main(void) {
    // Prevent glibc from returning memory to the OS via trimming
    mallopt(M_TRIM_THRESHOLD, -1);
    // Prevent use of mmap for allocations (keeps everything in the heap)
    mallopt(M_MMAP_MAX, 0);
    /* ... */
    return 0;
}
```

---

### Physical Memory Organization

#### Zones and NUMA

Linux divides physical memory into **zones** such as `ZONE_DMA`, `ZONE_DMA32`, `ZONE_NORMAL`, and (on some configurations) `ZONE_MOVABLE`. On multi-socket or heterogeneous systems, **NUMA nodes** group CPUs with their local memory. Accessing remote-node memory is slower.

```bash
cat /proc/zoneinfo
numactl --hardware
numastat -p <PID>
```

Pin a latency-sensitive process to a NUMA node:

```bash
numactl --cpunodebind=0 --membind=0 ./control_loop
```

#### Huge Pages

Huge pages (2 MiB or 1 GiB on x86-64) reduce page-table size and TLB pressure.

- **Explicit huge pages (hugetlbfs)**: Pre-reserved, never swapped.
- **Transparent Huge Pages (THP)**: The kernel merges pages automatically. THP can cause latency spikes during compaction or khugepaged activity, so many real-time deployments disable it.

```bash
# Check THP mode
cat /sys/kernel/mm/transparent_hugepage/enabled

# Disable THP for real-time systems
echo never | sudo tee /sys/kernel/mm/transparent_hugepage/enabled

# Reserve 128 explicit 2 MiB huge pages
echo 128 | sudo tee /proc/sys/vm/nr_hugepages
```

---

### The Page Cache and Buffers

Linux uses otherwise-free RAM as a **page cache** for file data. Reads populate the cache; writes are usually buffered ("dirty" pages) and written back asynchronously by kernel flusher threads. This is why `free` may show little "free" memory while plenty is "available".

```bash
free -h
# Focus on the "available" column, not "free"

cat /proc/meminfo | egrep 'MemTotal|MemFree|MemAvailable|Cached|Dirty|Writeback|SwapTotal|SwapFree'
```

Relevant tunables under `/proc/sys/vm/`:

| Parameter | Meaning |
| --- | --- |
| `dirty_ratio` | Percent of memory at which writing processes are throttled and forced to write back |
| `dirty_background_ratio` | Percent at which background writeback begins |
| `dirty_expire_centisecs` | Age at which dirty data becomes eligible for writeback |
| `vfs_cache_pressure` | Tendency to reclaim dentry/inode caches |

**Robotics relevance**: High-rate logging (rosbag, MCAP, sensor recordings) creates dirty pages. Large writeback bursts can stall other I/O and cause jitter. Consider lowering `dirty_background_ratio`, using dedicated storage for logging, or using `O_DIRECT`/`fdatasync` strategies depending on requirements.

---

### Swap and Memory Reclaim

Under memory pressure, the kernel reclaims pages through:

1. **Dropping clean page-cache pages** (cheap, reloadable from disk).
2. **Writing back dirty pages** then dropping them.
3. **Swapping anonymous pages** to swap space (a swap partition, swap file, or zram).
4. **Invoking the OOM killer** as a last resort.

The `kswapd` kernel thread reclaims in the background when free memory falls below watermarks; **direct reclaim** occurs when an allocating process must reclaim synchronously, which introduces latency.

```bash
# Swappiness: 0-200 on recent kernels (0-100 on older), higher = more eager to swap anonymous memory
cat /proc/sys/vm/swappiness
sudo sysctl vm.swappiness=10

# Active swap devices
swapon --show

# Disable swap entirely (common on hard real-time robot controllers)
sudo swapoff -a
```

**Note**: On embedded robots with flash storage, swap can cause wear and unpredictable latency. Compressed in-RAM swap (`zram`) is a common alternative on memory-constrained boards; its benefit depends on data compressibility.

#### Memory Pressure Signals

Modern kernels expose **Pressure Stall Information (PSI)**:

```bash
cat /proc/pressure/memory
# some avg10=0.00 avg60=0.00 avg300=0.00 total=0
# full avg10=0.00 avg60=0.00 avg300=0.00 total=0
```

PSI values can be used by supervisors to detect memory stalls before an OOM event.

---

### Overcommit and the OOM Killer

Linux allows processes to allocate more virtual memory than physical RAM plus swap (**overcommit**), assuming not all pages will be touched.

| `vm.overcommit_memory` | Behavior |
| --- | --- |
| `0` (default) | Heuristic overcommit: obviously excessive allocations are refused |
| `1` | Always allow; `malloc` almost never fails |
| `2` | Strict accounting: limit is `swap + overcommit_ratio% of RAM` (or `overcommit_kbytes`) |

When physical memory truly runs out, the **OOM killer** selects a victim using `/proc/<PID>/oom_score`, adjusted by `/proc/<PID>/oom_score_adj` (range -1000 to +1000).

```bash
# Protect a safety-critical process from the OOM killer
echo -1000 | sudo tee /proc/$(pidof safety_monitor)/oom_score_adj

# Make a non-critical logger the preferred victim
echo 500 | sudo tee /proc/$(pidof bag_recorder)/oom_score_adj

# Check kernel log for OOM events
dmesg | grep -i 'out of memory'
journalctl -k | grep -i oom
```

For systemd services:

```ini
[Service]
OOMScoreAdjust=-900
MemoryMax=2G
MemoryHigh=1800M
```

Strict overcommit (`vm.overcommit_memory=2`) may produce more predictable failure behavior (`malloc` returns `NULL` instead of a later OOM kill) but can reject allocations that would have worked. Test with your specific workload.

---

### Memory Locking and Real-Time Considerations

For deterministic control loops, avoid page faults and swap-in delays after initialization.

#### `mlock` and `mlockall`

```c
#include <sys/mman.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define STACK_PREFAULT_SIZE (512 * 1024)   // 512 KiB
#define HEAP_PREFAULT_SIZE  (64 * 1024 * 1024)

static void prefault_stack(void) {
    volatile unsigned char dummy[STACK_PREFAULT_SIZE];
    memset((void *)dummy, 0, sizeof(dummy));
}

int realtime_memory_setup(void) {
    // Lock all current and future pages into RAM
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return -1;
    }

    // Prevent the heap from shrinking or using mmap for allocations
    // (glibc-specific tunables; see mallopt in <malloc.h>)
    // mallopt(M_TRIM_THRESHOLD, -1);
    // mallopt(M_MMAP_MAX, 0);

    // Pre-fault the stack so growth does not fault later
    prefault_stack();

    // Pre-fault a heap pool that the real-time thread will draw from
    void *pool = malloc(HEAP_PREFAULT_SIZE);
    if (!pool) return -1;
    memset(pool, 0, HEAP_PREFAULT_SIZE);
    // Keep pool for a custom allocator, or free() only if trimming is disabled
    return 0;
}
```

`mlock` is limited by `RLIMIT_MEMLOCK` unless the process has `CAP_IPC_LOCK`. Configure limits persistently:

```bash
# /etc/security/limits.d/99-realtime.conf
@realtime   -   memlock   unlimited
@realtime   -   rtprio    99
```

Or in systemd: `LimitMEMLOCK=infinity`.

#### Real-Time Memory Rules of Thumb

- Perform all allocation during initialization; use fixed-size pools or arenas (e.g., TLSF allocator, `std::pmr::monotonic_buffer_resource`) inside the control loop.
- Avoid `new`, `delete`, `malloc`, `free`, `std::vector::push_back` growth, and `std::string` construction in the hot path.
- Avoid page-cache-triggering file I/O from real-time threads.
- Disable THP and swap, and consider `isolcpus`/`cpuset` to isolate cores.
- Verify with `perf`, `ftrace`, or `cyclictest` under stress (`stress-ng --vm`).

**Example**: A pre-allocated memory pool in C++

```cpp
#include <array>
#include <cstddef>
#include <memory_resource>
#include <vector>

class ControlLoopMemory {
public:
    ControlLoopMemory()
        : buffer_{}, pool_(buffer_.data(), buffer_.size(), std::pmr::null_memory_resource()) {}

    std::pmr::memory_resource* resource() { return &pool_; }

private:
    // 1 MiB static buffer; touched at startup so pages are resident
    alignas(64) std::array<std::byte, 1 << 20> buffer_;
    std::pmr::monotonic_buffer_resource pool_;
};

void control_cycle(ControlLoopMemory& mem) {
    // Allocations come from the pre-faulted buffer; null_memory_resource
    // throws std::bad_alloc if exhausted rather than calling the system heap.
    std::pmr::vector<double> joint_torques(7, mem.resource());
    // ... compute ...
}
```

---

### Memory-Mapped I/O and Shared Memory

#### `mmap`

`mmap` maps files or anonymous memory into the address space. Common flags:

| Flag | Meaning |
| --- | --- |
| `MAP_PRIVATE` | Copy-on-write mapping, not visible to other processes |
| `MAP_SHARED` | Modifications visible to other mappings and written to the file |
| `MAP_ANONYMOUS` | Not backed by a file (zero-filled) |
| `MAP_POPULATE` | Pre-fault pages at map time |
| `MAP_LOCKED` | Lock pages in RAM |
| `MAP_HUGETLB` | Use explicit huge pages |

```c
#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>

int main(void) {
    size_t len = 4096 * 256;  // 1 MiB
    void *p = mmap(NULL, len, PROT_READ | PROT_WRITE,
                   MAP_PRIVATE | MAP_ANONYMOUS | MAP_POPULATE | MAP_LOCKED,
                   -1, 0);
    if (p == MAP_FAILED) { perror("mmap"); return 1; }
    /* use p ... */
    munmap(p, len);
    return 0;
}
```

#### Shared Memory for Inter-Process Communication

Robotics middleware frequently uses shared memory to pass large messages (images, point clouds) without copying: POSIX shared memory (`shm_open` + `mmap`), `/dev/shm` (tmpfs), or middleware features such as ROS 2 loaned messages with shared-memory transports (e.g., in Fast DDS or Eclipse Cyclone DDS with iceoryx). Availability and configuration depend on the middleware version.

```c
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>
#include <string.h>

int main(void) {
    const char *name = "/robot_state";
    size_t size = 4096;

    int fd = shm_open(name, O_CREAT | O_RDWR, 0600);
    if (fd < 0) { perror("shm_open"); return 1; }
    if (ftruncate(fd, size) != 0) { perror("ftruncate"); return 1; }

    void *ptr = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (ptr == MAP_FAILED) { perror("mmap"); return 1; }

    strcpy((char *)ptr, "joint_state_v1");
    // Another process can shm_open the same name and mmap it.

    munmap(ptr, size);
    close(fd);
    shm_unlink(name);  // Remove when no longer needed
    return 0;
}
```

Synchronization across processes still requires care (process-shared mutexes with `PTHREAD_PROCESS_SHARED`, lock-free ring buffers, or sequence locks).

#### Device Memory and DMA

Sensor and actuator interfaces (cameras, LiDAR, FPGA-based controllers, EtherCAT NICs) often use **DMA**, requiring physically contiguous or IOMMU-mapped buffers. Drivers rely on `dma_alloc_coherent`, CMA, or `dma-buf` for cross-device sharing (e.g., camera to GPU). Userspace can access some devices via `/dev/mem`, `UIO`, or `VFIO`, subject to permissions and kernel configuration (`CONFIG_STRICT_DEVMEM`).

---

### Control Groups (cgroups) for Memory Limits

cgroups v2 enforce per-group memory limits, which is valuable for isolating robotics workloads (perception vs. control vs. logging).

| File | Meaning |
| --- | --- |
| `memory.max` | Hard limit; exceeding triggers reclaim, then OOM within the group |
| `memory.high` | Throttle threshold; triggers aggressive reclaim |
| `memory.min` / `memory.low` | Protection guarantees against reclaim |
| `memory.swap.max` | Swap limit for the group |
| `memory.events` | Counters (`low`, `high`, `max`, `oom`, `oom_kill`) |

**Example**: Confine a perception pipeline

```bash
sudo mkdir /sys/fs/cgroup/perception
echo 4G   | sudo tee /sys/fs/cgroup/perception/memory.max
echo 3500M| sudo tee /sys/fs/cgroup/perception/memory.high
echo 0    | sudo tee /sys/fs/cgroup/perception/memory.swap.max
echo $$   | sudo tee /sys/fs/cgroup/perception/cgroup.procs

# Or with systemd
systemd-run --scope -p MemoryMax=4G -p MemorySwapMax=0 ./perception_node
```

In containerized deployments (Docker, Kubernetes on robot fleets), equivalent flags include `docker run --memory=4g --memory-swap=4g --memory-reservation=3g`.

---

### Monitoring and Diagnostics

| Tool / File | Purpose |
| --- | --- |
| `free -h` | Overall RAM and swap |
| `/proc/meminfo` | Detailed kernel memory counters |
| `/proc/<PID>/status` | `VmSize`, `VmRSS`, `VmSwap`, `VmLck` |
| `/proc/<PID>/smaps_rollup` | Aggregated PSS/RSS/Swap for a process |
| `top` / `htop` | Live per-process memory (`VIRT`, `RES`, `SHR`) |
| `vmstat`, `sar -B` | Paging, swapping, fault rates |
| `slabtop` | Kernel object cache usage |
| `perf`, `ftrace`, `bpftrace` | Fault tracing and latency analysis |
| `valgrind`, `heaptrack`, ASan/LSan/MSan | User-space leak and error detection |
| `/proc/pressure/memory` | PSI memory stall metrics |

Key metrics explained:

- **VSZ/VIRT**: Total virtual address space size (not actual usage).
- **RSS/RES**: Resident set size, the physical pages currently in RAM (includes shared pages counted fully).
- **PSS**: Proportional set size, where shared pages are divided among sharing processes; better for total accounting.
- **USS**: Unique set size, memory freed if the process exits.

**Example**: Detecting a leak in a long-running node

```bash
# Sample RSS every 10 seconds
while true; do
  echo "$(date +%T) $(awk '/VmRSS/{print $2" kB"}' /proc/$(pidof my_node)/status)"
  sleep 10
done

# Heap profiling with heaptrack
heaptrack ./my_node
heaptrack_print heaptrack.my_node.12345.zst | head -50

# AddressSanitizer build
g++ -fsanitize=address -g -O1 -o my_node my_node.cpp
```

---

### Common Memory Bugs and Their Effects

| Bug | Description | Detection |
| --- | --- | --- |
| Memory leak | Allocated memory never freed; RSS grows until OOM | Valgrind, LSan, heaptrack |
| Use-after-free | Access after `free`; undefined behavior | ASan, Valgrind |
| Buffer overflow | Write past allocation bounds | ASan, `-D_FORTIFY_SOURCE=2`, stack protector |
| Double free | Freeing the same pointer twice | ASan, glibc abort messages |
| Heap fragmentation | Free memory scattered in small unusable chunks | `malloc_stats()`, `malloc_info()`, jemalloc profiling |
| Stack overflow | Deep recursion or large locals | Guard pages, `ulimit -s`, ASan |
| Data race on shared memory | Unsynchronized concurrent access | ThreadSanitizer |

In robotics, memory errors can result in erratic actuator commands, so safety-critical code often follows standards and practices such as MISRA C/C++ or AUTOSAR C++14, static allocation policies, and static analysis (Clang-Tidy, Cppcheck, Coverity).

---

### Embedded and Constrained Platforms

On small controllers (Raspberry Pi, Jetson, i.MX, BeagleBone) and in industrial PCs:

- **No MMU (uClinux/MCU)**: Some microcontrollers lack an MMU and therefore lack virtual memory and process isolation. RTOS environments (FreeRTOS, Zephyr, micro-ROS targets) use static allocation and optional MPU (Memory Protection Unit) regions.
- **Unified memory on SoCs**: Jetson-class devices share DRAM between CPU and GPU; large GPU allocations reduce memory available to the CPU. Monitor with `tegrastats` [device-specific].
- **Read-only root and tmpfs**: `/tmp`, `/var/log`, and `/dev/shm` on tmpfs consume RAM; size them appropriately.
- **zram/zswap**: Compressed swap or swap cache reduces flash wear.
- **Kernel command-line options** relevant to memory: `mem=`, `cma=`, `hugepagesz=`, `hugepages=`, `transparent_hugepage=never`, `isolcpus=`, `nohz_full=`.

---

### Practical Configuration Profiles

**Example**: Sysctl profile for a real-time robot controller

```bash
# /etc/sysctl.d/90-robot-rt.conf
vm.swappiness = 0
vm.overcommit_memory = 2
vm.overcommit_ratio = 90
vm.dirty_background_ratio = 2
vm.dirty_ratio = 10
vm.dirty_expire_centisecs = 1000
vm.min_free_kbytes = 65536
kernel.randomize_va_space = 2
```

**Example**: Sysctl profile for a data-recording/perception workstation

```bash
# /etc/sysctl.d/91-robot-perception.conf
vm.swappiness = 10
vm.overcommit_memory = 1
vm.dirty_background_bytes = 268435456   # 256 MiB
vm.dirty_bytes = 1073741824             # 1 GiB
vm.vfs_cache_pressure = 50
```

Apply with `sudo sysctl --system`. These values are starting points [Inference]; effective values depend on RAM size, storage speed, and workload, and should be validated through measurement.

**Example**: Real-time verification workflow

```bash
# 1. Generate memory and CPU stress
stress-ng --vm 2 --vm-bytes 75% --cpu 4 &

# 2. Measure scheduling latency on isolated CPU
sudo cyclictest --mlockall --smp --priority=95 --interval=1000 --duration=10m --histogram=400

# 3. Check for major faults in the real-time process afterward
ps -o pid,min_flt,maj_flt,cmd -p $(pidof rt_controller)
```

---

### Design Guidelines for Robotics Software

**Key Points**

1. **Separate phases**: Initialization (allocate, lock, pre-fault) versus steady-state (no allocation, no blocking I/O).
2. **Bound memory use**: Use fixed-capacity queues and ring buffers; define policies for overflow (drop oldest, drop newest, or fault).
3. **Isolate by priority**: Place non-real-time components (logging, visualization, planning) in separate processes or cgroups so pressure there cannot stall control loops.
4. **Protect critical processes**: Use `oom_score_adj`, cgroup `memory.min`, and watchdogs.
5. **Prefer zero-copy**: Shared memory and loaned messages reduce bandwidth and allocation for large sensor data.
6. **Monitor continuously**: Export RSS, PSS, fault counts, and PSI into diagnostics topics so degradation is detected before failure.
7. **Test under pressure**: Include memory-stress and OOM-injection tests in CI/hardware-in-the-loop pipelines.

**Conclusion**

Linux virtual memory gives robotics software isolation and flexibility, but its default behaviors (demand paging, lazy allocation, page-cache writeback, swap, overcommit, and OOM killing) are tuned for throughput rather than worst-case latency. Achieving reliable robot behavior requires understanding these mechanisms, locking and pre-faulting critical memory, pre-allocating pools, isolating workloads with cgroups and CPU/NUMA placement, tuning `vm.*` parameters, and validating with measurement. Behavior varies with kernel version, architecture, and configuration, so verify on the target platform.

---

**Related Topics**

- Real-time Linux (PREEMPT_RT) and latency tuning
- Process scheduling and CPU isolation (`isolcpus`, `cpuset`, `SCHED_FIFO`)
- Linux control groups and containers for robotics
- Zero-copy transports in ROS 2 (loaned messages, iceoryx, Fast DDS shared memory)
- Custom real-time allocators (TLSF, pool allocators, `std::pmr`)
- DMA, IOMMU, and device drivers for sensors
- Kernel tracing and profiling (`perf`, `ftrace`, `eBPF`)
- Filesystems, I/O schedulers, and logging strategies for high-rate data
- Memory safety tooling and static analysis for safety-critical robotics code