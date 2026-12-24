## CPU Isolation, Affinity, and Cache Effects


### Overview and Motivation

A real-time control workload, such as a 1 kHz joint-torque loop, an EtherCAT master cycle, or a sensor-fusion deadline, is judged by its worst-case latency, not its average throughput. On a general-purpose multicore Linux system, three families of mechanisms erode that worst case:

1. **Scheduling interference:** other runnable tasks, load-balancer migrations, kernel threads, and softirq processing compete for the same core.
2. **Asynchronous events:** device interrupts (IRQs), the periodic scheduler tick, RCU callbacks, timers, and inter-processor interrupts (IPIs, for example TLB shootdowns) interrupt the running task.
3. **Microarchitectural interference:** shared caches, memory bandwidth, SMT sibling threads, TLBs, and coherence traffic change execution time even when no software preempts the task.

Three complementary techniques address these:

- **CPU affinity** restricts where a thread may run, so it is not migrated and does not lose its warm cache state.
- **CPU isolation** keeps everything else off selected cores: general tasks, IRQs, ticks, and kernel housekeeping.
- **Cache-aware design** shapes data layout, memory placement, and (where hardware permits) cache partitioning so the isolated core is not perturbed through shared resources.

**Key Points**

- Affinity alone does not keep other tasks off a core. It only constrains the tasks you pin.
- Isolation of the CPU is not isolation of the memory hierarchy. Shared L3 cache, memory controllers, and SMT siblings remain sources of interference.
- Isolation is a system-wide configuration (boot parameters, IRQ routing, cgroups, service definitions), not a single API call.
- Every claim about latency improvement should be measured on the target hardware and kernel. Behavior varies by kernel version, firmware, and CPU model.

The diagram below shows how jitter sources map to the mitigations covered in this reference.

```mermaid
flowchart LR
    S1["Other tasks on the same CPU"] --> M1["isolcpus / cpuset isolated partition + explicit pinning"]
    S2["Device IRQs"] --> M2["irqaffinity= , /proc/irq/N/smp_affinity_list, managed_irq"]
    S3["Periodic scheduler tick"] --> M3["nohz_full="]
    S4["RCU callback processing"] --> M4["rcu_nocbs= , rcu_nocb_poll"]
    S5["Kernel threads and workqueues"] --> M5["Housekeeping CPUs, workqueue cpumask"]
    S6["Cache, TLB, memory bandwidth contention"] --> M6["Data layout, NUMA binding, SMT policy, CAT/MBA via resctrl"]
    S7["Page faults and swapping"] --> M7["mlockall + pre-faulting"]
    S8["Firmware and power: SMI, C-states, DVFS"] --> M8["BIOS tuning, PM QoS, performance governor"]
```

### Hardware Background

#### Topology

A modern CPU package is a hierarchy:

- **Core:** executes one instruction stream, or two or more with Simultaneous Multithreading (SMT, also called Hyper-Threading). SMT siblings share execution units and L1/L2 caches.
- **Private caches:** L1 instruction (L1i), L1 data (L1d), and usually L2 per core.
- **Shared last-level cache (LLC, usually L3):** shared by a group of cores, so one core's working set can evict another's lines.
- **NUMA nodes:** on multi-socket or chiplet systems, memory is closer to some cores than others.

Inspect topology with:

```bash
lscpu -e                                   # CPU, CORE, SOCKET, NODE, L1d:L1i:L2:L3 ids
lstopo --no-io                             # hwloc graphical/text topology
cat /sys/devices/system/cpu/cpu2/topology/thread_siblings_list
ls /sys/devices/system/cpu/cpu2/cache/     # index0..indexN: level, size, shared_cpu_list
```

#### Approximate access costs

| Level | Typical latency (cycles) | Scope |
| --- | --- | --- |
| L1d | roughly 4–5 | per core |
| L2 | roughly 12–15 | per core (or per core cluster) |
| L3 | roughly 40–70 | shared across cores |
| DRAM | roughly 200+ (often 60–100 ns) | shared, NUMA-dependent |

[Approximate figures; they vary widely by microarchitecture, frequency, and load.]

The average memory access time (AMAT) for a three-level hierarchy is:

$$\text{AMAT} = t_{L1} + m_{L1}\left(t_{L2} + m_{L2}\left(t_{L3} + m_{L3}\, t_{DRAM}\right)\right)$$

Here $t_{Lk}$ is the hit latency of level $k$ and $m_{Lk}$ is its miss rate. A migration or a co-runner that raises $m_{L1}$ and $m_{L2}$ raises AMAT and therefore raises execution time.

#### Cache lines and coherence

- The unit of transfer and coherence is the **cache line**, 64 bytes on most x86-64 and many Arm cores. Some designs use 128 bytes (Apple silicon, for example), and adjacent-line prefetching on some x86 parts makes 128 bytes a commonly used padding size in practice.
- Cores keep caches coherent with a protocol in the MESI family (Modified, Exclusive, Shared, Invalid). When one core writes a line that another core has cached, the line is invalidated in the other core and must be re-fetched on the next access. This is **cache-line ping-pong**.

### CPU Affinity

#### Concepts

An **affinity mask** is the set of CPUs a task may be scheduled on. On Linux the mask is per task (per thread), not per process. New threads and forked children inherit the creator's mask.

| Level | Mechanism |
| --- | --- |
| Thread | `sched_setaffinity(2)`, `pthread_setaffinity_np(3)`, `pthread_attr_setaffinity_np(3)` |
| Command line | `taskset -c 2,3 <cmd>`, `taskset -a -cp 2,3 <PID>` (`-a` applies to all threads) |
| Service | systemd `CPUAffinity=` (and `AllowedCPUs=` on cgroup v2) |
| Cgroup | cpuset controller (`cpuset.cpus`) |
| Container | `docker run --cpuset-cpus=2,3` |
| Interrupt | `/proc/irq/<N>/smp_affinity_list` |

The effective mask is the intersection of the requested mask and the cgroup cpuset. Requesting CPUs outside the cpuset fails (typically `EINVAL`) or is silently narrowed, depending on the call.

**Soft vs hard placement:** an affinity mask that contains one CPU is effectively hard pinning. A mask with several CPUs still lets the scheduler choose among them.

#### Example: an RT thread pinned with SCHED_FIFO and locked memory

`SCHED_FIFO` is a Linux real-time scheduling policy in which a task runs until it blocks, yields, or is preempted by a higher-priority real-time task. It is not time-sliced.

```cpp
// rt_loop.cpp
// Build: g++ -O2 -std=c++17 -pthread rt_loop.cpp -o rt_loop
// Run:   sudo ./rt_loop   (or grant RLIMIT_RTPRIO / CAP_SYS_NICE and RLIMIT_MEMLOCK)
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>
#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

static constexpr int     kCpu      = 2;          // isolated CPU chosen for this loop
static constexpr int     kPrio     = 80;         // SCHED_FIFO priority (1..99)
static constexpr long    kPeriodNs = 1'000'000;  // 1 kHz
static constexpr size_t  kStackPrefault = 256 * 1024;

[[noreturn]] static void die(const char* what, int err) {
    std::fprintf(stderr, "%s: %s\n", what, std::strerror(err));
    std::exit(EXIT_FAILURE);
}

static void prefault_stack() {
    volatile unsigned char buf[kStackPrefault];
    for (size_t i = 0; i < sizeof(buf); i += 4096) buf[i] = 0;  // touch each page
}

static void add_ns(timespec& t, long ns) {
    t.tv_nsec += ns;
    while (t.tv_nsec >= 1'000'000'000L) { t.tv_nsec -= 1'000'000'000L; ++t.tv_sec; }
}

static int64_t diff_ns(const timespec& a, const timespec& b) {  // a - b
    return (a.tv_sec - b.tv_sec) * 1'000'000'000LL + (a.tv_nsec - b.tv_nsec);
}

int main() {
    // 1. Lock all current and future pages to avoid page-fault latency.
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) die("mlockall", errno);

    // 2. Pin this thread to one CPU.
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(kCpu, &set);
    if (int rc = pthread_setaffinity_np(pthread_self(), sizeof(set), &set)) die("setaffinity", rc);

    // 3. Real-time policy and priority.
    sched_param sp{};
    sp.sched_priority = kPrio;
    if (int rc = pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp)) die("setschedparam", rc);

    // 4. Pre-fault the stack after locking memory.
    prefault_stack();

    std::printf("running on CPU %d\n", sched_getcpu());

    // 5. Periodic loop using absolute time to avoid drift.
    timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    int64_t worst = 0;

    for (int i = 0; i < 60'000; ++i) {                 // 60 s at 1 kHz
        add_ns(next, kPeriodNs);
        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);
        } while (rc == EINTR);                         // returns error number, not errno

        timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        const int64_t latency = diff_ns(now, next);    // wake-up lateness
        if (latency > worst) worst = latency;

        // ... control computation goes here ...
    }
    std::printf("worst wake-up latency: %lld ns\n", static_cast<long long>(worst));
    return 0;
}
```

**Python equivalent (Linux):**

```python
import os

os.sched_setaffinity(0, {2})                            # 0 = calling thread
os.sched_setscheduler(0, os.SCHED_FIFO, os.sched_param(80))
print(os.sched_getaffinity(0))
```

Python is generally unsuitable for hard real-time loops (garbage collector, interpreter overhead). Use it for supervision and tooling.

#### Affinity in a ROS 2 style deployment

- Run a whole node under `taskset`, for example in a Python launch file: `Node(package=..., executable=..., prefix='taskset -c 2,3')`. Verify the `prefix` semantics against your distribution's launch API version.
- For finer control, pin individual executor or callback threads with `pthread_setaffinity_np` from inside the node. Whether an executor exposes hooks for this is implementation-dependent; check the client library documentation for your release.
- Some DDS implementations expose thread priority and affinity settings for their internal threads. Availability differs by vendor and version [Unverified for any specific version].
- Fieldbus masters (for example EtherCAT master stacks) typically have a dedicated cyclic thread. Pin it, and steer the NIC's interrupt accordingly (see the IRQ section).

### CPU Isolation Mechanisms on Linux

Isolation removes competing activity from a chosen set of CPUs, the **isolated set**. The remaining CPUs are **housekeeping CPUs**, which absorb interrupts, kernel threads, and ordinary user tasks. At least one CPU must remain a housekeeping CPU.

#### Boot-time parameters

| Parameter | Effect | Notes |
| --- | --- | --- |
| `isolcpus=[flags,]<cpulist>` | Flags: `domain` (default; removes CPUs from scheduler load-balancing domains), `nohz` (as `nohz_full`), `managed_irq` (avoid placing kernel-managed IRQs on these CPUs, best effort) | Domain isolation via this parameter is static; the kernel documentation recommends cpuset partitions for runtime flexibility |
| `nohz_full=<cpulist>` | Stops the periodic tick on a CPU when at most one task is runnable | Needs `CONFIG_NO_HZ_FULL`; historically a residual low-rate tick can remain [Version-dependent] |
| `rcu_nocbs=<cpulist>` | Offloads RCU callback processing to kernel threads that can run on housekeeping CPUs | On many kernels `nohz_full` CPUs are offloaded automatically; specifying both is harmless [Version-dependent] |
| `rcu_nocb_poll` | Offload threads poll instead of being woken via IPI | Trades some housekeeping CPU time for fewer wake-up interrupts |
| `irqaffinity=<cpulist>` | Default CPU set for device IRQs | Point it at housekeeping CPUs |
| `skew_tick=1` | Staggers tick timing across CPUs to reduce lock contention | Mostly relevant for many-core systems [Unverified benefit on small systems] |
| `nohz_full` + `isolcpus` together | Common combination for RT partitions | Verify the resulting masks after boot |

Optional, with trade-offs (test each individually):

- `nowatchdog` or `nmi_watchdog=0` removes watchdog timers and reduces debuggability.
- `processor.max_cstate=1 intel_idle.max_cstate=0` avoids deep-idle wake-up latency at the cost of power and heat (Intel-specific parameters).
- Disabling CPU vulnerability mitigations can change latency but has security consequences. Evaluate against your threat model before touching them.

**Reference boot line** (illustrative 8-CPU controller, CPUs 0–1 housekeeping, 2–3 real-time, 4–7 general):

```text
isolcpus=managed_irq,domain,2-3 nohz_full=2-3 rcu_nocbs=2-3 rcu_nocb_poll irqaffinity=0-1
```

On Debian/Ubuntu-style systems, append this to `GRUB_CMDLINE_LINUX_DEFAULT` in `/etc/default/grub`, run `update-grub`, and reboot. On Raspberry Pi OS, append to the single line in the kernel command-line file (`/boot/firmware/cmdline.txt` on recent releases, `/boot/cmdline.txt` on older ones). On NVIDIA Jetson, modify the `APPEND` line in `extlinux.conf`. Verify each platform's file location for your release.

Verify after reboot:

```bash
cat /proc/cmdline
cat /sys/devices/system/cpu/isolated
cat /sys/devices/system/cpu/nohz_full
```

#### The `domain` isolation gotcha

When a CPU is removed from scheduling domains, the scheduler no longer load-balances onto or off it. A multithreaded process whose affinity mask spans several isolated CPUs can therefore end up with all its threads on one of them. Always pin each real-time thread to a specific CPU explicitly.

#### Runtime isolation with cgroup v2 cpusets

A **cgroup** is a kernel mechanism for grouping processes and applying resource controls. The cpuset controller restricts CPUs and memory nodes. A cpuset partition marked `isolated` removes its CPUs from load balancing at runtime.

```bash
# As root. Assumes cgroup v2 mounted at /sys/fs/cgroup and not managed concurrently by another tool.
echo "+cpuset" > /sys/fs/cgroup/cgroup.subtree_control
mkdir /sys/fs/cgroup/rt
echo 2-3 > /sys/fs/cgroup/rt/cpuset.cpus
echo isolated > /sys/fs/cgroup/rt/cpuset.cpus.partition
cat /sys/fs/cgroup/rt/cpuset.cpus.partition          # expect: isolated
echo <PID> > /sys/fs/cgroup/rt/cgroup.procs          # move a process into the partition
```

Notes:

- If systemd manages your cgroup tree, hand-edited changes outside a delegated subtree may be overwritten. Prefer systemd's `AllowedCPUs=` on a unit or slice.
- The partition state can flip to an "invalid" variant if the CPU assignment conflicts with the parent. Always read `cpuset.cpus.partition` back.
- Placing `SCHED_FIFO` tasks inside non-root cgroups can interact with `CONFIG_RT_GROUP_SCHED` runtime allocation [Version and configuration dependent]. Test with your kernel config.
- Isolated-partition semantics and available flags have evolved across kernel releases. Consult the cgroup v2 document for your kernel.

#### Kernel threads and workqueues

Not everything can be moved off an isolated CPU:

- **Per-CPU kernel threads** (for example `migration/N`, `ksoftirqd/N`, `kworker/N:*` bound workers) exist on every CPU by design. They are usually idle on an isolated CPU unless work is queued there.
- **Unbound workqueues** can be constrained through `/sys/devices/virtual/workqueue/cpumask` (available on kernels that expose it).
- **Timers:** `/proc/sys/kernel/timer_migration` controls whether timers may migrate off idle CPUs. Semantics are version-dependent.
- **vmstat and similar periodic workers** may still run on isolated CPUs; `nohz_full` reduces but does not necessarily eliminate them [Version-dependent].

The kernel source tree includes an admin-guide document on per-CPU kernel threads that lists each source of per-CPU activity and its mitigation. It is the authoritative checklist for your version.

#### PREEMPT_RT considerations

PREEMPT_RT is the fully preemptible kernel configuration (mainline in recent kernels) in which most interrupt handlers run as schedulable kernel threads (`irq/<N>-<name>`). Consequences for isolation:

- IRQ threads have their own scheduling priority and affinity, so you can pin them with `taskset` and tune them with `chrt`.
- Your control thread's priority must be chosen relative to the IRQ threads it depends on, such as the NIC or fieldbus thread. Priority inversion is possible if it is not.
- Use priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`) for locks shared across priorities.

### IRQ Affinity and the I/O Path

By default a device interrupt may be delivered to any CPU. Left unmanaged, a NIC or storage IRQ can land on your isolated core.

```bash
# Inspect
cat /proc/interrupts | head -40
cat /proc/irq/default_smp_affinity                  # hex bitmask for newly registered IRQs

# Steer a specific IRQ to housekeeping CPUs 0-1
echo 0-1 > /proc/irq/<N>/smp_affinity_list

# Ask irqbalance not to touch isolated CPUs (variable name is version-dependent:
# IRQBALANCE_BANNED_CPULIST on newer releases, IRQBALANCE_BANNED_CPUS on older ones)
# Or disable the service on dedicated controllers:
systemctl disable --now irqbalance
```

Points to consider:

- **Managed IRQs** (multi-queue NVMe, some NICs) are placed by the kernel and their affinity cannot be freely rewritten from userspace. `isolcpus=managed_irq` asks the kernel to prefer housekeeping CPUs.
- **NIC queues:** reduce queue count with `ethtool -L <if> combined N`, or map queues to specific CPUs. Receive/Transmit Packet Steering (RPS/XPS) can redirect network softirq work.
- **Locality trade-off:** placing the NIC IRQ on the same core as the consuming RT thread avoids a cross-core handoff but adds interrupt work to the isolated core. Placing it on a housekeeping core keeps the RT core quiet but adds a cross-core wake-up. Measure both.
- **Confirm results:** watch the per-CPU counters for local timer interrupts (`LOC`), rescheduling IPIs (`RES`), function-call IPIs (`CAL`), and TLB shootdowns (`TLB`) in `/proc/interrupts` on the isolated CPUs while the workload runs.

### Cache Effects

#### Why caches matter for determinism

The execution time of a task is not a constant. It depends on cache state. For a task $i$ with warm-cache execution time $C_i^{warm}$, a cold or perturbed cache adds miss penalties:

$$C_i^{cold} = C_i^{warm} + n_{miss}\, t_{penalty}$$

Here $n_{miss}$ is the number of additional misses and $t_{penalty}$ is the average per-miss penalty. In schedulability analysis, the extra delay caused by preemption evicting a task's cache lines is called **cache-related preemption delay (CRPD)**. The schedulability check uses the processor utilization

$$U = \sum_{i} \frac{C_i}{T_i}$$

with $C_i$ the worst-case execution time and $T_i$ the period. Inflating $C_i$ with cache effects raises $U$ without any change to the code. Pinning and isolation shrink the variance of $C_i$ by removing migrations and preemptions.

#### Cache-related effects to know

| Effect | Cause | Symptom | Mitigation |
| --- | --- | --- | --- |
| Cold cache after migration | Task moved to another core; its lines are in the old core's caches | Occasional slow iterations, `cpu-migrations` counter non-zero | Pin the thread |
| Cache pollution | Other tasks or IRQ handlers run on the same core and evict lines | Iteration time varies with system load | Isolate the core; steer IRQs away |
| LLC contention | Other cores evict your lines from shared L3 | Slowdown when neighbours are busy, even on an isolated core | Cache partitioning (CAT), reduce neighbour working sets |
| Memory bandwidth contention | Cores saturate the memory controller | Slowdown on memory-bound loops | Memory Bandwidth Allocation (MBA) where supported, workload placement |
| SMT sibling contention | Sibling thread shares execution units and L1/L2 | Variable IPC | Disable SMT, or isolate/idle both siblings |
| False sharing | Independent variables written by different cores share a cache line | Multi-x slowdown from coherence traffic | Padding and alignment |
| True sharing | Frequent writes to the same shared data | Coherence ping-pong | Per-core data, single-writer designs |
| TLB pressure and shootdowns | Large or scattered working sets; address-space changes in other threads of the same process trigger IPIs | Latency spikes correlated with `TLB` IPI counts | Huge pages, avoid mmap/munmap/mprotect churn in RT processes |
| Page faults | First touch or swapped pages | Large one-off latency outliers | `mlockall` and pre-faulting |
| Remote NUMA memory | Memory allocated on a different node | Higher, more variable latency | Bind CPU and memory to the same node |

#### False sharing in detail

False sharing occurs when two cores write to different variables that occupy the same cache line. Each write invalidates the other core's copy, so the line bounces between the cores even though no data is logically shared.

```cpp
// false_sharing.cpp
// Build: g++ -O2 -std=c++17 -pthread false_sharing.cpp -o fs
// Choose two CPUs that are NOT SMT siblings of each other.
#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <pthread.h>
#include <sched.h>
#include <thread>

constexpr std::size_t kCacheLine = 64;   // use 128 where adjacent-line prefetch or 128 B lines apply

struct Packed {                           // both counters likely share one cache line
    std::atomic<uint64_t> a{0};
    std::atomic<uint64_t> b{0};
};

struct Padded {                           // each counter gets its own cache line
    alignas(kCacheLine) std::atomic<uint64_t> a{0};
    alignas(kCacheLine) std::atomic<uint64_t> b{0};
};

static void pin(int cpu) {
    cpu_set_t s;
    CPU_ZERO(&s);
    CPU_SET(cpu, &s);
    pthread_setaffinity_np(pthread_self(), sizeof(s), &s);
}

template <class T>
double run(int cpuA, int cpuB) {
    T data;
    constexpr uint64_t kIters = 100'000'000;
    const auto t0 = std::chrono::steady_clock::now();
    std::thread ta([&] { pin(cpuA); for (uint64_t i = 0; i < kIters; ++i) data.a.fetch_add(1, std::memory_order_relaxed); });
    std::thread tb([&] { pin(cpuB); for (uint64_t i = 0; i < kIters; ++i) data.b.fetch_add(1, std::memory_order_relaxed); });
    ta.join();
    tb.join();
    return std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
}

int main() {
    std::printf("packed: %.3f s\n", run<Packed>(2, 3));
    std::printf("padded: %.3f s\n", run<Padded>(2, 3));
}
```

**Output**

The program prints two elapsed times. The padded variant is normally noticeably faster than the packed one because the packed variant forces coherence traffic on every increment. [Inference: the magnitude depends on the CPU, the interconnect, and whether the two cores share an L2 or L3 slice; measure on your target.]

To locate false sharing in a real program, sample cache-to-cache transfers with `perf c2c`:

```bash
perf c2c record -- ./my_robot_app
perf c2c report --stdio
```

Look for cache lines with high "HITM" (hit-modified) counts accessed from different cores at different offsets within the same 64-byte line.

C++17 provides `std::hardware_destructive_interference_size` in `<new>` as a portable padding constant. Some compilers warn about using it in headers because its value can differ across compiler flags or targets, so a fixed constant per target is often used instead.

#### Data layout guidance for real-time loops

- Keep the loop's working set within L2 when possible. Prefer structure-of-arrays or compact structs over pointer-chasing containers.
- Separate hot, frequently written fields from read-mostly data. Give each writer thread its own cache-line-aligned state.
- For cross-core communication, use a single-producer single-consumer (SPSC) ring buffer with the producer and consumer indices on separate cache lines. This avoids locks and limits coherence traffic to the data actually transferred.
- Pre-allocate all memory at startup, touch it once (pre-fault), and avoid `malloc`/`new` in the periodic path.
- Avoid unbounded structures (`std::map` rebalancing, `std::vector` growth) inside the deadline-critical section.

#### Memory locking, huge pages, and NUMA

- **`mlockall(MCL_CURRENT | MCL_FUTURE)`** prevents pages from being swapped out. Combine it with pre-touching heap and stack so first-touch faults occur during initialization, not during the control loop.
- **Transparent Huge Pages (THP)** can add background compaction latency through `khugepaged`. Many RT guides recommend disabling it or using explicit huge pages (`hugetlbfs`) for large buffers [Effect is workload- and version-dependent; measure].
- **Automatic NUMA balancing** (`kernel.numa_balancing`) can introduce page-fault hinting overhead. It is commonly disabled on RT systems [Measure on your workload].
- **NUMA placement:** allocate on the same node as the pinned CPU using `numactl --cpunodebind=N --membind=N`, `mbind(2)`, or `set_mempolicy(2)`. Memory is normally placed on first touch, so pin first, then allocate and touch.

#### SMT (Hyper-Threading)

An SMT sibling shares core resources with the RT thread, so its activity can change RT execution time. Options:

```bash
# Discover siblings
cat /sys/devices/system/cpu/cpu2/topology/thread_siblings_list

# Disable SMT at runtime (kernels since roughly 4.19) or with the 'nosmt' boot option
echo off > /sys/devices/system/cpu/smt/control
```

If you keep SMT on, isolate both siblings of an RT core together, or keep the sibling idle. Never leave one sibling isolated and the other running general work.

#### Hardware cache and bandwidth partitioning (resctrl)

Some CPUs support **Cache Allocation Technology (CAT)** (Intel RDT, AMD QoS extensions, and Arm MPAM in some designs), which assigns portions of the L3 to groups of tasks or CPUs. Linux exposes this through the `resctrl` filesystem.

Check hardware support:

```bash
grep -o -E 'cat_l3|cdp_l3|cat_l2|mba|rdt_a' /proc/cpuinfo | sort -u
```

Example partitioning an L3 whose capacity bitmask is 12 bits wide (read the real width from `info/L3/cbm_mask`):

```bash
mount -t resctrl resctrl /sys/fs/resctrl
cat /sys/fs/resctrl/info/L3/cbm_mask         # e.g. fff  (12 ways)
cat /sys/fs/resctrl/info/L3/min_cbm_bits     # minimum contiguous bits per group

mkdir /sys/fs/resctrl/rt_grp
echo "L3:0=00f" > /sys/fs/resctrl/rt_grp/schemata   # 4 ways on cache id 0 for the RT group
echo "L3:0=ff0" > /sys/fs/resctrl/schemata          # remaining ways for the default group
echo 2-3      > /sys/fs/resctrl/rt_grp/cpus_list    # CPUs 2-3 use the RT partition
# or assign tasks explicitly:
echo <PID> > /sys/fs/resctrl/rt_grp/tasks
```

Notes:

- Capacity bitmasks must be contiguous, and non-overlapping masks give true isolation.
- The `schemata` format and the set of controls (L2, L3, MBA, CDP) vary by CPU.
- Availability is hardware-specific. Common embedded Arm boards used in robotics generally do not expose it [Unverified for each SoC; check the vendor documentation].
- Some Intel parts support cache pseudo-locking through resctrl for pinning a small region in cache. It is hardware- and kernel-version-dependent.
- Software page coloring as a cache-partitioning technique appears in research literature but is not part of mainline Linux [Inference from current mainline; verify against your kernel].

#### Power and firmware sources of jitter

- **CPU idle states (C-states):** wake-up from deep idle takes time. A process can request low latency by holding `/dev/cpu_dma_latency` open with the value 0 written as a 32-bit integer; the request lasts while the file descriptor stays open.
- **Frequency scaling (DVFS):** use the `performance` governor (`cpupower frequency-set -g performance`) for predictable timing, and watch for thermal throttling on fanless robot enclosures.
- **System Management Interrupts (SMIs):** firmware-level interruptions invisible to the OS. They show up as unexplained latency and can be counted with `turbostat` (SMI column) or detected with `hwlatdetect`. Mitigation is BIOS/firmware configuration.

```c
#include <fcntl.h>
#include <stdint.h>
#include <unistd.h>

int fd = open("/dev/cpu_dma_latency", O_WRONLY);
int32_t target_us = 0;
write(fd, &target_us, sizeof(target_us));
/* keep fd open for as long as low wake-up latency is required */
```

### Reference Configuration

The following ties the pieces together for an illustrative 8-CPU robot controller with no SMT.

(svg_diagram) The figure shows the CPU partitions and the shared cache levels beneath them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-label="CPU partitioning and shared cache hierarchy (svg_diagram)">
<title>CPU Partitioning and Shared Cache Hierarchy (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">CPU Partitioning and Shared Cache Hierarchy (svg_diagram)</text>
<rect x="20" y="50" width="80" height="90" rx="6" fill="#cfe2ff" stroke="#3b6fb6" />
<text x="60" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 0</text>
<text x="60" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="110" y="50" width="80" height="90" rx="6" fill="#cfe2ff" stroke="#3b6fb6" />
<text x="150" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 1</text>
<text x="150" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="200" y="50" width="80" height="90" rx="6" fill="#c9edc9" stroke="#2f8a2f" />
<text x="240" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 2</text>
<text x="240" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="290" y="50" width="80" height="90" rx="6" fill="#c9edc9" stroke="#2f8a2f" />
<text x="330" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 3</text>
<text x="330" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="380" y="50" width="80" height="90" rx="6" fill="#e6e6e6" stroke="#777777" />
<text x="420" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 4</text>
<text x="420" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="470" y="50" width="80" height="90" rx="6" fill="#e6e6e6" stroke="#777777" />
<text x="510" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 5</text>
<text x="510" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="560" y="50" width="80" height="90" rx="6" fill="#e6e6e6" stroke="#777777" />
<text x="600" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 6</text>
<text x="600" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>
<rect x="650" y="50" width="80" height="90" rx="6" fill="#e6e6e6" stroke="#777777" />
<text x="690" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CPU 7</text>
<text x="690" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">L1 / L2</text>

<text x="105" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#3b6fb6`">Housekeeping (0-1)</text>

<text x="105" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#333333`">IRQs, kthreads, systemd, SSH</text>

<text x="285" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#2f8a2f`">Isolated RT (2-3)</text>

<text x="285" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#333333`">Pinned SCHED_FIFO loops</text>

<text x="555" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#555555`">General (4-7)</text>

<text x="555" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#333333`">Perception, planning, logging, UI</text>

<rect x="20" y="205" width="710" height="44" rx="6" fill="#fff3cd" stroke="#b58900" />
<text x="375" y="232" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Shared L3 (LLC): contention crosses partitions unless CAT is used</text>
<rect x="20" y="265" width="710" height="40" rx="6" fill="#f8d7da" stroke="#a94442" />
<text x="375" y="290" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Memory controller and DRAM: shared bandwidth, NUMA locality</text>

<text x="20" y="335" font-family="sans-serif" font-size="11" fill="`#333333`">CPU isolation removes scheduler, IRQ, and tick interference. It does not by itself isolate L3, DRAM bandwidth, or SMT siblings.</text>

<text x="20" y="352" font-family="sans-serif" font-size="11" fill="`#333333`">Illustrative layout for an 8-CPU controller without SMT.</text>

</svg>

**Step 1: boot parameters** (see the reference boot line above).

**Step 2: systemd defaults and a real-time service**

```ini
# /etc/systemd/system.conf   (under [Manager])
CPUAffinity=0-1
```

```ini
# /etc/systemd/system/rt-control.service
[Unit]
Description=Robot real-time control loop

[Service]
ExecStart=/opt/robot/bin/rt_control
CPUAffinity=2 3
# AllowedCPUs=2-3          # cgroup v2 cpuset delegation, systemd version-dependent
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
LimitRTPRIO=99
LimitMEMLOCK=infinity
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

`CPUAffinity=` in `system.conf` sets the default for PID 1 and, by inheritance, for services that do not override it, so ordinary services stay on housekeeping CPUs while the RT unit overrides it.

**Step 3: containerized deployment**

```bash
docker run --rm \
  --cpuset-cpus="2,3" \
  --cap-add=SYS_NICE \
  --ulimit rtprio=99 \
  --ulimit memlock=-1 \
  my-robot-image
```

On Kubernetes, the kubelet's static CPU Manager policy grants exclusive CPUs to Guaranteed-QoS pods that request integer CPU counts, and `reservedSystemCPUs` marks housekeeping CPUs. Exact behavior depends on the Kubernetes version and container runtime. Real-time scheduling inside containers also depends on the runtime and cgroup configuration [Verify for your stack].

**Step 4: IRQ steering**

```bash
systemctl disable --now irqbalance          # on a dedicated controller
for irq in $(ls /proc/irq | grep -E '^[0-9]+$'); do
    echo 0-1 > /proc/irq/$irq/smp_affinity_list 2>/dev/null
done
```

Some IRQs reject the write (managed IRQs, or IRQs with a fixed affinity), so treat errors as expected and re-inspect `/proc/interrupts` afterwards.

### Measuring and Verifying

Isolation must be validated under load, both with the real workload and with synthetic interference on the non-isolated cores.

| Goal | Tool and command |
| --- | --- |
| Confirm isolation masks | `cat /sys/devices/system/cpu/isolated`; `cat /sys/devices/system/cpu/nohz_full` |
| Where do threads run? | `ps -eLo pid,tid,psr,cls,rtprio,comm` (`psr` is the current CPU) |
| Task affinity and policy | `taskset -cp <PID>`; `chrt -p <PID>` |
| Interrupt leakage | `watch -d -n1 "grep -E 'CPU |
| Migrations and switches | `perf stat -e cpu-migrations,context-switches -p <PID> -- sleep 30` |
| Cache behavior | `perf stat -e cache-references,cache-misses,L1-dcache-load-misses -C 2 -- sleep 10` (event names vary by CPU) |
| False sharing | `perf c2c record` / `perf c2c report` |
| Wake-up latency | `cyclictest -m -n -p 80 -i 1000 -a 2 -t 1 -D 10m` |
| OS noise on a CPU | `rtla osnoise top -c 2-3 -d 10m`; `rtla timerlat top -c 2-3 -d 10m` (options vary by version) |
| Firmware-level latency | `hwlatdetect` (from rt-tests); `turbostat` for SMI counts |
| Generate background load | `stress-ng --cpu 4 --vm 2 --taskset 4-7 --timeout 10m` |

**Interpreting cyclictest output** (format illustration only; values are placeholders, not measurements):

```text
T: 0 ( 1234) P:80 I:1000 C: 600000 Min:      3 Act:      5 Avg:      5 Max:     18
```

`Max` is the metric that matters for hard deadlines. Run long enough to observe rare events, and compare runs with and without background load. A latency budget should be based on the observed distribution's tail plus a safety margin, not the average.

The OS-noise and timer-latency tracers (`osnoise`, `timerlat`, and the `rtla` front-end) exist in recent kernels. The exact kernel versions that introduced them and their supported options should be confirmed against your kernel's tracing documentation [Unverified exact versions].

### Common Pitfalls

- **Pinning everything to one busy real-time core:** a `SCHED_FIFO` task that never blocks can starve kernel threads bound to that CPU. Linux's RT throttling (`kernel.sched_rt_runtime_us`, default 950000 of a 1000000 µs period) is a safety net. Setting it to `-1` removes the net, so do that only with a watchdog strategy.
- **Assuming affinity implies exclusivity:** without `isolcpus` or an isolated cpuset, other tasks may still run on the pinned core.
- **Forgetting `domain` isolation removes load balancing:** unpinned threads inside an isolated set can pile onto one CPU.
- **Leaving irqbalance running:** it may redistribute IRQs onto isolated cores.
- **Ignoring SMT siblings:** isolating one sibling but not the other reintroduces contention.
- **Cross-core locks:** a real-time thread blocking on a mutex held by a lower-priority thread on another core suffers priority inversion. Use priority-inheritance mutexes or lock-free structures.
- **Mapping churn in a shared address space:** `munmap`, `mprotect`, and similar calls in non-RT threads of the same process can trigger TLB-shootdown IPIs on the RT core. Prefer separate processes for RT and non-RT work, communicating via shared memory.
- **Testing only when idle:** isolation problems often appear only under combined CPU, memory, and I/O load.
- **Virtual machines:** vCPU pinning on the host, host-side isolation, and paravirtual clock behavior all matter. Guest-side isolation alone cannot remove host scheduling delays.
- **CPU hotplug and cgroup changes:** offlining a CPU or reconfiguring cpusets can modify affinity masks of running tasks. Re-check masks after such events.
- **Version drift:** parameter names, flags, and defaults change across kernel and systemd releases. Treat any tuning recipe as a starting point and confirm it against the documentation for the exact versions deployed.

### Design Checklist for a Real-Time Robotics Controller

1. Establish the timing budget: period, deadline, and acceptable jitter for each loop.
2. Choose the partition: housekeeping CPUs, isolated RT CPUs, and general-purpose CPUs. Decide SMT policy.
3. Configure boot parameters (`isolcpus`, `nohz_full`, `rcu_nocbs`, `irqaffinity`) or cpuset partitions.
4. Route device IRQs, especially the fieldbus or NIC IRQ, according to the locality trade-off.
5. In code: pin threads, set `SCHED_FIFO`, `mlockall`, pre-fault, pre-allocate, use absolute-time periodic sleeps.
6. Lay out shared data on cache-line boundaries and use single-writer or SPSC patterns.
7. Bind memory to the local NUMA node where relevant.
8. Where hardware supports it, partition LLC and memory bandwidth with resctrl.
9. Pin firmware-level behavior: performance governor, limited C-states, SMI review.
10. Validate with cyclictest/rtla under stress, record the tail distribution, and re-validate after any kernel, firmware, or workload change.

**Conclusion**

Deterministic timing on a multicore Linux platform comes from layering several controls: affinity so that a thread stays put, isolation so that nothing else intrudes on its core, and cache- and memory-aware design so that shared hardware resources do not silently reintroduce jitter. Each layer removes one class of interference, and none is sufficient alone. Because behavior varies by kernel version, hardware, and firmware, the configuration must be verified by measurement on the deployed target, with attention to the tail of the latency distribution.

**References**

Consult the versions matching your deployed kernel and distribution. Paths and file names can differ between releases [Unverified for any specific release].

- Linux kernel documentation: `admin-guide/kernel-parameters` (`isolcpus`, `nohz_full`, `rcu_nocbs`, `irqaffinity`), `admin-guide/cgroup-v2` (cpuset controller and partitions), `admin-guide/kernel-per-CPU-kthreads`, `timers/no_hz`, IRQ affinity documentation, resctrl documentation (x86 `resctrl`), and the `osnoise` and `timerlat` tracer documents.
- Manual pages: `sched(7)`, `sched_setaffinity(2)`, `pthread_setaffinity_np(3)`, `cpuset(7)`, `numa(7)`, `mlockall(2)`, `taskset(1)`, `chrt(1)`, `perf-stat(1)`, `perf-c2c(1)`.
- rt-tests project documentation (`cyclictest`, `hwlatdetect`) and the Linux Foundation real-time (PREEMPT_RT) wiki.
- Ulrich Drepper, "What Every Programmer Should Know About Memory" (2007), for cache and memory-hierarchy background.
- CPU vendor optimization manuals and the RDT/QoS documentation for your specific processor.

**Related Topics**

- PREEMPT_RT configuration, threaded IRQs, and priority tuning
- Priority inversion, priority inheritance, and lock-free/wait-free data structures
- Lock-free SPSC ring buffers and shared-memory IPC between RT and non-RT processes
- NUMA-aware memory allocation and huge-page management
- Intel RDT (CAT, MBA, CMT/MBM) and Arm MPAM in depth
- Kernel tracing for latency analysis (`ftrace`, `trace-cmd`, `osnoise`, `timerlat`)
- Timer subsystem, clock sources, and high-resolution timers
- Real-time scheduling analysis (rate-monotonic, EDF, `SCHED_DEADLINE`) including cache-related preemption delay
- Fieldbus real-time networking (EtherCAT, TSN) and NIC tuning
- Container and virtualization strategies for real-time workloads