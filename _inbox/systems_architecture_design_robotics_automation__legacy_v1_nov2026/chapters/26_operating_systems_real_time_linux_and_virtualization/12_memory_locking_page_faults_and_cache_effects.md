## Memory Locking, Page Faults and Cache Effects


### Overview

In a robotics or automation controller, the worst-case latency of a control cycle matters more than its average. A 1 kHz joint controller has a 1 ms period. A single page fault that waits on storage can take several milliseconds, which blows through several consecutive deadlines. Cache and TLB misses are smaller, and they cause the run-to-run jitter that limits how tight a deterministic loop can be.

Three mechanisms interact:

| Mechanism | What it does | Real-time hazard | Primary mitigation |
| --- | --- | --- | --- |
| Demand paging | Maps physical memory lazily on first touch | Page-fault latency, possibly disk I/O | Memory locking and pre-faulting |
| Swapping and reclaim | Evicts pages to storage under memory pressure | Major faults at unpredictable moments | `mlock`/`mlockall`, disable swap, cgroup limits |
| CPU caches and TLB | Hide DRAM latency through locality | Variable access time, interference between cores | Data layout, huge pages, cache partitioning, CPU isolation |

**Key Points**

- Locking memory removes major faults caused by reclaim and swap. It does not by itself guarantee zero page faults or warm caches.
- Pre-faulting (writing to every page before the control loop starts) removes first-touch faults.
- Cache and TLB behavior is controlled by data layout, page size, and isolation from other workloads.
- The standard design is a two-phase lifecycle: initialize, lock and pre-fault first, then run a steady-state loop that does not allocate.

**Note:** Behavior described here varies with kernel version, CPU architecture, kernel configuration, and cgroup/virtualization setup. Verify on the target hardware.

---

### Virtual Memory Refresher

Each process sees a virtual address space. The MMU translates virtual addresses to physical addresses using multi-level page tables, and the TLB (Translation Lookaside Buffer) caches recent translations. For page size $P$:

$$\text{VPN} = \left\lfloor \frac{VA}{P} \right\rfloor, \qquad \text{offset} = VA \bmod P$$

Key facts for x86-64 and AArch64 Linux:

- The base page size is typically 4 KiB. Huge pages are typically 2 MiB or 1 GiB on x86-64, and some AArch64 configurations use 16 KiB or 64 KiB base pages.
- Linux uses demand paging. `mmap`, `brk` and stack growth reserve virtual address space but usually do not assign physical pages until first access.
- A page-table walk on a TLB miss on x86-64 with 4-level paging needs up to four dependent memory references. With 5-level paging (LA57) it needs up to five.

**TLB reach** is the memory covered by the TLB without misses, with $N_{TLB}$ entries:

$$\text{Reach} = N_{TLB} \times P$$

For example, 64 entries with 4 KiB pages cover only 256 KiB. The same 64 entries with 2 MiB pages cover 128 MiB. This is why huge pages reduce TLB misses for large working sets such as point clouds, occupancy grids, and neural network weights.

---

### Page Faults

A page fault is a synchronous CPU exception raised when a memory access cannot be completed by the hardware translation path. The kernel's handler decides whether to fix the mapping and retry or to signal the process.

#### Fault Classification

| Type | Cause | Typical cost | Real-time impact |
| --- | --- | --- | --- |
| Minor (soft) fault | Page is in memory but not yet mapped in this process's page table: first touch of anonymous memory (zero-fill), page cache hit, or copy-on-write | Roughly sub-microsecond to a few microseconds [Inference: order of magnitude only, measure per platform] | Small, but non-deterministic and can take locks |
| Major (hard) fault | Page must be read from storage (file-backed page not cached, or swapped-out page) | Tens of microseconds (NVMe) to milliseconds (HDD, network storage) | Severe: can cause deadline misses |
| Invalid fault | Address not in any valid mapping, or permissions violation | N/A | `SIGSEGV` or `SIGBUS` |

Other fault sources worth knowing:

- **Copy-on-write (CoW):** after `fork()`, both processes share pages read-only, and the first write by either triggers a fault and a page copy.
- **Zero-page reads:** reading untouched anonymous memory may map a shared zero page, so a later write faults again. Read-touching is therefore not enough to pre-fault.
- **NUMA balancing hinting faults:** when automatic NUMA balancing is enabled, the kernel periodically unmaps pages to sample access locality, which produces additional minor faults.
- **Dirty tracking on file-backed shared mappings:** a write after writeback can fault so the kernel can mark the page dirty again, even if the page is locked.
- **`userfaultfd`:** faults deliberately delegated to user space (used by live migration and some custom allocators).

#### Fault Handling Path

```mermaid
flowchart TD
    A["CPU accesses virtual address"] --> B{"TLB hit?"}
    B -- Yes --> Z["Access proceeds via cache hierarchy"]
    B -- No --> C["Hardware page-table walk"]
    C --> D{"PTE present and permissions OK?"}
    D -- Yes --> E["Fill TLB and retry access"]
    D -- No --> F["Exception: kernel page-fault handler"]
    F --> G{"Valid VMA and access allowed?"}
    G -- No --> H["Deliver SIGSEGV or SIGBUS"]
    G -- Yes --> I{"Where is the page content?"}
    I -- "Anonymous, page cache, or CoW source in RAM" --> J["Minor fault: allocate or map page, update PTE"]
    I -- "On storage or in swap" --> K["Major fault: block on I/O, then map page"]
    J --> E
    K --> E
```

#### Cost Model

The classic effective access time for fault probability $p$, memory access time $t_{mem}$, and fault service time $t_{fault}$ is:

$$EAT = (1 - p)\, t_{mem} + p\, t_{fault}$$

**Example:** $t_{mem} = 100$ ns, $t_{fault} = 5$ ms (a major fault on a slow disk), $p = 10^{-6}$:

$$EAT \approx (1 - 10^{-6}) \cdot 100 + 10^{-6} \cdot 5{,}000{,}000 \approx 105 \text{ ns}$$

The average degrades only about 5%, which looks harmless, but the worst case is a 5 ms stall. For a 1 kHz loop that is five missed periods. Real-time analysis therefore uses maximum latency, not $EAT$.

#### Observing Page Faults

```bash
# Per-process fault counts (minor and major)
/usr/bin/time -v ./my_controller

# Live and aggregate counts with perf
perf stat -e page-faults,minor-faults,major-faults -p <PID> -- sleep 10

# Where faults come from (user-space call stacks)
perf record -e page-faults -g -p <PID> -- sleep 10
perf report

# Fields in /proc
grep -E 'VmLck|VmRSS|VmSwap' /proc/<PID>/status
awk '{print "minflt="$10, "majflt="$12}' /proc/<PID>/stat

# Trace every user-space fault with timestamps
trace-cmd record -e exceptions:page_fault_user -P <PID>
```

In code, `getrusage` provides cheap counters:

```c
#define _GNU_SOURCE
#include <sys/resource.h>

static inline long thread_minor_faults(void)
{
    struct rusage ru;
    getrusage(RUSAGE_THREAD, &ru);   /* Linux-specific: per-thread counters */
    return ru.ru_minflt;
}

static inline long thread_major_faults(void)
{
    struct rusage ru;
    getrusage(RUSAGE_THREAD, &ru);
    return ru.ru_majflt;
}
```

---

### Memory Locking

Memory locking tells the kernel that specified pages must stay resident in RAM. Locked pages are placed on the kernel's unevictable list and are not candidates for swap-out or page-cache reclaim.

#### API Summary

| Call | Effect |
| --- | --- |
| `mlock(addr, len)` | Locks pages overlapping the range and, by default, faults them in |
| `mlock2(addr, len, MLOCK_ONFAULT)` | Locks pages as they are first touched instead of populating immediately (Linux 4.4+) |
| `munlock(addr, len)` | Unlocks the range |
| `mlockall(MCL_CURRENT)` | Locks all currently mapped pages |
| `mlockall(MCL_FUTURE)` | Locks all pages mapped later (heap growth, new `mmap`, thread stacks) |
| `mlockall(MCL_CURRENT | MCL_FUTURE)` | Both. This is the common real-time initialization call |
| `mlockall(... | MCL_ONFAULT)` | Lock-on-first-touch semantics (Linux 4.4+) |
| `munlockall()` | Releases all locks |
| `mmap(... MAP_LOCKED ...)` | Locks a new mapping at creation. Unlike `mlock`, population failures may not be reported |

#### Privileges and Limits

- Locked memory is limited by `RLIMIT_MEMLOCK` unless the process has `CAP_IPC_LOCK`. The default limit was historically 64 KiB and is 8 MiB on newer kernels (5.16+). Both are far too small for most controllers.
- Locked pages count against cgroup memory limits. If a container's memory limit is too low, `mlock` fails or the OOM killer activates.
- Locked memory cannot be reclaimed, so over-locking starves the rest of the system.

```bash
# /etc/security/limits.d/99-realtime.conf (PAM-based sessions)
@realtime   -   rtprio    99
@realtime   -   memlock   unlimited

# systemd service unit
# [Service]
# LimitMEMLOCK=infinity
# LimitRTPRIO=99
# AmbientCapabilities=CAP_IPC_LOCK CAP_SYS_NICE

# Containers (Docker example)
# docker run --ulimit memlock=-1:-1 --cap-add IPC_LOCK --cap-add SYS_NICE ...

# Verify
ulimit -l
grep Mlocked /proc/meminfo
grep -E 'VmLck' /proc/<PID>/status
grep -E '^Locked:' /proc/<PID>/smaps | sort | uniq -c
```

#### What Locking Does and Does Not Guarantee

| Guaranteed | Not guaranteed |
| --- | --- |
| Pages are not swapped out or reclaimed while locked | Pages are not migrated: compaction, NUMA migration and memory hot-remove may move a locked page and briefly unmap it, causing a minor fault (behavior varies by kernel version and configuration) |
| No major faults from swap-in on locked anonymous memory | Locks are not inherited by `fork()` children and are removed by `exec()` |
| Newer mappings are locked when `MCL_FUTURE` is set | CoW faults after `fork()` can still occur in the parent on first write |
|  | Data stays in CPU caches. Locking is about RAM residency, not cache residency |
|  | Locks do not protect against the hypervisor swapping guest memory out |

**Key Points**

- `mlockall(MCL_CURRENT | MCL_FUTURE)` early in `main()` is the standard recipe, but it must be followed by pre-faulting and allocator configuration.
- With `MCL_FUTURE`, a later `mmap` or `brk` can fail with `ENOMEM` if limits are exceeded. Check return values after startup, not just at lock time.
- Large `mlockall(MCL_CURRENT)` calls take noticeable time because pages are populated. Do this during initialization, never inside the control loop.

#### Allocator Configuration (glibc)

glibc's `malloc` may return memory to the OS (heap trimming) or satisfy large requests with separate `mmap` regions that are later unmapped. Both reintroduce faults on reuse. Typical real-time configuration:

```c
#include <malloc.h>

/* Never use mmap for allocations; keep everything in the brk heap */
mallopt(M_MMAP_MAX, 0);

/* Never trim the top of the heap back to the OS */
mallopt(M_TRIM_THRESHOLD, -1);   /* disables trimming */
```

Even with this, `malloc` is generally not deterministic in latency (locks, fragmentation, arena growth). The robust approach is to avoid heap allocation in the steady-state loop entirely.

---

### Pre-Faulting Strategies

Locking guarantees residency once pages exist. Pre-faulting forces those pages to be created and mapped before the real-time phase.

| Technique | Notes |
| --- | --- |
| Write-touch every page | Portable. A read-touch of anonymous memory may only map the shared zero page, so write |
| `mlock()` on a range | Populates the range for typical private writable mappings and breaks CoW. Still verify by write-touching |
| `MAP_POPULATE` | Pre-populates page tables at `mmap` time. Combine with `MAP_LOCKED` |
| `madvise(MADV_POPULATE_WRITE)` | Explicit populate-for-write (Linux 5.14+) |
| Stack pre-fault | Touch a large automatic array once, one write per page |
| Thread stacks | Set the stack size explicitly with `pthread_attr_setstacksize` and pre-fault inside the thread before entering the loop |
| Library and code pages | `mlockall(MCL_CURRENT)` covers loaded text and data. Use `-Wl,-z,now` (or `LD_BIND_NOW=1`) to avoid lazy symbol resolution at first call |

#### Reference Initialization Routine

**Example**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <malloc.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/resource.h>
#include <time.h>
#include <unistd.h>

#define STACK_PREFAULT_BYTES  (512 * 1024)
#define ARENA_BYTES           (64UL * 1024 * 1024)
#define LOOP_PERIOD_NS        1000000L   /* 1 kHz */

typedef struct {
    unsigned char *base;
    size_t         size;
    size_t         used;
} rt_arena_t;

static void prefault_stack(void)
{
    volatile unsigned char buf[STACK_PREFAULT_BYTES];
    const long page = sysconf(_SC_PAGESIZE);
    for (size_t i = 0; i < sizeof(buf); i += (size_t)page)
        buf[i] = 0;                       /* write, not read */
}

static int arena_init(rt_arena_t *a, size_t size)
{
    const long page = sysconf(_SC_PAGESIZE);
    void *p = mmap(NULL, size, PROT_READ | PROT_WRITE,
                   MAP_PRIVATE | MAP_ANONYMOUS | MAP_LOCKED | MAP_POPULATE,
                   -1, 0);
    if (p == MAP_FAILED) {
        perror("mmap arena");
        return -1;
    }
    /* Belt and braces: MAP_POPULATE and MAP_LOCKED are best-effort hints */
    for (size_t i = 0; i < size; i += (size_t)page)
        ((volatile unsigned char *)p)[i] = 0;

    a->base = p;
    a->size = size;
    a->used = 0;
    return 0;
}

static void *arena_alloc(rt_arena_t *a, size_t n, size_t align)
{
    size_t off = (a->used + (align - 1)) & ~(align - 1);
    if (off + n > a->size)
        return NULL;                      /* fail deterministically, never grow */
    a->used = off + n;
    return a->base + off;
}

static int rt_process_init(rt_arena_t *arena)
{
    /* 1. Lock current and future mappings */
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return -1;
    }
    /* 2. Stop glibc from giving memory back or using mmap for malloc */
    if (!mallopt(M_MMAP_MAX, 0) || !mallopt(M_TRIM_THRESHOLD, -1)) {
        fprintf(stderr, "mallopt failed\n");
        return -1;
    }
    /* 3. Reserve and pre-fault working memory */
    if (arena_init(arena, ARENA_BYTES) != 0)
        return -1;
    /* 4. Pre-fault stack of the calling thread */
    prefault_stack();
    /* 5. Real-time scheduling */
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) {
        perror("sched_setscheduler");
        return -1;
    }
    return 0;
}

int main(void)
{
    rt_arena_t arena;
    if (rt_process_init(&arena) != 0)
        return EXIT_FAILURE;

    double *state = arena_alloc(&arena, 1024 * sizeof(double), 64);
    if (!state)
        return EXIT_FAILURE;

    struct rusage ru0, ru1;
    getrusage(RUSAGE_THREAD, &ru0);

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (int cycle = 0; cycle < 10000; cycle++) {
        /* ... read sensors, compute control law on `state`, write actuators ... */
        next.tv_nsec += LOOP_PERIOD_NS;
        while (next.tv_nsec >= 1000000000L) {
            next.tv_nsec -= 1000000000L;
            next.tv_sec++;
        }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
    }

    getrusage(RUSAGE_THREAD, &ru1);
    printf("minor faults in loop: %ld, major faults in loop: %ld\n",
           ru1.ru_minflt - ru0.ru_minflt,
           ru1.ru_majflt - ru0.ru_majflt);
    return EXIT_SUCCESS;
}
```

**Output**

Illustrative result on a correctly configured system. Exact numbers vary:

```text
minor faults in loop: 0, major faults in loop: 0
```

A non-zero count points to something still touching memory lazily. Common culprits are first use of a library function, first logging call, or an exception thrown for the first time.

#### Process Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Lock: mlockall and mallopt
    Lock --> Reserve: allocate pools and thread stacks
    Reserve --> Prefault: write-touch every page
    Prefault --> Steady: set SCHED_FIFO and CPU affinity
    Steady --> Steady: deterministic loop with zero faults
    Steady --> Shutdown: stop request
    Shutdown --> [*]
```

#### Steady-State Rules

- No heap allocation, `free`, `new`, `delete`, or container growth (`std::vector::push_back`, `std::string` append) in the loop. Use fixed-capacity containers, ring buffers, or `std::pmr::monotonic_buffer_resource` over a pre-faulted buffer.
- No file I/O, logging to disk, or `printf` from the real-time thread. Hand data to a non-real-time thread through a lock-free queue.
- Exercise every code path once during initialization (a dry run) so that code pages, lazily bound symbols, and one-time initializers are paid for before the deadline-sensitive phase.
- Avoid `fork()` after locking. CoW faults and unlocked children break the model.
- Separate real-time and non-real-time threads where possible. In older kernels, `mmap_lock` contention between a non-real-time thread calling `mmap`/`munmap` and a real-time thread taking a fault can block the real-time thread. Per-VMA locking in newer kernels reduces but does not eliminate this [behavior varies by kernel version].

---

### Cache and TLB Effects

Locking and pre-faulting make memory present. Cache behavior determines how fast it is.

#### Hierarchy and Typical Costs

(svg_diagram) The diagram below shows illustrative orders of magnitude on a log scale.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="100%" role="img" aria-label="Access cost ladder (svg_diagram)">
<text x="10" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Access Cost Ladder, Log Scale (svg_diagram)</text>
<text x="10" y="64" font-family="sans-serif" font-size="12" fill="currentColor">L1 cache</text>
<rect x="170" y="48" width="50" height="22" fill="#4C9BE8" fill-opacity="0.8" />
<text x="226" y="64" font-family="sans-serif" font-size="12" fill="currentColor">~1 ns</text>
<text x="10" y="104" font-family="sans-serif" font-size="12" fill="currentColor">L2 cache</text>
<rect x="170" y="88" width="80" height="22" fill="#4C9BE8" fill-opacity="0.8" />
<text x="256" y="104" font-family="sans-serif" font-size="12" fill="currentColor">~4 ns</text>
<text x="10" y="144" font-family="sans-serif" font-size="12" fill="currentColor">L3 cache</text>
<rect x="170" y="128" width="109" height="22" fill="#4C9BE8" fill-opacity="0.8" />
<text x="285" y="144" font-family="sans-serif" font-size="12" fill="currentColor">~15 ns</text>
<text x="10" y="184" font-family="sans-serif" font-size="12" fill="currentColor">DRAM</text>
<rect x="170" y="168" width="145" height="22" fill="#6CC070" fill-opacity="0.8" />
<text x="321" y="184" font-family="sans-serif" font-size="12" fill="currentColor">~80 ns</text>
<text x="10" y="224" font-family="sans-serif" font-size="12" fill="currentColor">Minor page fault</text>
<rect x="170" y="208" width="200" height="22" fill="#E8B84C" fill-opacity="0.8" />
<text x="376" y="224" font-family="sans-serif" font-size="12" fill="currentColor">~1 us</text>
<text x="10" y="264" font-family="sans-serif" font-size="12" fill="currentColor">Major fault (NVMe)</text>
<rect x="170" y="248" width="300" height="22" fill="#E8804C" fill-opacity="0.8" />
<text x="476" y="264" font-family="sans-serif" font-size="12" fill="currentColor">~100 us</text>
<text x="10" y="304" font-family="sans-serif" font-size="12" fill="currentColor">Major fault (HDD)</text>
<rect x="170" y="288" width="385" height="22" fill="#D9534F" fill-opacity="0.8" />
<text x="561" y="304" font-family="sans-serif" font-size="12" fill="currentColor">~5 ms</text>
<text x="10" y="334" font-family="sans-serif" font-size="10" fill="currentColor">Illustrative orders of magnitude only; actual values depend on hardware and configuration.</text>
</svg>

The average memory access time (AMAT) for a three-level cache is:

$$AMAT = t_{L1} + m_{L1}\left(t_{L2} + m_{L2}\left(t_{L3} + m_{L3}\, t_{DRAM}\right)\right)$$

**Example:** $t_{L1} = 1$, $t_{L2} = 4$, $t_{L3} = 15$, $t_{DRAM} = 80$ ns with miss rates $m_{L1} = 0.05$, $m_{L2} = 0.4$, $m_{L3} = 0.3$:

$$AMAT = 1 + 0.05\,(4 + 0.4\,(15 + 0.3 \cdot 80)) = 1 + 0.05 \cdot 19.6 = 1.98 \text{ ns}$$

A cold cache after a context switch or after other cores evict shared L3 contents pushes real accesses toward the DRAM term, which is where jitter originates.

#### Spatial and Temporal Locality

- **Cache lines:** transfers happen in 64-byte lines on most x86 and many ARM cores (some implementations use 128 bytes). Touching one byte pulls in the full line.
- **Access pattern:** sequential traversal exploits hardware prefetchers. Large-stride or pointer-chasing patterns defeat them.
- **Layout:** structure-of-arrays (SoA) beats array-of-structures (AoS) when a loop uses only a few fields of each record (for example, only `x, y, z` of a point that also carries intensity and ring index).

**Example:** row-major versus column-major traversal of a matrix.

```c
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 4096

static double now_ms(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return t.tv_sec * 1e3 + t.tv_nsec / 1e6;
}

int main(void)
{
    int *m = malloc((size_t)N * N * sizeof(int));
    for (size_t i = 0; i < (size_t)N * N; i++)
        m[i] = (int)i;                    /* write-touch: pre-fault */

    volatile long sum = 0;
    double t0 = now_ms();
    for (int i = 0; i < N; i++)           /* row-major: sequential */
        for (int j = 0; j < N; j++)
            sum += m[(size_t)i * N + j];
    double t1 = now_ms();
    for (int j = 0; j < N; j++)           /* column-major: stride of N ints */
        for (int i = 0; i < N; i++)
            sum += m[(size_t)i * N + j];
    double t2 = now_ms();

    printf("row-major: %.1f ms, column-major: %.1f ms\n", t1 - t0, t2 - t1);
    free(m);
    return 0;
}
```

**Output**

Illustrative. Ratios depend on cache sizes, prefetchers, and TLB behavior:

```text
row-major: 25.0 ms, column-major: 180.0 ms
```

Column-major traversal here strides 16 KiB per access. That causes cache-line waste and also touches a new 4 KiB page on almost every access, adding TLB pressure on top of cache misses.

#### Huge Pages and the TLB

Larger pages shrink the page-table depth that must be walked and greatly extend TLB reach.

| Mechanism | Description | Real-time consideration |
| --- | --- | --- |
| Explicit huge pages (`hugetlbfs`, `MAP_HUGETLB`) | Pre-reserved pool (`vm.nr_hugepages`), never swapped | Deterministic: reserve at boot or early init |
| Transparent Huge Pages (THP) | Kernel promotes ranges automatically | Background compaction and `khugepaged` collapse can add latency spikes. Many real-time deployments set `madvise` or `never` |
| `madvise(MADV_HUGEPAGE)` | Opt-in per region under THP `madvise` mode | Allows targeted use for large pre-faulted buffers |

```bash
cat /sys/kernel/mm/transparent_hugepage/enabled
echo madvise | sudo tee /sys/kernel/mm/transparent_hugepage/enabled

# Reserve 128 x 2 MiB huge pages
sudo sysctl vm.nr_hugepages=128
grep -i huge /proc/meminfo
```

```c
void *p = mmap(NULL, 64UL << 20, PROT_READ | PROT_WRITE,
               MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB | MAP_LOCKED, -1, 0);
```

#### False Sharing and Coherence Traffic

Two cores writing different variables on the same cache line force the line to bounce between caches through the coherence protocol (MESI and its variants). Each bounce costs on the order of tens to hundreds of nanoseconds depending on topology.

**Example:** padding to avoid false sharing between a real-time producer and a monitoring consumer.

```c
#include <stdalign.h>
#include <stdatomic.h>

/* Shared line: both counters live in one 64-byte line */
struct counters_bad {
    _Atomic long rt_cycles;
    _Atomic long monitor_reads;
};

/* Each counter owns a full cache line */
struct counters_good {
    alignas(64) _Atomic long rt_cycles;
    alignas(64) _Atomic long monitor_reads;
};
```

Use `perf c2c record` and `perf c2c report` to find contended cache lines on live workloads.

#### Cross-Core Interference and Cache Partitioning

The last-level cache and memory controller are shared. A non-real-time process streaming data on another core can evict a real-time task's working set and consume memory bandwidth.

Mitigations:

- **CPU isolation:** `isolcpus=`, `nohz_full=`, `rcu_nocbs=` kernel parameters, plus IRQ affinity (`/proc/irq/*/smp_affinity`) so that interrupts and housekeeping stay off the real-time cores.
- **Cache partitioning:** on supporting Intel CPUs, Cache Allocation Technology (CAT) via the Linux `resctrl` filesystem assigns L3 ways to groups of tasks. Memory Bandwidth Allocation (MBA) can throttle noisy neighbors. ARM platforms with MPAM provide similar controls where supported.
- **Cache pseudo-locking:** resctrl can pseudo-lock a region into a cache partition on supported Intel hardware, keeping a hot data set resident in cache. Support and behavior are hardware- and kernel-dependent.
- **Frequency and power states:** fix CPU frequency (performance governor) and limit deep C-states for the real-time cores, since wake-up and frequency ramp add latency.

```bash
# Mount resctrl and create a group for real-time tasks
sudo mount -t resctrl resctrl /sys/fs/resctrl
sudo mkdir /sys/fs/resctrl/rt_grp

# Give rt_grp the low 4 L3 ways on cache domain 0 (mask is hardware-specific)
echo "L3:0=00f" | sudo tee /sys/fs/resctrl/rt_grp/schemata

# Move the default group to the remaining ways so partitions do not overlap
# (adjust mask for the actual number of ways on your CPU)
echo "L3:0=ff0" | sudo tee /sys/fs/resctrl/schemata

# Assign the real-time process
echo <PID> | sudo tee /sys/fs/resctrl/rt_grp/tasks
```

#### NUMA Effects

On multi-socket or chiplet systems, remote-node memory costs more than local memory, and the cost varies with load.

```bash
numactl --hardware
numactl --cpunodebind=0 --membind=0 ./my_controller

# Disable automatic NUMA balancing to avoid hinting faults
sudo sysctl kernel.numa_balancing=0
```

In code, use `mbind()` or `set_mempolicy()` to pin allocations to the node local to the real-time cores, then pre-fault.

#### Locked Memory Is Not Cached Memory

`mlock` guarantees RAM residency. A locked page can still be evicted from every CPU cache and re-fetched from DRAM. If data must be warm, the design needs one of:

- a small working set that fits in L1/L2,
- periodic touching by the real-time thread itself,
- partitioning or pseudo-locking of cache, or
- isolation from other tenants of the same cache.

---

### Real-Time Linux Interactions

- **PREEMPT_RT:** the fault handler itself is preemptible in a PREEMPT_RT kernel, so a high-priority task can preempt a lower-priority task that is faulting. This does not remove the fault latency of the faulting task, and a major fault still blocks on I/O.
- **Swap configuration:** most real-time systems disable swap (`swapoff -a`) or rely on `mlockall` plus conservative memory limits. Setting `vm.swappiness=0` reduces but does not eliminate swapping, so locking is still required for guarantees.
- **Memory pressure:** locked memory reduces what the kernel can reclaim. With strict locking and tight cgroup limits, allocation failures or OOM kills become the failure mode instead of swapping. Size memory budgets explicitly.
- **Kernel housekeeping jitter:** periodic work such as `vmstat` updates can add small interruptions. Parameters like `vm.stat_interval` and isolation parameters mitigate this (exact effect varies by kernel version).
- **ROS 2 and similar frameworks:** typical real-time guidance is to run the control loop in a thread with locked and pre-faulted memory, use a deterministic allocator such as TLSF or a pre-allocated pool, avoid dynamic allocation in callbacks, and keep non-real-time work (logging, visualization, parameter services) in other threads or processes.

---

### Virtualization and Containers

Memory behavior changes under virtualization, so guest-level locking is not enough.

- **Two-dimensional page walks:** with nested paging (Intel EPT, AMD NPT, ARM stage-2 translation), a TLB miss can require walking both guest and host page tables. For $g$ guest levels and $h$ host levels the worst case is:

$$(g + 1)(h + 1) - 1$$

For $g = h = 4$ that is 24 memory references, which is why host huge pages for guest RAM matter.

- **Host reclaim:** a guest's `mlockall` pins pages in the guest's view only. The hypervisor can still swap, balloon, or deduplicate (KSM) the backing host memory, causing latency invisible to the guest. For real-time guests, pin guest RAM on the host.
- **Typical host-side measures for KVM/QEMU:** back guest RAM with pre-reserved huge pages, pre-allocate and lock guest memory (for example QEMU `-mem-prealloc` and `-overcommit mem-lock=on`), disable ballooning and KSM, and pin vCPUs to isolated host cores.
- **Containers:** containers share the host kernel, so `mlockall` works as on the host, but the container needs `CAP_IPC_LOCK` or a sufficient `memlock` ulimit, and cgroup memory limits must cover locked pages plus overhead.

---

### Diagnosing Latency Problems

| Symptom | Likely cause | Check | Mitigation |
| --- | --- | --- | --- |
| Occasional multi-millisecond stalls | Major fault from swap or file-backed page | `perf stat -e major-faults`, `VmSwap` in `/proc/<PID>/status` | `mlockall`, disable swap, avoid lazily loaded code or data |
| Small periodic spikes at startup of each new code path | First-touch minor faults, lazy symbol binding | `trace-cmd record -e exceptions:page_fault_user` | Pre-fault, warm-up pass, `-Wl,-z,now` |
| Nonzero minor faults despite `mlockall` | Stack growth, CoW after `fork`, first write to read-touched memory, page migration, THP collapse | `getrusage` delta around the loop, `perf record -e page-faults -g` | Write-touch pre-fault, avoid `fork`, tune THP and NUMA balancing |
| `mlockall` fails with `ENOMEM` or `EPERM` | `RLIMIT_MEMLOCK` too low, missing capability, cgroup limit | `ulimit -l`, `capsh --print`, cgroup `memory.max` | Raise limits, grant `CAP_IPC_LOCK` |
| Jitter that depends on other workloads | Shared cache or memory-bandwidth contention | `perf stat -e LLC-load-misses`, `cyclictest` with and without load | CPU isolation, resctrl CAT/MBA |
| High dTLB-miss rate on large buffers | Working set exceeds TLB reach | `perf stat -e dTLB-load-misses` | Huge pages, tighter data layout |
| Latency grows with thread count | False sharing or mmap_lock contention | `perf c2c`, lock contention tracing | Padding, fewer `mmap`/`munmap` calls at runtime |

Standard measurement tools:

```bash
# Scheduling latency under memory locking (-m locks current and future memory)
sudo cyclictest -m -p 95 -a 2 -t 1 -i 1000 -D 10m -H 200

# Generate cache and memory interference for testing (stress-ng)
stress-ng --cache 4 --vm 2 --vm-bytes 1G --timeout 10m

# Hardware counters
perf stat -e cache-references,cache-misses,dTLB-load-misses,page-faults -p <PID> -- sleep 10

# Fault call stacks via bpftrace (exact probe availability varies)
sudo bpftrace -e 'software:page-faults:1 /pid == <PID>/ { @[ustack] = count(); }'
```

**Conclusion**

Determinism for a real-time controller comes from layered measures. Memory locking eliminates swap-driven major faults. Pre-faulting and a no-allocation steady state remove first-touch minor faults. Allocator configuration prevents the heap from silently releasing memory. Cache and TLB effects are managed through data layout, huge pages, NUMA placement, CPU isolation, and where available, hardware cache partitioning. Under virtualization, the same guarantees need host-side pinning. Every claim should be verified empirically by counting faults in the loop and measuring worst-case latency under load on the target hardware.

**Related Topics**

- PREEMPT_RT scheduling, priority inheritance, and `SCHED_FIFO`/`SCHED_DEADLINE` policies
- `cyclictest`, `rt-tests`, and latency histogram analysis
- Lock-free queues and single-producer single-consumer ring buffers for real-time to non-real-time handoff
- Custom and pool allocators (TLSF, `std::pmr`) for deterministic allocation
- CPU isolation and IRQ affinity (`isolcpus`, `nohz_full`, `rcu_nocbs`)
- Intel RDT (CAT, MBA, CMT) and ARM MPAM via `resctrl`
- NUMA policy, `numactl`, and `mbind`
- KVM real-time guest tuning, huge-page backing, and vCPU pinning
- Container real-time configuration (cgroup CPU and memory controllers, ulimits, capabilities)
- Hardware performance counters and `perf` for microarchitectural analysis